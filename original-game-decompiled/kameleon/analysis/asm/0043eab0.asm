; void CEditControl::OnKeyDown(UINT p_key, int p_repeat, int p_flags)
=== B 43eab0 (A 0x43fa80 ('void CEditControl::OnKeyDown(UINT p_key, int p_repeat, int p_flags)', 'game/editcontrol.cpp', 'FUNCTION'))
         43eab0  mov eax, fs:[0]
         43eab6  push -1
         43eab8  push <b4e763b>
         43eabd  push eax
         43eabe  mov fs:[0], esp
         43eac5  mov al, b.[ecx + 0x114]
         43eacb  sub esp, 0x114
         43ead1  test al, al
         43ead3  push esi
         43ead4  push edi
         43ead5  jne L43ebaa
         43eadb  mov al, b.[ecx + 0x115]
         43eae1  test al, al
         43eae3  jne L43ebaa
         43eae9  mov edi, [esp + 0x12c]
         43eaf0  cmp edi, 8
         43eaf3  jne L43eb45
         43eaf5  mov eax, [ecx + 0x10c]
         43eafb  lea esi, [ecx + 0x10c]
         43eb01  mov ecx, [eax - 8]
         43eb04  test ecx, ecx
         43eb06  je L43ebaa
         43eb0c  mov eax, ecx
         43eb0e  mov ecx, esi
         43eb10  dec eax
         43eb11  push eax
         43eb12  lea eax, [esp + 0xc]
         43eb16  push eax
         43eb17  call <?Left@CString@@QBE?AV1@H@Z>
         43eb1c  push eax
         43eb1d  mov ecx, esi
         43eb1f  mov [esp + 0x128], 0
         43eb2a  call <??4CString@@QAEABV0@ABV0@@Z>
         43eb2f  lea ecx, [esp + 8]
         43eb33  mov [esp + 0x124], 0xffffffff
         43eb3e  call <??1CString@@QAE@XZ>
         43eb43  jmp L43ebaa
L43eb45: 43eb45  cmp edi, 0xd
         43eb48  jne L43eb53
         43eb4a  mov b.[ecx + 0x114], 1
         43eb51  jmp L43ebaa
L43eb53: 43eb53  cmp edi, 0x1b
         43eb56  jne L43eb61
         43eb58  mov b.[ecx + 0x115], 1
         43eb5f  jmp L43ebaa
L43eb61: 43eb61  mov edx, [ecx + 0x10c]
         43eb67  lea esi, [ecx + 0x10c]
         43eb6d  mov eax, [edx - 8]
         43eb70  mov edx, [ecx + 0x110]
         43eb76  cmp eax, edx
         43eb78  jge L43ebaa
         43eb7a  lea ecx, [esp + 0x1c]
         43eb7e  push ecx
         43eb7f  call [<GetKeyboardState>]
         43eb85  lea edx, [esp + 0xc]
         43eb89  push 0
         43eb8b  lea eax, [esp + 0x20]
         43eb8f  push edx
         43eb90  push eax
         43eb91  push 0
         43eb93  push edi
         43eb94  call [<ToAscii>]
         43eb9a  test eax, eax
         43eb9c  jle L43ebaa
         43eb9e  mov ecx, [esp + 0xc]
         43eba2  push ecx
         43eba3  mov ecx, esi
         43eba5  call <??YCString@@QAEABV0@D@Z>
L43ebaa: 43ebaa  mov ecx, [esp + 0x11c]
         43ebb1  pop edi
         43ebb2  pop esi
         43ebb3  mov fs:[0], ecx
         43ebba  add esp, 0x120
         43ebc0  ret 0xc
