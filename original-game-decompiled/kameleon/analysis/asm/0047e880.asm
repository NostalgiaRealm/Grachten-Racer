; void MEContainerControl::AddChild(MEControl* p_child)
=== B 47e880 (A 0x47d600 ('void MEContainerControl::AddChild(MEControl* p_child)', 'engine/mecontainercontrol.cpp', 'FUNCTION'))
         47e880  push -1
         47e882  push <b4e9bb0>
         47e887  mov eax, fs:[0]
         47e88d  push eax
         47e88e  mov fs:[0], esp
         47e895  sub esp, 0x24
         47e898  push ebx
         47e899  push esi
         47e89a  mov esi, [esp + 0x3c]
         47e89e  xor ebx, ebx
         47e8a0  cmp esi, ebx
         47e8a2  mov [esp + 8], ecx
         47e8a6  je L47e9bd
         47e8ac  push ebx
         47e8ad  push 'Ü0O'
         47e8b2  push <??_R0?AVMEControl@@@8>
         47e8b7  push ebx
         47e8b8  push esi
         47e8b9  call <___RTDynamicCast>
         47e8be  add esp, 0x14
         47e8c1  cmp eax, ebx
         47e8c3  je L47e8cc
         47e8c5  mov ecx, eax
         47e8c7  call <b47ea40>
L47e8cc: 47e8cc  mov ecx, [esi + 0x1c]
         47e8cf  cmp ecx, ebx
         47e8d1  je L47e8d8
         47e8d3  call <void MENavigator::Attach>
L47e8d8: 47e8d8  push edi
         47e8d9  xor edi, edi
L47e8db: 47e8db  lea eax, [esp + 0x10]
         47e8df  mov ecx, esi
         47e8e1  push eax
         47e8e2  call <std::vector<MELight*> MEControl::GetOwnLights>
         47e8e7  mov ecx, [eax + 4]
         47e8ea  cmp ecx, ebx
         47e8ec  jne L47e8f2
         47e8ee  xor eax, eax
         47e8f0  jmp L47e8fa
L47e8f2: 47e8f2  mov eax, [eax + 8]
         47e8f5  sub eax, ecx
         47e8f7  sar eax, 2
L47e8fa: 47e8fa  mov ecx, [esp + 0x14]
         47e8fe  cmp edi, eax
         47e900  push ecx
         47e901  setb b.[esp + 0x44]
         47e906  call <??3@YAXPAX@Z>
         47e90b  mov al, b.[esp + 0x44]
         47e90f  add esp, 4
         47e912  cmp al, bl
         47e914  mov [esp + 0x14], ebx
         47e918  mov [esp + 0x18], ebx
         47e91c  mov [esp + 0x1c], ebx
         47e920  je L47e964
         47e922  lea edx, [esp + 0x20]
         47e926  mov ecx, esi
         47e928  push edx
         47e929  call <std::vector<MELight*> MEControl::GetOwnLights>
         47e92e  mov eax, [eax + 4]
         47e931  mov [esp + 0x38], ebx
         47e935  mov ecx, [eax + edi*4]
         47e938  call <void MELight::Attach>
         47e93d  mov eax, [esp + 0x24]
         47e941  mov [esp + 0x38], 0xffffffff
         47e949  push eax
         47e94a  call <??3@YAXPAX@Z>
         47e94f  add esp, 4
         47e952  mov [esp + 0x24], ebx
         47e956  mov [esp + 0x28], ebx
         47e95a  mov [esp + 0x2c], ebx
         47e95e  inc edi
         47e95f  jmp L47e8db
L47e964: 47e964  mov [esp + 0x40], esi
         47e968  mov eax, [esi + 4]
         47e96b  inc eax
         47e96c  mov [esi + 4], eax
         47e96f  mov ecx, [esp + 0xc]
         47e973  lea edx, [esp + 0x40]
         47e977  add ecx, 0xa0
         47e97d  push edx
         47e97e  push 1
         47e980  mov [esp + 0x40], 1
         47e988  mov eax, [ecx + 8]
         47e98b  push eax
         47e98c  call <std::vector<MERefPtr<MEControl>,std::allocator<MERefPtr<MEControl> > >>
         47e991  mov eax, [esp + 0x40]
         47e995  mov [esp + 0x38], 0xffffffff
         47e99d  cmp eax, ebx
         47e99f  pop edi
         47e9a0  je L47e9bd
         47e9a2  mov esi, [eax + 4]
         47e9a5  mov ecx, eax
         47e9a7  add eax, 4
         47e9aa  dec esi
         47e9ab  mov edx, esi
         47e9ad  cmp edx, ebx
         47e9af  mov [eax], esi
         47e9b1  jne L47e9bd
         47e9b3  cmp ecx, ebx
         47e9b5  je L47e9bd
         47e9b7  mov eax, [ecx]
         47e9b9  push 1
         47e9bb  call [eax]
L47e9bd: 47e9bd  mov ecx, [esp + 0x2c]
         47e9c1  pop esi
         47e9c2  pop ebx
         47e9c3  mov fs:[0], ecx
         47e9ca  add esp, 0x30
         47e9cd  ret 4
