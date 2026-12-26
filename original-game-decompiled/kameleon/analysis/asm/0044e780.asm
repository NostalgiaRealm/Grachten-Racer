; void CShutterControl::Update()
=== B 44e780 (A 0x44f5d0 ('void CShutterControl::Update()', 'game/shuttercontrol.cpp', 'FUNCTION'))
         44e780  sub esp, 0x10
         44e783  mov eax, [<CGame* g_game>]
         44e788  fild [eax + 8]
         44e78b  fld [ecx + 0xa4]
         44e791  fmul [{1000}]
         44e797  fdivp st(1)
         44e799  fst [esp]
         44e79d  fcomp qword ptr [{0.005}]
         44e7a3  fnstsw ax
         44e7a5  test ah, 1
         44e7a8  je L44e7b2
         44e7aa  mov [esp], 0x3ba3d70a
L44e7b2: 44e7b2  fld [ecx + 0x70]
         44e7b5  lea edx, [ecx + 0x64]
         44e7b8  mov eax, [ecx + 0xa0]
         44e7be  fstp [esp + 4]
         44e7c2  fld [edx + 0x1c]
         44e7c5  fstp [esp + 8]
         44e7c9  fld [edx + 0x2c]
         44e7cc  fstp [esp + 0xc]
         44e7d0  fld [esp + 8]
         44e7d4  cmp eax, 3
         44e7d7  ja L44e884
         44e7dd  jmp [eax*4 + L44e898]
         44e7e4  fstp st(0)
         44e7e6  fld [{-1.1}]
         44e7ec  jmp L44e884
         44e7f1  fstp st(0)
         44e7f3  fld [{0}]
         44e7f9  jmp L44e884
         44e7fe  fld [ecx + 0xa4]
         44e804  fcomp [{0}]
         44e80a  fnstsw ax
         44e80c  test ah, 0x40
         44e80f  je L44e81d
         44e811  mov [ecx + 0xa0], 1
         44e81b  jmp L44e884
L44e81d: 44e81d  fstp st(0)
         44e81f  fld [esp + 8]
         44e823  fsub [esp]
         44e827  fcom [{-1.1}]
         44e82d  fnstsw ax
         44e82f  test ah, 1
         44e832  je L44e884
         44e834  fstp st(0)
         44e836  fld [{-1.1}]
         44e83c  mov [ecx + 0xa0], 1
         44e846  jmp L44e884
         44e848  fld [ecx + 0xa4]
         44e84e  fcomp [{0}]
         44e854  fnstsw ax
         44e856  test ah, 0x40
         44e859  jne L44e87a
         44e85b  fstp st(0)
         44e85d  fld [esp + 8]
         44e861  fadd [esp]
         44e865  fcom [{0}]
         44e86b  fnstsw ax
         44e86d  test ah, 0x41
         44e870  jne L44e884
         44e872  fstp st(0)
         44e874  fld [{0}]
L44e87a: 44e87a  mov [ecx + 0xa0], 3
L44e884: 44e884  fstp [esp + 8]
         44e888  lea ecx, [esp + 4]
         44e88c  push ecx
         44e88d  mov ecx, edx
         44e88f  call <void METransform::SetPosition>
         44e894  add esp, 0x10
         44e897  ret
         44e898  .byte 0xfe
         44e899  out 0x44, eax
         44e89b  add ah, ah
         44e89d  out 0x44, eax
         44e89f  add b.[eax - 0x18], cl
         44e8a2  inc esp
         44e8a3  add cl, dh
         44e8a5  out 0x44, eax
         44e8a7  .byte 0x00
