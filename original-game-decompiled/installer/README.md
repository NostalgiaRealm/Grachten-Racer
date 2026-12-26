# Installer

`Setup.EXE` is a Wise installer. `scripts/wise_script.py` decodes its script.

- `script.txt`: the whole script, 678 records, 404 of them files. Decoded to the end with all If/EndIf blocks balanced. Names marked "(inferred)" are ours.
- `files.tsv`: the files in it.
- `Unwise.ini.txt`: settings of the uninstaller. `Autorun.inf.txt`: starts `Check.exe`.

Check: the 392 files for the game folder were compared by CRC with `work/installed`. No differences.

```sh
python3 -I scripts/wise_script.py ../work/disc/Setup.EXE installer/script.txt installer/files.tsv
```

## What it installs

- The game in `%PROGRAM_FILES%\Davilex\Grachtenracer`.
- Shortcuts: the game, **"Grachtenracer Instellingen" (`GrachtenRacer.exe /c`, the settings dialog)**, Davilex Service, uninstall, and one on the desktop.
- Davilex Service 1.0.6.0, INETWH32, RICHED20, a comctl32 update, A3d.dll and a3dapi.dll.
- It starts the DirectX setup and `mpfull.exe` (a Windows Media Player package from the CD's DirectX folder).

## Registry (HKLM)

- `Software\Davilex\Grachtenracer\1\NL`: ReleaseVersion 1.0.0.0, ReleaseDate 20000830, ProgramFile, MainDir and web addresses. `Check.exe` reads ProgramFile.
- `Software\Davilex\Shared\Registration`: FullName. **The game uses it as the first player's name.**
- App Paths, Uninstall (UNINST32.EXE) and AppEvents entries.

## Other facts

- The script has no CD check.
- GRACHTENRACER.CFG, HIGHSCORE.IFF, LOG.TXT and PROFILE.IFF are added to the uninstall log, so uninstalling deletes the saves.
- The `DirectX` and `Helpdesk` folders on the CD are third-party software and were not decompiled.
