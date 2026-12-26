; void CDetailDlg::OnOK()
=== B 461090 (A 0x461800 ('void CDetailDlg::OnOK()', 'game/detaildlg.cpp', 'FUNCTION'))
         461090  push esi
         461091  mov esi, ecx
         461093  push edi
         461094  mov edi, [<SendMessageA>]
         46109a  mov eax, [esi + 0x258]
         4610a0  push 0
         4610a2  push 0
         4610a4  push 0x147
         4610a9  push eax
         4610aa  call edi
         4610ac  cmp eax, 3
         4610af  ja L4610d0
         4610b1  jmp [eax*4 + L461150]
         4610b8  push 4
         4610ba  jmp L4610c6
         4610bc  push 0
         4610be  jmp L4610c6
         4610c0  push 1
         4610c2  jmp L4610c6
         4610c4  push 2
L4610c6: 4610c6  mov ecx, <a51ffa8>
         4610cb  call <void CGameConfig::SetSceneryDetail>
L4610d0: 4610d0  mov ecx, [esi + 0x294]
         4610d6  push 0
         4610d8  push 0
         4610da  push 0x147
         4610df  push ecx
         4610e0  call edi
         4610e2  push eax
         4610e3  mov ecx, <a51ffa8>
         4610e8  call <void CGameConfig::SetEffects>
         4610ed  mov edx, [esi + 0x2d0]
         4610f3  push 0
         4610f5  push 0
         4610f7  push 0x147
         4610fc  push edx
         4610fd  call edi
         4610ff  push eax
         461100  mov ecx, <a51ffa8>
         461105  call <void CGameConfig::SetViewDistance>
         46110a  mov eax, [esi + 0x30c]
         461110  push 0
         461112  push 0
         461114  push 0x147
         461119  push eax
         46111a  call edi
         46111c  push eax
         46111d  mov ecx, <a51ffa8>
         461122  call <void CGameConfig::SetWaterDetail>
         461127  mov ecx, [esi + 0x21c]
         46112d  push 0
         46112f  push 0
         461131  push 0x147
         461136  push ecx
         461137  call edi
         461139  push eax
         46113a  mov ecx, <a51ffa8>
         46113f  call <void CGameConfig::SetTextureDetail>
         461144  mov ecx, esi
         461146  call <?OnOK@CDialog@@MAEXXZ>
         46114b  pop edi
         46114c  pop esi
         46114d  ret
         46114e  mov edi, edi
         461150  mov eax, 0xbc004610
         461155  adc b.[esi], al
         461158  rcl b.[eax], 0x46
         46115b  add ah, al
         46115d  adc b.[esi], al
