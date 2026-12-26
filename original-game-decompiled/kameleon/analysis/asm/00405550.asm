; CString CGrachtenApp::GetTitle()
=== B 405550 (A None None)
         405550  push ecx
         405551  push esi
         405552  mov esi, [esp + 0xc]
         405556  push 'DeSchippersVanDeKameleon'
         40555b  mov ecx, esi
         40555d  mov [esp + 8], 0
         405565  call <??0CString@@QAE@PBD@Z>
         40556a  mov eax, esi
         40556c  pop esi
         40556d  pop ecx
         40556e  ret 4
