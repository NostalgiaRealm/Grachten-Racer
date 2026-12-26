# Resources

One listing per program: `GrachtenRacer.exe.txt`, `Check.exe.txt`, `Setup.EXE.txt`, `SoftDrv.dll.txt`, `softdrv2.dll.txt` (the last two have none).
Icons and bitmaps are PNG files in the folders. `game-strings.tsv` has all numbered texts of the game: number, Dutch, the engine's English default, and where the number appears in the source.
Made by `scripts/list_resources.py`.

## GrachtenRacer.exe

- Dialogs 104 (detail), 112 (troubleshooting), 129 (advanced settings). Bitmap 111 (251x200) and icons.
- It has no string table, menu, cursor or version resource. The texts in the dialogs are placeholders such as `-ok-`; the program fills them in.
- The texts are in the code: English defaults in the `CStringTable` constructor (0x46c6d0, numbers 0-3, 100-119, 200-208), replaced by the Dutch texts of `SetGameStrings` (0x413530, `gamestrings.cpp:20`).
- After that the game reads `Media\language.iff` if it exists (0x46ce80, called at `grachtenapp.cpp:158`): FORM, LIST, ITEM with a number and a text. The Dutch disc has no such file. **This is a ready-made way in for translations.** A number without text shows "UNTRANSLATED!".

## Printing

None. The WINSPOOL imports and `Escape` are only used by MFC's own code.

## Force feedback

The code is there: `SetForce` at `medirectinputjoystick.cpp:304` (0x487d90) and `mejoystick.cpp:16`. **Nothing in `src/` calls it.** The Dutch game never vibrates.

## Other programs

- `Check.exe`: see [../check/README.md](../check/README.md).
- `Setup.EXE`: Wise stub. Version data: company "Lostboys", description "GrachtenRacer", 1.0.0.0.
