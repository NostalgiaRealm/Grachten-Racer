# How to find things in this folder

Paths are relative to `original-game-decompiled/`. `SRC` is `grachtenracer/src`. `grachtenracer/` is an unmodified copy of the upstream decompilation: read only.

## A function of the game, from its address

```sh
grep -rn -A3 "GRACHTEN 0x00481610" grachtenracer/src
```

Every function has a comment `// FUNCTION: GRACHTEN 0x........` (or `TEMPLATE`, `SYNTHETIC`, `LIBRARY`); data has `// GLOBAL:`. `grachtenracer/data/functions.csv` lists all addresses with their size and whether they are game or library code.
A comment "name guessed" means that the name is the upstream project's guess. Files called `iffids/ids_<address>.cpp` hold functions whose original file is unknown.

Machine code next to the source, for one of the sampled functions: `sample-check/listing.txt`. For another one, disassemble `../work/installed/GrachtenRacer.exe` with capstone from `../toolchain/venv`.

## What happens on a screen or a click

1. Screen numbers and choices: `SRC/game/screens.h`.
2. `CGrachtenApp::OpenScreen` (0x4060b0, `game/grachtenapp.cpp:552`) makes the module for a screen.
3. The module's `Update` runs every pass of the main loop and returns a choice when it is done.
4. `CGrachtenApp::HandleChoice` (`grachtenapp.cpp:852`) and the `Handle...Choice` functions after it pick the next screen.

Races: `game/racemodule.cpp` (states, countdown, laps) on top of `game/gamemodule.cpp` (order of work per picture). Menus: `game/menumodule.cpp`, `game/mainmenu.cpp`, `game/optionsmenu.cpp`.

## Where things are

| subject | place in SRC |
|---|---|
| clock, main loop | `game/game.cpp`, `game/grachtenapp.cpp:128-222`, `docs/decompilation-main-loop.md` in the project root |
| boat, engine, turbo | `game/boatcontrol.cpp` |
| physics step, collisions | `engine/iffids/ids_00492d70.cpp`, `engine/mephysicsnavigator.cpp` |
| computer boats | `game/racerai.cpp`, `game/speedlimitbehaviour.cpp`, `game/usepowerupbehaviour.cpp` |
| player input | `game/usercontroller.cpp`, `game/raceinput.cpp`, `engine/mewindows*.cpp` |
| pick-ups, missiles, torpedoes, mines | `game/*pickup*.cpp`, `game/missilecontrol.cpp`, `game/torpedocontrol.cpp`, `game/minecontrol.cpp` |
| water | `game/watercontrol.cpp` |
| text on screen during a race | `game/ingameinfocontrol*.cpp` |
| saves: profiles, high scores, settings | `game/grachtenapp.cpp`, `game/highscoretable.cpp`, `game/gameconfig.cpp` |
| drawing | `engine/med3d.cpp` (DirectX 7), `medx5.cpp`, `meopengl.cpp`, `megenesis.cpp` (software DLLs), `megdi.cpp` |
| sound, music, films | `engine/audio/`, `game/music.cpp` and `game/modulemusic.cpp` (CD tracks), `engine/memovie.cpp` |

## Another program

`softdrv/`, `softdrv2/` and `check/`: start at the README, then `functions.tsv`, then search the address in `disassembly.asm` or `decompiled-program.c`. The decompiled C there is raw Ghidra output.
Names live in `scripts/names/`. Rebuilding the listings needs a Ghidra export (one `.c` and one `.tsv` per program), which is not kept here:

```sh
../toolchain/venv/bin/python -I scripts/make_program_listing.py PROGRAM GHIDRA_BASE scripts/names/NAME.txt OUT_FOLDER CRT_START
```

CRT_START: SoftDrv 0x10018310, softdrv2 0x100187f0, Check 0x401250. The installer has its own decoder, `scripts/wise_script.py`.

## A data file, texture, sound or text

- Read it: `formats/README.md` and `formats/grread.py`.
- Who uses it: `formats/dependencies.json`. Search for the path; `tracks` has the full list per track.
- A text on screen: find it in `resources/game-strings.tsv`; the last column says where its number appears in the source. Some numbers are computed (a base plus a row), so also search for the base.
- Dialogs and icons: `resources/`.

## Checks

```sh
python3 -I scripts/make_manifest.py ../work MANIFEST.tsv --check    # the original files are unchanged
python3 -I formats/grread.py all ../work/installed                  # every data file still reads
```

What was and was not covered: [COVERAGE.md](COVERAGE.md).
