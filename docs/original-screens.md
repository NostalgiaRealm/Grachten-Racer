# The original's screens

Dutch *Grachten Racer* 1.0 in Wine 11.23, virtual 640×480 display, the default DirectX 7 setting, 26 December 2026. Sound went to a private audio server.
Pictures: [evidence/original/](evidence/original/). List for the check: [screens.json](screens.json). Fill in `port` everywhere and run `node tools/screens.mjs check docs/screens.json`.

**Not checked on Windows 98.** Nothing in Wine looked clearly wrong, so all pictures are Wine pictures. Doubtful points are listed under "Open".

## How the pictures were made

- Saves come from `tools/make-save.py`. Its `new` output is byte for byte what the game writes for a new player.
- Menus and questions: real key presses only.
- Races: a small autopilot pressed the real arrow keys. To save time these values were changed in the running original's memory:
  - laps 3 → 1 or 2 (so `Rnd: 1/1` and `1/2` in some pictures);
  - top speed of the opponents × 0.45, except in the lost race;
  - the current track, to skip to the last race of the lost Amsterdam and of Venetië Finale (hence totals of 5 points there). The four wins in Amsterdam were all sailed;
  - a floating bonus was moved to the boat and its kind set. Picking up and using it ran the original code;
  - `g_joystick->m_available` = 0 for the menu without a joystick.
- The demo came by itself after two minutes.
- The level editor was opened by changing the first screen number (0x509fa4) in a copy of the program.
- The settings windows were photographed at 800×600 without a window manager, so without title bars.
- The installer was started by `Check.exe` and cancelled on its last page. Nothing was installed.
- "Loading" pictures: the program was frozen at 45% of the bar.

## Keys

| where | keys |
|---|---|
| menus | arrows, Enter or Space, Escape back, F1 help. All menus wrap around. |
| race | arrows; Ctrl or Space use; Enter or Z throw away; 1-4 camera; Shift or 5 look back; P, Tab or Pause; Escape stop; F1 help; F11 debug text |
| still credits | Ctrl+Alt+L+B: moving credits. There Ctrl+Alt+L+I: hidden tracks |

## Screens

| screens | pictures | reached by |
|---|---|---|
| films | `intro-film/`, `winner-film/` | start; Enter on the podium of Venetië Finale |
| main menu, exit question | `main-menu-*`, `exit-question*`, `help-main-menu` | start |
| championship and characters | `championship-menu-*`, `character-menu-*` | `-new`: new player, `-complete`: everything won, `-after-first-win`: after a real win and restart |
| quick race | `quick-race-*`, `track-menu-*` (16 tracks) | Quick race |
| sightseeing | `sightseeing-*` | Sightseeing |
| hidden tracks | `hidden-*`, `loading-hidden-track`, `credits-moving/` | keys above |
| options | `options-menu-*`, `difficulty-*`, `controls-*`, `music-volume-*`, `effects-volume-*`, `profile-menu-*`, `new-profile-*` | Opties |
| settings windows | `settings-*` | Opties, Geavanceerde instellingen, or start with `/c` |
| high scores | `high-scores-*` | Highscores |
| loading, countdown | `loading-*`, `race-shutter-*`, `race-countdown-*`, `race-start-*` | start a race |
| race | `race-pickup-*`, `race-use-*`, `race-camera-*`, `race-look-back*`, `race-new-lap-text`, `race-lap-note`, `race-map-not-rotating`, `race-debug-text` | see `how` in screens.json |
| pause, question, help | `race-pause*`, `race-stop-question-*`, `sightseeing-pause`, `help-*` | P, Escape, F1 |
| results | `race-finish-table-*`, `championship-standings-*`, `award-lost/`, `award-won/`, `award-won-final/` | finish |
| demo | `demo/` | 120 s without a key in the main menu |
| installer, no disc | `installer-*`, `cd-missing-message` | Check.exe starts Setup.EXE; start without the disc |
| level editor | `level-editor*` | not reachable, see [hidden-content.md](hidden-content.md) |

Race recordings, one picture every 0.9 s or so, not in `screens.json`: `recording-amstel/`, `recording-san-marco/`, `recording-press-to-detonate/`, `recording-through-your-thick-skull/`, `recording-quick-race-map-fixed/`, `recording-sightseeing-amsterdam/`, `recording-sightseeing-venetie/`.

`work/screens-original/shots.json` holds the screen number, state, game time and frame time of each picture.

## What a port must copy

- **Loading panel**: metal panel slides away in about 0.7 s (`m_slideTime`), with its own sound up and down. The boat on the bar follows the loading.
- **Countdown**: track name for 3.5 s; after one second 3, 2, 1, a second each, then the "go" sound without text. Each number slides in from the right (0.2 s), stands in the middle and leaves from 0.6 s. The clock and map appear at "go".
- **Clock box**: `Pos` 3 s, `Rnd` 1 s, in turn. After a lap the lap time stands still and blinks: white for a record, red otherwise.
- **Arrow**: green when the direction is right, through brown to red as the angle grows. There is no text for sailing the wrong way.
- **Place name** under the map changes with the canal. Short Fuse has none.
- **Pause** also works during the countdown and shows the whole map.
- **Finish table**: the race goes on behind it, with a new camera. Enter adds the points and shows the standings.
- **Podium**: the camera moves from the boats to the stand in about 4 s. The text appears after a second.
- **Questions**: "Afsluiten?" starts on Ja, "Race beëindigen?" on Nee.
- **Menus** remember their last row by name. The character menu is shared by all modes. Difficulty opens on the remembered row, not on the current setting.
- **Welcome help** appears once per player.
- **Names** stop at 15 characters. With 16 players "Nieuwe speler" disappears.
- **High scores**: first page after 1 s, then one every 5 s.
- **Saving**: when an option is chosen and when the program closes. Not after a race, so a crash loses a won championship.
- **Stopping a quick race** goes to the main menu; finishing one goes to the track menu.
- **Advanced settings** from the options restart the display and end in the main menu.
- **Pause** does not silence the race: the recording keeps its level.
- **After a loss** there is no retry: back to the main menu.
- **First player's name**: `FullName` in the registry (`Software\Davilex\Shared\Registration`), otherwise SpeedyHenk. The port asks for it.
- No artificial frame limit: 1 to 17 ms a frame.

Values are in [evidence/original/behavior/](evidence/original/behavior/); the raw saves of a new player, a lost and a won Amsterdam and a won finale are in the folders there.

## Sound

Without `a3d.dll` and `a3dapi.dll` the original is silent in Wine. The installer puts them in the Windows folder, but `work/installed` lacks them. Copies unpacked from `Setup.EXE` (CRC checked) are in `work/screens-original/a3d/`; next to the program they make the sound work. All pictures were made without them.

`behavior/sound-menu-race.flac` holds menus and a race, `sound-menu-race.json` the times. Found by comparing with the game's files: menu music, turn, panel up and down, countdown, go, waypoint, pick-up, torpedo, missile and spring. Weak matches or not found: turbo, mine. No lap was finished in it. The CD music (tracks 2-4) is not on the local disc copy and was never heard.

## Errors in the original

Seen:

1. Hundredths are wrong: the code uses `fmod(time, 0.99)` instead of 1 (0x464e20, and the race clock at ingameinfocontrol.cpp:1120). 272.65 s is shown as 4:32:40.
2. The finish table gives boats that are still sailing the time at that moment, so all losers show the same time.
3. The hidden track menu says "Kies een stad" and shows the Sightseeing help.
4. On the podium the name "Bella di Veloce" runs into its points.
5. The demo camera can pass through houses.
6. Opening the high scores writes empty entries for the viewed tracks to `HIGHSCORE.IFF`.
7. If 640×480 is not available, the program crashes (page fault at 0x48F944) instead of giving its message. Seen on an 800×600 virtual display.
8. A name is spelled Wermerbol in the moving credits and Wermenbol in the still picture.

From the code only:

9. `AddLapTime` sorts by memory address, so new lap times can stand in the wrong order until a restart.
10. `IsLapRecord` calls every lap a record while there are fewer than ten times, and compares whole seconds.
11. Starting the program twice misuses a semaphore as a window handle.

## Open

- Windows 98 comparison, especially water, transparency and the black top of the red Venice sky behind the credits and high scores.
- Real joystick play: only the menus were seen.
- The other tracks: only the four of Amsterdam, San Marco and the two hidden ones were sailed. Wallen was seen in the demo.
- The end of the installation and the uninstaller.
- Race pictures cannot match a port pixel by pixel. Compare those by eye.
