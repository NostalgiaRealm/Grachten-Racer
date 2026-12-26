# Changelog

## 1.0.2

- A download that ends early, or a connection that breaks, is asked for again by itself, past the browser's cache. The game waits 1, 2, 4, 8, 16 and 30 seconds (or as long as the server asks) before it asks the player. Before, it could stop with an error on a server that limits requests.
- `tools/check-short-answers.mjs` and the last round of `tools/check-rate-limit.mjs` check this.

## 1.0.1

- The license texts of the decompilation (MIT) and of the film decoder pl_mpeg (MIT) are in the website and in every download: `LICENSE.grachtenracer.txt` next to the program, `LICENSE.txt` in the web zip, and `assets/licenses.txt` in the game itself.
- The repository is a fork of [NL-Retro-Decomps/grachtenracer](https://github.com/NL-Retro-Decomps/grachtenracer), with its history.

The game is the same as in 1.0.0.

## 1.0.0

First release.

- The whole Dutch *Grachten Racer*: championships, quick race, sightseeing, the hidden tracks, films, high scores.
- *Thames Racer* with six more races in London, two more tours and six languages.
- *De Schippers van de Kameleon*. Each version has its own saves.
- The music of the races.
- Keyboard, controller and touch, in the menus too. Any window size, portrait included.
- Settings: resolution, render scale, MSAA, an enhanced picture, volume, FPS counter, skip button.
- Faults of the original corrected ([list](docs/functional-parity.md#faults-of-the-original-that-were-corrected)).
- Website, and packages for Windows, Linux and macOS.
