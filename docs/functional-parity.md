# Is it the same game?

The game is compiled from the decompiled source, in which every function gives the same machine code as the original program. That is the result of the [decompilation project](https://github.com/NL-Retro-Decomps/grachtenracer) itself (6,465 of 6,465 functions); it was **not repeated here**. What the port replaces is the part below the game: drawing, sound, input, files, films. This page says what was compared and tested. **It is no claim of full parity.**

## Compared with the original

The original ran in Wine 11.23, not on Windows 98.

| what | result | how |
|---|---|---|
| Screens | 259 of 259 pictures compared, 0 open problems, 232 with an explained small difference | `npm run screens`, [screens.json](screens.json) |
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
| Podium | a long name ran into its points | room for both |
| Credits | a name was spelled in two ways | one way |
| Sound of a boat that is gone | used memory that was free | stops |
| Texts, lights and the menu camera | depended on what was in memory by accident | always as meant |
| Division by zero in the camera | without time between two pictures | guarded |

## Left as they are

- In the table after a finish, boats still on the way get the same time.
- Opening the high scores writes empty rows for tracks nobody sailed to the file.
- The camera of the demo goes through houses.
- After a lost championship there is no second try; a single race can be sailed again.
- Stopping a quick race goes to the main menu.
- A pause does not silence the sound of the race. The port's own pause (page hidden, panel open) does.

These are the original's design, or harmless. None blocks the game.
