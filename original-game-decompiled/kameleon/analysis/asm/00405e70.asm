; bool CGrachtenApp::Start()
=== B 405e70 (A 0x405890 ('bool CGrachtenApp::Start()', 'game/grachtenapp.cpp', 'FUNCTION'))
         405e70  push esi
         405e71  mov esi, ecx
         405e73  mov ecx, [<MEMouse* g_mouse>]
         405e79  push edi
         405e7a  test ecx, ecx
         405e7c  je L405e85
         405e7e  mov eax, [ecx]
         405e80  push 1
         405e82  call [eax + 0xc]
L405e85: 405e85  mov ecx, [<MEJoystick* g_joystick>]
         405e8b  test ecx, ecx
         405e8d  je L405e96
         405e8f  mov edx, [ecx]
         405e91  push 1
         405e93  call [edx + 0xc]
L405e96: 405e96  mov ecx, [<MEKeyboard* g_keyboard>]
         405e9c  test ecx, ecx
         405e9e  je L405ea7
         405ea0  mov eax, [ecx]
         405ea2  push 1
         405ea4  call [eax + 0xc]
L405ea7: 405ea7  push '====================== INITIALIZING 3D API ========================\n'
         405eac  call <void MEDebugPrint>
         405eb1  mov ecx, [esi + 0x1c]
         405eb4  add esp, 4
         405eb7  lea edi, [esi + 0xf8]
         405ebd  mov edx, [ecx + 0x1c]
         405ec0  mov ecx, edi
         405ec2  push edx
         405ec3  call <void MEDisplayConfig::CreateAPI>
         405ec8  mov eax, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         405ecd  mov cl, b.[eax + 4]
         405ed0  test cl, cl
         405ed2  jne L405ed9
         405ed4  pop edi
         405ed5  xor al, al
         405ed7  pop esi
         405ed8  ret
L405ed9: 405ed9  push '================= INITIALIZING 3D API FINISHED ====================\n'
         405ede  call <void MEDebugPrint>
         405ee3  add esp, 4
         405ee6  mov ecx, edi
         405ee8  call <int CGameConfig::GetTextureDetail>
         405eed  sub eax, 0
         405ef0  je L405f10
         405ef2  dec eax
         405ef3  je L405f04
         405ef5  dec eax
         405ef6  jne L405f1a
         405ef8  mov [<undefined4 g_skipTextureLevels>], 0
         405f02  jmp L405f1a
L405f04: 405f04  mov [<undefined4 g_skipTextureLevels>], 1
         405f0e  jmp L405f1a
L405f10: 405f10  mov [<undefined4 g_skipTextureLevels>], 2
L405f1a: 405f1a  push '====================== INITIALIZING AUDIO =========================\n'
         405f1f  call <void MEDebugPrint>
         405f24  mov ecx, [esi + 0x1c]
         405f27  add esp, 4
         405f2a  mov edx, [ecx + 0x1c]
         405f2d  push 'Media\\audioinfo.iff'
         405f32  push edx
         405f33  lea ecx, [esi + 0x124]
         405f39  call <void MEAudioConfig::CreateManager>
         405f3e  mov eax, [<MEAudioManager* g_audioManager>]
         405f43  mov cl, b.[eax + 4]
         405f46  test cl, cl
         405f48  jne L405f4f
         405f4a  pop edi
         405f4b  xor al, al
         405f4d  pop esi
         405f4e  ret
L405f4f: 405f4f  push '================= INITIALIZING AUDIO FINISHED =====================\n'
         405f54  call <void MEDebugPrint>
         405f59  mov ecx, [<MEAudioManager* g_audioManager>]
         405f5f  add esp, 4
         405f62  push 1
         405f64  push 0
         405f66  push 'Media\\Menu\\MenuMusicLoop.wav'
         405f6b  call <MEStereoAudioSource* MEAudioManager::GetStereoSource>
         405f70  mov ecx, [esi + 0x12c]
         405f76  mov [esi + 0x160], eax
         405f7c  push ecx
         405f7d  push 2
         405f7f  call <void MESetVolume>
         405f84  push 0
         405f86  push 2
         405f88  call <void MESetMuted>
         405f8d  add esp, 0x10
         405f90  call <CGameInfo* GetGameInfo>
         405f95  mov edi, eax
         405f97  test edi, edi
         405f99  jne L405fa0
         405f9b  pop edi
         405f9c  xor al, al
         405f9e  pop esi
         405f9f  ret
L405fa0: 405fa0  mov ecx, edi
         405fa2  call <CChampionshipInfo* CGameInfo::GetFirstChampionship>
         405fa7  mov ecx, edi
         405fa9  mov [esi + 0xc4], eax
         405faf  call <CTrackInfo* CGameInfo::GetFirstTrack>
         405fb4  mov ecx, edi
         405fb6  mov [esi + 0xc8], eax
         405fbc  call <CCharacterInfo* CGameInfo::GetFirstCharacter>
         405fc1  mov [esi + 0xcc], eax
         405fc7  mov [esi + 0xc0], 0
         405fd1  mov edx, [<undefined4 g_nextScreen>]
         405fd7  mov ecx, esi
         405fd9  push edx
         405fda  call <void CGrachtenApp::OpenScreen>
         405fdf  pop edi
         405fe0  mov [<undefined4 g_nextScreen>], 1
         405fea  mov al, 1
         405fec  pop esi
         405fed  ret
