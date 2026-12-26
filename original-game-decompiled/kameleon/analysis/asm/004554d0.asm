; void CWaterControl::SetArea(const MEVector2& p_min, const MEVector2& p_max)
=== B 4554d0 (A 0x4561d0 ('void CWaterControl::SetArea(const MEVector2& p_min, const MEVector2& p_max)', 'game/watercontrol.cpp', 'FUNCTION'))
         4554d0  sub esp, 0x30
         4554d3  push ebx
         4554d4  push esi
         4554d5  push edi
         4554d6  mov ebx, ecx
         4554d8  push 'water.bmp'
         4554dd  call <b454ab0>
         4554e2  mov edi, [esp + 0x44]
         4554e6  mov esi, [esp + 0x40]
         4554ea  fld [edi]
         4554ec  fsub [esi]
         4554ee  fld [edi + 4]
         4554f1  fsub [esi + 4]
         4554f4  fstp [esp + 0x44]
         4554f8  fcom [esp + 0x44]
         4554fc  fnstsw ax
         4554fe  test ah, 1
         455501  jne L455509
         455503  fstp st(0)
         455505  fld [esp + 0x44]
L455509: 455509  fild [ebx + 0xa0]
         45550f  lea ecx, [esp + 0xc]
         455513  fmul [ebx + 0xb4]
         455519  fdiv st(1)
         45551b  fdivr [{1}]
         455521  fstp [ebx + 0x160]
         455527  fstp st(0)
         455529  call <METransform::METransform>
         45552e  mov eax, [ebx + 0xa0]
         455534  mov ecx, [esi]
         455536  dec eax
         455537  mov edx, [esi + 4]
         45553a  mov [esp + 0x44], eax
         45553e  mov [esp + 0x18], ecx
         455542  fild [esp + 0x44]
         455546  fld [edi]
         455548  fsub [esi]
         45554a  mov ecx, 0xc
         45554f  mov [esp + 0x38], edx
         455553  fdiv st(1)
         455555  fstp [esp + 0xc]
         455559  fld [ebx + 0xb0]
         45555f  fmul [{0.007874016}]
         455565  fstp [esp + 0x20]
         455569  fld [edi + 4]
         45556c  fsub [esi + 4]
         45556f  lea edi, [ebx + 0x64]
         455572  lea esi, [esp + 0xc]
         455576  fdiv st(1)
         455578  fstp [esp + 0x34]
         45557c  rep movsd es:[edi], [esi]
         45557e  fstp st(0)
         455580  lea ecx, [esp + 0xc]
         455584  call <bool METransform::Invert>
         455589  lea edi, [ebx + 0xf4]
         45558f  mov ecx, 0xc
         455594  lea esi, [esp + 0xc]
         455598  rep movsd es:[edi], [esi]
         45559a  pop edi
         45559b  pop esi
         45559c  pop ebx
         45559d  add esp, 0x30
         4555a0  ret 8
