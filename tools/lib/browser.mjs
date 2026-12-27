// A browser for the checks. Run them through quiet-audio (AGENTS.md), so that nothing is heard.
import * as playwright from 'playwright';

export const root = new URL('../..', import.meta.url).pathname.replace(/%20/g, ' ').replace(/%2C/gi, ',');

const ARGS = {
  chromium: ['--use-gl=angle', '--use-angle=gl', '--enable-gpu', '--ignore-gpu-blocklist', '--autoplay-policy=no-user-gesture-required'],
};

export const launchOptions = (engine) => ({ args: ARGS[engine] || [], ...(engine === 'chromium' ? { channel: 'chromium' } : {}) });

export async function launch(engine = 'chromium', options = {}) {
  return playwright[engine].launch({ ...launchOptions(engine), args: [...(ARGS[engine] || []), ...(options.args || [])], ...options.launch });
}

/** A page of the engine without the port's own page around it: tools/dev.html. */
export async function openDev(browser, base, query = '') {
  const page = await browser.newPage({ viewport: { width: 960, height: 720 } });
  page.problems = [];
  page.on('pageerror', (e) => page.problems.push(String(e.stack || e)));
  page.on('console', (m) => {
    if (m.type() === 'error') page.problems.push(m.text());
    if (process.env.VERBOSE) console.log('  page:', m.text());
  });
  const failed = new Promise((_, reject) => { page.on('pageerror', reject); });
  await page.goto(`${base}tools/dev.html${query}`);
  await Promise.race([failed, page.waitForFunction(() => window.engine, null, { timeout: 60000 })]).catch((e) => {
    throw new Error(`the engine did not start: ${page.problems.join('\n') || e}`);
  });
  failed.catch(() => {}); // from here on they are in page.problems
  return page;
}

/**
 * The port's own page. query: '?screen=1' opens the main menu at once. options go to
 * browser.newContext, such as { viewport, hasTouch, isMobile, deviceScaleFactor }.
 */
export async function openGame(browser, base, query = '', options = {}) {
  const context = options.context || await browser.newContext({ viewport: { width: 1280, height: 720 }, ...options });
  const page = await context.newPage();
  page.problems = [];
  page.on('pageerror', (e) => page.problems.push(String(e.stack || e)));
  page.on('console', (m) => { if (m.type() === 'error') page.problems.push(m.text()); });
  await page.goto(`${base}${query}`);
  if (!options.chooser) {
    await page.waitForFunction(() => window.grachten?.panel || !document.getElementById('problem').hidden, null, { timeout: 60000 });
    if (await page.locator('#problem').isVisible()) throw new Error(`the page shows: ${await page.locator('#problem').textContent()}\n${page.problems.join('\n')}`);
  }
  return page;
}

export const state = (page) => page.evaluate(() => grachten.engine.state());

/** After the film a new player types a name; one who was here before is in the main menu at once. */
export async function giveName(page, name = 'Speler') {
  await until(page, '(s) => s.mode === 3 || (s.screen === 1 && (s.mode === 4 || s.mode === 2))', 60000);
  if ((await state(page)).mode !== 3) return;
  await page.waitForTimeout(500);
  await page.keyboard.type(name, { delay: 60 });
  await page.keyboard.press('Enter', { delay: 60 });
}

/** Waits until test(state) is true. test is code of the page: '(s) => s.mode === 7'. */
export const until = (page, test, timeout = 15000) => page.waitForFunction(`(${test})(window.grachten.engine.state())`, null, { timeout });
