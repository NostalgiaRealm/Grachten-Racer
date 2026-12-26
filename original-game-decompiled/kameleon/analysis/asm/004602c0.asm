; CAdvancedDlg::CAdvancedDlg(CWnd* p_parent) : CDialog(0x81, p_parent)
=== B 4602c0 (A 0x4608f0 ('CAdvancedDlg::CAdvancedDlg(CWnd* p_parent) : CDialog(0x81, p_parent)', 'game/advanceddlg.cpp', 'FUNCTION'))
         4602c0  push -1
         4602c2  push <b4e840f>
         4602c7  mov eax, fs:[0]
         4602cd  push eax
         4602ce  mov fs:[0], esp
         4602d5  push ecx
         4602d6  mov eax, [esp + 0x14]
         4602da  push esi
         4602db  push edi
         4602dc  mov esi, ecx
         4602de  push eax
         4602df  push 0x81
         4602e4  mov [esp + 0x10], esi
         4602e8  call <??0CDialog@@QAE@IPAVCWnd@@@Z>
         4602ed  lea edi, [esi + 0x5c]
         4602f0  mov [esp + 0x14], 0
         4602f8  mov ecx, edi
         4602fa  call <??0CWnd@@QAE@XZ>
         4602ff  mov [edi], <class CButton>
         460305  lea edi, [esi + 0x98]
         46030b  mov b.[esp + 0x14], 1
         460310  mov ecx, edi
         460312  call <??0CWnd@@QAE@XZ>
         460317  mov [edi], <class CButton>
         46031d  lea edi, [esi + 0xd4]
         460323  mov b.[esp + 0x14], 2
         460328  mov ecx, edi
         46032a  call <??0CWnd@@QAE@XZ>
         46032f  mov [edi], <class CButton>
         460335  lea edi, [esi + 0x110]
         46033b  mov b.[esp + 0x14], 3
         460340  mov ecx, edi
         460342  call <??0CWnd@@QAE@XZ>
         460347  mov ecx, [esp + 0xc]
         46034b  mov [edi], <class CButton>
         460351  mov [esi], <SIZE 0x188>
         460357  mov eax, esi
         460359  pop edi
         46035a  pop esi
         46035b  mov fs:[0], ecx
         460362  add esp, 0x10
         460365  ret 4
