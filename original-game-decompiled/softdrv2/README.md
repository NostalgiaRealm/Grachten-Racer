# softdrv2.dll

The newer software renderer (built 2000-08-22), tried first by the game. 346 functions: 168 program (all decompiled), 178 library. No resources.

Files:

- `disassembly.asm`: every function with its address and name. Original machine code, disassembled.
- `decompiled-program.c`: **GENERATED** by Ghidra 12.1.4, for the program part only. Not hand-written and not compilable. Check details against the disassembly.
- `functions.tsv`: address, size, `program` or `library` (Visual C++ runtime and other linked code), name and where the name comes from.
- `imports-exports.txt`: header data, sections, exports, imports.

All names are ours unless `functions.tsv` says otherwise. The letter gives the evidence: S = a text in the program, D = the place in the driver table,
A = the Windows calls it makes, C = read from the code (inferred). `sub_...` means the purpose was not established.

## Use by the game

Same loading, driver table and calls as [SoftDrv.dll](../softdrv/README.md). `DriverHook` is at 0x10003270, the table at 0x10021238.
Differences in the table: 0x60-0x74 (begin and end of world, meshes, models) and 0x7c (RenderWorldPoly) are zero, 0xa8 holds engine settings.
The game does not call any of those.

## Contents

- Triangle filler table 0x10021374: 32 operations of 0x20 bytes, with columns from 0x10021378 for the 555 and 565 layouts. The 3DNow! columns are empty, so those processors use the MMX code.
- `Rop_SelectTable` (0x10015d20) picks the column. The operation comes from 0x100211b8, index `(flags & 15) * 2 + (texture format == 7)`.
- Span setup table 0x10021774 (12 bytes per row).
- Two outputs: DirectDraw (`DDrawDisplay_*`) and a Windows bitmap (`DIBDisplay_*`).

## Limits and faults seen in the code

- Texture handles: fixed table of 15,000. The whole texture database has 453 textures.
- 0x10015fb0: after the second span buffer allocation the wrong pointer is tested, so running out of memory there is missed.

Not run in this work, and not needed by a WebGL port.
