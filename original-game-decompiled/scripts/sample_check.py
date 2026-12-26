#!/usr/bin/env python3
"""Choose sample functions (fixed seed, spread by size and source file) and print each one's source next to
its disassembly from GrachtenRacer.exe, for checking by eye.

  toolchain/venv/bin/python -I sample_check.py EXE DECOMP_FOLDER list
  toolchain/venv/bin/python -I sample_check.py EXE DECOMP_FOLDER show FROM TO
"""
import os, random, re, struct, sys
import capstone, pefile
exe, dec, cmd = sys.argv[1:4]
src = {}; names = {}
for d, _, fs in sorted(os.walk(dec + '/src')):
    for f in sorted(fs):
        if not f.endswith(('.cpp', '.h', '.c')): continue
        L = open(os.path.join(d, f), errors='replace').read().split('\n')
        for i, l in enumerate(L):
            m = re.match(r'\s*// (FUNCTION|TEMPLATE|STUB|SYNTHETIC|LIBRARY): GRACHTEN 0x([0-9a-f]+)', l)
            if not m: continue
            a = int(m[2], 16); j = i + 1
            while j < len(L) and (L[j].strip().startswith('//') or not L[j].strip()): j += 1
            nm = re.sub(r'\s*//.*', '', L[j]).strip() if j < len(L) else ''
            names.setdefault(a, (re.findall(r'([~\w:]+)\s*\(', nm) or [L[i + 1].strip('/ ') if i + 1 < len(L) else '?'])[0])
            if m[1] == 'FUNCTION' and f.endswith('.cpp') and '{' in ''.join(L[j:j + 8]):
                e = j
                while e < len(L) and L[e] != '}': e += 1
                src[a] = (os.path.relpath(os.path.join(d, f), dec + '/src'), j + 1, L[j:e + 1])
size = {}
for l in open(dec + '/data/functions.csv'):
    p = re.split(r'[|,;\t]', l.strip())
    try: size[int(p[0], 16)] = int(p[1], 0)
    except (ValueError, IndexError): pass
rnd = random.Random(20001017); pick = []
for lo, hi, n in ((24, 200, 36), (200, 500, 17), (500, 1100, 7)):
    c = sorted(a for a in src if lo <= size.get(a, 0) < hi); rnd.shuffle(c); used = {src[a][0] for a in pick}; k = 0
    for a in c:
        if k < n and src[a][0] not in used: pick.append(a); used.add(src[a][0]); k += 1
    for a in c:
        if k < n and a not in pick: pick.append(a); k += 1
if cmd == 'list':
    for i, a in enumerate(pick): print(i, '0x%08x' % a, size[a], src[a][0], src[a][1], names[a])
    sys.exit()
pe = pefile.PE(exe, fast_load=True); pe.parse_data_directories([1]); m = pe.get_memory_mapped_image(); b = pe.OPTIONAL_HEADER.ImageBase
imp = {i.address: (i.name or b'?').decode() for d in pe.DIRECTORY_ENTRY_IMPORT for i in d.imports}
md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
def note(i):
    o = []
    for h in re.findall(r'0x([0-9a-f]{6})\b', i.op_str):
        v = int(h, 16)
        if v in imp: o.append(imp[v])
        elif v in names: o.append(names[v])
        elif 0 < v - b < len(m) and i.mnemonic not in ('call',) and not i.mnemonic.startswith('j'):
            r = re.match(rb'[\x20-\x7e]{3,}\0', m[v - b:v - b + 80])
            if r: o.append(repr(r[0][:-1].decode()))
            elif i.mnemonic.startswith('f'): o.append('%g' % struct.unpack_from('<d' if 'qword' in i.op_str else '<f', m, v - b)[0])
    return ' ;' + ','.join(o) if o else ''
for a in pick[int(sys.argv[4]):int(sys.argv[5])]:
    f, n, t = src[a]; print(f'\n#### {pick.index(a)} 0x{a:08x} {size[a]} bytes {f}:{n}'); print('\n'.join(re.sub(r'\s*//.*', '', x) for x in t))
    s = ''
    for i in md.disasm(m[a - b:a - b + size[a]], a):
        x = i.op_str.replace('dword ptr ', '').replace(' + ', '+').replace(' - ', '-').replace('byte ptr ', 'b').replace(', ', ',')
        if i.mnemonic in ('nop', 'push', 'pop') and re.fullmatch(r'e?(bx|bp|si|di)', x): continue
        s += f'{i.address & 0xfff:x} {i.mnemonic} {x}{note(i)} | '
    print(s)
