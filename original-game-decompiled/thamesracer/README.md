# Thames Racer (2001): decompiled differences

The international edition: the Dutch program with six languages and room for London. `src/` holds only the files whose code differs; every other file is the one in `../grachtenracer/src/`. Changed functions carry both addresses (`FUNCTION: GRACHTEN` / `FUNCTION: THAMES`).

| | SHA-256 |
|---|---|
| GrachtenRacer.exe 1.2.0.1, built 14 February 2001, as installed (with disc protection) | `ad284220e9cf035481f4a2dbda16386ce0997c4ea01aec8863ecbbf767c4f68c` |
| the same without protection, 2,113,536 bytes; **used only as data to compare, never run** | `19699bc8742ee567c204c18d4c2e56616abce8c07cceb508dca513f53c40c055` |
| GrachtenRacer.exe (Dutch), compared with | `1c1f99c757a7f9d9bee2e6a3fe78d008c1b252da33244f39c64d1e99799fd85e` |

## Method

1. All functions were matched with addresses masked (`analysis/functions-masked-match.tsv`): 6,299 game functions are the same and 166 differ in bytes.
2. The differing ones were compared as disassembly with calls, texts and member offsets labelled. 48 have other instructions (`analysis/changed-functions.tsv`, `changed-instructions.txt`); the rest differ in member offsets, register choice or the version of the STL.
3. What remained was read and written into the Dutch source. The 204 built-in texts and the constants of unchanged functions were compared too: no difference.

**These sources were not compiled with Visual C++ 6, so they are not proven to match byte for byte.** They are compiled for the port with Emscripten, except the parts the port leaves out.

## What changed

| Dutch | Thames | file | what |
|---|---|---|---|
| 0x401870 | 0x403430 | game/gameinfo.cpp | each language has a file of its own, `GameInfo_<language>.iff` |
| 0x404f30 | 0x405480 | game/grachtenapp.cpp | `m_language` |
| new | 0x405580 | game/grachtenapp.cpp | the title of the window, one per language |
| 0x405030 | 0x405640 | game/grachtenapp.cpp | reads the language from `Language.cfg`, and the texts from `Language_<language>.iff` |
| 0x4060b0 | 0x406ab0 | game/grachtenapp.cpp | an intro film per language |
| 0x40ca60 | 0x40d540 | game/mainwindow.cpp | the title comes from the application |
| 0x416820 | 0x417250 | game/charactermenu.cpp | wider columns for the values |
| 0x42ddd0 | 0x42e6b0 | game/awardmodule.cpp | the text on the stand is in the chosen language |
| 0x44ea60 | 0x44f4c0 | game/shuttercontrol.cpp | the panel is in the chosen language |
| 0x43f640 | 0x440220 | game/directorcamera.cpp | also changes when the helicopter camera no longer sees its target |
| 0x442410, 0x4425b0 | 0x442e30, 0x442fd0 | game/helicamera.cpp | looks whether a wall is in the way |
| 0x4622d0 | 0x462a70 | game/gameconfig.cpp | the sharpest textures with enough video memory |
| 0x4a2040 | 0x4a2c40 | engine/med3denum.cpp | also asks how much memory the card has |
| 0x429930, 0x42a040, 0x42b0b0 | 0x42a490, 0x42aad0, 0x42ba70 | game/leveleditor.cpp | writes the text files only; the editor cannot be reached |

Most of these came back in *De Schippers van de Kameleon* (2003), so the cameras, the settings and the panel have the same code there.

Languages: 0 Dutch, 1 German, 2 English, 3 French, 4 Spanish, 5 Italian. The installer writes the choice into `Language.cfg`.

## A fault of the original

The program looks for the English intro in the folder `EN`; the disc has it in `UK`. The film never comes. `src/` keeps that; the port corrects it.

## Not carried over

DirectInput 7 → 8, the start of the Direct3D driver, one member of `MEAudioManager` (0x34) that is now set at the start. The port replaces these layers.

## Unresolved

- Names marked "name guessed" are ours.
- `med3denum` and the level editor were only read, not compiled or run.
