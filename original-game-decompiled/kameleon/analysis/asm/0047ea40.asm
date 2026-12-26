; void MEContainerControl::AttachChildren()
=== B 47ea40 (A None None)
         47ea40  mov eax, fs:[0]
         47ea46  push -1
         47ea48  push <b4e9bc8>
         47ea4d  push eax
         47ea4e  mov fs:[0], esp
         47ea55  sub esp, 0x24
         47ea58  push ebx
         47ea59  push ebp
         47ea5a  push esi
         47ea5b  push edi
         47ea5c  xor ebx, ebx
         47ea5e  mov edi, ecx
         47ea60  xor ebp, ebp
L47ea62: 47ea62  mov eax, [edi + 0xa4]
         47ea68  cmp eax, ebx
         47ea6a  je L47eb5b
         47ea70  mov ecx, [edi + 0xa8]
         47ea76  sub ecx, eax
         47ea78  sar ecx, 2
         47ea7b  cmp ebp, ecx
         47ea7d  jae L47eb5b
         47ea83  mov ecx, [eax + ebp*4]
         47ea86  cmp [ecx + 0x1c], ebx
         47ea89  je L47ea95
         47ea8b  mov eax, ecx
         47ea8d  mov ecx, [eax + 0x1c]
         47ea90  call <void MENavigator::Attach>
L47ea95: 47ea95  xor esi, esi
L47ea97: 47ea97  mov eax, [edi + 0xa4]
         47ea9d  lea edx, [esp + 0x14]
         47eaa1  push edx
         47eaa2  mov eax, [eax + esi*4]
         47eaa5  mov ecx, eax
         47eaa7  call <std::vector<MELight*> MEControl::GetOwnLights>
         47eaac  mov ecx, [eax + 4]
         47eaaf  cmp ecx, ebx
         47eab1  jne L47eab7
         47eab3  xor eax, eax
         47eab5  jmp L47eabf
L47eab7: 47eab7  mov eax, [eax + 8]
         47eaba  sub eax, ecx
         47eabc  sar eax, 2
L47eabf: 47eabf  cmp esi, eax
         47eac1  mov eax, [esp + 0x18]
         47eac5  push eax
         47eac6  setb b.[esp + 0x17]
         47eacb  call <??3@YAXPAX@Z>
         47ead0  mov al, b.[esp + 0x17]
         47ead4  add esp, 4
         47ead7  cmp al, bl
         47ead9  mov eax, [edi + 0xa4]
         47eadf  mov [esp + 0x18], ebx
         47eae3  mov [esp + 0x1c], ebx
         47eae7  mov [esp + 0x20], ebx
         47eaeb  je L47eb32
         47eaed  mov eax, [eax + esi*4]
         47eaf0  lea ecx, [esp + 0x24]
         47eaf4  push ecx
         47eaf5  mov ecx, eax
         47eaf7  call <std::vector<MELight*> MEControl::GetOwnLights>
         47eafc  mov eax, [eax + 4]
         47eaff  mov [esp + 0x3c], ebx
         47eb03  mov ecx, [eax + esi*4]
         47eb06  call <void MELight::Attach>
         47eb0b  mov edx, [esp + 0x28]
         47eb0f  mov [esp + 0x3c], 0xffffffff
         47eb17  push edx
         47eb18  call <??3@YAXPAX@Z>
         47eb1d  add esp, 4
         47eb20  mov [esp + 0x28], ebx
         47eb24  mov [esp + 0x2c], ebx
         47eb28  mov [esp + 0x30], ebx
         47eb2c  inc esi
         47eb2d  jmp L47ea97
L47eb32: 47eb32  mov esi, [eax + esi*4]
         47eb35  push ebx
         47eb36  push 'Ü0O'
         47eb3b  push <??_R0?AVMEControl@@@8>
         47eb40  push ebx
         47eb41  push esi
         47eb42  call <___RTDynamicCast>
         47eb47  add esp, 0x14
         47eb4a  cmp eax, ebx
         47eb4c  je L47eb55
         47eb4e  mov ecx, eax
         47eb50  call L47ea40
L47eb55: 47eb55  inc ebp
         47eb56  jmp L47ea62
L47eb5b: 47eb5b  mov ecx, [esp + 0x34]
         47eb5f  pop edi
         47eb60  pop esi
         47eb61  pop ebp
         47eb62  pop ebx
         47eb63  mov fs:[0], ecx
         47eb6a  add esp, 0x30
         47eb6d  ret
