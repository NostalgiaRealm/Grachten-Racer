#!/usr/bin/env node
// Pictures per second in the first race, five boats around, with the autopilot. A phone is imitated:
// 800x360 at 2 device pixels, and a processor slowed 8 times. No proof for a real phone.
//   node tools/benchmark.mjs [seconds]
import { launch, openGame, root, until } from './lib/browser.mjs';
import { serve } from './serve.mjs';

const seconds = Number(process.argv[2] || 12);
const server = await serve(`${root}dist/web`);
const browser = await launch('chromium', { args: ['--disable-frame-rate-limit', '--disable-gpu-vsync'] });
for (const [name, slower, options, quality] of [
  ['computer 1920x1080', 1, { viewport: { width: 1920, height: 1080 } }],
  ['phone, 8 times slower', 8, { viewport: { width: 800, height: 360 }, deviceScaleFactor: 2, isMobile: true, hasTouch: true }],
  ['phone, 8 times slower, 2x and MSAA 4x', 8, { viewport: { width: 800, height: 360 }, deviceScaleFactor: 2, isMobile: true, hasTouch: true }, true],
]) {
  const page = await openGame(browser, server.url, '?edition=grachtenracer&screen=1', options);
  if (quality) await page.evaluate(() => { grachten.settings.set('scale', 200); grachten.settings.set('msaa', 4); });
  await page.evaluate(() => grachten.engine.gr_race(0, 0, 9, 1));
  await until(page, '(s) => s.race?.help || s.race?.state === 2', 60000);
  await page.evaluate(() => { grachten.engine.gr_key(13, 1); grachten.engine.gr_key(13, 0); });
  await until(page, '(s) => s.race?.state === 2', 30000);
  await (await page.context().newCDPSession(page)).send('Emulation.setCPUThrottlingRate', { rate: slower });
  const times = await page.evaluate((ms) => new Promise((done) => {
    const list = [];
    let last = performance.now();
    const end = last + ms;
    const next = (now) => { list.push(now - last); last = now; if (now < end) requestAnimationFrame(next); else done(list.slice(5)); };
    requestAnimationFrame(next);
  }), seconds * 1000);
  times.sort((a, b) => a - b);
  const mean = times.reduce((a, b) => a + b, 0) / times.length;
  const heap = await page.evaluate(() => [grachten.engine.module.HEAPU8.length / 1048576, Math.round((performance.memory?.usedJSHeapSize || 0) / 1048576)]);
  console.log(`${name}: ${(1000 / mean).toFixed(0)} FPS on average, 1% slowest ${(1000 / times[Math.floor(times.length * 0.99)]).toFixed(0)} FPS, engine ${heap[0]} MB, page ${heap[1]} MB`);
  await page.context().close();
}
await browser.close();
server.close();
