; Check.exe: address-labelled disassembly made by scripts/make_program_listing.py (capstone).
; Names are ours unless functions.tsv says otherwise. The library code is left out: see functions.tsv.

; ---- CCheckApp_GetMessageMap  0x00401000, 6 bytes, reached through the table entry at 0x0040f3c0
00401000  mov     eax, 0x40f360
00401005  ret     

; ---- CCheckApp_ctor  0x00401010, 20 bytes
00401010  push    esi
00401011  mov     esi, ecx
00401013  push    0
00401015  call    0x40c49f   ; sub_0040c49f
0040101a  mov     dword ptr [esi], 0x40f398
00401020  mov     eax, esi
00401022  pop     esi
00401023  ret     

; ---- sub_00401030  0x00401030, 30 bytes
00401030  push    esi
00401031  mov     esi, ecx
00401033  call    0x401050   ; sub_00401050
00401038  test    byte ptr [esp + 8], 1
0040103d  je      0x401048
0040103f  push    esi
00401040  call    0x408474   ; sub_00408474
00401045  add     esp, 4
00401048  mov     eax, esi
0040104a  pop     esi
0040104b  ret     4

; ---- sub_00401050  0x00401050, 5 bytes
00401050  jmp     0x40c5e9   ; sub_0040c5e9

; ---- sub_00401060  0x00401060, 10 bytes, reached through the table entry at 0x0041303c
00401060  call    0x401070   ; sub_00401070
00401065  jmp     0x401080   ; sub_00401080

; ---- sub_00401070  0x00401070, 10 bytes
00401070  mov     ecx, 0x415fb0
00401075  jmp     0x401010   ; CCheckApp_ctor

; ---- sub_00401080  0x00401080, 26 bytes
00401080  push    0x401090
00401085  call    0x401999   ; sub_00401999
0040108a  pop     ecx
0040108b  ret     
0040108c  nop     
0040108d  nop     
0040108e  nop     
0040108f  nop     
00401090  mov     ecx, 0x415fb0
00401095  jmp     0x401050   ; sub_00401050

; ---- CCheckApp_InitInstance  0x004010a0, 175 bytes, reached through the table entry at 0x0040f3e8
004010a0  sub     esp, 0x10c
004010a6  lea     eax, [esp]
004010aa  push    edi
004010ab  xor     edi, edi
004010ad  push    eax
004010ae  push    0x20019
004010b3  push    edi
004010b4  push    0x4130b8   ; 'Software\\Davilex\\Grachtenracer\\1\\NL'
004010b9  push    0x80000002
004010be  call    dword ptr [0x40f004]   ; ADVAPI32.dll!RegOpenKeyExA
004010c4  test    eax, eax
004010c6  jne     0x40112b
004010c8  mov     edx, dword ptr [esp + 4]
004010cc  push    esi
004010cd  mov     esi, dword ptr [0x40f000]   ; ADVAPI32.dll!RegQueryValueExA
004010d3  push    eax
004010d4  lea     ecx, [esp + 0x10]
004010d8  push    eax
004010d9  push    ecx
004010da  push    eax
004010db  push    0x4130ac   ; 'ProgramFile'
004010e0  push    edx
004010e1  call    esi
004010e3  test    eax, eax
004010e5  jne     0x40111b
004010e7  cmp     dword ptr [esp + 0xc], 1
004010ec  jne     0x40111b
004010ee  lea     eax, [esp + 0x10]
004010f2  lea     ecx, [esp + 0x14]
004010f6  push    eax
004010f7  mov     eax, dword ptr [esp + 0xc]
004010fb  lea     edx, [esp + 0x10]
004010ff  push    ecx
00401100  push    edx
00401101  push    edi
00401102  push    0x4130ac   ; 'ProgramFile'
00401107  push    eax
00401108  mov     dword ptr [esp + 0x28], 0xff
00401110  call    esi
00401112  test    eax, eax
00401114  jne     0x40111b
00401116  mov     edi, 1
0040111b  mov     ecx, dword ptr [esp + 8]
0040111f  push    ecx
00401120  call    dword ptr [0x40f008]   ; ADVAPI32.dll!RegCloseKey
00401126  test    edi, edi
00401128  pop     esi
00401129  jne     0x401145
0040112b  push    1
0040112d  push    0
0040112f  push    0
00401131  push    0x4130a0   ; 'Setup.exe'
00401136  push    0
00401138  call    dword ptr [0x40f340]   ; USER32.dll!GetDesktopWindow
0040113e  push    eax
0040113f  call    dword ptr [0x40f1d4]   ; SHELL32.dll!ShellExecuteA
00401145  xor     eax, eax
00401147  pop     edi
00401148  add     esp, 0x10c
0040114e  ret     

; ---- CCheckDlg_Unused_Ret  0x00401150, 3 bytes, reached through the table entry at 0x0040f3a0
00401150  ret     4

; ---- CCheckDlg_OnPaint  0x00401160, 179 bytes, reached through the table entry at 0x0040f454
00401160  sub     esp, 0x64
00401163  push    esi
00401164  mov     esi, ecx
00401166  mov     eax, dword ptr [esi + 0x1c]
00401169  push    eax
0040116a  call    dword ptr [0x40f328]   ; USER32.dll!IsIconic
00401170  test    eax, eax
00401172  je      0x401207
00401178  push    ebx
00401179  push    edi
0040117a  push    esi
0040117b  lea     ecx, [esp + 0x20]
0040117f  call    0x40bbbf   ; sub_0040bbbf
00401184  mov     edi, dword ptr [esp + 0x20]
00401188  lea     eax, [esp + 0x1c]
0040118c  mov     ecx, dword ptr [esi + 0x1c]
0040118f  push    0
00401191  neg     eax
00401193  sbb     eax, eax
00401195  and     eax, edi
00401197  push    eax
00401198  push    0x27
0040119a  push    ecx
0040119b  call    dword ptr [0x40f338]   ; USER32.dll!SendMessageA
004011a1  mov     edi, dword ptr [0x40f32c]   ; USER32.dll!GetSystemMetrics
004011a7  push    0xb
004011a9  call    edi
004011ab  push    0xc
004011ad  mov     ebx, eax
004011af  call    edi
004011b1  mov     edi, eax
004011b3  mov     eax, dword ptr [esi + 0x1c]
004011b6  lea     edx, [esp + 0xc]
004011ba  push    edx
004011bb  push    eax
004011bc  call    dword ptr [0x40f330]   ; USER32.dll!GetClientRect
004011c2  mov     ecx, dword ptr [esi + 0x5c]
004011c5  mov     eax, dword ptr [esp + 0x18]
004011c9  push    ecx
004011ca  mov     ecx, dword ptr [esp + 0x14]
004011ce  sub     eax, ecx
004011d0  sub     eax, edi
004011d2  inc     eax
004011d3  cdq     
004011d4  sub     eax, edx
004011d6  mov     edx, dword ptr [esp + 0x10]
004011da  sar     eax, 1
004011dc  push    eax
004011dd  mov     eax, dword ptr [esp + 0x1c]
004011e1  sub     eax, edx
004011e3  sub     eax, ebx
004011e5  inc     eax
004011e6  cdq     
004011e7  sub     eax, edx
004011e9  mov     edx, dword ptr [esp + 0x28]
004011ed  sar     eax, 1
004011ef  push    eax
004011f0  push    edx
004011f1  call    dword ptr [0x40f334]   ; USER32.dll!DrawIcon
004011f7  lea     ecx, [esp + 0x1c]
004011fb  call    0x40bc31   ; ~CPaintDC
00401200  pop     edi
00401201  pop     ebx
00401202  pop     esi
00401203  add     esp, 0x64
00401206  ret     
00401207  mov     ecx, esi
00401209  call    0x4089c6   ; sub_004089c6
0040120e  pop     esi
0040120f  add     esp, 0x64
00401212  ret     

; ---- CCheckDlg_OnQueryDragIcon  0x00401220, 4 bytes, reached through the table entry at 0x0040f46c
00401220  mov     eax, dword ptr [ecx + 0x5c]
00401223  ret     

; ---- Wnd_Enable  0x00401230, 13 bytes, reached through the table entry at 0x0040fcf8
00401230  mov     eax, dword ptr [ecx + 0x1c]
00401233  push    0
00401235  push    eax
00401236  call    dword ptr [0x40f324]   ; USER32.dll!EnableWindow
0040123c  ret     

; ---- Wnd_Disable  0x00401240, 13 bytes, reached through the table entry at 0x0040fcfc
00401240  mov     eax, dword ptr [ecx + 0x1c]
00401243  push    1
00401245  push    eax
00401246  call    dword ptr [0x40f324]   ; USER32.dll!EnableWindow
0040124c  ret     
