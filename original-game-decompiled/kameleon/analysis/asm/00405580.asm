; BOOL CGrachtenApp::InitInstance()
=== B 405580 (A 0x405030 ('BOOL CGrachtenApp::InitInstance()', 'game/grachtenapp.cpp', 'FUNCTION'))
         405580  mov eax, fs:[0]
         405586  push -1
         405588  push <b4e40f2>
         40558d  push eax
         40558e  mov fs:[0], esp
         405595  sub esp, 0x26c
         40559b  push ebx
         40559c  push ebp
         40559d  push esi
         40559e  push edi
         40559f  push 'GrachtenRacerSemaphore'
         4055a4  push 1
         4055a6  mov esi, ecx
         4055a8  push 0x1f0003
         4055ad  call [<OpenSemaphoreA>]
         4055b3  xor edi, edi
         4055b5  mov [esi + 0x178], eax
         4055bb  cmp eax, edi
         4055bd  je L4055ef
         4055bf  lea ecx, [esp + 0x10]
         4055c3  push ecx
         4055c4  push edi
         4055c5  push eax
         4055c6  call [<ReleaseSemaphore>]
         4055cc  mov edx, [esp + 0x10]
         4055d0  push edx
         4055d1  push 'Another instance of the program is running, calling show for window handle 0x%x.\n'
         4055d6  call <void MEDebugPrint>
         4055db  mov eax, [esp + 0x18]
         4055df  add esp, 8
         4055e2  push eax
         4055e3  call [<SetForegroundWindow>]
         4055e9  push edi
         4055ea  call <_exit>
L4055ef: 4055ef  call <void MEDeleteLog>
         4055f4  push '====== DE SCHIPPERS VAN DE KAMELEON STARTED ======================\n'
         4055f9  call <void MEDebugPrint>
         4055fe  push 0xbc
         405603  mov [esi + 0x15c], edi
         405609  call <??2@YAPAXI@Z>
         40560e  add esp, 8
         405611  mov [esp + 0x14], eax
         405615  cmp eax, edi
         405617  mov [esp + 0x284], edi
         40561e  je L405629
         405620  mov ecx, eax
         405622  call <CMainWindow::CMainWindow>
         405627  jmp L40562b
L405629: 405629  xor eax, eax
L40562b: 40562b  mov [esi + 0x1c], eax
         40562e  mov eax, [eax + 0x1c]
         405631  push 'GrachtenRacerSemaphore'
         405636  push eax
         405637  or ebp, 0xffffffff
         40563a  push eax
         40563b  push edi
         40563c  mov [esp + 0x294], ebp
         405643  call [<CreateSemaphoreA>]
         405649  mov [esi + 0x178], eax
         40564f  mov ecx, 0x25
         405654  xor eax, eax
         405656  lea edi, [esp + 0x9c]
         40565d  rep stosd es:[edi], eax
         40565f  lea ecx, [esp + 0x9c]
         405666  mov [esp + 0x9c], 0x94
         405671  push ecx
         405672  call [<GetVersionExA>]
         405678  mov eax, [esp + 0xa4]
         40567f  mov ecx, [esp + 0xa0]
         405686  lea edx, [esp + 0xb0]
         40568d  push edx
         40568e  push eax
         40568f  push ecx
         405690  push 'OS: Major version: %d, minor version: %d, service packs: %s\n'
         405695  call <void MEDebugPrint>
         40569a  call <void MEDebugCPUInfo>
         40569f  call <bool MEInitialize>
         4056a4  push 2
         4056a6  call <float MEGetVolume>
         4056ab  fstp [esi + 0x170]
         4056b1  push 2
         4056b3  call <bool MEIsMuted>
         4056b8  lea edx, [esp + 0x28]
         4056bc  mov b.[esi + 0x174], al
         4056c2  push edx
         4056c3  call <CString GetModulePath>
         4056c8  add esp, 0x1c
         4056cb  push <a50a0ec>
         4056d0  push eax
         4056d1  lea eax, [esp + 0x1c]
         4056d5  mov [esp + 0x28c], 1
         4056e0  push eax
         4056e1  call <??H@YG?AVCString@@ABV0@PBD@Z>
         4056e6  push eax
         4056e7  mov ecx, <METextureCache g_textureCache; // name guessed>
         4056ec  mov b.[esp + 0x288], 2
         4056f4  call <??4CString@@QAEABV0@ABV0@@Z>
         4056f9  lea ecx, [esp + 0x14]
         4056fd  mov b.[esp + 0x284], 1
         405705  call <??1CString@@QAE@XZ>
         40570a  lea ecx, [esp + 0x10]
         40570e  mov [esp + 0x284], ebp
         405715  call <??1CString@@QAE@XZ>
         40571a  push 'Media\\TextureDB.dat'
         40571f  lea ecx, [esp + 0x18]
         405723  call <??0CString@@QAE@PBD@Z>
         405728  mov ebx, 3
         40572d  push 'Media\\TextureDB.idx'
         405732  lea ecx, [esp + 0x14]
         405736  mov [esp + 0x288], ebx
         40573d  call <??0CString@@QAE@PBD@Z>
         405742  lea ecx, [esp + 0x14]
         405746  lea edx, [esp + 0x10]
         40574a  push ecx
         40574b  push edx
         40574c  mov ecx, <METextureCache g_textureCache; // name guessed>
         405751  mov b.[esp + 0x28c], 4
         405759  call <bool METextureCache::LoadIndex>
         40575e  lea ecx, [esp + 0x10]
         405762  mov b.[esp + 0x284], bl
         405769  call <??1CString@@QAE@XZ>
         40576e  lea ecx, [esp + 0x14]
         405772  mov [esp + 0x284], ebp
         405779  call <??1CString@@QAE@XZ>
         40577e  call <void SetGameStrings>
         405783  mov eax, [esi + 0x15c]
         405789  cmp eax, 5
         40578c  ja L4057ea
         40578e  jmp [eax*4 + L405cfc]
         405795  push '\\Media\\Language_german.iff'
         40579a  mov ecx, <CStringTable g_stringTable; // name guessed>
         40579f  call <bool CStringTable::Load>
         4057a4  jmp L4057f7
         4057a6  push '\\Media\\Language_english.iff'
         4057ab  mov ecx, <CStringTable g_stringTable; // name guessed>
         4057b0  call <bool CStringTable::Load>
         4057b5  jmp L4057f7
         4057b7  push '\\Media\\Language_french.iff'
         4057bc  mov ecx, <CStringTable g_stringTable; // name guessed>
         4057c1  call <bool CStringTable::Load>
         4057c6  jmp L4057f7
         4057c8  push '\\Media\\Language_spanish.iff'
         4057cd  mov ecx, <CStringTable g_stringTable; // name guessed>
         4057d2  call <bool CStringTable::Load>
         4057d7  jmp L4057f7
         4057d9  push '\\Media\\Language_italian.iff'
         4057de  mov ecx, <CStringTable g_stringTable; // name guessed>
         4057e3  call <bool CStringTable::Load>
         4057e8  jmp L4057f7
L4057ea: 4057ea  push 'Unknown language setting in registry\n'
         4057ef  call <void MEDebugPrint>
         4057f4  add esp, 4
L4057f7: 4057f7  mov eax, [esi + 0x1c]
         4057fa  push eax
         4057fb  push 0
         4057fd  call <bool CreateInputDevices>
         405802  mov ecx, [<MEMouse* g_mouse>]
         405808  add esp, 8
         40580b  mov [<MEInputDevice* g_activeInput>], ecx
         405811  lea ecx, [esp + 0x30]
         405815  push '\\highscore.iff'
         40581a  call <MEIFFReader::MEIFFReader>
         40581f  mov al, b.[esp + 0x30]
         405823  mov [esp + 0x284], 5
         40582e  test al, al
         405830  je L4058ef
         405836  push 0x3dcccccd
         40583b  push 0
         40583d  lea ecx, [esp + 0x38]
         405841  call <void MEIFFReader::SetProgress>
         405846  lea edx, [esp + 0x30]
         40584a  lea ecx, [esp + 0x18]
         40584e  push edx
         40584f  call <MEIFFReadChunk::MEIFFReadChunk>
         405854  mov eax, [esp + 0x1c]
         405858  mov ecx, [<MEIffID g_appIdHIGH>]
         40585e  cmp eax, ecx
         405860  je L4058cd
         405862  lea ecx, [esp + 0x10]
         405866  push ecx
         405867  mov ecx, <MEIffID g_appIdHIGH>
         40586c  call <CString MEIffID::GetText>
         405871  mov edi, eax
         405873  lea edx, [esp + 0x14]
         405877  mov bl, 6
         405879  push edx
         40587a  lea ecx, [esp + 0x20]
         40587e  mov b.[esp + 0x288], bl
         405885  call <CString MEIffID::GetText>
         40588a  mov ecx, [edi]
         40588c  mov edx, [eax]
         40588e  push ecx
         40588f  push edx
         405890  push '\\highscore.iff'
         405895  push 'ERROR: %s, unexpected chunk %s, expected %s.\n'
         40589a  mov b.[esp + 0x294], 7
         4058a2  call <void MEDebugPrint>
         4058a7  add esp, 0x10
         4058aa  lea ecx, [esp + 0x14]
         4058ae  mov b.[esp + 0x284], bl
         4058b5  call <??1CString@@QAE@XZ>
         4058ba  lea ecx, [esp + 0x10]
         4058be  mov b.[esp + 0x284], 5
         4058c6  call <??1CString@@QAE@XZ>
         4058cb  jmp L4058ef
L4058cd: 4058cd  lea eax, [esi + 0xe4]
         4058d3  lea ecx, [esp + 0x18]
         4058d7  push eax
         4058d8  lea edx, [esp + 0x34]
         4058dc  push ecx
         4058dd  push edx
         4058de  call <void ReadHighScores>
         4058e3  add esp, 0xc
         4058e6  lea ecx, [esp + 0x18]
         4058ea  call <void MEIFFReadChunk::Close>
L4058ef: 4058ef  lea ecx, [esp + 0x30]
         4058f3  mov [esp + 0x284], ebp
         4058fa  call <MEIFFReader::~MEIFFReader>
         4058ff  mov eax, [esi + 0xdc]
         405905  mov ecx, [esi + 0xd8]
         40590b  lea edi, [esi + 0xd4]
         405911  push eax
         405912  push ecx
         405913  mov ecx, edi
         405915  call <?erase@?$vector@UCProfile@@V?$allocator@UCProfile@@@std@@@std@@QAEPAUC>
         40591a  push '\\profile.iff'
         40591f  lea ecx, [esp + 0x34]
         405923  call <MEIFFReader::MEIFFReader>
         405928  mov al, b.[esp + 0x30]
         40592c  mov ebx, 8
         405931  test al, al
         405933  mov [esp + 0x284], ebx
         40593a  je L4059a6
         40593c  push 0x3dcccccd
         405941  push 0
         405943  lea ecx, [esp + 0x38]
         405947  call <void MEIFFReader::SetProgress>
         40594c  lea eax, [esp + 0x30]
         405950  lea ecx, [esp + 0x18]
         405954  push eax
         405955  call <MEIFFReadChunk::MEIFFReadChunk>
         40595a  mov ecx, [esp + 0x1c]
         40595e  mov eax, [<MEIffID g_appIdLIST>]
         405963  cmp ecx, eax
         405965  je L4059f3
         40596b  lea edx, [esp + 0x14]
         40596f  lea ecx, [esp + 0x1c]
         405973  push edx
         405974  call <CString MEIffID::GetText>
         405979  mov eax, [eax]
         40597b  mov b.[esp + 0x284], 9
         405983  push eax
         405984  push '\\profile.iff'
         405989  push 'ERROR: %s, unexpected chunk %s, expected a list.\n'
         40598e  call <void MEDebugPrint>
         405993  add esp, 0xc
         405996  lea ecx, [esp + 0x14]
         40599a  mov b.[esp + 0x284], bl
         4059a1  call <??1CString@@QAE@XZ>
L4059a6: 4059a6  mov [esp + 0x284], ebp
L4059ad: 4059ad  lea ecx, [esp + 0x30]
         4059b1  call <MEIFFReader::~MEIFFReader>
         4059b6  lea ebp, [esi + 0xf8]
         4059bc  push '\\DeSchippersVanDeKameleon.cfg'
         4059c1  mov ecx, ebp
         4059c3  call <bool CGameConfig::Load>
         4059c8  test al, al
         4059ca  jne L4059d3
         4059cc  mov ecx, ebp
         4059ce  call <void CGameConfig::SetDefaults>
L4059d3: 4059d3  mov eax, [esi + 0x134]
         4059d9  test eax, eax
         4059db  jl L405b58
         4059e1  mov edx, [edi + 4]
         4059e4  test edx, edx
         4059e6  jne L405b3d
         4059ec  xor ecx, ecx
         4059ee  jmp L405b45
L4059f3: 4059f3  lea ecx, [esp + 0x18]
         4059f7  call <bool MEIFFReadChunk::NextChunk>
         4059fc  test al, al
         4059fe  je L4059a6
L405a00: 405a00  lea ecx, [esp + 0x30]
         405a04  push ecx
         405a05  lea ecx, [esp + 0x88]
         405a0c  call <MEIFFReadChunk::MEIFFReadChunk>
         405a11  lea ecx, [esp + 0x64]
         405a15  call <CProfile::CProfile>
         405a1a  lea edx, [esp + 0x64]
         405a1e  lea eax, [esp + 0x84]
         405a25  push edx
         405a26  lea ecx, [esp + 0x34]
         405a2a  push eax
         405a2b  push ecx
         405a2c  mov b.[esp + 0x290], 0xa
         405a34  call <void ReadProfileEntry>
         405a39  mov edx, [esp + 0x94]
         405a40  mov eax, [<MEIffID g_appIdPLYR>]
         405a45  add esp, 0xc
         405a48  cmp edx, eax
         405a4a  jne L405a8e
         405a4c  mov eax, [edi + 8]
         405a4f  lea ecx, [esp + 0x64]
         405a53  push ecx
         405a54  push eax
         405a55  mov ecx, edi
         405a57  call <?insert@?$vector@UCProfile@@V?$allocator@UCProfile@@@std@@@std@@QAEPAU>
         405a5c  lea ecx, [esp + 0x84]
         405a63  call <void MEIFFReadChunk::Close>
         405a68  lea ecx, [esp + 0x64]
         405a6c  mov b.[esp + 0x284], bl
         405a73  call <CProfile::~CProfile>
         405a78  lea ecx, [esp + 0x18]
         405a7c  call <bool MEIFFReadChunk::NextChunk>
         405a81  test al, al
         405a83  jne L405a00
         405a89  jmp L4059a6
L405a8e: 405a8e  lea edx, [esp + 0x10]
         405a92  mov ecx, <MEIffID g_appIdPLYR>
         405a97  push edx
         405a98  call <CString MEIffID::GetText>
         405a9d  mov ebp, eax
         405a9f  lea eax, [esp + 0x14]
         405aa3  lea ecx, [esp + 0x88]
         405aaa  push eax
         405aab  mov b.[esp + 0x288], 0xb
         405ab3  call <CString MEIffID::GetText>
         405ab8  mov ecx, [ebp]
         405abb  mov edx, [eax]
         405abd  push ecx
         405abe  push edx
         405abf  push '\\profile.iff'
         405ac4  push 'ERROR: %s, unexpected chunk %s, expected %s.\n'
         405ac9  mov b.[esp + 0x294], 0xc
         405ad1  call <void MEDebugPrint>
         405ad6  add esp, 0x10
         405ad9  lea ecx, [esp + 0x14]
         405add  mov b.[esp + 0x284], 0xb
         405ae5  call <??1CString@@QAE@XZ>
         405aea  lea ecx, [esp + 0x10]
         405aee  mov b.[esp + 0x284], 0xa
         405af6  call <??1CString@@QAE@XZ>
         405afb  lea ecx, [esp + 0x74]
         405aff  mov b.[esp + 0x284], 0xe
         405b07  call <??1?$vector@VCString@@V?$allocator@VCString@@@std@@@std@@QAE@XZ>
         405b0c  lea ecx, [esp + 0x68]
         405b10  mov b.[esp + 0x284], 0xd
         405b18  call <??1CString@@QAE@XZ>
         405b1d  lea ecx, [esp + 0x64]
         405b21  mov b.[esp + 0x284], bl
         405b28  call <??1CString@@QAE@XZ>
         405b2d  mov [esp + 0x284], 0xffffffff
         405b38  jmp L4059ad
L405b3d: 405b3d  mov ecx, [edi + 8]
         405b40  sub ecx, edx
         405b42  sar ecx, 5
L405b45: 405b45  cmp eax, ecx
         405b47  jae L405b58
         405b49  mov ecx, [esi + 0xd8]
         405b4f  shl eax, 5
         405b52  add eax, ecx
         405b54  test eax, eax
         405b56  jne L405b6f
L405b58: 405b58  push 0x27a4
         405b5d  mov ecx, <CStringTable g_stringTable; // name guessed>
         405b62  call <const char* CStringTable::GetString>
         405b67  push eax
         405b68  mov ecx, esi
         405b6a  call <void CGrachtenApp::SelectProfile>
L405b6f: 405b6f  mov eax, [<__argc>]
         405b74  mov ebx, [<UpdateWindow>]
         405b7a  cmp eax, 1
         405b7d  jle L405c36
         405b83  mov ecx, [esi + 0x1c]
         405b86  push 2
         405b88  call <?ShowWindow@CWnd@@QAEHH@Z>
         405b8d  mov eax, [esi + 0x1c]
         405b90  lea ecx, [esp + 0x130]
         405b97  push eax
         405b98  call <CAdvancedDlg::CAdvancedDlg>
         405b9d  lea ecx, [esp + 0x130]
         405ba4  mov [esp + 0x284], 0xf
         405baf  call <?DoModal@CDialog@@UAEHXZ>
         405bb4  mov ecx, ebp
         405bb6  call <void CGameConfig::UpdateAPI>
         405bbb  push '\\DeSchippersVanDeKameleon.cfg'
         405bc0  mov ecx, ebp
         405bc2  call <bool CGameConfig::Save>
         405bc7  lea ebp, [esi + 0xe4]
         405bcd  mov ecx, ebp
         405bcf  call <?size@?$vector@VCString@@V?$allocator@VCString@@@std@@@std@@QBEIXZ>
         405bd4  test eax, eax
         405bd6  je L405bef
         405bd8  mov ecx, ebp
         405bda  call <void CHighScores::Sort>
         405bdf  push ebp
         405be0  push 0
         405be2  push '\\highscore.iff'
         405be7  call <bool SaveHighScores>
         405bec  add esp, 0xc
L405bef: 405bef  mov ecx, edi
         405bf1  call <?size@?$vector@UCProfile@@V?$allocator@UCProfile@@@std@@@std@@QBEIXZ>
         405bf6  test eax, eax
         405bf8  je L405c0a
         405bfa  push edi
         405bfb  push 0
         405bfd  push '\\profile.iff'
         405c02  call <bool SaveProfiles>
         405c07  add esp, 0xc
L405c0a: 405c0a  mov eax, [esi + 0x74]
         405c0d  mov ecx, [esi + 0x1c]
         405c10  push eax
         405c11  call <?ShowWindow@CWnd@@QAEHH@Z>
         405c16  mov eax, [esi + 0x1c]
         405c19  mov ecx, [eax + 0x1c]
         405c1c  push ecx
         405c1d  call ebx
         405c1f  lea ecx, [esp + 0x130]
         405c26  mov [esp + 0x284], 0xffffffff
         405c31  call <CAdvancedDlg::~CAdvancedDlg>
L405c36: 405c36  mov edx, [esi + 0x74]
         405c39  mov ecx, [esi + 0x1c]
         405c3c  push edx
         405c3d  call <?ShowWindow@CWnd@@QAEHH@Z>
         405c42  mov eax, [esi + 0x1c]
         405c45  mov ecx, [eax + 0x1c]
         405c48  push ecx
         405c49  call ebx
         405c4b  mov ecx, esi
         405c4d  call <bool CGrachtenApp::Start>
         405c52  test al, al
         405c54  jne L405c66
         405c56  push 0
         405c58  push 0
         405c5a  push "Unable to initialize, please reconfigure the game or if that doesn't work, reinstall it."
         405c5f  call <?AfxMessageBox@@YGHPBDII@Z>
         405c64  jmp L405cdf
L405c66: 405c66  call <?AfxGetThread@@YGPAVCWinThread@@XZ>
         405c6b  mov ebp, [<PeekMessageA>]
         405c71  mov edi, eax
         405c73  add edi, 0x30
         405c76  xor bl, bl
L405c78: 405c78  push 0
         405c7a  push 0
         405c7c  push 0
         405c7e  push 0
         405c80  push edi
         405c81  call ebp
         405c83  test eax, eax
         405c85  je L405cb6
L405c87: 405c87  cmp [edi + 4], 0x12
         405c8b  je L405cb4
         405c8d  call <?AfxGetThread@@YGPAVCWinThread@@XZ>
         405c92  mov edx, [eax]
         405c94  mov ecx, eax
         405c96  call [edx + 0x5c]
         405c99  test eax, eax
         405c9b  jne L405ca3
         405c9d  push eax
         405c9e  call <?AfxPostQuitMessage@@YGXH@Z>
L405ca3: 405ca3  push 0
         405ca5  push 0
         405ca7  push 0
         405ca9  push 0
         405cab  push edi
         405cac  call ebp
         405cae  test eax, eax
         405cb0  jne L405c87
         405cb2  jmp L405cb6
L405cb4: 405cb4  mov bl, 1
L405cb6: 405cb6  mov ecx, [esi + 0xd0]
         405cbc  test ecx, ecx
         405cbe  je L405cdb
         405cc0  mov al, b.[esi + 0x154]
         405cc6  test al, al
         405cc8  je L405cdb
         405cca  mov eax, [ecx]
         405ccc  call [eax + 0x14]
         405ccf  test eax, eax
         405cd1  je L405cdb
         405cd3  push eax
         405cd4  mov ecx, esi
         405cd6  call <void CGrachtenApp::HandleChoice>
L405cdb: 405cdb  test bl, bl
         405cdd  je L405c78
L405cdf: 405cdf  mov ecx, [esp + 0x27c]
         405ce6  pop edi
         405ce7  pop esi
         405ce8  pop ebp
         405ce9  xor eax, eax
         405ceb  pop ebx
         405cec  mov fs:[0], ecx
         405cf3  add esp, 0x278
         405cf9  ret
         405cfa  mov edi, edi
         405cfc  not [edi + 0x40]
         405cff  add b.[ebp - 0x59ffbfa9], dl
         405d05  push edi
         405d06  inc eax
         405d07  add b.[edi - 0x37ffbfa9], dh
         405d0d  push edi
         405d0e  inc eax
         405d0f  add cl, bl
         405d11  push edi
         405d12  inc eax
         405d13  .byte 0x00
