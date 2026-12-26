; void CDirectorCamera::Update()
=== B 43e660 (A 0x43f640 ('void CDirectorCamera::Update()', 'game/directorcamera.cpp', 'FUNCTION'))
         43e660  mov eax, [<CGame* g_game>]
         43e665  push esi
         43e666  push edi
         43e667  mov edi, ecx
         43e669  mov ecx, [eax + 0x10]
         43e66c  mov edx, [edi + 0xbc]
         43e672  mov eax, [edi + 0xc0]
         43e678  sub ecx, edx
         43e67a  cmp ecx, eax
         43e67c  ja L43e6ae
         43e67e  mov eax, [edi + 0xb8]
         43e684  cmp eax, 1
         43e687  jne L43e699
         43e689  mov edx, [edi + 0xb0]
         43e68f  mov cl, b.[edx + 0xad]
         43e695  test cl, cl
         43e697  je L43e6ae
L43e699: 43e699  cmp eax, 2
         43e69c  jne L43e6b5
         43e69e  mov eax, [edi + 0xb4]
         43e6a4  mov cl, b.[eax + 0xb9]
         43e6aa  test cl, cl
         43e6ac  jne L43e6b5
L43e6ae: 43e6ae  mov ecx, edi
         43e6b0  call <void CDirectorCamera::ChangeCamera>
L43e6b5: 43e6b5  mov eax, [edi + 0xb8]
         43e6bb  sub eax, 0
         43e6be  je L43e708
         43e6c0  dec eax
         43e6c1  je L43e6e7
         43e6c3  dec eax
         43e6c4  jne L43e726
         43e6c6  mov ecx, [edi + 0xb4]
         43e6cc  mov edx, [ecx]
         43e6ce  call [edx + 8]
         43e6d1  mov esi, [edi + 0xb4]
         43e6d7  mov ecx, 0xc
         43e6dc  add esi, 0x64
         43e6df  add edi, 0x64
         43e6e2  rep movsd es:[edi], [esi]
         43e6e4  pop edi
         43e6e5  pop esi
         43e6e6  ret
L43e6e7: 43e6e7  mov ecx, [edi + 0xb0]
         43e6ed  mov eax, [ecx]
         43e6ef  call [eax + 8]
         43e6f2  mov esi, [edi + 0xb0]
         43e6f8  mov ecx, 0xc
         43e6fd  add esi, 0x64
         43e700  add edi, 0x64
         43e703  rep movsd es:[edi], [esi]
         43e705  pop edi
         43e706  pop esi
         43e707  ret
L43e708: 43e708  mov ecx, [edi + 0xac]
         43e70e  mov edx, [ecx]
         43e710  call [edx + 8]
         43e713  mov esi, [edi + 0xac]
         43e719  mov ecx, 0xc
         43e71e  add esi, 0x64
         43e721  add edi, 0x64
         43e724  rep movsd es:[edi], [esi]
L43e726: 43e726  pop edi
         43e727  pop esi
         43e728  ret
