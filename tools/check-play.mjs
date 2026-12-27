// Plays the first race of the first championship on the page of the port, with real keys and in
// real time (about 20 minutes): a new player, the easiest level, Joe Average; a race that is lost
// because the boat starts late, a retry that ends in the first three, and then the browser is
// closed and opened again on what was saved.
//   node tools/check-play.mjs [edition] [chromium|firefox|webkit]
import { mkdirSync, mkdtempSync, readFileSync, rmSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import * as playwright from 'playwright';
import { giveName, launchOptions, root, state, until } from './lib/browser.mjs';
import { serve } from './serve.mjs';

const edition = process.argv[2] || 'grachtenracer';
const engine = process.argv[3] || 'chromium';
const LATE = Number(process.env.LATE || 150); // seconds
const shots = join(root, 'work/play', `${edition}-${engine}`);
rmSync(shots, { recursive: true, force: true });
mkdirSync(shots, { recursive: true });
const server = await serve(join(root, process.env.DIST || 'dist/web'));
const profile = mkdtempSync(join(tmpdir(), 'grachten-play-'));
const driver = readFileSync(join(root, 'tools/lib/driver.js'), 'utf8').replace('export function drive', 'window.drive = function drive');
const started = Date.now();
const log = (...words) => console.log(`${String(Math.round((Date.now() - started) / 1000)).padStart(5)} s `, ...words);
const check = (ok, what) => {
  log(ok ? 'ok   ' : 'FAIL ', what);
  if (!ok) process.exitCode = 1;
};
let page;
let context;
let shot = 0;
const problems = [];

async function open() {
  context = await playwright[engine].launchPersistentContext(profile, { ...launchOptions(engine), viewport: { width: 960, height: 600 } });
  page = context.pages()[0] || await context.newPage();
  page.on('pageerror', (e) => problems.push(String(e.stack || e)));
  page.on('console', (m) => { if (m.type() === 'error') problems.push(m.text()); });
  await page.goto(`${server.url}?edition=${edition}&lang=nl`);
  await page.waitForFunction(() => window.grachten?.panel, null, { timeout: 60000 });
  await page.evaluate(driver);
}
const picture = (name) => page.screenshot({ path: join(shots, `${String(shot++).padStart(2, '0')}-${name}.png`) });
const press = async (key) => { await page.keyboard.press(key, { delay: 60 }); await page.waitForTimeout(120); };
async function menu(screen) {
  await until(page, `(s) => s.screen === ${screen} && s.menu && (s.mode === 4 || s.menu.state === 3)`);
  await readTexts();
  await until(page, `(s) => s.screen === ${screen} && s.menu && s.menu.state === 3 && s.mode === 2`);
}

/** Reads a first-visit text and goes on. */
async function readTexts() {
  for (let i = 0; i < 6 && (await state(page)).mode === 4; i++) { await press('Enter'); await page.waitForTimeout(700); }
}

async function choose(index) {
  await readTexts();
  const { menu: { items } } = await state(page);
  for (let i = 0; i <= items.length && (await state(page)).menu.index !== index; i++) { await press('ArrowDown'); await page.waitForTimeout(150); }
  const now = (await state(page)).menu;
  if (now.index !== index) throw new Error(`the menu stays at ${now.index}, not ${index}: ${items}`);
  log('menu:', items[index]);
  await press('Enter');
}

/** Drives to the finish; late is how long the boat waits first. Returns the place. */
async function race(name, late) {
  await until(page, '(s) => s.mode === 4 || (s.mode === 7 && s.race.state >= 1)', 90000);
  await readTexts();
  await until(page, '(s) => s.mode === 7 && s.race.state === 2', 60000);
  await picture(`${name}-start`);
  const keys = { up: 'ArrowUp', down: 'ArrowDown', left: 'ArrowLeft', right: 'ArrowRight', use: 'Space' };
  const held = {};
  const begin = Date.now();
  const used = new Set();
  let laps = 0;
  let shots = 0;
  for (;;) {
    const now = await page.evaluate((waits) => {
      window.driving ??= {};
      const { engine } = grachten;
      const mode = engine.gr_mode();
      if (mode === 4) return { mode, text: true };
      const route = JSON.parse(engine.module.UTF8ToString(engine.gr_route(14)));
      return { mode, route, keys: mode === 7 && !waits ? drive(engine, window.driving, performance.now()) : {} };
    }, (Date.now() - begin) / 1000 < late);
    if (now.mode === 8) break;
    if (now.text) { await press('Enter'); continue; }
    if (now.mode !== 7) throw new Error(`the race stopped in mode ${now.mode}`);
    for (const key of Object.keys(keys)) {
      if (!!now.keys[key] !== !!held[key]) {
        await page.keyboard[now.keys[key] ? 'down' : 'up'](keys[key]);
        held[key] = !!now.keys[key];
        if (key === 'use' && held.use) used.add(now.route.pickup);
      }
    }
    if (now.route.laps !== laps) { laps = now.route.laps; log(`${name}: lap ${laps} done`); }
    if ((Date.now() - begin) / 60000 > shots) { await picture(`${name}-minute-${shots++}`); }
    if (Date.now() - begin > 16 * 60000) throw new Error('the race takes too long');
    await page.waitForTimeout(40);
  }
  for (const key of Object.keys(keys)) if (held[key]) await page.keyboard.up(keys[key]);
  await page.waitForTimeout(1500);
  await picture(`${name}-results`);
  const { race: { boats } } = await state(page);
  const place = boats.findIndex((b) => b.player) + 1;
  log(`${name}: place ${place}; ${boats.map((b) => `${b.name} ${b.laps}/${b.time.toFixed(1)}`).join(', ')}; pick-ups used: ${[...used].join(' ')}`);
  return { place, used: used.size };
}

async function championship() {
  await menu(1);
  await choose(0);
  await menu(2);
  await readTexts();
  await choose(0);
  await menu(3);
  await picture('character');
  await choose(0);
}

/** From the results to the race that follows, and from there to the main menu. */
async function leave(name) {
  for (let i = 0; i < 8 && (await state(page)).mode === 8; i++) {
    await press('Enter');
    await page.waitForTimeout(1200);
    if (i === 0) await picture(`${name}-standings`);
  }
  await until(page, '(s) => s.mode === 4 || (s.mode === 7 && s.race.state >= 1)', 90000);
  const { track } = await state(page);
  await readTexts();
  await until(page, '(s) => s.mode === 7 && s.race.state === 2', 60000);
  await press('Escape');
  await until(page, '(s) => s.mode === 5');
  await picture(`${name}-question`);
  // The question has yes and no.
  for (let i = 0; i < 3 && (await state(page)).mode === 5; i++) {
    await press('ArrowUp');
    await press('Enter');
    await page.waitForTimeout(800);
  }
  await menu(1);
  return track;
}

try {
  await open();
  await until(page, '(s) => s.mode === 1');
  await page.waitForTimeout(500);
  await press('e'); // skips the film
  await giveName(page);
  await menu(1);
  await readTexts();
  await picture('main-menu');
  await choose(4); // options
  await menu(23);
  await choose(0); // player
  await menu(24);
  await choose(0); // a new one
  await until(page, '(s) => s.mode === 3');
  await page.keyboard.type('Bootje', { delay: 80 });
  await picture('name');
  await press('Enter');
  await menu(23);
  check((await state(page)).profile === 'Bootje', 'the new player is there');
  await choose(1); // difficulty
  await menu(26);
  await choose(0);
  await menu(23);
  check((await state(page)).difficulty === 0, 'the easiest level');
  await picture('options');
  await press('Escape');
  await championship();
  const first = await race('first', LATE);
  check(first.place > 3, `the first race is lost: place ${first.place}`);
  await leave('first');
  // Not every race of the driver in tools/lib/driver.js is a good one, so it can try again.
  let second;
  let next;
  let used = first.used;
  for (let attempt = 1; attempt <= 4; attempt++) {
    await championship();
    second = await race(`retry-${attempt}`, 0);
    used += second.used;
    next = await leave(`retry-${attempt}`);
    if (second.place <= 3) break;
  }
  check(second.place <= 3, `a retry ends in the first three: place ${second.place}`);
  check(used > 0, 'a pick-up was used');
  log('the race after it:', next);
  const before = await page.evaluate(() => Object.fromEntries(Object.entries(grachten.engine.saves()).map(([n, d]) => [n, d.length])));
  await context.close();
  log('closed, with', JSON.stringify(before));

  await open();
  await until(page, '(s) => s.mode === 1');
  await press('e');
  await menu(1);
  const now = await state(page);
  check(now.profile === 'Bootje' && now.difficulty === 0, `after a restart: ${now.profile}, level ${now.difficulty}`);
  const after = await page.evaluate(() => Object.fromEntries(Object.entries(grachten.engine.saves()).map(([n, d]) => [n, d.length])));
  check(JSON.stringify(after) === JSON.stringify(before), `the same files: ${JSON.stringify(after)}`);
  await choose(3); // high scores
  await until(page, '(s) => s.screen === 19 && s.mode === 9', 90000);
  await page.waitForTimeout(3500);
  await picture('high-scores');
  await page.waitForTimeout(5000);
  await picture('high-scores-laps');
  await press('Escape');
  await menu(1);
  check(true, 'back in the main menu');
} catch (error) {
  await picture('stopped').catch(() => {});
  check(false, String(error.stack || error));
  log(JSON.stringify(await state(page).catch(() => null)));
}
check(!problems.length, `no errors on the page ${problems.slice(0, 5).join('\n')}`);
await context.close();
server.close();
rmSync(profile, { recursive: true, force: true });
