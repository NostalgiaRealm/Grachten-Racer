; CStage::CStage(const char* p_name)
=== B 411e40 (A 0x411340 ('CStage::CStage(const char* p_name)', 'game/itemlistsource.cpp', 'FUNCTION'))
         411e40  push -1
         411e42  push <b4e4e76>
         411e47  mov eax, fs:[0]
         411e4d  push eax
         411e4e  mov fs:[0], esp
         411e55  sub esp, 0x60
         411e58  push ebx
         411e59  push ebp
         411e5a  push esi
         411e5b  push edi
         411e5c  mov edi, [esp + 0x80]
         411e63  mov esi, ecx
         411e65  push edi
         411e66  mov [esp + 0x24], esi
         411e6a  call <??0CString@@QAE@PBD@Z>
         411e6f  mov cl, b.[esp + 0x80]
         411e76  mov eax, 1
         411e7b  xor ebx, ebx
         411e7d  mov [esi + 4], eax
         411e80  mov [esp + 0x78], ebx
         411e84  mov b.[esi + 8], cl
         411e87  mov [esi + 0xc], ebx
         411e8a  mov [esi + 0x10], ebx
         411e8d  mov [esi + 0x14], ebx
         411e90  mov dl, b.[esp + 0x80]
         411e97  mov [esi + 0x1c], ebx
         411e9a  mov b.[esi + 0x18], dl
         411e9d  mov [esi + 0x20], ebx
         411ea0  mov [esi + 0x24], ebx
         411ea3  mov cl, b.[esp + 0x80]
         411eaa  lea ebp, [esi + 0x28]
         411ead  mov [ebp], ebx
         411eb0  mov b.[esi + 0x2c], cl
         411eb3  mov [esi + 0x30], ebx
         411eb6  mov [esi + 0x34], ebx
         411eb9  mov [esi + 0x38], ebx
         411ebc  mov [esi + 0x3c], ebx
         411ebf  mov edx, [<_afxPchNil>]
         411ec5  mov [esi + 0x40], edx
         411ec8  mov [esi + 0x44], ebx
         411ecb  mov [esi + 0x48], ebx
         411ece  mov [esi + 0x4c], ebx
         411ed1  mov b.[esp + 0x82], 0x90
         411ed9  mov b.[esp + 0x81], 0x9f
         411ee1  mov b.[esp + 0x80], 0xdf
         411ee9  mov cl, b.[esp + 0x80]
         411ef0  mov b.[esp + 0x83], 0xff
         411ef8  mov [esi + 0x50], eax
         411efb  mov eax, [esp + 0x80]
         411f02  mov [esi + 0x58], ebx
         411f05  mov [esi + 0x54], eax
         411f08  mov [esi + 0x5c], 0x3f800000
         411f0f  mov [esi + 0x60], 0x38d1b717
         411f16  mov b.[esi + 0x64], cl
         411f19  mov [esi + 0x68], ebx
         411f1c  mov [esi + 0x6c], ebx
         411f1f  mov [esi + 0x70], ebx
         411f22  mov dl, b.[esp + 0x80]
         411f29  mov [esi + 0x78], ebx
         411f2c  mov b.[esi + 0x74], dl
         411f2f  mov [esi + 0x7c], ebx
         411f32  mov [esi + 0x80], ebx
         411f38  push edi
         411f39  lea ecx, [esp + 0x40]
         411f3d  mov b.[esp + 0x7c], 0xa
         411f42  call <MEIFFReader::MEIFFReader>
         411f47  mov al, b.[esp + 0x3c]
         411f4b  mov b.[esp + 0x78], 0xb
         411f50  cmp al, bl
         411f52  je L412009
         411f58  push 0x3dcccccd
         411f5d  push <void ShowLoadProgress>
         411f62  lea ecx, [esp + 0x44]
         411f66  call <void MEIFFReader::SetProgress>
         411f6b  lea eax, [esp + 0x3c]
         411f6f  lea ecx, [esp + 0x24]
         411f73  push eax
         411f74  call <MEIFFReadChunk::MEIFFReadChunk>
         411f79  mov ecx, [esp + 0x28]
         411f7d  mov eax, [<static MEIffID g_idSTAG>]
         411f82  cmp ecx, eax
         411f84  je L411fed
         411f86  lea edx, [esp + 0x18]
         411f8a  mov ecx, <static MEIffID g_idSTAG>
         411f8f  push edx
         411f90  call <CString MEIffID::GetText>
         411f95  mov [esp + 0x80], eax
         411f9c  lea eax, [esp + 0x14]
         411fa0  lea ecx, [esp + 0x28]
         411fa4  push eax
         411fa5  mov b.[esp + 0x7c], 0xc
         411faa  call <CString MEIffID::GetText>
         411faf  mov ecx, [esp + 0x80]
         411fb6  mov eax, [eax]
         411fb8  mov b.[esp + 0x78], 0xd
         411fbd  mov edx, [ecx]
         411fbf  push edx
         411fc0  push eax
         411fc1  push edi
         411fc2  push 'ERROR: %s, unexpected chunk %s, expected %s.\n'
         411fc7  call <void MEDebugPrint>
         411fcc  add esp, 0x10
         411fcf  lea ecx, [esp + 0x14]
         411fd3  mov b.[esp + 0x78], 0xc
         411fd8  call <??1CString@@QAE@XZ>
         411fdd  lea ecx, [esp + 0x18]
         411fe1  mov b.[esp + 0x78], 0xb
         411fe6  call <??1CString@@QAE@XZ>
         411feb  jmp L412009
L411fed: 411fed  lea ecx, [esp + 0x24]
         411ff1  push esi
         411ff2  lea edx, [esp + 0x40]
         411ff6  push ecx
         411ff7  push edx
         411ff8  call <void ReadStage>
         411ffd  add esp, 0xc
         412000  lea ecx, [esp + 0x24]
         412004  call <void MEIFFReadChunk::Close>
L412009: 412009  lea ecx, [esp + 0x3c]
         41200d  mov b.[esp + 0x78], 0xa
         412012  call <MEIFFReader::~MEIFFReader>
         412017  push '\\path.iff'
         41201c  push ecx
         41201d  mov ecx, esp
         41201f  mov [esp + 0x88], esp
         412026  push edi
         412027  call <??0CString@@QAE@PBD@Z>
         41202c  lea eax, [esp + 0x24]
         412030  push eax
         412031  call <CString MEGetFolder>
         412036  add esp, 8
         412039  lea ecx, [esp + 0x18]
         41203d  push eax
         41203e  push ecx
         41203f  mov b.[esp + 0x84], 0xe
         412047  call <??H@YG?AVCString@@ABV0@PBD@Z>
         41204c  mov ecx, eax
         41204e  mov b.[esp + 0x78], 0xf
         412053  call <void* CMenuControlHolder::Get>
         412058  push eax
         412059  lea ecx, [esp + 0x40]
         41205d  mov [esp + 0x84], eax
         412064  mov [ebp], ebx
         412067  call <MEIFFReader::MEIFFReader>
         41206c  mov al, b.[esp + 0x3c]
         412070  mov b.[esp + 0x78], 0x10
         412075  cmp al, bl
         412077  je L412102
         41207d  push 0x3dcccccd
         412082  push ebx
         412083  lea ecx, [esp + 0x44]
         412087  call <void MEIFFReader::SetProgress>
         41208c  lea edx, [esp + 0x3c]
         412090  lea ecx, [esp + 0x24]
         412094  push edx
         412095  call <MEIFFReadChunk::MEIFFReadChunk>
         41209a  mov eax, [esp + 0x28]
         41209e  mov ecx, [<MEIffID g_pathIdLINK>]
         4120a4  cmp eax, ecx
         4120a6  je L4120e6
         4120a8  lea ecx, [esp + 0x18]
         4120ac  push ecx
         4120ad  lea ecx, [esp + 0x2c]
         4120b1  call <CString MEIffID::GetText>
         4120b6  mov edx, [eax]
         4120b8  mov eax, [esp + 0x80]
         4120bf  push edx
         4120c0  push eax
         4120c1  push 'ERROR: %s, unexpected chunk %s, expected link.\n'
         4120c6  mov b.[esp + 0x84], 0x11
         4120ce  call <void MEDebugPrint>
         4120d3  add esp, 0xc
         4120d6  lea ecx, [esp + 0x18]
         4120da  mov b.[esp + 0x78], 0x10
         4120df  call <??1CString@@QAE@XZ>
         4120e4  jmp L412102
L4120e6: 4120e6  lea ecx, [esp + 0x24]
         4120ea  push ebp
         4120eb  lea edx, [esp + 0x40]
         4120ef  push ecx
         4120f0  push edx
         4120f1  call <void ReadPathNodeLink>
         4120f6  add esp, 0xc
         4120f9  lea ecx, [esp + 0x24]
         4120fd  call <void MEIFFReadChunk::Close>
L412102: 412102  lea ecx, [esp + 0x3c]
         412106  mov b.[esp + 0x78], 0xf
         41210b  call <MEIFFReader::~MEIFFReader>
         412110  lea ecx, [esp + 0x14]
         412114  mov b.[esp + 0x78], 0xe
         412119  call <??1CString@@QAE@XZ>
         41211e  lea ecx, [esp + 0x1c]
         412122  mov b.[esp + 0x78], 0xa
         412127  call <??1CString@@QAE@XZ>
         41212c  mov ecx, [ebp]
         41212f  cmp ecx, ebx
         412131  je L412138
         412133  call <void CPathNode::UpdateTurns>
L412138: 412138  push 'water.bmp'
         41213d  push ecx
         41213e  mov ecx, esp
         412140  mov [esp + 0x88], esp
         412147  push edi
         412148  call <??0CString@@QAE@PBD@Z>
         41214d  lea eax, [esp + 0x88]
         412154  push eax
         412155  call <CString MEGetFolder>
         41215a  add esp, 8
         41215d  lea ecx, [esp + 0x14]
         412161  push eax
         412162  push ecx
         412163  mov b.[esp + 0x84], 0x12
         41216b  call <??H@YG?AVCString@@ABV0@PBD@Z>
         412170  lea ecx, [esp + 0x80]
         412177  mov b.[esp + 0x78], 0x14
         41217c  call <??1CString@@QAE@XZ>
         412181  lea ecx, [esp + 0x10]
         412185  call <?MakeUpper@CString@@QAEXXZ>
         41218a  lea edx, [esp + 0x10]
         41218e  mov ecx, <METextureCache g_textureCache; // name guessed>
         412193  push edx
         412194  call <METextureInfo* METextureCache::Find>
         412199  test eax, eax
         41219b  je L4121f8
         41219d  mov eax, [<CObjectList g_objectList>]
         4121a2  cmp eax, ebx
         4121a4  je L4121f8
         4121a6  cmp [eax + 0x20], ebx
         4121a9  je L4121f8
         4121ab  push ecx
         4121ac  mov ecx, esp
         4121ae  mov [esp + 0x20], esp
         4121b2  push edi
         4121b3  call <??0CString@@QAE@PBD@Z>
         4121b8  lea eax, [esp + 0x20]
         4121bc  push eax
         4121bd  call <CString MEGetFolder>
         4121c2  add esp, 8
         4121c5  mov eax, [eax]
         4121c7  mov ecx, <CString MEMaterial::s_textureFolder>
         4121cc  push eax
         4121cd  mov b.[esp + 0x7c], 0x15
         4121d2  call <??4CString@@QAEABV0@PBD@Z>
         4121d7  lea ecx, [esp + 0x1c]
         4121db  mov b.[esp + 0x78], 0x14
         4121e0  call <??1CString@@QAE@XZ>
         4121e5  mov ecx, [<CObjectList g_objectList>]
         4121eb  mov edx, [esp + 0x10]
         4121ef  push edx
         4121f0  mov ecx, [ecx + 0x20]
         4121f3  call <b454ab0>
L4121f8: 4121f8  lea ecx, [esp + 0x10]
         4121fc  mov b.[esp + 0x78], 0xa
         412201  call <??1CString@@QAE@XZ>
         412206  mov ecx, [esp + 0x70]
         41220a  mov eax, esi
         41220c  pop edi
         41220d  pop esi
         41220e  pop ebp
         41220f  mov fs:[0], ecx
         412216  pop ebx
         412217  add esp, 0x6c
         41221a  ret 4
