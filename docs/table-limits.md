# Selectable numbers and the tables they index

From the decompiled code and the Dutch data. File names are relative to `original-game-decompiled/grachtenracer/src/`; hexadecimal numbers are addresses in the original program.
**The game was not run for this.** The memory check that the project rules ask for (run the writing routines with rising values and compare the memory behind the table) is only needed for IDs added later: this release has no update, add-on or extra content.

**Result: no table is too small for the numbers a player can select in the shipped Dutch game.** Most lists are `std::vector` filled from the data files. The faults below need changed or damaged files, a failed graphics call or a code path that the shipped data does not reach, except the high score fault (B1), which happens in normal play.

## IDs

| ID | range | where it comes from |
|---|---|---|
| Character | 10 | GameInfo.iff; `std::vector` |
| Championship | 4, plus Sightseeing and Short Fuse, kept apart | GameInfo.iff |
| Track | 4 per championship, 2 in each of the extra ones: 20 | GameInfo.iff |
| Laps | 3 in all races, 1 in sightseeing | Stage.iff; a plain number, no table |
| Way point | 4-8 per race, none in sightseeing | Stage.iff |
| Boat in a race | 1-6 | game/grachtenapp.cpp:518-539 stops at 6 |
| Pick-up | 0 turbo, 1 torpedo, 2 missile, 3 mine, 4 jump; 5 = random, only in Stage.iff | |
| Profile | menu shows 16 at most | game/profilemenu.cpp:31-36 |
| High score row | 10 per list, two lists per track | game/highscoretable.cpp |
| Music track | 1-3, played as CD tracks 2-4 | game/modulemusic.cpp:13, 35 |
| Screen | 0-29 | game/screens.h; `switch` |
| Difficulty | 0-2 | game/optionsmenu.cpp:54 |
| Water, texture, scenery detail, view distance | 0-2 or 0-3 | game/gameconfig.cpp, dialog 104 |
| Volume | 6 choices | choices 0x90-0x95 |
| Keys | fixed in the code | game/usercontroller.cpp:52-67; there is no table of key bindings |

## Tables

| table | address | rows x size | highest index | behind it | bounds check | verdict |
|---|---|---|---|---|---|---|
| `g_pickupIcons`, game/ingameinfocontrol.cpp:535 | 0x4ed718 | 5 x 4 | 4 | `g_minSpeed` 0x4ed72c | limited to 0-4 (778-783) | fits |
| Pick-up names, game/ingameinfocontrol.cpp:280-296 and racemodule.cpp:276-299 | code | 5 cases | 4 | - | `switch` | fits |
| Pick-up object, game/pickupcontrol.cpp:113-132 | code | 5 cases | 4 | - | an unknown type gives no pick-up | fits; the type in Stage.iff is not checked when read (game/itemlistsource.cpp:839-841) |
| `g_mainMenuItems`, game/menuitems.cpp:35 | 0x5208c0 | 7 x 0x20 | 6 | not looked up | loop uses the size | fits |
| Race entries, `CObjectList` | 0x51fc78 | vector, 0x34 a row | 5 | heap | count; stops at 6 | fits |
| Map markers in the HUD, game/ingameinfocontrol_setupinfo3.cpp:86-87 | heap | 3 x boats + 8 points | writes 4 + 3n + 4 | heap | sized from the count | exactly fits (ingameinfocontrol.cpp:629-726) |
| Start points, game/objectlist.cpp:373-380 | vector | 6 per race, 1 in sightseeing | boats - 1 | heap | wraps around | fits |
| Way points in HUD and race | vector | 4-8 | size - 1 | heap | HUD checks (257); racemodule.cpp:324 does not, but the number restarts at the last one | fits |
| Award: `entries[0..2]`, game/awardmodule.cpp:148-175, 420-436 | vector | boats | 2 | heap | **none** | fits: always 6. Reads outside with fewer than 3 boats |
| Points 5, 3, 1, game/championshipracemodule.cpp:58-62 | vector | boats | 2 | heap | count >= 3 | fits |
| Profiles, game/grachtenapp.cpp:936-937 | vector, 100 choices accepted | profiles | 15 | heap | **choice 37-136 is not compared with the count** | fits: the menu only offers existing ones |
| Profile name | 15 characters | - | 15 | - | edit field; `CString` | fits |
| High score rows, game/highscoremodule.cpp:144-151 | vector | up to 10 | 9 | heap | `i < count` | fits |
| Standings and results rows | vector and text box | boats | 5 | heap | count | fits |
| Difficulty, game/speedlimitbehaviour.cpp:65-78 | code | 3 cases | 2 | - | others count as 1.0 | fits |
| Joystick buttons, game/usercontroller.cpp:37-43 | in object | 32 | 31 | object | yes | fits |
| Help rows, game/helptextcontrol.cpp:76-95 | text box | 15 | 13 | - | stops after 13 lines | fits; longer text is cut |
| Skipped mip levels by texture detail | code | 3 cases | 2 | - | - | fits |
| Water nodes, 0x456740 | heap | 91,750 | 27,027 used; largest 16-bit link 25,008 (Venice, high) | heap | none | fits. Measured with `formats/grread.py water` |
| Clip results `g_inFront`, engine/mepolygon.cpp:36 | 0x523ed8 | 20 x 1 by the addresses; the source says 21 | about 9: 3 corners plus one per view plane | `g_directDrawCreateEx` 0x523eec | corners stop at 20 | fits; one short at 20 corners, see O11 |
| Software polygon, engine/megenesis.cpp:215 | stack | 20 | as above | stack | **none** | fits, as the clipper stops at 20 |
| GDI polygon `g_polygonPoints`, engine/megdi.cpp:10 | 0x523f10 | 16 x 8 (the 16 is a guess of the decompilation) | as above | not established | **none** | fits for triangles; that driver is a debug leftover |
| Text model corners, engine/memodelfile.cpp:28, 31 | globals | 20 x 4 | file | not looked up | none | unused format |
| Software DLL texture handles, softdrv2.dll | in DLL | 15,000 | 453 textures exist | DLL data | - | fits |

## Real overflows and memory faults

None of these is reached with the shipped data in normal play, as far as reading shows. A port should still close them.

| # | what | address, source | when |
|---|---|---|---|
| O1 | `MEScriptLine`: a word longer than 100 characters writes index 100 **and** 101 of `m_words[50][100]`: into the next word, or for word 50 past the end of the object (0x1774 bytes) | engine/mescriptreader.cpp:71-83, engine/mescriptreader.h:20; tokenizer 0x4883a0 | .mes and .mnu files. Longest shipped word: 68 |
| O2 | More than 50 words on a line leave `m_wordCount` at 51 while there are 50 rows | engine/mescriptreader.cpp:46-49 | same. Most on a shipped line: 8 |
| O3 | **Use after free**: if a texture cannot be made, the object is deleted and then released again | 0x475fc0, engine/mematerial.cpp:516-522 | out of texture memory, lost WebGL context |
| O4 | **File closed twice**: a file under 4 bytes is closed in the constructor and again in the destructor | 0x464f20, game/gameinfoparamsopen.cpp:44-46 and 60-65 | an empty or cut-off save (profile.iff, highscore.iff, GrachtenRacer.cfg) |
| O5 | The particle loop steps past the end of the list when the last particle dies | engine/meparticlesystem.cpp:148-152 | **normal play.** Harmless in VC6's list, undefined in a modern library |
| O6 | Point numbers in bridge.txt are used unchecked | game/loadbridgebounds.cpp:107 | changed file; shipped files are fine |
| O7 | Point numbers in ME00 text models are used unchecked | 0x4ad040, engine/memodelloader.cpp:242-253 | unused format |
| O8 | Current profile used without a check | game/grachtenapp.cpp:1128, 1133, 1263, 1267; game/ingameinfocontrol.cpp:194; game/racemodule.cpp:253, 338, 349, 352; game/optionsmenu.cpp:74, 77 | no profile. `ChooseFirstProfile` (0x408300) always makes one |
| O9 | A level without names is used unchecked | game/iffids/ids_0040db40.cpp:605-606 | missing level. Goodstuff has no Names.iff, and only a missing Level.iff would fail here |
| O10 | Start point pointer not set without a stage | game/objectlist.cpp:338-341 | it is then not read either; harmless |

| O11 | `MEPolygon::Clip` copies the first corner behind the last one. With 20 corners that is row 21 of 20, and the flag after it lands in the pointer to DirectDrawCreateEx (0x523eec) | 0x499ed0, engine/mepolygon.cpp:143, 155 | needs 20 corners; clipping triangles gives about 9 |

## Thames Racer: added championships and tracks

| ID | Dutch | Thames | where it goes | verdict |
|---|---|---|---|---|
| Championship | 4 | 6 | vectors; menu, unlocking, saved by name | fits |
| Track | 20 | 28 | vectors; high scores two lists of 10 per track | fits |
| Sightseeing | 2 | 4 | vector | fits |
| Way points, boats, pick-ups | | the same ranges | | fits |
| Water nodes, largest link | 25,008 | 25,008 (London 8,479) | 91,750 nodes, 16 bits | fits |
| Corners in ME00 text models (59 models of London use this format; O7 above) | none | 3 or 4 | 20 x 4 | fits |

This was run: `tools/check-memory.mjs` and `MEMORY_CHECK=1 tools/check-tracks.mjs` use a build that stops at every access outside an object. All 28 lists full (560 rows), every menu, moving credits, high scores, podium, saving; and the six races and two tours of London. No error. An error made on purpose is caught.

## Faults in tables that change results

| # | what | source |
|---|---|---|
| B1 | **Best laps are sorted by memory address, not by time.** With 10 laps in the list, a new one goes in, the list is sorted by address and the last is dropped: that can be the best lap. The order on screen is also arbitrary until the list is sorted by time again, which only happens on saving | `AddLapTime` 0x40bdd0, game/highscoretable.cpp:126-144, sort at 89 |
| B2 | "Record" means: gets into the list of ten. With fewer than 10 laps every lap is one (maybe intended). With 10 laps it compares with the last row of the unsorted list, so the message can be wrong either way | game/highscoretable.cpp:75-85 |
| B3 | The time in the last row is cut to whole seconds before the comparison (`(int) m_time < p_time`). With 10 rows, **a better time is refused if it falls in the same second**: last row 45.9 s, new time 45.2 s, no entry. Lap and race times | game/highscoretable.cpp:81, 130, 161 |
| B4 | An equal number of points counts as winning the championship | game/grachtenapp.cpp:1115-1122 |
| B5 | Opponents still racing when the player presses a key get points for their place at that moment | game/championshipracemodule.cpp:53-62 |

B4 and B5 may be intended.

The original saves high scores and profiles only on leaving the options menu, on closing the settings dialog and on exit (game/grachtenapp.cpp:181-185, 263-270, 361-368, 1238-1247). A closed browser tab would lose a won championship, so a port should also save after a race.
 B1 is a plain mistake: the race times next to it use the right sort.

## If content is added

Safe to add by data: characters, championships, tracks (vectors). Needs code: a sixth pick-up (`rand() % 5`, both `switch` blocks, `g_pickupIcons`, icon strip), more than 6 boats (start points wrap onto occupied places), more than 16 profiles (not shown in the menu), more than 3 music tracks, a new top difficulty.
A new last championship also moves the winner film (game/grachtenapp.cpp:1135).
