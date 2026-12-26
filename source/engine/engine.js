// The game program (port/), compiled to WebAssembly, and what it asks of the page.
import { fetchOk } from '../fetch-retry.js';
import { Audio } from './audio.js';
import { GameFiles } from './files.js';

/** What the player can do now; gr_mode in port/host/exports.cpp. */
export const MODE = {
  LOADING: 0, MOVIE: 1, MENU: 2, NAME: 3, TEXT: 4, QUESTION: 5, PAUSED: 6, DRIVE: 7, RESULTS: 8, WATCH: 9, WAIT: 10,
};

export const SCREEN = {
  NONE: 0, MAIN_MENU: 1, CHAMPIONSHIP_MENU: 2, CHAMPIONSHIP_CHARACTERS: 3, CHAMPIONSHIP_RACE: 4, AWARD: 5,
  QUICK_RACE_CHAMPIONSHIPS: 6, QUICK_RACE_TRACKS: 7, QUICK_RACE_CHARACTERS: 8, QUICK_RACE: 9,
  SIGHTSEEING_TRACKS: 10, SIGHTSEEING_CHARACTERS: 11, SIGHTSEEING: 12, SECRET_TRACKS: 13, SECRET_CHARACTERS: 14,
  SECRET_RACE: 15, STATIC_CREDITS: 17, CREDITS: 18, HIGH_SCORES: 19, DEMO: 20, INTRO: 21, WINNER: 22, OPTIONS: 23,
  PROFILES: 24, NEW_PROFILE: 25, DIFFICULTY: 26, CONTROLS: 27, MUSIC_VOLUME: 28, EFFECTS_VOLUME: 29,
};

export const TRACK_SCREENS = new Set([SCREEN.CHAMPIONSHIP_RACE, SCREEN.QUICK_RACE, SCREEN.SIGHTSEEING, SCREEN.SECRET_RACE, SCREEN.CREDITS, SCREEN.HIGH_SCORES, SCREEN.DEMO]);

const CHARACTER_SCREENS = new Set([SCREEN.CHAMPIONSHIP_CHARACTERS, SCREEN.QUICK_RACE_CHARACTERS, SCREEN.SIGHTSEEING_CHARACTERS, SCREEN.SECRET_CHARACTERS]);

/** The groups of tools/build-assets.mjs that a screen needs. */
export function groupsFor(manifest, screen, scenery, stage) {
  if (screen === SCREEN.INTRO) return 'intro' in manifest.groups ? ['core', 'intro'] : ['core'];
  if (screen === SCREEN.WINNER) return 'winner' in manifest.groups ? ['core', 'winner'] : ['core'];
  if (TRACK_SCREENS.has(screen) || scenery) return ['core', 'race', 'boats', `scenery ${path(scenery).split('/')[2]}`, `sky ${manifest.skies[path(stage)]}`];
  if (screen === SCREEN.AWARD) return ['core', 'award', 'menu', 'boats'];
  if (CHARACTER_SCREENS.has(screen)) return ['core', 'menu', 'boats'];
  return ['core', 'menu'];
}
/** media\\locations\\amsterdam\\scenery.iff: MEDIA/LOCATIONS/AMSTERDAM/SCENERY.IFF */
const path = (name) => name.replace(/\\/g, '/').toUpperCase();

export class Engine {
  /**
   * handlers: saved(), screen(n), settings(), quit(), movie(on), print(text, isError).
   * musicUrl(track): the address of a track of the CD, or null.
   */
  constructor({ createEngine, wasmUrl, canvas, files, musicUrl, handlers }) {
    Object.assign(this, { createEngine, wasmUrl, canvas, files, handlers });
    this.audio = new Audio(files, musicUrl);
    this.waiting = null; // the groups of the screen that is about to open
    this.log = [];
  }

  async load(saves) {
    const { handlers, files } = this;
    const host = {
      readFile: (name) => files.readFile(name),
      hasFile: (name) => files.hasFile(name),
      readTexture: (offset) => files.readTexture(offset),
      prepareScreen: (screen, scenery, stage) => {
        this.next = screen;
        this.waiting = groupsFor(files.manifest, screen, scenery, stage);
        const progress = files.progress(this.waiting);
        if (progress === 1) {
          this.groups = this.waiting;
          this.waiting = null;
        }
        return progress;
      },
      saved: () => handlers.saved?.(),
      screenOpened: (screen) => handlers.screen?.(screen),
      openSettings: () => handlers.settings?.(),
      quit: () => handlers.quit?.(),
      movie: (on) => handlers.movie?.(on),
      audio: this.audio,
    };
    const print = (text) => {
      const isError = text.startsWith('ERROR');
      this.log.push(text);
      if (this.log.length > 2000) this.log.splice(0, 1000);
      handlers.print?.(text, isError);
    };
    let failed;
    const failure = new Promise((_, reject) => { failed = reject; });
    this.module = await Promise.race([failure, this.createEngine({
      canvas: this.canvas, host, print, printErr: print,
      locateFile: () => this.wasmUrl,
      // Through fetchOk, so that a host that is busy is asked again.
      instantiateWasm: (imports, ready) => {
        (async () => {
          const response = await fetchOk(this.wasmUrl);
          const streams = WebAssembly.instantiateStreaming && response.headers.get('Content-Type') === 'application/wasm';
          const made = streams ? await WebAssembly.instantiateStreaming(response, imports) : await WebAssembly.instantiate(await response.arrayBuffer(), imports);
          ready(made.instance, made.module);
        })().catch(failed);
        return {};
      },
    })]);
    const m = this.module;
    m.FS.mkdir('/save');
    for (const [path, data] of Object.entries(saves || {})) m.FS.writeFile(`/save/${path}`, data);
    for (const key of Object.keys(m)) if (key.startsWith('_gr_')) this[key.slice(1)] = m[key];
  }

  /** The files the game wrote, by name. */
  saves() {
    const { FS } = this.module;
    return Object.fromEntries(FS.readdir('/save').filter((n) => !n.startsWith('.') && n !== 'SAVING.TMP').map((n) => [n, FS.readFile(`/save/${n}`)]));
  }

  /** [championship, track, screen] in the order of gr_race. */
  tracks() {
    return JSON.parse(this.module.UTF8ToString(this.gr_tracks()));
  }

  state() {
    return JSON.parse(this.module.UTF8ToString(this.gr_state()));
  }
}
