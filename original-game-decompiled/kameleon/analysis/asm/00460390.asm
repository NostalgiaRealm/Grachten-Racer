; void CAdvancedDlg::DoDataExchange(CDataExchange* p_dx)
=== B 460390 (A 0x4609d0 ('void CAdvancedDlg::DoDataExchange(CDataExchange* p_dx)', 'game/advanceddlg.cpp', 'FUNCTION'))
         460390  push esi
         460391  mov esi, ecx
         460393  push edi
         460394  mov edi, [esp + 0xc]
         460398  lea eax, [esi + 0x5c]
         46039b  push eax
         46039c  push 1
         46039e  push edi
         46039f  call <?DDX_Control@@YGXPAVCDataExchange@@HAAVCWnd@@@Z>
         4603a4  lea ecx, [esi + 0x98]
         4603aa  push ecx
         4603ab  push 0x3f5
         4603b0  push edi
         4603b1  call <?DDX_Control@@YGXPAVCDataExchange@@HAAVCWnd@@@Z>
         4603b6  lea edx, [esi + 0xd4]
         4603bc  push edx
         4603bd  push 0x3f6
         4603c2  push edi
         4603c3  call <?DDX_Control@@YGXPAVCDataExchange@@HAAVCWnd@@@Z>
         4603c8  add esi, 0x110
         4603ce  push esi
         4603cf  push 0x3f7
         4603d4  push edi
         4603d5  call <?DDX_Control@@YGXPAVCDataExchange@@HAAVCWnd@@@Z>
         4603da  pop edi
         4603db  pop esi
         4603dc  ret 4
