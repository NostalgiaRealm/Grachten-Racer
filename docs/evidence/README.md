# Evidence gathered while writing the specification (26 December 2026)

- `disc-sha256.txt`: the 56 files on the Dutch disc. Both local ISO images hold the same files.
- `installed-files-sha256.txt`: the 392 files that `wise_extract.py` from the decomp unpacks from `Setup.EXE`.
- `original-screens/`: the Dutch original in Wine 11 on a virtual 640×480 display.
- `run-original.sh`: starts it that way and presents the unpacked disc as a CD drive. After about 20 seconds, Enter skips the film. Each next Enter goes one menu further, into the Amstel race of the first championship.
- `original-log.txt`: the game's own log of that run, with the files it could not find.

The race was only seen at the countdown. The rest comes from the decompiled source and the data files.
