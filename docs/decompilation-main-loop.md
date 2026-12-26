# Main loop, timing and frame-rate dependence

Source: the decompiled code. File names are relative to `original-game-decompiled/grachtenracer/src/`; numbers after a colon are lines.
**Confirmed** = follows directly from the code. **Computed** = our arithmetic from it. The original was not run or measured for this document.

## Short version

- The original has **no frame limiter**. It draws as often as it can; only full-screen Flip waits for the display.
- The clock is `GetTickCount` in whole milliseconds. Boat physics run in fixed steps of 0.02 s.
- **Some logic still depends on the frame rate.** The important one: timers of the computer boats run up to 7.2 times too slow at 60 pictures per second. See the table.

## One pass of the loop

`CGrachtenApp::InitInstance` (0x405030, game/grachtenapp.cpp:128-222):

1. A second copy of the game brings the first one to the front and stops (130-139).
2. Processor report, sound mixer, texture index, texts, CD check (159), input devices, high scores, profiles, settings (165-168).
3. Any command-line argument opens the settings dialog first (172-193).
4. Loop (204-220): handle all Windows messages, then call `m_module->Update()` once if the window is active. A returned choice goes to `HandleChoice`. Without focus the loop spins without waiting.

`CGame::Update` (0x481610, game/game.cpp:41-64):

- `m_frameTime` = milliseconds since the last call. It can be 0 and **has no upper limit**. `m_time` is the sum. Paused: 0.
- Resuming resets the start point (30-38), so a pause adds no time.
- F11's frame rate is the average of 30 frames.

`CGameModule::Update` (0x420470, game/gamemodule.cpp:320-380), used by every race:

1. clock, input, keys, music check, race state, world update
2. `Flip`: **shows the picture drawn in the previous pass**, so the picture is one frame behind the state
3. listener and sound update
4. begin scene (failure ends the race, 354-356), draw, debug text, end scene

Other modules have their own order: award game/awardmodule.cpp:311-345, still credits game/staticcreditsmodule.cpp:41-63, new profile game/newprofilemenu.cpp:173-197 (there Flip comes last).

After loading, the clock is updated twice so that loading time does not count: game/gamemodule.cpp:250-251 and 419-420, game/menumodule.cpp:429-430, game/demomodule.cpp:85-86, game/awardmodule.cpp:232-233.

## Waiting

| what | where | note |
|---|---|---|
| Full screen DirectX | `Flip(NULL, DDFLIP_WAIT)`, engine/med3d.cpp:1152-1154, engine/medx5.cpp:958-960 | waits for the display |
| Window | `Blt` with DDBLT_WAIT, engine/med3d.cpp:1146, engine/medx5.cpp:952 | no wait for the display |
| OpenGL | `SwapBuffers`, engine/meopengl.cpp:316-319 | driver setting decides |
| Software | EndScene of the DLL | |
| Films | engine/memovie.cpp:165-193 | the film sets the pace; the loop stands still. Space, Escape or Enter skips |
| Processor speed | engine/mecpu.cpp:347-357 and 423-433 | **busy loop of a full second** at start. Used only for default settings (game/gameconfig.cpp:28). Remove in a port |

There is no `Sleep`, timer or wait for vertical blank anywhere in `src/`.

## Physics

`MEPhysicsNavigator::Update` (0x4936b0, engine/iffids/ids_00492d70.cpp:437-529):

- Frame time is saved up and used in steps of 0.02 s (`g_physicsStep`, engine/mephysicsnavigator.cpp:104). At most 0.5 s is kept; longer hitches lose time.
- The boat's position only changes in steps. **Above 50 pictures per second some pictures show no movement of the boat**, while cameras, missiles and the clock do move. A port that draws faster needs to blend between steps.
- The spin is recalculated once per frame, outside the steps (439-442).
- `m_onlyInView` objects collide only when the camera sees them (473), using the camera of the last picture.
- A boat stuck for more than 5 s and more than 100 steps goes back to its last free place (481-490).

## Behaviour that depends on the number of frames

### Changes gameplay

| # | where | what happens |
|---|---|---|
| 1 | game/boatcontrol.cpp:590 | A controller is asked once per 3 physics steps (player, 0.06 s) or 6 steps (computer, 0.12 s). **The timers inside add one frame time per call**, not the time since the last call. Every timer in rows 1a-1d is therefore too slow whenever a frame is shorter than that. If one frame holds several calls, they each add the whole frame |
| 1a | game/racerai.cpp:210, 239 | time off the route, limit 2500 |
| 1b | game/racerai.cpp:216, 247 | time on one leg; then the boat is put back on the route |
| 1c | game/usepowerupbehaviour.cpp:90-100, 132-134, 470 | wait before the next use (random, up to 700, doubled for mines) and time since the last use (30000) |
| 1d | game/usercontroller.cpp:79-86 | player in the air: more than 5000 and more than 125 calls, then back on the route |
| 2 | game/watercontrol.cpp:1035-1107 | Ripples advance while drawing, at most 3 steps per picture. Below that rate the water runs slow |
| 3 | game/watercontrol.cpp:1064-1097, 1410 | Only blocks near the camera have ripples. The boats float on that height, so **physics depends on what is drawn**. A block that comes into view starts with random ripples (77-96) |
| 4 | game/boatcontrol.cpp:524, 531, 537 | Boats push the water once per frame: more frames, more waves. Also game/torpedocontrol.cpp:126 |
| 5 | game/torpedocontrol.cpp:119-141 | One move and one hit test per frame. With long frames a torpedo can pass a target |
| 6 | game/pickupcontrol.cpp:73-85, game/minecontrol.cpp:37-50 | One distance test per frame, same effect |

Effect of row 1, computed. "Real" is the game time that passes while a timer counts its nominal time:

| pictures per second | computer boats (1a-1c) | off route, 2.5 s nominal | player in the air (1d), nominal 5 s |
|---|---|---|---|
| 10 | 1.2 times slower | 3 s | 7.6 s (call limit) |
| 30 | 3.6 | 9 s | 9 s |
| 60 | 7.2 | 18 s | 18 s |
| 120 | 14.4 | 36 s | 36 s |

**For a port:** give these timers the game time since the controller's previous call. That is the nominal behaviour and independent of the frame rate. It makes computer boats use pick-ups and recover sooner than on a fast PC of 2000, so compare the feel with a recording of the original and record the choice.

### Changes what is seen or heard

| # | where | what happens |
|---|---|---|
| 7 | engine/meparticlesystem.cpp:161-224 | **The count is lowered twice per new particle** (222, 223). When a frame owes fewer than 2 particles the full rate appears; when it owes many, only half. Slow machines get thinner smoke and spray |
| 8 | engine/meparticlesystem.cpp:148-152 | After a dead particle the next one is skipped for one frame. **If the last one dies, the loop steps past the end of the list.** VC6's list wraps around; with a modern library this is undefined and can crash or hang. Fix: `it = erase(it)` without the extra step |
| 9 | game/boatcontrol.cpp:794, 809; game/torpedocontrol.cpp:123; game/missilecontrol.cpp:248 | A trail point per frame (missile: per sub-step of at most 0.05 s). Thinned by distance in game/missiletrail.cpp:59-80 |
| 10 | game/boatcontrol.cpp:466 | New random engine pitch every frame |
| 11 | game/ingameinfocontrol.cpp:752 | New random needle wobble every frame at top speed |
| 12 | engine/audio/meaudio.cpp:113-136 | Sounds are refreshed when the added time passes 66 ms. In a race the function is called twice per frame (engine/meworld.cpp:59, game/gamemodule.cpp:352) and counts double, so about every 33 ms |
| 13 | game/racemodule.cpp:365-391 | Order in the race and its sounds, once per frame |

### Smoothing with `x += (target - x) * rate * time`

Nearly independent of the frame rate, but not exactly; the factor is limited to 1. For equal results at any rate use `1 - exp(-rate * time)`.
game/boatcontrol.cpp:473-491, 511; game/chasecamera.cpp:272-292, 351-356, 407; game/boatcamera.cpp:139-155; game/helicamera.cpp:227; game/fixedcamera.cpp:224; game/iffids/ids_0043fbc0.cpp:499-506 (floating objects); game/ingameinfocontrol.cpp:258; game/textboxcontrol.cpp:451; engine/mepivotfocuscam.cpp:168-178.

### Division by the frame time

| where | at 0 ms |
|---|---|
| game/boatcamera.cpp:173 | **infinite or not-a-number speed**, no guard |
| engine/mesplinenavigator.cpp:105-114, engine/mestrafingcamera.cpp:82 | guarded |
| game/module.cpp:23 | F11 shows "inf" above 1000 frames per second |

A port must never pass 0 ms to an unpaused update, or must guard the first one.

### Checked and fine

- Way points test the line between two positions (game/racemodule.cpp:311-325), so nothing is missed at a low rate.
- Missiles use sub-steps of at most 0.05 s (game/missilecontrol.cpp:214-255). The helicopter camera has its own steps.
- Countdown, lap times, turbo, texts, menus, moving credits and key repeat use time.
- `g_game->m_frameCount` is only used to find the oldest water block (game/watercontrol.cpp:1096).

## Fixed times

| what | value | where |
|---|---|---|
| Countdown | 4 to 0, 1 s each, first sound 1 s after the shutter opens | game/racemodule.cpp:133-172 |
| Start turbo | throttle pressed within 250 ms of the start: 0.35 s | game/boatcontrol.cpp:599-602 |
| Between two uses of a pick-up | 500 ms | game/boatcontrol.cpp:443 |
| Turbo | 4 s | game/pickup.cpp:10 |
| Pick-up returns | 5000 ms, grows in 0.5 s | game/pickupcontrol.cpp:64, 86 |
| Mine | 60 s, safe for its owner for 2 s, radius 3 | game/minecontrol.cpp:29-45 |
| Missile, torpedo | 20 s | game/missilecontrol.cpp:209, game/torpedocontrol.cpp:114 |
| Capsized | 1 s, then 0.5 s to turn upright | game/boatcontrol.cpp:540-552 |
| Track name, lap text, pick-up text, lap note | 3.5, 2, 3, 5 s | game/racemodule.cpp, game/ingameinfocontrol.cpp |
| Text box open or close | 0.5 s, some on real time during a pause | game/textboxcontrol.cpp:388-416 |
| Music check | 5 s | game/modulemusic.cpp:28 |
| Demo | 300 s | game/grachtenapp.cpp:765 |
| High score pages | 1 s, then 5 s each | game/highscoremodule.cpp |
| Moving credits | 7 s a page | game/creditsmodule.cpp |
| Director camera | 3-9 s a shot, 10-15 s a boat | game/directorcamera.cpp:52, 128 |
| Menu key repeat | 0.5 s, then 0.2 s | game/menumodule.cpp:69-72 |
| Race keys (pause, Escape, F1, F11) | 0.3 s on real time; F11 held down keeps toggling | game/raceinput.cpp:57-111 |
| Mouse reading | at most every 20 ms | engine/mewindowsmouse.cpp:71, engine/medirectinputmouse.cpp:152 |
| Best lap before the first lap | 2400 s | game/objectlist.cpp:354-355 |

## Random numbers

`srand(time(NULL))` once (engine/meinputsystem.cpp:19). `MERandom` and `MERandomFloat` are in engine/memath.cpp:35-50; the second gives 1000 different values.

- Gameplay: random pick-up `rand() % 5` (game/pickupcontrol.cpp:114), route choice (game/racerai.cpp:299), wait before using a pick-up (game/usepowerupbehaviour.cpp:132), blast point (game/racerai.cpp:59), first controller delay (game/boatcontrol.cpp:95), ripples (game/watercontrol.cpp:83).
- Choice of content: championship and track for a random race (game/gameinfo.cpp:183, 468), demo track (game/grachtenapp.cpp:1372), music `rand() % 3 + 1`, played as CD tracks 2-4 and never the same twice in a row (game/modulemusic.cpp:13, 35).
- Picture and sound: director and fixed camera, ambient sounds, particles, engine pitch, needle.
- engine/memodel.cpp:34 chooses with `GetTickCount() %` instead of `rand()`.

All of them share one generator, and drawing uses it too. For repeatable timed-input tests, fix the seed **and** the frame times, or give drawing its own generator.
