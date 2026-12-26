// The keyboard, as the virtual keys of Windows that the game asks for.
const KEYS = {
  ArrowLeft: 0x25, ArrowUp: 0x26, ArrowRight: 0x27, ArrowDown: 0x28, Enter: 0x0d, NumpadEnter: 0x0d, Escape: 0x1b, Space: 0x20,
  Tab: 0x09, Backspace: 0x08, Delete: 0x2e, Pause: 0x13, F1: 0x70, ShiftLeft: 0x10, ShiftRight: 0x10, ControlLeft: 0x11, ControlRight: 0x11,
  AltLeft: 0x12, AltRight: 0x12, Numpad8: 0x26, Numpad2: 0x28, Numpad4: 0x25, Numpad6: 0x27,
};
export const VK = { ...KEYS, P: 0x50, Z: 0x5a, FIVE: 0x35, F11: 0x7a };

/** What of the keys is in the code page of the game, 1252. */
const CP1252 = '€\u0081‚ƒ„…†‡ˆ‰Š‹Œ\u008dŽ\u008f\u0090‘’“”•–—˜™š›œ\u009džŸ';
export function letterCode(letter) {
  const code = letter.codePointAt(0);
  if ((code >= 0x20 && code < 0x7f) || (code >= 0xa0 && code <= 0xff)) return code;
  const at = CP1252.indexOf(letter);
  return at < 0 ? 0 : 0x80 + at;
}

export function virtualKey(e) {
  if (KEYS[e.code]) return KEYS[e.code];
  // By what is on the key, so that it is right on other keyboards as well.
  const letter = (e.key || '').toUpperCase();
  if (/^[A-Z0-9]$/.test(letter)) return letter.charCodeAt(0);
  const place = /^(?:Key|Digit)([A-Z0-9])$/.exec(e.code);
  return place ? place[1].charCodeAt(0) : 0;
}

export class Keyboard {
  /** handlers: key(vk, down), letter(code), isTyping(), special(e): true when the page took it. */
  constructor(target, handlers) {
    this.held = new Map();
    target.addEventListener('keydown', (e) => {
      if (handlers.special(e)) {
        e.preventDefault();
        return;
      }
      const vk = virtualKey(e);
      const typing = handlers.isTyping();
      if (typing && e.key && [...e.key].length === 1 && !e.ctrlKey && !e.metaKey) {
        const code = letterCode(e.key);
        if (code) handlers.letter(code);
        e.preventDefault();
        return;
      }
      if (!vk || e.metaKey) return;
      e.preventDefault();
      if (e.repeat && !(typing && vk === VK.Backspace)) return;
      this.held.set(e.code, vk);
      handlers.key(vk, true);
    });
    target.addEventListener('keyup', (e) => {
      const vk = this.held.get(e.code);
      if (!vk) return;
      this.held.delete(e.code);
      e.preventDefault();
      if (![...this.held.values()].includes(vk)) handlers.key(vk, false);
    });
  }

  clear() { this.held.clear(); }
}
