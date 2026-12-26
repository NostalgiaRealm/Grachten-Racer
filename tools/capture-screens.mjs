// Photographs the port's side of docs/screens.json: every screen of the original, reached with the
// same keys and the same kind of save, at 640 by 480 without the port's own buttons.
//   node tools/capture-screens.mjs [part...]
// Pictures go to docs/evidence/port/. Then: node tools/capture-screens.mjs fill (writes the names
// into docs/screens.json) and node tools/screens.mjs check docs/screens.json --out work/compare
import { spawnSync } from 'node:child_process';
import { existsSync, mkdirSync, readFileSync, writeFileSync } from 'node:fs';
import { launch, openDev, openGame, root } from './lib/browser.mjs';
import { describe } from './lib/screen-texts.mjs';
import { serve } from './serve.mjs';

const out = `${root}docs/evidence/port/`;
mkdirSync(out, { recursive: true });

// All this runs in the page. g has the helpers below.
const parts = {
  first: ['none', async (g) => {
    await g.start(1);
    await g.run(1200); await g.shot('help-main-menu');
    g.press(13); await g.menu();
    await g.choose(/Opties/); await g.choose(/^Speler/); await g.shot('profile-menu-new');
  }],
  main: ['new', async (g) => {
    await g.start(1);
    const names = ['championship', 'quick-race', 'sightseeing', 'high-scores', 'options', 'credits', 'exit'];
    for (let i = 0; i < 7; i++) { await g.to(i); await g.shot(`main-menu-${names[i]}`); }
    g.press(13); await g.run(1500); await g.shot('exit-question'); g.press(40); await g.run(700); await g.shot('exit-question-other');
    g.press(27); await g.menu();
    await g.choose(/Credits/, 5000); await g.shot('credits-still');
    g.press(27); await g.menu();
    await g.choose(/Kampioenschap/);
    const cities = ['amsterdam', 'mokum', 'venetie', 'venetie-finale'];
    for (let i = 0; i < 4; i++) { await g.to(i); await g.shot(`championship-menu-${cities[i]}-new`); }
    await g.to(0); await g.help('help-championship-menu');
    g.press(13); await g.menu();
    for (let i = 0; i < 10; i++) { await g.to(i); await g.shot(`character-menu-${g.characters[i]}-new`); }
    await g.to(6); await g.help('help-character-menu'); await g.to(0);
    g.press(27); await g.menu(); g.press(27); await g.menu();
    await g.choose(/Quick/); await g.shot('quick-race-championship-menu'); await g.help('help-quick-race-championship-menu');
    g.press(13); await g.menu(); await g.help('help-track-menu');
    g.press(13); await g.menu(); await g.to(6); await g.shot('quick-race-character-menu'); await g.to(0);
    for (let i = 0; i < 3; i++) { g.press(27); await g.menu(); }
    await g.choose(/Sightseeing/); await g.shot('sightseeing-menu-amsterdam'); await g.help('help-sightseeing-menu');
    await g.to(1); await g.shot('sightseeing-menu-venetie');
    await g.to(0); g.press(13); await g.menu(); await g.to(6); await g.shot('sightseeing-character-menu');
  }],
  options: ['new', async (g) => {
    await g.start(1);
    await g.choose(/Opties/);
    const rows = { profile: /^Speler/, difficulty: /^Moeil/, controls: /^Bestur/, 'extra-help': /^Extra/, 'rotate-map': /aart/, 'music-volume': /^Muziek/, 'effects-volume': /^Effect/, advanced: /eavanc/, back: /erug/ };
    for (const name in rows) { await g.to(rows[name]); await g.shot(`options-menu-${name}`); }
    await g.to(0); await g.help('help-options-menu');
    for (const name of ['extra-help', 'rotate-map']) {
      await g.to(rows[name]); g.press(13); await g.menu(); await g.shot(`options-menu-${name}-off`);
      g.press(13); await g.menu();
    }
    await g.choose(rows.difficulty);
    for (const [i, name] of ['easy', 'normal', 'hard'].entries()) { await g.to(i); await g.shot(`difficulty-menu-${name}`); }
    await g.help('help-difficulty-menu');
    g.press(13); await g.menu(); await g.shot('options-menu-difficulty-hard');
    await g.choose(rows.difficulty); await g.to(1); g.press(13); await g.menu();
    await g.choose(rows.controls); await g.shot('controls-menu-keyboard'); await g.help('help-controls-menu');
    g.press(27); await g.menu();
    const steps = ['softest', 'soft', 'medium', 'loud', 'loudest'];
    for (const [row, name] of [['music-volume', 'music'], ['effects-volume', 'effects']]) {
      await g.choose(rows[row]);
      for (const [i, step] of steps.entries()) { await g.to(i); await g.shot(`${name}-volume-menu-${step}`); }
      if (name === 'music') await g.help('help-volume-menu');
      await g.to(name === 'music' ? 1 : 0); g.press(13); await g.menu();
      await g.shot(name === 'music' ? 'options-menu-music-soft' : 'options-menu-effects-softest');
      await g.choose(rows[row]); await g.to(4); g.press(13); await g.menu();
    }
    await g.choose(rows.profile); await g.help('help-profile-menu'); await g.to(1); await g.shot('profile-menu-first');
    await g.to(0); g.press(13); await g.run(3000); await g.shot('new-profile-empty');
    for (const c of 'WWWWWWWWWWWWWWWWWW') engine.gr_text(c.charCodeAt(0));
    await g.run(500); await g.shot('new-profile-longest');
    g.press(13); await g.menu(); await g.to(0); await g.shot('options-menu-longest-name');
  }],
  stick: ['stick', async (g) => {
    await g.start(1);
    await g.choose(/Opties/); engine.gr_stick(1, 1, 0, 0);
    await g.choose(/^Bestur/); await g.to(1); await g.shot('controls-menu-joystick');
  }],
  complete: ['complete', async (g) => {
    await g.start(1);
    await g.choose(/Kampioenschap/);
    const cities = ['amsterdam', 'mokum', 'venetie', 'venetie-finale'];
    for (let i = 0; i < 4; i++) { await g.to(i); await g.shot(`championship-menu-${cities[i]}-complete`); }
    await g.to(0); g.press(13); await g.menu();
    for (let i = 0; i < 10; i++) {
      await g.to(i); await g.shot(`character-menu-${g.characters[i]}-complete`);
      if (i === 9) await g.shot('character-menu-shaft-after-final-win');
    }
    g.press(27); await g.menu(); g.press(27); await g.menu();
    await g.choose(/Quick/);
    const tracks = [['amstel', 'centraal-station', 'gouden-bocht', 'waterlooplein'], ['rijksmuseum', 'jordaan', 'brouwersgracht', 'wallen'],
      ['fondaco', 'san-polo', 'rialto', 'ca-doro'], ['accademia', 'san-stefano', 'santa-maria', 'san-marco']];
    for (let c = 0; c < 4; c++) {
      await g.to(c); g.press(13); await g.menu();
      for (let i = 0; i < 4; i++) { await g.to(i); await g.shot(`track-menu-${tracks[c][i]}`); }
      g.press(27); await g.menu();
    }
    g.press(27); await g.menu();
    await g.choose(/Credits/, 3000);
    g.hold([17, 18, 76, 66]); await g.run(300); g.hold([]); await g.until((s) => s.screen === 18, 20000);
    for (let i = 0; i < 12; i++) { await g.run(i ? 4000 : 1500); await g.shot(`credits-moving-${String(i).padStart(2, '0')}`); }
    g.hold([17, 18, 76, 73]); await g.run(300); g.hold([]); await g.menu();
    await g.shot('hidden-track-menu-press-to-detonate'); await g.help('help-hidden-track-menu');
    await g.to(1); await g.shot('hidden-track-menu-through-your-thick-skull');
    await g.to(0); g.press(13); await g.menu(); await g.to(0); await g.shot('hidden-character-menu');
    g.press(13); await g.loading('loading-hidden-track');
    await g.until((s) => s.race?.state === 6, 20000); await g.run(1060); await g.shot('hidden-race-countdown');
  }],
  hidden: ['new', async (g) => {
    await g.start(1);
    await g.choose(/Credits/, 3000);
    g.hold([17, 18, 76, 66]); await g.run(300); g.hold([]); await g.until((s) => s.screen === 18, 20000); await g.run(2000);
    g.hold([17, 18, 76, 73]); await g.run(300); g.hold([]); await g.menu();
    g.press(13); await g.menu(); await g.shot('hidden-character-menu-new');
  }],
  won: ['won1', async (g) => {
    await g.start(1);
    await g.choose(/Kampioenschap/); await g.to(1); await g.shot('championship-menu-mokum-after-first-win');
    await g.to(0); g.press(13); await g.menu();
    await g.to(6); await g.shot('character-menu-vinnie-after-first-win');
    await g.to(7); await g.shot('character-menu-shirley-after-first-win');
  }],
  won3: ['won3', async (g) => {
    await g.start(1);
    await g.choose(/Kampioenschap/); await g.to(3); await g.shot('championship-menu-venetie-finale-three-won');
    await g.to(0); g.press(13); await g.menu(); await g.to(9); await g.shot('character-menu-shaft-three-won');
  }],
  full: ['full', async (g) => {
    await g.start(1);
    await g.choose(/Opties/); await g.to(0); await g.shot('options-menu-full-longest-name');
    g.press(13); await g.menu(); await g.to(0); await g.shot('profile-menu-full-top'); await g.to(15); await g.shot('profile-menu-full-end');
    g.press(27); await g.menu(); g.press(27); await g.menu();
    await g.choose(/Highscores/, 0); await g.until((s) => s.screen === 19, 20000);
    await g.run(2500); await g.shot('high-scores-first-page');
    for (let i = 2; i < 5; i++) { await g.run(5000); await g.shot(`high-scores-page-${i}`); }
  }],
  race: ['help', async (g) => {
    await g.start(1);
    await g.choose(/Kampioenschap/); g.press(13); await g.menu(); g.press(13);
    await g.loading('loading-championship');
    await g.until((s) => s.race, 30000); await g.run(100); await g.shot('race-shutter-raising');
    await g.until((s) => s.race.state === 6, 20000);
    for (const n of [3, 2, 1]) { await g.run(n === 3 ? 1450 : 1000); await g.shot(`race-countdown-${n}`); }
    await g.run(1000); await g.shot('race-countdown-go');
    g.sail(true);
    await g.run(9000); await g.shot('race-camera-2');
    for (const n of [1, 3, 4]) { g.press(48 + n); await g.run(1500); await g.shot(`race-camera-${n}`); }
    g.press(50); await g.run(1500);
    g.sail(false);
    g.key(16, 1); await g.run(300); await g.shot('race-look-back'); g.key(16, 0); await g.run(300);
    g.key(53, 1); await g.run(300); await g.shot('race-look-back-key-5'); g.key(53, 0); await g.run(300);
    g.press(122); await g.run(200); await g.shot('race-debug-text'); g.press(122); await g.run(400);
    g.press(112); await g.run(600); await g.shot('help-championship-race'); g.press(13); await g.run(600);
    g.press(80); await g.run(600); await g.shot('race-pause'); g.press(80); await g.run(600);
    g.press(27); await g.run(600); await g.shot('race-stop-question-no'); g.press(38); await g.run(400); await g.shot('race-stop-question-yes');
    g.press(40); await g.run(300); g.press(13); await g.run(500);
    g.sail(true); await g.run(3000);
    for (const [type, name, later] of [[0, 'turbo', 1500], [1, 'torpedo', 1200], [2, 'missile', 1200], [3, 'mine', 2500], [4, 'spring', 700]]) {
      engine.gr_test(1, type); await g.run(400); await g.shot(`race-pickup-${name}`);
      await g.run(1500); g.key(17, 1); await g.run(200); g.key(17, 0); await g.shot(`race-use-${name}`);
      await g.run(later); await g.shot(`race-use-${name}-later`);
      engine.gr_test(1, 0); await g.run(3500);
    }
  }],
  win: ['new', (g) => g.championship('won')],
  lose: ['new', (g) => g.championship('lost')],
  final: ['won3', async (g) => {
    await g.start(1);
    await g.loading('loading-san-marco', () => engine.gr_race(15, 0, 4, 0));
    await g.finish('san-marco', 20);
  }],
};

const helpers = () => {
  const g = window.g = {};
  const canvas = document.getElementById('canvas');
  const FRAME = window.frameTime;
  let sailing = false, held = {}, memory = {}, time = 0, drive, at = 0;
  const K = { up: 38, down: 40, left: 37, right: 39 };
  g.characters = ['joe-average', 'capn-ahab', 'plenty', 'peder', 'schnelle-olga', 'bella-di-veloce', 'vinnie', 'shirley', 'esther', 'shaft'];
  g.key = (k, down) => engine.gr_key(k, down);
  g.press = (k) => { engine.gr_key(k, 1); for (let i = 0; i < 60 / FRAME; i++) engine.gr_frame(FRAME); engine.gr_key(k, 0); };
  g.hold = (keys) => { for (const k of g.held || []) engine.gr_key(k, 0); for (const k of keys) engine.gr_key(k, 1); g.held = keys; };
  g.sail = (on) => { sailing = on; if (!on) { for (const n in K) engine.gr_key(K[n], 0); held = {}; } };
  const frame = () => {
    if (sailing && at % 3 === 0) {
      const k = engine.gr_mode() === 7 ? drive(engine, memory, time) : {};
      delete k.use;
      for (const n in K) if (!!k[n] !== !!held[n]) { engine.gr_key(K[n], k[n] ? 1 : 0); held[n] = k[n]; }
    }
    at++; time += FRAME;
    engine.gr_frame(FRAME);
  };
  const REAL = files.progress.bind(files);
  g.run = async (ms) => { for (let t = 0; t < ms; t += FRAME) { if (!sailing && FRAME > 10 && t + 60 < ms) { engine.gr_frame(2 * FRAME); t += FRAME; at++; } else frame(); if (at % 300 === 0) await new Promise((r) => setTimeout(r)); } };
  g.until = async (test, ms) => {
    for (let t = 0; t < ms; t += 50) { if (test(engine.state())) return; await g.run(50); }
    throw new Error(`waited for ${test}: ${JSON.stringify(engine.state()).slice(0, 300)}`);
  };
  const copy = new OffscreenCanvas(640, 480);
  const context = copy.getContext('2d', { alpha: false, willReadFrequently: true });
  g.shot = async (id) => {
    // In the menus the model turns: look for the moment at which the original was photographed.
    // The ceremony and the films go on, so there the search stops soon after the best moment.
    const film = /film/.test(id), goesOn = film || /^award-(won|lost)[-a-z]*\d/.test(id);
    if ((goesOn || /menu|^exit|^(thames-)?loading|^credits-still/.test(id)) && references[id]) {
      const image = await createImageBitmap(await (await fetch(`/docs/${references[id]}`)).blob());
      context.drawImage(image, 0, 0);
      const wanted = context.getImageData(0, 0, 640, 480).data;
      let best = Infinity, at = 0, picture;
      for (let i = 0; i < (goesOn ? 420 : 900) && best > 20 && (!goesOn || i - at < (film ? (best < 6000 ? 8 : 200) : 90)); i++) {
        if (film) await new Promise((r) => setTimeout(r, FRAME));
        frame();
        context.drawImage(canvas, 0, 0);
        const now = context.getImageData(0, 0, 640, 480);
        let bad = 0;
        for (let j = 0; j < wanted.length && bad < best; j += 12) if (Math.abs(wanted[j] - now.data[j]) > 24) bad++;
        if (bad < best) { best = bad; at = i; picture = now; }
        if (i % 60 === 0) await new Promise((r) => setTimeout(r));
      }
      context.putImageData(picture, 0, 0);
    } else {
      frame();
      context.drawImage(canvas, 0, 0);
    }
    await save(id, [...new Uint8Array(await (await copy.convertToBlob()).arrayBuffer())]);
  };
  g.menu = async () => { await g.run(200); await g.until((s) => s.menu?.state === 3 && engine.gr_mode() === 2, 30000); await g.run(1500); };
  g.start = async (screen) => { drive = (await import('/tools/lib/driver.js')).drive; engine.gr_seed(1); engine.gr_test(5, 1); await g.until((s) => s.screen === screen, 30000); if (screen === 1) await g.run(1500); };
  g.to = async (what) => {
    const { items, index } = engine.state().menu;
    const want = typeof what === 'number' ? what : items.findIndex((i) => what.test(i));
    if (want < 0 || want >= items.length) throw new Error(`no ${what} in ${items}`);
    for (let i = index; i !== want;) {
      g.press(want > i ? 40 : 38); await g.run(700);
      const now = engine.state().menu.index;
      if (now === i) throw new Error(`the menu stays at ${items[i]}`);
      i = now;
    }
    await g.run(1500);
  };
  g.choose = async (what, wait) => { await g.to(what); g.press(13); if (wait === undefined) await g.menu(); else await g.run(wait); };
  g.help = async (id) => { g.press(112); await g.run(900); await g.shot(id); g.press(13); await g.menu(); };
  g.loading = async (id, open) => {
    // Everything is in memory here, so say that it is still on its way.
    files.progress = () => 0.45;
    open?.();
    await g.until(() => engine.gr_mode() === 0, 5000);
    await g.run(1600); await g.shot(id);
    files.progress = REAL;
  };
  // One race of one lap, with slow opponents or none, to the table and the standings.
  g.finish = async (name, points) => {
    await g.until((s) => s.race?.state === 2, 40000);
    engine.gr_test(0, 1);
    if (name === 'lost') { await g.until((s) => s.race.boats.filter((b) => b.laps >= 1).length >= 4 || s.race.state > 2, 400000); } else engine.gr_test(2, 45);
    if (points) engine.gr_test(3, points - 5);
    g.sail(true);
    await g.until((s) => s.race.state === 7 || s.race.state === 8, 400000);
    g.sail(false);
    await g.run(2500); await g.shot(`race-finish-table-${name}`);
    if (name === 'lost') { await g.run(6000); await g.shot('race-finish-table-lost-later'); }
    if (name === 'quick' || name === 'hidden') return;
    g.press(13); await g.run(1200); await g.shot(`championship-standings-${name === 'san-marco' ? 'final' : name}`);
    g.press(13);
  };
  const award = async (folder, count) => {
    await g.until((s) => s.screen === 5 && engine.gr_mode() === 9 || s.menu, 40000);
    for (let i = 0; i < count; i++) { await g.run(i ? 400 : 1500); await g.shot(`${folder}-${String(i).padStart(2, '0')}`); }
  };
  g.championship = async (name) => {
    await g.start(1);
    engine.gr_race(0, 0, 4, 0);
    if (name === 'lost') {
      await g.finish('lost');
      engine.gr_race(3, 0, 4, 0); await g.until((s) => s.race?.state === 2, 40000);
      engine.gr_test(0, 1); engine.gr_test(4, 99); engine.gr_test(2, 45); g.sail(true);
      await g.until((s) => s.race.state === 7 || s.race.state === 8, 400000); g.sail(false); await g.run(1500); g.press(13); await g.run(1500); g.press(13);
      await award('award-lost', 10);
      g.press(112); await g.run(900); await g.shot('help-award'); g.press(13); await g.run(900); await g.shot('award-lost-after-help');
      return;
    }
    for (const [i, kind] of ['won', 'race-2', 'race-3', 'race-4'].entries()) {
      await g.finish(kind);
      if (i < 3) {
        for (let j = 0; j < 3; j++) { await g.run(j ? 200 : 60); if (!i) await g.shot(`race-shutter-next-${j}`); }
        await g.until((s) => s.race?.state === 6, 40000); await g.run(1060);
        await g.shot(`race-start-${['centraal-station', 'gouden-bocht', 'waterlooplein'][i]}`);
      }
    }
    await award('award-won', 7);
  };
  g.award = award;
  g.record = (file, path, value) => record(file, path, value);
  // Every sound that starts, and those that go on playing.
  g.listen = () => {
    const { audio } = engine, on = new Map(), played = [];
    const wrap = (name, before) => { const old = audio[name].bind(audio); audio[name] = (...a) => { before(...a); return old(...a); }; };
    for (const [id, v] of audio.voices) if (audio.playing(id) && v.loop) on.set(id, v.name);
    wrap('play', (id, loop) => { const { name } = audio.voices.get(id); played.push({ name: name || '?', loop }); if (loop) on.set(id, name); else on.delete(id); });
    wrap('stop', (id) => on.delete(id)); wrap('destroy', (id) => on.delete(id));
    g.loops = () => [...on.values()].filter(Boolean);
    return played;
  };
};
parts.final[1] = ((before) => before)(async (g) => {
  await g.start(1);
  await g.loading('loading-san-marco', () => engine.gr_race(15, 0, 4, 0));
  await g.finish('san-marco', 20);
  await g.award('award-won-final', 7);
  g.press(13);
  await g.until((s) => s.mode === 1, 20000);
  for (let i = 0; i < 5; i++) { await new Promise((r) => setTimeout(r, i ? 1500 : 300)); await g.shot(`winner-film-${String(i).padStart(2, '0')}`); }
});
parts.lap = ['new', async (g) => {
  await g.start(1);
  engine.gr_race(0, 0, 4, 0); await g.until((s) => s.race?.state === 2, 40000);
  engine.gr_test(2, 45); g.sail(true);
  await g.until((s) => s.race.boats.find((b) => b.player).laps === 1, 400000);
  await g.run(600); await g.shot('race-new-lap-text'); await g.run(1800); await g.shot('race-lap-note');
}];

parts.volume = ['new', async (g) => {
  await g.start(1); await g.choose(/Opties/); await g.choose(/^Effect/);
  for (const [i, step] of ['softest', 'soft', 'medium', 'loud', 'loudest'].entries()) { await g.to(i); await g.shot(`effects-volume-menu-${step}`); }
}];
parts['no-stick'] = ['new', async (g) => {
  await g.start(1); await g.choose(/Opties/); await g.choose(/^Bestur/);
  await g.shot('controls-menu-no-joystick-keyboard'); await g.to(1); await g.shot('controls-menu-no-joystick');
}];
parts.quick = ['new', async (g) => {
  await g.start(1); await g.choose(/Quick/); g.press(13); await g.menu(); await g.to(1); g.press(13); await g.menu(); g.press(13);
  await g.loading('loading-quick-race');
  await g.until((s) => s.race?.state === 6, 30000); await g.run(3400);
  g.press(80); await g.run(600); await g.shot('race-pause-during-countdown'); g.press(80);
  await g.until((s) => s.race.state === 2, 9000); await g.run(500);
  g.press(112); await g.run(600); await g.shot('help-quick-race'); g.press(13); await g.run(600);
  await g.finish('quick');
}];
parts['hidden-race'] = ['complete', async (g) => { await g.start(1); engine.gr_race(18, 0, 15, 0); await g.finish('hidden'); }];
parts['fixed-map'] = ['fixed', async (g) => {
  await g.start(1); engine.gr_race(0, 0, 9, 0); await g.until((s) => s.race?.state === 2, 40000);
  g.sail(true); await g.run(45000); await g.shot('race-map-not-rotating');
}];
parts.sight = ['new', async (g) => {
  await g.start(1); await g.choose(/Sightseeing/); g.press(13); await g.menu(); g.press(13);
  await g.until((s) => s.race?.state === 2, 40000); await g.run(2500); await g.shot('sightseeing-start');
  g.press(112); await g.run(600); await g.shot('help-sightseeing'); g.press(13); await g.run(600);
  g.press(80); await g.run(600); await g.shot('sightseeing-pause'); g.press(80); await g.run(600);
  g.press(27); await g.run(600); await g.shot('sightseeing-stop-question');
}];
parts['few-scores'] = ['first', async (g) => {
  await g.start(1); g.press(13); await g.run(1500);
  engine.gr_race(0, 0, 9, 0); await g.until((s) => s.race?.state === 2, 40000); engine.gr_test(0, 1); g.sail(true);
  await g.until((s) => s.race.state === 7, 500000); g.sail(false);
  engine.gr_open(1); await g.menu(); await g.choose(/Highscores/, 0); await g.until((s) => s.screen === 19, 20000);
  await g.run(2500); await g.shot('high-scores-empty');
}];
parts.demo = ['new', async (g) => {
  await g.start(1); await g.until((s) => s.screen === 20 && s.race?.state === 2, 150000);
  for (let i = 0; i < 10; i++) { await g.run(i ? 4000 : 1500); await g.shot(`demo-${String(i).padStart(2, '0')}`); }
}];
// Films run by the clock of the video, so wait for real.
parts.intro = ['new', async (g) => {
  engine.gr_open(21);
  const times = [2, 5, 8, 11, 14, 17, 20, 23]; const from = performance.now();
  for (const [i, t] of times.entries()) {
    while (performance.now() - from < (t - 1) * 1000 && engine.gr_mode() !== 2) { engine.gr_frame(16); await new Promise((r) => setTimeout(r, 16)); }
    if (i !== 3) await g.shot(`intro-film-${String(i).padStart(2, '0')}`);
  }
}];
// What the screens do: the values of docs/evidence/original/behavior/, measured here.
for (const [won, name] of ['afterNothing', 'afterAmsterdam', 'afterMokum', 'afterVenetië', 'afterVenetiëFinale'].entries()) {
  parts[`unlocks-${won}`] = [`won${won}`, `async (g) => {
    await g.start(1); await g.choose(/Kampioenschap/);
    const open = () => { const m = engine.state().menu; return m.items.filter((_, i) => m.active[i]); };
    const championships = open(); await g.to(0); g.press(13); await g.menu();
    await g.record('unlocks', ['${name}'], { championships, characters: open() });
    if (${won}) return;
    const first = engine.state().menu.index;
    await g.to(9); g.press(13); await g.run(3000);
    await g.record('unlocks', ['enterOnLockedRow'], engine.state().screen === 3 && engine.gr_mode() === 2 ? 'nothing happens' : 'something happens');
    g.press(27); await g.menu(); g.press(27); await g.menu(); await g.choose(/Quick/);
    await g.record('unlocks', ['quickRaceUsesSameLocks'], JSON.stringify(open()) === JSON.stringify(championships));
  }`];
}
parts['new-player'] = ['none', async (g) => {
  const one = (text, tag) => text.match(new RegExp(`${tag} \\{\\s*([^}]*?)\\s*\\}`))?.[1].trim();
  const read = (name) => new TextDecoder('windows-1252').decode(engine.saves()[name] || new Uint8Array());
  engine.gr_save();
  const help = (text) => (one(text, 'HELP') || '').match(/"[^"]*"/g)?.map((n) => n.slice(1, -1)) || [];
  const before = read('PROFILE.IFF');
  await g.start(1); await g.run(1500);
  g.press(13); await g.menu(); engine.gr_save();
  const [p, c] = [read('PROFILE.IFF'), read('GRACHTENRACER.CFG')];
  const number = (tag) => Number(one(p, tag));
  const props = one(c, 'PROP').split(' ').map(Number);
  const sound = one(c, 'AUST').split(' ').map(Number);
  await g.record('new-player', [], {
    profile: { name: one(p, 'NAME').slice(1, -1), championship: one(p, 'CHAM').slice(1, -1), difficulty: number('DIFF'), joystick: number('UJOY'), rotateMap: number('MAPR'), extraHelp: number('EHLP'), helpSeen: help(before) },
    helpSeenAfterWelcomeText: help(p), selectedProfile: props[0], musicVolume: sound[2], effectsVolume: sound[3], details: props.slice(1, 6), skipVideos: props[6],
    highScoreFileWrittenWithoutTimes: Boolean(engine.saves()['HIGHSCORE.IFF']),
  });
  const open = () => { const m = engine.state().menu; return m.items.filter((_, i) => m.active[i]); };
  await g.choose(/Kampioenschap/); await g.record('new-player', ['openChampionships'], open());
  await g.to(0); g.press(13); await g.menu(); await g.record('new-player', ['openCharacters'], open());
}];
parts['behave-options'] = ['full', async (g) => {
  await g.start(1); await g.choose(/Opties/);
  await g.choose(/^Moeil/); await g.record('options', ['difficulty'], engine.state().menu.items); g.press(27); await g.menu();
  await g.choose(/^Effect/);
  const steps = {}, names = engine.state().menu.items;
  for (let i = 0; i < names.length; i++) {
    await g.to(i); g.press(13); await g.menu(); engine.gr_save();
    const text = new TextDecoder().decode(engine.saves()['GRACHTENRACER.CFG']);
    steps[names[i]] = Math.round(Number(text.match(/AUST \{\s*([^}]*)/)[1].trim().split(' ')[3]) * 1000) / 1000;
    if (i < names.length - 1) await g.choose(/^Effect/);
  }
  await g.record('options', ['volumeSteps'], steps);
  await g.choose(/^Speler/);
  const players = engine.state().menu.items;
  await g.record('options', ['maximumPlayers'], players.length);
  await g.record('options', ['maximumNameLength'], Math.max(...players.map((n) => n.length)));
  await g.record('options', ['newPlayerRowHiddenWhenFull'], !players.some((n) => /Nieuwe/.test(n)));
  await g.to(0); g.press(38); await g.run(800); await g.record('options', ['menusWrapAround'], engine.state().menu.index === players.length - 1);
  g.press(27); await g.menu(); g.press(27); await g.menu();
  const from = engine.state().tick;
  await g.until((s) => s.screen !== 1, 140000);
  const began = engine.state().tick;
  await g.record('options', ['demoAfterSeconds'], Math.round((began - from) / 10000) * 10);
  // Then the next demo, on another track, with other boats, or the same again from its loading on.
  const key = (s) => s.track + s.race.boats.map((b) => b.name);
  await g.until((s) => s.race?.state === 2, 40000);
  const demo = key(engine.state());
  await g.until((s) => !s.race || (s.race.boats.length && (key(s) !== demo || s.race.state !== 2)), 330000);
  await g.record('options', ['demoLastsSeconds'], Math.round((engine.state().tick - began) / 10000) * 10);
}];
parts['behave-scores'] = ['full', async (g) => {
  await g.start(1); await g.choose(/Highscores/, 0); await g.until((s) => s.screen === 19, 20000);
  // The pages: watch when the title of the text box changes, until the first title is back.
  const canvas = document.getElementById('canvas'), c = new OffscreenCanvas(300, 16).getContext('2d', { willReadFrequently: true });
  const pages = [], length = [];
  const distance = (a, b) => { let n = 0; for (let i = 0; i < a.length; i++) n += a[i] !== b[i]; return n; };
  let last = null, since = 0;
  for (let t = 0; t < 260000; t += 100) {
    await g.run(100);
    c.drawImage(canvas, 170, 95, 300, 16, 0, 0, 300, 16);
    const d = c.getImageData(0, 0, 300, 16).data, bits = [];
    for (let i = 0; i < d.length; i += 4) bits.push(d[i] > 130 && d[i + 1] > 150 ? 1 : 0);
    if (last && distance(bits, last) > 120) { length.push(t - since); since = t; }
    if (t - since === 2500) {
      pages.push(bits);
      if (pages.length > 2 && distance(bits, pages[1]) < 60) break; // the first page may have started before
    }
    last = bits;
  }
  const middle = length.sort((x, y) => x - y)[Math.floor(length.length / 2)];
  await g.record('options', ['highScorePageSeconds'], Math.round(middle / 1000));
  await g.record('options', ['highScoreTracks'], (pages.length - 2) / 2);
}];
// A new time goes into lists that are full; then count what the port wrote.
parts['behave-rows'] = ['slow', async (g) => {
  const read = () => new TextDecoder('windows-1252').decode(engine.saves()['HIGHSCORE.IFF']);
  const lists = (text) => text.split('FORM TRHI').slice(1).map((t) => ({ track: t.match(/NAME \{\s*"([^"]*)"/)[1],
    rows: t.split(/FORM (?:LABE|TOBE)/).slice(1).map((l) => (l.match(/BTIM/g) || []).length), text: t }));
  const before = lists(read()).find((t) => t.track === 'Amstel').text;
  await g.start(1);
  engine.gr_race(0, 9, 9, 0); await g.until((s) => s.race?.state === 2, 40000);
  engine.gr_test(0, 1); g.sail(true);
  await g.until((s) => s.race.state === 7, 500000); g.sail(false); await g.run(500);
  const after = lists(read()), amstel = after.find((t) => t.track === 'Amstel');
  if (amstel.text === before) throw new Error('the new time is not in the file');
  await g.record('options', ['highScoreRows'], Math.max(...amstel.rows));
}];
parts['behave-sounds'] = ['help', async (g) => {
  const played = g.listen();
  const names = (from) => played.slice(from).map((p) => p.name);
  const has = (from, name) => names(from).find((n) => n.toUpperCase().endsWith(name.toUpperCase())) ? name : null;
  const music = () => g.loops().some((n) => /MENUMUSICLOOP/i.test(n));
  await g.start(1);
  const inMenus = music();
  let at = played.length; g.press(40); await g.run(800);
  await g.record('sounds', ['menuTurnToAnotherItem'], has(at, 'Media/Menu/Main/MainSel.wav'));
  const silent = {};
  await g.choose(/Credits/, 3000); const credits = music();
  g.hold([17, 18, 76, 66]); await g.run(300); g.hold([]); await g.until((s) => s.screen === 18, 20000); await g.run(3000); silent['moving credits'] = !music();
  g.press(27); await g.menu(); await g.choose(/Highscores/, 0); await g.until((s) => s.screen === 19, 20000); await g.run(2000); silent['high scores'] = !music();
  g.press(27); await g.menu(); await g.to(0);
  engine.gr_race(16, 0, 12, 1); await g.until((s) => s.race?.state === 2, 30000); silent.sightseeing = !music();
  engine.gr_open(21); await g.run(1500); silent.films = engine.gr_mode() === 1 ? !music() : null;
  engine.gr_open(1); await g.menu();
  at = played.length; engine.gr_race(0, 0, 4, 0); await g.until((s) => s.race?.state === 6, 30000);
  await g.record('sounds', ['panelRises'], has(at, 'Media/Menu/PanelUp.wav'));
  await g.run(1500); await g.record('sounds', ['countdown'], has(at, 'Media/Countdown.wav'));
  await g.until((s) => s.race.state === 2, 9000); await g.run(100); await g.record('sounds', ['start'], has(at, 'Media/Go!.wav')); silent.races = !music();
  engine.gr_test(0, 1); engine.gr_test(2, 45); g.sail(true); at = played.length;
  let type = 0;
  while (engine.state().race.state === 2) {
    engine.gr_test(1, type); type = (type + 1) % 5;
    // Not after the finish: the same key closes the results.
    for (let i = 0; i < 2; i++) { await g.run(1500); if (engine.state().race.state === 2) { g.key(17, 1); await g.run(150); g.key(17, 0); } }
    if (engine.state().race.state === 2) await g.run(1500);
  }
  g.sail(false); await g.until((s) => s.race.state === 7, 20000); await g.run(1500);
  const P = 'Media/Powerups/';
  await g.record('sounds', ['waypoint'], has(at, 'Media/Waypoint.wav')); await g.record('sounds', ['lapAndFinish'], has(at, 'Media/Lap.wav'));
  await g.record('sounds', ['bonusPickedUp'], has(at, P + 'PickUpUp.wav')); await g.record('sounds', ['turbo'], has(at, 'Media/Boats/Turboloop.wav'));
  await g.record('sounds', ['torpedo'], ['GoTorpedoBoat.wav', 'TorpedoLoop.wav', 'HitTorpedoBoat.wav'].map((n) => has(at, n)));
  await g.record('sounds', ['missile'], { fire: has(at, 'GoHMissileBoat.wav'), right: ['HomingMisLoop.wav', 'HitTorpedoBoat.wav'].map((n) => has(at, n)), left: ['TorpedoLoop.wav', 'HitHMissileBoat.wav'].map((n) => has(at, n)) });
  await g.record('sounds', ['mine'], ['GoMineBoat.wav', 'MineExplo.wav'].map((n) => has(at, n))); await g.record('sounds', ['spring'], has(at, 'Jump.wav'));
  const any = (list, name) => (list.every((n) => has(0, n)) ? name : `${name}: missing ${list.filter((n) => !has(0, n))}`);
  await g.record('sounds', ['boats'], [any(['Motorloop.wav'], 'Motorloop.wav per boat'), has(at, 'Splash.wav'), has(at, 'SplashBig.wav'), has(at, 'Scrape.wav'),
    names(at).some((n) => /[\\/]Collision\d/i.test(n)) ? 'Collision0-2.wav' : null, names(at).some((n) => /SmallCollision\d/i.test(n)) ? 'SmallCollision0-1.wav' : null]);
  at = played.length; g.press(13); await g.until((s) => s.race.state === 9, 5000); await g.run(1000); g.press(13); await g.run(1500);
  await g.record('sounds', ['panelLowers'], has(at, 'Media/Menu/PanelDown.wav'));
  engine.gr_award(0); await g.until((s) => s.screen === 5, 30000); await g.run(2500);
  const podium = music();
  engine.gr_open(1); await g.menu();
  const from = engine.state().tick; await g.until((s) => s.screen !== 1, 140000); await g.run(3000); silent.demo = !music();
  const order = ['films', 'races', 'sightseeing', 'moving credits', 'high scores', 'demo'];
  await g.record('sounds', ['menuMusic'], { file: has(0, 'Media/Menu/MenuMusicLoop.wav'), loops: inMenus, screens: inMenus && credits && podium ? 'all menus, still credits and podium' : JSON.stringify({ inMenus, credits, podium }),
    silentIn: order.every((n) => silent[n]) ? order.join(', ') : JSON.stringify(silent) });
}];

// The rules of a championship. Only the laps, the others' speed and earlier points are set.
const rules = (text) => `async (g) => {
  const won = () => new TextDecoder('windows-1252').decode(engine.saves()['PROFILE.IFF']).match(/CHAM \\{\\s*"([^"]*)"/)[1];
  const mine = () => engine.state().race.boats.find((b) => b.player).points;
  // To the podium of Amsterdam or the finale from its last race, with these points before it.
  const last = async (track, me, other, speed) => {
    engine.gr_race(track, 0, 4, 0); await g.until((s) => s.race?.state === 2, 40000);
    engine.gr_test(0, 1); engine.gr_test(2, speed); engine.gr_test(3, me); engine.gr_test(4, other); g.sail(true);
    await g.until((s) => s.race.state === 7, 500000); g.sail(false); await g.run(1500); g.press(13); await g.until((s) => s.race.state === 9, 5000); await g.run(1000);
  };
  const podium = async () => { g.press(13); await g.until((s) => s.screen === 5, 40000); await g.run(3000); g.press(13); await g.until((s) => s.screen !== 5, 40000); await g.run(500); };
  await g.start(1);
  ${text}
}`;
parts['behave-four-wins'] = ['new', rules(`
  engine.gr_race(0, 0, 4, 0);
  for (let i = 0; i < 4; i++) {
    await g.until((s) => s.race?.state === 2, 60000);
    if (!i) { await g.record('championship', ['laps'], JSON.parse(engine.module.UTF8ToString(engine.gr_route(9))).of); await g.record('championship', ['boats'], engine.state().race.boats.length); }
    engine.gr_test(0, 1); engine.gr_test(2, 25); g.sail(true); await g.until((s) => s.race.state === 7, 500000); g.sail(false); await g.run(1500);
    const before = mine(); g.press(13); await g.until((s) => s.race.state === 9, 5000); await g.run(1000);
    if (!i) {
      await g.record('championship', ['pointsAddedWhen'], before === 0 && mine() > 0 ? 'Enter in the finish table' : 'at another moment');
      await g.record('championship', ['points'], engine.state().race.boats.map((b) => b.points).sort((a, b) => b - a));
    }
    if (i < 3) g.press(13);
    if (i < 3) await g.until((s) => s.race?.state === 6, 60000);
  }
  const player = mine(); await podium();
  await g.record('championship', ['amsterdamFourWins'], { player, championshipSaved: won() });
`)];
parts['behave-lost'] = ['new', rules(`
  await last(3, 0, 50, 40); await podium();
  await g.record('championship', ['amsterdamLost'], { championshipSaved: won() });
  await g.record('championship', ['retryAfterLoss'], engine.state().screen !== 1);
  engine.gr_race(1, 0, 4, 0); await g.until((s) => s.race?.state === 2, 40000); engine.gr_test(3, 5); await g.run(500);
  g.press(27); await g.run(700); g.press(38); await g.run(400); g.press(13); await g.until((s) => s.screen !== 4, 20000); const to = engine.state().screen; await g.menu();
  await g.choose(/Kampioenschap/); g.press(13); await g.menu(); g.press(13); await g.until((s) => s.race?.state === 2, 40000);
  await g.record('championship', ['escapeDuringRace'], to === 1 && mine() === 0 ? 'back to the main menu, points are lost' : to + ' ' + mine());
`)];
parts['behave-tie'] = ['new', rules(`
  await last(3, 0, 0, 25);
  engine.gr_test(3, 9); engine.gr_test(4, 9); await podium();
  await g.record('championship', ['tieForFirstPlaceCounts'], won() === 'Amsterdam');
  const saved = won();
  await g.record('championship', ['savedWhen'], saved ? 'Enter on the podium, written at once' : 'not');
`)];
parts['behave-earlier'] = ['won3', rules(`
  await last(3, 15, 0, 25); await podium(); const after = engine.state();
  await g.record('championship', ['winningAnEarlierChampionshipAgain'], won() === 'Venetië' ? 'keeps the furthest one' : 'now ' + won());
  await last(15, 15, 0, 25); g.press(13); await g.until((s) => s.screen === 5, 40000); await g.run(3000); g.press(13); await g.until((s) => s.screen !== 5, 40000);
  await g.record('championship', ['filmAfter'], after.screen !== 22 && engine.state().screen === 22 && won() === 'Venetië Finale' ? 'Venetië Finale only, after the podium' : after.screen + ' ' + engine.state().screen);
`)];
parts['behave-unused'] = ['complete', async (g) => {
  const read = new Set(), old = files.readFile.bind(files);
  files.readFile = (name) => { read.add(name.toUpperCase()); return old(name); };
  await g.start(1);
  const opened = [];
  for (const [i, [, , screen]] of engine.tracks().entries()) { engine.gr_race(i, i % 10, screen, 1); await g.until((s) => s.race?.state === 2, 40000); opened.push(i); await g.run(3000); }
  for (const screen of [1, 2, 3, 6, 7, 13, 23, 24, 26, 27, 28, 29, 17, 18]) { engine.gr_open(screen); await g.run(1500); }
  engine.gr_award(0); await g.run(4000);
  if (read.size < 300) throw new Error(`only ${read.size} files were read`);
  const original = await (await fetch('/docs/evidence/original/behavior/unused-files.json')).json();
  const unused = (names) => names.filter((n) => ![...read].some((r) => r.replaceAll('\\', '/').endsWith(n.toUpperCase())));
  await g.record('unused-files', [], { models: unused(original.models), sounds: unused(original.sounds) });
}];

// Thames Racer in Dutch, against the same data in the original Dutch program (docs/thamesracer.md).
const thames = '&edition=thamesracer&lang=nl';
parts['thames-menus'] = ['complete', async (g) => {
  await g.start(1); await g.shot('thames-main-menu');
  await g.choose(/Kampioenschap/);
  for (let i = 0; i < 6; i++) { await g.to(i); await g.shot(`thames-championship-menu-${i}`); }
  g.press(27); await g.menu();
  await g.choose(/Sightseeing/);
  for (let i = 0; i < 4; i++) { await g.to(i); await g.shot(`thames-sightseeing-menu-${i}`); }
}, thames];
for (const half of [0, 3]) parts[`thames-tracks-${half}`] = ['complete', `async (g) => {
  await g.start(1); await g.choose(/Quick/);
  for (let c = ${half}; c < ${half} + 3; c++) {
    await g.to(c); g.press(13); await g.menu();
    for (let t = 0; t < (c === 2 || c === 3 ? 3 : 4); t++) { await g.to(t); await g.shot('thames-track-menu-' + c + '-' + t); }
    g.press(27); await g.menu();
  }
}`, thames];
for (const [c, first] of [[2, 8], [3, 11]]) parts[`thames-races-${c}`] = ['complete', `async (g) => {
  await g.start(1);
  for (let t = 0; t < 3; t++) {
    if (t === 0) await g.loading('thames-loading-${c}-0', () => engine.gr_race(${first}, 0, 9, 0)); else engine.gr_race(${first} + t, 0, 9, 0);
    await g.until((s) => s.race?.state === 6, 40000); await g.run(1060); await g.shot('thames-race-countdown-${c}-' + t);
    await g.until((s) => s.race.state === 2, 9000); await g.run(700); await g.shot('thames-race-start-${c}-' + t);
    g.press(80); await g.run(700); await g.shot('thames-race-pause-${c}-' + t); g.press(80); await g.run(300);
    engine.gr_open(1); await g.menu();
  }
}`, thames];

const list = JSON.parse(readFileSync(`${root}docs/screens.json`));
const wanted = process.argv.slice(2);
if (wanted[0] === 'fill') {
  const missing = describe(list, (id) => existsSync(`${out}${id}.png`));
  writeFileSync(`${root}docs/screens.json`, JSON.stringify(list, null, 2) + '\n');
  for (const id of missing) console.log('missing', id);
  process.exit(missing.length ? 1 : 0);
}
// The players' files, as the original writes them.
const seen = '--seen';
const presets = { first: ['new'], new: ['new', seen], help: ['new', seen], stick: ['new', seen, '--joystick'], easy: ['new', seen, '--difficulty', '0'], fixed: ['new', seen, '--no-rotate'],
  complete: ['complete', seen], full: ['full', seen], slow: ['full', seen],
  won0: ['new', seen], won1: ['complete', seen, '--won', '1'], won2: ['complete', seen, '--won', '2'], won3: ['complete', seen, '--won', '3'], won4: ['complete', seen, '--won', '4'] };
const change = (file, from, to) => writeFileSync(file, readFileSync(file, 'latin1').replace(from, to), 'latin1');
for (const [name, [preset, ...args]] of Object.entries(presets)) {
  const folder = `${root}work/saves/${name}`;
  if (existsSync(folder)) continue;
  const made = spawnSync('python3', ['-I', `${root}tools/make-save.py`, preset, folder, ...args], { encoding: 'utf8' });
  if (made.status) throw new Error(made.stderr);
  if (name === 'help') change(`${folder}/profile.iff`, /\s*"PickUp"/, ''); // this help still has to come
  if (name === 'slow') change(`${folder}/highscore.iff`, /(BTIM \{\s*"[^"]*"\s*)([\d.]+)/g, (_, a, n) => a + Number((n * 10).toFixed(3))); // easy to beat
}
const server = await serve(root);
const browser = await launch();
let failed = 0, count = 0;
const values = {};
const queue = (wanted.length ? wanted : [...Object.keys(parts), 'settings']);
// The original's windows for its settings are the cogwheel's panel in the port.
const windows = { window: [525, 223, 0], 'from-options-menu': [640, 480, 0], video: [294, 298, 0], 'video-drivers': [294, 298, 0], sound: [294, 303, 1], 'sound-drivers': [294, 303, 1], detail: [342, 228, 'enhanced'], trouble: [509, 179, 2] };
if (queue.includes('settings')) {
  queue.splice(queue.indexOf('settings'), 1);
  const site = await serve(`${root}${process.env.DIST || 'dist/web'}`);
  for (const [name, [width, height, at]] of Object.entries(windows)) {
    const page = await openGame(browser, site.url, '?edition=grachtenracer&screen=1', { viewport: { width, height } });
    await page.waitForTimeout(1500);
    await page.evaluate((at) => {
      if (at === 'enhanced') grachten.settings.set('enhanced', true);
      grachten.openPanel();
      const part = at === 'enhanced' ? document.querySelector('#enhanced') : document.querySelectorAll('#settings section')[at];
      if (at) part.scrollIntoView();
    }, at);
    await page.waitForTimeout(300);
    await page.screenshot({ path: `${out}settings-${name}.png` }); count++;
    await page.context().close();
  }
  site.close();
  console.log('ok   settings');
}
await Promise.all(Array.from({ length: Number(process.env.JOBS || 4) }, async () => {
  while (queue.length) {
    const name = queue.shift();
    const start = Date.now();
    const [saves, run, query = ''] = parts[name];
    try {
      const page = await openDev(browser, server.url, `?w=640&h=480&screen=1&saves=/work/saves/${saves}${query}`);
      await page.exposeFunction('save', (id, bytes) => {
        if (!list.screens.some((s) => s.id === id)) throw new Error(`no ${id} in docs/screens.json`);
        writeFileSync(`${out}${id}.png`, Buffer.from(bytes)); count++;
      });
      await page.exposeFunction('record', (file, path, value) => {
        values[file] ??= {};
        if (path.length) values[file][path[0]] = value; else Object.assign(values[file], value);
      });
      await page.evaluate((all) => { window.references = all.list; window.frameTime = all.time; }, { time: Number(process.env.FRAME || 1000 / 60), list: Object.fromEntries(list.screens.map((s) => [s.id, s.reference])) });
      await page.evaluate(`(${helpers})()`);
      await page.evaluate(`(${run})(window.g)`);
      page.problems = page.problems.filter((p) => !/404/.test(p)); // saves that a preset does not have
      if (page.problems.length) throw new Error(page.problems.join('\n'));
      console.log('ok  ', name, Math.round((Date.now() - start) / 1000), 's');
    } catch (e) { failed++; console.log('FAIL', name, String(e.stack || e).split('\n').slice(0, 4).join('\n     ')); }
  }
}));
console.log(`${count} pictures`);
mkdirSync(`${out}behavior`, { recursive: true });
for (const [name, value] of Object.entries(values)) {
  const path = `${out}behavior/${name}.json`;
  const old = existsSync(path) ? JSON.parse(readFileSync(path)) : {};
  writeFileSync(path, JSON.stringify({ ...old, ...value }, null, 1) + '\n');
}
await browser.close(); server.close();
process.exitCode = failed ? 1 : 0;
