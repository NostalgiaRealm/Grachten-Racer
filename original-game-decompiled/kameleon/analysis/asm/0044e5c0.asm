; void CShutterControl::Draw()
=== B 44e5c0 (A 0x44f430 ('void CShutterControl::Draw()', 'game/shuttercontrol.cpp', 'FUNCTION'))
         44e5c0  sub esp, 0x50
         44e5c3  push ebx
         44e5c4  mov ebx, ecx
         44e5c6  cmp [ebx + 0xa0], 1
         44e5cd  je L44e76b
         44e5d3  mov eax, [ebx + 0xc4]
         44e5d9  push ebp
         44e5da  push esi
         44e5db  lea esi, [ebx + 0xc4]
         44e5e1  test eax, eax
         44e5e3  push edi
         44e5e4  je L44e635
         44e5e6  lea eax, [esp + 0x18]
         44e5ea  lea ecx, [ebx + 0x64]
         44e5ed  push eax
         44e5ee  call <MEVector3 METransform::GetTranslation>
         44e5f3  fld [esp + 0x1c]
         44e5f7  fmul [{0.5}]
         44e5fd  push <MEColor g_colorWhite>
         44e602  push esi
         44e603  fmul [{-0.9090909}]
         44e609  fsubr qword ptr [{0.5}]
         44e60f  fld st(0)
         44e611  fadd st(0), st(0)
         44e613  fstp [esp + 0x18]
         44e617  mov eax, [esp + 0x18]
         44e61b  fsubr qword ptr [{0.5}]
         44e621  push eax
         44e622  push eax
         44e623  fstp [esp + 0x24]
         44e627  mov eax, [esp + 0x24]
         44e62b  push eax
         44e62c  push eax
         44e62d  call <void MEDrawRectangle>
         44e632  add esp, 0x18
L44e635: 44e635  mov al, b.[ebx + 0xa8]
         44e63b  test al, al
         44e63d  je L44e6a1
         44e63f  mov eax, [ebx + 0xc8]
         44e645  lea esi, [ebx + 0xc8]
         44e64b  test eax, eax
         44e64d  je L44e6a1
         44e64f  lea ecx, [esp + 0x18]
         44e653  push ecx
         44e654  lea ecx, [ebx + 0x64]
         44e657  call <MEVector3 METransform::GetTranslation>
         44e65c  mov edx, [<static const float g_boatHeight>]
         44e662  mov eax, [<static const float g_boatWidth>]
         44e667  fld [esp + 0x1c]
         44e66b  fadd [{0.7226562}]
         44e671  push <MEColor g_colorWhite>
         44e676  push esi
         44e677  push edx
         44e678  push eax
         44e679  push ecx
         44e67a  fstp [esp]
         44e67d  fld [{0.7617188}]
         44e683  fsub [{0.1171875}]
         44e689  push ecx
         44e68a  fmul [ebx + 0xac]
         44e690  fadd [{0.1171875}]
         44e696  fstp [esp]
         44e699  call <void MEDrawRectangle>
         44e69e  add esp, 0x18
L44e6a1: 44e6a1  xor ebp, ebp
L44e6a3: 44e6a3  mov eax, [ebx + 0xb4]
         44e6a9  test eax, eax
         44e6ab  je L44e71c
         44e6ad  mov ecx, [ebx + 0xb8]
         44e6b3  sub ecx, eax
         44e6b5  sar ecx, 2
         44e6b8  cmp ebp, ecx
         44e6ba  jae L44e71c
         44e6bc  lea edx, [esp + 0x24]
         44e6c0  lea ecx, [ebx + 0x64]
         44e6c3  push edx
         44e6c4  call <MEVector3 METransform::GetTranslation>
         44e6c9  fld [esp + 0x28]
         44e6cd  mov eax, [ebx + 0xb4]
         44e6d3  lea ecx, [esp + 0x18]
         44e6d7  fstp [esp + 0x1c]
         44e6db  push ecx
         44e6dc  mov [esp + 0x1c], 0
         44e6e4  mov [esp + 0x24], 0
         44e6ec  mov edi, [eax + ebp*4]
         44e6ef  lea ecx, [esp + 0x34]
         44e6f3  call <METransform::METransform>
         44e6f8  add edi, 0x64
         44e6fb  mov ecx, 0xc
         44e700  mov esi, eax
         44e702  rep movsd es:[edi], [esi]
         44e704  mov edx, [ebx + 0xb4]
         44e70a  mov ecx, [edx + ebp*4]
         44e70d  mov al, b.[ecx + 0x19]
         44e710  test al, al
         44e712  je L44e719
         44e714  mov eax, [ecx]
         44e716  call [eax + 0xc]
L44e719: 44e719  inc ebp
         44e71a  jmp L44e6a3
L44e71c: 44e71c  fld [ebx + 0x80]
         44e722  mov edi, [ebx + 0xc0]
         44e728  lea ecx, [esp + 0x18]
         44e72c  push ecx
         44e72d  lea ecx, [esp + 0x34]
         44e731  fstp [esp + 0x20]
         44e735  mov [esp + 0x1c], 0
         44e73d  mov [esp + 0x24], 0
         44e745  call <METransform::METransform>
         44e74a  add edi, 0x64
         44e74d  mov ecx, 0xc
         44e752  mov esi, eax
         44e754  rep movsd es:[edi], [esi]
         44e756  mov ecx, [ebx + 0xc0]
         44e75c  pop edi
         44e75d  pop esi
         44e75e  pop ebp
         44e75f  mov al, b.[ecx + 0x19]
         44e762  test al, al
         44e764  je L44e76b
         44e766  mov edx, [ecx]
         44e768  call [edx + 0xc]
L44e76b: 44e76b  pop ebx
         44e76c  add esp, 0x50
         44e76f  ret
