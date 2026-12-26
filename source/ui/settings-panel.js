// The port's settings, behind the cogwheel. The race stands still while they are open, and every
// change shows at once.
import { t, decimal } from '../strings.js';
import { MSAA_LEVELS, RESOLUTIONS, SCALE_MAX, SCALE_MIN, SCALE_STEP } from '../settings.js';
import { change, moveRow, Repeat } from './focus.js';
import { PAD } from '../input/gamepad.js';

const scaleText = (percent) => `${decimal(percent / 100)}×`;

/** What is drawn now, and why it is less than the player asked. */
export function describe(size, limits) {
  const samples = size.samples ? `MSAA ${size.samples}×` : t('noMsaa');
  const lines = [t('drawnAt', { w: size.width, h: size.height, s: scaleText(Math.round(size.scale * 100)), m: samples })];
  if (size.reason === 'size') lines.push(t('limitSize', { n: limits.size }));
  if (size.reason === 'memory') lines.push(t('limitMemory'));
  if (size.samples < size.asked) lines.push(t('limitSamples', { a: size.asked, b: size.samples ? `${size.samples}×` : t('off').toLowerCase() }));
  return lines.join(' ');
}

const KEYS = () => [
  [t('steer'), '← → ↑ ↓', 'L · LT · RT · ✚'],
  [t('use'), `${t('space')} / Ctrl`, 'A'],
  [t('drop'), 'Z / Enter', 'B'],
  [t('lookBack'), 'Shift / 5', 'RB'],
  [t('camera'), '1 2 3 4', 'Y'],
  [t('pause'), 'P', 'Start'],
  [t('leave'), 'Esc', `Back (${t('leave').split(' ')[0]}), B`],
  [t('choose'), 'Enter', 'A'],
  [t('help'), 'F1', 'Y'],
  [t('skip'), 'E', 'X'],
  [t('settings'), '⚙', 'L3'],
  [t('hide'), 'F9', `R3 · ${t('hideTouch')}`],
];

export class SettingsPanel {
  /** actions: closed(), otherVersion() or null, developer: { tracks(), open(kind, index), debug() }. */
  constructor(root, settings, actions) {
    this.root = root;
    this.settings = settings;
    this.actions = actions;
    this.repeat = new Repeat();
    root.addEventListener('keydown', (e) => {
      if (e.code === 'F9') return; // for the whole page
      e.stopPropagation();
      if (e.code === 'Escape' && !e.repeat) {
        e.preventDefault();
        this.close();
      }
    });
    root.addEventListener('keyup', (e) => e.stopPropagation());
    root.addEventListener('input', (e) => this.read(e.target));
    root.addEventListener('change', (e) => this.read(e.target));
  }

  get isOpen() { return !this.root.hidden; }

  build() {
    const s = this.settings;
    const select = (key, label, options) => `<label><span>${label}</span><select data-key="${key}">${options.map(([v, text]) => `<option value="${v}"${String(s.get(key)) === String(v) ? ' selected' : ''}>${text}</option>`).join('')}</select></label>`;
    const range = (key, label, min, max, step) => `<label><span>${label}</span><input type="range" data-key="${key}" min="${min}" max="${max}" step="${step}" value="${s.get(key)}"><output data-of="${key}"></output></label>`;
    const check = (key, label) => `<label class="check"><input type="checkbox" data-key="${key}"${s.get(key) ? ' checked' : ''}><span>${label}</span></label>`;
    const page = document.documentElement;
    const canFill = page.requestFullscreen || page.webkitRequestFullscreen;
    const enhanced = [
      select('view', t('view'), [[0, t('original')], [1, '2×'], [2, '4×'], [3, t('viewTrack')]]),
      select('fog', t('fog'), [[0, t('original')], [1, t('fogLight')], [2, t('off')]]),
      select('edges', t('edges'), [[0, t('original')], [1, t('smooth')], [2, t('smoother')]]),
      select('textures', t('textures'), [[0, t('original')], [1, t('sharp')]]),
      select('water', t('water'), [[0, t('original')], [1, t('fine')]]),
    ].join('');
    this.root.innerHTML = `
      <header><h2>${t('settings')}</h2><button type="button" class="close" data-do="close">${t('close')}</button></header>
      <div class="rows">
      <section><h3>${t('picture')}</h3>
        ${select('resolution', t('resolution'), RESOLUTIONS.map((r) => [r, r === 'auto' ? t('auto') : `${r}p`]))}
        ${range('scale', t('scale'), SCALE_MIN, SCALE_MAX, SCALE_STEP)}
        ${select('msaa', t('msaa'), MSAA_LEVELS.map((n) => [n, n ? `${n}×` : t('off')]))}
        <p class="note" id="drawn" aria-live="polite"></p>
        ${check('fps', t('fps'))}
        ${canFill ? check('fullscreen', t('fullscreen')) : ''}
        ${check('enhanced', t('enhanced'))}
        <div id="enhanced"><p class="note">${t('enhancedNote')}</p>${enhanced}</div>
      </section>
      <section><h3>${t('sound')}</h3>
        ${range('volume', t('volume'), 0, 100, 5)}
        ${check('mute', t('mute'))}
        <h3>${t('controls')}</h3>
        ${select('touch', t('touch'), [['auto', t('automatic')], ['on', t('on')], ['off', t('off')]])}
        ${range('deadzone', t('deadzone'), 0, 50, 5)}
        ${check('skipButton', t('skipButton'))}
        <details><summary>${t('keys')}</summary><table><tr><th>${t('action')}</th><th>${t('keyboard')}</th><th>${t('controller')}</th></tr>
        ${KEYS().map((row) => `<tr>${row.map((cell) => `<td>${cell}</td>`).join('')}</tr>`).join('')}</table></details>
      </section>
      <section class="full">
        ${this.actions.otherVersion ? `<button type="button" data-do="other">${t('otherVersion')}</button>` : ''}
        ${check('developer', t('developer'))}
        <div id="developer"></div>
        <details><summary>${t('about')}</summary><p class="note">${t('aboutText')}</p></details>
      </section></div>`;
    for (const button of this.root.querySelectorAll('[data-do]')) {
      button.addEventListener('click', () => {
        this.close();
        if (button.dataset.do === 'other') this.actions.otherVersion();
      });
    }
    this.show();
  }

  buildDeveloper() {
    const box = this.root.querySelector('#developer');
    if (!this.settings.get('developer')) {
      box.replaceChildren();
      return;
    }
    if (box.children.length) return;
    const { developer } = this.actions;
    box.innerHTML = `<p class="note">${t('developerNote')}</p>
      <label><span>${t('openTrack')}</span><select id="dev-track">${developer.tracks().map((name, i) => `<option value="${i}">${name}</option>`).join('')}</select></label>
      <div class="buttons"><button type="button" data-open="play">${t('play')}</button><button type="button" data-open="watch">${t('watch')}</button><button type="button" data-open="award">${t('award')}</button><button type="button" data-open="winner">${t('winnerFilm')}</button><button type="button" data-open="debug">${t('debugText')}</button><button type="button" data-open="regular">${t('regular')}</button></div>`;
    for (const button of box.querySelectorAll('[data-open]')) {
      button.addEventListener('click', () => {
        const track = Number(box.querySelector('#dev-track').value);
        this.close();
        developer.open(button.dataset.open, track);
      });
    }
  }

  read(input) {
    const { key } = input.dataset;
    if (!key) return;
    const before = this.settings.get(key);
    this.settings.set(key, input.type === 'checkbox' ? input.checked : typeof before === 'number' ? Number(input.value) : input.value);
    this.show();
  }

  /** drawn: what Settings.renderSize gave. */
  show(drawn = this.drawn, limits = this.limits) {
    this.drawn = drawn;
    this.limits = limits;
    if (!this.root.querySelector('#drawn')) return;
    this.root.querySelector('#drawn').textContent = drawn ? describe(drawn, limits) : '';
    const s = this.settings;
    this.root.querySelector('[data-of=scale]').textContent = scaleText(s.get('scale'));
    this.root.querySelector('[data-of=volume]').textContent = `${s.get('volume')}%`;
    this.root.querySelector('[data-of=deadzone]').textContent = `${s.get('deadzone')}%`;
    this.root.querySelector('#enhanced').hidden = !s.get('enhanced');
    const full = this.root.querySelector('[data-key=fullscreen]');
    if (full) full.checked = s.get('fullscreen');
    this.buildDeveloper();
  }

  open() {
    if (this.isOpen) return;
    this.root.hidden = false;
    this.build();
    this.repeat.clear();
    this.root.querySelector('select').focus({ preventScroll: true });
  }

  close() {
    if (!this.isOpen) return;
    this.root.hidden = true;
    this.root.replaceChildren();
    this.actions.closed();
  }

  pad(pad, now) {
    if (pad.pressed(PAD.B) || pad.pressed(PAD.L3) || pad.pressed(PAD.START)) {
      this.close();
      return;
    }
    const step = this.repeat.step(pad.x, pad.y, now);
    const at = document.activeElement;
    if (step && step[1]) moveRow(this.root, step[1]);
    else if (step && this.root.contains(at)) change(at, step[0]);
    if (pad.pressed(PAD.A) && this.root.contains(at)) at.click();
  }
}
