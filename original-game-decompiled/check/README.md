# Check.exe

The program that Windows starts when the CD is inserted (`Autorun.inf`). Built 2000-09-15, MFC linked in, entry point 0x401dae.
585 functions: 13 program, 572 library (MFC and the C runtime). Ghidra decompiled 5 of the 13; the others are only reached through tables and are in the disassembly.

Files:

- `disassembly.asm`: every function with its address and name. Original machine code, disassembled.
- `decompiled-program.c`: **GENERATED** by Ghidra 12.1.4, for the program part only. Not hand-written and not compilable. Check details against the disassembly.
- `functions.tsv`: address, size, `program` or `library` (Visual C++ runtime and other linked code), name and where the name comes from.
- `imports-exports.txt`: header data, sections, exports, imports.

All names are ours unless `functions.tsv` says otherwise. The letter gives the evidence: S = a text in the program, D = the place in the driver table,
A = the Windows calls it makes, C = read from the code (inferred). `sub_...` means the purpose was not established.

## What it does

`CCheckApp_InitInstance` (0x4010a0) reads `ProgramFile` under `HKLM\Software\Davilex\Grachtenracer\1\NL`.

- Not there: it starts `Setup.exe`.
- There: it ends without doing anything. It does not start the game.

It holds no copy protection and is not started by the game. The CD check of the game itself is in `src/game/grachtenapp.cpp:159`.

Dialog 102 ("TODO: Place dialog controls here.") and its class at 0x401150-0x401240 are what Visual C++ generates for a new project. The dialog is never shown.
Resources: [../resources/Check.exe.txt](../resources/Check.exe.txt).

## For a port

Nothing to carry over.
