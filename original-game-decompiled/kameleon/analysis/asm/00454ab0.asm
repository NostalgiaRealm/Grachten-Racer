; void CWaterControl::SetTexture(const char* p_file) // names guessed
=== B 454ab0 (A None None)
         454ab0  push -1
         454ab2  push <b4e81d0>
         454ab7  mov eax, fs:[0]
         454abd  push eax
         454abe  mov fs:[0], esp
         454ac5  sub esp, 0x54
         454ac8  push ebx
         454ac9  push esi
         454aca  mov esi, ecx
         454acc  push edi
         454acd  lea ecx, [esp + 0xc]
         454ad1  call <MEMaterial::MEMaterial>
         454ad6  mov eax, [esp + 0x70]
         454ada  xor ebx, ebx
         454adc  push eax
         454add  lea ecx, [esp + 0x30]
         454ae1  mov [esp + 0x6c], ebx
         454ae5  call <??4CString@@QAEABV0@PBD@Z>
         454aea  lea ecx, [esp + 0xc]
         454aee  lea edx, [esp + 0x70]
         454af2  push ecx
         454af3  push edx
         454af4  call <MERefPtr<MEReferencable> MELoadMaterial>
         454af9  add esp, 8
         454afc  mov edi, eax
         454afe  mov ecx, [esi + 0xc8]
         454b04  mov eax, [edi]
         454b06  cmp ecx, eax
         454b08  mov b.[esp + 0x68], 1
         454b0d  je L454b3b
         454b0f  cmp ecx, ebx
         454b11  je L454b2c
         454b13  mov eax, [ecx + 4]
         454b16  dec eax
         454b17  mov [ecx + 4], eax
         454b1a  jne L454b26
         454b1c  cmp ecx, ebx
         454b1e  je L454b26
         454b20  mov eax, [ecx]
         454b22  push 1
         454b24  call [eax]
L454b26: 454b26  mov [esi + 0xc8], ebx
L454b2c: 454b2c  mov eax, [edi]
         454b2e  cmp eax, ebx
         454b30  mov [esi + 0xc8], eax
         454b36  je L454b3b
         454b38  inc [eax + 4]
L454b3b: 454b3b  mov ecx, [esp + 0x70]
         454b3f  mov b.[esp + 0x68], bl
         454b43  cmp ecx, ebx
         454b45  je L454b64
         454b47  mov esi, [ecx + 4]
         454b4a  lea eax, [ecx + 4]
         454b4d  dec esi
         454b4e  mov edx, esi
         454b50  mov [eax], esi
         454b52  cmp edx, ebx
         454b54  jne L454b60
         454b56  cmp ecx, ebx
         454b58  je L454b60
         454b5a  mov edx, [ecx]
         454b5c  push 1
         454b5e  call [edx]
L454b60: 454b60  mov [esp + 0x70], ebx
L454b64: 454b64  lea ecx, [esp + 0xc]
         454b68  mov [esp + 0x68], 0xffffffff
         454b70  call <MEMaterial::~MEMaterial>
         454b75  mov ecx, [esp + 0x60]
         454b79  pop edi
         454b7a  pop esi
         454b7b  pop ebx
         454b7c  mov fs:[0], ecx
         454b83  add esp, 0x60
         454b86  ret 4
