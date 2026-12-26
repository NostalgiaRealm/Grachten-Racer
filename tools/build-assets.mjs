// Puts the files of the game in packs for the page: build/data/<edition>.json says where each
// file and each texture is, and build/data/packs/ has them, once for all editions.
//   node tools/build-assets.mjs [edition...]
// Which screen needs what follows from the folders (groupOf); source/engine/engine.js has the
// screens. A file that a screen reads outside its groups is a "MISS" there, and fails the checks.
import { createHash } from 'node:crypto';
import { existsSync, mkdirSync, readdirSync, readFileSync, rmSync, statSync, writeFileSync } from 'node:fs';
import { join, relative } from 'node:path';
import { gzip } from 'node:zlib';
import { promisify } from 'node:util';
import { encodeSound, encodeTexture } from '../source/engine/codec.js';

const root = join(import.meta.dirname, '..');
const out = join(root, 'build/data');
const editions = JSON.parse(readFileSync(join(root, 'tools/editions.json')));
const wanted = process.argv.slice(2).length ? process.argv.slice(2) : Object.keys(editions);
const LARGEST = 4 * 1024 * 1024; // of a pack, before gzip

const hash = (data) => createHash('sha256').update(data).digest('hex').slice(0, 16);

function* walk(folder) {
  for (const entry of readdirSync(folder, { withFileTypes: true })) {
    const path = join(folder, entry.name);
    if (entry.isDirectory()) yield* walk(path);
    else yield path;
  }
}

/** The files of an edition by the names of the engine: capitals, from the game's folder. */
function readFiles(edition) {
  const files = new Map();
  for (const folder of edition.folders) {
    for (const path of walk(join(root, folder))) {
      const name = relative(join(root, folder), path).toUpperCase();
      if (name.startsWith('MEDIA/') && !files.has(name)) files.set(name, path);
    }
  }
  return files;
}

/** The entries of TextureDB.idx, which is a text: { name, format, width, height, offset }. */
export function readTextureIndex(data) {
  return [...data.toString('latin1').matchAll(/TDBE\s*\{\s*"([^"]*)"\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s*\}/g)]
    .map(([, name, ...numbers]) => {
      const [format, width, height, , , offset] = numbers.map(Number);
      return { name, format, width, height, offset };
    });
}

/** The models of the cities in the menus are in the folders of the cities. */
const isMenuModel = (name) => /\/LOCATIONS\/.*(SELECT\d?|\/MENU_\w+)\.MEO$/.test(name.replaceAll('\\', '/').toUpperCase());

/** The folder of a film, and the end of a name: only one language needs it. */
const MOVIE_LANGUAGE = { NL: 'dutch', DE: 'german', UK: 'english', FR: 'french', SP: 'spanish', IT: 'italian' };

/** What needs a file, or a texture by the file it was made from; "core german" is only for German. */
export function groupOf(name) {
  const language = /_(dutch|german|english|french|spanish|italian)\.\w+$/i.exec(name)?.[1].toLowerCase();
  return language ? `${groupOfAll(name)} ${language}` : groupOfAll(name);
}

function groupOfAll(name) {
  const folder = name.replaceAll('\\', '/').toUpperCase().split('/');
  if (folder[0] !== 'MEDIA') return 'core';
  if (isMenuModel(name)) return 'menu';
  switch (folder[1]) {
    case 'MOVIES':
      if (folder.length > 3) return `intro ${MOVIE_LANGUAGE[folder[2]]}`;
      return folder[2].startsWith('INTRO') ? 'intro' : 'winner';
    case 'MENU': return /^(PANEL(UP|DOWN)|MENUMUSICLOOP)\.WAV$/.test(folder[2]) ? 'core' : 'menu'; // the shutter; the music is there from the start
    case 'AWARDSCREEN': return 'award';
    case 'LOCATIONS': return folder[3] === 'SKYBOX' ? `sky ${folder[4]}` : `scenery ${folder[2]}`;
    case 'AUDIO SCENERY': case 'POWERUPS': case 'INGAMEINFO': return 'race';
    case 'BOATS': return 'boats';
    case 'EDITOR': return 'unused';
    case 'AUDIOTEST.WAV': return 'unused';
    default: return 'core';
  }
}

/** What the tracks of a city take from the folder of another one: { names, models: their text }, by city. */
function borrowedFiles(files) {
  const result = new Map();
  for (const [name, path] of files) {
    const [, location] = /^MEDIA\/LOCATIONS\/([^/]+)\/.*\.IFF$/.exec(name) || [];
    if (!location) continue;
    if (!result.has(location)) result.set(location, { names: new Set(), models: [] });
    const { names, models } = result.get(location);
    for (const [found] of readFileSync(path, 'latin1').toUpperCase().matchAll(/MEDIA[\\/]+LOCATIONS[\\/][^\0-\x1f"]+/g)) {
      const other = found.replace(/[\\/]+/g, '/');
      if (other.startsWith(`MEDIA/LOCATIONS/${location}/`) || other.includes('/SKYBOX/') || !files.has(other) || names.has(other)) continue;
      names.add(other);
      names.add(other.replace(/\.MEO$/, '_ST.IFF')); // where it can be hit
      if (other.endsWith('.MEO')) models.push(readFileSync(files.get(other), 'latin1').toUpperCase());
    }
  }
  return result;
}

/** Smaller for gzip: { data, coding }. */
function encode(name, data, texture) {
  if (texture && texture.format !== 2) {
    return { data: encodeTexture(data, texture.width, texture.height), coding: ['t', texture.width, texture.height] };
  }
  if (name.endsWith('.WAV') && data.readUInt16LE(34) === 16 && data.toString('latin1', 36, 40) === 'data') {
    return { data: encodeSound(data, 44, data.readUInt16LE(22)), coding: ['s', 44, data.readUInt16LE(22)] };
  }
  return { data };
}

function textureLength({ format, width, height }) {
  let length = format === 2 ? 1024 : 0;
  const bytes = format === 2 ? 1 : 4;
  let [w, h] = [width, height];
  for (;;) {
    length += w * h * bytes;
    if (w === 1 && h === 1) return length;
    w = Math.max(1, w >> 1);
    h = Math.max(1, h >> 1);
  }
}

async function main() {
  mkdirSync(join(out, 'packs'), { recursive: true });
  const blobs = new Map(); // by hash: { data, users: Set of "group" names over all editions }
  const plans = [];
  for (const id of wanted) {
    const files = readFiles(editions[id]);
    const plan = { id, files: {}, textures: {}, groups: new Map(), skies: {} };
    const menuModels = [...files].filter(([name]) => isMenuModel(name)).map(([, path]) => readFileSync(path, 'latin1').toUpperCase());
    const borrowed = borrowedFiles(files);
    const add = (original, name, texture) => {
      const key = `${hash(original)}-${original.length}${texture ? `-${texture.width}` : ''}`;
      if (!blobs.has(key)) blobs.set(key, { ...encode(name, original, texture), users: new Set() });
      const group = groupOf(texture ? texture.name : name);
      const image = texture?.name.replaceAll('\\', '/').split('/').pop().toUpperCase();
      const also = image && group !== 'menu' && menuModels.some((model) => model.includes(image)) ? ['menu'] : [];
      for (const [location, { names, models }] of borrowed) {
        if (group !== `scenery ${location}` && (texture ? group.startsWith('scenery ') && models.some((model) => model.includes(image)) : names.has(name))) also.push(`scenery ${location}`);
      }
      // Editions that differ here don't share the pack, so that nobody loads the other's.
      for (const one of [group, ...also]) {
        blobs.get(key).users.add(`${id} ${one}`);
        if (!plan.groups.has(one)) plan.groups.set(one, new Set());
        plan.groups.get(one).add(key);
      }
      return key;
    };
    for (const [name, path] of files) {
      if (/TEXTUREDB\.DAT$/.test(name)) continue;
      const data = readFileSync(path);
      plan.files[name] = add(data, name);
      // A track says which sky it has, and that can be one of another city.
      const sky = /\/STAGE\.IFF$/.test(name) && /SKYBOX\\([^\\]+)\\/i.exec(data.toString('latin1'));
      if (sky) plan.skies[name] = sky[1].toUpperCase();
    }
    const indexPath = files.get('MEDIA/TEXTUREDB.IDX');
    const data = readFileSync(files.get('MEDIA/TEXTUREDB.DAT'));
    const entries = readTextureIndex(readFileSync(indexPath));
    let end = 0;
    for (const entry of [...entries].sort((a, b) => a.offset - b.offset)) {
      const length = textureLength(entry);
      if (entry.offset + length > data.length) throw new Error(`${id}: texture ${entry.name} is not all there`);
      end = Math.max(end, entry.offset + length);
      plan.textures[entry.offset] = add(data.subarray(entry.offset, entry.offset + length), `texture ${entry.offset}`, entry);
    }
    if (process.env.VERBOSE) console.log(`${id}: ${files.size} files, ${entries.length} textures to ${end} of ${data.length}`);
    plans.push(plan);
  }

  // Blobs that the same screens use go together.
  const kinds = new Map();
  for (const [key, blob] of blobs) {
    const kind = [...blob.users].sort().join('|');
    if (!kinds.has(kind)) kinds.set(kind, []);
    kinds.get(kind).push(key);
  }
  const packs = [];
  for (const keys of kinds.values()) {
    let pack = null;
    for (const key of keys) {
      const { data } = blobs.get(key);
      if (!pack || pack.length + data.length > LARGEST) {
        pack = { keys: [], length: 0 };
        packs.push(pack);
      }
      Object.assign(blobs.get(key), { pack, offset: pack.length });
      pack.keys.push(key);
      pack.length += data.length;
    }
  }
  const names = new Set();
  const deflate = promisify(gzip);
  await Promise.all(packs.map(async (pack) => {
    const data = Buffer.concat(pack.keys.map((key) => blobs.get(key).data));
    pack.file = `packs/${hash(data)}.gz`;
    names.add(pack.file);
    const path = join(out, pack.file);
    // The name says what is in it, so one that is there is right.
    if (!existsSync(path)) writeFileSync(path, await deflate(data, { level: 9 }));
    pack.size = statSync(path).size;
  }));
  if (!process.argv.slice(2).length) {
    for (const name of readdirSync(join(out, 'packs'))) if (!names.has(`packs/${name}`)) rmSync(join(out, 'packs', name));
  }
  for (const plan of plans) {
    const mine = [...new Set([...Object.values(plan.files), ...Object.values(plan.textures)].map((key) => blobs.get(key).pack))];
    const place = (key) => {
      const { pack, offset, data, coding } = blobs.get(key);
      return [mine.indexOf(pack), offset, data.length, ...(coding ? [coding] : [])];
    };
    const manifest = {
      skies: plan.skies,
      packs: mine.map(({ file, size, length }) => ({ file, size, bytes: length })),
      groups: Object.fromEntries([...plan.groups].map(([group, keys]) => [group, [...new Set([...keys].map((key) => mine.indexOf(blobs.get(key).pack)))].sort((a, b) => a - b)])),
      files: Object.fromEntries(Object.entries(plan.files).map(([name, key]) => [name, place(key)])),
      textures: Object.fromEntries(Object.entries(plan.textures).map(([offset, key]) => [offset, place(key)])),
    };
    writeFileSync(join(out, `${plan.id}.json`), JSON.stringify(manifest));
    const total = (group) => manifest.groups[group].reduce((n, i) => n + manifest.packs[i].size, 0);
    console.log(`${plan.id}: ${manifest.packs.length} packs, ${manifest.packs.reduce((n, p) => n + p.size, 0)} bytes`);
    for (const group of Object.keys(manifest.groups).sort()) console.log(`  ${String(total(group)).padStart(10)}  ${group}`);
  }
}

if (process.argv[1] === import.meta.filename) await main();
