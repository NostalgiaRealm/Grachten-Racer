"""Show how another build of the program differs from the Dutch one, function by function.
usage: diff-program.py DECOMP A.exe B.exe match.tsv OUTDIR
Pairs every function that match-functions.py did not find unchanged, prints both listings with
the decompilation's names for calls and data, and sorts them by the kind of difference."""
import sys,re,json,subprocess,tempfile,difflib,bisect,os,collections,struct
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32
D=Path(sys.argv[1]);A,B,mt,out=sys.argv[2:]
sys.path.insert(0,str(D/'tools/analysis'))
from functions import Analyzer
md=Cs(CS_ARCH_X86,CS_MODE_32); md.skipdata=True
class Img:
    def __init__(s,f):
        p=pefile.PE(f,fast_load=True); s.base=p.OPTIONAL_HEADER.ImageBase; s.mem=p.get_memory_mapped_image(); s.end=s.base+len(s.mem)
        p.parse_data_directories(); s.imp={i.address:i.name.decode() if i.name else 'ord' for d in p.DIRECTORY_ENTRY_IMPORT for i in d.imports}
        t=p.sections[0]; s.t0=s.base+t.VirtualAddress; s.t1=s.t0+t.Misc_VirtualSize
    def b(s,a,n): return s.mem[a-s.base:a-s.base+n]
    def text(s,a):
        if not s.base<=a<s.end: return None
        r=s.b(a,120).split(b'\0')[0]
        if len(r)>=3 and all(c in(9,10,13) or 32<=c<127 or c>=0xc0 for c in r): return repr(r.decode('latin1'))[:90]
a,b=Img(A),Img(B)
names={}
for f in list((D/'src').rglob('*.cpp'))+list((D/'src').rglob('*.h')):
    L=f.read_text(errors='replace').split('\n')
    for i,l in enumerate(L):
        m=re.match(r'\s*// (FUNCTION|SYNTHETIC|LIBRARY|GLOBAL|VTABLE|TEMPLATE|STUB): GRACHTEN 0x([0-9a-f]+)',l)
        if m:
            j=i+1
            while j<len(L) and L[j].strip().startswith('// ') and m[1] in('FUNCTION','STUB'): j+=1
            names[int(m[2],16)]=(L[j].strip()[:110],str(f.relative_to(D)))
rows=[l.rstrip('\n').split('|') for l in open(mt)][1:]
a2b={int(r[0],16):int(r[4],16) for r in rows if r[3]=='same'}
size={int(r[0],16):int(r[1]) for r in rows}; kind={int(r[0],16):r[2] for r in rows}
# functions of B, with the decompilation project's own analysis
end=next(a2b[x] for x in sorted(a2b) if kind[x]=='library')
with tempfile.NamedTemporaryFile(suffix='.json') as t:
    subprocess.run([sys.executable,'-I',str(D/'tools/analysis/rtti.py'),B,'--json',t.name],check=True,capture_output=True)
    vt=json.load(open(t.name))['vtables']
bf=Analyzer(B,try_end=end).run([e for v in vt for e in v['entries']])
taken=set(a2b.values())
free=[x for x in sorted(bf) if x not in taken]
diff=[int(r[0],16) for r in rows if r[3]!='same' and r[2]=='game']
def norm(img,at,n,inv):
    o=[]
    for i in md.disasm(bytes(img.b(at,n)),at):
        s=i.op_str
        def sub(m):
            v=int(m[0],16)
            if v in img.imp: return '<'+img.imp[v]+'>'
            if at<=v<at+n: return '.L'
            if img.base+0x1000<=v<img.end:
                q=inv.get(v) if inv is not None else v
                if q in names: return '<'+names[q][0].split('(')[0].split('=')[0].strip()+'>'
                t=img.text(v)
                if t: return t
                if q is not None: return f'<A{q:x}>'
                return '<ADDR>'
            return m[0]
        o.append((i.mnemonic+' '+re.sub(r'0x[0-9a-f]+',sub,s)).strip())
    while o and o[-1] in('nop','int3'): o.pop()
    return o
inv={v:k for k,v in a2b.items()}
# data addresses: learn the mapping from the operands of unchanged functions
dm={}
for x,y in a2b.items():
    if x not in size: continue
    n=size[x]; ca,cb=bytes(a.b(x,n)),bytes(b.b(y,n))
    for i in range(n-3):
        p,q=struct.unpack_from('<I',ca,i)[0],struct.unpack_from('<I',cb,i)[0]
        if a.t1<=p<a.end and b.t1<=q<b.end: dm.setdefault(q,collections.Counter())[p]+=1
inv.update({q:c.most_common(1)[0][0] for q,c in dm.items()})
strip=lambda l:[re.sub(r'<ADDR>|<A[0-9a-f]+>','<?>',s) for s in l]
la={x:norm(a,x,size[x],None) for x in diff}; lb={y:norm(b,y,bf[y]-y,inv) for y in free}
cnt={y:collections.Counter(re.sub(r'0x[0-9a-f]+','#',s) for s in l) for y,l in lb.items()}
ca={x:collections.Counter(re.sub(r'0x[0-9a-f]+','#',s) for s in l) for x,l in la.items()}
sim=lambda p,q:2*sum((p&q).values())/max(1,sum(p.values())+sum(q.values()))
pairs={};used=set();cand=[]
for x in diff:
    for y in free:
        if abs((bf[y]-y)-size[x])<=max(24,size[x]*.6):
            s=sim(ca[x],cnt[y])
            if s>.35: cand.append((s-abs((y-x)&0xffffff)*2e-8,x,y))
for s,x,y in sorted(cand,reverse=True):
    if x in pairs or y in used: continue
    pairs[x]=y; used.add(y)
    inv[y]=x
lb={y:norm(b,y,bf[y]-y,inv) for y in free}
os.makedirs(out,exist_ok=True)
off=lambda l:[re.sub(r'(\[[^\]]*?)0x[0-9a-f]+',r'\1OFF',s) for s in l]
regs=lambda l:[re.sub(r'\b(e?[abcd]x|[abcd][lh]|e[sd]i|ebp)\b','R',s) for s in l]
cat=collections.defaultdict(list)
for x in diff:
    n=names.get(x,('?','?'))
    if x not in pairs: cat['removed'].append((x,size[x],n)); continue
    y=pairs[x];p,q=strip(la[x]),strip(lb[y])
    if p==q: k='same'
    elif off(p)==off(q): k='offsets'
    elif regs(off(p))==regs(off(q)): k='registers'
    else: k='code'
    cat[k].append((x,size[x],n,y,bf[y]-y))
    if k in('offsets','code','registers'):
        d=[l for l in difflib.unified_diff(la[x],lb[y],lineterm='',n=4)][2:]
        (Path(out)/f'{k}-{x:x}.diff').write_text(f'A {x:#x} {size[x]} bytes  B {y:#x} {bf[y]-y} bytes\n{n[1]}\n{n[0]}\n'+'\n'.join(d)+'\n')
new=[y for y in free if y not in used]
for y in new: (Path(out)/f'new-{y:x}.asm').write_text('\n'.join(lb[y])+'\n')
with open(Path(out)/'INDEX.txt','w') as f:
    for k in('code','registers','offsets','removed','same'):
        f.write(f'== {k}: {len(cat[k])} functions, {sum(e[1] for e in cat[k])} bytes\n')
        for e in cat[k]: f.write(f'{e[0]:#x} {e[1]:5d} {" -> %#x %5d"%(e[3],e[4]) if len(e)>3 else ""} {e[2][1]}  {e[2][0]}\n')
    f.write(f'== new: {len(new)} functions, {sum(bf[y]-y for y in new)} bytes\n')
    for y in new: f.write(f'{y:#x} {bf[y]-y}\n')
print(open(Path(out)/'INDEX.txt').read()[:200]);print({k:(len(v),sum(e[1] for e in v)) for k,v in cat.items()},'new',len(new),sum(bf[y]-y for y in new))
