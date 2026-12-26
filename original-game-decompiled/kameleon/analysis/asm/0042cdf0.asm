; void CAwardModule::Open()
=== B 42cdf0 (A 0x42ddd0 ('void CAwardModule::Open()', 'game/awardmodule.cpp', 'FUNCTION'))
         42cdf0  push -1
         42cdf2  push <b4e6be1>
         42cdf7  mov eax, fs:[0]
         42cdfd  push eax
         42cdfe  mov fs:[0], esp
         42ce05  sub esp, 0xac
         42ce0b  push ebx
         42ce0c  push ebp
         42ce0d  push esi
         42ce0e  mov esi, ecx
         42ce10  push edi
         42ce11  xor ebx, ebx
         42ce13  push 0xe4
         42ce18  mov [esp + 0x60], esi
         42ce1c  xor edi, edi
         42ce1e  mov [esp + 0x28], ebx
         42ce22  mov [esi + 0x48], 1
         42ce29  call <??2@YAPAXI@Z>
         42ce2e  add esp, 4
         42ce31  mov [esp + 0x10], eax
         42ce35  cmp eax, edi
         42ce37  mov [esp + 0xc4], edi
         42ce3e  je L42ce49
         42ce40  mov ecx, eax
         42ce42  call <MEWorld::MEWorld>
         42ce47  mov edi, eax
L42ce49: 42ce49  mov ecx, [<MEWorld* g_world; // name guessed>]
         42ce4f  or ebp, 0xffffffff
         42ce52  cmp ecx, edi
         42ce54  mov [esp + 0xc4], ebp
         42ce5b  je L42ce76
         42ce5d  test ecx, ecx
         42ce5f  je L42ce66
         42ce61  call <int MEReferencable::ReleaseCount>
L42ce66: 42ce66  mov ecx, <MEWorld* g_world; // name guessed>
         42ce6b  mov [<MEWorld* g_world; // name guessed>], edi
         42ce71  call <void CRefHolder::AddRefHolder>
L42ce76: 42ce76  push 0xd4
         42ce7b  mov [esi + 0x10], 0x3f860a92
         42ce82  call <??2@YAPAXI@Z>
         42ce87  add esp, 4
         42ce8a  mov [esp + 0x10], eax
         42ce8e  test eax, eax
         42ce90  mov [esp + 0xc4], 1
         42ce9b  je L42cea8
         42ce9d  mov ecx, eax
         42ce9f  call <CShutterControl::CShutterControl>
         42cea4  mov edi, eax
         42cea6  jmp L42ceaa
L42cea8: 42cea8  xor edi, edi
L42ceaa: 42ceaa  mov ecx, [esi + 4]
         42cead  add esi, 4
         42ceb0  cmp ecx, edi
         42ceb2  mov [esp + 0xc4], ebp
         42ceb9  je L42ced3
         42cebb  test ecx, ecx
         42cebd  je L42ceca
         42cebf  call <int MEReferencable::ReleaseCount>
         42cec4  mov [esi], 0
L42ceca: 42ceca  mov ecx, esi
         42cecc  mov [esi], edi
         42cece  call <void CRefHolder::AddRefHolder>
L42ced3: 42ced3  mov esi, [esi]
         42ced5  mov ecx, [<MEWorld* g_world; // name guessed>]
         42cedb  push esi
         42cedc  call <void MEContainerControl::AddChild>
         42cee1  push 'MEDIA\\AWARDSCREEN\\FRONT.BMP'
         42cee6  lea ecx, [esp + 0x38]
         42ceea  call <??0CString@@QAE@PBD@Z>
         42ceef  push ecx
         42cef0  lea eax, [esp + 0x38]
         42cef4  mov edi, 2
         42cef9  mov ecx, esp
         42cefb  mov [esp + 0x14], esp
         42ceff  push eax
         42cf00  mov [esp + 0xcc], edi
         42cf07  call <??0CString@@QAE@ABV0@@Z>
         42cf0c  lea ecx, [esp + 0x14]
         42cf10  push ecx
         42cf11  call <CString MENormalizeName>
         42cf16  add esp, 8
         42cf19  push eax
         42cf1a  lea ecx, [esp + 0x38]
         42cf1e  mov b.[esp + 0xc8], 3
         42cf26  call <??4CString@@QAEABV0@ABV0@@Z>
         42cf2b  lea ecx, [esp + 0x10]
         42cf2f  mov b.[esp + 0xc4], 2
         42cf37  call <??1CString@@QAE@XZ>
         42cf3c  push ecx
         42cf3d  lea edx, [esp + 0x38]
         42cf41  mov ecx, esp
         42cf43  mov [esp + 0x14], esp
         42cf47  push edx
         42cf48  call <??0CString@@QAE@ABV0@@Z>
         42cf4d  lea eax, [esp + 0x14]
         42cf51  push eax
         42cf52  call <CString MEGetFolder>
         42cf57  add esp, 8
         42cf5a  mov eax, [eax]
         42cf5c  mov ecx, <CString MEMaterial::s_textureFolder>
         42cf61  push eax
         42cf62  mov b.[esp + 0xc8], 4
         42cf6a  call <??4CString@@QAEABV0@PBD@Z>
         42cf6f  lea ecx, [esp + 0x10]
         42cf73  mov b.[esp + 0xc4], 2
         42cf7b  call <??1CString@@QAE@XZ>
         42cf80  push 0x1c4
         42cf85  call <??2@YAPAXI@Z>
         42cf8a  mov esi, eax
         42cf8c  add esp, 4
         42cf8f  mov [esp + 0x4c], esi
         42cf93  test esi, esi
         42cf95  mov b.[esp + 0xc4], 5
         42cf9d  je L42cfe1
         42cf9f  push 0
         42cfa1  push ecx
         42cfa2  lea edx, [esp + 0x3c]
         42cfa6  mov ecx, esp
         42cfa8  mov [esp + 0x2c], esp
         42cfac  push edx
         42cfad  call <??0CString@@QAE@ABV0@@Z>
         42cfb2  lea eax, [esp + 0x18]
         42cfb6  push eax
         42cfb7  call <CString MEGetFileName>
         42cfbc  mov ebx, 1
         42cfc1  add esp, 8
         42cfc4  mov [esp + 0x28], ebx
         42cfc8  mov ecx, eax
         42cfca  mov b.[esp + 0xc8], 6
         42cfd2  call <void* CMenuControlHolder::Get>
         42cfd7  push eax
         42cfd8  mov ecx, esi
         42cfda  call <MESkyBoxControl::MESkyBoxControl>
         42cfdf  jmp L42cfe3
L42cfe1: 42cfe1  xor eax, eax
L42cfe3: 42cfe3  mov ecx, [<MEWorld* g_world; // name guessed>]
         42cfe9  push eax
         42cfea  mov [esp + 0xc8], 7
         42cff5  call <void MEContainerControl::AddChild>
         42cffa  test bl, 1
         42cffd  mov [esp + 0xc4], edi
         42d004  je L42d00f
         42d006  lea ecx, [esp + 0x10]
         42d00a  call <??1CString@@QAE@XZ>
L42d00f: 42d00f  push 0xa8
         42d014  call <??2@YAPAXI@Z>
         42d019  mov esi, eax
         42d01b  add esp, 4
         42d01e  mov [esp + 0x10], esi
         42d022  test esi, esi
         42d024  mov b.[esp + 0xc4], 8
         42d02c  je L42d095
         42d02e  mov edi, [<MEColor g_colorWhite>]
         42d034  push 0
         42d036  push 0x3f4ccccd
         42d03b  push edi
         42d03c  mov ecx, esi
         42d03e  call <MELightControl::MELightControl>
         42d043  mov bl, 9
         42d045  push 0x14
         42d047  mov b.[esp + 0xc8], bl
         42d04e  mov [esi], <class MEAmbientLightControl : public MELightControl {>
         42d054  call <??2@YAPAXI@Z>
         42d059  add esp, 4
         42d05c  mov [esp + 0x24], eax
         42d060  test eax, eax
         42d062  mov b.[esp + 0xc4], 0xa
         42d06a  je L42d07c
         42d06c  push esi
         42d06d  push 0x3f4ccccd
         42d072  push edi
         42d073  mov ecx, eax
         42d075  call <MEAmbientLight::MEAmbientLight>
         42d07a  jmp L42d07e
L42d07c: 42d07c  xor eax, eax
L42d07e: 42d07e  push eax
         42d07f  mov ecx, esi
         42d081  mov b.[esp + 0xc8], bl
         42d088  mov [esi + 0xa0], eax
         42d08e  call <void MEControl::AddOwnLight>
         42d093  jmp L42d097
L42d095: 42d095  xor esi, esi
L42d097: 42d097  mov ecx, [<MEWorld* g_world; // name guessed>]
         42d09d  push esi
         42d09e  mov b.[esp + 0xc8], 2
         42d0a6  call <void MEContainerControl::AddChild>
         42d0ab  push 0xa8
         42d0b0  call <??2@YAPAXI@Z>
         42d0b5  mov esi, eax
         42d0b7  add esp, 4
         42d0ba  mov [esp + 0x10], esi
         42d0be  test esi, esi
         42d0c0  mov b.[esp + 0xc4], 0xb
         42d0c8  je L42d0fe
         42d0ca  push 0
         42d0cc  sub esp, 0xc
         42d0cf  mov ecx, esp
         42d0d1  mov [esp + 0x34], esp
         42d0d5  push 0xbf2f98d9
         42d0da  push 0x3f04cc57
         42d0df  push 0x3f02a359
         42d0e4  call <CThreeDwords::CThreeDwords>
         42d0e9  mov ecx, [<MEColor g_colorWhite>]
         42d0ef  push 0x3f000000
         42d0f4  push ecx
         42d0f5  mov ecx, esi
         42d0f7  call <MEDirectionalLightControl::MEDirectionalLightControl>
         42d0fc  jmp L42d100
L42d0fe: 42d0fe  xor eax, eax
L42d100: 42d100  mov ecx, [<MEWorld* g_world; // name guessed>]
         42d106  push eax
         42d107  mov b.[esp + 0xc8], 2
         42d10f  call <void MEContainerControl::AddChild>
         42d114  push 0xb8
         42d119  call <??2@YAPAXI@Z>
         42d11e  mov ebx, eax
         42d120  add esp, 4
         42d123  mov [esp + 0x10], ebx
         42d127  test ebx, ebx
         42d129  mov b.[esp + 0xc4], 0xc
         42d131  je L42d177
         42d133  lea edx, [esp + 0x28]
         42d137  push 'Media/AwardScreen/victorystand.meo'
         42d13c  push edx
         42d13d  lea ecx, [esp + 0x70]
         42d141  mov [esp + 0x30], 0
         42d149  mov [esp + 0x34], 0
         42d151  mov [esp + 0x38], 0
         42d159  call <METransform::METransform>
         42d15e  sub esp, 0x30
         42d161  mov ecx, 0xc
         42d166  mov esi, eax
         42d168  mov edi, esp
         42d16a  rep movsd es:[edi], [esi]
         42d16c  mov ecx, ebx
         42d16e  call <MEModelControl::MEModelControl>
         42d173  mov ebx, eax
         42d175  jmp L42d179
L42d177: 42d177  xor ebx, ebx
L42d179: 42d179  mov ecx, [<MEWorld* g_world; // name guessed>]
         42d17f  push ebx
         42d180  mov b.[esp + 0xc8], 2
         42d188  call <void MEContainerControl::AddChild>
         42d18d  mov eax, [<_afxPchNil>]
         42d192  mov [esp + 0x20], eax
         42d196  mov eax, [<b520f7c>]
         42d19b  mov b.[esp + 0xc4], 0xd
         42d1a3  cmp eax, 5
         42d1a6  ja L42d1ff
         42d1a8  jmp [eax*4 + L42dbb8]
         42d1af  push 'VICTORYSTAND2_german.bmp'
         42d1b4  lea ecx, [esp + 0x24]
         42d1b8  call <??4CString@@QAEABV0@PBD@Z>
         42d1bd  jmp L42d20c
         42d1bf  push 'VICTORYSTAND2_french.bmp'
         42d1c4  lea ecx, [esp + 0x24]
         42d1c8  call <??4CString@@QAEABV0@PBD@Z>
         42d1cd  jmp L42d20c
         42d1cf  push 'VICTORYSTAND2_italian.bmp'
         42d1d4  lea ecx, [esp + 0x24]
         42d1d8  call <??4CString@@QAEABV0@PBD@Z>
         42d1dd  jmp L42d20c
         42d1df  push 'VICTORYSTAND2_spanish.bmp'
         42d1e4  lea ecx, [esp + 0x24]
         42d1e8  call <??4CString@@QAEABV0@PBD@Z>
         42d1ed  jmp L42d20c
         42d1ef  push 'VICTORYSTAND2_english.bmp'
         42d1f4  lea ecx, [esp + 0x24]
         42d1f8  call <??4CString@@QAEABV0@PBD@Z>
         42d1fd  jmp L42d20c
L42d1ff: 42d1ff  push 'Unknown language setting in registry\n'
         42d204  call <void MEDebugPrint>
         42d209  add esp, 4
L42d20c: 42d20c  mov ecx, [esp + 0x20]
         42d210  mov eax, [ecx - 8]
         42d213  test eax, eax
         42d215  je L42d4c4
         42d21b  push ecx
         42d21c  mov esi, esp
         42d21e  mov [esp + 0x14], esp
         42d222  push ecx
         42d223  mov ecx, esp
         42d225  mov [esp + 0x18], esp
         42d229  push 'MEDIA\\AWARDSCREEN\\FRONT.BMP'
         42d22e  call <??0CString@@QAE@PBD@Z>
         42d233  push esi
         42d234  call <CString MENormalizeName>
         42d239  add esp, 8
         42d23c  lea edx, [esp + 0x14]
         42d240  push edx
         42d241  call <CString MEGetFolder>
         42d246  add esp, 8
         42d249  mov eax, [eax]
         42d24b  mov ecx, <CString MEMaterial::s_textureFolder>
         42d250  push eax
         42d251  mov b.[esp + 0xc8], 0xe
         42d259  call <??4CString@@QAEABV0@PBD@Z>
         42d25e  lea ecx, [esp + 0x10]
         42d262  mov b.[esp + 0xc4], 0xd
         42d26a  call <??1CString@@QAE@XZ>
         42d26f  xor edi, edi
         42d271  xor ebp, ebp
L42d273: 42d273  lea eax, [esp + 0x60]
         42d277  mov ecx, ebx
         42d279  push eax
         42d27a  call <MERefPtr<MEModel> GetModel>
         42d27f  mov eax, [eax]
         42d281  mov ecx, [eax + 0x18]
         42d284  cmp ecx, edi
         42d286  jne L42d28c
         42d288  xor eax, eax
         42d28a  jmp L42d294
L42d28c: 42d28c  mov eax, [eax + 0x1c]
         42d28f  sub eax, ecx
         42d291  sar eax, 2
L42d294: 42d294  mov ecx, [esp + 0x60]
         42d298  cmp ebp, eax
         42d29a  setl b.[esp + 0x1f]
         42d29f  cmp ecx, edi
         42d2a1  je L42d2ac
         42d2a3  call <int MEReferencable::ReleaseCount>
         42d2a8  mov [esp + 0x60], edi
L42d2ac: 42d2ac  mov al, b.[esp + 0x1f]
         42d2b0  test al, al
         42d2b2  je L42d4c4
         42d2b8  lea ecx, [esp + 0x64]
         42d2bc  push ecx
         42d2bd  mov ecx, ebx
         42d2bf  call <MERefPtr<MEModel> GetModel>
         42d2c4  mov eax, [eax]
         42d2c6  mov ecx, [esp + 0x64]
         42d2ca  cmp ecx, edi
         42d2cc  mov eax, [eax + 0x18]
         42d2cf  mov eax, [eax + ebp*4]
         42d2d2  mov esi, [eax + 0x10]
         42d2d5  je L42d2e0
         42d2d7  call <int MEReferencable::ReleaseCount>
         42d2dc  mov [esp + 0x64], edi
L42d2e0: 42d2e0  push ecx
         42d2e1  lea edx, [esi + 0x20]
         42d2e4  mov ecx, esp
         42d2e6  mov [esp + 0x2c], esp
         42d2ea  push edx
         42d2eb  call <??0CString@@QAE@ABV0@@Z>
         42d2f0  lea eax, [esp + 0x14]
         42d2f4  push eax
         42d2f5  call <CString MEGetFileName>
         42d2fa  mov ecx, [esp + 0x18]
         42d2fe  push 'VICTORYSTAND2.bmp'
         42d303  push ecx
         42d304  mov b.[esp + 0xd4], 0xf
         42d30c  call <__mbsicmp>
         42d311  add esp, 0x10
         42d314  test eax, eax
         42d316  jne L42d4ab
         42d31c  lea ecx, [esp + 0x68]
         42d320  call <MEMaterial::MEMaterial>
         42d325  mov ecx, [esi + 0x10]
         42d328  mov edx, [esi + 8]
         42d32b  mov eax, [esi + 0xc]
         42d32e  mov [esp + 0x78], ecx
         42d332  mov cl, b.[esi + 0x1c]
         42d335  mov [esp + 0x70], edx
         42d339  mov edx, [esi + 0x14]
         42d33c  mov [esp + 0x74], eax
         42d340  mov eax, [esi + 0x18]
         42d343  mov b.[esp + 0x84], cl
         42d34a  lea ecx, [esp + 0x20]
         42d34e  mov [esp + 0x7c], edx
         42d352  mov dl, b.[esi + 0x1d]
         42d355  mov [esp + 0x80], eax
         42d35c  mov al, b.[esi + 0x1e]
         42d35f  push ecx
         42d360  lea ecx, [esp + 0x8c]
         42d367  mov b.[esp + 0xc8], 0x10
         42d36f  mov b.[esp + 0x89], dl
         42d376  mov b.[esp + 0x8a], al
         42d37d  call <??4CString@@QAEABV0@ABV0@@Z>
         42d382  lea edx, [esi + 0x24]
         42d385  lea ecx, [esp + 0x8c]
         42d38c  push edx
         42d38d  call <??4CString@@QAEABV0@ABV0@@Z>
         42d392  mov eax, [esi + 0x28]
         42d395  mov ecx, [esi + 0x2c]
         42d398  mov dl, b.[esi + 0x30]
         42d39b  mov [esp + 0x90], eax
         42d3a2  mov eax, [esi + 0x34]
         42d3a5  mov [esp + 0x94], ecx
         42d3ac  mov cl, b.[esi + 0x38]
         42d3af  mov [esp + 0x9c], eax
         42d3b6  mov al, b.[esi + 0x3a]
         42d3b9  mov b.[esp + 0xa0], cl
         42d3c0  mov cl, b.[esi + 0x3b]
         42d3c3  mov b.[esp + 0x98], dl
         42d3ca  mov dl, b.[esi + 0x39]
         42d3cd  mov b.[esp + 0xa2], al
         42d3d4  mov al, b.[esi + 0x40]
         42d3d7  mov b.[esp + 0xa3], cl
         42d3de  mov ecx, [esi + 0x44]
         42d3e1  mov b.[esp + 0xa1], dl
         42d3e8  mov edx, [esi + 0x3c]
         42d3eb  mov b.[esp + 0xa8], al
         42d3f2  mov [esp + 0xac], ecx
         42d3f9  lea eax, [esp + 0x68]
         42d3fd  mov [esp + 0xa4], edx
         42d404  mov edx, [esi + 0x48]
         42d407  lea ecx, [esp + 0x24]
         42d40b  push eax
         42d40c  push ecx
         42d40d  mov [esp + 0xb8], edx
         42d414  call <MERefPtr<MEReferencable> MELoadMaterial>
         42d419  add esp, 8
         42d41c  mov edi, eax
         42d41e  lea edx, [esp + 0x4c]
         42d422  mov ecx, ebx
         42d424  push edx
         42d425  mov b.[esp + 0xc8], 0x11
         42d42d  call <MERefPtr<MEModel> GetModel>
         42d432  mov eax, [eax]
         42d434  mov b.[esp + 0xc4], 0x12
         42d43c  mov eax, [eax + 0x18]
         42d43f  mov eax, [eax + ebp*4]
         42d442  mov ecx, [eax + 0x10]
         42d445  lea esi, [eax + 0x10]
         42d448  cmp ecx, [edi]
         42d44a  je L42d466
         42d44c  test ecx, ecx
         42d44e  je L42d45b
         42d450  call <int MEReferencable::ReleaseCount>
         42d455  mov [esi], 0
L42d45b: 42d45b  mov eax, [edi]
         42d45d  mov ecx, esi
         42d45f  mov [esi], eax
         42d461  call <void CRefHolder::AddRefHolder>
L42d466: 42d466  mov ecx, [esp + 0x4c]
         42d46a  xor esi, esi
         42d46c  cmp ecx, esi
         42d46e  mov b.[esp + 0xc4], 0x11
         42d476  je L42d481
         42d478  call <int MEReferencable::ReleaseCount>
         42d47d  mov [esp + 0x4c], esi
L42d481: 42d481  mov ecx, [esp + 0x24]
         42d485  mov b.[esp + 0xc4], 0x10
         42d48d  cmp ecx, esi
         42d48f  je L42d49a
         42d491  call <int MEReferencable::ReleaseCount>
         42d496  mov [esp + 0x24], esi
L42d49a: 42d49a  lea ecx, [esp + 0x68]
         42d49e  mov b.[esp + 0xc4], 0xf
         42d4a6  call <MEMaterial::~MEMaterial>
L42d4ab: 42d4ab  lea ecx, [esp + 0x10]
         42d4af  mov b.[esp + 0xc4], 0xd
         42d4b7  call <??1CString@@QAE@XZ>
         42d4bc  inc ebp
         42d4bd  xor edi, edi
         42d4bf  jmp L42d273
L42d4c4: 42d4c4  push 0xac
         42d4c9  call <??2@YAPAXI@Z>
         42d4ce  add esp, 4
         42d4d1  mov [esp + 0x28], eax
         42d4d5  test eax, eax
         42d4d7  mov b.[esp + 0xc4], 0x13
         42d4df  je L42d4ee
         42d4e1  push 0
         42d4e3  mov ecx, eax
         42d4e5  call <MECameraControl::MECameraControl>
         42d4ea  mov ebx, eax
         42d4ec  jmp L42d4f0
L42d4ee: 42d4ee  xor ebx, ebx
L42d4f0: 42d4f0  mov edi, [esp + 0x5c]
         42d4f4  mov b.[esp + 0xc4], 0xd
         42d4fc  mov ecx, [edi + 8]
         42d4ff  lea esi, [edi + 8]
         42d502  cmp ecx, ebx
         42d504  je L42d51e
         42d506  test ecx, ecx
         42d508  je L42d515
         42d50a  call <int MEReferencable::ReleaseCount>
         42d50f  mov [esi], 0
L42d515: 42d515  mov ecx, esi
         42d517  mov [esi], ebx
         42d519  call <void CRefHolder::AddRefHolder>
L42d51e: 42d51e  push 'Media/AwardScreen/Camvictorymotion.mes'
         42d523  lea ecx, [esp + 0x3c]
         42d527  call <??0CString@@QAE@PBD@Z>
         42d52c  push ecx
         42d52d  lea edx, [esp + 0x3c]
         42d531  mov ecx, esp
         42d533  mov [esp + 0x2c], esp
         42d537  push edx
         42d538  mov b.[esp + 0xcc], 0x14
         42d540  call <??0CString@@QAE@ABV0@@Z>
         42d545  lea eax, [esp + 0x14]
         42d549  push eax
         42d54a  call <CString MENormalizeName>
         42d54f  add esp, 8
         42d552  push eax
         42d553  lea ecx, [esp + 0x3c]
         42d557  mov b.[esp + 0xc8], 0x15
         42d55f  call <??4CString@@QAEABV0@ABV0@@Z>
         42d564  lea ecx, [esp + 0x10]
         42d568  mov b.[esp + 0xc4], 0x14
         42d570  call <??1CString@@QAE@XZ>
         42d575  push 0x3c
         42d577  call <??2@YAPAXI@Z>
         42d57c  add esp, 4
         42d57f  mov [esp + 0x28], eax
         42d583  test eax, eax
         42d585  mov b.[esp + 0xc4], 0x16
         42d58d  je L42d5a0
         42d58f  mov edx, [esp + 0x38]
         42d593  mov ecx, [esi]
         42d595  push edx
         42d596  push ecx
         42d597  mov ecx, eax
         42d599  call <MESplineNavigator::MESplineNavigator>
         42d59e  jmp L42d5a2
L42d5a0: 42d5a0  xor eax, eax
L42d5a2: 42d5a2  mov [edi + 0x54], eax
         42d5a5  mov b.[eax + 0x38], 0
         42d5a9  mov eax, [edi + 0x54]
         42d5ac  mov b.[esp + 0xc4], 0x14
         42d5b4  mov b.[eax + 0x39], 1
         42d5b8  mov esi, [esi]
         42d5ba  mov ecx, [<MEWorld* g_world; // name guessed>]
         42d5c0  push esi
         42d5c1  call <void MEContainerControl::AddChild>
         42d5c6  mov eax, [<CObjectList g_objectList>]
         42d5cb  push 0x58
         42d5cd  mov [edi + 0x50], eax
         42d5d0  call <??2@YAPAXI@Z>
         42d5d5  add esp, 4
         42d5d8  mov [esp + 0x28], eax
         42d5dc  test eax, eax
         42d5de  mov b.[esp + 0xc4], 0x17
         42d5e6  je L42d5f1
         42d5e8  mov ecx, eax
         42d5ea  call <CScenery::CScenery>
         42d5ef  jmp L42d5f3
L42d5f1: 42d5f1  xor eax, eax
L42d5f3: 42d5f3  push 0x164
         42d5f8  mov b.[esp + 0xc8], 0x14
         42d600  mov [<CObjectList g_objectList>], eax
         42d605  call <??2@YAPAXI@Z>
         42d60a  add esp, 4
         42d60d  mov [esp + 0x28], eax
         42d611  test eax, eax
         42d613  mov b.[esp + 0xc4], 0x18
         42d61b  je L42d628
         42d61d  mov ecx, eax
         42d61f  call <CWaterControl::CWaterControl>
         42d624  mov ebx, eax
         42d626  jmp L42d62a
L42d628: 42d628  xor ebx, ebx
L42d62a: 42d62a  mov ecx, [<CObjectList g_objectList>]
         42d630  mov b.[esp + 0xc4], 0x14
         42d638  lea esi, [ecx + 0x20]
         42d63b  mov ecx, [ecx + 0x20]
         42d63e  cmp ecx, ebx
         42d640  je L42d65a
         42d642  test ecx, ecx
         42d644  je L42d651
         42d646  call <int MEReferencable::ReleaseCount>
         42d64b  mov [esi], 0
L42d651: 42d651  mov ecx, esi
         42d653  mov [esi], ebx
         42d655  call <void CRefHolder::AddRefHolder>
L42d65a: 42d65a  mov edx, [<CObjectList g_objectList>]
         42d660  mov ecx, [edx + 0x20]
         42d663  test ecx, ecx
         42d665  je L42d703
         42d66b  push 1
         42d66d  call <void CWaterControl::SetQuality>
         42d672  mov eax, [<CObjectList g_objectList>]
         42d677  mov eax, [eax + 0x20]
         42d67a  mov [eax + 0xa0], 0x100
         42d684  mov ecx, [<CObjectList g_objectList>]
         42d68a  mov eax, [ecx + 0x20]
         42d68d  mov ecx, 0x28
         42d692  mov [eax + 0xa8], ecx
         42d698  mov edx, [<CObjectList g_objectList>]
         42d69e  mov eax, [edx + 0x20]
         42d6a1  mov [eax + 0xa4], ecx
         42d6a7  mov eax, [<CObjectList g_objectList>]
         42d6ac  mov ecx, [eax + 0x20]
         42d6af  call <void CWaterControl::FillDampingTable>
         42d6b4  fld [edi + 0xc]
         42d6b7  mov ecx, [edi + 0xc]
         42d6ba  mov eax, [<CObjectList g_objectList>]
         42d6bf  fstp [esp + 0x2c]
         42d6c3  fld [edi + 0xc]
         42d6c6  fchs
         42d6c8  fst [esp + 0x10]
         42d6cc  mov edx, [esp + 0x10]
         42d6d0  mov [esp + 0x28], ecx
         42d6d4  fstp [esp + 0x14]
         42d6d8  mov [esp + 0x10], edx
         42d6dc  mov ecx, [eax + 0x20]
         42d6df  lea edx, [esp + 0x28]
         42d6e3  lea eax, [esp + 0x10]
         42d6e7  push edx
         42d6e8  push eax
         42d6e9  call <void CWaterControl::Create>
         42d6ee  mov ecx, [<CObjectList g_objectList>]
         42d6f4  mov eax, [ecx + 0x20]
         42d6f7  mov ecx, [<MEWorld* g_world; // name guessed>]
         42d6fd  push eax
         42d6fe  call <void MEContainerControl::AddChild>
L42d703: 42d703  mov esi, [<a51fc84>]
         42d709  test esi, esi
         42d70b  je L42db5f
         42d711  mov ecx, [<a51fc88>]
         42d717  mov eax, 0x4ec4ec4f
         42d71c  mov edx, ecx
         42d71e  sub edx, esi
         42d720  imul edx
         42d722  sar edx, 4
         42d725  mov eax, edx
         42d727  shr eax, 0x1f
         42d72a  add edx, eax
         42d72c  je L42db5f
         42d732  mov dl, b.[esp + 0x1f]
         42d736  xor edi, edi
         42d738  xor ebx, ebx
         42d73a  mov b.[esp + 0x3c], dl
         42d73e  mov [esp + 0x40], edi
         42d742  mov [esp + 0x44], ebx
         42d746  mov [esp + 0x48], edi
         42d74a  mov b.[esp + 0xc4], 0x19
         42d752  xor ebp, ebp
L42d754: 42d754  test esi, esi
         42d756  je L42d79d
         42d758  sub ecx, esi
         42d75a  mov eax, 0x4ec4ec4f
         42d75f  imul ecx
         42d761  sar edx, 4
         42d764  mov eax, edx
         42d766  shr eax, 0x1f
         42d769  add edx, eax
         42d76b  cmp edi, edx
         42d76d  jae L42d79d
         42d76f  lea edx, [esp + 0x10]
         42d773  lea ecx, [esi + ebp]
         42d776  push edx
         42d777  mov [esp + 0x14], ecx
         42d77b  push 1
         42d77d  push ebx
         42d77e  lea ecx, [esp + 0x48]
         42d782  call <std::vector<char const *,std::allocator<char const *> >::insert>
         42d787  mov ecx, [<a51fc88>]
         42d78d  mov esi, [<a51fc84>]
         42d793  mov ebx, [esp + 0x44]
         42d797  inc edi
         42d798  add ebp, 0x34
         42d79b  jmp L42d754
L42d79d: 42d79d  mov ebp, [esp + 0x40]
         42d7a1  mov eax, ebx
         42d7a3  sub eax, ebp
         42d7a5  and al, 0xfc
         42d7a7  cmp eax, 4
         42d7aa  jle L42d807
         42d7ac  lea esi, [ebx - 4]
         42d7af  cmp ebp, esi
         42d7b1  mov [esp + 0x10], esi
         42d7b5  jae L42d807
L42d7b7: 42d7b7  xor edi, edi
         42d7b9  cmp ebp, esi
         42d7bb  mov eax, ebp
         42d7bd  jae L42d7da
L42d7bf: 42d7bf  mov ecx, [eax + 4]
         42d7c2  mov edx, [eax]
         42d7c4  mov ebx, [ecx + 0x28]
         42d7c7  cmp ebx, [edx + 0x28]
         42d7ca  jle L42d7d3
         42d7cc  mov [eax], ecx
         42d7ce  mov [eax + 4], edx
         42d7d1  mov edi, eax
L42d7d3: 42d7d3  add eax, 4
         42d7d6  cmp eax, esi
         42d7d8  jb L42d7bf
L42d7da: 42d7da  mov esi, edi
         42d7dc  mov edi, [esp + 0x10]
         42d7e0  cmp esi, ebp
         42d7e2  mov eax, esi
         42d7e4  jbe L42d801
L42d7e6: 42d7e6  mov edx, [eax]
         42d7e8  mov ecx, [eax - 4]
         42d7eb  mov ebx, [edx + 0x28]
         42d7ee  cmp ebx, [ecx + 0x28]
         42d7f1  jle L42d7fa
         42d7f3  mov [eax - 4], edx
         42d7f6  mov [eax], ecx
         42d7f8  mov edi, eax
L42d7fa: 42d7fa  add eax, -4
         42d7fd  cmp eax, ebp
         42d7ff  ja L42d7e6
L42d801: 42d801  cmp edi, esi
         42d803  mov ebp, edi
         42d805  jb L42d7b7
L42d807: 42d807  push 0xb8
         42d80c  call <??2@YAPAXI@Z>
         42d811  mov ebx, eax
         42d813  add esp, 4
         42d816  mov [esp + 0x28], ebx
         42d81a  xor ebp, ebp
         42d81c  mov b.[esp + 0xc4], 0x1a
         42d824  cmp ebx, ebp
         42d826  je L42d86e
         42d828  mov ecx, [esp + 0x40]
         42d82c  mov edx, [ecx]
         42d82e  lea ecx, [esp + 0x10]
         42d832  mov eax, [edx + 4]
         42d835  mov eax, [eax + 0x4c]
         42d838  mov [esp + 0x10], ebp
         42d83c  push eax
         42d83d  push ecx
         42d83e  lea ecx, [esp + 0x70]
         42d842  mov [esp + 0x1c], 0x402b851f
         42d84a  mov [esp + 0x20], 0x40333333
         42d852  call <METransform::METransform>
         42d857  sub esp, 0x30
         42d85a  mov ecx, 0xc
         42d85f  mov esi, eax
         42d861  mov edi, esp
         42d863  rep movsd es:[edi], [esi]
         42d865  mov ecx, ebx
         42d867  call <MEModelControl::MEModelControl>
         42d86c  jmp L42d870
L42d86e: 42d86e  xor eax, eax
L42d870: 42d870  mov ecx, [<MEWorld* g_world; // name guessed>]
         42d876  push eax
         42d877  mov b.[esp + 0xc8], 0x19
         42d87f  call <void MEContainerControl::AddChild>
         42d884  push 0xb8
         42d889  call <??2@YAPAXI@Z>
         42d88e  mov ebx, eax
         42d890  add esp, 4
         42d893  mov [esp + 0x28], ebx
         42d897  cmp ebx, ebp
         42d899  mov b.[esp + 0xc4], 0x1b
         42d8a1  je L42d8ec
         42d8a3  mov edx, [esp + 0x40]
         42d8a7  mov eax, [edx]
         42d8a9  lea edx, [esp + 0x10]
         42d8ad  mov ecx, [eax + 4]
         42d8b0  mov eax, [ecx]
         42d8b2  lea ecx, [esp + 0x68]
         42d8b6  push eax
         42d8b7  push edx
         42d8b8  mov [esp + 0x18], 0
         42d8c0  mov [esp + 0x1c], 0
         42d8c8  mov [esp + 0x20], 0xc0000000
         42d8d0  call <METransform::METransform>
         42d8d5  sub esp, 0x30
         42d8d8  mov ecx, 0xc
         42d8dd  mov esi, eax
         42d8df  mov edi, esp
         42d8e1  rep movsd es:[edi], [esi]
         42d8e3  mov ecx, ebx
         42d8e5  call <CFakeFloatingControl::CFakeFloatingControl>
         42d8ea  jmp L42d8ee
L42d8ec: 42d8ec  xor eax, eax
L42d8ee: 42d8ee  mov ecx, [<MEWorld* g_world; // name guessed>]
         42d8f4  push eax
         42d8f5  mov b.[esp + 0xc8], 0x19
         42d8fd  call <void MEContainerControl::AddChild>
         42d902  push 0xb8
         42d907  call <??2@YAPAXI@Z>
         42d90c  mov ebx, eax
         42d90e  add esp, 4
         42d911  mov [esp + 0x28], ebx
         42d915  cmp ebx, ebp
         42d917  mov b.[esp + 0xc4], 0x1c
         42d91f  je L42d96c
         42d921  mov eax, [esp + 0x40]
         42d925  mov ecx, [eax + 4]
         42d928  mov edx, [ecx + 4]
         42d92b  lea ecx, [esp + 0x68]
         42d92f  mov eax, [edx + 0x4c]
         42d932  mov [esp + 0x10], 0xbf88f5c3
         42d93a  push eax
         42d93b  lea eax, [esp + 0x14]
         42d93f  push eax
         42d940  mov [esp + 0x1c], 0x400bf7cf
         42d948  mov [esp + 0x20], 0x40333333
         42d950  call <METransform::METransform>
         42d955  sub esp, 0x30
         42d958  mov ecx, 0xc
         42d95d  mov esi, eax
         42d95f  mov edi, esp
         42d961  rep movsd es:[edi], [esi]
         42d963  mov ecx, ebx
         42d965  call <MEModelControl::MEModelControl>
         42d96a  jmp L42d96e
L42d96c: 42d96c  xor eax, eax
L42d96e: 42d96e  mov ecx, [<MEWorld* g_world; // name guessed>]
         42d974  push eax
         42d975  mov b.[esp + 0xc8], 0x19
         42d97d  call <void MEContainerControl::AddChild>
         42d982  push 0xb8
         42d987  call <??2@YAPAXI@Z>
         42d98c  mov ebx, eax
         42d98e  add esp, 4
         42d991  mov [esp + 0x28], ebx
         42d995  cmp ebx, ebp
         42d997  mov b.[esp + 0xc4], 0x1d
         42d99f  je L42da08
         42d9a1  mov ecx, [esp + 0x40]
         42d9a5  mov edx, [ecx + 4]
         42d9a8  lea ecx, [esp + 0x10]
         42d9ac  mov eax, [edx + 4]
         42d9af  lea edx, [esp + 0x50]
         42d9b3  mov eax, [eax]
         42d9b5  mov [esp + 0x10], 0xc0400000
         42d9bd  push eax
         42d9be  push ecx
         42d9bf  push edx
         42d9c0  lea ecx, [esp + 0x74]
         42d9c4  mov [esp + 0x20], 0
         42d9cc  mov [esp + 0x24], 0xc0000000
         42d9d4  mov [esp + 0x5c], 0x3edf66f3
         42d9dc  mov [esp + 0x60], 0
         42d9e4  mov [esp + 0x64], 0
         42d9ec  call <METransform::METransform>
         42d9f1  sub esp, 0x30
         42d9f4  mov ecx, 0xc
         42d9f9  mov esi, eax
         42d9fb  mov edi, esp
         42d9fd  rep movsd es:[edi], [esi]
         42d9ff  mov ecx, ebx
         42da01  call <CFakeFloatingControl::CFakeFloatingControl>
         42da06  jmp L42da0a
L42da08: 42da08  xor eax, eax
L42da0a: 42da0a  mov ecx, [<MEWorld* g_world; // name guessed>]
         42da10  push eax
         42da11  mov b.[esp + 0xc8], 0x19
         42da19  call <void MEContainerControl::AddChild>
         42da1e  push 0xb8
         42da23  call <??2@YAPAXI@Z>
         42da28  mov ebx, eax
         42da2a  add esp, 4
         42da2d  mov [esp + 0x28], ebx
         42da31  cmp ebx, ebp
         42da33  mov b.[esp + 0xc4], 0x1e
         42da3b  je L42da88
         42da3d  mov eax, [esp + 0x40]
         42da41  mov ecx, [eax + 8]
         42da44  mov edx, [ecx + 4]
         42da47  lea ecx, [esp + 0x68]
         42da4b  mov eax, [edx + 0x4c]
         42da4e  mov [esp + 0x50], 0x3f7d70a4
         42da56  push eax
         42da57  lea eax, [esp + 0x54]
         42da5b  push eax
         42da5c  mov [esp + 0x5c], 0x400c28f6
         42da64  mov [esp + 0x60], 0x4033d70a
         42da6c  call <METransform::METransform>
         42da71  sub esp, 0x30
         42da74  mov ecx, 0xc
         42da79  mov esi, eax
         42da7b  mov edi, esp
         42da7d  rep movsd es:[edi], [esi]
         42da7f  mov ecx, ebx
         42da81  call <MEModelControl::MEModelControl>
         42da86  jmp L42da8a
L42da88: 42da88  xor eax, eax
L42da8a: 42da8a  mov ecx, [<MEWorld* g_world; // name guessed>]
         42da90  push eax
         42da91  mov b.[esp + 0xc8], 0x19
         42da99  call <void MEContainerControl::AddChild>
         42da9e  push 0xb8
         42daa3  call <??2@YAPAXI@Z>
         42daa8  mov ebx, eax
         42daaa  add esp, 4
         42daad  mov [esp + 0x28], ebx
         42dab1  cmp ebx, ebp
         42dab3  mov b.[esp + 0xc4], 0x1f
         42dabb  je L42db24
         42dabd  mov ecx, [esp + 0x40]
         42dac1  mov edx, [ecx + 8]
         42dac4  lea ecx, [esp + 0x50]
         42dac8  mov eax, [edx + 4]
         42dacb  lea edx, [esp + 0x10]
         42dacf  mov eax, [eax]
         42dad1  mov [esp + 0x50], 0x40400000
         42dad9  push eax
         42dada  push ecx
         42dadb  push edx
         42dadc  lea ecx, [esp + 0x74]
         42dae0  mov [esp + 0x60], 0
         42dae8  mov [esp + 0x64], 0xc0000000
         42daf0  mov [esp + 0x1c], 0xbedf66f3
         42daf8  mov [esp + 0x20], 0
         42db00  mov [esp + 0x24], 0
         42db08  call <METransform::METransform>
         42db0d  sub esp, 0x30
         42db10  mov ecx, 0xc
         42db15  mov esi, eax
         42db17  mov edi, esp
         42db19  rep movsd es:[edi], [esi]
         42db1b  mov ecx, ebx
         42db1d  call <CFakeFloatingControl::CFakeFloatingControl>
         42db22  jmp L42db26
L42db24: 42db24  xor eax, eax
L42db26: 42db26  mov ecx, [<MEWorld* g_world; // name guessed>]
         42db2c  push eax
         42db2d  mov b.[esp + 0xc8], 0x19
         42db35  call <void MEContainerControl::AddChild>
         42db3a  mov eax, [esp + 0x40]
         42db3e  mov b.[esp + 0xc4], 0x14
         42db46  push eax
         42db47  call <??3@YAXPAX@Z>
         42db4c  mov edi, [esp + 0x60]
         42db50  add esp, 4
         42db53  mov [esp + 0x40], ebp
         42db57  mov [esp + 0x44], ebp
         42db5b  mov [esp + 0x48], ebp
L42db5f: 42db5f  mov ecx, edi
         42db61  call <b42e190>
         42db66  lea ecx, [esp + 0x38]
         42db6a  mov b.[esp + 0xc4], 0xd
         42db72  call <??1CString@@QAE@XZ>
         42db77  lea ecx, [esp + 0x20]
         42db7b  mov b.[esp + 0xc4], 2
         42db83  call <??1CString@@QAE@XZ>
         42db88  lea ecx, [esp + 0x34]
         42db8c  mov [esp + 0xc4], 0xffffffff
         42db97  call <??1CString@@QAE@XZ>
         42db9c  mov ecx, [esp + 0xbc]
         42dba3  pop edi
         42dba4  pop esi
         42dba5  pop ebp
         42dba6  mov fs:[0], ecx
         42dbad  pop ebx
         42dbae  add esp, 0xb8
         42dbb4  ret
         42dbb5  lea ecx, [ecx]
         42dbb8  or al, 0xd2
         42dbba  inc edx
         42dbbb  add b.[edi - 0x10ffbd2f], ch
         42dbc1  rol [edx], 1
         42dbc4  mov edi, 0xdf0042d1
         42dbc9  rol [edx], 1
         42dbcc  iretd
         42dbcd  rol [edx], 1
