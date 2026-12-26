#!/usr/bin/env python3
"""Decode the install script inside Setup.EXE (Wise Installation System) to readable text.

  python3 -I wise_script.py Setup.EXE OUT.txt [FILES.tsv] [--extract FOLDER] [--languages N]

An installer in more languages has every text once per language (--languages, counted by itself);
the listing shows the first. --extract writes the files, checked by their CRC-32, under the names of the script.

Standard library only. The opcode meanings come from the shape of the records and from what their
arguments say; the names of the f-numbers (built-in functions of WISE0132.DLL) are inferred and marked so.
Reading stops with an error at the first byte that no known record starts with.
"""
import os, re, struct, sys, zlib

def inflate(d, at):
    z = zlib.decompressobj(-15); parts = []; p = at; step = 256
    try:
        while not z.eof and p < len(d):
            parts.append(z.decompress(d[p:p + step])); p += step; step = 1 << 16
    except zlib.error: return None
    return (b''.join(parts), min(p, len(d)) - len(z.unused_data)) if z.eof else None

def find_script(d):
    at = 0
    while at < 0x100000:
        f = inflate(d, at)
        if f and d[f[1]:f[1] + 4] == struct.pack('<I', zlib.crc32(f[0])):
            if b'%MAINDIR%\\' in f[0]: return f[0]
            at = f[1] + 4
        else: at += 1
    raise SystemExit('no script found')

# These built-in functions, and a question box, open a block: with them every EndIf in the script has a partner.
OPENS = ('f12', 'f19', 'f31')
FN = {'f16': 'SetVariable', 'f9': 'ReadRegistryIntoVariable', 'f12': 'IfSystemConfiguration (inferred)', 'f19': 'IfFileExists (inferred)',
      'f23': 'IfTooLittleFreeSpace (inferred)', 'f29': 'SetStatusText (inferred)', 'f30': 'InstallDirectX (inferred)', 'f31': 'WhileWizardPages (inferred)'}
COND = {0: '==', 1: '!=', 2: 'contains', 3: 'does not contain', 8: '<', 9: '<', 10: 'not in?', 4: '==(4)', 5: '>', 6: '>=', 7: '<='}
ROOT = {0: 'HKCR', 1: 'HKCU', 2: 'HKLM', 3: 'HKU'}

class R:
    def __init__(s, d, p): s.d, s.p = d, p
    def u8(s): s.p += 1; return s.d[s.p - 1]
    def u16(s): return s.u8() | s.u8() << 8
    def u32(s): return s.u16() | s.u16() << 16
    def s(s):
        e = s.d.index(0, s.p); t = s.d[s.p:e].decode('cp1252', 'replace'); s.p = e + 1
        return t.replace('\r', '').replace('\n', '\\n')
    def texts(s): a = [s.s() for _ in range(s.languages)]; return a[0] if len(set(a)) == 1 else a[0] + ' | ' + ' | '.join(a[1:])

def depth_ok(n, at):
    if n < 0: raise SystemExit(f'EndIf without a start at 0x{at:x}')

def main():
    args = sys.argv[1:]; opt = {}
    for k in ('--extract', '--languages'):
        if k in args: i = args.index(k); opt[k] = args[i + 1]; del args[i:i + 2]
    d = open(args[0], 'rb').read(); c = find_script(d)
    first = c.index(b'Wizard...\0') + 10; runs = [len(m[0]) // len(m[1]) for m in re.finditer(rb'(0\x7f[A-Z_]+\x7f[^\0]*\0)\1*', c)]
    languages = int(opt.get('--languages') or max(set(runs), key=runs.count))
    # With one language the records follow the texts of the header. With more they start further on.
    starts = [first] if languages == 1 else [m.end() for m in re.finditer(rb'\0', c) if m.end() >= first]
    for start in starts:
        try:
            out, ind, files = read(c, start, languages)
            if len(files) > 9: break
        except (SystemExit, IndexError, ValueError, struct.error) as e: error = e
    else: raise error
    open(args[1], 'w').write('Install script of Setup.EXE, decoded by scripts/wise_script.py. Function names marked (inferred) are ours.\n\n' + '\n'.join(out) + '\n')
    if len(args) > 2:
        with open(args[2], 'w') as f:
            f.write('installed as\tsize\tdate\tcrc32\tflags\tstream start\tstream end\n')
            for x in files: f.write('\t'.join(map(str, x)) + '\n')
    if ind: print('blocks left open:', ind)
    print(len(c), 'bytes of script,', len(out), 'records,', len(files), 'files,', languages, 'language(s); read to the end')
    if '--extract' in opt: extract(d, files, opt['--extract'])

def extract(d, files, folder):
    # The streams follow each other; the numbers in the script count from the first one.
    known = next(x for x in files if x[1]); base = None
    for at in range(0, 0x200000):
        f = inflate(d, at + known[5]) if d[at + known[6] - 4:at + known[6]] == bytes.fromhex(known[3])[::-1] else None
        if f and len(f[0]) == known[1]: base = at; break
    if base is None: raise SystemExit('the files were not found')
    for name, size, _, crc, _, a, _ in files:
        data = inflate(d, base + a)[0] if size else b''
        if len(data) != size or size and '%08x' % zlib.crc32(data) != crc: raise SystemExit(f'{name}: damaged')
        path = os.path.join(folder, *[p for p in name.replace('%', '').split('\\') if p not in ('', '.', '..')]); os.makedirs(os.path.dirname(path), exist_ok=True)
        if os.path.exists(path) and open(path, 'rb').read() != data:
            path += '~%d' % a  # a second file for the same name: the script chooses, see OUT.txt
        open(path, 'wb').write(data)
    print(len(files), 'files written, all CRCs right')

def read(c, start, languages):
    r = R(c, start); r.languages = languages; out = []; ind = 0; files = []
    def w(t): out.append('  ' * ind + t)
    while r.p < len(c):
        at, op = r.p, r.u8()
        if op == 0x00:
            f, a, b, dt, tm, size = struct.unpack_from('<HIIHHI', c, r.p); extra = c[r.p + 18:r.p + 38]; crc, = struct.unpack_from('<I', c, r.p + 38)
            r.p += 42; name = r.s(); r.texts(); r.s()
            date = '%04d-%02d-%02d %02d:%02d' % (1980 + (dt >> 9), dt >> 5 & 15, dt & 31, tm >> 11, tm >> 5 & 63)
            ver = struct.unpack_from('<IIII', extra); vs = '%d.%d.%d.%d' % (extra[2] | extra[3] << 8, extra[0] | extra[1] << 8, extra[6] | extra[7] << 8, extra[4] | extra[5] << 8) if any(extra) else ''
            w(f'InstallFile {name}  ({size} bytes, {date}, crc32 {crc:08x}, flags 0x{f:04x})'); files.append((name, size, date, '%08x' % crc, '0x%04x' % f, a, b))
        elif op == 0x03: f = r.u8(); a = [(r.s(), r.s()) for _ in range(languages)]; w(f'MessageBox flags={f} title={a[0][0]!r} text={a[0][1]!r}'); ind += 1
        elif op == 0x06:
            hdr = c[r.p:r.p + 6]; r.p += 6; a, b, z = [(r.u32(), r.u32(), r.u32()) for _ in range(languages)][0]; r.u8()
            w(f'ShowPicture stream 0x{a:x}-0x{b:x}, {z} bytes, header {hdr.hex()}')
        elif op == 0x07: f = r.u8(); w(f'Execute flags={f} {r.s()} args={r.s()!r} folder={r.s()!r}')
        elif op == 0x08: k = r.u8(); ind -= 1; depth_ok(ind, at); w('EndIf' if k == 0 else 'EndWhile')
        elif op == 0x09:
            f = r.u8(); dll, fn, x, y = r.s(), r.s(), r.s(), r.s(); a = [r.s() for _ in range(languages)]
            args = a[0].split('\x7f')
            if not dll and fn == 'f16': w(f'Set {args[1]} = {args[2]!r}' + ('' if args[0] == '0' else f'  (mode {args[0]})'))
            elif not dll and fn == 'f9': w(f'ReadRegistry {args[1]} <- {ROOT.get(int(args[0]) & 3 if args[0] == "2" else 2, "?") if args[0]!="2" else "HKCU"}\\{args[2]} value {args[4]!r} default {args[3]!r}  (mode {args[0]})')
            elif fn == 'ShellLink': w(f'CreateShortcut {args[2]} -> {args[1]} args={args[3]!r} folder={args[4]!r}')
            else: 
                w(f'Call {dll or "built-in"}:{fn} [{FN.get(fn, "?")}] {args}')
                if not dll and fn in OPENS: ind += 1
        elif op == 0x0a:
            f = r.u8(); g = r.u8(); 
            key, val, name = r.s(), r.s(), r.s(); w(f'Registry {ROOT.get(f & 15, f)}\\{key}  {name or "(default)"} = {val!r}' + (f'  type {g}' if g else ''))
        elif op == 0x0b: f = r.u8(); w(f'DeleteFile {r.s()}')
        elif op == 0x0c: k = r.u8(); v = r.s(); x = r.s(); w(f'If {v} {COND.get(k, k)} {x!r}'); ind += 1
        elif op == 0x0d: ind -= 1; depth_ok(ind, at); w('Else'); ind += 1
        elif op == 0x04: f = r.u8(); w(f'ProgramManagerDDE {[r.s() for _ in range(languages)][0]}')
        elif op in (0x0f, 0x10): w('ProgramManagerGroup ' + ('begin' if op == 0x0f else 'end'))
        elif op == 0x11: w(f'CreateFolderOf {r.s()}')
        elif op == 0x12: f = r.u16(); r.p += 40; dst = r.s(); r.texts(); r.s(); src = r.s(); w(f'CopyLocalFile flags=0x{f:04x} {src} -> {dst}')
        elif op == 0x14: a, b, z = [(r.u32(), r.u32(), r.u32()) for _ in range(languages)][0]; w(f'DialogSet {r.s()} page {r.s()!r} (stream 0x{a:x}, {z} bytes)')
        elif op == 0x15: k = r.u8(); w(f'FileVersion {r.s()} <- {r.s()}')
        elif op == 0x17: k = r.u8(); r.u32(); w(f'PlaySound mode={k} {r.s()}  (inferred)')
        elif op == 0x18: w('EndOfInstallation'); 
        elif op == 0x1b: w('; ---- included script / section mark')
        elif op == 0x1c: w(f'AddToInstallLog {r.s()}')
        elif op == 0x1e: k = r.u8(); r.p += 1; w(f'InstallLog mode={k}')
        elif op in (0x16,): w(f'TempFileName {r.s()}')
        else: raise SystemExit(f'unknown record 0x{op:02x} at 0x{at:x}: {c[at-30:at+60]!r}\nlast: ' + '\n'.join(out[-5:]))
    return out, ind, files

if __name__ == "__main__": main()
