// Thames Racer adds tracks, championships and tours to the Dutch game. With the program that stops
// at every access outside an object: all lists full, every menu, the podium, saving and loading.
//   MEMORY_CHECK=ON tools/build-engine.sh thamesracer; node tools/check-memory.mjs
// The tracks themselves: MEMORY_CHECK=1 node tools/check-tracks.mjs thamesracer 8
import { launch, openDev, root } from './lib/browser.mjs';
import { serve } from './serve.mjs';

const server = await serve(root);
const browser = await launch();
const page = await openDev(browser, server.url, '?edition=thamesracer&memory&w=320&h=240&saves=/work/saves/thames-full');
const result = await page.evaluate(async () => {
  const run = (n) => { for (let i = 0; i < n; i++) engine.gr_frame(16); };
  const scores = () => new TextDecoder('windows-1252').decode(engine.saves()['HIGHSCORE.IFF']);
  const rows = () => [scores().match(/FORM TRHI/g).length, scores().match(/BTIM/g).length];
  const before = rows(), tracks = engine.tracks().length;
  for (const screen of [1, 2, 3, 6, 7, 13, 14, 23, 24, 26, 27, 28, 29, 17]) {
    engine.gr_open(screen); run(60);
    for (let i = 0; i < 18; i++) { engine.gr_key(40, 1); run(4); engine.gr_key(40, 0); run(8); }
  }
  for (const screen of [18, 19]) { engine.gr_race(8, 0, screen, 1); run(1500); } // the menu chooses a track and boats first
  engine.gr_award(0); run(400);
  engine.gr_save();
  return { tracks, before, after: rows() };
});
let caught = false; // an error made on purpose, to see that this program would say so
await page.evaluate(() => { const p = engine.module._malloc(16); engine.module._free(p); engine.module._free(p); }).catch(() => { caught = true; });
const good = result.tracks === 28 && result.before.join() === '28,560' && result.after.join() === '28,560' && caught;
console.log(good ? 'ok  ' : 'FAIL', JSON.stringify(result), 'error on purpose', caught ? 'caught' : 'missed');
await browser.close(); server.close();
process.exit(good ? 0 : 1);
