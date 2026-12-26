#!/usr/bin/env python3
"""Readers for the data files of Grachten Racer. Standard library only; `textures --png` needs pillow.

  python3 -I grread.py iff FILE            .iff, .bct and .fct (binary or text) as an indented listing
  python3 -I grread.py model FILE.meo      a model: frames, parts, meshes, materials, vertex and triangle counts
  python3 -I grread.py model FILE.meo --obj OUT.obj
  python3 -I grread.py spline FILE.mes     a camera path
  python3 -I grread.py menu FILE.mnu       a menu script
  python3 -I grread.py bridge FILE.txt     bridge.txt
  python3 -I grread.py water FILE.iff      Water_*.iff: grid, area, wet cells, tree nodes
  python3 -I grread.py textures IDX [DAT]  Texturedb.idx (checks the sizes against the .dat)
  python3 -I grread.py textures IDX DAT --png OUT_FOLDER [FILTER]
  python3 -I grread.py all INSTALL_FOLDER  every reader over every file of its type

The layouts come from the game's own readers; formats/README.md gives the function addresses.
Reading is strict: an unknown chunk, a value left over in a chunk or a wrong length is an error.
"""
import os, re, struct, sys, zlib

class Bad(Exception): pass

# ---- the chunk container (MEIFFReader 0x00464f20, chunk 0x004658a0) ----
class Chunk:
    def __init__(s, cid, group, data=None): s.id, s.group, s.data, s.kids = cid, group, data, []
    def get(s, *path):
        c = s
        for p in path: c = next((k for k in c.kids if k.id == p), None)
        return c
    def all(s, cid): return [k for k in s.kids if k.id == cid]
    def walk(s):
        yield s
        for k in s.kids: yield from k.walk()

# Contents of each data chunk by the id of the group it is in: s string, f float, i int32, b bool,
# B byte, c colour (4 bytes r g b a); * repeats the item before it to the end; A|B alternatives by length.
MAT = {'ACOL': 'c', 'DCOL': 'c', 'SCOL': 'c', 'SLVL': 'f', 'GLOS': 'f', 'ANIT': 'b', 'LGT1': 'b', 'LGTA': 'b', 'TEX': 's', 'TEXA': 's',
       'TEXE': 'i', 'ALPH': 'i', 'REFL': 'b', 'MIPS': 'b', 'ZRD': 'b', 'ZWR': 'b', 'ATES': 'b', 'ATVL': 'f', 'WIND': 'i', 'SMOO': 'f', 'DFOG': 'b'}
ITEM = {'STSC': 's' + 'f' * 12 + 'sbi'}
SCHEMA = {
    None: {'WTCL': 'iffff!', 'SPLN': 'M'},
    'MATR': MAT,
    'GINF': {}, 'GCLI': {'LKID': 'i'}, 'LINK': {'LKID': 'i'}, 'GCUL': {'LKID': 'i'}, 'GCHL': {}, 'SSEE': {}, 'EEGG': {}, 'GTLI': {},
    'GCHR': {'NAME': 's', 'DESC': 'sss', 'PROP': 'fff', 'GMOB': 's', 'MNOB': 'ffffffs', 'CHOB': 'ffffffs'},
    'GCHM': {'NAME': 's', 'MNOB': 'ffffffs'},
    'GTRK': {'NAME': 's', 'MNOB': 'ffffffs', 'SCFN': 's', 'STFN': 's'},
    'SCEN': {'LVFN': 's', 'CBFN': 's', 'BBFN': 's', 'WFN': 'sss', 'BOOK': 'fff', **ITEM},
    'STAG': {'LAPS': 'i', 'STRT': 'ffff', 'WAYP': 'fffff', 'PKUP': 'ifff', 'FOG': 'icfff', 'SKY': 's', 'AISC': 'ss', **ITEM},
    'WPCL': {'SPHR': 'ffff'}, 'AMBL': {}, 'DIRL': {}, 'LENS': {'FLAR': 'ffci'},
    'PPNT': {'PROP': 'ffff'}, 'PELE': {'PROP': 'f'},
    'CBND': {'PROP': 'ffffff'}, 'CPLG': {'PROP': 'ffff'}, 'CPLC': {}, 'CPLS': {'PROP': 'ff'},
    'LVL': {}, 'SECT': {'SECD': 'ffffffW'},
    'LIST': {'NAME': 'sff', 'TDBE': 'siiiuui', 'ITEM': 'is'},
    'MDL': {'PROP': 'ssffffffii'}, 'SMDL': {'NAME': 's'}, 'MESH': {'VTXB': 'V', 'VTIB': 'I'},
    'SPHT': {'SPHR': 'ffff'},
    'BTCL': {'MPOS': 'ffffff', 'STAN': 'f', 'MPOW': 'f', 'MAXV': 'ff', 'BOW': 'fff', 'STRN': 'fff', 'MSND': 's', 'ANIM': 'sfffff'},
    'FLCL': {'NAME': 's'},
    'PHYS': {'DIM': 'fff', 'MASS': 'f', 'ELAS': 'f', 'FRIC': 'ffffff', 'CDMP': 'ff'},
    'PTCL': {'TEXF': 'ii', 'DEST': 'bf', 'EMIS': 'f', 'LIFE': 'ff', 'SPRD': 'ff', 'SPEE': 'ff', 'PLAN': 'ff', 'ISPD': 'fff', 'ACCL': 'fff',
             'LINE': 'bf', 'RSPD': 'bff', 'ANIT': 'bbff', 'SSZE': 'ff', 'MSZE': 'bffff', 'ESZE': 'ff', 'SCOL': 'cc', 'MCOL': 'bccff', 'ECOL': 'cc'},
    'AUSS': {'ITEM': 'sff'},
}
# groups whose own contents are plain values
VALUE_GROUPS = {'AMBL': 'cf', 'DIRL': 'cffff'}

class BinValues:
    def __init__(s, d, p, end): s.d, s.p, s.end = d, p, end
    def take(s, n):
        if s.p + n > s.end: raise Bad(f'chunk too short at {s.p}')
        s.p += n; return s.d[s.p - n:s.p]
    def f(s): return struct.unpack('<f', s.take(4))[0]
    def i(s): return struct.unpack('<i', s.take(4))[0]
    def u(s): return struct.unpack('<I', s.take(4))[0]
    def b(s): return bool(s.take(1)[0])
    def c(s): return tuple(s.take(4))
    def s(s_): return s_.take(struct.unpack('<H', s_.take(2))[0]).decode('cp1252')
    def left(s): return s.end - s.p

class TextValues:
    def __init__(s, toks): s.t, s.p = toks, 0
    def next(s):
        if s.p >= len(s.t): raise Bad('chunk too short')
        s.p += 1; return s.t[s.p - 1]
    def f(s): return float(s.next()[1])
    def i(s): return int(s.next()[1])
    u = i
    def b(s): return s.i() != 0
    def c(s): return tuple(s.i() for _ in range(4))
    def s(s_):
        k, v = s_.next()
        if k != 's': raise Bad(f'text expected, found {v!r}')
        return v
    def left(s): return len(s.t) - s.p

def values(v, spec, binary):
    out = []
    for k in spec:
        if k == '!': n = v.left(); out.append(v.take(n))
        elif k == 'W':      # a sector's walls (0x0044e3c0)
            out.append([dict(point=(v.f(), v.f()), plane=tuple(v.f() for _ in range(4)), open=v.b(), neighbour=v.i()) for _ in range(v.i())])
        elif k == 'V': n = v.i(); d = v.take(36 * n); out.append([struct.unpack_from('<6f4B2f', d, 36 * j) for j in range(n)])
        elif k == 'I': n = v.i(); out.append(struct.unpack('<%dH' % n, v.take(2 * n)))
        elif k == 'M':      # a camera path (0x004a9820)
            n, unused, keys = struct.unpack('<BBh', v.take(4)); out.append(n)
            out.append([dict(straight=v.take(1)[0], time=v.f(), tension=v.f(), continuity=v.f(), bias=v.f(), values=tuple(v.f() for _ in range(n))) for _ in range(keys)])
        else: out.append(getattr(v, k)())
    return out

def typed(cid, parent, v, binary):
    spec = SCHEMA.get(parent, {}).get(cid)
    if parent in ('CPLG', 'CBND', 'CPLC', 'CPLS') and cid == 'LINK': spec = 'i'
    if spec is None: raise Bad(f'unknown chunk {cid!r} in {parent!r}')
    r = values(v, spec, binary)
    if v.left(): raise Bad(f'{v.left()} left over in {cid!r} in {parent!r}')
    return r

def read_binary(d):
    def one(p, end, parent):
        cid = d[p:p + 4].decode('latin1').rstrip(); size, = struct.unpack_from('>I', d, p + 4); q, e = p + 8, p + 8 + size
        if e > end: raise Bad(f'chunk {cid} at {p} runs past its parent')
        if cid == 'FORM':
            c = Chunk(d[q:q + 4].decode('latin1').rstrip(), True); q += 4
            if c.id in VALUE_GROUPS: c.data = values(BinValues(d, q, e), VALUE_GROUPS[c.id], True); return c, e
            while q < e: k, q = one(q, e, c.id); c.kids.append(k)
            return c, e
        # the writer pads a chunk to an even length and counts the padding (0x00465d80)
        v = BinValues(d, q, e); spec_ok = None
        try: data = typed(cid, parent, v, True)
        except Bad as x:
            if 'left over' in str(x) and v.left() == 1 and d[e - 1] == 0: v = BinValues(d, q, e - 1); data = typed(cid, parent, v, True)
            else: raise
        return Chunk(cid, False, data), e
    root, e = one(0, len(d), None)
    if e != len(d): raise Bad('bytes after the first chunk')
    return root

TOK = re.compile(rb'\s*(?:"((?:[^"\\]|\\.)*)"|([{}])|([^\s{}"]+))')
def read_text(d):
    toks = []; p = 0; end = len(d.rstrip())
    while p < end:
        m = TOK.match(d, p)
        if not m: raise Bad(f'no token at {p}')
        toks.append(('s', m[1].replace(b'\\"', b'"').decode('cp1252')) if m[1] is not None else ('{}' if m[2] else 'w', (m[2] or m[3]).decode('cp1252'))); p = m.end()
    pos = 0
    def one(parent):
        nonlocal pos
        k, w = toks[pos]; pos += 1; group = w == 'FORM'
        if group: w = toks[pos][1]; pos += 1
        if toks[pos] != ('{}', '{'): raise Bad(f'{{ expected after {w}')
        pos += 1; c = Chunk(w, group)
        if group and w not in VALUE_GROUPS:
            while toks[pos] != ('{}', '}'): c.kids.append(one(w))
        else:
            q = pos
            while toks[pos] != ('{}', '}'): pos += 1
            v = TextValues(toks[q:pos])
            if group:
                c.data = values(v, VALUE_GROUPS[w], False)
                if v.left(): raise Bad('left over in ' + w)
            else: c.data = typed(w, parent, v, False)
        pos += 1; return c
    r = one(None)
    if pos != len(toks): raise Bad('text after the first chunk')
    return r

def load(path):
    d = open(path, 'rb').read()
    if len(d) < 8: raise Bad('too small')
    return read_binary(d) if struct.unpack_from('>I', d, 4)[0] + 8 == len(d) else read_text(d)   # the game's own test

def fmt(x):
    if isinstance(x, float): return '%g' % x
    if isinstance(x, str): return repr(x)
    if isinstance(x, bytes): return f'<{len(x)} bytes>'
    if isinstance(x, (list, tuple)):
        return '(' + ' '.join(map(fmt, x)) + ')' if len(x) <= 16 and not (x and isinstance(x[0], dict)) else f'<{len(x)} items>'
    return str(x)

def show(c, ind=0, out=print):
    p = '  ' * ind
    out(p + ('group ' if c.group else '') + c.id + ('' if c.data is None else '  ' + ' '.join(map(fmt, c.data))))
    if c.data and isinstance(c.data[-1], list):
        for w in c.data[-1]:
            if isinstance(w, dict): out(p + '    ' + ' '.join(f'{k}={fmt(v)}' for k, v in w.items()))
    for k in c.kids: show(k, ind + 1, out)

# ---- models (0x00482ad0) ----
def model(path):
    r = load(path)
    if r.id != 'MDL': raise Bad('not a model')
    p = r.get('PROP').data; parts = []
    for s in r.all('SMDL'):
        for m in s.all('MESH'):
            v = m.get('VTXB'); i = m.get('VTIB'); mat = m.get('MATR')
            vs, idx = (v.data[0] if v else []), (i.data[0] if i else ())
            if len(idx) % 3: raise Bad('triangle list not a multiple of 3')
            if idx and max(idx) >= len(vs): raise Bad(f'vertex number {max(idx)} of {len(vs)}')
            parts.append((s.get('NAME').data[0] if s.get('NAME') else '', mat, vs, idx))
    return p, r, parts

def tex_of(mat): return [k.data[0] for k in mat.kids if k.id in ('TEX', 'TEXA') and k.data[0]] if mat else []

# ---- textures (0x0046ed10, 0x00470020) ----
FMT = {0: ('rgb', 4), 1: ('rgba', 4), 2: ('palette', 1)}
def tdb(path):
    r = load(path)
    if r.id != 'LIST': raise Bad('not a list')
    return [k.data for k in r.kids]
def tdb_size(e):
    n, f, w, h = e[:4]; t = 0
    for _ in range(max(w, h).bit_length()): t += w * h * FMT[f][1]; w, h = max(1, w // 2), max(1, h // 2)
    return t + (1024 if f == 2 else 0)
def tdb_picture(dat, e, level=0):
    n, f, w, h, _, _, off = e; o = off
    for _ in range(level): o += w * h * FMT[f][1]; w, h = max(1, w // 2), max(1, h // 2)
    raw = dat[o:o + w * h * FMT[f][1]]
    if f == 2:
        pal = dat[off + tdb_size(e) - 1024:off + tdb_size(e)]; raw = b''.join(pal[4 * b:4 * b + 4] for b in raw)
    return w, h, f, raw

# ---- the others ----
def water(path):
    r = load(path)
    if r.id != 'WTCL': raise Bad('not water')
    n, x0, z0, x1, z1, bits = r.data
    if len(bits) != n * n // 8: raise Bad('bit map length')
    # Count the tree the way CWaterControl::BuildTree (0x00456740) makes it, with the 16-bit links it stores.
    count = 0; worst = 0; clash = 0; leaves = 0; rowb = n // 8
    sys.setrecursionlimit(10000)
    def build(x, y, size):
        nonlocal count, worst, clash, leaves
        idx = count; count += 1
        if size > 8:
            h = size // 2; ks = [build(x + h, y, h), build(x, y, h), build(x, y + h, h), build(x + h, y + h, h)]
            l = [k - idx if k else 0 for k in ks]; worst = max(worst, *l)
            if any(v >= 0xffff for v in l): clash += 1
            if not any(l): count -= 1; return 0
            return idx
        if not any(bits[(y + j) * rowb + x // 8] for j in range(8)): count -= 1; return 0
        leaves += 1; return idx
    build(0, 0, n)
    return dict(grid=n, area=(x0, z0, x1, z1), wet=sum(bin(b).count('1') for b in bits), nodes=count, leaves=leaves, largest_link=worst, links_over_65534=clash, node_room=int((n // 8) ** 2 * 1.4), bits=bits)

def bridge(path):     # LoadBridgeBounds 0x00433b70
    t = open(path).read().split(); p = 0
    def nx(f):
        nonlocal p
        p += 1; return f(t[p - 1])
    n = nx(int); pts = [(nx(float), nx(float), nx(float)) for _ in range(n)]
    sp = [[nx(int) for _ in range(nx(int))] for _ in range(nx(int))]
    if p != len(t): raise Bad(f'{len(t) - p} words left over')
    if any(not 0 <= i < n for s in sp for i in s): raise Bad('point number out of range')
    return pts, sp

def menu(path):       # tokenizer 0x004883a0: at most 50 words of 100 characters on a line
    out = []; depth = 0
    for no, l in enumerate(open(path, encoding='cp1252').read().splitlines(), 1):
        w = re.findall(r'"[^"]*"|[^ ,\t=()]+', l)
        if not w: continue
        if len(w) > 50 or any(len(x) > 100 for x in w): raise Bad(f'line {no} is over the tokenizer limits')
        depth += w.count('{') - w.count('}'); out.append((no, w))
    if depth: raise Bad('braces do not match')
    return out

def check_all(root):
    db = {}; res = []; fails = []
    def run(kind, fn, path):
        try: res.append((kind, os.path.relpath(path, root), fn(path)))
        except Exception as x: fails.append((kind, os.path.relpath(path, root), f'{type(x).__name__}: {x}'))
    def rd_iff(p):
        r = load(p); n = sum(1 for _ in r.walk()); return f'{r.id} {n} chunks'
    def rd_model(p):
        q, r, parts = model(p); return f'{q[8]} frames, {len(r.all("SMDL"))} parts, {len(parts)} meshes, {sum(len(x[2]) for x in parts)} vertices, {sum(len(x[3]) for x in parts) // 3} triangles'
    def rd_water(p): w = water(p); return ' '.join(f'{k}={v}' for k, v in w.items() if k != 'bits')
    def rd_tdb(p):
        es = tdb(p); size = os.path.getsize(re.sub(r'idx$', 'dat', p)); at = 0
        for e in sorted(es, key=lambda e: e[6]):
            if e[6] != at: raise Bad(f'{e[0]} starts at {e[6]}, expected {at}')
            at += tdb_size(e)
        if at != size: raise Bad(f'ends at {at}, file has {size}')
        return f'{len(es)} textures fill the {size} bytes of the .dat exactly'
    for d, _, fs in sorted(os.walk(root)):
        for f in sorted(fs):
            p = os.path.join(d, f); l = f.lower()
            if l.startswith('water_'): run('water', rd_water, p)
            elif l.endswith(('.iff', '.bct', '.fct')): run('iff', rd_iff, p)
            elif l.endswith('.meo'): run('model', rd_model, p)
            elif l.endswith('.mes'): run('spline', lambda q: f'{load(q).data[0]} values, {len(load(q).data[1])} keys', p)
            elif l.endswith('.mnu'): run('menu', lambda q: f'{len(menu(q))} lines', p)
            elif l == 'bridge.txt': run('bridge', lambda q: '%d points, %d spans' % tuple(map(len, bridge(q))), p)
            elif l == 'texturedb.idx': run('textures', rd_tdb, p)
    kinds = {}
    for k, *_ in res: kinds[k] = kinds.get(k, 0) + 1
    return res, fails, kinds

def main(a):
    if len(a) < 2: raise SystemExit(__doc__)
    k, p = a[0], a[1]
    if k == 'iff': show(load(p))
    elif k == 'spline':
        n, keys = load(p).data; print(n, 'values a key'); [print(x) for x in keys]
    elif k == 'model':
        q, r, parts = model(p); print('name %r file %r box %s frames %d frame %d' % (q[0], q[1], fmt(tuple(q[2:8])), q[8], q[9]))
        for n, m, v, i in parts: print(f'  part {n!r}: {len(v)} vertices, {len(i) // 3} triangles, textures {tex_of(m)}')
        if '--obj' in a:
            with open(a[a.index('--obj') + 1], 'w') as f:
                b = 1
                for j, (n, m, v, i) in enumerate(parts):
                    f.write(f'o {n or "part"}_{j}\n')
                    for x in v: f.write('v %g %g %g\nvn %g %g %g\nvt %g %g\n' % (*x[:6], x[10], 1 - x[11]))
                    for t in range(0, len(i), 3): f.write('f ' + ' '.join('%d/%d/%d' % ((i[t + o] + b,) * 3) for o in range(3)) + '\n')
                    b += len(v)
    elif k == 'water': print('\n'.join(f'{x}: {y if x != "bits" else len(y)}' for x, y in water(p).items()))
    elif k == 'bridge': a_, b = bridge(p); print(len(a_), 'points'); [print(*x) for x in a_]; print(len(b), 'spans'); [print(*x) for x in b]
    elif k == 'menu': [print(f'{n:4}', *w) for n, w in menu(p)]
    elif k == 'textures':
        es = tdb(p)
        if '--png' in a:
            from PIL import Image
            dat = open(a[2], 'rb').read(); out = a[a.index('--png') + 1]; flt = a[a.index('--png') + 2].upper() if len(a) > a.index('--png') + 2 else ''
            n = 0
            for e in es:
                if flt not in e[0].upper(): continue
                w, h, f, raw = tdb_picture(dat, e); im = Image.frombytes('RGBA', (w, h), raw)
                q = os.path.join(out, re.sub(r'[\\/:]+', '/', e[0]).replace('..', '_').lstrip('/') + '.png'); os.makedirs(os.path.dirname(q), exist_ok=True)
                (im if f == 1 else im.convert('RGB')).save(q); n += 1
            print(n, 'pictures')
        else:
            for e in es: print(f'{e[0]}  {FMT[e[1]][0]} {e[2]}x{e[3]} at {e[6]} ({tdb_size(e)} bytes)')
    elif k == 'all':
        res, fails, kinds = check_all(p)
        if '-v' in a: [print(*x, sep='\t') for x in res]
        print('read without error:', ', '.join(f'{v} {q}' for q, v in sorted(kinds.items())))
        print('failures:', len(fails)); [print(*x, sep='\t') for x in fails]
        return bool(fails)
    else: raise SystemExit(__doc__)
if __name__ == '__main__': sys.exit(main(sys.argv[1:]))
