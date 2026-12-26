; void CNewProfileMenu::Open()
=== B 41bc00 (A 0x41c640 ('void CNewProfileMenu::Open()', 'game/newprofilemenu.cpp', 'FUNCTION'))
         41bc00  push -1
         41bc02  push <b4e587f>
         41bc07  mov eax, fs:[0]
         41bc0d  push eax
         41bc0e  mov fs:[0], esp
         41bc15  sub esp, 0x30
         41bc18  push ebx
         41bc19  push ebp
         41bc1a  push esi
         41bc1b  push edi
         41bc1c  mov ebx, ecx
         41bc1e  push 0xe4
         41bc23  call <??2@YAPAXI@Z>
         41bc28  add esp, 4
         41bc2b  mov [esp + 0x18], eax
         41bc2f  xor edi, edi
         41bc31  cmp eax, edi
         41bc33  mov [esp + 0x48], edi
         41bc37  je L41bc44
         41bc39  mov ecx, eax
         41bc3b  call <MEWorld::MEWorld>
         41bc40  mov esi, eax
         41bc42  jmp L41bc46
L41bc44: 41bc44  xor esi, esi
L41bc46: 41bc46  mov eax, [<MEWorld* g_world; // name guessed>]
         41bc4b  or ebp, 0xffffffff
         41bc4e  cmp eax, esi
         41bc50  mov [esp + 0x48], ebp
         41bc54  je L41bc6d
         41bc56  mov ecx, <MEWorld* g_world; // name guessed>
         41bc5b  call <MERefPtr<MEReferencable>::Clear>
         41bc60  cmp esi, edi
         41bc62  mov [<MEWorld* g_world; // name guessed>], esi
         41bc68  je L41bc6d
         41bc6a  inc [esi + 4]
L41bc6d: 41bc6d  push 0xa8
         41bc72  call <??2@YAPAXI@Z>
         41bc77  add esp, 4
         41bc7a  mov [esp + 0x18], eax
         41bc7e  cmp eax, edi
         41bc80  mov [esp + 0x48], 1
         41bc88  je L41bc9f
         41bc8a  mov ecx, [<MEColor g_colorWhite>]
         41bc90  push 'Background.bmp'
         41bc95  push ecx
         41bc96  mov ecx, eax
         41bc98  call <MEBackground::MEBackground>
         41bc9d  jmp L41bca1
L41bc9f: 41bc9f  xor eax, eax
L41bca1: 41bca1  mov ecx, [<MEWorld* g_world; // name guessed>]
         41bca7  push eax
         41bca8  mov [esp + 0x4c], ebp
         41bcac  call <void MEContainerControl::AddChild>
         41bcb1  push 0x198
         41bcb6  call <??2@YAPAXI@Z>
         41bcbb  add esp, 4
         41bcbe  mov [esp + 0x18], eax
         41bcc2  cmp eax, edi
         41bcc4  mov [esp + 0x48], 2
         41bccc  je L41bcf0
         41bcce  push <static MESize2 g_profileTitleSize>
         41bcd3  push <static MESize2 g_profileTextSize>
         41bcd8  push 'Media\\textures\\Font_Shadow.bmp'
         41bcdd  push 'textbox_alpha.bmp'
         41bce2  push 'textbox.bmp'
         41bce7  mov ecx, eax
         41bce9  call <CTextBoxControl::CTextBoxControl>
         41bcee  mov edi, eax
L41bcf0: 41bcf0  mov eax, [ebx + 4]
         41bcf3  lea esi, [ebx + 4]
         41bcf6  cmp eax, edi
         41bcf8  mov [esp + 0x48], ebp
         41bcfc  je L41bd0e
         41bcfe  mov ecx, esi
         41bd00  call <MERefPtr<MEReferencable>::Clear>
         41bd05  test edi, edi
         41bd07  mov [esi], edi
         41bd09  je L41bd0e
         41bd0b  inc [edi + 4]
L41bd0e: 41bd0e  mov eax, [esi]
         41bd10  mov edx, [<static MEColor g_profileTitleColor>]
         41bd16  push 0x27a6
         41bd1b  mov [eax + 0x139], edx
         41bd21  mov ecx, [<static MEColor g_profileTitleColor>]
         41bd27  mov [eax + 0x13d], ecx
         41bd2d  mov eax, [esi]
         41bd2f  fld [{0.004166667}]
         41bd35  fstp [eax + 0x124]
         41bd3b  mov eax, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         41bd40  mov ecx, [esi]
         41bd42  mov edx, [eax + 0x28]
         41bd45  mov ebp, [eax + 0x20]
         41bd48  mov edi, [eax + 0x1c]
         41bd4b  sub edx, ebp
         41bd4d  mov [esp + 0x18], edx
         41bd51  mov edx, [eax + 0x24]
         41bd54  fild [esp + 0x18]
         41bd58  sub edx, edi
         41bd5a  mov eax, [<static const float g_border>]
         41bd5f  mov [esp + 0x18], edx
         41bd63  mov [esp + 0x24], eax
         41bd67  fidiv [esp + 0x18]
         41bd6b  mov edx, eax
         41bd6d  fdivr [{0.009375}]
         41bd73  mov [ecx + 0xcc], edx
         41bd79  fstp [esp + 0x28]
         41bd7d  mov eax, [esp + 0x28]
         41bd81  mov [ecx + 0xd0], eax
         41bd87  mov ecx, <CStringTable g_stringTable; // name guessed>
         41bd8c  call <const char* CStringTable::GetString>
         41bd91  mov cl, b.[esp + 0x13]
         41bd95  push 0
         41bd97  mov b.[esp + 0x34], cl
         41bd9b  lea ecx, [esp + 0x34]
         41bd9f  mov ebp, eax
         41bda1  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         41bda6  mov edi, ebp
         41bda8  or ecx, 0xffffffff
         41bdab  xor eax, eax
         41bdad  repne scasb al, b.es:[edi]
         41bdaf  not ecx
         41bdb1  dec ecx
         41bdb2  push ecx
         41bdb3  push ebp
         41bdb4  lea ecx, [esp + 0x38]
         41bdb8  call <?assign@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@Q>
         41bdbd  mov ecx, [esi]
         41bdbf  xor ebp, ebp
         41bdc1  lea edx, [esp + 0x30]
         41bdc5  push ebp
         41bdc6  push edx
         41bdc7  mov [esp + 0x50], 3
         41bdcf  call <void CTextBoxControl::SetTitle>
         41bdd4  or edi, 0xffffffff
         41bdd7  push 1
         41bdd9  lea ecx, [esp + 0x34]
         41bddd  mov [esp + 0x4c], edi
         41bde1  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         41bde6  mov ecx, [esi]
         41bde8  push ebp
         41bde9  push ebp
         41bdea  push 0x3f000000
         41bdef  call <void CTextBoxControl::AddColumn>
         41bdf4  mov ecx, [esi]
         41bdf6  push 1
         41bdf8  push <static MEColor g_profileRowColor>
         41bdfd  push <static MEColor g_profileRowColor>
         41be02  call <void CTextBoxControl::AddRow>
         41be07  mov ecx, [esi]
         41be09  lea eax, [esp + 0x28]
         41be0d  push eax
         41be0e  call <MEVector2 CTextBoxControl::GetSize>
         41be13  fld [{1}]
         41be19  fsub [esp + 0x2c]
         41be1d  fmul [{0.5}]
         41be23  fst [esp + 0x14]
         41be27  fld [{1}]
         41be2d  fsub [esp + 0x28]
         41be31  mov eax, [esi]
         41be33  fmul [{0.5}]
         41be39  mov b.[eax + 0xb0], 1
         41be40  fst [esp + 0x18]
         41be44  fstp [esp + 0x20]
         41be48  mov ecx, [esp + 0x20]
         41be4c  fstp [esp + 0x24]
         41be50  mov edx, [esp + 0x24]
         41be54  mov [eax + 0xa8], ecx
         41be5a  mov [eax + 0xac], edx
         41be60  mov esi, [esi]
         41be62  mov ecx, [<MEWorld* g_world; // name guessed>]
         41be68  push esi
         41be69  call <void MEContainerControl::AddChild>
         41be6e  push 0x118
         41be73  call <??2@YAPAXI@Z>
         41be78  mov esi, eax
         41be7a  add esp, 4
         41be7d  mov [esp + 0x1c], esi
         41be81  cmp esi, ebp
         41be83  mov [esp + 0x48], 4
         41be8b  je L41beea
         41be8d  mov eax, [<static MEColor g_profileRowColor>]
         41be92  push 8
         41be94  push ebp
         41be95  push ebp
         41be96  push 1
         41be98  push 'Media\\textures\\Font_Shadow.bmp'
         41be9d  push eax
         41be9e  push ecx
         41be9f  mov ecx, esp
         41bea1  mov [esp + 0x3c], esp
         41bea5  push <a50ace0>
         41beaa  call <??0CString@@QAE@PBD@Z>
         41beaf  mov ecx, [<static const float g_editUnk>]
         41beb5  mov edx, [<a5209fc>]
         41bebb  fld [esp + 0x30]
         41bebf  mov eax, [<static MESize2 g_profileTextSize>]
         41bec4  push ecx
         41bec5  fadd [<a5209e4>]
         41becb  push edx
         41becc  push eax
         41becd  push ecx
         41bece  fstp [esp]
         41bed1  fld [esp + 0x44]
         41bed5  fadd [<static MESize2 g_editOffset>]
         41bedb  push ecx
         41bedc  mov ecx, esi
         41bede  fstp [esp]
         41bee1  call <CEditControl::CEditControl>
         41bee6  mov esi, eax
         41bee8  jmp L41beec
L41beea: 41beea  xor esi, esi
L41beec: 41beec  mov ecx, [ebx + 8]
         41beef  mov [esp + 0x48], edi
         41bef3  cmp ecx, esi
         41bef5  je L41bf0d
         41bef7  cmp ecx, ebp
         41bef9  je L41bf03
         41befb  call <int MEReferencable::ReleaseCount>
         41bf00  mov [ebx + 8], ebp
L41bf03: 41bf03  cmp esi, ebp
         41bf05  mov [ebx + 8], esi
         41bf08  je L41bf0d
         41bf0a  inc [esi + 4]
L41bf0d: 41bf0d  mov eax, [ebx + 8]
         41bf10  mov ecx, [<MEWorld* g_world; // name guessed>]
         41bf16  push eax
         41bf17  call <void MEContainerControl::AddChild>
         41bf1c  push 0xd4
         41bf21  call <??2@YAPAXI@Z>
         41bf26  add esp, 4
         41bf29  mov [esp + 0x20], eax
         41bf2d  cmp eax, ebp
         41bf2f  mov [esp + 0x48], 5
         41bf37  je L41bf44
         41bf39  mov ecx, eax
         41bf3b  call <CShutterControl::CShutterControl>
         41bf40  mov esi, eax
         41bf42  jmp L41bf46
L41bf44: 41bf44  xor esi, esi
L41bf46: 41bf46  mov ecx, [ebx + 0xc]
         41bf49  mov [esp + 0x48], edi
         41bf4d  cmp ecx, esi
         41bf4f  je L41bf75
         41bf51  cmp ecx, ebp
         41bf53  je L41bf6b
         41bf55  mov eax, [ecx + 4]
         41bf58  dec eax
         41bf59  mov [ecx + 4], eax
         41bf5c  jne L41bf68
         41bf5e  cmp ecx, ebp
         41bf60  je L41bf68
         41bf62  mov edx, [ecx]
         41bf64  push 1
         41bf66  call [edx]
L41bf68: 41bf68  mov [ebx + 0xc], ebp
L41bf6b: 41bf6b  cmp esi, ebp
         41bf6d  mov [ebx + 0xc], esi
         41bf70  je L41bf75
         41bf72  inc [esi + 4]
L41bf75: 41bf75  mov eax, [ebx + 0xc]
         41bf78  mov ecx, [<MEWorld* g_world; // name guessed>]
         41bf7e  push eax
         41bf7f  call <void MEContainerControl::AddChild>
         41bf84  mov ecx, [esp + 0x40]
         41bf88  pop edi
         41bf89  pop esi
         41bf8a  pop ebp
         41bf8b  mov fs:[0], ecx
         41bf92  pop ebx
         41bf93  add esp, 0x3c
         41bf96  ret
