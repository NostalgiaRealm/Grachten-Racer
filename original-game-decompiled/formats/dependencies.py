#!/usr/bin/env python3
"""Which data file needs which others: writes dependencies.json.

  python3 -I dependencies.py INSTALL_FOLDER SRC_FOLDER OUT.json

Follows the file names in GameInfo, stages, sceneries, levels, models, boats and particle effects,
the game's texture search (0x00475a80: the folder in use, then Media\\Textures) and, for files the code names
itself, the string literals in the decompiled source (without the level editor).
"""
import json, os, re, sys
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import grread as g

root, src, out = sys.argv[1:4]
real = {}
for d, _, fs in os.walk(root):
    for f in fs: r = os.path.relpath(os.path.join(d, f), root).replace(os.sep, '\\'); real[r.upper()] = r
tdb = {e[0].upper(): e for e in g.tdb(os.path.join(root, 'Media/Texturedb.idx'))}
norm = lambda p: re.sub(r'\\+', r'\\', p.replace('/', '\\')).strip('\\').upper()
folder = lambda p: norm(p).rsplit('\\', 1)[0]
opn = lambda p: os.path.join(root, real[norm(p)].replace('\\', os.sep))
files, missing, tex_missing, alpha_inside = {}, {}, {}, set()
def key(p): return real.get(norm(p), p.replace('/', '\\')).replace('\\', '/')
def rec(p): return files.setdefault(key(p), dict(kind='', needs=[], textures=[]))
def need(p, q):
    if not q: return
    k = key(q)
    if k not in rec(p)['needs']: rec(p)['needs'].append(k)
    if norm(q) not in real: missing.setdefault(k, set()).add(key(p)); return
    visit(q)
def texture(p, name, fold):
    if not name: return
    base = name.replace('/', '\\').rsplit('\\', 1)[-1].upper()
    for c in (fold + '\\' + base, 'MEDIA\\TEXTURES\\' + base):
        if c in tdb or c in real:
            if c not in rec(p)['textures']: rec(p)['textures'].append(c)
            return c
    tex_missing.setdefault(base, set()).add(key(p))
def mats(p, chunk, fold):
    for c in chunk.walk():
        if c.id == 'MATR':
            c1, a1 = c.get('TEX'), c.get('TEXA'); found = texture(p, c1.data[0], fold) if c1 else None
            if a1 and a1.data[0]:
                # the texture file holds colour and alpha together (format rgba); a separate alpha picture is then not in it
                if found in tdb and tdb[found][1] == 1: alpha_inside.add(found)
                else: texture(p, a1.data[0], fold)
seen = set()
def visit(p):
    n = norm(p)
    if n in seen or n not in real: return
    seen.add(n); r = rec(p); f = folder(p); l = n.lower()
    if l.endswith('.wav'): r['kind'] = 'sound'; return
    if l.endswith('.meo'):
        r['kind'] = 'model'; text = open(opn(p), 'rb').read()
        if text[:4] == b'ME00': [texture(p, m.decode('latin1'), f) for m in re.findall(rb'(?:Texture|Alpha)Filename\s*"([^"]*)"', text)]  # London has these
        else: mats(p, g.load(opn(p)), f)
        st = n[:-4] + '_ST.IFF'
        if st in real: r['needs'].append(key(st)); files.setdefault(key(st), dict(kind='sphere tree', needs=[], textures=[])); seen.add(st)
        return
    if l.endswith(('.mnu', '.mpg', '.mes')) or l.endswith('bridge.txt') or 'water_' in l: r['kind'] = 'data'; return
    if not l.endswith(('.iff', '.bct', '.fct')): return
    c = g.load(opn(p)); r['kind'] = {'STAG': 'stage', 'SCEN': 'scenery', 'LVL': 'level', 'BTCL': 'boat', 'FLCL': 'floating object', 'PTCL': 'particle effect',
        'LINK': 'path', 'CBND': 'canal bounds', 'GINF': 'game info', 'AUSS': 'sound settings', 'LIST': 'names'}.get(c.id, c.id)
    if c.id == 'PTCL': mats(p, c, f)
    elif c.id == 'BTCL':
        for k in c.walk():
            if k.id in ('MSND', 'NAME'): need(p, k.data[0])
    elif c.id == 'FLCL': need(p, c.get('NAME').data[0])
    elif c.id == 'LVL':
        mats(p, c, f); nm = f + '\\NAMES.IFF'
        if nm in real: need(p, nm)
        else: missing.setdefault(key(nm), set()).add(key(p))
    elif c.id in ('SCEN', 'STAG'):
        for k in c.kids:
            if k.id in ('LVFN', 'CBFN', 'BBFN'): need(p, k.data[0])
            elif k.id == 'WFN': [need(p, x) for x in k.data]
            elif k.id == 'STSC':
                need(p, k.data[0]); need(p, k.data[13]); q = key(k.data[0])
                x = r.setdefault('placed', {}).setdefault(q, dict(count=0, levels=[])); x['count'] += 1
                if k.data[15] not in x['levels']: x['levels'].append(k.data[15])
            elif k.id == 'AISC': [need(p, x) for x in k.data]
            elif k.id == 'SKY':
                sky = norm(k.data[0]); f = folder(k.data[0]); side = next((s for s in ('FRONT.BMP', 'BACK.BMP', 'RIGHT.BMP', 'LEFT.BMP', 'TOP.BMP', 'BOTTOM.BMP') if sky.endswith(s)), None)
                for s in ('FRONT', 'BACK', 'RIGHT', 'LEFT', 'TOP', 'BOTTOM'): texture(p, sky[:-len(side)].rsplit('\\', 1)[-1] + s + '.BMP', f)
            elif k.id == 'LENS': mats(p, k, f)
        if c.id == 'STAG':
            path = folder(p) + '\\path.iff'
            if norm(path) in real: need(p, path)
            else: missing.setdefault(key(path), set()).add(key(p))
            texture(p, 'IN_GAME_KAART.BMP', folder(p))
        else: texture(p, 'IN_GAME_KAART.BMP', folder(p))
# GameInfo
gi = 'Media\\GameInfo.iff'; info = g.load(opn(gi)); rec(gi)['kind'] = 'game info'; seen.add(norm(gi)); tracks, chars, champs = [], [], []
def links(c, kind): return [k for k in c.walk() if k.id == kind and k.group]
for c in links(info, 'GCHR'):
    d = dict(name=c.get('NAME').data[0], description=c.get('DESC').data, speed_acceleration_steering=c.get('PROP').data, boat=key(c.get('GMOB').data[0]), menu_boat=key(c.get('MNOB').data[6]), menu_character=key(c.get('CHOB').data[6]))
    chars.append(d); [need(gi, d[k]) for k in ('boat', 'menu_boat', 'menu_character')]
for grp in info.kids:
    for c in [k for k in grp.walk() if k.id == 'GCHM']:
        if grp.id not in ('GCHL', 'SSEE', 'EEGG'): continue
        m = c.get('MNOB'); ch = dict(group=grp.id, name=c.get('NAME').data[0], menu_model=key(m.data[6]) if m else None, tracks=[]); champs.append(ch)
        if m: need(gi, m.data[6])
        for t in [k for k in c.walk() if k.id == 'GTRK']:
            d = dict(name=t.get('NAME').data[0], menu_model=key(t.get('MNOB').data[6]), scenery=key(t.get('SCFN').data[0]), stage=key(t.get('STFN').data[0]))
            [need(gi, d[k]) for k in ('menu_model', 'scenery', 'stage')]; tracks.append(d); ch['tracks'].append(d['name'])
# names in the code
code = {}
for d, _, fs in os.walk(src):
    for f in sorted(fs):
        if not f.endswith(('.cpp', '.h')) or f.startswith('leveleditor'): continue
        for no, line in enumerate(open(os.path.join(d, f), errors='replace'), 1):
            for m in re.finditer(r'"((?:[^"\\]|\\.)*\.(?:meo|wav|iff|bmp|fct|bct|mes|mnu|mpg))"', line.split('//')[0], re.I):
                n = m[1].replace('\\\\', '\\'); names = [n % i for i in range(2 if 'Small' in n else 3)] if '%d' in n else [n]   # boatcontrol.cpp:138-150
                for q in names: code.setdefault(q, []).append(f'{f}:{no}')
by_code = []
for n in code:
    if n.lower().endswith('.bmp'): continue
    if len(n.replace('/', '\\').strip('\\').split('\\')) > 2:
        k = 'Media/Movies' in n; ok = norm(n) in real; by_code.append(dict(file=key(n), at=code[n], present=ok or k)); visit(n)
        if not ok and not k: missing.setdefault(key(n), set()).update(code[n])
fixed_tex = {}
for n in code:
    if n.lower().endswith('.bmp'):
        b = n.replace('/', '\\').rsplit('\\', 1)[-1].upper(); hits = [t for t in list(tdb) if t.rsplit('\\', 1)[-1] == b]
        fixed_tex[n] = dict(at=code[n], found_as=hits)
used_t = {t for r in files.values() for t in r['textures']} | {t for v in fixed_tex.values() for t in v['found_as']}
def closure(ks):
    s, todo = set(), list(ks)
    while todo:
        k = todo.pop()
        if k in s: continue
        s.add(k); todo += files.get(k, {}).get('needs', [])
    return s
for t in tracks:
    c = sorted(closure([t['scenery'], t['stage']])); tx = sorted({x for k in c for x in files.get(k, {}).get('textures', [])})
    t['files'] = c; t['textures'] = tx
    t['texture_bytes'] = sum(g.tdb_size(tdb[x]) for x in tx if x in tdb); t['file_bytes'] = sum(os.path.getsize(opn(k)) for k in c if norm(k) in real)
unused = sorted(real[k].replace('\\', '/') for k in real if k not in seen and k.startswith('MEDIA\\'))
json.dump(dict(
    about='made by formats/dependencies.py; texture names are keys of Texturedb.idx; "tracks" lists everything a track needs besides the boats, pick-ups, effects and menu files that the code names itself (by_code)',
    championships=champs, tracks=tracks, characters=chars, files=files, by_code=by_code, textures_named_in_code=fixed_tex,
    textures_with_alpha_inside=sorted(alpha_inside),
    missing_files={k: sorted(v) for k, v in sorted(missing.items())}, textures_not_found={k: sorted(v) for k, v in sorted(tex_missing.items())},
    files_nothing_names=unused, textures_nothing_names=sorted(set(tdb) - used_t)), open(out, 'w'), indent=1)
print(len(files), 'files', len(tracks), 'tracks', len(chars), 'characters')
for c in champs: print(c)
print('missing', {k: sorted(v)[:3] for k, v in missing.items()}); print('tex missing', {k: sorted(v)[:3] for k, v in tex_missing.items()})
print('unused files', unused); print('unused tex', len(set(tdb) - used_t), sorted(set(tdb) - used_t))
for t in tracks: print(t['name'], t['stage'], len(t['files']), len(t['textures']), t['texture_bytes'], t['file_bytes'])
