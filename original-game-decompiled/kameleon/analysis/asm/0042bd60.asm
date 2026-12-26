; void CCreditsModule::Open()
=== B 42bd60 (A 0x42cad0 ('void CCreditsModule::Open()', 'game/creditsmodule.cpp', 'FUNCTION'))
         42bd60  push -1
         42bd62  push <b4e68eb>
         42bd67  mov eax, fs:[0]
         42bd6d  push eax
         42bd6e  mov fs:[0], esp
         42bd75  push ecx
         42bd76  push esi
         42bd77  push edi
         42bd78  mov esi, ecx
         42bd7a  call <void CDemoModule::Open>
         42bd7f  push 0xb8
         42bd84  mov [esi + 0x5c], 0
         42bd8b  mov [esi + 0x60], 0x275d
         42bd92  call <??2@YAPAXI@Z>
         42bd97  add esp, 4
         42bd9a  mov [esp + 8], eax
         42bd9e  test eax, eax
         42bda0  mov [esp + 0x14], 0
         42bda8  je L42bdb5
         42bdaa  mov ecx, eax
         42bdac  call <CRipplingTextControl::CRipplingTextControl>
         42bdb1  mov edi, eax
         42bdb3  jmp L42bdb7
L42bdb5: 42bdb5  xor edi, edi
L42bdb7: 42bdb7  mov ecx, [esi + 0x58]
         42bdba  mov [esp + 0x14], 0xffffffff
         42bdc2  cmp ecx, edi
         42bdc4  je L42bdee
         42bdc6  test ecx, ecx
         42bdc8  je L42bde4
         42bdca  mov eax, [ecx + 4]
         42bdcd  dec eax
         42bdce  mov [ecx + 4], eax
         42bdd1  jne L42bddd
         42bdd3  test ecx, ecx
         42bdd5  je L42bddd
         42bdd7  mov eax, [ecx]
         42bdd9  push 1
         42bddb  call [eax]
L42bddd: 42bddd  mov [esi + 0x58], 0
L42bde4: 42bde4  test edi, edi
         42bde6  mov [esi + 0x58], edi
         42bde9  je L42bdee
         42bdeb  inc [edi + 4]
L42bdee: 42bdee  mov ecx, [esi + 0x58]
         42bdf1  push ecx
         42bdf2  mov ecx, [<MEWorld* g_world; // name guessed>]
         42bdf8  call <void MEContainerControl::AddChild>
         42bdfd  mov ecx, [esi + 0x58]
         42be00  push 'LBLogo_alpha.bmp'
         42be05  push 'LBLogo.bmp'
         42be0a  call <void CRipplingTextControl::SetLogo>
         42be0f  mov ecx, [esi + 0x58]
         42be12  push 'BridgeLogo_alpha.bmp'
         42be17  push 'BridgeLogo.bmp'
         42be1c  call <void CRipplingTextControl::SetLogo>
         42be21  mov ecx, [esp + 0xc]
         42be25  pop edi
         42be26  pop esi
         42be27  mov fs:[0], ecx
         42be2e  add esp, 0x10
         42be31  ret
