// What differs between the original's pictures and the port's, for docs/screens.json, written after
// looking at each pair side by side (node tools/screens.mjs check docs/screens.json --out work/compare).
// A screen without a line here has to be the same.
const TURNS = 'The model turns all the time and was photographed at a slightly other angle. The place, the text and the panel are the same.';
const SAILS = 'The picture moves: another moment of another race, with another place on the canal, other boats near and other times. The parts of the display, their places, colours and fonts are the same.';
const DEMO = 'The camera and the boats of the demonstration are chosen at random, so another track and moment are behind the same text.';
const PODIUM = 'Another moment of the camera’s way to the podium, and other racers and points, as another race went before. ';
const PANEL = 'Deliberate: the window of Windows for this is the port’s settings panel (the cogwheel), which also works with touch and a controller. ';

const DIFFERENT = [
  [/^settings-(window|from-options-menu)$/, `${PANEL}“Geavanceerde instellingen” opens the panel at once, without a page with four buttons.`],
  [/^settings-video/, `${PANEL}A driver, colour depth and a window do not exist in a browser. Resolution, scale, MSAA and full screen are there.`],
  [/^settings-sound/, `${PANEL}A sound driver and the number of voices have no use here. Music and effects have their volumes in the game’s own options.`],
  [/^settings-detail$/, `${PANEL}The port always has the original’s highest detail. The choices under “Verbeterd beeld” go beyond it.`],
  [/^settings-trouble$/, `${PANEL}The four switches are for faults of old video cards and drivers, which the port does not use.`],
  [/^award-/, `${PODIUM}Deliberate: the names have more room, as the original draws a long name through the points.`],
  [/^help-award$/, PODIUM],
  [/^help-hidden-track-menu$/, 'Another track was selected behind the text. Deliberate: the text is that of the track menu. The original shows the text about cities here, a mistake in its choice of texts.'],
  [/^hidden-track-menu/, 'The model turns. Deliberate: the title is “Kies een etappe”. The original says “Kies een stad” above two tracks.'],
  [/^(hidden-race-countdown|race-countdown|race-start|race-pause|sightseeing-|hidden-race)(?!.*menu)/, 'The boats rock and the clouds and water move, so the moment is a little different. The layout, text and artwork are the same.'],
  [/^(demo|credits-moving|high-scores)/, DEMO],
  [/^race-finish-table|^championship-standings/, 'Another race, so other names, times, points and another place behind the same table.'],
  [/^race-shutter|^race-/, SAILS],
  [/^help-(championship-race|quick-race|sightseeing)$/, 'The same text over another moment of a race.'],
  [/^loading-/, 'The boat on the bar stands where the loading was at that moment.'],
  [/^intro-film|^winner-film/, 'The neighbouring picture of the same film.'],
  [/^help-/, 'The same text over the model, which turns, or over that of another row.'],
  [/^exit-question|-menu|^credits-still/, TURNS],
];

const PORT_WINDOWS = 'source/ui/settings-panel.js';
const OUTSIDE = [
  [/^installer-/, 'The installer. The port has nothing to install in a browser, and its desktop packages have their own.'],
  [/^cd-missing-message/, 'The question for the CD. The port needs no CD.'],
  [/^level-editor-/, 'A tool that no player can reach. It needs the file dialogs of Windows and files that are not on the disc (docs/hidden-content.md).'],
];

/** Fills in the port's side of the list. Gives the names of the pictures that are not there. */
export function describe(list, hasPicture) {
  list.port = 'The port’s own engine at 640 by 480 in Chromium, with the saves of tools/make-save.py, photographed by tools/capture-screens.mjs. Pictures are drawn half a pixel to the right and down, as DirectX 7 did, only for this comparison.';
  list.outside ??= [];
  const missing = [];
  list.screens = list.screens.filter((one) => {
    const [, why] = OUTSIDE.find(([name]) => name.test(one.id)) || [];
    if (!why) return true;
    const { id, source, how, reference } = one;
    list.outside.push({ id, source, how, reference, why });
    return false;
  });
  for (const name of Object.keys(list.cases)) {
    if (Array.isArray(list.cases[name])) list.cases[name] = list.cases[name].filter((id) => !list.outside.some((o) => o.id === id));
  }
  for (const one of list.screens) {
    if (!hasPicture(one.id)) { missing.push(one.id); continue; }
    one.port = `evidence/port/${one.id}.png`;
    const [, text] = DIFFERENT.find(([name]) => name.test(one.id)) || [];
    if (text) one.difference = text.trim(); else delete one.difference;
    if (one.id === 'credits-still') one.how = one.how.replace(/Any of Enter, Space or Escape[^.]*\.?/, 'Only Escape leaves it.');
  }
  for (const one of list.behavior) one.port = `evidence/port/behavior/${one.id}.json`;
  const behavior = Object.fromEntries(list.behavior.map((b) => [b.id, b]));
  behavior['new-player'].difference = 'Deliberate: the textures are at their highest detail, as the original chooses itself for a fast computer. The original’s test computer was measured as slower.';
  behavior.championship.difference = 'Deliberate: a won championship is written at once. The original writes it when the program closes, so a crash loses it, and a browser page has no such moment.';
  behavior.sounds.difference = 'The music of races is on the audio tracks of the CD, which the pictures’ build does not play. Every other sound is the same.';
  behavior['unused-files'].difference = 'The list of unused code is not something the port can measure. The files are the same.';
  list.replaced = [
    { original: 'CAdvancedDlg, MEVideoDialog, MEAudioDialog, CDetailDlg, CTroubleDlg', port: PORT_WINDOWS, screens: list.screens.filter((s) => s.id.startsWith('settings-')).map((s) => s.id) },
    { original: 'CMovieModule (DirectShow)', port: 'port/src/game/moviemodule.cpp, port/platform/movie.cpp', screens: list.screens.filter((s) => /-film-/.test(s.id)).map((s) => s.id) },
    { original: 'ME3DApi of DirectX 5, DirectX 7 and OpenGL', port: 'port/platform/mewebgl.cpp', screens: ['main-menu-championship', 'race-start-gouden-bocht'] },
  ];
  return missing;
}
