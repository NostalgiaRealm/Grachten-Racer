// Draws the pictures of source/assets/chooser/: the first character of each edition with the
// boat, from the models of the game. Two pictures, on black and on white, give what is see-through.
//   node tools/make-chooser-art.mjs [edition:character...]
import { mkdirSync, writeFileSync } from 'node:fs';
import { launch, openDev, root } from './lib/browser.mjs';
import { serve } from './serve.mjs';

const wanted = process.argv.slice(2).length ? process.argv.slice(2) : ['grachtenracer:0', 'thamesracer:3', 'kameleon:0'];
mkdirSync(`${root}source/assets/chooser`, { recursive: true });
const server = await serve(root);
const browser = await launch();
for (const one of wanted) {
  const [edition, character] = one.split(':');
  const page = await openDev(browser, server.url, `?edition=${edition}&w=1600&h=1200`);
  const data = await page.evaluate(async (n) => {
    engine.gr_resize(3200, 2400, 1600, 1200, 4);
    engine.gr_open(3);
    const frames = (count) => { for (let i = 0; i < count; i++) engine.gr_frame(16.667); };
    frames(150);
    for (let i = 0; i < 4 && engine.gr_mode() === 4; i++) { engine.gr_key(13, 1); engine.gr_key(13, 0); frames(60); }
    for (let i = 0; i < n; i++) { engine.gr_key(40, 1); engine.gr_key(40, 0); frames(60); }
    frames(150);
    const take = (level, n) => {
      engine.gr_portrait(n, level, level, level);
      engine.gr_frame(4);
      engine.gr_portrait(n, level, level, level);
      engine.gr_frame(4);
      const copy = new OffscreenCanvas(1600, 1200).getContext('2d');
      copy.drawImage(document.getElementById('canvas'), 0, 0);
      return copy.getImageData(0, 0, 1600, 1200);
    };
    const [white, black] = [take(255, n), take(0, n)];
    let [left, top, right, bottom] = [1600, 1200, 0, 0];
    for (let i = 0; i < black.data.length; i += 4) {
      const alpha = 255 - Math.max(0, Math.min(...[0, 1, 2].map((c) => white.data[i + c] - black.data[i + c])));
      for (let c = 0; c < 3; c++) black.data[i + c] = alpha ? Math.min(255, (black.data[i + c] * 255) / alpha) : 0;
      black.data[i + 3] = alpha;
      if (alpha > 8) {
        const [x, y] = [(i / 4) % 1600, Math.floor(i / 6400)];
        left = Math.min(left, x); right = Math.max(right, x + 1); top = Math.min(top, y); bottom = Math.max(bottom, y + 1);
      }
    }
    const whole = new OffscreenCanvas(1600, 1200);
    whole.getContext('2d').putImageData(black, 0, 0);
    const scale = Math.min(1, 900 / (right - left));
    const part = new OffscreenCanvas(Math.round((right - left) * scale), Math.round((bottom - top) * scale));
    const context = part.getContext('2d');
    context.imageSmoothingQuality = 'high';
    context.drawImage(whole, left, top, right - left, bottom - top, 0, 0, part.width, part.height);
    const blob = await part.convertToBlob({ type: 'image/webp', quality: 0.9 });
    take(0, -1);
    const small = new OffscreenCanvas(1024, 768);
    small.getContext('2d').drawImage(document.getElementById('canvas'), 0, 0, 1024, 768);
    const back = await small.convertToBlob({ type: 'image/webp', quality: 0.82 });
    return { back: [...new Uint8Array(await back.arrayBuffer())], size: [part.width, part.height], bytes: [...new Uint8Array(await blob.arrayBuffer())] };
  }, Number(character));
  writeFileSync(`${root}source/assets/chooser/${edition}.webp`, Buffer.from(data.bytes));
  writeFileSync(`${root}source/assets/chooser/${edition}-back.webp`, Buffer.from(data.back));
  console.log(edition, data.size.join('x'), data.bytes.length, page.problems.join('\n'));
  await page.close();
}
await browser.close();
server.close();
