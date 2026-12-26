// Every language of an edition on the port's own page: the title, the film, the menus, the names
// of the championships, the panel, the podium, and a win that was saved in another language.
//   node tools/check-languages.mjs [browser] [edition]      pictures go to work/languages/
import { mkdirSync, readFileSync } from 'node:fs';
import { launch, openGame, root } from './lib/browser.mjs';
import { serve } from './serve.mjs';

const [engine = 'chromium', edition = 'thamesracer'] = process.argv.slice(2);
const { languages } = JSON.parse(readFileSync(`${root}tools/editions.json`))[edition];
const out = `${root}work/languages/`;
mkdirSync(out, { recursive: true });
const server = await serve(root + (process.env.DIST || 'dist/web'));
const browser = await launch(engine);
let failed = 0;
await Promise.all(languages.map(async (language, i) => {
  const page = await openGame(browser, server.url, `?edition=${edition}&lang=${language.code}`, { viewport: { width: 640, height: 480 } });
  const wrong = [];
  const same = (what, now, wanted) => { if (JSON.stringify(now) !== JSON.stringify(wanted)) wrong.push(`${what}: ${JSON.stringify(now)}, not ${JSON.stringify(wanted)}`); };
  const shot = (name) => page.screenshot({ path: `${out}${language.code}-${name}.png` });
  const wait = (test, timeout = 60000) => page.waitForFunction(`(${test})(grachten.engine, grachten.engine.state())`, null, { timeout });
  const open = (code) => page.evaluate(`{ const engine = grachten.engine; ${code} }`);
  try {
    if (language.title) same('title', await page.title(), language.title);
    await wait('(e) => e.gr_mode() === 1'); await page.waitForTimeout(4000); await shot('film');
    const film = await page.evaluate(() => grachten.engine.gr_mode());
    same('the film plays', film, 1);
    await open('engine.gr_open(1)');
    await wait('(e, s) => s.menu?.state === 3 || e.gr_mode() === 4'); await page.waitForTimeout(800); await shot('help');
    if (await page.evaluate(() => grachten.engine.gr_mode()) === 4) { await page.keyboard.press('Enter', { delay: 80 }); await page.waitForTimeout(1500); }
    await shot('menu');
    await open('engine.gr_open(2)'); await wait('(e, s) => s.screen === 2 && s.menu?.state === 3'); await page.waitForTimeout(500);
    same('championships', await page.evaluate(() => grachten.engine.state().menu.items), language.championships); await shot('championships');
    await open('engine.gr_open(3)'); await wait('(e, s) => s.screen === 3 && s.menu?.state === 3'); await page.waitForTimeout(500); await shot('characters');
    await open('engine.gr_award(0)'); await wait('(e) => e.gr_mode() === 9'); await page.waitForTimeout(5500); await shot('podium');
    await page.keyboard.press('Enter', { delay: 80 }); await wait('(e, s) => s.screen !== 5'); await open('engine.gr_save()'); await page.waitForTimeout(300);
    same('files that were not loaded', await page.evaluate(() => grachten.files?.misses || grachten.engine.files.misses), []);
    // The same player in the next language: the second championship stays open.
    const next = languages[(i + 1) % languages.length];
    if (language.championships) {
      await page.goto(`${server.url}?edition=${edition}&lang=${next.code}&screen=2`);
      await page.waitForFunction(() => window.grachten?.engine?.module); await wait('(e, s) => s.screen === 2 && s.menu?.state === 3');
      const menu = await page.evaluate(() => grachten.engine.state().menu);
      same(`open in ${next.code}`, menu.items.filter((_, n) => menu.active[n]), next.championships.slice(0, 2));
    }
  } catch (e) { wrong.push(String(e).split('\n')[0]); await shot('failed'); }
  wrong.push(...page.problems);
  if (wrong.length) failed++;
  console.log(wrong.length ? 'FAIL' : 'ok  ', language.code, wrong.join('\n     '));
  await page.context().close();
}));
await browser.close(); server.close();
process.exit(failed ? 1 : 0);
