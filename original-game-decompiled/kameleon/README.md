# De Schippers van de Kameleon (2003): decompiled differences

The program is built from a later state of the Grachten Racer source. `src/` holds only the files whose code differs; every other file is the one in `../grachtenracer/src/`. Changed functions carry both addresses (`FUNCTION: GRACHTEN` / `FUNCTION: KAMELEON`).

| | SHA-256 |
|---|---|
| DeSchippersVanDeKameleon.exe, 1,363,968 bytes, built 7 March 2003 | `7adeafb2ed9eea21f9f766518072a57225765eb73da84b79e6d65bebcb67f414` |
| GrachtenRacer.exe (Dutch), compared with | `1c1f99c757a7f9d9bee2e6a3fe78d008c1b252da33244f39c64d1e99799fd85e` |

## Method

1. All functions were matched with addresses masked (`analysis/functions-masked-match.tsv`): 5,863 game functions are the same and 602 differ in bytes.
2. The differing ones were compared as disassembly with calls, texts and member offsets labelled. Most differ only in member offsets, register choice or the version of the STL (sets, maps, deques).
3. What remained was read and written into the Dutch source. Initial values of globals and data used by unchanged functions were compared too: only menu and question colours differ.
4. The menus, races and credits were compared with the original in Wine.

**These sources were not compiled with Visual C++ 6, so they are not proven to match byte for byte.** They are compiled for the port with Emscripten, except the parts the port leaves out (below).

`analysis/`: `changed-functions.tsv` (list), `asm/<Kameleon address>.asm` (labelled disassembly of each changed function), `changed-instructions.txt` (instructions removed and added, Dutch to Kameleon).

## Changed functions

| Dutch | Kameleon | file | function | what changed |
|---|---|---|---|---|
| 0x47d600 | 0x47e880 | engine/mecontainercontrol.cpp | MEContainerControl::AddChild | a container that already has children joins with all of them. |
| new | 0x47ea40 | engine/mecontainercontrol.cpp | MEContainerControl::AttachChildren | Gives the navigators and the lights of the children to the world, and those of their children. The original counts wrong, and this does what it does: the loop over the lights uses its counter for the child as well. |
| 0x4a2040 | 0x4a03f0 | engine/med3denum.cpp | DriverEnumCallback | also asks how much memory the card has. |
| new | 0x4604a0 | game/advancedcommands.cpp | CAdvancedDlg::OnSound | The box for the sound: driver 1 is A3D, 0 is no sound. name guessed |
| 0x460c60 | 0x460640 | game/advancedcommands.cpp | CAdvancedDlg::OnAudio | also sets the box for the sound. |
| 0x4608f0 | 0x4602c0 | game/advanceddlg.cpp | CAdvancedDlg::CAdvancedDlg | smaller dialog: no trouble button, one new check box |
| 0x4609d0 | 0x460390 | game/advanceddlg.cpp | CAdvancedDlg::DoDataExchange | binds the controls of the new dialog |
| 0x460a40 | 0x4603e0 | game/advanceddlg.cpp | CAdvancedDlg::OnInitDialog | no trouble button; the box for the sound shows what is set. |
| 0x42ddd0 | 0x42cdf0 | game/awardmodule.cpp | CAwardModule::Open | the text on the stand is in the chosen language. |
| 0x416820 | 0x417320 | game/charactermenu.cpp | CCharacterMenu::ShowValues | the column of the numbers is wider and the one after it narrower. |
| 0x42cad0 | 0x42bd60 | game/creditsmodule.cpp | CCreditsModule::Open | another logo. |
| 0x42cbb0 | 0x42be40 | game/creditsmodule.cpp | CCreditsModule::UpdateState | another logo, and Ctrl+Alt+L+I for the hidden tracks is gone. |
| new | 0x42bf00 | game/creditsmodule.cpp | CCreditsModule::Update | This does what Escape did in the still credits, which this module replaces. |
| 0x461410 | 0x460c80 | game/detaildlg.cpp | CDetailDlg::OnInitDialog | a fourth view distance, which moves the texts of the water one number up, and "no scenery" is 4. |
| 0x461800 | 0x461090 | game/detaildlg.cpp | CDetailDlg::OnOK | "no scenery" is 4. |
| 0x43f640 | 0x43e660 | game/directorcamera.cpp | CDirectorCamera::Update | also changes when the helicopter camera no longer sees its target. |
| 0x43fa80 | 0x43eab0 | game/editcontrol.cpp | CEditControl::OnKeyDown | adds only the first character; ToAscii ends the text with nothing. |
| 0x4622d0 | 0x461b60 | game/gameconfig.cpp | CGameConfig::SetDefaults | another 3D API (2, OpenGL), 500 instead of 400 MHz for the highest detail, and the sharpest textures with more than 20 MB of video memory. |
| 0x401870 | 0x401870 | game/gameinfo.cpp | CGameInfo::CGameInfo | each language has a file of its own. |
| 0x41f860 | 0x41ed50 | game/gamemodule.cpp | CGameModule::CGameModule | every view distance is twice as far, and there is a fourth. |
| 0x421300 | 0x4207f0 | game/gamemodule.cpp | CGameModule::ShowQuestion | the chosen answer has a colour of its own. |
| 0x413530 | 0x414000 | game/gamestrings.cpp | SetGameStrings | 40 texts differ. 10186 is new, so the ones up to 10194 moved up one. |
| new | 0x405550 | game/grachtenapp.cpp | CGrachtenApp::GetTitle | The title of the main window; it replaces the text in CMainWindow's constructor. name guessed |
| 0x405030 | 0x405580 | game/grachtenapp.cpp | CGrachtenApp::InitInstance | the language is new, the CD is no longer needed and the first player is Foppe. |
| 0x405750 | 0x405d30 | game/grachtenapp.cpp | CGrachtenApp::ExitInstance | only the name of the settings file. |
| 0x405890 | 0x405e70 | game/grachtenapp.cpp | CGrachtenApp::Start | four lines more in the log. |
| 0x4059e0 | 0x405ff0 | game/grachtenapp.cpp | CGrachtenApp::ShowAdvancedDialog | only the name of the settings file. |
| 0x4060b0 | 0x4066a0 | game/grachtenapp.cpp | CGrachtenApp::OpenScreen | the menu music gets the volume of the settings each time it starts, both credits screens are the moving credits, and the intro has a folder for each language. |
| 0x407940 | 0x408020 | game/grachtenapp.cpp | CGrachtenApp::HandleOptionsChoice | only the name of the settings file. |
| 0x442410 | 0x441240 | game/helicamera.cpp | CHeliCamera::CHeliCamera | sets the new m_targetInSight |
| 0x4425b0 | 0x4413e0 | game/helicamera.cpp | CHeliCamera::Update | also looks whether a wall is in the way; CDirectorCamera uses it. |
| 0x40f290 | 0x40fdc0 | game/iffids/ids_0040db40.cpp | ReadScenery | the detail level that leaves the scenery out is 4. The dialog gives that now. |
| 0x411340 | 0x411e40 | game/itemlistsource.cpp | CStage::CStage | a track can have its own picture for the water, next to its file. |
| 0x4247f0 | 0x423c80 | game/leveleditor.cpp | CLevelEditor::Update | the path of a spline is stored relative to the game's folder, as that of a model was. |
| 0x429930 | 0x428e30 | game/leveleditor.cpp | CLevelEditor::SaveScenery | writes the text file only. |
| 0x42a040 | 0x429470 | game/leveleditor.cpp | CLevelEditor::SaveStage | writes the text file only. |
| 0x42b0b0 | 0x42a410 | game/leveleditor.cpp | CLevelEditor::PlaceBoat | does not save the boat. |
| 0x417f20 | 0x418930 | game/mainmenu.cpp | CMainMenu::Animate | Kameleon: the models of the main menu stand still. m_idleTime stays 0 too, so the demo that the Dutch program starts after two minutes (GetChoice above) never comes. |
| 0x40ca60 | 0x40d540 | game/mainwindow.cpp | CMainWindow::CMainWindow | the title comes from the application. |
| 0x41a6c0 | 0x419c40 | game/menumodule.cpp | CMenuModule::ShowPage | the box is at the top left, and the chosen item has a colour of its own. |
| 0x42f740 | 0x42eaf0 | game/module.cpp | CModule::CModule | no music to set up. |
| 0x42f7c0 | 0x42cb60 | game/modulemusic.cpp | CModule::PlayRandomTrack | empty; the linker shares this address with other empty functions |
| 0x42f820 | 0x42eb50 | game/modulemusic.cpp | CModule::Update | no CD music to follow; returns 0 |
| 0x42d800 | 0x42ca80 | game/moviemodule.cpp | CMovieModule::CMovieModule | films are not played any more: only keeps the file name |
| 0x42d8a0 | 0x42cb10 | game/moviemodule.cpp | CMovieModule::~CMovieModule | nothing left to close |
| 0x42d910 | 0x42cb60 | game/moviemodule.cpp | CMovieModule::Open | empty; the linker shares this address with other empty functions |
| 0x42da90 | 0x42cb60 | game/moviemodule.cpp | CMovieModule::Close | empty; the linker shares this address with other empty functions |
| 0x42dae0 | 0x42cb70 | game/moviemodule.cpp | CMovieModule::Update | returns 25 (film finished) at once |
| 0x41c640 | 0x41bc00 | game/newprofilemenu.cpp | CNewProfileMenu::Open | a name has 8 letters at most, not 15. |
| 0x41cad0 | 0x41c0c0 | game/optionsmenu.cpp | COptionsMenu::Open | no item for the controls, so keyboard or joystick can no longer be chosen here. |
| 0x44ea60 | 0x44dba0 | game/shuttercontrol.cpp | CShutterControl::CShutterControl | the panel is in the chosen language, and it makes no sound. |
| 0x44f430 | 0x44e5c0 | game/shuttercontrol.cpp | CShutterControl::Draw | the panel shrinks to the middle of the screen instead of sliding off its top. At -1.1, the height where it stops, nothing of it is left. |
| 0x44f5d0 | 0x44e780 | game/shuttercontrol.cpp | CShutterControl::Update | a step is at least 0.005, and with a slide time of 0 the panel is up or down at once. Nothing in the program sets that time. |
| new | 0x454ab0 | game/watercontrol.cpp | CWaterControl::SetTexture | The picture on the water. CStage's constructor (0x00411e40) uses it too. name guessed |
| 0x4561d0 | 0x4554d0 | game/watercontrol.cpp | CWaterControl::SetArea | another picture, through SetTexture. |

`CAdvancedDlg::OnVideo` (0x460af0 → 0x4604d0) and `OnDetails` (0x460d30 → 0x460740) only follow the new layout. `CGameInfo::LoadGameInfo` is a separate function at 0x403410.
Removed: `ChooseFirstProfile` (0x408300), `IsCDPresent` (0x408400), `CStaticCreditsModule`, `CTroubleDlg`, `MEMovie`, `MEFindOnCD`, `SetSkipVideos`/`GetSkipVideos` (still in our source, unused).

## Class layouts

| class | change |
|---|---|
| CGrachtenApp | `m_language` at 0x15c, later members +4 |
| CModule and all modules | `m_music`, `m_track`, `m_lastTime` gone: 0x14 smaller (CMainMenu 0xa4 → 0x90, CMovieModule 0x54 → 0x0c) |
| CHeliCamera | `m_targetInSight` at 0xb9 |
| CAdvancedDlg | 0x188 → 0x14c |
| DdDriverData | 0x36c → 0x370, `m_videoMemory` at 0x360 |
| ME3DAPI | matrix stacks are deques: +0x54. STL only, not in our source |

## Resources, languages, registry

- Dialogs 104 (detail) and 129 (settings, with "Geluid Aan") changed; 112 (trouble) is gone. Bitmap 111, icon group 101.
- `m_language`: 0 Dutch, 1 German, 2 English, 3 French, 4 Spanish, 5 Italian. It picks `GameInfo_<language>.iff`, the award and panel texture, the title and the intro folder. **It is always 0**: no code writes another value, and no registry setting for it was found. Only Dutch data is on the disc.
- 40 game texts differ and one is new (10186; the ones up to 10194 moved up by one).

## Engine differences not carried over

DirectInput 7 → 8, joystick start-up, the order of creating the DirectDraw device and Z-buffer, `MED3DTexture::Create`, `MEVideoDialog::AddDirect3DEntry`, matrix stacks. The port replaces these layers.

## Unresolved

- Names marked "name guessed" are ours.
- `MEContainerControl::AttachChildren` (0x47ea40) counts wrong in the original. `src/` keeps that; the port corrects it.
- Not compiled or run by the port: the settings and detail dialogs, the level editor, `med3denum`. They were only read.
- The branches for the other five languages cannot run with this disc.
- Known wrong pairs in the matching table: 0x42cd10, 0x42ee00, 0x42f900, 0x433360, 0x4624c0/0x4624d0, 0x48f870, 0x490580/0x491560.
