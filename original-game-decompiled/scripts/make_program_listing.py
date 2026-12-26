#!/usr/bin/env python3
"""Make functions.tsv, imports.txt, disassembly.asm and decompiled-*.c for SoftDrv.dll,
softdrv2.dll or Check.exe.

  toolchain/venv/bin/python -I make_program_listing.py PROGRAM GHIDRA_BASE NAMES OUT CRT_START [CRT_START2]

GHIDRA_BASE.c / .tsv is the Ghidra export: blocks that start with "//@@ addr name", and
addr/size/name/source/callers/comment. Code at CRT_START and above is library code. Needs capstone, pefile.
"""
import bisect, datetime, os, re, sys
import capstone, pefile

prog, gh, names_f, out = sys.argv[1:5]
CRT = int(sys.argv[5], 16)
pe = pefile.PE(prog); base = pe.OPTIONAL_HEADER.ImageBase; mem = pe.get_memory_mapped_image()
os.makedirs(out, exist_ok=True)
names = {}
for l in open(names_f):
    if l.strip() and l[0] != '#':
        a, n, e = l.split(None, 2); names[int(a, 16)] = (n, e.strip())
rows = {}
for l in open(gh + '.tsv'):
    p = l.rstrip('\n').split('\t')
    try: a = int(p[0], 16)
    except ValueError: continue
    rows[a] = (int(p[1]), p[2], p[3] if len(p) > 3 else '')
imp = {i.address: (d.dll.decode(), (i.name or b'#%d' % (i.ordinal or 0)).decode()) for d in pe.DIRECTORY_ENTRY_IMPORT for i in d.imports}
text = next(s for s in pe.sections if s.Name.startswith(b'.text'))
lo, hi = base + text.VirtualAddress, base + text.VirtualAddress + text.Misc_VirtualSize
# Functions that only a table reaches: every dword in the data sections that points at a 16-aligned
# address in the code right after padding.
tab = {}
for s in pe.sections:
    if s is text or s.Name.startswith((b'.rsrc', b'.reloc')): continue
    d = mem[s.VirtualAddress:s.VirtualAddress + s.Misc_VirtualSize]
    for o in range(0, len(d) - 3, 4):
        v = int.from_bytes(d[o:o + 4], 'little')
        if lo <= v < hi and (v % 16 == 0) and mem[v - base - 1] in (0x90, 0xcc, 0xc3, 0) and v not in rows:
            tab.setdefault(v, base + s.VirtualAddress + o)
starts = sorted(set(rows) | set(tab) | set(names))
def nm(a):
    if a in names: return names[a][0]
    if a in rows and not rows[a][1].startswith(('FUN_', 'thunk_FUN')): return rows[a][1]
    return 'sub_%08x' % a
md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32); md.skipdata = True
def cstr(v):
    if not hi <= v < base + len(mem): return None
    m = re.match(rb'[\x20-\x7e\r\n\t]{4,}\0', mem[v - base:v - base + 200])
    return m and m.group()[:-1].decode()
sizes = {}
with open(out + '/disassembly.asm', 'w') as f:
    f.write(f'; {os.path.basename(prog)}: address-labelled disassembly made by scripts/make_program_listing.py (capstone).\n'
            '; Names are ours unless functions.tsv says otherwise. The library code is left out: see functions.tsv.\n')
    ends = starts + [hi]
    for k, a in enumerate(starts):
        e = ends[k + 1]
        if a >= CRT: continue
        code = mem[a - base:e - base].rstrip(b'\x90\xcc')
        sizes[a] = len(code)
        f.write(f'\n; ---- {nm(a)}  0x{a:08x}, {len(code)} bytes' + (f', reached through the table entry at 0x{tab[a]:08x}' if a in tab else '') + '\n')
        for i in md.disasm(code, a):
            note = ''
            for h in re.findall(r'0x([0-9a-f]{6,8})', i.op_str):
                v = int(h, 16)
                if v in imp: note = '%s!%s' % imp[v]
                elif i.mnemonic in ('call', 'jmp') and v in sizes or v in rows or v in tab: note = nm(v)
                elif cstr(v): note = repr(cstr(v))[:100]
            f.write(f'{i.address:08x}  {i.mnemonic:<8}{i.op_str}' + (f'   ; {note}' if note else '') + '\n')
with open(out + '/functions.tsv', 'w') as f:
    f.write('address\tsize\tpart\tname\tname_source\n')
    for a in starts:
        part = 'program' if a < CRT else 'library'
        src = 'ours (%s)' % names[a][1] if a in names else ('Ghidra library match' if not nm(a).startswith('sub_') else 'none')
        f.write(f'0x{a:08x}\t{sizes.get(a) or rows.get(a, (0,))[0]}\t{part}\t{nm(a)}\t{src}\n')
with open(out + '/imports-exports.txt', 'w') as f:
    h = pe.FILE_HEADER
    f.write(f'{os.path.basename(prog)}\nimage base 0x{base:08x}\nentry point 0x{base + pe.OPTIONAL_HEADER.AddressOfEntryPoint:08x}\n'
            f'link time {datetime.datetime.fromtimestamp(h.TimeDateStamp, datetime.timezone.utc):%Y-%m-%d %H:%M:%S} UTC\nsections\n')
    for s in pe.sections: f.write(f'  {s.Name.rstrip(bytes(1)).decode():8} 0x{base + s.VirtualAddress:08x} size 0x{s.Misc_VirtualSize:x} raw 0x{s.SizeOfRawData:x}\n')
    f.write('exports\n')
    for x in getattr(pe, 'DIRECTORY_ENTRY_EXPORT', None).symbols if hasattr(pe, 'DIRECTORY_ENTRY_EXPORT') else []:
        f.write(f'  {x.ordinal} {x.name.decode()} 0x{base + x.address:08x}\n')
    f.write('imports\n')
    for a in sorted(imp): f.write('  0x%08x %s!%s\n' % (a, *imp[a]))
blocks = re.split(r'(?m)^(?=//@@ )', open(gh + '.c').read())
def rename(t):
    return re.sub(r'\bFUN_([0-9a-f]{8})\b', lambda m: nm(int(m.group(1), 16)), t)
HEAD = '''/* GENERATED: output of Ghidra 12.1.4's decompiler for %s, not hand-written source and not compilable as is.
   Function names come from scripts/names/ (ours, see functions.tsv); variable names and types are the decompiler's.
   Check a detail against disassembly.asm before relying on it. */
'''
n = {'program': 0, 'library': 0}
fs = {'program': open(out + '/decompiled-program.c', 'w')}
fs['program'].write(HEAD % os.path.basename(prog))
for b in blocks:
    m = re.match(r'//@@ ([0-9a-f]+)', b)
    if not m: continue
    a = int(m.group(1), 16); part = 'program' if a < CRT else 'library'; n[part] += 1
    if part in fs: fs[part].write('\n' + rename(b).replace('//@@ %s' % m.group(1), '// 0x%08x' % a, 1))
print(os.path.basename(prog), 'functions', len(starts), 'program', sum(a < CRT for a in starts), 'only via tables', len(tab), 'decompiled', n)
