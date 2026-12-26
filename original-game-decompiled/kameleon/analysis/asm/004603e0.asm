; BOOL CAdvancedDlg::OnInitDialog()
=== B 4603e0 (A 0x460a40 ('BOOL CAdvancedDlg::OnInitDialog()', 'game/advanceddlg.cpp', 'FUNCTION'))
         4603e0  push esi
         4603e1  mov esi, ecx
         4603e3  call <?OnInitDialog@CDialog@@UAEHXZ>
         4603e8  push 0x27a1
         4603ed  mov ecx, <CStringTable g_stringTable; // name guessed>
         4603f2  call <const char* CStringTable::GetString>
         4603f7  push eax
         4603f8  mov ecx, esi
         4603fa  call <?SetWindowTextA@CWnd@@QAEXPBD@Z>
         4603ff  push 0x64
         460401  mov ecx, <CStringTable g_stringTable; // name guessed>
         460406  call <const char* CStringTable::GetString>
         46040b  push eax
         46040c  lea ecx, [esi + 0x98]
         460412  call <?SetWindowTextA@CWnd@@QAEXPBD@Z>
         460417  push 0xc8
         46041c  mov ecx, <CStringTable g_stringTable; // name guessed>
         460421  call <const char* CStringTable::GetString>
         460426  push eax
         460427  lea ecx, [esi + 0xd4]
         46042d  call <?SetWindowTextA@CWnd@@QAEXPBD@Z>
         460432  push 0x27b6
         460437  mov ecx, <CStringTable g_stringTable; // name guessed>
         46043c  call <const char* CStringTable::GetString>
         460441  push eax
         460442  lea ecx, [esi + 0x110]
         460448  call <?SetWindowTextA@CWnd@@QAEXPBD@Z>
         46044d  push 0x27b8
         460452  mov ecx, <CStringTable g_stringTable; // name guessed>
         460457  call <const char* CStringTable::GetString>
         46045c  push eax
         46045d  lea ecx, [esi + 0x5c]
         460460  call <?SetWindowTextA@CWnd@@QAEXPBD@Z>
         460465  push 0x3fd
         46046a  mov ecx, esi
         46046c  call <?GetDlgItem@CWnd@@QBEPAV1@H@Z>
         460471  test eax, eax
         460473  je L460495
         460475  mov esi, [<a51ffd4>]
         46047b  mov edx, [eax + 0x1c]
         46047e  xor ecx, ecx
         460480  cmp esi, 1
         460483  sete cl
         460486  push 0
         460488  push ecx
         460489  push 0xf1
         46048e  push edx
         46048f  call [<SendMessageA>]
L460495: 460495  mov eax, 1
         46049a  pop esi
         46049b  ret
