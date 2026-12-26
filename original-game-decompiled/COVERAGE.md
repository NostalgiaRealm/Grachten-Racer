# Coverage

State of 26 December 2026, for the Dutch disc.

| program | functions | result |
|---|---|---|
| GrachtenRacer.exe | 8,078 listed: 6,465 game, 1,613 library | Source by the upstream project, which reports a 100% byte match. That claim was **not repeated here** (needs Visual C++ 6). 60 functions were compared by hand and all agree: `sample-check/` |
| SoftDrv.dll | 369: 144 program, 225 library | All 144 decompiled by Ghidra. 60 have a name, the rest only an address |
| softdrv2.dll | 346: 168 program, 178 library | All 168 decompiled by Ghidra. 153 have a name, many inferred from the code |
| Check.exe | 585: 13 program, 572 library | All 13 disassembled, 5 decompiled by Ghidra. Behaviour described in full |
| Setup.EXE | Wise stub | Script decoded completely. The stub's own machine code was not decompiled |
| UNWISE.EXE, UNINST32.EXE, Davilex Service, INETWH32, RICHED20, A3d.dll, a3dapi.dll, comctl32, DirectX, Helpdesk | - | Not decompiled: third-party or outside the game |

| data | result |
|---|---|
| 325 data files (.iff, .bct, .fct, .meo, .mes, .mnu, bridge.txt, Texturedb) | All read without error: `formats/check-result.txt` |
| .wav, films, help file | Standard formats, not described |
| Saves and settings | Format read from the code. No save of the original was available to test the reader on |

`MANIFEST.tsv` has size and SHA-256 of all 448 original input files.

## Open

- Thames Racer editions were not available. Nothing here is checked against them.
- SoftDrv.dll: which of its two filler sets is for which pixel layout.
- Findings about behaviour come from reading code. The game was not run for this work, so symptoms described in `docs/` still need a run to confirm them.
- Rebuilding the DLL and Check.exe listings needs a new Ghidra export; the one used is not kept.
