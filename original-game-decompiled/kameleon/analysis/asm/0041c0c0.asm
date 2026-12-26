; void COptionsMenu::Open()
=== B 41c0c0 (A 0x41cad0 ('void COptionsMenu::Open()', 'game/optionsmenu.cpp', 'FUNCTION'))
         41c0c0  push -1
         41c0c2  push <b4e5920>
         41c0c7  mov eax, fs:[0]
         41c0cd  push eax
         41c0ce  mov fs:[0], esp
         41c0d5  sub esp, 0x50
         41c0d8  push ebx
         41c0d9  push esi
         41c0da  push edi
         41c0db  mov edi, ecx
         41c0dd  mov [esp + 0x38], edi
         41c0e1  call <void CSimpleMenu::Open>
         41c0e6  push 0x279a
         41c0eb  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c0f0  call <const char* CStringTable::GetString>
         41c0f5  push eax
         41c0f6  lea ecx, [esp + 0x38]
         41c0fa  call <??0CString@@QAE@PBD@Z>
         41c0ff  xor esi, esi
         41c101  mov ecx, <CGrachtenApp theApp>
         41c106  mov [esp + 0x64], esi
         41c10a  call <CProfile* CGrachtenApp::GetProfile>
         41c10f  test eax, eax
         41c111  je L41c12a
         41c113  mov ecx, <CGrachtenApp theApp>
         41c118  call <CProfile* CGrachtenApp::GetProfile>
         41c11d  add eax, 4
         41c120  lea ecx, [esp + 0x34]
         41c124  push eax
         41c125  call <??YCString@@QAEABV0@ABV0@@Z>
L41c12a: 41c12a  push 0x279b
         41c12f  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c134  call <const char* CStringTable::GetString>
         41c139  push eax
         41c13a  lea ecx, [esp + 0x28]
         41c13e  call <??0CString@@QAE@PBD@Z>
         41c143  mov eax, [<_afxPchNil>]
         41c148  mov [esp + 0x20], eax
         41c14c  mov ecx, <CGrachtenApp theApp>
         41c151  mov b.[esp + 0x64], 2
         41c156  call <CProfile* CGrachtenApp::GetProfile>
         41c15b  test eax, eax
         41c15d  je L41c1dd
         41c15f  mov ecx, <CGrachtenApp theApp>
         41c164  call <CProfile* CGrachtenApp::GetProfile>
         41c169  mov eax, [eax + 8]
         41c16c  sub eax, esi
         41c16e  je L41c1b6
         41c170  dec eax
         41c171  je L41c196
         41c173  dec eax
         41c174  jne L41c1dd
         41c176  push 0x27aa
         41c17b  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c180  call <const char* CStringTable::GetString>
         41c185  push eax
         41c186  lea ecx, [esp + 0x28]
         41c18a  call <??YCString@@QAEABV0@PBD@Z>
         41c18f  push 'Media/Menu/Options/Difficulty_Hard.meo'
         41c194  jmp L41c1d4
L41c196: 41c196  push 0x27a9
         41c19b  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c1a0  call <const char* CStringTable::GetString>
         41c1a5  push eax
         41c1a6  lea ecx, [esp + 0x28]
         41c1aa  call <??YCString@@QAEABV0@PBD@Z>
         41c1af  push 'Media/Menu/Options/Difficulty_Medium.meo'
         41c1b4  jmp L41c1d4
L41c1b6: 41c1b6  push 0x27a8
         41c1bb  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c1c0  call <const char* CStringTable::GetString>
         41c1c5  push eax
         41c1c6  lea ecx, [esp + 0x28]
         41c1ca  call <??YCString@@QAEABV0@PBD@Z>
         41c1cf  push 'Media/Menu/Options/Difficulty_Easy.meo'
L41c1d4: 41c1d4  lea ecx, [esp + 0x24]
         41c1d8  call <??4CString@@QAEABV0@PBD@Z>
L41c1dd: 41c1dd  push 0x279d
         41c1e2  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c1e7  call <const char* CStringTable::GetString>
         41c1ec  push eax
         41c1ed  lea ecx, [esp + 0x34]
         41c1f1  call <??0CString@@QAE@PBD@Z>
         41c1f6  mov ecx, <CGrachtenApp theApp>
         41c1fb  mov b.[esp + 0x64], 3
         41c200  call <CProfile* CGrachtenApp::GetProfile>
         41c205  mov cl, b.[eax + 0xd]
         41c208  neg cl
         41c20a  sbb ecx, ecx
         41c20c  add ecx, 3
         41c20f  push ecx
         41c210  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c215  call <const char* CStringTable::GetString>
         41c21a  push eax
         41c21b  lea ecx, [esp + 0x34]
         41c21f  call <??YCString@@QAEABV0@PBD@Z>
         41c224  push 0x279e
         41c229  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c22e  call <const char* CStringTable::GetString>
         41c233  push eax
         41c234  lea ecx, [esp + 0x30]
         41c238  call <??0CString@@QAE@PBD@Z>
         41c23d  mov ecx, <CGrachtenApp theApp>
         41c242  mov b.[esp + 0x64], 4
         41c247  call <CProfile* CGrachtenApp::GetProfile>
         41c24c  mov dl, b.[eax + 0xe]
         41c24f  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c254  neg dl
         41c256  sbb edx, edx
         41c258  add edx, 3
         41c25b  push edx
         41c25c  call <const char* CStringTable::GetString>
         41c261  push eax
         41c262  lea ecx, [esp + 0x30]
         41c266  call <??YCString@@QAEABV0@PBD@Z>
         41c26b  push 0x279f
         41c270  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c275  call <const char* CStringTable::GetString>
         41c27a  push eax
         41c27b  lea ecx, [esp + 0x20]
         41c27f  call <??0CString@@QAE@PBD@Z>
         41c284  mov eax, [<_afxPchNil>]
         41c289  mov [esp + 0x18], eax
         41c28d  mov ecx, [<a51ffdc>]
         41c293  mov b.[esp + 0x64], 6
         41c298  mov [esp + 0x28], ecx
         41c29c  fld [esp + 0x28]
         41c2a0  fcomp [{0.3}]
         41c2a6  fnstsw ax
         41c2a8  test ah, 1
         41c2ab  je L41c2d0
         41c2ad  push 0x27b0
         41c2b2  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c2b7  call <const char* CStringTable::GetString>
         41c2bc  push eax
         41c2bd  lea ecx, [esp + 0x20]
         41c2c1  call <??YCString@@QAEABV0@PBD@Z>
         41c2c6  push 'Media/Menu/Options/Sound_CD_Softest.meo'
         41c2cb  jmp L41c384
L41c2d0: 41c2d0  fld [esp + 0x28]
         41c2d4  fcomp [{0.5}]
         41c2da  fnstsw ax
         41c2dc  test ah, 1
         41c2df  je L41c304
         41c2e1  push 0x27b1
         41c2e6  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c2eb  call <const char* CStringTable::GetString>
         41c2f0  push eax
         41c2f1  lea ecx, [esp + 0x20]
         41c2f5  call <??YCString@@QAEABV0@PBD@Z>
         41c2fa  push 'Media/Menu/Options/Sound_CD_Soft.meo'
         41c2ff  jmp L41c384
L41c304: 41c304  fld [esp + 0x28]
         41c308  fcomp [{0.7}]
         41c30e  fnstsw ax
         41c310  test ah, 1
         41c313  je L41c335
         41c315  push 0x27b2
         41c31a  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c31f  call <const char* CStringTable::GetString>
         41c324  push eax
         41c325  lea ecx, [esp + 0x20]
         41c329  call <??YCString@@QAEABV0@PBD@Z>
         41c32e  push 'Media/Menu/Options/Sound_CD_Medium.meo'
         41c333  jmp L41c384
L41c335: 41c335  fld [esp + 0x28]
         41c339  fcomp [{0.9}]
         41c33f  fnstsw ax
         41c341  test ah, 1
         41c344  je L41c366
         41c346  push 0x27b3
         41c34b  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c350  call <const char* CStringTable::GetString>
         41c355  push eax
         41c356  lea ecx, [esp + 0x20]
         41c35a  call <??YCString@@QAEABV0@PBD@Z>
         41c35f  push 'Media/Menu/Options/Sound_CD_Loud.meo'
         41c364  jmp L41c384
L41c366: 41c366  push 0x27b4
         41c36b  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c370  call <const char* CStringTable::GetString>
         41c375  push eax
         41c376  lea ecx, [esp + 0x20]
         41c37a  call <??YCString@@QAEABV0@PBD@Z>
         41c37f  push 'Media/Menu/Options/Sound_CD_Loudest.meo'
L41c384: 41c384  lea ecx, [esp + 0x1c]
         41c388  call <??4CString@@QAEABV0@PBD@Z>
         41c38d  push 0x27a0
         41c392  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c397  call <const char* CStringTable::GetString>
         41c39c  push eax
         41c39d  lea ecx, [esp + 0x18]
         41c3a1  call <??0CString@@QAE@PBD@Z>
         41c3a6  mov edx, [<_afxPchNil>]
         41c3ac  mov [esp + 0x10], edx
         41c3b0  mov eax, [<a51ffe0>]
         41c3b5  mov b.[esp + 0x64], 8
         41c3ba  mov [esp + 0x28], eax
         41c3be  fld [esp + 0x28]
         41c3c2  fcomp [{0.3}]
         41c3c8  fnstsw ax
         41c3ca  test ah, 1
         41c3cd  je L41c3f2
         41c3cf  push 0x27b0
         41c3d4  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c3d9  call <const char* CStringTable::GetString>
         41c3de  push eax
         41c3df  lea ecx, [esp + 0x18]
         41c3e3  call <??YCString@@QAEABV0@PBD@Z>
         41c3e8  push 'Media/Menu/Options/Sound_SFX_Softest.meo'
         41c3ed  jmp L41c4a6
L41c3f2: 41c3f2  fld [esp + 0x28]
         41c3f6  fcomp [{0.5}]
         41c3fc  fnstsw ax
         41c3fe  test ah, 1
         41c401  je L41c426
         41c403  push 0x27b1
         41c408  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c40d  call <const char* CStringTable::GetString>
         41c412  push eax
         41c413  lea ecx, [esp + 0x18]
         41c417  call <??YCString@@QAEABV0@PBD@Z>
         41c41c  push 'Media/Menu/Options/Sound_SFX_Soft.meo'
         41c421  jmp L41c4a6
L41c426: 41c426  fld [esp + 0x28]
         41c42a  fcomp [{0.7}]
         41c430  fnstsw ax
         41c432  test ah, 1
         41c435  je L41c457
         41c437  push 0x27b2
         41c43c  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c441  call <const char* CStringTable::GetString>
         41c446  push eax
         41c447  lea ecx, [esp + 0x18]
         41c44b  call <??YCString@@QAEABV0@PBD@Z>
         41c450  push 'Media/Menu/Options/Sound_SFX_Medium.meo'
         41c455  jmp L41c4a6
L41c457: 41c457  fld [esp + 0x28]
         41c45b  fcomp [{0.9}]
         41c461  fnstsw ax
         41c463  test ah, 1
         41c466  je L41c488
         41c468  push 0x27b3
         41c46d  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c472  call <const char* CStringTable::GetString>
         41c477  push eax
         41c478  lea ecx, [esp + 0x18]
         41c47c  call <??YCString@@QAEABV0@PBD@Z>
         41c481  push 'Media/Menu/Options/Sound_SFX_Loud.meo'
         41c486  jmp L41c4a6
L41c488: 41c488  push 0x27b4
         41c48d  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c492  call <const char* CStringTable::GetString>
         41c497  push eax
         41c498  lea ecx, [esp + 0x18]
         41c49c  call <??YCString@@QAEABV0@PBD@Z>
         41c4a1  push 'Media/Menu/Options/Sound_SFX_Loudest.meo'
L41c4a6: 41c4a6  lea ecx, [esp + 0x14]
         41c4aa  call <??4CString@@QAEABV0@PBD@Z>
         41c4af  mov cl, b.[esp + 0xf]
         41c4b3  mov [esp + 0x40], esi
         41c4b7  mov b.[esp + 0x3c], cl
         41c4bb  mov [esp + 0x44], esi
         41c4bf  mov [esp + 0x48], esi
         41c4c3  lea edx, [esp + 0x34]
         41c4c7  lea ecx, [esp + 0x4c]
         41c4cb  push edx
         41c4cc  mov b.[esp + 0x68], 9
         41c4d1  call <??0CString@@QAE@ABV0@@Z>
         41c4d6  mov ebx, 1
         41c4db  mov [esp + 0x54], 'Media/Menu/Options/Profile.meo'
         41c4e3  mov b.[esp + 0x50], bl
         41c4e7  mov [esp + 0x58], 0x1b
         41c4ef  mov ecx, [esp + 0x44]
         41c4f3  lea eax, [esp + 0x4c]
         41c4f7  push eax
         41c4f8  push ebx
         41c4f9  push ecx
         41c4fa  lea ecx, [esp + 0x48]
         41c4fe  mov b.[esp + 0x70], 0xa
         41c503  call <?insert@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@@s>
         41c508  lea ecx, [esp + 0x4c]
         41c50c  mov b.[esp + 0x64], 9
         41c511  call <??1CString@@QAE@XZ>
         41c516  mov esi, [esp + 0x20]
         41c51a  lea edx, [esp + 0x24]
         41c51e  push edx
         41c51f  lea ecx, [esp + 0x50]
         41c523  call <??0CString@@QAE@ABV0@@Z>
         41c528  mov b.[esp + 0x50], bl
         41c52c  mov [esp + 0x54], esi
         41c530  mov [esp + 0x58], 0x1c
         41c538  mov ecx, [esp + 0x44]
         41c53c  lea eax, [esp + 0x4c]
         41c540  push eax
         41c541  push ebx
         41c542  push ecx
         41c543  lea ecx, [esp + 0x48]
         41c547  mov b.[esp + 0x70], 0xb
         41c54c  call <?insert@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@@s>
         41c551  lea ecx, [esp + 0x4c]
         41c555  mov b.[esp + 0x64], 9
         41c55a  call <??1CString@@QAE@XZ>
         41c55f  lea edx, [esp + 0x30]
         41c563  lea ecx, [esp + 0x4c]
         41c567  push edx
         41c568  call <??0CString@@QAE@ABV0@@Z>
         41c56d  mov b.[esp + 0x50], bl
         41c571  mov [esp + 0x54], 'Media/Menu/Options/RotateMap.meo'
         41c579  mov [esp + 0x58], 0x1e
         41c581  mov ecx, [esp + 0x44]
         41c585  lea eax, [esp + 0x4c]
         41c589  push eax
         41c58a  push ebx
         41c58b  push ecx
         41c58c  lea ecx, [esp + 0x48]
         41c590  mov b.[esp + 0x70], 0xc
         41c595  call <?insert@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@@s>
         41c59a  lea ecx, [esp + 0x4c]
         41c59e  mov b.[esp + 0x64], 9
         41c5a3  call <??1CString@@QAE@XZ>
         41c5a8  lea edx, [esp + 0x2c]
         41c5ac  lea ecx, [esp + 0x4c]
         41c5b0  push edx
         41c5b1  call <??0CString@@QAE@ABV0@@Z>
         41c5b6  mov b.[esp + 0x50], bl
         41c5ba  mov [esp + 0x54], 'Media/Menu/Options/ExtraHelp.meo'
         41c5c2  mov [esp + 0x58], 0x1f
         41c5ca  mov ecx, [esp + 0x44]
         41c5ce  lea eax, [esp + 0x4c]
         41c5d2  push eax
         41c5d3  mov b.[esp + 0x68], 0xd
         41c5d8  push ebx
         41c5d9  push ecx
         41c5da  lea ecx, [esp + 0x48]
         41c5de  call <?insert@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@@s>
         41c5e3  lea ecx, [esp + 0x4c]
         41c5e7  mov b.[esp + 0x64], 9
         41c5ec  call <??1CString@@QAE@XZ>
         41c5f1  mov esi, [esp + 0x18]
         41c5f5  lea edx, [esp + 0x1c]
         41c5f9  push edx
         41c5fa  lea ecx, [esp + 0x50]
         41c5fe  call <??0CString@@QAE@ABV0@@Z>
         41c603  mov b.[esp + 0x50], bl
         41c607  mov [esp + 0x54], esi
         41c60b  mov [esp + 0x58], 0x20
         41c613  mov ecx, [esp + 0x44]
         41c617  lea eax, [esp + 0x4c]
         41c61b  push eax
         41c61c  push ebx
         41c61d  push ecx
         41c61e  lea ecx, [esp + 0x48]
         41c622  mov b.[esp + 0x70], 0xe
         41c627  call <?insert@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@@s>
         41c62c  lea ecx, [esp + 0x4c]
         41c630  mov b.[esp + 0x64], 9
         41c635  call <??1CString@@QAE@XZ>
         41c63a  mov esi, [esp + 0x10]
         41c63e  lea edx, [esp + 0x14]
         41c642  push edx
         41c643  lea ecx, [esp + 0x50]
         41c647  call <??0CString@@QAE@ABV0@@Z>
         41c64c  mov b.[esp + 0x50], bl
         41c650  mov [esp + 0x54], esi
         41c654  mov [esp + 0x58], 0x21
         41c65c  mov ecx, [esp + 0x44]
         41c660  lea eax, [esp + 0x4c]
         41c664  push eax
         41c665  push ebx
         41c666  push ecx
         41c667  lea ecx, [esp + 0x48]
         41c66b  mov b.[esp + 0x70], 0xf
         41c670  call <?insert@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@@s>
         41c675  lea ecx, [esp + 0x4c]
         41c679  mov b.[esp + 0x64], 9
         41c67e  call <??1CString@@QAE@XZ>
         41c683  push 0x27a1
         41c688  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c68d  call <const char* CStringTable::GetString>
         41c692  push eax
         41c693  lea ecx, [esp + 0x50]
         41c697  call <??0CString@@QAE@PBD@Z>
         41c69c  mov b.[esp + 0x50], bl
         41c6a0  mov [esp + 0x54], 'Media/Menu/Options/Advanced.meo'
         41c6a8  mov [esp + 0x58], 0x22
         41c6b0  mov eax, [esp + 0x44]
         41c6b4  lea edx, [esp + 0x4c]
         41c6b8  push edx
         41c6b9  push ebx
         41c6ba  push eax
         41c6bb  lea ecx, [esp + 0x48]
         41c6bf  mov b.[esp + 0x70], 0x10
         41c6c4  call <?insert@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@@s>
         41c6c9  lea ecx, [esp + 0x4c]
         41c6cd  mov b.[esp + 0x64], 9
         41c6d2  call <??1CString@@QAE@XZ>
         41c6d7  push 0x27a2
         41c6dc  mov ecx, <CStringTable g_stringTable; // name guessed>
         41c6e1  call <const char* CStringTable::GetString>
         41c6e6  push eax
         41c6e7  lea ecx, [esp + 0x50]
         41c6eb  call <??0CString@@QAE@PBD@Z>
         41c6f0  mov b.[esp + 0x50], bl
         41c6f4  mov [esp + 0x54], 'Media/Menu/Main/Exit.meo'
         41c6fc  mov [esp + 0x58], 0x23
         41c704  mov eax, [esp + 0x44]
         41c708  mov ecx, [esp + 0x48]
         41c70c  mov b.[esp + 0x64], 0x11
         41c711  mov esi, eax
         41c713  sub ecx, eax
         41c715  sar ecx, 4
         41c718  cmp ecx, ebx
         41c71a  jae L41c7e0
         41c720  push ebp
         41c721  lea ecx, [esp + 0x40]
         41c725  call <?size@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@@std>
         41c72a  cmp eax, ebx
         41c72c  jbe L41c73b
         41c72e  lea ecx, [esp + 0x40]
         41c732  call <?size@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@@std>
         41c737  mov ebp, eax
         41c739  jmp L41c73d
L41c73b: 41c73b  mov ebp, ebx
L41c73d: 41c73d  lea ecx, [esp + 0x40]
         41c741  call <?size@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@@std>
         41c746  mov edi, eax
         41c748  add edi, ebp
         41c74a  mov eax, edi
         41c74c  jns L41c750
         41c74e  xor eax, eax
L41c750: 41c750  shl eax, 4
         41c753  push eax
         41c754  call <??2@YAPAXI@Z>
         41c759  mov edx, [esp + 0x48]
         41c75d  add esp, 4
         41c760  mov ebp, eax
         41c762  lea ecx, [esp + 0x40]
         41c766  push ebp
         41c767  push esi
         41c768  push edx
         41c769  call <?_Ucopy@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@@s>
         41c76e  lea ecx, [esp + 0x50]
         41c772  mov [esp + 0x2c], eax
         41c776  push ecx
         41c777  push ebx
         41c778  push eax
         41c779  lea ecx, [esp + 0x4c]
         41c77d  call <?_Ufill@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@@s>
         41c782  mov edx, [esp + 0x2c]
         41c786  mov eax, [esp + 0x48]
         41c78a  add edx, 0x10
         41c78d  lea ecx, [esp + 0x40]
         41c791  push edx
         41c792  push eax
         41c793  push esi
         41c794  call <?_Ucopy@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@@s>
         41c799  mov ecx, [esp + 0x48]
         41c79d  mov edx, [esp + 0x44]
         41c7a1  push ecx
         41c7a2  push edx
         41c7a3  lea ecx, [esp + 0x48]
         41c7a7  call <?_Destroy@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@>
         41c7ac  mov eax, [esp + 0x44]
         41c7b0  push eax
         41c7b1  call <??3@YAXPAX@Z>
         41c7b6  shl edi, 4
         41c7b9  add edi, ebp
         41c7bb  add esp, 4
         41c7be  lea ecx, [esp + 0x40]
         41c7c2  mov [esp + 0x4c], edi
         41c7c6  call <?size@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@@std>
         41c7cb  mov edi, [esp + 0x3c]
         41c7cf  inc eax
         41c7d0  shl eax, 4
         41c7d3  add eax, ebp
         41c7d5  mov [esp + 0x44], ebp
         41c7d9  mov [esp + 0x48], eax
         41c7dd  pop ebp
         41c7de  jmp L41c85e
L41c7e0: 41c7e0  xor cl, cl
         41c7e2  cmp cl, bl
         41c7e4  jae L41c829
         41c7e6  lea edx, [eax + 0x10]
         41c7e9  lea ecx, [esp + 0x3c]
         41c7ed  push edx
         41c7ee  push eax
         41c7ef  push eax
         41c7f0  call <?_Ucopy@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@@s>
         41c7f5  lea eax, [esp + 0x4c]
         41c7f9  mov edx, ebx
         41c7fb  push eax
         41c7fc  mov eax, [esp + 0x48]
         41c800  mov ecx, eax
         41c802  sub ecx, esi
         41c804  sar ecx, 4
         41c807  sub edx, ecx
         41c809  lea ecx, [esp + 0x40]
         41c80d  push edx
         41c80e  push eax
         41c80f  call <?_Ufill@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@@s>
         41c814  mov ecx, [esp + 0x44]
         41c818  lea eax, [esp + 0x4c]
         41c81c  push eax
         41c81d  push ecx
         41c81e  push esi
         41c81f  call <?fill@std@@YAXPAUCSimpleMenuEntry@@0ABU2@@Z>
         41c824  add esp, 0xc
         41c827  jmp L41c859
L41c829: 41c829  push eax
         41c82a  push eax
         41c82b  add eax, -0x10
         41c82e  lea ecx, [esp + 0x44]
         41c832  push eax
         41c833  call <?_Ucopy@?$vector@UCSimpleMenuEntry@@V?$allocator@UCSimpleMenuEntry@@@s>
         41c838  mov eax, [esp + 0x44]
         41c83c  push eax
         41c83d  add eax, -0x10
         41c840  push eax
         41c841  push esi
         41c842  call <?copy_backward@std@@YAPAUCSimpleMenuEntry@@PAU2@00@Z>
         41c847  lea edx, [esp + 0x58]
         41c84b  lea eax, [esi + 0x10]
         41c84e  push edx
         41c84f  push eax
         41c850  push esi
         41c851  call <?fill@std@@YAXPAUCSimpleMenuEntry@@0ABU2@@Z>
         41c856  add esp, 0x18
L41c859: 41c859  add [esp + 0x44], 0x10
L41c85e: 41c85e  lea ecx, [esp + 0x4c]
         41c862  mov b.[esp + 0x64], 9
         41c867  call <??1CString@@QAE@XZ>
         41c86c  lea ecx, [esp + 0x3c]
         41c870  push ecx
         41c871  push 0x2799
         41c876  mov ecx, edi
         41c878  call <void CSimpleMenu::SetEntries>
         41c87d  mov eax, [esp + 0x44]
         41c881  mov esi, [esp + 0x40]
         41c885  cmp esi, eax
         41c887  mov b.[esp + 0x64], 8
         41c88c  mov edi, eax
         41c88e  je L41c8a2
L41c890: 41c890  mov ecx, esi
         41c892  call <??1CString@@QAE@XZ>
         41c897  add esi, 0x10
         41c89a  cmp esi, edi
         41c89c  jne L41c890
         41c89e  mov esi, [esp + 0x40]
L41c8a2: 41c8a2  push esi
         41c8a3  call <??3@YAXPAX@Z>
         41c8a8  xor eax, eax
         41c8aa  add esp, 4
         41c8ad  lea ecx, [esp + 0x10]
         41c8b1  mov [esp + 0x40], eax
         41c8b5  mov [esp + 0x44], eax
         41c8b9  mov [esp + 0x48], eax
         41c8bd  mov b.[esp + 0x64], 7
         41c8c2  call <??1CString@@QAE@XZ>
         41c8c7  lea ecx, [esp + 0x14]
         41c8cb  mov b.[esp + 0x64], 6
         41c8d0  call <??1CString@@QAE@XZ>
         41c8d5  lea ecx, [esp + 0x18]
         41c8d9  mov b.[esp + 0x64], 5
         41c8de  call <??1CString@@QAE@XZ>
         41c8e3  lea ecx, [esp + 0x1c]
         41c8e7  mov b.[esp + 0x64], 4
         41c8ec  call <??1CString@@QAE@XZ>
         41c8f1  lea ecx, [esp + 0x2c]
         41c8f5  mov b.[esp + 0x64], 3
         41c8fa  call <??1CString@@QAE@XZ>
         41c8ff  lea ecx, [esp + 0x30]
         41c903  mov b.[esp + 0x64], 2
         41c908  call <??1CString@@QAE@XZ>
         41c90d  lea ecx, [esp + 0x20]
         41c911  mov b.[esp + 0x64], bl
         41c915  call <??1CString@@QAE@XZ>
         41c91a  lea ecx, [esp + 0x24]
         41c91e  mov b.[esp + 0x64], 0
         41c923  call <??1CString@@QAE@XZ>
         41c928  lea ecx, [esp + 0x34]
         41c92c  mov [esp + 0x64], 0xffffffff
         41c934  call <??1CString@@QAE@XZ>
         41c939  mov ecx, [esp + 0x5c]
         41c93d  pop edi
         41c93e  pop esi
         41c93f  pop ebx
         41c940  mov fs:[0], ecx
         41c947  add esp, 0x5c
         41c94a  ret
