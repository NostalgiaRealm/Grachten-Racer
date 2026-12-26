; int CLevelEditor::Update()
=== B 423c80 (A 0x4247f0 ('int CLevelEditor::Update()', 'game/leveleditor.cpp', 'FUNCTION'))
         423c80  push -1
         423c82  push <b4e62e6>
         423c87  mov eax, fs:[0]
         423c8d  push eax
         423c8e  mov fs:[0], esp
         423c95  sub esp, 0x3c8
         423c9b  push ebx
         423c9c  push ebp
         423c9d  push esi
         423c9e  push edi
         423c9f  xor edi, edi
         423ca1  mov ebp, ecx
         423ca3  mov [esp + 0x34], edi
         423ca7  call <int CModule::Update>
         423cac  mov eax, [<_afxPchNil>]
         423cb1  mov [esp + 0xac], edi
         423cb8  mov [esp + 0xf8], eax
         423cbf  mov [esp + 0x3e0], edi
         423cc6  mov [esp + 0xfc], eax
         423ccd  lea ecx, [esp + 0x10c]
         423cd4  mov b.[esp + 0x3e0], 1
         423cdc  mov [esp + 0x100], edi
         423ce3  mov [esp + 0x104], edi
         423cea  mov [esp + 0x108], edi
         423cf1  call <CThreeDwords::CThreeDwords>
         423cf6  mov [esp + 0x118], edi
         423cfd  mov ecx, [<CGame* g_game>]
         423d03  mov [esp + 0x3e0], 2
         423d0e  mov b.[esp + 0x56], 0
         423d13  mov b.[esp + 0x55], 0
         423d18  mov b.[esp + 0x54], 0
         423d1d  mov b.[esp + 0x57], 0xff
         423d22  call <void CGame::Update>
         423d27  mov eax, [<CGame* g_game>]
         423d2c  mov esi, 0x1f4
         423d31  mov eax, [eax + 8]
         423d34  cmp eax, 0x1f4
         423d39  jg L423d3d
         423d3b  mov esi, eax
L423d3d: 423d3d  call <bool MEReadInput>
         423d42  mov ecx, [<MEKeyboard* g_keyboard>]
         423d48  mov al, b.[ecx + 0x150]
         423d4e  test al, al
         423d50  je L424038
         423d56  cmp [ebp + 4], edi
         423d59  je L423da2
         423d5b  lea edx, [esp + 0xf8]
         423d62  mov ecx, ebp
         423d64  push edx
         423d65  call <bool CLevelEditor::PickWaterPoint>
         423d6a  test al, al
         423d6c  je L424038
         423d72  fld [esp + 0x100]
         423d79  mov eax, [<CObjectList g_objectList>]
         423d7e  lea edx, [esp + 0x10]
         423d82  fstp [esp + 0x10]
         423d86  fld [esp + 0x108]
         423d8d  fstp [esp + 0x18]
         423d91  mov [esp + 0x14], 0x447a0000
         423d99  mov ecx, [eax + 0x20]
         423d9c  push edx
         423d9d  jmp L424033
L423da2: 423da2  mov eax, [ebp + 0x54]
         423da5  cmp eax, edi
         423da7  je L424038
         423dad  mov ecx, [eax + 0x8c]
         423db3  mov edx, [eax + 0x7c]
         423db6  mov eax, [eax + 0x6c]
         423db9  push ecx
         423dba  push edx
         423dbb  push eax
         423dbc  lea ecx, [esp + 0x30]
         423dc0  call <CThreeDwords::CThreeDwords>
         423dc5  fld [esp + 0x2c]
         423dc9  fmul [{-10}]
         423dcf  push ecx
         423dd0  fstp [esp]
         423dd3  fld [esp + 0x2c]
         423dd7  fmul [{-10}]
         423ddd  push ecx
         423dde  fstp [esp]
         423de1  fld [esp + 0x2c]
         423de5  fmul [{-10}]
         423deb  push ecx
         423dec  lea ecx, [esp + 0x44]
         423df0  fstp [esp]
         423df3  call <CThreeDwords::CThreeDwords>
         423df8  mov eax, [ebp + 0x54]
         423dfb  lea ecx, [esp + 0x58]
         423dff  push ecx
         423e00  lea ecx, [eax + 0x64]
         423e03  call <MEVector3 METransform::GetTranslation>
         423e08  fld [esp + 0x40]
         423e0c  fadd [esp + 0x60]
         423e10  push ecx
         423e11  fstp [esp]
         423e14  fld [esp + 0x40]
         423e18  fadd [esp + 0x60]
         423e1c  push ecx
         423e1d  fstp [esp]
         423e20  fld [esp + 0x40]
         423e24  fadd [esp + 0x60]
         423e28  push ecx
         423e29  lea ecx, [esp + 0x1c]
         423e2d  fstp [esp]
         423e30  call <CThreeDwords::CThreeDwords>
         423e35  mov edx, [<CObjectList g_objectList>]
         423e3b  lea eax, [esp + 0x10]
         423e3f  mov [esp + 0x14], 0x447a0000
         423e47  push eax
         423e48  mov ecx, [edx + 0x20]
         423e4b  call <void CWaterControl::Splash>
         423e50  fld [esp + 0x18]
         423e54  fadd [{0.5}]
         423e5a  push ecx
         423e5b  mov ecx, [esp + 0x18]
         423e5f  fstp [esp]
         423e62  fld [esp + 0x14]
         423e66  fadd [{0.5}]
         423e6c  push ecx
         423e6d  push ecx
         423e6e  lea ecx, [esp + 0x30]
         423e72  fstp [esp]
         423e75  call <CThreeDwords::CThreeDwords>
         423e7a  mov edx, [<CObjectList g_objectList>]
         423e80  lea eax, [esp + 0x24]
         423e84  push eax
         423e85  mov ecx, [edx + 0x20]
         423e88  call <void CWaterControl::Splash>
         423e8d  fld [esp + 0x18]
         423e91  fsub [{0.5}]
         423e97  push ecx
         423e98  mov ecx, [esp + 0x18]
         423e9c  fstp [esp]
         423e9f  fld [esp + 0x14]
         423ea3  fadd [{0.5}]
         423ea9  push ecx
         423eaa  push ecx
         423eab  lea ecx, [esp + 0x30]
         423eaf  fstp [esp]
         423eb2  call <CThreeDwords::CThreeDwords>
         423eb7  mov edx, [<CObjectList g_objectList>]
         423ebd  lea eax, [esp + 0x24]
         423ec1  push eax
         423ec2  mov ecx, [edx + 0x20]
         423ec5  call <void CWaterControl::Splash>
         423eca  fld [esp + 0x18]
         423ece  fadd [{0.5}]
         423ed4  push ecx
         423ed5  mov ecx, [esp + 0x18]
         423ed9  fstp [esp]
         423edc  fld [esp + 0x14]
         423ee0  fsub [{0.5}]
         423ee6  push ecx
         423ee7  push ecx
         423ee8  lea ecx, [esp + 0x30]
         423eec  fstp [esp]
         423eef  call <CThreeDwords::CThreeDwords>
         423ef4  mov edx, [<CObjectList g_objectList>]
         423efa  lea eax, [esp + 0x24]
         423efe  push eax
         423eff  mov ecx, [edx + 0x20]
         423f02  call <void CWaterControl::Splash>
         423f07  fld [esp + 0x18]
         423f0b  fsub [{0.5}]
         423f11  push ecx
         423f12  mov ecx, [esp + 0x18]
         423f16  fstp [esp]
         423f19  fld [esp + 0x14]
         423f1d  fsub [{0.5}]
         423f23  push ecx
         423f24  push ecx
         423f25  lea ecx, [esp + 0x30]
         423f29  fstp [esp]
         423f2c  call <CThreeDwords::CThreeDwords>
         423f31  mov edx, [<CObjectList g_objectList>]
         423f37  lea eax, [esp + 0x24]
         423f3b  push eax
         423f3c  mov ecx, [edx + 0x20]
         423f3f  call <void CWaterControl::Splash>
         423f44  fld [esp + 0x18]
         423f48  fadd [{1}]
         423f4e  push ecx
         423f4f  mov ecx, [esp + 0x18]
         423f53  fstp [esp]
         423f56  fld [esp + 0x14]
         423f5a  fadd [{1}]
         423f60  push ecx
         423f61  push ecx
         423f62  lea ecx, [esp + 0x30]
         423f66  fstp [esp]
         423f69  call <CThreeDwords::CThreeDwords>
         423f6e  mov edx, [<CObjectList g_objectList>]
         423f74  lea eax, [esp + 0x24]
         423f78  push eax
         423f79  mov ecx, [edx + 0x20]
         423f7c  call <void CWaterControl::Splash>
         423f81  fld [esp + 0x18]
         423f85  fsub [{1}]
         423f8b  push ecx
         423f8c  mov ecx, [esp + 0x18]
         423f90  fstp [esp]
         423f93  fld [esp + 0x14]
         423f97  fadd [{1}]
         423f9d  push ecx
         423f9e  push ecx
         423f9f  lea ecx, [esp + 0x30]
         423fa3  fstp [esp]
         423fa6  call <CThreeDwords::CThreeDwords>
         423fab  mov edx, [<CObjectList g_objectList>]
         423fb1  lea eax, [esp + 0x24]
         423fb5  push eax
         423fb6  mov ecx, [edx + 0x20]
         423fb9  call <void CWaterControl::Splash>
         423fbe  fld [esp + 0x18]
         423fc2  fadd [{1}]
         423fc8  push ecx
         423fc9  mov ecx, [esp + 0x18]
         423fcd  fstp [esp]
         423fd0  fld [esp + 0x14]
         423fd4  fsub [{1}]
         423fda  push ecx
         423fdb  push ecx
         423fdc  lea ecx, [esp + 0x30]
         423fe0  fstp [esp]
         423fe3  call <CThreeDwords::CThreeDwords>
         423fe8  mov edx, [<CObjectList g_objectList>]
         423fee  mov ecx, [edx + 0x20]
         423ff1  lea eax, [esp + 0x24]
         423ff5  push eax
         423ff6  call <void CWaterControl::Splash>
         423ffb  fld [esp + 0x18]
         423fff  fsub [{1}]
         424005  push ecx
         424006  mov ecx, [esp + 0x18]
         42400a  fstp [esp]
         42400d  fld [esp + 0x14]
         424011  fsub [{1}]
         424017  push ecx
         424018  push ecx
         424019  lea ecx, [esp + 0x30]
         42401d  fstp [esp]
         424020  call <CThreeDwords::CThreeDwords>
         424025  mov edx, [<CObjectList g_objectList>]
         42402b  lea eax, [esp + 0x24]
         42402f  push eax
         424030  mov ecx, [edx + 0x20]
L424033: 424033  call <void CWaterControl::Splash>
L424038: 424038  mov eax, [ebp + 8]
         42403b  or ebx, 0xffffffff
         42403e  cmp eax, edi
         424040  jle L42404c
         424042  sub eax, esi
         424044  mov [ebp + 8], eax
         424047  jmp L427169
L42404c: 42404c  mov [ebp + 8], 0xfa
         424053  mov esi, [<MEKeyboard* g_keyboard>]
         424059  mov al, b.[esi + 0x14b]
         42405f  test al, al
         424061  je L424083
         424063  mov edx, [ebp]
         424066  mov ecx, ebp
         424068  call [edx + 8]
         42406b  test al, al
         42406d  je L4241de
         424073  mov [esp + 0xac], 0x17
         42407e  jmp L4241de
L424083: 424083  mov al, b.[esi + 0x1a0]
         424089  test al, al
         42408b  je L4240dc
         42408d  mov ecx, [ebp + 0x4c]
         424090  push edi
         424091  mov eax, [ecx]
         424093  call [eax + 0x44]
         424096  mov eax, [ebp + 0x48]
         424099  mov b.[eax + 0xa4], 1
         4240a0  mov eax, [ebp + 0x4c]
         4240a3  mov b.[eax + 0xa4], 0
         4240aa  mov eax, [ebp + 0x50]
         4240ad  mov b.[eax + 0x19], 1
         4240b1  mov ecx, [ebp + 0x58]
         4240b4  cmp ecx, edi
         4240b6  je L4240c1
         4240b8  mov edx, [ebp + 0x48]
         4240bb  push edx
         4240bc  call <void CInGameInfoControl::SetTarget>
L4240c1: 4240c1  mov ecx, [ebp + 0x54]
         4240c4  cmp ecx, edi
         4240c6  je L4240d0
         4240c8  mov eax, [ecx]
         4240ca  call [eax + 4]
         4240cd  mov [ebp + 0x54], edi
L4240d0: 4240d0  mov [ebp + 4], 1
         4240d7  jmp L4241de
L4240dc: 4240dc  mov al, b.[esi + 0x1a1]
         4240e2  test al, al
         4240e4  je L424135
         4240e6  mov ecx, [ebp + 0x4c]
         4240e9  push edi
         4240ea  mov edx, [ecx]
         4240ec  call [edx + 0x44]
         4240ef  mov eax, [ebp + 0x48]
         4240f2  mov b.[eax + 0xa4], 1
         4240f9  mov eax, [ebp + 0x4c]
         4240fc  mov b.[eax + 0xa4], 0
         424103  mov eax, [ebp + 0x50]
         424106  mov b.[eax + 0x19], 1
         42410a  mov ecx, [ebp + 0x58]
         42410d  cmp ecx, edi
         42410f  je L42411a
         424111  mov eax, [ebp + 0x48]
         424114  push eax
         424115  call <void CInGameInfoControl::SetTarget>
L42411a: 42411a  mov ecx, [ebp + 0x54]
         42411d  cmp ecx, edi
         42411f  je L424129
         424121  mov edx, [ecx]
         424123  call [edx + 4]
         424126  mov [ebp + 0x54], edi
L424129: 424129  mov [ebp + 4], 2
         424130  jmp L4241de
L424135: 424135  mov al, b.[esi + 0x1a2]
         42413b  test al, al
         42413d  je L4241e4
         424143  mov [esp + 0x24], 0
         42414b  mov [esp + 0x28], 0
         424153  mov [esp + 0x10], 0
         42415b  mov [esp + 0x14], 0
         424163  cmp [ebp + 4], edi
         424166  je L4241e4
         424168  lea eax, [esp + 0x10]
         42416c  push edi
         42416d  lea ecx, [esp + 0x5c]
         424171  push eax
         424172  push ecx
         424173  mov ecx, ebp
         424175  mov [esp + 0x64], 0
         42417d  mov [esp + 0x68], 0
         424185  mov [esp + 0x6c], 0
         42418d  call <bool CLevelEditor::PickPoint>
         424192  test al, al
         424194  je L4241de
         424196  fld [esp + 0x58]
         42419a  fstp [esp + 0x38]
         42419e  fld [esp + 0x60]
         4241a2  fstp [esp + 0x3c]
         4241a6  fld [esp + 0x14]
         4241aa  mov edx, [esp + 0x38]
         4241ae  mov eax, [esp + 0x3c]
         4241b2  fchs
         4241b4  fld [esp + 0x10]
         4241b8  fchs
         4241ba  fstp [esp + 0x38]
         4241be  mov [esp + 0x24], edx
         4241c2  lea ecx, [esp + 0x38]
         4241c6  fstp [esp + 0x3c]
         4241ca  lea edx, [esp + 0x24]
         4241ce  push ecx
         4241cf  push edx
         4241d0  mov ecx, ebp
         4241d2  mov [esp + 0x30], eax
         4241d6  call <void CLevelEditor::PlaceBoat>
         4241db  mov [ebp + 4], edi
L4241de: 4241de  mov esi, [<MEKeyboard* g_keyboard>]
L4241e4: 4241e4  mov al, b.[esi + 0x1a4]
         4241ea  test al, al
         4241ec  je L424217
         4241ee  mov eax, [ebp + 4]
         4241f1  cmp eax, 1
         4241f4  jne L424202
         4241f6  mov ecx, ebp
         4241f8  call <void CLevelEditor::LoadScenery>
         4241fd  jmp L42430d
L424202: 424202  cmp eax, 2
         424205  jne L424313
         42420b  mov ecx, ebp
         42420d  call <void CLevelEditor::LoadStage>
         424212  jmp L42430d
L424217: 424217  mov al, b.[esi + 0x1a5]
         42421d  test al, al
         42421f  je L42424a
         424221  mov eax, [ebp + 4]
         424224  cmp eax, 1
         424227  jne L424235
         424229  mov ecx, ebp
         42422b  call <void CLevelEditor::SaveScenery>
         424230  jmp L42430d
L424235: 424235  cmp eax, 2
         424238  jne L424313
         42423e  mov ecx, ebp
         424240  call <void CLevelEditor::SaveStage>
         424245  jmp L42430d
L42424a: 42424a  mov al, b.[esi + 0x1a6]
         424250  test al, al
         424252  je L424313
         424258  cmp [ebp + 4], 2
         42425c  jne L424313
         424262  cmp [<a51fc7c>], edi
         424268  je L4242b1
         42426a  mov al, b.[ebp + 0x21]
         42426d  test al, al
         42426f  je L4242b1
         424271  push 'Save changes to stage?'
         424276  lea ecx, [esp + 0x34]
         42427a  call <??0CString@@QAE@PBD@Z>
         42427f  lea eax, [esp + 0x30]
         424283  mov ecx, ebp
         424285  push eax
         424286  mov b.[esp + 0x3e4], 3
         42428e  call <bool CLevelEditor::Ask>
         424293  lea ecx, [esp + 0x30]
         424297  mov bl, al
         424299  mov b.[esp + 0x3e0], 2
         4242a1  call <??1CString@@QAE@XZ>
         4242a6  test bl, bl
         4242a8  je L4242b1
         4242aa  mov ecx, ebp
         4242ac  call <void CLevelEditor::SaveStage>
L4242b1: 4242b1  or eax, 0xffffffff
         4242b4  mov [ebp + 0x1c], eax
         4242b7  mov [ebp + 0x14], eax
         4242ba  mov [ebp + 0x18], eax
         4242bd  mov b.[ebp + 0x21], 0
         4242c1  mov ecx, [<a51fc7c>]
         4242c7  cmp ecx, edi
         4242c9  je L4242d2
         4242cb  push 1
         4242cd  call <CStage::`scalar deleting destructor'>
L4242d2: 4242d2  push 0x84
         4242d7  mov [<a51fc7c>], edi
         4242dd  call <??2@YAPAXI@Z>
         4242e2  add esp, 4
         4242e5  mov [esp + 0x38], eax
         4242e9  cmp eax, edi
         4242eb  mov b.[esp + 0x3e0], 4
         4242f3  je L4242fe
         4242f5  mov ecx, eax
         4242f7  call <CStage::CStage>
         4242fc  jmp L424300
L4242fe: 4242fe  xor eax, eax
L424300: 424300  mov b.[esp + 0x3e0], 2
         424308  mov [<a51fc7c>], eax
L42430d: 42430d  mov esi, [<MEKeyboard* g_keyboard>]
L424313: 424313  mov al, b.[esi + 0x1a9]
         424319  test al, al
         42431b  je L424382
         42431d  mov eax, [ebp + 0x10]
         424320  sub eax, edi
         424322  je L424338
         424324  dec eax
         424325  je L42432f
         424327  dec eax
         424328  jne L424345
         42432a  mov [ebp + 0x10], edi
         42432d  jmp L42433f
L42432f: 42432f  mov [ebp + 0x10], 2
         424336  jmp L42433f
L424338: 424338  mov [ebp + 0x10], 1
L42433f: 42433f  mov esi, [<MEKeyboard* g_keyboard>]
L424345: 424345  mov ecx, [<CObjectList g_objectList>]
         42434b  mov eax, [ecx + 0x3c]
         42434e  mov edx, [ecx + 0x40]
         424351  cmp eax, edx
         424353  je L424388
L424355: 424355  mov edx, [eax + 0x40]
         424358  cmp edx, edi
         42435a  je L424376
         42435c  mov ecx, [eax + 0x3c]
         42435f  mov esi, [ebp + 0x10]
         424362  cmp ecx, esi
         424364  setle cl
         424367  mov b.[edx + 0x19], cl
         42436a  mov esi, [<MEKeyboard* g_keyboard>]
         424370  mov ecx, [<CObjectList g_objectList>]
L424376: 424376  mov edx, [ecx + 0x40]
         424379  add eax, 0x44
         42437c  cmp eax, edx
         42437e  jne L424355
         424380  jmp L424388
L424382: 424382  mov ecx, [<CObjectList g_objectList>]
L424388: 424388  mov al, b.[esi + 0x1aa]
         42438e  test al, al
         424390  je L4243a9
         424392  mov al, b.[ebp + 0x44]
         424395  test al, al
         424397  sete dl
         42439a  mov b.[ebp + 0x44], dl
         42439d  mov esi, [<MEKeyboard* g_keyboard>]
         4243a3  mov ecx, [<CObjectList g_objectList>]
L4243a9: 4243a9  mov al, b.[esi + 0x1ab]
         4243af  test al, al
         4243b1  je L4243d7
         4243b3  mov eax, [ebp + 0x58]
         4243b6  cmp eax, edi
         4243b8  je L4243d7
         4243ba  mov cl, b.[eax + 0x198]
         4243c0  test cl, cl
         4243c2  sete cl
         4243c5  mov b.[eax + 0x198], cl
         4243cb  mov esi, [<MEKeyboard* g_keyboard>]
         4243d1  mov ecx, [<CObjectList g_objectList>]
L4243d7: 4243d7  mov al, b.[esi + 0x160]
         4243dd  test al, al
         4243df  je L42441a
         4243e1  cmp [ebp + 0x48], edi
         4243e4  je L42441a
         4243e6  mov [esp + 0x10], 0
         4243ee  mov [esp + 0x14], 0
         4243f6  mov [esp + 0x18], 0
         4243fe  mov eax, [ebp + 0x48]
         424401  lea edx, [esp + 0x10]
         424405  push edx
         424406  lea ecx, [eax + 0x64]
         424409  call <void METransform::SetPosition>
         42440e  mov esi, [<MEKeyboard* g_keyboard>]
         424414  mov ecx, [<CObjectList g_objectList>]
L42441a: 42441a  mov al, b.[esi + 0x140]
         424420  test al, al
         424422  mov al, b.[esi + 0x161]
         424428  jne L424708
         42442e  test al, al
         424430  je L424473
         424432  mov ebx, [ebp + 0x48]
         424435  cmp ebx, edi
         424437  je L424473
         424439  cmp ecx, edi
         42443b  je L424473
         42443d  mov eax, [ecx + 0x4c]
         424440  cmp eax, edi
         424442  je L424473
         424444  mov edx, [ecx + 0x50]
         424447  sub edx, eax
         424449  mov eax, 0x2aaaaaab
         42444e  imul edx
         424450  sar edx, 1
         424452  mov eax, edx
         424454  shr eax, 0x1f
         424457  add edx, eax
         424459  je L424473
         42445b  mov ecx, [ecx + 0x4c]
         42445e  push ecx
         42445f  lea ecx, [ebx + 0x64]
         424462  call <void METransform::SetPosition>
         424467  mov esi, [<MEKeyboard* g_keyboard>]
         42446d  mov ecx, [<CObjectList g_objectList>]
L424473: 424473  mov al, b.[esi + 0x162]
         424479  test al, al
         42447b  je L4244c4
         42447d  mov ebx, [ebp + 0x48]
         424480  cmp ebx, edi
         424482  je L4244c4
         424484  cmp ecx, edi
         424486  je L4244c4
         424488  mov eax, [ecx + 0x4c]
         42448b  cmp eax, edi
         42448d  je L4244c4
         42448f  mov edx, [ecx + 0x50]
         424492  sub edx, eax
         424494  mov eax, 0x2aaaaaab
         424499  imul edx
         42449b  sar edx, 1
         42449d  mov eax, edx
         42449f  shr eax, 0x1f
         4244a2  add edx, eax
         4244a4  cmp edx, 1
         4244a7  jbe L4244c4
         4244a9  mov ecx, [ecx + 0x4c]
         4244ac  add ecx, 0xc
         4244af  push ecx
         4244b0  lea ecx, [ebx + 0x64]
         4244b3  call <void METransform::SetPosition>
         4244b8  mov esi, [<MEKeyboard* g_keyboard>]
         4244be  mov ecx, [<CObjectList g_objectList>]
L4244c4: 4244c4  mov al, b.[esi + 0x163]
         4244ca  test al, al
         4244cc  je L424515
         4244ce  mov ebx, [ebp + 0x48]
         4244d1  cmp ebx, edi
         4244d3  je L424515
         4244d5  cmp ecx, edi
         4244d7  je L424515
         4244d9  mov eax, [ecx + 0x4c]
         4244dc  cmp eax, edi
         4244de  je L424515
         4244e0  mov edx, [ecx + 0x50]
         4244e3  sub edx, eax
         4244e5  mov eax, 0x2aaaaaab
         4244ea  imul edx
         4244ec  sar edx, 1
         4244ee  mov eax, edx
         4244f0  shr eax, 0x1f
         4244f3  add edx, eax
         4244f5  cmp edx, 2
         4244f8  jbe L424515
         4244fa  mov ecx, [ecx + 0x4c]
         4244fd  add ecx, 0x18
         424500  push ecx
         424501  lea ecx, [ebx + 0x64]
         424504  call <void METransform::SetPosition>
         424509  mov esi, [<MEKeyboard* g_keyboard>]
         42450f  mov ecx, [<CObjectList g_objectList>]
L424515: 424515  mov al, b.[esi + 0x164]
         42451b  test al, al
         42451d  je L424566
         42451f  mov ebx, [ebp + 0x48]
         424522  cmp ebx, edi
         424524  je L424566
         424526  cmp ecx, edi
         424528  je L424566
         42452a  mov eax, [ecx + 0x4c]
         42452d  cmp eax, edi
         42452f  je L424566
         424531  mov edx, [ecx + 0x50]
         424534  sub edx, eax
         424536  mov eax, 0x2aaaaaab
         42453b  imul edx
         42453d  sar edx, 1
         42453f  mov eax, edx
         424541  shr eax, 0x1f
         424544  add edx, eax
         424546  cmp edx, 3
         424549  jbe L424566
         42454b  mov ecx, [ecx + 0x4c]
         42454e  add ecx, 0x24
         424551  push ecx
         424552  lea ecx, [ebx + 0x64]
         424555  call <void METransform::SetPosition>
         42455a  mov esi, [<MEKeyboard* g_keyboard>]
         424560  mov ecx, [<CObjectList g_objectList>]
L424566: 424566  mov al, b.[esi + 0x165]
         42456c  test al, al
         42456e  je L4245b7
         424570  mov ebx, [ebp + 0x48]
         424573  cmp ebx, edi
         424575  je L4245b7
         424577  cmp ecx, edi
         424579  je L4245b7
         42457b  mov eax, [ecx + 0x4c]
         42457e  cmp eax, edi
         424580  je L4245b7
         424582  mov edx, [ecx + 0x50]
         424585  sub edx, eax
         424587  mov eax, 0x2aaaaaab
         42458c  imul edx
         42458e  sar edx, 1
         424590  mov eax, edx
         424592  shr eax, 0x1f
         424595  add edx, eax
         424597  cmp edx, 4
         42459a  jbe L4245b7
         42459c  mov ecx, [ecx + 0x4c]
         42459f  add ecx, 0x30
         4245a2  push ecx
         4245a3  lea ecx, [ebx + 0x64]
         4245a6  call <void METransform::SetPosition>
         4245ab  mov esi, [<MEKeyboard* g_keyboard>]
         4245b1  mov ecx, [<CObjectList g_objectList>]
L4245b7: 4245b7  mov al, b.[esi + 0x166]
         4245bd  test al, al
         4245bf  je L424608
         4245c1  mov ebx, [ebp + 0x48]
         4245c4  cmp ebx, edi
         4245c6  je L424608
         4245c8  cmp ecx, edi
         4245ca  je L424608
         4245cc  mov eax, [ecx + 0x4c]
         4245cf  cmp eax, edi
         4245d1  je L424608
         4245d3  mov edx, [ecx + 0x50]
         4245d6  sub edx, eax
         4245d8  mov eax, 0x2aaaaaab
         4245dd  imul edx
         4245df  sar edx, 1
         4245e1  mov eax, edx
         4245e3  shr eax, 0x1f
         4245e6  add edx, eax
         4245e8  cmp edx, 5
         4245eb  jbe L424608
         4245ed  mov ecx, [ecx + 0x4c]
         4245f0  add ecx, 0x3c
         4245f3  push ecx
         4245f4  lea ecx, [ebx + 0x64]
         4245f7  call <void METransform::SetPosition>
         4245fc  mov esi, [<MEKeyboard* g_keyboard>]
         424602  mov ecx, [<CObjectList g_objectList>]
L424608: 424608  mov al, b.[esi + 0x167]
         42460e  test al, al
         424610  je L424659
         424612  mov ebx, [ebp + 0x48]
         424615  cmp ebx, edi
         424617  je L424659
         424619  cmp ecx, edi
         42461b  je L424659
         42461d  mov eax, [ecx + 0x4c]
         424620  cmp eax, edi
         424622  je L424659
         424624  mov edx, [ecx + 0x50]
         424627  sub edx, eax
         424629  mov eax, 0x2aaaaaab
         42462e  imul edx
         424630  sar edx, 1
         424632  mov eax, edx
         424634  shr eax, 0x1f
         424637  add edx, eax
         424639  cmp edx, 6
         42463c  jbe L424659
         42463e  mov ecx, [ecx + 0x4c]
         424641  add ecx, 0x48
         424644  push ecx
         424645  lea ecx, [ebx + 0x64]
         424648  call <void METransform::SetPosition>
         42464d  mov esi, [<MEKeyboard* g_keyboard>]
         424653  mov ecx, [<CObjectList g_objectList>]
L424659: 424659  mov al, b.[esi + 0x168]
         42465f  test al, al
         424661  je L4246aa
         424663  mov ebx, [ebp + 0x48]
         424666  cmp ebx, edi
         424668  je L4246aa
         42466a  cmp ecx, edi
         42466c  je L4246aa
         42466e  mov eax, [ecx + 0x4c]
         424671  cmp eax, edi
         424673  je L4246aa
         424675  mov edx, [ecx + 0x50]
         424678  sub edx, eax
         42467a  mov eax, 0x2aaaaaab
         42467f  imul edx
         424681  sar edx, 1
         424683  mov eax, edx
         424685  shr eax, 0x1f
         424688  add edx, eax
         42468a  cmp edx, 7
         42468d  jbe L4246aa
         42468f  mov ecx, [ecx + 0x4c]
         424692  add ecx, 0x54
         424695  push ecx
         424696  lea ecx, [ebx + 0x64]
         424699  call <void METransform::SetPosition>
         42469e  mov esi, [<MEKeyboard* g_keyboard>]
         4246a4  mov ecx, [<CObjectList g_objectList>]
L4246aa: 4246aa  mov al, b.[esi + 0x169]
         4246b0  test al, al
         4246b2  je L424aa2
         4246b8  mov ebx, [ebp + 0x48]
         4246bb  cmp ebx, edi
         4246bd  je L424aa2
         4246c3  cmp ecx, edi
         4246c5  je L424aa2
         4246cb  mov eax, [ecx + 0x4c]
         4246ce  cmp eax, edi
         4246d0  je L424aa2
         4246d6  mov edx, [ecx + 0x50]
         4246d9  sub edx, eax
         4246db  mov eax, 0x2aaaaaab
         4246e0  imul edx
         4246e2  sar edx, 1
         4246e4  mov eax, edx
         4246e6  shr eax, 0x1f
         4246e9  add edx, eax
         4246eb  cmp edx, 8
         4246ee  jbe L424aa2
         4246f4  mov ecx, [ecx + 0x4c]
         4246f7  add ecx, 0x60
         4246fa  push ecx
         4246fb  lea ecx, [ebx + 0x64]
         4246fe  call <void METransform::SetPosition>
         424703  jmp L424a96
L424708: 424708  test al, al
         42470a  je L42476e
         42470c  mov esi, [ebp + 0x48]
         42470f  cmp esi, edi
         424711  je L42475e
         424713  cmp ecx, edi
         424715  je L42475e
         424717  mov eax, [ecx + 0x4c]
         42471a  cmp eax, edi
         42471c  je L42475e
         42471e  mov ecx, [ecx + 0x50]
         424721  sub ecx, eax
         424723  mov eax, 0x2aaaaaab
         424728  imul ecx
         42472a  sar edx, 1
         42472c  mov ecx, edx
         42472e  shr ecx, 0x1f
         424731  add edx, ecx
         424733  je L42475e
         424735  lea edx, [esp + 0x10]
         424739  lea ecx, [esi + 0x64]
         42473c  push edx
         42473d  call <MEVector3 METransform::GetTranslation>
         424742  mov eax, [<CObjectList g_objectList>]
         424747  mov ecx, [esp + 0x10]
         42474b  mov eax, [eax + 0x4c]
         42474e  mov [eax], ecx
         424750  mov edx, [esp + 0x14]
         424754  mov [eax + 4], edx
         424757  mov ecx, [esp + 0x18]
         42475b  mov [eax + 8], ecx
L42475e: 42475e  mov b.[ebp + 0x20], 1
         424762  mov esi, [<MEKeyboard* g_keyboard>]
         424768  mov ecx, [<CObjectList g_objectList>]
L42476e: 42476e  mov al, b.[esi + 0x162]
         424774  test al, al
         424776  je L4247e1
         424778  mov esi, [ebp + 0x48]
         42477b  cmp esi, edi
         42477d  je L4247d1
         42477f  cmp ecx, edi
         424781  je L4247d1
         424783  mov eax, [ecx + 0x4c]
         424786  cmp eax, edi
         424788  je L4247d1
         42478a  mov ecx, [ecx + 0x50]
         42478d  sub ecx, eax
         42478f  mov eax, 0x2aaaaaab
         424794  imul ecx
         424796  sar edx, 1
         424798  mov eax, edx
         42479a  shr eax, 0x1f
         42479d  add edx, eax
         42479f  cmp edx, 1
         4247a2  jbe L4247d1
         4247a4  lea ecx, [esp + 0x10]
         4247a8  push ecx
         4247a9  lea ecx, [esi + 0x64]
         4247ac  call <MEVector3 METransform::GetTranslation>
         4247b1  mov edx, [<CObjectList g_objectList>]
         4247b7  mov ecx, [esp + 0x10]
         4247bb  mov eax, [edx + 0x4c]
         4247be  add eax, 0xc
         4247c1  mov [eax], ecx
         4247c3  mov edx, [esp + 0x14]
         4247c7  mov [eax + 4], edx
         4247ca  mov ecx, [esp + 0x18]
         4247ce  mov [eax + 8], ecx
L4247d1: 4247d1  mov b.[ebp + 0x20], 1
         4247d5  mov esi, [<MEKeyboard* g_keyboard>]
         4247db  mov ecx, [<CObjectList g_objectList>]
L4247e1: 4247e1  mov al, b.[esi + 0x163]
         4247e7  test al, al
         4247e9  je L424854
         4247eb  mov esi, [ebp + 0x48]
         4247ee  cmp esi, edi
         4247f0  je L424844
         4247f2  cmp ecx, edi
         4247f4  je L424844
         4247f6  mov eax, [ecx + 0x4c]
         4247f9  cmp eax, edi
         4247fb  je L424844
         4247fd  mov ecx, [ecx + 0x50]
         424800  sub ecx, eax
         424802  mov eax, 0x2aaaaaab
         424807  imul ecx
         424809  sar edx, 1
         42480b  mov eax, edx
         42480d  shr eax, 0x1f
         424810  add edx, eax
         424812  cmp edx, 2
         424815  jbe L424844
         424817  lea ecx, [esp + 0x10]
         42481b  push ecx
         42481c  lea ecx, [esi + 0x64]
         42481f  call <MEVector3 METransform::GetTranslation>
         424824  mov edx, [<CObjectList g_objectList>]
         42482a  mov ecx, [esp + 0x10]
         42482e  mov eax, [edx + 0x4c]
         424831  add eax, 0x18
         424834  mov [eax], ecx
         424836  mov edx, [esp + 0x14]
         42483a  mov [eax + 4], edx
         42483d  mov ecx, [esp + 0x18]
         424841  mov [eax + 8], ecx
L424844: 424844  mov b.[ebp + 0x20], 1
         424848  mov esi, [<MEKeyboard* g_keyboard>]
         42484e  mov ecx, [<CObjectList g_objectList>]
L424854: 424854  mov al, b.[esi + 0x164]
         42485a  test al, al
         42485c  je L4248c7
         42485e  mov esi, [ebp + 0x48]
         424861  cmp esi, edi
         424863  je L4248b7
         424865  cmp ecx, edi
         424867  je L4248b7
         424869  mov eax, [ecx + 0x4c]
         42486c  cmp eax, edi
         42486e  je L4248b7
         424870  mov ecx, [ecx + 0x50]
         424873  sub ecx, eax
         424875  mov eax, 0x2aaaaaab
         42487a  imul ecx
         42487c  sar edx, 1
         42487e  mov eax, edx
         424880  shr eax, 0x1f
         424883  add edx, eax
         424885  cmp edx, 3
         424888  jbe L4248b7
         42488a  lea ecx, [esp + 0x10]
         42488e  push ecx
         42488f  lea ecx, [esi + 0x64]
         424892  call <MEVector3 METransform::GetTranslation>
         424897  mov edx, [<CObjectList g_objectList>]
         42489d  mov ecx, [esp + 0x10]
         4248a1  mov eax, [edx + 0x4c]
         4248a4  add eax, 0x24
         4248a7  mov [eax], ecx
         4248a9  mov edx, [esp + 0x14]
         4248ad  mov [eax + 4], edx
         4248b0  mov ecx, [esp + 0x18]
         4248b4  mov [eax + 8], ecx
L4248b7: 4248b7  mov b.[ebp + 0x20], 1
         4248bb  mov esi, [<MEKeyboard* g_keyboard>]
         4248c1  mov ecx, [<CObjectList g_objectList>]
L4248c7: 4248c7  mov al, b.[esi + 0x165]
         4248cd  test al, al
         4248cf  je L424926
         4248d1  cmp [ebp + 0x48], edi
         4248d4  je L424916
         4248d6  cmp ecx, edi
         4248d8  je L424916
         4248da  add ecx, 0x48
         4248dd  call <?size@?$vector@UMEVideoListItem@@V?$allocator@UMEVideoListItem@@@std@@>
         4248e2  cmp eax, 4
         4248e5  jbe L424916
         4248e7  mov eax, [ebp + 0x48]
         4248ea  lea edx, [esp + 0x10]
         4248ee  push edx
         4248ef  lea ecx, [eax + 0x64]
         4248f2  call <MEVector3 METransform::GetTranslation>
         4248f7  mov eax, [<CObjectList g_objectList>]
         4248fc  mov ecx, [esp + 0x10]
         424900  mov eax, [eax + 0x4c]
         424903  add eax, 0x30
         424906  mov [eax], ecx
         424908  mov edx, [esp + 0x14]
         42490c  mov [eax + 4], edx
         42490f  mov ecx, [esp + 0x18]
         424913  mov [eax + 8], ecx
L424916: 424916  mov b.[ebp + 0x20], 1
         42491a  mov esi, [<MEKeyboard* g_keyboard>]
         424920  mov ecx, [<CObjectList g_objectList>]
L424926: 424926  mov al, b.[esi + 0x166]
         42492c  test al, al
         42492e  je L424985
         424930  cmp [ebp + 0x48], edi
         424933  je L424975
         424935  cmp ecx, edi
         424937  je L424975
         424939  add ecx, 0x48
         42493c  call <?size@?$vector@UMEVideoListItem@@V?$allocator@UMEVideoListItem@@@std@@>
         424941  cmp eax, 5
         424944  jbe L424975
         424946  mov eax, [ebp + 0x48]
         424949  lea edx, [esp + 0x10]
         42494d  push edx
         42494e  lea ecx, [eax + 0x64]
         424951  call <MEVector3 METransform::GetTranslation>
         424956  mov eax, [<CObjectList g_objectList>]
         42495b  mov ecx, [esp + 0x10]
         42495f  mov eax, [eax + 0x4c]
         424962  add eax, 0x3c
         424965  mov [eax], ecx
         424967  mov edx, [esp + 0x14]
         42496b  mov [eax + 4], edx
         42496e  mov ecx, [esp + 0x18]
         424972  mov [eax + 8], ecx
L424975: 424975  mov b.[ebp + 0x20], 1
         424979  mov esi, [<MEKeyboard* g_keyboard>]
         42497f  mov ecx, [<CObjectList g_objectList>]
L424985: 424985  mov al, b.[esi + 0x167]
         42498b  test al, al
         42498d  je L4249e4
         42498f  cmp [ebp + 0x48], edi
         424992  je L4249d4
         424994  cmp ecx, edi
         424996  je L4249d4
         424998  add ecx, 0x48
         42499b  call <?size@?$vector@UMEVideoListItem@@V?$allocator@UMEVideoListItem@@@std@@>
         4249a0  cmp eax, 6
         4249a3  jbe L4249d4
         4249a5  mov eax, [ebp + 0x48]
         4249a8  lea edx, [esp + 0x10]
         4249ac  push edx
         4249ad  lea ecx, [eax + 0x64]
         4249b0  call <MEVector3 METransform::GetTranslation>
         4249b5  mov eax, [<CObjectList g_objectList>]
         4249ba  mov ecx, [esp + 0x10]
         4249be  mov eax, [eax + 0x4c]
         4249c1  add eax, 0x48
         4249c4  mov [eax], ecx
         4249c6  mov edx, [esp + 0x14]
         4249ca  mov [eax + 4], edx
         4249cd  mov ecx, [esp + 0x18]
         4249d1  mov [eax + 8], ecx
L4249d4: 4249d4  mov b.[ebp + 0x20], 1
         4249d8  mov esi, [<MEKeyboard* g_keyboard>]
         4249de  mov ecx, [<CObjectList g_objectList>]
L4249e4: 4249e4  mov al, b.[esi + 0x168]
         4249ea  test al, al
         4249ec  je L424a43
         4249ee  cmp [ebp + 0x48], edi
         4249f1  je L424a33
         4249f3  cmp ecx, edi
         4249f5  je L424a33
         4249f7  add ecx, 0x48
         4249fa  call <?size@?$vector@UMEVideoListItem@@V?$allocator@UMEVideoListItem@@@std@@>
         4249ff  cmp eax, 7
         424a02  jbe L424a33
         424a04  mov eax, [ebp + 0x48]
         424a07  lea edx, [esp + 0x10]
         424a0b  push edx
         424a0c  lea ecx, [eax + 0x64]
         424a0f  call <MEVector3 METransform::GetTranslation>
         424a14  mov eax, [<CObjectList g_objectList>]
         424a19  mov ecx, [esp + 0x10]
         424a1d  mov eax, [eax + 0x4c]
         424a20  add eax, 0x54
         424a23  mov [eax], ecx
         424a25  mov edx, [esp + 0x14]
         424a29  mov [eax + 4], edx
         424a2c  mov ecx, [esp + 0x18]
         424a30  mov [eax + 8], ecx
L424a33: 424a33  mov b.[ebp + 0x20], 1
         424a37  mov esi, [<MEKeyboard* g_keyboard>]
         424a3d  mov ecx, [<CObjectList g_objectList>]
L424a43: 424a43  mov al, b.[esi + 0x169]
         424a49  test al, al
         424a4b  je L424aa2
         424a4d  cmp [ebp + 0x48], edi
         424a50  je L424a92
         424a52  cmp ecx, edi
         424a54  je L424a92
         424a56  add ecx, 0x48
         424a59  call <?size@?$vector@UMEVideoListItem@@V?$allocator@UMEVideoListItem@@@std@@>
         424a5e  cmp eax, 8
         424a61  jbe L424a92
         424a63  mov eax, [ebp + 0x48]
         424a66  lea edx, [esp + 0x10]
         424a6a  push edx
         424a6b  lea ecx, [eax + 0x64]
         424a6e  call <MEVector3 METransform::GetTranslation>
         424a73  mov eax, [<CObjectList g_objectList>]
         424a78  mov ecx, [esp + 0x10]
         424a7c  mov eax, [eax + 0x4c]
         424a7f  add eax, 0x60
         424a82  mov [eax], ecx
         424a84  mov edx, [esp + 0x14]
         424a88  mov [eax + 4], edx
         424a8b  mov ecx, [esp + 0x18]
         424a8f  mov [eax + 8], ecx
L424a92: 424a92  mov b.[ebp + 0x20], 1
L424a96: 424a96  mov esi, [<MEKeyboard* g_keyboard>]
         424a9c  mov ecx, [<CObjectList g_objectList>]
L424aa2: 424aa2  mov al, b.[esi + 0x139]
         424aa8  test al, al
         424aaa  je L424ade
         424aac  mov al, b.[esi + 0x140]
         424ab2  test al, al
         424ab4  jne L424d1d
         424aba  mov eax, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         424abf  add eax, 0x3a0
         424ac4  mov edx, [eax]
         424ac6  inc edx
         424ac7  mov ecx, edx
         424ac9  mov [eax], edx
         424acb  cmp ecx, 3
         424ace  jl L424ad2
         424ad0  mov [eax], edi
L424ad2: 424ad2  mov esi, [<MEKeyboard* g_keyboard>]
         424ad8  mov ecx, [<CObjectList g_objectList>]
L424ade: 424ade  mov eax, [ebp + 4]
         424ae1  cmp eax, 1
         424ae4  jne L425a1e
         424aea  lea ecx, [esp + 0x7c]
         424aee  call <METransform::METransform>
         424af3  mov eax, [<_afxPchNil>]
         424af8  mov [esp + 0x34], eax
         424afc  mov [esp + 0xb0], eax
         424b03  mov [esp + 0xb4], eax
         424b0a  lea ecx, [esp + 0xb8]
         424b11  mov b.[esp + 0x3e0], 7
         424b19  call <METransform::METransform>
         424b1e  lea ecx, [esp + 0xf0]
         424b25  mov b.[esp + 0xe8], 0
         424b2d  mov [esp + 0xec], 2
         424b38  mov [esp + 0xf0], edi
         424b3f  call <void CRefHolder::AddRefHolder>
         424b44  mov eax, [<MEKeyboard* g_keyboard>]
         424b49  mov b.[esp + 0x3e0], 8
         424b51  mov cl, b.[eax + 0x181]
         424b57  test cl, cl
         424b59  jne L42573a
         424b5f  mov cl, b.[eax + 0x187]
         424b65  test cl, cl
         424b67  jne L42573a
         424b6d  mov cl, b.[eax + 0x171]
         424b73  test cl, cl
         424b75  jne L4254d7
         424b7b  mov cl, b.[eax + 0x183]
         424b81  test cl, cl
         424b83  jne L4254d7
         424b89  mov cl, b.[eax + 0x18a]
         424b8f  test cl, cl
         424b91  je L424d61
         424b97  mov eax, [ebp + 0x3c]
         424b9a  cmp eax, edi
         424b9c  je L4259bb
         424ba2  mov ecx, [<CObjectList g_objectList>]
         424ba8  push eax
         424ba9  call <CSceneryItem* CScenery::FindControl>
         424bae  mov ebx, eax
         424bb0  test ebx, ebx
         424bb2  je L4259bb
         424bb8  lea eax, [ebp + 0x38]
         424bbb  lea ecx, [esp + 0x34]
         424bbf  push eax
         424bc0  call <??4CString@@QAEABV0@ABV0@@Z>
         424bc5  lea edx, [esp + 0x34]
         424bc9  push <static CString g_mesFilter>
         424bce  push edx
         424bcf  mov ecx, ebp
         424bd1  call <bool CLevelEditor::BrowseFile>
         424bd6  test al, al
         424bd8  je L4259bb
         424bde  lea eax, [esp + 0x34]
         424be2  lea ecx, [ebp + 0x38]
         424be5  push eax
         424be6  call <??4CString@@QAEABV0@ABV0@@Z>
         424beb  push ebx
         424bec  lea ecx, [esp + 0xb4]
         424bf3  call <??4CString@@QAEABV0@ABV0@@Z>
         424bf8  lea ecx, [ebx + 4]
         424bfb  push ecx
         424bfc  lea ecx, [esp + 0xb8]
         424c03  call <??4CString@@QAEABV0@ABV0@@Z>
         424c08  lea esi, [ebx + 8]
         424c0b  mov ecx, 0xc
         424c10  lea edi, [esp + 0xb8]
         424c17  add ebx, 0x40
         424c1a  rep movsd es:[edi], [esi]
         424c1c  mov dl, b.[ebx - 8]
         424c1f  push ebx
         424c20  mov b.[esp + 0xec], dl
         424c27  mov eax, [ebx - 4]
         424c2a  lea ecx, [esp + 0xf4]
         424c31  mov [esp + 0xf0], eax
         424c38  call <MERefPtr<MEControl>::operator>
         424c3d  lea eax, [ebp + 0x38]
         424c40  lea ecx, [esp + 0xb4]
         424c47  push eax
         424c48  call <??4CString@@QAEABV0@ABV0@@Z>
         424c4d  lea ecx, [esp + 0x30]
         424c51  push ecx
         424c52  call <CString GetModulePath>
         424c57  add esp, 4
         424c5a  push <a50a0ec>
         424c5f  lea edx, [esp + 0x24]
         424c63  mov bl, 0xd
         424c65  push eax
         424c66  push edx
         424c67  mov b.[esp + 0x3ec], bl
         424c6e  call <??H@YG?AVCString@@ABV0@PBD@Z>
         424c73  push eax
         424c74  lea eax, [esp + 0xb8]
         424c7b  push eax
         424c7c  mov b.[esp + 0x3e8], 0xe
         424c84  call <void MakeRelativePath>
         424c89  add esp, 8
         424c8c  lea ecx, [esp + 0x20]
         424c90  mov b.[esp + 0x3e0], bl
         424c97  call <??1CString@@QAE@XZ>
         424c9c  lea ecx, [esp + 0x30]
         424ca0  mov b.[esp + 0x3e0], 8
         424ca8  call <??1CString@@QAE@XZ>
         424cad  mov eax, [esp + 0xf0]
         424cb4  test eax, eax
         424cb6  je L424ccf
         424cb8  lea ecx, [esp + 0xf0]
         424cbf  call <MERefPtr<MEReferencable>::Clear>
         424cc4  mov [esp + 0xf0], 0
L424ccf: 424ccf  mov eax, [ebp + 0x3c]
         424cd2  mov ecx, [<CObjectList g_objectList>]
         424cd8  lea esi, [ebp + 0x3c]
         424cdb  push eax
         424cdc  call <void CScenery::RemoveControl>
         424ce1  lea ecx, [esp + 0xb0]
         424ce8  push ecx
         424ce9  mov ecx, [<CObjectList g_objectList>]
         424cef  call <CSceneryItem* CScenery::AddEntry>
         424cf4  mov edx, [esi]
         424cf6  mov edi, eax
         424cf8  mov eax, [edi + 0x40]
         424cfb  add edi, 0x40
         424cfe  cmp edx, eax
         424d00  je L424d14
         424d02  mov ecx, esi
         424d04  call <MERefPtr<MEReferencable>::Clear>
         424d09  mov edi, [edi]
         424d0b  test edi, edi
         424d0d  mov [esi], edi
         424d0f  je L424d14
         424d11  inc [edi + 4]
L424d14: 424d14  mov b.[ebp + 0x20], 1
         424d18  jmp L4259bb
L424d1d: 424d1d  mov al, b.[<bool g_drawSphereTrees; // the tree draw is enabled>]
         424d22  test al, al
         424d24  je L424d4e
         424d26  mov al, b.[<bool g_drawLeavesOnly; // the tree draw mode>]
         424d2b  test al, al
         424d2d  je L424d42
         424d2f  mov b.[<bool g_drawSphereTrees; // the tree draw is enabled>], 0
         424d36  mov b.[<bool g_drawLeavesOnly; // the tree draw mode>], 0
         424d3d  jmp L424ade
L424d42: 424d42  mov b.[<bool g_drawLeavesOnly; // the tree draw mode>], 1
         424d49  jmp L424ade
L424d4e: 424d4e  mov b.[<bool g_drawSphereTrees; // the tree draw is enabled>], 1
         424d55  mov b.[<bool g_drawLeavesOnly; // the tree draw mode>], 0
         424d5c  jmp L424ade
L424d61: 424d61  mov cl, b.[eax + 0x188]
         424d67  test cl, cl
         424d69  je L424e2f
         424d6f  mov eax, [ebp + 0x3c]
         424d72  cmp eax, edi
         424d74  je L4259bb
         424d7a  mov ecx, [<CObjectList g_objectList>]
         424d80  push eax
         424d81  call <CSceneryItem* CScenery::FindControl>
         424d86  test eax, eax
         424d88  je L4259bb
         424d8e  mov eax, [ebp + 0x3c]
         424d91  mov ecx, [<a51fc7c>]
         424d97  push eax
         424d98  call <bool CStage::HasControl>
         424d9d  test al, al
         424d9f  je L424e05
         424da1  mov edx, [<a51fc7c>]
         424da7  mov eax, [edx + 0x68]
         424daa  mov ecx, [edx + 0x6c]
         424dad  cmp eax, ecx
         424daf  je L424e22
         424db1  mov esi, [ebp + 0x3c]
L424db4: 424db4  cmp [eax], esi
         424db6  je L424dcc
         424db8  add eax, 4
         424dbb  cmp eax, ecx
         424dbd  jne L424db4
         424dbf  mov b.[ebp + 0x20], 1
         424dc3  mov b.[ebp + 0x21], 1
         424dc7  jmp L4259bb
L424dcc: 424dcc  mov ecx, [edx + 0x6c]
         424dcf  lea esi, [edx + 0x64]
         424dd2  push eax
         424dd3  add eax, 4
         424dd6  push ecx
         424dd7  push eax
         424dd8  call <int* CopyInts>
         424ddd  mov eax, [esi + 8]
         424de0  add esp, 0xc
         424de3  mov ecx, esi
         424de5  push eax
         424de6  add eax, -4
         424de9  push eax
         424dea  call <std::vector<MEAudioSource *,std::allocator<MEAudioSource *> >::_Destro>
         424def  mov eax, [esi + 8]
         424df2  add eax, -4
         424df5  mov [esi + 8], eax
         424df8  mov b.[ebp + 0x20], 1
         424dfc  mov b.[ebp + 0x21], 1
         424e00  jmp L4259bb
L424e05: 424e05  mov eax, [ebp + 0x3c]
         424e08  lea edx, [esp + 0x20]
         424e0c  mov [esp + 0x20], eax
         424e10  mov eax, [<a51fc7c>]
         424e15  push edx
         424e16  lea ecx, [eax + 0x64]
         424e19  mov eax, [eax + 0x6c]
         424e1c  push eax
         424e1d  call <?insert@?$vector@PAVCCanalBoundsNode@@V?$allocator@PAVCCanalBoundsNode>
L424e22: 424e22  mov b.[ebp + 0x20], 1
         424e26  mov b.[ebp + 0x21], 1
         424e2a  jmp L4259bb
L424e2f: 424e2f  mov cl, b.[eax + 0x151]
         424e35  test cl, cl
         424e37  jne L42540c
         424e3d  mov cl, b.[eax + 0x152]
         424e43  test cl, cl
         424e45  jne L42540c
         424e4b  mov cl, b.[eax + 0x198]
         424e51  test cl, cl
         424e53  jne L42533f
         424e59  mov cl, b.[eax + 0x192]
         424e5f  test cl, cl
         424e61  jne L42533f
         424e67  mov cl, b.[eax + 0x194]
         424e6d  test cl, cl
         424e6f  jne L425272
         424e75  mov cl, b.[eax + 0x196]
         424e7b  test cl, cl
         424e7d  jne L425272
         424e83  mov cl, b.[eax + 0x154]
         424e89  test cl, cl
         424e8b  jne L4251ac
         424e91  mov cl, b.[eax + 0x153]
         424e97  test cl, cl
         424e99  jne L4251ac
         424e9f  mov cl, b.[eax + 0x19b]
         424ea5  test cl, cl
         424ea7  jne L425100
         424ead  mov cl, b.[eax + 0x19d]
         424eb3  test cl, cl
         424eb5  jne L425100
         424ebb  mov cl, b.[eax + 0x15d]
         424ec1  test cl, cl
         424ec3  je L424f26
         424ec5  mov eax, [ebp + 0x3c]
         424ec8  cmp eax, edi
         424eca  je L4259bb
         424ed0  mov ecx, [<CObjectList g_objectList>]
         424ed6  push eax
         424ed7  call <CSceneryItem* CScenery::FindControl>
         424edc  test eax, eax
         424ede  je L4259bb
         424ee4  mov ecx, [eax + 0x3c]
         424ee7  sub ecx, 0
         424eea  je L424f16
         424eec  dec ecx
         424eed  je L424f06
         424eef  dec ecx
         424ef0  jne L425403
         424ef6  mov [eax + 0x3c], 0
         424efd  mov b.[ebp + 0x20], 1
         424f01  jmp L4259bb
L424f06: 424f06  mov [eax + 0x3c], 2
         424f0d  mov b.[ebp + 0x20], 1
         424f11  jmp L4259bb
L424f16: 424f16  mov [eax + 0x3c], 1
         424f1d  mov b.[ebp + 0x20], 1
         424f21  jmp L4259bb
L424f26: 424f26  mov ecx, [<MEInputDevice* g_activeInput>]
         424f2c  mov dl, b.[ecx + 0x10]
         424f2f  test dl, dl
         424f31  je L424f4a
         424f33  lea eax, [ebp + 0x3c]
         424f36  mov ecx, ebp
         424f38  push eax
         424f39  call <bool CLevelEditor::FindItem>
         424f3e  mov ecx, ebp
         424f40  call <void CLevelEditor::UpdateNearestDistance>
         424f45  jmp L4259bb
L424f4a: 424f4a  mov dl, b.[ecx + 0x11]
         424f4d  test dl, dl
         424f4f  je L4250ad
         424f55  mov eax, [ebp + 0x3c]
         424f58  mov ecx, [<CObjectList g_objectList>]
         424f5e  push eax
         424f5f  call <CSceneryItem* CScenery::FindControl>
         424f64  mov ebx, eax
         424f66  cmp ebx, edi
         424f68  je L4250a8
         424f6e  cmp [ebp + 0x3c], edi
         424f71  je L4259bb
         424f77  lea ecx, [esp + 0x10]
         424f7b  push 1
         424f7d  lea edx, [esp + 0x28]
         424f81  push ecx
         424f82  push edx
         424f83  mov ecx, ebp
         424f85  mov [esp + 0x30], 0
         424f8d  mov [esp + 0x34], 0
         424f95  mov [esp + 0x38], 0
         424f9d  mov [esp + 0x1c], 0
         424fa5  mov [esp + 0x20], 0
         424fad  call <bool CLevelEditor::PickPoint>
         424fb2  test al, al
         424fb4  je L4259bb
         424fba  lea ecx, [esp + 0x150]
         424fc1  call <METransform::METransform>
         424fc6  mov ecx, 0xc
         424fcb  mov esi, eax
         424fcd  lea edi, [esp + 0x7c]
         424fd1  mov eax, [esp + 0x10]
         424fd5  rep movsd es:[edi], [esi]
         424fd7  fld [esp + 0x14]
         424fdb  fchs
         424fdd  push eax
         424fde  push 0
         424fe0  push ecx
         424fe1  lea ecx, [esp + 0x44]
         424fe5  fstp [esp]
         424fe8  call <CThreeDwords::CThreeDwords>
         424fed  push eax
         424fee  lea ecx, [esp + 0x80]
         424ff5  call <void METransform::SetAxisX>
         424ffa  push 0
         424ffc  push 0x3f800000
         425001  push 0
         425003  lea ecx, [esp + 0x64]
         425007  call <CThreeDwords::CThreeDwords>
         42500c  push eax
         42500d  lea ecx, [esp + 0x80]
         425014  call <void METransform::SetAxisY>
         425019  fld [esp + 0x14]
         42501d  push ecx
         42501e  fchs
         425020  fstp [esp]
         425023  fld [esp + 0x14]
         425027  push 0
         425029  push ecx
         42502a  fchs
         42502c  fstp [esp]
         42502f  lea ecx, [esp + 0x50]
         425033  call <CThreeDwords::CThreeDwords>
         425038  push eax
         425039  lea ecx, [esp + 0x80]
         425040  call <void METransform::SetAxisZ>
         425045  lea ecx, [esp + 0x24]
         425049  push ecx
         42504a  lea ecx, [esp + 0x80]
         425051  call <void METransform::SetPosition>
         425056  fld [ebx + 0x28]
         425059  fld [ebx + 0x18]
         42505c  mov edx, [ebx + 8]
         42505f  lea edi, [ebx + 8]
         425062  fstp [esp + 0x14]
         425066  lea ecx, [esp + 0x10]
         42506a  mov [esp + 0x10], edx
         42506e  fstp [esp + 0x18]
         425072  call <float LengthSquared>
         425077  fsqrt
         425079  lea ecx, [esp + 0x150]
         425080  fstp [esp + 0x20]
         425084  mov eax, [esp + 0x20]
         425088  push eax
         425089  call <METransform::METransform>
         42508e  lea ecx, [esp + 0x180]
         425095  push eax
         425096  push ecx
         425097  lea ecx, [esp + 0x84]
         42509e  call <METransform METransform::operator*>
         4250a3  jmp L4253d5
L4250a8: 4250a8  mov eax, [<MEKeyboard* g_keyboard>]
L4250ad: 4250ad  mov cl, b.[eax + 0x15e]
         4250b3  test cl, cl
         4250b5  je L4259bb
         4250bb  mov eax, [ebp + 0x3c]
         4250be  lea esi, [ebp + 0x3c]
         4250c1  test eax, eax
         4250c3  je L4259bb
         4250c9  mov ecx, [<CObjectList g_objectList>]
         4250cf  push eax
         4250d0  call <void CScenery::RemoveControl>
         4250d5  mov ecx, [esi]
         4250d7  test ecx, ecx
         4250d9  je L425403
         4250df  call <int MEReferencable::ReleaseCount>
         4250e4  mov [esi], 0
         4250ea  mov ecx, esi
         4250ec  mov [esi], 0
         4250f2  call <void CRefHolder::AddRefHolder>
         4250f7  mov b.[ebp + 0x20], 1
         4250fb  jmp L4259bb
L425100: 425100  mov eax, [ebp + 0x3c]
         425103  cmp eax, edi
         425105  je L4259bb
         42510b  mov ecx, [<CObjectList g_objectList>]
         425111  push eax
         425112  call <CSceneryItem* CScenery::FindControl>
         425117  mov edi, eax
         425119  test edi, edi
         42511b  je L4259bb
         425121  mov eax, [<MEKeyboard* g_keyboard>]
         425126  mov cl, b.[eax + 0x19b]
         42512c  test cl, cl
         42512e  je L425138
         425130  fld [{-1}]
         425136  jmp L42513e
L425138: 425138  fld [{1}]
L42513e: 42513e  mov cl, b.[eax + 0x141]
         425144  test cl, cl
         425146  je L425150
         425148  fld [{0.04363323}]
         42514e  jmp L425156
L425150: 425150  fld [{0.1745329}]
L425156: 425156  fmul st(1)
         425158  lea edx, [esp + 0x10]
         42515c  lea eax, [esp + 0x24]
         425160  push edx
         425161  mov [esp + 0x14], 0
         425169  mov [esp + 0x18], 0
         425171  mov [esp + 0x1c], 0
         425179  fstp [esp + 0x28]
         42517d  mov [esp + 0x2c], 0
         425185  mov [esp + 0x30], 0
         42518d  mov esi, [ebp + 0x3c]
         425190  push eax
         425191  lea ecx, [esp + 0x188]
         425198  fstp st(0)
         42519a  call <METransform::METransform>
         42519f  push eax
         4251a0  lea ecx, [esp + 0x154]
         4251a7  jmp L4253c9
L4251ac: 4251ac  mov eax, [ebp + 0x3c]
         4251af  cmp eax, edi
         4251b1  je L4259bb
         4251b7  mov ecx, [<CObjectList g_objectList>]
         4251bd  push eax
         4251be  call <CSceneryItem* CScenery::FindControl>
         4251c3  mov edi, eax
         4251c5  test edi, edi
         4251c7  je L4259bb
         4251cd  mov eax, [<MEKeyboard* g_keyboard>]
         4251d2  mov cl, b.[eax + 0x153]
         4251d8  test cl, cl
         4251da  je L4251e4
         4251dc  fld [{-1}]
         4251e2  jmp L4251ea
L4251e4: 4251e4  fld [{1}]
L4251ea: 4251ea  mov cl, b.[eax + 0x141]
         4251f0  test cl, cl
         4251f2  je L4251fc
         4251f4  fld [{0.1}]
         4251fa  jmp L425202
L4251fc: 4251fc  fld [{1}]
L425202: 425202  fmul st(1)
         425204  lea edx, [esp + 0x10]
         425208  mov [esp + 0x10], 0
         425210  mov [esp + 0x18], 0
         425218  push edx
         425219  lea ecx, [esp + 0x184]
         425220  fstp [esp + 0x18]
         425224  mov esi, [ebp + 0x3c]
         425227  fstp st(0)
         425229  call <METransform::METransform>
         42522e  push eax
         42522f  lea eax, [esp + 0x154]
         425236  push eax
         425237  lea ecx, [esi + 0x64]
         42523a  call <METransform METransform::operator*>
         42523f  add edi, 8
         425242  mov ecx, 0xc
         425247  mov esi, eax
         425249  rep movsd es:[edi], [esi]
         42524b  mov ecx, [ebp + 0x3c]
         42524e  mov esi, eax
         425250  lea edi, [ecx + 0x64]
         425253  mov ecx, 0xc
         425258  rep movsd es:[edi], [esi]
         42525a  mov eax, [ebp + 0x3c]
         42525d  mov ecx, [<CObjectList g_objectList>]
         425263  push eax
         425264  call <void CScenery::UpdateSector>
         425269  mov b.[ebp + 0x20], 1
         42526d  jmp L4259bb
L425272: 425272  mov eax, [ebp + 0x3c]
         425275  cmp eax, edi
         425277  je L4259bb
         42527d  mov ecx, [<CObjectList g_objectList>]
         425283  push eax
         425284  call <CSceneryItem* CScenery::FindControl>
         425289  mov edi, eax
         42528b  test edi, edi
         42528d  je L4259bb
         425293  mov eax, [<MEKeyboard* g_keyboard>]
         425298  mov cl, b.[eax + 0x194]
         42529e  test cl, cl
         4252a0  je L4252aa
         4252a2  fld [{-1}]
         4252a8  jmp L4252b0
L4252aa: 4252aa  fld [{1}]
L4252b0: 4252b0  mov cl, b.[eax + 0x141]
         4252b6  test cl, cl
         4252b8  je L4252c2
         4252ba  fld [{0.1}]
         4252c0  jmp L4252c8
L4252c2: 4252c2  fld [{1}]
L4252c8: 4252c8  fmul st(1)
         4252ca  lea ecx, [esp + 0x10]
         4252ce  mov [esp + 0x14], 0
         4252d6  push ecx
         4252d7  mov [esp + 0x1c], 0
         4252df  lea ecx, [esp + 0x184]
         4252e6  fstp [esp + 0x14]
         4252ea  mov esi, [ebp + 0x3c]
         4252ed  fstp st(0)
         4252ef  call <METransform::METransform>
         4252f4  lea edx, [esp + 0x150]
         4252fb  push eax
         4252fc  push edx
         4252fd  lea ecx, [esi + 0x64]
         425300  call <METransform METransform::operator*>
         425305  add edi, 8
         425308  mov ecx, 0xc
         42530d  mov esi, eax
         42530f  rep movsd es:[edi], [esi]
         425311  mov ecx, [ebp + 0x3c]
         425314  mov esi, eax
         425316  lea edi, [ecx + 0x64]
         425319  mov ecx, 0xc
         42531e  rep movsd es:[edi], [esi]
         425320  mov eax, [ebp + 0x3c]
         425323  mov ecx, [<CObjectList g_objectList>]
         425329  push eax
         42532a  call <void CScenery::UpdateSector>
         42532f  mov ecx, ebp
         425331  call <void CLevelEditor::UpdateNearestDistance>
         425336  mov b.[ebp + 0x20], 1
         42533a  jmp L4259bb
L42533f: 42533f  mov eax, [ebp + 0x3c]
         425342  cmp eax, edi
         425344  je L4259bb
         42534a  mov ecx, [<CObjectList g_objectList>]
         425350  push eax
         425351  call <CSceneryItem* CScenery::FindControl>
         425356  mov edi, eax
         425358  test edi, edi
         42535a  je L4259bb
         425360  mov eax, [<MEKeyboard* g_keyboard>]
         425365  mov cl, b.[eax + 0x192]
         42536b  test cl, cl
         42536d  je L425377
         42536f  fld [{-1}]
         425375  jmp L42537d
L425377: 425377  fld [{1}]
L42537d: 42537d  mov cl, b.[eax + 0x141]
         425383  test cl, cl
         425385  je L42538f
         425387  fld [{0.1}]
         42538d  jmp L425395
L42538f: 42538f  fld [{1}]
L425395: 425395  fmul st(1)
         425397  lea eax, [esp + 0x10]
         42539b  mov [esp + 0x10], 0
         4253a3  mov [esp + 0x14], 0
         4253ab  push eax
         4253ac  lea ecx, [esp + 0x184]
         4253b3  fstp [esp + 0x1c]
         4253b7  mov esi, [ebp + 0x3c]
         4253ba  fstp st(0)
         4253bc  call <METransform::METransform>
         4253c1  push eax
         4253c2  lea ecx, [esp + 0x154]
L4253c9: 4253c9  push ecx
         4253ca  lea ecx, [esi + 0x64]
         4253cd  call <METransform METransform::operator*>
         4253d2  add edi, 8
L4253d5: 4253d5  mov ecx, 0xc
         4253da  mov esi, eax
         4253dc  rep movsd es:[edi], [esi]
         4253de  mov ecx, [ebp + 0x3c]
         4253e1  mov esi, eax
         4253e3  lea edi, [ecx + 0x64]
         4253e6  mov ecx, 0xc
         4253eb  rep movsd es:[edi], [esi]
         4253ed  mov eax, [ebp + 0x3c]
         4253f0  mov ecx, [<CObjectList g_objectList>]
         4253f6  push eax
         4253f7  call <void CScenery::UpdateSector>
         4253fc  mov ecx, ebp
         4253fe  call <void CLevelEditor::UpdateNearestDistance>
L425403: 425403  mov b.[ebp + 0x20], 1
         425407  jmp L4259bb
L42540c: 42540c  mov eax, [ebp + 0x3c]
         42540f  cmp eax, edi
         425411  je L4259bb
         425417  mov ecx, [<CObjectList g_objectList>]
         42541d  push eax
         42541e  call <CSceneryItem* CScenery::FindControl>
         425423  mov esi, eax
         425425  test esi, esi
         425427  je L4259bb
         42542d  mov eax, [<MEKeyboard* g_keyboard>]
         425432  mov cl, b.[eax + 0x152]
         425438  test cl, cl
         42543a  mov cl, b.[eax + 0x141]
         425440  je L425464
         425442  test cl, cl
         425444  mov [esp + 0x30], 0x3f733333
         42544c  jne L425456
         42544e  mov [esp + 0x30], 0x3f400000
L425456: 425456  mov edx, [esp + 0x30]
         42545a  lea ecx, [esp + 0x180]
         425461  push edx
         425462  jmp L425484
L425464: 425464  test cl, cl
         425466  mov [esp + 0x30], 0x3f866666
         42546e  jne L425478
         425470  mov [esp + 0x30], 0x3fa00000
L425478: 425478  mov eax, [esp + 0x30]
         42547c  lea ecx, [esp + 0x150]
         425483  push eax
L425484: 425484  call <METransform::METransform>
         425489  mov ecx, [ebp + 0x3c]
         42548c  lea edx, [esp + 0x11c]
         425493  push eax
         425494  push edx
         425495  add ecx, 0x64
         425498  call <METransform METransform::operator*>
         42549d  lea edi, [esi + 8]
         4254a0  mov ecx, 0xc
         4254a5  mov esi, eax
         4254a7  rep movsd es:[edi], [esi]
         4254a9  mov ecx, [ebp + 0x3c]
         4254ac  mov esi, eax
         4254ae  lea edi, [ecx + 0x64]
         4254b1  mov ecx, 0xc
         4254b6  rep movsd es:[edi], [esi]
         4254b8  mov eax, [ebp + 0x3c]
         4254bb  mov ecx, [<CObjectList g_objectList>]
         4254c1  push eax
         4254c2  call <void CScenery::UpdateSector>
         4254c7  mov ecx, ebp
         4254c9  call <void CLevelEditor::UpdateNearestDistance>
         4254ce  mov b.[ebp + 0x20], 1
         4254d2  jmp L4259bb
L4254d7: 4254d7  lea eax, [esp + 0x10]
         4254db  push 1
         4254dd  lea ecx, [esp + 0x28]
         4254e1  push eax
         4254e2  push ecx
         4254e3  mov ecx, ebp
         4254e5  mov [esp + 0x30], 0
         4254ed  mov [esp + 0x34], 0
         4254f5  mov [esp + 0x38], 0
         4254fd  mov [esp + 0x1c], 0
         425505  mov [esp + 0x20], 0
         42550d  call <bool CLevelEditor::PickPoint>
         425512  test al, al
         425514  je L4259bb
         42551a  lea ecx, [esp + 0x11c]
         425521  call <METransform::METransform>
         425526  mov ecx, 0xc
         42552b  mov esi, eax
         42552d  lea edi, [esp + 0x7c]
         425531  mov edx, [esp + 0x10]
         425535  rep movsd es:[edi], [esi]
         425537  fld [esp + 0x14]
         42553b  fchs
         42553d  push edx
         42553e  push 0
         425540  push ecx
         425541  lea ecx, [esp + 0x50]
         425545  fstp [esp]
         425548  call <CThreeDwords::CThreeDwords>
         42554d  push eax
         42554e  lea ecx, [esp + 0x80]
         425555  call <void METransform::SetAxisX>
         42555a  push 0
         42555c  push 0x3f800000
         425561  push 0
         425563  lea ecx, [esp + 0x44]
         425567  call <CThreeDwords::CThreeDwords>
         42556c  push eax
         42556d  lea ecx, [esp + 0x80]
         425574  call <void METransform::SetAxisY>
         425579  fld [esp + 0x14]
         42557d  push ecx
         42557e  fchs
         425580  fstp [esp]
         425583  fld [esp + 0x14]
         425587  push 0
         425589  push ecx
         42558a  fchs
         42558c  fstp [esp]
         42558f  lea ecx, [esp + 0x64]
         425593  call <CThreeDwords::CThreeDwords>
         425598  push eax
         425599  lea ecx, [esp + 0x80]
         4255a0  call <void METransform::SetAxisZ>
         4255a5  lea eax, [esp + 0x24]
         4255a9  lea ecx, [esp + 0x7c]
         4255ad  push eax
         4255ae  call <void METransform::SetPosition>
         4255b3  mov eax, [ebp + 0x34]
         4255b6  lea esi, [ebp + 0x34]
         4255b9  push eax
         4255ba  call <bool MEFileExists>
         4255bf  add esp, 4
         4255c2  test al, al
         4255c4  je L4259bb
         4255ca  push esi
         4255cb  lea ecx, [esp + 0xb4]
         4255d2  call <??4CString@@QAEABV0@ABV0@@Z>
         4255d7  push <a50ace0>
         4255dc  lea ecx, [esp + 0xb8]
         4255e3  call <??4CString@@QAEABV0@PBD@Z>
         4255e8  mov ecx, 0xc
         4255ed  lea esi, [esp + 0x7c]
         4255f1  lea edi, [esp + 0xb8]
         4255f8  mov edx, [<static int g_editorDetail; // name guessed>]
         4255fe  rep movsd es:[edi], [esi]
         425600  mov ecx, [<MEKeyboard* g_keyboard>]
         425606  mov al, b.[ecx + 0x183]
         42560c  mov [esp + 0xec], edx
         425613  mov b.[esp + 0xe8], al
         42561a  mov eax, [esp + 0xf0]
         425621  test eax, eax
         425623  je L42563c
         425625  lea ecx, [esp + 0xf0]
         42562c  call <MERefPtr<MEReferencable>::Clear>
         425631  mov [esp + 0xf0], 0
L42563c: 42563c  lea eax, [esp + 0x30]
         425640  push eax
         425641  call <CString GetModulePath>
         425646  add esp, 4
         425649  push <a50a0ec>
         42564e  lea ecx, [esp + 0x24]
         425652  mov bl, 0xb
         425654  push eax
         425655  push ecx
         425656  mov b.[esp + 0x3ec], bl
         42565d  call <??H@YG?AVCString@@ABV0@PBD@Z>
         425662  lea edx, [esp + 0xb0]
         425669  push eax
         42566a  push edx
         42566b  mov b.[esp + 0x3e8], 0xc
         425673  call <void MakeRelativePath>
         425678  add esp, 8
         42567b  lea ecx, [esp + 0x20]
         42567f  mov b.[esp + 0x3e0], bl
         425686  call <??1CString@@QAE@XZ>
         42568b  lea ecx, [esp + 0x30]
         42568f  mov b.[esp + 0x3e0], 8
         425697  call <??1CString@@QAE@XZ>
         42569c  mov ecx, [<CObjectList g_objectList>]
         4256a2  lea eax, [esp + 0xb0]
         4256a9  push eax
         4256aa  call <CSceneryItem* CScenery::AddEntry>
         4256af  mov ecx, [ebp + 0x3c]
         4256b2  mov esi, eax
         4256b4  mov eax, [esi + 0x40]
         4256b7  add esi, 0x40
         4256ba  lea edi, [ebp + 0x3c]
         4256bd  cmp ecx, eax
         4256bf  je L4256d3
         4256c1  mov ecx, edi
         4256c3  call <MERefPtr<MEReferencable>::Clear>
         4256c8  mov esi, [esi]
         4256ca  test esi, esi
         4256cc  mov [edi], esi
         4256ce  je L4256d3
         4256d0  inc [esi + 4]
L4256d3: 4256d3  mov edi, [edi]
         4256d5  push 0
         4256d7  push <??_R0?AVCAmbientSoundControl@@@8>
         4256dc  push <??_R0?AVMEControl@@@8>
         4256e1  push 0
         4256e3  push edi
         4256e4  call <___RTDynamicCast>
         4256e9  mov esi, eax
         4256eb  add esp, 0x14
         4256ee  test esi, esi
         4256f0  je L425704
         4256f2  mov edx, [<static CString g_editorSoundFile>]
         4256f8  mov ecx, esi
         4256fa  push edx
         4256fb  call <void MEModelControl::SetModel>
         425700  mov b.[esi + 0x19], 1
L425704: 425704  mov ecx, ebp
         425706  call <void CLevelEditor::UpdateNearestDistance>
         42570b  mov b.[ebp + 0x20], 1
         42570f  mov eax, [<static int g_editorDetail; // name guessed>]
         425714  sub eax, 0
         425717  je L4259b1
         42571d  dec eax
         42571e  je L4259a5
         425724  dec eax
         425725  jne L4259bb
         42572b  mov [<static int g_editorDetail; // name guessed>], 0
         425735  jmp L4259bb
L42573a: 42573a  lea eax, [esp + 0x10]
         42573e  push 1
         425740  lea ecx, [esp + 0x28]
         425744  push eax
         425745  push ecx
         425746  mov ecx, ebp
         425748  mov [esp + 0x30], 0
         425750  mov [esp + 0x34], 0
         425758  mov [esp + 0x38], 0
         425760  mov [esp + 0x1c], 0
         425768  mov [esp + 0x20], 0
         425770  call <bool CLevelEditor::PickPoint>
         425775  test al, al
         425777  je L4259bb
         42577d  lea ecx, [esp + 0x11c]
         425784  call <METransform::METransform>
         425789  mov ecx, 0xc
         42578e  mov esi, eax
         425790  lea edi, [esp + 0x7c]
         425794  mov edx, [esp + 0x10]
         425798  rep movsd es:[edi], [esi]
         42579a  fld [esp + 0x14]
         42579e  fchs
         4257a0  push edx
         4257a1  push 0
         4257a3  push ecx
         4257a4  lea ecx, [esp + 0x50]
         4257a8  fstp [esp]
         4257ab  call <CThreeDwords::CThreeDwords>
         4257b0  push eax
         4257b1  lea ecx, [esp + 0x80]
         4257b8  call <void METransform::SetAxisX>
         4257bd  push 0
         4257bf  push 0x3f800000
         4257c4  push 0
         4257c6  lea ecx, [esp + 0x44]
         4257ca  call <CThreeDwords::CThreeDwords>
         4257cf  push eax
         4257d0  lea ecx, [esp + 0x80]
         4257d7  call <void METransform::SetAxisY>
         4257dc  fld [esp + 0x14]
         4257e0  push ecx
         4257e1  fchs
         4257e3  fstp [esp]
         4257e6  fld [esp + 0x14]
         4257ea  push 0
         4257ec  push ecx
         4257ed  fchs
         4257ef  fstp [esp]
         4257f2  lea ecx, [esp + 0x64]
         4257f6  call <CThreeDwords::CThreeDwords>
         4257fb  push eax
         4257fc  lea ecx, [esp + 0x80]
         425803  call <void METransform::SetAxisZ>
         425808  lea eax, [esp + 0x24]
         42580c  lea ecx, [esp + 0x7c]
         425810  push eax
         425811  call <void METransform::SetPosition>
         425816  lea esi, [ebp + 0x34]
         425819  lea ecx, [esp + 0x34]
         42581d  push esi
         42581e  call <??4CString@@QAEABV0@ABV0@@Z>
         425823  lea ecx, [esp + 0x34]
         425827  push <static CString g_meoFilter>
         42582c  push ecx
         42582d  mov ecx, ebp
         42582f  call <bool CLevelEditor::BrowseFile>
         425834  test al, al
         425836  je L4259bb
         42583c  lea edx, [esp + 0x34]
         425840  mov ecx, esi
         425842  push edx
         425843  call <??4CString@@QAEABV0@ABV0@@Z>
         425848  push esi
         425849  lea ecx, [esp + 0xb4]
         425850  call <??4CString@@QAEABV0@ABV0@@Z>
         425855  push <a50ace0>
         42585a  lea ecx, [esp + 0xb8]
         425861  call <??4CString@@QAEABV0@PBD@Z>
         425866  mov eax, [<MEKeyboard* g_keyboard>]
         42586b  mov ecx, 0xc
         425870  lea esi, [esp + 0x7c]
         425874  lea edi, [esp + 0xb8]
         42587b  rep movsd es:[edi], [esi]
         42587d  mov al, b.[eax + 0x187]
         425883  mov ecx, [<static int g_editorDetail; // name guessed>]
         425889  mov b.[esp + 0xe8], al
         425890  mov eax, [esp + 0xf0]
         425897  test eax, eax
         425899  mov [esp + 0xec], ecx
         4258a0  je L4258b9
         4258a2  lea ecx, [esp + 0xf0]
         4258a9  call <MERefPtr<MEReferencable>::Clear>
         4258ae  mov [esp + 0xf0], 0
L4258b9: 4258b9  lea edx, [esp + 0x30]
         4258bd  push edx
         4258be  call <CString GetModulePath>
         4258c3  add esp, 4
         4258c6  push <a50a0ec>
         4258cb  push eax
         4258cc  lea eax, [esp + 0x28]
         4258d0  mov bl, 9
         4258d2  push eax
         4258d3  mov b.[esp + 0x3ec], bl
         4258da  call <??H@YG?AVCString@@ABV0@PBD@Z>
         4258df  lea ecx, [esp + 0xb0]
         4258e6  push eax
         4258e7  push ecx
         4258e8  mov b.[esp + 0x3e8], 0xa
         4258f0  call <void MakeRelativePath>
         4258f5  add esp, 8
         4258f8  lea ecx, [esp + 0x20]
         4258fc  mov b.[esp + 0x3e0], bl
         425903  call <??1CString@@QAE@XZ>
         425908  lea ecx, [esp + 0x30]
         42590c  mov b.[esp + 0x3e0], 8
         425914  call <??1CString@@QAE@XZ>
         425919  mov ecx, [<CObjectList g_objectList>]
         42591f  lea edx, [esp + 0xb0]
         425926  push edx
         425927  call <CSceneryItem* CScenery::AddEntry>
         42592c  mov esi, eax
         42592e  mov eax, [ebp + 0x3c]
         425931  add esi, 0x40
         425934  lea edi, [ebp + 0x3c]
         425937  cmp eax, [esi]
         425939  je L42594d
         42593b  mov ecx, edi
         42593d  call <MERefPtr<MEReferencable>::Clear>
         425942  mov esi, [esi]
         425944  test esi, esi
         425946  mov [edi], esi
         425948  je L42594d
         42594a  inc [esi + 4]
L42594d: 42594d  mov edi, [edi]
         42594f  push 0
         425951  push <??_R0?AVCAmbientSoundControl@@@8>
         425956  push <??_R0?AVMEControl@@@8>
         42595b  push 0
         42595d  push edi
         42595e  call <___RTDynamicCast>
         425963  mov esi, eax
         425965  add esp, 0x14
         425968  test esi, esi
         42596a  je L42597e
         42596c  mov ecx, [<static CString g_editorSoundFile>]
         425972  push ecx
         425973  mov ecx, esi
         425975  call <void MEModelControl::SetModel>
         42597a  mov b.[esi + 0x19], 1
L42597e: 42597e  mov ecx, ebp
         425980  call <void CLevelEditor::UpdateNearestDistance>
         425985  mov b.[ebp + 0x20], 1
         425989  mov eax, [<static int g_editorDetail; // name guessed>]
         42598e  sub eax, 0
         425991  je L4259b1
         425993  dec eax
         425994  je L4259a5
         425996  dec eax
         425997  jne L4259bb
         425999  mov [<static int g_editorDetail; // name guessed>], 0
         4259a3  jmp L4259bb
L4259a5: 4259a5  mov [<static int g_editorDetail; // name guessed>], 2
         4259af  jmp L4259bb
L4259b1: 4259b1  mov [<static int g_editorDetail; // name guessed>], 1
L4259bb: 4259bb  mov ecx, [esp + 0xf0]
         4259c2  mov b.[esp + 0x3e0], 0x10
         4259ca  test ecx, ecx
         4259cc  je L4259de
         4259ce  call <int MEReferencable::ReleaseCount>
         4259d3  mov [esp + 0xf0], 0
L4259de: 4259de  lea ecx, [esp + 0xb4]
         4259e5  mov b.[esp + 0x3e0], 0xf
         4259ed  call <??1CString@@QAE@XZ>
         4259f2  lea ecx, [esp + 0xb0]
         4259f9  mov b.[esp + 0x3e0], 5
         425a01  call <??1CString@@QAE@XZ>
         425a06  lea ecx, [esp + 0x34]
         425a0a  mov b.[esp + 0x3e0], 2
         425a12  call <??1CString@@QAE@XZ>
         425a17  xor edi, edi
         425a19  jmp L427166
L425a1e: 425a1e  cmp eax, 2
         425a21  jne L427034
         425a27  mov edx, [<a51fc7c>]
         425a2d  cmp edx, edi
         425a2f  je L427034
         425a35  mov al, b.[esi + 0x181]
         425a3b  test al, al
         425a3d  je L425a6c
         425a3f  mov edx, [edx + 0x54]
         425a42  lea eax, [esp + 0x54]
         425a46  push eax
         425a47  mov ecx, ebp
         425a49  mov [esp + 0x58], edx
         425a4d  call <bool CLevelEditor::PickColor>
         425a52  test al, al
         425a54  je L425b5b
         425a5a  mov edx, [<a51fc7c>]
         425a60  mov ecx, [esp + 0x54]
         425a64  mov [edx + 0x54], ecx
         425a67  jmp L425b57
L425a6c: 425a6c  mov al, b.[esi + 0x171]
         425a72  test al, al
         425a74  je L425ae4
         425a76  mov al, b.[esi + 0x141]
         425a7c  test al, al
         425a7e  je L425a88
         425a80  fld [{0.01}]
         425a86  jmp L425a8e
L425a88: 425a88  fld [{0.05}]
L425a8e: 425a8e  mov al, b.[esi + 0x140]
         425a94  neg al
         425a96  sbb eax, eax
         425a98  and al, 0xfe
         425a9a  inc eax
         425a9b  mov [esp + 0x20], eax
         425a9f  fild [esp + 0x20]
         425aa3  fmul st(1)
         425aa5  fadd [edx + 0x58]
         425aa8  fstp [edx + 0x58]
         425aab  mov ecx, [<a51fc7c>]
         425ab1  fstp st(0)
         425ab3  fld [ecx + 0x58]
         425ab6  fcomp [{0}]
         425abc  fnstsw ax
         425abe  test ah, 1
         425ac1  je L425acb
         425ac3  mov [ecx + 0x58], edi
         425ac6  jmp L425b57
L425acb: 425acb  fld [ecx + 0x58]
         425ace  fcomp [{1}]
         425ad4  fnstsw ax
         425ad6  test ah, 0x41
         425ad9  jne L425b57
         425adb  mov [ecx + 0x58], 0x3f800000
         425ae2  jmp L425b57
L425ae4: 425ae4  mov al, b.[esi + 0x18a]
         425aea  test al, al
         425aec  je L425b67
         425aee  mov al, b.[esi + 0x141]
         425af4  test al, al
         425af6  je L425b00
         425af8  fld [{0.01}]
         425afe  jmp L425b06
L425b00: 425b00  fld [{0.05}]
L425b06: 425b06  mov al, b.[esi + 0x140]
         425b0c  neg al
         425b0e  sbb eax, eax
         425b10  and al, 0xfe
         425b12  inc eax
         425b13  mov [esp + 0x20], eax
         425b17  fild [esp + 0x20]
         425b1b  fmul st(1)
         425b1d  fadd [edx + 0x5c]
         425b20  fstp [edx + 0x5c]
         425b23  mov ecx, [<a51fc7c>]
         425b29  fstp st(0)
         425b2b  fld [ecx + 0x5c]
         425b2e  fcomp [{0}]
         425b34  fnstsw ax
         425b36  test ah, 1
         425b39  je L425b40
         425b3b  mov [ecx + 0x5c], edi
         425b3e  jmp L425b57
L425b40: 425b40  fld [ecx + 0x5c]
         425b43  fcomp [{1}]
         425b49  fnstsw ax
         425b4b  test ah, 0x41
         425b4e  jne L425b57
         425b50  mov [ecx + 0x5c], 0x3f800000
L425b57: 425b57  mov b.[ebp + 0x21], 1
L425b5b: 425b5b  mov esi, [<MEKeyboard* g_keyboard>]
         425b61  mov ecx, [<CObjectList g_objectList>]
L425b67: 425b67  mov eax, [<a51fc7c>]
         425b6c  mov edx, [eax + 0x4c]
         425b6f  cmp edx, edi
         425b71  je L425d74
         425b77  mov al, b.[esi + 0x187]
         425b7d  test al, al
         425b7f  je L425bcc
         425b81  mov edx, [edx + 0xa0]
         425b87  cmp edx, edi
         425b89  lea eax, [edx + 8]
         425b8c  jne L425b93
         425b8e  mov eax, <MEColor g_colorWhite>
L425b93: 425b93  mov ecx, [eax]
         425b95  lea edx, [esp + 0x54]
         425b99  mov [esp + 0x54], ecx
         425b9d  push edx
         425b9e  mov ecx, ebp
         425ba0  call <bool CLevelEditor::PickColor>
         425ba5  test al, al
         425ba7  je L425d68
         425bad  mov eax, [<a51fc7c>]
         425bb2  mov eax, [eax + 0x4c]
         425bb5  mov eax, [eax + 0xa0]
         425bbb  cmp eax, edi
         425bbd  je L425d59
         425bc3  mov ecx, [esp + 0x54]
         425bc7  jmp L425d56
L425bcc: 425bcc  mov al, b.[esi + 0x183]
         425bd2  test al, al
         425bd4  je L425c67
         425bda  mov eax, [edx + 0xa0]
         425be0  cmp eax, edi
         425be2  je L425be9
         425be4  fld [eax + 0xc]
         425be7  jmp L425bef
L425be9: 425be9  fld [{0}]
L425bef: 425bef  mov al, b.[esi + 0x141]
         425bf5  test al, al
         425bf7  je L425c01
         425bf9  fld [{0.01}]
         425bff  jmp L425c07
L425c01: 425c01  fld [{0.05}]
L425c07: 425c07  mov al, b.[esi + 0x140]
         425c0d  neg al
         425c0f  sbb eax, eax
         425c11  and al, 0xfe
         425c13  inc eax
         425c14  mov [esp + 0x20], eax
         425c18  fild [esp + 0x20]
         425c1c  fmul st(1)
         425c1e  faddp st(2)
         425c20  fstp st(0)
         425c22  fcom [{0}]
         425c28  fnstsw ax
         425c2a  test ah, 1
         425c2d  je L425c39
         425c2f  fstp st(0)
         425c31  fld [{0}]
         425c37  jmp L425c4e
L425c39: 425c39  fcom [{1}]
         425c3f  fnstsw ax
         425c41  test ah, 0x41
         425c44  jne L425c4e
         425c46  fstp st(0)
         425c48  fld [{1}]
L425c4e: 425c4e  mov edx, [edx + 0xa0]
         425c54  cmp edx, edi
         425c56  je L425c60
         425c58  fstp [edx + 0xc]
         425c5b  jmp L425d59
L425c60: 425c60  fstp st(0)
         425c62  jmp L425d5f
L425c67: 425c67  mov al, b.[esi + 0x188]
         425c6d  test al, al
         425c6f  je L425d74
         425c75  mov eax, [ebp + 0x48]
         425c78  lea ecx, [esp + 0x24]
         425c7c  add eax, 0x64
         425c7f  fld [eax + 0x28]
         425c82  fld [eax + 0x18]
         425c85  mov edx, [eax + 8]
         425c88  fstp [esp + 0x28]
         425c8c  mov [esp + 0x24], edx
         425c90  fstp [esp + 0x2c]
         425c94  call <float LengthSquared>
         425c99  fsqrt
         425c9b  lea ecx, [esp + 0x10]
         425c9f  fld [{1}]
         425ca5  fdiv st(1)
         425ca7  fstp [esp + 0x20]
         425cab  mov eax, [esp + 0x20]
         425caf  push eax
         425cb0  push ecx
         425cb1  lea ecx, [esp + 0x2c]
         425cb5  fstp st(0)
         425cb7  call <MEVector3 operator*>
         425cbc  mov edx, [<MEKeyboard* g_keyboard>]
         425cc2  mov al, b.[edx + 0x140]
         425cc8  test al, al
         425cca  je L425d02
         425ccc  fld [esp + 0x18]
         425cd0  fchs
         425cd2  fld [esp + 0x14]
         425cd6  fchs
         425cd8  fld [esp + 0x10]
         425cdc  fchs
         425cde  fstp [esp + 0x24]
         425ce2  mov eax, [esp + 0x24]
         425ce6  fstp [esp + 0x28]
         425cea  mov ecx, [esp + 0x28]
         425cee  mov [esp + 0x10], eax
         425cf2  fstp [esp + 0x2c]
         425cf6  mov edx, [esp + 0x2c]
         425cfa  mov [esp + 0x14], ecx
         425cfe  mov [esp + 0x18], edx
L425d02: 425d02  mov ecx, [esp + 0x10]
         425d06  sub esp, 0xc
         425d09  mov eax, esp
         425d0b  mov [esp + 0x44], esp
         425d0f  mov [eax], ecx
         425d11  mov edx, [esp + 0x20]
         425d15  mov [eax + 4], edx
         425d18  mov ecx, [esp + 0x24]
         425d1c  mov [eax + 8], ecx
         425d1f  mov edx, [<a51fc7c>]
         425d25  lea ecx, [edx + 0x4c]
         425d28  call <void* CMenuControlHolder::Get>
         425d2d  mov ecx, eax
         425d2f  call <void MEDirectionalLightControl::SetDirection>
         425d34  mov eax, [<a51fc7c>]
         425d39  mov eax, [eax + 0x44]
         425d3c  cmp eax, edi
         425d3e  je L425d59
         425d40  mov ecx, [esp + 0x10]
         425d44  add eax, 0xc0
         425d49  mov [eax], ecx
         425d4b  mov edx, [esp + 0x14]
         425d4f  mov [eax + 4], edx
         425d52  mov ecx, [esp + 0x18]
L425d56: 425d56  mov [eax + 8], ecx
L425d59: 425d59  mov ecx, [<CObjectList g_objectList>]
L425d5f: 425d5f  call <void CScenery::Relight>
         425d64  mov b.[ebp + 0x21], 1
L425d68: 425d68  mov esi, [<MEKeyboard* g_keyboard>]
         425d6e  mov ecx, [<CObjectList g_objectList>]
L425d74: 425d74  mov edx, [<a51fc7c>]
         425d7a  mov edx, [edx + 0x48]
         425d7d  cmp edx, edi
         425d7f  je L425e88
         425d85  mov al, b.[esi + 0x175]
         425d8b  test al, al
         425d8d  je L425de0
         425d8f  mov edx, [edx + 0xa0]
         425d95  cmp edx, edi
         425d97  lea eax, [edx + 8]
         425d9a  jne L425da1
         425d9c  mov eax, <MEColor g_colorWhite>
L425da1: 425da1  mov eax, [eax]
         425da3  lea ecx, [esp + 0x54]
         425da7  push ecx
         425da8  mov ecx, ebp
         425daa  mov [esp + 0x58], eax
         425dae  call <bool CLevelEditor::PickColor>
         425db3  test al, al
         425db5  je L425e82
         425dbb  mov edx, [<a51fc7c>]
         425dc1  mov eax, [edx + 0x48]
         425dc4  mov eax, [eax + 0xa0]
         425dca  cmp eax, edi
         425dcc  je L425dd5
         425dce  mov ecx, [esp + 0x54]
         425dd2  mov [eax + 8], ecx
L425dd5: 425dd5  mov ecx, [<CObjectList g_objectList>]
         425ddb  jmp L425e79
L425de0: 425de0  mov al, b.[esi + 0x174]
         425de6  test al, al
         425de8  je L425e88
         425dee  mov eax, [edx + 0xa0]
         425df4  cmp eax, edi
         425df6  je L425dfd
         425df8  fld [eax + 0xc]
         425dfb  jmp L425e03
L425dfd: 425dfd  fld [{0}]
L425e03: 425e03  mov al, b.[esi + 0x141]
         425e09  test al, al
         425e0b  je L425e15
         425e0d  fld [{0.01}]
         425e13  jmp L425e1b
L425e15: 425e15  fld [{0.05}]
L425e1b: 425e1b  mov al, b.[esi + 0x140]
         425e21  neg al
         425e23  sbb eax, eax
         425e25  and al, 0xfe
         425e27  inc eax
         425e28  mov [esp + 0x20], eax
         425e2c  fild [esp + 0x20]
         425e30  fmul st(1)
         425e32  faddp st(2)
         425e34  fstp st(0)
         425e36  fcom [{0}]
         425e3c  fnstsw ax
         425e3e  test ah, 1
         425e41  je L425e4d
         425e43  fstp st(0)
         425e45  fld [{0}]
         425e4b  jmp L425e62
L425e4d: 425e4d  fcom [{1}]
         425e53  fnstsw ax
         425e55  test ah, 0x41
         425e58  jne L425e62
         425e5a  fstp st(0)
         425e5c  fld [{1}]
L425e62: 425e62  mov edx, [edx + 0xa0]
         425e68  cmp edx, edi
         425e6a  je L425e77
         425e6c  fstp [edx + 0xc]
         425e6f  mov ecx, [<CObjectList g_objectList>]
         425e75  jmp L425e79
L425e77: 425e77  fstp st(0)
L425e79: 425e79  call <void CScenery::Relight>
         425e7e  mov b.[ebp + 0x21], 1
L425e82: 425e82  mov esi, [<MEKeyboard* g_keyboard>]
L425e88: 425e88  mov al, b.[esi + 0x173]
         425e8e  test al, al
         425e90  je L4263cc
         425e96  mov ecx, [<CGame* g_game>]
         425e9c  push 1
         425e9e  call <void CGame::SetPaused>
         425ea3  mov ecx, [<MEInputDevice* g_activeInput>]
         425ea9  push edi
         425eaa  mov edx, [ecx]
         425eac  call [edx + 0xc]
         425eaf  mov ecx, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         425eb5  push 1
         425eb7  mov eax, [ecx]
         425eb9  call [eax + 0x44]
         425ebc  mov eax, [<a51fecc>]
         425ec1  mov ecx, [<static CString g_bitmapFilter>]
         425ec7  push eax
         425ec8  push ecx
         425ec9  push 0x180e
         425ece  push 'Front.bmp'
         425ed3  push '.bmp'
         425ed8  push 1
         425eda  lea ecx, [esp + 0x1f8]
         425ee1  call <??0CFileDialog@@QAE@HPBD0K0PAVCWnd@@@Z>
         425ee6  lea edx, [esp + 0xf4]
         425eed  mov b.[esp + 0x3e0], 0x11
         425ef5  push edx
         425ef6  call <CString GetModulePath>
         425efb  add esp, 4
         425efe  push '\\Media\\'
         425f03  push eax
         425f04  lea eax, [esp + 0x28]
         425f08  mov b.[esp + 0x3e8], 0x12
         425f10  push eax
         425f11  call <??H@YG?AVCString@@ABV0@PBD@Z>
         425f16  lea ecx, [esp + 0xf4]
         425f1d  mov b.[esp + 0x3e0], 0x14
         425f25  call <??1CString@@QAE@XZ>
         425f2a  mov ecx, [esp + 0x20]
         425f2e  mov [esp + 0x268], ecx
         425f35  lea ecx, [esp + 0x1e0]
         425f3c  call <?DoModal@CFileDialog@@UAEHXZ>
         425f41  cmp eax, 1
         425f44  jne L426361
         425f4a  mov edx, [<a51fc7c>]
         425f50  mov ecx, [edx + 0x3c]
         425f53  cmp ecx, edi
         425f55  je L425f7c
         425f57  mov eax, [ecx]
         425f59  call [eax + 4]
         425f5c  mov ecx, [<a51fc7c>]
         425f62  lea esi, [ecx + 0x3c]
         425f65  mov ecx, [ecx + 0x3c]
         425f68  cmp ecx, edi
         425f6a  je L425f7c
         425f6c  call <int MEReferencable::ReleaseCount>
         425f71  mov [esi], edi
         425f73  mov ecx, esi
         425f75  mov [esi], edi
         425f77  call <void CRefHolder::AddRefHolder>
L425f7c: 425f7c  lea edx, [esp + 0x58]
         425f80  lea ecx, [esp + 0x1e0]
         425f87  push edx
         425f88  call <?GetPathName@CFileDialog@@QBE?AVCString@@XZ>
         425f8d  mov esi, [eax]
         425f8f  mov al, b.[esp + 0x67]
         425f93  push 0
         425f95  lea ecx, [esp + 0x6c]
         425f99  mov b.[esp + 0x3e4], 0x15
         425fa1  mov b.[esp + 0x6c], al
         425fa5  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         425faa  mov edi, esi
         425fac  or ecx, 0xffffffff
         425faf  xor eax, eax
         425fb1  repne scasb al, b.es:[edi]
         425fb3  not ecx
         425fb5  dec ecx
         425fb6  push ecx
         425fb7  push esi
         425fb8  lea ecx, [esp + 0x70]
         425fbc  call <?assign@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@Q>
         425fc1  lea ecx, [esp + 0x58]
         425fc5  mov b.[esp + 0x3e0], 0x17
         425fcd  call <??1CString@@QAE@XZ>
         425fd2  lea ecx, [esp + 0x78]
         425fd6  push ecx
         425fd7  call <CString GetModulePath>
         425fdc  add esp, 4
         425fdf  mov dl, b.[esp + 0x67]
         425fe3  mov esi, [eax]
         425fe5  push 0
         425fe7  lea ecx, [esp + 0x80]
         425fee  mov b.[esp + 0x3e4], 0x18
         425ff6  mov b.[esp + 0x80], dl
         425ffd  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         426002  mov edi, esi
         426004  or ecx, 0xffffffff
         426007  xor eax, eax
         426009  repne scasb al, b.es:[edi]
         42600b  not ecx
         42600d  dec ecx
         42600e  push ecx
         42600f  push esi
         426010  lea ecx, [esp + 0x84]
         426017  call <?assign@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@Q>
         42601c  mov edi, <a50a0ec>
         426021  or ecx, 0xffffffff
         426024  xor eax, eax
         426026  mov b.[esp + 0x3e0], 0x19
         42602e  repne scasb al, b.es:[edi]
         426030  not ecx
         426032  dec ecx
         426033  push ecx
         426034  push <a50a0ec>
         426039  lea ecx, [esp + 0x84]
         426040  call <?append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@Q>
         426045  mov esi, eax
         426047  push 0
         426049  lea ecx, [esp + 0x48]
         42604d  mov al, b.[esi]
         42604f  mov b.[esp + 0x48], al
         426053  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         426058  mov ecx, [<std::basic_string<char,std::char_traits<char>,std::allocator<char> >::>]
         42605e  push ecx
         42605f  push 0
         426061  push esi
         426062  lea ecx, [esp + 0x50]
         426066  call <?assign@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@Q>
         42606b  push 1
         42606d  lea ecx, [esp + 0x80]
         426074  mov b.[esp + 0x3e4], 0x1c
         42607c  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         426081  mov b.[esp + 0x3e0], 0x1b
         426089  lea ecx, [esp + 0x78]
         42608d  call <??1CString@@QAE@XZ>
         426092  lea ecx, [esp + 0x68]
         426096  call <?_Freeze@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@>
         42609b  mov edi, [esp + 0x6c]
         42609f  lea ecx, [esp + 0x68]
         4260a3  call <?_Freeze@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@>
         4260a8  mov eax, [esp + 0x6c]
         4260ac  test eax, eax
         4260ae  jne L4260b4
         4260b0  xor ebx, ebx
         4260b2  jmp L4260bb
L4260b4: 4260b4  mov edx, [esp + 0x70]
         4260b8  lea ebx, [edx + eax]
L4260bb: 4260bb  lea ecx, [esp + 0x68]
         4260bf  call <?_Freeze@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@>
         4260c4  mov esi, [esp + 0x6c]
         4260c8  cmp esi, ebx
         4260ca  je L4260e0
L4260cc: 4260cc  movsx eax, b.[esi]
         4260cf  push eax
         4260d0  call <_toupper>
         4260d5  add esp, 4
         4260d8  mov b.[edi], al
         4260da  inc esi
         4260db  inc edi
         4260dc  cmp esi, ebx
         4260de  jne L4260cc
L4260e0: 4260e0  lea ecx, [esp + 0x44]
         4260e4  call <?_Freeze@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@>
         4260e9  mov edi, [esp + 0x48]
         4260ed  lea ecx, [esp + 0x44]
         4260f1  call <?_Freeze@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@>
         4260f6  mov eax, [esp + 0x48]
         4260fa  test eax, eax
         4260fc  jne L426102
         4260fe  xor ebx, ebx
         426100  jmp L426109
L426102: 426102  mov ecx, [esp + 0x4c]
         426106  lea ebx, [eax + ecx]
L426109: 426109  lea ecx, [esp + 0x44]
         42610d  call <?_Freeze@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@>
         426112  mov esi, [esp + 0x48]
         426116  cmp esi, ebx
         426118  je L426132
L42611a: 42611a  movsx eax, b.[esi]
         42611d  push eax
         42611e  call <_toupper>
         426123  add esp, 4
         426126  mov b.[edi], al
         426128  inc esi
         426129  inc edi
         42612a  cmp esi, ebx
         42612c  jne L42611a
         42612e  mov esi, [esp + 0x48]
L426132: 426132  test esi, esi
         426134  jne L42613b
         426136  mov esi, <?_C@?1??_Nullstr@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@>
L42613b: 42613b  mov edx, [esp + 0x4c]
         42613f  lea ecx, [esp + 0x68]
         426143  push edx
         426144  push 0
         426146  push esi
         426147  call <?find@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QBE>
         42614c  mov ecx, [<std::basic_string<char,std::char_traits<char>,std::allocator<char> >::>]
         426152  cmp eax, ecx
         426154  je L426187
         426156  push ecx
         426157  mov ecx, [esp + 0x50]
         42615b  add eax, ecx
         42615d  lea edx, [esp + 0x14]
         426161  push eax
         426162  push edx
         426163  lea ecx, [esp + 0x74]
         426167  call <?substr@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@Q>
         42616c  or [esp + 0x34], 1
         426171  mov eax, [eax + 4]
         426174  mov b.[esp + 0x3e0], 0x1d
         42617c  test eax, eax
         42617e  jne L42618c
         426180  mov eax, <?_C@?1??_Nullstr@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@>
         426185  jmp L42618c
L426187: 426187  mov eax, <a50ace0>
L42618c: 42618c  push eax
         42618d  mov eax, [<a51fc7c>]
         426192  lea ecx, [eax + 0x40]
         426195  call <??4CString@@QAEABV0@PBD@Z>
         42619a  mov al, b.[esp + 0x34]
         42619e  mov [esp + 0x3e0], 0x1b
         4261a9  test al, 1
         4261ab  je L4261c3
         4261ad  mov ecx, [esp + 0x34]
         4261b1  push 1
         4261b3  and ecx, 0xfffffffe
         4261b6  mov [esp + 0x38], ecx
         4261ba  lea ecx, [esp + 0x14]
         4261be  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
L4261c3: 4261c3  mov ecx, [<a51fc7c>]
         4261c9  push ecx
         4261ca  lea edx, [ecx + 0x40]
         4261cd  mov ecx, esp
         4261cf  mov [esp + 0x3c], esp
         4261d3  push edx
         4261d4  call <??0CString@@QAE@ABV0@@Z>
         4261d9  lea eax, [esp + 0x34]
         4261dd  push eax
         4261de  call <CString MENormalizeName>
         4261e3  add esp, 4
         4261e6  lea edx, [esp + 0x34]
         4261ea  mov ebx, 0x1e
         4261ef  mov ecx, esp
         4261f1  mov [esp + 0x3c], esp
         4261f5  push edx
         4261f6  mov b.[esp + 0x3e8], bl
         4261fd  call <??0CString@@QAE@ABV0@@Z>
         426202  lea eax, [esp + 0x3c]
         426206  push eax
         426207  call <CString MEGetFolder>
         42620c  add esp, 8
         42620f  mov eax, [eax]
         426211  mov ecx, <CString MEMaterial::s_textureFolder>
         426216  push eax
         426217  mov b.[esp + 0x3e4], 0x1f
         42621f  call <??4CString@@QAEABV0@PBD@Z>
         426224  lea ecx, [esp + 0x38]
         426228  mov b.[esp + 0x3e0], bl
         42622f  call <??1CString@@QAE@XZ>
         426234  lea ecx, [esp + 0x38]
         426238  push ecx
         426239  call <CString GetModulePath>
         42623e  lea edx, [esp + 0x34]
         426242  push eax
         426243  push edx
         426244  mov b.[esp + 0x3ec], 0x20
         42624c  call <void MakeRelativePath>
         426251  add esp, 0xc
         426254  lea ecx, [esp + 0x38]
         426258  mov b.[esp + 0x3e0], bl
         42625f  call <??1CString@@QAE@XZ>
         426264  push 0x1c4
         426269  call <??2@YAPAXI@Z>
         42626e  mov esi, eax
         426270  add esp, 4
         426273  mov [esp + 0x24], esi
         426277  test esi, esi
         426279  mov b.[esp + 0x3e0], 0x21
         426281  je L4262c9
         426283  push 0
         426285  push ecx
         426286  lea eax, [esp + 0x38]
         42628a  mov ecx, esp
         42628c  mov [esp + 0x18], esp
         426290  push eax
         426291  call <??0CString@@QAE@ABV0@@Z>
         426296  lea ecx, [esp + 0x40]
         42629a  push ecx
         42629b  call <CString MEGetFileName>
         4262a0  mov edx, [esp + 0x40]
         4262a4  add esp, 8
         4262a7  or edx, 2
         4262aa  mov [esp + 0x38], edx
         4262ae  mov ecx, eax
         4262b0  mov b.[esp + 0x3e4], 0x22
         4262b8  call <void* CMenuControlHolder::Get>
         4262bd  push eax
         4262be  mov ecx, esi
         4262c0  call <MESkyBoxControl::MESkyBoxControl>
         4262c5  mov edi, eax
         4262c7  jmp L4262cb
L4262c9: 4262c9  xor edi, edi
L4262cb: 4262cb  mov edx, [<a51fc7c>]
         4262d1  mov [esp + 0x3e0], 0x23
         4262dc  mov ecx, [edx + 0x3c]
         4262df  lea esi, [edx + 0x3c]
         4262e2  cmp ecx, edi
         4262e4  je L4262fe
         4262e6  test ecx, ecx
         4262e8  je L4262f5
         4262ea  call <int MEReferencable::ReleaseCount>
         4262ef  mov [esi], 0
L4262f5: 4262f5  mov ecx, esi
         4262f7  mov [esi], edi
         4262f9  call <void CRefHolder::AddRefHolder>
L4262fe: 4262fe  mov esi, [esi]
         426300  mov ecx, [<MEWorld* g_world; // name guessed>]
         426306  push esi
         426307  call <void MEContainerControl::AddChild>
         42630c  mov al, b.[esp + 0x34]
         426310  mov [esp + 0x3e0], ebx
         426317  test al, 2
         426319  je L426324
         42631b  lea ecx, [esp + 0x38]
         42631f  call <??1CString@@QAE@XZ>
L426324: 426324  mov b.[ebp + 0x21], 1
         426328  lea ecx, [esp + 0x30]
         42632c  mov b.[esp + 0x3e0], 0x1b
         426334  call <??1CString@@QAE@XZ>
         426339  push 1
         42633b  lea ecx, [esp + 0x48]
         42633f  mov b.[esp + 0x3e4], 0x17
         426347  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         42634c  push 1
         42634e  lea ecx, [esp + 0x6c]
         426352  mov b.[esp + 0x3e4], 0x14
         42635a  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         42635f  xor edi, edi
L426361: 426361  mov ecx, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         426367  push edi
         426368  mov eax, [ecx]
         42636a  call [eax + 0x44]
         42636d  mov ecx, [<MEInputDevice* g_activeInput>]
         426373  push 1
         426375  mov edx, [ecx]
         426377  call [edx + 0xc]
         42637a  mov ecx, [<CGame* g_game>]
         426380  push edi
         426381  call <void CGame::SetPaused>
         426386  mov [ebp + 8], 0xfa
         42638d  lea ecx, [esp + 0x20]
         426391  mov b.[esp + 0x3e0], 0x11
         426399  call <??1CString@@QAE@XZ>
         42639e  lea ecx, [esp + 0x28c]
         4263a5  mov b.[esp + 0x3e0], 0x24
         4263ad  call <??1CString@@QAE@XZ>
         4263b2  lea ecx, [esp + 0x1e0]
         4263b9  mov b.[esp + 0x3e0], 2
         4263c1  call <??1CDialog@@UAE@XZ>
         4263c6  mov esi, [<MEKeyboard* g_keyboard>]
L4263cc: 4263cc  mov al, b.[esi + 0x17f]
         4263d2  test al, al
         4263d4  je L4265ab
         4263da  lea eax, [esp + 0x58]
         4263de  push edi
         4263df  lea ecx, [esp + 0x14]
         4263e3  push eax
         4263e4  push ecx
         4263e5  mov ecx, ebp
         4263e7  mov [esp + 0x64], 0
         4263ef  mov [esp + 0x68], 0
         4263f7  mov [esp + 0x1c], 0
         4263ff  mov [esp + 0x20], 0
         426407  mov [esp + 0x24], 0
         42640f  call <bool CLevelEditor::PickPoint>
         426414  test al, al
         426416  je L4265a5
         42641c  fld [esp + 0x10]
         426420  fstp [esp + 0x24]
         426424  fld [esp + 0x18]
         426428  fstp [esp + 0x28]
         42642c  push 0xc8
         426431  call <??2@YAPAXI@Z>
         426436  add esp, 4
         426439  mov [esp + 0x10], eax
         42643d  cmp eax, edi
         42643f  mov b.[esp + 0x3e0], 0x25
         426447  je L426454
         426449  mov ecx, eax
         42644b  call <CFloatingControl::CFloatingControl>
         426450  mov esi, eax
         426452  jmp L426456
L426454: 426454  xor esi, esi
L426456: 426456  fld [esp + 0x24]
         42645a  fstp [esp + 0x10]
         42645e  fld [esp + 0x28]
         426462  lea edx, [esp + 0x10]
         426466  lea ecx, [esi + 0x64]
         426469  fstp [esp + 0x18]
         42646d  push edx
         42646e  mov b.[esp + 0x3e4], 2
         426476  mov [esp + 0x18], 0
         42647e  call <void METransform::SetPosition>
         426483  push 'Media\\Locations\\Goodstuff\\Items\\arjen.fct'
         426488  lea ecx, [esp + 0x120]
         42648f  call <MEIFFReader::MEIFFReader>
         426494  mov al, b.[esp + 0x11c]
         42649b  mov b.[esp + 0x3e0], 0x26
         4264a3  test al, al
         4264a5  je L42656b
         4264ab  push 0x3dcccccd
         4264b0  push edi
         4264b1  lea ecx, [esp + 0x124]
         4264b8  call <void MEIFFReader::SetProgress>
         4264bd  lea eax, [esp + 0x11c]
         4264c4  lea ecx, [esp + 0x7c]
         4264c8  push eax
         4264c9  call <MEIFFReadChunk::MEIFFReadChunk>
         4264ce  mov ecx, [esp + 0x80]
         4264d5  mov eax, [<MEIffID g_editorIdFLCL>]
         4264da  cmp ecx, eax
         4264dc  je L42654c
         4264de  lea edx, [esp + 0x78]
         4264e2  mov ecx, <MEIffID g_editorIdFLCL>
         4264e7  push edx
         4264e8  call <CString MEIffID::GetText>
         4264ed  mov ebx, eax
         4264ef  lea eax, [esp + 0x38]
         4264f3  lea ecx, [esp + 0x80]
         4264fa  push eax
         4264fb  mov b.[esp + 0x3e4], 0x27
         426503  call <CString MEIffID::GetText>
         426508  mov ecx, [ebx]
         42650a  mov edx, [eax]
         42650c  push ecx
         42650d  push edx
         42650e  push 'Media\\Locations\\Goodstuff\\Items\\arjen.fct'
         426513  push 'ERROR: %s, unexpected chunk %s, expected %s.\n'
         426518  mov b.[esp + 0x3f0], 0x28
         426520  call <void MEDebugPrint>
         426525  add esp, 0x10
         426528  lea ecx, [esp + 0x38]
         42652c  mov b.[esp + 0x3e0], 0x27
         426534  call <??1CString@@QAE@XZ>
         426539  lea ecx, [esp + 0x78]
         42653d  mov b.[esp + 0x3e0], 0x26
         426545  call <??1CString@@QAE@XZ>
         42654a  jmp L42656b
L42654c: 42654c  lea eax, [esp + 0x7c]
         426550  push esi
         426551  lea ecx, [esp + 0x120]
         426558  push eax
         426559  push ecx
         42655a  call <void ReadFloatingControl>
         42655f  add esp, 0xc
         426562  lea ecx, [esp + 0x7c]
         426566  call <void MEIFFReadChunk::Close>
L42656b: 42656b  lea ecx, [esp + 0x11c]
         426572  mov b.[esp + 0x3e0], 2
         42657a  call <MEIFFReader::~MEIFFReader>
         42657f  mov eax, [esi + 0xb8]
         426585  push esi
         426586  mov b.[eax + 0x111], 1
         42658d  mov eax, [esi + 0xb8]
         426593  mov b.[eax + 0x112], 1
         42659a  mov ecx, [<MEWorld* g_world; // name guessed>]
         4265a0  call <void MEContainerControl::AddChild>
L4265a5: 4265a5  mov esi, [<MEKeyboard* g_keyboard>]
L4265ab: 4265ab  mov al, b.[esi + 0x184]
         4265b1  test al, al
         4265b3  je L426627
         4265b5  mov al, b.[esi + 0x140]
         4265bb  mov ecx, [<a51fc7c>]
         4265c1  neg al
         4265c3  mov esi, [ecx + 4]
         4265c6  sbb eax, eax
         4265c8  and al, 0xfe
         4265ca  inc eax
         4265cb  add esi, eax
         4265cd  mov [ecx + 4], esi
         4265d0  mov ecx, [<a51fc7c>]
         4265d6  mov eax, [ecx + 4]
         4265d9  cmp eax, 1
         4265dc  jge L4265e3
         4265de  mov eax, 1
L4265e3: 4265e3  mov [ecx + 4], eax
         4265e6  mov b.[ebp + 0x21], 1
L4265ea: 4265ea  or ebx, 0xffffffff
L4265ed: 4265ed  mov ecx, [<MEInputDevice* g_activeInput>]
         4265f3  push edi
         4265f4  call <unsigned char GetButtonState>
         4265f9  test al, al
         4265fb  je L426d8a
         426601  lea ecx, [esp + 0x34]
         426605  push ecx
         426606  mov ecx, ebp
         426608  call <bool CLevelEditor::FindWater>
         42660d  test al, al
         42660f  je L426d42
         426615  mov [ebp + 0x1c], ebx
         426618  mov edx, [esp + 0x34]
         42661c  mov [ebp + 0x14], edx
         42661f  mov [ebp + 0x18], ebx
         426622  jmp L427169
L426627: 426627  mov al, b.[esi + 0x182]
         42662d  test al, al
         42662f  je L426985
         426635  lea edx, [esp + 0x4c]
         426639  push edi
         42663a  lea eax, [esp + 0x28]
         42663e  push edx
         42663f  push eax
         426640  mov ecx, ebp
         426642  mov [esp + 0x50], 0
         42664a  mov [esp + 0x54], 0
         426652  mov [esp + 0x58], 0
         42665a  mov [esp + 0x5c], 0
         426662  mov [esp + 0x30], 0
         42666a  mov [esp + 0x34], 0
         426672  mov [esp + 0x38], 0
         42667a  call <bool CLevelEditor::PickPoint>
         42667f  test al, al
         426681  je L4265ea
         426687  fld [esp + 0x24]
         42668b  mov eax, [<MEKeyboard* g_keyboard>]
         426690  fstp [esp + 0x10]
         426694  fld [esp + 0x2c]
         426698  mov ecx, [esp + 0x10]
         42669c  fstp [esp + 0x14]
         4266a0  mov edx, [esp + 0x14]
         4266a4  mov [esp + 0x44], ecx
         4266a8  mov [esp + 0x48], edx
         4266ac  mov cl, b.[eax + 0x140]
         4266b2  test cl, cl
         4266b4  je L42693d
         4266ba  mov ecx, [<a51fc7c>]
         4266c0  mov edx, [ecx + 0xc]
         4266c3  cmp edx, edi
         4266c5  jne L4266cb
         4266c7  xor eax, eax
         4266c9  jmp L4266d8
L4266cb: 4266cb  mov eax, [ecx + 0x10]
         4266ce  sub eax, edx
         4266d0  sar eax, 4
         4266d3  cmp eax, 6
         4266d6  jge L4266fb
L4266d8: 4266d8  mov esi, 6
         4266dd  sub esi, eax
L4266df: 4266df  mov eax, [ecx + 0x10]
         4266e2  add ecx, 8
         4266e5  lea edx, [esp + 0x44]
         4266e9  push edx
         4266ea  push 1
         4266ec  push eax
         4266ed  call <?insert@?$vector@UCStartPoint@@V?$allocator@UCStartPoint@@@std@@@std@@>
         4266f2  mov ecx, [<a51fc7c>]
         4266f8  dec esi
         4266f9  jne L4266df
L4266fb: 4266fb  mov eax, [esp + 0x44]
         4266ff  fld [esp + 0x48]
         426703  mov [esp + 0x38], eax
         426707  mov edx, eax
         426709  mov eax, [ecx + 0xc]
         42670c  mov ecx, edx
         42670e  fstp [esp + 0x14]
         426712  mov [esp + 0x10], edx
         426716  mov [eax], ecx
         426718  mov edx, [esp + 0x14]
         42671c  mov [eax + 4], edx
         42671f  mov eax, [esp + 0x44]
         426723  fld [esp + 0x50]
         426727  fchs
         426729  fld [esp + 0x4c]
         42672d  fmul [{10}]
         426733  mov ecx, [<a51fc7c>]
         426739  fstp [esp + 0x38]
         42673d  fmul [{10}]
         426743  fstp [esp + 0x10]
         426747  fld [esp + 0x38]
         42674b  fld [esp + 0x48]
         42674f  fxch st(1)
         426751  fadd st(1)
         426753  fxch st(1)
         426755  fstp st(0)
         426757  mov [esp + 0x38], eax
         42675b  mov eax, [ecx + 0xc]
         42675e  fld [esp + 0x38]
         426762  fadd [esp + 0x10]
         426766  fstp [esp + 0x10]
         42676a  mov edx, [esp + 0x10]
         42676e  fstp [esp + 0x14]
         426772  mov [eax + 0x10], edx
         426775  mov ecx, [esp + 0x14]
         426779  mov [eax + 0x14], ecx
         42677c  mov eax, [<a51fc7c>]
         426781  fld [esp + 0x50]
         426785  fmul [{-18}]
         42678b  fld [esp + 0x4c]
         42678f  fmul [{-18}]
         426795  mov eax, [eax + 0xc]
         426798  fstp [esp + 0x10]
         42679c  fadd [esp + 0x48]
         4267a0  fld [esp + 0x10]
         4267a4  fadd [esp + 0x44]
         4267a8  fstp [esp + 0x38]
         4267ac  mov edx, [esp + 0x38]
         4267b0  fstp [esp + 0x14]
         4267b4  mov ecx, edx
         4267b6  mov [esp + 0x10], edx
         4267ba  mov [eax + 0x20], ecx
         4267bd  mov edx, [esp + 0x14]
         4267c1  mov [eax + 0x24], edx
         4267c4  fld [esp + 0x50]
         4267c8  fchs
         4267ca  fld [esp + 0x4c]
         4267ce  fmul [{10}]
         4267d4  fstp [esp + 0x38]
         4267d8  fmul [{10}]
         4267de  fstp [esp + 0x24]
         4267e2  fld [esp + 0x38]
         4267e6  fld [esp + 0x50]
         4267ea  fmul [{-18}]
         4267f0  fld [esp + 0x4c]
         4267f4  fmul [{-18}]
         4267fa  fstp [esp + 0x10]
         4267fe  fadd [esp + 0x48]
         426802  fld [esp + 0x10]
         426806  fadd [esp + 0x44]
         42680a  fstp [esp + 0x38]
         42680e  fxch st(1)
         426810  fadd st(1)
         426812  fxch st(1)
         426814  fstp st(0)
         426816  fld [esp + 0x38]
         42681a  fadd [esp + 0x24]
         42681e  mov eax, [<a51fc7c>]
         426823  mov eax, [eax + 0xc]
         426826  fstp [esp + 0x10]
         42682a  mov ecx, [esp + 0x10]
         42682e  fstp [esp + 0x14]
         426832  mov [eax + 0x30], ecx
         426835  mov edx, [esp + 0x14]
         426839  mov [eax + 0x34], edx
         42683c  mov ecx, [<a51fc7c>]
         426842  fld [esp + 0x50]
         426846  fmul [{-18}]
         42684c  fld [esp + 0x4c]
         426850  fmul [{-18}]
         426856  fstp [esp + 0x38]
         42685a  fadd st(0), st(0)
         42685c  fld [esp + 0x38]
         426860  fadd st(0), st(0)
         426862  fstp [esp + 0x38]
         426866  fadd [esp + 0x48]
         42686a  fld [esp + 0x38]
         42686e  fadd [esp + 0x44]
         426872  fstp [esp + 0x38]
         426876  mov eax, [esp + 0x38]
         42687a  fstp [esp + 0x14]
         42687e  mov [esp + 0x10], eax
         426882  mov eax, [ecx + 0xc]
         426885  mov edx, [esp + 0x10]
         426889  mov [eax + 0x40], edx
         42688c  mov ecx, [esp + 0x14]
         426890  mov [eax + 0x44], ecx
         426893  mov edx, [<a51fc7c>]
         426899  fld [esp + 0x50]
         42689d  fchs
         42689f  fld [esp + 0x4c]
         4268a3  fmul [{10}]
         4268a9  mov eax, [edx + 0xc]
         4268ac  fstp [esp + 0x38]
         4268b0  fmul [{10}]
         4268b6  fstp [esp + 0x10]
         4268ba  fld [esp + 0x38]
         4268be  fld [esp + 0x50]
         4268c2  fmul [{-18}]
         4268c8  fld [esp + 0x4c]
         4268cc  fmul [{-18}]
         4268d2  fstp [esp + 0x38]
         4268d6  fadd st(0), st(0)
         4268d8  fld [esp + 0x38]
         4268dc  fadd st(0), st(0)
         4268de  fstp [esp + 0x38]
         4268e2  fadd [esp + 0x48]
         4268e6  fld [esp + 0x38]
         4268ea  fadd [esp + 0x44]
         4268ee  fstp [esp + 0x38]
         4268f2  fxch st(1)
         4268f4  fadd st(1)
         4268f6  fxch st(1)
         4268f8  fstp st(0)
         4268fa  fld [esp + 0x38]
         4268fe  fadd [esp + 0x10]
         426902  fstp [esp + 0x10]
         426906  mov ecx, [esp + 0x10]
         42690a  fstp [esp + 0x14]
         42690e  mov [eax + 0x50], ecx
         426911  mov edx, [esp + 0x14]
         426915  mov [eax + 0x54], edx
         426918  xor eax, eax
L42691a: 42691a  mov ecx, [<a51fc7c>]
         426920  mov edx, [esp + 0x4c]
         426924  add eax, 0x10
         426927  mov ecx, [ecx + 0xc]
         42692a  cmp eax, 0x60
         42692d  mov [eax + ecx - 8], edx
         426931  mov edx, [esp + 0x50]
         426935  mov [eax + ecx - 4], edx
         426939  jl L42691a
         42693b  jmp L426955
L42693d: 42693d  mov eax, [<a51fc7c>]
         426942  lea edx, [esp + 0x44]
         426946  push edx
         426947  push 1
         426949  lea ecx, [eax + 8]
         42694c  mov eax, [eax + 0x10]
         42694f  push eax
         426950  call <?insert@?$vector@UCStartPoint@@V?$allocator@UCStartPoint@@@std@@@std@@>
L426955: 426955  mov eax, [<a51fc7c>]
         42695a  mov ecx, [eax + 0xc]
         42695d  test ecx, ecx
         42695f  jne L426965
         426961  xor eax, eax
         426963  jmp L42696d
L426965: 426965  mov eax, [eax + 0x10]
         426968  sub eax, ecx
         42696a  sar eax, 4
L42696d: 42696d  dec eax
         42696e  mov [ebp + 0x1c], eax
         426971  or eax, 0xffffffff
         426974  mov [ebp + 0x14], eax
         426977  mov [ebp + 0x18], eax
         42697a  mov b.[ebp + 0x21], 1
         42697e  xor edi, edi
         426980  jmp L4265ea
L426985: 426985  mov al, b.[esi + 0x176]
         42698b  test al, al
         42698d  je L426ac3
         426993  mov al, b.[esi + 0x140]
         426999  test al, al
         42699b  jne L426aa4
         4269a1  lea eax, [esp + 0x38]
         4269a5  push edi
         4269a6  lea ecx, [esp + 0x5c]
         4269aa  push eax
         4269ab  push ecx
         4269ac  mov ecx, ebp
         4269ae  mov [esp + 0x30], 0
         4269b6  mov [esp + 0x34], 0
         4269be  mov [esp + 0x44], 0
         4269c6  mov [esp + 0x48], 0
         4269ce  mov [esp + 0x64], 0
         4269d6  mov [esp + 0x68], 0
         4269de  mov [esp + 0x6c], 0
         4269e6  call <bool CLevelEditor::PickPoint>
         4269eb  test al, al
         4269ed  je L4265ea
         4269f3  fld [esp + 0x58]
         4269f7  fstp [esp + 0x10]
         4269fb  fld [esp + 0x60]
         4269ff  mov edx, [esp + 0x10]
         426a03  push 0x24
         426a05  fstp [esp + 0x18]
         426a09  mov eax, [esp + 0x18]
         426a0d  mov [esp + 0x28], edx
         426a11  mov [esp + 0x2c], eax
         426a15  call <??2@YAPAXI@Z>
         426a1a  add esp, 4
         426a1d  mov [esp + 0x10], eax
         426a21  cmp eax, edi
         426a23  mov b.[esp + 0x3e0], 0x29
         426a2b  je L426a45
         426a2d  lea ecx, [esp + 0x38]
         426a31  push 0x41200000
         426a36  lea edx, [esp + 0x28]
         426a3a  push ecx
         426a3b  push edx
         426a3c  mov ecx, eax
         426a3e  call <CWaterArea::CWaterArea>
         426a43  jmp L426a47
L426a45: 426a45  xor eax, eax
L426a47: 426a47  mov [esp + 0x20], eax
         426a4b  mov eax, [<a51fc7c>]
         426a50  lea edx, [esp + 0x20]
         426a54  mov b.[esp + 0x3e0], 2
         426a5c  lea ecx, [eax + 0x18]
         426a5f  push edx
         426a60  push 1
         426a62  mov eax, [ecx + 8]
         426a65  push eax
         426a66  call <std::vector<char const *,std::allocator<char const *> >::insert>
         426a6b  or ebx, 0xffffffff
         426a6e  mov [ebp + 0x1c], ebx
         426a71  mov ecx, [<a51fc7c>]
         426a77  mov eax, [ecx + 0x1c]
         426a7a  cmp eax, edi
         426a7c  jne L426a82
         426a7e  xor ecx, ecx
         426a80  jmp L426a8a
L426a82: 426a82  mov ecx, [ecx + 0x20]
         426a85  sub ecx, eax
         426a87  sar ecx, 2
L426a8a: 426a8a  dec ecx
         426a8b  push edi
         426a8c  mov [ebp + 0x14], ecx
         426a8f  mov [ebp + 0x18], ebx
         426a92  mov ecx, [esp + 0x24]
         426a96  call <void CWaterArea::CreateBuoys>
         426a9b  mov b.[ebp + 0x21], 1
         426a9f  jmp L4265ed
L426aa4: 426aa4  mov ecx, [<a51fc7c>]
         426aaa  mov eax, [ecx + 0x20]
         426aad  mov ecx, [ecx + 0x1c]
         426ab0  push eax
         426ab1  add eax, -4
         426ab4  push eax
         426ab5  push ecx
         426ab6  call <?_Rotate@std@@YAXPAPAVCWaterArea@@00PAH0@Z>
         426abb  add esp, 0xc
         426abe  jmp L4265ea
L426ac3: 426ac3  push 0x56
         426ac5  mov ecx, esi
         426ac7  call <bool IsKeyDown>
         426acc  test al, al
         426ace  je L426b7b
         426ad4  mov eax, [ebp + 0x14]
         426ad7  or ebx, 0xffffffff
         426ada  cmp eax, ebx
         426adc  je L4265ed
         426ae2  push eax
         426ae3  mov eax, [<a51fc7c>]
         426ae8  lea ecx, [eax + 0x18]
         426aeb  call <??A?$vector@VCString@@V?$allocator@VCString@@@std@@@std@@QAEAAVCString>
         426af0  mov ecx, [eax]
         426af2  call <float CWaterArea::GetWidth>
         426af7  mov ecx, [<MEKeyboard* g_keyboard>]
         426afd  push 0x11
         426aff  fstp [esp + 0x34]
         426b03  call <bool IsKeyDown>
         426b08  test al, al
         426b0a  mov [esp + 0x20], 0x3f000000
         426b12  jne L426b1c
         426b14  mov [esp + 0x20], 0x3f800000
L426b1c: 426b1c  mov ecx, [<MEKeyboard* g_keyboard>]
         426b22  push 0x10
         426b24  call <bool IsKeyDown>
         426b29  neg al
         426b2b  sbb eax, eax
         426b2d  push 0x3f800000
         426b32  and al, 0xfe
         426b34  inc eax
         426b35  mov [esp + 0x3c], eax
         426b39  fild [esp + 0x3c]
         426b3d  fmul [esp + 0x24]
         426b41  fadd [esp + 0x34]
         426b45  fstp [esp + 0x34]
         426b49  mov ecx, [esp + 0x34]
         426b4d  push ecx
         426b4e  call <inline float EditorMax>
         426b53  fstp [esp + 4]
         426b57  mov eax, [<a51fc7c>]
         426b5c  mov edx, [ebp + 0x14]
         426b5f  add esp, 4
         426b62  lea ecx, [eax + 0x18]
         426b65  push edx
         426b66  call <??A?$vector@VCString@@V?$allocator@VCString@@@std@@@std@@QAEAAVCString>
         426b6b  mov ecx, [eax]
         426b6d  call <void CWaterArea::SetWidth>
         426b72  mov b.[ebp + 0x21], 1
         426b76  jmp L4265ed
L426b7b: 426b7b  mov ecx, [<MEKeyboard* g_keyboard>]
         426b81  push 0x47
         426b83  call <bool IsKeyDown>
         426b88  test al, al
         426b8a  jne L426be5
         426b8c  mov ecx, [<MEKeyboard* g_keyboard>]
         426b92  push 0x42
         426b94  call <bool IsKeyDown>
         426b99  test al, al
         426b9b  jne L426be5
         426b9d  mov ecx, [<MEKeyboard* g_keyboard>]
         426ba3  push 0x59
         426ba5  call <bool IsKeyDown>
         426baa  test al, al
         426bac  jne L426be5
         426bae  mov ecx, [<MEKeyboard* g_keyboard>]
         426bb4  push 0x48
         426bb6  call <bool IsKeyDown>
         426bbb  test al, al
         426bbd  jne L426be5
         426bbf  mov ecx, [<MEKeyboard* g_keyboard>]
         426bc5  push 0x4e
         426bc7  call <bool IsKeyDown>
         426bcc  test al, al
         426bce  jne L426be5
         426bd0  mov ecx, [<MEKeyboard* g_keyboard>]
         426bd6  push 0x55
         426bd8  call <bool IsKeyDown>
         426bdd  test al, al
         426bdf  je L4265ea
L426be5: 426be5  lea ecx, [esp + 0x7c]
         426be9  call <METransform::METransform>
         426bee  lea ecx, [esp + 0x7c]
         426bf2  push edi
         426bf3  push ecx
         426bf4  mov ecx, ebp
         426bf6  call <bool CLevelEditor::PickTransform>
         426bfb  test al, al
         426bfd  je L4265ea
         426c03  mov ecx, [<MEKeyboard* g_keyboard>]
         426c09  push 0x47
         426c0b  xor esi, esi
         426c0d  call <bool IsKeyDown>
         426c12  test al, al
         426c14  jne L426c8c
         426c16  mov ecx, [<MEKeyboard* g_keyboard>]
         426c1c  push 0x42
         426c1e  call <bool IsKeyDown>
         426c23  test al, al
         426c25  je L426c2e
         426c27  mov esi, 1
         426c2c  jmp L426c8c
L426c2e: 426c2e  mov ecx, [<MEKeyboard* g_keyboard>]
         426c34  push 0x59
         426c36  call <bool IsKeyDown>
         426c3b  test al, al
         426c3d  je L426c46
         426c3f  mov esi, 2
         426c44  jmp L426c8c
L426c46: 426c46  mov ecx, [<MEKeyboard* g_keyboard>]
         426c4c  push 0x48
         426c4e  call <bool IsKeyDown>
         426c53  test al, al
         426c55  je L426c5e
         426c57  mov esi, 3
         426c5c  jmp L426c8c
L426c5e: 426c5e  mov ecx, [<MEKeyboard* g_keyboard>]
         426c64  push 0x4e
         426c66  call <bool IsKeyDown>
         426c6b  test al, al
         426c6d  je L426c76
         426c6f  mov esi, 4
         426c74  jmp L426c8c
L426c76: 426c76  mov ecx, [<MEKeyboard* g_keyboard>]
         426c7c  push 0x55
         426c7e  call <bool IsKeyDown>
         426c83  test al, al
         426c85  je L426c8c
         426c87  mov esi, 5
L426c8c: 426c8c  push 0xc8
         426c91  call <??2@YAPAXI@Z>
         426c96  add esp, 4
         426c99  mov [esp + 0x10], eax
         426c9d  cmp eax, edi
         426c9f  mov b.[esp + 0x3e0], 0x2a
         426ca7  je L426cb8
         426ca9  lea edx, [esp + 0x7c]
         426cad  push esi
         426cae  push edx
         426caf  mov ecx, eax
         426cb1  call <CPickUpControl::CPickUpControl>
         426cb6  jmp L426cba
L426cb8: 426cb8  xor eax, eax
L426cba: 426cba  push eax
         426cbb  lea ecx, [esp + 0x24]
         426cbf  mov b.[esp + 0x3e4], 2
         426cc7  call <??0?$MERefPtr@VMEControl@@@@QAE@PAVMEControl@@@Z>
         426ccc  mov ecx, [<a51fc7c>]
         426cd2  lea eax, [esp + 0x20]
         426cd6  push eax
         426cd7  add ecx, 0x2c
         426cda  mov b.[esp + 0x3e4], 0x2b
         426ce2  call <?push_back@?$vector@V?$MERefPtr@VMEControl@@@@V?$allocator@V?$MERefPtr>
         426ce7  lea ecx, [esp + 0x20]
         426ceb  mov b.[esp + 0x3e0], 2
         426cf3  call <MERefPtr<MEReferencable>::Clear>
         426cf8  or ebx, 0xffffffff
         426cfb  mov [ebp + 0x1c], ebx
         426cfe  mov [ebp + 0x14], ebx
         426d01  mov edx, [<a51fc7c>]
         426d07  lea ecx, [edx + 0x2c]
         426d0a  call <?size@?$vector@VCString@@V?$allocator@VCString@@@std@@@std@@QBEIXZ>
         426d0f  dec eax
         426d10  mov [ebp + 0x18], eax
         426d13  mov eax, [<a51fc7c>]
         426d18  lea ecx, [eax + 0x2c]
         426d1b  call <std::vector<CString,std::allocator<CString> >::back>
         426d20  mov ecx, eax
         426d22  call <void* CMenuControlHolder::Get>
         426d27  push eax
         426d28  mov ecx, <MEWorld* g_world; // name guessed>
         426d2d  call <void* CMenuControlHolder::Get>
         426d32  mov ecx, eax
         426d34  call <void MEContainerControl::AddChild>
         426d39  mov b.[ebp + 0x21], 1
         426d3d  jmp L4265ed
L426d42: 426d42  lea eax, [esp + 0x34]
         426d46  mov ecx, ebp
         426d48  push eax
         426d49  call <bool CLevelEditor::FindPickup>
         426d4e  test al, al
         426d50  je L426d64
         426d52  mov [ebp + 0x1c], ebx
         426d55  mov [ebp + 0x14], ebx
         426d58  mov ecx, [esp + 0x34]
         426d5c  mov [ebp + 0x18], ecx
         426d5f  jmp L427169
L426d64: 426d64  lea edx, [esp + 0x34]
         426d68  mov ecx, ebp
         426d6a  push edx
         426d6b  call <bool CLevelEditor::FindPoint>
         426d70  test al, al
         426d72  je L427169
         426d78  mov eax, [esp + 0x34]
         426d7c  mov [ebp + 0x1c], eax
         426d7f  mov [ebp + 0x14], ebx
         426d82  mov [ebp + 0x18], ebx
         426d85  jmp L427169
L426d8a: 426d8a  mov ecx, [<MEInputDevice* g_activeInput>]
         426d90  push 1
         426d92  call <unsigned char GetButtonState>
         426d97  test al, al
         426d99  je L426ec0
         426d9f  cmp [ebp + 0x1c], ebx
         426da2  je L426df9
         426da4  lea ecx, [esp + 0x68]
         426da8  call <CStartPoint>
         426dad  lea ecx, [esp + 0x70]
         426db1  push edi
         426db2  lea edx, [esp + 0x6c]
         426db6  push ecx
         426db7  push edx
         426db8  mov ecx, ebp
         426dba  call <bool CLevelEditor::PickPointXZ>
         426dbf  test al, al
         426dc1  je L426df0
         426dc3  mov eax, [ebp + 0x1c]
         426dc6  mov ecx, [<a51fc7c>]
         426dcc  push eax
         426dcd  add ecx, 8
         426dd0  call <??A?$vector@V?$vector@UCTextBoxLine@@V?$allocator@UCTextBoxLine@@@std@>
         426dd5  mov edx, [esp + 0x68]
         426dd9  mov [eax], edx
         426ddb  mov ecx, [esp + 0x6c]
         426ddf  mov [eax + 4], ecx
         426de2  mov edx, [esp + 0x70]
         426de6  mov [eax + 8], edx
         426de9  mov ecx, [esp + 0x74]
         426ded  mov [eax + 0xc], ecx
L426df0: 426df0  mov b.[ebp + 0x21], 1
         426df4  jmp L427169
L426df9: 426df9  cmp [ebp + 0x18], ebx
         426dfc  je L426e46
         426dfe  lea ecx, [esp + 0x7c]
         426e02  call <METransform::METransform>
         426e07  lea edx, [esp + 0x7c]
         426e0b  push edi
         426e0c  push edx
         426e0d  mov ecx, ebp
         426e0f  call <bool CLevelEditor::PickTransform>
         426e14  test al, al
         426e16  je L426e3d
         426e18  mov ecx, [ebp + 0x18]
         426e1b  mov edx, [<a51fc7c>]
         426e21  lea eax, [esp + 0x7c]
         426e25  push eax
         426e26  push ecx
         426e27  lea ecx, [edx + 0x2c]
         426e2a  call <??A?$vector@VCString@@V?$allocator@VCString@@@std@@@std@@QAEAAVCString>
         426e2f  mov ecx, eax
         426e31  call <void* CMenuControlHolder::Get>
         426e36  mov ecx, eax
         426e38  call <void SetMatrix>
L426e3d: 426e3d  mov b.[ebp + 0x21], 1
         426e41  jmp L427169
L426e46: 426e46  cmp [ebp + 0x14], ebx
         426e49  je L427169
         426e4f  lea ecx, [esp + 0x10]
         426e53  call <MESize2>
         426e58  lea ecx, [esp + 0x24]
         426e5c  call <MESize2>
         426e61  lea eax, [esp + 0x24]
         426e65  push edi
         426e66  lea ecx, [esp + 0x14]
         426e6a  push eax
         426e6b  push ecx
         426e6c  mov ecx, ebp
         426e6e  call <bool CLevelEditor::PickPointXZ>
         426e73  test al, al
         426e75  je L427169
         426e7b  mov eax, [ebp + 0x14]
         426e7e  mov ecx, [<a51fc7c>]
         426e84  lea edx, [esp + 0x10]
         426e88  add ecx, 0x18
         426e8b  push edx
         426e8c  push eax
         426e8d  call <??A?$vector@VCString@@V?$allocator@VCString@@@std@@@std@@QAEAAVCString>
         426e92  mov ecx, [eax]
         426e94  call <void CWaterArea::SetPosition>
         426e99  mov eax, [ebp + 0x14]
         426e9c  mov ecx, [<a51fc7c>]
         426ea2  lea edx, [esp + 0x24]
         426ea6  add ecx, 0x18
         426ea9  push edx
         426eaa  push eax
         426eab  call <??A?$vector@VCString@@V?$allocator@VCString@@@std@@@std@@QAEAAVCString>
         426eb0  mov ecx, [eax]
         426eb2  call <void CWaterArea::SetSize>
         426eb7  mov b.[ebp + 0x21], 1
         426ebb  jmp L427169
L426ec0: 426ec0  mov ecx, [<MEKeyboard* g_keyboard>]
         426ec6  push 0x2e
         426ec8  call <bool IsKeyDown>
         426ecd  test al, al
         426ecf  je L427169
         426ed5  cmp [ebp + 0x1c], ebx
         426ed8  je L426f3f
         426eda  mov edx, [<a51fc7c>]
         426ee0  lea ecx, [edx + 8]
         426ee3  call <CEntryArrayEntry* CEntryArray::GetFirstEntry>
         426ee8  mov esi, eax
         426eea  mov eax, [<a51fc7c>]
         426eef  lea ecx, [eax + 8]
         426ef2  call <CEntryArrayEntry* CEntryArray::GetLastEntry>
         426ef7  cmp esi, eax
         426ef9  je L426f37
L426efb: 426efb  mov eax, [ebp + 0x1c]
         426efe  mov ecx, eax
         426f00  dec eax
         426f01  test ecx, ecx
         426f03  mov [ebp + 0x1c], eax
         426f06  je L426f25
         426f08  mov edx, [<a51fc7c>]
         426f0e  add esi, 0x10
         426f11  lea ecx, [edx + 8]
         426f14  call <CEntryArrayEntry* CEntryArray::GetLastEntry>
         426f19  cmp esi, eax
         426f1b  jne L426efb
         426f1d  mov [ebp + 0x1c], ebx
         426f20  jmp L427169
L426f25: 426f25  mov eax, [<a51fc7c>]
         426f2a  push esi
         426f2b  lea ecx, [eax + 8]
         426f2e  call <CEntryArrayEntry* CEntryArray::Erase>
         426f33  mov b.[ebp + 0x21], 1
L426f37: 426f37  mov [ebp + 0x1c], ebx
         426f3a  jmp L427169
L426f3f: 426f3f  cmp [ebp + 0x14], ebx
         426f42  je L426fb7
         426f44  mov ecx, [<a51fc7c>]
         426f4a  add ecx, 0x18
         426f4d  call <CEntryArrayEntry* CEntryArray::GetFirstEntry>
         426f52  mov edx, [<a51fc7c>]
         426f58  mov esi, eax
         426f5a  lea ecx, [edx + 0x18]
         426f5d  call <CEntryArrayEntry* CEntryArray::GetLastEntry>
         426f62  cmp esi, eax
         426f64  je L426faf
L426f66: 426f66  mov eax, [ebp + 0x14]
         426f69  mov ecx, eax
         426f6b  dec eax
         426f6c  test ecx, ecx
         426f6e  mov [ebp + 0x14], eax
         426f71  je L426f90
         426f73  mov edx, [<a51fc7c>]
         426f79  add esi, 4
         426f7c  lea ecx, [edx + 0x18]
         426f7f  call <CEntryArrayEntry* CEntryArray::GetLastEntry>
         426f84  cmp esi, eax
         426f86  jne L426f66
         426f88  mov [ebp + 0x14], ebx
         426f8b  jmp L427169
L426f90: 426f90  mov ecx, [esi]
         426f92  cmp ecx, edi
         426f94  je L426f9d
         426f96  push 1
         426f98  call <CWaterArea::`scalar deleting destructor'>
L426f9d: 426f9d  mov eax, [<a51fc7c>]
         426fa2  push esi
         426fa3  lea ecx, [eax + 0x18]
         426fa6  call <?erase@?$vector@PAVMELight@@V?$allocator@PAVMELight@@@std@@@std@@QAEPA>
         426fab  mov b.[ebp + 0x21], 1
L426faf: 426faf  mov [ebp + 0x14], ebx
         426fb2  jmp L427169
L426fb7: 426fb7  cmp [ebp + 0x18], ebx
         426fba  je L427169
         426fc0  mov ecx, [<a51fc7c>]
         426fc6  add ecx, 0x2c
         426fc9  call <CEntryArrayEntry* CEntryArray::GetFirstEntry>
         426fce  mov edx, [<a51fc7c>]
         426fd4  mov esi, eax
         426fd6  lea ecx, [edx + 0x2c]
         426fd9  call <CEntryArrayEntry* CEntryArray::GetLastEntry>
         426fde  cmp esi, eax
         426fe0  je L42702c
L426fe2: 426fe2  mov eax, [ebp + 0x18]
         426fe5  mov ecx, eax
         426fe7  dec eax
         426fe8  test ecx, ecx
         426fea  mov [ebp + 0x18], eax
         426fed  je L42700c
         426fef  mov edx, [<a51fc7c>]
         426ff5  add esi, 4
         426ff8  lea ecx, [edx + 0x2c]
         426ffb  call <CEntryArrayEntry* CEntryArray::GetLastEntry>
         427000  cmp esi, eax
         427002  jne L426fe2
         427004  mov [ebp + 0x18], ebx
         427007  jmp L427169
L42700c: 42700c  mov ecx, esi
         42700e  call <void* CMenuControlHolder::Get>
         427013  mov edx, [eax]
         427015  mov ecx, eax
         427017  call [edx + 4]
         42701a  mov eax, [<a51fc7c>]
         42701f  push esi
         427020  lea ecx, [eax + 0x2c]
         427023  call <?erase@?$vector@V?$MERefPtr@VMEControl@@@@V?$allocator@V?$MERefPtr@VME>
         427028  mov b.[ebp + 0x21], 1
L42702c: 42702c  mov [ebp + 0x18], ebx
         42702f  jmp L427169
L427034: 427034  cmp eax, edi
         427036  jne L427166
         42703c  cmp [ebp + 0x54], edi
         42703f  je L427166
         427045  push 0x51
         427047  mov ecx, esi
         427049  call <bool IsKeyDown>
         42704e  test al, al
         427050  je L42707c
         427052  push 0xc
         427054  call <??2@YAPAXI@Z>
         427059  add esp, 4
         42705c  mov [esp + 0x10], eax
         427060  cmp eax, edi
         427062  mov b.[esp + 0x3e0], 0x2c
         42706a  je L427153
         427070  mov ecx, eax
         427072  call <CTurboPickUp::CTurboPickUp>
         427077  jmp L427155
L42707c: 42707c  mov ecx, [<MEKeyboard* g_keyboard>]
         427082  push 0x41
         427084  call <bool IsKeyDown>
         427089  test al, al
         42708b  je L4270b7
         42708d  push 0xc
         42708f  call <??2@YAPAXI@Z>
         427094  add esp, 4
         427097  mov [esp + 0x10], eax
         42709b  cmp eax, edi
         42709d  mov b.[esp + 0x3e0], 0x2d
         4270a5  je L427153
         4270ab  mov ecx, eax
         4270ad  call <CJumpPickUp::CJumpPickUp>
         4270b2  jmp L427155
L4270b7: 4270b7  mov ecx, [<MEKeyboard* g_keyboard>]
         4270bd  push 0x57
         4270bf  call <bool IsKeyDown>
         4270c4  test al, al
         4270c6  je L4270eb
         4270c8  push 0xc
         4270ca  call <??2@YAPAXI@Z>
         4270cf  add esp, 4
         4270d2  mov [esp + 0x10], eax
         4270d6  cmp eax, edi
         4270d8  mov b.[esp + 0x3e0], 0x2e
         4270e0  je L427153
         4270e2  mov ecx, eax
         4270e4  call <CMissilePickUp::CMissilePickUp>
         4270e9  jmp L427155
L4270eb: 4270eb  mov ecx, [<MEKeyboard* g_keyboard>]
         4270f1  push 0x53
         4270f3  call <bool IsKeyDown>
         4270f8  test al, al
         4270fa  je L42711f
         4270fc  push 0xc
         4270fe  call <??2@YAPAXI@Z>
         427103  add esp, 4
         427106  mov [esp + 0x10], eax
         42710a  cmp eax, edi
         42710c  mov b.[esp + 0x3e0], 0x2f
         427114  je L427153
         427116  mov ecx, eax
         427118  call <CTorpedoPickUp::CTorpedoPickUp>
         42711d  jmp L427155
L42711f: 42711f  mov ecx, [<MEKeyboard* g_keyboard>]
         427125  push 0x58
         427127  call <bool IsKeyDown>
         42712c  test al, al
         42712e  je L427166
         427130  push 0xc
         427132  call <??2@YAPAXI@Z>
         427137  add esp, 4
         42713a  mov [esp + 0x10], eax
         42713e  cmp eax, edi
         427140  mov b.[esp + 0x3e0], 0x30
         427148  je L427153
         42714a  mov ecx, eax
         42714c  call <CMinePickUp::CMinePickUp>
         427151  jmp L427155
L427153: 427153  xor eax, eax
L427155: 427155  mov b.[esp + 0x3e0], 2
         42715d  mov ecx, [ebp + 0x54]
         427160  push eax
         427161  call <void CBoatControl::SetPickUp>
L427166: 427166  or ebx, 0xffffffff
L427169: 427169  mov ecx, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         42716f  mov edx, [ecx]
         427171  call [edx + 0x38]
         427174  test al, al
         427176  jne L427195
         427178  lea ecx, [esp + 0xf8]
         42717f  mov [esp + 0x3e0], ebx
         427186  call <CEditorPick::~CEditorPick>
         42718b  mov eax, 0x17
         427190  jmp L4273a8
L427195: 427195  mov ecx, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         42719b  mov esi, [ecx]
         42719d  call <MEFog* ME3DAPI::GetFog>
         4271a2  mov ecx, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         4271a8  add eax, 4
         4271ab  push eax
         4271ac  call [esi + 0x20]
         4271af  mov ecx, <MEWorld* g_world; // name guessed>
         4271b4  call <void* CMenuControlHolder::Get>
         4271b9  mov edx, [eax]
         4271bb  mov ecx, eax
         4271bd  call [edx + 8]
         4271c0  mov eax, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         4271c5  push 0x42b40000
         4271ca  mov esi, [eax]
         4271cc  call <float DegToRad>
         4271d1  mov ecx, [<static const float g_editorFarPlane>]
         4271d7  fstp [esp]
         4271da  push ecx
         4271db  mov ecx, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         4271e1  push 0x3dcccccd
         4271e6  call [esi + 0xc]
         4271e9  mov eax, [<a51fc7c>]
         4271ee  cmp eax, edi
         4271f0  jne L42722e
         4271f2  push 0x38d1b717
         4271f7  push 0x3f800000
         4271fc  push edi
         4271fd  push 0xff
         427202  push 0xdf
         427207  push 0x9f
         42720c  push 0x90
         427211  lea ecx, [esp + 0x2c]
         427215  call <MEColor>
         42721a  mov edx, [eax]
         42721c  lea ecx, [esp + 0x88]
         427223  push edx
         427224  push edi
         427225  call <MEFog>
         42722a  mov esi, eax
         42722c  jmp L427231
L42722e: 42722e  lea esi, [eax + 0x50]
L427231: 427231  mov ecx, <MEWorld* g_world; // name guessed>
         427236  call <void* CMenuControlHolder::Get>
         42723b  mov edx, [eax]
         42723d  sub esp, 0x14
         427240  mov ecx, 5
         427245  mov edi, esp
         427247  rep movsd es:[edi], [esi]
         427249  mov ecx, eax
         42724b  call [edx + 0x48]
         42724e  mov ecx, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         427254  push 0
         427256  mov eax, [ecx]
         427258  call [eax + 8]
         42725b  mov eax, [ebp + 4]
         42725e  test eax, eax
         427260  jne L42727f
         427262  mov eax, [ebp + 0x4c]
         427265  test eax, eax
         427267  je L42727f
         427269  mov ecx, [<MEKeyboard* g_keyboard>]
         42726f  push 0x5a
         427271  call <bool IsKeyDown>
         427276  test al, al
         427278  jne L42727f
         42727a  mov esi, [ebp + 0x4c]
         42727d  jmp L427282
L42727f: 42727f  mov esi, [ebp + 0x48]
L427282: 427282  mov ecx, esi
         427284  call <void MECameraControl::SetView>
         427289  call <MEAudioManager* GetAudioManager>
         42728e  mov ecx, esi
         427290  mov edi, eax
         427292  call <METransform* GetMatrixPtr>
         427297  mov edx, [edi]
         427299  push eax
         42729a  mov ecx, edi
         42729c  call [edx + 8]
         42729f  mov ecx, eax
         4272a1  call <void MEListener::UpdateFromTransform>
         4272a6  mov ecx, esi
         4272a8  call <MEControl* GetTarget>
         4272ad  test eax, eax
         4272af  mov ecx, esi
         4272b1  je L4272ba
         4272b3  call <MEControl* GetTarget>
         4272b8  mov ecx, eax
L4272ba: 4272ba  call <MEVector3* GetVelocityPtr>
         4272bf  mov esi, eax
         4272c1  call <MEAudioManager* GetAudioManager>
         4272c6  mov edx, [eax]
         4272c8  push esi
         4272c9  mov ecx, eax
         4272cb  call [edx + 8]
         4272ce  mov ecx, eax
         4272d0  call <void MEListener::SetVelocity>
         4272d5  call <MEAudioManager* GetAudioManager>
         4272da  mov edx, [eax]
         4272dc  mov ecx, eax
         4272de  call [edx + 0x18]
         4272e1  mov ecx, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         4272e7  call <METransform* ME3DAPI::GetCameraTransform>
         4272ec  mov ecx, 0xc
         4272f1  mov esi, eax
         4272f3  lea edi, [esp + 0x1b0]
         4272fa  push 0x3f800000
         4272ff  rep movsd es:[edi], [esi]
         427301  lea ecx, [esp + 0x1b4]
         427308  call <void METransform::MoveForward>
         42730d  push 0
         42730f  push 0
         427311  push 0
         427313  lea ecx, [esp + 0x50]
         427317  call <CThreeDwords::CThreeDwords>
         42731c  push eax
         42731d  lea ecx, [esp + 0x1b4]
         427324  call <void METransform::SetAngles>
         427329  mov ecx, [ebp + 0x50]
         42732c  lea eax, [esp + 0x1b0]
         427333  push eax
         427334  call <void SetMatrix>
         427339  mov al, b.[ebp + 0x44]
         42733c  test al, al
         42733e  je L427355
         427340  mov eax, [<a51fc7c>]
         427345  test eax, eax
         427347  je L427355
         427349  mov ecx, [eax + 0x28]
         42734c  test ecx, ecx
         42734e  je L427355
         427350  call <void CPathNode::DrawGraph>
L427355: 427355  mov ecx, <MEWorld* g_world; // name guessed>
         42735a  call <void* CMenuControlHolder::Get>
         42735f  mov edx, [eax]
         427361  mov ecx, eax
         427363  call [edx + 0xc]
         427366  mov ecx, ebp
         427368  call <void CLevelEditor::Draw>
         42736d  mov ecx, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         427373  mov eax, [ecx]
         427375  call [eax + 0x3c]
         427378  mov ecx, ebp
         42737a  call <void CLevelEditor::DrawInfo>
         42737f  mov ecx, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         427385  mov edx, [ecx]
         427387  call [edx + 0x40]
         42738a  lea ecx, [esp + 0xf8]
         427391  mov [esp + 0x3e0], 0xffffffff
         42739c  call <CEditorPick::~CEditorPick>
         4273a1  mov eax, [esp + 0xac]
L4273a8: 4273a8  mov ecx, [esp + 0x3d8]
         4273af  pop edi
         4273b0  pop esi
         4273b1  pop ebp
         4273b2  mov fs:[0], ecx
         4273b9  pop ebx
         4273ba  add esp, 0x3d4
         4273c0  ret
