# De Schippers van de Kameleon as an edition

Code differences: [original-game-decompiled/kameleon/README.md](../original-game-decompiled/kameleon/README.md). Pictures and saves of the original in Wine: [evidence/kameleon/](evidence/kameleon/).

## Content (Media/GameInfo_dutch.iff)

| | Grachten Racer | Kameleon |
|---|---|---|
| Characters | 10 | 6, all available from the start |
| Championships | 4 | 3, each unlocked by winning the one before |
| Tracks | 16 | 9 |
| Sightseeing | 2 | 3 |
| Hidden tracks | 2 (Short Fuse) | none; the secret keys are gone too |
| Films in the game | intro, winner | none |
| Music | CD tracks 2-4, menu loop | menu loop only (9.1 s) |

| championship | track | folder | laps | way points | pick-ups |
|---|---|---|---|---|---|
| Lenten | Roun om | Track1 | 3 | 5 | 14 |
| | Snitser Mar | Track2 | 3 | 12 | 32 |
| | Om'e Polder | Track3 | 3 | 8 | 21 |
| Meeren | Opfeart | Track4 | 3 | 6 | 18 |
| | It Soal | Track5 | 3 | 4 | 29 |
| | De Trije Dobbe | Track6 | 3 | 8 | 19 |
| Marherne | Smelle Pypke | Track7 | 3 | 5 | 23 |
| | Sanrinner | Track8 | 3 | 7 | 4 |
| | Lytse Rúntsjes | Track9 | **6** | 3 | 4 |

Sightseeing: Lenten, Mariahoeve, Woudaap (0Sightseeing1-3). All tracks are in one level, `Media/Locations/Friesland`.

Characters (speed, acceleration, steering; 0 bad, 2 good): Sietse en Hielke 2 0 2, Esther 1 2 2, Nozem 1 2 2 0, Nozem 2 2 1 1, Gerben Zonderland 0 0 0, Kees Dijkstra 1 1 2.

## What the game does differently

- **Menus:** page at the top left, the chosen item in its own colour, still background. No demo after two minutes and no choice between keyboard and joystick.
- **Panel between screens:** shrinks to the middle instead of sliding off the top; no sound.
- **Credits:** only the moving ones, over a track. Escape leaves; Enter and Space do nothing.
- **Films:** the code still asks for `Media/Movies/NL/Intro.mpg` and a winner film, but the disc has neither and the film screen ends at once. After the last championship the game goes to the main menu. `Video/` on the disc (dick, goal, petje, trailer) belongs to the CD's own menu.
- **Players:** the first is "Foppe"; names have at most 8 letters (was 15). No CD check.
- **View distance:** 200, 300, 400 and 600, with one step more than before. Scenery detail 4 means none.
- **Water:** each track folder can have its own `water.bmp`.
- **Helicopter camera:** changes when a wall hides the boat.
- **Saves:** `PROFILE.IFF`, `HIGHSCORE.IFF` and `DeSchippersVanDeKameleon.cfg`, same formats.
- Boat physics, opponents, pick-ups and instruments use the same code and values in the program. The boats have their own settings files.

## Fixed tables

No table is indexed by character or track number: both are lists filled from the data file, and all counts except sightseeing (3) are lower than in the Dutch game. See [table-limits.md](table-limits.md).

| value above the Dutch range | where it goes | verdict |
|---|---|---|
| 12 way points (Dutch 4-8) | vector | fits |
| 12 start points on Track6, 6 boats | vector | fits |
| 6 laps on Track9 | plain number | fits |
| 3 sightseeing tracks | vector | fits |
| water: 13,479 nodes, link 9,208 at most | 91,750 nodes, 16 bits | fits |

Pick-up types are 0-5 and races have six boats, as in the Dutch game. No content is added by updates, so the memory comparison for added IDs was not run.

## Faults in the original data

- The character menu shows a farmer in overalls for Esther. The original does too: that is what its texture `ESTER.BMP` holds.
- "trekkken" in the text of Sietse en Hielke; text 10042 names "Powerboat Racer".
- `Media\Menu\Main\Champagne.iff` is asked for and does not exist. Harmless.

These are unchanged in the port.

## Port files

`port/editions/kameleon/update.py` makes the four files in that folder from `port/src/` and the decompiled source. Run it after changing one of those in `port/src/`; it stops if a text it replaces is gone.

- `game/grachtenapp.cpp`, `game/moviemodule.cpp`: the port's versions with the Kameleon changes. A missing film is not an error.
- `game/shuttercontrol.cpp`: black at the sides of a wide screen shrinks with the panel.
- `engine/mecontainercontrol.cpp`: corrects the wrong count in `AttachChildren`.

## Tested (26 December 2026)

Test scripts with a page of their own, not the port's page.

| check | result |
|---|---|
| Chromium: all 13 menu screens, credits, new player, saves written | pass |
| Chromium: 9 tracks and 3 sightseeing tracks loaded and run for about 1,250 pictures each, with a guard for the sound fault below | pass |
| Chromium, Firefox, WebKit at 1280 x 720: menu, character, start of a race, question, sightseeing, credits | pass |
| One whole quick race on Roun om by the autopilot, results, best laps shown after a relaunch | pass |
| Lenten championship by the autopilot, all 3 races, twice | runs to the ceremony; not won, so nothing unlocked (correct) |
| Unlocking and the end of the last championship | pass, but by opening the ceremony directly with equal points, **not by winning races** |
| Saves made by the original load | pass (menu and player name) |
| Side by side with the original: menus, characters, race, sightseeing, high scores, credits, panel | no differences seen |

Not tested: a won championship, the ceremony against the original, Android, desktop packages, touch, controller, sound by ear or recording.

## Open fault, shared with the Dutch edition

A sound that is still playing keeps a pointer to its boat after the race has deleted it (`ME3DAudioSource::Update`, `m_object`). In the port this can give a position that is not a number; `AudioParam.setTargetAtTime` then throws and the picture stops. Seen with `GoHMissileBoat.wav`, in about 1 in 10-25 race starts during fast tests. The original has the same code; whether it goes wrong there was not established.
