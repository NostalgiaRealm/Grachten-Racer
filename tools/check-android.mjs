#!/usr/bin/env node
// The game in Chrome on an Android device or emulator, with real taps from `adb shell input`:
// chooser, film, menu, a race on the touch wheel in portrait and landscape, a save after a relaunch,
// both editions. Method from A2 Racer 4's tools/check-android.mjs.
//   ANDROID_SERIAL=emulator-5590 node tools/check-android.mjs [folder]     (dist/web)
import { execFileSync, spawn } from 'node:child_process';
import { mkdirSync, writeFileSync } from 'node:fs';
import { homedir } from 'node:os';
import { join } from 'node:path';
import { _android } from 'playwright';
import { root, state, until } from './lib/browser.mjs';
import { serve } from './serve.mjs';

const ADB = process.env.ADB || join(homedir(), 'Android/Sdk/platform-tools/adb');
const serial = process.env.ANDROID_SERIAL;
if (!serial) throw new Error('ANDROID_SERIAL is missing: say which device is yours');
const out = `${root}work/android/`;
mkdirSync(out, { recursive: true });
const adb = (...a) => execFileSync(ADB, ['-s', serial, ...a], { encoding: 'utf8' }).trim();
const sh = (cmd) => adb('shell', cmd);
const sleep = (ms) => new Promise((done) => { setTimeout(done, ms); });
const results = [];
const check = (ok, text) => { results.push([!!ok, text]); console.log(ok ? '  ok  ' : '  FAIL', text); };

const server = await serve(process.argv[2] || `${root}dist/web`);
const port = new URL(server.url).port;
adb('reverse', `tcp:${port}`, `tcp:${port}`);
const device = (await _android.devices()).find((d) => d.serial() === serial);
const info = { model: device.model(), android: sh('getprop ro.build.version.release'), chrome: sh('dumpsys package com.android.chrome | grep versionName').split('\n')[0].split('=')[1] };
console.log(JSON.stringify(info));
const rotate = async (r) => { sh('settings put system accelerometer_rotation 0'); sh(`settings put system user_rotation ${r}`); await sleep(2500); };
await rotate(0);
await device.shell('am force-stop com.android.chrome');
let context = await device.launchBrowser();
const problems = [];
const watch = (p) => {
  p.on('pageerror', (e) => problems.push(e.message));
  p.on('console', (m) => { if (m.type() === 'error') problems.push(m.text().slice(0, 200)); });
  return p;
};
let page = watch(await context.newPage());

/** Where the page lies on the screen, from one real tap on it. */
async function place(x = 540, y = 1250) {
  for (let k = 0; k < 4; k++) {
    await page.evaluate(() => { window.tapped = null; addEventListener('pointerdown', (e) => { window.tapped = [e.clientX, e.clientY, devicePixelRatio]; }, { once: true, capture: true }); });
    sh(`input tap ${x} ${y}`);
    await sleep(700);
    const t = await page.evaluate(() => window.tapped);
    if (t) return { dpr: t[2], x: x - t[0] * t[2], y: y - t[1] * t[2] };
    const ui = sh('uiautomator dump /data/local/tmp/ui.xml > /dev/null 2>&1; cat /data/local/tmp/ui.xml; rm -f /data/local/tmp/ui.xml');
    const no = /text="(?:No thanks|Got it)"[^>]*bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"/.exec(ui);
    if (no) { sh(`input tap ${(+no[1] + +no[3]) >> 1} ${(+no[2] + +no[4]) >> 1}`); await sleep(1500); }
  }
  throw new Error('no tap reached the page');
}
async function on(selector, fx = 0.5, fy = 0.5) {
  const box = await page.locator(selector).boundingBox();
  return [Math.round(at.x + (box.x + box.width * fx) * at.dpr), Math.round(at.y + (box.y + box.height * fy) * at.dpr)];
}
const tap = async (selector) => { sh(`input tap ${(await on(selector)).join(' ')}`); await sleep(500); };
const picture = (name) => writeFileSync(`${out}${name}.png`, execFileSync(ADB, ['-s', serial, 'exec-out', 'screencap', '-p'], { maxBuffer: 5e7 }));
let at;

/** Holds the wheel with a real finger and says how far the boat came. */
async function drive(name) {
  const boat = async () => (await state(page)).race.boats.find((b) => b.player).at;
  const [x, y] = await on('#wheel', 0.5, 0.06);
  const from = await boat();
  const finger = spawn(ADB, ['-s', serial, 'shell', 'input', 'swipe', x, y, x, y, 5000].map(String));
  const gone = new Promise((done) => { finger.on('exit', done); });
  await sleep(3500);
  picture(name);
  const to = await boat();
  const fps = await page.evaluate(() => grachten.fps);
  await gone;
  const far = Math.round(Math.hypot(to[0] - from[0], to[2] - from[2]));
  const audio = await page.evaluate(() => grachten.engine.audio?.context?.state);
  check(far > 10, `${name}: the wheel drives ${far} m, ${Math.round(fps)} FPS, sound ${audio}`);
}

try {
  await page.setContent('<meta name="viewport" content="width=device-width, initial-scale=1"><body style="margin:0;height:100vh;background:#123"></body>');
  at = await place();
  for (const [index, edition] of ['grachtenracer', 'thamesracer', 'kameleon'].entries()) {
    if (process.env.EDITION && process.env.EDITION !== edition) continue;
    await rotate(0);
    await page.goto(server.url);
    await page.locator('#chooser button').first().waitFor({ timeout: 60000 });
    await sleep(700);
    picture(`${edition}-chooser`);
    await tap(`#chooser button >> nth=${index}`);
    if (edition === 'thamesracer') { await sleep(900); picture(`${edition}-languages`); await tap('#chooser .languages button >> nth=1'); }
    await page.waitForFunction(() => window.grachten?.panel, null, { timeout: 90000 });
    if (edition !== 'kameleon') await until(page, '(s) => s.mode === 1', 60000); // the Kameleon game has no film
    else await until(page, '(s) => s.mode === 3', 60000);
    await sleep(1500);
    at = await place(540, 1000); // the first tap may have opened full screen
    if (await page.locator('#skip').isVisible()) await tap('#skip');
    await until(page, '(s) => s.mode === 3', 60000);
    await sleep(800);
    for (const n of [0, 1, 2]) await tap(`#name-keyboard button >> nth=${n}`);
    picture(`${edition}-name`);
    await tap('#name-keyboard .widest');
    await until(page, '(s) => s.screen === 1 && (s.mode === 4 || s.mode === 2)', 60000);
    check((await state(page)).profile === 'Abc', `${edition}: a new player types a name with real taps`);
    if ((await state(page)).mode === 4) sh('input tap 540 1000');
    await until(page, '(s) => s.screen === 1 && s.mode === 2', 20000);
    await sleep(500);
    picture(`${edition}-menu`);
    check(true, `${edition}: chooser, film and menu with real taps`);
    await page.evaluate(() => grachten.engine.gr_race(0, 0, 9, 0));
    await until(page, '(s) => s.race && (s.race.state === 6 || s.race.state === 2 || s.race.help)', 90000);
    await sleep(1000);
    if ((await state(page)).mode === 4) sh('input tap 540 1000');
    await until(page, '(s) => s.race?.state === 2', 30000);
    at = await place(540, 1000);
    await drive(`${edition}-portrait`);
    await rotate(1);
    at = await place(1200, 300);
    await drive(`${edition}-landscape`);
    const size = await page.evaluate(() => [innerWidth / innerHeight, canvas.width / canvas.height]);
    check(Math.abs(size[0] - size[1]) < 0.03, `the picture follows the screen: ${size.map((v) => v.toFixed(2))}`);
  }
  const heap = await page.evaluate(() => grachten.engine.module.HEAPU8.length / 1048576);
  check(heap <= 192, `engine memory ${heap} MB`);
  // A film of the first edition again: the player and the switch in the panel are kept.
  await page.evaluate(() => grachten.settings.set('fps', true));
  await rotate(0);
  sh('input keyevent KEYCODE_HOME'); // as a player leaves; Chrome then writes to its disk
  await sleep(3000);
  await context.close();
  await device.shell('am force-stop com.android.chrome');
  context = await device.launchBrowser();
  page = watch(await context.newPage());
  await page.goto(`${server.url}?edition=kameleon&screen=1`);
  await page.waitForFunction(() => window.grachten?.panel, null, { timeout: 90000 });
  const kept = await page.evaluate(() => [grachten.settings.get('fps'), Object.keys(grachten.engine.saves())]);
  check(kept[0] && kept[1].includes('PROFILE.IFF'), `after Chrome was closed: ${JSON.stringify(kept)}`);
  check(!problems.length, `no errors ${problems.slice(0, 3).join(' | ')}`);
} finally {
  await context.close().catch(() => {});
  adb('reverse', '--remove', `tcp:${port}`);
  await device.close();
  server.close();
}
writeFileSync(`${out}summary.json`, JSON.stringify({ info, results, problems }, null, 1));
process.exit(results.some(([ok]) => !ok) ? 1 : 0);
