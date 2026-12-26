// Before the game: which version, and in which language. Every version is a boat on the water,
// drawn from its own models (tools/make-chooser-art.mjs). Pointing at one starts its engine;
// choosing sends it off. Added by the port; the originals were separate discs.
// Mouse, touch, keyboard (arrows, Enter, Escape) and controller all work.
import { t, setLanguage } from '../strings.js';

const wave = (color, height) => `url("data:image/svg+xml,${encodeURIComponent(
  `<svg xmlns='http://www.w3.org/2000/svg' width='240' height='${height}'><path fill='${color}' d='M0 14 Q30 0 60 12 T120 14 T180 12 T240 14 V${height} H0Z'/></svg>`)}")`;

export function choose(root, editions, settings) {
  return new Promise((resolve) => {
    root.hidden = false;
    root.setAttribute('role', 'dialog');
    root.setAttribute('aria-labelledby', 'chooser-title');
    root.innerHTML = `<h1 id="chooser-title"></h1><div class="boats"></div>
      <div class="waves back"></div><div class="waves front"></div>`;
    root.style.backgroundImage = 'linear-gradient(#0a1230 0%, transparent 30%), url("assets/chooser/grachtenracer-back.webp")';
    root.querySelector('.back').style.backgroundImage = wave('#3d5c9a', 400);
    root.querySelector('.front').style.backgroundImage = wave('#1d2f63', 400);
    const list = root.querySelector('.boats');
    const title = root.querySelector('h1');
    // What was chosen before, or else the browser's own (ownLanguage in main.js).
    const mine = settings.get('language') || document.documentElement.lang || 'nl';
    setLanguage(mine);
    let done = false;
    let open = null; // the version whose languages are shown
    let buttons = [];
    let focus = 0;

    const setFocus = (i) => {
      focus = (i + buttons.length) % buttons.length;
      buttons[focus].focus({ preventScroll: true });
    };
    // A mouse at rest also enters what appears under it, and must not take the choice from a
    // controller or the keyboard: only one that moved since the last time counts.
    let mouse = null;
    const moved = (e) => {
      const was = mouse;
      mouse = [e.clientX, e.clientY];
      return was !== null && (was[0] !== mouse[0] || was[1] !== mouse[1]);
    };
    const finish = (edition, language, boat) => {
      if (done) return;
      done = true;
      boat.classList.add('away');
      const still = matchMedia('(prefers-reduced-motion: reduce)').matches;
      setTimeout(() => {
        root.hidden = true;
        root.innerHTML = '';
        root.style.backgroundImage = '';
        resolve({ edition, language });
      }, still ? 0 : 750);
    };
    const show = () => {
      title.textContent = t('chooseVersion');
      list.innerHTML = '';
      buttons = [];
      editions.forEach((edition, i) => {
        const boat = document.createElement('div');
        boat.className = 'boat';
        boat.style.setProperty('--n', i);
        boat.innerHTML = '<span class="hull"><img alt="" draggable="false"><i></i></span><button class="sign"><strong></strong><small></small></button>';
        boat.querySelector('img').src = `assets/chooser/${edition.id}.webp`;
        boat.querySelector('strong').textContent = edition.title;
        boat.querySelector('small').textContent = edition.languages.map((l) => l.label).join(' · ');
        const button = boat.querySelector('button');
        const pick = () => {
          if (edition.languages.length === 1) finish(edition, edition.languages[0], boat);
          else { open = edition; show(); }
        };
        button.addEventListener('click', pick);
        boat.querySelector('.hull').addEventListener('click', pick);
        boat.addEventListener('pointermove', (e) => { if (moved(e) && open === null) setFocus(buttons.indexOf(button)); });
        if (open === null) buttons.push(button);
        if (open && open !== edition) boat.classList.add('waits');
        if (open === edition) {
          button.remove();
          const box = document.createElement('div');
          box.className = 'sign languages';
          edition.languages.forEach((language) => {
            const b = document.createElement('button');
            b.lang = language.code;
            b.textContent = language.label;
            b.addEventListener('click', () => finish(edition, language, boat));
            b.addEventListener('pointermove', (e) => { if (moved(e)) setFocus(buttons.indexOf(b)); e.stopPropagation(); });
            buttons.push(b);
            box.append(b);
          });
          boat.append(box);
        }
        list.append(boat);
      });
      const last = open
        ? open.languages.findIndex((l) => l.code === mine)
        : editions.findIndex((e) => (settings.get('edition') ? e.id === settings.get('edition') : e.languages.some((l) => l.code === mine)));
      setFocus(Math.max(0, last));
    };
    const back = () => { if (open && !done) { open = null; show(); } };
    root.onkeydown = (e) => {
      if (['ArrowLeft', 'ArrowUp'].includes(e.key)) setFocus(focus - 1);
      else if (['ArrowRight', 'ArrowDown'].includes(e.key)) setFocus(focus + 1);
      else if (e.key === 'Escape') back();
      else return;
      e.preventDefault();
    };
    // Only what is newly pressed counts, so that nothing held from before chooses.
    let was = { step: 0, a: true, b: true };
    const poll = () => {
      if (done) return;
      const pad = [...(navigator.getGamepads?.() || [])].find(Boolean);
      if (pad) {
        const down = (i) => !!pad.buttons[i]?.pressed;
        const [x, y] = [pad.axes[0] || 0, pad.axes[1] || 0];
        const step = down(14) || down(12) || x < -0.5 || y < -0.5 ? -1 : down(15) || down(13) || x > 0.5 || y > 0.5 ? 1 : 0;
        const now = { step, a: down(0) || down(9), b: down(1) };
        if (step && step !== was.step) setFocus(focus + step);
        if (now.a && !was.a) buttons[focus].click();
        else if (now.b && !was.b) back();
        was = now;
      }
      requestAnimationFrame(poll);
    };
    show();
    requestAnimationFrame(poll);
  });
}
