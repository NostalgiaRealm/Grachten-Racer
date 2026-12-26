; void CHeliCamera::Update()
=== B 4413e0 (A 0x4425b0 ('void CHeliCamera::Update()', 'game/helicamera.cpp', 'FUNCTION'))
         4413e0  sub esp, 0x114
         4413e6  push ebx
         4413e7  mov ebx, ecx
         4413e9  mov eax, [ebx + 0xa0]
         4413ef  test eax, eax
         4413f1  je L441b10
         4413f7  mov ecx, [<CGame* g_game>]
         4413fd  push ebp
         4413fe  push esi
         4413ff  lea edx, [esp + 0x58]
         441403  fild [ecx + 8]
         441406  push edi
         441407  push edx
         441408  lea ecx, [eax + 0x64]
         44140b  fmul [{0.001}]
         441411  fstp [esp + 0x14]
         441415  call <MEVector3 METransform::GetTranslation>
         44141a  lea ebp, [ebx + 0x64]
         44141d  lea eax, [esp + 0x30]
         441421  push eax
         441422  mov ecx, ebp
         441424  call <MEVector3 METransform::GetTranslation>
         441429  fld [{2}]
         44142f  fcomp [esp + 0x10]
         441433  fnstsw ax
         441435  test ah, 1
         441438  je L441446
         44143a  mov ecx, [<static const float g_longestFrame>]
         441440  mov [esp + 0x10], ecx
         441444  jmp L44144e
L441446: 441446  mov edx, [esp + 0x10]
         44144a  mov [esp + 0x10], edx
L44144e: 44144e  fld [esp + 0x10]
         441452  fcomp [{0}]
         441458  fnstsw ax
         44145a  test ah, 0x41
         44145d  jne L441784
         441463  lea esi, [ebx + 0xac]
L441469: 441469  fld [esp + 0x10]
         44146d  fcomp [{0.1}]
         441473  fnstsw ax
         441475  test ah, 0x41
         441478  jne L441485
         44147a  mov eax, [<static const float g_step>]
         44147f  mov [esp + 0x20], eax
         441483  jmp L44148d
L441485: 441485  mov ecx, [esp + 0x10]
         441489  mov [esp + 0x20], ecx
L44148d: 44148d  fld [esp + 0x64]
         441491  fsub [esp + 0x38]
         441495  push ecx
         441496  fstp [esp]
         441499  fld [esp + 0x64]
         44149d  fsub [esp + 0x38]
         4414a1  push ecx
         4414a2  fstp [esp]
         4414a5  fld [esp + 0x64]
         4414a9  fsub [esp + 0x38]
         4414ad  push ecx
         4414ae  lea ecx, [esp + 0x5c]
         4414b2  fstp [esp]
         4414b5  call <CThreeDwords::CThreeDwords>
         4414ba  lea ecx, [esp + 0x50]
         4414be  mov [esp + 0x54], 0
         4414c6  call <float LengthSquared>
         4414cb  fsqrt
         4414cd  lea ecx, [esp + 0x50]
         4414d1  fstp [esp + 0x3c]
         4414d5  call <float LengthSquared>
         4414da  fstp [esp + 0x4c]
         4414de  mov edx, [esp + 0x4c]
         4414e2  shr edx, 0x17
         4414e5  and edx, 0xff
         4414eb  sub edx, 0x7f
         4414ee  cmp edx, -0xf
         4414f1  jg L441525
         4414f3  mov [esp + 0x40], 0
         4414fb  mov eax, [esp + 0x40]
         4414ff  mov [esp + 0x44], 0
         441507  mov ecx, [esp + 0x44]
         44150b  mov [esp + 0x48], 0x3f800000
         441513  mov edx, [esp + 0x48]
         441517  mov [esp + 0x50], eax
         44151b  mov [esp + 0x54], ecx
         44151f  mov [esp + 0x58], edx
         441523  jmp L441547
L441525: 441525  lea ecx, [esp + 0x50]
         441529  call <float LengthSquared>
         44152e  fsqrt
         441530  push ecx
         441531  lea ecx, [esp + 0x54]
         441535  fld [{1}]
         44153b  fdiv st(1)
         44153d  fstp [esp]
         441540  fstp st(0)
         441542  call <void CCameraVector::Scale>
L441547: 441547  fld [esp + 0x30]
         44154b  mov eax, [<CObjectList g_objectList>]
         441550  lea edx, [esp + 0x74]
         441554  fstp [esp + 0x74]
         441558  fld [esp + 0x38]
         44155c  mov [esp + 0x24], 0
         441564  mov [esp + 0x28], 0
         44156c  mov [esp + 0x2c], 0
         441574  mov ecx, [eax + 0x10]
         441577  fstp [esp + 0x78]
         44157b  push edx
         44157c  call <CCanalBoundsNode* CCanalBounds::FindNode>
         441581  test eax, eax
         441583  jne L4415c3
         441585  fld [{54}]
         44158b  push ecx
         44158c  lea eax, [esp + 0xec]
         441593  fstp [esp]
         441596  push eax
         441597  lea ecx, [esp + 0x58]
         44159b  call <MEVector3 operator*>
         4415a0  mov ecx, [esp + 0xe8]
         4415a7  mov edx, [esp + 0xec]
         4415ae  mov eax, [esp + 0xf0]
         4415b5  mov [esp + 0x24], ecx
         4415b9  mov [esp + 0x28], edx
         4415bd  mov [esp + 0x2c], eax
         4415c1  jmp L44160f
L4415c3: 4415c3  fld [esp + 0x3c]
         4415c7  fsub [{15}]
         4415cd  push ecx
         4415ce  lea ecx, [esp + 0x8c]
         4415d5  fmul [{54}]
         4415db  fdiv [{15}]
         4415e1  fstp [esp]
         4415e4  push ecx
         4415e5  lea ecx, [esp + 0x58]
         4415e9  call <MEVector3 operator*>
         4415ee  mov edx, [esp + 0x88]
         4415f5  mov eax, [esp + 0x8c]
         4415fc  mov ecx, [esp + 0x90]
         441603  mov [esp + 0x24], edx
         441607  mov [esp + 0x28], eax
         44160b  mov [esp + 0x2c], ecx
L44160f: 44160f  fld [esp + 0x20]
         441613  fmul [esp + 0x20]
         441617  push ecx
         441618  lea edx, [esp + 0x98]
         44161f  lea ecx, [esp + 0x28]
         441623  fmul [{0.5}]
         441629  fstp [esp]
         44162c  push edx
         44162d  call <MEVector3 operator*>
         441632  fld [esp + 0x20]
         441636  fmul [esi + 8]
         441639  push ecx
         44163a  fstp [esp]
         44163d  fld [esp + 0x24]
         441641  fmul [esi + 4]
         441644  push ecx
         441645  fstp [esp]
         441648  fld [esp + 0x28]
         44164c  fmul [esi]
         44164e  push ecx
         44164f  lea ecx, [esp + 0x88]
         441656  fstp [esp]
         441659  call <CThreeDwords::CThreeDwords>
         44165e  fld [esp + 0x9c]
         441665  fadd [esp + 0x84]
         44166c  push ecx
         44166d  fstp [esp]
         441670  fld [esp + 0x9c]
         441677  fadd [esp + 0x84]
         44167e  push ecx
         44167f  fstp [esp]
         441682  fld [esp + 0x9c]
         441689  fadd [esp + 0x84]
         441690  push ecx
         441691  lea ecx, [esp + 0xb8]
         441698  fstp [esp]
         44169b  call <CThreeDwords::CThreeDwords>
         4416a0  fld [esp + 0xac]
         4416a7  fadd [esp + 0x30]
         4416ab  push ecx
         4416ac  fstp [esp + 0x34]
         4416b0  fld [esp + 0xb4]
         4416b7  fadd [esp + 0x38]
         4416bb  fstp [esp + 0x38]
         4416bf  fld [esp + 0xb8]
         4416c6  fadd [esp + 0x3c]
         4416ca  fstp [esp + 0x3c]
         4416ce  fld [esp + 0x30]
         4416d2  fmul [esp + 0x24]
         4416d6  fstp [esp]
         4416d9  fld [esp + 0x2c]
         4416dd  fmul [esp + 0x24]
         4416e1  push ecx
         4416e2  fstp [esp]
         4416e5  fld [esp + 0x2c]
         4416e9  fmul [esp + 0x28]
         4416ed  push ecx
         4416ee  lea ecx, [esp + 0x74]
         4416f2  fstp [esp]
         4416f5  call <CThreeDwords::CThreeDwords>
         4416fa  fld [esp + 0x68]
         4416fe  fadd [esi]
         441700  mov ecx, esi
         441702  fstp [esi]
         441704  fld [esp + 0x6c]
         441708  fadd [esi + 4]
         44170b  fstp [esi + 4]
         44170e  fld [esp + 0x70]
         441712  fadd [esi + 8]
         441715  fstp [esi + 8]
         441718  call <float LengthSquared>
         44171d  fsqrt
         44171f  mov eax, [ebx + 0xa0]
         441725  lea ecx, [eax + 0x94]
         44172b  fstp [esp + 0x4c]
         44172f  call <float LengthSquared>
         441734  fsqrt
         441736  fmul [{1.1}]
         44173c  fld [esp + 0x4c]
         441740  fcomp st(1)
         441742  fnstsw ax
         441744  test ah, 0x41
         441747  jne L441763
         441749  fdiv [esp + 0x4c]
         44174d  fld st(0)
         44174f  fmul [esi]
         441751  fstp [esi]
         441753  fld st(0)
         441755  fmul [esi + 4]
         441758  fstp [esi + 4]
         44175b  fmul [esi + 8]
         44175e  fstp [esi + 8]
         441761  jmp L441765
L441763: 441763  fstp st(0)
L441765: 441765  fld [esp + 0x10]
         441769  fsub [{0.1}]
         44176f  fst [esp + 0x10]
         441773  fcomp [{0}]
         441779  fnstsw ax
         44177b  test ah, 0x41
         44177e  je L441469
L441784: 441784  fld [esp + 0x5c]
         441788  fsub [esp + 0x30]
         44178c  lea ecx, [esp + 0x14]
         441790  fstp [esp + 0x14]
         441794  fld [esp + 0x60]
         441798  fsub [esp + 0x34]
         44179c  fstp [esp + 0x18]
         4417a0  fld [esp + 0x64]
         4417a4  fsub [esp + 0x38]
         4417a8  fstp [esp + 0x1c]
         4417ac  call <float LengthSquared>
         4417b1  fstp [esp + 0x3c]
         4417b5  mov eax, [esp + 0x3c]
         4417b9  shr eax, 0x17
         4417bc  and eax, 0xff
         4417c1  sub eax, 0x7f
         4417c4  cmp eax, -0xf
         4417c7  jg L4417fb
         4417c9  mov [esp + 0x40], 0
         4417d1  mov ecx, [esp + 0x40]
         4417d5  mov [esp + 0x44], 0
         4417dd  mov edx, [esp + 0x44]
         4417e1  mov [esp + 0x48], 0x3f800000
         4417e9  mov eax, [esp + 0x48]
         4417ed  mov [esp + 0x14], ecx
         4417f1  mov [esp + 0x18], edx
         4417f5  mov [esp + 0x1c], eax
         4417f9  jmp L44182c
L4417fb: 4417fb  lea ecx, [esp + 0x14]
         4417ff  call <float LengthSquared>
         441804  fsqrt
         441806  fdivr [{1}]
         44180c  fld [esp + 0x14]
         441810  fmul st(1)
         441812  fstp [esp + 0x14]
         441816  fld st(0)
         441818  fmul [esp + 0x18]
         44181c  fstp [esp + 0x18]
         441820  fld [esp + 0x1c]
         441824  fmul st(1)
         441826  fstp [esp + 0x1c]
         44182a  fstp st(0)
L44182c: 44182c  lea ecx, [esp + 0x68]
         441830  mov [esp + 0x68], 0
         441838  push ecx
         441839  lea ecx, [esp + 0x18]
         44183d  mov [esp + 0x70], 0xbf800000
         441845  mov [esp + 0x74], 0
         44184d  call <float Dot>
         441852  fld [<static float g_maxDownAngle>]
         441858  fcos
         44185a  fcompp
         44185c  fnstsw ax
         44185e  test ah, 1
         441861  je L441934
         441867  fld [esp + 0x1c]
         44186b  fmul [esp + 0x1c]
         44186f  fld [esp + 0x14]
         441873  fmul [esp + 0x14]
         441877  mov [esp + 0x18], 0
         44187f  faddp st(1)
         441881  fstp [esp + 0x3c]
         441885  mov edx, [esp + 0x3c]
         441889  shr edx, 0x17
         44188c  and edx, 0xff
         441892  sub edx, 0x7f
         441895  cmp edx, -0xf
         441898  jg L4418cc
         44189a  mov [esp + 0x40], 0
         4418a2  mov eax, [esp + 0x40]
         4418a6  mov [esp + 0x44], 0
         4418ae  mov ecx, [esp + 0x44]
         4418b2  mov [esp + 0x48], 0x3f800000
         4418ba  mov edx, [esp + 0x48]
         4418be  mov [esp + 0x14], eax
         4418c2  mov [esp + 0x18], ecx
         4418c6  mov [esp + 0x1c], edx
         4418ca  jmp L4418f3
L4418cc: 4418cc  lea ecx, [esp + 0x14]
         4418d0  call <float LengthSquared>
         4418d5  fsqrt
         4418d7  fdivr [{1}]
         4418dd  fld st(0)
         4418df  fmul [esp + 0x14]
         4418e3  fstp [esp + 0x14]
         4418e7  fld [esp + 0x1c]
         4418eb  fmul st(1)
         4418ed  fstp [esp + 0x1c]
         4418f1  fstp st(0)
L4418f3: 4418f3  fld [<static float g_maxDownAngle>]
         4418f9  fptan
         4418fb  lea ecx, [esp + 0x14]
         4418ff  fstp st(0)
         441901  fchs
         441903  fstp [esp + 0x18]
         441907  call <float LengthSquared>
         44190c  fsqrt
         44190e  fdivr [{1}]
         441914  fld st(0)
         441916  fmul [esp + 0x14]
         44191a  fstp [esp + 0x14]
         44191e  fld st(0)
         441920  fmul [esp + 0x18]
         441924  fstp [esp + 0x18]
         441928  fld [esp + 0x1c]
         44192c  fmul st(1)
         44192e  fstp [esp + 0x1c]
         441932  fstp st(0)
L441934: 441934  fld [{0}]
         44193a  fld [esp + 0x1c]
         44193e  fsub st(1)
         441940  mov [esp + 0x28], 0
         441948  push ecx
         441949  fstp [esp + 0x28]
         44194d  fsub [esp + 0x18]
         441951  fstp [esp + 0x30]
         441955  fld [esp + 0x2c]
         441959  fmul [esp + 0x18]
         44195d  fld [esp + 0x28]
         441961  fmul [esp + 0x1c]
         441965  fsubp st(1)
         441967  fstp [esp]
         44196a  fld [esp + 0x20]
         44196e  fmul [esp + 0x28]
         441972  fld [esp + 0x30]
         441976  fmul [esp + 0x18]
         44197a  push ecx
         44197b  fsubp st(1)
         44197d  fstp [esp]
         441980  fld [esp + 0x34]
         441984  fmul [esp + 0x20]
         441988  fld [esp + 0x30]
         44198c  fmul [esp + 0x24]
         441990  push ecx
         441991  lea ecx, [esp + 0xac]
         441998  fsubp st(1)
         44199a  fstp [esp]
         44199d  call <CThreeDwords::CThreeDwords>
         4419a2  lea ecx, [esp + 0xb8]
         4419a9  call <METransform::METransform>
         4419ae  mov eax, [esp + 0x24]
         4419b2  mov ecx, [esp + 0x28]
         4419b6  mov edx, [esp + 0x2c]
         4419ba  mov [esp + 0xb8], eax
         4419c1  mov eax, [esp + 0xa0]
         4419c8  mov [esp + 0xc8], ecx
         4419cf  mov ecx, [esp + 0xa4]
         4419d6  mov [esp + 0xbc], eax
         4419dd  mov eax, [esp + 0x14]
         4419e1  mov [esp + 0xd8], edx
         4419e8  mov edx, [esp + 0xa8]
         4419ef  mov [esp + 0xc0], eax
         4419f6  mov al, b.[ebx + 0xb8]
         4419fc  mov [esp + 0xcc], ecx
         441a03  mov ecx, [esp + 0x18]
         441a07  mov [esp + 0xdc], edx
         441a0e  mov edx, [esp + 0x1c]
         441a12  mov [esp + 0xd0], ecx
         441a19  test al, al
         441a1b  mov [esp + 0xe0], edx
         441a22  je L441a51
         441a24  lea eax, [esp + 0x30]
         441a28  lea ecx, [esp + 0xb8]
         441a2f  push eax
         441a30  call <void METransform::SetPosition>
         441a35  mov ecx, 0xc
         441a3a  lea esi, [esp + 0xb8]
         441a41  mov edi, ebp
         441a43  mov b.[ebx + 0xb8], 0
         441a4a  rep movsd es:[edi], [esi]
         441a4c  jmp L441ae7
L441a51: 441a51  mov ecx, [<CGame* g_game>]
         441a57  fild [ecx + 8]
         441a5a  fmul [{0.001}]
         441a60  fmul [{3}]
         441a66  fst [esp + 0x10]
         441a6a  fcomp [{0}]
         441a70  fnstsw ax
         441a72  test ah, 1
         441a75  je L441a81
         441a77  mov [esp + 0x10], 0
         441a7f  jmp L441a9a
L441a81: 441a81  fld [esp + 0x10]
         441a85  fcomp [{1}]
         441a8b  fnstsw ax
         441a8d  test ah, 0x41
         441a90  jne L441a9a
         441a92  mov [esp + 0x10], 0x3f800000
L441a9a: 441a9a  mov edx, [esp + 0x10]
         441a9e  lea eax, [esp + 0xb8]
         441aa5  push edx
         441aa6  lea ecx, [esp + 0xf8]
         441aad  push eax
         441aae  push ecx
         441aaf  mov ecx, ebp
         441ab1  call <METransform METransform::Interpolate>
         441ab6  mov ecx, 0xc
         441abb  mov esi, eax
         441abd  lea edi, [esp + 0xb8]
         441ac4  lea edx, [esp + 0x30]
         441ac8  rep movsd es:[edi], [esi]
         441aca  push edx
         441acb  lea ecx, [esp + 0xbc]
         441ad2  call <void METransform::SetPosition>
         441ad7  mov ecx, 0xc
         441adc  lea esi, [esp + 0xb8]
         441ae3  mov edi, ebp
         441ae5  rep movsd es:[edi], [esi]
L441ae7: 441ae7  mov eax, [<CObjectList g_objectList>]
         441aec  push 0
         441aee  push 0
         441af0  mov ecx, [eax + 0x18]
         441af3  lea eax, [esp + 0x38]
         441af7  push eax
         441af8  lea eax, [esp + 0x68]
         441afc  mov edx, [ecx]
         441afe  push eax
         441aff  call [edx + 0x2c]
         441b02  test al, al
         441b04  sete cl
         441b07  pop edi
         441b08  pop esi
         441b09  mov b.[ebx + 0xb9], cl
         441b0f  pop ebp
L441b10: 441b10  pop ebx
         441b11  add esp, 0x114
         441b17  ret
