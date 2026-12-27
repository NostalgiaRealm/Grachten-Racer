#!/usr/bin/env node
// Launch check of a desktop build on Linux: chooser, main menu, a race, a saved player after a
// restart. Run it on a display of its own (xvfb-run) and through quiet-audio.
//   node tools/check-desktop.mjs [program]   (default release/linux-unpacked/grachtenracer)
import { mkdirSync, mkdtempSync, rmSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join, resolve } from 'node:path';
import { _electron as electron } from 'playwright';
import { root } from './lib/browser.mjs';

const program = resolve(process.argv[2] || `${root}release/linux-unpacked/grachtenracer`);
const out = `${root}work/desktop`;
mkdirSync(out, { recursive: true });
const profile = mkdtempSync(join(tmpdir(), 'grachtenracer-'));
let failed = 0;
const check = (ok, text) => { if (!ok) failed++; console.log(ok ? '  ok  ' : '  FAIL', text); };
const problems = [];
// Without this the window opens on the desktop of whoever uses this computer.
const env = { ...process.env, GRACHTENRACER_USER_DATA: profile, XDG_SESSION_TYPE: 'x11' };
delete env.WAYLAND_DISPLAY;
async function start() {
  const app = await electron.launch({ executablePath: program, args: ['--ignore-gpu-blocklist', '--use-gl=angle', '--use-angle=gl'], env, timeout: 60000 });
  const page = await app.firstWindow();
  page.on('pageerror', (e) => problems.push(e.message));
  page.on('console', (m) => { if (m.type() === 'error') problems.push(m.text()); });
  page.on('response', (r) => { if (r.status() >= 400) problems.push(`${r.status()} ${r.url()}`); });
  await page.locator('#chooser button').first().waitFor({ timeout: 60000 });
  await page.waitForTimeout(700);
  return { app, page };
}
// Asked from outside, because the package's content policy forbids strings as code.
async function until(page, test) {
  for (const end = Date.now() + 60000; Date.now() < end; await page.waitForTimeout(100)) {
    if (test(await page.evaluate(() => (window.grachten?.panel ? window.grachten.engine.state() : {})))) return;
  }
  throw new Error(`not reached: ${test}`);
}
const press = async (page, k) => { await page.keyboard.press(k, { delay: 60 }); await page.waitForTimeout(400); };

let { app, page } = await start();
check(true, `chooser: ${JSON.stringify(await app.evaluate(({ app }) => [app.getName(), app.getVersion(), process.versions.electron]))}`);
await page.screenshot({ path: `${out}/chooser.png` });
await page.locator('#chooser button').first().click();
await until(page, (s) => s.mode === 1);
await page.waitForTimeout(1500);
await page.screenshot({ path: `${out}/film.png` });
await press(page, 'e');
await until(page, (s) => s.mode === 3);
await press(page, 'Enter'); // nothing without a name
await page.keyboard.type('Speler', { delay: 60 });
await page.screenshot({ path: `${out}/name.png` });
await press(page, 'Enter');
await until(page, (s) => s.screen === 1 && s.mode === 4);
await press(page, 'Enter');
await until(page, (s) => s.screen === 1 && s.mode === 2);
await page.screenshot({ path: `${out}/menu.png` });
check(true, 'main menu');
await page.evaluate(() => { grachten.settings.set('fps', true); grachten.engine.gr_race(0, 0, 9, 1); });
await until(page, (s) => s.race?.state === 2 || s.race?.help);
await press(page, 'Enter');
await until(page, (s) => s.race?.state === 2);
await page.waitForTimeout(6000);
await page.screenshot({ path: `${out}/race.png` });
check(true, `race, ${await page.locator('#fps').textContent()}`);
const music = await page.evaluate(() => { const m = grachten.engine.audio.music; return m && [m.element.currentTime, m.element.duration, m.element.paused]; });
check(music && music[0] > 2 && music[1] > 300 && !music[2], `music: ${JSON.stringify(music)}`);
await app.close();
({ app, page } = await start());
await page.locator('#chooser button').first().click();
await until(page, (s) => s.mode === 1);
const kept = await page.evaluate(() => [grachten.settings.get('fps'), Object.keys(grachten.engine.saves())]);
check(kept[0] && kept[1].includes('PROFILE.IFF'), `after a restart: ${JSON.stringify(kept)}`);
await app.close();
check(!problems.length, `no errors ${problems.slice(0, 3)}`);
rmSync(profile, { recursive: true, force: true });
process.exitCode = failed ? 1 : 0;
