; void CGameModule::ShowQuestion(bool p_show)
=== B 4207f0 (A 0x421300 ('void CGameModule::ShowQuestion(bool p_show)', 'game/gamemodule.cpp', 'FUNCTION'))
         4207f0  push -1
         4207f2  push <b4e5d53>
         4207f7  mov eax, fs:[0]
         4207fd  push eax
         4207fe  mov fs:[0], esp
         420805  sub esp, 0x24
         420808  mov al, b.[esp + 0x34]
         42080c  push esi
         42080d  mov esi, ecx
         42080f  test al, al
         420811  mov [esp + 4], esi
         420815  je L420b0a
         42081b  push ebx
         42081c  push ebp
         42081d  push edi
         42081e  push 0x198
         420823  call <??2@YAPAXI@Z>
         420828  add esp, 4
         42082b  mov [esp + 0x44], eax
         42082f  xor edi, edi
         420831  cmp eax, edi
         420833  mov [esp + 0x3c], edi
         420837  je L42085b
         420839  push <static MESize2 g_textSizeLarge>
         42083e  push <static MESize2 g_textSizeSmall>
         420843  push 'Media\\textures\\Font_Shadow.bmp'
         420848  push 'textbox_ii_alpha.bmp'
         42084d  push 'textbox_ii.bmp'
         420852  mov ecx, eax
         420854  call <CTextBoxControl::CTextBoxControl>
         420859  mov edi, eax
L42085b: 42085b  mov eax, [esi + 0x1c]
         42085e  add esi, 0x1c
         420861  cmp eax, edi
         420863  mov [esp + 0x3c], 0xffffffff
         42086b  je L42087d
         42086d  mov ecx, esi
         42086f  call <MERefPtr<MEReferencable>::Clear>
         420874  mov ecx, esi
         420876  mov [esi], edi
         420878  call <void CRefHolder::AddRefHolder>
L42087d: 42087d  mov eax, [esi]
         42087f  mov ecx, [<static MEColor g_textColorLight>]
         420885  mov ebx, 1
         42088a  push 0x2716
         42088f  mov [eax + 0x139], ecx
         420895  mov edx, [<static MEColor g_textColorLight>]
         42089b  mov [eax + 0x13d], edx
         4208a1  mov eax, [esi]
         4208a3  mov b.[eax + 0x160], bl
         4208a9  mov ecx, [<b521998>]
         4208af  mov [eax + 0x161], ecx
         4208b5  mov eax, [esi]
         4208b7  fld [{-0.003}]
         4208bd  fstp [eax + 0x124]
         4208c3  mov eax, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         4208c8  mov ecx, [esi]
         4208ca  mov edx, [eax + 0x28]
         4208cd  mov ebp, [eax + 0x20]
         4208d0  mov edi, [eax + 0x1c]
         4208d3  sub edx, ebp
         4208d5  mov [esp + 0x48], edx
         4208d9  mov edx, [eax + 0x24]
         4208dc  fild [esp + 0x48]
         4208e0  sub edx, edi
         4208e2  mov eax, [<static const float g_border>]
         4208e7  mov [esp + 0x48], edx
         4208eb  mov [esp + 0x18], eax
         4208ef  fidiv [esp + 0x48]
         4208f3  mov edx, eax
         4208f5  fdivr [{0.009375}]
         4208fb  mov [ecx + 0xcc], edx
         420901  fstp [esp + 0x1c]
         420905  mov eax, [esp + 0x1c]
         420909  mov [ecx + 0xd0], eax
         42090f  mov ecx, <CStringTable g_stringTable; // name guessed>
         420914  call <const char* CStringTable::GetString>
         420919  mov cl, b.[esp + 0x44]
         42091d  push 0
         42091f  mov b.[esp + 0x18], cl
         420923  lea ecx, [esp + 0x18]
         420927  mov ebp, eax
         420929  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         42092e  mov edi, ebp
         420930  or ecx, 0xffffffff
         420933  xor eax, eax
         420935  repne scasb al, b.es:[edi]
         420937  not ecx
         420939  dec ecx
         42093a  push ecx
         42093b  push ebp
         42093c  lea ecx, [esp + 0x1c]
         420940  call <?assign@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@Q>
         420945  mov ecx, [esi]
         420947  lea edx, [esp + 0x14]
         42094b  push ebx
         42094c  push edx
         42094d  mov [esp + 0x44], ebx
         420951  call <void CTextBoxControl::SetTitle>
         420956  push ebx
         420957  lea ecx, [esp + 0x18]
         42095b  mov [esp + 0x40], 0xffffffff
         420963  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         420968  mov ecx, [esi]
         42096a  push ebx
         42096b  push 2
         42096d  push 0x3e99999a
         420972  call <void CTextBoxControl::AddColumn>
         420977  mov ecx, [esi]
         420979  push ebx
         42097a  push <static MEColor g_textColor>
         42097f  push <static MEColor g_textColor>
         420984  call <void CTextBoxControl::AddRow>
         420989  mov ecx, [esi]
         42098b  push ebx
         42098c  push <static MEColor g_textColor>
         420991  push <static MEColor g_textColor>
         420996  call <void CTextBoxControl::AddRow>
         42099b  push 2
         42099d  mov ecx, <CStringTable g_stringTable; // name guessed>
         4209a2  call <const char* CStringTable::GetString>
         4209a7  mov ebp, eax
         4209a9  mov al, b.[esp + 0x44]
         4209ad  push 0
         4209af  lea ecx, [esp + 0x18]
         4209b3  mov b.[esp + 0x18], al
         4209b7  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         4209bc  mov edi, ebp
         4209be  or ecx, 0xffffffff
         4209c1  xor eax, eax
         4209c3  repne scasb al, b.es:[edi]
         4209c5  not ecx
         4209c7  dec ecx
         4209c8  push ecx
         4209c9  push ebp
         4209ca  lea ecx, [esp + 0x1c]
         4209ce  call <?assign@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@Q>
         4209d3  mov ecx, [esi]
         4209d5  lea edx, [esp + 0x14]
         4209d9  push edx
         4209da  push 0
         4209dc  push 0
         4209de  mov [esp + 0x48], 2
         4209e6  call <void CTextBoxControl::SetCell>
         4209eb  push ebx
         4209ec  lea ecx, [esp + 0x18]
         4209f0  mov [esp + 0x40], 0xffffffff
         4209f8  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         4209fd  push 3
         4209ff  mov ecx, <CStringTable g_stringTable; // name guessed>
         420a04  call <const char* CStringTable::GetString>
         420a09  mov ebp, eax
         420a0b  mov al, b.[esp + 0x44]
         420a0f  push 0
         420a11  lea ecx, [esp + 0x18]
         420a15  mov b.[esp + 0x18], al
         420a19  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         420a1e  mov edi, ebp
         420a20  or ecx, 0xffffffff
         420a23  xor eax, eax
         420a25  repne scasb al, b.es:[edi]
         420a27  not ecx
         420a29  dec ecx
         420a2a  push ecx
         420a2b  push ebp
         420a2c  lea ecx, [esp + 0x1c]
         420a30  call <?assign@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@Q>
         420a35  mov ecx, [esi]
         420a37  lea edx, [esp + 0x14]
         420a3b  push edx
         420a3c  push ebx
         420a3d  push 0
         420a3f  mov [esp + 0x48], 3
         420a47  call <void CTextBoxControl::SetCell>
         420a4c  push ebx
         420a4d  lea ecx, [esp + 0x18]
         420a51  mov [esp + 0x40], 0xffffffff
         420a59  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         420a5e  mov ecx, [esi]
         420a60  push ebx
         420a61  call <void CTextBoxControl::SetHighlight>
         420a66  mov edi, [esi]
         420a68  lea eax, [esp + 0x24]
         420a6c  push eax
         420a6d  mov ecx, edi
         420a6f  call <MEVector2 CTextBoxControl::GetSize>
         420a74  fld [{1}]
         420a7a  fsub [eax + 4]
         420a7d  lea ecx, [esp + 0x2c]
         420a81  push ecx
         420a82  mov ecx, edi
         420a84  fmul [{0.5}]
         420a8a  fstp [esp + 0x48]
         420a8e  call <MEVector2 CTextBoxControl::GetSize>
         420a93  fld [{1}]
         420a99  fsub [eax]
         420a9b  fmul [{0.5}]
         420aa1  mov eax, [esi]
         420aa3  mov edx, [esp + 0x44]
         420aa7  fstp [esp + 0x14]
         420aab  mov ecx, [esp + 0x14]
         420aaf  mov b.[eax + 0xb0], bl
         420ab5  mov [eax + 0xa8], ecx
         420abb  mov [eax + 0xac], edx
         420ac1  mov ecx, [esi]
         420ac3  push ebx
         420ac4  mov [esp + 0x1c], edx
         420ac8  call <void CTextBoxControl::SetRealTime>
         420acd  mov eax, [esi]
         420acf  mov ecx, [<MEWorld* g_world; // name guessed>]
         420ad5  push eax
         420ad6  call <void MEContainerControl::AddChild>
         420adb  mov ecx, [<MEAudioManager* g_audioManager>]
         420ae1  test ecx, ecx
         420ae3  je L420aeb
         420ae5  push ebx
         420ae6  call <void MEAudioManager::SetMute>
L420aeb: 420aeb  mov eax, [esp + 0x10]
         420aef  pop edi
         420af0  pop ebp
         420af1  mov b.[eax + 4], bl
         420af4  mov b.[eax + 7], bl
         420af7  pop ebx
         420af8  pop esi
         420af9  mov ecx, [esp + 0x24]
         420afd  mov fs:[0], ecx
         420b04  add esp, 0x30
         420b07  ret 4
L420b0a: 420b0a  mov ecx, [esi + 0x1c]
         420b0d  test ecx, ecx
         420b0f  je L420b37
         420b11  mov edx, [ecx]
         420b13  call [edx + 4]
         420b16  mov ecx, [esi + 0x1c]
         420b19  test ecx, ecx
         420b1b  je L420b37
         420b1d  mov eax, [ecx + 4]
         420b20  dec eax
         420b21  mov [ecx + 4], eax
         420b24  jne L420b30
         420b26  test ecx, ecx
         420b28  je L420b30
         420b2a  mov eax, [ecx]
         420b2c  push 1
         420b2e  call [eax]
L420b30: 420b30  mov [esi + 0x1c], 0
L420b37: 420b37  mov ecx, [<MEAudioManager* g_audioManager>]
         420b3d  test ecx, ecx
         420b3f  je L420b48
         420b41  push 0
         420b43  call <void MEAudioManager::SetMute>
L420b48: 420b48  mov ecx, [esp + 0x28]
         420b4c  mov b.[esi + 4], 0
         420b50  mov b.[esi + 7], 0
         420b54  pop esi
         420b55  mov fs:[0], ecx
         420b5c  add esp, 0x30
         420b5f  ret 4
