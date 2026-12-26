// Starts the page: the version of the game first, when there is more than one, then the game.
import { App, problem, showBusy, showProgress } from './app.js';
import { fetchOk, onServerBusy } from './fetch-retry.js';
import { GameFiles } from './engine/files.js';
import { inLanguage, loadSaves } from './saves.js';
import { Settings } from './settings.js';
import { SCREEN, groupsFor, withLanguage } from './engine/engine.js';
import { LANGUAGES, setLanguage, t } from './strings.js';
import { choose } from './ui/chooser.js';

const RELEASE = JSON.parse(document.getElementById('release').textContent); // written by tools/build-web.mjs
const settings = new Settings();
const query = new URLSearchParams(location.search);
const isDesktop = !/^https?:$/.test(location.protocol);

const ownLanguage = () => settings.get('language') || (navigator.languages || []).map((l) => l.slice(0, 2)).find((l) => LANGUAGES.includes(l)) || 'nl';

/** import(), but it survives a host that is busy. A failed address is not asked again by itself. */
async function load(address) {
  for (let attempt = 0; ; attempt++) {
    try {
      return await import(attempt ? `${address}?${attempt}` : address);
    } catch (error) {
      if (attempt >= 5) throw error;
      await fetchOk(address, { cache: 'no-store' }); // waits as long as the host asks
    }
  }
}

async function run({ edition, language }) {
  setLanguage(language.code);
  document.title = language.title || edition.title;
  showProgress(0);
  onServerBusy(showBusy);
  const url = (file) => new URL(file, document.baseURI).href;
  const files = await GameFiles.open(url('data/'), language.data);
  const first = withLanguage(files.manifest, groupsFor(files.manifest, SCREEN.INTRO), language.code);
  if (first.every((group) => !group.startsWith('intro'))) first.push('menu'); // no film to load the menu under
  const loading = files.ready(first);
  const timer = setInterval(() => showProgress(files.progress(first)), 100);
  let module;
  try {
    [{ default: module }] = await Promise.all([load(url(edition.engine)), loading]);
  } finally {
    clearInterval(timer);
  }
  const app = new App({
    engineModule: module, wasmUrl: url(edition.wasm), files, edition, language: language.code, settings, saves: inLanguage(loadSaves(edition.id), edition.languages, language),
    musicUrl: (track) => (edition.music?.[track] ? url(edition.music[track]) : null),
    otherVersion: RELEASE.editions.length > 1 ? () => location.assign(location.pathname) : null,
    quit: () => (isDesktop ? window.close() : location.assign(location.pathname)),
  });
  window.grachten = app; // for the checks
  onServerBusy((ms) => { showBusy(ms); app.notice(t('busy'), ms + 1500); });
  await app.start(query.has('screen') ? Number(query.get('screen')) : undefined);
}

async function start() {
  setLanguage(ownLanguage());
  if (!document.createElement('canvas').getContext('webgl2')) {
    problem(t('noWebGL'));
    return;
  }
  const { editions } = RELEASE;
  const named = editions.find((e) => e.id === query.get('edition'));
  let choice;
  if (named || (editions.length === 1 && editions[0].languages.length === 1)) {
    const edition = named || editions[0];
    choice = { edition, language: edition.languages.find((l) => l.code === (query.get('lang') || settings.get('language'))) || edition.languages[0] };
  } else {
    document.getElementById('loading').hidden = true;
    choice = await choose(document.getElementById('chooser'), editions, settings);
    document.getElementById('loading').hidden = false;
  }
  settings.set('edition', choice.edition.id);
  settings.set('language', choice.language.code);
  await run(choice);
}

start().catch((error) => {
  console.error(error);
  problem(`${t('loadFailed')} (${String(error.message || error).split('\n')[0].slice(0, 200)})`, t('retry'), () => location.reload());
});
