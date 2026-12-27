// Letters on the screen for the name of a new player, for touch and controllers. They go into
// the game's own field, which also draws the name.
import { t } from '../strings.js';
import { letterCode, VK } from '../input/keyboard.js';
import { moveFocus } from './focus.js';

const LETTERS = [...'ABCDEFGHIJKLMNOPQRSTUVWXYZ', ...'0123456789', '-', "'", '.', 'É', 'È', 'Ë', 'Ï', 'Ö', 'Ü', 'Á', 'Í', 'Ó', 'Ñ', 'Ç'];

export class NameKeyboard {
  constructor(root, { letter, key }) {
    this.root = root;
    this.letter = letter;
    this.key = key;
    this.small = false;
  }

  get isOpen() { return !this.root.hidden; }

  /** canCancel: false for the first player, who needs a name. */
  open(focus, canCancel) {
    if (this.isOpen) return;
    const { root } = this;
    root.replaceChildren();
    root.setAttribute('aria-label', t('playerName'));
    const add = (text, label, action, wide) => {
      const button = document.createElement('button');
      button.type = 'button';
      button.textContent = text;
      if (label) button.setAttribute('aria-label', label);
      if (wide) button.className = 'wide';
      button.addEventListener('click', action);
      root.append(button);
      return button;
    };
    this.keys = LETTERS.map((c) => add(c, null, () => {
      this.letter(letterCode(this.small ? c.toLowerCase() : c));
      if (!this.small) this.setSmall(true); // a name starts with a capital
    }));
    add('⇧', 'Shift', () => this.setSmall(!this.small));
    add('␣', t('space'), () => this.letter(0x20), true);
    add('⌫', t('erase'), () => this.erase(), true);
    if (canCancel) add(t('back'), null, () => this.key(VK.Escape), true);
    add(t('done'), null, () => this.key(VK.Enter), true).classList.add('main', 'widest');
    this.setSmall(false);
    root.hidden = false;
    if (focus) this.keys[0].focus();
  }

  close() {
    this.root.hidden = true;
  }

  erase() { this.key(VK.Backspace); }

  setSmall(small) {
    this.small = small;
    this.keys.forEach((key, i) => { key.textContent = small ? LETTERS[i].toLowerCase() : LETTERS[i]; });
  }

  move(dx, dy) { moveFocus(this.root, dx, dy); }

  press() {
    if (this.root.contains(document.activeElement)) document.activeElement.click();
    else this.keys[0].focus();
  }
}
