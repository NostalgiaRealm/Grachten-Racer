; bool CGrachtenApp::ShowAdvancedDialog()
=== B 405ff0 (A 0x4059e0 ('bool CGrachtenApp::ShowAdvancedDialog()', 'game/grachtenapp.cpp', 'FUNCTION'))
         405ff0  push -1
         405ff2  push <b4e4142>
         405ff7  mov eax, fs:[0]
         405ffd  push eax
         405ffe  mov fs:[0], esp
         406005  sub esp, 0x1f4
         40600b  push ebx
         40600c  push esi
         40600d  mov esi, ecx
         40600f  push edi
         406010  push 2
         406012  mov ecx, [esi + 0x1c]
         406015  call <?ShowWindow@CWnd@@QAEHH@Z>
         40601a  mov eax, [esi + 0x1c]
         40601d  lea ecx, [esp + 0xb4]
         406024  push eax
         406025  call <CAdvancedDlg::CAdvancedDlg>
         40602a  lea ecx, [esp + 0xb4]
         406031  mov [esp + 0x208], 0
         40603c  call <?DoModal@CDialog@@UAEHXZ>
         406041  lea edi, [esi + 0xf8]
         406047  cmp eax, 1
         40604a  mov ecx, edi
         40604c  sete bl
         40604f  call <void CGameConfig::UpdateAPI>
         406054  push '\\DeSchippersVanDeKameleon.cfg'
         406059  mov ecx, edi
         40605b  call <bool CGameConfig::Save>
         406060  mov eax, [esi + 0xe8]
         406066  lea edi, [esi + 0xe4]
         40606c  test eax, eax
         40606e  je L4060cc
         406070  mov ecx, [edi + 8]
         406073  sub ecx, eax
         406075  test ecx, 0xfffffffc
         40607b  je L4060cc
         40607d  mov ecx, edi
         40607f  call <void CHighScores::Sort>
         406084  push 1
         406086  push 0
         406088  push '\\highscore.iff'
         40608d  lea ecx, [esp + 0x18]
         406091  call <MEIFFOStream::MEIFFOStream>
         406096  mov edx, [esp + 0xc]
         40609a  mov b.[esp + 0x208], 1
         4060a2  mov eax, [edx + 4]
         4060a5  mov ecx, [esp + eax + 0x10]
         4060a9  test ecx, ecx
         4060ab  jne L4060bb
         4060ad  lea ecx, [esp + 0xc]
         4060b1  push edi
         4060b2  push ecx
         4060b3  call <void WriteHighScores>
         4060b8  add esp, 8
L4060bb: 4060bb  lea ecx, [esp + 0xc]
         4060bf  mov b.[esp + 0x208], 0
         4060c7  call <??_DMEIFFOStream@@QAEXXZ>
L4060cc: 4060cc  lea edi, [esi + 0xd4]
         4060d2  mov ecx, edi
         4060d4  call <?size@?$vector@UCProfile@@V?$allocator@UCProfile@@@std@@@std@@QBEIXZ>
         4060d9  test eax, eax
         4060db  je L4060ed
         4060dd  push edi
         4060de  push 0
         4060e0  push '\\profile.iff'
         4060e5  call <bool SaveProfiles>
         4060ea  add esp, 0xc
L4060ed: 4060ed  mov edx, [esi + 0x74]
         4060f0  mov ecx, [esi + 0x1c]
         4060f3  push edx
         4060f4  call <?ShowWindow@CWnd@@QAEHH@Z>
         4060f9  mov esi, [esi + 0x1c]
         4060fc  mov eax, [esi + 0x1c]
         4060ff  push eax
         406100  call [<UpdateWindow>]
         406106  lea ecx, [esp + 0x1c4]
         40610d  mov [esp + 0x208], 5
         406118  call <??1CButton@@UAE@XZ>
         40611d  lea ecx, [esp + 0x188]
         406124  mov b.[esp + 0x208], 4
         40612c  call <??1CButton@@UAE@XZ>
         406131  lea ecx, [esp + 0x14c]
         406138  mov b.[esp + 0x208], 3
         406140  call <??1CButton@@UAE@XZ>
         406145  lea ecx, [esp + 0x110]
         40614c  mov b.[esp + 0x208], 2
         406154  call <??1CButton@@UAE@XZ>
         406159  lea ecx, [esp + 0xb4]
         406160  mov [esp + 0x208], 0xffffffff
         40616b  call <??1CDialog@@UAE@XZ>
         406170  mov ecx, [esp + 0x200]
         406177  pop edi
         406178  mov al, bl
         40617a  pop esi
         40617b  pop ebx
         40617c  mov fs:[0], ecx
         406183  add esp, 0x200
         406189  ret
