; CGameInfo::CGameInfo() :
=== B 401870 (A 0x401870 ('CGameInfo::CGameInfo() :', 'game/gameinfo.cpp', 'FUNCTION'))
         401870  push -1
         401872  push <b4e3bf5>
         401877  mov eax, fs:[0]
         40187d  push eax
         40187e  mov fs:[0], esp
         401885  sub esp, 0x8c
         40188b  mov al, b.[esp + 2]
         40188f  push ebx
         401890  push ebp
         401891  push esi
         401892  mov esi, ecx
         401894  xor ebx, ebx
         401896  push edi
         401897  mov [esp + 0x98], esi
         40189e  mov b.[esi], al
         4018a0  mov [esi + 4], ebx
         4018a3  mov [esi + 8], ebx
         4018a6  mov [esi + 0xc], ebx
         4018a9  mov cl, b.[esp + 0x12]
         4018ad  mov [esp + 0xa4], ebx
         4018b4  mov b.[esi + 0x10], cl
         4018b7  mov [esi + 0x14], ebx
         4018ba  mov [esi + 0x18], ebx
         4018bd  mov [esi + 0x1c], ebx
         4018c0  lea edi, [esi + 0x20]
         4018c3  mov b.[esp + 0xa4], 1
         4018cb  mov ecx, edi
         4018cd  mov [esp + 0x1c], edi
         4018d1  call <CGameInfoRecord>
         4018d6  mov dl, b.[esp + 0x12]
         4018da  mov [edi + 0x40], ebx
         4018dd  mov b.[edi + 0x3c], dl
         4018e0  mov [edi + 0x44], ebx
         4018e3  mov [edi + 0x48], ebx
         4018e6  lea eax, [esp + 0x12]
         4018ea  lea ecx, [edi + 0x4c]
         4018ed  push eax
         4018ee  mov b.[esp + 0xa8], 3
         4018f6  call <CKeyDef::CKeyDef>
         4018fb  lea ecx, [esp + 0x13]
         4018ff  mov b.[esp + 0xa4], 4
         401907  push ecx
         401908  lea ecx, [edi + 0x5c]
         40190b  call <CKeyDef::CKeyDef>
         401910  lea edi, [esi + 0x8c]
         401916  mov b.[esp + 0xa4], 5
         40191e  mov ecx, edi
         401920  mov [esp + 0x1c], edi
         401924  call <CGameInfoRecord>
         401929  mov dl, b.[esp + 0x13]
         40192d  mov [edi + 0x40], ebx
         401930  mov b.[edi + 0x3c], dl
         401933  mov [edi + 0x44], ebx
         401936  mov [edi + 0x48], ebx
         401939  lea eax, [esp + 0x13]
         40193d  lea ecx, [edi + 0x4c]
         401940  push eax
         401941  mov b.[esp + 0xa8], 7
         401949  call <CKeyDef::CKeyDef>
         40194e  lea ecx, [esp + 0x12]
         401952  mov b.[esp + 0xa4], 8
         40195a  push ecx
         40195b  lea ecx, [edi + 0x5c]
         40195e  call <CKeyDef::CKeyDef>
         401963  mov dl, b.[esp + 0x13]
         401967  mov [esi + 0x100], ebx
         40196d  mov b.[esi + 0xfc], dl
         401973  mov [esi + 0x104], ebx
         401979  mov [esi + 0x108], ebx
         40197f  mov eax, [<b520f7c>]
         401984  mov b.[esp + 0xa4], 0xa
         40198c  cmp eax, 5
         40198f  ja L401ee1
         401995  jmp [eax*4 + L401f0c]
         40199c  lea eax, [esp + 0x50]
         4019a0  push eax
         4019a1  call <CString GetModulePath>
         4019a6  add esp, 4
         4019a9  push '\\Media\\GameInfo_german.iff'
         4019ae  lea ecx, [esp + 0x5c]
         4019b2  push eax
         4019b3  push ecx
         4019b4  mov b.[esp + 0xb0], 0xb
         4019bc  call <??H@YG?AVCString@@ABV0@PBD@Z>
         4019c1  mov edi, [eax]
         4019c3  lea ecx, [esp + 0x64]
         4019c7  push edi
         4019c8  mov b.[esp + 0xa8], 0xc
         4019d0  call <MEIFFReader::MEIFFReader>
         4019d5  mov al, b.[esp + 0x64]
         4019d9  mov b.[esp + 0xa4], 0xd
         4019e1  cmp al, bl
         4019e3  je L401a7a
         4019e9  push 0x3dcccccd
         4019ee  push ebx
         4019ef  lea ecx, [esp + 0x6c]
         4019f3  call <void MEIFFReader::SetProgress>
         4019f8  lea edx, [esp + 0x64]
         4019fc  lea ecx, [esp + 0x20]
         401a00  push edx
         401a01  call <MEIFFReadChunk::MEIFFReadChunk>
         401a06  mov eax, [esp + 0x24]
         401a0a  mov ecx, [<MEIffID g_idGINF>]
         401a10  cmp eax, ecx
         401a12  je L401a8d
         401a14  lea ecx, [esp + 0x18]
         401a18  push ecx
         401a19  mov ecx, <MEIffID g_idGINF>
         401a1e  call <CString MEIffID::GetText>
         401a23  mov ebp, eax
         401a25  lea edx, [esp + 0x14]
         401a29  lea ecx, [esp + 0x24]
         401a2d  push edx
         401a2e  mov b.[esp + 0xa8], 0xe
         401a36  call <CString MEIffID::GetText>
         401a3b  mov ecx, [ebp]
         401a3e  mov edx, [eax]
         401a40  push ecx
         401a41  push edx
         401a42  push edi
         401a43  push 'ERROR: %s, unexpected chunk %s, expected %s.\n'
         401a48  mov b.[esp + 0xb4], 0xf
         401a50  call <void MEDebugPrint>
         401a55  add esp, 0x10
         401a58  lea ecx, [esp + 0x14]
         401a5c  mov b.[esp + 0xa4], 0xe
         401a64  call <??1CString@@QAE@XZ>
         401a69  lea ecx, [esp + 0x18]
         401a6d  mov b.[esp + 0xa4], 0xd
         401a75  call <??1CString@@QAE@XZ>
L401a7a: 401a7a  lea ecx, [esp + 0x64]
         401a7e  mov b.[esp + 0xa4], 0xc
         401a86  call <MEIFFReader::~MEIFFReader>
         401a8b  jmp L401abc
L401a8d: 401a8d  lea eax, [esp + 0x20]
         401a91  push esi
         401a92  lea ecx, [esp + 0x68]
         401a96  push eax
         401a97  push ecx
         401a98  call <void ReadGameInfo>
         401a9d  add esp, 0xc
         401aa0  lea ecx, [esp + 0x20]
         401aa4  call <void MEIFFReadChunk::Close>
         401aa9  lea ecx, [esp + 0x64]
         401aad  mov b.[esp + 0xa4], 0xc
         401ab5  call <MEIFFReader::~MEIFFReader>
         401aba  mov bl, 1
L401abc: 401abc  lea ecx, [esp + 0x58]
         401ac0  mov b.[esi + 0xf8], bl
         401ac6  mov b.[esp + 0xa4], 0xb
         401ace  call <??1CString@@QAE@XZ>
         401ad3  lea ecx, [esp + 0x50]
         401ad7  mov b.[esp + 0xa4], 0xa
         401adf  call <??1CString@@QAE@XZ>
         401ae4  jmp L401eee
         401ae9  lea edx, [esp + 0x54]
         401aed  push edx
         401aee  call <CString GetModulePath>
         401af3  add esp, 4
         401af6  push '\\Media\\GameInfo_english.iff'
         401afb  push eax
         401afc  lea eax, [esp + 0x68]
         401b00  mov b.[esp + 0xac], 0x10
         401b08  push eax
         401b09  call <??H@YG?AVCString@@ABV0@PBD@Z>
         401b0e  mov edi, [eax]
         401b10  lea ecx, [esp + 0x64]
         401b14  push edi
         401b15  mov b.[esp + 0xa8], 0x11
         401b1d  call <MEIFFReader::MEIFFReader>
         401b22  mov al, b.[esp + 0x64]
         401b26  mov b.[esp + 0xa4], 0x12
         401b2e  cmp al, bl
         401b30  je L401bc6
         401b36  push 0x3dcccccd
         401b3b  push ebx
         401b3c  lea ecx, [esp + 0x6c]
         401b40  call <void MEIFFReader::SetProgress>
         401b45  lea ecx, [esp + 0x64]
         401b49  push ecx
         401b4a  lea ecx, [esp + 0x24]
         401b4e  call <MEIFFReadChunk::MEIFFReadChunk>
         401b53  mov edx, [esp + 0x24]
         401b57  mov eax, [<MEIffID g_idGINF>]
         401b5c  cmp edx, eax
         401b5e  je L401bd9
         401b60  lea eax, [esp + 0x14]
         401b64  mov ecx, <MEIffID g_idGINF>
         401b69  push eax
         401b6a  call <CString MEIffID::GetText>
         401b6f  mov ebp, eax
         401b71  lea ecx, [esp + 0x18]
         401b75  mov b.[esp + 0xa4], 0x13
         401b7d  push ecx
         401b7e  lea ecx, [esp + 0x28]
         401b82  call <CString MEIffID::GetText>
         401b87  mov edx, [ebp]
         401b8a  mov eax, [eax]
         401b8c  push edx
         401b8d  push eax
         401b8e  push edi
         401b8f  push 'ERROR: %s, unexpected chunk %s, expected %s.\n'
         401b94  mov b.[esp + 0xb4], 0x14
         401b9c  call <void MEDebugPrint>
         401ba1  add esp, 0x10
         401ba4  lea ecx, [esp + 0x18]
         401ba8  mov b.[esp + 0xa4], 0x13
         401bb0  call <??1CString@@QAE@XZ>
         401bb5  lea ecx, [esp + 0x14]
         401bb9  mov b.[esp + 0xa4], 0x12
         401bc1  call <??1CString@@QAE@XZ>
L401bc6: 401bc6  lea ecx, [esp + 0x64]
         401bca  mov b.[esp + 0xa4], 0x11
         401bd2  call <MEIFFReader::~MEIFFReader>
         401bd7  jmp L401c08
L401bd9: 401bd9  lea ecx, [esp + 0x20]
         401bdd  push esi
         401bde  lea edx, [esp + 0x68]
         401be2  push ecx
         401be3  push edx
         401be4  call <void ReadGameInfo>
         401be9  add esp, 0xc
         401bec  lea ecx, [esp + 0x20]
         401bf0  call <void MEIFFReadChunk::Close>
         401bf5  lea ecx, [esp + 0x64]
         401bf9  mov b.[esp + 0xa4], 0x11
         401c01  call <MEIFFReader::~MEIFFReader>
         401c06  mov bl, 1
L401c08: 401c08  lea ecx, [esp + 0x60]
         401c0c  mov b.[esi + 0xf8], bl
         401c12  mov b.[esp + 0xa4], 0x10
         401c1a  call <??1CString@@QAE@XZ>
         401c1f  lea ecx, [esp + 0x54]
         401c23  mov b.[esp + 0xa4], 0xa
         401c2b  call <??1CString@@QAE@XZ>
         401c30  jmp L401eee
         401c35  lea eax, [esp + 0x38]
         401c39  push eax
         401c3a  call <CString GetModulePath>
         401c3f  add esp, 4
         401c42  push '\\Media\\GameInfo_french.iff'
         401c47  lea ecx, [esp + 0x48]
         401c4b  push eax
         401c4c  push ecx
         401c4d  mov b.[esp + 0xb0], 0x15
         401c55  call <??H@YG?AVCString@@ABV0@PBD@Z>
         401c5a  mov edi, [eax]
         401c5c  lea ecx, [esp + 0x64]
         401c60  push edi
         401c61  mov b.[esp + 0xa8], 0x16
         401c69  call <MEIFFReader::MEIFFReader>
         401c6e  mov al, b.[esp + 0x64]
         401c72  mov b.[esp + 0xa4], 0x17
         401c7a  cmp al, bl
         401c7c  jne L401c94
         401c7e  lea ecx, [esp + 0x64]
         401c82  mov b.[esp + 0xa4], 0x16
         401c8a  call <MEIFFReader::~MEIFFReader>
         401c8f  jmp L401d67
L401c94: 401c94  push 0x3dcccccd
         401c99  push ebx
         401c9a  lea ecx, [esp + 0x6c]
         401c9e  call <void MEIFFReader::SetProgress>
         401ca3  lea edx, [esp + 0x64]
         401ca7  lea ecx, [esp + 0x20]
         401cab  push edx
         401cac  call <MEIFFReadChunk::MEIFFReadChunk>
         401cb1  mov eax, [esp + 0x24]
         401cb5  mov ecx, [<MEIffID g_idGINF>]
         401cbb  cmp eax, ecx
         401cbd  je L401d38
         401cbf  lea ecx, [esp + 0x14]
         401cc3  push ecx
         401cc4  mov ecx, <MEIffID g_idGINF>
         401cc9  call <CString MEIffID::GetText>
         401cce  mov ebp, eax
         401cd0  lea edx, [esp + 0x18]
         401cd4  lea ecx, [esp + 0x24]
         401cd8  push edx
         401cd9  mov b.[esp + 0xa8], 0x18
         401ce1  call <CString MEIffID::GetText>
         401ce6  mov ecx, [ebp]
         401ce9  mov edx, [eax]
         401ceb  push ecx
         401cec  push edx
         401ced  push edi
         401cee  push 'ERROR: %s, unexpected chunk %s, expected %s.\n'
         401cf3  mov b.[esp + 0xb4], 0x19
         401cfb  call <void MEDebugPrint>
         401d00  add esp, 0x10
         401d03  lea ecx, [esp + 0x18]
         401d07  mov b.[esp + 0xa4], 0x18
         401d0f  call <??1CString@@QAE@XZ>
         401d14  lea ecx, [esp + 0x14]
         401d18  mov b.[esp + 0xa4], 0x17
         401d20  call <??1CString@@QAE@XZ>
         401d25  lea ecx, [esp + 0x64]
         401d29  mov b.[esp + 0xa4], 0x16
         401d31  call <MEIFFReader::~MEIFFReader>
         401d36  jmp L401d67
L401d38: 401d38  lea eax, [esp + 0x20]
         401d3c  push esi
         401d3d  lea ecx, [esp + 0x68]
         401d41  push eax
         401d42  push ecx
         401d43  call <void ReadGameInfo>
         401d48  add esp, 0xc
         401d4b  lea ecx, [esp + 0x20]
         401d4f  call <void MEIFFReadChunk::Close>
         401d54  lea ecx, [esp + 0x64]
         401d58  mov b.[esp + 0xa4], 0x16
         401d60  call <MEIFFReader::~MEIFFReader>
         401d65  mov bl, 1
L401d67: 401d67  lea ecx, [esp + 0x44]
         401d6b  mov b.[esi + 0xf8], bl
         401d71  mov b.[esp + 0xa4], 0x15
         401d79  call <??1CString@@QAE@XZ>
         401d7e  lea ecx, [esp + 0x38]
         401d82  mov b.[esp + 0xa4], 0xa
         401d8a  call <??1CString@@QAE@XZ>
         401d8f  jmp L401eee
         401d94  lea edx, [esp + 0x5c]
         401d98  push edx
         401d99  call <CString GetModulePath>
         401d9e  add esp, 4
         401da1  push '\\Media\\GameInfo_spanish.iff'
         401da6  push eax
         401da7  lea eax, [esp + 0x54]
         401dab  mov b.[esp + 0xac], 0x1a
         401db3  push eax
         401db4  call <??H@YG?AVCString@@ABV0@PBD@Z>
         401db9  mov eax, [eax]
         401dbb  push 0x3dcccccd
         401dc0  push ebx
         401dc1  push esi
         401dc2  push <MEIffID g_idGINF>
         401dc7  push eax
         401dc8  mov b.[esp + 0xb8], 0x1b
         401dd0  call <bool MEFindOnCD>
         401dd5  add esp, 0x14
         401dd8  lea ecx, [esp + 0x4c]
         401ddc  mov b.[esi + 0xf8], al
         401de2  mov b.[esp + 0xa4], 0x1a
         401dea  call <??1CString@@QAE@XZ>
         401def  lea ecx, [esp + 0x5c]
         401df3  mov b.[esp + 0xa4], 0xa
         401dfb  call <??1CString@@QAE@XZ>
         401e00  jmp L401eee
         401e05  lea ecx, [esp + 0x40]
         401e09  push ecx
         401e0a  call <CString GetModulePath>
         401e0f  add esp, 4
         401e12  push '\\Media\\GameInfo_italian.iff'
         401e17  lea edx, [esp + 0x40]
         401e1b  push eax
         401e1c  push edx
         401e1d  mov b.[esp + 0xb0], 0x1c
         401e25  call <??H@YG?AVCString@@ABV0@PBD@Z>
         401e2a  mov eax, [eax]
         401e2c  push 0x3dcccccd
         401e31  push ebx
         401e32  push esi
         401e33  push <MEIffID g_idGINF>
         401e38  push eax
         401e39  mov b.[esp + 0xb8], 0x1d
         401e41  call <bool MEFindOnCD>
         401e46  add esp, 0x14
         401e49  lea ecx, [esp + 0x3c]
         401e4d  mov b.[esi + 0xf8], al
         401e53  mov b.[esp + 0xa4], 0x1c
         401e5b  call <??1CString@@QAE@XZ>
         401e60  lea ecx, [esp + 0x40]
         401e64  mov b.[esp + 0xa4], 0xa
         401e6c  call <??1CString@@QAE@XZ>
         401e71  jmp L401eee
         401e73  lea eax, [esp + 0x1c]
         401e77  push eax
         401e78  call <CString GetModulePath>
         401e7d  add esp, 4
         401e80  push '\\Media\\GameInfo_dutch.iff'
         401e85  lea ecx, [esp + 0x4c]
         401e89  push eax
         401e8a  push ecx
         401e8b  mov b.[esp + 0xb0], 0x1e
         401e93  call <??H@YG?AVCString@@ABV0@PBD@Z>
         401e98  mov eax, [eax]
         401e9a  push 0x3dcccccd
         401e9f  push ebx
         401ea0  push esi
         401ea1  push <MEIffID g_idGINF>
         401ea6  push eax
         401ea7  mov b.[esp + 0xb8], 0x1f
         401eaf  call <bool MEFindOnCD>
         401eb4  add esp, 0x14
         401eb7  lea ecx, [esp + 0x48]
         401ebb  mov b.[esi + 0xf8], al
         401ec1  mov b.[esp + 0xa4], 0x1e
         401ec9  call <??1CString@@QAE@XZ>
         401ece  lea ecx, [esp + 0x1c]
         401ed2  mov b.[esp + 0xa4], 0xa
         401eda  call <??1CString@@QAE@XZ>
         401edf  jmp L401eee
L401ee1: 401ee1  push 'Unknown language setting in registry\n'
         401ee6  call <void MEDebugPrint>
         401eeb  add esp, 4
L401eee: 401eee  mov ecx, [esp + 0x9c]
         401ef5  mov eax, esi
         401ef7  pop edi
         401ef8  pop esi
         401ef9  pop ebp
         401efa  pop ebx
         401efb  mov fs:[0], ecx
         401f02  add esp, 0x98
         401f08  ret
         401f09  lea ecx, [ecx]
         401f0c  jae <b401f2c>
         401f0e  inc eax
         401f0f  add b.[ecx + ebx + 0x1ae90040], bl
         401f16  inc eax
         401f17  add b.[0x9400401c], dh
         401f1d  sbb eax, 0x1e050040
         401f22  inc eax
         401f23  .byte 0x00
