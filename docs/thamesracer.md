# Thames Racer as an edition

The international edition of 2001. Code differences: [original-game-decompiled/thamesracer/README.md](../original-game-decompiled/thamesracer/README.md).

| language | title |
|---|---|
| English | London Thames Racer |
| German | Speedboat Raser Europa |
| French | Venise-Londres-Amsterdam Racing |
| Spanish | Venecia-Londres-Amsterdam Racing |
| Italian | Venezia Racing |
| Dutch | Grachten Racer |

## Content

| | Grachten Racer | Thames Racer |
|---|---|---|
| Championships | 4 | 6: East London and West London are new |
| Tracks | 16 | 22 |
| Sightseeing | 2 | 4 |
| Hidden tracks | 2 | 2 |
| Characters | 10 | 10 |

East London: St. Katherine's docks, Tower Bridge, London Bridge. West London: Houses of Parliament, Somerset House, Jubilee Gardens. A championship there has three races.

In English, Italian and Dutch six characters are open from the start, in German, French and Spanish four. Their game files say so.

## Compared with the original

The disc has a copy protection that does not run here, and **an unprotected program from a download site was not started**. So the original side is the Dutch program of our own disc with the data of Thames Racer in Dutch: 53 pictures of menus, panels and races (`thames-*` in [screens.json](screens.json), originals in [evidence/thamesracer/](evidence/thamesracer/)). No differences seen, apart from the moment of the picture.

What that cannot show is the code that is only in Thames Racer: the choice of language, the texts and title per language, the panel and stand per language, and the two camera changes. The decompiled code says how these work; the port's pictures in all languages were looked at, without an original next to them.

## In the port

- `port/editions/thamesracer/update.py` makes the edition's files from the decompiled ones. Run it after changing `port/src/game/grachtenapp.cpp`.
- The language is chosen on the first screen. The page answers the game's `Language.cfg`.
- Saves are shared by the six languages. The game stores a won championship by its name, so the page translates that name when the language changes (`inLanguage` in `source/saves.js`).
- The English intro plays. In the original it never does (wrong folder).
- `tools/check-languages.mjs` checks every language, `tools/check-memory.mjs` the lists with the added tracks.

## Music

Tracks 2 to 4 of the disc, 6:06 to 6:58 minutes. They also play in the Dutch edition: its own disc copy has no audio tracks, while its code asks for the same track numbers. **That the Dutch disc had this same music is likely, not proven.**
