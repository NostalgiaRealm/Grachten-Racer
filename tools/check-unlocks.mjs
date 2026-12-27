#!/usr/bin/env node
// Wins every championship of every edition and language one after the other (the ceremony with
// made-up points, the rest is the game's own code) and looks at the boats: a boat that was won
// stays, a win gives one new boat at most, and the ceremony promises one only if there is one.
// Then the first championship again: no boat, and nothing is lost. Pictures in work/unlocks/.
//   node tools/check-unlocks.mjs [browser] [folder]
import { mkdirSync, readFileSync } from 'node:fs';
import { launch, openGame, root } from './lib/browser.mjs';
import { serve } from './serve.mjs';

const [engine = 'chromium', folder = 'dist/web'] = process.argv.slice(2);
const out = `${root}work/unlocks/`;
mkdirSync(out, { recursive: true });
const server = await serve(root + folder);
const browser = await launch(engine);
const boat = /boot|boat|bateau|lancha|barca/i;
let failed = 0;
const cases = Object.entries(JSON.parse(readFileSync(`${root}tools/editions.json`)))
  .flatMap(([edition, { languages }]) => languages.map(({ code }) => ({ edition, code })));
await Promise.all(cases.map(async ({ edition, code }) => {
  const page = await openGame(browser, server.url, `?edition=${edition}&lang=${code}&screen=1`, { viewport: { width: 640, height: 480 } });
  const wrong = [], counts = [];
  const wait = (test) => page.waitForFunction(`(${test})(grachten.engine, grachten.engine.state())`, null, { timeout: 90000 });
  const menu = async (screen) => {
    await page.evaluate((n) => grachten.engine.gr_open(n), screen);
    await wait(`(e, s) => s.screen === ${screen} && s.menu?.state === 3`);
    return page.evaluate(() => { const { items, active } = grachten.engine.state().menu; return items.filter((_, i) => active[i]); });
  };
  try {
    await wait('(e, s) => s.screen === 1 && s.menu');
    await menu(2);
    const championships = await page.evaluate(() => grachten.engine.state().menu.items);
    let boats = await menu(3);
    counts.push(boats.length);
    const all = await page.evaluate(() => grachten.engine.state().menu.items.length);
    // The first track of each championship.
    const tracks = await page.evaluate((names) => names.map((name) => {
      for (let i = 0; i < 40; i++) if (grachten.engine.gr_award(i) && grachten.engine.state().championship === name) return i;
      return -1;
    }), championships).catch((e) => { throw new Error(`tracks: ${e}`); });
    for (const [round, n] of [...championships.keys(), 0].entries()) {
      await page.evaluate((t) => grachten.engine.gr_award(t), tracks[n]);
      await wait(`(e, s) => s.screen === 5 && e.gr_mode() === 9`);
      const { award, championship } = await page.evaluate(() => grachten.engine.state());
      if (championship !== championships[n]) wrong.push(`ceremony of ${championship}, not ${championships[n]}`);
      const promised = !award || award.slice(1).some((line) => boat.test(line)); // up to 1.0.2 always
      await page.waitForTimeout(5500);
      await page.screenshot({ path: `${out}${edition}-${code}-${round}.png` });
      await page.keyboard.press('Enter', { delay: 80 });
      await wait('(e, s) => s.screen !== 5');
      const now = await menu(3);
      const lost = boats.filter((b) => !now.includes(b)), won = now.filter((b) => !boats.includes(b));
      counts.push(now.length);
      if (lost.length) wrong.push(`${championship} takes away ${lost}`);
      if (won.length > 1) wrong.push(`${championship} gives ${won.length} boats: ${won}`);
      if (promised !== won.length > 0) wrong.push(`${championship} ${promised ? 'promises a boat and gives none' : `gives ${won} without a word`}: ${award?.join(' / ')}`);
      boats = now;
    }
    if (boats.length !== all) wrong.push(`${boats.length} of ${all} boats in the end`);
  } catch (e) { wrong.push(String(e).split('\n')[0]); await page.screenshot({ path: `${out}${edition}-${code}-failed.png` }); }
  wrong.push(...page.problems);
  if (wrong.length) failed++;
  console.log(wrong.length ? 'FAIL' : 'ok  ', edition, code, `boats ${counts.join(' ')}`, wrong.map((w) => `\n     ${w}`).join(''));
  await page.context().close();
}));
await browser.close(); server.close();
process.exit(failed ? 1 : 0);
