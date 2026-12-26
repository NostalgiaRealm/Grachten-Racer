// Looks for things that flicker: pictures of a race 240 times a second, where each one may only
// show what the one before or the one after it has nearby. The boats are drawn between the steps
// of the physics (port/platform/smooth.h), all else moves with the time of the picture.
// pause: the paused race with its map, and the question before leaving. still: a boat that lies
// still in the water of Amsterdam, for the textures of the water that start again.
//   node tools/check-flicker.mjs [track,...|menus|pause|still] [steps] [chromium|firefox|webkit]
// EDITION=kameleon or thamesracer; FAULTY=1 for a build that matches boats wrongly (FAULTY=ON
// tools/build-engine.sh), which has to fail. The worst pictures go to work/flicker/.
import { mkdirSync, writeFileSync } from 'node:fs';
import { launch, openDev, root } from './lib/browser.mjs';
import { serve } from './serve.mjs';

const edition = process.env.EDITION || 'grachtenracer';
const count = { kameleon: 12, thamesracer: 28 }[edition] || 20;
const which = process.argv[2] || 'all';
const jobs = which === 'all' ? [...Array(count).keys(), 'menus', 'pause', 'still'] : which.split(',').map((n) => (/^[a-z]/.test(n) ? n : Number(n)));
const steps = Number(process.argv[3] || 300);
const engine = process.argv[4] || 'chromium';
const LIMIT = 26; // mean difference of a block, of 255: from here on it is in the report
// Fast spray and glints on the water: with 120 pictures a second up to 56, and less with more
// pictures, as each then differs less from the next. A boat in a wrong place stays: 74 to 168.
const FAILS = 55;
const out = `${root}work/flicker/`;
mkdirSync(out, { recursive: true });
const server = await serve(root);
const browser = await launch(engine);
let failed = 0;

async function run(job) {
  const page = await openDev(browser, server.url, `?edition=${edition}&w=320&h=180${process.env.FAULTY ? '&faulty' : ''}`);
  const result = await page.evaluate(async ([job, steps, LIMIT]) => {
    const [W, H, B, R] = [320, 180, 12, 9];
    const canvas = document.getElementById('canvas');
    const copy = new OffscreenCanvas(W, H).getContext('2d', { willReadFrequently: true });
    const take = () => {
      engine.gr_frame(1000 / 240);
      copy.drawImage(canvas, 0, 0);
      const { data } = copy.getImageData(0, 0, W, H);
      const grey = new Int16Array(W * H);
      for (let i = 0; i < grey.length; i++) grey[i] = (data[i * 4] * 77 + data[i * 4 + 1] * 151 + data[i * 4 + 2] * 28) >> 8;
      return { data, grey };
    };
    // How much this block differs from the most alike one nearby.
    const least = (a, b, x, y) => {
      let best = Infinity;
      for (let dy = -R; dy <= R; dy++) {
        for (let dx = -R; dx <= R; dx++) {
          if (x + dx < 0 || y + dy < 0 || x + dx + B > W || y + dy + B > H) continue;
          let sum = 0;
          for (let j = 0; j < B && sum < best; j += 2) for (let i = 0; i < B; i += 2) sum += Math.abs(a[(y + j) * W + x + i] - b[(y + dy + j) * W + x + dx + i]);
          if (sum < best) best = sum;
        }
      }
      return best / ((B * B) / 4);
    };
    engine.gr_seed(1);
    if (job === 'menus') engine.gr_open(3);
    else if (job === 'still') engine.gr_race(engine.tracks().findIndex((t) => t[2] === 12), 0, 12, 0);
    else engine.gr_race(job === 'pause' ? 0 : job, 0, engine.tracks()[job === 'pause' ? 0 : job][2], 1);
    for (let i = 0; i < 1500 && (job === 'menus' ? engine.gr_mode() !== 2 : engine.state().race?.state !== 2); i++) {
      if (engine.gr_mode() === 4) { engine.gr_key(13, 1); engine.gr_key(13, 0); }
      engine.gr_frame(16.667);
    }
    for (let i = 0; i < 120; i++) engine.gr_frame(16.667);
    const press = (vk) => { engine.gr_key(vk, 1); for (let i = 0; i < 4; i++) engine.gr_frame(16.667); engine.gr_key(vk, 0); };
    const must = (mode) => { if (engine.gr_mode() !== mode) throw new Error(`mode ${engine.gr_mode()}, not ${mode}`); };
    if (job === 'pause') { press(80); must(6); }
    if (job === 'still') must(7);
    let [a, m] = [take(), take()];
    const bad = [];
    for (let step = 0; step < steps; step++) {
      if (job === 'menus' && step % 80 === 40) { engine.gr_key(40, 1); engine.gr_key(40, 0); }
      const cut = job === 'pause' && step === steps >> 1;
      if (cut) { press(80); press(27); for (let i = 0; i < 60; i++) engine.gr_frame(16.667); must(5); [a, m] = [take(), take()]; }
      const b = take();
      let worst = [0];
      for (let y = 0; y + B <= H; y += B) {
        for (let x = 0; x + B <= W; x += B) {
          let same = 0;
          for (let j = 0; j < B; j += 3) for (let i = 0; i < B; i += 3) same += Math.abs(m.grey[(y + j) * W + x + i] - a.grey[(y + j) * W + x + i]);
          if (same / 16 < LIMIT / 2) continue;
          const value = Math.min(least(m.grey, a.grey, x, y), least(m.grey, b.grey, x, y));
          if (value > worst[0]) worst = [value, x, y];
        }
      }
      if (worst[0] > LIMIT) {
        bad.push({ step, value: Math.round(worst[0]), x: worst[1], y: worst[2], pictures: [a, m, b].map((p) => p.data) });
        bad.sort((p, q) => q.value - p.value);
        if (bad.length > 3) bad[3].pictures = null;
      }
      [a, m] = [m, b];
      if (step % 50 === 0) await new Promise((r) => setTimeout(r));
    }
    let picture = null;
    if (bad.length) {
      const sheet = new OffscreenCanvas(W * 3, H * Math.min(3, bad.length));
      const c = sheet.getContext('2d');
      bad.slice(0, 3).forEach((one, row) => one.pictures.forEach((data, i) => {
        c.putImageData(new ImageData(new Uint8ClampedArray(data), W, H), i * W, row * H);
        c.strokeStyle = '#ff0';
        c.strokeRect(i * W + one.x - 2, row * H + one.y - 2, 16, 16);
      }));
      picture = [...new Uint8Array(await (await sheet.convertToBlob()).arrayBuffer())];
    }
    return { bad: bad.map(({ step, value, x, y }) => [step, value, x, y]), picture };
  }, [job, steps, LIMIT]);
  const name = `${edition}-${job}-${engine}${process.env.FAULTY ? '-faulty' : ''}`;
  if (result.picture) writeFileSync(`${out}${name}.png`, Buffer.from(result.picture));
  const ok = !result.bad.some(([, value]) => value > FAILS) && !page.problems.length;
  if (!ok) failed++;
  console.log(ok ? 'ok  ' : 'FAIL', name, `${steps} pictures, ${result.bad.length} with something of its own`, JSON.stringify(result.bad.slice(0, 5)), page.problems.slice(0, 2).join(' '));
  await page.close();
}
const queue = [...jobs];
await Promise.all(Array.from({ length: Number(process.env.JOBS || 5) }, async () => { while (queue.length) await run(queue.shift()); }));
await browser.close();
server.close();
process.exitCode = failed ? 1 : 0;
