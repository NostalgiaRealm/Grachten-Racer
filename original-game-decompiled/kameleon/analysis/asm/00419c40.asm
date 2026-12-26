; void CMenuModule::ShowPage()
=== B 419c40 (A 0x41a6c0 ('void CMenuModule::ShowPage()', 'game/menumodule.cpp', 'FUNCTION'))
         419c40  push -1
         419c42  push <b4e573b>
         419c47  mov eax, fs:[0]
         419c4d  push eax
         419c4e  mov fs:[0], esp
         419c55  sub esp, 0x1c
         419c58  push ebx
         419c59  mov ebx, ecx
         419c5b  mov ecx, [ebx + 0x14]
         419c5e  push ebp
         419c5f  push esi
         419c60  lea esi, [ebx + 0x14]
         419c63  push edi
         419c64  xor edi, edi
         419c66  cmp ecx, edi
         419c68  mov [esp + 0x24], ebx
         419c6c  je L419c87
         419c6e  call <void CTextBoxControl::Close>
         419c73  cmp [esi], edi
         419c75  je L419c87
         419c77  mov ecx, esi
         419c79  call <MERefPtr<MEReferencable>::Clear>
         419c7e  mov ecx, esi
         419c80  mov [esi], edi
         419c82  call <void CRefHolder::AddRefHolder>
L419c87: 419c87  push 0x198
         419c8c  call <??2@YAPAXI@Z>
         419c91  add esp, 4
         419c94  mov [esp + 0x14], eax
         419c98  cmp eax, edi
         419c9a  mov [esp + 0x34], edi
         419c9e  je L419cc8
         419ca0  mov ecx, [<static const char* g_boxFont>]
         419ca6  mov edx, [<static const char* g_boxAlpha>]
         419cac  push <static MESize2 g_pageTitleSize>
         419cb1  push <static MESize2 g_pageTextSize>
         419cb6  push ecx
         419cb7  mov ecx, [<static const char* g_boxTexture>]
         419cbd  push edx
         419cbe  push ecx
         419cbf  mov ecx, eax
         419cc1  call <CTextBoxControl::CTextBoxControl>
         419cc6  mov edi, eax
L419cc8: 419cc8  mov eax, [esi]
         419cca  mov [esp + 0x34], 0xffffffff
         419cd2  cmp eax, edi
         419cd4  je L419ce6
         419cd6  mov ecx, esi
         419cd8  call <MERefPtr<MEReferencable>::Clear>
         419cdd  mov ecx, esi
         419cdf  mov [esi], edi
         419ce1  call <void CRefHolder::AddRefHolder>
L419ce6: 419ce6  mov eax, [esi]
         419ce8  mov edx, [<static MEColor g_titleColor>]
         419cee  push 1
         419cf0  push 2
         419cf2  mov [eax + 0x139], edx
         419cf8  mov ecx, [<static MEColor g_titleColor>]
         419cfe  mov [eax + 0x13d], ecx
         419d04  mov eax, [esi]
         419d06  mov b.[eax + 0x160], 1
         419d0d  mov edx, [<b521938>]
         419d13  mov [eax + 0x161], edx
         419d19  mov eax, [esi]
         419d1b  fld [{-0.003}]
         419d21  fstp [eax + 0x124]
         419d27  mov eax, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         419d2c  mov ecx, [esi]
         419d2e  mov edx, [eax + 0x28]
         419d31  mov ebp, [eax + 0x20]
         419d34  mov edi, [eax + 0x1c]
         419d37  sub edx, ebp
         419d39  mov [esp + 0x1c], edx
         419d3d  mov edx, [eax + 0x24]
         419d40  fild [esp + 0x1c]
         419d44  sub edx, edi
         419d46  mov eax, [<static const float g_border>]
         419d4b  mov [esp + 0x1c], edx
         419d4f  mov edx, eax
         419d51  fidiv [esp + 0x1c]
         419d55  mov [esp + 0x1c], eax
         419d59  fdivr [{0.009375}]
         419d5f  mov [ecx + 0xcc], edx
         419d65  fstp [esp + 0x20]
         419d69  mov eax, [esp + 0x20]
         419d6d  mov [ecx + 0xd0], eax
         419d73  mov edx, [<static const float g_columnWidth>]
         419d79  mov ecx, [esi]
         419d7b  push edx
         419d7c  call <void CTextBoxControl::AddColumn>
         419d81  mov ecx, [ebx + 4]
         419d84  call <C3DMenuControl::Page* C3DMenuControl::GetPage>
         419d89  mov ebp, [eax + 4]
         419d8c  mov al, b.[esp + 0x13]
         419d90  push 0
         419d92  lea ecx, [esp + 0x18]
         419d96  mov b.[esp + 0x18], al
         419d9a  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         419d9f  mov edi, ebp
         419da1  or ecx, 0xffffffff
         419da4  xor eax, eax
         419da6  repne scasb al, b.es:[edi]
         419da8  not ecx
         419daa  dec ecx
         419dab  push ecx
         419dac  push ebp
         419dad  lea ecx, [esp + 0x1c]
         419db1  call <?assign@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@Q>
         419db6  mov ecx, [esi]
         419db8  lea edx, [esp + 0x14]
         419dbc  push 1
         419dbe  push edx
         419dbf  mov [esp + 0x3c], 1
         419dc7  call <void CTextBoxControl::SetTitle>
         419dcc  push 1
         419dce  lea ecx, [esp + 0x18]
         419dd2  mov [esp + 0x38], 0xffffffff
         419dda  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         419ddf  xor ebp, ebp
L419de1: 419de1  mov ecx, [ebx + 4]
         419de4  call <C3DMenuControl::Page* C3DMenuControl::GetPage>
         419de9  mov ecx, [eax + 0xc]
         419dec  test ecx, ecx
         419dee  jne L419df4
         419df0  xor eax, eax
         419df2  jmp L419dfc
L419df4: 419df4  mov eax, [eax + 0x10]
         419df7  sub eax, ecx
         419df9  sar eax, 2
L419dfc: 419dfc  cmp ebp, eax
         419dfe  jge L419edd
         419e04  mov ecx, [ebx + 4]
         419e07  call <C3DMenuControl::Page* C3DMenuControl::GetPage>
         419e0c  test ebp, ebp
         419e0e  jl L419e2a
         419e10  mov ecx, [eax + 0xc]
         419e13  test ecx, ecx
         419e15  je L419e2a
         419e17  mov edx, [eax + 0x10]
         419e1a  sub edx, ecx
         419e1c  sar edx, 2
         419e1f  cmp ebp, edx
         419e21  jae L419e2a
         419e23  mov eax, ecx
         419e25  mov eax, [eax + ebp*4]
         419e28  jmp L419e2c
L419e2a: 419e2a  xor eax, eax
L419e2c: 419e2c  mov cl, b.[eax + 4]
         419e2f  test cl, cl
         419e31  mov ecx, [esi]
         419e33  je L419e43
         419e35  push 1
         419e37  push <static MEColor g_itemColor>
         419e3c  push <static MEColor g_itemColor>
         419e41  jmp L419e4f
L419e43: 419e43  push 0
         419e45  push <static MEColor g_disabledColor>
         419e4a  push <static MEColor g_disabledColor>
L419e4f: 419e4f  call <void CTextBoxControl::AddRow>
         419e54  mov ecx, [ebx + 4]
         419e57  call <C3DMenuControl::Page* C3DMenuControl::GetPage>
         419e5c  test ebp, ebp
         419e5e  jl L419e7a
         419e60  mov ecx, [eax + 0xc]
         419e63  test ecx, ecx
         419e65  je L419e7a
         419e67  mov edx, [eax + 0x10]
         419e6a  sub edx, ecx
         419e6c  sar edx, 2
         419e6f  cmp ebp, edx
         419e71  jae L419e7a
         419e73  mov eax, ecx
         419e75  mov eax, [eax + ebp*4]
         419e78  jmp L419e7c
L419e7a: 419e7a  xor eax, eax
L419e7c: 419e7c  mov ebx, [eax + 8]
         419e7f  mov al, b.[esp + 0x13]
         419e83  push 0
         419e85  lea ecx, [esp + 0x18]
         419e89  mov b.[esp + 0x18], al
         419e8d  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         419e92  mov edi, ebx
         419e94  or ecx, 0xffffffff
         419e97  xor eax, eax
         419e99  repne scasb al, b.es:[edi]
         419e9b  not ecx
         419e9d  dec ecx
         419e9e  push ecx
         419e9f  push ebx
         419ea0  lea ecx, [esp + 0x1c]
         419ea4  call <?assign@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@Q>
         419ea9  mov ecx, [esi]
         419eab  lea edx, [esp + 0x14]
         419eaf  push edx
         419eb0  push ebp
         419eb1  push 0
         419eb3  mov [esp + 0x40], 2
         419ebb  call <void CTextBoxControl::SetCell>
         419ec0  push 1
         419ec2  lea ecx, [esp + 0x18]
         419ec6  mov [esp + 0x38], 0xffffffff
         419ece  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         419ed3  mov ebx, [esp + 0x24]
         419ed7  inc ebp
         419ed8  jmp L419de1
L419edd: 419edd  mov eax, [esi]
         419edf  mov [esp + 0x24], 0x3ca3d70a
         419ee7  mov ecx, [esp + 0x24]
         419eeb  mov [esp + 0x28], 0x3ca3d70a
         419ef3  mov edx, [esp + 0x28]
         419ef7  mov [eax + 0xa8], ecx
         419efd  mov [eax + 0xac], edx
         419f03  mov b.[eax + 0xb0], 1
         419f0a  mov ecx, [esi]
         419f0c  call <void CTextBoxControl::Open>
         419f11  mov eax, [esi]
         419f13  mov ecx, [<MEWorld* g_world; // name guessed>]
         419f19  push eax
         419f1a  call <void MEContainerControl::AddChild>
         419f1f  mov ecx, [ebx + 4]
         419f22  call <C3DMenuControl::Page* C3DMenuControl::GetPage>
         419f27  mov ecx, [esp + 0x2c]
         419f2b  pop edi
         419f2c  pop esi
         419f2d  mov [ebx + 0xc], eax
         419f30  pop ebp
         419f31  pop ebx
         419f32  mov fs:[0], ecx
         419f39  add esp, 0x28
         419f3c  ret
