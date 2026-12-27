# What the port does differently on purpose

Everything else should be as in the original. Differences in single screens: `difference` in [screens.json](screens.json). Faults of the original that were corrected: [functional-parity.md](functional-parity.md).

## Picture

- The picture fills the window. Races use the whole width; menus and films keep their 4:3 in the middle.
- Portrait: the full original width, the boat a little below the middle, sky above; instruments and map in the free space.
- No fixed 640×480: resolution, render scale (0.25× to 5×) and MSAA (off, 2×, 4×, 8×) in the cogwheel. DirectX 7 drew half a pixel to the lower right; the port doesn't, except when pictures are compared.
- As many pictures a second as the screen shows. The boats' physics keep their steps of 20 ms; the port draws the boats between two of them.
- Textures are always at their highest detail.
- **Enhanced picture** (off by default): longer view, less fog, smooth edges, sharp textures and finer water. It changes the picture only.
- The settings windows of Windows (video card, DirectX version, joystick) are replaced by the cogwheel's panel. What they set and a browser can't: see `replaced` in screens.json.

## Controls

- Touch: a steering wheel, buttons for the pick-ups, looking back, camera, pause, help and back. A tap chooses in menus. Names have letters on the screen.
- A controller works at once, in every menu too. The original asks for a joystick in its options and can use it only for steering. No vibration: the original's code for it is never called.
- E, Square or a tap skips a film; the button for it can be switched off. F9 or three fingers hide everything the port adds.

## Saving

- Saves are in the browser (or the program's folder), a set for each edition, in the original's file formats.
- A won championship is written at once. The original writes it when the program closes, so a crash loses it, and a page has no such moment.

- A new player gives a name after the film, on the game's own screen for it, and can't go on without one. The original took the name from its installer; the port has none, and until 1.0.2 used the original's stand-in, SpeedyHenk (Foppe in the Kameleon game). Players saved by those versions stay as they are.

## Sound

- The music of the races is MP3 instead of CD audio, taken from the disc of Thames Racer ([why](thamesracer.md#music)). It pauses with the port's own pause. The Kameleon game has no such music.

## Choosing and leaving

- The first screen asks for the version. The Kameleon game and Thames Racer are separate Windows games; here they are versions, with their own rules and saves. Thames Racer's language is chosen there too, instead of in the installer.
- *Einde* goes back to that screen on the web and closes the window in the desktop program.
- The game pauses when the page is hidden. The original stops drawing but lets the clock go on.

## Left out

- The installer, the message about a missing disc, and the level editor, which no code of the shipped game opens and whose files are missing ([hidden-content.md](hidden-content.md)).

## Added

- Behind *Developer tools and unreleased content* in the panel, off by default: the makers' debug text, any track, the winner film and the ceremony. Nothing done there is saved.
