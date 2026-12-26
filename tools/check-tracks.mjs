// Opens every track with only its own files in memory, lets the computer steer for a while and
// reports errors, missing files and how many pictures a second the frames would allow.
//   node tools/check-tracks.mjs [edition] [seconds] [track,track...]
// MEMORY_CHECK=1 uses the program that stops at any access outside an object; build it first with
// MEMORY_CHECK=ON tools/build-engine.sh [edition]
import { launch, openDev, root } from './lib/browser.mjs';
import { serve } from './serve.mjs';

const edition = process.argv[2] || 'grachtenracer';
const seconds = Number(process.argv[3] || 25);
const server = await serve(root);
const browser = await launch(process.env.BROWSER_ENGINE);
const query = `?edition=${edition}&w=320&h=240${process.env.MEMORY_CHECK ? '&memory' : ''}`;
const list = await openDev(browser, server.url, query);
const tracks = await list.evaluate(() => engine.tracks());
await list.close();
const only = process.argv[4]?.split(',').map(Number);
let next = 0;
let failed = 0;
const work = async () => {
  while (next < tracks.length) {
    const t = next++;
    if (only && !only.includes(t)) continue;
    const [championship, track, screen] = tracks[t];
    const page = await openDev(browser, server.url, query);
    const result = await page.evaluate(async ([t, screen, frames]) => {
      for (const pack of files.packs) pack.data = null;
      await files.ready(Object.keys(files.manifest.groups).filter((group) => /^core/.test(group)));
      engine.gr_race(t, t % 6, screen, screen === 12 ? 0 : 1);
      if (engine.waiting) await files.ready(engine.waiting);
      let most = 0;
      let total = 0;
      let away = 0;
      let last = null;
      for (let n = 0; n < frames; n++) {
        if (engine.gr_mode() === 4) engine.gr_key(13, n % 2);
        if (screen === 12) engine.gr_key(38, 1);
        const start = performance.now();
        engine.gr_frame(16);
        const ms = performance.now() - start;
        if (n > 60) most = Math.max(most, ms);
        total += ms;
        if (n % 60 === 0) {
          const at = engine.state().race?.boats.find((b) => b.player)?.at;
          if (at && last) away += Math.hypot(at[0] - last[0], at[2] - last[2]);
          last = at;
        }
      }
      const s = engine.state();
      return { mean: (total / frames).toFixed(2), most: most.toFixed(0), metres: Math.round(away), state: s.race?.state, misses: files.misses, heap: engine.module.HEAPU8.length >> 20 };
    }, [t, screen, Math.round(seconds * 1000 / 16)]).catch((e) => ({ crashed: String(e).slice(0, 600) }));
    const bad = result.crashed || page.problems.length || result.misses.length || !(result.metres > Math.min(100, (seconds - 6) * 12));
    failed += bad ? 1 : 0;
    console.log(`${bad ? 'FAIL' : 'ok  '} ${t} ${championship}: ${track} ${JSON.stringify(result)} ${bad ? page.problems.slice(0, 4).join(' | ') : ''}`);
    await page.close();
  }
};
await Promise.all([work(), work(), work(), work()]);
await browser.close();
server.close();
console.log(failed ? `${failed} of ${tracks.length} tracks failed` : `no track failed`);
process.exit(failed ? 1 : 0);
