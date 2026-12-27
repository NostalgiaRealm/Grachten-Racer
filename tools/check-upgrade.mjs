#!/usr/bin/env node
// A website update, rehearsed at the real address: Chromium with profiles and a disk cache of their
// own, and games.nostalgiarealm.com pointed at a server on this computer (a rule of that browser
// only). For the first release the older version is a simulated one: the same source with another
// version number, another program and another data list. Each update copies the new files first and
// index.html last, and keeps the old files, like tools/deploy-website.sh.
//   node tools/check-upgrade.mjs OLD_FOLDER NEW_FOLDER
// - returning: plays on the old version, closes the browser, comes back on the new one;
// - tab: stays open on the old version across the update and goes to a city it had not loaded;
// - clean: starts on the new one.
import { execFileSync } from 'node:child_process';
import { cpSync, mkdirSync, mkdtempSync, readFileSync, rmSync, statSync, utimesSync } from 'node:fs';
import { createServer } from 'node:https';
import { tmpdir } from 'node:os';
import { extname, join, resolve } from 'node:path';
import { chromium } from 'playwright';
import { giveName, launchOptions, state, until } from './lib/browser.mjs';

const [oldBuild, newBuild] = process.argv.slice(2).map((f) => resolve(f));
const work = mkdtempSync(join(tmpdir(), 'grachten-upgrade-'));
const site = join(work, 'grachtenracer');
let failed = 0;
const check = (ok, text) => { if (!ok) failed++; console.log(ok ? '  ok  ' : '  FAIL', text); };
const version = (folder) => /"version":"([^"]+)"/.exec(readFileSync(join(folder, 'index.html'), 'utf8'))[1];
const deploy = (folder) => {
  cpSync(folder, site, { recursive: true, filter: (f) => f !== join(folder, 'index.html') });
  cpSync(join(folder, 'index.html'), join(site, 'index.html'));
};

execFileSync('openssl', ['req', '-x509', '-newkey', 'rsa:2048', '-nodes', '-keyout', join(work, 'key'), '-out', join(work, 'cert'), '-days', '2', '-subj', '/CN=games.nostalgiarealm.com', '-addext', 'subjectAltName=DNS:games.nostalgiarealm.com'], { stdio: 'ignore' });
const spki = execFileSync('bash', ['-c', 'openssl x509 -in "$1" -pubkey -noout | openssl pkey -pubin -outform der | openssl dgst -sha256 -binary | base64', '-', join(work, 'cert')], { encoding: 'utf8' }).trim();
const TYPES = { '.html': 'text/html; charset=utf-8', '.js': 'text/javascript', '.css': 'text/css', '.json': 'application/json', '.wasm': 'application/wasm', '.webp': 'image/webp', '.svg': 'image/svg+xml' };
let requests = [];
const server = createServer({ key: readFileSync(join(work, 'key')), cert: readFileSync(join(work, 'cert')) }, (req, res) => {
  const path = new URL(req.url, 'https://x').pathname.replace(/\/$/, '/index.html');
  const file = join(work, path);
  let stat;
  try { stat = statSync(file); if (!stat.isFile() || !file.startsWith(site)) throw 0; } catch {
    requests.push([404, path]);
    res.writeHead(404, { 'Cache-Control': 'no-store' }).end();
    return;
  }
  // As Nginx makes them: from the time and the size, so an update that touches a file changes them.
  const etag = `"${Math.floor(stat.mtimeMs / 1000).toString(16)}-${stat.size.toString(16)}"`;
  const headers = {
    ETag: etag, 'Last-Modified': stat.mtime.toUTCString(), 'Content-Type': TYPES[extname(file)] || 'application/octet-stream',
    'Cache-Control': /\/(src|engine|data|music)\//.test(path) ? 'public, max-age=31536000, immutable' : 'no-cache',
  };
  if (req.headers['if-none-match'] === etag) {
    requests.push([304, path, 0]);
    res.writeHead(304, headers).end();
    return;
  }
  requests.push([200, path, stat.size]);
  res.writeHead(200, { ...headers, 'Content-Length': stat.size });
  res.end(readFileSync(file));
});
await new Promise((done) => { server.listen(0, '127.0.0.1', done); });
const address = 'https://games.nostalgiarealm.com/grachtenracer/';
const args = [...launchOptions('chromium').args, `--host-resolver-rules=MAP games.nostalgiarealm.com 127.0.0.1:${server.address().port}`, `--ignore-certificate-errors-spki-list=${spki}`];

const open = async (profile) => {
  const context = await chromium.launchPersistentContext(join(work, profile), { ...launchOptions('chromium'), args, viewport: { width: 960, height: 540 } });
  const page = context.pages()[0] || await context.newPage();
  page.problems = [];
  page.on('pageerror', (e) => page.problems.push(e.message));
  page.on('console', (m) => { if (m.type() === 'error') page.problems.push(m.text()); });
  await page.goto(address);
  await page.locator('#chooser button').first().waitFor({ timeout: 30000 }).catch(async () => { throw new Error(`no chooser: ${page.url()} ${page.problems} ${JSON.stringify(requests)} ${(await page.content()).slice(0, 300)}`); });
  await page.waitForTimeout(600);
  await page.locator('#chooser button').first().click();
  await page.waitForFunction(() => window.grachten?.panel, null, { timeout: 60000 });
  await until(page, '(s) => s.mode === 1', 60000);
  await page.keyboard.press('e', { delay: 60 });
  await giveName(page);
  await until(page, '(s) => s.screen === 1 && (s.mode === 4 || s.mode === 2)', 60000);
  await page.waitForTimeout(400);
  if ((await state(page)).mode === 4) await page.keyboard.press('Enter', { delay: 60 });
  await until(page, '(s) => s.screen === 1 && s.mode === 2', 20000);
  return [context, page];
};
const runs = async (page) => page.evaluate(() => JSON.parse(document.getElementById('release').textContent).version);
/** A race of one lap with the autopilot: its time goes into the high scores. */
async function race(page, track) {
  await page.evaluate((t) => { grachten.engine.gr_test(0, 1); grachten.engine.gr_race(t, 0, 9, 1); }, track);
  await until(page, '(s) => s.race && (s.race.help || s.race.state === 2) && s.screen === 9', 60000);
  if ((await state(page)).mode === 4) await page.keyboard.press('Enter', { delay: 60 });
  await until(page, '(s) => s.race?.state === 2', 30000);
  // The game's own steps, more of them for each picture, so that nobody waits for the whole race.
  const state7 = await page.evaluate(async () => {
    const { engine } = grachten;
    for (const end = performance.now() + 60000; performance.now() < end;) {
      for (let i = 0; i < 60; i++) engine.gr_frame(1000 / 60);
      if (engine.state().race?.state !== 2) return engine.state().race?.state;
      await new Promise((done) => { requestAnimationFrame(done); });
    }
    return 'still sailing';
  });
  if (state7 !== 7) await until(page, '(s) => s.race?.state === 7', 20000).catch(() => { throw new Error(`the race did not end: ${state7}`); });
  await page.keyboard.press('Enter', { delay: 60 });
  await until(page, '(s) => s.screen !== 9', 30000);
}
const saved = (page) => page.evaluate(() => Object.fromEntries(Object.entries(grachten.engine.saves()).map(([n, d]) => [n, [...d].join()])));
const traffic = () => {
  const list = requests;
  requests = [];
  const bad = list.filter(([s]) => s === 404);
  return { list, bad, text: `${list.length} requests, ${(list.reduce((n, r) => n + (r[2] || 0), 0) / 1e6).toFixed(1)} MB${bad.length ? `, missing ${bad.map((r) => r[1])}` : ''}` };
};

try {
  console.log(`${version(oldBuild)} -> ${version(newBuild)}`);
  deploy(oldBuild);
  let [context, page] = await open('returning');
  await page.evaluate(() => { grachten.settings.set('fps', true); grachten.settings.set('scale', 150); });
  await race(page, 0);
  const before = await saved(page);
  check(await runs(page) === version(oldBuild) && before['HIGHSCORE.IFF'], `returning: a race on ${version(oldBuild)}, saved ${Object.keys(before)}`);
  await page.waitForTimeout(500);
  await context.close();
  console.log(`       ${traffic().text}`);
  const [tabContext, tab] = await open('tab');
  traffic();

  deploy(newBuild);
  for (const pack of readFileSync(join(site, 'index.html'), 'utf8').match(/engine\/[\w-]+\.wasm/g)) utimesSync(join(site, pack), new Date(), new Date()); // same bytes, other validators

  [context, page] = await open('returning');
  let t = traffic();
  check(await runs(page) === version(newBuild), `returning: now ${await runs(page)}; ${t.text}`);
  check(!t.bad.length && t.list.reduce((n, r) => n + (r[2] || 0), 0) < 3e6, 'returning: loads only what changed');
  const after = await saved(page);
  check(before['HIGHSCORE.IFF'] === after['HIGHSCORE.IFF'], 'returning: the high scores are kept');
  check(await page.evaluate(() => grachten.settings.get('fps') && grachten.settings.get('scale') === 150), 'returning: the settings are kept');
  await race(page, 8);
  t = traffic();
  const grown = await saved(page);
  check(!t.bad.length && grown['HIGHSCORE.IFF'] !== after['HIGHSCORE.IFF'], `returning: a race in Venice is saved too; ${t.text}`);
  await page.waitForTimeout(500);
  await context.close();
  check(!page.problems.length, `returning: no errors ${page.problems.slice(0, 2)}`);
  [context, page] = await open('returning');
  check((await saved(page))['HIGHSCORE.IFF'] === grown['HIGHSCORE.IFF'], 'returning: and still there after another start');
  await context.close();
  traffic();

  await race(tab, 8);
  t = traffic();
  check(await runs(tab) === version(oldBuild) && !t.bad.length && !tab.problems.length, `tab: still ${await runs(tab)}, a race in Venice; ${t.text} ${tab.problems.slice(0, 2)}`);
  const own = await saved(tab);
  await tab.waitForTimeout(500);
  await tabContext.close();
  const [againContext, again] = await open('tab');
  check(await runs(again) === version(newBuild) && (await saved(again))['HIGHSCORE.IFF'] === own['HIGHSCORE.IFF'], 'tab: opened again it is the new version, with its score');
  await againContext.close();
  traffic();

  [context, page] = await open('clean');
  t = traffic();
  check(await runs(page) === version(newBuild) && !page.problems.length && !t.bad.length, `clean: ${await runs(page)}; ${t.text}`);
  await context.close();
} finally {
  server.close();
  server.closeAllConnections();
  rmSync(work, { recursive: true, force: true });
}
process.exitCode = failed ? 1 : 0;
