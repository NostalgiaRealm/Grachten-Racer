# File formats

Derived from the reading code of the game; addresses are functions in `GrachtenRacer.exe`, found in `grachtenracer/src/` by searching for `0x00......`.
Reader: `grread.py` (standard library; pillow only for texture pictures). It is strict: an unknown chunk or a value left over is an error.

**Every reader was run over every file of its type in the install: 325 files, 0 failures** ([check-result.txt](check-result.txt)).

```sh
M=../work/installed/Media
python3 -I formats/grread.py iff     $M/GameInfo.iff
python3 -I formats/grread.py model   $M/Powerups/W_missile.meo --obj missile.obj
python3 -I formats/grread.py spline  $M/AwardScreen/camvictorymotion.mes
python3 -I formats/grread.py menu    $M/Menu/Main/main.mnu
python3 -I formats/grread.py bridge  $M/Locations/Venice/bridge.txt
python3 -I formats/grread.py water   $M/Locations/Venice/Water_high.iff
python3 -I formats/grread.py textures $M/Texturedb.idx $M/Texturedb.dat --png OUT_FOLDER FILTER
python3 -I formats/grread.py all     ../work/installed -v
python3 -I formats/dependencies.py ../work/installed grachtenracer/src formats/dependencies.json
```

## IFF container (.iff, .bct, .fct, saves, settings)

Chunks of a four-letter name, a big-endian length and data. A file is binary when its first length plus 8 equals the file size (0x464f20); otherwise it is read as text with braces. The game reads both.
`gameinfoparams.cpp`: chunk 0x4658a0, next 0x465a50, close 0x465b90; bool 0x465f70, byte 0x465fc0, short 0x466010, int 0x466060, long 0x4660a0, unsigned 0x4660e0, float 0x466120, string 0x466160, id 0x466360, GUID 0x466540; links 0x465300 and 0x4653d0; writer 0x465440, 0x465c10, 0x465d80.
`grread.py` holds the exact field list of every chunk.

| content | file | read by |
|---|---|---|
| championships, tracks, characters | GameInfo.iff (GINF) | 0x401f20; GCHR 0x402500, GCHM 0x402960, GTRK 0x402e70 |
| scenery and placed objects | Scenery.iff | 0x40f290, item 0x40e3b0 |
| track: starts, pick-ups, waypoints, fog, light, lens | Stage.iff | 0x411d30; waypoint 0x4589d0, fog 0x478390, AMBL 0x483910, DIRL 0x483720, LENS 0x485100 |
| routes for computer boats and tour boats | path.iff | 0x413370, 0x45e520 |
| canal edges | Bounds.iff | 0x43d280, 0x43e110, 0x43d350 |
| visible sectors | Level.iff, Names.iff | 0x44b0f0, 0x44e3c0, 0x44e120 |
| water area | Water_low, _medium, _high.iff | 0x455fe0: WTCL = grid (512, 1024 or 2048, must match the water detail), x0, z0, x1, z1, grid²/8 bytes of wet cells |
| sphere trees for collisions | *_st.iff | 0x48f270; optional |
| boat, floating object, physics | .bct, .fct (BTCL, FLCL, PHYS) | 0x431440, 0x4420c0, 0x493370 |
| particles | Explosions, Powerups (PTCL) | 0x48a5d0 |
| sound list | audioinfo.iff (AUSS) | 0x473880: per ITEM a file, distance scale, Doppler scale |
| sound settings | GrachtenRacer.cfg (AUST) | 0x475020: driver, voices, music and effects volume |

## Models (.meo)

An IFF file. Load 0x4826b0, model 0x482ad0, part 0x4997d0, mesh 0x4969a0, vertices VTXB 0x497710, triangles VTIB 0x497af0, material MATR 0x476570 (colours 0x48aa80 and 0x48aa10).
Blend mode TEXE: 1 none, 2 add, 3 subtract, 4 black is clear, 5 white is clear, 6 fixed transparency, 7 alpha channel.
Two older text formats are still in the code (ME00 0x4ad040, FILE 0x4ab070). No shipped file uses them.

## Textures (Texturedb.idx, Texturedb.dat)

Index 0x46eca0 and 0x46ed10: LIST of TDBE = name, format, width, height, file time (low, high), offset. Data 0x470020: all mip levels, largest first, four bytes per pixel, or for format 2 one byte per pixel with the 256-colour palette after the levels.
453 textures fill the 102,871,676 bytes exactly. The alpha channel is already in the picture, so the `_ALPHA.BMP` names in the materials are not in the index. Search order 0x475a80: the model's own folder, then `Media\Textures`. A sky is six pictures: FRONT, BACK, RIGHT, LEFT, TOP, BOTTOM.

## Text files

- `.mes` (camera path, SPLN 0x4a9820) and `.mnu` (menu, pages 0x415070 and 0x415660), split into words by 0x4883a0: at most 50 words a line and 100 characters a word. Longest shipped word: 68 (`.mes`).
- `bridge.txt` (0x433b70): points and polygons of the bridges.

## dependencies.json

What each file needs, for loading per track.

| part | content |
|---|---|
| `championships`, `tracks` | 6 and 20; per track all files, textures and byte totals |
| `characters` | 10, with their models |
| `files` | 339 files and what each names |
| `by_code`, `textures_named_in_code` | 76 files and 38 textures the program names itself; needed besides the track lists |
| `missing_files` | named but not on the disc |
| `files_nothing_names`, `textures_nothing_names` | 47 and 50, see `docs/hidden-content.md` |

Sizes per track, textures as stored: Amsterdam about 123 textures, 21.5 MB, plus 19.9 MB of files; Venice about 130 textures, 27.8 MB, plus 15.2 MB; Goodstuff 41 textures, 11.7 MB, plus 1.8 MB.
A name counts as used when a file or the source mentions it. Names built at run time were followed where found; a miss there is possible.
