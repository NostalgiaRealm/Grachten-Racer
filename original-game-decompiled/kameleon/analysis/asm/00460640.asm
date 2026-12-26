; void CAdvancedDlg::OnAudio()
=== B 460640 (A 0x460c60 ('void CAdvancedDlg::OnAudio()', 'game/advancedcommands.cpp', 'FUNCTION'))
         460640  push -1
         460642  push <b4e8448>
         460647  mov eax, fs:[0]
         46064d  push eax
         46064e  mov fs:[0], esp
         460655  sub esp, 0x4c
         460658  push esi
         460659  mov esi, ecx
         46065b  push 0
         46065d  call <?EnableWindow@CWnd@@QAEHH@Z>
         460662  mov eax, [esi + 0x1c]
         460665  push 3
         460667  push eax
         460668  push 'Media\\AudioTest.wav'
         46066d  push 2
         46066f  lea ecx, [esp + 0x14]
         460673  call <MEAudioDialog::MEAudioDialog>
         460678  mov ecx, [<a51ffd4>]
         46067e  mov edx, [<a51ffd8>]
         460684  mov eax, [<a51ffdc>]
         460689  mov [esp + 0x28], ecx
         46068d  mov ecx, [<a51ffe0>]
         460693  mov [esp + 0x58], 0
         46069b  mov [esp + 0x34], ecx
         46069f  lea ecx, [esp + 4]
         4606a3  mov [esp + 0x2c], edx
         4606a7  mov [esp + 0x30], eax
         4606ab  call <int MEAudioDialog::Run>
         4606b0  test eax, eax
         4606b2  je L4606db
         4606b4  mov edx, [esp + 0x28]
         4606b8  mov eax, [esp + 0x2c]
         4606bc  mov ecx, [esp + 0x30]
         4606c0  mov [<a51ffd4>], edx
         4606c6  mov edx, [esp + 0x34]
         4606ca  mov [<a51ffd8>], eax
         4606cf  mov [<a51ffdc>], ecx
         4606d5  mov [<a51ffe0>], edx
L4606db: 4606db  push 1
         4606dd  mov ecx, esi
         4606df  call <?EnableWindow@CWnd@@QAEHH@Z>
         4606e4  push 0x3fd
         4606e9  mov ecx, esi
         4606eb  call <?GetDlgItem@CWnd@@QBEPAV1@H@Z>
         4606f0  test eax, eax
         4606f2  je L460714
         4606f4  mov esi, [<a51ffd4>]
         4606fa  mov eax, [eax + 0x1c]
         4606fd  xor ecx, ecx
         4606ff  cmp esi, 1
         460702  sete cl
         460705  push 0
         460707  push ecx
         460708  push 0xf1
         46070d  push eax
         46070e  call [<SendMessageA>]
L460714: 460714  lea ecx, [esp + 4]
         460718  mov [esp + 0x58], 0xffffffff
         460720  call <MEAudioDialog::~MEAudioDialog>
         460725  mov ecx, [esp + 0x50]
         460729  pop esi
         46072a  mov fs:[0], ecx
         460731  add esp, 0x58
         460734  ret
