// The game on the page: the loop, the size of the picture, every way to steer, and the buttons.
import { Engine, MODE, SCREEN, TRACK_SCREENS, withLanguage } from './engine/engine.js';
import { Gamepads, PAD } from './input/gamepad.js';
import { Keyboard, VK } from './input/keyboard.js';
import { bindHold, Wheel } from './input/touch.js';
import { memoryBudget } from './settings.js';
import { storeSaves } from './saves.js';
import { t } from './strings.js';
import { Repeat } from './ui/focus.js';
import { NameKeyboard } from './ui/name-keyboard.js';
import { safeAreaInsets } from './ui/safe-area.js';
import { SettingsPanel } from './ui/settings-panel.js';

const $ = (id) => document.getElementById(id);
const SHUTTER_SCREENS = TRACK_SCREENS;
const KEPT = ['core', 'menu', 'race', 'boats']; // stay in memory: they come back all the time

const icon = (paths) => `<svg viewBox="0 0 24 24" aria-hidden="true">${paths}</svg>`;
const ICONS = {
  gear: icon('<circle cx="12" cy="12" r="3.2"/><path d="M12 2.8v3M12 18.2v3M2.8 12h3M18.2 12h3M5.5 5.5l2.1 2.1M16.4 16.4l2.1 2.1M5.5 18.5l2.1-2.1M16.4 7.6l2.1-2.1"/><circle cx="12" cy="12" r="6.6"/>'),
  back: icon('<path d="M10 5l-6 6 6 6M4 11h10a6 6 0 0 1 6 6v2"/>'),
  help: icon('<path d="M8 8.5a4 4 0 1 1 6 3.4c-1.4.8-2 1.6-2 3M12 19v.2"/>'),
  pause: icon('<path d="M8 5v14M16 5v14"/>'),
  camera: icon('<path d="M3 8h4l2-3h6l2 3h4v11H3z"/><circle cx="12" cy="13" r="3.5"/>'),
  look: icon('<path d="M12 4v13M6 12l6 6 6-6M5 21h14"/>'),
  drop: icon('<path d="M5 7h14M9 7V4h6v3M7 7l1 13h8l1-13"/>'),
  use: icon('<path d="M13 2L5 13h6l-1 9 8-12h-6z"/>'),
};

export class App {
  /** options: { engineModule, wasmUrl, files, musicUrl, saves, edition, language, settings, keeps, otherVersion, quit }. */
  constructor(options) {
    Object.assign(this, options);
    this.canvas = $('canvas');
    this.port = $('port');
    this.input = matchMedia('(pointer: coarse)').matches ? 'touch' : 'keys'; // what was used last
    this.padKeys = new Map(); // button: virtual key that is held for it
    this.cameraNumber = 1;
    this.dirty = true;
    this.hidden = false; // F9
    this.sandbox = false; // the developer tools were used: nothing is kept
    this.visible = true;
    this.running = true;
    this.mode = -1;
    this.last = 0;
    this.releases = [];
    this.engine = new Engine({
      createEngine: options.engineModule, wasmUrl: options.wasmUrl, canvas: this.canvas, files: options.files, language: options.language, musicUrl: options.musicUrl,
      handlers: {
        saved: () => this.store(),
        screen: (n) => this.screenOpened(n),
        settings: () => this.openPanel(),
        quit: () => { this.store(); options.quit(); },
        print: (text, isError) => { if (isError) console.error(text); else console.debug(text); },
      },
    });
  }

  async start(firstScreen = SCREEN.INTRO) {
    const { engine, settings } = this;
    await engine.load(this.saves);
    this.setMaster();
    this.limits = { size: 4096, samples: 0, memory: memoryBudget() };
    this.layout();
    if (!engine.gr_start(firstScreen)) throw new Error(engine.log.filter((l) => l.startsWith('ERROR')).join('\n') || 'the engine did not start');
    this.limits.size = engine.gr_largest_target();
    this.limits.samples = engine.gr_most_samples();
    this.enhance();
    this.layout();
    this.buildButtons();
    this.bind();
    settings.listeners.add((key) => this.settingChanged(key));
    this.files.onError = () => this.loadingFailed();
    requestAnimationFrame((now) => this.frame(now));
  }

  // What the player keeps.
  store() {
    if (this.sandbox) return;
    if (!storeSaves(this.edition.id, this.engine.saves()) && !this.saidNotSaved) {
      this.saidNotSaved = true;
      this.notice(t('notSaved'), 9000);
    }
  }

  screenOpened(screen) {
    this.screen = screen;
    this.files.keep([...withLanguage(this.files.manifest, KEPT, this.language), ...(this.engine.groups || [])]);
    this.settlePad();
    const soon = [SCREEN.CHAMPIONSHIP_MENU, SCREEN.QUICK_RACE_CHAMPIONSHIPS, SCREEN.QUICK_RACE_TRACKS, SCREEN.SIGHTSEEING_TRACKS];
    if (soon.includes(screen) && !navigator.connection?.saveData) this.files.prefetch(['race', 'boats', 'scenery AMSTERDAM']);
  }

  setMaster() {
    this.engine.audio.setMaster(this.settings.get('volume') / 100, this.settings.get('mute'));
  }

  enhance() {
    const s = this.settings;
    this.engine.gr_enhance(s.get('enhanced') ? 1 : 0, s.get('view'), s.get('fog'), s.get('edges'), s.get('textures'), s.get('water'));
  }

  settingChanged(key) {
    if (key === 'volume' || key === 'mute') this.setMaster();
    if (key === 'fullscreen') this.fillScreen();
    if (key === 'touch' && this.settings.get('touch') === 'on') this.input = 'touch';
    this.enhance();
    this.dirty = true;
    this.mode = -1;
  }

  fillScreen() {
    const page = document.documentElement;
    const now = document.fullscreenElement || document.webkitFullscreenElement;
    const wanted = this.settings.get('fullscreen');
    try {
      if (wanted && !now) (page.requestFullscreen || page.webkitRequestFullscreen)?.call(page, { navigationUI: 'hide' })?.catch?.(() => {});
      if (!wanted && now) (document.exitFullscreen || document.webkitExitFullscreen)?.call(document)?.catch?.(() => {});
    } catch { /* not possible here */ }
  }

  get touch() {
    const choice = this.settings.get('touch');
    return choice === 'on' || (choice === 'auto' && this.input === 'touch');
  }

  // The picture fills the page; the instruments make room for the buttons.
  layout() {
    this.dirty = false;
    const w = Math.max(1, innerWidth);
    const h = Math.max(1, innerHeight);
    const ratio = devicePixelRatio || 1;
    const outW = Math.min(this.limits.size, Math.max(1, Math.round(w * ratio)));
    const outH = Math.min(this.limits.size, Math.max(1, Math.round(h * ratio)));
    const size = this.settings.renderSize(outW, outH, this.limits);
    if (this.canvas.width !== outW) this.canvas.width = outW;
    if (this.canvas.height !== outH) this.canvas.height = outH;
    this.engine.gr_resize(size.width, size.height, outW, outH, size.samples);
    if (size.samples && this.engine.gr_samples() < size.samples) size.samples = this.engine.gr_samples();
    this.panel?.show(size, this.limits);
    this.drawn = size;

    const tall = h > w * 1.15;
    this.port.classList.toggle('tall', tall);
    let { left, bottom, right, top } = safeAreaInsets();
    const wheel = $('wheel').getBoundingClientRect();
    if (this.touch && !this.hidden && wheel.width) {
      if (tall) bottom = h - wheel.top + 6;
      else left = wheel.right + 6;
    }
    // On a narrow phone the display would be too small to read.
    const scale = tall ? Math.min(1.35, Math.max(1, 480 / w)) : 1;
    if (tall && w < 480) top += 2;
    this.engine.gr_hud(left / w, bottom / h, right / w, top / h, scale);
  }

  // Buttons and keys.
  key(vk, down) { this.engine.gr_key(vk, down ? 1 : 0); }

  pulse(vk) {
    this.key(vk, true);
    this.key(vk, false);
  }

  nextCamera() {
    this.cameraNumber = (this.cameraNumber % 4) + 1;
    this.pulse(0x30 + this.cameraNumber);
  }

  buildButtons() {
    const names = { gear: 'settings', back: 'back', help: 'help', pause: 'pause', camera: 'camera', look: 'lookBack', drop: 'drop', use: 'use' };
    for (const [id, word] of Object.entries(names)) {
      $(id).innerHTML = ICONS[id];
      $(id).setAttribute('aria-label', t(word));
      $(id).title = t(word);
    }
    $('wheel').setAttribute('aria-label', t('wheel'));
    $('skip').textContent = t('skip');
    this.wheel = new Wheel($('wheel'));
    const hold = (id, vk) => this.releases.push(bindHold($(id), (down) => this.key(vk, down)));
    hold('use', VK.Space);
    hold('drop', VK.Z);
    hold('look', VK.ShiftLeft);
    // On the way up, so that the same finger doesn't press what comes next.
    const press = (id, action) => $(id).addEventListener('click', (e) => { e.preventDefault(); $(id).blur(); action(); });
    press('gear', () => this.openPanel());
    press('back', () => this.pulse(VK.Escape));
    press('help', () => this.pulse(VK.F1));
    press('pause', () => this.pulse(VK.P));
    press('camera', () => this.nextCamera());
    press('skip', () => this.engine.gr_skip());
    this.names = new NameKeyboard($('name-keyboard'), {
      letter: (code) => this.engine.gr_text(code),
      key: (vk) => this.pulse(vk),
    });
    this.panel = new SettingsPanel($('settings'), this.settings, {
      closed: () => {
        this.settlePad();
        this.canvas.focus({ preventScroll: true });
        this.updateRunning();
      },
      otherVersion: this.otherVersion,
      developer: { tracks: () => this.engine.tracks().map(([group, name]) => `${group}: ${name}`), open: (kind, track) => this.develop(kind, track) },
    });
    this.repeat = new Repeat();
    this.pads = new Gamepads(() => this.settings.get('deadzone') / 100);
  }

  /** The developer tools. Nothing from here on is stored: the regular game starts afresh. */
  develop(kind, track) {
    if (kind === 'regular') {
      location.reload();
      return;
    }
    const { engine } = this;
    if (kind === 'debug') {
      this.pulse(VK.F11);
      return;
    }
    this.sandbox = true;
    if (kind === 'winner') engine.gr_open(SCREEN.WINNER);
    else if (kind === 'award') engine.gr_award(track);
    else engine.gr_race(track, 0, engine.tracks()[track][2], kind === 'watch' ? 1 : 0);
  }

  openPanel() {
    if (this.panel.isOpen) return;
    this.hidden = false;
    this.port.hidden = false;
    this.releaseAll();
    this.settlePad();
    this.panel.open();
    this.panel.show(this.drawn, this.limits);
    this.updateRunning();
  }

  toggleOverlays() {
    this.hidden = !this.hidden;
    if (this.hidden) {
      if (this.panel.isOpen) this.panel.close();
      if (this.port.contains(document.activeElement)) document.activeElement.blur();
      this.releaseAll();
    }
    this.port.hidden = this.hidden;
    this.mode = -1;
    this.dirty = true;
  }

  releaseAll() {
    for (const release of this.releases) release();
    this.wheel?.release();
    this.keyboard?.clear();
    this.padKeys.clear();
    for (let vk = 1; vk < 256; vk++) this.key(vk, false);
  }

  settlePad() {
    this.pads?.settle();
    this.repeat?.clear();
    for (const vk of this.padKeys.values()) this.key(vk, false);
    this.padKeys.clear();
  }

  updateRunning() {
    const running = this.visible && !this.panel.isOpen && !this.stopped;
    if (running === this.running) return;
    this.running = running;
    this.engine.gr_active(running ? 1 : 0);
    this.last = 0;
    if (running) this.engine.audio.unlock();
  }

  use(input) {
    if (this.input === input) return;
    this.input = input;
    this.mode = -1;
    this.dirty = true;
  }

  bind() {
    const { canvas } = this;
    this.keyboard = new Keyboard(window, {
      key: (vk, down) => {
        if (!this.running) return;
        this.use('keys');
        this.key(vk, down);
      },
      letter: (code) => this.engine.gr_text(code),
      isTyping: () => this.running && this.engine.gr_mode() === MODE.NAME,
      special: (e) => this.specialKey(e),
    });
    const gesture = () => { if (this.running) this.engine.audio.unlock(); };
    for (const type of ['pointerdown', 'pointerup', 'keydown', 'touchend']) window.addEventListener(type, gesture, { capture: true, passive: true });

    // A tap or click on the picture. Three fingers bring the hidden buttons back.
    const fingers = new Map();
    let most = 0;
    canvas.addEventListener('pointerdown', (e) => {
      if (e.pointerType === 'mouse' && e.button !== 0) return;
      if (e.pointerType === 'touch') this.use('touch');
      fingers.set(e.pointerId, [e.clientX, e.clientY]);
      most = Math.max(most, fingers.size);
      e.preventDefault();
    });
    const up = (e) => {
      const from = fingers.get(e.pointerId);
      if (!from || !fingers.delete(e.pointerId)) return;
      if (fingers.size) return;
      const count = most;
      most = 0;
      if (e.type === 'pointercancel') return;
      if (count >= 3) this.toggleOverlays();
      else if (count === 1 && Math.hypot(e.clientX - from[0], e.clientY - from[1]) < 24) this.tap(e.clientX / innerWidth, e.clientY / innerHeight);
    };
    window.addEventListener('pointerup', up);
    window.addEventListener('pointercancel', up);
    canvas.addEventListener('contextmenu', (e) => e.preventDefault());
    window.addEventListener('pointerdown', (e) => { if (e.pointerType === 'touch') this.use('touch'); }, { capture: true });

    const resized = () => { this.dirty = true; };
    window.addEventListener('resize', resized);
    window.visualViewport?.addEventListener('resize', resized);
    screen.orientation?.addEventListener?.('change', () => { this.releaseAll(); resized(); });
    document.addEventListener('fullscreenchange', () => {
      resized();
      const on = Boolean(document.fullscreenElement);
      // Leaving it with Esc is a choice too.
      if (this.settings.get('fullscreen') !== on) this.settings.set('fullscreen', on);
    });
    const seen = () => {
      this.visible = document.visibilityState === 'visible' && document.hasFocus();
      if (!this.visible) this.releaseAll();
      this.updateRunning();
    };
    document.addEventListener('visibilitychange', seen);
    window.addEventListener('blur', seen);
    window.addEventListener('focus', seen);
    window.addEventListener('pagehide', () => { if (!this.stopped) this.engine.gr_save(); });
    canvas.addEventListener('webglcontextlost', (e) => {
      e.preventDefault();
      this.fail(new Error('the graphics card was lost'));
    });
  }

  specialKey(e) {
    if (e.code === 'F9') {
      if (!e.repeat) this.toggleOverlays();
      return true;
    }
    if (!this.running) return false;
    const mode = this.engine.gr_mode();
    if (e.code === 'KeyE' && (mode === MODE.MOVIE || mode === MODE.WATCH)) {
      if (!e.repeat) this.skip(mode);
      return true;
    }
    return false;
  }

  skip(mode) {
    if (!this.engine.gr_skip() && mode === MODE.WATCH) this.pulse(VK.Escape);
  }

  tap(x, y) {
    if (!this.running) return;
    const mode = this.engine.gr_mode();
    switch (mode) {
      case MODE.MOVIE: case MODE.WATCH: this.skip(mode); break;
      case MODE.MENU: case MODE.QUESTION: {
        const answer = this.engine.gr_tap(x, y);
        if (answer === -1 || answer === 2) this.pulse(VK.Enter);
        break;
      }
      case MODE.TEXT: case MODE.RESULTS: this.pulse(VK.Enter); break;
      case MODE.PAUSED: this.pulse(VK.P); break;
      default:
    }
  }

  // The controller, once per picture.
  readPad(now) {
    const pad = this.pads.read();
    if (!pad) return null;
    if (pad.lost) {
      this.settlePad();
      if (this.running && this.input === 'pad' && this.engine.gr_mode() === MODE.DRIVE) this.pulse(VK.P);
      return null;
    }
    if (pad.used) this.use('pad');
    if (this.panel.isOpen) {
      this.panel.pad(pad, now);
      return pad;
    }
    if (!this.running) return pad;
    if (pad.pressed(PAD.R3)) this.toggleOverlays();
    if (pad.pressed(PAD.L3)) {
      this.openPanel();
      return pad;
    }
    const mode = this.engine.gr_mode();
    if (mode === MODE.DRIVE) {
      const hold = (button, vk) => {
        const down = pad.held(button);
        if (down === this.padKeys.has(button)) return;
        if (down) this.padKeys.set(button, vk);
        else this.padKeys.delete(button);
        this.key(vk, down);
      };
      hold(PAD.A, VK.Space);
      hold(PAD.B, VK.Z);
      hold(PAD.RB, VK.ShiftLeft);
      if (pad.pressed(PAD.Y)) this.nextCamera();
      if (pad.pressed(PAD.START)) this.pulse(VK.P);
      if (pad.pressed(PAD.BACK)) this.pulse(VK.Escape);
      return pad;
    }
    const step = this.repeat.step(pad.x, pad.y, now);
    if (mode === MODE.NAME) {
      if (!this.names.isOpen) return pad;
      if (step) this.names.move(...step);
      if (pad.pressed(PAD.A)) this.names.press();
      if (pad.pressed(PAD.X)) this.names.erase();
      if (pad.pressed(PAD.B)) this.pulse(VK.Escape);
      if (pad.pressed(PAD.START)) this.pulse(VK.Enter);
      return pad;
    }
    if (mode === MODE.PAUSED) {
      if (pad.pressed(PAD.START) || pad.pressed(PAD.A) || pad.pressed(PAD.B)) this.pulse(VK.P);
      return pad;
    }
    if (mode === MODE.MOVIE || mode === MODE.WATCH) {
      if ([PAD.X, PAD.A, PAD.B, PAD.START].some((n) => pad.pressed(n))) this.skip(mode);
      return pad;
    }
    if (step) this.pulse(step[0] ? (step[0] > 0 ? VK.ArrowRight : VK.ArrowLeft) : step[1] > 0 ? VK.ArrowDown : VK.ArrowUp);
    if (pad.pressed(PAD.A) || pad.pressed(PAD.START)) this.pulse(VK.Enter);
    if (pad.pressed(PAD.B) || pad.pressed(PAD.BACK)) this.pulse(VK.Escape);
    if (pad.pressed(PAD.Y)) this.pulse(VK.F1);
    return pad;
  }

  // Which buttons there are now.
  showButtons(mode) {
    const { touch } = this;
    const menu = mode === MODE.MENU || mode === MODE.TEXT;
    const drives = mode === MODE.DRIVE || (mode === MODE.WAIT && SHUTTER_SCREENS.has(this.screen));
    $('corner').hidden = mode === MODE.LOADING;
    $('back').hidden = !touch || !(menu || mode === MODE.DRIVE || mode === MODE.WATCH);
    $('help').hidden = !touch || mode !== MODE.MENU;
    $('pause').hidden = $('camera').hidden = !touch || mode !== MODE.DRIVE;
    $('drive').hidden = !touch || !drives;
    $('skip').hidden = mode !== MODE.MOVIE || !this.settings.get('skipButton');
    $('fps').hidden = !this.settings.get('fps');
    if (mode === MODE.NAME && this.input !== 'keys') this.names.open(this.input === 'pad', Boolean(this.engine.state().profile));
    else this.names.close();
    if (!touch || !drives) this.wheel.release();
    // The buttons say where the instruments go.
    this.dirty = true;
  }

  countFrames(now) {
    this.frames = (this.frames || 0) + 1;
    if (!this.countedAt) this.countedAt = now;
    if (now - this.countedAt < 500) return;
    this.fps = (this.frames * 1000) / (now - this.countedAt);
    $('fps').textContent = `${Math.round(this.fps)} FPS`;
    this.frames = 0;
    this.countedAt = now;
  }

  showLoading() {
    const { engine } = this;
    const waits = engine.waiting && !SHUTTER_SCREENS.has(engine.next);
    if (!waits) {
      this.waitsSince = 0;
      if (!$('loading').hidden) $('loading').hidden = true;
      return;
    }
    this.waitsSince ||= performance.now();
    if (performance.now() - this.waitsSince > 250) showProgress(this.files.progress(engine.waiting));
  }

  frame(now) {
    if (this.stopped) return;
    requestAnimationFrame((next) => this.frame(next));
    try {
      const pad = this.readPad(now);
      if (this.running) {
        const passed = this.last ? now - this.last : 16;
        this.last = now;
        const mode = this.engine.gr_mode();
        if (mode !== this.mode) {
          if (this.mode >= 0 && (mode === MODE.DRIVE) !== (this.mode === MODE.DRIVE)) this.settlePad();
          this.mode = mode;
          this.showButtons(mode);
        }
        const drives = mode === MODE.DRIVE;
        const byWheel = this.touch && this.input === 'touch';
        this.engine.gr_stick(pad || this.touch ? 1 : 0, byWheel || (pad && this.input === 'pad') ? 1 : 0,
          !drives ? 0 : byWheel ? this.wheel.x : pad ? pad.x : 0, !drives ? 0 : byWheel ? this.wheel.y : pad ? pad.drive : 0);
        if (this.dirty) this.layout();
        if (this.engine.gr_frame(passed)) this.countFrames(now);
        this.showLoading();
      } else if (this.dirty) {
        // The smallest step there is, to draw the new size or look.
        this.layout();
        this.engine.gr_frame(4);
      }
    } catch (error) {
      this.fail(error);
    }
  }

  notice(text, ms) {
    $('notice').textContent = text;
    $('notice').hidden = false;
    clearTimeout(this.noticeTimer);
    this.noticeTimer = setTimeout(() => { $('notice').hidden = true; }, ms);
  }

  loadingFailed() {
    problem(t('loadFailed'), t('retry'), () => this.files.retry());
  }

  fail(error) {
    if (this.stopped) return;
    this.stopped = true;
    console.error(error);
    this.engine.audio.pause(true);
    problem(`${t('failed')} (${String(error.message || error).split('\n')[0].slice(0, 200)})`, t('restart'), () => location.reload());
  }
}

let busyUntil = 0;
/** The server refuses requests: say so under the bar for this long. */
export function showBusy(ms) { busyUntil = performance.now() + ms; }

export function showProgress(part) {
  $('loading').hidden = false;
  $('loading-text').textContent = performance.now() < busyUntil ? t('busy') : `${t('loading')} ${Math.round(part * 100)}%`;
  $('loading-bar').firstElementChild.style.width = `${part * 100}%`;
}

export function problem(text, action, handler) {
  const box = $('problem');
  const line = document.createElement('p');
  line.textContent = text;
  box.replaceChildren(line);
  if (action) {
    const button = document.createElement('button');
    button.type = 'button';
    button.textContent = action;
    button.addEventListener('click', () => {
      box.hidden = true;
      handler();
    });
    box.append(button);
  }
  box.hidden = false;
  box.querySelector('button')?.focus();
}
