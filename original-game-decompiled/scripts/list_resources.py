#!/usr/bin/env python3
"""List the resources of the game's executables readably.

  toolchain/venv/bin/python -I list_resources.py OUT_FOLDER GAMESTRINGS_CPP SOUND_CPP SRC_FOLDER PROGRAM...

Writes OUT/<program>.txt, icons and bitmaps as PNG in OUT/<program>/, and OUT/game-strings.tsv. Needs pefile, pillow.
"""
import io, os, re, struct, sys
import pefile
from PIL import Image
TYPES = {1: 'cursor', 2: 'bitmap', 3: 'icon', 4: 'menu', 5: 'dialog', 6: 'string table', 9: 'accelerators', 12: 'cursor group', 14: 'icon group', 16: 'version'}
CLS = {0x80: 'Button', 0x81: 'Edit', 0x82: 'Static', 0x83: 'ListBox', 0x84: 'ScrollBar', 0x85: 'ComboBox'}

def sz(d, p):
    v, = struct.unpack_from('<H', d, p)
    if v == 0: return '', p + 2
    if v == 0xffff: return '#%d' % struct.unpack_from('<H', d, p + 2), p + 4
    e = p
    while d[e:e + 2] != b'\0\0': e += 2
    return d[p:e].decode('utf-16le'), e + 2

def dialog(d):
    if struct.unpack_from('<HH', d) == (1, 0xffff):
        _, _, help_, ex, st, n, x, y, w, h = struct.unpack_from('<HHIIIHhhhh', d); p = 26; isex = True
    else:
        st, ex, n, x, y, w, h = struct.unpack_from('<IIHhhhh', d); p = 18; isex = False
    menu, p = sz(d, p); cls, p = sz(d, p); title, p = sz(d, p); font = ''
    if st & 0x40:
        size, = struct.unpack_from('<H', d, p); p += 6 if isex else 2
        f, p = sz(d, p); font = f'{f} {size}'
    out = [f'dialog{"ex" if isex else ""} title={title!r} position {x},{y} size {w}x{h} style 0x{st:08x} exstyle 0x{ex:08x} font {font!r} menu={menu!r} class={cls!r}']
    for _ in range(n):
        p = (p + 3) & ~3
        if isex: _, ex, st, x, y, w, h, i = struct.unpack_from('<IIIhhhhI', d, p); p += 24
        else: st, ex, x, y, w, h, i = struct.unpack_from('<IIhhhhH', d, p); p += 18
        c, p = sz(d, p); t, p = sz(d, p); k, = struct.unpack_from('<H', d, p); p += 2 + k
        if c.startswith('#'): c = CLS.get(int(c[1:]), c)
        out.append(f'    {c:10} id {i if i != 0xffff and i != 0xffffffff else -1:6} at {x},{y} size {w}x{h} style 0x{st:08x} text={t!r}')
    return out

def dib_to_png(d, path, icon=False):
    hs, w, h, pl, bpp, comp, sz_, _, _, used = struct.unpack_from('<IiiHHIIiiI', d)
    pal = (used or (1 << bpp if bpp <= 8 else 0)) * 4
    if icon:
        ic = struct.pack('<HHH', 0, 1, 1) + struct.pack('<BBBBHHII', w & 255, (h // 2) & 255, 0, 0, pl, bpp, len(d), 22) + d
        im = Image.open(io.BytesIO(ic)).convert('RGBA')
    else: im = Image.open(io.BytesIO(b'BM' + struct.pack('<IHHI', 14 + len(d), 0, 0, 14 + hs + pal) + d))
    im.save(path); return f'{w}x{h // 2 if icon else h} {bpp} bit'

def main():
    out, gs, snd, src = sys.argv[1:5]; os.makedirs(out, exist_ok=True)
    for prog in sys.argv[5:]:
        pe = pefile.PE(prog); n = os.path.basename(prog); L = [n, '']
        if hasattr(pe, 'DIRECTORY_ENTRY_RESOURCE'):
            for t in pe.DIRECTORY_ENTRY_RESOURCE.entries:
                for e in t.directory.entries:
                    for l in e.directory.entries:
                        s = l.data.struct; d = pe.get_data(s.OffsetToData, s.Size); name = str(e.name or e.id)
                        L.append(f'{TYPES.get(t.id, t.id)} {name}, language 0x{l.data.lang | l.data.sublang << 10:04x}, {s.Size} bytes')
                        sub = os.path.join(out, n)
                        if t.id == 5: L += ['  ' + x for x in dialog(d)]
                        elif t.id in (2, 3):
                            os.makedirs(sub, exist_ok=True); fn = f'{TYPES[t.id]}-{name}-{l.data.lang}.png'
                            L.append('  ' + dib_to_png(d, os.path.join(sub, fn), t.id == 3) + f', saved as {n}/{fn}')
                        elif t.id == 6:
                            p = 0
                            for k in range(16):
                                m, = struct.unpack_from('<H', d, p); p += 2
                                if m: L.append(f'    {(int(name) - 1) * 16 + k}: {d[p:p + 2 * m].decode("utf-16le")!r}'); p += 2 * m
                        elif t.id == 14: L += ['    icon %d: %dx%d %d bit' % (x[7], x[0], x[1], x[5]) for x in struct.iter_unpack('<BBBBHHIH', d[6:])]
                        elif t.id == 16:
                            for fi in pe.FileInfo or []:
                                for x in fi:
                                    if hasattr(x, 'StringTable'):
                                        for st in x.StringTable: L += [f'    {k.decode()}: {v.decode("latin1")!r}' for k, v in st.entries.items()]
        else: L.append('no resources')
        L += ['', 'printing-related imports: ' + (', '.join(sorted((i.name or b'?').decode() for d in getattr(pe, 'DIRECTORY_ENTRY_IMPORT', []) for i in d.imports if d.dll.lower().startswith(b'winspool') or (i.name or b'') in (b'StartDocA', b'EndDoc', b'StartPage', b'EndPage', b'PrintDlgA', b'Escape', b'AbortDoc', b'SetAbortProc'))) or 'none')]
        open(os.path.join(out, n + '.txt'), 'w').write('\n'.join(L) + '\n')
    # game strings: the engine's English defaults, then the Dutch texts put over them
    def table(f):
        t = open(f).read(); r = {}
        for m in re.finditer(r'SetString\((\d+),\s*((?:"(?:[^"\\]|\\.)*"\s*)+)\)', t):
            s = ''.join(re.findall(r'"((?:[^"\\]|\\.)*)"', m[2]))
            s = re.sub(r'\\([0-7]{1,3})', lambda x: chr(int(x[1], 8)), s).replace('\\"', '"').replace('\\\\', '\\'); r[int(m[1])] = s
        return r
    nl, en = table(gs), table(snd); use = {}
    for root, _, fs in os.walk(src):
        for f in fs:
            if f in ('gamestrings.cpp', 'sound.cpp') or not f.endswith(('.cpp', '.h')): continue
            for no, line in enumerate(open(os.path.join(root, f), errors='replace'), 1):
                line = line.split('//')[0]
                for m in re.finditer(r'(?<![\w.])(\d{1,5}|0x[0-9a-fA-F]+)(?![\w.])', line):
                    v = int(m[1], 0)
                    if v in nl and (v >= 10000 or 'GetString' in line or 'g_stringTable' in line or 'Dlg' in f or 'dialog' in f): use.setdefault(v, []).append(f'{f}:{no}')
    with open(os.path.join(out, 'game-strings.tsv'), 'w') as f:
        f.write("id\tDutch text ('#' = new line)\tengine's English default\tnumber found in source at\n")
        for i in sorted(set(nl) | set(en)): f.write(f'{i}\t{nl.get(i, "")}\t{en.get(i, "")}\t{" ".join(use.get(i, [])[:6]) or "-"}\n')
    print(len(nl), 'Dutch', len(en), 'English', [i for i in sorted(nl) if i not in use])
main()
