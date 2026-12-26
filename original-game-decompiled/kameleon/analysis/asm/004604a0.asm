; void CAdvancedDlg::OnSound()
=== B 4604a0 (A None None)
         4604a0  push 0x3fd
         4604a5  call <?GetDlgItem@CWnd@@QBEPAV1@H@Z>
         4604aa  mov eax, [eax + 0x1c]
         4604ad  push 0
         4604af  push 0
         4604b1  push 0xf0
         4604b6  push eax
         4604b7  call [<SendMessageA>]
         4604bd  dec eax
         4604be  neg eax
         4604c0  sbb eax, eax
         4604c2  inc eax
         4604c3  mov [<a51ffd4>], eax
         4604c8  ret
