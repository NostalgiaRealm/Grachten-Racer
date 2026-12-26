; BOOL CDetailDlg::OnInitDialog()
=== B 460c80 (A 0x461410 ('BOOL CDetailDlg::OnInitDialog()', 'game/detaildlg.cpp', 'FUNCTION'))
         460c80  push esi
         460c81  push edi
         460c82  mov esi, ecx
         460c84  call <?OnInitDialog@CDialog@@UAEHXZ>
         460c89  push 0x27b6
         460c8e  mov ecx, <CStringTable g_stringTable; // name guessed>
         460c93  call <const char* CStringTable::GetString>
         460c98  push eax
         460c99  mov ecx, esi
         460c9b  call <?SetWindowTextA@CWnd@@QAEXPBD@Z>
         460ca0  push 0x27b9
         460ca5  mov ecx, <CStringTable g_stringTable; // name guessed>
         460caa  call <const char* CStringTable::GetString>
         460caf  push eax
         460cb0  lea ecx, [esi + 0xd4]
         460cb6  call <?SetWindowTextA@CWnd@@QAEXPBD@Z>
         460cbb  push 0x27ba
         460cc0  mov ecx, <CStringTable g_stringTable; // name guessed>
         460cc5  call <const char* CStringTable::GetString>
         460cca  mov edi, [<SendMessageA>]
         460cd0  push eax
         460cd1  mov eax, [esi + 0x21c]
         460cd7  push 0
         460cd9  push 0x143
         460cde  push eax
         460cdf  call edi
         460ce1  push 0x27bb
         460ce6  mov ecx, <CStringTable g_stringTable; // name guessed>
         460ceb  call <const char* CStringTable::GetString>
         460cf0  mov ecx, [esi + 0x21c]
         460cf6  push eax
         460cf7  push 0
         460cf9  push 0x143
         460cfe  push ecx
         460cff  call edi
         460d01  push 0x27bc
         460d06  mov ecx, <CStringTable g_stringTable; // name guessed>
         460d0b  call <const char* CStringTable::GetString>
         460d10  mov edx, [esi + 0x21c]
         460d16  push eax
         460d17  push 0
         460d19  push 0x143
         460d1e  push edx
         460d1f  call edi
         460d21  push 0x27bd
         460d26  mov ecx, <CStringTable g_stringTable; // name guessed>
         460d2b  call <const char* CStringTable::GetString>
         460d30  push eax
         460d31  lea ecx, [esi + 0x14c]
         460d37  call <?SetWindowTextA@CWnd@@QAEXPBD@Z>
         460d3c  push 0x27be
         460d41  mov ecx, <CStringTable g_stringTable; // name guessed>
         460d46  call <const char* CStringTable::GetString>
         460d4b  push eax
         460d4c  mov eax, [esi + 0x258]
         460d52  push 0
         460d54  push 0x143
         460d59  push eax
         460d5a  call edi
         460d5c  push 0x27bf
         460d61  mov ecx, <CStringTable g_stringTable; // name guessed>
         460d66  call <const char* CStringTable::GetString>
         460d6b  mov ecx, [esi + 0x258]
         460d71  push eax
         460d72  push 0
         460d74  push 0x143
         460d79  push ecx
         460d7a  call edi
         460d7c  push 0x27c0
         460d81  mov ecx, <CStringTable g_stringTable; // name guessed>
         460d86  call <const char* CStringTable::GetString>
         460d8b  mov edx, [esi + 0x258]
         460d91  push eax
         460d92  push 0
         460d94  push 0x143
         460d99  push edx
         460d9a  call edi
         460d9c  push 0x27c1
         460da1  mov ecx, <CStringTable g_stringTable; // name guessed>
         460da6  call <const char* CStringTable::GetString>
         460dab  push eax
         460dac  mov eax, [esi + 0x258]
         460db2  push 0
         460db4  push 0x143
         460db9  push eax
         460dba  call edi
         460dbc  push 0x27c2
         460dc1  mov ecx, <CStringTable g_stringTable; // name guessed>
         460dc6  call <const char* CStringTable::GetString>
         460dcb  push eax
         460dcc  lea ecx, [esi + 0x110]
         460dd2  call <?SetWindowTextA@CWnd@@QAEXPBD@Z>
         460dd7  push 0x27c3
         460ddc  mov ecx, <CStringTable g_stringTable; // name guessed>
         460de1  call <const char* CStringTable::GetString>
         460de6  mov ecx, [esi + 0x294]
         460dec  push eax
         460ded  push 0
         460def  push 0x143
         460df4  push ecx
         460df5  call edi
         460df7  push 0x27c4
         460dfc  mov ecx, <CStringTable g_stringTable; // name guessed>
         460e01  call <const char* CStringTable::GetString>
         460e06  mov edx, [esi + 0x294]
         460e0c  push eax
         460e0d  push 0
         460e0f  push 0x143
         460e14  push edx
         460e15  call edi
         460e17  push 0x27c5
         460e1c  mov ecx, <CStringTable g_stringTable; // name guessed>
         460e21  call <const char* CStringTable::GetString>
         460e26  push eax
         460e27  mov eax, [esi + 0x294]
         460e2d  push 0
         460e2f  push 0x143
         460e34  push eax
         460e35  call edi
         460e37  push 0x27c6
         460e3c  mov ecx, <CStringTable g_stringTable; // name guessed>
         460e41  call <const char* CStringTable::GetString>
         460e46  push eax
         460e47  lea ecx, [esi + 0x98]
         460e4d  call <?SetWindowTextA@CWnd@@QAEXPBD@Z>
         460e52  push 0x27c7
         460e57  mov ecx, <CStringTable g_stringTable; // name guessed>
         460e5c  call <const char* CStringTable::GetString>
         460e61  mov ecx, [esi + 0x2d0]
         460e67  push eax
         460e68  push 0
         460e6a  push 0x143
         460e6f  push ecx
         460e70  call edi
         460e72  push 0x27c8
         460e77  mov ecx, <CStringTable g_stringTable; // name guessed>
         460e7c  call <const char* CStringTable::GetString>
         460e81  mov edx, [esi + 0x2d0]
         460e87  push eax
         460e88  push 0
         460e8a  push 0x143
         460e8f  push edx
         460e90  call edi
         460e92  push 0x27c9
         460e97  mov ecx, <CStringTable g_stringTable; // name guessed>
         460e9c  call <const char* CStringTable::GetString>
         460ea1  push eax
         460ea2  mov eax, [esi + 0x2d0]
         460ea8  push 0
         460eaa  push 0x143
         460eaf  push eax
         460eb0  call edi
         460eb2  push 0x27ca
         460eb7  mov ecx, <CStringTable g_stringTable; // name guessed>
         460ebc  call <const char* CStringTable::GetString>
         460ec1  mov ecx, [esi + 0x2d0]
         460ec7  push eax
         460ec8  push 0
         460eca  push 0x143
         460ecf  push ecx
         460ed0  call edi
         460ed2  push 0x27cb
         460ed7  mov ecx, <CStringTable g_stringTable; // name guessed>
         460edc  call <const char* CStringTable::GetString>
         460ee1  push eax
         460ee2  lea ecx, [esi + 0x5c]
         460ee5  call <?SetWindowTextA@CWnd@@QAEXPBD@Z>
         460eea  push 0x27cc
         460eef  mov ecx, <CStringTable g_stringTable; // name guessed>
         460ef4  call <const char* CStringTable::GetString>
         460ef9  mov edx, [esi + 0x30c]
         460eff  push eax
         460f00  push 0
         460f02  push 0x143
         460f07  push edx
         460f08  call edi
         460f0a  push 0x27cd
         460f0f  mov ecx, <CStringTable g_stringTable; // name guessed>
         460f14  call <const char* CStringTable::GetString>
         460f19  push eax
         460f1a  mov eax, [esi + 0x30c]
         460f20  push 0
         460f22  push 0x143
         460f27  push eax
         460f28  call edi
         460f2a  push 0x27ce
         460f2f  mov ecx, <CStringTable g_stringTable; // name guessed>
         460f34  call <const char* CStringTable::GetString>
         460f39  mov ecx, [esi + 0x30c]
         460f3f  push eax
         460f40  push 0
         460f42  push 0x143
         460f47  push ecx
         460f48  call edi
         460f4a  push 0
         460f4c  mov ecx, <CStringTable g_stringTable; // name guessed>
         460f51  call <const char* CStringTable::GetString>
         460f56  push eax
         460f57  lea ecx, [esi + 0x188]
         460f5d  call <?SetWindowTextA@CWnd@@QAEXPBD@Z>
         460f62  push 1
         460f64  mov ecx, <CStringTable g_stringTable; // name guessed>
         460f69  call <const char* CStringTable::GetString>
         460f6e  push eax
         460f6f  lea ecx, [esi + 0x1c4]
         460f75  call <?SetWindowTextA@CWnd@@QAEXPBD@Z>
         460f7a  mov ecx, <a51ffa8>
         460f7f  call <int CGameConfig::GetSceneryDetail>
         460f84  cmp eax, 4
         460f87  ja L460fcc
         460f89  jmp [eax*4 + L461078]
         460f90  push 0
         460f92  push 0
         460f94  jmp L460fbe
         460f96  mov eax, [esi + 0x258]
         460f9c  push 0
         460f9e  push 1
         460fa0  push 0x14e
         460fa5  push eax
         460fa6  jmp L460fca
         460fa8  mov ecx, [esi + 0x258]
         460fae  push 0
         460fb0  push 2
         460fb2  push 0x14e
         460fb7  push ecx
         460fb8  jmp L460fca
         460fba  push 0
         460fbc  push 3
L460fbe: 460fbe  mov edx, [esi + 0x258]
         460fc4  push 0x14e
         460fc9  push edx
L460fca: 460fca  call edi
L460fcc: 460fcc  mov ecx, <a51ffa8>
         460fd1  call <int CGameConfig::GetViewDistance>
         460fd6  push 0
         460fd8  push eax
         460fd9  mov eax, [esi + 0x2d0]
         460fdf  push 0x14e
         460fe4  push eax
         460fe5  call edi
         460fe7  mov ecx, <a51ffa8>
         460fec  call <int CGameConfig::GetWaterDetail>
         460ff1  mov ecx, [esi + 0x30c]
         460ff7  push 0
         460ff9  push eax
         460ffa  push 0x14e
         460fff  push ecx
         461000  call edi
         461002  mov ecx, <a51ffa8>
         461007  call <int CGameConfig::GetTextureDetail>
         46100c  mov edx, [esi + 0x21c]
         461012  push 0
         461014  push eax
         461015  push 0x14e
         46101a  push edx
         46101b  call edi
         46101d  mov ecx, <a51ffa8>
         461022  call <bool MEDisplayConfig::IsSoftwareMode>
         461027  test al, al
         461029  je L461052
         46102b  mov eax, [esi + 0x294]
         461031  push 0
         461033  push 0
         461035  push 0x14e
         46103a  push eax
         46103b  call edi
         46103d  push 0
         46103f  lea ecx, [esi + 0x278]
         461045  call <?EnableWindow@CWnd@@QAEHH@Z>
         46104a  pop edi
         46104b  mov eax, 1
         461050  pop esi
         461051  ret
L461052: 461052  mov ecx, <a51ffa8>
         461057  call <int CGameConfig::GetEffects>
         46105c  mov ecx, [esi + 0x294]
         461062  push 0
         461064  push eax
         461065  push 0x14e
         46106a  push ecx
         46106b  call edi
         46106d  pop edi
         46106e  mov eax, 1
         461073  pop esi
         461074  ret
         461075  lea ecx, [ecx]
         461078  xchg esi, eax
         461079  cmovbe eax, [eax]
         46107c  test al, 0xf
         46107e  inc esi
         46107f  add b.[edx - 0x33ffb9f1], bh
         461085  cmovbe eax, [eax]
         461088  nop
         461089  cmovbe eax, [eax]
