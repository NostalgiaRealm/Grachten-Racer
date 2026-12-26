// Puts the files of the game in packs for the page: build/data/<edition>.json says where each
// file and each texture is, and build/data/packs/ has them, once for all editions.
//   node tools/build-assets.mjs [edition...]
// Which screen needs what is in tools/asset-use.json, which tools/record-assets.mjs makes.
import { createHash } from 'node:crypto';
import { existsSync, mkdirSync, readdirSync, readFileSync, rmSync, statSync, writeFileSync } from 'node:fs';
import { join, relative } from 'node:path';
import { gzip } from 'node:zlib';
import { promisify } from 'node:util';

const root = join(import.meta.dirname, '..');
const out = join(root, 'build/data');
const editions = JSON.parse(readFileSync(join(root, 'tools/editions.json')));
const wanted = process.argv.slice(2).length ? process.argv.slice(2) : Object.keys(editions);
const useFile = join(root, 'tools/asset-use.json');
const use = existsSync(useFile) ? JSON.parse(readFileSync(useFile)) : {};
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
    const plan = { id, files: {}, textures: {}, groups: new Map() };
    const add = (data, name) => {
      const key = hash(data) + '-' + data.length;
      if (!blobs.has(key)) blobs.set(key, { data, users: new Set() });
      // What no recording has seen goes in a pack of its own kind.
      const users = Object.entries(use[id] || {}).filter(([, names]) => names.includes(name)).map(([group]) => group);
      if (!Object.keys(use).length) users.push('all');
      for (const group of users.length ? users : ['unused']) {
        blobs.get(key).users.add(group);
        if (!plan.groups.has(group)) plan.groups.set(group, new Set());
        plan.groups.get(group).add(key);
      }
      return key;
    };
    for (const [name, path] of files) {
      if (/TEXTUREDB\.DAT$/.test(name)) continue;
      plan.files[name] = add(readFileSync(path), name);
    }
    const indexPath = files.get('MEDIA/TEXTUREDB.IDX');
    const data = readFileSync(files.get('MEDIA/TEXTUREDB.DAT'));
    const entries = readTextureIndex(readFileSync(indexPath));
    let end = 0;
    for (const entry of [...entries].sort((a, b) => a.offset - b.offset)) {
      const length = textureLength(entry);
      if (entry.offset + length > data.length) throw new Error(`${id}: texture ${entry.name} is not all there`);
      end = Math.max(end, entry.offset + length);
      plan.textures[entry.offset] = add(data.subarray(entry.offset, entry.offset + length), `texture ${entry.offset}`);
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
    const place = (key) => [mine.indexOf(blobs.get(key).pack), blobs.get(key).offset, blobs.get(key).data.length];
    const manifest = {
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
