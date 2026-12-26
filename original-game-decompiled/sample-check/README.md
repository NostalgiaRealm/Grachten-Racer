# Sample check of the main program

Sixty functions of `grachtenracer/src/` compared by reading with the machine code of the installed `GrachtenRacer.exe`.
`scripts/sample_check.py` picked them with a fixed seed (20001017), spread by size and source file.
[listing.txt](listing.txt) has each function's source next to its disassembly.

**Result: 60 of 60 agree. No difference in calls, constants, branches or field offsets was found.**

- What was compared: called functions, constants, conditions, loop limits, structure offsets, order of effects.
- What was not: exact register use and instruction order. Those depend on the compiler.
- In #21, #52 and #55 the listing ends with a jump table that the disassembler shows as code. That is no difference.
- The upstream project reports a 100% byte match. **That is the upstream result. It was not repeated here**, because it needs
  Visual C++ 6, which is not available here. This sample is an independent spot check and proves nothing about functions it did not pick.

Repeat from `original-game-decompiled/`:

```sh
../toolchain/venv/bin/python -I scripts/sample_check.py ../work/installed/GrachtenRacer.exe grachtenracer list
../toolchain/venv/bin/python -I scripts/sample_check.py ../work/installed/GrachtenRacer.exe grachtenracer show 0 60 > sample-check/listing.txt
```

| # | address | bytes | source | function | result |
|---|---|---|---|---|---|
| 0 | 0x004489a0 | 177 | src/game/ingameinfocontrol.cpp:1048 | `CInGameInfoControl::MapHeading` | agrees |
| 1 | 0x004a6480 | 33 | src/engine/meopengl.cpp:291 | `MEOpenGL::ClearDepth` | agrees |
| 2 | 0x00408e40 | 156 | src/game/unknowns.cpp:96 | `CStreambufUflow::xsputn` | agrees |
| 3 | 0x004666d0 | 49 | src/game/gameinfoparams.cpp:592 | `WriteIffBool` | agrees |
| 4 | 0x004980c0 | 192 | src/engine/mesphere.cpp:12 | `MESphere::Transform` | agrees |
| 5 | 0x0040bf80 | 86 | src/game/highscoretable.cpp:149 | `CHighScoreEntry::CHighScoreEntry` | agrees |
| 6 | 0x00472580 | 66 | src/engine/meinputsystem.cpp:60 | `MEShutdown3D` | agrees |
| 7 | 0x0042fc30 | 116 | src/game/boatcamera.cpp:16 | `CBoatCamera::SetTarget` | agrees |
| 8 | 0x00406a40 | 33 | src/game/optionsmenu.cpp:8 | `COptionsMenu::GetName` | agrees |
| 9 | 0x0047b530 | 53 | src/engine/me3dapi.cpp:1025 | `METransformQuery::Get` | agrees |
| 10 | 0x0045dd40 | 26 | src/game/path.cpp:24 | `CPathHit::GetWidth` | agrees |
| 11 | 0x004921e0 | 147 | src/engine/med3d.cpp:955 | `MED3D::ToD3DMatrix` | agrees |
| 12 | 0x00486c50 | 66 | src/engine/mewindowskeyboard.cpp:39 | `MEWindowsKeyboard::Read` | agrees |
| 13 | 0x0047f8b0 | 111 | src/engine/memodelcontrol.cpp:186 | `MEModelControl::Draw` | agrees |
| 14 | 0x004b0e10 | 198 | src/engine/medialog.cpp:328 | `MEDialog::HandleMessage` | agrees |
| 15 | 0x0048c4b0 | 93 | src/engine/metextcontrol.cpp:297 | `METextControl::Draw` | agrees |
| 16 | 0x004a5750 | 62 | src/engine/megenesis.cpp:174 | `MEGenesis::SetDepthMode` | agrees |
| 17 | 0x0049cd90 | 181 | src/engine/mevideodialog.cpp:470 | `MEVideoDialog::KeepChoices` | agrees |
| 18 | 0x0044fea0 | 33 | src/game/textboxcontrol.cpp:138 | `CTextBoxControl::GetName` | agrees |
| 19 | 0x0041b150 | 172 | src/game/menumodule.cpp:483 | `CMenuModule::GetChoice` | agrees |
| 20 | 0x00413490 | 25 | src/game/gamestrings.cpp:6 | `CThreeDwords::CThreeDwords` | agrees |
| 21 | 0x00407bc0 | 136 | src/game/grachtenapp.cpp:1307 | `CGrachtenApp::HandleMusicVolumeChoice` | agrees |
| 22 | 0x0048b1e0 | 57 | src/engine/mecameracontrol.cpp:28 | `MECameraControl::Update` | agrees |
| 23 | 0x0042c7d0 | 24 | src/engine/metransformaxes.cpp:27 | `METransform::SetAxisZ` | agrees |
| 24 | 0x0042dc70 | 33 | src/game/awardmodule.cpp:54 | `CAwardModule::GetName` | agrees |
| 25 | 0x00488040 | 33 | src/engine/medirectinputmouse.cpp:58 | `MEDirectInputMouse::GetName` | agrees |
| 26 | 0x0044cef0 | 33 | src/game/ripplingtextcontrol.cpp:16 | `CRipplingTextControl::GetName` | agrees |
| 27 | 0x00477cc0 | 36 | src/engine/mematerial.cpp:901 | `ReadIffFloatIf` | agrees |
| 28 | 0x0047da40 | 50 | src/engine/mecontainercontrol.cpp:158 | `MEDrawsBefore` | agrees |
| 29 | 0x0041e930 | 90 | src/engine/mepivotfocuscam.cpp:35 | `MEPivotFocusCam::~MEPivotFocusCam` | agrees |
| 30 | 0x00443470 | 27 | src/game/helptextcontrol.cpp:138 | `CHelpTextControl::Draw` | agrees |
| 31 | 0x0043f930 | 33 | src/game/editcontrol.cpp:34 | `CEditControl::GetName` | agrees |
| 32 | 0x00469ed0 | 66 | src/engine/meutil.cpp:204 | `MEPrintLastError` | agrees |
| 33 | 0x0046a2d0 | 33 | src/engine/memtransform.cpp:121 | `METransform::Translate` | agrees |
| 34 | 0x004a4d10 | 33 | src/engine/megdi.cpp:20 | `MEGDI::GetName` | agrees |
| 35 | 0x00475020 | 96 | src/engine/iffids/ids_00474ba0.cpp:224 | `ReadAudioConfig` | agrees |
| 36 | 0x00460d30 | 339 | src/game/advancedcommands.cpp:44 | `CAdvancedDlg::OnDetails` | agrees |
| 37 | 0x0042a5a0 | 386 | src/game/leveleditor.cpp:1900 | `CLevelEditor::FindPickup` | agrees |
| 38 | 0x0047e7e0 | 433 | src/engine/meworld.cpp:73 | `MEWorld::AddLight` | agrees |
| 39 | 0x00487d90 | 295 | src/engine/medirectinputjoystick.cpp:304 | `MEDirectInputJoystick::SetForce` | agrees |
| 40 | 0x0042fb30 | 213 | src/game/staticcreditsmodule.cpp:41 | `CStaticCreditsModule::Update` | agrees |
| 41 | 0x00498f30 | 363 | src/engine/memodelpart.cpp:249 | `MEModelPart::UpdateBounds` | agrees |
| 42 | 0x004626c0 | 347 | src/game/troubledlg.cpp:31 | `CTroubleDlg::OnInitDialog` | agrees |
| 43 | 0x00465160 | 206 | src/game/gameinfoparamsopen.cpp:60 | `MEIFFReader::~MEIFFReader` | agrees |
| 44 | 0x0042cd50 | 303 | src/game/demomodule.cpp:46 | `CDemoModule::Open` | agrees |
| 45 | 0x00497f30 | 212 | src/engine/meplane.cpp:18 | `MEPlane::GetPoint` | agrees |
| 46 | 0x0043e290 | 245 | src/game/iffids/ids_0043adc0.cpp:790 | `WriteNodeLink` | agrees |
| 47 | 0x00480b20 | 248 | src/engine/meboundingbox.cpp:48 | `MEBoundingBox::Update` | agrees |
| 48 | 0x00421880 | 440 | src/game/racemodule.cpp:75 | `CRaceModule::Open` | agrees |
| 49 | 0x0044f140 | 333 | src/game/shuttercontrol.cpp:135 | `CShutterControl::~CShutterControl` | agrees |
| 50 | 0x0043f700 | 306 | src/game/directorcamera.cpp:97 | `CDirectorCamera::ChangeCamera` | agrees |
| 51 | 0x004343d0 | 356 | src/game/bridgebounds.cpp:226 | `CBridgeBounds::CollideSpan` | agrees |
| 52 | 0x004622d0 | 288 | src/game/gameconfig.cpp:28 | `CGameConfig::SetDefaults` | agrees |
| 53 | 0x004a3d90 | 522 | src/engine/audio/mea3daudio.cpp:140 | `MEA3DAudioManager::Init` | agrees |
| 54 | 0x00457c60 | 1012 | src/game/watercontrol.cpp:1410 | `CWaterControl::GetHeight` | agrees |
| 55 | 0x0047cb00 | 932 | src/engine/medisplayconfig.cpp:20 | `MEDisplayConfig::CreateAPI` | agrees |
| 56 | 0x004a6840 | 744 | src/engine/medx5.cpp:42 | `MEDX5::MEDX5` | agrees |
| 57 | 0x00440b90 | 997 | src/game/fixedcamera.cpp:124 | `CFixedCamera::SetTarget` | agrees |
| 58 | 0x0043ccd0 | 600 | src/game/canalbounds.cpp:321 | `CCanalBounds::CollideCircle` | agrees |
| 59 | 0x0041c640 | 919 | src/game/newprofilemenu.cpp:91 | `CNewProfileMenu::Open` | agrees |
