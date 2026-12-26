# SoftDrv.dll

The older of the two software renderers (built 1999-11-17). It draws triangles on the processor when there is no usable 3D card.
369 functions: 144 program (all decompiled), 225 library. No resources.

Files:

- `disassembly.asm`: every function with its address and name. Original machine code, disassembled.
- `decompiled-program.c`: **GENERATED** by Ghidra 12.1.4, for the program part only. Not hand-written and not compilable. Check details against the disassembly.
- `functions.tsv`: address, size, `program` or `library` (Visual C++ runtime and other linked code), name and where the name comes from.
- `imports-exports.txt`: header data, sections, exports, imports.

All names are ours unless `functions.tsv` says otherwise. The letter gives the evidence: S = a text in the program, D = the place in the driver table,
A = the Windows calls it makes, C = read from the code (inferred). `sub_...` means the purpose was not established.

## Use by the game

- `MEGenesis` (`grachtenracer/src/engine/megenesis.cpp`, constructor 0x4a52a0) needs MMX or 3DNow!, loads `SoftDrv2.dll` and, if that fails, `SoftDrv.dll`.
- The one export, `DriverHook` (0x10006370), hands over the driver table at 0x1002e3a0. The game checks its version (`megenesisdrivers.cpp`, 0x4b1420).
- The table layout is that of the Genesis3D drivers. The game's view of it is `MEGenesisDriver` in `engine/me3dapi.h:997-1017`.
- The game offers it as a 320x240 windowed entry in the video dialog (`mevideodialog.cpp`, 0x49be40).

| offset | entry | used by the game |
|---|---|---|
| 0x14, 0x18, 0x1c | list drivers, modes, pixel formats | not established |
| 0x20, 0x24, 0x28 | Init, Shutdown, Reset | yes (Shutdown at 0x24) |
| 0x2c, 0x30 | UpdateWindow, SetActive | no |
| 0x34, 0x38, 0x3c, 0x40, 0x44 | texture create, destroy, lock, unlock, set palette | yes |
| 0x58, 0x5c | BeginScene, EndScene (EndScene also shows the picture) | yes |
| 0x60-0x74 | begin and end of world, meshes, models | no |
| 0x78 | RenderGouraudPoly | yes |
| 0x7c | RenderWorldPoly (0x10003f30) | no |
| 0x80 | RenderMiscTexturePoly | yes |
| 0x84 | DrawDecal | no |
| 0x98, 0x9c, 0xa0, 0xa4 | ScreenShot (0x10006420), SetGamma, GetGamma, SetFogEnable (0x10006360) | no |

Drawing flags from the game: 1 blend, 4 no depth test, 8 no depth write.

## Contents

- Two parallel sets of triangle fillers: 0x10007d70-0x1000ffef and 0x1000fff0-0x10018290. Presumably one per 16-bit pixel layout (555 and 565); which is which was **not established**.
- Processor detection with a speed measurement; 3DNow! variants ("Software AMD 3DNow!(tm) v100.3.").
- A window and DirectDraw layer (`SAL_*`), DirectDraw error texts (table 0x10001fc0), log files `softdrv.log` and `debug.txt`.
- Textures must be powers of two up to 256x256.

Version text: "v100.3. Copyright 1999, WildTangent Inc."

## For a port

Not needed when the port draws with WebGL. In software mode the game itself has no clear, no lines, no alpha test, no culling mode and no fog
(`megenesis.cpp:235-268` are empty), so its picture differs from the hardware picture. Not run in this work.
