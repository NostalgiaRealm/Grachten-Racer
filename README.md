# Grachten Racer in the browser

Race a speedboat through the canals of Amsterdam and Venice and over the Thames. A port of three Davilex games for Windows to the browser, phones, Windows, Linux and macOS:

- *Grachten Racer* (2000), Dutch
- *Thames Racer* (2001), the international edition with London as well, in English, German, French, Spanish, Italian and Dutch. Also sold as *Speedboat Raser Europa* and *Venezia Racing*
- *De Schippers van de Kameleon* (2003), Dutch, built on the same program

**Play: <https://games.nostalgiarealm.com/grachtenracer/>** · Downloads: [GitHub](https://github.com/NostalgiaRealm/Grachten-Racer/releases/latest), [GitLab](https://gitlab.com/Nostalgia_Realm/Grachten-Racer/-/releases) · [Changelog](CHANGELOG.md)

The game itself is the original code: the source from the [decompilation by NL Retro Decomps](https://github.com/NL-Retro-Decomps/grachtenracer) (MIT), compiled to WebAssembly. New are the parts around it: drawing with WebGL, sound, input, saving and the settings. Made with AI-assisted reverse engineering.

## Controls

| action | keyboard | controller | touch |
|---|---|---|---|
| steer, throttle, reverse | arrow keys | left stick or D-pad; RT and LT | steering wheel |
| use pick-up | Ctrl or Space | A | lightning button |
| throw pick-up away | Enter or Z | B | bin button |
| look back | Shift or 5 | RB | arrow button |
| camera | 1 to 4 | Y | camera button |
| pause | P or Tab | Start | pause button |
| stop, back | Esc | Back; B in menus | back button |
| choose in menus | arrows, Enter | D-pad or stick, A | tap |
| help | F1 | Y in menus | ? button |
| skip a film | E | X | tap |
| port settings | cogwheel | L3 | cogwheel |
| hide the port's buttons | F9 | R3 | three fingers |

No controller vibrates: the original's code for it is never used.

## What was tested

See [docs/functional-parity.md](docs/functional-parity.md) for details and [docs/releases/](docs/releases/) for each version. **This is no claim of full parity.** Not every race, championship and ending was played through. The packages were not tried on Windows itself, on a Mac or on a real phone.

Different on purpose: [docs/intentional-differences.md](docs/intentional-differences.md).

## Run it yourself

You need Node.js 24. Everything else, the packed game files and the compiled programs too, is in this repository.

```bash
npm ci
```

```bash
npm run build
```

```bash
npm start
```

Then open <http://127.0.0.1:4180/>. The website is the folder `dist/web/`; [docs/hosting.md](docs/hosting.md) says how to put it on your own server.

Desktop packages, into `release/`:

```bash
npm run desktop:linux
```

```bash
npm run desktop:win
```

```bash
npm run desktop:mac
```

The last one needs a Mac. The packages are not signed by a known company, so Windows and macOS ask before the first start.

## Change the game

`npm run engine` compiles the C++ code (Emscripten 7.0.5 in the path, CMake, Ninja). `npm run data` packs the game's files again; that needs your own copy of the discs. [AGENTS.md](AGENTS.md) explains the parts.

## Rights

The three games and their pictures, sounds and texts belong to their owners. The decompiled source is under the MIT license of the Grachten Racer decomp contributors ([license](original-game-decompiled/grachtenracer/LICENSE)), and the film decoder [pl_mpeg](port/third_party/pl_mpeg/LICENSE) is MIT too. Both texts are in the website and in every download. The steering wheel is a CC0 drawing by looneybits ([source](source/assets/touch/ATTRIBUTION.md)).
