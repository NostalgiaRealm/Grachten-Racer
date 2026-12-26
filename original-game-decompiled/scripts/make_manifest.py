#!/usr/bin/env python3
"""Path, size and SHA-256 of every original input file: the installed game and the unpacked CD.

  python3 -I make_manifest.py WORK_FOLDER MANIFEST.tsv          write
  python3 -I make_manifest.py WORK_FOLDER MANIFEST.tsv --check  compare, exit 1 on a difference
"""
import hashlib, os, sys
work, out = sys.argv[1:3]
rows = ['path\tsize\tsha256']
for top in ('installed', 'disc'):
    found = []
    for d, _, fs in os.walk(os.path.join(work, top)):
        found += [os.path.join(d, f) for f in fs]
    for p in sorted(found):
        h = hashlib.sha256(); n = 0
        with open(p, 'rb') as f:
            while b := f.read(1 << 20): h.update(b); n += len(b)
        rows.append(f'{os.path.relpath(p, work).replace(os.sep, "/")}\t{n}\t{h.hexdigest()}')
if '--check' in sys.argv:
    old = set(open(out).read().split('\n')[1:]) - {''}; new = set(rows[1:])
    for r in sorted(old ^ new): print('only in manifest:' if r in old else 'only on disk:', r)
    print(len(new), 'files,', len(old ^ new), 'differing lines'); sys.exit(old != new)
open(out, 'w').write('\n'.join(rows) + '\n'); print(len(rows) - 1, 'files')
