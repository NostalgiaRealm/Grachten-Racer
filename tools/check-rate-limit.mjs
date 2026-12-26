#!/usr/bin/env node
// The game from a host that refuses requests: past --limit requests in --window seconds the server
// answers 429 (or 503) to everything. The game has to start, show that it waits, open a race, save,
// and have the bytes of the release in memory. In the last round nothing is refused, but the first
// answer for the program, the file list and every pack ends halfway, without an error.
// Starts its own server, on this computer only.
//   node tools/check-rate-limit.mjs [chromium|firefox|webkit] [folder]
import { createHash } from 'node:crypto';
import { createServer, request } from 'node:http';
import { readFileSync } from 'node:fs';
import { join } from 'node:path';
import { gunzipSync } from 'node:zlib';
import { launch, openGame, root, state, until } from './lib/browser.mjs';
import { serve } from './serve.mjs';

const engine = process.argv[2] || 'chromium';
const folder = join(root, process.argv[3] || 'dist/web');
const inner = await serve(folder);
const browser = await launch(engine);
let failed = 0;
const check = (ok, text) => { if (!ok) failed++; console.log(ok ? '  ok  ' : '  FAIL', text); };

for (const { status, limit, seconds, retryAfter, cut } of [
  { limit: 0 },
  { status: 429, limit: 8, seconds: 4 },
  { status: 429, limit: 8, seconds: 4, retryAfter: 3 },
  { status: 503, limit: 8, seconds: 4 },
  { limit: 0, cut: true },
]) {
  console.log(limit ? `${engine}: ${status} after ${limit} requests in ${seconds} s${retryAfter ? `, Retry-After ${retryAfter}` : ''}` : `${engine}: ${cut ? 'answers that end halfway' : 'no limit'}`);
  const times = [];
  const counts = { all: 0, refused: 0 };
  const cuts = new Set();
  const proxy = createServer((req, res) => {
    const now = Date.now();
    counts.all++;
    while (times.length && times[0] <= now - seconds * 1000) times.shift();
    if (limit && times.length >= limit) {
      counts.refused++;
      res.writeHead(status, { 'Content-Type': 'text/html', ...(retryAfter ? { 'Retry-After': String(retryAfter) } : {}) });
      res.end('<h1>Too Many Requests</h1>');
      return;
    }
    times.push(now);
    req.pipe(request(new URL(req.url, inner.url), { method: req.method, headers: req.headers }, (answer) => {
      const { pathname } = new URL(req.url, inner.url);
      if (cut && answer.statusCode === 200 && /\/data\/|\.wasm$/.test(pathname) && !cuts.has(pathname)) {
        cuts.add(pathname);
        const parts = [];
        answer.on('data', (part) => parts.push(part)).on('end', () => {
          const body = Buffer.concat(parts);
          const { 'content-length': _, ...headers } = answer.headers;
          res.writeHead(200, headers);
          res.end(body.subarray(0, body.length >> 1));
        });
        return;
      }
      res.writeHead(answer.statusCode, answer.headers);
      answer.pipe(res);
    }).on('error', () => res.destroy()));
  });
  await new Promise((done) => { proxy.listen(0, '127.0.0.1', done); });
  try {
    const page = await openGame(browser, `http://127.0.0.1:${proxy.address().port}/`, '?edition=grachtenracer&screen=1', { chooser: true });
    const waits = page.waitForFunction(() => /server is druk|server is busy/.test(document.getElementById('loading-text').textContent + document.getElementById('notice').textContent), null, { timeout: 90000 }).then(() => true, () => false);
    await page.waitForFunction(() => window.grachten?.panel, null, { timeout: 120000 });
    await until(page, '(s) => s.screen === 1 && s.mode === 4', 60000);
    console.log(`       ${counts.all} requests to the main menu`);
    await page.evaluate(() => { grachten.engine.gr_key(13, 1); grachten.engine.gr_key(13, 0); });
    await page.waitForTimeout(500);
    const start = counts.all;
    await page.evaluate(() => grachten.engine.gr_race(8, 0, 9, 1)); // Venice: other files than were prefetched
    await until(page, '(s) => s.race && (s.race.state === 6 || s.race.help)', 120000);
    console.log(`       ${counts.all - start} more to a race`);
    if (limit) {
      check(counts.refused > 0, `${counts.refused} of ${counts.all} requests were refused`);
      check(await waits, 'the player saw that the game waits');
    }
    if (cut) check([...cuts].some((f) => f.endsWith('.wasm')) && [...cuts].some((f) => f.endsWith('.json')) && cuts.size > 10, `${cuts.size} files ended halfway the first time`);
    await page.evaluate(() => { grachten.engine.gr_key(13, 1); grachten.engine.gr_key(13, 0); });
    await until(page, '(s) => s.race?.state === 2', 30000);
    check(true, 'the race runs');
    const { packs, names } = await page.evaluate(async () => {
      const hex = async (d) => [...new Uint8Array(await crypto.subtle.digest('SHA-256', d))].join();
      const { files } = grachten;
      const there = [];
      for (const [i, pack] of files.packs.entries()) if (pack.data) there.push([files.manifest.packs[i].file, await hex(pack.data)]);
      return { packs: there, names: Object.keys(grachten.engine.saves()) };
    });
    const wrong = packs.filter(([file, sum]) => [...createHash('sha256').update(gunzipSync(readFileSync(join(folder, 'data', file)))).digest()].join() !== sum);
    check(packs.length > 5 && !wrong.length, `${packs.length} packs in memory, ${wrong.length} differ from the release`);
    check(names.includes('PROFILE.IFF'), `saved: ${names}`);
    const errors = page.problems.filter((p) => !/status of (429|503)/.test(p) && !((limit || cut) && /blocked because of a disallowed MIME type/.test(p))
      && !(cut && /input is ended without reaching the stream end/.test(p))); // Firefox reports the packs that ended halfway
    check(!errors.length, `no errors ${errors.slice(0, 2).join(' | ')}`);
    await page.context().close();
  } catch (error) { check(false, String(error).split('\n')[0]); }
  proxy.close();
  proxy.closeAllConnections();
}
await browser.close();
inner.close();
process.exitCode = failed ? 1 : 0;
process.exit(process.exitCode || 0); // a stopped download can keep a connection open
