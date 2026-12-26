; void CCreditsModule::UpdateState()
=== B 42be40 (A 0x42cbb0 ('void CCreditsModule::UpdateState()', 'game/creditsmodule.cpp', 'FUNCTION'))
         42be40  push esi
         42be41  mov esi, ecx
         42be43  mov ecx, [esi + 0x58]
         42be46  call <bool CRipplingTextControl::IsDone>
         42be4b  test al, al
         42be4d  je L42bee8
         42be53  push edi
         42be54  mov edi, [esi + 0x60]
         42be57  inc edi
         42be58  mov ecx, <CStringTable g_stringTable; // name guessed>
         42be5d  mov eax, edi
         42be5f  mov [esi + 0x60], edi
         42be62  push eax
         42be63  call <const char* CStringTable::GetString>
         42be68  cmp b.[eax], 0
         42be6b  jne L42be96
         42be6d  mov eax, [esi + 0x5c]
         42be70  sub eax, 0
         42be73  je L42be88
         42be75  dec eax
         42be76  jne L42be96
         42be78  mov [esi + 0x5c], 0
         42be7f  mov [esi + 0x60], 0x275e
         42be86  jmp L42be96
L42be88: 42be88  mov [esi + 0x5c], 1
         42be8f  mov [esi + 0x60], 0x2769
L42be96: 42be96  mov eax, [esi + 0x60]
         42be99  mov edi, [esi + 0x58]
         42be9c  push eax
         42be9d  mov ecx, <CStringTable g_stringTable; // name guessed>
         42bea2  call <const char* CStringTable::GetString>
         42bea7  push eax
         42bea8  mov ecx, edi
         42beaa  call <void CRipplingTextControl::SetText>
         42beaf  mov eax, [esi + 0x5c]
         42beb2  pop edi
         42beb3  sub eax, 0
         42beb6  je L42bed6
         42beb8  dec eax
         42beb9  jne L42bee8
         42bebb  mov ecx, [esi + 0x58]
         42bebe  push 'BridgeLogo_alpha.bmp'
         42bec3  push 'BridgeLogo.bmp'
         42bec8  call <void CRipplingTextControl::SetLogo>
         42becd  mov ecx, esi
         42becf  call <void CDemoModule::UpdateState>
         42bed4  pop esi
         42bed5  ret
L42bed6: 42bed6  mov ecx, [esi + 0x58]
         42bed9  push 'LBLogo_alpha.bmp'
         42bede  push 'LBLogo.bmp'
         42bee3  call <void CRipplingTextControl::SetLogo>
L42bee8: 42bee8  mov ecx, esi
         42beea  call <void CDemoModule::UpdateState>
         42beef  pop esi
         42bef0  ret
