// How much the race depends on the size of its steps: the same races with the computer at the
// wheel and with fixed keys, in steps of 2 to 33 ms. The original did one step per picture, so
// a step of 16 is a computer of 2000 at 60 pictures a second.
//   node tools/check-steps.mjs [track...]
import { launch, openDev, root } from './lib/browser.mjs';
import { serve } from './serve.mjs';

const STEPS = [2, 4, 8, 12, 16, 20, 33];
const SECONDS = Number(process.env.SECONDS || 60);
const tracks = process.argv.slice(2).map(Number);
if (!tracks.length) tracks.push(0);

function read(data) {
  const view = new DataView(data.buffer, data.byteOffset, data.length);
  const frames = [];
  for (let at = 0; at < data.length;) {
    const [state, count] = [view.getInt32(at + 4, true), view.getInt32(at + 12, true)];
    at += 16;
    const boats = [];
    for (let i = 0; i < count; i++, at += 76) {
      const f = (n) => view.getFloat32(at + n, true);
      boats.push({ who: view.getInt32(at, true), laps: view.getInt32(at + 4, true), time: f(12), at: [f(16 + 12), f(16 + 28), f(16 + 44)], v: [f(64), f(68), f(72)] });
    }
    frames.push({ state, boats });
  }
  return frames;
}

const server = await serve(root);
const browser = await launch();
const one = async (track, step, keys) => {
  const page = await openDev(browser, server.url, '?w=64&h=48');
  const text = await page.evaluate(([track, step, frames, keys]) => {
    engine.gr_race_log(track, 0, step, frames, keys, 0);
    const data = engine.module.FS.readFile('/tmp/race.log');
    let s = '';
    for (let i = 0; i < data.length; i += 32768) s += String.fromCharCode(...data.subarray(i, i + 32768));
    return btoa(s);
  }, [track, step, Math.ceil(SECONDS * 1000 / step), keys]);
  if (page.problems.length) console.log(page.problems.slice(0, 3));
  await page.close();
  return read(Buffer.from(text, 'base64'));
};
for (const track of tracks) {
  for (const keys of [0, 1]) {
    const logs = await Promise.all(STEPS.map((step) => one(track, step, keys)));
    console.log(`track ${track}, ${keys ? 'fixed keys' : 'computer steers'}: metres driven per boat, top speed, highest bounce`);
    logs.forEach((frames, i) => {
      const race = frames.filter((f) => f.state === 2);
      const who = race[0].boats.map((b) => b.who);
      const line = who.map((w) => {
        let metres = 0; let top = 0; let high = -9; let last = null;
        for (const f of race) {
          const b = f.boats.find((x) => x.who === w);
          if (last) metres += Math.hypot(b.at[0] - last[0], b.at[2] - last[2]);
          last = b.at;
          top = Math.max(top, Math.hypot(...b.v));
          high = Math.max(high, b.at[1]);
        }
        return `${metres.toFixed(0)}/${top.toFixed(1)}/${high.toFixed(1)}`;
      });
      console.log(`  ${String(STEPS[i]).padStart(2)} ms  ${line.map((l) => l.padEnd(15)).join(' ')}`);
    });
  }
}
await browser.close();
server.close();
