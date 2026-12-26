; void CGrachtenApp::HandleOptionsChoice(int p_choice)
=== B 408020 (A 0x407940 ('void CGrachtenApp::HandleOptionsChoice(int p_choice)', 'game/grachtenapp.cpp', 'FUNCTION'))
         408020  push esi
         408021  mov esi, ecx
         408023  push edi
         408024  push '\\DeSchippersVanDeKameleon.cfg'
         408029  lea ecx, [esi + 0xf8]
         40802f  call <bool CGameConfig::Save>
         408034  mov eax, [esi + 0xe8]
         40803a  lea edi, [esi + 0xe4]
         408040  test eax, eax
         408042  je L408068
         408044  mov ecx, [edi + 8]
         408047  sub ecx, eax
         408049  test ecx, 0xfffffffc
         40804f  je L408068
         408051  mov ecx, edi
         408053  call <void CHighScores::Sort>
         408058  push edi
         408059  push 0
         40805b  push '\\highscore.iff'
         408060  call <bool SaveHighScores>
         408065  add esp, 0xc
L408068: 408068  mov eax, [esi + 0xd8]
         40806e  lea edi, [esi + 0xd4]
         408074  test eax, eax
         408076  je L408095
         408078  mov edx, [edi + 8]
         40807b  sub edx, eax
         40807d  test edx, 0xffffffe0
         408083  je L408095
         408085  push edi
         408086  push 0
         408088  push '\\profile.iff'
         40808d  call <bool SaveProfiles>
         408092  add esp, 0xc
L408095: 408095  mov eax, [esp + 0xc]
         408099  add eax, -0x1b
         40809c  cmp eax, 8
         40809f  ja L408273
         4080a5  jmp [eax*4 + L408278]
         4080ac  push 1
         4080ae  mov ecx, esi
         4080b0  call <void CGrachtenApp::OpenScreen>
         4080b5  pop edi
         4080b6  pop esi
         4080b7  ret 4
         4080ba  push 0x18
         4080bc  mov ecx, esi
         4080be  call <void CGrachtenApp::OpenScreen>
         4080c3  pop edi
         4080c4  pop esi
         4080c5  ret 4
         4080c8  push 0x1a
         4080ca  mov ecx, esi
         4080cc  call <void CGrachtenApp::OpenScreen>
         4080d1  pop edi
         4080d2  pop esi
         4080d3  ret 4
         4080d6  push 0x1b
         4080d8  mov ecx, esi
         4080da  call <void CGrachtenApp::OpenScreen>
         4080df  pop edi
         4080e0  pop esi
         4080e1  ret 4
         4080e4  mov eax, [esi + 0x134]
         4080ea  test eax, eax
         4080ec  jl L408114
         4080ee  mov edx, [edi + 4]
         4080f1  test edx, edx
         4080f3  jne L4080f9
         4080f5  xor ecx, ecx
         4080f7  jmp L408101
L4080f9: 4080f9  mov ecx, [edi + 8]
         4080fc  sub ecx, edx
         4080fe  sar ecx, 5
L408101: 408101  cmp eax, ecx
         408103  jae L408114
         408105  mov edx, [esi + 0xd8]
         40810b  mov ecx, eax
         40810d  shl ecx, 5
         408110  add ecx, edx
         408112  jmp L408116
L408114: 408114  xor ecx, ecx
L408116: 408116  test eax, eax
         408118  jl L40813e
         40811a  mov edx, [edi + 4]
         40811d  test edx, edx
         40811f  jne L408125
         408121  xor edi, edi
         408123  jmp L40812d
L408125: 408125  mov edi, [edi + 8]
         408128  sub edi, edx
         40812a  sar edi, 5
L40812d: 40812d  cmp eax, edi
         40812f  jae L40813e
         408131  mov edx, [esi + 0xd8]
         408137  shl eax, 5
         40813a  add eax, edx
         40813c  jmp L408140
L40813e: 40813e  xor eax, eax
L408140: 408140  mov dl, b.[ecx + 0xd]
         408143  push 0x17
         408145  test dl, dl
         408147  sete cl
         40814a  mov b.[eax + 0xd], cl
         40814d  mov ecx, esi
         40814f  call <void CGrachtenApp::OpenScreen>
         408154  pop edi
         408155  pop esi
         408156  ret 4
         408159  mov eax, [esi + 0x134]
         40815f  test eax, eax
         408161  jl L408189
         408163  mov edx, [edi + 4]
         408166  test edx, edx
         408168  jne L40816e
         40816a  xor ecx, ecx
         40816c  jmp L408176
L40816e: 40816e  mov ecx, [edi + 8]
         408171  sub ecx, edx
         408173  sar ecx, 5
L408176: 408176  cmp eax, ecx
         408178  jae L408189
         40817a  mov edx, [esi + 0xd8]
         408180  mov ecx, eax
         408182  shl ecx, 5
         408185  add ecx, edx
         408187  jmp L40818b
L408189: 408189  xor ecx, ecx
L40818b: 40818b  test eax, eax
         40818d  jl L4081b3
         40818f  mov edx, [edi + 4]
         408192  test edx, edx
         408194  jne L40819a
         408196  xor edi, edi
         408198  jmp L4081a2
L40819a: 40819a  mov edi, [edi + 8]
         40819d  sub edi, edx
         40819f  sar edi, 5
L4081a2: 4081a2  cmp eax, edi
         4081a4  jae L4081b3
         4081a6  mov edx, [esi + 0xd8]
         4081ac  shl eax, 5
         4081af  add eax, edx
         4081b1  jmp L4081b5
L4081b3: 4081b3  xor eax, eax
L4081b5: 4081b5  mov dl, b.[ecx + 0xe]
         4081b8  push 0x17
         4081ba  test dl, dl
         4081bc  sete dl
         4081bf  mov ecx, esi
         4081c1  mov b.[eax + 0xe], dl
         4081c4  call <void CGrachtenApp::OpenScreen>
         4081c9  pop edi
         4081ca  pop esi
         4081cb  ret 4
         4081ce  push 0x1c
         4081d0  mov ecx, esi
         4081d2  call <void CGrachtenApp::OpenScreen>
         4081d7  pop edi
         4081d8  pop esi
         4081d9  ret 4
         4081dc  push 0x1d
         4081de  mov ecx, esi
         4081e0  call <void CGrachtenApp::OpenScreen>
         4081e5  pop edi
         4081e6  pop esi
         4081e7  ret 4
         4081ea  push 0
         4081ec  mov ecx, esi
         4081ee  call <void CGrachtenApp::OpenScreen>
         4081f3  mov ecx, <CObjectList g_objectList>
         4081f8  call <void CObjectList::Reset>
         4081fd  call <void DeleteGameInfo>
         408202  mov ecx, [esi + 0x160]
         408208  test ecx, ecx
         40820a  je L408212
         40820c  mov eax, [ecx]
         40820e  push 1
         408210  call [eax]
L408212: 408212  mov [esi + 0x160], 0
         40821c  call <void MEShutdown3D>
         408221  call <void MEDeleteAudioManager>
         408226  mov ecx, [<MEMouse* g_mouse>]
         40822c  test ecx, ecx
         40822e  je L408237
         408230  mov edx, [ecx]
         408232  push 0
         408234  call [edx + 0xc]
L408237: 408237  mov ecx, [<MEJoystick* g_joystick>]
         40823d  test ecx, ecx
         40823f  je L408248
         408241  mov eax, [ecx]
         408243  push 0
         408245  call [eax + 0xc]
L408248: 408248  mov ecx, [<MEKeyboard* g_keyboard>]
         40824e  test ecx, ecx
         408250  je L408259
         408252  mov edx, [ecx]
         408254  push 0
         408256  call [edx + 0xc]
L408259: 408259  mov ecx, esi
         40825b  call <bool CGrachtenApp::ShowAdvancedDialog>
         408260  mov ecx, esi
         408262  call <bool CGrachtenApp::Start>
         408267  test al, al
         408269  jne L408273
         40826b  push 0
         40826d  call [<PostQuitMessage>]
L408273: 408273  pop edi
         408274  pop esi
         408275  ret 4
         408278  mov edx, 0xc8004080
         40827d  add b.[eax], 0xd6
         408281  add b.[eax], 0xe4
         408285  add b.[eax], 0x59
         408289  add [eax], L4081ce
         408290  fadd qword ptr [ecx - 0x7e15ffc0]
         408296  inc eax
         408297  .byte 0x00
         408298  lodsb al, b.[esi]
         408299  .byte 0x80
         40829a  inc eax
         40829b  .byte 0x00
