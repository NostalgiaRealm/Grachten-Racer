# Is it the same game?

The game is compiled from the decompiled source, in which every function gives the same machine code as the original program. That is the result of the [decompilation project](https://github.com/NL-Retro-Decomps/grachtenracer) itself (6,465 of 6,465 functions); it was **not repeated here**. What the port replaces is the part below the game: drawing, sound, input, files, films. This page says what was compared and tested. **It is no claim of full parity.**

## Compared with the original

The original ran in Wine 11.23, not on Windows 98.

| what | result | how |
|---|---|---|
| Screens | 312 of 312 pictures compared, 0 open problems; 53 of them are Thames Racer's, [with the Dutch program](thamesracer.md#compared-with-the-original) | `npm run screens`, [screens.json](screens.json) |
| First save of a new player, unlocking, winning and losing a championship, options, sounds of each screen | the same, apart from the differences below | `behavior` in screens.json |
| Fixed tables | none is smaller than the numbers a player can choose | [table-limits.md](table-limits.md) |
| Files the game never loads | the same list | [hidden-content.md](hidden-content.md) |

Known differences there: textures are at the highest detail; a won championship is saved at once ([why](intentional-differences.md)).

**Not measured against the original:** lap times and the behaviour of opponents over a whole race, and speed of play on hardware of the period.

## Time

The original has no limit on pictures a second; each step is as long as the last picture took (4 to 17 ms in a race). Boats move in steps of 20 ms. `node tools/check-steps.mjs` sails the same race with the same keys at steps of 2 to 33 ms and compares place, speed and time.

These things depended on the number of pictures and no longer do: how often waves come, the timers of the opponents (they go as with 60 pictures a second), the timer that brings a boat back from land, and the amount of spray.

## Faults of the original that were corrected

Each is in `port/CMakeLists.txt` with its reason.

| fault | what happened | now |
|---|---|---|
| Hundredths of a second | the rest of a division by 0.99, so the shown time jumped | right |
| Best laps | sorted by their place in memory, so the best could be thrown away; a lap less than a second faster was left out | sorted by time |
| High scores | two rows with the same time could change places | order is fixed |
| Boat on land | came back after up to 18 s | after 5 s, as meant |
| Spray | less on slow computers, and the end of a list was passed | the same everywhere |
| Damaged files | a cut-off save or texture kept the game from starting, or crashed it | skipped, the game starts |
| Menu of the hidden tracks | asked for a city | asks for a track |
| English intro of Thames Racer | looked for in a folder that does not exist, so it never came | plays |
| Podium | a long name ran into its points | room for both |
| Boats won in Thames Racer (Dutch, English, Italian) | only the list of the last championship won counts, and the lists of East and West London lack the boat of the one before. So winning East London took Shirley away, and winning Venice gave two boats | every championship won counts: 6 boats at first, then 7, 8, 8, 8, 9 and 10 |
| Text of the ceremony | promised a new boat after every championship: also after East and West London in those languages, and when it had been won before | the text stops after "the next championship" when there is no new boat, as in the Kameleon game |
| Player without a name | Enter in an empty field made one | does nothing |
| Credits | a name was spelled in two ways | one way |
| Sound of a boat that is gone | used memory that was free | stops |
| Texts, lights and the menu camera | depended on what was in memory by accident | always as meant |
| Division by zero in the camera | without time between two pictures | guarded |

The boats: win the championships of Dutch *Thames Racer* in order and look at the characters after each. `node tools/check-unlocks.mjs` does so in every game and language; on 1.0.2 it fails. The German, French and Spanish data (4 boats at first, one more each time) and the Dutch *Grachten Racer* had no such gap.

## Left as they are

- In the table after a finish, boats still on the way get the same time.
- Opening the high scores writes empty rows for tracks nobody sailed to the file.
- The camera of the demo goes through houses.
- After a lost championship there is no second try; a single race can be sailed again.
- Stopping a quick race goes to the main menu.
- A pause does not silence the sound of the race. The port's own pause (page hidden, panel open) does.

These are the original's design, or harmless. None blocks the game.

## What was tested

26 December 2026, on Fedora Linux, without a visible window. The commands are in [AGENTS.md](../AGENTS.md#checks).

| kind | what | result |
|---|---|---|
| Played for real | the Amstel race of the Amsterdam championship, new player, Joe Average, easiest level: lost, sailed again, top three; closed and opened again | pass on 1.0.0: 5th, then 4th, then 1st; points, times and player kept |
| Loaded and sailed for a moment | all tracks of the three games (20, 28 and 12), sightseeing and hidden tracks included | no failure |
| Browsers | Chromium, Firefox and WebKit (Playwright): settings, touch, controller, pause, focus lost and back, a failed download tried again, the versions, developer tools, saves | pass |
| Languages | the six of Thames Racer in three browsers: title, film, menus, names, podium, a win kept in another language | pass |
| Music | starts, next track, pause, stops, a missing file; recorded: 0.005% of the samples at the limit | pass in three browsers |
| Memory errors | added tracks and lists with AddressSanitizer | none |
| Graphics settings | 20 stops of the render scale, MSAA 2×, 4× and 8× where the card has it | pass |
| Flicker | all tracks, menus, pause, water; 40 runs. A faulty build fails, as it must | pass |
| Android | Chrome 158 on the Android 16 emulator, real touches: the three games, turned during a race, Chrome closed and opened; the Home button stops game and sound, and coming back resumes them | pass, 60 FPS |
| Speed | 1920×1080: 109 pictures a second on average, 56 in the slowest 1%. As a phone, 8 times slower, 800×360: 183 on average, 110 in the slowest 1% | far over 30 |
| Memory | engine 64 MB, page about 140 to 165 MB | |
| Boats and name of a new player, 27 December, 1.0.3 | every championship won in the 8 games and languages (by the ceremony with made-up points, not by sailing); a name by keys, touch and controller, none refused, asked again after a reload; update from 1.0.2 keeps a player and scores; Linux package | pass in Chromium, Firefox and WebKit; the update and the package in Chromium only. WebKit once did not start a game while three browsers ran at once, and passed twice alone. |
| Host that refuses requests | 429 with and without `Retry-After`, 503; 8 requests per 4 s, while a start needs 23 and a race 25 more | pass in three browsers |
| Website update | a stand-in 0.9.0 to 1.0.0 on HTTPS at the real address, with real profiles and an open tab | pass |
| Live website | 26 December 2026, signed out: all 152 files, cache rules and error pages, play and race music in Chromium, Firefox and WebKit, the card and its Dutch and German links | pass. The first look found the race music missing: the Nginx route did not know `.mp3`. Fixed the same hour; `tools/site/check-route.sh` now asks the route for every file |
| Linux package | unpacked and AppImage: start, race, saved after a restart | pass, 60 FPS |
| Windows package | installer and zip in fresh Wine 11.23 prefixes; 27 quick restarts kept the settings | pass. That is Wine, not Windows |
| 1.0.1 (license texts added, game unchanged) | live update from 1.0.0 with real profiles (saves and settings kept, 6 requests, 0.2 MB); all live checks again, music in three browsers; AppImage and tar.gz; installer and zip in Wine; the license texts in every download, both macOS packages included; all 13 files on GitHub and GitLab compared signed out | pass. The macOS packages were unpacked and compared, not started |
| 1.0.2 (downloads that end early) | live update rehearsed from 1.0.1 (saves and settings kept, 7 requests, 0.3 MB); all live checks, play and music in three browsers; AppImage and tar.gz; installer and zip in fresh Wine 11.23 prefixes | pass |
| 1.0.3 (boats, name of a new player) | Android 16 emulator, Chrome 158: a name with real taps in the three games, races, saves; installer and zip in fresh Wine 11.23 prefixes, three starts each; AppImage; the live website: all 153 files, cache rules, error pages, the card, play and music in three browsers | pass. On the live website one press of the controller was missed in Chromium while six tests ran at once; twice clean on a quiet computer. The macOS packages were built and unpacked (version, processor, licences, same game files) but not started. All 13 downloads on GitHub and GitLab, fetched signed out, match their checksums |
| Own build | a fresh clone built the same page, byte for byte, and ran from another address | pass |

**Seen once, cause not proven:** WebKit's page process crashed (SIGSEGV in its own JavaScript interpreter) in 1 of 3 complete runs, with seven parts of the check and other tests at work together. Two complete runs after it passed, as did the same part six times alone. Playwright's build 2248 also crashed on this computer with other pages. Saved games are written at once, so a reload goes on from there.

**Not tested:** Windows itself, a Mac, a real phone, a physical controller, and whole championships, difficulties and endings played through.

## Downloads that end early (26 December 2026)

- Symptom: A download that ended early (a 200 or 206 with too few bytes, or a broken connection) was not asked for again by itself. The port stopped with an error, asked the player or used the short data. Servers that limit requests cause this: Chromium joins a cached piece with a refused one and reports no error.
- Correction: Too few bytes now count as a refusal: all downloads wait 1, 2, 4, 8, 16 and 30 seconds (or as long as Retry-After asks) and the file is asked for again, past the browser's cache. The player is asked only after the last attempt.
- Check: `node tools/check-short-answers.mjs [chromium|firefox|webkit]` runs the port's own download functions against a local server that cuts the first one or three answers. Passed in Playwright Chromium, Firefox and WebKit.
- In the game: the last round of `tools/check-rate-limit.mjs` ends the first answer for the program, the file list and every pack halfway (41 files). In Chromium, Firefox and WebKit the race runs, is saved, and all packs in memory match the release. 1.0.1 never starts there.
- Firefox never answers `WebAssembly.compileStreaming` when the code of the program ends early, so the first version of this correction still hung there. The program is now read whole and then compiled.
- Not covered: the music, which the browser fetches by itself.
- Released in 1.0.2 (website) and 1.0.3 (downloads).
