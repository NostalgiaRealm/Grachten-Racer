; void CGameConfig::SetDefaults()
=== B 461b60 (A 0x4622d0 ('void CGameConfig::SetDefaults()', 'game/gameconfig.cpp', 'FUNCTION'))
         461b60  push ecx
         461b61  push ebx
         461b62  push ebp
         461b63  push esi
         461b64  push edi
         461b65  mov esi, ecx
         461b67  xor bl, bl
         461b69  mov [esp + 0x10], 0x5f5e100
         461b71  call <HRESULT EnumerateDevices>
         461b76  call <DdDriverData* GetFirstDriver>
         461b7b  test eax, eax
         461b7d  je L461bb5
         461b7f  call <DdDriverData* GetFirstDriver>
         461b84  mov eax, [eax + 0x368]
         461b8a  test eax, eax
         461b8c  je L461bb5
L461b8e: 461b8e  mov ecx, [eax + 0x114]
         461b94  test ecx, ecx
         461b96  jne L461ba4
         461b98  mov eax, [eax + 0x128]
         461b9e  test eax, eax
         461ba0  jne L461b8e
         461ba2  jmp L461bb5
L461ba4: 461ba4  mov bl, 1
         461ba6  call <DdDriverData* GetFirstDriver>
         461bab  mov eax, [eax + 0x360]
         461bb1  mov [esp + 0x10], eax
L461bb5: 461bb5  mov ecx, [esp + 0x10]
         461bb9  push ecx
         461bba  push 'CSettings::AutoDetect: Video memory %d\n'
         461bbf  call <void MEDebugPrint>
         461bc4  add esp, 8
         461bc7  test bl, bl
         461bc9  jne L461be1
         461bcb  mov [esi], 3
         461bd1  mov [esi + 4], 0x140
         461bd8  mov [esi + 8], 0xf0
         461bdf  jmp L461bf5
L461be1: 461be1  mov [esi], 2
         461be7  mov [esi + 4], 0x280
         461bee  mov [esi + 8], 0x1e0
L461bf5: 461bf5  mov ebp, 1
         461bfa  mov eax, 0x3f800000
         461bff  xor edi, edi
         461c01  mov [esi + 0xc], 0x10
         461c08  test bl, bl
         461c0a  mov b.[esi + 0x10], 0
         461c0e  mov [esi + 0x2c], ebp
         461c11  mov [esi + 0x30], 0xc
         461c18  mov [esi + 0x34], eax
         461c1b  mov [esi + 0x38], eax
         461c1e  je L461c5e
         461c20  push ebp
         461c21  call <int MEGetCPUInfo>
         461c26  add eax, -4
         461c29  add esp, 4
         461c2c  cmp eax, 0xb
         461c2f  ja L461c5e
         461c31  xor edx, edx
         461c33  mov dl, b.[eax + L461cc4]
         461c39  jmp [edx*4 + L461cb8]
         461c40  call <unsigned int MEGetCPUSpeed>
         461c45  cmp eax, 0x12c
         461c4a  sbb edi, edi
         461c4c  inc edi
         461c4d  jmp L461c5e
         461c4f  call <unsigned int MEGetCPUSpeed>
         461c54  cmp eax, 0x1f4
         461c59  sbb edi, edi
         461c5b  add edi, 2
L461c5e: 461c5e  xor eax, eax
         461c60  sub edi, eax
         461c62  je L461c8b
         461c64  dec edi
         461c65  je L461c7d
         461c67  dec edi
         461c68  mov eax, 2
         461c6d  jne L461c9c
         461c6f  mov [esi + 0x44], eax
         461c72  mov [esi + 0x48], eax
         461c75  mov [esi + 0x4c], eax
         461c78  mov [esi + 0x50], eax
         461c7b  jmp L461c9c
L461c7d: 461c7d  mov [esi + 0x44], ebp
         461c80  mov [esi + 0x48], ebp
         461c83  mov [esi + 0x4c], ebp
         461c86  mov [esi + 0x50], ebp
         461c89  jmp L461c97
L461c8b: 461c8b  mov [esi + 0x44], eax
         461c8e  mov [esi + 0x48], eax
         461c91  mov [esi + 0x4c], eax
         461c94  mov [esi + 0x50], eax
L461c97: 461c97  mov eax, 2
L461c9c: 461c9c  cmp [esp + 0x10], 0x1312d00
         461ca4  jbe L461caf
         461ca6  mov [esi + 0x54], eax
         461ca9  pop edi
         461caa  pop esi
         461cab  pop ebp
         461cac  pop ebx
         461cad  pop ecx
         461cae  ret
L461caf: 461caf  mov [esi + 0x54], ebp
         461cb2  pop edi
         461cb3  pop esi
         461cb4  pop ebp
         461cb5  pop ebx
         461cb6  pop ecx
         461cb7  ret
         461cb8  inc eax
         461cb9  sbb al, 0x46
         461cbb  add b.[edi + 0x1c], cl
         461cbe  inc esi
         461cbf  add b.[esi + 0x1c], bl
         461cc2  inc esi
         461cc3  add b.[eax], al
         461cc5  add [ecx], eax
         461cc7  add [edx], eax
         461cc9  add al, b.[edx]
         461ccb  add al, b.[eax]
         461ccd  add b.[ecx], al
         461ccf  .byte 0x01
