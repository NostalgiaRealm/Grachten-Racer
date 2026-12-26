; int CGrachtenApp::ExitInstance()
=== B 405d30 (A 0x405750 ('int CGrachtenApp::ExitInstance()', 'game/grachtenapp.cpp', 'FUNCTION'))
         405d30  push esi
         405d31  mov esi, ecx
         405d33  push 0
         405d35  call <void CGrachtenApp::OpenScreen>
         405d3a  mov ecx, <CObjectList g_objectList>
         405d3f  call <void CObjectList::Reset>
         405d44  call <void DeleteGameInfo>
         405d49  mov ecx, [esi + 0x160]
         405d4f  test ecx, ecx
         405d51  je L405d59
         405d53  mov eax, [ecx]
         405d55  push 1
         405d57  call [eax]
L405d59: 405d59  mov [esi + 0x160], 0
         405d63  call <void MEShutdown3D>
         405d68  call <void MEDeleteAudioManager>
         405d6d  mov ecx, [<MEMouse* g_mouse>]
         405d73  test ecx, ecx
         405d75  je L405d7e
         405d77  mov edx, [ecx]
         405d79  push 0
         405d7b  call [edx + 0xc]
L405d7e: 405d7e  mov ecx, [<MEJoystick* g_joystick>]
         405d84  test ecx, ecx
         405d86  je L405d8f
         405d88  mov eax, [ecx]
         405d8a  push 0
         405d8c  call [eax + 0xc]
L405d8f: 405d8f  mov ecx, [<MEKeyboard* g_keyboard>]
         405d95  test ecx, ecx
         405d97  je L405da0
         405d99  mov edx, [ecx]
         405d9b  push 0
         405d9d  call [edx + 0xc]
L405da0: 405da0  push edi
         405da1  push '\\DeSchippersVanDeKameleon.cfg'
         405da6  lea ecx, [esi + 0xf8]
         405dac  call <bool CGameConfig::Save>
         405db1  mov eax, [esi + 0xe8]
         405db7  lea edi, [esi + 0xe4]
         405dbd  test eax, eax
         405dbf  je L405de5
         405dc1  mov ecx, [edi + 8]
         405dc4  sub ecx, eax
         405dc6  test ecx, 0xfffffffc
         405dcc  je L405de5
         405dce  mov ecx, edi
         405dd0  call <void CHighScores::Sort>
         405dd5  push edi
         405dd6  push 0
         405dd8  push '\\highscore.iff'
         405ddd  call <bool SaveHighScores>
         405de2  add esp, 0xc
L405de5: 405de5  mov ecx, [esi + 0xd8]
         405deb  lea eax, [esi + 0xd4]
         405df1  test ecx, ecx
         405df3  pop edi
         405df4  je L405e13
         405df6  mov edx, [eax + 8]
         405df9  sub edx, ecx
         405dfb  test edx, 0xffffffe0
         405e01  je L405e13
         405e03  push eax
         405e04  push 0
         405e06  push '\\profile.iff'
         405e0b  call <bool SaveProfiles>
         405e10  add esp, 0xc
L405e13: 405e13  mov eax, [esi + 0x170]
         405e19  push eax
         405e1a  push 2
         405e1c  call <void MESetVolume>
         405e21  mov cl, b.[esi + 0x174]
         405e27  push ecx
         405e28  push 2
         405e2a  call <void MESetMuted>
         405e2f  add esp, 0x10
         405e32  call <void MEShutdown>
         405e37  mov ecx, [esi + 0x1c]
         405e3a  test ecx, ecx
         405e3c  je L405e45
         405e3e  mov edx, [ecx]
         405e40  push 1
         405e42  call [edx + 4]
L405e45: 405e45  mov eax, [esi + 0x178]
         405e4b  mov [esi + 0x1c], 0
         405e52  test eax, eax
         405e54  je L405e67
         405e56  push eax
         405e57  call [<CloseHandle>]
         405e5d  mov [esi + 0x178], 0
L405e67: 405e67  call <void ClearMenuHistory>
         405e6c  xor eax, eax
         405e6e  pop esi
         405e6f  ret
