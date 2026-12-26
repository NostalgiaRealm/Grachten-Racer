"""Match every function of the Dutch GrachtenRacer.exe in another build of the program.
usage: match-functions.py functions.csv A.exe B.exe out.tsv
Addresses and call targets are masked, so moved but otherwise equal code matches."""
import sys,re,bisect,collections,pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32
csvf,A,B,out=sys.argv[1:]
def load(f):
    p=pefile.PE(f,fast_load=True); t=p.sections[0]
    lo=p.OPTIONAL_HEADER.ImageBase; hi=lo+p.OPTIONAL_HEADER.SizeOfImage
    return lo+t.VirtualAddress,t.get_data()[:t.Misc_VirtualSize],lo,hi
av,at,lo,hi=load(A); bv,bt,blo,bhi=load(B)
md=Cs(CS_ARCH_X86,CS_MODE_32); md.detail=True; md.skipdata=True
rows=[l.rstrip('\n').split('|') for l in open(csvf) if l[:2]=='00']
def mask(code,base):
    m=bytearray(b'\1'*len(code)); pos=0
    for i in md.disasm(code,base):
        o=i.address-base
        if i.id==0: continue
        e=i.encoding
        b=i.bytes
        if b[0] in(0xe8,0xe9) and i.size==5: m[o+1:o+5]=b'\0'*4
        elif b[0]==0x0f and 0x80<=b[1]<=0x8f and i.size==6:
            t=i.operands[0].imm
            if not(base<=t<base+len(code)): m[o+2:o+6]=b'\0'*4
        for off,size in((e.disp_offset,e.disp_size),(e.imm_offset,e.imm_size)):
            if off and size==4:
                v=int.from_bytes(b[off:off+4],'little')
                if lo+0x1000<=v<hi: m[o+off:o+off+4]=b'\0'*4
    # jump tables behind the code
    for o in range(0,len(code)-3):
        v=int.from_bytes(code[o:o+4],'little')
        if base<=v<base+len(code): m[o:o+4]=b'\0'*4
    return m
res=[];last=0
for r in rows:
    a=int(r[0],16);n=int(r[1]);code=at[a-av:a-av+n];m=mask(code,a)
    rx=b''.join(re.escape(bytes([c])) if k else b'.' for c,k in zip(code,m))
    hits=[x.start() for x in re.finditer(b'(?s)(?='+rx+b')',bt)] if sum(m)>=6 else []
    hits=[h for h in hits if h%16==0 or n<16] or hits
    res.append([r,a,n,hits])
# choose unique hits as anchors, then resolve the rest by order
anch=[(a,h[0]) for r,a,n,h in res if len(h)==1 and n>=24]
keys=[x[0] for x in anch]
c=collections.Counter()
with open(out,'w') as f:
    f.write('address|size|kind|status|other|hint\n')
    for r,a,n,h in res:
        i=bisect.bisect(keys,a)-1
        exp=anch[i][1]+(a-anch[i][0]) if i>=0 else a-av
        if h: b=min(h,key=lambda x:abs(x-exp)); st='same'
        else: b=exp; st='differs'
        c[(r[2],st)]+=1; c[(r[2],st,'bytes')]+=n
        f.write(f"{a:#x}|{n}|{r[2]}|{st}|{b+bv:#x}|{r[3] if len(r)>3 else ''}\n")
print(dict(c))
