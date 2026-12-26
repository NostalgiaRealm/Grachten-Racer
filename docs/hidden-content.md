# Hidden, unused and unfinished content

Dutch *Grachten Racer* 1.0, from the decompiled code and the data files. File names are relative to `original-game-decompiled/grachtenracer/src/`; paths starting with `Media` are in the installed game.
**The original was not run for this.** "Still works" means: the code path is complete and its files are present.

| # | content | reachable in the original | still works |
|---|---|---|---|
| 1 | Short Fuse, two extra tracks | yes, secret keys | yes |
| 2 | Moving credits | yes, secret keys | yes |
| 3 | Debug text | yes, F11 in a race | yes |
| 4 | Settings dialog by command line | yes, official shortcut | yes |
| 5 | Level editor | **no** | partly: its models are missing |
| 6 | Full map | yes, every pause shows it | yes; not hidden |
| 7 | Space Invader models in Amsterdam | yes, seen in normal play | yes |
| 8 | Unused models, sounds, textures | no | most files read without error |
| 9 | Unused code | no | see below |

## 1. Short Fuse

- Credits: hold **Ctrl+Alt+L+B** for the moving credits (game/staticcreditsmodule.cpp:56). There hold **Ctrl+Alt+L+I** (game/creditsmodule.cpp:70) for the track menu.
- Tracks: "Press to detonate" and "Through your thick skull", `Media/Locations/Goodstuff/Level1` and `Level2`. Group EEGG in `Media/GameInfo.iff`. Screens 13-15 (game/screens.h).
- A finished secret, meant for players. `Goodstuff/Names.iff` is missing; the reader then has no names, without harm.

## 2. Moving credits

Screen 18, as above. Shows two logos after the text (`LBLogo`, `XPLogo`).

## 3. Debug text

F11 during a race (game/raceinput.cpp:107): "FPS %.2f, TMEM %d, pos (x, z)", red, top left (game/module.cpp:19-24, game/gamemodule.cpp:363-375). Works in the shipped program.

## 4. Settings dialog

Any command-line argument opens it (game/grachtenapp.cpp:172-193); the game then starts as usual. The installer makes a shortcut "Grachtenracer Instellingen" with `/c`, so this is an official feature. Its troubleshooting page (dialog 112) has the film, 8-bit, mip level and DirectX 5 or 7 switches.

## 5. Level editor

- `CLevelEditor`, game/leveleditor.cpp, 2,344 lines. `OpenScreen(16)` makes it (game/grachtenapp.cpp:706). **No code asks for screen 16**: every call of `OpenScreen` was checked. A port can open it by passing 16.
- It edits sceneries and stages: places and moves objects, start points, way points, pick-ups, sounds and camera paths, and drives a test boat.
- Missing files: `Media/Editor/pointer.meo`, `waypoint.meo`, `start1.meo`-`start6.meo`, `Sound.meo`, and `Goodstuff/Items/arjen.fct`. A missing model stays empty (engine/memodel.cpp:61-77), so the markers should be invisible; no crash was seen in the code. The marker textures (`MEDIA\EDITOR\...`) are still in the texture database.
- **Unsafe as it is.** On opening it rebuilds the texture index from loose BMP files and writes `Media\TextureDB.idx` (game/leveleditor.cpp:151, 0x46f1a0). The BMP files are not on the disc. F6 writes stages and sceneries. It opens Windows file dialogs. A port must send all writing to a separate copy and skip the rebuild.
- Leaving: Escape, "Quit this excellent editor?", then the main menu (game/grachtenapp.cpp:905).

| key | does |
|---|---|
| F1, F2, F3 | scenery, stage, test boat |
| F5, F6, F7 | load, save, new stage |
| F10, F11, F12 | detail, show paths, full map |
| 1-9, Shift+1-9, 0 | go to a viewpoint, store it, go to the origin |
| Tab, Shift+Tab | wire frame, collision spheres |
| Q, W | new object |
| A, S | repeat the last |
| Z, X | camera path |
| number pad, +, -, Page Up, Page Down | move, turn, scale |
| Insert, Delete | add, remove |
| Space | splash |

## 6. Full map

Not hidden: pausing a race shows the map full size (game/gamemodule.cpp:557, 602). Only the F12 switch without a pause is limited to the editor (game/leveleditor.cpp:645).

## 7. Space Invaders

`Spaceinvader.meo` stands 7 times in the Amsterdam scenery, at scenery detail 2 only. Places (x, z): (-39.6, 127.6), (72.5, 0.3), (-48.7, -262.3), (26.2, 770.4), (-652.5, -354.0), (-688.2, -436.1), (-117.5, 123.3).

## 8. Files

Nothing names these files, in the data or in the code (`formats/dependencies.json`: `files_nothing_names`, `textures_nothing_names`). Names built while running were followed where found; a miss is possible.

**Sounds:** AmbientStad1, Draaiorgel1, EendLanden, EendOpVliegen, Waterfietslp (all .wav).

**Models:**

- `Media/InGameInfo`: Hpinright_pointer
- `Media/Locations/Amsterdam/Items`: Afvalbaklores, Constructionschuit, Hekje_lores, Left, Lowfence, Mensen1, Mensen2, Mensen3, Right, Rondvaartboot, Schuitje, Tramback, Tramfront, Trashlores, Vrachtschip; and `Media/Locations/Amsterdam/Kiosk`
- `Media/Locations/Venice/Items`: overdektroebootje, marktkraam, trashbigpile, trashlores, tree1, tree3
- `Media/Menu`: Boats/Al_erik_character, Du_karl_character, It_diablo_character, Italiaan, Zw_crusher_character, Zw_jz_character; Main/Champagne; Options/Sound, Speakertje

**Textures:** 50. The interesting ones: `FELIXMETRIS`, `MUIDERPOORT` and `ZUIDERTOREN` (Amsterdam), `EZRABOOT` and `ITEMS\ARJEN` (Goodstuff), `BOATS\BELLA\IT_BELLA_BOOT`, the nine of the editor, and menu pictures `CRUSHER`, `DIABLO`, `ERIK`, `ITALIAAN`, `JZ_FAST`, `KARL`. There are no unused characters in `GameInfo.iff`; the six unused character models in the menu folder carry names (Erik, Karl, Diablo, Crusher, JZ) that no current driver has, while boats of those names are still used by others. Presumably leftovers of renamed or dropped drivers; **not established**.

A port can show these in a viewer. They have no place in the game, so none should be made up.

**Missing, but named by the data:**

| file | named by | effect |
|---|---|---|
| `Amsterdam/Items/2ROOD.MEO` | Amsterdam scenery, twice, detail 2, near (-367, 997) and (-485, 989) | two objects do not appear. Presumably a red car next to `2blauw` and `2geel` |
| `0Sightseeing/path.iff` (both cities) | the sightseeing stages | none: no computer boats there |
| `Goodstuff/Names.iff` | code, for every level | none |
| many `*_ST.IFF` | code, for every model (engine/memodel.cpp:214-233) | none: optional collision spheres, only a line in the log |
| `Explosions\Light.bmp` | engine/memodelcontrol.cpp:94 | the light of effects has no texture of its own |

`AudioTest.wav` looks unused but is played by the settings dialog (game/advancedcommands.cpp:35).

**Thames Racer** adds, found the same way:

- Models: `Boats/Bella/It_bella_boot` and its settings, `InGameInfo/afzetboeien-links` and `-rechts`, 14 leftovers of Amsterdam in `London-Links/Items` (boats, trees, lamps).
- 28 pictures of London, among them `BATTLESHIP`, `BILLINGSGATEMARKT`, `FISHMONGERS_HALL`, `TOWERLONDON`, `COUNTY_HALL`, `STATUES`, `TUNNELENTRANCE`. The same picture often exists in the folder of the other half of London, where it is used.
- Missing, but named: `Venice/afdekkade.meo`.
- Films, menus, tracks, characters or texts that cannot be reached: none found. The secret keys work as in the Dutch game.

## 9. Unused texts and code

- **Texts 10000-10004**, the names of the pick-ups: Mijn, Springveer, Torpedo, Raket, Turbo. The game fetches them and drops the result (game/minepickup.cpp:16, jumppickup.cpp:10, torpedopickup.cpp:16, missilepickup.cpp:10, pickup.cpp:15). They never appear on screen.
- **Force feedback:** `SetForce` (0x487d90, engine/medirectinputjoystick.cpp:304, engine/mejoystick.cpp:16) is never called. No vibration in the original.
- **DirectInput** keyboard, mouse and joystick classes: complete, but the game always asks for the plain Windows ones (game/grachtenapp.cpp:163).
- **Translations:** the game reads `Media\language.iff` if it exists (0x46ce80, game/grachtenapp.cpp:158). The Dutch disc has none.
- **GDI renderer:** a slow debug driver, "8-bits/GDI" (engine/megdi.cpp, text 109, engine/mevideodialog.cpp:351).
- **Older model formats** ME00 and FILE, and a text version of the canal edges (game/iffids/ids_0043adc0.cpp:489): readers without files.
- **Route drawing** `DrawGraph`, `DrawLegs` (0x45e630-0x45e7a0): only called by the editor (F11, game/leveleditor.cpp:1185).
- **Check.exe** holds the empty Visual C++ start dialog "TODO: Place dialog controls here.".

## For "Developer tools and unreleased content"

Ready to offer: debug text, direct entry to Short Fuse, viewer for unused models, textures and sounds, pick-up names. 

**The port leaves the level editor out.** It is a tool for Windows: it picks and saves every scenery, stage, boat, model and picture through Windows file dialogs, builds its texture list from BMP files that are not on the disc, and its markers for start points and way points are missing. The portable part of the decompilation does not build it either. Everything it would show, the two sceneries, can be sailed in Sightseeing.
No debug menu, test room, hidden character, hidden level other than Short Fuse, or cheat code was found.
