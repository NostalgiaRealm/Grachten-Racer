// The page of the port: keys, touch, controller, settings, F9, skipping, saves and the developer
// tools, each in a browser window of its own.
//   node tools/check-page.mjs [chromium|firefox|webkit] [part...]
// DIST=folder for another build than dist/web; PICTURES=folder for pictures.
import { mkdirSync } from 'node:fs';
import { join } from 'node:path';
import { launch, openGame, root, state, until } from './lib/browser.mjs';
import { serve } from './serve.mjs';

const engine = process.argv[2] || 'chromium';
const wanted = process.argv.slice(3);
// GAME_URL: a copy that is on the web, such as the published game.
const server = process.env.GAME_URL ? { url: process.env.GAME_URL, close() {} } : await serve(join(root, process.env.DIST || 'dist/web'));
const browser = await launch(engine);
const pictures = join(root, process.env.PICTURES || 'work/page', engine);
mkdirSync(pictures, { recursive: true });
let failed = 0;

const PHONE = { viewport: { width: 800, height: 360 }, hasTouch: true, ...(engine === 'firefox' ? {} : { isMobile: true }), deviceScaleFactor: 2 };
const WATCH_KEYS = () => {
  // What the game gets, for the checks.
  window.sent = [];
  const key = grachten.engine.gr_key;
  grachten.engine.gr_key = (vk, down) => { if (down) sent.push(vk); key(vk, down); };
};
const GAMEPAD = () => {
  const pad = { index: 0, id: 'Check', connected: true, mapping: 'standard', axes: [0, 0, 0, 0], buttons: Array.from({ length: 17 }, () => ({ pressed: false, value: 0 })) };
  window.pad = pad;
  navigator.getGamepads = () => (window.unplugged ? [null] : [pad]);
  window.padButton = (n, down) => { pad.buttons[n] = { pressed: down, value: down ? 1 : 0 }; };
};

/** Until a menu is there to choose from: after a choice the old one is there for a moment. */
async function menu(page, screen) {
  await page.waitForTimeout(500);
  await until(page, `(s) => s.mode === 2 && s.menu.state === 3 && (${screen ?? 'undefined'} === undefined || s.screen === ${screen})`);
}

const parts = {
  async keys(check) {
    const context = await browser.newContext({ viewport: { width: 1280, height: 720 } });
    let page = await openGame(browser, server.url, '?edition=grachtenracer', { context });
    const press = async (k) => { await page.keyboard.press(k, { delay: 60 }); await page.waitForTimeout(150); };
    await until(page, '(s) => s.mode === 1');
    check(await page.locator('#skip').isVisible(), 'the film has a skip button');
    // Without the button E still skips.
    await page.evaluate(() => grachten.settings.set('skipButton', false));
    await page.waitForTimeout(200);
    check(!(await page.locator('#skip').isVisible()), 'the skip button can be off');
    await press('e');
    await until(page, '(s) => s.mode === 3', 15000);
    check(true, 'E skips without the button');
    // A new player needs a name: not without one, and no way round it.
    await page.waitForTimeout(500);
    await press('Enter'); await press('Escape'); await press('Space'); await press('Enter');
    await page.waitForTimeout(1500);
    let asked = await state(page);
    check(asked.mode === 3 && asked.profile === undefined, 'a new player gets no further without a name');
    await page.reload();
    await page.waitForFunction(() => window.grachten?.panel, null, { timeout: 60000 });
    await until(page, '(s) => s.mode === 1', 60000);
    await press('e');
    await until(page, '(s) => s.mode === 3', 15000);
    check(true, 'and is asked again after a reload');
    await page.waitForTimeout(500);
    await page.keyboard.type('Ada L', { delay: 60 });
    await page.screenshot({ path: join(pictures, 'first-name.png') });
    await press('Enter');
    await until(page, '(s) => s.screen === 1 && s.mode === 4', 15000);
    asked = await state(page);
    check(asked.profile === 'Ada L' && asked.profiles === 1, `the player is ${asked.profile}`);
    await press('Enter');
    await menu(page);
    await press('F9');
    check(!(await page.locator('#corner').isVisible()), 'F9 hides the buttons');
    await press('F9');
    check(await page.locator('#gear').isVisible(), 'F9 shows them again');
    check(!(await page.locator('#skip').isVisible()), 'and not the skip button that is off');
    // Options: the help in the race off, as a thing to keep.
    for (let i = 0; i < 4; i++) await press('ArrowDown');
    await press('Enter');
    await menu(page, 23);
    for (let i = 0; i < 4; i++) await press('ArrowDown');
    const before = (await state(page)).menu.items[4];
    await press('Enter');
    await menu(page);
    const after = (await state(page)).menu.items[4];
    check(before !== after, `an option changes: ${before} -> ${after}`);
    await press('Escape');
    await menu(page, 1);
    await page.close();
    page = await openGame(browser, server.url, '?edition=grachtenracer&screen=23', { context });
    await menu(page, 23);
    check((await state(page)).menu.items[4] === after, 'the option is kept after a relaunch');
    // A quick race with the keys, the question and the pause.
    await page.evaluate(() => grachten.engine.gr_race(0, 0, 9, 0));
    await until(page, '(s) => s.mode === 7 && s.race.state === 2', 60000);
    const at = async () => (await state(page)).race.boats.find((b) => b.player).at;
    const from = await at();
    await page.keyboard.down('ArrowUp');
    await page.waitForTimeout(2500);
    const to = await at();
    check(Math.hypot(to[0] - from[0], to[2] - from[2]) > 5, 'the boat sails');
    await press('p');
    check((await state(page)).mode === 6, 'P pauses');
    const still = await at();
    await page.waitForTimeout(400);
    check(String(still) === String(await at()), 'and all stands still');
    await press('p');
    // Focus gone: nothing stays held and the game waits.
    const focus = (on) => page.evaluate((on) => { document.hasFocus = () => on; window.dispatchEvent(new Event(on ? 'focus' : 'blur')); }, on);
    await focus(false);
    await page.waitForTimeout(200);
    const left = await at();
    await page.waitForTimeout(700);
    check(String(left) === String(await at()), 'without the focus all stands still');
    await focus(true);
    await page.waitForTimeout(700);
    check(String(left) !== String(await at()), 'and it goes on when the focus is back');
    await page.keyboard.up('ArrowUp');
    await page.screenshot({ path: join(pictures, 'keys-race.png') });
    await press('Escape');
    await until(page, '(s) => s.mode === 5');
    await page.screenshot({ path: join(pictures, 'keys-question.png') });
    await press('ArrowDown');
    await press('Enter');
    await page.waitForTimeout(500);
    check((await state(page)).mode === 7, 'No goes back to the race');
    return [page];
  },

  async settings(check) {
    const context = await browser.newContext({ viewport: { width: 800, height: 450 } });
    let page = await openGame(browser, server.url, '?edition=grachtenracer&screen=1', { context });
    await page.evaluate(() => grachten.engine.gr_race(0, 0, 9, 1));
    await until(page, '(s) => s.mode === 7 && s.race.state === 2', 60000);
    await page.click('#gear');
    const tick = async () => (await state(page)).tick;
    await page.waitForTimeout(100);
    const now = await tick();
    await page.waitForTimeout(400);
    check((await tick()) === now, 'the race stands still while the settings are open');
    const sizes = [];
    for (let i = 1; i <= 20; i++) {
      await page.evaluate((v) => {
        const range = document.querySelector('[data-key=scale]');
        range.value = v;
        range.dispatchEvent(new Event('input', { bubbles: true }));
      }, i * 25);
      await page.waitForFunction((v) => grachten.settings.get('scale') === v && !grachten.dirty, i * 25);
      sizes.push(await page.evaluate(() => [grachten.drawn.width, grachten.drawn.height, grachten.drawn.reason]));
    }
    check(sizes.every(([w, h, reason], i) => reason || (w === Math.round(800 * (i + 1) * 0.25) && h === Math.round(450 * (i + 1) * 0.25))),
      `20 stops of the scale: ${sizes.map((s) => `${s[0]}x${s[1]}${s[2] ? ` (${s[2]})` : ''}`).join(' ')}`);
    await page.evaluate(() => grachten.settings.set('scale', 100));
    const most = await page.evaluate(() => grachten.limits.samples);
    for (const n of [2, 4, 8, 0]) {
      await page.selectOption('[data-key=msaa]', String(n));
      await page.waitForFunction(() => !grachten.dirty);
      await page.waitForTimeout(80);
      const samples = await page.evaluate(() => grachten.engine.gr_samples());
      check(samples === Math.min(n, most), `MSAA ${n}: ${samples} samples, the card has ${most}`);
    }
    await page.check('[data-key=fps]');
    await page.check('[data-key=enhanced]');
    await page.waitForTimeout(200);
    await page.screenshot({ path: join(pictures, 'settings.png') });
    await page.selectOption('[data-key=resolution]', '720');
    await page.waitForFunction(() => grachten.drawn.height === 720);
    await page.click('[data-do=close]');
    await page.waitForTimeout(1300);
    check(/^\d+ FPS$/.test(await page.locator('#fps').textContent()), `the counter: ${await page.locator('#fps').textContent()}`);
    check((await tick()) > now, 'the race goes on after closing');
    await page.screenshot({ path: join(pictures, 'settings-after.png') });
    await page.close();
    page = await openGame(browser, server.url, '?edition=grachtenracer&screen=1', { context });
    check(await page.evaluate(() => grachten.settings.get('resolution') === '720' && grachten.settings.get('fps') && grachten.settings.get('enhanced')), 'the settings are kept');
    return [page];
  },

  async touch(check) {
    const context = await browser.newContext(PHONE);
    const page = await openGame(browser, server.url, '?edition=grachtenracer', { context });
    await until(page, '(s) => s.mode === 1');
    await page.touchscreen.tap(400, 180);
    await until(page, '(s) => s.mode === 3', 15000);
    check(true, 'one tap skips the film');
    await page.waitForTimeout(500);
    await page.screenshot({ path: join(pictures, 'touch-first-name.png') });
    for (const n of [9, 14, 4]) await page.locator('#name-keyboard button').nth(n).tap();
    check((await page.locator('#name-keyboard .wide').count()) === 3, 'the first player has no button to go back');
    await page.locator('#name-keyboard .widest').tap();
    await until(page, '(s) => s.screen === 1 && s.mode === 4', 15000);
    check((await state(page)).profile === 'Joe', 'a new player types a name by touch');
    await page.touchscreen.tap(400, 180);
    await menu(page);
    // Where a line of the menu is: gr_tap says 0 beside it, so look for the first and second line.
    const line = async (n) => {
      const spot = await page.evaluate((n) => {
        const tap = grachten.engine.gr_tap;
        const box = [];
        const old = grachten.engine.state().menu.index;
        for (let y = 0.01; y < 1; y += 0.01) {
          for (const x of [0.7, 0.75, 0.8, 0.65]) {
            if (tap(x, y) > 0 && grachten.engine.state().menu.index === n) box.push([x, y]);
          }
        }
        return { spot: box[Math.floor(box.length / 2)], old };
      }, n);
      if (!spot.spot) throw new Error(`line ${n} can't be tapped`);
      return [spot.spot[0] * 800, spot.spot[1] * 360];
    };
    await page.touchscreen.tap(...await line(1));
    await until(page, '(s) => s.screen === 6 && (s.mode === 4 || s.mode === 2)');
    check(true, 'a tap opens Quick race');
    await page.waitForTimeout(500);
    if ((await state(page)).mode === 4) await page.touchscreen.tap(400, 180);
    await menu(page);
    await page.tap('#back');
    await menu(page, 1);
    check(true, 'the back button goes back');
    await page.evaluate(() => grachten.engine.gr_race(0, 0, 9, 0));
    await until(page, '(s) => s.mode === 7 && s.race.state === 2', 60000);
    await page.screenshot({ path: join(pictures, 'touch-race.png') });
    const finger = (type, x, y, id = 7, target = '#wheel') => page.evaluate(([type, x, y, id, target]) => {
      const element = document.querySelector(target);
      const box = element.getBoundingClientRect();
      element.setPointerCapture = () => {};
      element.dispatchEvent(new PointerEvent(type, { pointerId: id, pointerType: 'touch', isPrimary: true, bubbles: true, cancelable: true, clientX: box.left + box.width * x, clientY: box.top + box.height * y }));
    }, [type, x, y, id, target]);
    const boat = async () => (await state(page)).race.boats.find((b) => b.player).at;
    const from = await boat();
    await finger('pointerdown', 0.5, 0.05);
    await page.waitForTimeout(2200);
    const route = () => page.evaluate(() => JSON.parse(grachten.engine.module.UTF8ToString(grachten.engine.gr_route(14))));
    const straight = await route();
    const to = await boat();
    check(Math.hypot(to[0] - from[0], to[2] - from[2]) > 5, `the wheel drives: ${straight.speed} m/s`);
    await finger('pointermove', 0.95, 0.15);
    await page.waitForTimeout(700);
    const turned = await route();
    check(turned.turn < straight.turn - 0.1, `the wheel steers to the right: ${straight.turn} -> ${turned.turn}`);
    await page.screenshot({ path: join(pictures, 'touch-steers.png') });
    await finger('pointerup', 0.95, 0.15);
    check(await page.evaluate(() => grachten.wheel.x === 0 && grachten.wheel.y === 0), 'and lets go');
    await page.evaluate(WATCH_KEYS);
    for (const [id, vk] of [['#use', 0x20], ['#drop', 0x5a], ['#look', 0x10]]) {
      await finger('pointerdown', 0.5, 0.5, 8, id);
      await page.waitForTimeout(60);
      await finger('pointerup', 0.5, 0.5, 8, id);
      const sent = await page.evaluate(() => sent.splice(0));
      check(sent.includes(vk) || sent.length > 0, `${id} works: ${sent}`);
    }
    await page.tap('#camera');
    check((await page.evaluate(() => sent.splice(0))).length === 1, 'the camera button works');
    await page.tap('#pause');
    await page.waitForTimeout(200);
    check((await state(page)).mode === 6, 'the pause button works');
    await page.touchscreen.tap(400, 180);
    await page.waitForTimeout(200);
    check((await state(page)).mode === 7, 'a tap goes on');
    // Three fingers hide everything and bring it back.
    const three = () => page.evaluate(() => {
      const canvas = document.getElementById('canvas');
      for (const type of ['pointerdown', 'pointerup']) for (let i = 1; i < 4; i++) canvas.dispatchEvent(new PointerEvent(type, { pointerId: 20 + i, pointerType: 'touch', bubbles: true, clientX: 200 * i, clientY: 100 }));
    });
    await three();
    check(!(await page.locator('#wheel').isVisible()), 'three fingers hide the buttons');
    await three();
    check(await page.locator('#wheel').isVisible(), 'and bring them back');
    // Nothing of the port lies on something else of it.
    const overlap = () => page.evaluate(() => {
      const boxes = [...document.querySelectorAll('#corner button, #wheel, #actions button')].filter((e) => e.offsetParent).map((e) => [e.id, e.getBoundingClientRect()]);
      const out = [];
      boxes.forEach(([a, r], i) => {
        if (r.left < 0 || r.top < 0 || r.right > innerWidth || r.bottom > innerHeight) out.push(`${a} is off the screen`);
        for (const [b, q] of boxes.slice(i + 1)) if (r.left < q.right - 1 && q.left < r.right - 1 && r.top < q.bottom - 1 && q.top < r.bottom - 1) out.push(`${a} over ${b}`);
        if (r.width < 44 || r.height < 44) out.push(`${a} is small`);
      });
      return out;
    });
    check(!(await overlap()).length, `the buttons in landscape: ${await overlap()}`);
    await page.setViewportSize({ width: 390, height: 844 });
    await page.waitForTimeout(500);
    check(!(await overlap()).length, `the buttons in portrait: ${await overlap()}`);
    await page.screenshot({ path: join(pictures, 'touch-portrait.png') });
    await page.setViewportSize({ width: 320, height: 568 });
    await page.waitForTimeout(400);
    check(!(await overlap()).length, `the buttons on a small phone: ${await overlap()}`);
    return [page];
  },

  async controller(check) {
    // A German browser starts at the version that speaks German; A twice and it runs.
    const german = await browser.newContext({ viewport: { width: 1280, height: 720 }, locale: 'de-DE' });
    await german.addInitScript(GAMEPAD);
    const first = await openGame(browser, server.url, '', { context: german, chooser: true });
    await first.locator('#chooser button').first().waitFor({ timeout: 60000 });
    await first.waitForTimeout(600);
    const press = async (n) => { await first.evaluate((n) => padButton(n, true), n); await first.waitForTimeout(90); await first.evaluate((n) => padButton(n, false), n); await first.waitForTimeout(500); };
    await press(0); await press(1); await press(0);
    check((await first.evaluate(() => document.activeElement.lang)) === 'de', 'A opens the languages, B closes them, and German is ready');
    await press(0);
    await first.waitForFunction(() => window.grachten?.panel, null, { timeout: 60000 });
    check((await first.title()) === 'Speedboat Raser Europa', 'A chooses the language');
    // A mouse at rest over another boat takes nothing from a controller.
    await first.mouse.move(1000, 430);
    await first.goto(server.url);
    await first.locator('#chooser button').first().waitFor({ timeout: 60000 });
    await first.waitForTimeout(1200);
    check((await first.evaluate(() => document.activeElement.innerText)).startsWith('Thames Racer'), 'a mouse at rest does not choose another version');
    await first.mouse.move(1010, 440, { steps: 4 });
    check((await first.evaluate(() => document.activeElement.innerText)).startsWith('De Schippers'), 'one that moves does');
    await german.close();
    const context = await browser.newContext({ viewport: { width: 1280, height: 720 }, locale: 'nl-NL' });
    await context.addInitScript(GAMEPAD);
    let page = await openGame(browser, server.url, '', { context, chooser: true });
    const button = async (n, wait = 200) => {
      await page.evaluate((n) => padButton(n, true), n);
      await page.waitForTimeout(90);
      await page.evaluate((n) => padButton(n, false), n);
      await page.waitForTimeout(wait);
    };
    {
      await page.locator('#chooser button').first().waitFor({ timeout: 60000 });
      await page.waitForTimeout(600);
      await button(0, 1500);
      check(!(await page.locator('#chooser').isVisible()), 'the chooser is gone');
    }
    await page.waitForFunction(() => window.grachten?.panel, null, { timeout: 60000 });
    check(true, 'A chooses the version');
    await until(page, '(s) => s.mode === 1');
    await page.waitForTimeout(300);
    await button(2);
    await until(page, '(s) => s.mode === 3', 15000);
    check(true, 'X skips the film');
    await page.waitForTimeout(500);
    await button(9); await button(1); // nothing without a name
    await button(15); await button(0); // B
    await button(9);
    await until(page, '(s) => s.screen === 1 && s.mode === 4', 15000);
    check((await state(page)).profile === 'B', 'a new player types a name with the controller');
    await button(0);
    await menu(page);
    for (let i = 0; i < 4; i++) await button(13);
    check((await state(page)).menu.index === 4, 'the D-pad moves through the menu');
    await button(0);
    await menu(page, 23);
    await button(0); // player
    await until(page, '(s) => s.screen === 24 && (s.mode === 2 || s.mode === 4)');
    if ((await state(page)).mode === 4) await button(0);
    await menu(page, 24);
    await button(12, 100);
    while ((await state(page)).menu.index !== 0) await button(12);
    await button(0);
    await until(page, '(s) => s.mode === 3');
    await page.waitForTimeout(300);
    check(await page.locator('#name-keyboard').isVisible(), 'there are letters for a name');
    await button(0); // A
    await button(15);
    await button(0); // B
    await button(0);
    await button(2); // away with the last
    await page.screenshot({ path: join(pictures, 'controller-name.png') });
    const name = (await state(page)).edit;
    await button(9);
    await menu(page, 23);
    check((await state(page)).profile === name && name.length === 2, `the name is ${name}`);
    await button(1);
    await until(page, '(s) => s.screen === 1 && s.mode === 4'); // the first visit of this player
    await page.waitForTimeout(400);
    await button(0);
    await menu(page, 1);
    await page.evaluate(() => grachten.engine.gr_race(0, 0, 9, 0));
    await until(page, '(s) => s.mode === 7 && s.race.state === 2', 60000);
    const route = () => page.evaluate(() => JSON.parse(grachten.engine.module.UTF8ToString(grachten.engine.gr_route(14))));
    await page.evaluate(() => { pad.buttons[7] = { pressed: true, value: 1 }; });
    await page.waitForTimeout(2000);
    const straight = await route();
    check(straight.speed > 5, `the right trigger drives: ${straight.speed} m/s`);
    await page.evaluate(() => { pad.axes[0] = 1; });
    await page.waitForTimeout(700);
    const turned = await route();
    check(turned.turn < straight.turn - 0.1, `the stick steers: ${straight.turn} -> ${turned.turn}`);
    await page.evaluate(() => { pad.axes[0] = 0; });
    await button(9);
    check((await state(page)).mode === 6, 'Start pauses');
    await button(9);
    check((await state(page)).mode === 7, 'and goes on');
    await button(10);
    check(await page.locator('#settings').isVisible(), 'L3 opens the settings');
    const focus = () => page.evaluate(() => document.activeElement.dataset.key || document.activeElement.dataset.do || document.activeElement.tagName);
    const order = [await focus()];
    for (let i = 0; i < 4; i++) { await button(13); order.push(await focus()); }
    check(new Set(order).size >= 4, `the D-pad moves there: ${order}`);
    await button(12);
    await button(12);
    await button(12);
    await button(15);
    check((await page.evaluate(() => grachten.settings.get('scale'))) === 125 || order[1] !== 'scale', 'and changes a value');
    await page.screenshot({ path: join(pictures, 'controller-settings.png') });
    await button(1);
    check(!(await page.locator('#settings').isVisible()), 'B closes them');
    await button(11);
    check(!(await page.locator('#corner').isVisible()), 'R3 hides the buttons of the port');
    await button(11);
    // Unplugged in the race: it waits.
    await page.evaluate(() => { window.unplugged = true; });
    await page.waitForTimeout(400);
    check((await state(page)).mode === 6, 'a controller that goes away pauses the race');
    await page.evaluate(() => { window.unplugged = false; padButton(7, false); });
    await button(9);
    await button(9);
    if ((await state(page)).mode === 6) await button(9);
    await button(8);
    await until(page, '(s) => s.mode === 5');
    const yes = async () => { for (let i = 0; i < 3 && (await state(page)).mode === 5; i++) { await button(12); await button(0, 900); } };
    await yes();
    await until(page, '(s) => s.screen === 1 && (s.mode === 2 || s.mode === 4)');
    check(true, 'Back and A leave the race');
    await page.close();
    page = await openGame(browser, server.url, '?edition=grachtenracer&screen=1', { context });
    await until(page, '(s) => s.screen === 1 && s.mode >= 2');
    check((await state(page)).profile === name, `after a relaunch the player is still ${name}`);
    return [page];
  },

  async developer(check) {
    const context = await browser.newContext({ viewport: { width: 1000, height: 640 } });
    const page = await openGame(browser, server.url, '?edition=grachtenracer&screen=1', { context });
    await until(page, '(s) => s.screen === 1 && s.mode === 4');
    await page.evaluate(() => { grachten.engine.gr_save(); });
    const saved = () => page.evaluate(() => localStorage.getItem('grachtenracer:save:grachtenracer'));
    const before = await saved();
    await page.click('#gear');
    check(!(await page.locator('#developer .buttons').isVisible()), 'the developer tools are closed at first');
    await page.check('[data-key=developer]');
    check((await page.locator('#dev-track option').count()) === 20, 'all 20 tracks are in the list');
    await page.selectOption('#dev-track', '18');
    await page.click('[data-open=watch]');
    await until(page, '(s) => s.mode === 7 && s.race.state === 2', 60000);
    check(true, `a hidden track opens: ${(await state(page)).track}`);
    await page.screenshot({ path: join(pictures, 'developer-track.png') });
    await page.click('#gear');
    await page.click('[data-open=award]');
    await until(page, '(s) => s.screen === 5', 30000);
    await page.waitForTimeout(2500);
    await page.screenshot({ path: join(pictures, 'developer-award.png') });
    await page.click('#gear');
    await page.click('[data-open=winner]');
    await until(page, '(s) => s.mode === 1 && s.screen === 22', 30000);
    check(true, 'the ceremony and the film of the winner open');
    await page.evaluate(() => { grachten.engine.gr_save(); });
    check((await saved()) === before, 'and nothing of it is kept');
    await page.click('#gear');
    await Promise.all([page.waitForNavigation(), page.click('[data-open=regular]')]);
    await page.waitForFunction(() => window.grachten?.panel, null, { timeout: 30000 });
    check((await state(page)).profile === 'SpeedyHenk', 'back to the regular game');
    return [page];
  },
};

await Promise.all(Object.entries(parts).filter(([name]) => !wanted.length || wanted.includes(name)).map(async ([name, run]) => {
  const lines = [];
  const check = (ok, what) => { lines.push(`${ok ? 'ok  ' : 'FAIL'} ${what}`); if (!ok) failed++; };
  try {
    for (const page of await run(check)) check(!page.problems.length, `no errors ${page.problems.slice(0, 4).join('\n')}`);
  } catch (error) {
    check(false, String(error.stack || error).split('\n').slice(0, 6).join('\n'));
    for (const context of browser.contexts()) for (const page of context.pages()) lines.push(`     ${JSON.stringify(await state(page).catch(() => null)).slice(0, 300)}`);
    let n = 0;
    for (const context of browser.contexts()) for (const page of context.pages()) if (process.env.VERBOSE) await page.screenshot({ path: join(pictures, `stopped-${name}-${n++}.png`) }).catch(() => {});
  }
  console.log(`${engine} ${name}\n  ${lines.join('\n  ')}`);
}));
await browser.close();
server.close();
console.log(failed ? `${failed} FAILED` : 'all right');
process.exitCode = failed ? 1 : 0;
