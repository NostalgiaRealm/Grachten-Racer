// The files of the game. tools/build-assets.mjs put them in packs: every file and every texture
// is in one pack, and each screen says which packs it needs. All of that is loaded before the
// screen opens, because the engine reads its files at once.
import { fetchOk } from '../fetch-retry.js';
import { decode } from './codec.js';

async function unpack(response, onBytes) {
  const reader = response.body.getReader();
  const counted = new ReadableStream({
    async pull(controller) {
      const { done, value } = await reader.read();
      if (done) controller.close();
      else {
        onBytes(value.length);
        controller.enqueue(value);
      }
    },
  });
  return new Uint8Array(await new Response(counted.pipeThrough(new DecompressionStream('gzip'))).arrayBuffer());
}

export class GameFiles {
  /** base: the address of the data folder. */
  constructor(base, manifest) {
    this.base = base;
    this.manifest = manifest;
    this.packs = manifest.packs.map(() => ({ data: null, loading: null, received: 0, error: null }));
    this.misses = [];
    this.record = null; // a Set of what is read, for tools/record-assets.mjs
    this.onError = null;
  }

  static async open(base, name) {
    return new GameFiles(base, await (await fetchOk(base + name)).json());
  }

  async load(index) {
    const pack = this.packs[index];
    const { file, bytes } = this.manifest.packs[index];
    if (pack.data) return pack.data;
    if (!pack.loading) {
      pack.error = null;
      pack.loading = (async () => {
        for (let attempt = 0; ; attempt++) {
          pack.received = 0;
          try {
            const data = await unpack(await fetchOk(this.base + file), (n) => { pack.received += n; });
            if (data.length !== bytes) throw new Error(`${file}: ${data.length} bytes instead of ${bytes}`);
            pack.data = data;
            return data;
          } catch (error) {
            if (attempt >= 2) throw error;
            await new Promise((resolve) => { setTimeout(resolve, 1000 * 2 ** attempt); });
          }
        }
      })();
      pack.loading.catch((error) => {
        pack.error = error;
        if (this.onError) this.onError(error);
      }).finally(() => { pack.loading = null; });
    }
    return pack.loading;
  }

  /** The packs for a screen (a list of names in the manifest's groups). */
  packsOf(groups) {
    const result = new Set();
    for (const group of groups) for (const index of this.manifest.groups[group] || []) result.add(index);
    return [...result];
  }

  /** How much of it is there, 0 to 1. Starts loading what isn't, unless it just failed. */
  progress(groups) {
    let all = 0;
    let there = 0;
    let complete = true;
    for (const index of this.packsOf(groups)) {
      const pack = this.packs[index];
      const { size } = this.manifest.packs[index];
      all += size;
      if (pack.data) {
        there += size;
        continue;
      }
      complete = false;
      there += Math.min(pack.received, size);
      if (!pack.loading && !pack.error) this.load(index).catch(() => {});
    }
    return complete ? 1 : Math.min(0.99, all ? there / all : 0);
  }

  async ready(groups) {
    await Promise.all(this.packsOf(groups).map((i) => this.load(i)));
  }

  /** Puts packs for later in the browser's cache, one at a time. */
  async prefetch(groups) {
    for (const index of this.packsOf(groups)) {
      const pack = this.packs[index];
      if (pack.data || pack.loading || pack.fetched) continue;
      pack.fetched = true;
      try {
        await (await fetchOk(this.base + this.manifest.packs[index].file, { priority: 'low' }, { quiet: true })).arrayBuffer();
      } catch {
        pack.fetched = false; // it comes when it is needed
        return;
      }
    }
  }

  retry() {
    for (const pack of this.packs) pack.error = null;
  }

  /** Forgets the packs that none of these groups need. */
  keep(groups) {
    const wanted = new Set(this.packsOf(groups));
    this.packs.forEach((pack, i) => {
      if (!wanted.has(i)) pack.data = null;
    });
  }

  read(blob, name) {
    if (!blob) return null;
    if (this.record) this.record.add(name);
    const [index, offset, length, coding] = blob;
    const pack = this.packs[index];
    if (!pack.data) {
      // The lists of the build are wrong. The game goes on without it, but no test passes.
      this.misses.push(name);
      console.error(`ERROR: MISS ${name} (pack ${index})`);
      this.load(index).catch(() => {});
      return null;
    }
    return decode(pack.data.subarray(offset, offset + length), coding);
  }

  hasFile(name) {
    return name in this.manifest.files;
  }

  readFile(name) {
    return this.read(this.manifest.files[name], name);
  }

  readTexture(offset) {
    return this.read(this.manifest.textures[offset], `texture ${offset}`);
  }
}
