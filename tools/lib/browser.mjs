// A browser for the checks. Run them through quiet-audio (AGENTS.md), so that nothing is heard.
import * as playwright from 'playwright';

export const root = new URL('../..', import.meta.url).pathname.replace(/%20/g, ' ').replace(/%2C/gi, ',');

const ARGS = {
  chromium: ['--use-gl=angle', '--use-angle=gl', '--enable-gpu', '--ignore-gpu-blocklist', '--autoplay-policy=no-user-gesture-required'],
};

export async function launch(engine = 'chromium', options = {}) {
  return playwright[engine].launch({ args: [...(ARGS[engine] || []), ...(options.args || [])], ...(engine === 'chromium' ? { channel: 'chromium' } : {}), ...options.launch });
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
