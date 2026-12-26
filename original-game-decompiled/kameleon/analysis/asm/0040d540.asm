; CMainWindow::CMainWindow()
=== B 40d540 (A 0x40ca60 ('CMainWindow::CMainWindow()', 'game/mainwindow.cpp', 'FUNCTION'))
         40d540  push -1
         40d542  push <b4e4800>
         40d547  mov eax, fs:[0]
         40d54d  push eax
         40d54e  mov fs:[0], esp
         40d555  sub esp, 0x18
         40d558  push ebx
         40d559  push ebp
         40d55a  push esi
         40d55b  mov esi, ecx
         40d55d  push edi
         40d55e  mov [esp + 0x14], esi
         40d562  call <??0CFrameWnd@@QAE@XZ>
         40d567  mov eax, 0x32
         40d56c  xor ebx, ebx
         40d56e  mov [esp + 0x20], eax
         40d572  mov [esp + 0x24], eax
         40d576  lea eax, [esp + 0x10]
         40d57a  mov ecx, <CGrachtenApp theApp>
         40d57f  push eax
         40d580  mov [esp + 0x34], ebx
         40d584  mov [esi], <class CMainWindow : public CFrameWnd {>
         40d58a  mov [esp + 0x1c], ebx
         40d58e  mov [esp + 0x20], ebx
         40d592  call <b405550>
         40d597  mov eax, [eax]
         40d599  push ebx
         40d59a  push ebx
         40d59b  lea ecx, [esp + 0x20]
         40d59f  push ebx
         40d5a0  push ecx
         40d5a1  push 0xa0000
         40d5a6  push eax
         40d5a7  push ebx
         40d5a8  push ebx
         40d5a9  push 0x7f00
         40d5ae  push ebx
         40d5af  mov b.[esp + 0x58], 1
         40d5b4  call [<LoadCursorA>]
         40d5ba  push eax
         40d5bb  push ebx
         40d5bc  call <?AfxRegisterWndClass@@YGPBDIPAUHICON__@@PAUHBRUSH__@@0@Z>
         40d5c1  push eax
         40d5c2  push 0x300
         40d5c7  mov ecx, esi
         40d5c9  call <?CreateEx@CWnd@@QAEHKPBD0KABUtagRECT@@PAV1@IPAX@Z>
         40d5ce  lea ecx, [esp + 0x10]
         40d5d2  mov b.[esp + 0x30], bl
         40d5d6  call <??1CString@@QAE@XZ>
         40d5db  call <?AfxGetModuleState@@YGPAVAFX_MODULE_STATE@@XZ>
         40d5e0  mov eax, [eax + 0xc]
         40d5e3  push 0x65
         40d5e5  push eax
         40d5e6  call [<LoadIconA>]
         40d5ec  mov edx, [esi + 0x1c]
         40d5ef  push eax
         40d5f0  push 1
         40d5f2  push 0x80
         40d5f7  push edx
         40d5f8  call [<SendMessageA>]
         40d5fe  push ebx
         40d5ff  mov ebx, [<GetSystemMetrics>]
         40d605  call ebx
         40d607  push 1
         40d609  mov edi, eax
         40d60b  call ebx
         40d60d  mov ebp, eax
         40d60f  mov eax, [<a51ffac>]
         40d614  cmp edi, eax
         40d616  mov [esp + 0x10], edi
         40d61a  jl L40d620
         40d61c  mov [esp + 0x10], eax
L40d620: 40d620  mov ebx, [<a51ffb0>]
         40d626  cmp ebp, ebx
         40d628  jge L40d62c
         40d62a  mov ebx, ebp
L40d62c: 40d62c  mov edx, [esp + 0x10]
         40d630  mov eax, edi
         40d632  sub eax, edx
         40d634  push 1
         40d636  cdq
         40d637  sub eax, edx
         40d639  mov ecx, eax
         40d63b  mov eax, ebp
         40d63d  sub eax, ebx
         40d63f  cdq
         40d640  sub eax, edx
         40d642  mov edx, [esp + 0x14]
         40d646  sar eax, 1
         40d648  sar ecx, 1
         40d64a  lea edi, [eax + ebx]
         40d64d  add edx, ecx
         40d64f  sub edi, eax
         40d651  sub edx, ecx
         40d653  push edi
         40d654  push edx
         40d655  push eax
         40d656  push ecx
         40d657  mov ecx, esi
         40d659  call <?MoveWindow@CWnd@@QAEXHHHHH@Z>
         40d65e  mov ecx, [esp + 0x28]
         40d662  mov eax, esi
         40d664  pop edi
         40d665  pop esi
         40d666  pop ebp
         40d667  pop ebx
         40d668  mov fs:[0], ecx
         40d66f  add esp, 0x24
         40d672  ret
