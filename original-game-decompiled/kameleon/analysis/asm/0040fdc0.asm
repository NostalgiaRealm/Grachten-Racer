; void ReadScenery(MEIFFReader& p_reader, MEIFFReadChunk& p_chunk, CScenery* p_source)
=== B 40fdc0 (A 0x40f290 ('void ReadScenery(MEIFFReader& p_reader, MEIFFReadChunk& p_chunk, CScenery* p_source)', 'game/iffids/ids_0040db40.cpp', 'FUNCTION'))
         40fdc0  mov eax, fs:[0]
         40fdc6  push -1
         40fdc8  push <b4e4c48>
         40fdcd  push eax
         40fdce  mov fs:[0], esp
         40fdd5  sub esp, 0xf8
         40fddb  mov [<a520014>], 0x3e99999a
         40fde5  push ebx
         40fde6  push ebp
         40fde7  push esi
         40fde8  push edi
         40fde9  mov edi, [esp + 0x11c]
         40fdf0  mov al, b.[edi + 0x10]
         40fdf3  test al, al
         40fdf5  je L4108eb
         40fdfb  mov eax, [edi + 4]
         40fdfe  mov ecx, [<MEIffID g_itemSourceIdSCEN>]
         40fe04  cmp eax, ecx
         40fe06  jne L4108eb
         40fe0c  push <a50a0ec>
         40fe11  lea ecx, [esp + 0x48]
         40fe15  call <??0CString@@QAE@PBD@Z>
         40fe1a  mov esi, eax
         40fe1c  lea ecx, [esp + 0x5c]
         40fe20  mov [esp + 0x110], 0
         40fe2b  push ecx
         40fe2c  call <CString GetModulePath>
         40fe31  add esp, 4
         40fe34  push esi
         40fe35  lea edx, [esp + 0x1c]
         40fe39  push eax
         40fe3a  push edx
         40fe3b  mov b.[esp + 0x11c], 1
         40fe43  call <??H@YG?AVCString@@ABV0@0@Z>
         40fe48  lea ecx, [esp + 0x5c]
         40fe4c  mov b.[esp + 0x110], 4
         40fe54  call <??1CString@@QAE@XZ>
         40fe59  lea ecx, [esp + 0x44]
         40fe5d  mov b.[esp + 0x110], 3
         40fe65  call <??1CString@@QAE@XZ>
         40fe6a  mov ecx, edi
         40fe6c  call <bool MEIFFReadChunk::NextChunk>
         40fe71  test al, al
         40fe73  je L4108d7
         40fe79  mov edi, [esp + 0x120]
         40fe80  mov ebp, [esp + 0x118]
         40fe87  jmp L40fe90
L40fe89: 40fe89  mov edi, [esp + 0x120]
L40fe90: 40fe90  mov ebx, [<GetTickCount>]
         40fe96  push ebp
         40fe97  lea ecx, [esp + 0xf4]
         40fe9e  call <MEIFFReadChunk::MEIFFReadChunk>
         40fea3  mov eax, [esp + 0xf4]
         40feaa  mov ecx, [<static MEIffID g_idLVFN>]
         40feb0  cmp eax, ecx
         40feb2  jne L410009
         40feb8  mov ecx, [edi + 8]
         40febb  lea esi, [edi + 8]
         40febe  test ecx, ecx
         40fec0  je L40fedf
         40fec2  mov eax, [ecx]
         40fec4  call [eax + 4]
         40fec7  mov ecx, [esi]
         40fec9  test ecx, ecx
         40fecb  je L40fedf
         40fecd  call <int MEReferencable::ReleaseCount>
         40fed2  mov ecx, esi
         40fed4  mov [esi], 0
         40feda  call <void CRefHolder::AddRefHolder>
L40fedf: 40fedf  mov ecx, [esp + 0x120]
         40fee6  mov edx, [esp + 0x118]
         40feed  lea edi, [ecx + 0xc]
         40fef0  push edi
         40fef1  push edx
         40fef2  call <void ReadIffString>
         40fef7  add esp, 8
         40fefa  call [<GetTickCount>]
         40ff00  mov ebp, eax
         40ff02  lea eax, [esp + 0x18]
         40ff06  push edi
         40ff07  lea ecx, [esp + 0x50]
         40ff0b  push eax
         40ff0c  push ecx
         40ff0d  mov [<a520014>], 0x3f19999a
         40ff17  call <??H@YG?AVCString@@ABV0@0@Z>
         40ff1c  mov eax, [eax]
         40ff1e  push 0x3c23d70a
         40ff23  push <void ShowLoadProgress>
         40ff28  push eax
         40ff29  mov b.[esp + 0x11c], 5
         40ff31  call <#pragma inline_depth>
         40ff36  mov ecx, [esi]
         40ff38  mov ebx, eax
         40ff3a  add esp, 0xc
         40ff3d  cmp ecx, ebx
         40ff3f  je L40ff59
         40ff41  test ecx, ecx
         40ff43  je L40ff50
         40ff45  call <int MEReferencable::ReleaseCount>
         40ff4a  mov [esi], 0
L40ff50: 40ff50  mov ecx, esi
         40ff52  mov [esi], ebx
         40ff54  call <void CRefHolder::AddRefHolder>
L40ff59: 40ff59  lea ecx, [esp + 0x4c]
         40ff5d  mov b.[esp + 0x110], 3
         40ff65  call <??1CString@@QAE@XZ>
         40ff6a  push '\\NAMES.IFF'
         40ff6f  push ecx
         40ff70  mov ecx, esp
         40ff72  mov [esp + 0x24], esp
         40ff76  push edi
         40ff77  call <??0CString@@QAE@ABV0@@Z>
         40ff7c  lea edx, [esp + 0x60]
         40ff80  push edx
         40ff81  call <CString MEGetFolder>
         40ff86  add esp, 8
         40ff89  push eax
         40ff8a  lea eax, [esp + 0x40]
         40ff8e  push eax
         40ff8f  mov b.[esp + 0x11c], 6
         40ff97  call <??H@YG?AVCString@@ABV0@PBD@Z>
         40ff9c  mov eax, [eax]
         40ff9e  mov esi, [esi]
         40ffa0  push eax
         40ffa1  mov ecx, esi
         40ffa3  mov b.[esp + 0x114], 7
         40ffab  call <void CLevel::ReadNames>
         40ffb0  lea ecx, [esp + 0x38]
         40ffb4  mov b.[esp + 0x110], 6
         40ffbc  call <??1CString@@QAE@XZ>
         40ffc1  lea ecx, [esp + 0x58]
         40ffc5  mov b.[esp + 0x110], 3
         40ffcd  call <??1CString@@QAE@XZ>
         40ffd2  fld [<a520010>]
         40ffd8  fadd [<a520014>]
         40ffde  mov [<a520014>], 0x3e99999a
         40ffe8  fstp [<a520010>]
         40ffee  call [<GetTickCount>]
         40fff4  sub eax, ebp
         40fff6  push eax
         40fff7  push 'Loading of level took: %d ms\n'
         40fffc  call <void MEDebugPrint>
         410001  add esp, 8
         410004  jmp L4108a9
L410009: 410009  cmp eax, [<static MEIffID g_idCBFN>]
         41000f  jne L410270
         410015  mov ecx, [edi + 0x10]
         410018  lea esi, [edi + 0x10]
         41001b  test ecx, ecx
         41001d  je L41003c
         41001f  mov edx, [ecx]
         410021  call [edx + 4]
         410024  mov ecx, [esi]
         410026  test ecx, ecx
         410028  je L41003c
         41002a  call <int MEReferencable::ReleaseCount>
         41002f  mov ecx, esi
         410031  mov [esi], 0
         410037  call <void CRefHolder::AddRefHolder>
L41003c: 41003c  add edi, 0x14
         41003f  push edi
         410040  push ebp
         410041  call <void ReadIffString>
         410046  add esp, 8
         410049  call ebx
         41004b  push 0xcc
         410050  mov [esp + 0x18], eax
         410054  mov [<a520014>], 0x3d75c28f
         41005e  call <??2@YAPAXI@Z>
         410063  add esp, 4
         410066  mov [esp + 0x1c], eax
         41006a  test eax, eax
         41006c  mov b.[esp + 0x110], 8
         410074  je L410081
         410076  mov ecx, eax
         410078  call <CCanalBounds::CCanalBounds>
         41007d  mov ebx, eax
         41007f  jmp L410083
L410081: 410081  xor ebx, ebx
L410083: 410083  mov ecx, [esi]
         410085  mov b.[esp + 0x110], 3
         41008d  cmp ecx, ebx
         41008f  je L4100a9
         410091  test ecx, ecx
         410093  je L4100a0
         410095  call <int MEReferencable::ReleaseCount>
         41009a  mov [esi], 0
L4100a0: 4100a0  mov ecx, esi
         4100a2  mov [esi], ebx
         4100a4  call <void CRefHolder::AddRefHolder>
L4100a9: 4100a9  mov ebx, [esi]
         4100ab  lea eax, [esp + 0x18]
         4100af  push edi
         4100b0  lea ecx, [esp + 0x4c]
         4100b4  push eax
         4100b5  push ecx
         4100b6  call <??H@YG?AVCString@@ABV0@0@Z>
         4100bb  mov edi, [eax]
         4100bd  lea ecx, [esp + 0xbc]
         4100c4  push edi
         4100c5  mov b.[esp + 0x114], 9
         4100cd  call <MEIFFReader::MEIFFReader>
         4100d2  mov al, b.[esp + 0xbc]
         4100d9  mov b.[esp + 0x110], 0xa
         4100e1  test al, al
         4100e3  jne L410100
         4100e5  lea ecx, [esp + 0xbc]
         4100ec  mov b.[esp + 0x110], 9
         4100f4  call <MEIFFReader::~MEIFFReader>
         4100f9  xor al, al
         4100fb  jmp L4101fa
L410100: 410100  push 0x3dcccccd
         410105  push <void ShowLoadProgress>
         41010a  lea ecx, [esp + 0xc4]
         410111  call <void MEIFFReader::SetProgress>
         410116  lea edx, [esp + 0xbc]
         41011d  lea ecx, [esp + 0xa4]
         410124  push edx
         410125  call <MEIFFReadChunk::MEIFFReadChunk>
         41012a  mov eax, [esp + 0xa8]
         410131  mov ecx, [<static MEIffID g_idCBND>]
         410137  cmp eax, ecx
         410139  je L4101bf
         41013f  lea ecx, [esp + 0x30]
         410143  push ecx
         410144  mov ecx, <static MEIffID g_idCBND>
         410149  call <CString MEIffID::GetText>
         41014e  mov ebx, eax
         410150  lea edx, [esp + 0x40]
         410154  lea ecx, [esp + 0xa8]
         41015b  push edx
         41015c  mov b.[esp + 0x114], 0xb
         410164  call <CString MEIffID::GetText>
         410169  mov ecx, [ebx]
         41016b  mov edx, [eax]
         41016d  push ecx
         41016e  push edx
         41016f  push edi
         410170  push 'ERROR: %s, unexpected chunk %s, expected %s.\n'
         410175  mov b.[esp + 0x120], 0xc
         41017d  call <void MEDebugPrint>
         410182  add esp, 0x10
         410185  lea ecx, [esp + 0x40]
         410189  mov b.[esp + 0x110], 0xb
         410191  call <??1CString@@QAE@XZ>
         410196  lea ecx, [esp + 0x30]
         41019a  mov b.[esp + 0x110], 0xa
         4101a2  call <??1CString@@QAE@XZ>
         4101a7  lea ecx, [esp + 0xbc]
         4101ae  mov b.[esp + 0x110], 9
         4101b6  call <MEIFFReader::~MEIFFReader>
         4101bb  xor al, al
         4101bd  jmp L4101fa
L4101bf: 4101bf  lea eax, [esp + 0xa4]
         4101c6  push ebx
         4101c7  lea ecx, [esp + 0xc0]
         4101ce  push eax
         4101cf  push ecx
         4101d0  call <void ReadCanalBounds>
         4101d5  add esp, 0xc
         4101d8  lea ecx, [esp + 0xa4]
         4101df  call <void MEIFFReadChunk::Close>
         4101e4  lea ecx, [esp + 0xbc]
         4101eb  mov b.[esp + 0x110], 9
         4101f3  call <MEIFFReader::~MEIFFReader>
         4101f8  mov al, 1
L4101fa: 4101fa  test al, al
         4101fc  lea ecx, [esp + 0x48]
         410200  mov b.[esp + 0x110], 3
         410208  sete bl
         41020b  call <??1CString@@QAE@XZ>
         410210  test bl, bl
         410212  je L410237
         410214  mov ecx, [esi]
         410216  test ecx, ecx
         410218  je L410237
         41021a  mov edx, [ecx]
         41021c  call [edx + 4]
         41021f  mov ecx, [esi]
         410221  test ecx, ecx
         410223  je L410237
         410225  call <int MEReferencable::ReleaseCount>
         41022a  mov ecx, esi
         41022c  mov [esi], 0
         410232  call <void CRefHolder::AddRefHolder>
L410237: 410237  fld [<a520010>]
         41023d  fadd [<a520014>]
         410243  mov [<a520014>], 0x3e99999a
         41024d  fstp [<a520010>]
         410253  call [<GetTickCount>]
         410259  sub eax, [esp + 0x14]
         41025d  push eax
         41025e  push 'Loading of canal bounds took: %d ms\n'
         410263  call <void MEDebugPrint>
         410268  add esp, 8
         41026b  jmp L4108b0
L410270: 410270  cmp eax, [<static MEIffID g_idBBFN>]
         410276  jne L410382
         41027c  mov ecx, [edi + 0x18]
         41027f  lea esi, [edi + 0x18]
         410282  test ecx, ecx
         410284  je L4102a3
         410286  mov eax, [ecx]
         410288  call [eax + 4]
         41028b  mov ecx, [esi]
         41028d  test ecx, ecx
         41028f  je L4102a3
         410291  call <int MEReferencable::ReleaseCount>
         410296  mov ecx, esi
         410298  mov [esi], 0
         41029e  call <void CRefHolder::AddRefHolder>
L4102a3: 4102a3  add edi, 0x1c
         4102a6  push edi
         4102a7  push ebp
         4102a8  call <void ReadIffString>
         4102ad  add esp, 8
         4102b0  call ebx
         4102b2  push 0xb0
         4102b7  mov [esp + 0x18], eax
         4102bb  call <??2@YAPAXI@Z>
         4102c0  add esp, 4
         4102c3  mov [esp + 0x1c], eax
         4102c7  test eax, eax
         4102c9  mov b.[esp + 0x110], 0xd
         4102d1  je L4102de
         4102d3  mov ecx, eax
         4102d5  call <CBridgeBounds::CBridgeBounds>
         4102da  mov ebx, eax
         4102dc  jmp L4102e0
L4102de: 4102de  xor ebx, ebx
L4102e0: 4102e0  mov ecx, [esi]
         4102e2  mov b.[esp + 0x110], 3
         4102ea  cmp ecx, ebx
         4102ec  je L410306
         4102ee  test ecx, ecx
         4102f0  je L4102fd
         4102f2  call <int MEReferencable::ReleaseCount>
         4102f7  mov [esi], 0
L4102fd: 4102fd  mov ecx, esi
         4102ff  mov [esi], ebx
         410301  call <void CRefHolder::AddRefHolder>
L410306: 410306  lea ecx, [esp + 0x18]
         41030a  push edi
         41030b  lea edx, [esp + 0x58]
         41030f  push ecx
         410310  push edx
         410311  call <??H@YG?AVCString@@ABV0@0@Z>
         410316  mov eax, [eax]
         410318  mov ecx, [esi]
         41031a  push eax
         41031b  mov b.[esp + 0x114], 0xe
         410323  call <bool CBridgeBounds::Load>
         410328  test al, al
         41032a  lea ecx, [esp + 0x54]
         41032e  mov b.[esp + 0x110], 3
         410336  sete bl
         410339  call <??1CString@@QAE@XZ>
         41033e  test bl, bl
         410340  je L410365
         410342  mov ecx, [esi]
         410344  test ecx, ecx
         410346  je L410365
         410348  mov eax, [ecx]
         41034a  call [eax + 4]
         41034d  mov ecx, [esi]
         41034f  test ecx, ecx
         410351  je L410365
         410353  call <int MEReferencable::ReleaseCount>
         410358  mov ecx, esi
         41035a  mov [esi], 0
         410360  call <void CRefHolder::AddRefHolder>
L410365: 410365  call [<GetTickCount>]
         41036b  sub eax, [esp + 0x14]
         41036f  push eax
         410370  push 'Loading of bridge bounds took: %d ms\n'
         410375  call <void MEDebugPrint>
         41037a  add esp, 8
         41037d  jmp L4108b0
L410382: 410382  cmp eax, [<static MEIffID g_idWFN>]
         410388  jne L410563
         41038e  mov ecx, [edi + 0x20]
         410391  lea esi, [edi + 0x20]
         410394  test ecx, ecx
         410396  je L4103b5
         410398  mov edx, [ecx]
         41039a  call [edx + 4]
         41039d  mov ecx, [esi]
         41039f  test ecx, ecx
         4103a1  je L4103b5
         4103a3  call <int MEReferencable::ReleaseCount>
         4103a8  mov ecx, esi
         4103aa  mov [esi], 0
         4103b0  call <void CRefHolder::AddRefHolder>
L4103b5: 4103b5  mov ebp, [esp + 0x120]
         4103bc  mov eax, [esp + 0x118]
         4103c3  lea edi, [ebp + 0x24]
         4103c6  push edi
         4103c7  push eax
         4103c8  call <void ReadIffString>
         4103cd  mov ecx, [esp + 0x120]
         4103d4  lea ebx, [ebp + 0x28]
         4103d7  push ebx
         4103d8  push ecx
         4103d9  call <void ReadIffString>
         4103de  mov edx, [esp + 0x128]
         4103e5  add ebp, 0x2c
         4103e8  push ebp
         4103e9  push edx
         4103ea  call <void ReadIffString>
         4103ef  add esp, 0x18
         4103f2  mov ecx, <a51ffa8>
         4103f7  call <int CGameConfig::GetWaterDetail>
         4103fc  mov [esp + 0x14], eax
         410400  call [<GetTickCount>]
         410406  push 0x164
         41040b  mov [esp + 0x20], eax
         41040f  call <??2@YAPAXI@Z>
         410414  add esp, 4
         410417  mov [esp + 0x20], eax
         41041b  test eax, eax
         41041d  mov b.[esp + 0x110], 0xf
         410425  je L410434
         410427  mov ecx, eax
         410429  call <CWaterControl::CWaterControl>
         41042e  mov [esp + 0x20], eax
         410432  jmp L41043a
L410434: 410434  xor eax, eax
         410436  mov [esp + 0x20], eax
L41043a: 41043a  mov ecx, [esi]
         41043c  mov b.[esp + 0x110], 3
         410444  cmp ecx, eax
         410446  je L410464
         410448  test ecx, ecx
         41044a  je L41045b
         41044c  call <int MEReferencable::ReleaseCount>
         410451  mov eax, [esp + 0x20]
         410455  mov [esi], 0
L41045b: 41045b  test eax, eax
         41045d  mov [esi], eax
         41045f  je L410464
         410461  inc [eax + 4]
L410464: 410464  mov eax, [esp + 0x14]
         410468  mov ecx, [esi]
         41046a  push eax
         41046b  call <void CWaterControl::SetQuality>
         410470  mov eax, [esp + 0x14]
         410474  sub eax, 0
         410477  je L4104eb
         410479  dec eax
         41047a  je L4104b7
         41047c  dec eax
         41047d  jne L410522
         410483  lea ecx, [esp + 0x18]
         410487  push ebp
         410488  lea edx, [esp + 0x54]
         41048c  push ecx
         41048d  push edx
         41048e  call <??H@YG?AVCString@@ABV0@0@Z>
         410493  mov eax, [eax]
         410495  mov ecx, [esi]
         410497  push eax
         410498  mov b.[esp + 0x114], 0x12
         4104a0  call <bool CWaterControl::Load>
         4104a5  mov b.[esp + 0x13], al
         4104a9  mov b.[esp + 0x110], 3
         4104b1  lea ecx, [esp + 0x50]
         4104b5  jmp L41051d
L4104b7: 4104b7  lea eax, [esp + 0x18]
         4104bb  push ebx
         4104bc  lea ecx, [esp + 0x38]
         4104c0  push eax
         4104c1  push ecx
         4104c2  call <??H@YG?AVCString@@ABV0@0@Z>
         4104c7  mov eax, [eax]
         4104c9  mov ecx, [esi]
         4104cb  push eax
         4104cc  mov b.[esp + 0x114], 0x11
         4104d4  call <bool CWaterControl::Load>
         4104d9  mov b.[esp + 0x13], al
         4104dd  mov b.[esp + 0x110], 3
         4104e5  lea ecx, [esp + 0x34]
         4104e9  jmp L41051d
L4104eb: 4104eb  lea edx, [esp + 0x18]
         4104ef  push edi
         4104f0  lea eax, [esp + 0x40]
         4104f4  push edx
         4104f5  push eax
         4104f6  call <??H@YG?AVCString@@ABV0@0@Z>
         4104fb  mov eax, [eax]
         4104fd  mov ecx, [esi]
         4104ff  push eax
         410500  mov b.[esp + 0x114], 0x10
         410508  call <bool CWaterControl::Load>
         41050d  mov b.[esp + 0x13], al
         410511  mov b.[esp + 0x110], 3
         410519  lea ecx, [esp + 0x3c]
L41051d: 41051d  call <??1CString@@QAE@XZ>
L410522: 410522  mov al, b.[esp + 0x13]
         410526  test al, al
         410528  jne L410546
         41052a  mov ecx, [esi]
         41052c  test ecx, ecx
         41052e  je L410546
         410530  mov edx, [ecx]
         410532  call [edx + 4]
         410535  mov ecx, [esi]
         410537  test ecx, ecx
         410539  je L410546
         41053b  call <int MEReferencable::ReleaseCount>
         410540  mov [esi], 0
L410546: 410546  call [<GetTickCount>]
         41054c  sub eax, [esp + 0x1c]
         410550  push eax
         410551  push 'Loading of water took: %d ms\n'
         410556  call <void MEDebugPrint>
         41055b  add esp, 8
         41055e  jmp L4108a9
L410563: 410563  cmp eax, [<static MEIffID g_idSTSC>]
         410569  jne L4106a8
         41056f  mov ecx, <a51ffa8>
         410574  call <int CGameConfig::GetSceneryDetail>
         410579  cmp eax, 4
         41057c  je L4108b0
         410582  mov eax, [<_afxPchNil>]
         410587  mov [esp + 0x60], eax
         41058b  mov [esp + 0x64], eax
         41058f  lea ecx, [esp + 0x68]
         410593  mov b.[esp + 0x110], 0x14
         41059b  call <METransform::METransform>
         4105a0  mov eax, 2
         4105a5  xor esi, esi
         4105a7  mov b.[esp + 0x98], 0
         4105af  mov [esp + 0x9c], eax
         4105b6  mov [esp + 0xa0], esi
         4105bd  mov [esp + 0x14], eax
         4105c1  lea eax, [esp + 0x60]
         4105c5  push eax
         4105c6  push ebp
         4105c7  mov b.[esp + 0x118], 0x15
         4105cf  call <void ReadIffString>
         4105d4  lea ecx, [esp + 0x70]
         4105d8  push ecx
         4105d9  push ebp
         4105da  call <void ReadTransform>
         4105df  lea edx, [esp + 0x74]
         4105e3  push edx
         4105e4  push ebp
         4105e5  call <void ReadIffString>
         4105ea  lea eax, [esp + 0xb0]
         4105f1  push eax
         4105f2  push ebp
         4105f3  call <void ReadIffBool>
         4105f8  lea ecx, [esp + 0x34]
         4105fc  push ecx
         4105fd  push ebp
         4105fe  call <void ReadIffInt>
         410603  mov ecx, [esp + 0xc8]
         41060a  mov edx, [esp + 0x3c]
         41060e  add esp, 0x28
         410611  cmp ecx, esi
         410613  mov [esp + 0x9c], edx
         41061a  je L410628
         41061c  call <int MEReferencable::ReleaseCount>
         410621  mov [esp + 0xa0], esi
L410628: 410628  mov ecx, <a51ffa8>
         41062d  call <int CGameConfig::GetSceneryDetail>
         410632  cmp [esp + 0x9c], eax
         410639  jg L41064c
         41063b  mov ecx, [esp + 0x120]
         410642  lea eax, [esp + 0x60]
         410646  push eax
         410647  call <CSceneryItem* CScenery::AddEntry>
L41064c: 41064c  mov eax, [esp + 0xa0]
         410653  mov b.[esp + 0x110], 0x17
         41065b  cmp eax, esi
         41065d  je L410681
         41065f  mov edi, [eax + 4]
         410662  mov ecx, eax
         410664  add eax, 4
         410667  dec edi
         410668  mov edx, edi
         41066a  cmp edx, esi
         41066c  mov [eax], edi
         41066e  jne L41067a
         410670  cmp ecx, esi
         410672  je L41067a
         410674  mov edx, [ecx]
         410676  push 1
         410678  call [edx]
L41067a: 41067a  mov [esp + 0xa0], esi
L410681: 410681  lea ecx, [esp + 0x64]
         410685  mov b.[esp + 0x110], 0x16
         41068d  call <??1CString@@QAE@XZ>
         410692  lea ecx, [esp + 0x60]
         410696  mov b.[esp + 0x110], 3
         41069e  call <??1CString@@QAE@XZ>
         4106a3  jmp L4108b0
L4106a8: 4106a8  cmp eax, [<static MEIffID g_idBOOK>]
         4106ae  jne L4108b0
         4106b4  lea eax, [esp + 0x24]
         4106b8  mov [esp + 0x24], 0
         4106c0  push eax
         4106c1  push ebp
         4106c2  mov [esp + 0x30], 0
         4106ca  mov [esp + 0x34], 0
         4106d2  call <void ReadIffFloat>
         4106d7  lea ecx, [esp + 0x30]
         4106db  push ecx
         4106dc  push ebp
         4106dd  call <void ReadIffFloat>
         4106e2  lea edx, [esp + 0x3c]
         4106e6  push edx
         4106e7  push ebp
         4106e8  call <void ReadIffFloat>
         4106ed  mov eax, [esp + 0x138]
         4106f4  add esp, 0x18
         4106f7  mov edi, [eax + 0x50]
         4106fa  mov ecx, [eax + 0x54]
         4106fd  lea esi, [eax + 0x48]
         410700  sub ecx, edi
         410702  mov eax, 0x2aaaaaab
         410707  imul ecx
         410709  sar edx, 1
         41070b  mov ecx, edx
         41070d  shr ecx, 0x1f
         410710  add edx, ecx
         410712  cmp edx, 1
         410715  jae L4107cc
         41071b  mov ecx, esi
         41071d  call <?size@?$vector@UMEVideoListItem@@V?$allocator@UMEVideoListItem@@@std@@>
         410722  cmp eax, 1
         410725  jbe L410732
         410727  mov ecx, esi
         410729  call <?size@?$vector@UMEVideoListItem@@V?$allocator@UMEVideoListItem@@@std@@>
         41072e  mov ebp, eax
         410730  jmp L410737
L410732: 410732  mov ebp, 1
L410737: 410737  mov ecx, esi
         410739  call <?size@?$vector@UMEVideoListItem@@V?$allocator@UMEVideoListItem@@@std@@>
         41073e  mov ebx, eax
         410740  add ebx, ebp
         410742  mov eax, ebx
         410744  jns L410748
         410746  xor eax, eax
L410748: 410748  lea edx, [eax + eax*2]
         41074b  shl edx, 2
         41074e  push edx
         41074f  call <??2@YAPAXI@Z>
         410754  add esp, 4
         410757  mov ebp, eax
         410759  mov eax, [esi + 4]
         41075c  mov ecx, esi
         41075e  push ebp
         41075f  push edi
         410760  push eax
         410761  call <std::vector<MEVector3,std::allocator<MEVector3> >::_Ucopy>
         410766  lea ecx, [esp + 0x24]
         41076a  mov [esp + 0x1c], eax
         41076e  push ecx
         41076f  push 1
         410771  push eax
         410772  mov ecx, esi
         410774  call <std::vector<MEVector3,std::allocator<MEVector3> >::_Ufill>
         410779  mov edx, [esp + 0x1c]
         41077d  mov eax, [esi + 8]
         410780  add edx, 0xc
         410783  mov ecx, esi
         410785  push edx
         410786  push eax
         410787  push edi
         410788  call <std::vector<MEVector3,std::allocator<MEVector3> >::_Ucopy>
         41078d  mov ecx, [esi + 8]
         410790  mov edx, [esi + 4]
         410793  push ecx
         410794  push edx
         410795  mov ecx, esi
         410797  call <std::vector<MEAudioSource *,std::allocator<MEAudioSource *> >::_Destro>
         41079c  mov eax, [esi + 4]
         41079f  push eax
         4107a0  call <??3@YAXPAX@Z>
         4107a5  lea eax, [ebx + ebx*2]
         4107a8  add esp, 4
         4107ab  lea ecx, [ebp + eax*4]
         4107af  mov [esi + 0xc], ecx
         4107b2  mov ecx, esi
         4107b4  call <?size@?$vector@UMEVideoListItem@@V?$allocator@UMEVideoListItem@@@std@@>
         4107b9  inc eax
         4107ba  mov [esi + 4], ebp
         4107bd  lea edx, [eax + eax*2]
         4107c0  lea eax, [ebp + edx*4]
         4107c4  mov [esi + 8], eax
         4107c7  jmp L4108a9
L4107cc: 4107cc  mov ecx, edi
         4107ce  mov eax, 0x2aaaaaab
         4107d3  sub ecx, edi
         4107d5  imul ecx
         4107d7  sar edx, 1
         4107d9  mov ecx, edx
         4107db  shr ecx, 0x1f
         4107de  add edx, ecx
         4107e0  cmp edx, 1
         4107e3  jae L410848
         4107e5  lea edx, [edi + 0xc]
         4107e8  mov ecx, esi
         4107ea  push edx
         4107eb  push edi
         4107ec  push edi
         4107ed  call <std::vector<MEVector3,std::allocator<MEVector3> >::_Ucopy>
         4107f2  mov ebx, [esi + 8]
         4107f5  lea eax, [esp + 0x24]
         4107f9  mov ecx, ebx
         4107fb  push eax
         4107fc  sub ecx, edi
         4107fe  mov eax, 0x2aaaaaab
         410803  imul ecx
         410805  sar edx, 1
         410807  mov ecx, edx
         410809  mov eax, 1
         41080e  shr ecx, 0x1f
         410811  add edx, ecx
         410813  mov ecx, esi
         410815  sub eax, edx
         410817  push eax
         410818  push ebx
         410819  call <std::vector<MEVector3,std::allocator<MEVector3> >::_Ufill>
         41081e  mov eax, [esi + 8]
         410821  cmp edi, eax
         410823  je L410842
L410825: 410825  mov edx, [esp + 0x24]
         410829  mov ecx, edi
         41082b  add edi, 0xc
         41082e  mov [ecx], edx
         410830  mov edx, [esp + 0x28]
         410834  cmp edi, eax
         410836  mov [ecx + 4], edx
         410839  mov edx, [esp + 0x2c]
         41083d  mov [ecx + 8], edx
         410840  jne L410825
L410842: 410842  add [esi + 8], 0xc
         410846  jmp L4108b0
L410848: 410848  lea eax, [edi - 0xc]
         41084b  push edi
         41084c  push edi
         41084d  push eax
         41084e  mov ecx, esi
         410850  mov [esp + 0x28], eax
         410854  call <std::vector<MEVector3,std::allocator<MEVector3> >::_Ucopy>
         410859  mov ecx, [esi + 8]
         41085c  lea eax, [ecx - 0xc]
         41085f  cmp edi, eax
         410861  je L410881
L410863: 410863  sub eax, 0xc
         410866  sub ecx, 0xc
         410869  mov edx, eax
         41086b  mov ebx, ecx
         41086d  cmp eax, edi
         41086f  mov ebp, [edx]
         410871  mov [ebx], ebp
         410873  mov ebp, [edx + 4]
         410876  mov [ebx + 4], ebp
         410879  mov edx, [edx + 8]
         41087c  mov [ebx + 8], edx
         41087f  jne L410863
L410881: 410881  lea eax, [edi + 0xc]
         410884  cmp edi, eax
         410886  je L4108a5
L410888: 410888  mov edx, [esp + 0x24]
         41088c  mov ecx, edi
         41088e  add edi, 0xc
         410891  mov [ecx], edx
         410893  mov edx, [esp + 0x28]
         410897  cmp edi, eax
         410899  mov [ecx + 4], edx
         41089c  mov edx, [esp + 0x2c]
         4108a0  mov [ecx + 8], edx
         4108a3  jne L410888
L4108a5: 4108a5  add [esi + 8], 0xc
L4108a9: 4108a9  mov ebp, [esp + 0x118]
L4108b0: 4108b0  lea ecx, [esp + 0xf0]
         4108b7  call <void MEIFFReadChunk::Close>
         4108bc  mov ecx, [esp + 0x11c]
         4108c3  call <bool MEIFFReadChunk::NextChunk>
         4108c8  test al, al
         4108ca  jne L40fe89
         4108d0  mov edi, [esp + 0x11c]
L4108d7: 4108d7  lea ecx, [esp + 0x18]
         4108db  mov [esp + 0x110], 0xffffffff
         4108e6  call <??1CString@@QAE@XZ>
L4108eb: 4108eb  fld [<a520010>]
         4108f1  fadd [<a520014>]
         4108f7  mov ecx, edi
         4108f9  fstp [<a520010>]
         4108ff  call <void MEIFFReadChunk::Close>
         410904  mov ecx, [esp + 0x108]
         41090b  pop edi
         41090c  pop esi
         41090d  pop ebp
         41090e  mov fs:[0], ecx
         410915  pop ebx
         410916  add esp, 0x104
         41091c  ret
