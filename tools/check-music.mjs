// The music of the races on the port's own page: it starts with a race, goes on with another track
// at the end, stands still in the port's pause, follows both volumes and stops in the menus.
// A file that fails must not be asked for again and again.
//   quiet-audio --record work/music.wav node tools/check-music.mjs [browser] [edition]
import { launch, openGame, root } from './lib/browser.mjs';
import { serve } from './serve.mjs';

const [engine = 'chromium', edition = 'grachtenracer'] = process.argv.slice(2);
const server = process.env.GAME_URL ? { url: process.env.GAME_URL, close() {} } : await serve(root + (process.env.DIST || 'dist/web'));
// Playwright's Chromium is mute by itself; quiet-audio keeps this one from the speakers.
const browser = await launch(engine, engine === 'chromium' ? { launch: { ignoreDefaultArgs: ['--mute-audio'] } } : {});
let failed = 0;
const check = (what, good, value) => { if (!good) failed++; console.log(good ? 'ok  ' : 'FAIL', what, value === undefined ? '' : JSON.stringify(value)); };
const page = await openGame(browser, server.url, `?edition=${edition}&screen=1`);
const music = () => page.evaluate(() => {
  const m = grachten.engine.audio.music;
  return m && { track: m.track, at: m.element.currentTime, length: m.element.duration, paused: m.element.paused, volume: m.element.volume, failed: m.failed };
});
const wait = (test, timeout = 40000) => page.waitForFunction(`(${test})(grachten.engine.state(), grachten.engine.audio.music)`, null, { timeout });
await wait('(s) => s.menu || grachten.engine.gr_mode() === 4');
await page.mouse.click(300, 300); await page.keyboard.press('Shift');
check('no music of the races in the menus', !(await music()));
const start = Date.now();
await page.evaluate(() => grachten.engine.gr_race(0, 0, 9, 1));
await wait('(s, m) => s.race?.state === 2 && m && !m.element.paused && m.element.currentTime > 1');
console.log('race music heard from', ((Date.now() - start) / 1000).toFixed(1), 's');
await page.waitForTimeout(8000);
const one = await music();
check('it plays', one.at > 5 && !one.paused && one.length > 300 && one.volume > 0, one);
await page.evaluate(() => grachten.openPanel()); await page.waitForTimeout(400);
const still = await music(); await page.waitForTimeout(1000);
check('it waits with the settings open', still.paused && (await music()).at === still.at);
await page.keyboard.press('Escape'); await page.waitForTimeout(1200);
check('it goes on afterwards', !(await music()).paused && (await music()).at > still.at, await music());
await page.evaluate(() => { const { element } = grachten.engine.audio.music; element.currentTime = element.duration - 2; });
await wait(`(s, m) => m && m.track !== ${one.track} && m.element.currentTime > 0.5`, 20000).then(() => 0, () => 0);
const two = await music();
check('another track at the end', two && two.track !== one.track && !two.paused, two);
await page.evaluate(() => grachten.engine.gr_open(1)); await wait('(s) => s.menu'); await page.waitForTimeout(500);
check('it stops in the menus', !(await music()));
let asked = 0;
await page.route(/music\//, (route) => { asked++; return route.fulfill({ status: 404, body: 'no' }); });
await page.evaluate(() => grachten.engine.gr_race(1, 0, 9, 1));
await wait('(s) => s.race?.state === 2'); await page.waitForTimeout(6000);
check('missing files are not asked for again and again', asked <= 12, asked);
check('and the race goes on', await page.evaluate(() => grachten.engine.state().race.state === 2));
page.problems = page.problems.filter((p) => !/404/.test(p));
check('no errors on the page', !page.problems.length, page.problems);
await browser.close(); server.close();
process.exit(failed ? 1 : 0);
