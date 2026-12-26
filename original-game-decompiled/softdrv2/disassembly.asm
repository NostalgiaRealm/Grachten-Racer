; softdrv2.dll: address-labelled disassembly made by scripts/make_program_listing.py (capstone).
; Names are ours unless functions.tsv says otherwise. The library code is left out: see functions.tsv.

; ---- Cpu_HasMMX  0x10001000, 66 bytes
10001000  push    ebx
10001001  xor     eax, eax
10001003  push    esi
10001004  push    edi
10001005  mov     dword ptr [0x10021030], eax
1000100a  mov     dword ptr [0x10021034], eax
1000100f  pushal  
10001010  pushfd  
10001011  pop     eax
10001012  mov     ebx, eax
10001014  xor     eax, 0x200000
10001019  push    eax
1000101a  popfd   
1000101b  xor     eax, ebx
1000101d  je      0x1000103d
1000101f  mov     eax, 1
10001024  mov     dword ptr [0x10021030], eax
10001029  cpuid   
1000102b  test    edx, 0x10
10001031  je      0x1000103d
10001033  mov     dword ptr [0x10021034], 1
1000103d  popal   
1000103e  pop     edi
1000103f  pop     esi
10001040  pop     ebx
10001041  ret     

; ---- Cpu_Has3DNow  0x10001050, 91 bytes
10001050  sub     esp, 0x10
10001053  lea     eax, [esp]
10001057  push    eax
10001058  push    0
1000105a  call    0x100011b0   ; Cpu_IdAll
1000105f  push    0xc
10001061  lea     ecx, [esp + 0xc]
10001065  push    0x10021038   ; 'AuthenticAMD'
1000106a  push    ecx
1000106b  call    0x100187f0   ; _strncmp
10001070  add     esp, 0x14
10001073  test    eax, eax
10001075  jne     0x100010a5
10001077  push    0x80000000
1000107c  call    0x100010b0   ; Cpu_IdEax
10001081  add     esp, 4
10001084  test    eax, eax
10001086  je      0x100010a5
10001088  push    0x80000001
1000108d  call    0x10001130   ; Cpu_IdEdx
10001092  add     esp, 4
10001095  test    eax, 0x800000
1000109a  je      0x100010a5
1000109c  mov     eax, 1
100010a1  add     esp, 0x10
100010a4  ret     
100010a5  xor     eax, eax
100010a7  add     esp, 0x10
100010aa  ret     

; ---- Cpu_IdEax  0x100010b0, 126 bytes
100010b0  push    ebp
100010b1  mov     ebp, esp
100010b3  push    -1
100010b5  push    0x10020130
100010ba  push    0x10018920
100010bf  mov     eax, dword ptr fs:[0]
100010c5  push    eax
100010c6  mov     dword ptr fs:[0], esp
100010cd  sub     esp, 0xc
100010d0  push    ebx
100010d1  push    esi
100010d2  push    edi
100010d3  mov     dword ptr [ebp - 0x18], esp
100010d6  call    0x10001000   ; Cpu_HasMMX
100010db  xor     eax, eax
100010dd  cmp     dword ptr [0x10021030], eax
100010e3  je      0x1000111d
100010e5  mov     dword ptr [ebp - 4], eax
100010e8  mov     eax, dword ptr [ebp + 8]
100010eb  cpuid   
100010ed  mov     dword ptr [ebp - 0x1c], eax
100010f0  mov     dword ptr [ebp - 4], 0xffffffff
100010f7  mov     eax, dword ptr [ebp - 0x1c]
100010fa  mov     ecx, dword ptr [ebp - 0x10]
100010fd  mov     dword ptr fs:[0], ecx
10001104  pop     edi
10001105  pop     esi
10001106  pop     ebx
10001107  mov     esp, ebp
10001109  pop     ebp
1000110a  ret     
1000110b  mov     eax, 1
10001110  ret     
10001111  mov     esp, dword ptr [ebp - 0x18]
10001114  xor     eax, eax
10001116  mov     dword ptr [ebp - 4], 0xffffffff
1000111d  mov     ecx, dword ptr [ebp - 0x10]
10001120  mov     dword ptr fs:[0], ecx
10001127  pop     edi
10001128  pop     esi
10001129  pop     ebx
1000112a  mov     esp, ebp
1000112c  pop     ebp
1000112d  ret     

; ---- Cpu_IdEdx  0x10001130, 126 bytes
10001130  push    ebp
10001131  mov     ebp, esp
10001133  push    -1
10001135  push    0x10020140
1000113a  push    0x10018920
1000113f  mov     eax, dword ptr fs:[0]
10001145  push    eax
10001146  mov     dword ptr fs:[0], esp
1000114d  sub     esp, 0xc
10001150  push    ebx
10001151  push    esi
10001152  push    edi
10001153  mov     dword ptr [ebp - 0x18], esp
10001156  call    0x10001000   ; Cpu_HasMMX
1000115b  xor     eax, eax
1000115d  cmp     dword ptr [0x10021030], eax
10001163  je      0x1000119d
10001165  mov     dword ptr [ebp - 4], eax
10001168  mov     eax, dword ptr [ebp + 8]
1000116b  cpuid   
1000116d  mov     dword ptr [ebp - 0x1c], edx
10001170  mov     dword ptr [ebp - 4], 0xffffffff
10001177  mov     eax, dword ptr [ebp - 0x1c]
1000117a  mov     ecx, dword ptr [ebp - 0x10]
1000117d  mov     dword ptr fs:[0], ecx
10001184  pop     edi
10001185  pop     esi
10001186  pop     ebx
10001187  mov     esp, ebp
10001189  pop     ebp
1000118a  ret     
1000118b  mov     eax, 1
10001190  ret     
10001191  mov     esp, dword ptr [ebp - 0x18]
10001194  xor     eax, eax
10001196  mov     dword ptr [ebp - 4], 0xffffffff
1000119d  mov     ecx, dword ptr [ebp - 0x10]
100011a0  mov     dword ptr fs:[0], ecx
100011a7  pop     edi
100011a8  pop     esi
100011a9  pop     ebx
100011aa  mov     esp, ebp
100011ac  pop     ebp
100011ad  ret     

; ---- Cpu_IdAll  0x100011b0, 137 bytes
100011b0  push    ebp
100011b1  mov     ebp, esp
100011b3  push    -1
100011b5  push    0x10020150
100011ba  push    0x10018920
100011bf  mov     eax, dword ptr fs:[0]
100011c5  push    eax
100011c6  mov     dword ptr fs:[0], esp
100011cd  sub     esp, 0xc
100011d0  push    ebx
100011d1  push    esi
100011d2  push    edi
100011d3  mov     dword ptr [ebp - 0x18], esp
100011d6  call    0x10001000   ; Cpu_HasMMX
100011db  xor     eax, eax
100011dd  cmp     dword ptr [0x10021030], eax
100011e3  je      0x10001228
100011e5  mov     dword ptr [ebp - 4], eax
100011e8  mov     eax, dword ptr [ebp + 8]
100011eb  cpuid   
100011ed  mov     dword ptr [ebp - 0x1c], eax
100011f0  mov     eax, dword ptr [ebp + 0xc]
100011f3  mov     dword ptr [eax], ebx
100011f5  mov     dword ptr [eax + 4], edx
100011f8  mov     dword ptr [eax + 8], ecx
100011fb  mov     dword ptr [ebp - 4], 0xffffffff
10001202  mov     eax, dword ptr [ebp - 0x1c]
10001205  mov     ecx, dword ptr [ebp - 0x10]
10001208  mov     dword ptr fs:[0], ecx
1000120f  pop     edi
10001210  pop     esi
10001211  pop     ebx
10001212  mov     esp, ebp
10001214  pop     ebp
10001215  ret     
10001216  mov     eax, 1
1000121b  ret     
1000121c  mov     esp, dword ptr [ebp - 0x18]
1000121f  xor     eax, eax
10001221  mov     dword ptr [ebp - 4], 0xffffffff
10001228  mov     ecx, dword ptr [ebp - 0x10]
1000122b  mov     dword ptr fs:[0], ecx
10001232  pop     edi
10001233  pop     esi
10001234  pop     ebx
10001235  mov     esp, ebp
10001237  pop     ebp
10001238  ret     

; ---- Cpu_DetectMMX  0x10001240, 119 bytes
10001240  sub     esp, 0x10
10001243  lea     eax, [esp]
10001247  push    eax
10001248  push    0
1000124a  call    0x100011b0   ; Cpu_IdAll
1000124f  push    0xc
10001251  lea     ecx, [esp + 0xc]
10001255  push    0x10021038   ; 'AuthenticAMD'
1000125a  push    ecx
1000125b  call    0x100187f0   ; _strncmp
10001260  add     esp, 0x14
10001263  test    eax, eax
10001265  jne     0x1000127f
10001267  push    0x80000000
1000126c  call    0x100010b0   ; Cpu_IdEax
10001271  add     esp, 4
10001274  test    eax, eax
10001276  je      0x100012b1
10001278  push    0x80000001
1000127d  jmp     0x10001299
1000127f  push    0xc
10001281  lea     edx, [esp + 4]
10001285  push    0x10021048   ; 'GenuineIntel'
1000128a  push    edx
1000128b  call    0x100187f0   ; _strncmp
10001290  add     esp, 0xc
10001293  test    eax, eax
10001295  jne     0x100012b1
10001297  push    1
10001299  call    0x10001130   ; Cpu_IdEdx
1000129e  add     esp, 4
100012a1  test    eax, 0x800000
100012a6  je      0x100012b1
100012a8  mov     eax, 1
100012ad  add     esp, 0x10
100012b0  ret     
100012b1  xor     eax, eax
100012b3  add     esp, 0x10
100012b6  ret     

; ---- DDrawDisplay_GetInfo  0x100012c0, 41 bytes
100012c0  mov     eax, dword ptr [esp + 4]
100012c4  mov     edx, dword ptr [esp + 8]
100012c8  mov     ecx, dword ptr [eax + 0x14]
100012cb  mov     dword ptr [edx], ecx
100012cd  mov     edx, dword ptr [esp + 0xc]
100012d1  mov     ecx, dword ptr [eax + 0x18]
100012d4  mov     dword ptr [edx], ecx
100012d6  mov     edx, dword ptr [esp + 0x10]
100012da  mov     ecx, dword ptr [eax + 0x1c]
100012dd  mov     dword ptr [edx], ecx
100012df  mov     ecx, dword ptr [esp + 0x14]
100012e3  mov     eax, dword ptr [eax + 0x20]
100012e6  mov     dword ptr [ecx], eax
100012e8  ret     

; ---- DDrawDisplay_Destroy  0x100012f0, 93 bytes
100012f0  push    ebx
100012f1  mov     ebx, dword ptr [esp + 8]
100012f5  push    esi
100012f6  mov     esi, dword ptr [ebx]
100012f8  cmp     dword ptr [esi + 0x28], 1
100012fc  jne     0x10001307
100012fe  push    esi
100012ff  call    0x100014d0   ; DDrawDisplay_Unlock
10001304  add     esp, 4
10001307  test    byte ptr [esi + 0x20], 0x40
1000130b  jne     0x1000131a
1000130d  mov     eax, dword ptr [esi + 0xc]
10001310  test    eax, eax
10001312  je      0x10001321
10001314  mov     ecx, dword ptr [eax]
10001316  push    eax
10001317  call    dword ptr [ecx + 8]
1000131a  mov     dword ptr [esi + 0xc], 0
10001321  mov     eax, dword ptr [esi + 8]
10001324  test    eax, eax
10001326  je      0x10001335
10001328  mov     edx, dword ptr [eax]
1000132a  push    eax
1000132b  call    dword ptr [edx + 8]
1000132e  mov     dword ptr [esi + 8], 0
10001335  push    esi
10001336  call    0x10001350   ; DDrawDisplay_ReleaseDirectDraw
1000133b  push    esi
1000133c  call    0x100189f8   ; sub_100189f8
10001341  add     esp, 8
10001344  mov     dword ptr [ebx], 0
1000134a  pop     esi
1000134b  pop     ebx
1000134c  ret     

; ---- DDrawDisplay_ReleaseDirectDraw  0x10001350, 46 bytes
10001350  push    esi
10001351  mov     esi, dword ptr [esp + 8]
10001355  mov     eax, dword ptr [esi]
10001357  test    eax, eax
10001359  je      0x10001367
1000135b  mov     ecx, dword ptr [eax]
1000135d  push    eax
1000135e  call    dword ptr [ecx + 8]
10001361  mov     dword ptr [esi], 0
10001367  mov     eax, dword ptr [esi + 4]
1000136a  test    eax, eax
1000136c  je      0x1000137c
1000136e  push    eax
1000136f  call    dword ptr [0x1002009c]   ; KERNEL32.dll!FreeLibrary
10001375  mov     dword ptr [esi + 4], 0
1000137c  pop     esi
1000137d  ret     

; ---- DDrawDisplay_Lock  0x10001380, 246 bytes
10001380  sub     esp, 0x8c
10001386  push    esi
10001387  mov     esi, dword ptr [esp + 0x94]
1000138e  mov     eax, dword ptr [esi + 0x10]
10001391  test    eax, eax
10001393  je      0x10001469
10001399  mov     eax, dword ptr [esi + 0x28]
1000139c  test    eax, eax
1000139e  je      0x100013aa
100013a0  xor     eax, eax
100013a2  pop     esi
100013a3  add     esp, 0x8c
100013a9  ret     
100013aa  xor     eax, eax
100013ac  lea     edx, [esp + 0x14]
100013b0  mov     dword ptr [esp + 0x14], eax
100013b4  mov     dword ptr [esp + 0x14], 0x7c
100013bc  mov     dword ptr [esp + 0x18], eax
100013c0  mov     dword ptr [esp + 0x18], 6
100013c8  mov     dword ptr [esp + 0x1c], eax
100013cc  push    edx
100013cd  mov     dword ptr [esp + 0x24], eax
100013d1  mov     eax, dword ptr [esi + 0xc]
100013d4  push    eax
100013d5  mov     ecx, dword ptr [eax]
100013d7  call    dword ptr [ecx + 0x58]
100013da  mov     eax, dword ptr [esp + 0x20]
100013de  mov     ecx, dword ptr [esp + 0x1c]
100013e2  dec     eax
100013e3  dec     ecx
100013e4  mov     dword ptr [esp + 4], 0
100013ec  mov     dword ptr [esp + 8], 0
100013f4  mov     dword ptr [esp + 0xc], eax
100013f8  mov     dword ptr [esp + 0x10], ecx
100013fc  mov     eax, dword ptr [esi + 0xc]
100013ff  push    0
10001401  lea     ecx, [esp + 0x18]
10001405  push    0
10001407  mov     edx, dword ptr [eax]
10001409  push    ecx
1000140a  lea     ecx, [esp + 0x10]
1000140e  push    ecx
1000140f  push    eax
10001410  call    dword ptr [edx + 0x64]
10001413  test    eax, eax
10001415  je      0x1000143e
10001417  cmp     eax, 0x887601c2
1000141c  jne     0x10001431
1000141e  push    esi
1000141f  call    0x10001480   ; DDrawDisplay_RestoreMode
10001424  add     esp, 4
10001427  test    eax, eax
10001429  je      0x100013a0
1000142f  jmp     0x100013fc
10001431  cmp     eax, 0x8876021c
10001436  jne     0x100013a0
1000143c  jmp     0x100013fc
1000143e  mov     eax, dword ptr [esp + 0x98]
10001445  mov     edx, dword ptr [esp + 0x38]
10001449  mov     ecx, dword ptr [esp + 0x9c]
10001450  mov     dword ptr [eax], edx
10001452  mov     edx, dword ptr [esp + 0x24]
10001456  mov     dword ptr [ecx], edx
10001458  mov     dword ptr [esi + 0x28], 1
1000145f  mov     eax, dword ptr [eax]
10001461  mov     dword ptr [esi + 0x2c], eax
10001464  mov     ecx, dword ptr [ecx]
10001466  mov     dword ptr [esi + 0x30], ecx
10001469  mov     eax, 1
1000146e  pop     esi
1000146f  add     esp, 0x8c
10001475  ret     

; ---- DDrawDisplay_RestoreMode  0x10001480, 74 bytes
10001480  push    esi
10001481  mov     esi, dword ptr [esp + 8]
10001485  push    0x11
10001487  mov     eax, dword ptr [esi]
10001489  mov     edx, dword ptr [esi + 0x24]
1000148c  push    edx
1000148d  push    eax
1000148e  mov     ecx, dword ptr [eax]
10001490  call    dword ptr [ecx + 0x50]
10001493  test    eax, eax
10001495  je      0x1000149b
10001497  xor     eax, eax
10001499  pop     esi
1000149a  ret     
1000149b  mov     edx, dword ptr [esi + 0x1c]
1000149e  mov     eax, dword ptr [esi]
100014a0  push    0
100014a2  push    0
100014a4  mov     ecx, dword ptr [eax]
100014a6  push    edx
100014a7  mov     edx, dword ptr [esi + 0x18]
100014aa  push    edx
100014ab  mov     edx, dword ptr [esi + 0x14]
100014ae  push    edx
100014af  push    eax
100014b0  call    dword ptr [ecx + 0x54]
100014b3  test    eax, eax
100014b5  je      0x100014bb
100014b7  xor     eax, eax
100014b9  pop     esi
100014ba  ret     
100014bb  mov     esi, dword ptr [esi]
100014bd  push    esi
100014be  mov     eax, dword ptr [esi]
100014c0  call    dword ptr [eax + 0x64]
100014c3  neg     eax
100014c5  sbb     eax, eax
100014c7  pop     esi
100014c8  inc     eax
100014c9  ret     

; ---- DDrawDisplay_Unlock  0x100014d0, 92 bytes
100014d0  push    esi
100014d1  mov     esi, dword ptr [esp + 8]
100014d5  mov     eax, dword ptr [esi + 0x10]
100014d8  test    eax, eax
100014da  je      0x10001525
100014dc  cmp     dword ptr [esi + 0x28], 1
100014e0  je      0x100014e6
100014e2  xor     eax, eax
100014e4  pop     esi
100014e5  ret     
100014e6  mov     dword ptr [esi + 0x28], 0
100014ed  mov     eax, dword ptr [esi + 0xc]
100014f0  push    0
100014f2  push    eax
100014f3  mov     ecx, dword ptr [eax]
100014f5  call    dword ptr [ecx + 0x80]
100014fb  test    eax, eax
100014fd  je      0x1000151e
100014ff  cmp     eax, 0x887601c2
10001504  jne     0x10001515
10001506  push    esi
10001507  call    0x10001480   ; DDrawDisplay_RestoreMode
1000150c  add     esp, 4
1000150f  test    eax, eax
10001511  je      0x100014e2
10001513  jmp     0x100014ed
10001515  cmp     eax, 0x8876021c
1000151a  jne     0x100014e2
1000151c  jmp     0x100014ed
1000151e  mov     dword ptr [esi + 0x28], 0
10001525  mov     eax, 1
1000152a  pop     esi
1000152b  ret     

; ---- DDrawDisplay_BlitOrFlip  0x10001530, 317 bytes
10001530  sub     esp, 0x7c
10001533  push    esi
10001534  mov     esi, dword ptr [esp + 0x84]
1000153b  mov     eax, dword ptr [esi + 0x10]
1000153e  test    eax, eax
10001540  je      0x10001663
10001546  xor     eax, eax
10001548  lea     edx, [esp + 4]
1000154c  mov     dword ptr [esp + 4], eax
10001550  mov     dword ptr [esp + 4], 0x7c
10001558  mov     dword ptr [esp + 8], eax
1000155c  mov     dword ptr [esp + 8], 6
10001564  mov     dword ptr [esp + 0xc], eax
10001568  push    edx
10001569  mov     dword ptr [esp + 0x14], eax
1000156d  mov     eax, dword ptr [esi + 0xc]
10001570  push    eax
10001571  mov     ecx, dword ptr [eax]
10001573  call    dword ptr [ecx + 0x58]
10001576  xor     eax, eax
10001578  lea     edx, [esp + 4]
1000157c  mov     dword ptr [esp + 4], eax
10001580  mov     dword ptr [esp + 4], 0x7c
10001588  mov     dword ptr [esp + 8], eax
1000158c  mov     dword ptr [esp + 8], 6
10001594  mov     dword ptr [esp + 0xc], eax
10001598  push    edx
10001599  mov     dword ptr [esp + 0x14], eax
1000159d  mov     eax, dword ptr [esi + 8]
100015a0  push    eax
100015a1  mov     ecx, dword ptr [eax]
100015a3  call    dword ptr [ecx + 0x58]
100015a6  mov     eax, dword ptr [esi + 0x20]
100015a9  test    al, 2
100015ab  je      0x100015ed
100015ad  test    al, 0x10
100015af  je      0x100015ed
100015b1  mov     edx, dword ptr [esi + 0xc]
100015b4  mov     eax, dword ptr [esi + 8]
100015b7  push    0
100015b9  push    0
100015bb  mov     ecx, dword ptr [eax]
100015bd  push    edx
100015be  push    0
100015c0  push    0
100015c2  push    eax
100015c3  call    dword ptr [ecx + 0x1c]
100015c6  test    eax, eax
100015c8  je      0x10001663
100015ce  cmp     eax, 0x887601c2
100015d3  jne     0x100015e4
100015d5  push    esi
100015d6  call    0x10001480   ; DDrawDisplay_RestoreMode
100015db  add     esp, 4
100015de  test    eax, eax
100015e0  je      0x1000165c
100015e2  jmp     0x100015b1
100015e4  cmp     eax, 0x8876021c
100015e9  jne     0x1000165c
100015eb  jmp     0x100015b1
100015ed  test    al, 0x40
100015ef  je      0x10001623
100015f1  mov     eax, dword ptr [esi + 8]
100015f4  mov     edx, dword ptr [esi + 0xc]
100015f7  push    8
100015f9  push    edx
100015fa  mov     ecx, dword ptr [eax]
100015fc  push    eax
100015fd  call    dword ptr [ecx + 0x2c]
10001600  test    eax, eax
10001602  je      0x10001663
10001604  cmp     eax, 0x887601c2
10001609  jne     0x1000161a
1000160b  push    esi
1000160c  call    0x10001480   ; DDrawDisplay_RestoreMode
10001611  add     esp, 4
10001614  test    eax, eax
10001616  je      0x1000165c
10001618  jmp     0x100015f1
1000161a  cmp     eax, 0x8876021c
1000161f  jne     0x1000165c
10001621  jmp     0x100015f1
10001623  mov     eax, dword ptr [esi + 8]
10001626  mov     edx, dword ptr [esi + 0xc]
10001629  push    0
1000162b  push    0x1000000
10001630  mov     ecx, dword ptr [eax]
10001632  push    0
10001634  push    edx
10001635  push    0
10001637  push    eax
10001638  call    dword ptr [ecx + 0x14]
1000163b  test    eax, eax
1000163d  je      0x10001663
1000163f  cmp     eax, 0x887601c2
10001644  jne     0x10001655
10001646  push    esi
10001647  call    0x10001480   ; DDrawDisplay_RestoreMode
1000164c  add     esp, 4
1000164f  test    eax, eax
10001651  je      0x1000165c
10001653  jmp     0x10001623
10001655  cmp     eax, 0x8876021c
1000165a  je      0x10001623
1000165c  xor     eax, eax
1000165e  pop     esi
1000165f  add     esp, 0x7c
10001662  ret     
10001663  mov     eax, 1
10001668  pop     esi
10001669  add     esp, 0x7c
1000166c  ret     

; ---- DDrawDisplay_Create  0x10001670, 130 bytes
10001670  push    esi
10001671  push    0x34
10001673  call    0x10018ae1   ; _malloc
10001678  mov     esi, eax
1000167a  add     esp, 4
1000167d  test    esi, esi
1000167f  jne     0x10001683
10001681  pop     esi
10001682  ret     
10001683  push    edi
10001684  mov     ecx, 0xd
10001689  xor     eax, eax
1000168b  mov     edi, esi
1000168d  rep stosddword ptr es:[edi], eax
1000168f  push    esi
10001690  call    0x10001700   ; DDrawDisplay_LoadDirectDraw
10001695  add     esp, 4
10001698  test    eax, eax
1000169a  pop     edi
1000169b  je      0x100016db
1000169d  mov     ecx, dword ptr [esp + 8]
100016a1  mov     eax, dword ptr [esi]
100016a3  mov     dword ptr [esi + 0x24], ecx
100016a6  mov     dword ptr [esi + 0x10], 0
100016ad  mov     edx, dword ptr [eax]
100016af  push    0x11
100016b1  push    ecx
100016b2  push    eax
100016b3  call    dword ptr [edx + 0x50]
100016b6  test    eax, eax
100016b8  jne     0x100016db
100016ba  mov     eax, dword ptr [esp + 0x18]
100016be  mov     ecx, dword ptr [esp + 0x14]
100016c2  mov     edx, dword ptr [esp + 0x10]
100016c6  push    eax
100016c7  mov     eax, dword ptr [esp + 0x10]
100016cb  push    ecx
100016cc  push    edx
100016cd  push    eax
100016ce  push    esi
100016cf  call    0x100017a0   ; DDrawDisplay_CreateSurfaces
100016d4  add     esp, 0x14
100016d7  test    eax, eax
100016d9  jne     0x100016ee
100016db  push    esi
100016dc  call    0x10001350   ; DDrawDisplay_ReleaseDirectDraw
100016e1  push    esi
100016e2  call    0x100189f8   ; sub_100189f8
100016e7  add     esp, 8
100016ea  xor     eax, eax
100016ec  pop     esi
100016ed  ret     
100016ee  mov     eax, esi
100016f0  pop     esi
100016f1  ret     

; ---- DDrawDisplay_LoadDirectDraw  0x10001700, 153 bytes
10001700  push    ecx
10001701  push    esi
10001702  mov     esi, dword ptr [esp + 0xc]
10001706  push    0x1002106c   ; 'ddraw.dll'
1000170b  mov     dword ptr [esp + 8], 0
10001713  mov     dword ptr [esi + 4], 0
1000171a  mov     dword ptr [esi], 0
10001720  call    dword ptr [0x10020040]   ; KERNEL32.dll!LoadLibraryA
10001726  test    eax, eax
10001728  mov     dword ptr [esi + 4], eax
1000172b  je      0x10001775
1000172d  push    0x10021058   ; 'DirectDrawCreate'
10001732  push    eax
10001733  call    dword ptr [0x10020044]   ; KERNEL32.dll!GetProcAddress
10001739  test    eax, eax
1000173b  je      0x10001775
1000173d  lea     ecx, [esp + 4]
10001741  push    0
10001743  push    ecx
10001744  push    0
10001746  call    eax
10001748  test    eax, eax
1000174a  jne     0x10001775
1000174c  mov     eax, dword ptr [esp + 4]
10001750  test    eax, eax
10001752  je      0x1000178b
10001754  mov     edx, dword ptr [eax]
10001756  push    esi
10001757  push    0x100201b0
1000175c  push    eax
1000175d  call    dword ptr [edx]
1000175f  test    eax, eax
10001761  jne     0x10001775
10001763  mov     eax, dword ptr [esp + 4]
10001767  push    eax
10001768  mov     ecx, dword ptr [eax]
1000176a  call    dword ptr [ecx + 8]
1000176d  mov     eax, 1
10001772  pop     esi
10001773  pop     ecx
10001774  ret     
10001775  mov     eax, dword ptr [esp + 4]
10001779  test    eax, eax
1000177b  je      0x1000178b
1000177d  mov     edx, dword ptr [eax]
1000177f  push    eax
10001780  call    dword ptr [edx + 8]
10001783  mov     dword ptr [esp + 4], 0
1000178b  push    esi
1000178c  call    0x10001350   ; DDrawDisplay_ReleaseDirectDraw
10001791  add     esp, 4
10001794  xor     eax, eax
10001796  pop     esi
10001797  pop     ecx
10001798  ret     

; ---- DDrawDisplay_CreateSurfaces  0x100017a0, 729 bytes
100017a0  sub     esp, 0x90
100017a6  push    ebx
100017a7  mov     ebx, dword ptr [esp + 0xa0]
100017ae  push    ebp
100017af  mov     ebp, dword ptr [esp + 0xa0]
100017b6  push    esi
100017b7  mov     esi, dword ptr [esp + 0xa0]
100017be  push    edi
100017bf  mov     edi, dword ptr [esp + 0xb0]
100017c6  mov     eax, dword ptr [esi]
100017c8  push    0
100017ca  push    0
100017cc  push    edi
100017cd  mov     dword ptr [esi + 0x20], 0
100017d4  mov     ecx, dword ptr [eax]
100017d6  push    ebx
100017d7  push    ebp
100017d8  push    eax
100017d9  call    dword ptr [ecx + 0x54]
100017dc  mov     eax, dword ptr [esp + 0xb4]
100017e3  mov     dword ptr [esi + 0x18], ebx
100017e6  and     eax, 0x400
100017eb  mov     dword ptr [esi + 0x14], ebp
100017ee  mov     dword ptr [esi + 0x1c], edi
100017f1  mov     dword ptr [esp + 0x20], eax
100017f5  jne     0x100019b1
100017fb  mov     ecx, 0x1f
10001800  xor     eax, eax
10001802  lea     edi, [esp + 0x24]
10001806  push    0
10001808  rep stosddword ptr es:[edi], eax
1000180a  mov     eax, dword ptr [esi]
1000180c  lea     edi, [esi + 8]
1000180f  lea     ecx, [esp + 0x28]
10001813  mov     dword ptr [esp + 0x28], 0x7c
1000181b  mov     dword ptr [esp + 0x2c], 1
10001823  mov     dword ptr [esp + 0x90], 0x4200
1000182e  mov     edx, dword ptr [eax]
10001830  push    edi
10001831  push    ecx
10001832  push    eax
10001833  call    dword ptr [edx + 0x18]
10001836  test    eax, eax
10001838  jne     0x10001903
1000183e  mov     ecx, 0x1f
10001843  lea     edi, [esp + 0x24]
10001847  rep stosddword ptr es:[edi], eax
10001849  mov     eax, dword ptr [esi]
1000184b  lea     edi, [esi + 0xc]
1000184e  push    0
10001850  lea     ecx, [esp + 0x28]
10001854  mov     dword ptr [esp + 0x28], 0x7c
1000185c  mov     dword ptr [esp + 0x2c], 7
10001864  mov     dword ptr [esp + 0x90], 0x800
1000186f  mov     dword ptr [esp + 0x30], ebx
10001873  mov     dword ptr [esp + 0x34], ebp
10001877  mov     edx, dword ptr [eax]
10001879  push    edi
1000187a  push    ecx
1000187b  push    eax
1000187c  call    dword ptr [edx + 0x18]
1000187f  test    eax, eax
10001881  jne     0x100019b1
10001887  xor     edx, edx
10001889  mov     eax, dword ptr [esi + 8]
1000188c  mov     dword ptr [esp + 0x10], edx
10001890  mov     dword ptr [esp + 0x14], edx
10001894  mov     dword ptr [esp + 0x18], edx
10001898  mov     dword ptr [esp + 0x1c], edx
1000189c  mov     ecx, dword ptr [eax]
1000189e  lea     edx, [esp + 0x10]
100018a2  push    edx
100018a3  push    eax
100018a4  call    dword ptr [ecx + 0x38]
100018a7  mov     eax, dword ptr [esp + 0x10]
100018ab  mov     ebx, 0x4000
100018b0  test    ebx, eax
100018b2  je      0x100019b1
100018b8  mov     edi, dword ptr [edi]
100018ba  xor     eax, eax
100018bc  mov     dword ptr [esp + 0x10], eax
100018c0  lea     edx, [esp + 0x10]
100018c4  mov     dword ptr [esp + 0x14], eax
100018c8  push    edx
100018c9  mov     dword ptr [esp + 0x1c], eax
100018cd  push    edi
100018ce  mov     dword ptr [esp + 0x24], eax
100018d2  mov     ecx, dword ptr [edi]
100018d4  call    dword ptr [ecx + 0x38]
100018d7  test    dword ptr [esp + 0x10], ebx
100018db  je      0x100019b1
100018e1  mov     edx, dword ptr [esi + 0x20]
100018e4  mov     ecx, dword ptr [esp + 0xb4]
100018eb  or      edx, 2
100018ee  test    ch, 2
100018f1  mov     dword ptr [esi + 0x20], edx
100018f4  mov     eax, edx
100018f6  jne     0x100019b1
100018fc  or      al, 0x10
100018fe  jmp     0x100019ae
10001903  mov     eax, dword ptr [esi + 0x20]
10001906  test    al, 2
10001908  jne     0x100019b1
1000190e  test    ah, 2
10001911  jne     0x100019b1
10001917  mov     eax, dword ptr [esi + 0xc]
1000191a  test    eax, eax
1000191c  je      0x10001924
1000191e  mov     ecx, dword ptr [eax]
10001920  push    eax
10001921  call    dword ptr [ecx + 8]
10001924  mov     eax, dword ptr [edi]
10001926  test    eax, eax
10001928  je      0x10001930
1000192a  mov     edx, dword ptr [eax]
1000192c  push    eax
1000192d  call    dword ptr [edx + 8]
10001930  mov     ecx, 0x1f
10001935  xor     eax, eax
10001937  lea     edi, [esp + 0x24]
1000193b  push    0
1000193d  rep stosddword ptr es:[edi], eax
1000193f  mov     eax, dword ptr [esi]
10001941  lea     ecx, [esi + 8]
10001944  push    ecx
10001945  lea     ecx, [esp + 0x2c]
10001949  mov     dword ptr [esp + 0x2c], 0x7c
10001951  mov     dword ptr [esp + 0x30], 1
10001959  mov     dword ptr [esp + 0x94], 0x200
10001964  mov     edx, dword ptr [eax]
10001966  push    ecx
10001967  push    eax
10001968  call    dword ptr [edx + 0x18]
1000196b  test    eax, eax
1000196d  jne     0x100019b1
1000196f  mov     ecx, 0x1f
10001974  lea     edi, [esp + 0x24]
10001978  rep stosddword ptr es:[edi], eax
1000197a  mov     eax, dword ptr [esi]
1000197c  lea     ecx, [esi + 0xc]
1000197f  push    0
10001981  push    ecx
10001982  lea     ecx, [esp + 0x2c]
10001986  mov     dword ptr [esp + 0x2c], 0x7c
1000198e  mov     dword ptr [esp + 0x30], 7
10001996  mov     dword ptr [esp + 0x34], ebx
1000199a  mov     dword ptr [esp + 0x38], ebp
1000199e  mov     edx, dword ptr [eax]
100019a0  push    ecx
100019a1  push    eax
100019a2  call    dword ptr [edx + 0x18]
100019a5  test    eax, eax
100019a7  jne     0x100019b1
100019a9  mov     eax, dword ptr [esi + 0x20]
100019ac  or      al, 0x21
100019ae  mov     dword ptr [esi + 0x20], eax
100019b1  mov     eax, dword ptr [esp + 0x20]
100019b5  test    eax, eax
100019b7  jne     0x100019c4
100019b9  mov     eax, dword ptr [esi + 0xc]
100019bc  test    eax, eax
100019be  jne     0x10001a5c
100019c4  mov     eax, dword ptr [esi + 0xc]
100019c7  lea     ebp, [esi + 0xc]
100019ca  test    eax, eax
100019cc  je      0x100019d4
100019ce  mov     edx, dword ptr [eax]
100019d0  push    eax
100019d1  call    dword ptr [edx + 8]
100019d4  mov     eax, dword ptr [esi + 8]
100019d7  lea     ebx, [esi + 8]
100019da  test    eax, eax
100019dc  je      0x100019e4
100019de  mov     ecx, dword ptr [eax]
100019e0  push    eax
100019e1  call    dword ptr [ecx + 8]
100019e4  mov     ecx, 0x1f
100019e9  xor     eax, eax
100019eb  lea     edi, [esp + 0x24]
100019ef  push    0
100019f1  rep stosddword ptr es:[edi], eax
100019f3  mov     eax, dword ptr [esi]
100019f5  lea     ecx, [esp + 0x28]
100019f9  mov     dword ptr [esp + 0x28], 0x7c
10001a01  mov     dword ptr [esp + 0x2c], 0x21
10001a09  mov     dword ptr [esp + 0x90], 0x218
10001a14  mov     dword ptr [esp + 0x3c], 1
10001a1c  mov     edx, dword ptr [eax]
10001a1e  push    ebx
10001a1f  push    ecx
10001a20  push    eax
10001a21  call    dword ptr [edx + 0x18]
10001a24  test    eax, eax
10001a26  jne     0x10001a5c
10001a28  mov     ebx, dword ptr [ebx]
10001a2a  xor     edx, edx
10001a2c  mov     dword ptr [esp + 0x10], edx
10001a30  lea     ecx, [esp + 0x10]
10001a34  mov     dword ptr [esp + 0x14], edx
10001a38  mov     dword ptr [esp + 0x10], 4
10001a40  mov     dword ptr [esp + 0x18], edx
10001a44  push    ebp
10001a45  mov     dword ptr [esp + 0x20], edx
10001a49  mov     eax, dword ptr [ebx]
10001a4b  push    ecx
10001a4c  push    ebx
10001a4d  call    dword ptr [eax + 0x30]
10001a50  test    eax, eax
10001a52  jne     0x10001a6c
10001a54  mov     eax, dword ptr [esi + 0x20]
10001a57  or      al, 0x41
10001a59  mov     dword ptr [esi + 0x20], eax
10001a5c  pop     edi
10001a5d  pop     esi
10001a5e  pop     ebp
10001a5f  mov     eax, 1
10001a64  pop     ebx
10001a65  add     esp, 0x90
10001a6b  ret     
10001a6c  pop     edi
10001a6d  pop     esi
10001a6e  pop     ebp
10001a6f  xor     eax, eax
10001a71  pop     ebx
10001a72  add     esp, 0x90
10001a78  ret     

; ---- DDrawDisplay_GetPixelFormat  0x10001a80, 263 bytes
10001a80  sub     esp, 0x20
10001a83  mov     eax, dword ptr [esp + 0x24]
10001a87  lea     edx, [esp]
10001a8b  mov     dword ptr [esp], 0x20
10001a93  push    edx
10001a94  mov     eax, dword ptr [eax + 8]
10001a97  push    eax
10001a98  mov     ecx, dword ptr [eax]
10001a9a  call    dword ptr [ecx + 0x54]
10001a9d  test    byte ptr [esp + 4], 0x40
10001aa2  jne     0x10001aaa
10001aa4  xor     eax, eax
10001aa6  add     esp, 0x20
10001aa9  ret     
10001aaa  mov     eax, dword ptr [esp + 0xc]
10001aae  mov     ecx, dword ptr [esp + 0x28]
10001ab2  mov     edx, dword ptr [esp + 0x30]
10001ab6  push    ebx
10001ab7  shr     eax, 3
10001aba  mov     dword ptr [ecx], eax
10001abc  mov     eax, dword ptr [esp + 0x14]
10001ac0  mov     ecx, dword ptr [esp + 0x40]
10001ac4  mov     dword ptr [edx], eax
10001ac6  mov     edx, dword ptr [esp + 0x18]
10001aca  push    esi
10001acb  mov     esi, dword ptr [esp + 0x20]
10001acf  mov     dword ptr [ecx], edx
10001ad1  mov     ecx, dword ptr [esp + 0x50]
10001ad5  push    edi
10001ad6  mov     ebx, eax
10001ad8  mov     dword ptr [ecx], esi
10001ada  xor     ecx, ecx
10001adc  test    al, 1
10001ade  jne     0x10001ae8
10001ae0  shr     ebx, 1
10001ae2  inc     ecx
10001ae3  test    bl, 1
10001ae6  je      0x10001ae0
10001ae8  mov     esi, dword ptr [esp + 0x38]
10001aec  mov     dword ptr [esi], ecx
10001aee  xor     ecx, ecx
10001af0  test    dl, 1
10001af3  jne     0x10001afd
10001af5  shr     edx, 1
10001af7  inc     ecx
10001af8  test    dl, 1
10001afb  je      0x10001af5
10001afd  mov     edi, dword ptr [esp + 0x44]
10001b01  mov     ebx, dword ptr [esp + 0x24]
10001b05  mov     edx, ebx
10001b07  mov     dword ptr [edi], ecx
10001b09  xor     ecx, ecx
10001b0b  test    bl, 1
10001b0e  jne     0x10001b18
10001b10  shr     edx, 1
10001b12  inc     ecx
10001b13  test    dl, 1
10001b16  je      0x10001b10
10001b18  mov     edx, dword ptr [esp + 0x50]
10001b1c  mov     dword ptr [edx], ecx
10001b1e  mov     ecx, dword ptr [esi]
10001b20  shr     eax, cl
10001b22  mov     ecx, dword ptr [esp + 0x40]
10001b26  mov     dword ptr [ecx], 0
10001b2c  test    eax, eax
10001b2e  je      0x10001b3b
10001b30  mov     esi, dword ptr [ecx]
10001b32  shr     eax, 1
10001b34  inc     esi
10001b35  test    eax, eax
10001b37  mov     dword ptr [ecx], esi
10001b39  jne     0x10001b30
10001b3b  mov     ecx, dword ptr [edi]
10001b3d  mov     eax, dword ptr [esp + 0x20]
10001b41  shr     eax, cl
10001b43  mov     ecx, dword ptr [esp + 0x4c]
10001b47  mov     dword ptr [ecx], 0
10001b4d  test    eax, eax
10001b4f  je      0x10001b5c
10001b51  mov     edi, dword ptr [ecx]
10001b53  shr     eax, 1
10001b55  inc     edi
10001b56  test    eax, eax
10001b58  mov     dword ptr [ecx], edi
10001b5a  jne     0x10001b51
10001b5c  mov     ecx, dword ptr [edx]
10001b5e  shr     ebx, cl
10001b60  mov     ecx, dword ptr [esp + 0x58]
10001b64  mov     dword ptr [ecx], 0
10001b6a  mov     eax, ebx
10001b6c  test    eax, eax
10001b6e  je      0x10001b7b
10001b70  mov     esi, dword ptr [ecx]
10001b72  shr     eax, 1
10001b74  inc     esi
10001b75  test    eax, eax
10001b77  mov     dword ptr [ecx], esi
10001b79  jne     0x10001b70
10001b7b  pop     edi
10001b7c  pop     esi
10001b7d  mov     eax, 1
10001b82  pop     ebx
10001b83  add     esp, 0x20
10001b86  ret     

; ---- DDrawDisplay_Clear  0x10001b90, 145 bytes
10001b90  sub     esp, 0x7c
10001b93  push    esi
10001b94  mov     esi, dword ptr [esp + 0x84]
10001b9b  mov     eax, dword ptr [esi + 0x10]
10001b9e  test    eax, eax
10001ba0  jne     0x10001ba9
10001ba2  xor     eax, eax
10001ba4  pop     esi
10001ba5  add     esp, 0x7c
10001ba8  ret     
10001ba9  mov     eax, dword ptr [esi + 0x28]
10001bac  test    eax, eax
10001bae  jne     0x10001bb7
10001bb0  xor     eax, eax
10001bb2  pop     esi
10001bb3  add     esp, 0x7c
10001bb6  ret     
10001bb7  xor     eax, eax
10001bb9  push    ebx
10001bba  mov     dword ptr [esp + 8], eax
10001bbe  lea     edx, [esp + 8]
10001bc2  mov     dword ptr [esp + 0xc], eax
10001bc6  push    edi
10001bc7  mov     dword ptr [esp + 0x14], eax
10001bcb  mov     dword ptr [esp + 0xc], 0x7c
10001bd3  mov     dword ptr [esp + 0x18], eax
10001bd7  mov     eax, dword ptr [esi + 0xc]
10001bda  mov     dword ptr [esp + 0x10], 6
10001be2  push    edx
10001be3  mov     ecx, dword ptr [eax]
10001be5  push    eax
10001be6  call    dword ptr [ecx + 0x58]
10001be9  mov     ecx, dword ptr [esi + 0x30]
10001bec  mov     al, byte ptr [esp + 0x90]
10001bf3  imul    ecx, dword ptr [esp + 0x14]
10001bf8  mov     edi, dword ptr [esi + 0x2c]
10001bfb  mov     bl, al
10001bfd  mov     bh, bl
10001bff  mov     edx, ecx
10001c01  mov     eax, ebx
10001c03  shl     eax, 0x10
10001c06  mov     ax, bx
10001c09  shr     ecx, 2
10001c0c  rep stosddword ptr es:[edi], eax
10001c0e  mov     ecx, edx
10001c10  and     ecx, 3
10001c13  rep stosbbyte ptr es:[edi], al
10001c15  pop     edi
10001c16  pop     ebx
10001c17  mov     eax, 1
10001c1c  pop     esi
10001c1d  add     esp, 0x7c
10001c20  ret     

; ---- DDrawDisplay_SetActive  0x10001c30, 68 bytes
10001c30  mov     eax, dword ptr [esp + 8]
10001c34  push    esi
10001c35  mov     esi, dword ptr [esp + 8]
10001c39  test    eax, eax
10001c3b  mov     dword ptr [esi + 0x10], eax
10001c3e  je      0x10001c69
10001c40  mov     eax, dword ptr [esi + 8]
10001c43  push    eax
10001c44  mov     ecx, dword ptr [eax]
10001c46  call    dword ptr [ecx + 0x60]
10001c49  cmp     eax, 0x887601c2
10001c4e  jne     0x10001c69
10001c50  push    esi
10001c51  call    0x10001480   ; DDrawDisplay_RestoreMode
10001c56  add     esp, 4
10001c59  test    eax, eax
10001c5b  je      0x10001c70
10001c5d  mov     edx, dword ptr [esi + 0x24]
10001c60  push    1
10001c62  push    edx
10001c63  call    dword ptr [0x1002011c]   ; USER32.dll!ShowWindow
10001c69  mov     eax, 1
10001c6e  pop     esi
10001c6f  ret     
10001c70  xor     eax, eax
10001c72  pop     esi
10001c73  ret     

; ---- DDrawDisplay_EnumModes  0x10001c80, 251 bytes
10001c80  sub     esp, 0x430
10001c86  lea     eax, [esp]
10001c8a  push    edi
10001c8b  push    eax
10001c8c  mov     dword ptr [esp + 8], 0
10001c94  mov     dword ptr [esp + 0xc], 0
10001c9c  call    0x10001700   ; DDrawDisplay_LoadDirectDraw
10001ca1  add     esp, 4
10001ca4  test    eax, eax
10001ca6  jne     0x10001cb0
10001ca8  pop     edi
10001ca9  add     esp, 0x430
10001caf  ret     
10001cb0  mov     ecx, 0x10a
10001cb5  xor     eax, eax
10001cb7  lea     edi, [esp + 0xc]
10001cbb  lea     edx, [esp + 0xc]
10001cbf  rep stosddword ptr es:[edi], eax
10001cc1  mov     eax, dword ptr [esp + 4]
10001cc5  push    0
10001cc7  push    edx
10001cc8  push    eax
10001cc9  mov     ecx, dword ptr [eax]
10001ccb  call    dword ptr [ecx + 0x6c]
10001cce  test    eax, eax
10001cd0  jne     0x10001cee
10001cd2  lea     edi, [esp + 0x20c]
10001cd9  or      ecx, 0xffffffff
10001cdc  repne scasbal, byte ptr es:[edi]
10001cde  mov     eax, dword ptr [esp + 0x43c]
10001ce5  not     ecx
10001ce7  add     ecx, 0x17
10001cea  cmp     ecx, eax
10001cec  jb      0x10001d05
10001cee  lea     eax, [esp + 4]
10001cf2  push    eax
10001cf3  call    0x10001350   ; DDrawDisplay_ReleaseDirectDraw
10001cf8  add     esp, 4
10001cfb  xor     eax, eax
10001cfd  pop     edi
10001cfe  add     esp, 0x430
10001d04  ret     
10001d05  mov     edi, dword ptr [esp + 0x438]
10001d0c  push    esi
10001d0d  mov     ecx, 6
10001d12  mov     esi, 0x10021078   ; 'Software (Full Screen)  '
10001d17  rep movsddword ptr es:[edi], dword ptr [esi]
10001d19  mov     edx, dword ptr [esp + 0x444]
10001d20  mov     eax, dword ptr [esp + 8]
10001d24  push    0x10001d50
10001d29  push    edx
10001d2a  movsb   byte ptr es:[edi], byte ptr [esi]
10001d2b  mov     ecx, dword ptr [eax]
10001d2d  push    0
10001d2f  push    0
10001d31  push    eax
10001d32  call    dword ptr [ecx + 0x20]
10001d35  lea     eax, [esp + 8]
10001d39  push    eax
10001d3a  call    0x10001350   ; DDrawDisplay_ReleaseDirectDraw
10001d3f  add     esp, 4
10001d42  mov     eax, 1
10001d47  pop     esi
10001d48  pop     edi
10001d49  add     esp, 0x430
10001d4f  ret     
10001d50  mov     eax, dword ptr [esp + 4]
10001d54  cmp     dword ptr [eax + 0x54], 0x10
10001d58  jne     0x10001d73
10001d5a  mov     ecx, dword ptr [eax + 8]
10001d5d  mov     edx, dword ptr [eax + 0xc]
10001d60  mov     eax, dword ptr [esp + 8]
10001d64  push    0x10
10001d66  push    0x10
10001d68  push    ecx
10001d69  push    edx
10001d6a  push    eax
10001d6b  call    0x10002990   ; ModeList_Add
10001d70  add     esp, 0x14
10001d73  mov     eax, 1
10001d78  ret     8

; ---- DIBDisplay_GetInfo  0x10001d80, 41 bytes
10001d80  mov     eax, dword ptr [esp + 4]
10001d84  mov     edx, dword ptr [esp + 8]
10001d88  mov     ecx, dword ptr [eax + 0x10]
10001d8b  mov     dword ptr [edx], ecx
10001d8d  mov     edx, dword ptr [esp + 0xc]
10001d91  mov     ecx, dword ptr [eax + 0x14]
10001d94  mov     dword ptr [edx], ecx
10001d96  mov     edx, dword ptr [esp + 0x10]
10001d9a  mov     ecx, dword ptr [eax + 8]
10001d9d  mov     dword ptr [edx], ecx
10001d9f  mov     ecx, dword ptr [esp + 0x14]
10001da3  mov     eax, dword ptr [eax + 0x18]
10001da6  mov     dword ptr [ecx], eax
10001da8  ret     

; ---- DIBDisplay_EnumModes  0x10001db0, 88 bytes
10001db0  cmp     dword ptr [esp + 8], 0x11
10001db5  ja      0x10001dba
10001db7  xor     eax, eax
10001db9  ret     
10001dba  mov     eax, dword ptr [esp + 4]
10001dbe  mov     ecx, dword ptr [0x10021094]   ; 'Software (Window)'
10001dc4  push    0
10001dc6  push    0x10
10001dc8  mov     dword ptr [eax], ecx
10001dca  mov     edx, dword ptr [0x10021098]   ; 'ware (Window)'
10001dd0  push    -1
10001dd2  push    -1
10001dd4  mov     dword ptr [eax + 4], edx
10001dd7  mov     ecx, dword ptr [0x1002109c]   ; ' (Window)'
10001ddd  mov     dword ptr [eax + 8], ecx
10001de0  mov     edx, dword ptr [0x100210a0]   ; 'ndow)'
10001de6  mov     dword ptr [eax + 0xc], edx
10001de9  mov     edx, dword ptr [esp + 0x1c]
10001ded  mov     cx, word ptr [0x100210a4]
10001df4  push    edx
10001df5  mov     word ptr [eax + 0x10], cx
10001df9  call    0x10002990   ; ModeList_Add
10001dfe  add     esp, 0x14
10001e01  neg     eax
10001e03  sbb     eax, eax
10001e05  neg     eax
10001e07  ret     

; ---- DIBDisplay_Blit  0x10001e10, 98 bytes
10001e10  push    esi
10001e11  mov     esi, dword ptr [esp + 8]
10001e15  push    edi
10001e16  mov     eax, dword ptr [esi]
10001e18  push    eax
10001e19  call    dword ptr [0x10020120]   ; USER32.dll!GetDC
10001e1f  mov     edi, eax
10001e21  test    edi, edi
10001e23  jne     0x10001e28
10001e25  pop     edi
10001e26  pop     esi
10001e27  ret     
10001e28  push    3
10001e2a  push    edi
10001e2b  call    dword ptr [0x10020028]   ; GDI32.dll!SetStretchBltMode
10001e31  test    eax, eax
10001e33  jne     0x10001e38
10001e35  pop     edi
10001e36  pop     esi
10001e37  ret     
10001e38  mov     edx, dword ptr [esi + 0x28]
10001e3b  mov     eax, dword ptr [esi + 0x14]
10001e3e  mov     ecx, dword ptr [esi + 0x10]
10001e41  push    0xcc0020
10001e46  push    0
10001e48  push    edx
10001e49  mov     edx, dword ptr [esi + 0x30]
10001e4c  push    edx
10001e4d  push    eax
10001e4e  push    ecx
10001e4f  push    0
10001e51  push    0
10001e53  push    eax
10001e54  push    ecx
10001e55  push    0
10001e57  push    0
10001e59  push    edi
10001e5a  call    dword ptr [0x10020018]   ; GDI32.dll!StretchDIBits
10001e60  mov     eax, dword ptr [esi]
10001e62  push    edi
10001e63  push    eax
10001e64  call    dword ptr [0x10020118]   ; USER32.dll!ReleaseDC
10001e6a  pop     edi
10001e6b  mov     eax, 1
10001e70  pop     esi
10001e71  ret     

; ---- DIBDisplay_Clear  0x10001e80, 95 bytes
10001e80  mov     edx, dword ptr [esp + 4]
10001e84  mov     eax, dword ptr [edx + 4]
10001e87  test    eax, eax
10001e89  jne     0x10001e8e
10001e8b  xor     eax, eax
10001e8d  ret     
10001e8e  mov     eax, dword ptr [esp + 8]
10001e92  push    edi
10001e93  test    eax, eax
10001e95  jne     0x10001eb6
10001e97  mov     ecx, dword ptr [edx + 0x14]
10001e9a  mov     edi, dword ptr [edx + 0x30]
10001e9d  imul    ecx, dword ptr [edx + 0xc]
10001ea1  mov     edx, ecx
10001ea3  shr     ecx, 2
10001ea6  rep stosddword ptr es:[edi], eax
10001ea8  mov     ecx, edx
10001eaa  and     ecx, 3
10001ead  rep stosbbyte ptr es:[edi], al
10001eaf  mov     eax, 1
10001eb4  pop     edi
10001eb5  ret     
10001eb6  mov     ecx, dword ptr [edx + 0x14]
10001eb9  mov     edi, dword ptr [edx + 0x30]
10001ebc  imul    ecx, dword ptr [edx + 0x10]
10001ec0  test    ecx, ecx
10001ec2  jle     0x10001ed8
10001ec4  mov     dx, ax
10001ec7  shl     edx, 0x10
10001eca  mov     dx, ax
10001ecd  mov     eax, edx
10001ecf  shr     ecx, 1
10001ed1  rep stosddword ptr es:[edi], eax
10001ed3  adc     ecx, ecx
10001ed5  rep stoswword ptr es:[edi], ax
10001ed8  mov     eax, 1
10001edd  pop     edi
10001ede  ret     

; ---- DIBDisplay_Create  0x10001ee0, 256 bytes
10001ee0  sub     esp, 0x14
10001ee3  push    ebx
10001ee4  push    edi
10001ee5  push    0x34
10001ee7  call    0x10018ae1   ; _malloc
10001eec  xor     edi, edi
10001eee  add     esp, 4
10001ef1  cmp     eax, edi
10001ef3  mov     dword ptr [esp + 8], eax
10001ef7  jne     0x10001f01
10001ef9  pop     edi
10001efa  xor     eax, eax
10001efc  pop     ebx
10001efd  add     esp, 0x14
10001f00  ret     
10001f01  mov     ebx, dword ptr [esp + 0x20]
10001f05  lea     eax, [esp + 0xc]
10001f09  push    eax
10001f0a  push    ebx
10001f0b  call    dword ptr [0x10020124]   ; USER32.dll!GetClientRect
10001f11  test    eax, eax
10001f13  jne     0x10001f1b
10001f15  pop     edi
10001f16  pop     ebx
10001f17  add     esp, 0x14
10001f1a  ret     
10001f1b  mov     ecx, dword ptr [esp + 0x14]
10001f1f  mov     edx, dword ptr [esp + 0xc]
10001f23  sub     ecx, edx
10001f25  mov     edx, dword ptr [esp + 8]
10001f29  add     ecx, 3
10001f2c  and     ecx, 0xfffffffc
10001f2f  mov     dword ptr [edx + 0x10], ecx
10001f32  mov     eax, dword ptr [esp + 0x18]
10001f36  mov     edx, dword ptr [esp + 0x10]
10001f3a  mov     ecx, dword ptr [esp + 8]
10001f3e  sub     eax, edx
10001f40  mov     dword ptr [ecx + 0x14], eax
10001f43  mov     eax, dword ptr [esp + 8]
10001f47  cmp     dword ptr [eax + 0x10], edi
10001f4a  jg      0x10001f54
10001f4c  pop     edi
10001f4d  xor     eax, eax
10001f4f  pop     ebx
10001f50  add     esp, 0x14
10001f53  ret     
10001f54  cmp     dword ptr [eax + 0x14], edi
10001f57  jg      0x10001f61
10001f59  pop     edi
10001f5a  xor     eax, eax
10001f5c  pop     ebx
10001f5d  add     esp, 0x14
10001f60  ret     
10001f61  mov     dword ptr [eax + 4], edi
10001f64  mov     edx, dword ptr [esp + 8]
10001f68  push    esi
10001f69  mov     esi, dword ptr [esp + 0x30]
10001f6d  mov     dword ptr [edx + 8], esi
10001f70  mov     ecx, dword ptr [esp + 0xc]
10001f74  mov     eax, dword ptr [ecx + 8]
10001f77  cdq     
10001f78  and     edx, 7
10001f7b  add     eax, edx
10001f7d  sar     eax, 3
10001f80  imul    eax, dword ptr [ecx + 0x10]
10001f84  mov     dword ptr [ecx + 0xc], eax
10001f87  mov     eax, dword ptr [esp + 0xc]
10001f8b  mov     dword ptr [eax], ebx
10001f8d  mov     ecx, dword ptr [esp + 0xc]
10001f91  mov     dword ptr [ecx + 0x28], edi
10001f94  mov     edx, dword ptr [esp + 0xc]
10001f98  mov     dword ptr [edx + 0x2c], edi
10001f9b  mov     eax, dword ptr [esp + 0xc]
10001f9f  mov     dword ptr [eax + 0x30], edi
10001fa2  mov     eax, dword ptr [esp + 0xc]
10001fa6  mov     edx, dword ptr [eax + 0x14]
10001fa9  lea     ecx, [eax + 0x1c]
10001fac  mov     eax, dword ptr [eax + 0x10]
10001faf  push    ecx
10001fb0  push    ebx
10001fb1  push    esi
10001fb2  push    edx
10001fb3  push    eax
10001fb4  call    0x10001fe0   ; DIBDisplay_CreateSection
10001fb9  add     esp, 0x14
10001fbc  test    eax, eax
10001fbe  pop     esi
10001fbf  jne     0x10001fd6
10001fc1  lea     ecx, [esp + 8]
10001fc5  push    ecx
10001fc6  call    0x100024f0   ; DIBDisplay_Destroy
10001fcb  add     esp, 4
10001fce  xor     eax, eax
10001fd0  pop     edi
10001fd1  pop     ebx
10001fd2  add     esp, 0x14
10001fd5  ret     
10001fd6  mov     eax, dword ptr [esp + 8]
10001fda  pop     edi
10001fdb  pop     ebx
10001fdc  add     esp, 0x14
10001fdf  ret     

; ---- DIBDisplay_CreateSection  0x10001fe0, 405 bytes
10001fe0  sub     esp, 8
10001fe3  push    ebx
10001fe4  push    ebp
10001fe5  push    esi
10001fe6  mov     esi, dword ptr [esp + 0x28]
10001fea  push    edi
10001feb  xor     ebp, ebp
10001fed  push    0x428
10001ff2  mov     dword ptr [esi + 0x10], ebp
10001ff5  mov     dword ptr [esi + 0x14], ebp
10001ff8  call    0x10018ae1   ; _malloc
10001ffd  mov     edi, eax
10001fff  add     esp, 4
10002002  cmp     edi, ebp
10002004  mov     dword ptr [esi + 0xc], edi
10002007  jne     0x10002013
10002009  pop     edi
1000200a  pop     esi
1000200b  pop     ebp
1000200c  xor     eax, eax
1000200e  pop     ebx
1000200f  add     esp, 8
10002012  ret     
10002013  mov     ecx, 0x10a
10002018  xor     eax, eax
1000201a  mov     dx, word ptr [esp + 0x24]
1000201f  rep stosddword ptr es:[edi], eax
10002021  mov     edi, dword ptr [esi + 0xc]
10002024  mov     eax, dword ptr [esp + 0x1c]
10002028  mov     ecx, dword ptr [esp + 0x20]
1000202c  mov     dword ptr [edi + 4], eax
1000202f  mov     eax, dword ptr [esp + 0x28]
10002033  neg     ecx
10002035  push    eax
10002036  mov     dword ptr [edi], 0x28
1000203c  mov     dword ptr [edi + 8], ecx
1000203f  mov     word ptr [edi + 0xc], 1
10002045  mov     word ptr [edi + 0xe], dx
10002049  mov     dword ptr [edi + 0x14], ebp
1000204c  mov     dword ptr [edi + 0x18], ebp
1000204f  mov     dword ptr [edi + 0x1c], ebp
10002052  mov     dword ptr [edi + 0x20], ebp
10002055  mov     dword ptr [edi + 0x24], ebp
10002058  call    dword ptr [0x10020120]   ; USER32.dll!GetDC
1000205e  mov     ebx, eax
10002060  cmp     ebx, ebp
10002062  jne     0x1000206e
10002064  pop     edi
10002065  pop     esi
10002066  pop     ebp
10002067  xor     eax, eax
10002069  pop     ebx
1000206a  add     esp, 8
1000206d  ret     
1000206e  push    0xe
10002070  push    ebx
10002071  call    dword ptr [0x10020014]   ; GDI32.dll!GetDeviceCaps
10002077  push    0xc
10002079  push    ebx
1000207a  mov     ebp, eax
1000207c  call    dword ptr [0x10020014]   ; GDI32.dll!GetDeviceCaps
10002082  imul    ebp, eax
10002085  push    ebp
10002086  push    0x100210a8   ; 'DIBDisplay: Desktop %d BPP\n'
1000208b  call    0x10002180   ; DIBDisplay_DebugPrint
10002090  lea     ecx, [esp + 0x1c]
10002094  lea     edx, [esp + 0x18]
10002098  push    ecx
10002099  lea     eax, [esp + 0x38]
1000209d  push    edx
1000209e  push    eax
1000209f  push    ebp
100020a0  push    ebx
100020a1  call    0x100021e0   ; DIBDisplay_GetDesktopFormat
100020a6  add     esp, 0x1c
100020a9  mov     edx, 0x7e0
100020ae  test    eax, eax
100020b0  mov     ecx, 0x1f
100020b5  jne     0x100020c7
100020b7  mov     dword ptr [esp + 0x2c], 0xf800
100020bf  mov     dword ptr [esp + 0x10], edx
100020c3  mov     dword ptr [esp + 0x14], ecx
100020c7  mov     eax, dword ptr [esp + 0x24]
100020cb  cmp     eax, 0x10
100020ce  je      0x100020f2
100020d0  cmp     eax, 0x18
100020d3  jne     0x10002125
100020d5  mov     dword ptr [edi + 0x10], 3
100020dc  mov     dword ptr [esi], 0xff0000
100020e2  mov     dword ptr [esi + 4], 0xff00
100020e9  mov     dword ptr [esi + 8], 0xff
100020f0  jmp     0x10002125
100020f2  cmp     ebp, 0xf
100020f5  mov     dword ptr [edi + 0x10], 3
100020fc  je      0x10002111
100020fe  cmp     ebp, 0x10
10002101  je      0x10002111
10002103  mov     dword ptr [esi], 0xf800
10002109  mov     dword ptr [esi + 4], edx
1000210c  mov     dword ptr [esi + 8], ecx
1000210f  jmp     0x10002125
10002111  mov     ecx, dword ptr [esp + 0x2c]
10002115  mov     edx, dword ptr [esp + 0x10]
10002119  mov     eax, dword ptr [esp + 0x14]
1000211d  mov     dword ptr [esi], ecx
1000211f  mov     dword ptr [esi + 4], edx
10002122  mov     dword ptr [esi + 8], eax
10002125  mov     ecx, dword ptr [esi + 0xc]
10002128  mov     edx, dword ptr [esi]
1000212a  push    0
1000212c  push    0
1000212e  mov     dword ptr [ecx + 0x28], edx
10002131  mov     eax, dword ptr [esi + 0xc]
10002134  mov     ecx, dword ptr [esi + 4]
10002137  mov     dword ptr [eax + 0x2c], ecx
1000213a  mov     edx, dword ptr [esi + 0xc]
1000213d  mov     eax, dword ptr [esi + 8]
10002140  mov     dword ptr [edx + 0x30], eax
10002143  mov     ecx, dword ptr [esi + 0xc]
10002146  lea     eax, [esi + 0x14]
10002149  push    eax
1000214a  push    0
1000214c  push    ecx
1000214d  push    ebx
1000214e  call    dword ptr [0x1002001c]   ; GDI32.dll!CreateDIBSection
10002154  mov     edx, dword ptr [esp + 0x28]
10002158  push    ebx
10002159  push    edx
1000215a  mov     dword ptr [esi + 0x10], eax
1000215d  call    dword ptr [0x10020118]   ; USER32.dll!ReleaseDC
10002163  mov     ecx, dword ptr [esi + 0x10]
10002166  xor     eax, eax
10002168  pop     edi
10002169  pop     esi
1000216a  test    ecx, ecx
1000216c  pop     ebp
1000216d  pop     ebx
1000216e  setne   al
10002171  add     esp, 8
10002174  ret     

; ---- DIBDisplay_DebugPrint  0x10002180, 95 bytes
10002180  mov     edx, dword ptr [esp + 4]
10002184  push    edi
10002185  test    edx, edx
10002187  je      0x100021bd
10002189  mov     edi, edx
1000218b  or      ecx, 0xffffffff
1000218e  xor     eax, eax
10002190  repne scasbal, byte ptr es:[edi]
10002192  not     ecx
10002194  dec     ecx
10002195  cmp     ecx, 0x1000
1000219b  ja      0x100021bd
1000219d  lea     eax, [esp + 0xc]
100021a1  push    eax
100021a2  push    edx
100021a3  push    0x10024898
100021a8  call    0x10018c1b   ; sub_10018c1b
100021ad  add     esp, 0xc
100021b0  push    0x10024898
100021b5  call    dword ptr [0x1002003c]   ; KERNEL32.dll!OutputDebugStringA
100021bb  pop     edi
100021bc  ret     
100021bd  push    esi
100021be  mov     ecx, 7
100021c3  mov     esi, 0x100210c4   ; '(String missing or too large)'
100021c8  mov     edi, 0x10024898
100021cd  rep movsddword ptr es:[edi], dword ptr [esi]
100021cf  movsw   word ptr es:[edi], word ptr [esi]
100021d1  pop     esi
100021d2  push    0x10024898
100021d7  call    dword ptr [0x1002003c]   ; KERNEL32.dll!OutputDebugStringA
100021dd  pop     edi
100021de  ret     

; ---- DIBDisplay_GetDesktopFormat  0x100021e0, 781 bytes
100021e0  mov     eax, dword ptr [esp + 8]
100021e4  sub     esp, 0x94
100021ea  cmp     eax, 8
100021ed  push    ebx
100021ee  push    ebp
100021ef  push    esi
100021f0  push    edi
100021f1  jle     0x100024dd
100021f7  mov     ecx, 0x25
100021fc  xor     eax, eax
100021fe  lea     edi, [esp + 0x10]
10002202  rep stosddword ptr es:[edi], eax
10002204  lea     eax, [esp + 0x10]
10002208  mov     dword ptr [esp + 0x10], 0x94
10002210  push    eax
10002211  call    dword ptr [0x10020034]   ; KERNEL32.dll!GetVersionExA
10002217  cmp     dword ptr [esp + 0x20], 2
1000221c  jne     0x10002338
10002222  mov     ebp, dword ptr [esp + 0xa8]
10002229  push    8
1000222b  push    8
1000222d  push    ebp
1000222e  call    dword ptr [0x10020000]   ; GDI32.dll!CreateCompatibleBitmap
10002234  mov     ebx, eax
10002236  test    ebx, ebx
10002238  je      0x1000242f
1000223e  push    0x34
10002240  call    0x10018ae1   ; _malloc
10002245  mov     esi, eax
10002247  add     esp, 4
1000224a  test    esi, esi
1000224c  jne     0x10002262
1000224e  push    ebx
1000224f  call    dword ptr [0x10020004]   ; GDI32.dll!DeleteObject
10002255  pop     edi
10002256  pop     esi
10002257  pop     ebp
10002258  xor     eax, eax
1000225a  pop     ebx
1000225b  add     esp, 0x94
10002261  ret     
10002262  xor     eax, eax
10002264  mov     ecx, 0xd
10002269  push    eax
1000226a  mov     edi, esi
1000226c  push    esi
1000226d  push    eax
1000226e  rep stosddword ptr es:[edi], eax
10002270  mov     cx, word ptr [esp + 0xb8]
10002278  push    eax
10002279  push    eax
1000227a  push    ebx
1000227b  push    ebp
1000227c  mov     dword ptr [esi], 0x2c
10002282  mov     word ptr [esi + 0xe], cx
10002286  mov     dword ptr [esi + 0x10], 3
1000228d  call    dword ptr [0x10020024]   ; GDI32.dll!GetDIBits
10002293  test    eax, eax
10002295  je      0x1000231b
1000229b  mov     edi, dword ptr [esp + 0xb0]
100022a2  mov     edx, dword ptr [esi + 0x28]
100022a5  mov     ebp, dword ptr [esp + 0xb4]
100022ac  mov     ecx, dword ptr [esp + 0xb8]
100022b3  mov     dword ptr [edi], edx
100022b5  mov     eax, dword ptr [esi + 0x2c]
100022b8  mov     dword ptr [ebp], eax
100022bb  mov     eax, dword ptr [esi + 0x30]
100022be  mov     dword ptr [ecx], eax
100022c0  mov     edx, dword ptr [ebp]
100022c3  push    eax
100022c4  mov     eax, dword ptr [edi]
100022c6  push    edx
100022c7  push    eax
100022c8  push    0x10021158   ; '(%x-%x-%x)\n'
100022cd  call    0x10002180   ; DIBDisplay_DebugPrint
100022d2  push    esi
100022d3  call    0x100189f8   ; sub_100189f8
100022d8  add     esp, 0x14
100022db  push    ebx
100022dc  call    dword ptr [0x10020004]   ; GDI32.dll!DeleteObject
100022e2  mov     ecx, dword ptr [edi]
100022e4  mov     edx, dword ptr [esp + 0xb8]
100022eb  mov     edi, dword ptr [ebp]
100022ee  mov     esi, dword ptr [edx]
100022f0  or      ecx, edi
100022f2  or      ecx, esi
100022f4  and     ecx, 0x7fff
100022fa  cmp     ecx, 0x7fff
10002300  je      0x100024dd
10002306  push    0
10002308  call    dword ptr [0x10020038]   ; KERNEL32.dll!SetLastError
1000230e  pop     edi
1000230f  pop     esi
10002310  pop     ebp
10002311  xor     eax, eax
10002313  pop     ebx
10002314  add     esp, 0x94
1000231a  ret     
1000231b  push    esi
1000231c  call    0x100189f8   ; sub_100189f8
10002321  add     esp, 4
10002324  push    ebx
10002325  call    dword ptr [0x10020004]   ; GDI32.dll!DeleteObject
1000232b  pop     edi
1000232c  pop     esi
1000232d  pop     ebp
1000232e  xor     eax, eax
10002330  pop     ebx
10002331  add     esp, 0x94
10002337  ret     
10002338  push    0
1000233a  push    0
1000233c  push    0
1000233e  push    0x10021150   ; 'Display'
10002343  call    dword ptr [0x10020020]   ; GDI32.dll!CreateDCA
10002349  mov     edi, eax
1000234b  test    edi, edi
1000234d  jne     0x1000235a
1000234f  pop     edi
10002350  pop     esi
10002351  pop     ebp
10002352  pop     ebx
10002353  add     esp, 0x94
10002359  ret     
1000235a  mov     esi, dword ptr [0x10020008]   ; GDI32.dll!GetPixel
10002360  push    0
10002362  push    0
10002364  push    edi
10002365  call    esi
10002367  mov     ebx, eax
10002369  cmp     ebx, -1
1000236c  jne     0x10002382
1000236e  push    edi
1000236f  call    dword ptr [0x1002000c]   ; GDI32.dll!DeleteDC
10002375  pop     edi
10002376  pop     esi
10002377  pop     ebp
10002378  xor     eax, eax
1000237a  pop     ebx
1000237b  add     esp, 0x94
10002381  ret     
10002382  mov     ebp, dword ptr [0x10020010]   ; GDI32.dll!SetPixel
10002388  push    0x80808
1000238d  push    0
1000238f  push    0
10002391  push    edi
10002392  call    ebp
10002394  cmp     eax, -1
10002397  jne     0x100023ad
10002399  push    edi
1000239a  call    dword ptr [0x1002000c]   ; GDI32.dll!DeleteDC
100023a0  pop     edi
100023a1  pop     esi
100023a2  pop     ebp
100023a3  xor     eax, eax
100023a5  pop     ebx
100023a6  add     esp, 0x94
100023ac  ret     
100023ad  push    0
100023af  push    0
100023b1  push    edi
100023b2  call    esi
100023b4  mov     esi, eax
100023b6  and     esi, 0xffffff
100023bc  cmp     esi, -1
100023bf  jne     0x100023d5
100023c1  push    edi
100023c2  call    dword ptr [0x1002000c]   ; GDI32.dll!DeleteDC
100023c8  pop     edi
100023c9  pop     esi
100023ca  pop     ebp
100023cb  xor     eax, eax
100023cd  pop     ebx
100023ce  add     esp, 0x94
100023d4  ret     
100023d5  mov     eax, dword ptr [esp + 0xa8]
100023dc  push    ebx
100023dd  push    0
100023df  push    0
100023e1  push    eax
100023e2  call    ebp
100023e4  push    edi
100023e5  call    dword ptr [0x1002000c]   ; GDI32.dll!DeleteDC
100023eb  push    esi
100023ec  push    0x10021124   ; 'DIBDisplay: Desktop pixel format = 0x%X '
100023f1  call    0x10002180   ; DIBDisplay_DebugPrint
100023f6  add     esp, 8
100023f9  test    esi, esi
100023fb  je      0x100024a9
10002401  cmp     esi, 0x800
10002407  je      0x10002480
10002409  cmp     esi, 0x80808
1000240f  je      0x1000243c
10002411  push    0x10021108   ; '(Unsupported, using 5-6-5)\n'
10002416  call    0x10002180   ; DIBDisplay_DebugPrint
1000241b  mov     eax, dword ptr [esp + 0xb0]
10002422  add     esp, 4
10002425  cmp     eax, 0xf
10002428  je      0x1000248d
1000242a  cmp     eax, 0x10
1000242d  je      0x1000248d
1000242f  pop     edi
10002430  pop     esi
10002431  pop     ebp
10002432  xor     eax, eax
10002434  pop     ebx
10002435  add     esp, 0x94
1000243b  ret     
1000243c  push    0x100210fc   ; '(8-8-8)\n'
10002441  call    0x10002180   ; DIBDisplay_DebugPrint
10002446  mov     ecx, dword ptr [esp + 0xb4]
1000244d  mov     edx, dword ptr [esp + 0xb8]
10002454  mov     eax, dword ptr [esp + 0xbc]
1000245b  add     esp, 4
1000245e  mov     dword ptr [ecx], 0xff0000
10002464  mov     dword ptr [edx], 0xff00
1000246a  pop     edi
1000246b  pop     esi
1000246c  mov     dword ptr [eax], 0xff
10002472  pop     ebp
10002473  mov     eax, 1
10002478  pop     ebx
10002479  add     esp, 0x94
1000247f  ret     
10002480  push    0x100210f0   ; '(5-6-5)\n'
10002485  call    0x10002180   ; DIBDisplay_DebugPrint
1000248a  add     esp, 4
1000248d  mov     ecx, dword ptr [esp + 0xb0]
10002494  mov     edx, dword ptr [esp + 0xb4]
1000249b  mov     dword ptr [ecx], 0xf800
100024a1  mov     dword ptr [edx], 0x7e0
100024a7  jmp     0x100024d0
100024a9  push    0x100210e4   ; '(5-5-5)\n'
100024ae  call    0x10002180   ; DIBDisplay_DebugPrint
100024b3  mov     ecx, dword ptr [esp + 0xb4]
100024ba  mov     edx, dword ptr [esp + 0xb8]
100024c1  add     esp, 4
100024c4  mov     dword ptr [ecx], 0x7c00
100024ca  mov     dword ptr [edx], 0x3e0
100024d0  mov     eax, dword ptr [esp + 0xb8]
100024d7  mov     dword ptr [eax], 0x1f
100024dd  pop     edi
100024de  pop     esi
100024df  pop     ebp
100024e0  mov     eax, 1
100024e5  pop     ebx
100024e6  add     esp, 0x94
100024ec  ret     

; ---- DIBDisplay_Destroy  0x100024f0, 35 bytes
100024f0  push    esi
100024f1  push    edi
100024f2  mov     edi, dword ptr [esp + 0xc]
100024f6  mov     esi, dword ptr [edi]
100024f8  lea     eax, [esi + 0x1c]
100024fb  push    eax
100024fc  call    0x10002520   ; sub_10002520
10002501  push    esi
10002502  call    0x100189f8   ; sub_100189f8
10002507  add     esp, 8
1000250a  mov     dword ptr [edi], 0
10002510  pop     edi
10002511  pop     esi
10002512  ret     

; ---- sub_10002520  0x10002520, 51 bytes
10002520  push    esi
10002521  mov     esi, dword ptr [esp + 8]
10002525  mov     eax, dword ptr [esi + 0xc]
10002528  test    eax, eax
1000252a  je      0x1000253c
1000252c  push    eax
1000252d  call    0x100189f8   ; sub_100189f8
10002532  add     esp, 4
10002535  mov     dword ptr [esi + 0xc], 0
1000253c  mov     eax, dword ptr [esi + 0x10]
1000253f  test    eax, eax
10002541  je      0x10002551
10002543  push    eax
10002544  call    dword ptr [0x10020004]   ; GDI32.dll!DeleteObject
1000254a  mov     dword ptr [esi + 0x10], 0
10002551  pop     esi
10002552  ret     

; ---- DIBDisplay_Lock  0x10002560, 35 bytes
10002560  mov     eax, dword ptr [esp + 4]
10002564  mov     edx, dword ptr [esp + 8]
10002568  mov     ecx, dword ptr [eax + 0x30]
1000256b  mov     dword ptr [edx], ecx
1000256d  mov     edx, dword ptr [esp + 0xc]
10002571  mov     ecx, dword ptr [eax + 0xc]
10002574  mov     dword ptr [edx], ecx
10002576  mov     dword ptr [eax + 4], 1
1000257d  mov     eax, 1
10002582  ret     

; ---- DIBDisplay_Unlock  0x10002590, 17 bytes
10002590  mov     eax, dword ptr [esp + 4]
10002594  mov     dword ptr [eax + 4], 0
1000259b  mov     eax, 1
100025a0  ret     

; ---- DIBDisplay_GetPixelFormat  0x100025b0, 256 bytes
100025b0  sub     esp, 0xc
100025b3  mov     ecx, dword ptr [esp + 0x10]
100025b7  push    ebx
100025b8  push    ebp
100025b9  push    esi
100025ba  mov     eax, dword ptr [ecx + 8]
100025bd  push    edi
100025be  cdq     
100025bf  and     edx, 7
100025c2  xor     esi, esi
100025c4  add     eax, edx
100025c6  mov     edx, dword ptr [esp + 0x24]
100025ca  xor     ebx, ebx
100025cc  xor     edi, edi
100025ce  sar     eax, 3
100025d1  mov     dword ptr [edx], eax
100025d3  mov     edx, dword ptr [ecx + 0x1c]
100025d6  mov     eax, dword ptr [ecx + 0x20]
100025d9  mov     ecx, dword ptr [ecx + 0x24]
100025dc  mov     dword ptr [esp + 0x24], ecx
100025e0  mov     dword ptr [esp + 0x10], esi
100025e4  mov     dword ptr [esp + 0x14], esi
100025e8  mov     dword ptr [esp + 0x18], esi
100025ec  mov     dword ptr [esp + 0x20], eax
100025f0  mov     ecx, 0x1f
100025f5  mov     eax, 1
100025fa  shl     eax, cl
100025fc  test    edx, eax
100025fe  je      0x10002604
10002600  mov     dword ptr [esp + 0x10], ecx
10002604  mov     ebp, dword ptr [esp + 0x20]
10002608  test    ebp, eax
1000260a  je      0x10002610
1000260c  mov     dword ptr [esp + 0x14], ecx
10002610  mov     ebp, dword ptr [esp + 0x24]
10002614  test    ebp, eax
10002616  je      0x1000261c
10002618  mov     dword ptr [esp + 0x18], ecx
1000261c  dec     ecx
1000261d  jns     0x100025f5
1000261f  xor     ecx, ecx
10002621  mov     eax, 1
10002626  shl     eax, cl
10002628  test    edx, eax
1000262a  je      0x10002635
1000262c  mov     ebp, dword ptr [esp + 0x10]
10002630  mov     ebx, ecx
10002632  sub     ebx, ebp
10002634  inc     ebx
10002635  mov     ebp, dword ptr [esp + 0x20]
10002639  test    ebp, eax
1000263b  je      0x10002646
1000263d  mov     ebp, dword ptr [esp + 0x14]
10002641  mov     edi, ecx
10002643  sub     edi, ebp
10002645  inc     edi
10002646  mov     ebp, dword ptr [esp + 0x24]
1000264a  test    ebp, eax
1000264c  je      0x10002657
1000264e  mov     eax, dword ptr [esp + 0x18]
10002652  mov     esi, ecx
10002654  sub     esi, eax
10002656  inc     esi
10002657  inc     ecx
10002658  cmp     ecx, 0x1f
1000265b  jle     0x10002621
1000265d  mov     eax, dword ptr [esp + 0x28]
10002661  mov     ecx, dword ptr [esp + 0x10]
10002665  mov     dword ptr [eax], ecx
10002667  mov     eax, dword ptr [esp + 0x34]
1000266b  mov     ecx, dword ptr [esp + 0x14]
1000266f  mov     dword ptr [eax], ecx
10002671  mov     eax, dword ptr [esp + 0x40]
10002675  mov     ecx, dword ptr [esp + 0x18]
10002679  mov     dword ptr [eax], ecx
1000267b  mov     eax, dword ptr [esp + 0x2c]
1000267f  mov     ecx, dword ptr [esp + 0x38]
10002683  mov     dword ptr [eax], edx
10002685  mov     edx, dword ptr [esp + 0x20]
10002689  mov     eax, dword ptr [esp + 0x44]
1000268d  mov     dword ptr [ecx], edx
1000268f  mov     ecx, dword ptr [esp + 0x30]
10002693  mov     edx, dword ptr [esp + 0x3c]
10002697  mov     dword ptr [eax], ebp
10002699  mov     eax, dword ptr [esp + 0x48]
1000269d  mov     dword ptr [ecx], ebx
1000269f  mov     dword ptr [edx], edi
100026a1  mov     dword ptr [eax], esi
100026a3  pop     edi
100026a4  pop     esi
100026a5  pop     ebp
100026a6  mov     eax, 1
100026ab  pop     ebx
100026ac  add     esp, 0xc
100026af  ret     

; ---- sub_100026b0  0x100026b0, 64 bytes
100026b0  mov     eax, dword ptr [esp + 4]
100026b4  mov     edx, dword ptr [esp + 8]
100026b8  mov     ecx, dword ptr [eax]
100026ba  mov     dword ptr [edx], ecx
100026bc  mov     ecx, dword ptr [eax]
100026be  mov     edx, dword ptr [esp + 0x14]
100026c2  test    ecx, ecx
100026c4  mov     ecx, dword ptr [esp + 0x18]
100026c8  push    ecx
100026c9  mov     ecx, dword ptr [esp + 0x14]
100026cd  push    edx
100026ce  mov     edx, dword ptr [esp + 0x14]
100026d2  push    ecx
100026d3  push    edx
100026d4  jne     0x100026e3
100026d6  mov     eax, dword ptr [eax + 4]
100026d9  push    eax
100026da  call    0x10001d80   ; DIBDisplay_GetInfo
100026df  add     esp, 0x14
100026e2  ret     
100026e3  mov     eax, dword ptr [eax + 8]
100026e6  push    eax
100026e7  call    0x100012c0   ; DDrawDisplay_GetInfo
100026ec  add     esp, 0x14
100026ef  ret     

; ---- sub_100026f0  0x100026f0, 85 bytes
100026f0  mov     eax, dword ptr [esp + 4]
100026f4  mov     edx, dword ptr [esp + 0x28]
100026f8  cmp     dword ptr [eax], 0
100026fb  mov     ecx, dword ptr [esp + 0x2c]
100026ff  push    ecx
10002700  mov     ecx, dword ptr [esp + 0x28]
10002704  push    edx
10002705  mov     edx, dword ptr [esp + 0x28]
10002709  push    ecx
1000270a  mov     ecx, dword ptr [esp + 0x28]
1000270e  push    edx
1000270f  mov     edx, dword ptr [esp + 0x28]
10002713  push    ecx
10002714  mov     ecx, dword ptr [esp + 0x28]
10002718  push    edx
10002719  mov     edx, dword ptr [esp + 0x28]
1000271d  push    ecx
1000271e  mov     ecx, dword ptr [esp + 0x28]
10002722  push    edx
10002723  mov     edx, dword ptr [esp + 0x28]
10002727  push    ecx
10002728  push    edx
10002729  jne     0x10002738
1000272b  mov     eax, dword ptr [eax + 4]
1000272e  push    eax
1000272f  call    0x100025b0   ; DIBDisplay_GetPixelFormat
10002734  add     esp, 0x2c
10002737  ret     
10002738  mov     eax, dword ptr [eax + 8]
1000273b  push    eax
1000273c  call    0x10001a80   ; DDrawDisplay_GetPixelFormat
10002741  add     esp, 0x2c
10002744  ret     

; ---- sub_10002750  0x10002750, 35 bytes
10002750  mov     eax, dword ptr [esp + 4]
10002754  cmp     dword ptr [eax], 0
10002757  jne     0x10002766
10002759  mov     eax, dword ptr [eax + 4]
1000275c  push    eax
1000275d  call    0x10001e10   ; DIBDisplay_Blit
10002762  add     esp, 4
10002765  ret     
10002766  mov     ecx, dword ptr [eax + 8]
10002769  push    ecx
1000276a  call    0x10001530   ; DDrawDisplay_BlitOrFlip
1000276f  add     esp, 4
10002772  ret     

; ---- sub_10002780  0x10002780, 40 bytes
10002780  mov     eax, dword ptr [esp + 4]
10002784  cmp     dword ptr [eax], 0
10002787  mov     ecx, dword ptr [esp + 8]
1000278b  push    ecx
1000278c  jne     0x1000279b
1000278e  mov     edx, dword ptr [eax + 4]
10002791  push    edx
10002792  call    0x10001e80   ; DIBDisplay_Clear
10002797  add     esp, 8
1000279a  ret     
1000279b  mov     edx, dword ptr [eax + 8]
1000279e  push    edx
1000279f  call    0x10001b90   ; DDrawDisplay_Clear
100027a4  add     esp, 8
100027a7  ret     

; ---- sub_100027b0  0x100027b0, 45 bytes
100027b0  mov     eax, dword ptr [esp + 4]
100027b4  mov     edx, dword ptr [esp + 8]
100027b8  cmp     dword ptr [eax], 0
100027bb  mov     ecx, dword ptr [esp + 0xc]
100027bf  push    ecx
100027c0  push    edx
100027c1  jne     0x100027d0
100027c3  mov     eax, dword ptr [eax + 4]
100027c6  push    eax
100027c7  call    0x10002560   ; DIBDisplay_Lock
100027cc  add     esp, 0xc
100027cf  ret     
100027d0  mov     eax, dword ptr [eax + 8]
100027d3  push    eax
100027d4  call    0x10001380   ; DDrawDisplay_Lock
100027d9  add     esp, 0xc
100027dc  ret     

; ---- sub_100027e0  0x100027e0, 35 bytes
100027e0  mov     eax, dword ptr [esp + 4]
100027e4  cmp     dword ptr [eax], 0
100027e7  jne     0x100027f6
100027e9  mov     eax, dword ptr [eax + 4]
100027ec  push    eax
100027ed  call    0x10002590   ; DIBDisplay_Unlock
100027f2  add     esp, 4
100027f5  ret     
100027f6  mov     ecx, dword ptr [eax + 8]
100027f9  push    ecx
100027fa  call    0x100014d0   ; DDrawDisplay_Unlock
100027ff  add     esp, 4
10002802  ret     

; ---- sub_10002810  0x10002810, 33 bytes
10002810  mov     eax, dword ptr [esp + 4]
10002814  cmp     dword ptr [eax], 0
10002817  jne     0x1000281f
10002819  mov     eax, 1
1000281e  ret     
1000281f  mov     ecx, dword ptr [esp + 8]
10002823  mov     edx, dword ptr [eax + 8]
10002826  push    ecx
10002827  push    edx
10002828  call    0x10001c30   ; DDrawDisplay_SetActive
1000282d  add     esp, 8
10002830  ret     

; ---- sub_10002840  0x10002840, 62 bytes
10002840  push    ebx
10002841  mov     ebx, dword ptr [esp + 8]
10002845  push    esi
10002846  push    edi
10002847  mov     esi, dword ptr [ebx]
10002849  cmp     dword ptr [esi], 0
1000284c  jne     0x10002859
1000284e  lea     edi, [esi + 4]
10002851  push    edi
10002852  call    0x100024f0   ; DIBDisplay_Destroy
10002857  jmp     0x10002862
10002859  lea     edi, [esi + 8]
1000285c  push    edi
1000285d  call    0x100012f0   ; DDrawDisplay_Destroy
10002862  add     esp, 4
10002865  mov     dword ptr [edi], 0
1000286b  push    esi
1000286c  call    0x100189f8   ; sub_100189f8
10002871  add     esp, 4
10002874  mov     dword ptr [ebx], 0
1000287a  pop     edi
1000287b  pop     esi
1000287c  pop     ebx
1000287d  ret     

; ---- sub_10002880  0x10002880, 136 bytes
10002880  push    esi
10002881  push    0xc
10002883  call    0x10018ae1   ; _malloc
10002888  mov     esi, eax
1000288a  add     esp, 4
1000288d  test    esi, esi
1000288f  je      0x10002900
10002891  mov     eax, dword ptr [esp + 0xc]
10002895  mov     dword ptr [esi + 4], 0
1000289c  test    eax, eax
1000289e  mov     dword ptr [esi], eax
100028a0  mov     dword ptr [esi + 8], 0
100028a7  jne     0x100028cf
100028a9  mov     eax, dword ptr [esp + 0x1c]
100028ad  mov     ecx, dword ptr [esp + 0x18]
100028b1  mov     edx, dword ptr [esp + 0x14]
100028b5  push    eax
100028b6  mov     eax, dword ptr [esp + 0x14]
100028ba  push    ecx
100028bb  mov     ecx, dword ptr [esp + 0x10]
100028bf  push    edx
100028c0  push    eax
100028c1  push    ecx
100028c2  call    0x10001ee0   ; DIBDisplay_Create
100028c7  add     esp, 0x14
100028ca  mov     dword ptr [esi + 4], eax
100028cd  jmp     0x100028f3
100028cf  mov     edx, dword ptr [esp + 0x1c]
100028d3  mov     eax, dword ptr [esp + 0x18]
100028d7  mov     ecx, dword ptr [esp + 0x14]
100028db  push    edx
100028dc  mov     edx, dword ptr [esp + 0x14]
100028e0  push    eax
100028e1  mov     eax, dword ptr [esp + 0x10]
100028e5  push    ecx
100028e6  push    edx
100028e7  push    eax
100028e8  call    0x10001670   ; DDrawDisplay_Create
100028ed  add     esp, 0x14
100028f0  mov     dword ptr [esi + 8], eax
100028f3  test    eax, eax
100028f5  jne     0x10002904
100028f7  push    esi
100028f8  call    0x100189f8   ; sub_100189f8
100028fd  add     esp, 4
10002900  xor     eax, eax
10002902  pop     esi
10002903  ret     
10002904  mov     eax, esi
10002906  pop     esi
10002907  ret     

; ---- sub_10002910  0x10002910, 42 bytes
10002910  mov     eax, dword ptr [esp + 4]
10002914  mov     ecx, dword ptr [esp + 0xc]
10002918  mov     edx, dword ptr [esp + 8]
1000291c  cmp     eax, 1
1000291f  mov     eax, dword ptr [esp + 0x10]
10002923  push    eax
10002924  push    ecx
10002925  push    edx
10002926  jne     0x10002931
10002928  call    0x10001c80   ; DDrawDisplay_EnumModes
1000292d  add     esp, 0xc
10002930  ret     
10002931  call    0x10001db0   ; DIBDisplay_EnumModes
10002936  add     esp, 0xc
10002939  ret     

; ---- ModeList_Create  0x10002940, 29 bytes
10002940  push    0x104
10002945  call    0x10018ae1   ; _malloc
1000294a  add     esp, 4
1000294d  test    eax, eax
1000294f  jne     0x10002952
10002951  ret     
10002952  mov     dword ptr [eax + 0x100], 0
1000295c  ret     

; ---- ModeList_Destroy  0x10002960, 24 bytes
10002960  push    esi
10002961  mov     esi, dword ptr [esp + 8]
10002965  mov     eax, dword ptr [esi]
10002967  push    eax
10002968  call    0x100189f8   ; sub_100189f8
1000296d  add     esp, 4
10002970  mov     dword ptr [esi], 0
10002976  pop     esi
10002977  ret     

; ---- ModeList_Count  0x10002980, 11 bytes
10002980  mov     eax, dword ptr [esp + 4]
10002984  mov     eax, dword ptr [eax + 0x100]
1000298a  ret     

; ---- ModeList_Add  0x10002990, 98 bytes
10002990  mov     eax, dword ptr [esp + 4]
10002994  mov     ecx, dword ptr [eax + 0x100]
1000299a  cmp     ecx, 0x10
1000299d  jge     0x100029ef
1000299f  mov     edx, dword ptr [esp + 8]
100029a3  shl     ecx, 4
100029a6  mov     dword ptr [ecx + eax], edx
100029a9  mov     ecx, dword ptr [eax + 0x100]
100029af  mov     edx, dword ptr [esp + 0xc]
100029b3  shl     ecx, 4
100029b6  mov     dword ptr [ecx + eax + 4], edx
100029ba  mov     ecx, dword ptr [eax + 0x100]
100029c0  mov     edx, dword ptr [esp + 0x10]
100029c4  shl     ecx, 4
100029c7  mov     dword ptr [ecx + eax + 8], edx
100029cb  mov     ecx, dword ptr [eax + 0x100]
100029d1  mov     edx, dword ptr [esp + 0x14]
100029d5  shl     ecx, 4
100029d8  mov     dword ptr [ecx + eax + 0xc], edx
100029dc  mov     ecx, dword ptr [eax + 0x100]
100029e2  inc     ecx
100029e3  mov     dword ptr [eax + 0x100], ecx
100029e9  mov     eax, 1
100029ee  ret     
100029ef  xor     eax, eax
100029f1  ret     

; ---- ModeList_Get  0x10002a00, 69 bytes
10002a00  mov     eax, dword ptr [esp + 8]
10002a04  test    eax, eax
10002a06  jl      0x10002a42
10002a08  mov     ecx, dword ptr [esp + 4]
10002a0c  cmp     eax, dword ptr [ecx + 0x100]
10002a12  jg      0x10002a42
10002a14  mov     edx, dword ptr [esp + 0xc]
10002a18  shl     eax, 4
10002a1b  add     eax, ecx
10002a1d  mov     ecx, dword ptr [eax]
10002a1f  mov     dword ptr [edx], ecx
10002a21  mov     edx, dword ptr [esp + 0x10]
10002a25  mov     ecx, dword ptr [eax + 4]
10002a28  mov     dword ptr [edx], ecx
10002a2a  mov     edx, dword ptr [esp + 0x14]
10002a2e  mov     ecx, dword ptr [eax + 8]
10002a31  mov     dword ptr [edx], ecx
10002a33  mov     ecx, dword ptr [esp + 0x18]
10002a37  mov     eax, dword ptr [eax + 0xc]
10002a3a  mov     dword ptr [ecx], eax
10002a3c  mov     eax, 1
10002a41  ret     
10002a42  xor     eax, eax
10002a44  ret     

; ---- DRV_DrawDecal  0x10002a50, 439 bytes
10002a50  push    ebp
10002a51  mov     ebp, esp
10002a53  mov     eax, dword ptr [0x10025bfc]
10002a58  push    ebx
10002a59  push    esi
10002a5a  push    edi
10002a5b  test    eax, eax
10002a5d  je      0x10002bfb
10002a63  mov     esi, dword ptr [ecx + 4]
10002a66  mov     dword ptr [0x100258b0], esi
10002a6c  mov     eax, dword ptr [ecx + 8]
10002a6f  mov     dword ptr [0x100258a4], eax
10002a74  mov     edi, dword ptr [ecx + 4]
10002a77  mov     dword ptr [0x10025898], edi
10002a7d  mov     eax, dword ptr [ecx + 8]
10002a80  mov     dword ptr [0x100258bc], eax
10002a85  mov     ecx, dword ptr [ecx + 0x18]
10002a88  test    edx, edx
10002a8a  mov     dword ptr [0x100258b8], ecx
10002a90  je      0x10002abb
10002a92  mov     eax, dword ptr [edx + 4]
10002a95  mov     ebx, dword ptr [edx]
10002a97  imul    eax, edi
10002a9a  add     eax, ebx
10002a9c  lea     ecx, [ecx + eax*2]
10002a9f  mov     dword ptr [0x100258b8], ecx
10002aa5  mov     eax, dword ptr [edx + 0xc]
10002aa8  sub     eax, dword ptr [edx + 4]
10002aab  mov     dword ptr [0x100258bc], eax
10002ab0  mov     edi, dword ptr [edx + 8]
10002ab3  sub     edi, dword ptr [edx]
10002ab5  mov     dword ptr [0x10025898], edi
10002abb  mov     ebx, dword ptr [ebp + 8]
10002abe  test    ebx, ebx
10002ac0  jge     0x10002ae2
10002ac2  add     edi, ebx
10002ac4  test    edi, edi
10002ac6  jle     0x10002bfb
10002acc  neg     ebx
10002ace  mov     dword ptr [0x10025898], edi
10002ad4  lea     ecx, [ecx + ebx*2]
10002ad7  xor     ebx, ebx
10002ad9  mov     dword ptr [0x100258b8], ecx
10002adf  mov     dword ptr [ebp + 8], ebx
10002ae2  mov     edx, dword ptr [ebp + 0xc]
10002ae5  test    edx, edx
10002ae7  jge     0x10002b08
10002ae9  add     eax, edx
10002aeb  test    eax, eax
10002aed  jle     0x10002bfb
10002af3  imul    esi, edx
10002af6  neg     esi
10002af8  mov     dword ptr [0x100258bc], eax
10002afd  xor     edx, edx
10002aff  lea     ecx, [ecx + esi*2]
10002b02  mov     dword ptr [0x100258b8], ecx
10002b08  mov     ecx, dword ptr [0x10025bc0]
10002b0e  cmp     ebx, ecx
10002b10  jge     0x10002bfb
10002b16  cmp     edx, dword ptr [0x10025bc4]
10002b1c  jge     0x10002bfb
10002b22  lea     esi, [edi + ebx]
10002b25  lea     ebx, [ecx - 1]
10002b28  cmp     esi, ebx
10002b2a  jl      0x10002b38
10002b2c  sub     ecx, dword ptr [ebp + 8]
10002b2f  dec     ecx
10002b30  mov     edi, ecx
10002b32  mov     dword ptr [0x10025898], edi
10002b38  mov     ecx, dword ptr [0x10025bc4]
10002b3e  lea     esi, [eax + edx]
10002b41  lea     ebx, [ecx - 1]
10002b44  cmp     esi, ebx
10002b46  jl      0x10002b52
10002b48  sub     ecx, edx
10002b4a  dec     ecx
10002b4b  mov     eax, ecx
10002b4d  mov     dword ptr [0x100258bc], eax
10002b52  test    edi, edi
10002b54  jle     0x10002bfb
10002b5a  test    eax, eax
10002b5c  jle     0x10002bfb
10002b62  mov     eax, dword ptr [0x10025bc8]
10002b67  mov     ecx, dword ptr [ebp + 8]
10002b6a  sar     eax, 1
10002b6c  imul    eax, edx
10002b6f  add     eax, ecx
10002b71  mov     ecx, dword ptr [0x10025bbc]
10002b77  lea     edx, [ecx + eax*2]
10002b7a  mov     dword ptr [0x100258a0], edx
10002b80  push    ecx
10002b81  push    esi
10002b82  push    edi
10002b83  push    ebp
10002b84  mov     ebp, dword ptr [0x100258a0]
10002b8a  mov     edi, dword ptr [0x100258b8]
10002b90  mov     ecx, dword ptr [0x10025898]
10002b96  mov     edx, dword ptr [0x10025bc8]
10002b9c  sub     edx, ecx
10002b9e  sub     edx, ecx
10002ba0  mov     dword ptr [0x100258a8], edx
10002ba6  mov     edx, dword ptr [0x100258b0]
10002bac  add     edx, dword ptr [0x100258b0]
10002bb2  sub     edx, ecx
10002bb4  sub     edx, ecx
10002bb6  mov     dword ptr [0x100258ac], edx
10002bbc  mov     ecx, dword ptr [0x100258bc]
10002bc2  push    ecx
10002bc3  mov     ecx, dword ptr [0x10025898]
10002bc9  shl     ecx, 1
10002bcb  add     ebp, ecx
10002bcd  add     edi, ecx
10002bcf  neg     ecx
10002bd1  mov     ax, word ptr [edi + ecx]
10002bd5  cmp     ax, 1
10002bd9  je      0x10002be0
10002bdb  mov     word ptr [ebp + ecx], ax
10002be0  add     ecx, 2
10002be3  jne     0x10002bd1
10002be5  add     ebp, dword ptr [0x100258a8]
10002beb  add     edi, dword ptr [0x100258ac]
10002bf1  pop     ecx
10002bf2  sub     ecx, 1
10002bf5  jne     0x10002bc2
10002bf7  pop     ebp
10002bf8  pop     edi
10002bf9  pop     esi
10002bfa  pop     ecx
10002bfb  pop     edi
10002bfc  pop     esi
10002bfd  mov     eax, 1
10002c02  pop     ebx
10002c03  pop     ebp
10002c04  ret     8

; ---- Ram_Allocate  0x10002c10, 35 bytes
10002c10  push    esi
10002c11  push    edi
10002c12  mov     edi, dword ptr [esp + 0xc]
10002c16  push    edi
10002c17  call    0x10018ae1   ; _malloc
10002c1c  mov     esi, eax
10002c1e  add     esp, 4
10002c21  test    esi, esi
10002c23  jne     0x10002c2e
10002c25  call    0x10002c40   ; sub_10002c40
10002c2a  test    eax, eax
10002c2c  jne     0x10002c16
10002c2e  mov     eax, esi
10002c30  pop     edi
10002c31  pop     esi
10002c32  ret     

; ---- sub_10002c40  0x10002c40, 23 bytes
10002c40  mov     eax, dword ptr [0x100258c4]
10002c45  test    eax, eax
10002c47  je      0x10002c54
10002c49  mov     eax, dword ptr [0x100258c8]
10002c4e  test    eax, eax
10002c50  je      0x10002c54
10002c52  jmp     eax
10002c54  xor     eax, eax
10002c56  ret     

; ---- Ram_Free  0x10002c60, 17 bytes
10002c60  mov     eax, dword ptr [esp + 4]
10002c64  push    eax
10002c65  call    0x100189f8   ; sub_100189f8
10002c6a  pop     ecx
10002c6b  ret     
10002c6c  nop     
10002c6d  nop     
10002c6e  nop     
10002c6f  nop     
10002c70  ret     

; ---- ZBuffer_Clear  0x10002c80, 39 bytes
10002c80  mov     eax, dword ptr [esp + 4]
10002c84  push    edi
10002c85  mov     edi, dword ptr [0x10025958]
10002c8b  mov     ecx, dword ptr [eax + 0xc]
10002c8e  imul    ecx, dword ptr [eax + 8]
10002c92  shl     ecx, 1
10002c94  mov     edx, ecx
10002c96  or      eax, 0xffffffff
10002c99  shr     ecx, 2
10002c9c  rep stosddword ptr es:[edi], eax
10002c9e  mov     ecx, edx
10002ca0  and     ecx, 3
10002ca3  rep stosbbyte ptr es:[edi], al
10002ca5  pop     edi
10002ca6  ret     

; ---- DRV_SetActive  0x10002cb0, 27 bytes
10002cb0  mov     eax, dword ptr [0x10025bf4]
10002cb5  push    ecx
10002cb6  push    eax
10002cb7  mov     dword ptr [0x10025bfc], ecx
10002cbd  call    0x10002810   ; sub_10002810
10002cc2  add     esp, 8
10002cc5  mov     eax, 1
10002cca  ret     

; ---- DRV_Init  0x10002cd0, 733 bytes
10002cd0  sub     esp, 0x1c
10002cd3  push    ebx
10002cd4  push    esi
10002cd5  mov     ebx, 1
10002cda  push    edi
10002cdb  push    ebx
10002cdc  mov     esi, ecx
10002cde  push    0x100258d0
10002ce3  call    0x10003000   ; SubDrivers_Init
10002ce8  add     esp, 8
10002ceb  test    eax, eax
10002ced  je      0x10002fa4
10002cf3  mov     eax, dword ptr [esi + 0x200]
10002cf9  xor     edi, edi
10002cfb  cmp     eax, edi
10002cfd  jl      0x10002f97
10002d03  cmp     eax, dword ptr [0x100258d4]
10002d09  jge     0x10002f97
10002d0f  call    0x10001050   ; Cpu_Has3DNow
10002d14  mov     dword ptr [0x10194814], eax
10002d19  call    0x10001240   ; Cpu_DetectMMX
10002d1e  mov     dword ptr [0x10194818], eax
10002d23  lea     eax, [esp + 0xc]
10002d27  lea     ecx, [esp + 0x10]
10002d2b  push    eax
10002d2c  lea     edx, [esp + 0x18]
10002d30  push    ecx
10002d31  lea     eax, [esp + 0x20]
10002d35  push    edx
10002d36  push    eax
10002d37  mov     eax, dword ptr [esi + 0x200]
10002d3d  mov     ecx, dword ptr [esi + 0x404]
10002d43  mov     edx, eax
10002d45  shl     edx, 5
10002d48  add     edx, eax
10002d4a  push    ecx
10002d4b  mov     eax, dword ptr [edx*8 + 0x10025aa8]
10002d52  push    eax
10002d53  call    0x10002a00   ; ModeList_Get
10002d58  add     esp, 0x18
10002d5b  test    eax, eax
10002d5d  je      0x10002f97
10002d63  mov     ecx, dword ptr [esp + 0xc]
10002d67  mov     edx, dword ptr [esp + 0x10]
10002d6b  mov     eax, dword ptr [esp + 0x14]
10002d6f  push    ecx
10002d70  push    edx
10002d71  push    eax
10002d72  mov     eax, dword ptr [esi + 0x200]
10002d78  mov     ecx, dword ptr [esp + 0x24]
10002d7c  mov     edx, eax
10002d7e  push    ecx
10002d7f  mov     ecx, dword ptr [esi + 0x610]
10002d85  shl     edx, 5
10002d88  add     edx, eax
10002d8a  mov     eax, dword ptr [edx*8 + 0x10025aa4]
10002d91  push    eax
10002d92  push    ecx
10002d93  call    0x10002880   ; sub_10002880
10002d98  add     esp, 0x18
10002d9b  cmp     eax, edi
10002d9d  mov     dword ptr [0x10025bf4], eax
10002da2  je      0x10002f97
10002da8  lea     edx, [esp + 0x1c]
10002dac  lea     ecx, [esp + 0x20]
10002db0  push    edx
10002db1  push    ecx
10002db2  push    0x10025bc4
10002db7  lea     edx, [esp + 0x30]
10002dbb  push    0x10025bc0
10002dc0  push    edx
10002dc1  push    eax
10002dc2  call    0x100026b0   ; sub_100026b0
10002dc7  mov     eax, dword ptr [0x10025bc4]
10002dcc  lea     ecx, [eax + eax*4]
10002dcf  lea     edx, [eax + ecx*2]
10002dd2  shl     edx, 1
10002dd4  push    edx
10002dd5  push    eax
10002dd6  mov     eax, dword ptr [0x10025bc0]
10002ddb  push    eax
10002ddc  call    0x10015fb0   ; SpanBuffer_Allocate
10002de1  add     esp, 0x24
10002de4  test    eax, eax
10002de6  jne     0x10002e08
10002de8  push    0x10025bf4
10002ded  call    0x10002840   ; sub_10002840
10002df2  push    0x100258d0
10002df7  call    0x10002fb0   ; SubDrivers_Release
10002dfc  add     esp, 8
10002dff  xor     eax, eax
10002e01  pop     edi
10002e02  pop     esi
10002e03  pop     ebx
10002e04  add     esp, 0x1c
10002e07  ret     
10002e08  push    0x10025bf0
10002e0d  mov     ecx, dword ptr [0x10025bf4]
10002e13  push    0x10025be4
10002e18  push    0x10025bd8
10002e1d  push    0x10025bec
10002e22  push    0x10025be0
10002e27  push    0x10025bd4
10002e2c  push    0x10025be8
10002e31  push    0x10025bdc
10002e36  push    0x10025bd0
10002e3b  push    0x10025bcc
10002e40  push    ecx
10002e41  call    0x100026f0   ; sub_100026f0
10002e46  add     esp, 0x2c
10002e49  test    eax, eax
10002e4b  jne     0x10002e6d
10002e4d  push    0x10025bf4
10002e52  call    0x10002840   ; sub_10002840
10002e57  push    0x100258d0
10002e5c  call    0x10002fb0   ; SubDrivers_Release
10002e61  add     esp, 8
10002e64  xor     eax, eax
10002e66  pop     edi
10002e67  pop     esi
10002e68  pop     ebx
10002e69  add     esp, 0x1c
10002e6c  ret     
10002e6d  mov     edx, dword ptr [0x10025be8]
10002e73  mov     eax, dword ptr [0x10025bec]
10002e78  add     eax, edx
10002e7a  mov     edx, dword ptr [0x10025bf0]
10002e80  add     eax, edx
10002e82  sub     eax, 0xf
10002e85  je      0x10002e92
10002e87  dec     eax
10002e88  jne     0x10002f97
10002e8e  mov     ecx, ebx
10002e90  jmp     0x10002e94
10002e92  xor     ecx, ecx
10002e94  xor     edx, edx
10002e96  call    0x10015d20   ; Rop_SelectTable
10002e9b  test    eax, eax
10002e9d  je      0x10002f97
10002ea3  mov     ecx, dword ptr [0x10025bc0]
10002ea9  mov     dword ptr [esp + 0x18], edi
10002ead  imul    ecx, dword ptr [0x10025bc4]
10002eb4  shl     ecx, 1
10002eb6  push    ecx
10002eb7  call    0x10002c10   ; Ram_Allocate
10002ebc  mov     esi, eax
10002ebe  add     esp, 4
10002ec1  cmp     esi, edi
10002ec3  jne     0x10002ee5
10002ec5  push    0x10025bf4
10002eca  call    0x10002840   ; sub_10002840
10002ecf  push    0x100258d0
10002ed4  call    0x10002fb0   ; SubDrivers_Release
10002ed9  add     esp, 8
10002edc  xor     eax, eax
10002ede  pop     edi
10002edf  pop     esi
10002ee0  pop     ebx
10002ee1  add     esp, 0x1c
10002ee4  ret     
10002ee5  mov     eax, dword ptr [0x10025bc0]
10002eea  lea     edx, [esp + 0x18]
10002eee  imul    eax, dword ptr [0x10025bc4]
10002ef5  push    edx
10002ef6  push    0x204
10002efb  shl     eax, 1
10002efd  push    eax
10002efe  push    esi
10002eff  call    dword ptr [0x10020030]   ; KERNEL32.dll!VirtualProtect
10002f05  mov     ecx, ebx
10002f07  call    0x10002cb0   ; DRV_SetActive
10002f0c  mov     ecx, dword ptr [0x10025bc4]
10002f12  mov     eax, dword ptr [0x10025bc0]
10002f17  mov     dword ptr [0x100258e4], ecx
10002f1d  mov     dword ptr [0x10025948], ecx
10002f23  push    0x10002c70
10002f28  push    0x10025940
10002f2d  mov     edx, 0x100258dc
10002f32  mov     ecx, 0x20
10002f37  mov     dword ptr [0x100258dc], ebx
10002f3d  mov     dword ptr [0x100258e0], eax
10002f42  mov     dword ptr [0x100258e8], ebx
10002f48  mov     dword ptr [0x100258f4], edi
10002f4e  mov     dword ptr [0x10025934], edi
10002f54  mov     dword ptr [0x10025938], edi
10002f5a  mov     dword ptr [0x1002593c], edi
10002f60  mov     dword ptr [0x10025940], ebx
10002f66  mov     dword ptr [0x10025944], eax
10002f6b  mov     dword ptr [0x1002594c], ebx
10002f71  mov     dword ptr [0x10025958], esi
10002f77  mov     dword ptr [0x10025998], edi
10002f7d  mov     dword ptr [0x1002599c], edi
10002f83  mov     dword ptr [0x100259a0], edi
10002f89  call    0x10017a10   ; Triangle_SetRasterizer
10002f8e  mov     eax, ebx
10002f90  pop     edi
10002f91  pop     esi
10002f92  pop     ebx
10002f93  add     esp, 0x1c
10002f96  ret     
10002f97  push    0x100258d0
10002f9c  call    0x10002fb0   ; SubDrivers_Release
10002fa1  add     esp, 4
10002fa4  pop     edi
10002fa5  pop     esi
10002fa6  xor     eax, eax
10002fa8  pop     ebx
10002fa9  add     esp, 0x1c
10002fac  ret     

; ---- SubDrivers_Release  0x10002fb0, 78 bytes
10002fb0  push    edi
10002fb1  mov     edi, dword ptr [esp + 8]
10002fb5  mov     edx, dword ptr [edi]
10002fb7  dec     edx
10002fb8  mov     eax, edx
10002fba  mov     dword ptr [edi], edx
10002fbc  test    eax, eax
10002fbe  jg      0x10002ffc
10002fc0  mov     eax, dword ptr [edi + 4]
10002fc3  push    ebx
10002fc4  xor     ebx, ebx
10002fc6  test    eax, eax
10002fc8  jle     0x10002ff4
10002fca  push    esi
10002fcb  lea     esi, [edi + 0x1d8]
10002fd1  cmp     dword ptr [esi], 0
10002fd4  je      0x10002fe5
10002fd6  push    esi
10002fd7  call    0x10002960   ; ModeList_Destroy
10002fdc  add     esp, 4
10002fdf  mov     dword ptr [esi], 0
10002fe5  mov     eax, dword ptr [edi + 4]
10002fe8  inc     ebx
10002fe9  add     esi, 0x108
10002fef  cmp     ebx, eax
10002ff1  jl      0x10002fd1
10002ff3  pop     esi
10002ff4  mov     dword ptr [edi + 4], 0
10002ffb  pop     ebx
10002ffc  pop     edi
10002ffd  ret     

; ---- SubDrivers_Init  0x10003000, 284 bytes
10003000  sub     esp, 0x100
10003006  mov     eax, dword ptr [0x10021340]   ; 'v100.3.'
1000300b  mov     ecx, dword ptr [0x10021344]
10003011  push    ebx
10003012  push    ebp
10003013  push    esi
10003014  mov     esi, dword ptr [esp + 0x110]
1000301b  push    edi
1000301c  mov     dword ptr [esp + 0x10], eax
10003020  mov     dword ptr [esp + 0x14], ecx
10003024  mov     ecx, 0x3e
10003029  xor     eax, eax
1000302b  lea     edi, [esp + 0x18]
1000302f  rep stosddword ptr es:[edi], eax
10003031  mov     eax, dword ptr [esi]
10003033  xor     ebp, ebp
10003035  cmp     eax, ebp
10003037  jle     0x1000304c
10003039  inc     eax
1000303a  pop     edi
1000303b  mov     dword ptr [esi], eax
1000303d  pop     esi
1000303e  pop     ebp
1000303f  mov     eax, 1
10003044  pop     ebx
10003045  add     esp, 0x100
1000304b  ret     
1000304c  mov     dword ptr [esi], 1
10003052  mov     dword ptr [esi + 4], ebp
10003055  lea     ebx, [esi + 0x1d8]
1000305b  call    0x10002940   ; ModeList_Create
10003060  test    eax, eax
10003062  mov     dword ptr [ebx], eax
10003064  je      0x10003106
1000306a  push    eax
1000306b  lea     edi, [esp + 0x14]
1000306f  or      ecx, 0xffffffff
10003072  xor     eax, eax
10003074  repne scasbal, byte ptr es:[edi]
10003076  not     ecx
10003078  dec     ecx
10003079  mov     eax, 0x100
1000307e  sub     eax, ecx
10003080  lea     edx, [ebx - 0x104]
10003086  push    eax
10003087  push    edx
10003088  push    ebp
10003089  call    0x10002910   ; sub_10002910
1000308e  add     esp, 0x10
10003091  test    eax, eax
10003093  jne     0x100030a6
10003095  push    ebx
10003096  call    0x10002960   ; ModeList_Destroy
1000309b  add     esp, 4
1000309e  mov     dword ptr [ebx], 0
100030a4  jmp     0x100030e6
100030a6  lea     edi, [esp + 0x10]
100030aa  or      ecx, 0xffffffff
100030ad  xor     eax, eax
100030af  repne scasbal, byte ptr es:[edi]
100030b1  not     ecx
100030b3  sub     edi, ecx
100030b5  mov     esi, edi
100030b7  mov     edx, ecx
100030b9  lea     edi, [ebx - 0x104]
100030bf  or      ecx, 0xffffffff
100030c2  repne scasbal, byte ptr es:[edi]
100030c4  mov     ecx, edx
100030c6  dec     edi
100030c7  shr     ecx, 2
100030ca  rep movsddword ptr es:[edi], dword ptr [esi]
100030cc  mov     eax, dword ptr [esp + 0x114]
100030d3  mov     ecx, edx
100030d5  and     ecx, 3
100030d8  rep movsbbyte ptr es:[edi], byte ptr [esi]
100030da  mov     dword ptr [ebx - 4], ebp
100030dd  mov     ecx, dword ptr [eax + 4]
100030e0  inc     ecx
100030e1  mov     esi, eax
100030e3  mov     dword ptr [eax + 4], ecx
100030e6  inc     ebp
100030e7  add     ebx, 0x108
100030ed  cmp     ebp, 2
100030f0  jl      0x1000305b
100030f6  pop     edi
100030f7  pop     esi
100030f8  pop     ebp
100030f9  mov     eax, 1
100030fe  pop     ebx
100030ff  add     esp, 0x100
10003105  ret     
10003106  push    esi
10003107  call    0x10002fb0   ; SubDrivers_Release
1000310c  add     esp, 4
1000310f  xor     eax, eax
10003111  pop     edi
10003112  pop     esi
10003113  pop     ebp
10003114  pop     ebx
10003115  add     esp, 0x100
1000311b  ret     

; ---- DRV_Shutdown  0x10003120, 94 bytes
10003120  push    0x100258d0
10003125  call    0x10002fb0   ; SubDrivers_Release
1000312a  mov     eax, dword ptr [0x10025bf4]
1000312f  add     esp, 4
10003132  test    eax, eax
10003134  je      0x10003143
10003136  push    0x10025bf4
1000313b  call    0x10002840   ; sub_10002840
10003140  add     esp, 4
10003143  mov     eax, dword ptr [0x10025958]
10003148  mov     dword ptr [0x10025bf4], 0
10003152  test    eax, eax
10003154  je      0x10003169
10003156  push    eax
10003157  call    0x10002c60   ; Ram_Free
1000315c  add     esp, 4
1000315f  mov     dword ptr [0x1019481c], 0
10003169  mov     dword ptr [0x10025958], 0
10003173  call    0x10015f20   ; SpanBuffer_Free
10003178  mov     eax, 1
1000317d  ret     

; ---- DRV_SetGamma  0x10003180, 8 bytes
10003180  mov     eax, 1
10003185  ret     4

; ---- DRV_GetGamma  0x10003190, 12 bytes
10003190  mov     dword ptr [ecx], 0x3f800000
10003196  mov     eax, 1
1000319b  ret     

; ---- DRV_UpdateWindow  0x100031a0, 6 bytes
100031a0  mov     eax, 1
100031a5  ret     

; ---- DRV_BeginScene  0x100031b0, 143 bytes
100031b0  mov     eax, dword ptr [0x10025bb4]
100031b5  push    esi
100031b6  test    eax, eax
100031b8  mov     esi, ecx
100031ba  je      0x100031c2
100031bc  xor     eax, eax
100031be  pop     esi
100031bf  ret     4
100031c2  xor     eax, eax
100031c4  mov     dword ptr [0x10194800], eax
100031c9  mov     dword ptr [0x10194804], eax
100031ce  mov     dword ptr [0x10194808], eax
100031d3  mov     dword ptr [0x1019480c], eax
100031d8  test    edx, edx
100031da  mov     dword ptr [0x10194810], eax
100031df  je      0x100031ee
100031e1  push    0x10025bb8
100031e6  call    0x10002c80   ; ZBuffer_Clear
100031eb  add     esp, 4
100031ee  mov     ecx, dword ptr [0x10025bf4]
100031f4  push    0x10025bc8
100031f9  push    0x10025bbc
100031fe  push    ecx
100031ff  call    0x100027b0   ; sub_100027b0
10003204  add     esp, 0xc
10003207  test    eax, eax
10003209  jne     0x1000320f
1000320b  pop     esi
1000320c  ret     4
1000320f  test    esi, esi
10003211  je      0x1000322c
10003213  mov     edx, dword ptr [0x10025bf4]
10003219  push    0
1000321b  push    edx
1000321c  call    0x10002780   ; sub_10002780
10003221  add     esp, 8
10003224  test    eax, eax
10003226  jne     0x1000322c
10003228  pop     esi
10003229  ret     4
1000322c  mov     eax, dword ptr [0x10025bbc]
10003231  pop     esi
10003232  mov     dword ptr [0x100258f4], eax
10003237  mov     eax, 1
1000323c  ret     4

; ---- DRV_EndScene  0x10003240, 41 bytes
10003240  mov     eax, dword ptr [0x10025bf4]
10003245  push    eax
10003246  call    0x100027e0   ; sub_100027e0
1000324b  add     esp, 4
1000324e  test    eax, eax
10003250  jne     0x10003253
10003252  ret     
10003253  mov     ecx, dword ptr [0x10025bf4]
10003259  push    ecx
1000325a  call    0x10002750   ; sub_10002750
1000325f  add     esp, 4
10003262  neg     eax
10003264  sbb     eax, eax
10003266  neg     eax
10003268  ret     

; ---- DriverHook  0x10003270, 26 bytes
10003270  mov     eax, dword ptr [esp + 4]
10003274  mov     dword ptr [eax], 0x10021238
1000327a  mov     dword ptr [0x10021248], 0x10194720
10003284  mov     eax, 1
10003289  ret     

; ---- DRV_EnumSubDrivers  0x10003290, 97 bytes
10003290  push    ebx
10003291  push    ebp
10003292  push    0
10003294  mov     ebx, edx
10003296  mov     ebp, ecx
10003298  push    0x100258d0
1000329d  call    0x10003000   ; SubDrivers_Init
100032a2  add     esp, 8
100032a5  test    eax, eax
100032a7  jne     0x100032ac
100032a9  pop     ebp
100032aa  pop     ebx
100032ab  ret     
100032ac  mov     eax, dword ptr [0x100258d4]
100032b1  push    esi
100032b2  xor     esi, esi
100032b4  test    eax, eax
100032b6  jle     0x100032db
100032b8  push    edi
100032b9  mov     edi, 0x100259a4
100032be  push    ebx
100032bf  push    edi
100032c0  push    esi
100032c1  call    ebp
100032c3  add     esp, 0xc
100032c6  test    eax, eax
100032c8  je      0x100032da
100032ca  mov     eax, dword ptr [0x100258d4]
100032cf  inc     esi
100032d0  add     edi, 0x108
100032d6  cmp     esi, eax
100032d8  jl      0x100032be
100032da  pop     edi
100032db  push    0x100258d0
100032e0  call    0x10002fb0   ; SubDrivers_Release
100032e5  add     esp, 4
100032e8  mov     eax, 1
100032ed  pop     esi
100032ee  pop     ebp
100032ef  pop     ebx
100032f0  ret     

; ---- DRV_EnumModes  0x10003300, 416 bytes
10003300  sub     esp, 0x114
10003306  push    esi
10003307  push    1
10003309  mov     esi, ecx
1000330b  push    0x100258d0
10003310  call    0x10003000   ; SubDrivers_Init
10003315  add     esp, 8
10003318  test    eax, eax
1000331a  je      0x10003494
10003320  test    esi, esi
10003322  jl      0x10003487
10003328  cmp     esi, dword ptr [0x100258d4]
1000332e  jge     0x10003487
10003334  mov     eax, esi
10003336  push    ebx
10003337  shl     eax, 5
1000333a  add     eax, esi
1000333c  push    ebp
1000333d  mov     ecx, dword ptr [eax*8 + 0x10025aa8]
10003344  lea     ebp, [eax*8 + 0x10025aa8]
1000334b  push    ecx
1000334c  call    0x10002980   ; ModeList_Count
10003351  mov     esi, eax
10003353  add     esp, 4
10003356  xor     ebx, ebx
10003358  mov     dword ptr [esp + 0x18], esi
1000335c  test    esi, esi
1000335e  jle     0x10003469
10003364  push    edi
10003365  lea     edx, [esp + 0x20]
10003369  lea     eax, [esp + 0x18]
1000336d  push    edx
1000336e  lea     ecx, [esp + 0x14]
10003372  push    eax
10003373  mov     eax, dword ptr [ebp]
10003376  lea     edx, [esp + 0x1c]
1000337a  push    ecx
1000337b  push    edx
1000337c  push    ebx
1000337d  push    eax
1000337e  call    0x10002a00   ; ModeList_Get
10003383  add     esp, 0x18
10003386  test    eax, eax
10003388  je      0x1000345f
1000338e  mov     eax, dword ptr [esp + 0x14]
10003392  mov     ecx, dword ptr [esp + 0x10]
10003396  test    eax, eax
10003398  jge     0x100033b2
1000339a  test    ecx, ecx
1000339c  jge     0x100033b2
1000339e  lea     ecx, [esp + 0x24]
100033a2  push    0x10021364   ; 'Window Mode'
100033a7  push    ecx
100033a8  call    0x10018cbc   ; sub_10018cbc
100033ad  add     esp, 8
100033b0  jmp     0x100033cb
100033b2  mov     edx, dword ptr [esp + 0x18]
100033b6  push    edx
100033b7  push    ecx
100033b8  push    eax
100033b9  lea     eax, [esp + 0x30]
100033bd  push    0x10021358   ; '%dx%dx%d'
100033c2  push    eax
100033c3  call    0x10018cbc   ; sub_10018cbc
100033c8  add     esp, 0x14
100033cb  mov     eax, dword ptr [esp + 0x20]
100033cf  test    ah, 4
100033d2  je      0x10003402
100033d4  mov     edi, 0x10021350   ; ' ModeX'
100033d9  or      ecx, 0xffffffff
100033dc  xor     eax, eax
100033de  lea     edx, [esp + 0x24]
100033e2  repne scasbal, byte ptr es:[edi]
100033e4  not     ecx
100033e6  sub     edi, ecx
100033e8  mov     esi, edi
100033ea  mov     edi, edx
100033ec  mov     edx, ecx
100033ee  or      ecx, 0xffffffff
100033f1  repne scasbal, byte ptr es:[edi]
100033f3  mov     ecx, edx
100033f5  dec     edi
100033f6  shr     ecx, 2
100033f9  rep movsddword ptr es:[edi], dword ptr [esi]
100033fb  mov     ecx, edx
100033fd  and     ecx, 3
10003400  rep movsbbyte ptr es:[edi], byte ptr [esi]
10003402  mov     eax, dword ptr [0x10194814]
10003407  test    eax, eax
10003409  je      0x10003439
1000340b  mov     edi, 0x10021348   ; ' 3DNow!'
10003410  or      ecx, 0xffffffff
10003413  xor     eax, eax
10003415  lea     edx, [esp + 0x24]
10003419  repne scasbal, byte ptr es:[edi]
1000341b  not     ecx
1000341d  sub     edi, ecx
1000341f  mov     esi, edi
10003421  mov     edi, edx
10003423  mov     edx, ecx
10003425  or      ecx, 0xffffffff
10003428  repne scasbal, byte ptr es:[edi]
1000342a  mov     ecx, edx
1000342c  dec     edi
1000342d  shr     ecx, 2
10003430  rep movsddword ptr es:[edi], dword ptr [esi]
10003432  mov     ecx, edx
10003434  and     ecx, 3
10003437  rep movsbbyte ptr es:[edi], byte ptr [esi]
10003439  mov     eax, dword ptr [esp + 0x12c]
10003440  mov     ecx, dword ptr [esp + 0x10]
10003444  mov     edx, dword ptr [esp + 0x14]
10003448  push    eax
10003449  push    ecx
1000344a  lea     eax, [esp + 0x2c]
1000344e  push    edx
1000344f  push    eax
10003450  push    ebx
10003451  call    dword ptr [esp + 0x13c]
10003458  mov     esi, dword ptr [esp + 0x30]
1000345c  add     esp, 0x14
1000345f  inc     ebx
10003460  cmp     ebx, esi
10003462  jl      0x10003365
10003468  pop     edi
10003469  push    0x100258d0
1000346e  call    0x10002fb0   ; SubDrivers_Release
10003473  add     esp, 4
10003476  mov     eax, 1
1000347b  pop     ebp
1000347c  pop     ebx
1000347d  pop     esi
1000347e  add     esp, 0x114
10003484  ret     8
10003487  push    0x100258d0
1000348c  call    0x10002fb0   ; SubDrivers_Release
10003491  add     esp, 4
10003494  xor     eax, eax
10003496  pop     esi
10003497  add     esp, 0x114
1000349d  ret     8

; ---- DRV_RenderGouraudPoly  0x100034a0, 140 bytes
100034a0  sub     esp, 0x74
100034a3  mov     eax, dword ptr [esp + 0x78]
100034a7  push    ebp
100034a8  and     eax, 0xf
100034ab  mov     ebp, ecx
100034ad  mov     ecx, dword ptr [eax*4 + 0x10021178]
100034b4  lea     eax, [edx - 2]
100034b7  test    eax, eax
100034b9  mov     dword ptr [esp + 8], ecx
100034bd  jle     0x10003520
100034bf  push    ebx
100034c0  push    esi
100034c1  push    edi
100034c2  lea     ebx, [ebp + 0x48]
100034c5  mov     dword ptr [esp + 0x10], eax
100034c9  mov     ecx, 9
100034ce  mov     esi, ebp
100034d0  lea     edi, [esp + 0x18]
100034d4  lea     edx, [esp + 0x18]
100034d8  rep movsddword ptr es:[edi], dword ptr [esi]
100034da  lea     esi, [ebx - 0x24]
100034dd  mov     ecx, 9
100034e2  lea     edi, [esp + 0x3c]
100034e6  push    edx
100034e7  rep movsddword ptr es:[edi], dword ptr [esi]
100034e9  mov     ecx, 9
100034ee  mov     esi, ebx
100034f0  lea     edi, [esp + 0x64]
100034f4  push    0
100034f6  rep movsddword ptr es:[edi], dword ptr [esi]
100034f8  mov     ecx, dword ptr [esp + 0x1c]
100034fc  xor     edx, edx
100034fe  call    0x10017a70   ; Triangle_Draw
10003503  add     ebx, 0x24
10003506  mov     eax, dword ptr [esp + 0x10]
1000350a  dec     eax
1000350b  mov     dword ptr [esp + 0x10], eax
1000350f  jne     0x100034c9
10003511  pop     edi
10003512  pop     esi
10003513  pop     ebx
10003514  mov     eax, 1
10003519  pop     ebp
1000351a  add     esp, 0x74
1000351d  ret     4
10003520  mov     eax, 1
10003525  pop     ebp
10003526  add     esp, 0x74
10003529  ret     4

; ---- DRV_RenderMiscTexturePoly  0x10003530, 226 bytes
10003530  sub     esp, 0x7c
10003533  push    ebx
10003534  mov     ebx, dword ptr [esp + 0x84]
1000353b  push    ebp
1000353c  push    esi
1000353d  mov     ebp, dword ptr [ebx + 0x10]
10003540  mov     esi, edx
10003542  mov     edx, ecx
10003544  xor     eax, eax
10003546  mov     ecx, dword ptr [esp + 0x90]
1000354d  cmp     ebp, 7
10003550  sete    al
10003553  and     ecx, 0xf
10003556  mov     dword ptr [esp + 0x14], esi
1000355a  mov     dword ptr [esp + 0x10], edx
1000355e  lea     eax, [eax + ecx*2]
10003561  mov     ecx, dword ptr [eax*4 + 0x100211b8]
10003568  lea     eax, [esi - 2]
1000356b  test    eax, eax
1000356d  mov     dword ptr [esp + 0x18], ecx
10003571  jle     0x10003604
10003577  push    edi
10003578  lea     ebp, [edx + 0x48]
1000357b  mov     dword ptr [esp + 0x10], eax
1000357f  jmp     0x10003585
10003581  mov     edx, dword ptr [esp + 0x14]
10003585  mov     eax, dword ptr [ebx + 0xc]
10003588  mov     ecx, 9
1000358d  mov     esi, edx
1000358f  lea     edi, [esp + 0x20]
10003593  rep movsddword ptr es:[edi], dword ptr [esi]
10003595  lea     esi, [ebp - 0x24]
10003598  mov     ecx, 9
1000359d  lea     edi, [esp + 0x44]
100035a1  cmp     eax, 1
100035a4  rep movsddword ptr es:[edi], dword ptr [esi]
100035a6  mov     ecx, 9
100035ab  mov     esi, ebp
100035ad  lea     edi, [esp + 0x68]
100035b1  rep movsddword ptr es:[edi], dword ptr [esi]
100035b3  jle     0x100035d4
100035b5  fild    dword ptr [ebx + 8]
100035b8  push    eax
100035b9  push    ecx
100035ba  mov     eax, dword ptr [esp + 0x20]
100035be  fstp    dword ptr [esp]
100035c1  fild    dword ptr [ebx + 4]
100035c4  push    ecx
100035c5  fstp    dword ptr [esp]
100035c8  push    eax
100035c9  push    edx
100035ca  call    0x10003620   ; Triangle_ChooseMipLevel
100035cf  add     esp, 0x14
100035d2  jmp     0x100035d6
100035d4  xor     eax, eax
100035d6  lea     ecx, [esp + 0x20]
100035da  mov     edx, ebx
100035dc  push    ecx
100035dd  mov     ecx, dword ptr [esp + 0x20]
100035e1  push    eax
100035e2  call    0x10017a70   ; Triangle_Draw
100035e7  add     ebp, 0x24
100035ea  mov     eax, dword ptr [esp + 0x10]
100035ee  dec     eax
100035ef  mov     dword ptr [esp + 0x10], eax
100035f3  jne     0x10003581
100035f5  pop     edi
100035f6  pop     esi
100035f7  pop     ebp
100035f8  mov     eax, 1
100035fd  pop     ebx
100035fe  add     esp, 0x7c
10003601  ret     8
10003604  pop     esi
10003605  pop     ebp
10003606  mov     eax, 1
1000360b  pop     ebx
1000360c  add     esp, 0x7c
1000360f  ret     8

; ---- Triangle_ChooseMipLevel  0x10003620, 259 bytes
10003620  push    ecx
10003621  push    esi
10003622  push    edi
10003623  mov     edi, dword ptr [esp + 0x14]
10003627  xor     esi, esi
10003629  test    edi, edi
1000362b  mov     dword ptr [esp + 8], 0x501502f9
10003633  jle     0x1000370c
10003639  push    ebx
1000363a  mov     ebx, dword ptr [esp + 0x14]
1000363e  lea     ecx, [ebx + 0x10]
10003641  inc     esi
10003642  mov     eax, esi
10003644  cdq     
10003645  idiv    edi
10003647  lea     eax, [edx + edx*8]
1000364a  fld     dword ptr [ebx + eax*4 + 0xc]
1000364e  fsub    dword ptr [ecx - 4]
10003651  lea     eax, [ebx + eax*4]
10003654  fmul    dword ptr [esp + 0x1c]
10003658  fld     dword ptr [eax + 0x10]
1000365b  fsub    dword ptr [ecx]
1000365d  fmul    dword ptr [esp + 0x20]
10003661  fld     dword ptr [eax]
10003663  fsub    dword ptr [ecx - 0x10]
10003666  fld     dword ptr [eax + 4]
10003669  fsub    dword ptr [ecx - 0xc]
1000366c  fld     st(2)
1000366e  fmul    st(3)
10003670  fld     st(4)
10003672  fmul    st(5)
10003674  faddp   st(1)
10003676  fld     st(1)
10003678  fmul    st(2)
1000367a  fld     st(3)
1000367c  fmul    st(4)
1000367e  faddp   st(1)
10003680  fdivp   st(1)
10003682  fstp    st(4)
10003684  fstp    st(0)
10003686  fstp    st(0)
10003688  fstp    st(0)
1000368a  fcom    dword ptr [esp + 0xc]
1000368e  fnstsw  ax
10003690  test    ah, 1
10003693  je      0x1000369b
10003695  fstp    dword ptr [esp + 0xc]
10003699  jmp     0x1000369d
1000369b  fstp    st(0)
1000369d  add     ecx, 0x24
100036a0  cmp     esi, edi
100036a2  jl      0x10003641
100036a4  fld     dword ptr [esp + 0xc]
100036a8  fcomp   dword ptr [0x10020164]
100036ae  pop     ebx
100036af  fnstsw  ax
100036b1  test    ah, 0x41
100036b4  je      0x100036bc
100036b6  pop     edi
100036b7  xor     eax, eax
100036b9  pop     esi
100036ba  pop     ecx
100036bb  ret     
100036bc  fld     dword ptr [esp + 8]
100036c0  fcomp   dword ptr [0x10020160]
100036c6  fnstsw  ax
100036c8  test    ah, 0x41
100036cb  je      0x100036e4
100036cd  mov     eax, dword ptr [esp + 0x20]
100036d1  cmp     eax, 2
100036d4  jge     0x100036db
100036d6  pop     edi
100036d7  dec     eax
100036d8  pop     esi
100036d9  pop     ecx
100036da  ret     
100036db  pop     edi
100036dc  mov     eax, 1
100036e1  pop     esi
100036e2  pop     ecx
100036e3  ret     
100036e4  fld     dword ptr [esp + 8]
100036e8  fcomp   dword ptr [0x1002015c]
100036ee  fnstsw  ax
100036f0  test    ah, 0x41
100036f3  je      0x1000370c
100036f5  mov     eax, dword ptr [esp + 0x20]
100036f9  cmp     eax, 3
100036fc  jge     0x10003703
100036fe  pop     edi
100036ff  dec     eax
10003700  pop     esi
10003701  pop     ecx
10003702  ret     
10003703  pop     edi
10003704  mov     eax, 2
10003709  pop     esi
1000370a  pop     ecx
1000370b  ret     
1000370c  mov     eax, dword ptr [esp + 0x20]
10003710  cmp     eax, 4
10003713  jge     0x1000371a
10003715  pop     edi
10003716  dec     eax
10003717  pop     esi
10003718  pop     ecx
10003719  ret     
1000371a  pop     edi
1000371b  mov     eax, 3
10003720  pop     esi
10003721  pop     ecx
10003722  ret     

; ---- DRV_Reset  0x10003730, 5 bytes
10003730  jmp     0x100161e0   ; THandle_ReleaseAll

; ---- Rop00_555  0x10003740, 151 bytes
10003740  mov     eax, dword ptr [0x1019449c]
10003745  mov     ecx, dword ptr [0x101943b0]
1000374b  mov     edx, dword ptr [0x101943b4]
10003751  push    ebx
10003752  mov     ebx, dword ptr [0x10194388]
10003758  push    esi
10003759  mov     esi, dword ptr [0x101943b8]
1000375f  push    edi
10003760  mov     edi, dword ptr [0x101944b0]
10003766  test    ebx, ebx
10003768  jne     0x1000376e
1000376a  test    edi, edi
1000376c  jle     0x100037d3
1000376e  test    edi, edi
10003770  jle     0x100037d3
10003772  push    ebp
10003773  mov     ebx, dword ptr [0x10194310]
10003779  mov     ebp, dword ptr [0x1019430c]
1000377f  sar     ebx, 8
10003782  and     ebx, 0xfc1f
10003788  add     eax, 2
1000378b  sar     ebp, 0xd
1000378e  or      ebx, ebp
10003790  mov     ebp, dword ptr [0x10194308]
10003796  and     ebx, 0xffe0
1000379c  sar     ebp, 0x12
1000379f  or      ebx, ebp
100037a1  mov     word ptr [eax - 2], bx
100037a5  mov     ebp, dword ptr [0x10194310]
100037ab  mov     ebx, dword ptr [0x1019430c]
100037b1  add     ebp, ecx
100037b3  mov     dword ptr [0x10194310], ebp
100037b9  mov     ebp, dword ptr [0x10194308]
100037bf  add     ebx, edx
100037c1  add     ebp, esi
100037c3  dec     edi
100037c4  mov     dword ptr [0x1019430c], ebx
100037ca  mov     dword ptr [0x10194308], ebp
100037d0  jne     0x10003773
100037d2  pop     ebp
100037d3  pop     edi
100037d4  pop     esi
100037d5  pop     ebx
100037d6  ret     

; ---- Rop00_565  0x100037e0, 151 bytes
100037e0  mov     eax, dword ptr [0x1019449c]
100037e5  mov     ecx, dword ptr [0x101943b0]
100037eb  mov     edx, dword ptr [0x101943b4]
100037f1  push    ebx
100037f2  mov     ebx, dword ptr [0x10194388]
100037f8  push    esi
100037f9  mov     esi, dword ptr [0x101943b8]
100037ff  push    edi
10003800  mov     edi, dword ptr [0x101944b0]
10003806  test    ebx, ebx
10003808  jne     0x1000380e
1000380a  test    edi, edi
1000380c  jle     0x10003873
1000380e  test    edi, edi
10003810  jle     0x10003873
10003812  push    ebp
10003813  mov     ebx, dword ptr [0x10194310]
10003819  mov     ebp, dword ptr [0x1019430c]
1000381f  sar     ebx, 7
10003822  and     ebx, 0xf81f
10003828  add     eax, 2
1000382b  sar     ebp, 0xc
1000382e  or      ebx, ebp
10003830  mov     ebp, dword ptr [0x10194308]
10003836  and     ebx, 0xffe0
1000383c  sar     ebp, 0x12
1000383f  or      ebx, ebp
10003841  mov     word ptr [eax - 2], bx
10003845  mov     ebp, dword ptr [0x10194310]
1000384b  mov     ebx, dword ptr [0x1019430c]
10003851  add     ebp, ecx
10003853  mov     dword ptr [0x10194310], ebp
10003859  mov     ebp, dword ptr [0x10194308]
1000385f  add     ebx, edx
10003861  add     ebp, esi
10003863  dec     edi
10003864  mov     dword ptr [0x1019430c], ebx
1000386a  mov     dword ptr [0x10194308], ebp
10003870  jne     0x10003813
10003872  pop     ebp
10003873  pop     edi
10003874  pop     esi
10003875  pop     ebx
10003876  ret     

; ---- Rop01_555  0x10003880, 605 bytes
10003880  sub     esp, 0x20
10003883  mov     eax, dword ptr [0x10194380]
10003888  mov     ecx, dword ptr [0x10194384]
1000388e  mov     edx, dword ptr [0x101943c0]
10003894  mov     dword ptr [esp + 4], eax
10003898  mov     eax, dword ptr [0x101943b4]
1000389d  push    ebx
1000389e  mov     ebx, dword ptr [0x1019449c]
100038a4  mov     dword ptr [esp + 0x18], eax
100038a8  mov     eax, dword ptr [0x101943b8]
100038ad  push    ebp
100038ae  mov     dword ptr [esp + 0x20], eax
100038b2  mov     eax, dword ptr [0x10194388]
100038b7  mov     dword ptr [esp + 0x14], ecx
100038bb  mov     ecx, dword ptr [0x101944b0]
100038c1  mov     dword ptr [esp + 0x10], edx
100038c5  mov     edx, dword ptr [0x101943b0]
100038cb  push    esi
100038cc  push    edi
100038cd  mov     edi, dword ptr [0x101944e4]
100038d3  mov     dword ptr [esp + 0x10], ecx
100038d7  test    eax, eax
100038d9  mov     dword ptr [esp + 0x20], edx
100038dd  je      0x100038f3
100038df  mov     esi, dword ptr [0x10194708]
100038e5  mov     eax, dword ptr [0x101943a4]
100038ea  mov     dword ptr [esp + 0x10], ecx
100038ee  jmp     0x10003a4c
100038f3  mov     ebp, dword ptr [0x10194708]
100038f9  or      eax, 0xffffffff
100038fc  mov     esi, ebp
100038fe  xor     edx, edx
10003900  or      esi, 0x100
10003906  sar     esi, 8
10003909  div     esi
1000390b  mov     esi, eax
1000390d  mov     eax, dword ptr [esp + 0x14]
10003911  shr     esi, 6
10003914  imul    esi, dword ptr [esp + 0x18]
10003919  cmp     ecx, eax
1000391b  jle     0x10003a08
10003921  mov     eax, dword ptr [0x101943a4]
10003926  mov     ecx, dword ptr [esp + 0x1c]
1000392a  shl     eax, cl
1000392c  mov     dword ptr [esp + 0x2c], eax
10003930  jmp     0x10003936
10003932  mov     eax, dword ptr [esp + 0x2c]
10003936  mov     ecx, dword ptr [esp + 0x14]
1000393a  add     ebp, eax
1000393c  mov     eax, dword ptr [esp + 0x10]
10003940  xor     edx, edx
10003942  sub     eax, ecx
10003944  mov     ecx, ebp
10003946  or      ch, 1
10003949  mov     dword ptr [esp + 0x10], eax
1000394d  sar     ecx, 8
10003950  or      eax, 0xffffffff
10003953  mov     dword ptr [0x10194708], ebp
10003959  div     ecx
1000395b  mov     ecx, dword ptr [esp + 0x1c]
1000395f  shr     eax, 6
10003962  imul    eax, dword ptr [esp + 0x18]
10003967  sub     eax, esi
10003969  sar     eax, cl
1000396b  mov     ecx, dword ptr [esp + 0x14]
1000396f  test    ecx, ecx
10003971  jle     0x100039fa
10003977  mov     edx, esi
10003979  add     edi, 2
1000397c  sar     edx, 0x10
1000397f  mov     word ptr [edi - 2], dx
10003983  mov     edx, dword ptr [0x10194310]
10003989  mov     ebp, dword ptr [0x1019430c]
1000398f  add     ebx, 2
10003992  sar     edx, 8
10003995  and     edx, 0xfc1f
1000399b  add     esi, eax
1000399d  sar     ebp, 0xd
100039a0  or      edx, ebp
100039a2  mov     ebp, dword ptr [0x10194308]
100039a8  and     edx, 0xffe0
100039ae  sar     ebp, 0x12
100039b1  or      edx, ebp
100039b3  mov     word ptr [ebx - 2], dx
100039b7  mov     edx, dword ptr [esp + 0x20]
100039bb  mov     ebp, dword ptr [0x10194310]
100039c1  add     ebp, edx
100039c3  mov     edx, dword ptr [esp + 0x24]
100039c7  mov     dword ptr [0x10194310], ebp
100039cd  mov     ebp, dword ptr [0x1019430c]
100039d3  add     ebp, edx
100039d5  mov     edx, dword ptr [esp + 0x28]
100039d9  mov     dword ptr [0x1019430c], ebp
100039df  mov     ebp, dword ptr [0x10194308]
100039e5  add     ebp, edx
100039e7  dec     ecx
100039e8  mov     dword ptr [0x10194308], ebp
100039ee  jne     0x10003977
100039f0  mov     ebp, dword ptr [0x10194708]
100039f6  mov     ecx, dword ptr [esp + 0x14]
100039fa  mov     eax, dword ptr [esp + 0x10]
100039fe  cmp     eax, ecx
10003a00  jg      0x10003932
10003a06  mov     ecx, eax
10003a08  test    ecx, ecx
10003a0a  jle     0x10003ad5
10003a10  mov     eax, dword ptr [0x101943a4]
10003a15  xor     edx, edx
10003a17  imul    eax, ecx
10003a1a  add     ebp, eax
10003a1c  or      eax, 0xffffffff
10003a1f  mov     dword ptr [0x10194708], ebp
10003a25  or      ebp, 0x100
10003a2b  sar     ebp, 8
10003a2e  div     ebp
10003a30  mov     edx, dword ptr [esp + 0x20]
10003a34  shr     eax, 6
10003a37  imul    eax, dword ptr [esp + 0x18]
10003a3c  sub     eax, esi
10003a3e  sar     eax, 0xc
10003a41  imul    eax, dword ptr [ecx*4 + 0x101944f4]
10003a49  sar     eax, 4
10003a4c  test    ecx, ecx
10003a4e  jle     0x10003ad5
10003a54  mov     dword ptr [esp + 0x20], ecx
10003a58  mov     ecx, esi
10003a5a  add     edi, 2
10003a5d  sar     ecx, 0x10
10003a60  mov     word ptr [edi - 2], cx
10003a64  mov     ecx, dword ptr [0x10194310]
10003a6a  mov     ebp, dword ptr [0x1019430c]
10003a70  add     ebx, 2
10003a73  sar     ecx, 8
10003a76  and     ecx, 0xfc1f
10003a7c  add     esi, eax
10003a7e  sar     ebp, 0xd
10003a81  or      ecx, ebp
10003a83  mov     ebp, dword ptr [0x10194308]
10003a89  and     ecx, 0xffe0
10003a8f  sar     ebp, 0x12
10003a92  or      ecx, ebp
10003a94  mov     word ptr [ebx - 2], cx
10003a98  mov     ecx, dword ptr [0x10194310]
10003a9e  mov     ebp, dword ptr [0x1019430c]
10003aa4  add     ecx, edx
10003aa6  mov     dword ptr [0x10194310], ecx
10003aac  mov     ecx, dword ptr [esp + 0x24]
10003ab0  add     ebp, ecx
10003ab2  mov     ecx, dword ptr [esp + 0x28]
10003ab6  mov     dword ptr [0x1019430c], ebp
10003abc  mov     ebp, dword ptr [0x10194308]
10003ac2  add     ebp, ecx
10003ac4  mov     ecx, dword ptr [esp + 0x20]
10003ac8  dec     ecx
10003ac9  mov     dword ptr [0x10194308], ebp
10003acf  mov     dword ptr [esp + 0x20], ecx
10003ad3  jne     0x10003a58
10003ad5  pop     edi
10003ad6  pop     esi
10003ad7  pop     ebp
10003ad8  pop     ebx
10003ad9  add     esp, 0x20
10003adc  ret     

; ---- Rop01_565  0x10003ae0, 605 bytes
10003ae0  sub     esp, 0x20
10003ae3  mov     eax, dword ptr [0x10194380]
10003ae8  mov     ecx, dword ptr [0x10194384]
10003aee  mov     edx, dword ptr [0x101943c0]
10003af4  mov     dword ptr [esp + 4], eax
10003af8  mov     eax, dword ptr [0x101943b4]
10003afd  push    ebx
10003afe  mov     ebx, dword ptr [0x1019449c]
10003b04  mov     dword ptr [esp + 0x18], eax
10003b08  mov     eax, dword ptr [0x101943b8]
10003b0d  push    ebp
10003b0e  mov     dword ptr [esp + 0x20], eax
10003b12  mov     eax, dword ptr [0x10194388]
10003b17  mov     dword ptr [esp + 0x14], ecx
10003b1b  mov     ecx, dword ptr [0x101944b0]
10003b21  mov     dword ptr [esp + 0x10], edx
10003b25  mov     edx, dword ptr [0x101943b0]
10003b2b  push    esi
10003b2c  push    edi
10003b2d  mov     edi, dword ptr [0x101944e4]
10003b33  mov     dword ptr [esp + 0x10], ecx
10003b37  test    eax, eax
10003b39  mov     dword ptr [esp + 0x20], edx
10003b3d  je      0x10003b53
10003b3f  mov     esi, dword ptr [0x10194708]
10003b45  mov     eax, dword ptr [0x101943a4]
10003b4a  mov     dword ptr [esp + 0x10], ecx
10003b4e  jmp     0x10003cac
10003b53  mov     ebp, dword ptr [0x10194708]
10003b59  or      eax, 0xffffffff
10003b5c  mov     esi, ebp
10003b5e  xor     edx, edx
10003b60  or      esi, 0x100
10003b66  sar     esi, 8
10003b69  div     esi
10003b6b  mov     esi, eax
10003b6d  mov     eax, dword ptr [esp + 0x14]
10003b71  shr     esi, 6
10003b74  imul    esi, dword ptr [esp + 0x18]
10003b79  cmp     ecx, eax
10003b7b  jle     0x10003c68
10003b81  mov     eax, dword ptr [0x101943a4]
10003b86  mov     ecx, dword ptr [esp + 0x1c]
10003b8a  shl     eax, cl
10003b8c  mov     dword ptr [esp + 0x2c], eax
10003b90  jmp     0x10003b96
10003b92  mov     eax, dword ptr [esp + 0x2c]
10003b96  mov     ecx, dword ptr [esp + 0x14]
10003b9a  add     ebp, eax
10003b9c  mov     eax, dword ptr [esp + 0x10]
10003ba0  xor     edx, edx
10003ba2  sub     eax, ecx
10003ba4  mov     ecx, ebp
10003ba6  or      ch, 1
10003ba9  mov     dword ptr [esp + 0x10], eax
10003bad  sar     ecx, 8
10003bb0  or      eax, 0xffffffff
10003bb3  mov     dword ptr [0x10194708], ebp
10003bb9  div     ecx
10003bbb  mov     ecx, dword ptr [esp + 0x1c]
10003bbf  shr     eax, 6
10003bc2  imul    eax, dword ptr [esp + 0x18]
10003bc7  sub     eax, esi
10003bc9  sar     eax, cl
10003bcb  mov     ecx, dword ptr [esp + 0x14]
10003bcf  test    ecx, ecx
10003bd1  jle     0x10003c5a
10003bd7  mov     edx, esi
10003bd9  add     edi, 2
10003bdc  sar     edx, 0x10
10003bdf  mov     word ptr [edi - 2], dx
10003be3  mov     edx, dword ptr [0x10194310]
10003be9  mov     ebp, dword ptr [0x1019430c]
10003bef  add     ebx, 2
10003bf2  sar     edx, 7
10003bf5  and     edx, 0xf81f
10003bfb  add     esi, eax
10003bfd  sar     ebp, 0xc
10003c00  or      edx, ebp
10003c02  mov     ebp, dword ptr [0x10194308]
10003c08  and     edx, 0xffe0
10003c0e  sar     ebp, 0x12
10003c11  or      edx, ebp
10003c13  mov     word ptr [ebx - 2], dx
10003c17  mov     edx, dword ptr [esp + 0x20]
10003c1b  mov     ebp, dword ptr [0x10194310]
10003c21  add     ebp, edx
10003c23  mov     edx, dword ptr [esp + 0x24]
10003c27  mov     dword ptr [0x10194310], ebp
10003c2d  mov     ebp, dword ptr [0x1019430c]
10003c33  add     ebp, edx
10003c35  mov     edx, dword ptr [esp + 0x28]
10003c39  mov     dword ptr [0x1019430c], ebp
10003c3f  mov     ebp, dword ptr [0x10194308]
10003c45  add     ebp, edx
10003c47  dec     ecx
10003c48  mov     dword ptr [0x10194308], ebp
10003c4e  jne     0x10003bd7
10003c50  mov     ebp, dword ptr [0x10194708]
10003c56  mov     ecx, dword ptr [esp + 0x14]
10003c5a  mov     eax, dword ptr [esp + 0x10]
10003c5e  cmp     eax, ecx
10003c60  jg      0x10003b92
10003c66  mov     ecx, eax
10003c68  test    ecx, ecx
10003c6a  jle     0x10003d35
10003c70  mov     eax, dword ptr [0x101943a4]
10003c75  xor     edx, edx
10003c77  imul    eax, ecx
10003c7a  add     ebp, eax
10003c7c  or      eax, 0xffffffff
10003c7f  mov     dword ptr [0x10194708], ebp
10003c85  or      ebp, 0x100
10003c8b  sar     ebp, 8
10003c8e  div     ebp
10003c90  mov     edx, dword ptr [esp + 0x20]
10003c94  shr     eax, 6
10003c97  imul    eax, dword ptr [esp + 0x18]
10003c9c  sub     eax, esi
10003c9e  sar     eax, 0xc
10003ca1  imul    eax, dword ptr [ecx*4 + 0x101944f4]
10003ca9  sar     eax, 4
10003cac  test    ecx, ecx
10003cae  jle     0x10003d35
10003cb4  mov     dword ptr [esp + 0x20], ecx
10003cb8  mov     ecx, esi
10003cba  add     edi, 2
10003cbd  sar     ecx, 0x10
10003cc0  mov     word ptr [edi - 2], cx
10003cc4  mov     ecx, dword ptr [0x10194310]
10003cca  mov     ebp, dword ptr [0x1019430c]
10003cd0  add     ebx, 2
10003cd3  sar     ecx, 7
10003cd6  and     ecx, 0xf81f
10003cdc  add     esi, eax
10003cde  sar     ebp, 0xc
10003ce1  or      ecx, ebp
10003ce3  mov     ebp, dword ptr [0x10194308]
10003ce9  and     ecx, 0xffe0
10003cef  sar     ebp, 0x12
10003cf2  or      ecx, ebp
10003cf4  mov     word ptr [ebx - 2], cx
10003cf8  mov     ecx, dword ptr [0x10194310]
10003cfe  mov     ebp, dword ptr [0x1019430c]
10003d04  add     ecx, edx
10003d06  mov     dword ptr [0x10194310], ecx
10003d0c  mov     ecx, dword ptr [esp + 0x24]
10003d10  add     ebp, ecx
10003d12  mov     ecx, dword ptr [esp + 0x28]
10003d16  mov     dword ptr [0x1019430c], ebp
10003d1c  mov     ebp, dword ptr [0x10194308]
10003d22  add     ebp, ecx
10003d24  mov     ecx, dword ptr [esp + 0x20]
10003d28  dec     ecx
10003d29  mov     dword ptr [0x10194308], ebp
10003d2f  mov     dword ptr [esp + 0x20], ecx
10003d33  jne     0x10003cb8
10003d35  pop     edi
10003d36  pop     esi
10003d37  pop     ebp
10003d38  pop     ebx
10003d39  add     esp, 0x20
10003d3c  ret     

; ---- Rop02_555  0x10003d40, 654 bytes
10003d40  sub     esp, 0x28
10003d43  mov     eax, dword ptr [0x10194380]
10003d48  mov     ecx, dword ptr [0x10194384]
10003d4e  mov     dword ptr [esp + 4], eax
10003d52  mov     eax, dword ptr [0x101943b4]
10003d57  mov     edx, dword ptr [0x101944e4]
10003d5d  mov     dword ptr [esp + 0x18], eax
10003d61  mov     eax, dword ptr [0x101943b8]
10003d66  push    ebx
10003d67  mov     ebx, dword ptr [0x101943b0]
10003d6d  mov     dword ptr [esp + 0x20], eax
10003d71  mov     eax, dword ptr [0x10194388]
10003d76  push    ebp
10003d77  mov     ebp, dword ptr [0x101944b0]
10003d7d  mov     dword ptr [esp + 0x10], ecx
10003d81  mov     ecx, dword ptr [0x101943c0]
10003d87  push    esi
10003d88  push    edi
10003d89  mov     edi, dword ptr [0x1019449c]
10003d8f  test    eax, eax
10003d91  mov     dword ptr [esp + 0x10], edx
10003d95  mov     dword ptr [esp + 0x20], ecx
10003d99  mov     dword ptr [esp + 0x24], ebx
10003d9d  je      0x10003daf
10003d9f  mov     esi, dword ptr [0x10194708]
10003da5  mov     eax, dword ptr [0x101943a4]
10003daa  jmp     0x10003f30
10003daf  mov     ebx, dword ptr [0x10194708]
10003db5  or      eax, 0xffffffff
10003db8  mov     esi, ebx
10003dba  xor     edx, edx
10003dbc  or      esi, 0x100
10003dc2  sar     esi, 8
10003dc5  div     esi
10003dc7  mov     esi, eax
10003dc9  mov     eax, dword ptr [esp + 0x14]
10003dcd  shr     esi, 6
10003dd0  imul    esi, ecx
10003dd3  cmp     ebp, eax
10003dd5  jle     0x10003eed
10003ddb  mov     eax, dword ptr [0x101943a4]
10003de0  mov     ecx, dword ptr [esp + 0x18]
10003de4  shl     eax, cl
10003de6  mov     dword ptr [esp + 0x30], eax
10003dea  jmp     0x10003df0
10003dec  mov     eax, dword ptr [esp + 0x30]
10003df0  add     ebx, eax
10003df2  mov     eax, dword ptr [esp + 0x14]
10003df6  mov     ecx, ebx
10003df8  sub     ebp, eax
10003dfa  or      ch, 1
10003dfd  or      eax, 0xffffffff
10003e00  sar     ecx, 8
10003e03  xor     edx, edx
10003e05  mov     dword ptr [0x10194708], ebx
10003e0b  div     ecx
10003e0d  mov     ecx, dword ptr [esp + 0x18]
10003e11  mov     dword ptr [esp + 0x34], ebp
10003e15  shr     eax, 6
10003e18  imul    eax, dword ptr [esp + 0x20]
10003e1d  sub     eax, esi
10003e1f  sar     eax, cl
10003e21  mov     ecx, dword ptr [esp + 0x14]
10003e25  test    ecx, ecx
10003e27  jle     0x10003ee1
10003e2d  mov     dword ptr [esp + 0x1c], ecx
10003e31  mov     ebp, dword ptr [esp + 0x10]
10003e35  mov     edx, esi
10003e37  xor     ecx, ecx
10003e39  mov     cx, word ptr [ebp]
10003e3d  sar     edx, 0x10
10003e40  cmp     ecx, edx
10003e42  jle     0x10003e84
10003e44  mov     edx, dword ptr [0x10194310]
10003e4a  mov     ecx, dword ptr [0x1019430c]
10003e50  sar     edx, 8
10003e53  and     edx, 0xfc1f
10003e59  add     ebp, 2
10003e5c  sar     ecx, 0xd
10003e5f  or      edx, ecx
10003e61  mov     ecx, dword ptr [0x10194308]
10003e67  and     edx, 0xffe0
10003e6d  mov     dword ptr [esp + 0x10], ebp
10003e71  sar     ecx, 0x12
10003e74  or      edx, ecx
10003e76  mov     word ptr [edi], dx
10003e79  mov     ebx, dword ptr [0x10194708]
10003e7f  add     edi, 2
10003e82  jmp     0x10003e92
10003e84  mov     edx, dword ptr [esp + 0x10]
10003e88  add     edx, 2
10003e8b  add     edi, 2
10003e8e  mov     dword ptr [esp + 0x10], edx
10003e92  mov     edx, dword ptr [esp + 0x24]
10003e96  mov     ebp, dword ptr [0x10194310]
10003e9c  mov     ecx, dword ptr [esp + 0x28]
10003ea0  add     ebp, edx
10003ea2  mov     edx, dword ptr [0x1019430c]
10003ea8  mov     dword ptr [0x10194310], ebp
10003eae  mov     ebp, dword ptr [0x10194308]
10003eb4  add     edx, ecx
10003eb6  mov     ecx, dword ptr [esp + 0x1c]
10003eba  mov     dword ptr [0x1019430c], edx
10003ec0  mov     edx, dword ptr [esp + 0x2c]
10003ec4  add     esi, eax
10003ec6  add     ebp, edx
10003ec8  dec     ecx
10003ec9  mov     dword ptr [0x10194308], ebp
10003ecf  mov     dword ptr [esp + 0x1c], ecx
10003ed3  jne     0x10003e31
10003ed9  mov     ebp, dword ptr [esp + 0x34]
10003edd  mov     ecx, dword ptr [esp + 0x14]
10003ee1  cmp     ebp, ecx
10003ee3  jg      0x10003dec
10003ee9  mov     ecx, dword ptr [esp + 0x20]
10003eed  test    ebp, ebp
10003eef  jle     0x10003fc6
10003ef5  mov     eax, dword ptr [0x101943a4]
10003efa  xor     edx, edx
10003efc  imul    eax, ebp
10003eff  add     ebx, eax
10003f01  or      eax, 0xffffffff
10003f04  mov     dword ptr [0x10194708], ebx
10003f0a  or      bh, 1
10003f0d  sar     ebx, 8
10003f10  div     ebx
10003f12  mov     edx, dword ptr [esp + 0x10]
10003f16  mov     ebx, dword ptr [esp + 0x24]
10003f1a  shr     eax, 6
10003f1d  imul    eax, ecx
10003f20  sub     eax, esi
10003f22  sar     eax, 0xc
10003f25  imul    eax, dword ptr [ebp*4 + 0x101944f4]
10003f2d  sar     eax, 4
10003f30  test    ebp, ebp
10003f32  jle     0x10003fc6
10003f38  mov     dword ptr [esp + 0x24], ebp
10003f3c  mov     ecx, esi
10003f3e  xor     ebp, ebp
10003f40  mov     bp, word ptr [edx]
10003f43  sar     ecx, 0x10
10003f46  cmp     ebp, ecx
10003f48  jle     0x10003f7d
10003f4a  mov     ecx, dword ptr [0x10194310]
10003f50  mov     ebp, dword ptr [0x1019430c]
10003f56  sar     ecx, 8
10003f59  and     ecx, 0xfc1f
10003f5f  add     edx, 2
10003f62  sar     ebp, 0xd
10003f65  or      ecx, ebp
10003f67  mov     ebp, dword ptr [0x10194308]
10003f6d  and     ecx, 0xffe0
10003f73  sar     ebp, 0x12
10003f76  or      ecx, ebp
10003f78  mov     word ptr [edi], cx
10003f7b  jmp     0x10003f80
10003f7d  add     edx, 2
10003f80  mov     ecx, dword ptr [0x10194310]
10003f86  mov     ebp, dword ptr [0x1019430c]
10003f8c  add     ecx, ebx
10003f8e  add     edi, 2
10003f91  mov     dword ptr [0x10194310], ecx
10003f97  mov     ecx, dword ptr [esp + 0x28]
10003f9b  add     ebp, ecx
10003f9d  mov     ecx, dword ptr [esp + 0x2c]
10003fa1  mov     dword ptr [0x1019430c], ebp
10003fa7  mov     ebp, dword ptr [0x10194308]
10003fad  add     ebp, ecx
10003faf  mov     ecx, dword ptr [esp + 0x24]
10003fb3  add     esi, eax
10003fb5  dec     ecx
10003fb6  mov     dword ptr [0x10194308], ebp
10003fbc  mov     dword ptr [esp + 0x24], ecx
10003fc0  jne     0x10003f3c
10003fc6  pop     edi
10003fc7  pop     esi
10003fc8  pop     ebp
10003fc9  pop     ebx
10003fca  add     esp, 0x28
10003fcd  ret     

; ---- Rop02_565  0x10003fd0, 654 bytes
10003fd0  sub     esp, 0x28
10003fd3  mov     eax, dword ptr [0x10194380]
10003fd8  mov     ecx, dword ptr [0x10194384]
10003fde  mov     dword ptr [esp + 4], eax
10003fe2  mov     eax, dword ptr [0x101943b4]
10003fe7  mov     edx, dword ptr [0x101944e4]
10003fed  mov     dword ptr [esp + 0x18], eax
10003ff1  mov     eax, dword ptr [0x101943b8]
10003ff6  push    ebx
10003ff7  mov     ebx, dword ptr [0x101943b0]
10003ffd  mov     dword ptr [esp + 0x20], eax
10004001  mov     eax, dword ptr [0x10194388]
10004006  push    ebp
10004007  mov     ebp, dword ptr [0x101944b0]
1000400d  mov     dword ptr [esp + 0x10], ecx
10004011  mov     ecx, dword ptr [0x101943c0]
10004017  push    esi
10004018  push    edi
10004019  mov     edi, dword ptr [0x1019449c]
1000401f  test    eax, eax
10004021  mov     dword ptr [esp + 0x10], edx
10004025  mov     dword ptr [esp + 0x20], ecx
10004029  mov     dword ptr [esp + 0x24], ebx
1000402d  je      0x1000403f
1000402f  mov     esi, dword ptr [0x10194708]
10004035  mov     eax, dword ptr [0x101943a4]
1000403a  jmp     0x100041c0
1000403f  mov     ebx, dword ptr [0x10194708]
10004045  or      eax, 0xffffffff
10004048  mov     esi, ebx
1000404a  xor     edx, edx
1000404c  or      esi, 0x100
10004052  sar     esi, 8
10004055  div     esi
10004057  mov     esi, eax
10004059  mov     eax, dword ptr [esp + 0x14]
1000405d  shr     esi, 6
10004060  imul    esi, ecx
10004063  cmp     ebp, eax
10004065  jle     0x1000417d
1000406b  mov     eax, dword ptr [0x101943a4]
10004070  mov     ecx, dword ptr [esp + 0x18]
10004074  shl     eax, cl
10004076  mov     dword ptr [esp + 0x30], eax
1000407a  jmp     0x10004080
1000407c  mov     eax, dword ptr [esp + 0x30]
10004080  add     ebx, eax
10004082  mov     eax, dword ptr [esp + 0x14]
10004086  mov     ecx, ebx
10004088  sub     ebp, eax
1000408a  or      ch, 1
1000408d  or      eax, 0xffffffff
10004090  sar     ecx, 8
10004093  xor     edx, edx
10004095  mov     dword ptr [0x10194708], ebx
1000409b  div     ecx
1000409d  mov     ecx, dword ptr [esp + 0x18]
100040a1  mov     dword ptr [esp + 0x34], ebp
100040a5  shr     eax, 6
100040a8  imul    eax, dword ptr [esp + 0x20]
100040ad  sub     eax, esi
100040af  sar     eax, cl
100040b1  mov     ecx, dword ptr [esp + 0x14]
100040b5  test    ecx, ecx
100040b7  jle     0x10004171
100040bd  mov     dword ptr [esp + 0x1c], ecx
100040c1  mov     ebp, dword ptr [esp + 0x10]
100040c5  mov     edx, esi
100040c7  xor     ecx, ecx
100040c9  mov     cx, word ptr [ebp]
100040cd  sar     edx, 0x10
100040d0  cmp     ecx, edx
100040d2  jle     0x10004114
100040d4  mov     edx, dword ptr [0x10194310]
100040da  mov     ecx, dword ptr [0x1019430c]
100040e0  sar     edx, 7
100040e3  and     edx, 0xf81f
100040e9  add     ebp, 2
100040ec  sar     ecx, 0xc
100040ef  or      edx, ecx
100040f1  mov     ecx, dword ptr [0x10194308]
100040f7  and     edx, 0xffe0
100040fd  mov     dword ptr [esp + 0x10], ebp
10004101  sar     ecx, 0x12
10004104  or      edx, ecx
10004106  mov     word ptr [edi], dx
10004109  mov     ebx, dword ptr [0x10194708]
1000410f  add     edi, 2
10004112  jmp     0x10004122
10004114  mov     edx, dword ptr [esp + 0x10]
10004118  add     edx, 2
1000411b  add     edi, 2
1000411e  mov     dword ptr [esp + 0x10], edx
10004122  mov     edx, dword ptr [esp + 0x24]
10004126  mov     ebp, dword ptr [0x10194310]
1000412c  mov     ecx, dword ptr [esp + 0x28]
10004130  add     ebp, edx
10004132  mov     edx, dword ptr [0x1019430c]
10004138  mov     dword ptr [0x10194310], ebp
1000413e  mov     ebp, dword ptr [0x10194308]
10004144  add     edx, ecx
10004146  mov     ecx, dword ptr [esp + 0x1c]
1000414a  mov     dword ptr [0x1019430c], edx
10004150  mov     edx, dword ptr [esp + 0x2c]
10004154  add     esi, eax
10004156  add     ebp, edx
10004158  dec     ecx
10004159  mov     dword ptr [0x10194308], ebp
1000415f  mov     dword ptr [esp + 0x1c], ecx
10004163  jne     0x100040c1
10004169  mov     ebp, dword ptr [esp + 0x34]
1000416d  mov     ecx, dword ptr [esp + 0x14]
10004171  cmp     ebp, ecx
10004173  jg      0x1000407c
10004179  mov     ecx, dword ptr [esp + 0x20]
1000417d  test    ebp, ebp
1000417f  jle     0x10004256
10004185  mov     eax, dword ptr [0x101943a4]
1000418a  xor     edx, edx
1000418c  imul    eax, ebp
1000418f  add     ebx, eax
10004191  or      eax, 0xffffffff
10004194  mov     dword ptr [0x10194708], ebx
1000419a  or      bh, 1
1000419d  sar     ebx, 8
100041a0  div     ebx
100041a2  mov     edx, dword ptr [esp + 0x10]
100041a6  mov     ebx, dword ptr [esp + 0x24]
100041aa  shr     eax, 6
100041ad  imul    eax, ecx
100041b0  sub     eax, esi
100041b2  sar     eax, 0xc
100041b5  imul    eax, dword ptr [ebp*4 + 0x101944f4]
100041bd  sar     eax, 4
100041c0  test    ebp, ebp
100041c2  jle     0x10004256
100041c8  mov     dword ptr [esp + 0x24], ebp
100041cc  mov     ecx, esi
100041ce  xor     ebp, ebp
100041d0  mov     bp, word ptr [edx]
100041d3  sar     ecx, 0x10
100041d6  cmp     ebp, ecx
100041d8  jle     0x1000420d
100041da  mov     ecx, dword ptr [0x10194310]
100041e0  mov     ebp, dword ptr [0x1019430c]
100041e6  sar     ecx, 7
100041e9  and     ecx, 0xf81f
100041ef  add     edx, 2
100041f2  sar     ebp, 0xc
100041f5  or      ecx, ebp
100041f7  mov     ebp, dword ptr [0x10194308]
100041fd  and     ecx, 0xffe0
10004203  sar     ebp, 0x12
10004206  or      ecx, ebp
10004208  mov     word ptr [edi], cx
1000420b  jmp     0x10004210
1000420d  add     edx, 2
10004210  mov     ecx, dword ptr [0x10194310]
10004216  mov     ebp, dword ptr [0x1019430c]
1000421c  add     ecx, ebx
1000421e  add     edi, 2
10004221  mov     dword ptr [0x10194310], ecx
10004227  mov     ecx, dword ptr [esp + 0x28]
1000422b  add     ebp, ecx
1000422d  mov     ecx, dword ptr [esp + 0x2c]
10004231  mov     dword ptr [0x1019430c], ebp
10004237  mov     ebp, dword ptr [0x10194308]
1000423d  add     ebp, ecx
1000423f  mov     ecx, dword ptr [esp + 0x24]
10004243  add     esi, eax
10004245  dec     ecx
10004246  mov     dword ptr [0x10194308], ebp
1000424c  mov     dword ptr [esp + 0x24], ecx
10004250  jne     0x100041cc
10004256  pop     edi
10004257  pop     esi
10004258  pop     ebp
10004259  pop     ebx
1000425a  add     esp, 0x28
1000425d  ret     

; ---- Rop03_555  0x10004260, 650 bytes
10004260  sub     esp, 0x24
10004263  mov     eax, dword ptr [0x10194380]
10004268  mov     ecx, dword ptr [0x10194384]
1000426e  mov     edx, dword ptr [0x101943c0]
10004274  mov     dword ptr [esp + 4], eax
10004278  mov     eax, dword ptr [0x101943b4]
1000427d  push    ebx
1000427e  mov     dword ptr [esp + 0x1c], eax
10004282  mov     eax, dword ptr [0x10194388]
10004287  push    ebp
10004288  mov     ebp, dword ptr [0x101943b0]
1000428e  mov     dword ptr [esp + 0x14], ecx
10004292  mov     ecx, dword ptr [0x101944b0]
10004298  mov     dword ptr [esp + 0x10], edx
1000429c  mov     edx, dword ptr [0x101943b8]
100042a2  push    esi
100042a3  mov     esi, dword ptr [0x101944e4]
100042a9  push    edi
100042aa  mov     edi, dword ptr [0x1019449c]
100042b0  test    eax, eax
100042b2  mov     dword ptr [esp + 0x10], ecx
100042b6  mov     dword ptr [esp + 0x24], ebp
100042ba  mov     dword ptr [esp + 0x2c], edx
100042be  je      0x100042d4
100042c0  mov     ebx, dword ptr [0x10194708]
100042c6  mov     eax, dword ptr [0x101943a4]
100042cb  mov     dword ptr [esp + 0x10], ecx
100042cf  jmp     0x10004449
100042d4  mov     ebp, dword ptr [0x10194708]
100042da  or      eax, 0xffffffff
100042dd  mov     ebx, ebp
100042df  xor     edx, edx
100042e1  or      bh, 1
100042e4  sar     ebx, 8
100042e7  div     ebx
100042e9  mov     ebx, eax
100042eb  mov     eax, dword ptr [esp + 0x14]
100042ef  shr     ebx, 6
100042f2  imul    ebx, dword ptr [esp + 0x18]
100042f7  cmp     ecx, eax
100042f9  jle     0x10004405
100042ff  mov     eax, dword ptr [0x101943a4]
10004304  mov     ecx, dword ptr [esp + 0x1c]
10004308  shl     eax, cl
1000430a  mov     dword ptr [esp + 0x30], eax
1000430e  jmp     0x10004314
10004310  mov     eax, dword ptr [esp + 0x30]
10004314  mov     ecx, dword ptr [esp + 0x10]
10004318  add     ebp, eax
1000431a  mov     eax, dword ptr [esp + 0x14]
1000431e  xor     edx, edx
10004320  sub     ecx, eax
10004322  or      eax, 0xffffffff
10004325  mov     dword ptr [esp + 0x10], ecx
10004329  mov     ecx, ebp
1000432b  or      ch, 1
1000432e  mov     dword ptr [0x10194708], ebp
10004334  sar     ecx, 8
10004337  div     ecx
10004339  mov     ecx, dword ptr [esp + 0x1c]
1000433d  shr     eax, 6
10004340  imul    eax, dword ptr [esp + 0x18]
10004345  sub     eax, ebx
10004347  sar     eax, cl
10004349  mov     ecx, dword ptr [esp + 0x14]
1000434d  test    ecx, ecx
1000434f  jle     0x100043f7
10004355  mov     dword ptr [esp + 0x20], ecx
10004359  mov     edx, ebx
1000435b  xor     ecx, ecx
1000435d  mov     cx, word ptr [esi]
10004360  sar     edx, 0x10
10004363  cmp     ecx, edx
10004365  jle     0x100043a6
10004367  mov     word ptr [esi], dx
1000436a  mov     edx, dword ptr [0x10194310]
10004370  mov     ecx, dword ptr [0x1019430c]
10004376  add     esi, 2
10004379  sar     edx, 8
1000437c  and     edx, 0xfc1f
10004382  sar     ecx, 0xd
10004385  or      edx, ecx
10004387  mov     ecx, dword ptr [0x10194308]
1000438d  and     edx, 0xffe0
10004393  sar     ecx, 0x12
10004396  or      edx, ecx
10004398  mov     word ptr [edi], dx
1000439b  mov     ebp, dword ptr [0x10194708]
100043a1  add     edi, 2
100043a4  jmp     0x100043ac
100043a6  add     esi, 2
100043a9  add     edi, 2
100043ac  mov     edx, dword ptr [esp + 0x24]
100043b0  mov     ecx, dword ptr [0x10194310]
100043b6  add     ecx, edx
100043b8  mov     edx, dword ptr [0x1019430c]
100043be  mov     dword ptr [0x10194310], ecx
100043c4  mov     ecx, dword ptr [esp + 0x28]
100043c8  add     edx, ecx
100043ca  mov     ecx, dword ptr [0x10194308]
100043d0  mov     dword ptr [0x1019430c], edx
100043d6  mov     edx, dword ptr [esp + 0x2c]
100043da  add     ecx, edx
100043dc  add     ebx, eax
100043de  mov     dword ptr [0x10194308], ecx
100043e4  mov     ecx, dword ptr [esp + 0x20]
100043e8  dec     ecx
100043e9  mov     dword ptr [esp + 0x20], ecx
100043ed  jne     0x10004359
100043f3  mov     ecx, dword ptr [esp + 0x14]
100043f7  mov     eax, dword ptr [esp + 0x10]
100043fb  cmp     eax, ecx
100043fd  jg      0x10004310
10004403  mov     ecx, eax
10004405  test    ecx, ecx
10004407  jle     0x100044e2
1000440d  mov     eax, dword ptr [0x101943a4]
10004412  xor     edx, edx
10004414  imul    eax, ecx
10004417  add     ebp, eax
10004419  or      eax, 0xffffffff
1000441c  mov     dword ptr [0x10194708], ebp
10004422  or      ebp, 0x100
10004428  sar     ebp, 8
1000442b  div     ebp
1000442d  mov     ebp, dword ptr [esp + 0x24]
10004431  shr     eax, 6
10004434  imul    eax, dword ptr [esp + 0x18]
10004439  sub     eax, ebx
1000443b  sar     eax, 0xc
1000443e  imul    eax, dword ptr [ecx*4 + 0x101944f4]
10004446  sar     eax, 4
10004449  test    ecx, ecx
1000444b  jle     0x100044e2
10004451  mov     dword ptr [esp + 0x24], ecx
10004455  mov     edx, ebx
10004457  xor     ecx, ecx
10004459  mov     cx, word ptr [esi]
1000445c  sar     edx, 0x10
1000445f  cmp     ecx, edx
10004461  jle     0x10004499
10004463  mov     word ptr [esi], dx
10004466  mov     edx, dword ptr [0x10194310]
1000446c  mov     ecx, dword ptr [0x1019430c]
10004472  add     esi, 2
10004475  sar     edx, 8
10004478  and     edx, 0xfc1f
1000447e  sar     ecx, 0xd
10004481  or      edx, ecx
10004483  mov     ecx, dword ptr [0x10194308]
10004489  and     edx, 0xffe0
1000448f  sar     ecx, 0x12
10004492  or      edx, ecx
10004494  mov     word ptr [edi], dx
10004497  jmp     0x1000449c
10004499  add     esi, 2
1000449c  mov     edx, dword ptr [0x10194310]
100044a2  mov     ecx, dword ptr [0x1019430c]
100044a8  add     edx, ebp
100044aa  add     edi, 2
100044ad  mov     dword ptr [0x10194310], edx
100044b3  mov     edx, dword ptr [esp + 0x28]
100044b7  add     ecx, edx
100044b9  mov     edx, dword ptr [0x10194308]
100044bf  mov     dword ptr [0x1019430c], ecx
100044c5  mov     ecx, dword ptr [esp + 0x2c]
100044c9  add     edx, ecx
100044cb  mov     ecx, dword ptr [esp + 0x24]
100044cf  add     ebx, eax
100044d1  dec     ecx
100044d2  mov     dword ptr [0x10194308], edx
100044d8  mov     dword ptr [esp + 0x24], ecx
100044dc  jne     0x10004455
100044e2  pop     edi
100044e3  pop     esi
100044e4  pop     ebp
100044e5  pop     ebx
100044e6  add     esp, 0x24
100044e9  ret     

; ---- Rop03_565  0x100044f0, 650 bytes
100044f0  sub     esp, 0x24
100044f3  mov     eax, dword ptr [0x10194380]
100044f8  mov     ecx, dword ptr [0x10194384]
100044fe  mov     edx, dword ptr [0x101943c0]
10004504  mov     dword ptr [esp + 4], eax
10004508  mov     eax, dword ptr [0x101943b4]
1000450d  push    ebx
1000450e  mov     dword ptr [esp + 0x1c], eax
10004512  mov     eax, dword ptr [0x10194388]
10004517  push    ebp
10004518  mov     ebp, dword ptr [0x101943b0]
1000451e  mov     dword ptr [esp + 0x14], ecx
10004522  mov     ecx, dword ptr [0x101944b0]
10004528  mov     dword ptr [esp + 0x10], edx
1000452c  mov     edx, dword ptr [0x101943b8]
10004532  push    esi
10004533  mov     esi, dword ptr [0x101944e4]
10004539  push    edi
1000453a  mov     edi, dword ptr [0x1019449c]
10004540  test    eax, eax
10004542  mov     dword ptr [esp + 0x10], ecx
10004546  mov     dword ptr [esp + 0x24], ebp
1000454a  mov     dword ptr [esp + 0x2c], edx
1000454e  je      0x10004564
10004550  mov     ebx, dword ptr [0x10194708]
10004556  mov     eax, dword ptr [0x101943a4]
1000455b  mov     dword ptr [esp + 0x10], ecx
1000455f  jmp     0x100046d9
10004564  mov     ebp, dword ptr [0x10194708]
1000456a  or      eax, 0xffffffff
1000456d  mov     ebx, ebp
1000456f  xor     edx, edx
10004571  or      bh, 1
10004574  sar     ebx, 8
10004577  div     ebx
10004579  mov     ebx, eax
1000457b  mov     eax, dword ptr [esp + 0x14]
1000457f  shr     ebx, 6
10004582  imul    ebx, dword ptr [esp + 0x18]
10004587  cmp     ecx, eax
10004589  jle     0x10004695
1000458f  mov     eax, dword ptr [0x101943a4]
10004594  mov     ecx, dword ptr [esp + 0x1c]
10004598  shl     eax, cl
1000459a  mov     dword ptr [esp + 0x30], eax
1000459e  jmp     0x100045a4
100045a0  mov     eax, dword ptr [esp + 0x30]
100045a4  mov     ecx, dword ptr [esp + 0x10]
100045a8  add     ebp, eax
100045aa  mov     eax, dword ptr [esp + 0x14]
100045ae  xor     edx, edx
100045b0  sub     ecx, eax
100045b2  or      eax, 0xffffffff
100045b5  mov     dword ptr [esp + 0x10], ecx
100045b9  mov     ecx, ebp
100045bb  or      ch, 1
100045be  mov     dword ptr [0x10194708], ebp
100045c4  sar     ecx, 8
100045c7  div     ecx
100045c9  mov     ecx, dword ptr [esp + 0x1c]
100045cd  shr     eax, 6
100045d0  imul    eax, dword ptr [esp + 0x18]
100045d5  sub     eax, ebx
100045d7  sar     eax, cl
100045d9  mov     ecx, dword ptr [esp + 0x14]
100045dd  test    ecx, ecx
100045df  jle     0x10004687
100045e5  mov     dword ptr [esp + 0x20], ecx
100045e9  mov     edx, ebx
100045eb  xor     ecx, ecx
100045ed  mov     cx, word ptr [esi]
100045f0  sar     edx, 0x10
100045f3  cmp     ecx, edx
100045f5  jle     0x10004636
100045f7  mov     word ptr [esi], dx
100045fa  mov     edx, dword ptr [0x10194310]
10004600  mov     ecx, dword ptr [0x1019430c]
10004606  add     esi, 2
10004609  sar     edx, 7
1000460c  and     edx, 0xf81f
10004612  sar     ecx, 0xc
10004615  or      edx, ecx
10004617  mov     ecx, dword ptr [0x10194308]
1000461d  and     edx, 0xffe0
10004623  sar     ecx, 0x12
10004626  or      edx, ecx
10004628  mov     word ptr [edi], dx
1000462b  mov     ebp, dword ptr [0x10194708]
10004631  add     edi, 2
10004634  jmp     0x1000463c
10004636  add     esi, 2
10004639  add     edi, 2
1000463c  mov     edx, dword ptr [esp + 0x24]
10004640  mov     ecx, dword ptr [0x10194310]
10004646  add     ecx, edx
10004648  mov     edx, dword ptr [0x1019430c]
1000464e  mov     dword ptr [0x10194310], ecx
10004654  mov     ecx, dword ptr [esp + 0x28]
10004658  add     edx, ecx
1000465a  mov     ecx, dword ptr [0x10194308]
10004660  mov     dword ptr [0x1019430c], edx
10004666  mov     edx, dword ptr [esp + 0x2c]
1000466a  add     ecx, edx
1000466c  add     ebx, eax
1000466e  mov     dword ptr [0x10194308], ecx
10004674  mov     ecx, dword ptr [esp + 0x20]
10004678  dec     ecx
10004679  mov     dword ptr [esp + 0x20], ecx
1000467d  jne     0x100045e9
10004683  mov     ecx, dword ptr [esp + 0x14]
10004687  mov     eax, dword ptr [esp + 0x10]
1000468b  cmp     eax, ecx
1000468d  jg      0x100045a0
10004693  mov     ecx, eax
10004695  test    ecx, ecx
10004697  jle     0x10004772
1000469d  mov     eax, dword ptr [0x101943a4]
100046a2  xor     edx, edx
100046a4  imul    eax, ecx
100046a7  add     ebp, eax
100046a9  or      eax, 0xffffffff
100046ac  mov     dword ptr [0x10194708], ebp
100046b2  or      ebp, 0x100
100046b8  sar     ebp, 8
100046bb  div     ebp
100046bd  mov     ebp, dword ptr [esp + 0x24]
100046c1  shr     eax, 6
100046c4  imul    eax, dword ptr [esp + 0x18]
100046c9  sub     eax, ebx
100046cb  sar     eax, 0xc
100046ce  imul    eax, dword ptr [ecx*4 + 0x101944f4]
100046d6  sar     eax, 4
100046d9  test    ecx, ecx
100046db  jle     0x10004772
100046e1  mov     dword ptr [esp + 0x24], ecx
100046e5  mov     edx, ebx
100046e7  xor     ecx, ecx
100046e9  mov     cx, word ptr [esi]
100046ec  sar     edx, 0x10
100046ef  cmp     ecx, edx
100046f1  jle     0x10004729
100046f3  mov     word ptr [esi], dx
100046f6  mov     edx, dword ptr [0x10194310]
100046fc  mov     ecx, dword ptr [0x1019430c]
10004702  add     esi, 2
10004705  sar     edx, 7
10004708  and     edx, 0xf81f
1000470e  sar     ecx, 0xc
10004711  or      edx, ecx
10004713  mov     ecx, dword ptr [0x10194308]
10004719  and     edx, 0xffe0
1000471f  sar     ecx, 0x12
10004722  or      edx, ecx
10004724  mov     word ptr [edi], dx
10004727  jmp     0x1000472c
10004729  add     esi, 2
1000472c  mov     edx, dword ptr [0x10194310]
10004732  mov     ecx, dword ptr [0x1019430c]
10004738  add     edx, ebp
1000473a  add     edi, 2
1000473d  mov     dword ptr [0x10194310], edx
10004743  mov     edx, dword ptr [esp + 0x28]
10004747  add     ecx, edx
10004749  mov     edx, dword ptr [0x10194308]
1000474f  mov     dword ptr [0x1019430c], ecx
10004755  mov     ecx, dword ptr [esp + 0x2c]
10004759  add     edx, ecx
1000475b  mov     ecx, dword ptr [esp + 0x24]
1000475f  add     ebx, eax
10004761  dec     ecx
10004762  mov     dword ptr [0x10194308], edx
10004768  mov     dword ptr [esp + 0x24], ecx
1000476c  jne     0x100046e5
10004772  pop     edi
10004773  pop     esi
10004774  pop     ebp
10004775  pop     ebx
10004776  add     esp, 0x24
10004779  ret     

; ---- Rop04_555  0x10004780, 282 bytes
10004780  sub     esp, 0x10
10004783  mov     ecx, dword ptr [0x101943b0]
10004789  mov     edx, dword ptr [0x101943b4]
1000478f  mov     eax, dword ptr [0x101944b0]
10004794  mov     dword ptr [esp + 4], ecx
10004798  mov     ecx, dword ptr [0x101943b8]
1000479e  push    esi
1000479f  mov     esi, dword ptr [0x1019449c]
100047a5  mov     dword ptr [esp + 0x10], ecx
100047a9  mov     ecx, dword ptr [0x10194388]
100047af  mov     dword ptr [esp + 0xc], edx
100047b3  test    ecx, ecx
100047b5  jne     0x100047bf
100047b7  test    eax, eax
100047b9  jle     0x10004895
100047bf  test    eax, eax
100047c1  jle     0x10004895
100047c7  push    ebx
100047c8  push    ebp
100047c9  push    edi
100047ca  mov     dword ptr [esp + 0x10], eax
100047ce  mov     ebx, dword ptr [0x10194310]
100047d4  xor     eax, eax
100047d6  mov     ax, word ptr [esi]
100047d9  mov     ecx, dword ptr [0x1019431c]
100047df  mov     edx, dword ptr [0x10194304]
100047e5  mov     edi, eax
100047e7  sar     edi, 7
100047ea  and     edi, 0xf8
100047f0  mov     ebp, dword ptr [0x1019430c]
100047f6  sar     ebx, 0xf
100047f9  imul    edi, ecx
100047fc  imul    ebx, edx
100047ff  add     edi, ebx
10004801  mov     ebx, eax
10004803  sar     ebx, 2
10004806  and     eax, 0x1f
10004809  and     ebx, 0xf8
1000480f  shl     eax, 3
10004812  imul    ebx, ecx
10004815  sar     ebp, 0xf
10004818  imul    eax, ecx
1000481b  mov     ecx, dword ptr [0x10194308]
10004821  imul    ebp, edx
10004824  sar     ecx, 0xf
10004827  imul    ecx, edx
1000482a  shl     edi, 3
1000482d  add     ebx, ebp
1000482f  and     edi, 0xfc1f
10004835  sar     ebx, 2
10004838  mov     edx, dword ptr [esp + 0x14]
1000483c  or      edi, ebx
1000483e  add     eax, ecx
10004840  and     edi, 0xffe0
10004846  sar     eax, 7
10004849  mov     ecx, dword ptr [esp + 0x1c]
1000484d  or      edi, eax
1000484f  mov     eax, dword ptr [esp + 0x18]
10004853  mov     word ptr [esi], di
10004856  mov     ebx, dword ptr [0x10194310]
1000485c  mov     edi, dword ptr [0x1019430c]
10004862  add     ebx, edx
10004864  mov     edx, dword ptr [0x10194308]
1000486a  add     edi, eax
1000486c  mov     eax, dword ptr [esp + 0x10]
10004870  add     esi, 2
10004873  add     edx, ecx
10004875  dec     eax
10004876  mov     dword ptr [0x10194310], ebx
1000487c  mov     dword ptr [0x1019430c], edi
10004882  mov     dword ptr [0x10194308], edx
10004888  mov     dword ptr [esp + 0x10], eax
1000488c  jne     0x100047ce
10004892  pop     edi
10004893  pop     ebp
10004894  pop     ebx
10004895  pop     esi
10004896  add     esp, 0x10
10004899  ret     

; ---- Rop04_565  0x100048a0, 281 bytes
100048a0  sub     esp, 0x10
100048a3  mov     ecx, dword ptr [0x101943b0]
100048a9  mov     edx, dword ptr [0x101943b4]
100048af  mov     eax, dword ptr [0x101944b0]
100048b4  mov     dword ptr [esp + 4], ecx
100048b8  mov     ecx, dword ptr [0x101943b8]
100048be  push    esi
100048bf  mov     esi, dword ptr [0x1019449c]
100048c5  mov     dword ptr [esp + 0x10], ecx
100048c9  mov     ecx, dword ptr [0x10194388]
100048cf  mov     dword ptr [esp + 0xc], edx
100048d3  test    ecx, ecx
100048d5  jne     0x100048df
100048d7  test    eax, eax
100048d9  jle     0x100049b4
100048df  test    eax, eax
100048e1  jle     0x100049b4
100048e7  push    ebx
100048e8  push    ebp
100048e9  push    edi
100048ea  mov     dword ptr [esp + 0x10], eax
100048ee  mov     ebx, dword ptr [0x10194310]
100048f4  xor     eax, eax
100048f6  mov     ax, word ptr [esi]
100048f9  mov     ecx, dword ptr [0x1019431c]
100048ff  mov     edx, dword ptr [0x10194304]
10004905  mov     edi, eax
10004907  sar     edi, 8
1000490a  and     edi, 0xf8
10004910  mov     ebp, dword ptr [0x1019430c]
10004916  sar     ebx, 0xf
10004919  imul    edi, ecx
1000491c  imul    ebx, edx
1000491f  add     edi, ebx
10004921  mov     ebx, eax
10004923  sar     ebx, 3
10004926  and     eax, 0x1f
10004929  and     ebx, 0xfc
1000492f  shl     eax, 3
10004932  imul    ebx, ecx
10004935  sar     ebp, 0xf
10004938  imul    eax, ecx
1000493b  mov     ecx, dword ptr [0x10194308]
10004941  imul    ebp, edx
10004944  sar     ecx, 0xf
10004947  imul    ecx, edx
1000494a  shl     edi, 4
1000494d  add     ebx, ebp
1000494f  and     edi, 0xf81f
10004955  sar     ebx, 1
10004957  mov     edx, dword ptr [esp + 0x14]
1000495b  or      edi, ebx
1000495d  add     eax, ecx
1000495f  and     edi, 0xffe0
10004965  sar     eax, 7
10004968  mov     ecx, dword ptr [esp + 0x1c]
1000496c  or      edi, eax
1000496e  mov     eax, dword ptr [esp + 0x18]
10004972  mov     word ptr [esi], di
10004975  mov     ebx, dword ptr [0x10194310]
1000497b  mov     edi, dword ptr [0x1019430c]
10004981  add     ebx, edx
10004983  mov     edx, dword ptr [0x10194308]
10004989  add     edi, eax
1000498b  mov     eax, dword ptr [esp + 0x10]
1000498f  add     esi, 2
10004992  add     edx, ecx
10004994  dec     eax
10004995  mov     dword ptr [0x10194310], ebx
1000499b  mov     dword ptr [0x1019430c], edi
100049a1  mov     dword ptr [0x10194308], edx
100049a7  mov     dword ptr [esp + 0x10], eax
100049ab  jne     0x100048ee
100049b1  pop     edi
100049b2  pop     ebp
100049b3  pop     ebx
100049b4  pop     esi
100049b5  add     esp, 0x10
100049b8  ret     

; ---- Rop05_555  0x100049c0, 810 bytes
100049c0  sub     esp, 0x2c
100049c3  mov     eax, dword ptr [0x10194384]
100049c8  mov     edx, dword ptr [0x101944e4]
100049ce  mov     dword ptr [esp + 0x10], eax
100049d2  mov     eax, dword ptr [0x101943c0]
100049d7  mov     ecx, dword ptr [0x101944b0]
100049dd  mov     dword ptr [esp + 0xc], eax
100049e1  mov     eax, dword ptr [0x101943b4]
100049e6  mov     dword ptr [esp + 4], edx
100049ea  mov     edx, dword ptr [0x101943b0]
100049f0  push    ebx
100049f1  mov     dword ptr [esp + 0x20], eax
100049f5  mov     eax, dword ptr [0x10194388]
100049fa  push    ebp
100049fb  mov     ebp, dword ptr [0x10194380]
10004a01  mov     dword ptr [esp + 0x20], edx
10004a05  mov     edx, dword ptr [0x101943b8]
10004a0b  push    esi
10004a0c  mov     esi, dword ptr [0x1019449c]
10004a12  test    eax, eax
10004a14  push    edi
10004a15  mov     dword ptr [esp + 0x38], ebp
10004a19  mov     dword ptr [esp + 0x10], ecx
10004a1d  mov     dword ptr [esp + 0x30], edx
10004a21  je      0x10004a3b
10004a23  mov     eax, dword ptr [0x101943a4]
10004a28  mov     edi, dword ptr [0x10194708]
10004a2e  mov     dword ptr [esp + 0x10], ecx
10004a32  mov     dword ptr [esp + 0x18], eax
10004a36  jmp     0x10004bf5
10004a3b  mov     ebx, dword ptr [0x10194708]
10004a41  or      eax, 0xffffffff
10004a44  mov     edi, ebx
10004a46  xor     edx, edx
10004a48  or      edi, 0x100
10004a4e  sar     edi, 8
10004a51  div     edi
10004a53  mov     edi, eax
10004a55  shr     edi, 6
10004a58  imul    edi, dword ptr [esp + 0x1c]
10004a5d  cmp     ecx, ebp
10004a5f  jle     0x10004bb4
10004a65  mov     eax, dword ptr [0x101943a4]
10004a6a  mov     ecx, dword ptr [esp + 0x20]
10004a6e  shl     eax, cl
10004a70  mov     dword ptr [esp + 0x34], eax
10004a74  jmp     0x10004a7a
10004a76  mov     eax, dword ptr [esp + 0x34]
10004a7a  add     ebx, eax
10004a7c  mov     eax, dword ptr [esp + 0x10]
10004a80  mov     ecx, ebx
10004a82  sub     eax, ebp
10004a84  or      ch, 1
10004a87  mov     dword ptr [esp + 0x10], eax
10004a8b  sar     ecx, 8
10004a8e  or      eax, 0xffffffff
10004a91  xor     edx, edx
10004a93  div     ecx
10004a95  mov     ecx, dword ptr [esp + 0x20]
10004a99  mov     dword ptr [0x10194708], ebx
10004a9f  shr     eax, 6
10004aa2  imul    eax, dword ptr [esp + 0x1c]
10004aa7  sub     eax, edi
10004aa9  sar     eax, cl
10004aab  test    ebp, ebp
10004aad  mov     dword ptr [esp + 0x18], eax
10004ab1  jle     0x10004ba6
10004ab7  mov     dword ptr [esp + 0x24], ebp
10004abb  mov     eax, dword ptr [esp + 0x14]
10004abf  mov     edx, edi
10004ac1  sar     edx, 0x10
10004ac4  mov     word ptr [eax], dx
10004ac7  mov     ebp, dword ptr [0x10194310]
10004acd  xor     edx, edx
10004acf  mov     ecx, dword ptr [0x1019431c]
10004ad5  mov     dx, word ptr [esi]
10004ad8  add     eax, 2
10004adb  mov     ebx, edx
10004add  mov     dword ptr [esp + 0x14], eax
10004ae1  mov     eax, dword ptr [0x10194304]
10004ae6  add     esi, 2
10004ae9  sar     ebx, 7
10004aec  and     ebx, 0xf8
10004af2  sar     ebp, 0xf
10004af5  imul    ebx, ecx
10004af8  imul    ebp, eax
10004afb  add     ebx, ebp
10004afd  mov     ebp, edx
10004aff  sar     ebp, 2
10004b02  and     ebp, 0xf8
10004b08  and     edx, 0x1f
10004b0b  imul    ebp, ecx
10004b0e  mov     ecx, dword ptr [0x1019430c]
10004b14  sar     ecx, 0xf
10004b17  imul    ecx, eax
10004b1a  add     ebp, ecx
10004b1c  mov     ecx, dword ptr [0x10194308]
10004b22  shl     edx, 3
10004b25  imul    edx, dword ptr [0x1019431c]
10004b2c  sar     ecx, 0xf
10004b2f  imul    ecx, eax
10004b32  shl     ebx, 3
10004b35  and     ebx, 0xfc1f
10004b3b  add     edx, ecx
10004b3d  sar     ebp, 2
10004b40  or      ebx, ebp
10004b42  mov     ecx, dword ptr [esp + 0x30]
10004b46  and     ebx, 0xffe0
10004b4c  mov     eax, dword ptr [esp + 0x2c]
10004b50  sar     edx, 7
10004b53  or      ebx, edx
10004b55  mov     edx, dword ptr [esp + 0x28]
10004b59  mov     word ptr [esi - 2], bx
10004b5d  mov     ebp, dword ptr [0x10194310]
10004b63  mov     ebx, dword ptr [0x1019430c]
10004b69  add     ebp, edx
10004b6b  mov     edx, dword ptr [0x10194308]
10004b71  add     ebx, eax
10004b73  mov     eax, dword ptr [esp + 0x24]
10004b77  add     edx, ecx
10004b79  mov     ecx, dword ptr [esp + 0x18]
10004b7d  mov     dword ptr [0x10194310], ebp
10004b83  add     edi, ecx
10004b85  dec     eax
10004b86  mov     dword ptr [0x1019430c], ebx
10004b8c  mov     dword ptr [0x10194308], edx
10004b92  mov     dword ptr [esp + 0x24], eax
10004b96  jne     0x10004abb
10004b9c  mov     ebx, dword ptr [0x10194708]
10004ba2  mov     ebp, dword ptr [esp + 0x38]
10004ba6  mov     eax, dword ptr [esp + 0x10]
10004baa  cmp     eax, ebp
10004bac  jg      0x10004a76
10004bb2  mov     ecx, eax
10004bb4  test    ecx, ecx
10004bb6  jle     0x10004ce2
10004bbc  mov     eax, dword ptr [0x101943a4]
10004bc1  xor     edx, edx
10004bc3  imul    eax, ecx
10004bc6  add     ebx, eax
10004bc8  or      eax, 0xffffffff
10004bcb  mov     dword ptr [0x10194708], ebx
10004bd1  or      bh, 1
10004bd4  sar     ebx, 8
10004bd7  div     ebx
10004bd9  shr     eax, 6
10004bdc  imul    eax, dword ptr [esp + 0x1c]
10004be1  sub     eax, edi
10004be3  sar     eax, 0xc
10004be6  imul    eax, dword ptr [ecx*4 + 0x101944f4]
10004bee  sar     eax, 4
10004bf1  mov     dword ptr [esp + 0x18], eax
10004bf5  test    ecx, ecx
10004bf7  jle     0x10004ce2
10004bfd  mov     dword ptr [esp + 0x24], ecx
10004c01  mov     eax, dword ptr [esp + 0x14]
10004c05  mov     edx, edi
10004c07  sar     edx, 0x10
10004c0a  xor     ecx, ecx
10004c0c  mov     word ptr [eax], dx
10004c0f  mov     cx, word ptr [esi]
10004c12  mov     ebp, dword ptr [0x10194310]
10004c18  mov     edx, dword ptr [0x1019431c]
10004c1e  mov     ebx, ecx
10004c20  add     eax, 2
10004c23  add     esi, 2
10004c26  sar     ebx, 7
10004c29  mov     dword ptr [esp + 0x14], eax
10004c2d  mov     eax, dword ptr [0x10194304]
10004c32  and     ebx, 0xf8
10004c38  sar     ebp, 0xf
10004c3b  imul    ebx, edx
10004c3e  imul    ebp, eax
10004c41  add     ebx, ebp
10004c43  mov     ebp, ecx
10004c45  sar     ebp, 2
10004c48  and     ebp, 0xf8
10004c4e  and     ecx, 0x1f
10004c51  imul    ebp, edx
10004c54  mov     edx, dword ptr [0x1019430c]
10004c5a  sar     edx, 0xf
10004c5d  imul    edx, eax
10004c60  add     ebp, edx
10004c62  mov     edx, dword ptr [0x10194308]
10004c68  shl     ecx, 3
10004c6b  imul    ecx, dword ptr [0x1019431c]
10004c72  sar     edx, 0xf
10004c75  imul    edx, eax
10004c78  shl     ebx, 3
10004c7b  and     ebx, 0xfc1f
10004c81  mov     eax, dword ptr [esp + 0x28]
10004c85  sar     ebp, 2
10004c88  or      ebx, ebp
10004c8a  add     ecx, edx
10004c8c  and     ebx, 0xffe0
10004c92  mov     edx, dword ptr [esp + 0x30]
10004c96  sar     ecx, 7
10004c99  or      ebx, ecx
10004c9b  mov     word ptr [esi - 2], bx
10004c9f  mov     ecx, dword ptr [0x10194310]
10004ca5  mov     ebp, dword ptr [0x1019430c]
10004cab  mov     ebx, dword ptr [0x10194308]
10004cb1  add     ecx, eax
10004cb3  mov     eax, dword ptr [esp + 0x24]
10004cb7  mov     dword ptr [0x10194310], ecx
10004cbd  mov     ecx, dword ptr [esp + 0x2c]
10004cc1  add     ebp, ecx
10004cc3  mov     ecx, dword ptr [esp + 0x18]
10004cc7  add     ebx, edx
10004cc9  add     edi, ecx
10004ccb  dec     eax
10004ccc  mov     dword ptr [0x1019430c], ebp
10004cd2  mov     dword ptr [0x10194308], ebx
10004cd8  mov     dword ptr [esp + 0x24], eax
10004cdc  jne     0x10004c01
10004ce2  pop     edi
10004ce3  pop     esi
10004ce4  pop     ebp
10004ce5  pop     ebx
10004ce6  add     esp, 0x2c
10004ce9  ret     

; ---- Rop05_565  0x10004cf0, 808 bytes
10004cf0  sub     esp, 0x2c
10004cf3  mov     eax, dword ptr [0x10194384]
10004cf8  mov     edx, dword ptr [0x101944e4]
10004cfe  mov     dword ptr [esp + 0x10], eax
10004d02  mov     eax, dword ptr [0x101943c0]
10004d07  mov     ecx, dword ptr [0x101944b0]
10004d0d  mov     dword ptr [esp + 0xc], eax
10004d11  mov     eax, dword ptr [0x101943b4]
10004d16  mov     dword ptr [esp + 4], edx
10004d1a  mov     edx, dword ptr [0x101943b0]
10004d20  push    ebx
10004d21  mov     dword ptr [esp + 0x20], eax
10004d25  mov     eax, dword ptr [0x10194388]
10004d2a  push    ebp
10004d2b  mov     ebp, dword ptr [0x10194380]
10004d31  mov     dword ptr [esp + 0x20], edx
10004d35  mov     edx, dword ptr [0x101943b8]
10004d3b  push    esi
10004d3c  mov     esi, dword ptr [0x1019449c]
10004d42  test    eax, eax
10004d44  push    edi
10004d45  mov     dword ptr [esp + 0x38], ebp
10004d49  mov     dword ptr [esp + 0x10], ecx
10004d4d  mov     dword ptr [esp + 0x30], edx
10004d51  je      0x10004d6b
10004d53  mov     eax, dword ptr [0x101943a4]
10004d58  mov     edi, dword ptr [0x10194708]
10004d5e  mov     dword ptr [esp + 0x10], ecx
10004d62  mov     dword ptr [esp + 0x18], eax
10004d66  jmp     0x10004f24
10004d6b  mov     ebx, dword ptr [0x10194708]
10004d71  or      eax, 0xffffffff
10004d74  mov     edi, ebx
10004d76  xor     edx, edx
10004d78  or      edi, 0x100
10004d7e  sar     edi, 8
10004d81  div     edi
10004d83  mov     edi, eax
10004d85  shr     edi, 6
10004d88  imul    edi, dword ptr [esp + 0x1c]
10004d8d  cmp     ecx, ebp
10004d8f  jle     0x10004ee3
10004d95  mov     eax, dword ptr [0x101943a4]
10004d9a  mov     ecx, dword ptr [esp + 0x20]
10004d9e  shl     eax, cl
10004da0  mov     dword ptr [esp + 0x34], eax
10004da4  jmp     0x10004daa
10004da6  mov     eax, dword ptr [esp + 0x34]
10004daa  add     ebx, eax
10004dac  mov     eax, dword ptr [esp + 0x10]
10004db0  mov     ecx, ebx
10004db2  sub     eax, ebp
10004db4  or      ch, 1
10004db7  mov     dword ptr [esp + 0x10], eax
10004dbb  sar     ecx, 8
10004dbe  or      eax, 0xffffffff
10004dc1  xor     edx, edx
10004dc3  div     ecx
10004dc5  mov     ecx, dword ptr [esp + 0x20]
10004dc9  mov     dword ptr [0x10194708], ebx
10004dcf  shr     eax, 6
10004dd2  imul    eax, dword ptr [esp + 0x1c]
10004dd7  sub     eax, edi
10004dd9  sar     eax, cl
10004ddb  test    ebp, ebp
10004ddd  mov     dword ptr [esp + 0x18], eax
10004de1  jle     0x10004ed5
10004de7  mov     dword ptr [esp + 0x24], ebp
10004deb  mov     eax, dword ptr [esp + 0x14]
10004def  mov     edx, edi
10004df1  sar     edx, 0x10
10004df4  mov     word ptr [eax], dx
10004df7  mov     ebp, dword ptr [0x10194310]
10004dfd  xor     edx, edx
10004dff  mov     ecx, dword ptr [0x1019431c]
10004e05  mov     dx, word ptr [esi]
10004e08  add     eax, 2
10004e0b  mov     ebx, edx
10004e0d  mov     dword ptr [esp + 0x14], eax
10004e11  mov     eax, dword ptr [0x10194304]
10004e16  add     esi, 2
10004e19  sar     ebx, 8
10004e1c  and     ebx, 0xf8
10004e22  sar     ebp, 0xf
10004e25  imul    ebx, ecx
10004e28  imul    ebp, eax
10004e2b  add     ebx, ebp
10004e2d  mov     ebp, edx
10004e2f  sar     ebp, 3
10004e32  and     ebp, 0xfc
10004e38  and     edx, 0x1f
10004e3b  imul    ebp, ecx
10004e3e  mov     ecx, dword ptr [0x1019430c]
10004e44  sar     ecx, 0xf
10004e47  imul    ecx, eax
10004e4a  add     ebp, ecx
10004e4c  mov     ecx, dword ptr [0x10194308]
10004e52  shl     edx, 3
10004e55  imul    edx, dword ptr [0x1019431c]
10004e5c  sar     ecx, 0xf
10004e5f  imul    ecx, eax
10004e62  shl     ebx, 4
10004e65  and     ebx, 0xf81f
10004e6b  add     edx, ecx
10004e6d  sar     ebp, 1
10004e6f  or      ebx, ebp
10004e71  mov     ecx, dword ptr [esp + 0x30]
10004e75  and     ebx, 0xffe0
10004e7b  mov     eax, dword ptr [esp + 0x2c]
10004e7f  sar     edx, 7
10004e82  or      ebx, edx
10004e84  mov     edx, dword ptr [esp + 0x28]
10004e88  mov     word ptr [esi - 2], bx
10004e8c  mov     ebp, dword ptr [0x10194310]
10004e92  mov     ebx, dword ptr [0x1019430c]
10004e98  add     ebp, edx
10004e9a  mov     edx, dword ptr [0x10194308]
10004ea0  add     ebx, eax
10004ea2  mov     eax, dword ptr [esp + 0x24]
10004ea6  add     edx, ecx
10004ea8  mov     ecx, dword ptr [esp + 0x18]
10004eac  mov     dword ptr [0x10194310], ebp
10004eb2  add     edi, ecx
10004eb4  dec     eax
10004eb5  mov     dword ptr [0x1019430c], ebx
10004ebb  mov     dword ptr [0x10194308], edx
10004ec1  mov     dword ptr [esp + 0x24], eax
10004ec5  jne     0x10004deb
10004ecb  mov     ebx, dword ptr [0x10194708]
10004ed1  mov     ebp, dword ptr [esp + 0x38]
10004ed5  mov     eax, dword ptr [esp + 0x10]
10004ed9  cmp     eax, ebp
10004edb  jg      0x10004da6
10004ee1  mov     ecx, eax
10004ee3  test    ecx, ecx
10004ee5  jle     0x10005010
10004eeb  mov     eax, dword ptr [0x101943a4]
10004ef0  xor     edx, edx
10004ef2  imul    eax, ecx
10004ef5  add     ebx, eax
10004ef7  or      eax, 0xffffffff
10004efa  mov     dword ptr [0x10194708], ebx
10004f00  or      bh, 1
10004f03  sar     ebx, 8
10004f06  div     ebx
10004f08  shr     eax, 6
10004f0b  imul    eax, dword ptr [esp + 0x1c]
10004f10  sub     eax, edi
10004f12  sar     eax, 0xc
10004f15  imul    eax, dword ptr [ecx*4 + 0x101944f4]
10004f1d  sar     eax, 4
10004f20  mov     dword ptr [esp + 0x18], eax
10004f24  test    ecx, ecx
10004f26  jle     0x10005010
10004f2c  mov     dword ptr [esp + 0x24], ecx
10004f30  mov     eax, dword ptr [esp + 0x14]
10004f34  mov     edx, edi
10004f36  sar     edx, 0x10
10004f39  xor     ecx, ecx
10004f3b  mov     word ptr [eax], dx
10004f3e  mov     cx, word ptr [esi]
10004f41  mov     ebp, dword ptr [0x10194310]
10004f47  mov     edx, dword ptr [0x1019431c]
10004f4d  mov     ebx, ecx
10004f4f  add     eax, 2
10004f52  add     esi, 2
10004f55  sar     ebx, 8
10004f58  mov     dword ptr [esp + 0x14], eax
10004f5c  mov     eax, dword ptr [0x10194304]
10004f61  and     ebx, 0xf8
10004f67  sar     ebp, 0xf
10004f6a  imul    ebx, edx
10004f6d  imul    ebp, eax
10004f70  add     ebx, ebp
10004f72  mov     ebp, ecx
10004f74  sar     ebp, 3
10004f77  and     ebp, 0xfc
10004f7d  and     ecx, 0x1f
10004f80  imul    ebp, edx
10004f83  mov     edx, dword ptr [0x1019430c]
10004f89  sar     edx, 0xf
10004f8c  imul    edx, eax
10004f8f  add     ebp, edx
10004f91  mov     edx, dword ptr [0x10194308]
10004f97  shl     ecx, 3
10004f9a  imul    ecx, dword ptr [0x1019431c]
10004fa1  sar     edx, 0xf
10004fa4  imul    edx, eax
10004fa7  shl     ebx, 4
10004faa  and     ebx, 0xf81f
10004fb0  mov     eax, dword ptr [esp + 0x28]
10004fb4  sar     ebp, 1
10004fb6  or      ebx, ebp
10004fb8  add     ecx, edx
10004fba  and     ebx, 0xffe0
10004fc0  mov     edx, dword ptr [esp + 0x30]
10004fc4  sar     ecx, 7
10004fc7  or      ebx, ecx
10004fc9  mov     word ptr [esi - 2], bx
10004fcd  mov     ecx, dword ptr [0x10194310]
10004fd3  mov     ebp, dword ptr [0x1019430c]
10004fd9  mov     ebx, dword ptr [0x10194308]
10004fdf  add     ecx, eax
10004fe1  mov     eax, dword ptr [esp + 0x24]
10004fe5  mov     dword ptr [0x10194310], ecx
10004feb  mov     ecx, dword ptr [esp + 0x2c]
10004fef  add     ebp, ecx
10004ff1  mov     ecx, dword ptr [esp + 0x18]
10004ff5  add     ebx, edx
10004ff7  add     edi, ecx
10004ff9  dec     eax
10004ffa  mov     dword ptr [0x1019430c], ebp
10005000  mov     dword ptr [0x10194308], ebx
10005006  mov     dword ptr [esp + 0x24], eax
1000500a  jne     0x10004f30
10005010  pop     edi
10005011  pop     esi
10005012  pop     ebp
10005013  pop     ebx
10005014  add     esp, 0x2c
10005017  ret     

; ---- Rop06_555  0x10005020, 855 bytes
10005020  sub     esp, 0x2c
10005023  mov     eax, dword ptr [0x10194380]
10005028  mov     ecx, dword ptr [0x10194384]
1000502e  mov     edx, dword ptr [0x101943c0]
10005034  mov     dword ptr [esp + 4], eax
10005038  mov     eax, dword ptr [0x101943b0]
1000503d  push    ebx
1000503e  mov     dword ptr [esp + 0x1c], eax
10005042  mov     eax, dword ptr [0x101943b8]
10005047  mov     dword ptr [esp + 0x24], eax
1000504b  mov     eax, dword ptr [0x10194388]
10005050  push    ebp
10005051  mov     dword ptr [esp + 0x14], ecx
10005055  mov     ecx, dword ptr [0x101944b0]
1000505b  mov     dword ptr [esp + 0x10], edx
1000505f  mov     edx, dword ptr [0x101943b4]
10005065  push    esi
10005066  mov     esi, dword ptr [0x1019449c]
1000506c  push    edi
1000506d  mov     edi, dword ptr [0x101944e4]
10005073  mov     dword ptr [esp + 0x10], ecx
10005077  test    eax, eax
10005079  mov     dword ptr [esp + 0x2c], edx
1000507d  je      0x10005097
1000507f  mov     eax, dword ptr [0x101943a4]
10005084  mov     ebx, dword ptr [0x10194708]
1000508a  mov     dword ptr [esp + 0x10], ecx
1000508e  mov     dword ptr [esp + 0x24], eax
10005092  jmp     0x10005275
10005097  mov     ebp, dword ptr [0x10194708]
1000509d  or      eax, 0xffffffff
100050a0  mov     ebx, ebp
100050a2  xor     edx, edx
100050a4  or      bh, 1
100050a7  sar     ebx, 8
100050aa  div     ebx
100050ac  mov     ebx, eax
100050ae  mov     eax, dword ptr [esp + 0x14]
100050b2  shr     ebx, 6
100050b5  imul    ebx, dword ptr [esp + 0x18]
100050ba  cmp     ecx, eax
100050bc  mov     dword ptr [esp + 0x20], ebx
100050c0  jle     0x10005231
100050c6  mov     eax, dword ptr [0x101943a4]
100050cb  mov     ecx, dword ptr [esp + 0x1c]
100050cf  shl     eax, cl
100050d1  mov     dword ptr [esp + 0x34], eax
100050d5  jmp     0x100050db
100050d7  mov     eax, dword ptr [esp + 0x34]
100050db  mov     ecx, dword ptr [esp + 0x14]
100050df  add     ebp, eax
100050e1  mov     eax, dword ptr [esp + 0x10]
100050e5  xor     edx, edx
100050e7  sub     eax, ecx
100050e9  mov     ecx, ebp
100050eb  or      ch, 1
100050ee  mov     dword ptr [esp + 0x10], eax
100050f2  sar     ecx, 8
100050f5  or      eax, 0xffffffff
100050f8  mov     dword ptr [0x10194708], ebp
100050fe  div     ecx
10005100  mov     ecx, dword ptr [esp + 0x1c]
10005104  shr     eax, 6
10005107  imul    eax, dword ptr [esp + 0x18]
1000510c  sub     eax, ebx
1000510e  sar     eax, cl
10005110  mov     ecx, dword ptr [esp + 0x14]
10005114  test    ecx, ecx
10005116  jle     0x10005223
1000511c  mov     dword ptr [esp + 0x24], ecx
10005120  mov     edx, ebx
10005122  xor     ecx, ecx
10005124  mov     cx, word ptr [edi]
10005127  sar     edx, 0x10
1000512a  cmp     ecx, edx
1000512c  jle     0x100051ce
10005132  mov     ebx, dword ptr [0x10194310]
10005138  xor     edx, edx
1000513a  mov     dx, word ptr [esi]
1000513d  add     edi, 2
10005140  mov     ecx, edx
10005142  mov     dword ptr [esp + 0x38], edi
10005146  mov     edi, dword ptr [0x1019431c]
1000514c  mov     ebp, dword ptr [0x1019430c]
10005152  sar     ecx, 7
10005155  and     ecx, 0xf8
1000515b  sar     ebx, 0xf
1000515e  imul    ecx, edi
10005161  imul    ebx, dword ptr [0x10194304]
10005168  add     ecx, ebx
1000516a  mov     ebx, edx
1000516c  sar     ebx, 2
1000516f  and     edx, 0x1f
10005172  and     ebx, 0xf8
10005178  shl     edx, 3
1000517b  imul    ebx, edi
1000517e  sar     ebp, 0xf
10005181  imul    edx, edi
10005184  imul    ebp, dword ptr [0x10194304]
1000518b  mov     edi, dword ptr [0x10194308]
10005191  add     ebx, ebp
10005193  sar     edi, 0xf
10005196  imul    edi, dword ptr [0x10194304]
1000519d  shl     ecx, 3
100051a0  and     ecx, 0xfc1f
100051a6  add     edx, edi
100051a8  sar     ebx, 2
100051ab  mov     edi, dword ptr [esp + 0x38]
100051af  or      ecx, ebx
100051b1  mov     ebx, dword ptr [esp + 0x20]
100051b5  and     ecx, 0xffe0
100051bb  sar     edx, 7
100051be  or      ecx, edx
100051c0  mov     word ptr [esi], cx
100051c3  mov     ebp, dword ptr [0x10194708]
100051c9  add     esi, 2
100051cc  jmp     0x100051d4
100051ce  add     edi, 2
100051d1  add     esi, 2
100051d4  mov     edx, dword ptr [esp + 0x28]
100051d8  mov     ecx, dword ptr [0x10194310]
100051de  add     ecx, edx
100051e0  mov     edx, dword ptr [0x1019430c]
100051e6  mov     dword ptr [0x10194310], ecx
100051ec  mov     ecx, dword ptr [esp + 0x2c]
100051f0  add     edx, ecx
100051f2  mov     ecx, dword ptr [0x10194308]
100051f8  mov     dword ptr [0x1019430c], edx
100051fe  mov     edx, dword ptr [esp + 0x30]
10005202  add     ecx, edx
10005204  add     ebx, eax
10005206  mov     dword ptr [0x10194308], ecx
1000520c  mov     ecx, dword ptr [esp + 0x24]
10005210  dec     ecx
10005211  mov     dword ptr [esp + 0x20], ebx
10005215  mov     dword ptr [esp + 0x24], ecx
10005219  jne     0x10005120
1000521f  mov     ecx, dword ptr [esp + 0x14]
10005223  mov     eax, dword ptr [esp + 0x10]
10005227  cmp     eax, ecx
10005229  jg      0x100050d7
1000522f  mov     ecx, eax
10005231  test    ecx, ecx
10005233  jle     0x1000536f
10005239  mov     eax, dword ptr [0x101943a4]
1000523e  xor     edx, edx
10005240  imul    eax, ecx
10005243  add     ebp, eax
10005245  or      eax, 0xffffffff
10005248  mov     dword ptr [0x10194708], ebp
1000524e  or      ebp, 0x100
10005254  sar     ebp, 8
10005257  div     ebp
10005259  shr     eax, 6
1000525c  imul    eax, dword ptr [esp + 0x18]
10005261  sub     eax, ebx
10005263  sar     eax, 0xc
10005266  imul    eax, dword ptr [ecx*4 + 0x101944f4]
1000526e  sar     eax, 4
10005271  mov     dword ptr [esp + 0x24], eax
10005275  test    ecx, ecx
10005277  jle     0x1000536f
1000527d  mov     dword ptr [esp + 0x20], ecx
10005281  mov     ecx, ebx
10005283  xor     edx, edx
10005285  mov     dx, word ptr [edi]
10005288  sar     ecx, 0x10
1000528b  cmp     edx, ecx
1000528d  jle     0x10005322
10005293  mov     ebp, dword ptr [0x10194310]
10005299  xor     ecx, ecx
1000529b  mov     cx, word ptr [esi]
1000529e  mov     eax, dword ptr [0x1019431c]
100052a3  mov     edx, ecx
100052a5  add     edi, 2
100052a8  sar     edx, 7
100052ab  and     edx, 0xf8
100052b1  sar     ebp, 0xf
100052b4  imul    edx, eax
100052b7  imul    ebp, dword ptr [0x10194304]
100052be  add     edx, ebp
100052c0  mov     ebp, ecx
100052c2  sar     ebp, 2
100052c5  and     ebp, 0xf8
100052cb  and     ecx, 0x1f
100052ce  imul    ebp, eax
100052d1  mov     eax, dword ptr [0x1019430c]
100052d6  sar     eax, 0xf
100052d9  imul    eax, dword ptr [0x10194304]
100052e0  add     ebp, eax
100052e2  mov     eax, dword ptr [0x10194308]
100052e7  shl     ecx, 3
100052ea  imul    ecx, dword ptr [0x1019431c]
100052f1  sar     eax, 0xf
100052f4  imul    eax, dword ptr [0x10194304]
100052fb  shl     edx, 3
100052fe  and     edx, 0xfc1f
10005304  add     ecx, eax
10005306  sar     ebp, 2
10005309  mov     eax, dword ptr [esp + 0x24]
1000530d  or      edx, ebp
1000530f  and     edx, 0xffe0
10005315  sar     ecx, 7
10005318  or      edx, ecx
1000531a  mov     word ptr [esi], dx
1000531d  add     esi, 2
10005320  jmp     0x10005328
10005322  add     edi, 2
10005325  add     esi, 2
10005328  mov     ecx, dword ptr [esp + 0x28]
1000532c  mov     edx, dword ptr [0x10194310]
10005332  add     edx, ecx
10005334  mov     ecx, dword ptr [0x1019430c]
1000533a  mov     ebp, dword ptr [0x10194308]
10005340  mov     dword ptr [0x10194310], edx
10005346  mov     edx, dword ptr [esp + 0x2c]
1000534a  add     ebx, eax
1000534c  add     ecx, edx
1000534e  mov     dword ptr [0x1019430c], ecx
10005354  mov     ecx, dword ptr [esp + 0x30]
10005358  add     ebp, ecx
1000535a  mov     ecx, dword ptr [esp + 0x20]
1000535e  dec     ecx
1000535f  mov     dword ptr [0x10194308], ebp
10005365  mov     dword ptr [esp + 0x20], ecx
10005369  jne     0x10005281
1000536f  pop     edi
10005370  pop     esi
10005371  pop     ebp
10005372  pop     ebx
10005373  add     esp, 0x2c
10005376  ret     

; ---- Rop06_565  0x10005380, 853 bytes
10005380  sub     esp, 0x2c
10005383  mov     eax, dword ptr [0x10194380]
10005388  mov     ecx, dword ptr [0x10194384]
1000538e  mov     edx, dword ptr [0x101943c0]
10005394  mov     dword ptr [esp + 4], eax
10005398  mov     eax, dword ptr [0x101943b0]
1000539d  push    ebx
1000539e  mov     dword ptr [esp + 0x1c], eax
100053a2  mov     eax, dword ptr [0x101943b8]
100053a7  mov     dword ptr [esp + 0x24], eax
100053ab  mov     eax, dword ptr [0x10194388]
100053b0  push    ebp
100053b1  mov     dword ptr [esp + 0x14], ecx
100053b5  mov     ecx, dword ptr [0x101944b0]
100053bb  mov     dword ptr [esp + 0x10], edx
100053bf  mov     edx, dword ptr [0x101943b4]
100053c5  push    esi
100053c6  mov     esi, dword ptr [0x1019449c]
100053cc  push    edi
100053cd  mov     edi, dword ptr [0x101944e4]
100053d3  mov     dword ptr [esp + 0x10], ecx
100053d7  test    eax, eax
100053d9  mov     dword ptr [esp + 0x2c], edx
100053dd  je      0x100053f7
100053df  mov     eax, dword ptr [0x101943a4]
100053e4  mov     ebx, dword ptr [0x10194708]
100053ea  mov     dword ptr [esp + 0x10], ecx
100053ee  mov     dword ptr [esp + 0x24], eax
100053f2  jmp     0x100055d4
100053f7  mov     ebp, dword ptr [0x10194708]
100053fd  or      eax, 0xffffffff
10005400  mov     ebx, ebp
10005402  xor     edx, edx
10005404  or      bh, 1
10005407  sar     ebx, 8
1000540a  div     ebx
1000540c  mov     ebx, eax
1000540e  mov     eax, dword ptr [esp + 0x14]
10005412  shr     ebx, 6
10005415  imul    ebx, dword ptr [esp + 0x18]
1000541a  cmp     ecx, eax
1000541c  mov     dword ptr [esp + 0x20], ebx
10005420  jle     0x10005590
10005426  mov     eax, dword ptr [0x101943a4]
1000542b  mov     ecx, dword ptr [esp + 0x1c]
1000542f  shl     eax, cl
10005431  mov     dword ptr [esp + 0x34], eax
10005435  jmp     0x1000543b
10005437  mov     eax, dword ptr [esp + 0x34]
1000543b  mov     ecx, dword ptr [esp + 0x14]
1000543f  add     ebp, eax
10005441  mov     eax, dword ptr [esp + 0x10]
10005445  xor     edx, edx
10005447  sub     eax, ecx
10005449  mov     ecx, ebp
1000544b  or      ch, 1
1000544e  mov     dword ptr [esp + 0x10], eax
10005452  sar     ecx, 8
10005455  or      eax, 0xffffffff
10005458  mov     dword ptr [0x10194708], ebp
1000545e  div     ecx
10005460  mov     ecx, dword ptr [esp + 0x1c]
10005464  shr     eax, 6
10005467  imul    eax, dword ptr [esp + 0x18]
1000546c  sub     eax, ebx
1000546e  sar     eax, cl
10005470  mov     ecx, dword ptr [esp + 0x14]
10005474  test    ecx, ecx
10005476  jle     0x10005582
1000547c  mov     dword ptr [esp + 0x24], ecx
10005480  mov     edx, ebx
10005482  xor     ecx, ecx
10005484  mov     cx, word ptr [edi]
10005487  sar     edx, 0x10
1000548a  cmp     ecx, edx
1000548c  jle     0x1000552d
10005492  mov     ebx, dword ptr [0x10194310]
10005498  xor     edx, edx
1000549a  mov     dx, word ptr [esi]
1000549d  add     edi, 2
100054a0  mov     ecx, edx
100054a2  mov     dword ptr [esp + 0x38], edi
100054a6  mov     edi, dword ptr [0x1019431c]
100054ac  mov     ebp, dword ptr [0x1019430c]
100054b2  sar     ecx, 8
100054b5  and     ecx, 0xf8
100054bb  sar     ebx, 0xf
100054be  imul    ecx, edi
100054c1  imul    ebx, dword ptr [0x10194304]
100054c8  add     ecx, ebx
100054ca  mov     ebx, edx
100054cc  sar     ebx, 3
100054cf  and     edx, 0x1f
100054d2  and     ebx, 0xfc
100054d8  shl     edx, 3
100054db  imul    ebx, edi
100054de  sar     ebp, 0xf
100054e1  imul    edx, edi
100054e4  imul    ebp, dword ptr [0x10194304]
100054eb  mov     edi, dword ptr [0x10194308]
100054f1  add     ebx, ebp
100054f3  sar     edi, 0xf
100054f6  imul    edi, dword ptr [0x10194304]
100054fd  shl     ecx, 4
10005500  and     ecx, 0xf81f
10005506  add     edx, edi
10005508  sar     ebx, 1
1000550a  mov     edi, dword ptr [esp + 0x38]
1000550e  or      ecx, ebx
10005510  mov     ebx, dword ptr [esp + 0x20]
10005514  and     ecx, 0xffe0
1000551a  sar     edx, 7
1000551d  or      ecx, edx
1000551f  mov     word ptr [esi], cx
10005522  mov     ebp, dword ptr [0x10194708]
10005528  add     esi, 2
1000552b  jmp     0x10005533
1000552d  add     edi, 2
10005530  add     esi, 2
10005533  mov     edx, dword ptr [esp + 0x28]
10005537  mov     ecx, dword ptr [0x10194310]
1000553d  add     ecx, edx
1000553f  mov     edx, dword ptr [0x1019430c]
10005545  mov     dword ptr [0x10194310], ecx
1000554b  mov     ecx, dword ptr [esp + 0x2c]
1000554f  add     edx, ecx
10005551  mov     ecx, dword ptr [0x10194308]
10005557  mov     dword ptr [0x1019430c], edx
1000555d  mov     edx, dword ptr [esp + 0x30]
10005561  add     ecx, edx
10005563  add     ebx, eax
10005565  mov     dword ptr [0x10194308], ecx
1000556b  mov     ecx, dword ptr [esp + 0x24]
1000556f  dec     ecx
10005570  mov     dword ptr [esp + 0x20], ebx
10005574  mov     dword ptr [esp + 0x24], ecx
10005578  jne     0x10005480
1000557e  mov     ecx, dword ptr [esp + 0x14]
10005582  mov     eax, dword ptr [esp + 0x10]
10005586  cmp     eax, ecx
10005588  jg      0x10005437
1000558e  mov     ecx, eax
10005590  test    ecx, ecx
10005592  jle     0x100056cd
10005598  mov     eax, dword ptr [0x101943a4]
1000559d  xor     edx, edx
1000559f  imul    eax, ecx
100055a2  add     ebp, eax
100055a4  or      eax, 0xffffffff
100055a7  mov     dword ptr [0x10194708], ebp
100055ad  or      ebp, 0x100
100055b3  sar     ebp, 8
100055b6  div     ebp
100055b8  shr     eax, 6
100055bb  imul    eax, dword ptr [esp + 0x18]
100055c0  sub     eax, ebx
100055c2  sar     eax, 0xc
100055c5  imul    eax, dword ptr [ecx*4 + 0x101944f4]
100055cd  sar     eax, 4
100055d0  mov     dword ptr [esp + 0x24], eax
100055d4  test    ecx, ecx
100055d6  jle     0x100056cd
100055dc  mov     dword ptr [esp + 0x20], ecx
100055e0  mov     ecx, ebx
100055e2  xor     edx, edx
100055e4  mov     dx, word ptr [edi]
100055e7  sar     ecx, 0x10
100055ea  cmp     edx, ecx
100055ec  jle     0x10005680
100055f2  mov     ebp, dword ptr [0x10194310]
100055f8  xor     ecx, ecx
100055fa  mov     cx, word ptr [esi]
100055fd  mov     eax, dword ptr [0x1019431c]
10005602  mov     edx, ecx
10005604  add     edi, 2
10005607  sar     edx, 8
1000560a  and     edx, 0xf8
10005610  sar     ebp, 0xf
10005613  imul    edx, eax
10005616  imul    ebp, dword ptr [0x10194304]
1000561d  add     edx, ebp
1000561f  mov     ebp, ecx
10005621  sar     ebp, 3
10005624  and     ebp, 0xfc
1000562a  and     ecx, 0x1f
1000562d  imul    ebp, eax
10005630  mov     eax, dword ptr [0x1019430c]
10005635  sar     eax, 0xf
10005638  imul    eax, dword ptr [0x10194304]
1000563f  add     ebp, eax
10005641  mov     eax, dword ptr [0x10194308]
10005646  shl     ecx, 3
10005649  imul    ecx, dword ptr [0x1019431c]
10005650  sar     eax, 0xf
10005653  imul    eax, dword ptr [0x10194304]
1000565a  shl     edx, 4
1000565d  and     edx, 0xf81f
10005663  add     ecx, eax
10005665  sar     ebp, 1
10005667  mov     eax, dword ptr [esp + 0x24]
1000566b  or      edx, ebp
1000566d  and     edx, 0xffe0
10005673  sar     ecx, 7
10005676  or      edx, ecx
10005678  mov     word ptr [esi], dx
1000567b  add     esi, 2
1000567e  jmp     0x10005686
10005680  add     edi, 2
10005683  add     esi, 2
10005686  mov     ecx, dword ptr [esp + 0x28]
1000568a  mov     edx, dword ptr [0x10194310]
10005690  add     edx, ecx
10005692  mov     ecx, dword ptr [0x1019430c]
10005698  mov     ebp, dword ptr [0x10194308]
1000569e  mov     dword ptr [0x10194310], edx
100056a4  mov     edx, dword ptr [esp + 0x2c]
100056a8  add     ebx, eax
100056aa  add     ecx, edx
100056ac  mov     dword ptr [0x1019430c], ecx
100056b2  mov     ecx, dword ptr [esp + 0x30]
100056b6  add     ebp, ecx
100056b8  mov     ecx, dword ptr [esp + 0x20]
100056bc  dec     ecx
100056bd  mov     dword ptr [0x10194308], ebp
100056c3  mov     dword ptr [esp + 0x20], ecx
100056c7  jne     0x100055e0
100056cd  pop     edi
100056ce  pop     esi
100056cf  pop     ebp
100056d0  pop     ebx
100056d1  add     esp, 0x2c
100056d4  ret     

; ---- Rop07_555  0x100056e0, 869 bytes
100056e0  sub     esp, 0x2c
100056e3  mov     eax, dword ptr [0x10194380]
100056e8  mov     ecx, dword ptr [0x10194384]
100056ee  mov     edx, dword ptr [0x101943c0]
100056f4  mov     dword ptr [esp + 8], eax
100056f8  mov     eax, dword ptr [0x101943b0]
100056fd  push    ebx
100056fe  mov     ebx, dword ptr [0x101944e4]
10005704  mov     dword ptr [esp + 0x20], eax
10005708  mov     eax, dword ptr [0x101943b8]
1000570d  mov     dword ptr [esp + 0x18], ecx
10005711  mov     ecx, dword ptr [0x101944b0]
10005717  mov     dword ptr [esp + 0x28], eax
1000571b  mov     eax, dword ptr [0x10194388]
10005720  mov     dword ptr [esp + 0x14], edx
10005724  mov     edx, dword ptr [0x101943b4]
1000572a  push    ebp
1000572b  push    esi
1000572c  mov     esi, dword ptr [0x1019449c]
10005732  test    eax, eax
10005734  push    edi
10005735  mov     dword ptr [esp + 0x10], ecx
10005739  mov     dword ptr [esp + 0x30], edx
1000573d  je      0x1000575b
1000573f  mov     edi, dword ptr [0x10194708]
10005745  mov     eax, dword ptr [0x101943a4]
1000574a  mov     dword ptr [esp + 0x10], ecx
1000574e  mov     dword ptr [esp + 0x14], edi
10005752  mov     dword ptr [esp + 0x1c], eax
10005756  jmp     0x1000593c
1000575b  mov     ebp, dword ptr [0x10194708]
10005761  or      eax, 0xffffffff
10005764  mov     edi, ebp
10005766  xor     edx, edx
10005768  or      edi, 0x100
1000576e  sar     edi, 8
10005771  div     edi
10005773  mov     edi, eax
10005775  mov     eax, dword ptr [esp + 0x18]
10005779  shr     edi, 6
1000577c  imul    edi, dword ptr [esp + 0x20]
10005781  cmp     ecx, eax
10005783  mov     dword ptr [esp + 0x14], edi
10005787  jle     0x100058f8
1000578d  mov     eax, dword ptr [0x101943a4]
10005792  mov     ecx, dword ptr [esp + 0x24]
10005796  shl     eax, cl
10005798  mov     dword ptr [esp + 0x38], eax
1000579c  jmp     0x100057a2
1000579e  mov     eax, dword ptr [esp + 0x38]
100057a2  mov     ecx, dword ptr [esp + 0x18]
100057a6  add     ebp, eax
100057a8  mov     eax, dword ptr [esp + 0x10]
100057ac  xor     edx, edx
100057ae  sub     eax, ecx
100057b0  mov     ecx, ebp
100057b2  or      ch, 1
100057b5  mov     dword ptr [esp + 0x10], eax
100057b9  sar     ecx, 8
100057bc  or      eax, 0xffffffff
100057bf  mov     dword ptr [0x10194708], ebp
100057c5  div     ecx
100057c7  mov     ecx, dword ptr [esp + 0x24]
100057cb  shr     eax, 6
100057ce  imul    eax, dword ptr [esp + 0x20]
100057d3  sub     eax, edi
100057d5  sar     eax, cl
100057d7  mov     ecx, dword ptr [esp + 0x18]
100057db  test    ecx, ecx
100057dd  mov     dword ptr [esp + 0x1c], eax
100057e1  jle     0x100058ea
100057e7  mov     dword ptr [esp + 0x28], ecx
100057eb  mov     ecx, edi
100057ed  xor     edx, edx
100057ef  mov     dx, word ptr [ebx]
100057f2  sar     ecx, 0x10
100057f5  cmp     edx, ecx
100057f7  jle     0x10005895
100057fd  xor     edx, edx
100057ff  mov     word ptr [ebx], cx
10005802  mov     dx, word ptr [esi]
10005805  mov     ecx, dword ptr [0x10194310]
1000580b  mov     edi, dword ptr [0x1019431c]
10005811  mov     eax, edx
10005813  sar     eax, 7
10005816  and     eax, 0xf8
1000581b  mov     ebp, dword ptr [0x1019430c]
10005821  sar     ecx, 0xf
10005824  imul    eax, edi
10005827  imul    ecx, dword ptr [0x10194304]
1000582e  add     eax, ecx
10005830  mov     ecx, edx
10005832  sar     ecx, 2
10005835  and     ecx, 0xf8
1000583b  and     edx, 0x1f
1000583e  sar     ebp, 0xf
10005841  imul    ecx, edi
10005844  imul    ebp, dword ptr [0x10194304]
1000584b  shl     eax, 3
1000584e  add     ecx, ebp
10005850  and     eax, 0xfc1f
10005855  sar     ecx, 2
10005858  or      eax, ecx
1000585a  mov     ecx, dword ptr [0x10194308]
10005860  shl     edx, 3
10005863  sar     ecx, 0xf
10005866  imul    edx, edi
10005869  imul    ecx, dword ptr [0x10194304]
10005870  mov     edi, dword ptr [esp + 0x14]
10005874  add     edx, ecx
10005876  and     eax, 0xffe0
1000587b  add     ebx, 2
1000587e  sar     edx, 7
10005881  or      eax, edx
10005883  mov     word ptr [esi], ax
10005886  mov     ebp, dword ptr [0x10194708]
1000588c  mov     eax, dword ptr [esp + 0x1c]
10005890  add     esi, 2
10005893  jmp     0x1000589b
10005895  add     ebx, 2
10005898  add     esi, 2
1000589b  mov     edx, dword ptr [esp + 0x2c]
1000589f  mov     ecx, dword ptr [0x10194310]
100058a5  add     ecx, edx
100058a7  mov     edx, dword ptr [0x1019430c]
100058ad  mov     dword ptr [0x10194310], ecx
100058b3  mov     ecx, dword ptr [esp + 0x30]
100058b7  add     edx, ecx
100058b9  mov     ecx, dword ptr [0x10194308]
100058bf  mov     dword ptr [0x1019430c], edx
100058c5  mov     edx, dword ptr [esp + 0x34]
100058c9  add     ecx, edx
100058cb  add     edi, eax
100058cd  mov     dword ptr [0x10194308], ecx
100058d3  mov     ecx, dword ptr [esp + 0x28]
100058d7  dec     ecx
100058d8  mov     dword ptr [esp + 0x14], edi
100058dc  mov     dword ptr [esp + 0x28], ecx
100058e0  jne     0x100057eb
100058e6  mov     ecx, dword ptr [esp + 0x18]
100058ea  mov     eax, dword ptr [esp + 0x10]
100058ee  cmp     eax, ecx
100058f0  jg      0x1000579e
100058f6  mov     ecx, eax
100058f8  test    ecx, ecx
100058fa  jle     0x10005a3d
10005900  mov     eax, dword ptr [0x101943a4]
10005905  xor     edx, edx
10005907  imul    eax, ecx
1000590a  add     ebp, eax
1000590c  or      eax, 0xffffffff
1000590f  mov     dword ptr [0x10194708], ebp
10005915  or      ebp, 0x100
1000591b  sar     ebp, 8
1000591e  div     ebp
10005920  shr     eax, 6
10005923  imul    eax, dword ptr [esp + 0x20]
10005928  sub     eax, edi
1000592a  sar     eax, 0xc
1000592d  imul    eax, dword ptr [ecx*4 + 0x101944f4]
10005935  sar     eax, 4
10005938  mov     dword ptr [esp + 0x1c], eax
1000593c  test    ecx, ecx
1000593e  jle     0x10005a3d
10005944  mov     dword ptr [esp + 0x28], ecx
10005948  mov     ecx, edi
1000594a  xor     edx, edx
1000594c  mov     dx, word ptr [ebx]
1000594f  sar     ecx, 0x10
10005952  cmp     edx, ecx
10005954  jle     0x100059ec
1000595a  mov     word ptr [ebx], cx
1000595d  mov     ebp, dword ptr [0x10194310]
10005963  xor     ecx, ecx
10005965  mov     edx, dword ptr [0x1019431c]
1000596b  mov     cx, word ptr [esi]
1000596e  mov     eax, dword ptr [0x10194304]
10005973  mov     edi, ecx
10005975  add     ebx, 2
10005978  sar     edi, 7
1000597b  and     edi, 0xf8
10005981  sar     ebp, 0xf
10005984  imul    edi, edx
10005987  imul    ebp, eax
1000598a  add     edi, ebp
1000598c  mov     ebp, ecx
1000598e  sar     ebp, 2
10005991  and     ebp, 0xf8
10005997  and     ecx, 0x1f
1000599a  imul    ebp, edx
1000599d  mov     edx, dword ptr [0x1019430c]
100059a3  sar     edx, 0xf
100059a6  imul    edx, eax
100059a9  add     ebp, edx
100059ab  mov     edx, dword ptr [0x10194308]
100059b1  shl     ecx, 3
100059b4  imul    ecx, dword ptr [0x1019431c]
100059bb  sar     edx, 0xf
100059be  imul    edx, eax
100059c1  shl     edi, 3
100059c4  and     edi, 0xfc1f
100059ca  mov     eax, dword ptr [esp + 0x1c]
100059ce  sar     ebp, 2
100059d1  or      edi, ebp
100059d3  add     ecx, edx
100059d5  and     edi, 0xffe0
100059db  sar     ecx, 7
100059de  or      edi, ecx
100059e0  mov     word ptr [esi], di
100059e3  mov     edi, dword ptr [esp + 0x14]
100059e7  add     esi, 2
100059ea  jmp     0x100059f2
100059ec  add     ebx, 2
100059ef  add     esi, 2
100059f2  mov     ecx, dword ptr [esp + 0x2c]
100059f6  mov     edx, dword ptr [0x10194310]
100059fc  add     edx, ecx
100059fe  mov     ecx, dword ptr [0x1019430c]
10005a04  mov     ebp, dword ptr [0x10194308]
10005a0a  mov     dword ptr [0x10194310], edx
10005a10  mov     edx, dword ptr [esp + 0x30]
10005a14  add     edi, eax
10005a16  add     ecx, edx
10005a18  mov     dword ptr [esp + 0x14], edi
10005a1c  mov     dword ptr [0x1019430c], ecx
10005a22  mov     ecx, dword ptr [esp + 0x34]
10005a26  add     ebp, ecx
10005a28  mov     ecx, dword ptr [esp + 0x28]
10005a2c  dec     ecx
10005a2d  mov     dword ptr [0x10194308], ebp
10005a33  mov     dword ptr [esp + 0x28], ecx
10005a37  jne     0x10005948
10005a3d  pop     edi
10005a3e  pop     esi
10005a3f  pop     ebp
10005a40  pop     ebx
10005a41  add     esp, 0x2c
10005a44  ret     

; ---- Rop07_565  0x10005a50, 867 bytes
10005a50  sub     esp, 0x2c
10005a53  mov     eax, dword ptr [0x10194380]
10005a58  mov     ecx, dword ptr [0x10194384]
10005a5e  mov     edx, dword ptr [0x101943c0]
10005a64  mov     dword ptr [esp + 8], eax
10005a68  mov     eax, dword ptr [0x101943b0]
10005a6d  push    ebx
10005a6e  mov     ebx, dword ptr [0x101944e4]
10005a74  mov     dword ptr [esp + 0x20], eax
10005a78  mov     eax, dword ptr [0x101943b8]
10005a7d  mov     dword ptr [esp + 0x18], ecx
10005a81  mov     ecx, dword ptr [0x101944b0]
10005a87  mov     dword ptr [esp + 0x28], eax
10005a8b  mov     eax, dword ptr [0x10194388]
10005a90  mov     dword ptr [esp + 0x14], edx
10005a94  mov     edx, dword ptr [0x101943b4]
10005a9a  push    ebp
10005a9b  push    esi
10005a9c  mov     esi, dword ptr [0x1019449c]
10005aa2  test    eax, eax
10005aa4  push    edi
10005aa5  mov     dword ptr [esp + 0x10], ecx
10005aa9  mov     dword ptr [esp + 0x30], edx
10005aad  je      0x10005acb
10005aaf  mov     edi, dword ptr [0x10194708]
10005ab5  mov     eax, dword ptr [0x101943a4]
10005aba  mov     dword ptr [esp + 0x10], ecx
10005abe  mov     dword ptr [esp + 0x14], edi
10005ac2  mov     dword ptr [esp + 0x1c], eax
10005ac6  jmp     0x10005cab
10005acb  mov     ebp, dword ptr [0x10194708]
10005ad1  or      eax, 0xffffffff
10005ad4  mov     edi, ebp
10005ad6  xor     edx, edx
10005ad8  or      edi, 0x100
10005ade  sar     edi, 8
10005ae1  div     edi
10005ae3  mov     edi, eax
10005ae5  mov     eax, dword ptr [esp + 0x18]
10005ae9  shr     edi, 6
10005aec  imul    edi, dword ptr [esp + 0x20]
10005af1  cmp     ecx, eax
10005af3  mov     dword ptr [esp + 0x14], edi
10005af7  jle     0x10005c67
10005afd  mov     eax, dword ptr [0x101943a4]
10005b02  mov     ecx, dword ptr [esp + 0x24]
10005b06  shl     eax, cl
10005b08  mov     dword ptr [esp + 0x38], eax
10005b0c  jmp     0x10005b12
10005b0e  mov     eax, dword ptr [esp + 0x38]
10005b12  mov     ecx, dword ptr [esp + 0x18]
10005b16  add     ebp, eax
10005b18  mov     eax, dword ptr [esp + 0x10]
10005b1c  xor     edx, edx
10005b1e  sub     eax, ecx
10005b20  mov     ecx, ebp
10005b22  or      ch, 1
10005b25  mov     dword ptr [esp + 0x10], eax
10005b29  sar     ecx, 8
10005b2c  or      eax, 0xffffffff
10005b2f  mov     dword ptr [0x10194708], ebp
10005b35  div     ecx
10005b37  mov     ecx, dword ptr [esp + 0x24]
10005b3b  shr     eax, 6
10005b3e  imul    eax, dword ptr [esp + 0x20]
10005b43  sub     eax, edi
10005b45  sar     eax, cl
10005b47  mov     ecx, dword ptr [esp + 0x18]
10005b4b  test    ecx, ecx
10005b4d  mov     dword ptr [esp + 0x1c], eax
10005b51  jle     0x10005c59
10005b57  mov     dword ptr [esp + 0x28], ecx
10005b5b  mov     ecx, edi
10005b5d  xor     edx, edx
10005b5f  mov     dx, word ptr [ebx]
10005b62  sar     ecx, 0x10
10005b65  cmp     edx, ecx
10005b67  jle     0x10005c04
10005b6d  xor     edx, edx
10005b6f  mov     word ptr [ebx], cx
10005b72  mov     dx, word ptr [esi]
10005b75  mov     ecx, dword ptr [0x10194310]
10005b7b  mov     edi, dword ptr [0x1019431c]
10005b81  mov     eax, edx
10005b83  sar     eax, 8
10005b86  and     eax, 0xf8
10005b8b  mov     ebp, dword ptr [0x1019430c]
10005b91  sar     ecx, 0xf
10005b94  imul    eax, edi
10005b97  imul    ecx, dword ptr [0x10194304]
10005b9e  add     eax, ecx
10005ba0  mov     ecx, edx
10005ba2  sar     ecx, 3
10005ba5  and     ecx, 0xfc
10005bab  and     edx, 0x1f
10005bae  sar     ebp, 0xf
10005bb1  imul    ecx, edi
10005bb4  imul    ebp, dword ptr [0x10194304]
10005bbb  shl     eax, 4
10005bbe  add     ecx, ebp
10005bc0  and     eax, 0xf81f
10005bc5  sar     ecx, 1
10005bc7  or      eax, ecx
10005bc9  mov     ecx, dword ptr [0x10194308]
10005bcf  shl     edx, 3
10005bd2  sar     ecx, 0xf
10005bd5  imul    edx, edi
10005bd8  imul    ecx, dword ptr [0x10194304]
10005bdf  mov     edi, dword ptr [esp + 0x14]
10005be3  add     edx, ecx
10005be5  and     eax, 0xffe0
10005bea  add     ebx, 2
10005bed  sar     edx, 7
10005bf0  or      eax, edx
10005bf2  mov     word ptr [esi], ax
10005bf5  mov     ebp, dword ptr [0x10194708]
10005bfb  mov     eax, dword ptr [esp + 0x1c]
10005bff  add     esi, 2
10005c02  jmp     0x10005c0a
10005c04  add     ebx, 2
10005c07  add     esi, 2
10005c0a  mov     edx, dword ptr [esp + 0x2c]
10005c0e  mov     ecx, dword ptr [0x10194310]
10005c14  add     ecx, edx
10005c16  mov     edx, dword ptr [0x1019430c]
10005c1c  mov     dword ptr [0x10194310], ecx
10005c22  mov     ecx, dword ptr [esp + 0x30]
10005c26  add     edx, ecx
10005c28  mov     ecx, dword ptr [0x10194308]
10005c2e  mov     dword ptr [0x1019430c], edx
10005c34  mov     edx, dword ptr [esp + 0x34]
10005c38  add     ecx, edx
10005c3a  add     edi, eax
10005c3c  mov     dword ptr [0x10194308], ecx
10005c42  mov     ecx, dword ptr [esp + 0x28]
10005c46  dec     ecx
10005c47  mov     dword ptr [esp + 0x14], edi
10005c4b  mov     dword ptr [esp + 0x28], ecx
10005c4f  jne     0x10005b5b
10005c55  mov     ecx, dword ptr [esp + 0x18]
10005c59  mov     eax, dword ptr [esp + 0x10]
10005c5d  cmp     eax, ecx
10005c5f  jg      0x10005b0e
10005c65  mov     ecx, eax
10005c67  test    ecx, ecx
10005c69  jle     0x10005dab
10005c6f  mov     eax, dword ptr [0x101943a4]
10005c74  xor     edx, edx
10005c76  imul    eax, ecx
10005c79  add     ebp, eax
10005c7b  or      eax, 0xffffffff
10005c7e  mov     dword ptr [0x10194708], ebp
10005c84  or      ebp, 0x100
10005c8a  sar     ebp, 8
10005c8d  div     ebp
10005c8f  shr     eax, 6
10005c92  imul    eax, dword ptr [esp + 0x20]
10005c97  sub     eax, edi
10005c99  sar     eax, 0xc
10005c9c  imul    eax, dword ptr [ecx*4 + 0x101944f4]
10005ca4  sar     eax, 4
10005ca7  mov     dword ptr [esp + 0x1c], eax
10005cab  test    ecx, ecx
10005cad  jle     0x10005dab
10005cb3  mov     dword ptr [esp + 0x28], ecx
10005cb7  mov     ecx, edi
10005cb9  xor     edx, edx
10005cbb  mov     dx, word ptr [ebx]
10005cbe  sar     ecx, 0x10
10005cc1  cmp     edx, ecx
10005cc3  jle     0x10005d5a
10005cc9  mov     word ptr [ebx], cx
10005ccc  mov     ebp, dword ptr [0x10194310]
10005cd2  xor     ecx, ecx
10005cd4  mov     edx, dword ptr [0x1019431c]
10005cda  mov     cx, word ptr [esi]
10005cdd  mov     eax, dword ptr [0x10194304]
10005ce2  mov     edi, ecx
10005ce4  add     ebx, 2
10005ce7  sar     edi, 8
10005cea  and     edi, 0xf8
10005cf0  sar     ebp, 0xf
10005cf3  imul    edi, edx
10005cf6  imul    ebp, eax
10005cf9  add     edi, ebp
10005cfb  mov     ebp, ecx
10005cfd  sar     ebp, 3
10005d00  and     ebp, 0xfc
10005d06  and     ecx, 0x1f
10005d09  imul    ebp, edx
10005d0c  mov     edx, dword ptr [0x1019430c]
10005d12  sar     edx, 0xf
10005d15  imul    edx, eax
10005d18  add     ebp, edx
10005d1a  mov     edx, dword ptr [0x10194308]
10005d20  shl     ecx, 3
10005d23  imul    ecx, dword ptr [0x1019431c]
10005d2a  sar     edx, 0xf
10005d2d  imul    edx, eax
10005d30  shl     edi, 4
10005d33  and     edi, 0xf81f
10005d39  mov     eax, dword ptr [esp + 0x1c]
10005d3d  sar     ebp, 1
10005d3f  or      edi, ebp
10005d41  add     ecx, edx
10005d43  and     edi, 0xffe0
10005d49  sar     ecx, 7
10005d4c  or      edi, ecx
10005d4e  mov     word ptr [esi], di
10005d51  mov     edi, dword ptr [esp + 0x14]
10005d55  add     esi, 2
10005d58  jmp     0x10005d60
10005d5a  add     ebx, 2
10005d5d  add     esi, 2
10005d60  mov     ecx, dword ptr [esp + 0x2c]
10005d64  mov     edx, dword ptr [0x10194310]
10005d6a  add     edx, ecx
10005d6c  mov     ecx, dword ptr [0x1019430c]
10005d72  mov     ebp, dword ptr [0x10194308]
10005d78  mov     dword ptr [0x10194310], edx
10005d7e  mov     edx, dword ptr [esp + 0x30]
10005d82  add     edi, eax
10005d84  add     ecx, edx
10005d86  mov     dword ptr [esp + 0x14], edi
10005d8a  mov     dword ptr [0x1019430c], ecx
10005d90  mov     ecx, dword ptr [esp + 0x34]
10005d94  add     ebp, ecx
10005d96  mov     ecx, dword ptr [esp + 0x28]
10005d9a  dec     ecx
10005d9b  mov     dword ptr [0x10194308], ebp
10005da1  mov     dword ptr [esp + 0x28], ecx
10005da5  jne     0x10005cb7
10005dab  pop     edi
10005dac  pop     esi
10005dad  pop     ebp
10005dae  pop     ebx
10005daf  add     esp, 0x2c
10005db2  ret     

; ---- Rop08_555  0x10005dc0, 1027 bytes
10005dc0  sub     esp, 0x44
10005dc3  mov     ecx, dword ptr [0x10194384]
10005dc9  mov     edx, dword ptr [0x101944b4]
10005dcf  mov     dword ptr [esp + 4], ecx
10005dd3  mov     ecx, dword ptr [0x101944b8]
10005dd9  mov     eax, dword ptr [0x10194380]
10005dde  mov     dword ptr [esp + 0x18], ecx
10005de2  mov     ecx, dword ptr [0x101944a4]
10005de8  mov     dword ptr [esp + 0x20], edx
10005dec  mov     edx, dword ptr [0x101944a0]
10005df2  mov     dword ptr [esp + 0x28], ecx
10005df6  mov     ecx, dword ptr [0x101943b0]
10005dfc  mov     dword ptr [esp + 0x24], edx
10005e00  mov     edx, dword ptr [0x101944ac]
10005e06  mov     dword ptr [esp + 0x2c], ecx
10005e0a  mov     ecx, dword ptr [0x101943b8]
10005e10  push    ebx
10005e11  mov     dword ptr [esp + 0x38], ecx
10005e15  mov     ecx, dword ptr [0x10194388]
10005e1b  mov     dword ptr [esp + 0xc], eax
10005e1f  mov     eax, dword ptr [0x101944b0]
10005e24  mov     dword ptr [esp + 0x20], edx
10005e28  mov     edx, dword ptr [0x101943b4]
10005e2e  push    ebp
10005e2f  mov     ebp, dword ptr [0x1019449c]
10005e35  push    esi
10005e36  push    edi
10005e37  test    ecx, ecx
10005e39  mov     dword ptr [esp + 0x10], eax
10005e3d  mov     dword ptr [esp + 0x40], edx
10005e41  je      0x10005e68
10005e43  mov     edx, dword ptr [0x101943ac]
10005e49  mov     esi, dword ptr [0x10194710]
10005e4f  mov     edi, dword ptr [0x10194714]
10005e55  mov     ebx, dword ptr [0x101943a8]
10005e5b  mov     dword ptr [esp + 0x10], eax
10005e5f  mov     dword ptr [esp + 0x1c], edx
10005e63  jmp     0x100060e9
10005e68  mov     ecx, dword ptr [0x10194708]
10005e6e  or      eax, 0xffffffff
10005e71  mov     esi, ecx
10005e73  xor     edx, edx
10005e75  or      esi, 0x100
10005e7b  mov     ebx, dword ptr [0x10194710]
10005e81  sar     esi, 8
10005e84  div     esi
10005e86  mov     edi, dword ptr [0x10194714]
10005e8c  mov     esi, ebx
10005e8e  sar     esi, 0x10
10005e91  sar     edi, 0x10
10005e94  mov     edx, dword ptr [esp + 0x10]
10005e98  shr     eax, 2
10005e9b  imul    esi, eax
10005e9e  imul    edi, eax
10005ea1  mov     eax, dword ptr [esp + 0x18]
10005ea5  mov     dword ptr [0x10194704], esi
10005eab  cmp     edx, eax
10005ead  mov     dword ptr [0x1019470c], edi
10005eb3  jle     0x10006053
10005eb9  mov     ecx, dword ptr [esp + 0x14]
10005ebd  mov     eax, dword ptr [0x101943a8]
10005ec2  mov     edx, dword ptr [0x101943a4]
10005ec8  shl     eax, cl
10005eca  shl     edx, cl
10005ecc  mov     dword ptr [esp + 0x4c], eax
10005ed0  mov     eax, dword ptr [0x101943ac]
10005ed5  shl     eax, cl
10005ed7  mov     dword ptr [esp + 0x48], edx
10005edb  mov     dword ptr [esp + 0x50], eax
10005edf  jmp     0x10005eeb
10005ee1  mov     edx, dword ptr [esp + 0x48]
10005ee5  mov     ebx, dword ptr [0x10194710]
10005eeb  mov     eax, dword ptr [0x10194708]
10005ef0  add     eax, edx
10005ef2  xor     edx, edx
10005ef4  mov     ecx, eax
10005ef6  mov     dword ptr [0x10194708], eax
10005efb  or      ch, 1
10005efe  or      eax, 0xffffffff
10005f01  sar     ecx, 8
10005f04  div     ecx
10005f06  mov     edx, dword ptr [esp + 0x18]
10005f0a  mov     ecx, dword ptr [esp + 0x10]
10005f0e  sub     ecx, edx
10005f10  mov     dword ptr [esp + 0x10], ecx
10005f14  mov     ecx, dword ptr [esp + 0x4c]
10005f18  add     ebx, ecx
10005f1a  mov     ecx, dword ptr [esp + 0x14]
10005f1e  mov     edx, ebx
10005f20  mov     dword ptr [0x10194710], ebx
10005f26  sar     edx, 0x10
10005f29  mov     ebx, dword ptr [0x10194714]
10005f2f  shr     eax, 2
10005f32  imul    edx, eax
10005f35  mov     dword ptr [0x10194704], edx
10005f3b  sub     edx, esi
10005f3d  sar     edx, cl
10005f3f  mov     ecx, dword ptr [esp + 0x50]
10005f43  add     ebx, ecx
10005f45  mov     ecx, dword ptr [esp + 0x14]
10005f49  mov     dword ptr [0x10194714], ebx
10005f4f  sar     ebx, 0x10
10005f52  imul    ebx, eax
10005f55  mov     eax, dword ptr [esp + 0x18]
10005f59  mov     dword ptr [0x1019470c], ebx
10005f5f  sub     ebx, edi
10005f61  sar     ebx, cl
10005f63  test    eax, eax
10005f65  mov     dword ptr [esp + 0x1c], ebx
10005f69  jle     0x10006039
10005f6f  mov     dword ptr [esp + 0x24], eax
10005f73  mov     ecx, dword ptr [esp + 0x28]
10005f77  mov     eax, edi
10005f79  sar     eax, 0x10
10005f7c  mov     ebx, dword ptr [esp + 0x30]
10005f80  and     eax, ecx
10005f82  mov     ecx, dword ptr [esp + 0x2c]
10005f86  add     ebp, 2
10005f89  shl     eax, cl
10005f8b  mov     ecx, esi
10005f8d  add     esi, edx
10005f8f  sar     ecx, 0x10
10005f92  and     ecx, ebx
10005f94  mov     ebx, dword ptr [esp + 0x34]
10005f98  add     ebx, eax
10005f9a  xor     eax, eax
10005f9c  mov     al, byte ptr [ecx + ebx]
10005f9f  mov     ecx, dword ptr [esp + 0x38]
10005fa3  xor     ebx, ebx
10005fa5  mov     eax, dword ptr [ecx + eax*4]
10005fa8  xor     ecx, ecx
10005faa  mov     dword ptr [esp + 0x20], eax
10005fae  mov     cl, ah
10005fb0  imul    ecx, dword ptr [0x1019430c]
10005fb7  mov     bl, byte ptr [esp + 0x22]
10005fbb  and     eax, 0xff
10005fc0  imul    ebx, dword ptr [0x10194308]
10005fc7  imul    eax, dword ptr [0x10194310]
10005fce  shr     ecx, 0x15
10005fd1  and     ecx, 0x3e0
10005fd7  shr     ebx, 0x1a
10005fda  shr     eax, 0x10
10005fdd  or      ecx, ebx
10005fdf  mov     ebx, dword ptr [esp + 0x1c]
10005fe3  and     eax, 0x7c00
10005fe8  add     edi, ebx
10005fea  or      ecx, eax
10005fec  mov     eax, dword ptr [esp + 0x3c]
10005ff0  mov     word ptr [ebp - 2], cx
10005ff4  mov     ecx, dword ptr [0x10194310]
10005ffa  mov     ebx, dword ptr [0x1019430c]
10006000  add     ecx, eax
10006002  mov     eax, dword ptr [esp + 0x44]
10006006  mov     dword ptr [0x10194310], ecx
1000600c  mov     ecx, dword ptr [esp + 0x40]
10006010  add     ebx, ecx
10006012  mov     ecx, dword ptr [0x10194308]
10006018  add     ecx, eax
1000601a  mov     eax, dword ptr [esp + 0x24]
1000601e  dec     eax
1000601f  mov     dword ptr [0x1019430c], ebx
10006025  mov     dword ptr [0x10194308], ecx
1000602b  mov     dword ptr [esp + 0x24], eax
1000602f  jne     0x10005f73
10006035  mov     eax, dword ptr [esp + 0x18]
10006039  cmp     dword ptr [esp + 0x10], eax
1000603d  jg      0x10005ee1
10006043  mov     ebx, dword ptr [0x10194710]
10006049  mov     ecx, dword ptr [0x10194708]
1000604f  mov     edx, dword ptr [esp + 0x10]
10006053  test    edx, edx
10006055  jle     0x100061bb
1000605b  mov     eax, dword ptr [edx*4 + 0x101944f4]
10006062  mov     dword ptr [esp + 0x24], eax
10006066  mov     eax, dword ptr [0x101943a4]
1000606b  imul    eax, edx
1000606e  add     ecx, eax
10006070  or      eax, 0xffffffff
10006073  mov     dword ptr [0x10194708], ecx
10006079  or      ch, 1
1000607c  sar     ecx, 8
1000607f  xor     edx, edx
10006081  div     ecx
10006083  mov     edx, dword ptr [0x101943a8]
10006089  mov     ecx, dword ptr [esp + 0x10]
1000608d  imul    edx, ecx
10006090  add     ebx, edx
10006092  mov     edx, dword ptr [0x101943ac]
10006098  imul    edx, ecx
1000609b  mov     ecx, dword ptr [0x10194714]
100060a1  mov     dword ptr [0x10194710], ebx
100060a7  add     ecx, edx
100060a9  mov     dword ptr [0x10194714], ecx
100060af  shr     eax, 2
100060b2  sar     ecx, 0x10
100060b5  sar     ebx, 0x10
100060b8  imul    ecx, eax
100060bb  imul    ebx, eax
100060be  mov     eax, ecx
100060c0  mov     dword ptr [0x10194704], ebx
100060c6  sub     ebx, esi
100060c8  mov     dword ptr [0x1019470c], eax
100060cd  sub     eax, edi
100060cf  sar     ebx, 0xc
100060d2  imul    ebx, dword ptr [esp + 0x24]
100060d7  sar     eax, 0xc
100060da  imul    eax, dword ptr [esp + 0x24]
100060df  sar     ebx, 4
100060e2  sar     eax, 4
100060e5  mov     dword ptr [esp + 0x1c], eax
100060e9  mov     eax, dword ptr [esp + 0x10]
100060ed  test    eax, eax
100060ef  jle     0x100061bb
100060f5  mov     dword ptr [esp + 0x24], eax
100060f9  mov     ecx, dword ptr [esp + 0x28]
100060fd  mov     edx, edi
100060ff  sar     edx, 0x10
10006102  and     edx, ecx
10006104  mov     ecx, dword ptr [esp + 0x2c]
10006108  mov     eax, esi
1000610a  add     ebp, 2
1000610d  shl     edx, cl
1000610f  mov     ecx, dword ptr [esp + 0x30]
10006113  add     esi, ebx
10006115  sar     eax, 0x10
10006118  and     eax, ecx
1000611a  mov     ecx, dword ptr [esp + 0x34]
1000611e  add     ecx, edx
10006120  xor     edx, edx
10006122  mov     dl, byte ptr [eax + ecx]
10006125  mov     eax, dword ptr [esp + 0x38]
10006129  xor     ecx, ecx
1000612b  mov     eax, dword ptr [eax + edx*4]
1000612e  xor     edx, edx
10006130  mov     dword ptr [esp + 0x20], eax
10006134  mov     cl, ah
10006136  imul    ecx, dword ptr [0x1019430c]
1000613d  mov     dl, byte ptr [esp + 0x22]
10006141  and     eax, 0xff
10006146  imul    edx, dword ptr [0x10194308]
1000614d  imul    eax, dword ptr [0x10194310]
10006154  shr     ecx, 0x15
10006157  and     ecx, 0x3e0
1000615d  shr     edx, 0x1a
10006160  shr     eax, 0x10
10006163  or      ecx, edx
10006165  mov     edx, dword ptr [esp + 0x1c]
10006169  and     eax, 0x7c00
1000616e  add     edi, edx
10006170  or      ecx, eax
10006172  mov     eax, dword ptr [esp + 0x3c]
10006176  mov     word ptr [ebp - 2], cx
1000617a  mov     ecx, dword ptr [0x10194310]
10006180  mov     edx, dword ptr [0x1019430c]
10006186  add     ecx, eax
10006188  mov     eax, dword ptr [esp + 0x24]
1000618c  mov     dword ptr [0x10194310], ecx
10006192  mov     ecx, dword ptr [esp + 0x40]
10006196  add     edx, ecx
10006198  mov     ecx, dword ptr [0x10194308]
1000619e  mov     dword ptr [0x1019430c], edx
100061a4  mov     edx, dword ptr [esp + 0x44]
100061a8  add     ecx, edx
100061aa  dec     eax
100061ab  mov     dword ptr [0x10194308], ecx
100061b1  mov     dword ptr [esp + 0x24], eax
100061b5  jne     0x100060f9
100061bb  pop     edi
100061bc  pop     esi
100061bd  pop     ebp
100061be  pop     ebx
100061bf  add     esp, 0x44
100061c2  ret     

; ---- Rop08_565  0x100061d0, 1027 bytes
100061d0  sub     esp, 0x44
100061d3  mov     ecx, dword ptr [0x10194384]
100061d9  mov     edx, dword ptr [0x101944b4]
100061df  mov     dword ptr [esp + 4], ecx
100061e3  mov     ecx, dword ptr [0x101944b8]
100061e9  mov     eax, dword ptr [0x10194380]
100061ee  mov     dword ptr [esp + 0x18], ecx
100061f2  mov     ecx, dword ptr [0x101944a4]
100061f8  mov     dword ptr [esp + 0x20], edx
100061fc  mov     edx, dword ptr [0x101944a0]
10006202  mov     dword ptr [esp + 0x28], ecx
10006206  mov     ecx, dword ptr [0x101943b0]
1000620c  mov     dword ptr [esp + 0x24], edx
10006210  mov     edx, dword ptr [0x101944ac]
10006216  mov     dword ptr [esp + 0x2c], ecx
1000621a  mov     ecx, dword ptr [0x101943b8]
10006220  push    ebx
10006221  mov     dword ptr [esp + 0x38], ecx
10006225  mov     ecx, dword ptr [0x10194388]
1000622b  mov     dword ptr [esp + 0xc], eax
1000622f  mov     eax, dword ptr [0x101944b0]
10006234  mov     dword ptr [esp + 0x20], edx
10006238  mov     edx, dword ptr [0x101943b4]
1000623e  push    ebp
1000623f  mov     ebp, dword ptr [0x1019449c]
10006245  push    esi
10006246  push    edi
10006247  test    ecx, ecx
10006249  mov     dword ptr [esp + 0x10], eax
1000624d  mov     dword ptr [esp + 0x40], edx
10006251  je      0x10006278
10006253  mov     edx, dword ptr [0x101943ac]
10006259  mov     esi, dword ptr [0x10194710]
1000625f  mov     edi, dword ptr [0x10194714]
10006265  mov     ebx, dword ptr [0x101943a8]
1000626b  mov     dword ptr [esp + 0x10], eax
1000626f  mov     dword ptr [esp + 0x1c], edx
10006273  jmp     0x100064f9
10006278  mov     ecx, dword ptr [0x10194708]
1000627e  or      eax, 0xffffffff
10006281  mov     esi, ecx
10006283  xor     edx, edx
10006285  or      esi, 0x100
1000628b  mov     ebx, dword ptr [0x10194710]
10006291  sar     esi, 8
10006294  div     esi
10006296  mov     edi, dword ptr [0x10194714]
1000629c  mov     esi, ebx
1000629e  sar     esi, 0x10
100062a1  sar     edi, 0x10
100062a4  mov     edx, dword ptr [esp + 0x10]
100062a8  shr     eax, 2
100062ab  imul    esi, eax
100062ae  imul    edi, eax
100062b1  mov     eax, dword ptr [esp + 0x18]
100062b5  mov     dword ptr [0x10194704], esi
100062bb  cmp     edx, eax
100062bd  mov     dword ptr [0x1019470c], edi
100062c3  jle     0x10006463
100062c9  mov     ecx, dword ptr [esp + 0x14]
100062cd  mov     eax, dword ptr [0x101943a8]
100062d2  mov     edx, dword ptr [0x101943a4]
100062d8  shl     eax, cl
100062da  shl     edx, cl
100062dc  mov     dword ptr [esp + 0x4c], eax
100062e0  mov     eax, dword ptr [0x101943ac]
100062e5  shl     eax, cl
100062e7  mov     dword ptr [esp + 0x48], edx
100062eb  mov     dword ptr [esp + 0x50], eax
100062ef  jmp     0x100062fb
100062f1  mov     edx, dword ptr [esp + 0x48]
100062f5  mov     ebx, dword ptr [0x10194710]
100062fb  mov     eax, dword ptr [0x10194708]
10006300  add     eax, edx
10006302  xor     edx, edx
10006304  mov     ecx, eax
10006306  mov     dword ptr [0x10194708], eax
1000630b  or      ch, 1
1000630e  or      eax, 0xffffffff
10006311  sar     ecx, 8
10006314  div     ecx
10006316  mov     edx, dword ptr [esp + 0x18]
1000631a  mov     ecx, dword ptr [esp + 0x10]
1000631e  sub     ecx, edx
10006320  mov     dword ptr [esp + 0x10], ecx
10006324  mov     ecx, dword ptr [esp + 0x4c]
10006328  add     ebx, ecx
1000632a  mov     ecx, dword ptr [esp + 0x14]
1000632e  mov     edx, ebx
10006330  mov     dword ptr [0x10194710], ebx
10006336  sar     edx, 0x10
10006339  mov     ebx, dword ptr [0x10194714]
1000633f  shr     eax, 2
10006342  imul    edx, eax
10006345  mov     dword ptr [0x10194704], edx
1000634b  sub     edx, esi
1000634d  sar     edx, cl
1000634f  mov     ecx, dword ptr [esp + 0x50]
10006353  add     ebx, ecx
10006355  mov     ecx, dword ptr [esp + 0x14]
10006359  mov     dword ptr [0x10194714], ebx
1000635f  sar     ebx, 0x10
10006362  imul    ebx, eax
10006365  mov     eax, dword ptr [esp + 0x18]
10006369  mov     dword ptr [0x1019470c], ebx
1000636f  sub     ebx, edi
10006371  sar     ebx, cl
10006373  test    eax, eax
10006375  mov     dword ptr [esp + 0x1c], ebx
10006379  jle     0x10006449
1000637f  mov     dword ptr [esp + 0x24], eax
10006383  mov     ecx, dword ptr [esp + 0x28]
10006387  mov     eax, edi
10006389  sar     eax, 0x10
1000638c  mov     ebx, dword ptr [esp + 0x30]
10006390  and     eax, ecx
10006392  mov     ecx, dword ptr [esp + 0x2c]
10006396  add     ebp, 2
10006399  shl     eax, cl
1000639b  mov     ecx, esi
1000639d  add     esi, edx
1000639f  sar     ecx, 0x10
100063a2  and     ecx, ebx
100063a4  mov     ebx, dword ptr [esp + 0x34]
100063a8  add     ebx, eax
100063aa  xor     eax, eax
100063ac  mov     al, byte ptr [ecx + ebx]
100063af  mov     ecx, dword ptr [esp + 0x38]
100063b3  xor     ebx, ebx
100063b5  mov     eax, dword ptr [ecx + eax*4]
100063b8  xor     ecx, ecx
100063ba  mov     dword ptr [esp + 0x20], eax
100063be  mov     cl, ah
100063c0  imul    ecx, dword ptr [0x1019430c]
100063c7  mov     bl, byte ptr [esp + 0x22]
100063cb  and     eax, 0xff
100063d0  imul    ebx, dword ptr [0x10194308]
100063d7  imul    eax, dword ptr [0x10194310]
100063de  shr     ecx, 0x14
100063e1  and     ecx, 0x7e0
100063e7  shr     ebx, 0x1a
100063ea  shr     eax, 0xf
100063ed  or      ecx, ebx
100063ef  mov     ebx, dword ptr [esp + 0x1c]
100063f3  and     eax, 0xf800
100063f8  add     edi, ebx
100063fa  or      ecx, eax
100063fc  mov     eax, dword ptr [esp + 0x3c]
10006400  mov     word ptr [ebp - 2], cx
10006404  mov     ecx, dword ptr [0x10194310]
1000640a  mov     ebx, dword ptr [0x1019430c]
10006410  add     ecx, eax
10006412  mov     eax, dword ptr [esp + 0x44]
10006416  mov     dword ptr [0x10194310], ecx
1000641c  mov     ecx, dword ptr [esp + 0x40]
10006420  add     ebx, ecx
10006422  mov     ecx, dword ptr [0x10194308]
10006428  add     ecx, eax
1000642a  mov     eax, dword ptr [esp + 0x24]
1000642e  dec     eax
1000642f  mov     dword ptr [0x1019430c], ebx
10006435  mov     dword ptr [0x10194308], ecx
1000643b  mov     dword ptr [esp + 0x24], eax
1000643f  jne     0x10006383
10006445  mov     eax, dword ptr [esp + 0x18]
10006449  cmp     dword ptr [esp + 0x10], eax
1000644d  jg      0x100062f1
10006453  mov     ebx, dword ptr [0x10194710]
10006459  mov     ecx, dword ptr [0x10194708]
1000645f  mov     edx, dword ptr [esp + 0x10]
10006463  test    edx, edx
10006465  jle     0x100065cb
1000646b  mov     eax, dword ptr [edx*4 + 0x101944f4]
10006472  mov     dword ptr [esp + 0x24], eax
10006476  mov     eax, dword ptr [0x101943a4]
1000647b  imul    eax, edx
1000647e  add     ecx, eax
10006480  or      eax, 0xffffffff
10006483  mov     dword ptr [0x10194708], ecx
10006489  or      ch, 1
1000648c  sar     ecx, 8
1000648f  xor     edx, edx
10006491  div     ecx
10006493  mov     edx, dword ptr [0x101943a8]
10006499  mov     ecx, dword ptr [esp + 0x10]
1000649d  imul    edx, ecx
100064a0  add     ebx, edx
100064a2  mov     edx, dword ptr [0x101943ac]
100064a8  imul    edx, ecx
100064ab  mov     ecx, dword ptr [0x10194714]
100064b1  mov     dword ptr [0x10194710], ebx
100064b7  add     ecx, edx
100064b9  mov     dword ptr [0x10194714], ecx
100064bf  shr     eax, 2
100064c2  sar     ecx, 0x10
100064c5  sar     ebx, 0x10
100064c8  imul    ecx, eax
100064cb  imul    ebx, eax
100064ce  mov     eax, ecx
100064d0  mov     dword ptr [0x10194704], ebx
100064d6  sub     ebx, esi
100064d8  mov     dword ptr [0x1019470c], eax
100064dd  sub     eax, edi
100064df  sar     ebx, 0xc
100064e2  imul    ebx, dword ptr [esp + 0x24]
100064e7  sar     eax, 0xc
100064ea  imul    eax, dword ptr [esp + 0x24]
100064ef  sar     ebx, 4
100064f2  sar     eax, 4
100064f5  mov     dword ptr [esp + 0x1c], eax
100064f9  mov     eax, dword ptr [esp + 0x10]
100064fd  test    eax, eax
100064ff  jle     0x100065cb
10006505  mov     dword ptr [esp + 0x24], eax
10006509  mov     ecx, dword ptr [esp + 0x28]
1000650d  mov     edx, edi
1000650f  sar     edx, 0x10
10006512  and     edx, ecx
10006514  mov     ecx, dword ptr [esp + 0x2c]
10006518  mov     eax, esi
1000651a  add     ebp, 2
1000651d  shl     edx, cl
1000651f  mov     ecx, dword ptr [esp + 0x30]
10006523  add     esi, ebx
10006525  sar     eax, 0x10
10006528  and     eax, ecx
1000652a  mov     ecx, dword ptr [esp + 0x34]
1000652e  add     ecx, edx
10006530  xor     edx, edx
10006532  mov     dl, byte ptr [eax + ecx]
10006535  mov     eax, dword ptr [esp + 0x38]
10006539  xor     ecx, ecx
1000653b  mov     eax, dword ptr [eax + edx*4]
1000653e  xor     edx, edx
10006540  mov     dword ptr [esp + 0x20], eax
10006544  mov     cl, ah
10006546  imul    ecx, dword ptr [0x1019430c]
1000654d  mov     dl, byte ptr [esp + 0x22]
10006551  and     eax, 0xff
10006556  imul    edx, dword ptr [0x10194308]
1000655d  imul    eax, dword ptr [0x10194310]
10006564  shr     ecx, 0x14
10006567  and     ecx, 0x7e0
1000656d  shr     edx, 0x1a
10006570  shr     eax, 0xf
10006573  or      ecx, edx
10006575  mov     edx, dword ptr [esp + 0x1c]
10006579  and     eax, 0xf800
1000657e  add     edi, edx
10006580  or      ecx, eax
10006582  mov     eax, dword ptr [esp + 0x3c]
10006586  mov     word ptr [ebp - 2], cx
1000658a  mov     ecx, dword ptr [0x10194310]
10006590  mov     edx, dword ptr [0x1019430c]
10006596  add     ecx, eax
10006598  mov     eax, dword ptr [esp + 0x24]
1000659c  mov     dword ptr [0x10194310], ecx
100065a2  mov     ecx, dword ptr [esp + 0x40]
100065a6  add     edx, ecx
100065a8  mov     ecx, dword ptr [0x10194308]
100065ae  mov     dword ptr [0x1019430c], edx
100065b4  mov     edx, dword ptr [esp + 0x44]
100065b8  add     ecx, edx
100065ba  dec     eax
100065bb  mov     dword ptr [0x10194308], ecx
100065c1  mov     dword ptr [esp + 0x24], eax
100065c5  jne     0x10006509
100065cb  pop     edi
100065cc  pop     esi
100065cd  pop     ebp
100065ce  pop     ebx
100065cf  add     esp, 0x44
100065d2  ret     

; ---- Rop09_555  0x100065e0, 1172 bytes
100065e0  sub     esp, 0x54
100065e3  mov     ecx, dword ptr [0x10194384]
100065e9  mov     edx, dword ptr [0x1019449c]
100065ef  mov     dword ptr [esp + 4], ecx
100065f3  mov     ecx, dword ptr [0x101944b4]
100065f9  mov     eax, dword ptr [0x10194380]
100065fe  mov     dword ptr [esp + 0x30], ecx
10006602  mov     ecx, dword ptr [0x101944a0]
10006608  mov     dword ptr [esp + 0xc], edx
1000660c  mov     edx, dword ptr [0x101944b8]
10006612  mov     dword ptr [esp + 0x34], ecx
10006616  mov     ecx, dword ptr [0x101944ac]
1000661c  mov     dword ptr [esp + 0x28], edx
10006620  mov     edx, dword ptr [0x101944a4]
10006626  mov     dword ptr [esp + 0x2c], ecx
1000662a  mov     ecx, dword ptr [0x101943b4]
10006630  mov     dword ptr [esp + 0x38], edx
10006634  mov     edx, dword ptr [0x101943b0]
1000663a  push    ebx
1000663b  mov     ebx, dword ptr [0x101944e4]
10006641  mov     dword ptr [esp + 0x44], ecx
10006645  mov     ecx, dword ptr [0x10194388]
1000664b  push    ebp
1000664c  mov     ebp, dword ptr [0x101943c0]
10006652  mov     dword ptr [esp + 0x10], eax
10006656  mov     eax, dword ptr [0x101944b0]
1000665b  mov     dword ptr [esp + 0x44], edx
1000665f  mov     edx, dword ptr [0x101943b8]
10006665  push    esi
10006666  test    ecx, ecx
10006668  push    edi
10006669  mov     dword ptr [esp + 0x10], eax
1000666d  mov     dword ptr [esp + 0x34], ebp
10006671  mov     dword ptr [esp + 0x54], edx
10006675  je      0x100066ac
10006677  mov     ecx, dword ptr [0x101943a8]
1000667d  mov     edx, dword ptr [0x101943ac]
10006683  mov     esi, dword ptr [0x10194710]
10006689  mov     edi, dword ptr [0x10194714]
1000668f  mov     ebp, dword ptr [0x10194708]
10006695  mov     dword ptr [esp + 0x20], ecx
10006699  mov     ecx, dword ptr [0x101943a4]
1000669f  mov     dword ptr [esp + 0x24], edx
100066a3  mov     dword ptr [esp + 0x28], ecx
100066a7  jmp     0x10006983
100066ac  mov     ecx, dword ptr [0x10194708]
100066b2  or      eax, 0xffffffff
100066b5  mov     esi, ecx
100066b7  xor     edx, edx
100066b9  or      esi, 0x100
100066bf  mov     edi, dword ptr [0x10194714]
100066c5  sar     esi, 8
100066c8  div     esi
100066ca  mov     esi, dword ptr [0x10194710]
100066d0  mov     edx, dword ptr [esp + 0x10]
100066d4  sar     esi, 0x10
100066d7  sar     edi, 0x10
100066da  shr     eax, 2
100066dd  imul    esi, eax
100066e0  imul    edi, eax
100066e3  sar     eax, 4
100066e6  imul    eax, ebp
100066e9  mov     ebp, eax
100066eb  mov     eax, dword ptr [esp + 0x18]
100066ef  cmp     edx, eax
100066f1  mov     dword ptr [0x10194704], esi
100066f7  mov     dword ptr [0x1019470c], edi
100066fd  jle     0x100068c4
10006703  mov     ecx, dword ptr [esp + 0x14]
10006707  mov     eax, dword ptr [0x101943a8]
1000670c  mov     edx, dword ptr [0x101943a4]
10006712  shl     eax, cl
10006714  shl     edx, cl
10006716  mov     dword ptr [esp + 0x5c], eax
1000671a  mov     eax, dword ptr [0x101943ac]
1000671f  shl     eax, cl
10006721  mov     dword ptr [esp + 0x58], edx
10006725  mov     dword ptr [esp + 0x60], eax
10006729  jmp     0x1000672f
1000672b  mov     edx, dword ptr [esp + 0x58]
1000672f  mov     eax, dword ptr [0x10194708]
10006734  add     eax, edx
10006736  xor     edx, edx
10006738  mov     ecx, eax
1000673a  mov     dword ptr [0x10194708], eax
1000673f  or      ch, 1
10006742  or      eax, 0xffffffff
10006745  sar     ecx, 8
10006748  div     ecx
1000674a  mov     edx, dword ptr [esp + 0x18]
1000674e  mov     ecx, dword ptr [esp + 0x10]
10006752  sub     ecx, edx
10006754  mov     edx, dword ptr [0x10194710]
1000675a  mov     dword ptr [esp + 0x10], ecx
1000675e  mov     ecx, dword ptr [esp + 0x5c]
10006762  add     edx, ecx
10006764  mov     ecx, dword ptr [esp + 0x14]
10006768  mov     dword ptr [0x10194710], edx
1000676e  sar     edx, 0x10
10006771  shr     eax, 2
10006774  imul    edx, eax
10006777  mov     dword ptr [0x10194704], edx
1000677d  sub     edx, esi
1000677f  sar     edx, cl
10006781  mov     ecx, dword ptr [esp + 0x60]
10006785  mov     dword ptr [esp + 0x20], edx
10006789  mov     edx, dword ptr [0x10194714]
1000678f  add     edx, ecx
10006791  mov     ecx, dword ptr [esp + 0x14]
10006795  mov     dword ptr [0x10194714], edx
1000679b  sar     edx, 0x10
1000679e  imul    edx, eax
100067a1  sar     eax, 4
100067a4  imul    eax, dword ptr [esp + 0x34]
100067a9  sub     eax, ebp
100067ab  mov     dword ptr [0x1019470c], edx
100067b1  sar     eax, cl
100067b3  sub     edx, edi
100067b5  sar     edx, cl
100067b7  mov     dword ptr [esp + 0x28], eax
100067bb  mov     eax, dword ptr [esp + 0x18]
100067bf  test    eax, eax
100067c1  mov     dword ptr [esp + 0x24], edx
100067c5  jle     0x100068b0
100067cb  mov     dword ptr [esp + 0x30], eax
100067cf  mov     ecx, dword ptr [esp + 0x38]
100067d3  mov     edx, edi
100067d5  mov     eax, ebp
100067d7  add     ebx, 2
100067da  sar     edx, 0x10
100067dd  sar     eax, 0x10
100067e0  and     edx, ecx
100067e2  mov     ecx, dword ptr [esp + 0x3c]
100067e6  mov     word ptr [ebx - 2], ax
100067ea  mov     eax, esi
100067ec  shl     edx, cl
100067ee  mov     ecx, dword ptr [esp + 0x40]
100067f2  sar     eax, 0x10
100067f5  and     eax, ecx
100067f7  mov     ecx, dword ptr [esp + 0x44]
100067fb  add     ecx, edx
100067fd  xor     edx, edx
100067ff  mov     dl, byte ptr [eax + ecx]
10006802  mov     eax, dword ptr [esp + 0x48]
10006806  xor     ecx, ecx
10006808  mov     eax, dword ptr [eax + edx*4]
1000680b  xor     edx, edx
1000680d  mov     dword ptr [esp + 0x2c], eax
10006811  mov     cl, ah
10006813  imul    ecx, dword ptr [0x1019430c]
1000681a  mov     dl, byte ptr [esp + 0x2e]
1000681e  and     eax, 0xff
10006823  imul    edx, dword ptr [0x10194308]
1000682a  imul    eax, dword ptr [0x10194310]
10006831  shr     ecx, 0x15
10006834  and     ecx, 0x3e0
1000683a  shr     edx, 0x1a
1000683d  shr     eax, 0x10
10006840  or      ecx, edx
10006842  and     eax, 0x7c00
10006847  or      ecx, eax
10006849  mov     eax, dword ptr [esp + 0x1c]
1000684d  mov     edx, dword ptr [esp + 0x24]
10006851  mov     word ptr [eax], cx
10006854  mov     ecx, dword ptr [0x10194310]
1000685a  add     eax, 2
1000685d  add     edi, edx
1000685f  mov     dword ptr [esp + 0x1c], eax
10006863  mov     eax, dword ptr [esp + 0x20]
10006867  mov     edx, dword ptr [0x1019430c]
1000686d  add     esi, eax
1000686f  mov     eax, dword ptr [esp + 0x4c]
10006873  add     ecx, eax
10006875  mov     eax, dword ptr [0x10194308]
1000687a  mov     dword ptr [0x10194310], ecx
10006880  mov     ecx, dword ptr [esp + 0x50]
10006884  add     edx, ecx
10006886  mov     ecx, dword ptr [esp + 0x28]
1000688a  mov     dword ptr [0x1019430c], edx
10006890  mov     edx, dword ptr [esp + 0x54]
10006894  add     eax, edx
10006896  add     ebp, ecx
10006898  mov     dword ptr [0x10194308], eax
1000689d  mov     eax, dword ptr [esp + 0x30]
100068a1  dec     eax
100068a2  mov     dword ptr [esp + 0x30], eax
100068a6  jne     0x100067cf
100068ac  mov     eax, dword ptr [esp + 0x18]
100068b0  cmp     dword ptr [esp + 0x10], eax
100068b4  jg      0x1000672b
100068ba  mov     ecx, dword ptr [0x10194708]
100068c0  mov     edx, dword ptr [esp + 0x10]
100068c4  test    edx, edx
100068c6  jle     0x10006a6c
100068cc  mov     eax, dword ptr [0x101943a4]
100068d1  imul    eax, edx
100068d4  add     ecx, eax
100068d6  or      eax, 0xffffffff
100068d9  mov     dword ptr [0x10194708], ecx
100068df  or      ch, 1
100068e2  sar     ecx, 8
100068e5  xor     edx, edx
100068e7  div     ecx
100068e9  mov     edx, dword ptr [0x101943a8]
100068ef  mov     ecx, dword ptr [0x10194710]
100068f5  imul    edx, dword ptr [esp + 0x10]
100068fa  add     ecx, edx
100068fc  mov     edx, dword ptr [esp + 0x10]
10006900  mov     dword ptr [0x10194710], ecx
10006906  sar     ecx, 0x10
10006909  shr     eax, 2
1000690c  imul    ecx, eax
1000690f  mov     dword ptr [0x10194704], ecx
10006915  sub     ecx, esi
10006917  sar     ecx, 0xc
1000691a  imul    ecx, dword ptr [edx*4 + 0x101944f4]
10006922  mov     edx, dword ptr [0x101943ac]
10006928  imul    edx, dword ptr [esp + 0x10]
1000692d  sar     ecx, 4
10006930  mov     dword ptr [esp + 0x20], ecx
10006934  mov     ecx, dword ptr [0x10194714]
1000693a  add     ecx, edx
1000693c  mov     edx, dword ptr [esp + 0x10]
10006940  mov     dword ptr [0x10194714], ecx
10006946  sar     ecx, 0x10
10006949  imul    ecx, eax
1000694c  sar     eax, 4
1000694f  imul    eax, dword ptr [esp + 0x34]
10006954  mov     edx, dword ptr [edx*4 + 0x101944f4]
1000695b  mov     dword ptr [0x1019470c], ecx
10006961  sub     ecx, edi
10006963  sub     eax, ebp
10006965  sar     ecx, 0xc
10006968  sar     eax, 0xc
1000696b  imul    ecx, edx
1000696e  imul    eax, edx
10006971  sar     ecx, 4
10006974  sar     eax, 4
10006977  mov     dword ptr [esp + 0x28], eax
1000697b  mov     eax, dword ptr [esp + 0x10]
1000697f  mov     dword ptr [esp + 0x24], ecx
10006983  test    eax, eax
10006985  jle     0x10006a6c
1000698b  mov     dword ptr [esp + 0x34], eax
1000698f  mov     ecx, dword ptr [esp + 0x38]
10006993  mov     edx, edi
10006995  mov     eax, ebp
10006997  add     ebx, 2
1000699a  sar     edx, 0x10
1000699d  sar     eax, 0x10
100069a0  and     edx, ecx
100069a2  mov     ecx, dword ptr [esp + 0x3c]
100069a6  mov     word ptr [ebx - 2], ax
100069aa  mov     eax, esi
100069ac  shl     edx, cl
100069ae  mov     ecx, dword ptr [esp + 0x40]
100069b2  sar     eax, 0x10
100069b5  and     eax, ecx
100069b7  mov     ecx, dword ptr [esp + 0x44]
100069bb  add     ecx, edx
100069bd  xor     edx, edx
100069bf  mov     dl, byte ptr [eax + ecx]
100069c2  mov     eax, dword ptr [esp + 0x48]
100069c6  xor     ecx, ecx
100069c8  mov     eax, dword ptr [eax + edx*4]
100069cb  xor     edx, edx
100069cd  mov     dword ptr [esp + 0x2c], eax
100069d1  mov     cl, ah
100069d3  imul    ecx, dword ptr [0x1019430c]
100069da  mov     dl, byte ptr [esp + 0x2e]
100069de  and     eax, 0xff
100069e3  imul    edx, dword ptr [0x10194308]
100069ea  imul    eax, dword ptr [0x10194310]
100069f1  shr     ecx, 0x15
100069f4  and     ecx, 0x3e0
100069fa  shr     edx, 0x1a
100069fd  shr     eax, 0x10
10006a00  or      ecx, edx
10006a02  and     eax, 0x7c00
10006a07  or      ecx, eax
10006a09  mov     eax, dword ptr [esp + 0x1c]
10006a0d  mov     edx, dword ptr [esp + 0x24]
10006a11  mov     word ptr [eax], cx
10006a14  mov     ecx, dword ptr [0x10194310]
10006a1a  add     eax, 2
10006a1d  add     edi, edx
10006a1f  mov     dword ptr [esp + 0x1c], eax
10006a23  mov     eax, dword ptr [esp + 0x20]
10006a27  mov     edx, dword ptr [0x1019430c]
10006a2d  add     esi, eax
10006a2f  mov     eax, dword ptr [esp + 0x4c]
10006a33  add     ecx, eax
10006a35  mov     eax, dword ptr [0x10194308]
10006a3a  mov     dword ptr [0x10194310], ecx
10006a40  mov     ecx, dword ptr [esp + 0x50]
10006a44  add     edx, ecx
10006a46  mov     ecx, dword ptr [esp + 0x28]
10006a4a  mov     dword ptr [0x1019430c], edx
10006a50  mov     edx, dword ptr [esp + 0x54]
10006a54  add     eax, edx
10006a56  add     ebp, ecx
10006a58  mov     dword ptr [0x10194308], eax
10006a5d  mov     eax, dword ptr [esp + 0x34]
10006a61  dec     eax
10006a62  mov     dword ptr [esp + 0x34], eax
10006a66  jne     0x1000698f
10006a6c  pop     edi
10006a6d  pop     esi
10006a6e  pop     ebp
10006a6f  pop     ebx
10006a70  add     esp, 0x54
10006a73  ret     

; ---- Rop09_565  0x10006a80, 1172 bytes
10006a80  sub     esp, 0x54
10006a83  mov     ecx, dword ptr [0x10194384]
10006a89  mov     edx, dword ptr [0x1019449c]
10006a8f  mov     dword ptr [esp + 4], ecx
10006a93  mov     ecx, dword ptr [0x101944b4]
10006a99  mov     eax, dword ptr [0x10194380]
10006a9e  mov     dword ptr [esp + 0x30], ecx
10006aa2  mov     ecx, dword ptr [0x101944a0]
10006aa8  mov     dword ptr [esp + 0xc], edx
10006aac  mov     edx, dword ptr [0x101944b8]
10006ab2  mov     dword ptr [esp + 0x34], ecx
10006ab6  mov     ecx, dword ptr [0x101944ac]
10006abc  mov     dword ptr [esp + 0x28], edx
10006ac0  mov     edx, dword ptr [0x101944a4]
10006ac6  mov     dword ptr [esp + 0x2c], ecx
10006aca  mov     ecx, dword ptr [0x101943b4]
10006ad0  mov     dword ptr [esp + 0x38], edx
10006ad4  mov     edx, dword ptr [0x101943b0]
10006ada  push    ebx
10006adb  mov     ebx, dword ptr [0x101944e4]
10006ae1  mov     dword ptr [esp + 0x44], ecx
10006ae5  mov     ecx, dword ptr [0x10194388]
10006aeb  push    ebp
10006aec  mov     ebp, dword ptr [0x101943c0]
10006af2  mov     dword ptr [esp + 0x10], eax
10006af6  mov     eax, dword ptr [0x101944b0]
10006afb  mov     dword ptr [esp + 0x44], edx
10006aff  mov     edx, dword ptr [0x101943b8]
10006b05  push    esi
10006b06  test    ecx, ecx
10006b08  push    edi
10006b09  mov     dword ptr [esp + 0x10], eax
10006b0d  mov     dword ptr [esp + 0x34], ebp
10006b11  mov     dword ptr [esp + 0x54], edx
10006b15  je      0x10006b4c
10006b17  mov     ecx, dword ptr [0x101943a8]
10006b1d  mov     edx, dword ptr [0x101943ac]
10006b23  mov     esi, dword ptr [0x10194710]
10006b29  mov     edi, dword ptr [0x10194714]
10006b2f  mov     ebp, dword ptr [0x10194708]
10006b35  mov     dword ptr [esp + 0x20], ecx
10006b39  mov     ecx, dword ptr [0x101943a4]
10006b3f  mov     dword ptr [esp + 0x24], edx
10006b43  mov     dword ptr [esp + 0x28], ecx
10006b47  jmp     0x10006e23
10006b4c  mov     ecx, dword ptr [0x10194708]
10006b52  or      eax, 0xffffffff
10006b55  mov     esi, ecx
10006b57  xor     edx, edx
10006b59  or      esi, 0x100
10006b5f  mov     edi, dword ptr [0x10194714]
10006b65  sar     esi, 8
10006b68  div     esi
10006b6a  mov     esi, dword ptr [0x10194710]
10006b70  mov     edx, dword ptr [esp + 0x10]
10006b74  sar     esi, 0x10
10006b77  sar     edi, 0x10
10006b7a  shr     eax, 2
10006b7d  imul    esi, eax
10006b80  imul    edi, eax
10006b83  sar     eax, 4
10006b86  imul    eax, ebp
10006b89  mov     ebp, eax
10006b8b  mov     eax, dword ptr [esp + 0x18]
10006b8f  cmp     edx, eax
10006b91  mov     dword ptr [0x10194704], esi
10006b97  mov     dword ptr [0x1019470c], edi
10006b9d  jle     0x10006d64
10006ba3  mov     ecx, dword ptr [esp + 0x14]
10006ba7  mov     eax, dword ptr [0x101943a8]
10006bac  mov     edx, dword ptr [0x101943a4]
10006bb2  shl     eax, cl
10006bb4  shl     edx, cl
10006bb6  mov     dword ptr [esp + 0x5c], eax
10006bba  mov     eax, dword ptr [0x101943ac]
10006bbf  shl     eax, cl
10006bc1  mov     dword ptr [esp + 0x58], edx
10006bc5  mov     dword ptr [esp + 0x60], eax
10006bc9  jmp     0x10006bcf
10006bcb  mov     edx, dword ptr [esp + 0x58]
10006bcf  mov     eax, dword ptr [0x10194708]
10006bd4  add     eax, edx
10006bd6  xor     edx, edx
10006bd8  mov     ecx, eax
10006bda  mov     dword ptr [0x10194708], eax
10006bdf  or      ch, 1
10006be2  or      eax, 0xffffffff
10006be5  sar     ecx, 8
10006be8  div     ecx
10006bea  mov     edx, dword ptr [esp + 0x18]
10006bee  mov     ecx, dword ptr [esp + 0x10]
10006bf2  sub     ecx, edx
10006bf4  mov     edx, dword ptr [0x10194710]
10006bfa  mov     dword ptr [esp + 0x10], ecx
10006bfe  mov     ecx, dword ptr [esp + 0x5c]
10006c02  add     edx, ecx
10006c04  mov     ecx, dword ptr [esp + 0x14]
10006c08  mov     dword ptr [0x10194710], edx
10006c0e  sar     edx, 0x10
10006c11  shr     eax, 2
10006c14  imul    edx, eax
10006c17  mov     dword ptr [0x10194704], edx
10006c1d  sub     edx, esi
10006c1f  sar     edx, cl
10006c21  mov     ecx, dword ptr [esp + 0x60]
10006c25  mov     dword ptr [esp + 0x20], edx
10006c29  mov     edx, dword ptr [0x10194714]
10006c2f  add     edx, ecx
10006c31  mov     ecx, dword ptr [esp + 0x14]
10006c35  mov     dword ptr [0x10194714], edx
10006c3b  sar     edx, 0x10
10006c3e  imul    edx, eax
10006c41  sar     eax, 4
10006c44  imul    eax, dword ptr [esp + 0x34]
10006c49  sub     eax, ebp
10006c4b  mov     dword ptr [0x1019470c], edx
10006c51  sar     eax, cl
10006c53  sub     edx, edi
10006c55  sar     edx, cl
10006c57  mov     dword ptr [esp + 0x28], eax
10006c5b  mov     eax, dword ptr [esp + 0x18]
10006c5f  test    eax, eax
10006c61  mov     dword ptr [esp + 0x24], edx
10006c65  jle     0x10006d50
10006c6b  mov     dword ptr [esp + 0x30], eax
10006c6f  mov     ecx, dword ptr [esp + 0x38]
10006c73  mov     edx, edi
10006c75  mov     eax, ebp
10006c77  add     ebx, 2
10006c7a  sar     edx, 0x10
10006c7d  sar     eax, 0x10
10006c80  and     edx, ecx
10006c82  mov     ecx, dword ptr [esp + 0x3c]
10006c86  mov     word ptr [ebx - 2], ax
10006c8a  mov     eax, esi
10006c8c  shl     edx, cl
10006c8e  mov     ecx, dword ptr [esp + 0x40]
10006c92  sar     eax, 0x10
10006c95  and     eax, ecx
10006c97  mov     ecx, dword ptr [esp + 0x44]
10006c9b  add     ecx, edx
10006c9d  xor     edx, edx
10006c9f  mov     dl, byte ptr [eax + ecx]
10006ca2  mov     eax, dword ptr [esp + 0x48]
10006ca6  xor     ecx, ecx
10006ca8  mov     eax, dword ptr [eax + edx*4]
10006cab  xor     edx, edx
10006cad  mov     dword ptr [esp + 0x2c], eax
10006cb1  mov     cl, ah
10006cb3  imul    ecx, dword ptr [0x1019430c]
10006cba  mov     dl, byte ptr [esp + 0x2e]
10006cbe  and     eax, 0xff
10006cc3  imul    edx, dword ptr [0x10194308]
10006cca  imul    eax, dword ptr [0x10194310]
10006cd1  shr     ecx, 0x14
10006cd4  and     ecx, 0x7e0
10006cda  shr     edx, 0x1a
10006cdd  shr     eax, 0xf
10006ce0  or      ecx, edx
10006ce2  and     eax, 0xf800
10006ce7  or      ecx, eax
10006ce9  mov     eax, dword ptr [esp + 0x1c]
10006ced  mov     edx, dword ptr [esp + 0x24]
10006cf1  mov     word ptr [eax], cx
10006cf4  mov     ecx, dword ptr [0x10194310]
10006cfa  add     eax, 2
10006cfd  add     edi, edx
10006cff  mov     dword ptr [esp + 0x1c], eax
10006d03  mov     eax, dword ptr [esp + 0x20]
10006d07  mov     edx, dword ptr [0x1019430c]
10006d0d  add     esi, eax
10006d0f  mov     eax, dword ptr [esp + 0x4c]
10006d13  add     ecx, eax
10006d15  mov     eax, dword ptr [0x10194308]
10006d1a  mov     dword ptr [0x10194310], ecx
10006d20  mov     ecx, dword ptr [esp + 0x50]
10006d24  add     edx, ecx
10006d26  mov     ecx, dword ptr [esp + 0x28]
10006d2a  mov     dword ptr [0x1019430c], edx
10006d30  mov     edx, dword ptr [esp + 0x54]
10006d34  add     eax, edx
10006d36  add     ebp, ecx
10006d38  mov     dword ptr [0x10194308], eax
10006d3d  mov     eax, dword ptr [esp + 0x30]
10006d41  dec     eax
10006d42  mov     dword ptr [esp + 0x30], eax
10006d46  jne     0x10006c6f
10006d4c  mov     eax, dword ptr [esp + 0x18]
10006d50  cmp     dword ptr [esp + 0x10], eax
10006d54  jg      0x10006bcb
10006d5a  mov     ecx, dword ptr [0x10194708]
10006d60  mov     edx, dword ptr [esp + 0x10]
10006d64  test    edx, edx
10006d66  jle     0x10006f0c
10006d6c  mov     eax, dword ptr [0x101943a4]
10006d71  imul    eax, edx
10006d74  add     ecx, eax
10006d76  or      eax, 0xffffffff
10006d79  mov     dword ptr [0x10194708], ecx
10006d7f  or      ch, 1
10006d82  sar     ecx, 8
10006d85  xor     edx, edx
10006d87  div     ecx
10006d89  mov     edx, dword ptr [0x101943a8]
10006d8f  mov     ecx, dword ptr [0x10194710]
10006d95  imul    edx, dword ptr [esp + 0x10]
10006d9a  add     ecx, edx
10006d9c  mov     edx, dword ptr [esp + 0x10]
10006da0  mov     dword ptr [0x10194710], ecx
10006da6  sar     ecx, 0x10
10006da9  shr     eax, 2
10006dac  imul    ecx, eax
10006daf  mov     dword ptr [0x10194704], ecx
10006db5  sub     ecx, esi
10006db7  sar     ecx, 0xc
10006dba  imul    ecx, dword ptr [edx*4 + 0x101944f4]
10006dc2  mov     edx, dword ptr [0x101943ac]
10006dc8  imul    edx, dword ptr [esp + 0x10]
10006dcd  sar     ecx, 4
10006dd0  mov     dword ptr [esp + 0x20], ecx
10006dd4  mov     ecx, dword ptr [0x10194714]
10006dda  add     ecx, edx
10006ddc  mov     edx, dword ptr [esp + 0x10]
10006de0  mov     dword ptr [0x10194714], ecx
10006de6  sar     ecx, 0x10
10006de9  imul    ecx, eax
10006dec  sar     eax, 4
10006def  imul    eax, dword ptr [esp + 0x34]
10006df4  mov     edx, dword ptr [edx*4 + 0x101944f4]
10006dfb  mov     dword ptr [0x1019470c], ecx
10006e01  sub     ecx, edi
10006e03  sub     eax, ebp
10006e05  sar     ecx, 0xc
10006e08  sar     eax, 0xc
10006e0b  imul    ecx, edx
10006e0e  imul    eax, edx
10006e11  sar     ecx, 4
10006e14  sar     eax, 4
10006e17  mov     dword ptr [esp + 0x28], eax
10006e1b  mov     eax, dword ptr [esp + 0x10]
10006e1f  mov     dword ptr [esp + 0x24], ecx
10006e23  test    eax, eax
10006e25  jle     0x10006f0c
10006e2b  mov     dword ptr [esp + 0x34], eax
10006e2f  mov     ecx, dword ptr [esp + 0x38]
10006e33  mov     edx, edi
10006e35  mov     eax, ebp
10006e37  add     ebx, 2
10006e3a  sar     edx, 0x10
10006e3d  sar     eax, 0x10
10006e40  and     edx, ecx
10006e42  mov     ecx, dword ptr [esp + 0x3c]
10006e46  mov     word ptr [ebx - 2], ax
10006e4a  mov     eax, esi
10006e4c  shl     edx, cl
10006e4e  mov     ecx, dword ptr [esp + 0x40]
10006e52  sar     eax, 0x10
10006e55  and     eax, ecx
10006e57  mov     ecx, dword ptr [esp + 0x44]
10006e5b  add     ecx, edx
10006e5d  xor     edx, edx
10006e5f  mov     dl, byte ptr [eax + ecx]
10006e62  mov     eax, dword ptr [esp + 0x48]
10006e66  xor     ecx, ecx
10006e68  mov     eax, dword ptr [eax + edx*4]
10006e6b  xor     edx, edx
10006e6d  mov     dword ptr [esp + 0x2c], eax
10006e71  mov     cl, ah
10006e73  imul    ecx, dword ptr [0x1019430c]
10006e7a  mov     dl, byte ptr [esp + 0x2e]
10006e7e  and     eax, 0xff
10006e83  imul    edx, dword ptr [0x10194308]
10006e8a  imul    eax, dword ptr [0x10194310]
10006e91  shr     ecx, 0x14
10006e94  and     ecx, 0x7e0
10006e9a  shr     edx, 0x1a
10006e9d  shr     eax, 0xf
10006ea0  or      ecx, edx
10006ea2  and     eax, 0xf800
10006ea7  or      ecx, eax
10006ea9  mov     eax, dword ptr [esp + 0x1c]
10006ead  mov     edx, dword ptr [esp + 0x24]
10006eb1  mov     word ptr [eax], cx
10006eb4  mov     ecx, dword ptr [0x10194310]
10006eba  add     eax, 2
10006ebd  add     edi, edx
10006ebf  mov     dword ptr [esp + 0x1c], eax
10006ec3  mov     eax, dword ptr [esp + 0x20]
10006ec7  mov     edx, dword ptr [0x1019430c]
10006ecd  add     esi, eax
10006ecf  mov     eax, dword ptr [esp + 0x4c]
10006ed3  add     ecx, eax
10006ed5  mov     eax, dword ptr [0x10194308]
10006eda  mov     dword ptr [0x10194310], ecx
10006ee0  mov     ecx, dword ptr [esp + 0x50]
10006ee4  add     edx, ecx
10006ee6  mov     ecx, dword ptr [esp + 0x28]
10006eea  mov     dword ptr [0x1019430c], edx
10006ef0  mov     edx, dword ptr [esp + 0x54]
10006ef4  add     eax, edx
10006ef6  add     ebp, ecx
10006ef8  mov     dword ptr [0x10194308], eax
10006efd  mov     eax, dword ptr [esp + 0x34]
10006f01  dec     eax
10006f02  mov     dword ptr [esp + 0x34], eax
10006f06  jne     0x10006e2f
10006f0c  pop     edi
10006f0d  pop     esi
10006f0e  pop     ebp
10006f0f  pop     ebx
10006f10  add     esp, 0x54
10006f13  ret     

; ---- Rop10_555  0x10006f20, 1242 bytes
10006f20  sub     esp, 0x58
10006f23  mov     edx, dword ptr [0x101944b4]
10006f29  mov     eax, dword ptr [0x10194380]
10006f2e  mov     dword ptr [esp + 0x34], edx
10006f32  mov     edx, dword ptr [0x101944a0]
10006f38  mov     dword ptr [esp + 0x38], edx
10006f3c  mov     edx, dword ptr [0x101944ac]
10006f42  mov     dword ptr [esp + 0x30], edx
10006f46  mov     edx, dword ptr [0x101943c0]
10006f4c  mov     ecx, dword ptr [0x10194384]
10006f52  mov     dword ptr [esp + 0x20], edx
10006f56  mov     edx, dword ptr [0x101943b0]
10006f5c  mov     dword ptr [esp + 0x10], eax
10006f60  mov     eax, dword ptr [0x101944b8]
10006f65  mov     dword ptr [esp + 0x40], edx
10006f69  mov     edx, dword ptr [0x101943b4]
10006f6f  mov     dword ptr [esp + 0x2c], eax
10006f73  mov     eax, dword ptr [0x101944a4]
10006f78  mov     dword ptr [esp + 0x44], edx
10006f7c  mov     edx, dword ptr [0x101943b8]
10006f82  push    ebx
10006f83  mov     ebx, dword ptr [0x1019449c]
10006f89  mov     dword ptr [esp + 0x4c], edx
10006f8d  mov     edx, dword ptr [0x10194388]
10006f93  mov     dword ptr [esp + 0x10], ecx
10006f97  mov     ecx, dword ptr [0x101944b0]
10006f9d  mov     dword ptr [esp + 0x40], eax
10006fa1  mov     eax, dword ptr [0x101944e4]
10006fa6  push    ebp
10006fa7  push    esi
10006fa8  push    edi
10006fa9  test    edx, edx
10006fab  mov     dword ptr [esp + 0x10], ecx
10006faf  mov     dword ptr [esp + 0x14], eax
10006fb3  je      0x10006ff2
10006fb5  mov     edx, dword ptr [0x101943ac]
10006fbb  mov     edi, dword ptr [0x10194710]
10006fc1  mov     ebp, dword ptr [0x10194714]
10006fc7  mov     dword ptr [esp + 0x10], ecx
10006fcb  mov     ecx, dword ptr [0x101943a8]
10006fd1  mov     dword ptr [esp + 0x28], edx
10006fd5  mov     edx, dword ptr [0x101943a4]
10006fdb  mov     dword ptr [esp + 0x24], ecx
10006fdf  mov     ecx, dword ptr [0x10194708]
10006fe5  mov     dword ptr [esp + 0x2c], edx
10006fe9  mov     dword ptr [esp + 0x18], ecx
10006fed  jmp     0x100072e8
10006ff2  mov     ecx, dword ptr [0x10194708]
10006ff8  or      eax, 0xffffffff
10006ffb  mov     esi, ecx
10006ffd  xor     edx, edx
10006fff  or      esi, 0x100
10007005  mov     ebp, dword ptr [0x10194714]
1000700b  sar     esi, 8
1000700e  div     esi
10007010  mov     esi, dword ptr [0x10194710]
10007016  mov     edx, dword ptr [esp + 0x10]
1000701a  mov     edi, esi
1000701c  sar     edi, 0x10
1000701f  sar     ebp, 0x10
10007022  shr     eax, 2
10007025  imul    edi, eax
10007028  imul    ebp, eax
1000702b  sar     eax, 4
1000702e  imul    eax, dword ptr [esp + 0x30]
10007033  mov     dword ptr [esp + 0x18], eax
10007037  mov     eax, dword ptr [esp + 0x20]
1000703b  cmp     edx, eax
1000703d  mov     dword ptr [0x10194704], edi
10007043  mov     dword ptr [0x1019470c], ebp
10007049  jle     0x10007230
1000704f  mov     ecx, dword ptr [esp + 0x1c]
10007053  mov     eax, dword ptr [0x101943a8]
10007058  mov     edx, dword ptr [0x101943a4]
1000705e  shl     eax, cl
10007060  shl     edx, cl
10007062  mov     dword ptr [esp + 0x60], eax
10007066  mov     eax, dword ptr [0x101943ac]
1000706b  shl     eax, cl
1000706d  mov     dword ptr [esp + 0x5c], edx
10007071  mov     dword ptr [esp + 0x64], eax
10007075  jmp     0x10007081
10007077  mov     edx, dword ptr [esp + 0x5c]
1000707b  mov     esi, dword ptr [0x10194710]
10007081  mov     eax, dword ptr [0x10194708]
10007086  add     eax, edx
10007088  xor     edx, edx
1000708a  mov     ecx, eax
1000708c  mov     dword ptr [0x10194708], eax
10007091  or      ch, 1
10007094  or      eax, 0xffffffff
10007097  sar     ecx, 8
1000709a  div     ecx
1000709c  mov     edx, dword ptr [esp + 0x20]
100070a0  mov     ecx, dword ptr [esp + 0x10]
100070a4  sub     ecx, edx
100070a6  mov     dword ptr [esp + 0x10], ecx
100070aa  mov     ecx, dword ptr [esp + 0x60]
100070ae  add     esi, ecx
100070b0  mov     ecx, dword ptr [esp + 0x1c]
100070b4  mov     edx, esi
100070b6  mov     dword ptr [0x10194710], esi
100070bc  sar     edx, 0x10
100070bf  mov     esi, dword ptr [0x10194714]
100070c5  shr     eax, 2
100070c8  imul    edx, eax
100070cb  mov     dword ptr [0x10194704], edx
100070d1  sub     edx, edi
100070d3  sar     edx, cl
100070d5  mov     ecx, dword ptr [esp + 0x64]
100070d9  add     esi, ecx
100070db  mov     ecx, dword ptr [esp + 0x1c]
100070df  mov     dword ptr [0x10194714], esi
100070e5  sar     esi, 0x10
100070e8  imul    esi, eax
100070eb  sar     eax, 4
100070ee  imul    eax, dword ptr [esp + 0x30]
100070f3  mov     dword ptr [esp + 0x24], edx
100070f7  mov     edx, dword ptr [esp + 0x18]
100070fb  sub     eax, edx
100070fd  mov     dword ptr [0x1019470c], esi
10007103  sar     eax, cl
10007105  sub     esi, ebp
10007107  sar     esi, cl
10007109  mov     dword ptr [esp + 0x2c], eax
1000710d  mov     eax, dword ptr [esp + 0x20]
10007111  test    eax, eax
10007113  mov     dword ptr [esp + 0x28], esi
10007117  jle     0x10007216
1000711d  mov     dword ptr [esp + 0x38], eax
10007121  mov     ecx, dword ptr [esp + 0x14]
10007125  xor     eax, eax
10007127  sar     edx, 0x10
1000712a  mov     ax, word ptr [ecx]
1000712d  cmp     eax, edx
1000712f  jle     0x100071ad
10007131  mov     edx, ebp
10007133  mov     eax, ecx
10007135  mov     ecx, dword ptr [esp + 0x3c]
10007139  add     eax, 2
1000713c  sar     edx, 0x10
1000713f  and     edx, ecx
10007141  mov     ecx, dword ptr [esp + 0x40]
10007145  mov     dword ptr [esp + 0x14], eax
10007149  mov     eax, edi
1000714b  shl     edx, cl
1000714d  mov     ecx, dword ptr [esp + 0x44]
10007151  sar     eax, 0x10
10007154  and     eax, ecx
10007156  mov     ecx, dword ptr [esp + 0x48]
1000715a  add     ecx, edx
1000715c  xor     edx, edx
1000715e  mov     dl, byte ptr [eax + ecx]
10007161  mov     eax, dword ptr [esp + 0x4c]
10007165  xor     ecx, ecx
10007167  mov     eax, dword ptr [eax + edx*4]
1000716a  xor     edx, edx
1000716c  mov     dword ptr [esp + 0x34], eax
10007170  mov     cl, ah
10007172  imul    ecx, dword ptr [0x1019430c]
10007179  mov     dl, byte ptr [esp + 0x36]
1000717d  and     eax, 0xff
10007182  imul    edx, dword ptr [0x10194308]
10007189  imul    eax, dword ptr [0x10194310]
10007190  shr     ecx, 0x15
10007193  and     ecx, 0x3e0
10007199  shr     edx, 0x1a
1000719c  shr     eax, 0x10
1000719f  or      ecx, edx
100071a1  and     eax, 0x7c00
100071a6  or      ecx, eax
100071a8  mov     word ptr [ebx], cx
100071ab  jmp     0x100071b2
100071ad  add     dword ptr [esp + 0x14], 2
100071b2  mov     eax, dword ptr [esp + 0x50]
100071b6  mov     ecx, dword ptr [0x10194310]
100071bc  mov     esi, dword ptr [esp + 0x24]
100071c0  mov     edx, dword ptr [esp + 0x28]
100071c4  add     ecx, eax
100071c6  mov     eax, dword ptr [0x1019430c]
100071cb  mov     dword ptr [0x10194310], ecx
100071d1  mov     ecx, dword ptr [esp + 0x54]
100071d5  add     edi, esi
100071d7  mov     esi, dword ptr [0x10194308]
100071dd  add     ebp, edx
100071df  mov     edx, dword ptr [esp + 0x58]
100071e3  add     eax, ecx
100071e5  mov     ecx, dword ptr [esp + 0x2c]
100071e9  add     esi, edx
100071eb  mov     edx, dword ptr [esp + 0x18]
100071ef  mov     dword ptr [0x1019430c], eax
100071f4  mov     eax, dword ptr [esp + 0x38]
100071f8  add     ebx, 2
100071fb  add     edx, ecx
100071fd  dec     eax
100071fe  mov     dword ptr [0x10194308], esi
10007204  mov     dword ptr [esp + 0x18], edx
10007208  mov     dword ptr [esp + 0x38], eax
1000720c  jne     0x10007121
10007212  mov     eax, dword ptr [esp + 0x20]
10007216  cmp     dword ptr [esp + 0x10], eax
1000721a  jg      0x10007077
10007220  mov     esi, dword ptr [0x10194710]
10007226  mov     ecx, dword ptr [0x10194708]
1000722c  mov     edx, dword ptr [esp + 0x10]
10007230  test    edx, edx
10007232  jle     0x100073f2
10007238  mov     eax, dword ptr [edx*4 + 0x101944f4]
1000723f  mov     dword ptr [esp + 0x64], eax
10007243  mov     eax, dword ptr [0x101943a4]
10007248  imul    eax, edx
1000724b  add     ecx, eax
1000724d  or      eax, 0xffffffff
10007250  mov     dword ptr [0x10194708], ecx
10007256  or      ch, 1
10007259  sar     ecx, 8
1000725c  xor     edx, edx
1000725e  div     ecx
10007260  mov     edx, dword ptr [0x101943a8]
10007266  mov     ecx, dword ptr [esp + 0x10]
1000726a  imul    edx, ecx
1000726d  add     esi, edx
1000726f  mov     edx, dword ptr [esp + 0x64]
10007273  mov     dword ptr [0x10194710], esi
10007279  sar     esi, 0x10
1000727c  shr     eax, 2
1000727f  imul    esi, eax
10007282  mov     dword ptr [0x10194704], esi
10007288  sub     esi, edi
1000728a  sar     esi, 0xc
1000728d  imul    esi, edx
10007290  sar     esi, 4
10007293  mov     dword ptr [esp + 0x24], esi
10007297  mov     esi, dword ptr [0x101943ac]
1000729d  imul    esi, ecx
100072a0  mov     ecx, dword ptr [0x10194714]
100072a6  add     ecx, esi
100072a8  mov     dword ptr [0x10194714], ecx
100072ae  sar     ecx, 0x10
100072b1  imul    ecx, eax
100072b4  mov     dword ptr [0x1019470c], ecx
100072ba  sub     ecx, ebp
100072bc  sar     ecx, 0xc
100072bf  imul    ecx, edx
100072c2  sar     eax, 4
100072c5  imul    eax, dword ptr [esp + 0x30]
100072ca  sar     ecx, 4
100072cd  mov     dword ptr [esp + 0x28], ecx
100072d1  mov     ecx, dword ptr [esp + 0x18]
100072d5  sub     eax, ecx
100072d7  sar     eax, 0xc
100072da  imul    eax, edx
100072dd  sar     eax, 4
100072e0  mov     dword ptr [esp + 0x2c], eax
100072e4  mov     eax, dword ptr [esp + 0x14]
100072e8  mov     ecx, dword ptr [esp + 0x10]
100072ec  test    ecx, ecx
100072ee  jle     0x100073f2
100072f4  mov     dword ptr [esp + 0x38], ecx
100072f8  mov     ecx, dword ptr [esp + 0x18]
100072fc  xor     edx, edx
100072fe  mov     dx, word ptr [eax]
10007301  sar     ecx, 0x10
10007304  cmp     edx, ecx
10007306  jle     0x1000738d
1000730c  mov     esi, dword ptr [esp + 0x3c]
10007310  mov     ecx, dword ptr [esp + 0x40]
10007314  add     eax, 2
10007317  mov     edx, dword ptr [esp + 0x44]
1000731b  mov     dword ptr [esp + 0x14], eax
1000731f  mov     eax, ebp
10007321  sar     eax, 0x10
10007324  and     eax, esi
10007326  shl     eax, cl
10007328  mov     ecx, edi
1000732a  sar     ecx, 0x10
1000732d  and     ecx, edx
1000732f  mov     edx, dword ptr [esp + 0x48]
10007333  add     edx, eax
10007335  xor     eax, eax
10007337  mov     al, byte ptr [ecx + edx]
1000733a  mov     ecx, dword ptr [esp + 0x4c]
1000733e  xor     edx, edx
10007340  mov     eax, dword ptr [ecx + eax*4]
10007343  xor     ecx, ecx
10007345  mov     dword ptr [esp + 0x34], eax
10007349  mov     dl, ah
1000734b  imul    edx, dword ptr [0x1019430c]
10007352  mov     cl, byte ptr [esp + 0x36]
10007356  and     eax, 0xff
1000735b  imul    ecx, dword ptr [0x10194308]
10007362  imul    eax, dword ptr [0x10194310]
10007369  shr     edx, 0x15
1000736c  and     edx, 0x3e0
10007372  shr     ecx, 0x1a
10007375  shr     eax, 0x10
10007378  or      edx, ecx
1000737a  and     eax, 0x7c00
1000737f  or      edx, eax
10007381  mov     eax, dword ptr [esp + 0x14]
10007385  mov     word ptr [ebx], dx
10007388  add     ebx, 2
1000738b  jmp     0x10007393
1000738d  add     eax, 2
10007390  add     ebx, 2
10007393  mov     edx, dword ptr [esp + 0x24]
10007397  mov     ecx, dword ptr [esp + 0x28]
1000739b  mov     esi, dword ptr [0x10194310]
100073a1  add     edi, edx
100073a3  mov     edx, dword ptr [esp + 0x50]
100073a7  add     ebp, ecx
100073a9  mov     ecx, dword ptr [esp + 0x54]
100073ad  add     esi, edx
100073af  mov     edx, dword ptr [0x1019430c]
100073b5  mov     dword ptr [0x10194310], esi
100073bb  add     edx, ecx
100073bd  mov     ecx, dword ptr [0x10194308]
100073c3  mov     esi, dword ptr [esp + 0x2c]
100073c7  mov     dword ptr [0x1019430c], edx
100073cd  mov     edx, dword ptr [esp + 0x58]
100073d1  add     ecx, edx
100073d3  mov     edx, dword ptr [esp + 0x38]
100073d7  mov     dword ptr [0x10194308], ecx
100073dd  mov     ecx, dword ptr [esp + 0x18]
100073e1  add     ecx, esi
100073e3  dec     edx
100073e4  mov     dword ptr [esp + 0x18], ecx
100073e8  mov     dword ptr [esp + 0x38], edx
100073ec  jne     0x100072fc
100073f2  pop     edi
100073f3  pop     esi
100073f4  pop     ebp
100073f5  pop     ebx
100073f6  add     esp, 0x58
100073f9  ret     

; ---- Rop10_565  0x10007400, 1242 bytes
10007400  sub     esp, 0x58
10007403  mov     edx, dword ptr [0x101944b4]
10007409  mov     eax, dword ptr [0x10194380]
1000740e  mov     dword ptr [esp + 0x34], edx
10007412  mov     edx, dword ptr [0x101944a0]
10007418  mov     dword ptr [esp + 0x38], edx
1000741c  mov     edx, dword ptr [0x101944ac]
10007422  mov     dword ptr [esp + 0x30], edx
10007426  mov     edx, dword ptr [0x101943c0]
1000742c  mov     ecx, dword ptr [0x10194384]
10007432  mov     dword ptr [esp + 0x20], edx
10007436  mov     edx, dword ptr [0x101943b0]
1000743c  mov     dword ptr [esp + 0x10], eax
10007440  mov     eax, dword ptr [0x101944b8]
10007445  mov     dword ptr [esp + 0x40], edx
10007449  mov     edx, dword ptr [0x101943b4]
1000744f  mov     dword ptr [esp + 0x2c], eax
10007453  mov     eax, dword ptr [0x101944a4]
10007458  mov     dword ptr [esp + 0x44], edx
1000745c  mov     edx, dword ptr [0x101943b8]
10007462  push    ebx
10007463  mov     ebx, dword ptr [0x1019449c]
10007469  mov     dword ptr [esp + 0x4c], edx
1000746d  mov     edx, dword ptr [0x10194388]
10007473  mov     dword ptr [esp + 0x10], ecx
10007477  mov     ecx, dword ptr [0x101944b0]
1000747d  mov     dword ptr [esp + 0x40], eax
10007481  mov     eax, dword ptr [0x101944e4]
10007486  push    ebp
10007487  push    esi
10007488  push    edi
10007489  test    edx, edx
1000748b  mov     dword ptr [esp + 0x10], ecx
1000748f  mov     dword ptr [esp + 0x14], eax
10007493  je      0x100074d2
10007495  mov     edx, dword ptr [0x101943ac]
1000749b  mov     edi, dword ptr [0x10194710]
100074a1  mov     ebp, dword ptr [0x10194714]
100074a7  mov     dword ptr [esp + 0x10], ecx
100074ab  mov     ecx, dword ptr [0x101943a8]
100074b1  mov     dword ptr [esp + 0x28], edx
100074b5  mov     edx, dword ptr [0x101943a4]
100074bb  mov     dword ptr [esp + 0x24], ecx
100074bf  mov     ecx, dword ptr [0x10194708]
100074c5  mov     dword ptr [esp + 0x2c], edx
100074c9  mov     dword ptr [esp + 0x18], ecx
100074cd  jmp     0x100077c8
100074d2  mov     ecx, dword ptr [0x10194708]
100074d8  or      eax, 0xffffffff
100074db  mov     esi, ecx
100074dd  xor     edx, edx
100074df  or      esi, 0x100
100074e5  mov     ebp, dword ptr [0x10194714]
100074eb  sar     esi, 8
100074ee  div     esi
100074f0  mov     esi, dword ptr [0x10194710]
100074f6  mov     edx, dword ptr [esp + 0x10]
100074fa  mov     edi, esi
100074fc  sar     edi, 0x10
100074ff  sar     ebp, 0x10
10007502  shr     eax, 2
10007505  imul    edi, eax
10007508  imul    ebp, eax
1000750b  sar     eax, 4
1000750e  imul    eax, dword ptr [esp + 0x30]
10007513  mov     dword ptr [esp + 0x18], eax
10007517  mov     eax, dword ptr [esp + 0x20]
1000751b  cmp     edx, eax
1000751d  mov     dword ptr [0x10194704], edi
10007523  mov     dword ptr [0x1019470c], ebp
10007529  jle     0x10007710
1000752f  mov     ecx, dword ptr [esp + 0x1c]
10007533  mov     eax, dword ptr [0x101943a8]
10007538  mov     edx, dword ptr [0x101943a4]
1000753e  shl     eax, cl
10007540  shl     edx, cl
10007542  mov     dword ptr [esp + 0x60], eax
10007546  mov     eax, dword ptr [0x101943ac]
1000754b  shl     eax, cl
1000754d  mov     dword ptr [esp + 0x5c], edx
10007551  mov     dword ptr [esp + 0x64], eax
10007555  jmp     0x10007561
10007557  mov     edx, dword ptr [esp + 0x5c]
1000755b  mov     esi, dword ptr [0x10194710]
10007561  mov     eax, dword ptr [0x10194708]
10007566  add     eax, edx
10007568  xor     edx, edx
1000756a  mov     ecx, eax
1000756c  mov     dword ptr [0x10194708], eax
10007571  or      ch, 1
10007574  or      eax, 0xffffffff
10007577  sar     ecx, 8
1000757a  div     ecx
1000757c  mov     edx, dword ptr [esp + 0x20]
10007580  mov     ecx, dword ptr [esp + 0x10]
10007584  sub     ecx, edx
10007586  mov     dword ptr [esp + 0x10], ecx
1000758a  mov     ecx, dword ptr [esp + 0x60]
1000758e  add     esi, ecx
10007590  mov     ecx, dword ptr [esp + 0x1c]
10007594  mov     edx, esi
10007596  mov     dword ptr [0x10194710], esi
1000759c  sar     edx, 0x10
1000759f  mov     esi, dword ptr [0x10194714]
100075a5  shr     eax, 2
100075a8  imul    edx, eax
100075ab  mov     dword ptr [0x10194704], edx
100075b1  sub     edx, edi
100075b3  sar     edx, cl
100075b5  mov     ecx, dword ptr [esp + 0x64]
100075b9  add     esi, ecx
100075bb  mov     ecx, dword ptr [esp + 0x1c]
100075bf  mov     dword ptr [0x10194714], esi
100075c5  sar     esi, 0x10
100075c8  imul    esi, eax
100075cb  sar     eax, 4
100075ce  imul    eax, dword ptr [esp + 0x30]
100075d3  mov     dword ptr [esp + 0x24], edx
100075d7  mov     edx, dword ptr [esp + 0x18]
100075db  sub     eax, edx
100075dd  mov     dword ptr [0x1019470c], esi
100075e3  sar     eax, cl
100075e5  sub     esi, ebp
100075e7  sar     esi, cl
100075e9  mov     dword ptr [esp + 0x2c], eax
100075ed  mov     eax, dword ptr [esp + 0x20]
100075f1  test    eax, eax
100075f3  mov     dword ptr [esp + 0x28], esi
100075f7  jle     0x100076f6
100075fd  mov     dword ptr [esp + 0x38], eax
10007601  mov     ecx, dword ptr [esp + 0x14]
10007605  xor     eax, eax
10007607  sar     edx, 0x10
1000760a  mov     ax, word ptr [ecx]
1000760d  cmp     eax, edx
1000760f  jle     0x1000768d
10007611  mov     edx, ebp
10007613  mov     eax, ecx
10007615  mov     ecx, dword ptr [esp + 0x3c]
10007619  add     eax, 2
1000761c  sar     edx, 0x10
1000761f  and     edx, ecx
10007621  mov     ecx, dword ptr [esp + 0x40]
10007625  mov     dword ptr [esp + 0x14], eax
10007629  mov     eax, edi
1000762b  shl     edx, cl
1000762d  mov     ecx, dword ptr [esp + 0x44]
10007631  sar     eax, 0x10
10007634  and     eax, ecx
10007636  mov     ecx, dword ptr [esp + 0x48]
1000763a  add     ecx, edx
1000763c  xor     edx, edx
1000763e  mov     dl, byte ptr [eax + ecx]
10007641  mov     eax, dword ptr [esp + 0x4c]
10007645  xor     ecx, ecx
10007647  mov     eax, dword ptr [eax + edx*4]
1000764a  xor     edx, edx
1000764c  mov     dword ptr [esp + 0x34], eax
10007650  mov     cl, ah
10007652  imul    ecx, dword ptr [0x1019430c]
10007659  mov     dl, byte ptr [esp + 0x36]
1000765d  and     eax, 0xff
10007662  imul    edx, dword ptr [0x10194308]
10007669  imul    eax, dword ptr [0x10194310]
10007670  shr     ecx, 0x14
10007673  and     ecx, 0x7e0
10007679  shr     edx, 0x1a
1000767c  shr     eax, 0xf
1000767f  or      ecx, edx
10007681  and     eax, 0xf800
10007686  or      ecx, eax
10007688  mov     word ptr [ebx], cx
1000768b  jmp     0x10007692
1000768d  add     dword ptr [esp + 0x14], 2
10007692  mov     eax, dword ptr [esp + 0x50]
10007696  mov     ecx, dword ptr [0x10194310]
1000769c  mov     esi, dword ptr [esp + 0x24]
100076a0  mov     edx, dword ptr [esp + 0x28]
100076a4  add     ecx, eax
100076a6  mov     eax, dword ptr [0x1019430c]
100076ab  mov     dword ptr [0x10194310], ecx
100076b1  mov     ecx, dword ptr [esp + 0x54]
100076b5  add     edi, esi
100076b7  mov     esi, dword ptr [0x10194308]
100076bd  add     ebp, edx
100076bf  mov     edx, dword ptr [esp + 0x58]
100076c3  add     eax, ecx
100076c5  mov     ecx, dword ptr [esp + 0x2c]
100076c9  add     esi, edx
100076cb  mov     edx, dword ptr [esp + 0x18]
100076cf  mov     dword ptr [0x1019430c], eax
100076d4  mov     eax, dword ptr [esp + 0x38]
100076d8  add     ebx, 2
100076db  add     edx, ecx
100076dd  dec     eax
100076de  mov     dword ptr [0x10194308], esi
100076e4  mov     dword ptr [esp + 0x18], edx
100076e8  mov     dword ptr [esp + 0x38], eax
100076ec  jne     0x10007601
100076f2  mov     eax, dword ptr [esp + 0x20]
100076f6  cmp     dword ptr [esp + 0x10], eax
100076fa  jg      0x10007557
10007700  mov     esi, dword ptr [0x10194710]
10007706  mov     ecx, dword ptr [0x10194708]
1000770c  mov     edx, dword ptr [esp + 0x10]
10007710  test    edx, edx
10007712  jle     0x100078d2
10007718  mov     eax, dword ptr [edx*4 + 0x101944f4]
1000771f  mov     dword ptr [esp + 0x64], eax
10007723  mov     eax, dword ptr [0x101943a4]
10007728  imul    eax, edx
1000772b  add     ecx, eax
1000772d  or      eax, 0xffffffff
10007730  mov     dword ptr [0x10194708], ecx
10007736  or      ch, 1
10007739  sar     ecx, 8
1000773c  xor     edx, edx
1000773e  div     ecx
10007740  mov     edx, dword ptr [0x101943a8]
10007746  mov     ecx, dword ptr [esp + 0x10]
1000774a  imul    edx, ecx
1000774d  add     esi, edx
1000774f  mov     edx, dword ptr [esp + 0x64]
10007753  mov     dword ptr [0x10194710], esi
10007759  sar     esi, 0x10
1000775c  shr     eax, 2
1000775f  imul    esi, eax
10007762  mov     dword ptr [0x10194704], esi
10007768  sub     esi, edi
1000776a  sar     esi, 0xc
1000776d  imul    esi, edx
10007770  sar     esi, 4
10007773  mov     dword ptr [esp + 0x24], esi
10007777  mov     esi, dword ptr [0x101943ac]
1000777d  imul    esi, ecx
10007780  mov     ecx, dword ptr [0x10194714]
10007786  add     ecx, esi
10007788  mov     dword ptr [0x10194714], ecx
1000778e  sar     ecx, 0x10
10007791  imul    ecx, eax
10007794  mov     dword ptr [0x1019470c], ecx
1000779a  sub     ecx, ebp
1000779c  sar     ecx, 0xc
1000779f  imul    ecx, edx
100077a2  sar     eax, 4
100077a5  imul    eax, dword ptr [esp + 0x30]
100077aa  sar     ecx, 4
100077ad  mov     dword ptr [esp + 0x28], ecx
100077b1  mov     ecx, dword ptr [esp + 0x18]
100077b5  sub     eax, ecx
100077b7  sar     eax, 0xc
100077ba  imul    eax, edx
100077bd  sar     eax, 4
100077c0  mov     dword ptr [esp + 0x2c], eax
100077c4  mov     eax, dword ptr [esp + 0x14]
100077c8  mov     ecx, dword ptr [esp + 0x10]
100077cc  test    ecx, ecx
100077ce  jle     0x100078d2
100077d4  mov     dword ptr [esp + 0x38], ecx
100077d8  mov     ecx, dword ptr [esp + 0x18]
100077dc  xor     edx, edx
100077de  mov     dx, word ptr [eax]
100077e1  sar     ecx, 0x10
100077e4  cmp     edx, ecx
100077e6  jle     0x1000786d
100077ec  mov     esi, dword ptr [esp + 0x3c]
100077f0  mov     ecx, dword ptr [esp + 0x40]
100077f4  add     eax, 2
100077f7  mov     edx, dword ptr [esp + 0x44]
100077fb  mov     dword ptr [esp + 0x14], eax
100077ff  mov     eax, ebp
10007801  sar     eax, 0x10
10007804  and     eax, esi
10007806  shl     eax, cl
10007808  mov     ecx, edi
1000780a  sar     ecx, 0x10
1000780d  and     ecx, edx
1000780f  mov     edx, dword ptr [esp + 0x48]
10007813  add     edx, eax
10007815  xor     eax, eax
10007817  mov     al, byte ptr [ecx + edx]
1000781a  mov     ecx, dword ptr [esp + 0x4c]
1000781e  xor     edx, edx
10007820  mov     eax, dword ptr [ecx + eax*4]
10007823  xor     ecx, ecx
10007825  mov     dword ptr [esp + 0x34], eax
10007829  mov     dl, ah
1000782b  imul    edx, dword ptr [0x1019430c]
10007832  mov     cl, byte ptr [esp + 0x36]
10007836  and     eax, 0xff
1000783b  imul    ecx, dword ptr [0x10194308]
10007842  imul    eax, dword ptr [0x10194310]
10007849  shr     edx, 0x14
1000784c  and     edx, 0x7e0
10007852  shr     ecx, 0x1a
10007855  shr     eax, 0xf
10007858  or      edx, ecx
1000785a  and     eax, 0xf800
1000785f  or      edx, eax
10007861  mov     eax, dword ptr [esp + 0x14]
10007865  mov     word ptr [ebx], dx
10007868  add     ebx, 2
1000786b  jmp     0x10007873
1000786d  add     eax, 2
10007870  add     ebx, 2
10007873  mov     edx, dword ptr [esp + 0x24]
10007877  mov     ecx, dword ptr [esp + 0x28]
1000787b  mov     esi, dword ptr [0x10194310]
10007881  add     edi, edx
10007883  mov     edx, dword ptr [esp + 0x50]
10007887  add     ebp, ecx
10007889  mov     ecx, dword ptr [esp + 0x54]
1000788d  add     esi, edx
1000788f  mov     edx, dword ptr [0x1019430c]
10007895  mov     dword ptr [0x10194310], esi
1000789b  add     edx, ecx
1000789d  mov     ecx, dword ptr [0x10194308]
100078a3  mov     esi, dword ptr [esp + 0x2c]
100078a7  mov     dword ptr [0x1019430c], edx
100078ad  mov     edx, dword ptr [esp + 0x58]
100078b1  add     ecx, edx
100078b3  mov     edx, dword ptr [esp + 0x38]
100078b7  mov     dword ptr [0x10194308], ecx
100078bd  mov     ecx, dword ptr [esp + 0x18]
100078c1  add     ecx, esi
100078c3  dec     edx
100078c4  mov     dword ptr [esp + 0x18], ecx
100078c8  mov     dword ptr [esp + 0x38], edx
100078cc  jne     0x100077dc
100078d2  pop     edi
100078d3  pop     esi
100078d4  pop     ebp
100078d5  pop     ebx
100078d6  add     esp, 0x58
100078d9  ret     

; ---- Rop11_555  0x100078e0, 1224 bytes
100078e0  sub     esp, 0x54
100078e3  mov     ecx, dword ptr [0x10194384]
100078e9  mov     edx, dword ptr [0x1019449c]
100078ef  mov     dword ptr [esp + 0xc], ecx
100078f3  mov     ecx, dword ptr [0x101944b4]
100078f9  mov     dword ptr [esp + 0x30], ecx
100078fd  mov     ecx, dword ptr [0x101944a0]
10007903  mov     eax, dword ptr [0x10194380]
10007908  mov     dword ptr [esp + 0x34], ecx
1000790c  mov     ecx, dword ptr [0x101944ac]
10007912  mov     dword ptr [esp + 4], edx
10007916  mov     edx, dword ptr [0x101944b8]
1000791c  mov     dword ptr [esp + 0x2c], ecx
10007920  mov     ecx, dword ptr [0x101943b0]
10007926  mov     dword ptr [esp + 0x28], edx
1000792a  mov     edx, dword ptr [0x101944a4]
10007930  mov     dword ptr [esp + 0x3c], ecx
10007934  mov     ecx, dword ptr [0x101943b8]
1000793a  mov     dword ptr [esp + 0x38], edx
1000793e  mov     edx, dword ptr [0x101943c0]
10007944  mov     dword ptr [esp + 0x44], ecx
10007948  mov     ecx, dword ptr [0x10194388]
1000794e  push    ebx
1000794f  mov     ebx, dword ptr [0x101944e4]
10007955  mov     dword ptr [esp + 0x14], eax
10007959  mov     eax, dword ptr [0x101944b0]
1000795e  mov     dword ptr [esp + 0x20], edx
10007962  mov     edx, dword ptr [0x101943b4]
10007968  push    ebp
10007969  push    esi
1000796a  push    edi
1000796b  test    ecx, ecx
1000796d  mov     dword ptr [esp + 0x10], eax
10007971  mov     dword ptr [esp + 0x50], edx
10007975  je      0x100079af
10007977  mov     edx, dword ptr [0x101943a8]
1000797d  mov     ecx, dword ptr [0x101943a4]
10007983  mov     edi, dword ptr [0x10194710]
10007989  mov     ebp, dword ptr [0x10194714]
1000798f  mov     esi, dword ptr [0x101943ac]
10007995  mov     dword ptr [esp + 0x10], eax
10007999  mov     eax, dword ptr [0x10194708]
1000799e  mov     dword ptr [esp + 0x24], edx
100079a2  mov     dword ptr [esp + 0x18], eax
100079a6  mov     dword ptr [esp + 0x28], ecx
100079aa  jmp     0x10007c9c
100079af  mov     ecx, dword ptr [0x10194708]
100079b5  or      eax, 0xffffffff
100079b8  mov     esi, ecx
100079ba  xor     edx, edx
100079bc  or      esi, 0x100
100079c2  mov     ebp, dword ptr [0x10194714]
100079c8  sar     esi, 8
100079cb  div     esi
100079cd  mov     esi, dword ptr [0x10194710]
100079d3  mov     edx, dword ptr [esp + 0x10]
100079d7  mov     edi, esi
100079d9  sar     edi, 0x10
100079dc  sar     ebp, 0x10
100079df  shr     eax, 2
100079e2  imul    edi, eax
100079e5  imul    ebp, eax
100079e8  sar     eax, 4
100079eb  imul    eax, dword ptr [esp + 0x2c]
100079f0  mov     dword ptr [esp + 0x18], eax
100079f4  mov     eax, dword ptr [esp + 0x20]
100079f8  cmp     edx, eax
100079fa  mov     dword ptr [0x10194704], edi
10007a00  mov     dword ptr [0x1019470c], ebp
10007a06  jle     0x10007bea
10007a0c  mov     ecx, dword ptr [esp + 0x1c]
10007a10  mov     eax, dword ptr [0x101943a8]
10007a15  mov     edx, dword ptr [0x101943a4]
10007a1b  shl     eax, cl
10007a1d  shl     edx, cl
10007a1f  mov     dword ptr [esp + 0x5c], eax
10007a23  mov     eax, dword ptr [0x101943ac]
10007a28  shl     eax, cl
10007a2a  mov     dword ptr [esp + 0x58], edx
10007a2e  mov     dword ptr [esp + 0x60], eax
10007a32  jmp     0x10007a3e
10007a34  mov     edx, dword ptr [esp + 0x58]
10007a38  mov     esi, dword ptr [0x10194710]
10007a3e  mov     eax, dword ptr [0x10194708]
10007a43  add     eax, edx
10007a45  xor     edx, edx
10007a47  mov     ecx, eax
10007a49  mov     dword ptr [0x10194708], eax
10007a4e  or      ch, 1
10007a51  or      eax, 0xffffffff
10007a54  sar     ecx, 8
10007a57  div     ecx
10007a59  mov     edx, dword ptr [esp + 0x20]
10007a5d  mov     ecx, dword ptr [esp + 0x10]
10007a61  sub     ecx, edx
10007a63  mov     dword ptr [esp + 0x10], ecx
10007a67  mov     ecx, dword ptr [esp + 0x5c]
10007a6b  add     esi, ecx
10007a6d  mov     ecx, dword ptr [esp + 0x1c]
10007a71  mov     edx, esi
10007a73  mov     dword ptr [0x10194710], esi
10007a79  sar     edx, 0x10
10007a7c  mov     esi, dword ptr [0x10194714]
10007a82  shr     eax, 2
10007a85  imul    edx, eax
10007a88  mov     dword ptr [0x10194704], edx
10007a8e  sub     edx, edi
10007a90  sar     edx, cl
10007a92  mov     ecx, dword ptr [esp + 0x60]
10007a96  add     esi, ecx
10007a98  mov     ecx, dword ptr [esp + 0x1c]
10007a9c  mov     dword ptr [0x10194714], esi
10007aa2  sar     esi, 0x10
10007aa5  imul    esi, eax
10007aa8  sar     eax, 4
10007aab  imul    eax, dword ptr [esp + 0x2c]
10007ab0  mov     dword ptr [esp + 0x24], edx
10007ab4  mov     edx, dword ptr [esp + 0x18]
10007ab8  sub     eax, edx
10007aba  mov     dword ptr [0x1019470c], esi
10007ac0  sar     eax, cl
10007ac2  sub     esi, ebp
10007ac4  sar     esi, cl
10007ac6  mov     dword ptr [esp + 0x28], eax
10007aca  mov     eax, dword ptr [esp + 0x20]
10007ace  test    eax, eax
10007ad0  jle     0x10007bd0
10007ad6  mov     dword ptr [esp + 0x34], eax
10007ada  mov     eax, edx
10007adc  xor     ecx, ecx
10007ade  mov     cx, word ptr [ebx]
10007ae1  sar     eax, 0x10
10007ae4  cmp     ecx, eax
10007ae6  jle     0x10007b65
10007ae8  mov     ecx, dword ptr [esp + 0x38]
10007aec  mov     edx, ebp
10007aee  sar     edx, 0x10
10007af1  and     edx, ecx
10007af3  mov     ecx, dword ptr [esp + 0x3c]
10007af7  mov     word ptr [ebx], ax
10007afa  mov     eax, edi
10007afc  shl     edx, cl
10007afe  mov     ecx, dword ptr [esp + 0x40]
10007b02  add     ebx, 2
10007b05  sar     eax, 0x10
10007b08  and     eax, ecx
10007b0a  mov     ecx, dword ptr [esp + 0x44]
10007b0e  add     ecx, edx
10007b10  xor     edx, edx
10007b12  mov     dl, byte ptr [eax + ecx]
10007b15  mov     eax, dword ptr [esp + 0x48]
10007b19  xor     ecx, ecx
10007b1b  mov     eax, dword ptr [eax + edx*4]
10007b1e  xor     edx, edx
10007b20  mov     dword ptr [esp + 0x30], eax
10007b24  mov     cl, ah
10007b26  imul    ecx, dword ptr [0x1019430c]
10007b2d  mov     dl, byte ptr [esp + 0x32]
10007b31  and     eax, 0xff
10007b36  imul    edx, dword ptr [0x10194308]
10007b3d  imul    eax, dword ptr [0x10194310]
10007b44  shr     ecx, 0x15
10007b47  and     ecx, 0x3e0
10007b4d  shr     edx, 0x1a
10007b50  shr     eax, 0x10
10007b53  or      ecx, edx
10007b55  and     eax, 0x7c00
10007b5a  or      ecx, eax
10007b5c  mov     eax, dword ptr [esp + 0x14]
10007b60  mov     word ptr [eax], cx
10007b63  jmp     0x10007b6c
10007b65  mov     eax, dword ptr [esp + 0x14]
10007b69  add     ebx, 2
10007b6c  mov     ecx, dword ptr [0x10194310]
10007b72  add     eax, 2
10007b75  mov     dword ptr [esp + 0x14], eax
10007b79  mov     eax, dword ptr [esp + 0x24]
10007b7d  mov     edx, dword ptr [0x1019430c]
10007b83  add     edi, eax
10007b85  mov     eax, dword ptr [esp + 0x4c]
10007b89  add     ebp, esi
10007b8b  add     ecx, eax
10007b8d  mov     eax, dword ptr [0x10194308]
10007b92  mov     dword ptr [0x10194310], ecx
10007b98  mov     ecx, dword ptr [esp + 0x50]
10007b9c  add     edx, ecx
10007b9e  mov     ecx, dword ptr [esp + 0x28]
10007ba2  mov     dword ptr [0x1019430c], edx
10007ba8  mov     edx, dword ptr [esp + 0x54]
10007bac  add     eax, edx
10007bae  mov     edx, dword ptr [esp + 0x18]
10007bb2  mov     dword ptr [0x10194308], eax
10007bb7  mov     eax, dword ptr [esp + 0x34]
10007bbb  add     edx, ecx
10007bbd  dec     eax
10007bbe  mov     dword ptr [esp + 0x18], edx
10007bc2  mov     dword ptr [esp + 0x34], eax
10007bc6  jne     0x10007ada
10007bcc  mov     eax, dword ptr [esp + 0x20]
10007bd0  cmp     dword ptr [esp + 0x10], eax
10007bd4  jg      0x10007a34
10007bda  mov     esi, dword ptr [0x10194710]
10007be0  mov     ecx, dword ptr [0x10194708]
10007be6  mov     edx, dword ptr [esp + 0x10]
10007bea  test    edx, edx
10007bec  jle     0x10007da0
10007bf2  mov     eax, dword ptr [edx*4 + 0x101944f4]
10007bf9  mov     dword ptr [esp + 0x60], eax
10007bfd  mov     eax, dword ptr [0x101943a4]
10007c02  imul    eax, edx
10007c05  add     ecx, eax
10007c07  or      eax, 0xffffffff
10007c0a  mov     dword ptr [0x10194708], ecx
10007c10  or      ch, 1
10007c13  sar     ecx, 8
10007c16  xor     edx, edx
10007c18  div     ecx
10007c1a  mov     edx, dword ptr [0x101943a8]
10007c20  mov     ecx, dword ptr [esp + 0x10]
10007c24  imul    edx, ecx
10007c27  add     esi, edx
10007c29  mov     edx, dword ptr [esp + 0x60]
10007c2d  mov     dword ptr [0x10194710], esi
10007c33  sar     esi, 0x10
10007c36  shr     eax, 2
10007c39  imul    esi, eax
10007c3c  mov     dword ptr [0x10194704], esi
10007c42  sub     esi, edi
10007c44  sar     esi, 0xc
10007c47  imul    esi, edx
10007c4a  sar     esi, 4
10007c4d  mov     dword ptr [esp + 0x24], esi
10007c51  mov     esi, dword ptr [0x101943ac]
10007c57  imul    esi, ecx
10007c5a  mov     ecx, dword ptr [0x10194714]
10007c60  add     ecx, esi
10007c62  mov     dword ptr [0x10194714], ecx
10007c68  sar     ecx, 0x10
10007c6b  imul    ecx, eax
10007c6e  mov     dword ptr [0x1019470c], ecx
10007c74  sub     ecx, ebp
10007c76  sar     ecx, 0xc
10007c79  imul    ecx, edx
10007c7c  sar     eax, 4
10007c7f  imul    eax, dword ptr [esp + 0x2c]
10007c84  sar     ecx, 4
10007c87  mov     esi, ecx
10007c89  mov     ecx, dword ptr [esp + 0x18]
10007c8d  sub     eax, ecx
10007c8f  sar     eax, 0xc
10007c92  imul    eax, edx
10007c95  sar     eax, 4
10007c98  mov     dword ptr [esp + 0x28], eax
10007c9c  mov     eax, dword ptr [esp + 0x10]
10007ca0  test    eax, eax
10007ca2  jle     0x10007da0
10007ca8  mov     dword ptr [esp + 0x34], eax
10007cac  mov     eax, dword ptr [esp + 0x18]
10007cb0  xor     ecx, ecx
10007cb2  mov     cx, word ptr [ebx]
10007cb5  sar     eax, 0x10
10007cb8  cmp     ecx, eax
10007cba  jle     0x10007d39
10007cbc  mov     ecx, dword ptr [esp + 0x38]
10007cc0  mov     edx, ebp
10007cc2  sar     edx, 0x10
10007cc5  and     edx, ecx
10007cc7  mov     ecx, dword ptr [esp + 0x3c]
10007ccb  mov     word ptr [ebx], ax
10007cce  mov     eax, edi
10007cd0  shl     edx, cl
10007cd2  mov     ecx, dword ptr [esp + 0x40]
10007cd6  add     ebx, 2
10007cd9  sar     eax, 0x10
10007cdc  and     eax, ecx
10007cde  mov     ecx, dword ptr [esp + 0x44]
10007ce2  add     ecx, edx
10007ce4  xor     edx, edx
10007ce6  mov     dl, byte ptr [eax + ecx]
10007ce9  mov     eax, dword ptr [esp + 0x48]
10007ced  xor     ecx, ecx
10007cef  mov     eax, dword ptr [eax + edx*4]
10007cf2  xor     edx, edx
10007cf4  mov     dword ptr [esp + 0x30], eax
10007cf8  mov     cl, ah
10007cfa  imul    ecx, dword ptr [0x1019430c]
10007d01  mov     dl, byte ptr [esp + 0x32]
10007d05  and     eax, 0xff
10007d0a  imul    edx, dword ptr [0x10194308]
10007d11  imul    eax, dword ptr [0x10194310]
10007d18  shr     ecx, 0x15
10007d1b  and     ecx, 0x3e0
10007d21  shr     edx, 0x1a
10007d24  shr     eax, 0x10
10007d27  or      ecx, edx
10007d29  and     eax, 0x7c00
10007d2e  or      ecx, eax
10007d30  mov     eax, dword ptr [esp + 0x14]
10007d34  mov     word ptr [eax], cx
10007d37  jmp     0x10007d40
10007d39  mov     eax, dword ptr [esp + 0x14]
10007d3d  add     ebx, 2
10007d40  mov     ecx, dword ptr [0x10194310]
10007d46  add     eax, 2
10007d49  mov     dword ptr [esp + 0x14], eax
10007d4d  mov     eax, dword ptr [esp + 0x24]
10007d51  mov     edx, dword ptr [0x1019430c]
10007d57  add     edi, eax
10007d59  mov     eax, dword ptr [esp + 0x4c]
10007d5d  add     ebp, esi
10007d5f  add     ecx, eax
10007d61  mov     eax, dword ptr [0x10194308]
10007d66  mov     dword ptr [0x10194310], ecx
10007d6c  mov     ecx, dword ptr [esp + 0x50]
10007d70  add     edx, ecx
10007d72  mov     ecx, dword ptr [esp + 0x34]
10007d76  mov     dword ptr [0x1019430c], edx
10007d7c  mov     edx, dword ptr [esp + 0x54]
10007d80  add     eax, edx
10007d82  mov     edx, dword ptr [esp + 0x28]
10007d86  mov     dword ptr [0x10194308], eax
10007d8b  mov     eax, dword ptr [esp + 0x18]
10007d8f  add     eax, edx
10007d91  dec     ecx
10007d92  mov     dword ptr [esp + 0x18], eax
10007d96  mov     dword ptr [esp + 0x34], ecx
10007d9a  jne     0x10007cb0
10007da0  pop     edi
10007da1  pop     esi
10007da2  pop     ebp
10007da3  pop     ebx
10007da4  add     esp, 0x54
10007da7  ret     

; ---- Rop11_565  0x10007db0, 1224 bytes
10007db0  sub     esp, 0x54
10007db3  mov     ecx, dword ptr [0x10194384]
10007db9  mov     edx, dword ptr [0x1019449c]
10007dbf  mov     dword ptr [esp + 0xc], ecx
10007dc3  mov     ecx, dword ptr [0x101944b4]
10007dc9  mov     dword ptr [esp + 0x30], ecx
10007dcd  mov     ecx, dword ptr [0x101944a0]
10007dd3  mov     eax, dword ptr [0x10194380]
10007dd8  mov     dword ptr [esp + 0x34], ecx
10007ddc  mov     ecx, dword ptr [0x101944ac]
10007de2  mov     dword ptr [esp + 4], edx
10007de6  mov     edx, dword ptr [0x101944b8]
10007dec  mov     dword ptr [esp + 0x2c], ecx
10007df0  mov     ecx, dword ptr [0x101943b0]
10007df6  mov     dword ptr [esp + 0x28], edx
10007dfa  mov     edx, dword ptr [0x101944a4]
10007e00  mov     dword ptr [esp + 0x3c], ecx
10007e04  mov     ecx, dword ptr [0x101943b8]
10007e0a  mov     dword ptr [esp + 0x38], edx
10007e0e  mov     edx, dword ptr [0x101943c0]
10007e14  mov     dword ptr [esp + 0x44], ecx
10007e18  mov     ecx, dword ptr [0x10194388]
10007e1e  push    ebx
10007e1f  mov     ebx, dword ptr [0x101944e4]
10007e25  mov     dword ptr [esp + 0x14], eax
10007e29  mov     eax, dword ptr [0x101944b0]
10007e2e  mov     dword ptr [esp + 0x20], edx
10007e32  mov     edx, dword ptr [0x101943b4]
10007e38  push    ebp
10007e39  push    esi
10007e3a  push    edi
10007e3b  test    ecx, ecx
10007e3d  mov     dword ptr [esp + 0x10], eax
10007e41  mov     dword ptr [esp + 0x50], edx
10007e45  je      0x10007e7f
10007e47  mov     edx, dword ptr [0x101943a8]
10007e4d  mov     ecx, dword ptr [0x101943a4]
10007e53  mov     edi, dword ptr [0x10194710]
10007e59  mov     ebp, dword ptr [0x10194714]
10007e5f  mov     esi, dword ptr [0x101943ac]
10007e65  mov     dword ptr [esp + 0x10], eax
10007e69  mov     eax, dword ptr [0x10194708]
10007e6e  mov     dword ptr [esp + 0x24], edx
10007e72  mov     dword ptr [esp + 0x18], eax
10007e76  mov     dword ptr [esp + 0x28], ecx
10007e7a  jmp     0x1000816c
10007e7f  mov     ecx, dword ptr [0x10194708]
10007e85  or      eax, 0xffffffff
10007e88  mov     esi, ecx
10007e8a  xor     edx, edx
10007e8c  or      esi, 0x100
10007e92  mov     ebp, dword ptr [0x10194714]
10007e98  sar     esi, 8
10007e9b  div     esi
10007e9d  mov     esi, dword ptr [0x10194710]
10007ea3  mov     edx, dword ptr [esp + 0x10]
10007ea7  mov     edi, esi
10007ea9  sar     edi, 0x10
10007eac  sar     ebp, 0x10
10007eaf  shr     eax, 2
10007eb2  imul    edi, eax
10007eb5  imul    ebp, eax
10007eb8  sar     eax, 4
10007ebb  imul    eax, dword ptr [esp + 0x2c]
10007ec0  mov     dword ptr [esp + 0x18], eax
10007ec4  mov     eax, dword ptr [esp + 0x20]
10007ec8  cmp     edx, eax
10007eca  mov     dword ptr [0x10194704], edi
10007ed0  mov     dword ptr [0x1019470c], ebp
10007ed6  jle     0x100080ba
10007edc  mov     ecx, dword ptr [esp + 0x1c]
10007ee0  mov     eax, dword ptr [0x101943a8]
10007ee5  mov     edx, dword ptr [0x101943a4]
10007eeb  shl     eax, cl
10007eed  shl     edx, cl
10007eef  mov     dword ptr [esp + 0x5c], eax
10007ef3  mov     eax, dword ptr [0x101943ac]
10007ef8  shl     eax, cl
10007efa  mov     dword ptr [esp + 0x58], edx
10007efe  mov     dword ptr [esp + 0x60], eax
10007f02  jmp     0x10007f0e
10007f04  mov     edx, dword ptr [esp + 0x58]
10007f08  mov     esi, dword ptr [0x10194710]
10007f0e  mov     eax, dword ptr [0x10194708]
10007f13  add     eax, edx
10007f15  xor     edx, edx
10007f17  mov     ecx, eax
10007f19  mov     dword ptr [0x10194708], eax
10007f1e  or      ch, 1
10007f21  or      eax, 0xffffffff
10007f24  sar     ecx, 8
10007f27  div     ecx
10007f29  mov     edx, dword ptr [esp + 0x20]
10007f2d  mov     ecx, dword ptr [esp + 0x10]
10007f31  sub     ecx, edx
10007f33  mov     dword ptr [esp + 0x10], ecx
10007f37  mov     ecx, dword ptr [esp + 0x5c]
10007f3b  add     esi, ecx
10007f3d  mov     ecx, dword ptr [esp + 0x1c]
10007f41  mov     edx, esi
10007f43  mov     dword ptr [0x10194710], esi
10007f49  sar     edx, 0x10
10007f4c  mov     esi, dword ptr [0x10194714]
10007f52  shr     eax, 2
10007f55  imul    edx, eax
10007f58  mov     dword ptr [0x10194704], edx
10007f5e  sub     edx, edi
10007f60  sar     edx, cl
10007f62  mov     ecx, dword ptr [esp + 0x60]
10007f66  add     esi, ecx
10007f68  mov     ecx, dword ptr [esp + 0x1c]
10007f6c  mov     dword ptr [0x10194714], esi
10007f72  sar     esi, 0x10
10007f75  imul    esi, eax
10007f78  sar     eax, 4
10007f7b  imul    eax, dword ptr [esp + 0x2c]
10007f80  mov     dword ptr [esp + 0x24], edx
10007f84  mov     edx, dword ptr [esp + 0x18]
10007f88  sub     eax, edx
10007f8a  mov     dword ptr [0x1019470c], esi
10007f90  sar     eax, cl
10007f92  sub     esi, ebp
10007f94  sar     esi, cl
10007f96  mov     dword ptr [esp + 0x28], eax
10007f9a  mov     eax, dword ptr [esp + 0x20]
10007f9e  test    eax, eax
10007fa0  jle     0x100080a0
10007fa6  mov     dword ptr [esp + 0x34], eax
10007faa  mov     eax, edx
10007fac  xor     ecx, ecx
10007fae  mov     cx, word ptr [ebx]
10007fb1  sar     eax, 0x10
10007fb4  cmp     ecx, eax
10007fb6  jle     0x10008035
10007fb8  mov     ecx, dword ptr [esp + 0x38]
10007fbc  mov     edx, ebp
10007fbe  sar     edx, 0x10
10007fc1  and     edx, ecx
10007fc3  mov     ecx, dword ptr [esp + 0x3c]
10007fc7  mov     word ptr [ebx], ax
10007fca  mov     eax, edi
10007fcc  shl     edx, cl
10007fce  mov     ecx, dword ptr [esp + 0x40]
10007fd2  add     ebx, 2
10007fd5  sar     eax, 0x10
10007fd8  and     eax, ecx
10007fda  mov     ecx, dword ptr [esp + 0x44]
10007fde  add     ecx, edx
10007fe0  xor     edx, edx
10007fe2  mov     dl, byte ptr [eax + ecx]
10007fe5  mov     eax, dword ptr [esp + 0x48]
10007fe9  xor     ecx, ecx
10007feb  mov     eax, dword ptr [eax + edx*4]
10007fee  xor     edx, edx
10007ff0  mov     dword ptr [esp + 0x30], eax
10007ff4  mov     cl, ah
10007ff6  imul    ecx, dword ptr [0x1019430c]
10007ffd  mov     dl, byte ptr [esp + 0x32]
10008001  and     eax, 0xff
10008006  imul    edx, dword ptr [0x10194308]
1000800d  imul    eax, dword ptr [0x10194310]
10008014  shr     ecx, 0x14
10008017  and     ecx, 0x7e0
1000801d  shr     edx, 0x1a
10008020  shr     eax, 0xf
10008023  or      ecx, edx
10008025  and     eax, 0xf800
1000802a  or      ecx, eax
1000802c  mov     eax, dword ptr [esp + 0x14]
10008030  mov     word ptr [eax], cx
10008033  jmp     0x1000803c
10008035  mov     eax, dword ptr [esp + 0x14]
10008039  add     ebx, 2
1000803c  mov     ecx, dword ptr [0x10194310]
10008042  add     eax, 2
10008045  mov     dword ptr [esp + 0x14], eax
10008049  mov     eax, dword ptr [esp + 0x24]
1000804d  mov     edx, dword ptr [0x1019430c]
10008053  add     edi, eax
10008055  mov     eax, dword ptr [esp + 0x4c]
10008059  add     ebp, esi
1000805b  add     ecx, eax
1000805d  mov     eax, dword ptr [0x10194308]
10008062  mov     dword ptr [0x10194310], ecx
10008068  mov     ecx, dword ptr [esp + 0x50]
1000806c  add     edx, ecx
1000806e  mov     ecx, dword ptr [esp + 0x28]
10008072  mov     dword ptr [0x1019430c], edx
10008078  mov     edx, dword ptr [esp + 0x54]
1000807c  add     eax, edx
1000807e  mov     edx, dword ptr [esp + 0x18]
10008082  mov     dword ptr [0x10194308], eax
10008087  mov     eax, dword ptr [esp + 0x34]
1000808b  add     edx, ecx
1000808d  dec     eax
1000808e  mov     dword ptr [esp + 0x18], edx
10008092  mov     dword ptr [esp + 0x34], eax
10008096  jne     0x10007faa
1000809c  mov     eax, dword ptr [esp + 0x20]
100080a0  cmp     dword ptr [esp + 0x10], eax
100080a4  jg      0x10007f04
100080aa  mov     esi, dword ptr [0x10194710]
100080b0  mov     ecx, dword ptr [0x10194708]
100080b6  mov     edx, dword ptr [esp + 0x10]
100080ba  test    edx, edx
100080bc  jle     0x10008270
100080c2  mov     eax, dword ptr [edx*4 + 0x101944f4]
100080c9  mov     dword ptr [esp + 0x60], eax
100080cd  mov     eax, dword ptr [0x101943a4]
100080d2  imul    eax, edx
100080d5  add     ecx, eax
100080d7  or      eax, 0xffffffff
100080da  mov     dword ptr [0x10194708], ecx
100080e0  or      ch, 1
100080e3  sar     ecx, 8
100080e6  xor     edx, edx
100080e8  div     ecx
100080ea  mov     edx, dword ptr [0x101943a8]
100080f0  mov     ecx, dword ptr [esp + 0x10]
100080f4  imul    edx, ecx
100080f7  add     esi, edx
100080f9  mov     edx, dword ptr [esp + 0x60]
100080fd  mov     dword ptr [0x10194710], esi
10008103  sar     esi, 0x10
10008106  shr     eax, 2
10008109  imul    esi, eax
1000810c  mov     dword ptr [0x10194704], esi
10008112  sub     esi, edi
10008114  sar     esi, 0xc
10008117  imul    esi, edx
1000811a  sar     esi, 4
1000811d  mov     dword ptr [esp + 0x24], esi
10008121  mov     esi, dword ptr [0x101943ac]
10008127  imul    esi, ecx
1000812a  mov     ecx, dword ptr [0x10194714]
10008130  add     ecx, esi
10008132  mov     dword ptr [0x10194714], ecx
10008138  sar     ecx, 0x10
1000813b  imul    ecx, eax
1000813e  mov     dword ptr [0x1019470c], ecx
10008144  sub     ecx, ebp
10008146  sar     ecx, 0xc
10008149  imul    ecx, edx
1000814c  sar     eax, 4
1000814f  imul    eax, dword ptr [esp + 0x2c]
10008154  sar     ecx, 4
10008157  mov     esi, ecx
10008159  mov     ecx, dword ptr [esp + 0x18]
1000815d  sub     eax, ecx
1000815f  sar     eax, 0xc
10008162  imul    eax, edx
10008165  sar     eax, 4
10008168  mov     dword ptr [esp + 0x28], eax
1000816c  mov     eax, dword ptr [esp + 0x10]
10008170  test    eax, eax
10008172  jle     0x10008270
10008178  mov     dword ptr [esp + 0x34], eax
1000817c  mov     eax, dword ptr [esp + 0x18]
10008180  xor     ecx, ecx
10008182  mov     cx, word ptr [ebx]
10008185  sar     eax, 0x10
10008188  cmp     ecx, eax
1000818a  jle     0x10008209
1000818c  mov     ecx, dword ptr [esp + 0x38]
10008190  mov     edx, ebp
10008192  sar     edx, 0x10
10008195  and     edx, ecx
10008197  mov     ecx, dword ptr [esp + 0x3c]
1000819b  mov     word ptr [ebx], ax
1000819e  mov     eax, edi
100081a0  shl     edx, cl
100081a2  mov     ecx, dword ptr [esp + 0x40]
100081a6  add     ebx, 2
100081a9  sar     eax, 0x10
100081ac  and     eax, ecx
100081ae  mov     ecx, dword ptr [esp + 0x44]
100081b2  add     ecx, edx
100081b4  xor     edx, edx
100081b6  mov     dl, byte ptr [eax + ecx]
100081b9  mov     eax, dword ptr [esp + 0x48]
100081bd  xor     ecx, ecx
100081bf  mov     eax, dword ptr [eax + edx*4]
100081c2  xor     edx, edx
100081c4  mov     dword ptr [esp + 0x30], eax
100081c8  mov     cl, ah
100081ca  imul    ecx, dword ptr [0x1019430c]
100081d1  mov     dl, byte ptr [esp + 0x32]
100081d5  and     eax, 0xff
100081da  imul    edx, dword ptr [0x10194308]
100081e1  imul    eax, dword ptr [0x10194310]
100081e8  shr     ecx, 0x14
100081eb  and     ecx, 0x7e0
100081f1  shr     edx, 0x1a
100081f4  shr     eax, 0xf
100081f7  or      ecx, edx
100081f9  and     eax, 0xf800
100081fe  or      ecx, eax
10008200  mov     eax, dword ptr [esp + 0x14]
10008204  mov     word ptr [eax], cx
10008207  jmp     0x10008210
10008209  mov     eax, dword ptr [esp + 0x14]
1000820d  add     ebx, 2
10008210  mov     ecx, dword ptr [0x10194310]
10008216  add     eax, 2
10008219  mov     dword ptr [esp + 0x14], eax
1000821d  mov     eax, dword ptr [esp + 0x24]
10008221  mov     edx, dword ptr [0x1019430c]
10008227  add     edi, eax
10008229  mov     eax, dword ptr [esp + 0x4c]
1000822d  add     ebp, esi
1000822f  add     ecx, eax
10008231  mov     eax, dword ptr [0x10194308]
10008236  mov     dword ptr [0x10194310], ecx
1000823c  mov     ecx, dword ptr [esp + 0x50]
10008240  add     edx, ecx
10008242  mov     ecx, dword ptr [esp + 0x34]
10008246  mov     dword ptr [0x1019430c], edx
1000824c  mov     edx, dword ptr [esp + 0x54]
10008250  add     eax, edx
10008252  mov     edx, dword ptr [esp + 0x28]
10008256  mov     dword ptr [0x10194308], eax
1000825b  mov     eax, dword ptr [esp + 0x18]
1000825f  add     eax, edx
10008261  dec     ecx
10008262  mov     dword ptr [esp + 0x18], eax
10008266  mov     dword ptr [esp + 0x34], ecx
1000826a  jne     0x10008180
10008270  pop     edi
10008271  pop     esi
10008272  pop     ebp
10008273  pop     ebx
10008274  add     esp, 0x54
10008277  ret     

; ---- Rop12_555  0x10008280, 1428 bytes
10008280  sub     esp, 0x54
10008283  mov     ecx, dword ptr [0x1019449c]
10008289  mov     edx, dword ptr [0x101944b4]
1000828f  mov     eax, dword ptr [0x10194380]
10008294  mov     dword ptr [esp + 0x14], ecx
10008298  mov     ecx, dword ptr [0x101944b8]
1000829e  mov     dword ptr [esp + 0x38], edx
100082a2  mov     edx, dword ptr [0x101944a0]
100082a8  mov     dword ptr [esp + 0x30], ecx
100082ac  mov     ecx, dword ptr [0x101944a4]
100082b2  mov     dword ptr [esp + 0x3c], edx
100082b6  mov     edx, dword ptr [0x101944ac]
100082bc  mov     dword ptr [esp + 0x40], ecx
100082c0  mov     ecx, dword ptr [0x101944e4]
100082c6  push    ebx
100082c7  mov     ebx, dword ptr [0x10194384]
100082cd  mov     dword ptr [esp + 0x14], ecx
100082d1  mov     ecx, dword ptr [0x10194388]
100082d7  mov     dword ptr [esp + 0x10], eax
100082db  mov     eax, dword ptr [0x101944b0]
100082e0  mov     dword ptr [esp + 0x38], edx
100082e4  mov     edx, dword ptr [0x101943c0]
100082ea  push    ebp
100082eb  push    esi
100082ec  push    edi
100082ed  test    ecx, ecx
100082ef  mov     dword ptr [esp + 0x60], ebx
100082f3  mov     dword ptr [esp + 0x10], eax
100082f7  mov     dword ptr [esp + 0x2c], edx
100082fb  je      0x10008397
10008301  mov     esi, dword ptr [0x10194710]
10008307  mov     edi, dword ptr [0x10194714]
1000830d  mov     ecx, dword ptr [0x101943ac]
10008313  mov     edx, dword ptr [0x101943a4]
10008319  mov     ebp, dword ptr [0x10194708]
1000831f  mov     ebx, eax
10008321  mov     eax, dword ptr [0x101943a8]
10008326  mov     dword ptr [esp + 0x10], ebx
1000832a  mov     dword ptr [esp + 0x14], eax
1000832e  mov     dword ptr [esp + 0x18], ecx
10008332  mov     dword ptr [esp + 0x28], edx
10008336  mov     dword ptr [0x10194704], esi
1000833c  mov     dword ptr [0x1019470c], edi
10008342  call    0x10015d70   ; Rop_SetupConstants
10008347  mov     eax, dword ptr [0x10194318]
1000834c  mov     ecx, dword ptr [0x10194320]
10008352  mov     edx, dword ptr [0x10194314]
10008358  mov     dword ptr [0x10194310], eax
1000835d  mov     eax, dword ptr [esp + 0x10]
10008361  mov     dword ptr [0x1019430c], ecx
10008367  mov     ecx, dword ptr [esp + 0x14]
1000836b  mov     dword ptr [0x10194308], edx
10008371  mov     edx, dword ptr [esp + 0x18]
10008375  imul    ecx, eax
10008378  imul    edx, eax
1000837b  mov     ebx, dword ptr [ebx*4 + 0x101944f4]
10008382  add     ecx, esi
10008384  add     edx, edi
10008386  mov     dword ptr [0x10194704], ecx
1000838c  mov     dword ptr [0x1019470c], edx
10008392  jmp     0x100086cb
10008397  mov     ecx, dword ptr [0x10194708]
1000839d  or      eax, 0xffffffff
100083a0  or      ch, 1
100083a3  xor     edx, edx
100083a5  sar     ecx, 8
100083a8  div     ecx
100083aa  mov     esi, dword ptr [0x10194710]
100083b0  mov     edi, dword ptr [0x10194714]
100083b6  sar     esi, 0x10
100083b9  sar     edi, 0x10
100083bc  mov     ebp, eax
100083be  shr     ebp, 2
100083c1  imul    esi, ebp
100083c4  imul    edi, ebp
100083c7  mov     dword ptr [0x10194704], esi
100083cd  mov     dword ptr [0x1019470c], edi
100083d3  call    0x10015d70   ; Rop_SetupConstants
100083d8  mov     eax, dword ptr [0x10194320]
100083dd  mov     ecx, dword ptr [0x10194314]
100083e3  mov     edx, dword ptr [0x10194318]
100083e9  mov     dword ptr [0x1019430c], eax
100083ee  mov     eax, dword ptr [esp + 0x10]
100083f2  mov     dword ptr [0x10194308], ecx
100083f8  mov     ecx, dword ptr [esp + 0x1c]
100083fc  mov     dword ptr [0x10194310], edx
10008402  sar     ebp, 4
10008405  imul    ebp, dword ptr [esp + 0x2c]
1000840a  cmp     eax, ecx
1000840c  jle     0x10008616
10008412  mov     edx, dword ptr [0x101943a8]
10008418  mov     eax, dword ptr [0x101943a4]
1000841d  mov     ecx, ebx
1000841f  shl     edx, cl
10008421  shl     eax, cl
10008423  mov     dword ptr [esp + 0x58], edx
10008427  mov     edx, dword ptr [0x101943ac]
1000842d  shl     edx, cl
1000842f  mov     dword ptr [esp + 0x54], eax
10008433  mov     dword ptr [esp + 0x5c], edx
10008437  jmp     0x1000843d
10008439  mov     eax, dword ptr [esp + 0x54]
1000843d  mov     ecx, dword ptr [0x10194708]
10008443  xor     edx, edx
10008445  add     ecx, eax
10008447  or      eax, 0xffffffff
1000844a  mov     dword ptr [0x10194708], ecx
10008450  or      ch, 1
10008453  sar     ecx, 8
10008456  div     ecx
10008458  mov     edx, dword ptr [esp + 0x1c]
1000845c  mov     ecx, dword ptr [esp + 0x10]
10008460  sub     ecx, edx
10008462  mov     edx, dword ptr [esp + 0x58]
10008466  mov     dword ptr [esp + 0x10], ecx
1000846a  mov     ecx, dword ptr [0x10194710]
10008470  add     ecx, edx
10008472  mov     dword ptr [0x10194710], ecx
10008478  sar     ecx, 0x10
1000847b  shr     eax, 2
1000847e  imul    ecx, eax
10008481  mov     edx, ecx
10008483  mov     ecx, ebx
10008485  mov     dword ptr [0x10194704], edx
1000848b  sub     edx, esi
1000848d  sar     edx, cl
1000848f  mov     ecx, dword ptr [0x10194714]
10008495  mov     dword ptr [esp + 0x14], edx
10008499  mov     edx, dword ptr [esp + 0x5c]
1000849d  add     ecx, edx
1000849f  mov     dword ptr [0x10194714], ecx
100084a5  sar     ecx, 0x10
100084a8  imul    ecx, eax
100084ab  sar     eax, 4
100084ae  imul    eax, dword ptr [esp + 0x2c]
100084b3  mov     edx, ecx
100084b5  mov     ecx, ebx
100084b7  mov     dword ptr [0x1019470c], edx
100084bd  sub     edx, edi
100084bf  sub     eax, ebp
100084c1  sar     edx, cl
100084c3  sar     eax, cl
100084c5  mov     dword ptr [esp + 0x18], edx
100084c9  mov     dword ptr [esp + 0x28], eax
100084cd  call    0x10015d70   ; Rop_SetupConstants
100084d2  mov     edx, dword ptr [0x10194318]
100084d8  mov     ecx, dword ptr [0x10194310]
100084de  mov     eax, dword ptr [0x10194320]
100084e3  sub     edx, ecx
100084e5  mov     ecx, ebx
100084e7  sar     edx, cl
100084e9  mov     ecx, dword ptr [0x1019430c]
100084ef  sub     eax, ecx
100084f1  mov     ecx, ebx
100084f3  sar     eax, cl
100084f5  mov     ecx, dword ptr [0x10194308]
100084fb  mov     dword ptr [esp + 0x34], eax
100084ff  mov     eax, dword ptr [0x10194314]
10008504  sub     eax, ecx
10008506  mov     ecx, ebx
10008508  sar     eax, cl
1000850a  mov     dword ptr [esp + 0x38], eax
1000850e  mov     eax, dword ptr [esp + 0x1c]
10008512  test    eax, eax
10008514  jle     0x10008608
1000851a  mov     dword ptr [esp + 0x3c], eax
1000851e  mov     eax, dword ptr [esp + 0x20]
10008522  mov     ecx, ebp
10008524  sar     ecx, 0x10
10008527  mov     word ptr [eax], cx
1000852a  mov     ecx, dword ptr [esp + 0x40]
1000852e  add     eax, 2
10008531  mov     ebx, dword ptr [esp + 0x48]
10008535  mov     dword ptr [esp + 0x20], eax
10008539  mov     eax, edi
1000853b  sar     eax, 0x10
1000853e  and     eax, ecx
10008540  mov     ecx, dword ptr [esp + 0x44]
10008544  shl     eax, cl
10008546  mov     ecx, esi
10008548  sar     ecx, 0x10
1000854b  and     ecx, ebx
1000854d  mov     ebx, dword ptr [esp + 0x4c]
10008551  add     ebx, eax
10008553  xor     eax, eax
10008555  mov     al, byte ptr [ecx + ebx]
10008558  mov     ecx, dword ptr [esp + 0x50]
1000855c  xor     ebx, ebx
1000855e  mov     eax, dword ptr [ecx + eax*4]
10008561  xor     ecx, ecx
10008563  mov     dword ptr [esp + 0x30], eax
10008567  mov     cl, ah
10008569  imul    ecx, dword ptr [0x1019430c]
10008570  mov     bl, byte ptr [esp + 0x32]
10008574  and     eax, 0xff
10008579  imul    ebx, dword ptr [0x10194308]
10008580  imul    eax, dword ptr [0x10194310]
10008587  shr     ecx, 0x15
1000858a  and     ecx, 0x3e0
10008590  shr     ebx, 0x1a
10008593  shr     eax, 0x10
10008596  or      ecx, ebx
10008598  and     eax, 0x7c00
1000859d  or      ecx, eax
1000859f  mov     eax, dword ptr [esp + 0x24]
100085a3  mov     word ptr [eax], cx
100085a6  mov     ecx, dword ptr [esp + 0x14]
100085aa  mov     ebx, dword ptr [0x10194310]
100085b0  add     eax, 2
100085b3  mov     dword ptr [esp + 0x24], eax
100085b7  mov     eax, dword ptr [esp + 0x18]
100085bb  add     esi, ecx
100085bd  mov     ecx, dword ptr [0x1019430c]
100085c3  add     edi, eax
100085c5  mov     eax, dword ptr [esp + 0x34]
100085c9  add     ebx, edx
100085cb  add     ecx, eax
100085cd  mov     eax, dword ptr [esp + 0x3c]
100085d1  mov     dword ptr [0x10194310], ebx
100085d7  mov     ebx, dword ptr [0x10194308]
100085dd  mov     dword ptr [0x1019430c], ecx
100085e3  mov     ecx, dword ptr [esp + 0x38]
100085e7  add     ebx, ecx
100085e9  mov     ecx, dword ptr [esp + 0x28]
100085ed  add     ebp, ecx
100085ef  dec     eax
100085f0  mov     dword ptr [0x10194308], ebx
100085f6  mov     dword ptr [esp + 0x3c], eax
100085fa  jne     0x1000851e
10008600  mov     ebx, dword ptr [esp + 0x60]
10008604  mov     eax, dword ptr [esp + 0x1c]
10008608  mov     ecx, dword ptr [esp + 0x10]
1000860c  cmp     ecx, eax
1000860e  jg      0x10008439
10008614  mov     eax, ecx
10008616  test    eax, eax
10008618  jle     0x1000880c
1000861e  mov     edx, dword ptr [0x101943a4]
10008624  mov     ecx, dword ptr [0x10194708]
1000862a  imul    edx, eax
1000862d  mov     ebx, dword ptr [eax*4 + 0x101944f4]
10008634  add     ecx, edx
10008636  mov     dword ptr [0x10194708], ecx
1000863c  or      ch, 1
1000863f  sar     ecx, 8
10008642  or      eax, 0xffffffff
10008645  xor     edx, edx
10008647  div     ecx
10008649  mov     edx, dword ptr [0x101943a8]
1000864f  mov     ecx, dword ptr [0x10194710]
10008655  imul    edx, dword ptr [esp + 0x10]
1000865a  add     ecx, edx
1000865c  mov     edx, dword ptr [0x101943ac]
10008662  mov     dword ptr [0x10194710], ecx
10008668  imul    edx, dword ptr [esp + 0x10]
1000866d  sar     ecx, 0x10
10008670  shr     eax, 2
10008673  imul    ecx, eax
10008676  mov     dword ptr [0x10194704], ecx
1000867c  sub     ecx, esi
1000867e  sar     ecx, 0xc
10008681  imul    ecx, ebx
10008684  sar     ecx, 4
10008687  mov     dword ptr [esp + 0x14], ecx
1000868b  mov     ecx, dword ptr [0x10194714]
10008691  add     ecx, edx
10008693  mov     dword ptr [0x10194714], ecx
10008699  sar     ecx, 0x10
1000869c  imul    ecx, eax
1000869f  sar     eax, 4
100086a2  imul    eax, dword ptr [esp + 0x2c]
100086a7  mov     dword ptr [0x1019470c], ecx
100086ad  sub     ecx, edi
100086af  sub     eax, ebp
100086b1  sar     ecx, 0xc
100086b4  sar     eax, 0xc
100086b7  imul    ecx, ebx
100086ba  imul    eax, ebx
100086bd  sar     ecx, 4
100086c0  sar     eax, 4
100086c3  mov     dword ptr [esp + 0x18], ecx
100086c7  mov     dword ptr [esp + 0x28], eax
100086cb  call    0x10015d70   ; Rop_SetupConstants
100086d0  mov     edx, dword ptr [0x10194318]
100086d6  mov     eax, dword ptr [0x10194310]
100086db  mov     ecx, dword ptr [0x1019430c]
100086e1  sub     edx, eax
100086e3  mov     eax, dword ptr [0x10194320]
100086e8  sub     eax, ecx
100086ea  mov     ecx, dword ptr [0x10194308]
100086f0  sar     eax, 0xc
100086f3  imul    eax, ebx
100086f6  sar     eax, 4
100086f9  mov     dword ptr [esp + 0x34], eax
100086fd  mov     eax, dword ptr [0x10194314]
10008702  sub     eax, ecx
10008704  sar     eax, 0xc
10008707  imul    eax, ebx
1000870a  sar     edx, 0xc
1000870d  imul    edx, ebx
10008710  sar     eax, 4
10008713  mov     dword ptr [esp + 0x38], eax
10008717  mov     eax, dword ptr [esp + 0x10]
1000871b  sar     edx, 4
1000871e  test    eax, eax
10008720  jle     0x1000880c
10008726  mov     dword ptr [esp + 0x3c], eax
1000872a  mov     eax, dword ptr [esp + 0x20]
1000872e  mov     ecx, ebp
10008730  sar     ecx, 0x10
10008733  mov     word ptr [eax], cx
10008736  mov     ecx, dword ptr [esp + 0x40]
1000873a  add     eax, 2
1000873d  mov     ebx, dword ptr [esp + 0x48]
10008741  mov     dword ptr [esp + 0x20], eax
10008745  mov     eax, edi
10008747  sar     eax, 0x10
1000874a  and     eax, ecx
1000874c  mov     ecx, dword ptr [esp + 0x44]
10008750  shl     eax, cl
10008752  mov     ecx, esi
10008754  sar     ecx, 0x10
10008757  and     ecx, ebx
10008759  mov     ebx, dword ptr [esp + 0x4c]
1000875d  add     ebx, eax
1000875f  xor     eax, eax
10008761  mov     al, byte ptr [ecx + ebx]
10008764  mov     ecx, dword ptr [esp + 0x50]
10008768  xor     ebx, ebx
1000876a  mov     eax, dword ptr [ecx + eax*4]
1000876d  xor     ecx, ecx
1000876f  mov     dword ptr [esp + 0x30], eax
10008773  mov     cl, ah
10008775  imul    ecx, dword ptr [0x1019430c]
1000877c  mov     bl, byte ptr [esp + 0x32]
10008780  and     eax, 0xff
10008785  imul    ebx, dword ptr [0x10194308]
1000878c  imul    eax, dword ptr [0x10194310]
10008793  shr     ecx, 0x15
10008796  and     ecx, 0x3e0
1000879c  shr     ebx, 0x1a
1000879f  shr     eax, 0x10
100087a2  or      ecx, ebx
100087a4  and     eax, 0x7c00
100087a9  or      ecx, eax
100087ab  mov     eax, dword ptr [esp + 0x24]
100087af  mov     word ptr [eax], cx
100087b2  mov     ecx, dword ptr [esp + 0x14]
100087b6  mov     ebx, dword ptr [0x10194310]
100087bc  add     eax, 2
100087bf  mov     dword ptr [esp + 0x24], eax
100087c3  mov     eax, dword ptr [esp + 0x18]
100087c7  add     esi, ecx
100087c9  mov     ecx, dword ptr [0x1019430c]
100087cf  add     edi, eax
100087d1  mov     eax, dword ptr [esp + 0x34]
100087d5  add     ebx, edx
100087d7  add     ecx, eax
100087d9  mov     eax, dword ptr [esp + 0x3c]
100087dd  mov     dword ptr [0x10194310], ebx
100087e3  mov     ebx, dword ptr [0x10194308]
100087e9  mov     dword ptr [0x1019430c], ecx
100087ef  mov     ecx, dword ptr [esp + 0x38]
100087f3  add     ebx, ecx
100087f5  mov     ecx, dword ptr [esp + 0x28]
100087f9  add     ebp, ecx
100087fb  dec     eax
100087fc  mov     dword ptr [0x10194308], ebx
10008802  mov     dword ptr [esp + 0x3c], eax
10008806  jne     0x1000872a
1000880c  pop     edi
1000880d  pop     esi
1000880e  pop     ebp
1000880f  pop     ebx
10008810  add     esp, 0x54
10008813  ret     

; ---- Rop12_565  0x10008820, 1428 bytes
10008820  sub     esp, 0x54
10008823  mov     ecx, dword ptr [0x1019449c]
10008829  mov     edx, dword ptr [0x101944b4]
1000882f  mov     eax, dword ptr [0x10194380]
10008834  mov     dword ptr [esp + 0x14], ecx
10008838  mov     ecx, dword ptr [0x101944b8]
1000883e  mov     dword ptr [esp + 0x38], edx
10008842  mov     edx, dword ptr [0x101944a0]
10008848  mov     dword ptr [esp + 0x30], ecx
1000884c  mov     ecx, dword ptr [0x101944a4]
10008852  mov     dword ptr [esp + 0x3c], edx
10008856  mov     edx, dword ptr [0x101944ac]
1000885c  mov     dword ptr [esp + 0x40], ecx
10008860  mov     ecx, dword ptr [0x101944e4]
10008866  push    ebx
10008867  mov     ebx, dword ptr [0x10194384]
1000886d  mov     dword ptr [esp + 0x14], ecx
10008871  mov     ecx, dword ptr [0x10194388]
10008877  mov     dword ptr [esp + 0x10], eax
1000887b  mov     eax, dword ptr [0x101944b0]
10008880  mov     dword ptr [esp + 0x38], edx
10008884  mov     edx, dword ptr [0x101943c0]
1000888a  push    ebp
1000888b  push    esi
1000888c  push    edi
1000888d  test    ecx, ecx
1000888f  mov     dword ptr [esp + 0x60], ebx
10008893  mov     dword ptr [esp + 0x10], eax
10008897  mov     dword ptr [esp + 0x2c], edx
1000889b  je      0x10008937
100088a1  mov     esi, dword ptr [0x10194710]
100088a7  mov     edi, dword ptr [0x10194714]
100088ad  mov     ecx, dword ptr [0x101943ac]
100088b3  mov     edx, dword ptr [0x101943a4]
100088b9  mov     ebp, dword ptr [0x10194708]
100088bf  mov     ebx, eax
100088c1  mov     eax, dword ptr [0x101943a8]
100088c6  mov     dword ptr [esp + 0x10], ebx
100088ca  mov     dword ptr [esp + 0x14], eax
100088ce  mov     dword ptr [esp + 0x18], ecx
100088d2  mov     dword ptr [esp + 0x28], edx
100088d6  mov     dword ptr [0x10194704], esi
100088dc  mov     dword ptr [0x1019470c], edi
100088e2  call    0x10015d70   ; Rop_SetupConstants
100088e7  mov     eax, dword ptr [0x10194318]
100088ec  mov     ecx, dword ptr [0x10194320]
100088f2  mov     edx, dword ptr [0x10194314]
100088f8  mov     dword ptr [0x10194310], eax
100088fd  mov     eax, dword ptr [esp + 0x10]
10008901  mov     dword ptr [0x1019430c], ecx
10008907  mov     ecx, dword ptr [esp + 0x14]
1000890b  mov     dword ptr [0x10194308], edx
10008911  mov     edx, dword ptr [esp + 0x18]
10008915  imul    ecx, eax
10008918  imul    edx, eax
1000891b  mov     ebx, dword ptr [ebx*4 + 0x101944f4]
10008922  add     ecx, esi
10008924  add     edx, edi
10008926  mov     dword ptr [0x10194704], ecx
1000892c  mov     dword ptr [0x1019470c], edx
10008932  jmp     0x10008c6b
10008937  mov     ecx, dword ptr [0x10194708]
1000893d  or      eax, 0xffffffff
10008940  or      ch, 1
10008943  xor     edx, edx
10008945  sar     ecx, 8
10008948  div     ecx
1000894a  mov     esi, dword ptr [0x10194710]
10008950  mov     edi, dword ptr [0x10194714]
10008956  sar     esi, 0x10
10008959  sar     edi, 0x10
1000895c  mov     ebp, eax
1000895e  shr     ebp, 2
10008961  imul    esi, ebp
10008964  imul    edi, ebp
10008967  mov     dword ptr [0x10194704], esi
1000896d  mov     dword ptr [0x1019470c], edi
10008973  call    0x10015d70   ; Rop_SetupConstants
10008978  mov     eax, dword ptr [0x10194320]
1000897d  mov     ecx, dword ptr [0x10194314]
10008983  mov     edx, dword ptr [0x10194318]
10008989  mov     dword ptr [0x1019430c], eax
1000898e  mov     eax, dword ptr [esp + 0x10]
10008992  mov     dword ptr [0x10194308], ecx
10008998  mov     ecx, dword ptr [esp + 0x1c]
1000899c  mov     dword ptr [0x10194310], edx
100089a2  sar     ebp, 4
100089a5  imul    ebp, dword ptr [esp + 0x2c]
100089aa  cmp     eax, ecx
100089ac  jle     0x10008bb6
100089b2  mov     edx, dword ptr [0x101943a8]
100089b8  mov     eax, dword ptr [0x101943a4]
100089bd  mov     ecx, ebx
100089bf  shl     edx, cl
100089c1  shl     eax, cl
100089c3  mov     dword ptr [esp + 0x58], edx
100089c7  mov     edx, dword ptr [0x101943ac]
100089cd  shl     edx, cl
100089cf  mov     dword ptr [esp + 0x54], eax
100089d3  mov     dword ptr [esp + 0x5c], edx
100089d7  jmp     0x100089dd
100089d9  mov     eax, dword ptr [esp + 0x54]
100089dd  mov     ecx, dword ptr [0x10194708]
100089e3  xor     edx, edx
100089e5  add     ecx, eax
100089e7  or      eax, 0xffffffff
100089ea  mov     dword ptr [0x10194708], ecx
100089f0  or      ch, 1
100089f3  sar     ecx, 8
100089f6  div     ecx
100089f8  mov     edx, dword ptr [esp + 0x1c]
100089fc  mov     ecx, dword ptr [esp + 0x10]
10008a00  sub     ecx, edx
10008a02  mov     edx, dword ptr [esp + 0x58]
10008a06  mov     dword ptr [esp + 0x10], ecx
10008a0a  mov     ecx, dword ptr [0x10194710]
10008a10  add     ecx, edx
10008a12  mov     dword ptr [0x10194710], ecx
10008a18  sar     ecx, 0x10
10008a1b  shr     eax, 2
10008a1e  imul    ecx, eax
10008a21  mov     edx, ecx
10008a23  mov     ecx, ebx
10008a25  mov     dword ptr [0x10194704], edx
10008a2b  sub     edx, esi
10008a2d  sar     edx, cl
10008a2f  mov     ecx, dword ptr [0x10194714]
10008a35  mov     dword ptr [esp + 0x14], edx
10008a39  mov     edx, dword ptr [esp + 0x5c]
10008a3d  add     ecx, edx
10008a3f  mov     dword ptr [0x10194714], ecx
10008a45  sar     ecx, 0x10
10008a48  imul    ecx, eax
10008a4b  sar     eax, 4
10008a4e  imul    eax, dword ptr [esp + 0x2c]
10008a53  mov     edx, ecx
10008a55  mov     ecx, ebx
10008a57  mov     dword ptr [0x1019470c], edx
10008a5d  sub     edx, edi
10008a5f  sub     eax, ebp
10008a61  sar     edx, cl
10008a63  sar     eax, cl
10008a65  mov     dword ptr [esp + 0x18], edx
10008a69  mov     dword ptr [esp + 0x28], eax
10008a6d  call    0x10015d70   ; Rop_SetupConstants
10008a72  mov     edx, dword ptr [0x10194318]
10008a78  mov     ecx, dword ptr [0x10194310]
10008a7e  mov     eax, dword ptr [0x10194320]
10008a83  sub     edx, ecx
10008a85  mov     ecx, ebx
10008a87  sar     edx, cl
10008a89  mov     ecx, dword ptr [0x1019430c]
10008a8f  sub     eax, ecx
10008a91  mov     ecx, ebx
10008a93  sar     eax, cl
10008a95  mov     ecx, dword ptr [0x10194308]
10008a9b  mov     dword ptr [esp + 0x34], eax
10008a9f  mov     eax, dword ptr [0x10194314]
10008aa4  sub     eax, ecx
10008aa6  mov     ecx, ebx
10008aa8  sar     eax, cl
10008aaa  mov     dword ptr [esp + 0x38], eax
10008aae  mov     eax, dword ptr [esp + 0x1c]
10008ab2  test    eax, eax
10008ab4  jle     0x10008ba8
10008aba  mov     dword ptr [esp + 0x3c], eax
10008abe  mov     eax, dword ptr [esp + 0x20]
10008ac2  mov     ecx, ebp
10008ac4  sar     ecx, 0x10
10008ac7  mov     word ptr [eax], cx
10008aca  mov     ecx, dword ptr [esp + 0x40]
10008ace  add     eax, 2
10008ad1  mov     ebx, dword ptr [esp + 0x48]
10008ad5  mov     dword ptr [esp + 0x20], eax
10008ad9  mov     eax, edi
10008adb  sar     eax, 0x10
10008ade  and     eax, ecx
10008ae0  mov     ecx, dword ptr [esp + 0x44]
10008ae4  shl     eax, cl
10008ae6  mov     ecx, esi
10008ae8  sar     ecx, 0x10
10008aeb  and     ecx, ebx
10008aed  mov     ebx, dword ptr [esp + 0x4c]
10008af1  add     ebx, eax
10008af3  xor     eax, eax
10008af5  mov     al, byte ptr [ecx + ebx]
10008af8  mov     ecx, dword ptr [esp + 0x50]
10008afc  xor     ebx, ebx
10008afe  mov     eax, dword ptr [ecx + eax*4]
10008b01  xor     ecx, ecx
10008b03  mov     dword ptr [esp + 0x30], eax
10008b07  mov     cl, ah
10008b09  imul    ecx, dword ptr [0x1019430c]
10008b10  mov     bl, byte ptr [esp + 0x32]
10008b14  and     eax, 0xff
10008b19  imul    ebx, dword ptr [0x10194308]
10008b20  imul    eax, dword ptr [0x10194310]
10008b27  shr     ecx, 0x14
10008b2a  and     ecx, 0x7e0
10008b30  shr     ebx, 0x1a
10008b33  shr     eax, 0xf
10008b36  or      ecx, ebx
10008b38  and     eax, 0xf800
10008b3d  or      ecx, eax
10008b3f  mov     eax, dword ptr [esp + 0x24]
10008b43  mov     word ptr [eax], cx
10008b46  mov     ecx, dword ptr [esp + 0x14]
10008b4a  mov     ebx, dword ptr [0x10194310]
10008b50  add     eax, 2
10008b53  mov     dword ptr [esp + 0x24], eax
10008b57  mov     eax, dword ptr [esp + 0x18]
10008b5b  add     esi, ecx
10008b5d  mov     ecx, dword ptr [0x1019430c]
10008b63  add     edi, eax
10008b65  mov     eax, dword ptr [esp + 0x34]
10008b69  add     ebx, edx
10008b6b  add     ecx, eax
10008b6d  mov     eax, dword ptr [esp + 0x3c]
10008b71  mov     dword ptr [0x10194310], ebx
10008b77  mov     ebx, dword ptr [0x10194308]
10008b7d  mov     dword ptr [0x1019430c], ecx
10008b83  mov     ecx, dword ptr [esp + 0x38]
10008b87  add     ebx, ecx
10008b89  mov     ecx, dword ptr [esp + 0x28]
10008b8d  add     ebp, ecx
10008b8f  dec     eax
10008b90  mov     dword ptr [0x10194308], ebx
10008b96  mov     dword ptr [esp + 0x3c], eax
10008b9a  jne     0x10008abe
10008ba0  mov     ebx, dword ptr [esp + 0x60]
10008ba4  mov     eax, dword ptr [esp + 0x1c]
10008ba8  mov     ecx, dword ptr [esp + 0x10]
10008bac  cmp     ecx, eax
10008bae  jg      0x100089d9
10008bb4  mov     eax, ecx
10008bb6  test    eax, eax
10008bb8  jle     0x10008dac
10008bbe  mov     edx, dword ptr [0x101943a4]
10008bc4  mov     ecx, dword ptr [0x10194708]
10008bca  imul    edx, eax
10008bcd  mov     ebx, dword ptr [eax*4 + 0x101944f4]
10008bd4  add     ecx, edx
10008bd6  mov     dword ptr [0x10194708], ecx
10008bdc  or      ch, 1
10008bdf  sar     ecx, 8
10008be2  or      eax, 0xffffffff
10008be5  xor     edx, edx
10008be7  div     ecx
10008be9  mov     edx, dword ptr [0x101943a8]
10008bef  mov     ecx, dword ptr [0x10194710]
10008bf5  imul    edx, dword ptr [esp + 0x10]
10008bfa  add     ecx, edx
10008bfc  mov     edx, dword ptr [0x101943ac]
10008c02  mov     dword ptr [0x10194710], ecx
10008c08  imul    edx, dword ptr [esp + 0x10]
10008c0d  sar     ecx, 0x10
10008c10  shr     eax, 2
10008c13  imul    ecx, eax
10008c16  mov     dword ptr [0x10194704], ecx
10008c1c  sub     ecx, esi
10008c1e  sar     ecx, 0xc
10008c21  imul    ecx, ebx
10008c24  sar     ecx, 4
10008c27  mov     dword ptr [esp + 0x14], ecx
10008c2b  mov     ecx, dword ptr [0x10194714]
10008c31  add     ecx, edx
10008c33  mov     dword ptr [0x10194714], ecx
10008c39  sar     ecx, 0x10
10008c3c  imul    ecx, eax
10008c3f  sar     eax, 4
10008c42  imul    eax, dword ptr [esp + 0x2c]
10008c47  mov     dword ptr [0x1019470c], ecx
10008c4d  sub     ecx, edi
10008c4f  sub     eax, ebp
10008c51  sar     ecx, 0xc
10008c54  sar     eax, 0xc
10008c57  imul    ecx, ebx
10008c5a  imul    eax, ebx
10008c5d  sar     ecx, 4
10008c60  sar     eax, 4
10008c63  mov     dword ptr [esp + 0x18], ecx
10008c67  mov     dword ptr [esp + 0x28], eax
10008c6b  call    0x10015d70   ; Rop_SetupConstants
10008c70  mov     edx, dword ptr [0x10194318]
10008c76  mov     eax, dword ptr [0x10194310]
10008c7b  mov     ecx, dword ptr [0x1019430c]
10008c81  sub     edx, eax
10008c83  mov     eax, dword ptr [0x10194320]
10008c88  sub     eax, ecx
10008c8a  mov     ecx, dword ptr [0x10194308]
10008c90  sar     eax, 0xc
10008c93  imul    eax, ebx
10008c96  sar     eax, 4
10008c99  mov     dword ptr [esp + 0x34], eax
10008c9d  mov     eax, dword ptr [0x10194314]
10008ca2  sub     eax, ecx
10008ca4  sar     eax, 0xc
10008ca7  imul    eax, ebx
10008caa  sar     edx, 0xc
10008cad  imul    edx, ebx
10008cb0  sar     eax, 4
10008cb3  mov     dword ptr [esp + 0x38], eax
10008cb7  mov     eax, dword ptr [esp + 0x10]
10008cbb  sar     edx, 4
10008cbe  test    eax, eax
10008cc0  jle     0x10008dac
10008cc6  mov     dword ptr [esp + 0x3c], eax
10008cca  mov     eax, dword ptr [esp + 0x20]
10008cce  mov     ecx, ebp
10008cd0  sar     ecx, 0x10
10008cd3  mov     word ptr [eax], cx
10008cd6  mov     ecx, dword ptr [esp + 0x40]
10008cda  add     eax, 2
10008cdd  mov     ebx, dword ptr [esp + 0x48]
10008ce1  mov     dword ptr [esp + 0x20], eax
10008ce5  mov     eax, edi
10008ce7  sar     eax, 0x10
10008cea  and     eax, ecx
10008cec  mov     ecx, dword ptr [esp + 0x44]
10008cf0  shl     eax, cl
10008cf2  mov     ecx, esi
10008cf4  sar     ecx, 0x10
10008cf7  and     ecx, ebx
10008cf9  mov     ebx, dword ptr [esp + 0x4c]
10008cfd  add     ebx, eax
10008cff  xor     eax, eax
10008d01  mov     al, byte ptr [ecx + ebx]
10008d04  mov     ecx, dword ptr [esp + 0x50]
10008d08  xor     ebx, ebx
10008d0a  mov     eax, dword ptr [ecx + eax*4]
10008d0d  xor     ecx, ecx
10008d0f  mov     dword ptr [esp + 0x30], eax
10008d13  mov     cl, ah
10008d15  imul    ecx, dword ptr [0x1019430c]
10008d1c  mov     bl, byte ptr [esp + 0x32]
10008d20  and     eax, 0xff
10008d25  imul    ebx, dword ptr [0x10194308]
10008d2c  imul    eax, dword ptr [0x10194310]
10008d33  shr     ecx, 0x14
10008d36  and     ecx, 0x7e0
10008d3c  shr     ebx, 0x1a
10008d3f  shr     eax, 0xf
10008d42  or      ecx, ebx
10008d44  and     eax, 0xf800
10008d49  or      ecx, eax
10008d4b  mov     eax, dword ptr [esp + 0x24]
10008d4f  mov     word ptr [eax], cx
10008d52  mov     ecx, dword ptr [esp + 0x14]
10008d56  mov     ebx, dword ptr [0x10194310]
10008d5c  add     eax, 2
10008d5f  mov     dword ptr [esp + 0x24], eax
10008d63  mov     eax, dword ptr [esp + 0x18]
10008d67  add     esi, ecx
10008d69  mov     ecx, dword ptr [0x1019430c]
10008d6f  add     edi, eax
10008d71  mov     eax, dword ptr [esp + 0x34]
10008d75  add     ebx, edx
10008d77  add     ecx, eax
10008d79  mov     eax, dword ptr [esp + 0x3c]
10008d7d  mov     dword ptr [0x10194310], ebx
10008d83  mov     ebx, dword ptr [0x10194308]
10008d89  mov     dword ptr [0x1019430c], ecx
10008d8f  mov     ecx, dword ptr [esp + 0x38]
10008d93  add     ebx, ecx
10008d95  mov     ecx, dword ptr [esp + 0x28]
10008d99  add     ebp, ecx
10008d9b  dec     eax
10008d9c  mov     dword ptr [0x10194308], ebx
10008da2  mov     dword ptr [esp + 0x3c], eax
10008da6  jne     0x10008cca
10008dac  pop     edi
10008dad  pop     esi
10008dae  pop     ebp
10008daf  pop     ebx
10008db0  add     esp, 0x54
10008db3  ret     

; ---- Rop14_555  0x10008dc0, 1516 bytes
10008dc0  sub     esp, 0x54
10008dc3  mov     ecx, dword ptr [0x1019449c]
10008dc9  mov     edx, dword ptr [0x101944b4]
10008dcf  mov     eax, dword ptr [0x10194380]
10008dd4  mov     dword ptr [esp + 8], ecx
10008dd8  mov     ecx, dword ptr [0x101944b8]
10008dde  mov     dword ptr [esp + 0x38], edx
10008de2  mov     edx, dword ptr [0x101944a0]
10008de8  mov     dword ptr [esp + 0x30], ecx
10008dec  mov     ecx, dword ptr [0x101944a4]
10008df2  push    ebx
10008df3  mov     ebx, dword ptr [0x101944e4]
10008df9  mov     dword ptr [esp + 0x44], ecx
10008dfd  mov     ecx, dword ptr [0x101943c0]
10008e03  mov     dword ptr [esp + 0x18], eax
10008e07  mov     eax, dword ptr [0x101944b0]
10008e0c  mov     dword ptr [esp + 0x20], ecx
10008e10  mov     ecx, dword ptr [0x10194388]
10008e16  mov     dword ptr [esp + 0x40], edx
10008e1a  mov     edx, dword ptr [0x101944ac]
10008e20  push    ebp
10008e21  push    esi
10008e22  mov     esi, dword ptr [0x10194384]
10008e28  test    ecx, ecx
10008e2a  push    edi
10008e2b  mov     dword ptr [esp + 0x10], eax
10008e2f  mov     dword ptr [esp + 0x44], edx
10008e33  je      0x10008ed3
10008e39  mov     edx, dword ptr [0x101943a8]
10008e3f  mov     edi, dword ptr [0x10194710]
10008e45  mov     ebp, dword ptr [0x10194714]
10008e4b  mov     ecx, dword ptr [0x10194708]
10008e51  mov     esi, eax
10008e53  mov     eax, dword ptr [0x101943ac]
10008e58  mov     dword ptr [esp + 0x1c], edx
10008e5c  mov     edx, dword ptr [0x101943a4]
10008e62  mov     dword ptr [esp + 0x10], esi
10008e66  mov     dword ptr [esp + 0x20], eax
10008e6a  mov     dword ptr [esp + 0x14], ecx
10008e6e  mov     dword ptr [esp + 0x28], edx
10008e72  mov     dword ptr [0x10194704], edi
10008e78  mov     dword ptr [0x1019470c], ebp
10008e7e  call    0x10015d70   ; Rop_SetupConstants
10008e83  mov     eax, dword ptr [0x10194318]
10008e88  mov     ecx, dword ptr [0x10194320]
10008e8e  mov     edx, dword ptr [0x10194314]
10008e94  mov     dword ptr [0x10194310], eax
10008e99  mov     eax, dword ptr [esp + 0x10]
10008e9d  mov     dword ptr [0x1019430c], ecx
10008ea3  mov     ecx, dword ptr [esp + 0x1c]
10008ea7  mov     dword ptr [0x10194308], edx
10008ead  mov     edx, dword ptr [esp + 0x20]
10008eb1  imul    ecx, eax
10008eb4  imul    edx, eax
10008eb7  mov     esi, dword ptr [esi*4 + 0x101944f4]
10008ebe  add     ecx, edi
10008ec0  add     edx, ebp
10008ec2  mov     dword ptr [0x10194704], ecx
10008ec8  mov     dword ptr [0x1019470c], edx
10008ece  jmp     0x1000923a
10008ed3  mov     ecx, dword ptr [0x10194708]
10008ed9  or      eax, 0xffffffff
10008edc  or      ch, 1
10008edf  xor     edx, edx
10008ee1  sar     ecx, 8
10008ee4  div     ecx
10008ee6  mov     edi, dword ptr [0x10194710]
10008eec  mov     ebp, dword ptr [0x10194714]
10008ef2  sar     edi, 0x10
10008ef5  sar     ebp, 0x10
10008ef8  shr     eax, 2
10008efb  imul    edi, eax
10008efe  imul    ebp, eax
10008f01  mov     dword ptr [esp + 0x3c], eax
10008f05  mov     dword ptr [0x10194704], edi
10008f0b  mov     dword ptr [0x1019470c], ebp
10008f11  call    0x10015d70   ; Rop_SetupConstants
10008f16  mov     eax, dword ptr [0x10194320]
10008f1b  mov     ecx, dword ptr [0x10194314]
10008f21  mov     dword ptr [0x1019430c], eax
10008f26  mov     eax, dword ptr [esp + 0x3c]
10008f2a  sar     eax, 4
10008f2d  imul    eax, dword ptr [esp + 0x2c]
10008f32  mov     edx, dword ptr [0x10194318]
10008f38  mov     dword ptr [0x10194308], ecx
10008f3e  mov     ecx, dword ptr [esp + 0x24]
10008f42  mov     dword ptr [esp + 0x14], eax
10008f46  mov     eax, dword ptr [esp + 0x10]
10008f4a  mov     dword ptr [0x10194310], edx
10008f50  cmp     eax, ecx
10008f52  jle     0x10009181
10008f58  mov     edx, dword ptr [0x101943a8]
10008f5e  mov     eax, dword ptr [0x101943a4]
10008f63  mov     ecx, esi
10008f65  shl     edx, cl
10008f67  shl     eax, cl
10008f69  mov     dword ptr [esp + 0x58], edx
10008f6d  mov     edx, dword ptr [0x101943ac]
10008f73  shl     edx, cl
10008f75  mov     dword ptr [esp + 0x54], eax
10008f79  mov     dword ptr [esp + 0x5c], edx
10008f7d  jmp     0x10008f83
10008f7f  mov     eax, dword ptr [esp + 0x54]
10008f83  mov     ecx, dword ptr [0x10194708]
10008f89  xor     edx, edx
10008f8b  add     ecx, eax
10008f8d  or      eax, 0xffffffff
10008f90  mov     dword ptr [0x10194708], ecx
10008f96  or      ch, 1
10008f99  sar     ecx, 8
10008f9c  div     ecx
10008f9e  mov     edx, dword ptr [esp + 0x24]
10008fa2  mov     ecx, dword ptr [esp + 0x10]
10008fa6  sub     ecx, edx
10008fa8  mov     edx, dword ptr [esp + 0x58]
10008fac  mov     dword ptr [esp + 0x10], ecx
10008fb0  mov     ecx, dword ptr [0x10194710]
10008fb6  add     ecx, edx
10008fb8  mov     dword ptr [0x10194710], ecx
10008fbe  sar     ecx, 0x10
10008fc1  shr     eax, 2
10008fc4  imul    ecx, eax
10008fc7  mov     edx, ecx
10008fc9  mov     ecx, esi
10008fcb  mov     dword ptr [0x10194704], edx
10008fd1  sub     edx, edi
10008fd3  sar     edx, cl
10008fd5  mov     ecx, dword ptr [0x10194714]
10008fdb  mov     dword ptr [esp + 0x1c], edx
10008fdf  mov     edx, dword ptr [esp + 0x5c]
10008fe3  add     ecx, edx
10008fe5  mov     dword ptr [0x10194714], ecx
10008feb  sar     ecx, 0x10
10008fee  imul    ecx, eax
10008ff1  sar     eax, 4
10008ff4  imul    eax, dword ptr [esp + 0x2c]
10008ff9  mov     edx, ecx
10008ffb  mov     ecx, esi
10008ffd  mov     dword ptr [0x1019470c], edx
10009003  sub     edx, ebp
10009005  sar     edx, cl
10009007  mov     ecx, dword ptr [esp + 0x14]
1000900b  sub     eax, ecx
1000900d  mov     ecx, esi
1000900f  sar     eax, cl
10009011  mov     dword ptr [esp + 0x20], edx
10009015  mov     dword ptr [esp + 0x28], eax
10009019  call    0x10015d70   ; Rop_SetupConstants
1000901e  mov     edx, dword ptr [0x10194318]
10009024  mov     ecx, dword ptr [0x10194310]
1000902a  mov     eax, dword ptr [0x10194320]
1000902f  sub     edx, ecx
10009031  mov     ecx, esi
10009033  sar     edx, cl
10009035  mov     ecx, dword ptr [0x1019430c]
1000903b  sub     eax, ecx
1000903d  mov     ecx, esi
1000903f  sar     eax, cl
10009041  mov     ecx, dword ptr [0x10194308]
10009047  mov     dword ptr [esp + 0x38], eax
1000904b  mov     eax, dword ptr [0x10194314]
10009050  sub     eax, ecx
10009052  mov     ecx, esi
10009054  sar     eax, cl
10009056  mov     dword ptr [esp + 0x34], eax
1000905a  mov     eax, dword ptr [esp + 0x24]
1000905e  test    eax, eax
10009060  jle     0x10009173
10009066  mov     dword ptr [esp + 0x3c], eax
1000906a  mov     eax, dword ptr [esp + 0x14]
1000906e  xor     ecx, ecx
10009070  mov     cx, word ptr [ebx]
10009073  sar     eax, 0x10
10009076  cmp     ecx, eax
10009078  jle     0x1000910a
1000907e  mov     ecx, dword ptr [esp + 0x40]
10009082  mov     word ptr [ebx], ax
10009085  mov     eax, ebp
10009087  add     ebx, 2
1000908a  sar     eax, 0x10
1000908d  and     eax, ecx
1000908f  mov     ecx, dword ptr [esp + 0x44]
10009093  shl     eax, cl
10009095  mov     ecx, edi
10009097  mov     dword ptr [esp + 0x60], ebx
1000909b  mov     ebx, dword ptr [esp + 0x48]
1000909f  sar     ecx, 0x10
100090a2  and     ecx, ebx
100090a4  mov     ebx, dword ptr [esp + 0x4c]
100090a8  add     ebx, eax
100090aa  xor     eax, eax
100090ac  mov     al, byte ptr [ecx + ebx]
100090af  mov     ecx, dword ptr [esp + 0x50]
100090b3  xor     ebx, ebx
100090b5  mov     eax, dword ptr [ecx + eax*4]
100090b8  xor     ecx, ecx
100090ba  mov     dword ptr [esp + 0x30], eax
100090be  mov     cl, ah
100090c0  imul    ecx, dword ptr [0x1019430c]
100090c7  mov     bl, byte ptr [esp + 0x32]
100090cb  and     eax, 0xff
100090d0  imul    ebx, dword ptr [0x10194308]
100090d7  imul    eax, dword ptr [0x10194310]
100090de  shr     ecx, 0x15
100090e1  and     ecx, 0x3e0
100090e7  shr     ebx, 0x1a
100090ea  shr     eax, 0x10
100090ed  or      ecx, ebx
100090ef  and     eax, 0x7c00
100090f4  mov     ebx, dword ptr [esp + 0x60]
100090f8  or      ecx, eax
100090fa  mov     eax, dword ptr [esp + 0x18]
100090fe  mov     word ptr [eax], cx
10009101  add     eax, 2
10009104  mov     dword ptr [esp + 0x18], eax
10009108  jmp     0x10009118
1000910a  mov     eax, dword ptr [esp + 0x18]
1000910e  add     ebx, 2
10009111  add     eax, 2
10009114  mov     dword ptr [esp + 0x18], eax
10009118  mov     eax, dword ptr [esp + 0x1c]
1000911c  mov     ecx, dword ptr [esp + 0x20]
10009120  add     edi, eax
10009122  mov     eax, dword ptr [0x10194310]
10009127  add     eax, edx
10009129  add     ebp, ecx
1000912b  mov     ecx, dword ptr [0x1019430c]
10009131  mov     dword ptr [0x10194310], eax
10009136  mov     eax, dword ptr [esp + 0x38]
1000913a  add     ecx, eax
1000913c  mov     eax, dword ptr [0x10194308]
10009141  mov     dword ptr [0x1019430c], ecx
10009147  mov     ecx, dword ptr [esp + 0x34]
1000914b  add     eax, ecx
1000914d  mov     ecx, dword ptr [esp + 0x14]
10009151  mov     dword ptr [0x10194308], eax
10009156  mov     eax, dword ptr [esp + 0x28]
1000915a  add     ecx, eax
1000915c  mov     eax, dword ptr [esp + 0x3c]
10009160  dec     eax
10009161  mov     dword ptr [esp + 0x14], ecx
10009165  mov     dword ptr [esp + 0x3c], eax
10009169  jne     0x1000906a
1000916f  mov     eax, dword ptr [esp + 0x24]
10009173  mov     ecx, dword ptr [esp + 0x10]
10009177  cmp     ecx, eax
10009179  jg      0x10008f7f
1000917f  mov     eax, ecx
10009181  test    eax, eax
10009183  jle     0x100093a4
10009189  mov     edx, dword ptr [0x101943a4]
1000918f  mov     ecx, dword ptr [0x10194708]
10009195  imul    edx, eax
10009198  mov     esi, dword ptr [eax*4 + 0x101944f4]
1000919f  add     ecx, edx
100091a1  mov     dword ptr [0x10194708], ecx
100091a7  or      ch, 1
100091aa  sar     ecx, 8
100091ad  or      eax, 0xffffffff
100091b0  xor     edx, edx
100091b2  div     ecx
100091b4  mov     edx, dword ptr [0x101943a8]
100091ba  mov     ecx, dword ptr [0x10194710]
100091c0  imul    edx, dword ptr [esp + 0x10]
100091c5  add     ecx, edx
100091c7  mov     edx, dword ptr [0x101943ac]
100091cd  mov     dword ptr [0x10194710], ecx
100091d3  imul    edx, dword ptr [esp + 0x10]
100091d8  sar     ecx, 0x10
100091db  shr     eax, 2
100091de  imul    ecx, eax
100091e1  mov     dword ptr [0x10194704], ecx
100091e7  sub     ecx, edi
100091e9  sar     ecx, 0xc
100091ec  imul    ecx, esi
100091ef  sar     ecx, 4
100091f2  mov     dword ptr [esp + 0x1c], ecx
100091f6  mov     ecx, dword ptr [0x10194714]
100091fc  add     ecx, edx
100091fe  mov     dword ptr [0x10194714], ecx
10009204  sar     ecx, 0x10
10009207  imul    ecx, eax
1000920a  mov     dword ptr [0x1019470c], ecx
10009210  sub     ecx, ebp
10009212  sar     ecx, 0xc
10009215  imul    ecx, esi
10009218  sar     eax, 4
1000921b  imul    eax, dword ptr [esp + 0x2c]
10009220  sar     ecx, 4
10009223  mov     dword ptr [esp + 0x20], ecx
10009227  mov     ecx, dword ptr [esp + 0x14]
1000922b  sub     eax, ecx
1000922d  sar     eax, 0xc
10009230  imul    eax, esi
10009233  sar     eax, 4
10009236  mov     dword ptr [esp + 0x28], eax
1000923a  call    0x10015d70   ; Rop_SetupConstants
1000923f  mov     eax, dword ptr [0x10194318]
10009244  mov     ecx, dword ptr [0x10194310]
1000924a  mov     edx, dword ptr [0x1019430c]
10009250  sub     eax, ecx
10009252  mov     ecx, dword ptr [0x10194320]
10009258  sub     ecx, edx
1000925a  mov     edx, dword ptr [0x10194308]
10009260  sar     ecx, 0xc
10009263  imul    ecx, esi
10009266  sar     ecx, 4
10009269  mov     dword ptr [esp + 0x38], ecx
1000926d  mov     ecx, dword ptr [0x10194314]
10009273  sub     ecx, edx
10009275  mov     edx, dword ptr [esp + 0x10]
10009279  sar     eax, 0xc
1000927c  sar     ecx, 0xc
1000927f  imul    eax, esi
10009282  imul    ecx, esi
10009285  sar     eax, 4
10009288  sar     ecx, 4
1000928b  test    edx, edx
1000928d  mov     dword ptr [esp + 0x60], eax
10009291  mov     dword ptr [esp + 0x34], ecx
10009295  jle     0x100093a4
1000929b  mov     dword ptr [esp + 0x3c], edx
1000929f  mov     edx, dword ptr [esp + 0x14]
100092a3  xor     esi, esi
100092a5  mov     si, word ptr [ebx]
100092a8  sar     edx, 0x10
100092ab  cmp     esi, edx
100092ad  jle     0x1000933f
100092b3  mov     esi, dword ptr [esp + 0x40]
100092b7  mov     ecx, dword ptr [esp + 0x44]
100092bb  mov     eax, ebp
100092bd  mov     word ptr [ebx], dx
100092c0  mov     edx, dword ptr [esp + 0x48]
100092c4  add     ebx, 2
100092c7  sar     eax, 0x10
100092ca  and     eax, esi
100092cc  shl     eax, cl
100092ce  mov     ecx, edi
100092d0  sar     ecx, 0x10
100092d3  and     ecx, edx
100092d5  mov     edx, dword ptr [esp + 0x4c]
100092d9  add     edx, eax
100092db  xor     eax, eax
100092dd  mov     al, byte ptr [ecx + edx]
100092e0  mov     ecx, dword ptr [esp + 0x50]
100092e4  xor     edx, edx
100092e6  mov     eax, dword ptr [ecx + eax*4]
100092e9  xor     ecx, ecx
100092eb  mov     dword ptr [esp + 0x30], eax
100092ef  mov     dl, ah
100092f1  imul    edx, dword ptr [0x1019430c]
100092f8  mov     cl, byte ptr [esp + 0x32]
100092fc  and     eax, 0xff
10009301  imul    ecx, dword ptr [0x10194308]
10009308  imul    eax, dword ptr [0x10194310]
1000930f  shr     edx, 0x15
10009312  and     edx, 0x3e0
10009318  shr     ecx, 0x1a
1000931b  shr     eax, 0x10
1000931e  or      edx, ecx
10009320  and     eax, 0x7c00
10009325  or      edx, eax
10009327  mov     eax, dword ptr [esp + 0x18]
1000932b  mov     ecx, dword ptr [esp + 0x34]
1000932f  mov     word ptr [eax], dx
10009332  add     eax, 2
10009335  mov     dword ptr [esp + 0x18], eax
10009339  mov     eax, dword ptr [esp + 0x60]
1000933d  jmp     0x1000934d
1000933f  mov     edx, dword ptr [esp + 0x18]
10009343  add     ebx, 2
10009346  add     edx, 2
10009349  mov     dword ptr [esp + 0x18], edx
1000934d  mov     edx, dword ptr [esp + 0x1c]
10009351  mov     esi, dword ptr [esp + 0x20]
10009355  add     edi, edx
10009357  mov     edx, dword ptr [0x10194310]
1000935d  add     edx, eax
1000935f  add     ebp, esi
10009361  mov     esi, dword ptr [0x1019430c]
10009367  mov     dword ptr [0x10194310], edx
1000936d  mov     edx, dword ptr [esp + 0x38]
10009371  add     esi, edx
10009373  mov     edx, dword ptr [0x10194308]
10009379  add     edx, ecx
1000937b  mov     dword ptr [0x1019430c], esi
10009381  mov     esi, dword ptr [esp + 0x14]
10009385  mov     dword ptr [0x10194308], edx
1000938b  mov     edx, dword ptr [esp + 0x28]
1000938f  add     esi, edx
10009391  mov     edx, dword ptr [esp + 0x3c]
10009395  dec     edx
10009396  mov     dword ptr [esp + 0x14], esi
1000939a  mov     dword ptr [esp + 0x3c], edx
1000939e  jne     0x1000929f
100093a4  pop     edi
100093a5  pop     esi
100093a6  pop     ebp
100093a7  pop     ebx
100093a8  add     esp, 0x54
100093ab  ret     

; ---- Rop14_565  0x100093b0, 1516 bytes
100093b0  sub     esp, 0x54
100093b3  mov     ecx, dword ptr [0x1019449c]
100093b9  mov     edx, dword ptr [0x101944b4]
100093bf  mov     eax, dword ptr [0x10194380]
100093c4  mov     dword ptr [esp + 8], ecx
100093c8  mov     ecx, dword ptr [0x101944b8]
100093ce  mov     dword ptr [esp + 0x38], edx
100093d2  mov     edx, dword ptr [0x101944a0]
100093d8  mov     dword ptr [esp + 0x30], ecx
100093dc  mov     ecx, dword ptr [0x101944a4]
100093e2  push    ebx
100093e3  mov     ebx, dword ptr [0x101944e4]
100093e9  mov     dword ptr [esp + 0x44], ecx
100093ed  mov     ecx, dword ptr [0x101943c0]
100093f3  mov     dword ptr [esp + 0x18], eax
100093f7  mov     eax, dword ptr [0x101944b0]
100093fc  mov     dword ptr [esp + 0x20], ecx
10009400  mov     ecx, dword ptr [0x10194388]
10009406  mov     dword ptr [esp + 0x40], edx
1000940a  mov     edx, dword ptr [0x101944ac]
10009410  push    ebp
10009411  push    esi
10009412  mov     esi, dword ptr [0x10194384]
10009418  test    ecx, ecx
1000941a  push    edi
1000941b  mov     dword ptr [esp + 0x10], eax
1000941f  mov     dword ptr [esp + 0x44], edx
10009423  je      0x100094c3
10009429  mov     edx, dword ptr [0x101943a8]
1000942f  mov     edi, dword ptr [0x10194710]
10009435  mov     ebp, dword ptr [0x10194714]
1000943b  mov     ecx, dword ptr [0x10194708]
10009441  mov     esi, eax
10009443  mov     eax, dword ptr [0x101943ac]
10009448  mov     dword ptr [esp + 0x1c], edx
1000944c  mov     edx, dword ptr [0x101943a4]
10009452  mov     dword ptr [esp + 0x10], esi
10009456  mov     dword ptr [esp + 0x20], eax
1000945a  mov     dword ptr [esp + 0x14], ecx
1000945e  mov     dword ptr [esp + 0x28], edx
10009462  mov     dword ptr [0x10194704], edi
10009468  mov     dword ptr [0x1019470c], ebp
1000946e  call    0x10015d70   ; Rop_SetupConstants
10009473  mov     eax, dword ptr [0x10194318]
10009478  mov     ecx, dword ptr [0x10194320]
1000947e  mov     edx, dword ptr [0x10194314]
10009484  mov     dword ptr [0x10194310], eax
10009489  mov     eax, dword ptr [esp + 0x10]
1000948d  mov     dword ptr [0x1019430c], ecx
10009493  mov     ecx, dword ptr [esp + 0x1c]
10009497  mov     dword ptr [0x10194308], edx
1000949d  mov     edx, dword ptr [esp + 0x20]
100094a1  imul    ecx, eax
100094a4  imul    edx, eax
100094a7  mov     esi, dword ptr [esi*4 + 0x101944f4]
100094ae  add     ecx, edi
100094b0  add     edx, ebp
100094b2  mov     dword ptr [0x10194704], ecx
100094b8  mov     dword ptr [0x1019470c], edx
100094be  jmp     0x1000982a
100094c3  mov     ecx, dword ptr [0x10194708]
100094c9  or      eax, 0xffffffff
100094cc  or      ch, 1
100094cf  xor     edx, edx
100094d1  sar     ecx, 8
100094d4  div     ecx
100094d6  mov     edi, dword ptr [0x10194710]
100094dc  mov     ebp, dword ptr [0x10194714]
100094e2  sar     edi, 0x10
100094e5  sar     ebp, 0x10
100094e8  shr     eax, 2
100094eb  imul    edi, eax
100094ee  imul    ebp, eax
100094f1  mov     dword ptr [esp + 0x3c], eax
100094f5  mov     dword ptr [0x10194704], edi
100094fb  mov     dword ptr [0x1019470c], ebp
10009501  call    0x10015d70   ; Rop_SetupConstants
10009506  mov     eax, dword ptr [0x10194320]
1000950b  mov     ecx, dword ptr [0x10194314]
10009511  mov     dword ptr [0x1019430c], eax
10009516  mov     eax, dword ptr [esp + 0x3c]
1000951a  sar     eax, 4
1000951d  imul    eax, dword ptr [esp + 0x2c]
10009522  mov     edx, dword ptr [0x10194318]
10009528  mov     dword ptr [0x10194308], ecx
1000952e  mov     ecx, dword ptr [esp + 0x24]
10009532  mov     dword ptr [esp + 0x14], eax
10009536  mov     eax, dword ptr [esp + 0x10]
1000953a  mov     dword ptr [0x10194310], edx
10009540  cmp     eax, ecx
10009542  jle     0x10009771
10009548  mov     edx, dword ptr [0x101943a8]
1000954e  mov     eax, dword ptr [0x101943a4]
10009553  mov     ecx, esi
10009555  shl     edx, cl
10009557  shl     eax, cl
10009559  mov     dword ptr [esp + 0x58], edx
1000955d  mov     edx, dword ptr [0x101943ac]
10009563  shl     edx, cl
10009565  mov     dword ptr [esp + 0x54], eax
10009569  mov     dword ptr [esp + 0x5c], edx
1000956d  jmp     0x10009573
1000956f  mov     eax, dword ptr [esp + 0x54]
10009573  mov     ecx, dword ptr [0x10194708]
10009579  xor     edx, edx
1000957b  add     ecx, eax
1000957d  or      eax, 0xffffffff
10009580  mov     dword ptr [0x10194708], ecx
10009586  or      ch, 1
10009589  sar     ecx, 8
1000958c  div     ecx
1000958e  mov     edx, dword ptr [esp + 0x24]
10009592  mov     ecx, dword ptr [esp + 0x10]
10009596  sub     ecx, edx
10009598  mov     edx, dword ptr [esp + 0x58]
1000959c  mov     dword ptr [esp + 0x10], ecx
100095a0  mov     ecx, dword ptr [0x10194710]
100095a6  add     ecx, edx
100095a8  mov     dword ptr [0x10194710], ecx
100095ae  sar     ecx, 0x10
100095b1  shr     eax, 2
100095b4  imul    ecx, eax
100095b7  mov     edx, ecx
100095b9  mov     ecx, esi
100095bb  mov     dword ptr [0x10194704], edx
100095c1  sub     edx, edi
100095c3  sar     edx, cl
100095c5  mov     ecx, dword ptr [0x10194714]
100095cb  mov     dword ptr [esp + 0x1c], edx
100095cf  mov     edx, dword ptr [esp + 0x5c]
100095d3  add     ecx, edx
100095d5  mov     dword ptr [0x10194714], ecx
100095db  sar     ecx, 0x10
100095de  imul    ecx, eax
100095e1  sar     eax, 4
100095e4  imul    eax, dword ptr [esp + 0x2c]
100095e9  mov     edx, ecx
100095eb  mov     ecx, esi
100095ed  mov     dword ptr [0x1019470c], edx
100095f3  sub     edx, ebp
100095f5  sar     edx, cl
100095f7  mov     ecx, dword ptr [esp + 0x14]
100095fb  sub     eax, ecx
100095fd  mov     ecx, esi
100095ff  sar     eax, cl
10009601  mov     dword ptr [esp + 0x20], edx
10009605  mov     dword ptr [esp + 0x28], eax
10009609  call    0x10015d70   ; Rop_SetupConstants
1000960e  mov     edx, dword ptr [0x10194318]
10009614  mov     ecx, dword ptr [0x10194310]
1000961a  mov     eax, dword ptr [0x10194320]
1000961f  sub     edx, ecx
10009621  mov     ecx, esi
10009623  sar     edx, cl
10009625  mov     ecx, dword ptr [0x1019430c]
1000962b  sub     eax, ecx
1000962d  mov     ecx, esi
1000962f  sar     eax, cl
10009631  mov     ecx, dword ptr [0x10194308]
10009637  mov     dword ptr [esp + 0x38], eax
1000963b  mov     eax, dword ptr [0x10194314]
10009640  sub     eax, ecx
10009642  mov     ecx, esi
10009644  sar     eax, cl
10009646  mov     dword ptr [esp + 0x34], eax
1000964a  mov     eax, dword ptr [esp + 0x24]
1000964e  test    eax, eax
10009650  jle     0x10009763
10009656  mov     dword ptr [esp + 0x3c], eax
1000965a  mov     eax, dword ptr [esp + 0x14]
1000965e  xor     ecx, ecx
10009660  mov     cx, word ptr [ebx]
10009663  sar     eax, 0x10
10009666  cmp     ecx, eax
10009668  jle     0x100096fa
1000966e  mov     ecx, dword ptr [esp + 0x40]
10009672  mov     word ptr [ebx], ax
10009675  mov     eax, ebp
10009677  add     ebx, 2
1000967a  sar     eax, 0x10
1000967d  and     eax, ecx
1000967f  mov     ecx, dword ptr [esp + 0x44]
10009683  shl     eax, cl
10009685  mov     ecx, edi
10009687  mov     dword ptr [esp + 0x60], ebx
1000968b  mov     ebx, dword ptr [esp + 0x48]
1000968f  sar     ecx, 0x10
10009692  and     ecx, ebx
10009694  mov     ebx, dword ptr [esp + 0x4c]
10009698  add     ebx, eax
1000969a  xor     eax, eax
1000969c  mov     al, byte ptr [ecx + ebx]
1000969f  mov     ecx, dword ptr [esp + 0x50]
100096a3  xor     ebx, ebx
100096a5  mov     eax, dword ptr [ecx + eax*4]
100096a8  xor     ecx, ecx
100096aa  mov     dword ptr [esp + 0x30], eax
100096ae  mov     cl, ah
100096b0  imul    ecx, dword ptr [0x1019430c]
100096b7  mov     bl, byte ptr [esp + 0x32]
100096bb  and     eax, 0xff
100096c0  imul    ebx, dword ptr [0x10194308]
100096c7  imul    eax, dword ptr [0x10194310]
100096ce  shr     ecx, 0x14
100096d1  and     ecx, 0x7e0
100096d7  shr     ebx, 0x1a
100096da  shr     eax, 0xf
100096dd  or      ecx, ebx
100096df  and     eax, 0xf800
100096e4  mov     ebx, dword ptr [esp + 0x60]
100096e8  or      ecx, eax
100096ea  mov     eax, dword ptr [esp + 0x18]
100096ee  mov     word ptr [eax], cx
100096f1  add     eax, 2
100096f4  mov     dword ptr [esp + 0x18], eax
100096f8  jmp     0x10009708
100096fa  mov     eax, dword ptr [esp + 0x18]
100096fe  add     ebx, 2
10009701  add     eax, 2
10009704  mov     dword ptr [esp + 0x18], eax
10009708  mov     eax, dword ptr [esp + 0x1c]
1000970c  mov     ecx, dword ptr [esp + 0x20]
10009710  add     edi, eax
10009712  mov     eax, dword ptr [0x10194310]
10009717  add     eax, edx
10009719  add     ebp, ecx
1000971b  mov     ecx, dword ptr [0x1019430c]
10009721  mov     dword ptr [0x10194310], eax
10009726  mov     eax, dword ptr [esp + 0x38]
1000972a  add     ecx, eax
1000972c  mov     eax, dword ptr [0x10194308]
10009731  mov     dword ptr [0x1019430c], ecx
10009737  mov     ecx, dword ptr [esp + 0x34]
1000973b  add     eax, ecx
1000973d  mov     ecx, dword ptr [esp + 0x14]
10009741  mov     dword ptr [0x10194308], eax
10009746  mov     eax, dword ptr [esp + 0x28]
1000974a  add     ecx, eax
1000974c  mov     eax, dword ptr [esp + 0x3c]
10009750  dec     eax
10009751  mov     dword ptr [esp + 0x14], ecx
10009755  mov     dword ptr [esp + 0x3c], eax
10009759  jne     0x1000965a
1000975f  mov     eax, dword ptr [esp + 0x24]
10009763  mov     ecx, dword ptr [esp + 0x10]
10009767  cmp     ecx, eax
10009769  jg      0x1000956f
1000976f  mov     eax, ecx
10009771  test    eax, eax
10009773  jle     0x10009994
10009779  mov     edx, dword ptr [0x101943a4]
1000977f  mov     ecx, dword ptr [0x10194708]
10009785  imul    edx, eax
10009788  mov     esi, dword ptr [eax*4 + 0x101944f4]
1000978f  add     ecx, edx
10009791  mov     dword ptr [0x10194708], ecx
10009797  or      ch, 1
1000979a  sar     ecx, 8
1000979d  or      eax, 0xffffffff
100097a0  xor     edx, edx
100097a2  div     ecx
100097a4  mov     edx, dword ptr [0x101943a8]
100097aa  mov     ecx, dword ptr [0x10194710]
100097b0  imul    edx, dword ptr [esp + 0x10]
100097b5  add     ecx, edx
100097b7  mov     edx, dword ptr [0x101943ac]
100097bd  mov     dword ptr [0x10194710], ecx
100097c3  imul    edx, dword ptr [esp + 0x10]
100097c8  sar     ecx, 0x10
100097cb  shr     eax, 2
100097ce  imul    ecx, eax
100097d1  mov     dword ptr [0x10194704], ecx
100097d7  sub     ecx, edi
100097d9  sar     ecx, 0xc
100097dc  imul    ecx, esi
100097df  sar     ecx, 4
100097e2  mov     dword ptr [esp + 0x1c], ecx
100097e6  mov     ecx, dword ptr [0x10194714]
100097ec  add     ecx, edx
100097ee  mov     dword ptr [0x10194714], ecx
100097f4  sar     ecx, 0x10
100097f7  imul    ecx, eax
100097fa  mov     dword ptr [0x1019470c], ecx
10009800  sub     ecx, ebp
10009802  sar     ecx, 0xc
10009805  imul    ecx, esi
10009808  sar     eax, 4
1000980b  imul    eax, dword ptr [esp + 0x2c]
10009810  sar     ecx, 4
10009813  mov     dword ptr [esp + 0x20], ecx
10009817  mov     ecx, dword ptr [esp + 0x14]
1000981b  sub     eax, ecx
1000981d  sar     eax, 0xc
10009820  imul    eax, esi
10009823  sar     eax, 4
10009826  mov     dword ptr [esp + 0x28], eax
1000982a  call    0x10015d70   ; Rop_SetupConstants
1000982f  mov     eax, dword ptr [0x10194318]
10009834  mov     ecx, dword ptr [0x10194310]
1000983a  mov     edx, dword ptr [0x1019430c]
10009840  sub     eax, ecx
10009842  mov     ecx, dword ptr [0x10194320]
10009848  sub     ecx, edx
1000984a  mov     edx, dword ptr [0x10194308]
10009850  sar     ecx, 0xc
10009853  imul    ecx, esi
10009856  sar     ecx, 4
10009859  mov     dword ptr [esp + 0x38], ecx
1000985d  mov     ecx, dword ptr [0x10194314]
10009863  sub     ecx, edx
10009865  mov     edx, dword ptr [esp + 0x10]
10009869  sar     eax, 0xc
1000986c  sar     ecx, 0xc
1000986f  imul    eax, esi
10009872  imul    ecx, esi
10009875  sar     eax, 4
10009878  sar     ecx, 4
1000987b  test    edx, edx
1000987d  mov     dword ptr [esp + 0x60], eax
10009881  mov     dword ptr [esp + 0x34], ecx
10009885  jle     0x10009994
1000988b  mov     dword ptr [esp + 0x3c], edx
1000988f  mov     edx, dword ptr [esp + 0x14]
10009893  xor     esi, esi
10009895  mov     si, word ptr [ebx]
10009898  sar     edx, 0x10
1000989b  cmp     esi, edx
1000989d  jle     0x1000992f
100098a3  mov     esi, dword ptr [esp + 0x40]
100098a7  mov     ecx, dword ptr [esp + 0x44]
100098ab  mov     eax, ebp
100098ad  mov     word ptr [ebx], dx
100098b0  mov     edx, dword ptr [esp + 0x48]
100098b4  add     ebx, 2
100098b7  sar     eax, 0x10
100098ba  and     eax, esi
100098bc  shl     eax, cl
100098be  mov     ecx, edi
100098c0  sar     ecx, 0x10
100098c3  and     ecx, edx
100098c5  mov     edx, dword ptr [esp + 0x4c]
100098c9  add     edx, eax
100098cb  xor     eax, eax
100098cd  mov     al, byte ptr [ecx + edx]
100098d0  mov     ecx, dword ptr [esp + 0x50]
100098d4  xor     edx, edx
100098d6  mov     eax, dword ptr [ecx + eax*4]
100098d9  xor     ecx, ecx
100098db  mov     dword ptr [esp + 0x30], eax
100098df  mov     dl, ah
100098e1  imul    edx, dword ptr [0x1019430c]
100098e8  mov     cl, byte ptr [esp + 0x32]
100098ec  and     eax, 0xff
100098f1  imul    ecx, dword ptr [0x10194308]
100098f8  imul    eax, dword ptr [0x10194310]
100098ff  shr     edx, 0x14
10009902  and     edx, 0x7e0
10009908  shr     ecx, 0x1a
1000990b  shr     eax, 0xf
1000990e  or      edx, ecx
10009910  and     eax, 0xf800
10009915  or      edx, eax
10009917  mov     eax, dword ptr [esp + 0x18]
1000991b  mov     ecx, dword ptr [esp + 0x34]
1000991f  mov     word ptr [eax], dx
10009922  add     eax, 2
10009925  mov     dword ptr [esp + 0x18], eax
10009929  mov     eax, dword ptr [esp + 0x60]
1000992d  jmp     0x1000993d
1000992f  mov     edx, dword ptr [esp + 0x18]
10009933  add     ebx, 2
10009936  add     edx, 2
10009939  mov     dword ptr [esp + 0x18], edx
1000993d  mov     edx, dword ptr [esp + 0x1c]
10009941  mov     esi, dword ptr [esp + 0x20]
10009945  add     edi, edx
10009947  mov     edx, dword ptr [0x10194310]
1000994d  add     edx, eax
1000994f  add     ebp, esi
10009951  mov     esi, dword ptr [0x1019430c]
10009957  mov     dword ptr [0x10194310], edx
1000995d  mov     edx, dword ptr [esp + 0x38]
10009961  add     esi, edx
10009963  mov     edx, dword ptr [0x10194308]
10009969  add     edx, ecx
1000996b  mov     dword ptr [0x1019430c], esi
10009971  mov     esi, dword ptr [esp + 0x14]
10009975  mov     dword ptr [0x10194308], edx
1000997b  mov     edx, dword ptr [esp + 0x28]
1000997f  add     esi, edx
10009981  mov     edx, dword ptr [esp + 0x3c]
10009985  dec     edx
10009986  mov     dword ptr [esp + 0x14], esi
1000998a  mov     dword ptr [esp + 0x3c], edx
1000998e  jne     0x1000988f
10009994  pop     edi
10009995  pop     esi
10009996  pop     ebp
10009997  pop     ebx
10009998  add     esp, 0x54
1000999b  ret     

; ---- Rop15_555  0x100099a0, 1213 bytes
100099a0  sub     esp, 0x4c
100099a3  mov     ecx, dword ptr [0x10194384]
100099a9  mov     edx, dword ptr [0x101944b4]
100099af  mov     dword ptr [esp + 8], ecx
100099b3  mov     ecx, dword ptr [0x101944b8]
100099b9  mov     eax, dword ptr [0x10194380]
100099be  mov     dword ptr [esp + 0x20], ecx
100099c2  mov     ecx, dword ptr [0x101944a4]
100099c8  mov     dword ptr [esp + 0x28], edx
100099cc  mov     edx, dword ptr [0x101944a0]
100099d2  mov     dword ptr [esp + 0x30], ecx
100099d6  mov     ecx, dword ptr [0x101943b0]
100099dc  mov     dword ptr [esp + 0x2c], edx
100099e0  mov     edx, dword ptr [0x101944ac]
100099e6  mov     dword ptr [esp + 0x34], ecx
100099ea  mov     ecx, dword ptr [0x101943b8]
100099f0  push    ebx
100099f1  mov     dword ptr [esp + 0x40], ecx
100099f5  mov     ecx, dword ptr [0x10194388]
100099fb  mov     dword ptr [esp + 0x10], eax
100099ff  mov     eax, dword ptr [0x101944b0]
10009a04  mov     dword ptr [esp + 0x28], edx
10009a08  mov     edx, dword ptr [0x101943b4]
10009a0e  push    ebp
10009a0f  push    esi
10009a10  mov     esi, dword ptr [0x1019449c]
10009a16  push    edi
10009a17  test    ecx, ecx
10009a19  mov     dword ptr [esp + 0x10], eax
10009a1d  mov     dword ptr [esp + 0x48], edx
10009a21  je      0x10009a4c
10009a23  mov     ebx, dword ptr [0x10194714]
10009a29  mov     edx, dword ptr [0x101943a8]
10009a2f  mov     ecx, dword ptr [0x101943ac]
10009a35  mov     edi, dword ptr [0x10194710]
10009a3b  mov     dword ptr [esp + 0x14], ebx
10009a3f  mov     dword ptr [esp + 0x20], edx
10009a43  mov     dword ptr [esp + 0x24], ecx
10009a47  jmp     0x10009d2b
10009a4c  mov     ecx, dword ptr [0x10194708]
10009a52  or      eax, 0xffffffff
10009a55  mov     edi, ecx
10009a57  xor     edx, edx
10009a59  or      edi, 0x100
10009a5f  mov     ebp, dword ptr [0x10194710]
10009a65  sar     edi, 8
10009a68  div     edi
10009a6a  mov     ebx, dword ptr [0x10194714]
10009a70  mov     edi, ebp
10009a72  sar     edi, 0x10
10009a75  sar     ebx, 0x10
10009a78  mov     edx, dword ptr [esp + 0x10]
10009a7c  shr     eax, 2
10009a7f  imul    edi, eax
10009a82  imul    ebx, eax
10009a85  mov     eax, dword ptr [esp + 0x1c]
10009a89  mov     dword ptr [0x10194704], edi
10009a8f  cmp     edx, eax
10009a91  mov     dword ptr [0x1019470c], ebx
10009a97  mov     dword ptr [esp + 0x14], ebx
10009a9b  jle     0x10009c95
10009aa1  mov     ecx, dword ptr [esp + 0x18]
10009aa5  mov     eax, dword ptr [0x101943a8]
10009aaa  mov     edx, dword ptr [0x101943a4]
10009ab0  shl     eax, cl
10009ab2  shl     edx, cl
10009ab4  mov     dword ptr [esp + 0x54], eax
10009ab8  mov     eax, dword ptr [0x101943ac]
10009abd  shl     eax, cl
10009abf  mov     dword ptr [esp + 0x50], edx
10009ac3  mov     dword ptr [esp + 0x58], eax
10009ac7  jmp     0x10009acd
10009ac9  mov     edx, dword ptr [esp + 0x50]
10009acd  mov     eax, dword ptr [0x10194708]
10009ad2  add     eax, edx
10009ad4  xor     edx, edx
10009ad6  mov     ecx, eax
10009ad8  mov     dword ptr [0x10194708], eax
10009add  or      ch, 1
10009ae0  or      eax, 0xffffffff
10009ae3  sar     ecx, 8
10009ae6  div     ecx
10009ae8  mov     edx, dword ptr [esp + 0x1c]
10009aec  mov     ecx, dword ptr [esp + 0x10]
10009af0  sub     ecx, edx
10009af2  mov     edx, dword ptr [esp + 0x54]
10009af6  add     ebp, edx
10009af8  mov     dword ptr [esp + 0x10], ecx
10009afc  mov     edx, ebp
10009afe  mov     ecx, dword ptr [esp + 0x18]
10009b02  sar     edx, 0x10
10009b05  mov     dword ptr [0x10194710], ebp
10009b0b  shr     eax, 2
10009b0e  imul    edx, eax
10009b11  mov     dword ptr [0x10194704], edx
10009b17  sub     edx, edi
10009b19  sar     edx, cl
10009b1b  mov     ecx, dword ptr [esp + 0x58]
10009b1f  mov     dword ptr [esp + 0x20], edx
10009b23  mov     edx, dword ptr [0x10194714]
10009b29  add     edx, ecx
10009b2b  mov     ecx, dword ptr [esp + 0x18]
10009b2f  mov     dword ptr [0x10194714], edx
10009b35  sar     edx, 0x10
10009b38  imul    edx, eax
10009b3b  mov     eax, dword ptr [esp + 0x1c]
10009b3f  mov     dword ptr [0x1019470c], edx
10009b45  sub     edx, ebx
10009b47  sar     edx, cl
10009b49  test    eax, eax
10009b4b  mov     dword ptr [esp + 0x24], edx
10009b4f  jle     0x10009c81
10009b55  mov     dword ptr [esp + 0x2c], eax
10009b59  mov     ecx, dword ptr [esp + 0x30]
10009b5d  mov     eax, edi
10009b5f  sar     ebx, 0x10
10009b62  and     ebx, ecx
10009b64  mov     ecx, dword ptr [esp + 0x34]
10009b68  shl     ebx, cl
10009b6a  mov     ecx, dword ptr [esp + 0x38]
10009b6e  xor     edx, edx
10009b70  sar     eax, 0x10
10009b73  and     eax, ecx
10009b75  mov     ecx, dword ptr [esp + 0x3c]
10009b79  add     ecx, ebx
10009b7b  xor     ebx, ebx
10009b7d  mov     dx, word ptr [esi]
10009b80  mov     ebp, dword ptr [0x1019431c]
10009b86  mov     bl, byte ptr [eax + ecx]
10009b89  mov     eax, dword ptr [esp + 0x40]
10009b8d  xor     ecx, ecx
10009b8f  add     esi, 2
10009b92  mov     eax, dword ptr [eax + ebx*4]
10009b95  mov     ebx, edx
10009b97  mov     cl, ah
10009b99  mov     dword ptr [esp + 0x28], eax
10009b9d  imul    ecx, dword ptr [0x1019430c]
10009ba4  sar     ebx, 2
10009ba7  shr     ecx, 0x17
10009baa  imul    ecx, dword ptr [0x10194304]
10009bb1  and     ebx, 0xf8
10009bb7  and     eax, 0xff
10009bbc  imul    eax, dword ptr [0x10194310]
10009bc3  imul    ebx, ebp
10009bc6  add     ecx, ebx
10009bc8  mov     ebx, edx
10009bca  sar     ebx, 7
10009bcd  shr     eax, 0x17
10009bd0  imul    eax, dword ptr [0x10194304]
10009bd7  and     ebx, 0xf8
10009bdd  and     edx, 0x1f
10009be0  imul    ebx, ebp
10009be3  add     eax, ebx
10009be5  mov     ebx, dword ptr [esp + 0x14]
10009be9  shl     eax, 3
10009bec  sar     ecx, 2
10009bef  and     eax, 0xfc1f
10009bf4  or      ecx, eax
10009bf6  xor     eax, eax
10009bf8  mov     al, byte ptr [esp + 0x2a]
10009bfc  and     ecx, 0xffe0
10009c02  imul    eax, dword ptr [0x10194308]
10009c09  shr     eax, 0x17
10009c0c  imul    eax, dword ptr [0x10194304]
10009c13  shl     edx, 3
10009c16  imul    edx, ebp
10009c19  add     eax, edx
10009c1b  mov     edx, dword ptr [esp + 0x20]
10009c1f  sar     eax, 7
10009c22  or      ecx, eax
10009c24  add     edi, edx
10009c26  mov     word ptr [esi - 2], cx
10009c2a  mov     ecx, dword ptr [esp + 0x24]
10009c2e  mov     eax, dword ptr [0x10194310]
10009c33  add     ebx, ecx
10009c35  mov     ecx, dword ptr [esp + 0x44]
10009c39  mov     edx, dword ptr [esp + 0x48]
10009c3d  mov     ebp, dword ptr [0x1019430c]
10009c43  add     eax, ecx
10009c45  mov     ecx, dword ptr [0x10194308]
10009c4b  mov     dword ptr [0x10194310], eax
10009c50  mov     eax, dword ptr [esp + 0x4c]
10009c54  add     ebp, edx
10009c56  add     ecx, eax
10009c58  mov     eax, dword ptr [esp + 0x2c]
10009c5c  dec     eax
10009c5d  mov     dword ptr [esp + 0x14], ebx
10009c61  mov     dword ptr [0x1019430c], ebp
10009c67  mov     dword ptr [0x10194308], ecx
10009c6d  mov     dword ptr [esp + 0x2c], eax
10009c71  jne     0x10009b59
10009c77  mov     ebp, dword ptr [0x10194710]
10009c7d  mov     eax, dword ptr [esp + 0x1c]
10009c81  cmp     dword ptr [esp + 0x10], eax
10009c85  jg      0x10009ac9
10009c8b  mov     ecx, dword ptr [0x10194708]
10009c91  mov     edx, dword ptr [esp + 0x10]
10009c95  test    edx, edx
10009c97  jle     0x10009e55
10009c9d  mov     eax, dword ptr [0x101943a4]
10009ca2  imul    eax, edx
10009ca5  add     ecx, eax
10009ca7  or      eax, 0xffffffff
10009caa  mov     dword ptr [0x10194708], ecx
10009cb0  or      ch, 1
10009cb3  sar     ecx, 8
10009cb6  xor     edx, edx
10009cb8  div     ecx
10009cba  mov     edx, dword ptr [0x101943a8]
10009cc0  mov     ecx, dword ptr [esp + 0x10]
10009cc4  imul    edx, ecx
10009cc7  add     ebp, edx
10009cc9  mov     edx, dword ptr [ecx*4 + 0x101944f4]
10009cd0  mov     dword ptr [0x10194710], ebp
10009cd6  sar     ebp, 0x10
10009cd9  shr     eax, 2
10009cdc  imul    ebp, eax
10009cdf  mov     dword ptr [0x10194704], ebp
10009ce5  sub     ebp, edi
10009ce7  sar     ebp, 0xc
10009cea  imul    ebp, edx
10009ced  sar     ebp, 4
10009cf0  mov     dword ptr [esp + 0x20], ebp
10009cf4  mov     ebp, dword ptr [0x101943ac]
10009cfa  imul    ebp, ecx
10009cfd  mov     ecx, dword ptr [0x10194714]
10009d03  add     ecx, ebp
10009d05  mov     dword ptr [0x10194714], ecx
10009d0b  sar     ecx, 0x10
10009d0e  imul    ecx, eax
10009d11  mov     eax, ecx
10009d13  mov     dword ptr [0x1019470c], eax
10009d18  sub     eax, ebx
10009d1a  sar     eax, 0xc
10009d1d  imul    eax, edx
10009d20  sar     eax, 4
10009d23  mov     dword ptr [esp + 0x24], eax
10009d27  mov     eax, dword ptr [esp + 0x10]
10009d2b  test    eax, eax
10009d2d  jle     0x10009e55
10009d33  mov     dword ptr [esp + 0x2c], eax
10009d37  mov     ecx, dword ptr [esp + 0x30]
10009d3b  mov     eax, dword ptr [esp + 0x38]
10009d3f  sar     ebx, 0x10
10009d42  and     ebx, ecx
10009d44  mov     ecx, dword ptr [esp + 0x34]
10009d48  shl     ebx, cl
10009d4a  mov     ecx, edi
10009d4c  xor     edx, edx
10009d4e  sar     ecx, 0x10
10009d51  and     ecx, eax
10009d53  mov     eax, dword ptr [esp + 0x3c]
10009d57  add     eax, ebx
10009d59  xor     ebx, ebx
10009d5b  mov     dx, word ptr [esi]
10009d5e  mov     ebp, dword ptr [0x1019431c]
10009d64  mov     bl, byte ptr [ecx + eax]
10009d67  mov     ecx, dword ptr [esp + 0x40]
10009d6b  add     esi, 2
10009d6e  mov     eax, dword ptr [ecx + ebx*4]
10009d71  xor     ecx, ecx
10009d73  mov     cl, ah
10009d75  mov     ebx, edx
10009d77  imul    ecx, dword ptr [0x1019430c]
10009d7e  sar     ebx, 2
10009d81  shr     ecx, 0x17
10009d84  imul    ecx, dword ptr [0x10194304]
10009d8b  and     ebx, 0xf8
10009d91  mov     dword ptr [esp + 0x28], eax
10009d95  imul    ebx, ebp
10009d98  and     eax, 0xff
10009d9d  add     ecx, ebx
10009d9f  imul    eax, dword ptr [0x10194310]
10009da6  mov     ebx, edx
10009da8  and     edx, 0x1f
10009dab  sar     ebx, 7
10009dae  shr     eax, 0x17
10009db1  imul    eax, dword ptr [0x10194304]
10009db8  and     ebx, 0xf8
10009dbe  imul    ebx, ebp
10009dc1  add     eax, ebx
10009dc3  mov     ebx, dword ptr [esp + 0x14]
10009dc7  shl     eax, 3
10009dca  sar     ecx, 2
10009dcd  and     eax, 0xfc1f
10009dd2  or      ecx, eax
10009dd4  xor     eax, eax
10009dd6  mov     al, byte ptr [esp + 0x2a]
10009dda  and     ecx, 0xffe0
10009de0  imul    eax, dword ptr [0x10194308]
10009de7  shr     eax, 0x17
10009dea  imul    eax, dword ptr [0x10194304]
10009df1  shl     edx, 3
10009df4  imul    edx, ebp
10009df7  add     eax, edx
10009df9  mov     edx, dword ptr [esp + 0x20]
10009dfd  sar     eax, 7
10009e00  or      ecx, eax
10009e02  add     edi, edx
10009e04  mov     word ptr [esi - 2], cx
10009e08  mov     ecx, dword ptr [esp + 0x24]
10009e0c  mov     eax, dword ptr [0x10194310]
10009e11  add     ebx, ecx
10009e13  mov     ecx, dword ptr [esp + 0x44]
10009e17  mov     edx, dword ptr [esp + 0x48]
10009e1b  mov     ebp, dword ptr [0x1019430c]
10009e21  add     eax, ecx
10009e23  mov     ecx, dword ptr [0x10194308]
10009e29  mov     dword ptr [0x10194310], eax
10009e2e  mov     eax, dword ptr [esp + 0x4c]
10009e32  add     ebp, edx
10009e34  add     ecx, eax
10009e36  mov     eax, dword ptr [esp + 0x2c]
10009e3a  dec     eax
10009e3b  mov     dword ptr [esp + 0x14], ebx
10009e3f  mov     dword ptr [0x1019430c], ebp
10009e45  mov     dword ptr [0x10194308], ecx
10009e4b  mov     dword ptr [esp + 0x2c], eax
10009e4f  jne     0x10009d37
10009e55  pop     edi
10009e56  pop     esi
10009e57  pop     ebp
10009e58  pop     ebx
10009e59  add     esp, 0x4c
10009e5c  ret     

; ---- Rop15_565  0x10009e60, 1211 bytes
10009e60  sub     esp, 0x4c
10009e63  mov     ecx, dword ptr [0x10194384]
10009e69  mov     edx, dword ptr [0x101944b4]
10009e6f  mov     dword ptr [esp + 8], ecx
10009e73  mov     ecx, dword ptr [0x101944b8]
10009e79  mov     eax, dword ptr [0x10194380]
10009e7e  mov     dword ptr [esp + 0x20], ecx
10009e82  mov     ecx, dword ptr [0x101944a4]
10009e88  mov     dword ptr [esp + 0x28], edx
10009e8c  mov     edx, dword ptr [0x101944a0]
10009e92  mov     dword ptr [esp + 0x30], ecx
10009e96  mov     ecx, dword ptr [0x101943b0]
10009e9c  mov     dword ptr [esp + 0x2c], edx
10009ea0  mov     edx, dword ptr [0x101944ac]
10009ea6  mov     dword ptr [esp + 0x34], ecx
10009eaa  mov     ecx, dword ptr [0x101943b8]
10009eb0  push    ebx
10009eb1  mov     dword ptr [esp + 0x40], ecx
10009eb5  mov     ecx, dword ptr [0x10194388]
10009ebb  mov     dword ptr [esp + 0x10], eax
10009ebf  mov     eax, dword ptr [0x101944b0]
10009ec4  mov     dword ptr [esp + 0x28], edx
10009ec8  mov     edx, dword ptr [0x101943b4]
10009ece  push    ebp
10009ecf  push    esi
10009ed0  mov     esi, dword ptr [0x1019449c]
10009ed6  push    edi
10009ed7  test    ecx, ecx
10009ed9  mov     dword ptr [esp + 0x10], eax
10009edd  mov     dword ptr [esp + 0x48], edx
10009ee1  je      0x10009f0c
10009ee3  mov     ebx, dword ptr [0x10194714]
10009ee9  mov     edx, dword ptr [0x101943a8]
10009eef  mov     ecx, dword ptr [0x101943ac]
10009ef5  mov     edi, dword ptr [0x10194710]
10009efb  mov     dword ptr [esp + 0x14], ebx
10009eff  mov     dword ptr [esp + 0x20], edx
10009f03  mov     dword ptr [esp + 0x24], ecx
10009f07  jmp     0x1000a1ea
10009f0c  mov     ecx, dword ptr [0x10194708]
10009f12  or      eax, 0xffffffff
10009f15  mov     edi, ecx
10009f17  xor     edx, edx
10009f19  or      edi, 0x100
10009f1f  mov     ebp, dword ptr [0x10194710]
10009f25  sar     edi, 8
10009f28  div     edi
10009f2a  mov     ebx, dword ptr [0x10194714]
10009f30  mov     edi, ebp
10009f32  sar     edi, 0x10
10009f35  sar     ebx, 0x10
10009f38  mov     edx, dword ptr [esp + 0x10]
10009f3c  shr     eax, 2
10009f3f  imul    edi, eax
10009f42  imul    ebx, eax
10009f45  mov     eax, dword ptr [esp + 0x1c]
10009f49  mov     dword ptr [0x10194704], edi
10009f4f  cmp     edx, eax
10009f51  mov     dword ptr [0x1019470c], ebx
10009f57  mov     dword ptr [esp + 0x14], ebx
10009f5b  jle     0x1000a154
10009f61  mov     ecx, dword ptr [esp + 0x18]
10009f65  mov     eax, dword ptr [0x101943a8]
10009f6a  mov     edx, dword ptr [0x101943a4]
10009f70  shl     eax, cl
10009f72  shl     edx, cl
10009f74  mov     dword ptr [esp + 0x54], eax
10009f78  mov     eax, dword ptr [0x101943ac]
10009f7d  shl     eax, cl
10009f7f  mov     dword ptr [esp + 0x50], edx
10009f83  mov     dword ptr [esp + 0x58], eax
10009f87  jmp     0x10009f8d
10009f89  mov     edx, dword ptr [esp + 0x50]
10009f8d  mov     eax, dword ptr [0x10194708]
10009f92  add     eax, edx
10009f94  xor     edx, edx
10009f96  mov     ecx, eax
10009f98  mov     dword ptr [0x10194708], eax
10009f9d  or      ch, 1
10009fa0  or      eax, 0xffffffff
10009fa3  sar     ecx, 8
10009fa6  div     ecx
10009fa8  mov     edx, dword ptr [esp + 0x1c]
10009fac  mov     ecx, dword ptr [esp + 0x10]
10009fb0  sub     ecx, edx
10009fb2  mov     edx, dword ptr [esp + 0x54]
10009fb6  add     ebp, edx
10009fb8  mov     dword ptr [esp + 0x10], ecx
10009fbc  mov     edx, ebp
10009fbe  mov     ecx, dword ptr [esp + 0x18]
10009fc2  sar     edx, 0x10
10009fc5  mov     dword ptr [0x10194710], ebp
10009fcb  shr     eax, 2
10009fce  imul    edx, eax
10009fd1  mov     dword ptr [0x10194704], edx
10009fd7  sub     edx, edi
10009fd9  sar     edx, cl
10009fdb  mov     ecx, dword ptr [esp + 0x58]
10009fdf  mov     dword ptr [esp + 0x20], edx
10009fe3  mov     edx, dword ptr [0x10194714]
10009fe9  add     edx, ecx
10009feb  mov     ecx, dword ptr [esp + 0x18]
10009fef  mov     dword ptr [0x10194714], edx
10009ff5  sar     edx, 0x10
10009ff8  imul    edx, eax
10009ffb  mov     eax, dword ptr [esp + 0x1c]
10009fff  mov     dword ptr [0x1019470c], edx
1000a005  sub     edx, ebx
1000a007  sar     edx, cl
1000a009  test    eax, eax
1000a00b  mov     dword ptr [esp + 0x24], edx
1000a00f  jle     0x1000a140
1000a015  mov     dword ptr [esp + 0x2c], eax
1000a019  mov     ecx, dword ptr [esp + 0x30]
1000a01d  mov     eax, edi
1000a01f  sar     ebx, 0x10
1000a022  and     ebx, ecx
1000a024  mov     ecx, dword ptr [esp + 0x34]
1000a028  shl     ebx, cl
1000a02a  mov     ecx, dword ptr [esp + 0x38]
1000a02e  xor     edx, edx
1000a030  sar     eax, 0x10
1000a033  and     eax, ecx
1000a035  mov     ecx, dword ptr [esp + 0x3c]
1000a039  add     ecx, ebx
1000a03b  xor     ebx, ebx
1000a03d  mov     dx, word ptr [esi]
1000a040  mov     ebp, dword ptr [0x1019431c]
1000a046  mov     bl, byte ptr [eax + ecx]
1000a049  mov     eax, dword ptr [esp + 0x40]
1000a04d  xor     ecx, ecx
1000a04f  add     esi, 2
1000a052  mov     eax, dword ptr [eax + ebx*4]
1000a055  mov     ebx, edx
1000a057  mov     cl, ah
1000a059  mov     dword ptr [esp + 0x28], eax
1000a05d  imul    ecx, dword ptr [0x1019430c]
1000a064  sar     ebx, 3
1000a067  shr     ecx, 0x17
1000a06a  imul    ecx, dword ptr [0x10194304]
1000a071  and     ebx, 0xfc
1000a077  and     eax, 0xff
1000a07c  imul    eax, dword ptr [0x10194310]
1000a083  imul    ebx, ebp
1000a086  add     ecx, ebx
1000a088  mov     ebx, edx
1000a08a  sar     ebx, 8
1000a08d  shr     eax, 0x17
1000a090  imul    eax, dword ptr [0x10194304]
1000a097  and     ebx, 0xf8
1000a09d  and     edx, 0x1f
1000a0a0  imul    ebx, ebp
1000a0a3  add     eax, ebx
1000a0a5  mov     ebx, dword ptr [esp + 0x14]
1000a0a9  shl     eax, 4
1000a0ac  sar     ecx, 1
1000a0ae  and     eax, 0xf81f
1000a0b3  or      ecx, eax
1000a0b5  xor     eax, eax
1000a0b7  mov     al, byte ptr [esp + 0x2a]
1000a0bb  and     ecx, 0xffe0
1000a0c1  imul    eax, dword ptr [0x10194308]
1000a0c8  shr     eax, 0x17
1000a0cb  imul    eax, dword ptr [0x10194304]
1000a0d2  shl     edx, 3
1000a0d5  imul    edx, ebp
1000a0d8  add     eax, edx
1000a0da  mov     edx, dword ptr [esp + 0x20]
1000a0de  sar     eax, 7
1000a0e1  or      ecx, eax
1000a0e3  add     edi, edx
1000a0e5  mov     word ptr [esi - 2], cx
1000a0e9  mov     ecx, dword ptr [esp + 0x24]
1000a0ed  mov     eax, dword ptr [0x10194310]
1000a0f2  add     ebx, ecx
1000a0f4  mov     ecx, dword ptr [esp + 0x44]
1000a0f8  mov     edx, dword ptr [esp + 0x48]
1000a0fc  mov     ebp, dword ptr [0x1019430c]
1000a102  add     eax, ecx
1000a104  mov     ecx, dword ptr [0x10194308]
1000a10a  mov     dword ptr [0x10194310], eax
1000a10f  mov     eax, dword ptr [esp + 0x4c]
1000a113  add     ebp, edx
1000a115  add     ecx, eax
1000a117  mov     eax, dword ptr [esp + 0x2c]
1000a11b  dec     eax
1000a11c  mov     dword ptr [esp + 0x14], ebx
1000a120  mov     dword ptr [0x1019430c], ebp
1000a126  mov     dword ptr [0x10194308], ecx
1000a12c  mov     dword ptr [esp + 0x2c], eax
1000a130  jne     0x1000a019
1000a136  mov     ebp, dword ptr [0x10194710]
1000a13c  mov     eax, dword ptr [esp + 0x1c]
1000a140  cmp     dword ptr [esp + 0x10], eax
1000a144  jg      0x10009f89
1000a14a  mov     ecx, dword ptr [0x10194708]
1000a150  mov     edx, dword ptr [esp + 0x10]
1000a154  test    edx, edx
1000a156  jle     0x1000a313
1000a15c  mov     eax, dword ptr [0x101943a4]
1000a161  imul    eax, edx
1000a164  add     ecx, eax
1000a166  or      eax, 0xffffffff
1000a169  mov     dword ptr [0x10194708], ecx
1000a16f  or      ch, 1
1000a172  sar     ecx, 8
1000a175  xor     edx, edx
1000a177  div     ecx
1000a179  mov     edx, dword ptr [0x101943a8]
1000a17f  mov     ecx, dword ptr [esp + 0x10]
1000a183  imul    edx, ecx
1000a186  add     ebp, edx
1000a188  mov     edx, dword ptr [ecx*4 + 0x101944f4]
1000a18f  mov     dword ptr [0x10194710], ebp
1000a195  sar     ebp, 0x10
1000a198  shr     eax, 2
1000a19b  imul    ebp, eax
1000a19e  mov     dword ptr [0x10194704], ebp
1000a1a4  sub     ebp, edi
1000a1a6  sar     ebp, 0xc
1000a1a9  imul    ebp, edx
1000a1ac  sar     ebp, 4
1000a1af  mov     dword ptr [esp + 0x20], ebp
1000a1b3  mov     ebp, dword ptr [0x101943ac]
1000a1b9  imul    ebp, ecx
1000a1bc  mov     ecx, dword ptr [0x10194714]
1000a1c2  add     ecx, ebp
1000a1c4  mov     dword ptr [0x10194714], ecx
1000a1ca  sar     ecx, 0x10
1000a1cd  imul    ecx, eax
1000a1d0  mov     eax, ecx
1000a1d2  mov     dword ptr [0x1019470c], eax
1000a1d7  sub     eax, ebx
1000a1d9  sar     eax, 0xc
1000a1dc  imul    eax, edx
1000a1df  sar     eax, 4
1000a1e2  mov     dword ptr [esp + 0x24], eax
1000a1e6  mov     eax, dword ptr [esp + 0x10]
1000a1ea  test    eax, eax
1000a1ec  jle     0x1000a313
1000a1f2  mov     dword ptr [esp + 0x2c], eax
1000a1f6  mov     ecx, dword ptr [esp + 0x30]
1000a1fa  mov     eax, dword ptr [esp + 0x38]
1000a1fe  sar     ebx, 0x10
1000a201  and     ebx, ecx
1000a203  mov     ecx, dword ptr [esp + 0x34]
1000a207  shl     ebx, cl
1000a209  mov     ecx, edi
1000a20b  xor     edx, edx
1000a20d  sar     ecx, 0x10
1000a210  and     ecx, eax
1000a212  mov     eax, dword ptr [esp + 0x3c]
1000a216  add     eax, ebx
1000a218  xor     ebx, ebx
1000a21a  mov     dx, word ptr [esi]
1000a21d  mov     ebp, dword ptr [0x1019431c]
1000a223  mov     bl, byte ptr [ecx + eax]
1000a226  mov     ecx, dword ptr [esp + 0x40]
1000a22a  add     esi, 2
1000a22d  mov     eax, dword ptr [ecx + ebx*4]
1000a230  xor     ecx, ecx
1000a232  mov     cl, ah
1000a234  mov     ebx, edx
1000a236  imul    ecx, dword ptr [0x1019430c]
1000a23d  sar     ebx, 3
1000a240  shr     ecx, 0x17
1000a243  imul    ecx, dword ptr [0x10194304]
1000a24a  and     ebx, 0xfc
1000a250  mov     dword ptr [esp + 0x28], eax
1000a254  imul    ebx, ebp
1000a257  and     eax, 0xff
1000a25c  add     ecx, ebx
1000a25e  imul    eax, dword ptr [0x10194310]
1000a265  mov     ebx, edx
1000a267  and     edx, 0x1f
1000a26a  sar     ebx, 8
1000a26d  shr     eax, 0x17
1000a270  imul    eax, dword ptr [0x10194304]
1000a277  and     ebx, 0xf8
1000a27d  imul    ebx, ebp
1000a280  add     eax, ebx
1000a282  mov     ebx, dword ptr [esp + 0x14]
1000a286  shl     eax, 4
1000a289  sar     ecx, 1
1000a28b  and     eax, 0xf81f
1000a290  or      ecx, eax
1000a292  xor     eax, eax
1000a294  mov     al, byte ptr [esp + 0x2a]
1000a298  and     ecx, 0xffe0
1000a29e  imul    eax, dword ptr [0x10194308]
1000a2a5  shr     eax, 0x17
1000a2a8  imul    eax, dword ptr [0x10194304]
1000a2af  shl     edx, 3
1000a2b2  imul    edx, ebp
1000a2b5  add     eax, edx
1000a2b7  mov     edx, dword ptr [esp + 0x20]
1000a2bb  sar     eax, 7
1000a2be  or      ecx, eax
1000a2c0  add     edi, edx
1000a2c2  mov     word ptr [esi - 2], cx
1000a2c6  mov     ecx, dword ptr [esp + 0x24]
1000a2ca  mov     eax, dword ptr [0x10194310]
1000a2cf  add     ebx, ecx
1000a2d1  mov     ecx, dword ptr [esp + 0x44]
1000a2d5  mov     edx, dword ptr [esp + 0x48]
1000a2d9  mov     ebp, dword ptr [0x1019430c]
1000a2df  add     eax, ecx
1000a2e1  mov     ecx, dword ptr [0x10194308]
1000a2e7  mov     dword ptr [0x10194310], eax
1000a2ec  mov     eax, dword ptr [esp + 0x4c]
1000a2f0  add     ebp, edx
1000a2f2  add     ecx, eax
1000a2f4  mov     eax, dword ptr [esp + 0x2c]
1000a2f8  dec     eax
1000a2f9  mov     dword ptr [esp + 0x14], ebx
1000a2fd  mov     dword ptr [0x1019430c], ebp
1000a303  mov     dword ptr [0x10194308], ecx
1000a309  mov     dword ptr [esp + 0x2c], eax
1000a30d  jne     0x1000a1f6
1000a313  pop     edi
1000a314  pop     esi
1000a315  pop     ebp
1000a316  pop     ebx
1000a317  add     esp, 0x4c
1000a31a  ret     

; ---- Rop16_555  0x1000a320, 1379 bytes
1000a320  sub     esp, 0x5c
1000a323  mov     ecx, dword ptr [0x10194384]
1000a329  mov     edx, dword ptr [0x101944b4]
1000a32f  mov     dword ptr [esp + 4], ecx
1000a333  mov     ecx, dword ptr [0x101944b8]
1000a339  mov     eax, dword ptr [0x10194380]
1000a33e  mov     dword ptr [esp + 0x30], ecx
1000a342  mov     ecx, dword ptr [0x101944a4]
1000a348  mov     dword ptr [esp + 0x38], edx
1000a34c  mov     edx, dword ptr [0x101944a0]
1000a352  mov     dword ptr [esp + 0x40], ecx
1000a356  mov     ecx, dword ptr [0x101944e4]
1000a35c  mov     dword ptr [esp + 0x3c], edx
1000a360  mov     edx, dword ptr [0x101944ac]
1000a366  mov     dword ptr [esp + 0x14], ecx
1000a36a  mov     ecx, dword ptr [0x101943b4]
1000a370  mov     dword ptr [esp + 0x34], edx
1000a374  mov     edx, dword ptr [0x101943b0]
1000a37a  push    ebx
1000a37b  mov     dword ptr [esp + 0x4c], ecx
1000a37f  mov     ecx, dword ptr [0x10194388]
1000a385  push    ebp
1000a386  mov     ebp, dword ptr [0x101943c0]
1000a38c  mov     dword ptr [esp + 0x18], eax
1000a390  mov     eax, dword ptr [0x101944b0]
1000a395  mov     dword ptr [esp + 0x4c], edx
1000a399  mov     edx, dword ptr [0x101943b8]
1000a39f  push    esi
1000a3a0  mov     esi, dword ptr [0x1019449c]
1000a3a6  test    ecx, ecx
1000a3a8  push    edi
1000a3a9  mov     dword ptr [esp + 0x10], eax
1000a3ad  mov     dword ptr [esp + 0x3c], ebp
1000a3b1  mov     dword ptr [esp + 0x5c], edx
1000a3b5  je      0x1000a3f4
1000a3b7  mov     ecx, dword ptr [0x101943a8]
1000a3bd  mov     ebx, dword ptr [0x10194714]
1000a3c3  mov     edx, dword ptr [0x101943ac]
1000a3c9  mov     ebp, dword ptr [0x10194708]
1000a3cf  mov     edi, dword ptr [0x10194710]
1000a3d5  mov     dword ptr [esp + 0x28], ecx
1000a3d9  mov     ecx, dword ptr [0x101943a4]
1000a3df  mov     dword ptr [esp + 0x18], ebx
1000a3e3  mov     dword ptr [esp + 0x2c], edx
1000a3e7  mov     dword ptr [esp + 0x1c], ebp
1000a3eb  mov     dword ptr [esp + 0x30], ecx
1000a3ef  jmp     0x1000a732
1000a3f4  mov     ecx, dword ptr [0x10194708]
1000a3fa  or      eax, 0xffffffff
1000a3fd  mov     edi, ecx
1000a3ff  xor     edx, edx
1000a401  or      edi, 0x100
1000a407  mov     ebx, dword ptr [0x10194714]
1000a40d  sar     edi, 8
1000a410  div     edi
1000a412  mov     edi, dword ptr [0x10194710]
1000a418  mov     edx, dword ptr [esp + 0x10]
1000a41c  sar     edi, 0x10
1000a41f  sar     ebx, 0x10
1000a422  shr     eax, 2
1000a425  imul    edi, eax
1000a428  imul    ebx, eax
1000a42b  sar     eax, 4
1000a42e  imul    eax, ebp
1000a431  mov     ebp, eax
1000a433  mov     eax, dword ptr [esp + 0x20]
1000a437  cmp     edx, eax
1000a439  mov     dword ptr [0x10194704], edi
1000a43f  mov     dword ptr [0x1019470c], ebx
1000a445  mov     dword ptr [esp + 0x18], ebx
1000a449  mov     dword ptr [esp + 0x1c], ebp
1000a44d  jle     0x1000a674
1000a453  mov     ecx, dword ptr [esp + 0x14]
1000a457  mov     eax, dword ptr [0x101943a8]
1000a45c  mov     edx, dword ptr [0x101943a4]
1000a462  shl     eax, cl
1000a464  shl     edx, cl
1000a466  mov     dword ptr [esp + 0x64], eax
1000a46a  mov     eax, dword ptr [0x101943ac]
1000a46f  shl     eax, cl
1000a471  mov     dword ptr [esp + 0x60], edx
1000a475  mov     dword ptr [esp + 0x68], eax
1000a479  jmp     0x1000a47f
1000a47b  mov     edx, dword ptr [esp + 0x60]
1000a47f  mov     eax, dword ptr [0x10194708]
1000a484  add     eax, edx
1000a486  xor     edx, edx
1000a488  mov     ecx, eax
1000a48a  mov     dword ptr [0x10194708], eax
1000a48f  or      ch, 1
1000a492  or      eax, 0xffffffff
1000a495  sar     ecx, 8
1000a498  div     ecx
1000a49a  mov     edx, dword ptr [esp + 0x20]
1000a49e  mov     ecx, dword ptr [esp + 0x10]
1000a4a2  sub     ecx, edx
1000a4a4  mov     edx, dword ptr [0x10194710]
1000a4aa  mov     dword ptr [esp + 0x10], ecx
1000a4ae  mov     ecx, dword ptr [esp + 0x64]
1000a4b2  add     edx, ecx
1000a4b4  mov     ecx, dword ptr [esp + 0x14]
1000a4b8  mov     dword ptr [0x10194710], edx
1000a4be  sar     edx, 0x10
1000a4c1  shr     eax, 2
1000a4c4  imul    edx, eax
1000a4c7  mov     dword ptr [0x10194704], edx
1000a4cd  sub     edx, edi
1000a4cf  sar     edx, cl
1000a4d1  mov     ecx, dword ptr [esp + 0x68]
1000a4d5  mov     dword ptr [esp + 0x28], edx
1000a4d9  mov     edx, dword ptr [0x10194714]
1000a4df  add     edx, ecx
1000a4e1  mov     ecx, dword ptr [esp + 0x14]
1000a4e5  mov     dword ptr [0x10194714], edx
1000a4eb  sar     edx, 0x10
1000a4ee  imul    edx, eax
1000a4f1  sar     eax, 4
1000a4f4  imul    eax, dword ptr [esp + 0x3c]
1000a4f9  sub     eax, ebp
1000a4fb  mov     dword ptr [0x1019470c], edx
1000a501  sar     eax, cl
1000a503  sub     edx, ebx
1000a505  sar     edx, cl
1000a507  mov     dword ptr [esp + 0x30], eax
1000a50b  mov     eax, dword ptr [esp + 0x20]
1000a50f  test    eax, eax
1000a511  mov     dword ptr [esp + 0x2c], edx
1000a515  jle     0x1000a660
1000a51b  mov     dword ptr [esp + 0x38], eax
1000a51f  mov     eax, dword ptr [esp + 0x24]
1000a523  mov     ecx, dword ptr [esp + 0x40]
1000a527  sar     ebp, 0x10
1000a52a  mov     word ptr [eax], bp
1000a52d  add     eax, 2
1000a530  sar     ebx, 0x10
1000a533  and     ebx, ecx
1000a535  mov     ecx, dword ptr [esp + 0x44]
1000a539  mov     dword ptr [esp + 0x24], eax
1000a53d  mov     eax, edi
1000a53f  shl     ebx, cl
1000a541  mov     ecx, dword ptr [esp + 0x48]
1000a545  xor     edx, edx
1000a547  sar     eax, 0x10
1000a54a  and     eax, ecx
1000a54c  mov     ecx, dword ptr [esp + 0x4c]
1000a550  add     ecx, ebx
1000a552  xor     ebx, ebx
1000a554  mov     dx, word ptr [esi]
1000a557  mov     ebp, dword ptr [0x1019431c]
1000a55d  mov     bl, byte ptr [eax + ecx]
1000a560  mov     eax, dword ptr [esp + 0x50]
1000a564  xor     ecx, ecx
1000a566  add     esi, 2
1000a569  mov     eax, dword ptr [eax + ebx*4]
1000a56c  mov     ebx, edx
1000a56e  mov     cl, ah
1000a570  mov     dword ptr [esp + 0x34], eax
1000a574  imul    ecx, dword ptr [0x1019430c]
1000a57b  sar     ebx, 2
1000a57e  shr     ecx, 0x17
1000a581  imul    ecx, dword ptr [0x10194304]
1000a588  and     ebx, 0xf8
1000a58e  and     eax, 0xff
1000a593  imul    eax, dword ptr [0x10194310]
1000a59a  imul    ebx, ebp
1000a59d  add     ecx, ebx
1000a59f  mov     ebx, edx
1000a5a1  sar     ebx, 7
1000a5a4  shr     eax, 0x17
1000a5a7  imul    eax, dword ptr [0x10194304]
1000a5ae  and     ebx, 0xf8
1000a5b4  and     edx, 0x1f
1000a5b7  imul    ebx, ebp
1000a5ba  add     eax, ebx
1000a5bc  mov     ebx, dword ptr [esp + 0x18]
1000a5c0  shl     eax, 3
1000a5c3  sar     ecx, 2
1000a5c6  and     eax, 0xfc1f
1000a5cb  or      ecx, eax
1000a5cd  xor     eax, eax
1000a5cf  mov     al, byte ptr [esp + 0x36]
1000a5d3  and     ecx, 0xffe0
1000a5d9  imul    eax, dword ptr [0x10194308]
1000a5e0  shr     eax, 0x17
1000a5e3  imul    eax, dword ptr [0x10194304]
1000a5ea  shl     edx, 3
1000a5ed  imul    edx, ebp
1000a5f0  add     eax, edx
1000a5f2  mov     edx, dword ptr [esp + 0x28]
1000a5f6  sar     eax, 7
1000a5f9  or      ecx, eax
1000a5fb  add     edi, edx
1000a5fd  mov     edx, dword ptr [esp + 0x58]
1000a601  mov     word ptr [esi - 2], cx
1000a605  mov     ecx, dword ptr [esp + 0x2c]
1000a609  mov     eax, dword ptr [0x10194310]
1000a60e  mov     ebp, dword ptr [0x1019430c]
1000a614  add     ebx, ecx
1000a616  mov     ecx, dword ptr [esp + 0x54]
1000a61a  add     ebp, edx
1000a61c  mov     edx, dword ptr [0x10194308]
1000a622  add     eax, ecx
1000a624  mov     ecx, dword ptr [esp + 0x30]
1000a628  mov     dword ptr [0x10194310], eax
1000a62d  mov     eax, dword ptr [esp + 0x5c]
1000a631  mov     dword ptr [0x1019430c], ebp
1000a637  mov     ebp, dword ptr [esp + 0x1c]
1000a63b  add     edx, eax
1000a63d  mov     dword ptr [esp + 0x18], ebx
1000a641  mov     dword ptr [0x10194308], edx
1000a647  mov     eax, dword ptr [esp + 0x38]
1000a64b  add     ebp, ecx
1000a64d  dec     eax
1000a64e  mov     dword ptr [esp + 0x1c], ebp
1000a652  mov     dword ptr [esp + 0x38], eax
1000a656  jne     0x1000a51f
1000a65c  mov     eax, dword ptr [esp + 0x20]
1000a660  cmp     dword ptr [esp + 0x10], eax
1000a664  jg      0x1000a47b
1000a66a  mov     ecx, dword ptr [0x10194708]
1000a670  mov     edx, dword ptr [esp + 0x10]
1000a674  test    edx, edx
1000a676  jle     0x1000a87b
1000a67c  mov     eax, dword ptr [0x101943a4]
1000a681  imul    eax, edx
1000a684  add     ecx, eax
1000a686  or      eax, 0xffffffff
1000a689  mov     dword ptr [0x10194708], ecx
1000a68f  or      ch, 1
1000a692  sar     ecx, 8
1000a695  xor     edx, edx
1000a697  div     ecx
1000a699  mov     edx, dword ptr [0x101943a8]
1000a69f  mov     ecx, dword ptr [0x10194710]
1000a6a5  imul    edx, dword ptr [esp + 0x10]
1000a6aa  add     ecx, edx
1000a6ac  mov     edx, dword ptr [esp + 0x10]
1000a6b0  mov     dword ptr [0x10194710], ecx
1000a6b6  sar     ecx, 0x10
1000a6b9  mov     edx, dword ptr [edx*4 + 0x101944f4]
1000a6c0  mov     dword ptr [esp + 0x68], edx
1000a6c4  shr     eax, 2
1000a6c7  imul    ecx, eax
1000a6ca  mov     dword ptr [0x10194704], ecx
1000a6d0  sub     ecx, edi
1000a6d2  sar     ecx, 0xc
1000a6d5  imul    ecx, edx
1000a6d8  mov     edx, dword ptr [0x101943ac]
1000a6de  imul    edx, dword ptr [esp + 0x10]
1000a6e3  sar     ecx, 4
1000a6e6  mov     dword ptr [esp + 0x28], ecx
1000a6ea  mov     ecx, dword ptr [0x10194714]
1000a6f0  add     ecx, edx
1000a6f2  mov     edx, dword ptr [esp + 0x68]
1000a6f6  mov     dword ptr [0x10194714], ecx
1000a6fc  sar     ecx, 0x10
1000a6ff  imul    ecx, eax
1000a702  sar     eax, 4
1000a705  imul    eax, dword ptr [esp + 0x3c]
1000a70a  mov     dword ptr [0x1019470c], ecx
1000a710  sub     ecx, ebx
1000a712  sub     eax, ebp
1000a714  sar     ecx, 0xc
1000a717  sar     eax, 0xc
1000a71a  imul    ecx, edx
1000a71d  imul    eax, edx
1000a720  sar     ecx, 4
1000a723  sar     eax, 4
1000a726  mov     dword ptr [esp + 0x30], eax
1000a72a  mov     eax, dword ptr [esp + 0x10]
1000a72e  mov     dword ptr [esp + 0x2c], ecx
1000a732  test    eax, eax
1000a734  jle     0x1000a87b
1000a73a  mov     dword ptr [esp + 0x3c], eax
1000a73e  mov     eax, dword ptr [esp + 0x24]
1000a742  mov     ecx, dword ptr [esp + 0x40]
1000a746  sar     ebp, 0x10
1000a749  mov     word ptr [eax], bp
1000a74c  add     eax, 2
1000a74f  sar     ebx, 0x10
1000a752  and     ebx, ecx
1000a754  mov     ecx, dword ptr [esp + 0x44]
1000a758  mov     dword ptr [esp + 0x24], eax
1000a75c  mov     eax, edi
1000a75e  shl     ebx, cl
1000a760  mov     ecx, dword ptr [esp + 0x48]
1000a764  xor     edx, edx
1000a766  sar     eax, 0x10
1000a769  and     eax, ecx
1000a76b  mov     ecx, dword ptr [esp + 0x4c]
1000a76f  add     ecx, ebx
1000a771  xor     ebx, ebx
1000a773  mov     dx, word ptr [esi]
1000a776  mov     ebp, dword ptr [0x1019431c]
1000a77c  mov     bl, byte ptr [eax + ecx]
1000a77f  mov     eax, dword ptr [esp + 0x50]
1000a783  xor     ecx, ecx
1000a785  add     esi, 2
1000a788  mov     eax, dword ptr [eax + ebx*4]
1000a78b  mov     ebx, edx
1000a78d  mov     cl, ah
1000a78f  mov     dword ptr [esp + 0x34], eax
1000a793  imul    ecx, dword ptr [0x1019430c]
1000a79a  sar     ebx, 2
1000a79d  shr     ecx, 0x17
1000a7a0  imul    ecx, dword ptr [0x10194304]
1000a7a7  and     ebx, 0xf8
1000a7ad  and     eax, 0xff
1000a7b2  imul    eax, dword ptr [0x10194310]
1000a7b9  imul    ebx, ebp
1000a7bc  add     ecx, ebx
1000a7be  mov     ebx, edx
1000a7c0  sar     ebx, 7
1000a7c3  shr     eax, 0x17
1000a7c6  imul    eax, dword ptr [0x10194304]
1000a7cd  and     ebx, 0xf8
1000a7d3  and     edx, 0x1f
1000a7d6  imul    ebx, ebp
1000a7d9  add     eax, ebx
1000a7db  mov     ebx, dword ptr [esp + 0x18]
1000a7df  shl     eax, 3
1000a7e2  sar     ecx, 2
1000a7e5  and     eax, 0xfc1f
1000a7ea  or      ecx, eax
1000a7ec  xor     eax, eax
1000a7ee  mov     al, byte ptr [esp + 0x36]
1000a7f2  and     ecx, 0xffe0
1000a7f8  imul    eax, dword ptr [0x10194308]
1000a7ff  shr     eax, 0x17
1000a802  imul    eax, dword ptr [0x10194304]
1000a809  shl     edx, 3
1000a80c  imul    edx, ebp
1000a80f  add     eax, edx
1000a811  mov     edx, dword ptr [esp + 0x28]
1000a815  sar     eax, 7
1000a818  or      ecx, eax
1000a81a  add     edi, edx
1000a81c  mov     edx, dword ptr [esp + 0x58]
1000a820  mov     word ptr [esi - 2], cx
1000a824  mov     ecx, dword ptr [esp + 0x2c]
1000a828  mov     eax, dword ptr [0x10194310]
1000a82d  mov     ebp, dword ptr [0x1019430c]
1000a833  add     ebx, ecx
1000a835  mov     ecx, dword ptr [esp + 0x54]
1000a839  add     ebp, edx
1000a83b  mov     edx, dword ptr [0x10194308]
1000a841  add     eax, ecx
1000a843  mov     ecx, dword ptr [esp + 0x30]
1000a847  mov     dword ptr [0x10194310], eax
1000a84c  mov     eax, dword ptr [esp + 0x5c]
1000a850  mov     dword ptr [0x1019430c], ebp
1000a856  mov     ebp, dword ptr [esp + 0x1c]
1000a85a  add     edx, eax
1000a85c  mov     dword ptr [esp + 0x18], ebx
1000a860  mov     dword ptr [0x10194308], edx
1000a866  mov     eax, dword ptr [esp + 0x3c]
1000a86a  add     ebp, ecx
1000a86c  dec     eax
1000a86d  mov     dword ptr [esp + 0x1c], ebp
1000a871  mov     dword ptr [esp + 0x3c], eax
1000a875  jne     0x1000a73e
1000a87b  pop     edi
1000a87c  pop     esi
1000a87d  pop     ebp
1000a87e  pop     ebx
1000a87f  add     esp, 0x5c
1000a882  ret     

; ---- Rop16_565  0x1000a890, 1377 bytes
1000a890  sub     esp, 0x5c
1000a893  mov     ecx, dword ptr [0x10194384]
1000a899  mov     edx, dword ptr [0x101944b4]
1000a89f  mov     dword ptr [esp + 4], ecx
1000a8a3  mov     ecx, dword ptr [0x101944b8]
1000a8a9  mov     eax, dword ptr [0x10194380]
1000a8ae  mov     dword ptr [esp + 0x30], ecx
1000a8b2  mov     ecx, dword ptr [0x101944a4]
1000a8b8  mov     dword ptr [esp + 0x38], edx
1000a8bc  mov     edx, dword ptr [0x101944a0]
1000a8c2  mov     dword ptr [esp + 0x40], ecx
1000a8c6  mov     ecx, dword ptr [0x101944e4]
1000a8cc  mov     dword ptr [esp + 0x3c], edx
1000a8d0  mov     edx, dword ptr [0x101944ac]
1000a8d6  mov     dword ptr [esp + 0x14], ecx
1000a8da  mov     ecx, dword ptr [0x101943b4]
1000a8e0  mov     dword ptr [esp + 0x34], edx
1000a8e4  mov     edx, dword ptr [0x101943b0]
1000a8ea  push    ebx
1000a8eb  mov     dword ptr [esp + 0x4c], ecx
1000a8ef  mov     ecx, dword ptr [0x10194388]
1000a8f5  push    ebp
1000a8f6  mov     ebp, dword ptr [0x101943c0]
1000a8fc  mov     dword ptr [esp + 0x18], eax
1000a900  mov     eax, dword ptr [0x101944b0]
1000a905  mov     dword ptr [esp + 0x4c], edx
1000a909  mov     edx, dword ptr [0x101943b8]
1000a90f  push    esi
1000a910  mov     esi, dword ptr [0x1019449c]
1000a916  test    ecx, ecx
1000a918  push    edi
1000a919  mov     dword ptr [esp + 0x10], eax
1000a91d  mov     dword ptr [esp + 0x3c], ebp
1000a921  mov     dword ptr [esp + 0x5c], edx
1000a925  je      0x1000a964
1000a927  mov     ecx, dword ptr [0x101943a8]
1000a92d  mov     ebx, dword ptr [0x10194714]
1000a933  mov     edx, dword ptr [0x101943ac]
1000a939  mov     ebp, dword ptr [0x10194708]
1000a93f  mov     edi, dword ptr [0x10194710]
1000a945  mov     dword ptr [esp + 0x28], ecx
1000a949  mov     ecx, dword ptr [0x101943a4]
1000a94f  mov     dword ptr [esp + 0x18], ebx
1000a953  mov     dword ptr [esp + 0x2c], edx
1000a957  mov     dword ptr [esp + 0x1c], ebp
1000a95b  mov     dword ptr [esp + 0x30], ecx
1000a95f  jmp     0x1000aca1
1000a964  mov     ecx, dword ptr [0x10194708]
1000a96a  or      eax, 0xffffffff
1000a96d  mov     edi, ecx
1000a96f  xor     edx, edx
1000a971  or      edi, 0x100
1000a977  mov     ebx, dword ptr [0x10194714]
1000a97d  sar     edi, 8
1000a980  div     edi
1000a982  mov     edi, dword ptr [0x10194710]
1000a988  mov     edx, dword ptr [esp + 0x10]
1000a98c  sar     edi, 0x10
1000a98f  sar     ebx, 0x10
1000a992  shr     eax, 2
1000a995  imul    edi, eax
1000a998  imul    ebx, eax
1000a99b  sar     eax, 4
1000a99e  imul    eax, ebp
1000a9a1  mov     ebp, eax
1000a9a3  mov     eax, dword ptr [esp + 0x20]
1000a9a7  cmp     edx, eax
1000a9a9  mov     dword ptr [0x10194704], edi
1000a9af  mov     dword ptr [0x1019470c], ebx
1000a9b5  mov     dword ptr [esp + 0x18], ebx
1000a9b9  mov     dword ptr [esp + 0x1c], ebp
1000a9bd  jle     0x1000abe3
1000a9c3  mov     ecx, dword ptr [esp + 0x14]
1000a9c7  mov     eax, dword ptr [0x101943a8]
1000a9cc  mov     edx, dword ptr [0x101943a4]
1000a9d2  shl     eax, cl
1000a9d4  shl     edx, cl
1000a9d6  mov     dword ptr [esp + 0x64], eax
1000a9da  mov     eax, dword ptr [0x101943ac]
1000a9df  shl     eax, cl
1000a9e1  mov     dword ptr [esp + 0x60], edx
1000a9e5  mov     dword ptr [esp + 0x68], eax
1000a9e9  jmp     0x1000a9ef
1000a9eb  mov     edx, dword ptr [esp + 0x60]
1000a9ef  mov     eax, dword ptr [0x10194708]
1000a9f4  add     eax, edx
1000a9f6  xor     edx, edx
1000a9f8  mov     ecx, eax
1000a9fa  mov     dword ptr [0x10194708], eax
1000a9ff  or      ch, 1
1000aa02  or      eax, 0xffffffff
1000aa05  sar     ecx, 8
1000aa08  div     ecx
1000aa0a  mov     edx, dword ptr [esp + 0x20]
1000aa0e  mov     ecx, dword ptr [esp + 0x10]
1000aa12  sub     ecx, edx
1000aa14  mov     edx, dword ptr [0x10194710]
1000aa1a  mov     dword ptr [esp + 0x10], ecx
1000aa1e  mov     ecx, dword ptr [esp + 0x64]
1000aa22  add     edx, ecx
1000aa24  mov     ecx, dword ptr [esp + 0x14]
1000aa28  mov     dword ptr [0x10194710], edx
1000aa2e  sar     edx, 0x10
1000aa31  shr     eax, 2
1000aa34  imul    edx, eax
1000aa37  mov     dword ptr [0x10194704], edx
1000aa3d  sub     edx, edi
1000aa3f  sar     edx, cl
1000aa41  mov     ecx, dword ptr [esp + 0x68]
1000aa45  mov     dword ptr [esp + 0x28], edx
1000aa49  mov     edx, dword ptr [0x10194714]
1000aa4f  add     edx, ecx
1000aa51  mov     ecx, dword ptr [esp + 0x14]
1000aa55  mov     dword ptr [0x10194714], edx
1000aa5b  sar     edx, 0x10
1000aa5e  imul    edx, eax
1000aa61  sar     eax, 4
1000aa64  imul    eax, dword ptr [esp + 0x3c]
1000aa69  sub     eax, ebp
1000aa6b  mov     dword ptr [0x1019470c], edx
1000aa71  sar     eax, cl
1000aa73  sub     edx, ebx
1000aa75  sar     edx, cl
1000aa77  mov     dword ptr [esp + 0x30], eax
1000aa7b  mov     eax, dword ptr [esp + 0x20]
1000aa7f  test    eax, eax
1000aa81  mov     dword ptr [esp + 0x2c], edx
1000aa85  jle     0x1000abcf
1000aa8b  mov     dword ptr [esp + 0x38], eax
1000aa8f  mov     eax, dword ptr [esp + 0x24]
1000aa93  mov     ecx, dword ptr [esp + 0x40]
1000aa97  sar     ebp, 0x10
1000aa9a  mov     word ptr [eax], bp
1000aa9d  add     eax, 2
1000aaa0  sar     ebx, 0x10
1000aaa3  and     ebx, ecx
1000aaa5  mov     ecx, dword ptr [esp + 0x44]
1000aaa9  mov     dword ptr [esp + 0x24], eax
1000aaad  mov     eax, edi
1000aaaf  shl     ebx, cl
1000aab1  mov     ecx, dword ptr [esp + 0x48]
1000aab5  xor     edx, edx
1000aab7  sar     eax, 0x10
1000aaba  and     eax, ecx
1000aabc  mov     ecx, dword ptr [esp + 0x4c]
1000aac0  add     ecx, ebx
1000aac2  xor     ebx, ebx
1000aac4  mov     dx, word ptr [esi]
1000aac7  mov     ebp, dword ptr [0x1019431c]
1000aacd  mov     bl, byte ptr [eax + ecx]
1000aad0  mov     eax, dword ptr [esp + 0x50]
1000aad4  xor     ecx, ecx
1000aad6  add     esi, 2
1000aad9  mov     eax, dword ptr [eax + ebx*4]
1000aadc  mov     ebx, edx
1000aade  mov     cl, ah
1000aae0  mov     dword ptr [esp + 0x34], eax
1000aae4  imul    ecx, dword ptr [0x1019430c]
1000aaeb  sar     ebx, 3
1000aaee  shr     ecx, 0x17
1000aaf1  imul    ecx, dword ptr [0x10194304]
1000aaf8  and     ebx, 0xfc
1000aafe  and     eax, 0xff
1000ab03  imul    eax, dword ptr [0x10194310]
1000ab0a  imul    ebx, ebp
1000ab0d  add     ecx, ebx
1000ab0f  mov     ebx, edx
1000ab11  sar     ebx, 8
1000ab14  shr     eax, 0x17
1000ab17  imul    eax, dword ptr [0x10194304]
1000ab1e  and     ebx, 0xf8
1000ab24  and     edx, 0x1f
1000ab27  imul    ebx, ebp
1000ab2a  add     eax, ebx
1000ab2c  mov     ebx, dword ptr [esp + 0x18]
1000ab30  shl     eax, 4
1000ab33  sar     ecx, 1
1000ab35  and     eax, 0xf81f
1000ab3a  or      ecx, eax
1000ab3c  xor     eax, eax
1000ab3e  mov     al, byte ptr [esp + 0x36]
1000ab42  and     ecx, 0xffe0
1000ab48  imul    eax, dword ptr [0x10194308]
1000ab4f  shr     eax, 0x17
1000ab52  imul    eax, dword ptr [0x10194304]
1000ab59  shl     edx, 3
1000ab5c  imul    edx, ebp
1000ab5f  add     eax, edx
1000ab61  mov     edx, dword ptr [esp + 0x28]
1000ab65  sar     eax, 7
1000ab68  or      ecx, eax
1000ab6a  add     edi, edx
1000ab6c  mov     edx, dword ptr [esp + 0x58]
1000ab70  mov     word ptr [esi - 2], cx
1000ab74  mov     ecx, dword ptr [esp + 0x2c]
1000ab78  mov     eax, dword ptr [0x10194310]
1000ab7d  mov     ebp, dword ptr [0x1019430c]
1000ab83  add     ebx, ecx
1000ab85  mov     ecx, dword ptr [esp + 0x54]
1000ab89  add     ebp, edx
1000ab8b  mov     edx, dword ptr [0x10194308]
1000ab91  add     eax, ecx
1000ab93  mov     ecx, dword ptr [esp + 0x30]
1000ab97  mov     dword ptr [0x10194310], eax
1000ab9c  mov     eax, dword ptr [esp + 0x5c]
1000aba0  mov     dword ptr [0x1019430c], ebp
1000aba6  mov     ebp, dword ptr [esp + 0x1c]
1000abaa  add     edx, eax
1000abac  mov     dword ptr [esp + 0x18], ebx
1000abb0  mov     dword ptr [0x10194308], edx
1000abb6  mov     eax, dword ptr [esp + 0x38]
1000abba  add     ebp, ecx
1000abbc  dec     eax
1000abbd  mov     dword ptr [esp + 0x1c], ebp
1000abc1  mov     dword ptr [esp + 0x38], eax
1000abc5  jne     0x1000aa8f
1000abcb  mov     eax, dword ptr [esp + 0x20]
1000abcf  cmp     dword ptr [esp + 0x10], eax
1000abd3  jg      0x1000a9eb
1000abd9  mov     ecx, dword ptr [0x10194708]
1000abdf  mov     edx, dword ptr [esp + 0x10]
1000abe3  test    edx, edx
1000abe5  jle     0x1000ade9
1000abeb  mov     eax, dword ptr [0x101943a4]
1000abf0  imul    eax, edx
1000abf3  add     ecx, eax
1000abf5  or      eax, 0xffffffff
1000abf8  mov     dword ptr [0x10194708], ecx
1000abfe  or      ch, 1
1000ac01  sar     ecx, 8
1000ac04  xor     edx, edx
1000ac06  div     ecx
1000ac08  mov     edx, dword ptr [0x101943a8]
1000ac0e  mov     ecx, dword ptr [0x10194710]
1000ac14  imul    edx, dword ptr [esp + 0x10]
1000ac19  add     ecx, edx
1000ac1b  mov     edx, dword ptr [esp + 0x10]
1000ac1f  mov     dword ptr [0x10194710], ecx
1000ac25  sar     ecx, 0x10
1000ac28  mov     edx, dword ptr [edx*4 + 0x101944f4]
1000ac2f  mov     dword ptr [esp + 0x68], edx
1000ac33  shr     eax, 2
1000ac36  imul    ecx, eax
1000ac39  mov     dword ptr [0x10194704], ecx
1000ac3f  sub     ecx, edi
1000ac41  sar     ecx, 0xc
1000ac44  imul    ecx, edx
1000ac47  mov     edx, dword ptr [0x101943ac]
1000ac4d  imul    edx, dword ptr [esp + 0x10]
1000ac52  sar     ecx, 4
1000ac55  mov     dword ptr [esp + 0x28], ecx
1000ac59  mov     ecx, dword ptr [0x10194714]
1000ac5f  add     ecx, edx
1000ac61  mov     edx, dword ptr [esp + 0x68]
1000ac65  mov     dword ptr [0x10194714], ecx
1000ac6b  sar     ecx, 0x10
1000ac6e  imul    ecx, eax
1000ac71  sar     eax, 4
1000ac74  imul    eax, dword ptr [esp + 0x3c]
1000ac79  mov     dword ptr [0x1019470c], ecx
1000ac7f  sub     ecx, ebx
1000ac81  sub     eax, ebp
1000ac83  sar     ecx, 0xc
1000ac86  sar     eax, 0xc
1000ac89  imul    ecx, edx
1000ac8c  imul    eax, edx
1000ac8f  sar     ecx, 4
1000ac92  sar     eax, 4
1000ac95  mov     dword ptr [esp + 0x30], eax
1000ac99  mov     eax, dword ptr [esp + 0x10]
1000ac9d  mov     dword ptr [esp + 0x2c], ecx
1000aca1  test    eax, eax
1000aca3  jle     0x1000ade9
1000aca9  mov     dword ptr [esp + 0x3c], eax
1000acad  mov     eax, dword ptr [esp + 0x24]
1000acb1  mov     ecx, dword ptr [esp + 0x40]
1000acb5  sar     ebp, 0x10
1000acb8  mov     word ptr [eax], bp
1000acbb  add     eax, 2
1000acbe  sar     ebx, 0x10
1000acc1  and     ebx, ecx
1000acc3  mov     ecx, dword ptr [esp + 0x44]
1000acc7  mov     dword ptr [esp + 0x24], eax
1000accb  mov     eax, edi
1000accd  shl     ebx, cl
1000accf  mov     ecx, dword ptr [esp + 0x48]
1000acd3  xor     edx, edx
1000acd5  sar     eax, 0x10
1000acd8  and     eax, ecx
1000acda  mov     ecx, dword ptr [esp + 0x4c]
1000acde  add     ecx, ebx
1000ace0  xor     ebx, ebx
1000ace2  mov     dx, word ptr [esi]
1000ace5  mov     ebp, dword ptr [0x1019431c]
1000aceb  mov     bl, byte ptr [eax + ecx]
1000acee  mov     eax, dword ptr [esp + 0x50]
1000acf2  xor     ecx, ecx
1000acf4  add     esi, 2
1000acf7  mov     eax, dword ptr [eax + ebx*4]
1000acfa  mov     ebx, edx
1000acfc  mov     cl, ah
1000acfe  mov     dword ptr [esp + 0x34], eax
1000ad02  imul    ecx, dword ptr [0x1019430c]
1000ad09  sar     ebx, 3
1000ad0c  shr     ecx, 0x17
1000ad0f  imul    ecx, dword ptr [0x10194304]
1000ad16  and     ebx, 0xfc
1000ad1c  and     eax, 0xff
1000ad21  imul    eax, dword ptr [0x10194310]
1000ad28  imul    ebx, ebp
1000ad2b  add     ecx, ebx
1000ad2d  mov     ebx, edx
1000ad2f  sar     ebx, 8
1000ad32  shr     eax, 0x17
1000ad35  imul    eax, dword ptr [0x10194304]
1000ad3c  and     ebx, 0xf8
1000ad42  and     edx, 0x1f
1000ad45  imul    ebx, ebp
1000ad48  add     eax, ebx
1000ad4a  mov     ebx, dword ptr [esp + 0x18]
1000ad4e  shl     eax, 4
1000ad51  sar     ecx, 1
1000ad53  and     eax, 0xf81f
1000ad58  or      ecx, eax
1000ad5a  xor     eax, eax
1000ad5c  mov     al, byte ptr [esp + 0x36]
1000ad60  and     ecx, 0xffe0
1000ad66  imul    eax, dword ptr [0x10194308]
1000ad6d  shr     eax, 0x17
1000ad70  imul    eax, dword ptr [0x10194304]
1000ad77  shl     edx, 3
1000ad7a  imul    edx, ebp
1000ad7d  add     eax, edx
1000ad7f  mov     edx, dword ptr [esp + 0x28]
1000ad83  sar     eax, 7
1000ad86  or      ecx, eax
1000ad88  add     edi, edx
1000ad8a  mov     edx, dword ptr [esp + 0x58]
1000ad8e  mov     word ptr [esi - 2], cx
1000ad92  mov     ecx, dword ptr [esp + 0x2c]
1000ad96  mov     eax, dword ptr [0x10194310]
1000ad9b  mov     ebp, dword ptr [0x1019430c]
1000ada1  add     ebx, ecx
1000ada3  mov     ecx, dword ptr [esp + 0x54]
1000ada7  add     ebp, edx
1000ada9  mov     edx, dword ptr [0x10194308]
1000adaf  add     eax, ecx
1000adb1  mov     ecx, dword ptr [esp + 0x30]
1000adb5  mov     dword ptr [0x10194310], eax
1000adba  mov     eax, dword ptr [esp + 0x5c]
1000adbe  mov     dword ptr [0x1019430c], ebp
1000adc4  mov     ebp, dword ptr [esp + 0x1c]
1000adc8  add     edx, eax
1000adca  mov     dword ptr [esp + 0x18], ebx
1000adce  mov     dword ptr [0x10194308], edx
1000add4  mov     eax, dword ptr [esp + 0x3c]
1000add8  add     ebp, ecx
1000adda  dec     eax
1000addb  mov     dword ptr [esp + 0x1c], ebp
1000addf  mov     dword ptr [esp + 0x3c], eax
1000ade3  jne     0x1000acad
1000ade9  pop     edi
1000adea  pop     esi
1000adeb  pop     ebp
1000adec  pop     ebx
1000aded  add     esp, 0x5c
1000adf0  ret     

; ---- Rop17_555  0x1000ae00, 1428 bytes
1000ae00  sub     esp, 0x60
1000ae03  mov     ecx, dword ptr [0x10194384]
1000ae09  mov     edx, dword ptr [0x101944b4]
1000ae0f  mov     dword ptr [esp + 8], ecx
1000ae13  mov     ecx, dword ptr [0x101944b8]
1000ae19  mov     eax, dword ptr [0x10194380]
1000ae1e  mov     dword ptr [esp + 0x34], ecx
1000ae22  mov     ecx, dword ptr [0x101944a4]
1000ae28  mov     dword ptr [esp + 0x3c], edx
1000ae2c  mov     edx, dword ptr [0x101944a0]
1000ae32  mov     dword ptr [esp + 0x44], ecx
1000ae36  mov     ecx, dword ptr [0x101943c0]
1000ae3c  mov     dword ptr [esp + 0x40], edx
1000ae40  mov     edx, dword ptr [0x101944ac]
1000ae46  mov     dword ptr [esp + 0x20], ecx
1000ae4a  mov     ecx, dword ptr [0x101943b4]
1000ae50  mov     dword ptr [esp + 0x38], edx
1000ae54  mov     edx, dword ptr [0x101943b0]
1000ae5a  mov     dword ptr [esp + 0x4c], ecx
1000ae5e  mov     ecx, dword ptr [0x10194388]
1000ae64  push    ebx
1000ae65  mov     dword ptr [esp + 0x14], eax
1000ae69  mov     eax, dword ptr [0x101944b0]
1000ae6e  mov     dword ptr [esp + 0x4c], edx
1000ae72  mov     edx, dword ptr [0x101943b8]
1000ae78  push    ebp
1000ae79  mov     ebp, dword ptr [0x101944e4]
1000ae7f  push    esi
1000ae80  mov     esi, dword ptr [0x1019449c]
1000ae86  test    ecx, ecx
1000ae88  push    edi
1000ae89  mov     dword ptr [esp + 0x10], eax
1000ae8d  mov     dword ptr [esp + 0x60], edx
1000ae91  je      0x1000aed0
1000ae93  mov     ecx, dword ptr [0x101943a8]
1000ae99  mov     edx, dword ptr [0x101943ac]
1000ae9f  mov     ebx, dword ptr [0x10194714]
1000aea5  mov     edi, dword ptr [0x10194710]
1000aeab  mov     dword ptr [esp + 0x24], ecx
1000aeaf  mov     ecx, dword ptr [0x10194708]
1000aeb5  mov     dword ptr [esp + 0x28], edx
1000aeb9  mov     edx, dword ptr [0x101943a4]
1000aebf  mov     dword ptr [esp + 0x1c], ebx
1000aec3  mov     dword ptr [esp + 0x14], ecx
1000aec7  mov     dword ptr [esp + 0x2c], edx
1000aecb  jmp     0x1000b22d
1000aed0  mov     ecx, dword ptr [0x10194708]
1000aed6  or      eax, 0xffffffff
1000aed9  mov     edi, ecx
1000aedb  xor     edx, edx
1000aedd  or      edi, 0x100
1000aee3  mov     ebx, dword ptr [0x10194714]
1000aee9  sar     edi, 8
1000aeec  div     edi
1000aeee  mov     edi, dword ptr [0x10194710]
1000aef4  mov     edx, dword ptr [esp + 0x10]
1000aef8  sar     edi, 0x10
1000aefb  sar     ebx, 0x10
1000aefe  shr     eax, 2
1000af01  imul    edi, eax
1000af04  imul    ebx, eax
1000af07  sar     eax, 4
1000af0a  imul    eax, dword ptr [esp + 0x30]
1000af0f  mov     dword ptr [esp + 0x14], eax
1000af13  mov     eax, dword ptr [esp + 0x20]
1000af17  cmp     edx, eax
1000af19  mov     dword ptr [0x10194704], edi
1000af1f  mov     dword ptr [0x1019470c], ebx
1000af25  mov     dword ptr [esp + 0x3c], edi
1000af29  mov     dword ptr [esp + 0x1c], ebx
1000af2d  jle     0x1000b16a
1000af33  mov     ecx, dword ptr [esp + 0x18]
1000af37  mov     eax, dword ptr [0x101943a8]
1000af3c  mov     edx, dword ptr [0x101943a4]
1000af42  shl     eax, cl
1000af44  shl     edx, cl
1000af46  mov     dword ptr [esp + 0x68], eax
1000af4a  mov     eax, dword ptr [0x101943ac]
1000af4f  shl     eax, cl
1000af51  mov     dword ptr [esp + 0x64], edx
1000af55  mov     dword ptr [esp + 0x6c], eax
1000af59  jmp     0x1000af5f
1000af5b  mov     edx, dword ptr [esp + 0x64]
1000af5f  mov     eax, dword ptr [0x10194708]
1000af64  add     eax, edx
1000af66  xor     edx, edx
1000af68  mov     ecx, eax
1000af6a  mov     dword ptr [0x10194708], eax
1000af6f  or      ch, 1
1000af72  or      eax, 0xffffffff
1000af75  sar     ecx, 8
1000af78  div     ecx
1000af7a  mov     edx, dword ptr [esp + 0x20]
1000af7e  mov     ecx, dword ptr [esp + 0x10]
1000af82  sub     ecx, edx
1000af84  mov     edx, dword ptr [0x10194710]
1000af8a  mov     dword ptr [esp + 0x10], ecx
1000af8e  mov     ecx, dword ptr [esp + 0x68]
1000af92  add     edx, ecx
1000af94  mov     ecx, dword ptr [esp + 0x18]
1000af98  mov     dword ptr [0x10194710], edx
1000af9e  sar     edx, 0x10
1000afa1  shr     eax, 2
1000afa4  imul    edx, eax
1000afa7  mov     dword ptr [0x10194704], edx
1000afad  sub     edx, edi
1000afaf  sar     edx, cl
1000afb1  mov     ecx, dword ptr [esp + 0x6c]
1000afb5  mov     dword ptr [esp + 0x24], edx
1000afb9  mov     edx, dword ptr [0x10194714]
1000afbf  add     edx, ecx
1000afc1  mov     ecx, dword ptr [esp + 0x18]
1000afc5  mov     dword ptr [0x10194714], edx
1000afcb  sar     edx, 0x10
1000afce  imul    edx, eax
1000afd1  sar     eax, 4
1000afd4  imul    eax, dword ptr [esp + 0x30]
1000afd9  mov     dword ptr [0x1019470c], edx
1000afdf  sub     edx, ebx
1000afe1  sar     edx, cl
1000afe3  mov     dword ptr [esp + 0x28], edx
1000afe7  mov     edx, dword ptr [esp + 0x14]
1000afeb  sub     eax, edx
1000afed  sar     eax, cl
1000afef  mov     dword ptr [esp + 0x2c], eax
1000aff3  mov     eax, dword ptr [esp + 0x20]
1000aff7  test    eax, eax
1000aff9  jle     0x1000b156
1000afff  mov     dword ptr [esp + 0x40], eax
1000b003  xor     eax, eax
1000b005  mov     ax, word ptr [ebp]
1000b009  sar     edx, 0x10
1000b00c  cmp     eax, edx
1000b00e  jle     0x1000b0e7
1000b014  mov     eax, dword ptr [esp + 0x44]
1000b018  mov     ecx, dword ptr [esp + 0x48]
1000b01c  sar     ebx, 0x10
1000b01f  and     ebx, eax
1000b021  mov     eax, dword ptr [esp + 0x4c]
1000b025  shl     ebx, cl
1000b027  mov     ecx, dword ptr [esp + 0x50]
1000b02b  xor     edx, edx
1000b02d  sar     edi, 0x10
1000b030  and     edi, eax
1000b032  xor     eax, eax
1000b034  add     ecx, ebx
1000b036  mov     dx, word ptr [esi]
1000b039  mov     ebx, edx
1000b03b  add     ebp, 2
1000b03e  mov     al, byte ptr [edi + ecx]
1000b041  mov     ecx, dword ptr [esp + 0x54]
1000b045  mov     edi, dword ptr [0x10194304]
1000b04b  mov     dword ptr [esp + 0x38], ebp
1000b04f  mov     eax, dword ptr [ecx + eax*4]
1000b052  xor     ecx, ecx
1000b054  mov     cl, ah
1000b056  mov     ebp, dword ptr [0x1019431c]
1000b05c  imul    ecx, dword ptr [0x1019430c]
1000b063  sar     ebx, 2
1000b066  shr     ecx, 0x17
1000b069  and     ebx, 0xf8
1000b06f  imul    ecx, edi
1000b072  imul    ebx, ebp
1000b075  mov     dword ptr [esp + 0x34], eax
1000b079  and     eax, 0xff
1000b07e  imul    eax, dword ptr [0x10194310]
1000b085  add     ecx, ebx
1000b087  mov     ebx, edx
1000b089  sar     ebx, 7
1000b08c  shr     eax, 0x17
1000b08f  and     ebx, 0xf8
1000b095  imul    eax, edi
1000b098  imul    ebx, ebp
1000b09b  add     eax, ebx
1000b09d  and     edx, 0x1f
1000b0a0  shl     eax, 3
1000b0a3  sar     ecx, 2
1000b0a6  and     eax, 0xfc1f
1000b0ab  mov     ebx, dword ptr [esp + 0x1c]
1000b0af  or      ecx, eax
1000b0b1  xor     eax, eax
1000b0b3  mov     al, byte ptr [esp + 0x36]
1000b0b7  and     ecx, 0xffe0
1000b0bd  imul    eax, dword ptr [0x10194308]
1000b0c4  shr     eax, 0x17
1000b0c7  shl     edx, 3
1000b0ca  imul    eax, edi
1000b0cd  imul    edx, ebp
1000b0d0  mov     ebp, dword ptr [esp + 0x38]
1000b0d4  mov     edi, dword ptr [esp + 0x3c]
1000b0d8  add     eax, edx
1000b0da  sar     eax, 7
1000b0dd  or      ecx, eax
1000b0df  mov     word ptr [esi], cx
1000b0e2  add     esi, 2
1000b0e5  jmp     0x1000b0ed
1000b0e7  add     ebp, 2
1000b0ea  add     esi, 2
1000b0ed  mov     ecx, dword ptr [esp + 0x24]
1000b0f1  mov     edx, dword ptr [0x10194310]
1000b0f7  mov     eax, dword ptr [esp + 0x28]
1000b0fb  add     edi, ecx
1000b0fd  mov     ecx, dword ptr [esp + 0x58]
1000b101  add     ebx, eax
1000b103  mov     eax, dword ptr [0x1019430c]
1000b108  add     edx, ecx
1000b10a  mov     dword ptr [0x10194310], edx
1000b110  mov     edx, dword ptr [esp + 0x5c]
1000b114  add     eax, edx
1000b116  mov     edx, dword ptr [0x10194308]
1000b11c  mov     ecx, dword ptr [esp + 0x2c]
1000b120  mov     dword ptr [0x1019430c], eax
1000b125  mov     eax, dword ptr [esp + 0x60]
1000b129  mov     dword ptr [esp + 0x3c], edi
1000b12d  add     edx, eax
1000b12f  mov     eax, dword ptr [esp + 0x40]
1000b133  mov     dword ptr [0x10194308], edx
1000b139  mov     edx, dword ptr [esp + 0x14]
1000b13d  add     edx, ecx
1000b13f  dec     eax
1000b140  mov     dword ptr [esp + 0x1c], ebx
1000b144  mov     dword ptr [esp + 0x14], edx
1000b148  mov     dword ptr [esp + 0x40], eax
1000b14c  jne     0x1000b003
1000b152  mov     eax, dword ptr [esp + 0x20]
1000b156  cmp     dword ptr [esp + 0x10], eax
1000b15a  jg      0x1000af5b
1000b160  mov     ecx, dword ptr [0x10194708]
1000b166  mov     edx, dword ptr [esp + 0x10]
1000b16a  test    edx, edx
1000b16c  jle     0x1000b38c
1000b172  mov     eax, dword ptr [0x101943a4]
1000b177  imul    eax, edx
1000b17a  add     ecx, eax
1000b17c  or      eax, 0xffffffff
1000b17f  mov     dword ptr [0x10194708], ecx
1000b185  or      ch, 1
1000b188  sar     ecx, 8
1000b18b  xor     edx, edx
1000b18d  div     ecx
1000b18f  mov     edx, dword ptr [0x101943a8]
1000b195  mov     ecx, dword ptr [0x10194710]
1000b19b  imul    edx, dword ptr [esp + 0x10]
1000b1a0  add     ecx, edx
1000b1a2  mov     edx, dword ptr [esp + 0x10]
1000b1a6  mov     dword ptr [0x10194710], ecx
1000b1ac  sar     ecx, 0x10
1000b1af  shr     eax, 2
1000b1b2  imul    ecx, eax
1000b1b5  mov     dword ptr [0x10194704], ecx
1000b1bb  sub     ecx, edi
1000b1bd  sar     ecx, 0xc
1000b1c0  imul    ecx, dword ptr [edx*4 + 0x101944f4]
1000b1c8  mov     edx, dword ptr [0x101943ac]
1000b1ce  imul    edx, dword ptr [esp + 0x10]
1000b1d3  sar     ecx, 4
1000b1d6  mov     dword ptr [esp + 0x24], ecx
1000b1da  mov     ecx, dword ptr [0x10194714]
1000b1e0  add     ecx, edx
1000b1e2  mov     edx, dword ptr [esp + 0x10]
1000b1e6  mov     dword ptr [0x10194714], ecx
1000b1ec  sar     ecx, 0x10
1000b1ef  imul    ecx, eax
1000b1f2  mov     edx, dword ptr [edx*4 + 0x101944f4]
1000b1f9  mov     dword ptr [0x1019470c], ecx
1000b1ff  sub     ecx, ebx
1000b201  sar     ecx, 0xc
1000b204  imul    ecx, edx
1000b207  sar     eax, 4
1000b20a  imul    eax, dword ptr [esp + 0x30]
1000b20f  sar     ecx, 4
1000b212  mov     dword ptr [esp + 0x28], ecx
1000b216  mov     ecx, dword ptr [esp + 0x14]
1000b21a  sub     eax, ecx
1000b21c  sar     eax, 0xc
1000b21f  imul    eax, edx
1000b222  sar     eax, 4
1000b225  mov     dword ptr [esp + 0x2c], eax
1000b229  mov     eax, dword ptr [esp + 0x10]
1000b22d  test    eax, eax
1000b22f  jle     0x1000b38c
1000b235  mov     dword ptr [esp + 0x40], eax
1000b239  mov     eax, dword ptr [esp + 0x14]
1000b23d  xor     ecx, ecx
1000b23f  mov     cx, word ptr [ebp]
1000b243  sar     eax, 0x10
1000b246  cmp     ecx, eax
1000b248  jle     0x1000b325
1000b24e  mov     ecx, dword ptr [esp + 0x44]
1000b252  mov     eax, edi
1000b254  sar     ebx, 0x10
1000b257  and     ebx, ecx
1000b259  mov     ecx, dword ptr [esp + 0x48]
1000b25d  shl     ebx, cl
1000b25f  mov     ecx, dword ptr [esp + 0x4c]
1000b263  xor     edx, edx
1000b265  sar     eax, 0x10
1000b268  and     eax, ecx
1000b26a  mov     ecx, dword ptr [esp + 0x50]
1000b26e  add     ecx, ebx
1000b270  xor     ebx, ebx
1000b272  mov     dx, word ptr [esi]
1000b275  add     ebp, 2
1000b278  mov     bl, byte ptr [eax + ecx]
1000b27b  mov     eax, dword ptr [esp + 0x54]
1000b27f  xor     ecx, ecx
1000b281  mov     dword ptr [esp + 0x38], ebp
1000b285  mov     eax, dword ptr [eax + ebx*4]
1000b288  mov     ebp, dword ptr [0x1019431c]
1000b28e  mov     cl, ah
1000b290  mov     ebx, edx
1000b292  imul    ecx, dword ptr [0x1019430c]
1000b299  sar     ebx, 2
1000b29c  shr     ecx, 0x17
1000b29f  imul    ecx, dword ptr [0x10194304]
1000b2a6  and     ebx, 0xf8
1000b2ac  mov     dword ptr [esp + 0x34], eax
1000b2b0  imul    ebx, ebp
1000b2b3  and     eax, 0xff
1000b2b8  add     ecx, ebx
1000b2ba  imul    eax, dword ptr [0x10194310]
1000b2c1  mov     ebx, edx
1000b2c3  and     edx, 0x1f
1000b2c6  sar     ebx, 7
1000b2c9  shr     eax, 0x17
1000b2cc  imul    eax, dword ptr [0x10194304]
1000b2d3  and     ebx, 0xf8
1000b2d9  imul    ebx, ebp
1000b2dc  add     eax, ebx
1000b2de  mov     ebx, dword ptr [esp + 0x1c]
1000b2e2  shl     eax, 3
1000b2e5  sar     ecx, 2
1000b2e8  and     eax, 0xfc1f
1000b2ed  or      ecx, eax
1000b2ef  xor     eax, eax
1000b2f1  mov     al, byte ptr [esp + 0x36]
1000b2f5  and     ecx, 0xffe0
1000b2fb  imul    eax, dword ptr [0x10194308]
1000b302  shr     eax, 0x17
1000b305  imul    eax, dword ptr [0x10194304]
1000b30c  shl     edx, 3
1000b30f  imul    edx, ebp
1000b312  mov     ebp, dword ptr [esp + 0x38]
1000b316  add     eax, edx
1000b318  sar     eax, 7
1000b31b  or      ecx, eax
1000b31d  mov     word ptr [esi], cx
1000b320  add     esi, 2
1000b323  jmp     0x1000b32b
1000b325  add     ebp, 2
1000b328  add     esi, 2
1000b32b  mov     ecx, dword ptr [esp + 0x24]
1000b32f  mov     edx, dword ptr [0x10194310]
1000b335  mov     eax, dword ptr [esp + 0x28]
1000b339  add     edi, ecx
1000b33b  mov     ecx, dword ptr [esp + 0x58]
1000b33f  add     ebx, eax
1000b341  mov     eax, dword ptr [0x1019430c]
1000b346  add     edx, ecx
1000b348  mov     ecx, dword ptr [0x10194308]
1000b34e  mov     dword ptr [0x10194310], edx
1000b354  mov     edx, dword ptr [esp + 0x5c]
1000b358  mov     dword ptr [esp + 0x1c], ebx
1000b35c  add     eax, edx
1000b35e  mov     edx, dword ptr [esp + 0x2c]
1000b362  mov     dword ptr [0x1019430c], eax
1000b367  mov     eax, dword ptr [esp + 0x60]
1000b36b  add     ecx, eax
1000b36d  mov     eax, dword ptr [esp + 0x14]
1000b371  mov     dword ptr [0x10194308], ecx
1000b377  mov     ecx, dword ptr [esp + 0x40]
1000b37b  add     eax, edx
1000b37d  dec     ecx
1000b37e  mov     dword ptr [esp + 0x14], eax
1000b382  mov     dword ptr [esp + 0x40], ecx
1000b386  jne     0x1000b23d
1000b38c  pop     edi
1000b38d  pop     esi
1000b38e  pop     ebp
1000b38f  pop     ebx
1000b390  add     esp, 0x60
1000b393  ret     

; ---- Rop17_565  0x1000b3a0, 1426 bytes
1000b3a0  sub     esp, 0x60
1000b3a3  mov     ecx, dword ptr [0x10194384]
1000b3a9  mov     edx, dword ptr [0x101944b4]
1000b3af  mov     dword ptr [esp + 8], ecx
1000b3b3  mov     ecx, dword ptr [0x101944b8]
1000b3b9  mov     eax, dword ptr [0x10194380]
1000b3be  mov     dword ptr [esp + 0x34], ecx
1000b3c2  mov     ecx, dword ptr [0x101944a4]
1000b3c8  mov     dword ptr [esp + 0x3c], edx
1000b3cc  mov     edx, dword ptr [0x101944a0]
1000b3d2  mov     dword ptr [esp + 0x44], ecx
1000b3d6  mov     ecx, dword ptr [0x101943c0]
1000b3dc  mov     dword ptr [esp + 0x40], edx
1000b3e0  mov     edx, dword ptr [0x101944ac]
1000b3e6  mov     dword ptr [esp + 0x20], ecx
1000b3ea  mov     ecx, dword ptr [0x101943b4]
1000b3f0  mov     dword ptr [esp + 0x38], edx
1000b3f4  mov     edx, dword ptr [0x101943b0]
1000b3fa  mov     dword ptr [esp + 0x4c], ecx
1000b3fe  mov     ecx, dword ptr [0x10194388]
1000b404  push    ebx
1000b405  mov     dword ptr [esp + 0x14], eax
1000b409  mov     eax, dword ptr [0x101944b0]
1000b40e  mov     dword ptr [esp + 0x4c], edx
1000b412  mov     edx, dword ptr [0x101943b8]
1000b418  push    ebp
1000b419  mov     ebp, dword ptr [0x101944e4]
1000b41f  push    esi
1000b420  mov     esi, dword ptr [0x1019449c]
1000b426  test    ecx, ecx
1000b428  push    edi
1000b429  mov     dword ptr [esp + 0x10], eax
1000b42d  mov     dword ptr [esp + 0x60], edx
1000b431  je      0x1000b470
1000b433  mov     ecx, dword ptr [0x101943a8]
1000b439  mov     edx, dword ptr [0x101943ac]
1000b43f  mov     ebx, dword ptr [0x10194714]
1000b445  mov     edi, dword ptr [0x10194710]
1000b44b  mov     dword ptr [esp + 0x24], ecx
1000b44f  mov     ecx, dword ptr [0x10194708]
1000b455  mov     dword ptr [esp + 0x28], edx
1000b459  mov     edx, dword ptr [0x101943a4]
1000b45f  mov     dword ptr [esp + 0x1c], ebx
1000b463  mov     dword ptr [esp + 0x14], ecx
1000b467  mov     dword ptr [esp + 0x2c], edx
1000b46b  jmp     0x1000b7cc
1000b470  mov     ecx, dword ptr [0x10194708]
1000b476  or      eax, 0xffffffff
1000b479  mov     edi, ecx
1000b47b  xor     edx, edx
1000b47d  or      edi, 0x100
1000b483  mov     ebx, dword ptr [0x10194714]
1000b489  sar     edi, 8
1000b48c  div     edi
1000b48e  mov     edi, dword ptr [0x10194710]
1000b494  mov     edx, dword ptr [esp + 0x10]
1000b498  sar     edi, 0x10
1000b49b  sar     ebx, 0x10
1000b49e  shr     eax, 2
1000b4a1  imul    edi, eax
1000b4a4  imul    ebx, eax
1000b4a7  sar     eax, 4
1000b4aa  imul    eax, dword ptr [esp + 0x30]
1000b4af  mov     dword ptr [esp + 0x14], eax
1000b4b3  mov     eax, dword ptr [esp + 0x20]
1000b4b7  cmp     edx, eax
1000b4b9  mov     dword ptr [0x10194704], edi
1000b4bf  mov     dword ptr [0x1019470c], ebx
1000b4c5  mov     dword ptr [esp + 0x3c], edi
1000b4c9  mov     dword ptr [esp + 0x1c], ebx
1000b4cd  jle     0x1000b709
1000b4d3  mov     ecx, dword ptr [esp + 0x18]
1000b4d7  mov     eax, dword ptr [0x101943a8]
1000b4dc  mov     edx, dword ptr [0x101943a4]
1000b4e2  shl     eax, cl
1000b4e4  shl     edx, cl
1000b4e6  mov     dword ptr [esp + 0x68], eax
1000b4ea  mov     eax, dword ptr [0x101943ac]
1000b4ef  shl     eax, cl
1000b4f1  mov     dword ptr [esp + 0x64], edx
1000b4f5  mov     dword ptr [esp + 0x6c], eax
1000b4f9  jmp     0x1000b4ff
1000b4fb  mov     edx, dword ptr [esp + 0x64]
1000b4ff  mov     eax, dword ptr [0x10194708]
1000b504  add     eax, edx
1000b506  xor     edx, edx
1000b508  mov     ecx, eax
1000b50a  mov     dword ptr [0x10194708], eax
1000b50f  or      ch, 1
1000b512  or      eax, 0xffffffff
1000b515  sar     ecx, 8
1000b518  div     ecx
1000b51a  mov     edx, dword ptr [esp + 0x20]
1000b51e  mov     ecx, dword ptr [esp + 0x10]
1000b522  sub     ecx, edx
1000b524  mov     edx, dword ptr [0x10194710]
1000b52a  mov     dword ptr [esp + 0x10], ecx
1000b52e  mov     ecx, dword ptr [esp + 0x68]
1000b532  add     edx, ecx
1000b534  mov     ecx, dword ptr [esp + 0x18]
1000b538  mov     dword ptr [0x10194710], edx
1000b53e  sar     edx, 0x10
1000b541  shr     eax, 2
1000b544  imul    edx, eax
1000b547  mov     dword ptr [0x10194704], edx
1000b54d  sub     edx, edi
1000b54f  sar     edx, cl
1000b551  mov     ecx, dword ptr [esp + 0x6c]
1000b555  mov     dword ptr [esp + 0x24], edx
1000b559  mov     edx, dword ptr [0x10194714]
1000b55f  add     edx, ecx
1000b561  mov     ecx, dword ptr [esp + 0x18]
1000b565  mov     dword ptr [0x10194714], edx
1000b56b  sar     edx, 0x10
1000b56e  imul    edx, eax
1000b571  sar     eax, 4
1000b574  imul    eax, dword ptr [esp + 0x30]
1000b579  mov     dword ptr [0x1019470c], edx
1000b57f  sub     edx, ebx
1000b581  sar     edx, cl
1000b583  mov     dword ptr [esp + 0x28], edx
1000b587  mov     edx, dword ptr [esp + 0x14]
1000b58b  sub     eax, edx
1000b58d  sar     eax, cl
1000b58f  mov     dword ptr [esp + 0x2c], eax
1000b593  mov     eax, dword ptr [esp + 0x20]
1000b597  test    eax, eax
1000b599  jle     0x1000b6f5
1000b59f  mov     dword ptr [esp + 0x40], eax
1000b5a3  xor     eax, eax
1000b5a5  mov     ax, word ptr [ebp]
1000b5a9  sar     edx, 0x10
1000b5ac  cmp     eax, edx
1000b5ae  jle     0x1000b686
1000b5b4  mov     eax, dword ptr [esp + 0x44]
1000b5b8  mov     ecx, dword ptr [esp + 0x48]
1000b5bc  sar     ebx, 0x10
1000b5bf  and     ebx, eax
1000b5c1  mov     eax, dword ptr [esp + 0x4c]
1000b5c5  shl     ebx, cl
1000b5c7  mov     ecx, dword ptr [esp + 0x50]
1000b5cb  xor     edx, edx
1000b5cd  sar     edi, 0x10
1000b5d0  and     edi, eax
1000b5d2  xor     eax, eax
1000b5d4  add     ecx, ebx
1000b5d6  mov     dx, word ptr [esi]
1000b5d9  mov     ebx, edx
1000b5db  add     ebp, 2
1000b5de  mov     al, byte ptr [edi + ecx]
1000b5e1  mov     ecx, dword ptr [esp + 0x54]
1000b5e5  mov     edi, dword ptr [0x10194304]
1000b5eb  mov     dword ptr [esp + 0x38], ebp
1000b5ef  mov     eax, dword ptr [ecx + eax*4]
1000b5f2  xor     ecx, ecx
1000b5f4  mov     cl, ah
1000b5f6  mov     ebp, dword ptr [0x1019431c]
1000b5fc  imul    ecx, dword ptr [0x1019430c]
1000b603  sar     ebx, 3
1000b606  shr     ecx, 0x17
1000b609  and     ebx, 0xfc
1000b60f  imul    ecx, edi
1000b612  imul    ebx, ebp
1000b615  mov     dword ptr [esp + 0x34], eax
1000b619  and     eax, 0xff
1000b61e  imul    eax, dword ptr [0x10194310]
1000b625  add     ecx, ebx
1000b627  mov     ebx, edx
1000b629  sar     ebx, 8
1000b62c  shr     eax, 0x17
1000b62f  and     ebx, 0xf8
1000b635  imul    eax, edi
1000b638  imul    ebx, ebp
1000b63b  add     eax, ebx
1000b63d  and     edx, 0x1f
1000b640  shl     eax, 4
1000b643  sar     ecx, 1
1000b645  and     eax, 0xf81f
1000b64a  mov     ebx, dword ptr [esp + 0x1c]
1000b64e  or      ecx, eax
1000b650  xor     eax, eax
1000b652  mov     al, byte ptr [esp + 0x36]
1000b656  and     ecx, 0xffe0
1000b65c  imul    eax, dword ptr [0x10194308]
1000b663  shr     eax, 0x17
1000b666  shl     edx, 3
1000b669  imul    eax, edi
1000b66c  imul    edx, ebp
1000b66f  mov     ebp, dword ptr [esp + 0x38]
1000b673  mov     edi, dword ptr [esp + 0x3c]
1000b677  add     eax, edx
1000b679  sar     eax, 7
1000b67c  or      ecx, eax
1000b67e  mov     word ptr [esi], cx
1000b681  add     esi, 2
1000b684  jmp     0x1000b68c
1000b686  add     ebp, 2
1000b689  add     esi, 2
1000b68c  mov     ecx, dword ptr [esp + 0x24]
1000b690  mov     edx, dword ptr [0x10194310]
1000b696  mov     eax, dword ptr [esp + 0x28]
1000b69a  add     edi, ecx
1000b69c  mov     ecx, dword ptr [esp + 0x58]
1000b6a0  add     ebx, eax
1000b6a2  mov     eax, dword ptr [0x1019430c]
1000b6a7  add     edx, ecx
1000b6a9  mov     dword ptr [0x10194310], edx
1000b6af  mov     edx, dword ptr [esp + 0x5c]
1000b6b3  add     eax, edx
1000b6b5  mov     edx, dword ptr [0x10194308]
1000b6bb  mov     ecx, dword ptr [esp + 0x2c]
1000b6bf  mov     dword ptr [0x1019430c], eax
1000b6c4  mov     eax, dword ptr [esp + 0x60]
1000b6c8  mov     dword ptr [esp + 0x3c], edi
1000b6cc  add     edx, eax
1000b6ce  mov     eax, dword ptr [esp + 0x40]
1000b6d2  mov     dword ptr [0x10194308], edx
1000b6d8  mov     edx, dword ptr [esp + 0x14]
1000b6dc  add     edx, ecx
1000b6de  dec     eax
1000b6df  mov     dword ptr [esp + 0x1c], ebx
1000b6e3  mov     dword ptr [esp + 0x14], edx
1000b6e7  mov     dword ptr [esp + 0x40], eax
1000b6eb  jne     0x1000b5a3
1000b6f1  mov     eax, dword ptr [esp + 0x20]
1000b6f5  cmp     dword ptr [esp + 0x10], eax
1000b6f9  jg      0x1000b4fb
1000b6ff  mov     ecx, dword ptr [0x10194708]
1000b705  mov     edx, dword ptr [esp + 0x10]
1000b709  test    edx, edx
1000b70b  jle     0x1000b92a
1000b711  mov     eax, dword ptr [0x101943a4]
1000b716  imul    eax, edx
1000b719  add     ecx, eax
1000b71b  or      eax, 0xffffffff
1000b71e  mov     dword ptr [0x10194708], ecx
1000b724  or      ch, 1
1000b727  sar     ecx, 8
1000b72a  xor     edx, edx
1000b72c  div     ecx
1000b72e  mov     edx, dword ptr [0x101943a8]
1000b734  mov     ecx, dword ptr [0x10194710]
1000b73a  imul    edx, dword ptr [esp + 0x10]
1000b73f  add     ecx, edx
1000b741  mov     edx, dword ptr [esp + 0x10]
1000b745  mov     dword ptr [0x10194710], ecx
1000b74b  sar     ecx, 0x10
1000b74e  shr     eax, 2
1000b751  imul    ecx, eax
1000b754  mov     dword ptr [0x10194704], ecx
1000b75a  sub     ecx, edi
1000b75c  sar     ecx, 0xc
1000b75f  imul    ecx, dword ptr [edx*4 + 0x101944f4]
1000b767  mov     edx, dword ptr [0x101943ac]
1000b76d  imul    edx, dword ptr [esp + 0x10]
1000b772  sar     ecx, 4
1000b775  mov     dword ptr [esp + 0x24], ecx
1000b779  mov     ecx, dword ptr [0x10194714]
1000b77f  add     ecx, edx
1000b781  mov     edx, dword ptr [esp + 0x10]
1000b785  mov     dword ptr [0x10194714], ecx
1000b78b  sar     ecx, 0x10
1000b78e  imul    ecx, eax
1000b791  mov     edx, dword ptr [edx*4 + 0x101944f4]
1000b798  mov     dword ptr [0x1019470c], ecx
1000b79e  sub     ecx, ebx
1000b7a0  sar     ecx, 0xc
1000b7a3  imul    ecx, edx
1000b7a6  sar     eax, 4
1000b7a9  imul    eax, dword ptr [esp + 0x30]
1000b7ae  sar     ecx, 4
1000b7b1  mov     dword ptr [esp + 0x28], ecx
1000b7b5  mov     ecx, dword ptr [esp + 0x14]
1000b7b9  sub     eax, ecx
1000b7bb  sar     eax, 0xc
1000b7be  imul    eax, edx
1000b7c1  sar     eax, 4
1000b7c4  mov     dword ptr [esp + 0x2c], eax
1000b7c8  mov     eax, dword ptr [esp + 0x10]
1000b7cc  test    eax, eax
1000b7ce  jle     0x1000b92a
1000b7d4  mov     dword ptr [esp + 0x40], eax
1000b7d8  mov     eax, dword ptr [esp + 0x14]
1000b7dc  xor     ecx, ecx
1000b7de  mov     cx, word ptr [ebp]
1000b7e2  sar     eax, 0x10
1000b7e5  cmp     ecx, eax
1000b7e7  jle     0x1000b8c3
1000b7ed  mov     ecx, dword ptr [esp + 0x44]
1000b7f1  mov     eax, edi
1000b7f3  sar     ebx, 0x10
1000b7f6  and     ebx, ecx
1000b7f8  mov     ecx, dword ptr [esp + 0x48]
1000b7fc  shl     ebx, cl
1000b7fe  mov     ecx, dword ptr [esp + 0x4c]
1000b802  xor     edx, edx
1000b804  sar     eax, 0x10
1000b807  and     eax, ecx
1000b809  mov     ecx, dword ptr [esp + 0x50]
1000b80d  add     ecx, ebx
1000b80f  xor     ebx, ebx
1000b811  mov     dx, word ptr [esi]
1000b814  add     ebp, 2
1000b817  mov     bl, byte ptr [eax + ecx]
1000b81a  mov     eax, dword ptr [esp + 0x54]
1000b81e  xor     ecx, ecx
1000b820  mov     dword ptr [esp + 0x38], ebp
1000b824  mov     eax, dword ptr [eax + ebx*4]
1000b827  mov     ebp, dword ptr [0x1019431c]
1000b82d  mov     cl, ah
1000b82f  mov     ebx, edx
1000b831  imul    ecx, dword ptr [0x1019430c]
1000b838  sar     ebx, 3
1000b83b  shr     ecx, 0x17
1000b83e  imul    ecx, dword ptr [0x10194304]
1000b845  and     ebx, 0xfc
1000b84b  mov     dword ptr [esp + 0x34], eax
1000b84f  imul    ebx, ebp
1000b852  and     eax, 0xff
1000b857  add     ecx, ebx
1000b859  imul    eax, dword ptr [0x10194310]
1000b860  mov     ebx, edx
1000b862  and     edx, 0x1f
1000b865  sar     ebx, 8
1000b868  shr     eax, 0x17
1000b86b  imul    eax, dword ptr [0x10194304]
1000b872  and     ebx, 0xf8
1000b878  imul    ebx, ebp
1000b87b  add     eax, ebx
1000b87d  mov     ebx, dword ptr [esp + 0x1c]
1000b881  shl     eax, 4
1000b884  sar     ecx, 1
1000b886  and     eax, 0xf81f
1000b88b  or      ecx, eax
1000b88d  xor     eax, eax
1000b88f  mov     al, byte ptr [esp + 0x36]
1000b893  and     ecx, 0xffe0
1000b899  imul    eax, dword ptr [0x10194308]
1000b8a0  shr     eax, 0x17
1000b8a3  imul    eax, dword ptr [0x10194304]
1000b8aa  shl     edx, 3
1000b8ad  imul    edx, ebp
1000b8b0  mov     ebp, dword ptr [esp + 0x38]
1000b8b4  add     eax, edx
1000b8b6  sar     eax, 7
1000b8b9  or      ecx, eax
1000b8bb  mov     word ptr [esi], cx
1000b8be  add     esi, 2
1000b8c1  jmp     0x1000b8c9
1000b8c3  add     ebp, 2
1000b8c6  add     esi, 2
1000b8c9  mov     ecx, dword ptr [esp + 0x24]
1000b8cd  mov     edx, dword ptr [0x10194310]
1000b8d3  mov     eax, dword ptr [esp + 0x28]
1000b8d7  add     edi, ecx
1000b8d9  mov     ecx, dword ptr [esp + 0x58]
1000b8dd  add     ebx, eax
1000b8df  mov     eax, dword ptr [0x1019430c]
1000b8e4  add     edx, ecx
1000b8e6  mov     ecx, dword ptr [0x10194308]
1000b8ec  mov     dword ptr [0x10194310], edx
1000b8f2  mov     edx, dword ptr [esp + 0x5c]
1000b8f6  mov     dword ptr [esp + 0x1c], ebx
1000b8fa  add     eax, edx
1000b8fc  mov     edx, dword ptr [esp + 0x2c]
1000b900  mov     dword ptr [0x1019430c], eax
1000b905  mov     eax, dword ptr [esp + 0x60]
1000b909  add     ecx, eax
1000b90b  mov     eax, dword ptr [esp + 0x14]
1000b90f  mov     dword ptr [0x10194308], ecx
1000b915  mov     ecx, dword ptr [esp + 0x40]
1000b919  add     eax, edx
1000b91b  dec     ecx
1000b91c  mov     dword ptr [esp + 0x14], eax
1000b920  mov     dword ptr [esp + 0x40], ecx
1000b924  jne     0x1000b7dc
1000b92a  pop     edi
1000b92b  pop     esi
1000b92c  pop     ebp
1000b92d  pop     ebx
1000b92e  add     esp, 0x60
1000b931  ret     

; ---- Rop18_555  0x1000b940, 1432 bytes
1000b940  sub     esp, 0x60
1000b943  mov     ecx, dword ptr [0x10194384]
1000b949  mov     edx, dword ptr [0x101944b4]
1000b94f  mov     dword ptr [esp + 8], ecx
1000b953  mov     ecx, dword ptr [0x101944b8]
1000b959  mov     eax, dword ptr [0x10194380]
1000b95e  mov     dword ptr [esp + 0x30], ecx
1000b962  mov     ecx, dword ptr [0x101944a4]
1000b968  mov     dword ptr [esp + 0x38], edx
1000b96c  mov     edx, dword ptr [0x101944a0]
1000b972  mov     dword ptr [esp + 0x40], ecx
1000b976  mov     ecx, dword ptr [0x101943c0]
1000b97c  mov     dword ptr [esp + 0x3c], edx
1000b980  mov     edx, dword ptr [0x101944ac]
1000b986  mov     dword ptr [esp + 0x24], ecx
1000b98a  mov     ecx, dword ptr [0x101943b4]
1000b990  mov     dword ptr [esp + 0x34], edx
1000b994  mov     edx, dword ptr [0x101943b0]
1000b99a  push    ebx
1000b99b  mov     dword ptr [esp + 0x4c], ecx
1000b99f  mov     ecx, dword ptr [0x10194388]
1000b9a5  push    ebp
1000b9a6  mov     dword ptr [esp + 0x1c], eax
1000b9aa  mov     eax, dword ptr [0x101944b0]
1000b9af  mov     dword ptr [esp + 0x4c], edx
1000b9b3  mov     edx, dword ptr [0x101943b8]
1000b9b9  push    esi
1000b9ba  mov     esi, dword ptr [0x1019449c]
1000b9c0  push    edi
1000b9c1  mov     edi, dword ptr [0x101944e4]
1000b9c7  mov     dword ptr [esp + 0x10], eax
1000b9cb  test    ecx, ecx
1000b9cd  mov     dword ptr [esp + 0x5c], edx
1000b9d1  je      0x1000ba14
1000b9d3  mov     ecx, dword ptr [0x101943a8]
1000b9d9  mov     edx, dword ptr [0x101943ac]
1000b9df  mov     ebx, dword ptr [0x10194710]
1000b9e5  mov     ebp, dword ptr [0x10194714]
1000b9eb  mov     dword ptr [esp + 0x28], ecx
1000b9ef  mov     ecx, dword ptr [0x10194708]
1000b9f5  mov     dword ptr [esp + 0x2c], edx
1000b9f9  mov     edx, dword ptr [0x101943a4]
1000b9ff  mov     dword ptr [esp + 0x1c], ebx
1000ba03  mov     dword ptr [esp + 0x20], ebp
1000ba07  mov     dword ptr [esp + 0x14], ecx
1000ba0b  mov     dword ptr [esp + 0x30], edx
1000ba0f  jmp     0x1000bd71
1000ba14  mov     ecx, dword ptr [0x10194708]
1000ba1a  or      eax, 0xffffffff
1000ba1d  mov     ebx, ecx
1000ba1f  xor     edx, edx
1000ba21  or      bh, 1
1000ba24  mov     ebp, dword ptr [0x10194714]
1000ba2a  sar     ebx, 8
1000ba2d  div     ebx
1000ba2f  mov     ebx, dword ptr [0x10194710]
1000ba35  mov     edx, dword ptr [esp + 0x10]
1000ba39  sar     ebx, 0x10
1000ba3c  sar     ebp, 0x10
1000ba3f  shr     eax, 2
1000ba42  imul    ebx, eax
1000ba45  imul    ebp, eax
1000ba48  sar     eax, 4
1000ba4b  imul    eax, dword ptr [esp + 0x34]
1000ba50  mov     dword ptr [esp + 0x14], eax
1000ba54  mov     eax, dword ptr [esp + 0x24]
1000ba58  cmp     edx, eax
1000ba5a  mov     dword ptr [0x10194704], ebx
1000ba60  mov     dword ptr [0x1019470c], ebp
1000ba66  mov     dword ptr [esp + 0x1c], ebx
1000ba6a  mov     dword ptr [esp + 0x20], ebp
1000ba6e  jle     0x1000bcaf
1000ba74  mov     ecx, dword ptr [esp + 0x18]
1000ba78  mov     eax, dword ptr [0x101943a8]
1000ba7d  mov     edx, dword ptr [0x101943a4]
1000ba83  shl     eax, cl
1000ba85  shl     edx, cl
1000ba87  mov     dword ptr [esp + 0x64], eax
1000ba8b  mov     eax, dword ptr [0x101943ac]
1000ba90  shl     eax, cl
1000ba92  mov     dword ptr [esp + 0x60], edx
1000ba96  mov     dword ptr [esp + 0x68], eax
1000ba9a  jmp     0x1000baa0
1000ba9c  mov     edx, dword ptr [esp + 0x60]
1000baa0  mov     eax, dword ptr [0x10194708]
1000baa5  add     eax, edx
1000baa7  xor     edx, edx
1000baa9  mov     ecx, eax
1000baab  mov     dword ptr [0x10194708], eax
1000bab0  or      ch, 1
1000bab3  or      eax, 0xffffffff
1000bab6  sar     ecx, 8
1000bab9  div     ecx
1000babb  mov     edx, dword ptr [esp + 0x24]
1000babf  mov     ecx, dword ptr [esp + 0x10]
1000bac3  sub     ecx, edx
1000bac5  mov     edx, dword ptr [0x10194710]
1000bacb  mov     dword ptr [esp + 0x10], ecx
1000bacf  mov     ecx, dword ptr [esp + 0x64]
1000bad3  add     edx, ecx
1000bad5  mov     ecx, dword ptr [esp + 0x18]
1000bad9  mov     dword ptr [0x10194710], edx
1000badf  sar     edx, 0x10
1000bae2  shr     eax, 2
1000bae5  imul    edx, eax
1000bae8  mov     dword ptr [0x10194704], edx
1000baee  sub     edx, ebx
1000baf0  sar     edx, cl
1000baf2  mov     ecx, dword ptr [esp + 0x68]
1000baf6  mov     dword ptr [esp + 0x28], edx
1000bafa  mov     edx, dword ptr [0x10194714]
1000bb00  add     edx, ecx
1000bb02  mov     ecx, dword ptr [esp + 0x18]
1000bb06  mov     dword ptr [0x10194714], edx
1000bb0c  sar     edx, 0x10
1000bb0f  imul    edx, eax
1000bb12  sar     eax, 4
1000bb15  imul    eax, dword ptr [esp + 0x34]
1000bb1a  mov     dword ptr [0x1019470c], edx
1000bb20  sub     edx, ebp
1000bb22  sar     edx, cl
1000bb24  mov     dword ptr [esp + 0x2c], edx
1000bb28  mov     edx, dword ptr [esp + 0x14]
1000bb2c  sub     eax, edx
1000bb2e  sar     eax, cl
1000bb30  mov     dword ptr [esp + 0x30], eax
1000bb34  mov     eax, dword ptr [esp + 0x24]
1000bb38  test    eax, eax
1000bb3a  jle     0x1000bc9b
1000bb40  mov     dword ptr [esp + 0x3c], eax
1000bb44  mov     eax, edx
1000bb46  xor     ecx, ecx
1000bb48  mov     cx, word ptr [edi]
1000bb4b  sar     eax, 0x10
1000bb4e  cmp     ecx, eax
1000bb50  jle     0x1000bc2c
1000bb56  mov     ecx, dword ptr [esp + 0x44]
1000bb5a  mov     word ptr [edi], ax
1000bb5d  mov     eax, dword ptr [esp + 0x40]
1000bb61  add     edi, 2
1000bb64  sar     ebp, 0x10
1000bb67  and     ebp, eax
1000bb69  mov     eax, dword ptr [esp + 0x4c]
1000bb6d  shl     ebp, cl
1000bb6f  mov     dword ptr [esp + 0x6c], edi
1000bb73  mov     edi, dword ptr [esp + 0x48]
1000bb77  sar     ebx, 0x10
1000bb7a  and     ebx, edi
1000bb7c  xor     ecx, ecx
1000bb7e  add     eax, ebp
1000bb80  xor     edx, edx
1000bb82  mov     dx, word ptr [esi]
1000bb85  mov     edi, dword ptr [0x10194304]
1000bb8b  mov     cl, byte ptr [ebx + eax]
1000bb8e  mov     eax, dword ptr [esp + 0x50]
1000bb92  mov     ebp, dword ptr [0x1019431c]
1000bb98  mov     ebx, edx
1000bb9a  mov     eax, dword ptr [eax + ecx*4]
1000bb9d  xor     ecx, ecx
1000bb9f  mov     cl, ah
1000bba1  mov     dword ptr [esp + 0x38], eax
1000bba5  imul    ecx, dword ptr [0x1019430c]
1000bbac  sar     ebx, 2
1000bbaf  shr     ecx, 0x17
1000bbb2  and     ebx, 0xf8
1000bbb8  imul    ecx, edi
1000bbbb  imul    ebx, ebp
1000bbbe  and     eax, 0xff
1000bbc3  add     ecx, ebx
1000bbc5  imul    eax, dword ptr [0x10194310]
1000bbcc  mov     ebx, edx
1000bbce  and     edx, 0x1f
1000bbd1  sar     ebx, 7
1000bbd4  shr     eax, 0x17
1000bbd7  and     ebx, 0xf8
1000bbdd  imul    eax, edi
1000bbe0  imul    ebx, ebp
1000bbe3  add     eax, ebx
1000bbe5  mov     ebx, dword ptr [esp + 0x1c]
1000bbe9  shl     eax, 3
1000bbec  sar     ecx, 2
1000bbef  and     eax, 0xfc1f
1000bbf4  or      ecx, eax
1000bbf6  xor     eax, eax
1000bbf8  mov     al, byte ptr [esp + 0x3a]
1000bbfc  and     ecx, 0xffe0
1000bc02  imul    eax, dword ptr [0x10194308]
1000bc09  shr     eax, 0x17
1000bc0c  shl     edx, 3
1000bc0f  imul    eax, edi
1000bc12  imul    edx, ebp
1000bc15  mov     edi, dword ptr [esp + 0x6c]
1000bc19  mov     ebp, dword ptr [esp + 0x20]
1000bc1d  add     eax, edx
1000bc1f  sar     eax, 7
1000bc22  or      ecx, eax
1000bc24  mov     word ptr [esi], cx
1000bc27  add     esi, 2
1000bc2a  jmp     0x1000bc32
1000bc2c  add     edi, 2
1000bc2f  add     esi, 2
1000bc32  mov     ecx, dword ptr [esp + 0x28]
1000bc36  mov     edx, dword ptr [0x10194310]
1000bc3c  mov     eax, dword ptr [esp + 0x2c]
1000bc40  add     ebx, ecx
1000bc42  mov     ecx, dword ptr [esp + 0x54]
1000bc46  add     ebp, eax
1000bc48  mov     eax, dword ptr [0x1019430c]
1000bc4d  add     edx, ecx
1000bc4f  mov     dword ptr [0x10194310], edx
1000bc55  mov     edx, dword ptr [esp + 0x58]
1000bc59  add     eax, edx
1000bc5b  mov     edx, dword ptr [0x10194308]
1000bc61  mov     ecx, dword ptr [esp + 0x30]
1000bc65  mov     dword ptr [0x1019430c], eax
1000bc6a  mov     eax, dword ptr [esp + 0x5c]
1000bc6e  mov     dword ptr [esp + 0x1c], ebx
1000bc72  add     edx, eax
1000bc74  mov     eax, dword ptr [esp + 0x3c]
1000bc78  mov     dword ptr [0x10194308], edx
1000bc7e  mov     edx, dword ptr [esp + 0x14]
1000bc82  add     edx, ecx
1000bc84  dec     eax
1000bc85  mov     dword ptr [esp + 0x20], ebp
1000bc89  mov     dword ptr [esp + 0x14], edx
1000bc8d  mov     dword ptr [esp + 0x3c], eax
1000bc91  jne     0x1000bb44
1000bc97  mov     eax, dword ptr [esp + 0x24]
1000bc9b  cmp     dword ptr [esp + 0x10], eax
1000bc9f  jg      0x1000ba9c
1000bca5  mov     ecx, dword ptr [0x10194708]
1000bcab  mov     edx, dword ptr [esp + 0x10]
1000bcaf  test    edx, edx
1000bcb1  jle     0x1000bed0
1000bcb7  mov     eax, dword ptr [0x101943a4]
1000bcbc  imul    eax, edx
1000bcbf  add     ecx, eax
1000bcc1  or      eax, 0xffffffff
1000bcc4  mov     dword ptr [0x10194708], ecx
1000bcca  or      ch, 1
1000bccd  sar     ecx, 8
1000bcd0  xor     edx, edx
1000bcd2  div     ecx
1000bcd4  mov     edx, dword ptr [0x101943a8]
1000bcda  mov     ecx, dword ptr [0x10194710]
1000bce0  imul    edx, dword ptr [esp + 0x10]
1000bce5  add     ecx, edx
1000bce7  mov     edx, dword ptr [esp + 0x10]
1000bceb  mov     dword ptr [0x10194710], ecx
1000bcf1  sar     ecx, 0x10
1000bcf4  mov     edx, dword ptr [edx*4 + 0x101944f4]
1000bcfb  mov     dword ptr [esp + 0x6c], edx
1000bcff  shr     eax, 2
1000bd02  imul    ecx, eax
1000bd05  mov     dword ptr [0x10194704], ecx
1000bd0b  sub     ecx, ebx
1000bd0d  sar     ecx, 0xc
1000bd10  imul    ecx, edx
1000bd13  mov     edx, dword ptr [0x101943ac]
1000bd19  imul    edx, dword ptr [esp + 0x10]
1000bd1e  sar     ecx, 4
1000bd21  mov     dword ptr [esp + 0x28], ecx
1000bd25  mov     ecx, dword ptr [0x10194714]
1000bd2b  add     ecx, edx
1000bd2d  mov     edx, dword ptr [esp + 0x6c]
1000bd31  mov     dword ptr [0x10194714], ecx
1000bd37  sar     ecx, 0x10
1000bd3a  imul    ecx, eax
1000bd3d  mov     dword ptr [0x1019470c], ecx
1000bd43  sub     ecx, ebp
1000bd45  sar     ecx, 0xc
1000bd48  imul    ecx, edx
1000bd4b  sar     eax, 4
1000bd4e  imul    eax, dword ptr [esp + 0x34]
1000bd53  sar     ecx, 4
1000bd56  mov     dword ptr [esp + 0x2c], ecx
1000bd5a  mov     ecx, dword ptr [esp + 0x14]
1000bd5e  sub     eax, ecx
1000bd60  sar     eax, 0xc
1000bd63  imul    eax, edx
1000bd66  sar     eax, 4
1000bd69  mov     dword ptr [esp + 0x30], eax
1000bd6d  mov     eax, dword ptr [esp + 0x10]
1000bd71  test    eax, eax
1000bd73  jle     0x1000bed0
1000bd79  mov     dword ptr [esp + 0x3c], eax
1000bd7d  mov     eax, dword ptr [esp + 0x14]
1000bd81  xor     ecx, ecx
1000bd83  mov     cx, word ptr [edi]
1000bd86  sar     eax, 0x10
1000bd89  cmp     ecx, eax
1000bd8b  jle     0x1000be65
1000bd91  mov     ecx, dword ptr [esp + 0x40]
1000bd95  mov     word ptr [edi], ax
1000bd98  mov     eax, dword ptr [esp + 0x48]
1000bd9c  xor     edx, edx
1000bd9e  sar     ebp, 0x10
1000bda1  and     ebp, ecx
1000bda3  mov     ecx, dword ptr [esp + 0x44]
1000bda7  shl     ebp, cl
1000bda9  sar     ebx, 0x10
1000bdac  and     ebx, eax
1000bdae  mov     eax, dword ptr [esp + 0x4c]
1000bdb2  xor     ecx, ecx
1000bdb4  mov     dx, word ptr [esi]
1000bdb7  add     eax, ebp
1000bdb9  mov     ebp, dword ptr [0x1019431c]
1000bdbf  add     edi, 2
1000bdc2  mov     cl, byte ptr [ebx + eax]
1000bdc5  mov     eax, dword ptr [esp + 0x50]
1000bdc9  mov     ebx, edx
1000bdcb  mov     eax, dword ptr [eax + ecx*4]
1000bdce  xor     ecx, ecx
1000bdd0  mov     cl, ah
1000bdd2  mov     dword ptr [esp + 0x38], eax
1000bdd6  imul    ecx, dword ptr [0x1019430c]
1000bddd  sar     ebx, 2
1000bde0  shr     ecx, 0x17
1000bde3  imul    ecx, dword ptr [0x10194304]
1000bdea  and     ebx, 0xf8
1000bdf0  and     eax, 0xff
1000bdf5  imul    eax, dword ptr [0x10194310]
1000bdfc  imul    ebx, ebp
1000bdff  add     ecx, ebx
1000be01  mov     ebx, edx
1000be03  sar     ebx, 7
1000be06  shr     eax, 0x17
1000be09  imul    eax, dword ptr [0x10194304]
1000be10  and     ebx, 0xf8
1000be16  and     edx, 0x1f
1000be19  imul    ebx, ebp
1000be1c  add     eax, ebx
1000be1e  mov     ebx, dword ptr [esp + 0x1c]
1000be22  shl     eax, 3
1000be25  sar     ecx, 2
1000be28  and     eax, 0xfc1f
1000be2d  or      ecx, eax
1000be2f  xor     eax, eax
1000be31  mov     al, byte ptr [esp + 0x3a]
1000be35  and     ecx, 0xffe0
1000be3b  imul    eax, dword ptr [0x10194308]
1000be42  shr     eax, 0x17
1000be45  imul    eax, dword ptr [0x10194304]
1000be4c  shl     edx, 3
1000be4f  imul    edx, ebp
1000be52  mov     ebp, dword ptr [esp + 0x20]
1000be56  add     eax, edx
1000be58  sar     eax, 7
1000be5b  or      ecx, eax
1000be5d  mov     word ptr [esi], cx
1000be60  add     esi, 2
1000be63  jmp     0x1000be6b
1000be65  add     edi, 2
1000be68  add     esi, 2
1000be6b  mov     ecx, dword ptr [esp + 0x28]
1000be6f  mov     edx, dword ptr [0x10194310]
1000be75  mov     eax, dword ptr [esp + 0x2c]
1000be79  add     ebx, ecx
1000be7b  mov     ecx, dword ptr [esp + 0x54]
1000be7f  add     ebp, eax
1000be81  mov     eax, dword ptr [0x1019430c]
1000be86  add     edx, ecx
1000be88  mov     ecx, dword ptr [0x10194308]
1000be8e  mov     dword ptr [0x10194310], edx
1000be94  mov     edx, dword ptr [esp + 0x58]
1000be98  mov     dword ptr [esp + 0x1c], ebx
1000be9c  add     eax, edx
1000be9e  mov     edx, dword ptr [esp + 0x30]
1000bea2  mov     dword ptr [0x1019430c], eax
1000bea7  mov     eax, dword ptr [esp + 0x5c]
1000beab  add     ecx, eax
1000bead  mov     eax, dword ptr [esp + 0x14]
1000beb1  mov     dword ptr [0x10194308], ecx
1000beb7  mov     ecx, dword ptr [esp + 0x3c]
1000bebb  add     eax, edx
1000bebd  dec     ecx
1000bebe  mov     dword ptr [esp + 0x20], ebp
1000bec2  mov     dword ptr [esp + 0x14], eax
1000bec6  mov     dword ptr [esp + 0x3c], ecx
1000beca  jne     0x1000bd81
1000bed0  pop     edi
1000bed1  pop     esi
1000bed2  pop     ebp
1000bed3  pop     ebx
1000bed4  add     esp, 0x60
1000bed7  ret     

; ---- Rop18_565  0x1000bee0, 1430 bytes
1000bee0  sub     esp, 0x60
1000bee3  mov     ecx, dword ptr [0x10194384]
1000bee9  mov     edx, dword ptr [0x101944b4]
1000beef  mov     dword ptr [esp + 8], ecx
1000bef3  mov     ecx, dword ptr [0x101944b8]
1000bef9  mov     eax, dword ptr [0x10194380]
1000befe  mov     dword ptr [esp + 0x30], ecx
1000bf02  mov     ecx, dword ptr [0x101944a4]
1000bf08  mov     dword ptr [esp + 0x38], edx
1000bf0c  mov     edx, dword ptr [0x101944a0]
1000bf12  mov     dword ptr [esp + 0x40], ecx
1000bf16  mov     ecx, dword ptr [0x101943c0]
1000bf1c  mov     dword ptr [esp + 0x3c], edx
1000bf20  mov     edx, dword ptr [0x101944ac]
1000bf26  mov     dword ptr [esp + 0x24], ecx
1000bf2a  mov     ecx, dword ptr [0x101943b4]
1000bf30  mov     dword ptr [esp + 0x34], edx
1000bf34  mov     edx, dword ptr [0x101943b0]
1000bf3a  push    ebx
1000bf3b  mov     dword ptr [esp + 0x4c], ecx
1000bf3f  mov     ecx, dword ptr [0x10194388]
1000bf45  push    ebp
1000bf46  mov     dword ptr [esp + 0x1c], eax
1000bf4a  mov     eax, dword ptr [0x101944b0]
1000bf4f  mov     dword ptr [esp + 0x4c], edx
1000bf53  mov     edx, dword ptr [0x101943b8]
1000bf59  push    esi
1000bf5a  mov     esi, dword ptr [0x1019449c]
1000bf60  push    edi
1000bf61  mov     edi, dword ptr [0x101944e4]
1000bf67  mov     dword ptr [esp + 0x10], eax
1000bf6b  test    ecx, ecx
1000bf6d  mov     dword ptr [esp + 0x5c], edx
1000bf71  je      0x1000bfb4
1000bf73  mov     ecx, dword ptr [0x101943a8]
1000bf79  mov     edx, dword ptr [0x101943ac]
1000bf7f  mov     ebx, dword ptr [0x10194710]
1000bf85  mov     ebp, dword ptr [0x10194714]
1000bf8b  mov     dword ptr [esp + 0x28], ecx
1000bf8f  mov     ecx, dword ptr [0x10194708]
1000bf95  mov     dword ptr [esp + 0x2c], edx
1000bf99  mov     edx, dword ptr [0x101943a4]
1000bf9f  mov     dword ptr [esp + 0x1c], ebx
1000bfa3  mov     dword ptr [esp + 0x20], ebp
1000bfa7  mov     dword ptr [esp + 0x14], ecx
1000bfab  mov     dword ptr [esp + 0x30], edx
1000bfaf  jmp     0x1000c310
1000bfb4  mov     ecx, dword ptr [0x10194708]
1000bfba  or      eax, 0xffffffff
1000bfbd  mov     ebx, ecx
1000bfbf  xor     edx, edx
1000bfc1  or      bh, 1
1000bfc4  mov     ebp, dword ptr [0x10194714]
1000bfca  sar     ebx, 8
1000bfcd  div     ebx
1000bfcf  mov     ebx, dword ptr [0x10194710]
1000bfd5  mov     edx, dword ptr [esp + 0x10]
1000bfd9  sar     ebx, 0x10
1000bfdc  sar     ebp, 0x10
1000bfdf  shr     eax, 2
1000bfe2  imul    ebx, eax
1000bfe5  imul    ebp, eax
1000bfe8  sar     eax, 4
1000bfeb  imul    eax, dword ptr [esp + 0x34]
1000bff0  mov     dword ptr [esp + 0x14], eax
1000bff4  mov     eax, dword ptr [esp + 0x24]
1000bff8  cmp     edx, eax
1000bffa  mov     dword ptr [0x10194704], ebx
1000c000  mov     dword ptr [0x1019470c], ebp
1000c006  mov     dword ptr [esp + 0x1c], ebx
1000c00a  mov     dword ptr [esp + 0x20], ebp
1000c00e  jle     0x1000c24e
1000c014  mov     ecx, dword ptr [esp + 0x18]
1000c018  mov     eax, dword ptr [0x101943a8]
1000c01d  mov     edx, dword ptr [0x101943a4]
1000c023  shl     eax, cl
1000c025  shl     edx, cl
1000c027  mov     dword ptr [esp + 0x64], eax
1000c02b  mov     eax, dword ptr [0x101943ac]
1000c030  shl     eax, cl
1000c032  mov     dword ptr [esp + 0x60], edx
1000c036  mov     dword ptr [esp + 0x68], eax
1000c03a  jmp     0x1000c040
1000c03c  mov     edx, dword ptr [esp + 0x60]
1000c040  mov     eax, dword ptr [0x10194708]
1000c045  add     eax, edx
1000c047  xor     edx, edx
1000c049  mov     ecx, eax
1000c04b  mov     dword ptr [0x10194708], eax
1000c050  or      ch, 1
1000c053  or      eax, 0xffffffff
1000c056  sar     ecx, 8
1000c059  div     ecx
1000c05b  mov     edx, dword ptr [esp + 0x24]
1000c05f  mov     ecx, dword ptr [esp + 0x10]
1000c063  sub     ecx, edx
1000c065  mov     edx, dword ptr [0x10194710]
1000c06b  mov     dword ptr [esp + 0x10], ecx
1000c06f  mov     ecx, dword ptr [esp + 0x64]
1000c073  add     edx, ecx
1000c075  mov     ecx, dword ptr [esp + 0x18]
1000c079  mov     dword ptr [0x10194710], edx
1000c07f  sar     edx, 0x10
1000c082  shr     eax, 2
1000c085  imul    edx, eax
1000c088  mov     dword ptr [0x10194704], edx
1000c08e  sub     edx, ebx
1000c090  sar     edx, cl
1000c092  mov     ecx, dword ptr [esp + 0x68]
1000c096  mov     dword ptr [esp + 0x28], edx
1000c09a  mov     edx, dword ptr [0x10194714]
1000c0a0  add     edx, ecx
1000c0a2  mov     ecx, dword ptr [esp + 0x18]
1000c0a6  mov     dword ptr [0x10194714], edx
1000c0ac  sar     edx, 0x10
1000c0af  imul    edx, eax
1000c0b2  sar     eax, 4
1000c0b5  imul    eax, dword ptr [esp + 0x34]
1000c0ba  mov     dword ptr [0x1019470c], edx
1000c0c0  sub     edx, ebp
1000c0c2  sar     edx, cl
1000c0c4  mov     dword ptr [esp + 0x2c], edx
1000c0c8  mov     edx, dword ptr [esp + 0x14]
1000c0cc  sub     eax, edx
1000c0ce  sar     eax, cl
1000c0d0  mov     dword ptr [esp + 0x30], eax
1000c0d4  mov     eax, dword ptr [esp + 0x24]
1000c0d8  test    eax, eax
1000c0da  jle     0x1000c23a
1000c0e0  mov     dword ptr [esp + 0x3c], eax
1000c0e4  mov     eax, edx
1000c0e6  xor     ecx, ecx
1000c0e8  mov     cx, word ptr [edi]
1000c0eb  sar     eax, 0x10
1000c0ee  cmp     ecx, eax
1000c0f0  jle     0x1000c1cb
1000c0f6  mov     ecx, dword ptr [esp + 0x44]
1000c0fa  mov     word ptr [edi], ax
1000c0fd  mov     eax, dword ptr [esp + 0x40]
1000c101  add     edi, 2
1000c104  sar     ebp, 0x10
1000c107  and     ebp, eax
1000c109  mov     eax, dword ptr [esp + 0x4c]
1000c10d  shl     ebp, cl
1000c10f  mov     dword ptr [esp + 0x6c], edi
1000c113  mov     edi, dword ptr [esp + 0x48]
1000c117  sar     ebx, 0x10
1000c11a  and     ebx, edi
1000c11c  xor     ecx, ecx
1000c11e  add     eax, ebp
1000c120  xor     edx, edx
1000c122  mov     dx, word ptr [esi]
1000c125  mov     edi, dword ptr [0x10194304]
1000c12b  mov     cl, byte ptr [ebx + eax]
1000c12e  mov     eax, dword ptr [esp + 0x50]
1000c132  mov     ebp, dword ptr [0x1019431c]
1000c138  mov     ebx, edx
1000c13a  mov     eax, dword ptr [eax + ecx*4]
1000c13d  xor     ecx, ecx
1000c13f  mov     cl, ah
1000c141  mov     dword ptr [esp + 0x38], eax
1000c145  imul    ecx, dword ptr [0x1019430c]
1000c14c  sar     ebx, 3
1000c14f  shr     ecx, 0x17
1000c152  and     ebx, 0xfc
1000c158  imul    ecx, edi
1000c15b  imul    ebx, ebp
1000c15e  and     eax, 0xff
1000c163  add     ecx, ebx
1000c165  imul    eax, dword ptr [0x10194310]
1000c16c  mov     ebx, edx
1000c16e  and     edx, 0x1f
1000c171  sar     ebx, 8
1000c174  shr     eax, 0x17
1000c177  and     ebx, 0xf8
1000c17d  imul    eax, edi
1000c180  imul    ebx, ebp
1000c183  add     eax, ebx
1000c185  mov     ebx, dword ptr [esp + 0x1c]
1000c189  shl     eax, 4
1000c18c  sar     ecx, 1
1000c18e  and     eax, 0xf81f
1000c193  or      ecx, eax
1000c195  xor     eax, eax
1000c197  mov     al, byte ptr [esp + 0x3a]
1000c19b  and     ecx, 0xffe0
1000c1a1  imul    eax, dword ptr [0x10194308]
1000c1a8  shr     eax, 0x17
1000c1ab  shl     edx, 3
1000c1ae  imul    eax, edi
1000c1b1  imul    edx, ebp
1000c1b4  mov     edi, dword ptr [esp + 0x6c]
1000c1b8  mov     ebp, dword ptr [esp + 0x20]
1000c1bc  add     eax, edx
1000c1be  sar     eax, 7
1000c1c1  or      ecx, eax
1000c1c3  mov     word ptr [esi], cx
1000c1c6  add     esi, 2
1000c1c9  jmp     0x1000c1d1
1000c1cb  add     edi, 2
1000c1ce  add     esi, 2
1000c1d1  mov     ecx, dword ptr [esp + 0x28]
1000c1d5  mov     edx, dword ptr [0x10194310]
1000c1db  mov     eax, dword ptr [esp + 0x2c]
1000c1df  add     ebx, ecx
1000c1e1  mov     ecx, dword ptr [esp + 0x54]
1000c1e5  add     ebp, eax
1000c1e7  mov     eax, dword ptr [0x1019430c]
1000c1ec  add     edx, ecx
1000c1ee  mov     dword ptr [0x10194310], edx
1000c1f4  mov     edx, dword ptr [esp + 0x58]
1000c1f8  add     eax, edx
1000c1fa  mov     edx, dword ptr [0x10194308]
1000c200  mov     ecx, dword ptr [esp + 0x30]
1000c204  mov     dword ptr [0x1019430c], eax
1000c209  mov     eax, dword ptr [esp + 0x5c]
1000c20d  mov     dword ptr [esp + 0x1c], ebx
1000c211  add     edx, eax
1000c213  mov     eax, dword ptr [esp + 0x3c]
1000c217  mov     dword ptr [0x10194308], edx
1000c21d  mov     edx, dword ptr [esp + 0x14]
1000c221  add     edx, ecx
1000c223  dec     eax
1000c224  mov     dword ptr [esp + 0x20], ebp
1000c228  mov     dword ptr [esp + 0x14], edx
1000c22c  mov     dword ptr [esp + 0x3c], eax
1000c230  jne     0x1000c0e4
1000c236  mov     eax, dword ptr [esp + 0x24]
1000c23a  cmp     dword ptr [esp + 0x10], eax
1000c23e  jg      0x1000c03c
1000c244  mov     ecx, dword ptr [0x10194708]
1000c24a  mov     edx, dword ptr [esp + 0x10]
1000c24e  test    edx, edx
1000c250  jle     0x1000c46e
1000c256  mov     eax, dword ptr [0x101943a4]
1000c25b  imul    eax, edx
1000c25e  add     ecx, eax
1000c260  or      eax, 0xffffffff
1000c263  mov     dword ptr [0x10194708], ecx
1000c269  or      ch, 1
1000c26c  sar     ecx, 8
1000c26f  xor     edx, edx
1000c271  div     ecx
1000c273  mov     edx, dword ptr [0x101943a8]
1000c279  mov     ecx, dword ptr [0x10194710]
1000c27f  imul    edx, dword ptr [esp + 0x10]
1000c284  add     ecx, edx
1000c286  mov     edx, dword ptr [esp + 0x10]
1000c28a  mov     dword ptr [0x10194710], ecx
1000c290  sar     ecx, 0x10
1000c293  mov     edx, dword ptr [edx*4 + 0x101944f4]
1000c29a  mov     dword ptr [esp + 0x6c], edx
1000c29e  shr     eax, 2
1000c2a1  imul    ecx, eax
1000c2a4  mov     dword ptr [0x10194704], ecx
1000c2aa  sub     ecx, ebx
1000c2ac  sar     ecx, 0xc
1000c2af  imul    ecx, edx
1000c2b2  mov     edx, dword ptr [0x101943ac]
1000c2b8  imul    edx, dword ptr [esp + 0x10]
1000c2bd  sar     ecx, 4
1000c2c0  mov     dword ptr [esp + 0x28], ecx
1000c2c4  mov     ecx, dword ptr [0x10194714]
1000c2ca  add     ecx, edx
1000c2cc  mov     edx, dword ptr [esp + 0x6c]
1000c2d0  mov     dword ptr [0x10194714], ecx
1000c2d6  sar     ecx, 0x10
1000c2d9  imul    ecx, eax
1000c2dc  mov     dword ptr [0x1019470c], ecx
1000c2e2  sub     ecx, ebp
1000c2e4  sar     ecx, 0xc
1000c2e7  imul    ecx, edx
1000c2ea  sar     eax, 4
1000c2ed  imul    eax, dword ptr [esp + 0x34]
1000c2f2  sar     ecx, 4
1000c2f5  mov     dword ptr [esp + 0x2c], ecx
1000c2f9  mov     ecx, dword ptr [esp + 0x14]
1000c2fd  sub     eax, ecx
1000c2ff  sar     eax, 0xc
1000c302  imul    eax, edx
1000c305  sar     eax, 4
1000c308  mov     dword ptr [esp + 0x30], eax
1000c30c  mov     eax, dword ptr [esp + 0x10]
1000c310  test    eax, eax
1000c312  jle     0x1000c46e
1000c318  mov     dword ptr [esp + 0x3c], eax
1000c31c  mov     eax, dword ptr [esp + 0x14]
1000c320  xor     ecx, ecx
1000c322  mov     cx, word ptr [edi]
1000c325  sar     eax, 0x10
1000c328  cmp     ecx, eax
1000c32a  jle     0x1000c403
1000c330  mov     ecx, dword ptr [esp + 0x40]
1000c334  mov     word ptr [edi], ax
1000c337  mov     eax, dword ptr [esp + 0x48]
1000c33b  xor     edx, edx
1000c33d  sar     ebp, 0x10
1000c340  and     ebp, ecx
1000c342  mov     ecx, dword ptr [esp + 0x44]
1000c346  shl     ebp, cl
1000c348  sar     ebx, 0x10
1000c34b  and     ebx, eax
1000c34d  mov     eax, dword ptr [esp + 0x4c]
1000c351  xor     ecx, ecx
1000c353  mov     dx, word ptr [esi]
1000c356  add     eax, ebp
1000c358  mov     ebp, dword ptr [0x1019431c]
1000c35e  add     edi, 2
1000c361  mov     cl, byte ptr [ebx + eax]
1000c364  mov     eax, dword ptr [esp + 0x50]
1000c368  mov     ebx, edx
1000c36a  mov     eax, dword ptr [eax + ecx*4]
1000c36d  xor     ecx, ecx
1000c36f  mov     cl, ah
1000c371  mov     dword ptr [esp + 0x38], eax
1000c375  imul    ecx, dword ptr [0x1019430c]
1000c37c  sar     ebx, 3
1000c37f  shr     ecx, 0x17
1000c382  imul    ecx, dword ptr [0x10194304]
1000c389  and     ebx, 0xfc
1000c38f  and     eax, 0xff
1000c394  imul    eax, dword ptr [0x10194310]
1000c39b  imul    ebx, ebp
1000c39e  add     ecx, ebx
1000c3a0  mov     ebx, edx
1000c3a2  sar     ebx, 8
1000c3a5  shr     eax, 0x17
1000c3a8  imul    eax, dword ptr [0x10194304]
1000c3af  and     ebx, 0xf8
1000c3b5  and     edx, 0x1f
1000c3b8  imul    ebx, ebp
1000c3bb  add     eax, ebx
1000c3bd  mov     ebx, dword ptr [esp + 0x1c]
1000c3c1  shl     eax, 4
1000c3c4  sar     ecx, 1
1000c3c6  and     eax, 0xf81f
1000c3cb  or      ecx, eax
1000c3cd  xor     eax, eax
1000c3cf  mov     al, byte ptr [esp + 0x3a]
1000c3d3  and     ecx, 0xffe0
1000c3d9  imul    eax, dword ptr [0x10194308]
1000c3e0  shr     eax, 0x17
1000c3e3  imul    eax, dword ptr [0x10194304]
1000c3ea  shl     edx, 3
1000c3ed  imul    edx, ebp
1000c3f0  mov     ebp, dword ptr [esp + 0x20]
1000c3f4  add     eax, edx
1000c3f6  sar     eax, 7
1000c3f9  or      ecx, eax
1000c3fb  mov     word ptr [esi], cx
1000c3fe  add     esi, 2
1000c401  jmp     0x1000c409
1000c403  add     edi, 2
1000c406  add     esi, 2
1000c409  mov     ecx, dword ptr [esp + 0x28]
1000c40d  mov     edx, dword ptr [0x10194310]
1000c413  mov     eax, dword ptr [esp + 0x2c]
1000c417  add     ebx, ecx
1000c419  mov     ecx, dword ptr [esp + 0x54]
1000c41d  add     ebp, eax
1000c41f  mov     eax, dword ptr [0x1019430c]
1000c424  add     edx, ecx
1000c426  mov     ecx, dword ptr [0x10194308]
1000c42c  mov     dword ptr [0x10194310], edx
1000c432  mov     edx, dword ptr [esp + 0x58]
1000c436  mov     dword ptr [esp + 0x1c], ebx
1000c43a  add     eax, edx
1000c43c  mov     edx, dword ptr [esp + 0x30]
1000c440  mov     dword ptr [0x1019430c], eax
1000c445  mov     eax, dword ptr [esp + 0x5c]
1000c449  add     ecx, eax
1000c44b  mov     eax, dword ptr [esp + 0x14]
1000c44f  mov     dword ptr [0x10194308], ecx
1000c455  mov     ecx, dword ptr [esp + 0x3c]
1000c459  add     eax, edx
1000c45b  dec     ecx
1000c45c  mov     dword ptr [esp + 0x20], ebp
1000c460  mov     dword ptr [esp + 0x14], eax
1000c464  mov     dword ptr [esp + 0x3c], ecx
1000c468  jne     0x1000c320
1000c46e  pop     edi
1000c46f  pop     esi
1000c470  pop     ebp
1000c471  pop     ebx
1000c472  add     esp, 0x60
1000c475  ret     

; ---- Rop19_555  0x1000c480, 1237 bytes
1000c480  sub     esp, 0x48
1000c483  mov     ecx, dword ptr [0x10194384]
1000c489  mov     edx, dword ptr [0x101944b4]
1000c48f  mov     eax, dword ptr [0x10194380]
1000c494  mov     dword ptr [esp + 0xc], ecx
1000c498  mov     ecx, dword ptr [0x101944b8]
1000c49e  mov     dword ptr [esp + 0x28], edx
1000c4a2  mov     edx, dword ptr [0x101944a0]
1000c4a8  mov     dword ptr [esp + 0x20], ecx
1000c4ac  mov     ecx, dword ptr [0x101944ac]
1000c4b2  mov     dword ptr [esp + 0x2c], edx
1000c4b6  mov     edx, dword ptr [0x101943b0]
1000c4bc  mov     dword ptr [esp + 0x24], ecx
1000c4c0  mov     ecx, dword ptr [0x101943b4]
1000c4c6  push    ebx
1000c4c7  mov     dword ptr [esp + 0x38], ecx
1000c4cb  mov     ecx, dword ptr [0x10194388]
1000c4d1  mov     dword ptr [esp + 0x14], eax
1000c4d5  mov     eax, dword ptr [0x101944b0]
1000c4da  mov     dword ptr [esp + 0x34], edx
1000c4de  mov     edx, dword ptr [0x101943b8]
1000c4e4  push    ebp
1000c4e5  push    esi
1000c4e6  mov     esi, dword ptr [0x1019449c]
1000c4ec  push    edi
1000c4ed  test    ecx, ecx
1000c4ef  mov     dword ptr [esp + 0x10], eax
1000c4f3  mov     dword ptr [esp + 0x48], edx
1000c4f7  je      0x1000c526
1000c4f9  mov     edi, dword ptr [0x10194710]
1000c4ff  mov     ebx, dword ptr [0x10194714]
1000c505  mov     ecx, dword ptr [0x101943a8]
1000c50b  mov     edx, dword ptr [0x101943ac]
1000c511  mov     dword ptr [esp + 0x14], edi
1000c515  mov     dword ptr [esp + 0x18], ebx
1000c519  mov     dword ptr [esp + 0x24], ecx
1000c51d  mov     dword ptr [esp + 0x28], edx
1000c521  jmp     0x1000c818
1000c526  mov     ecx, dword ptr [0x10194708]
1000c52c  or      eax, 0xffffffff
1000c52f  mov     edi, ecx
1000c531  xor     edx, edx
1000c533  or      edi, 0x100
1000c539  mov     ebp, dword ptr [0x10194710]
1000c53f  sar     edi, 8
1000c542  div     edi
1000c544  mov     ebx, dword ptr [0x10194714]
1000c54a  mov     edi, ebp
1000c54c  sar     edi, 0x10
1000c54f  sar     ebx, 0x10
1000c552  mov     edx, dword ptr [esp + 0x10]
1000c556  shr     eax, 2
1000c559  imul    edi, eax
1000c55c  imul    ebx, eax
1000c55f  mov     eax, dword ptr [esp + 0x20]
1000c563  mov     dword ptr [0x10194704], edi
1000c569  cmp     edx, eax
1000c56b  mov     dword ptr [0x1019470c], ebx
1000c571  mov     dword ptr [esp + 0x14], edi
1000c575  mov     dword ptr [esp + 0x18], ebx
1000c579  jle     0x1000c782
1000c57f  mov     ecx, dword ptr [esp + 0x1c]
1000c583  mov     eax, dword ptr [0x101943a8]
1000c588  mov     edx, dword ptr [0x101943a4]
1000c58e  shl     eax, cl
1000c590  shl     edx, cl
1000c592  mov     dword ptr [esp + 0x50], eax
1000c596  mov     eax, dword ptr [0x101943ac]
1000c59b  shl     eax, cl
1000c59d  mov     dword ptr [esp + 0x4c], edx
1000c5a1  mov     dword ptr [esp + 0x54], eax
1000c5a5  jmp     0x1000c5ab
1000c5a7  mov     edx, dword ptr [esp + 0x4c]
1000c5ab  mov     eax, dword ptr [0x10194708]
1000c5b0  add     eax, edx
1000c5b2  xor     edx, edx
1000c5b4  mov     ecx, eax
1000c5b6  mov     dword ptr [0x10194708], eax
1000c5bb  or      ch, 1
1000c5be  or      eax, 0xffffffff
1000c5c1  sar     ecx, 8
1000c5c4  div     ecx
1000c5c6  mov     edx, dword ptr [esp + 0x20]
1000c5ca  mov     ecx, dword ptr [esp + 0x10]
1000c5ce  sub     ecx, edx
1000c5d0  mov     edx, dword ptr [esp + 0x50]
1000c5d4  add     ebp, edx
1000c5d6  mov     dword ptr [esp + 0x10], ecx
1000c5da  mov     edx, ebp
1000c5dc  mov     ecx, dword ptr [esp + 0x1c]
1000c5e0  sar     edx, 0x10
1000c5e3  mov     dword ptr [0x10194710], ebp
1000c5e9  shr     eax, 2
1000c5ec  imul    edx, eax
1000c5ef  mov     dword ptr [0x10194704], edx
1000c5f5  sub     edx, edi
1000c5f7  sar     edx, cl
1000c5f9  mov     ecx, dword ptr [esp + 0x54]
1000c5fd  mov     dword ptr [esp + 0x24], edx
1000c601  mov     edx, dword ptr [0x10194714]
1000c607  add     edx, ecx
1000c609  mov     ecx, dword ptr [esp + 0x1c]
1000c60d  mov     dword ptr [0x10194714], edx
1000c613  sar     edx, 0x10
1000c616  imul    edx, eax
1000c619  mov     eax, dword ptr [esp + 0x20]
1000c61d  mov     dword ptr [0x1019470c], edx
1000c623  sub     edx, ebx
1000c625  sar     edx, cl
1000c627  test    eax, eax
1000c629  mov     dword ptr [esp + 0x28], edx
1000c62d  jle     0x1000c76e
1000c633  mov     dword ptr [esp + 0x2c], eax
1000c637  mov     ecx, dword ptr [esp + 0x30]
1000c63b  xor     eax, eax
1000c63d  sar     ebx, 0x10
1000c640  and     ebx, ecx
1000c642  mov     ecx, dword ptr [esp + 0x34]
1000c646  shl     ebx, cl
1000c648  mov     ecx, dword ptr [esp + 0x38]
1000c64c  xor     edx, edx
1000c64e  sar     edi, 0x10
1000c651  and     edi, ecx
1000c653  mov     ecx, dword ptr [esp + 0x3c]
1000c657  add     ebx, edi
1000c659  mov     dx, word ptr [esi]
1000c65c  mov     ebp, edx
1000c65e  mov     edi, 0x10
1000c663  mov     ax, word ptr [ecx + ebx*2]
1000c667  add     esi, 2
1000c66a  mov     ebx, eax
1000c66c  mov     ecx, eax
1000c66e  shr     ebx, 8
1000c671  and     ebx, 0xf
1000c674  imul    ebx, dword ptr [0x10194310]
1000c67b  shr     ecx, 0xc
1000c67e  sar     ebp, 7
1000c681  sub     edi, ecx
1000c683  and     ebp, 0xf8
1000c689  mov     dword ptr [0x1019431c], edi
1000c68f  imul    ebp, edi
1000c692  shr     ebx, 0x13
1000c695  mov     edi, eax
1000c697  imul    ebx, ecx
1000c69a  shr     edi, 4
1000c69d  and     edi, 0xf
1000c6a0  and     eax, 0xf
1000c6a3  imul    edi, dword ptr [0x1019430c]
1000c6aa  imul    eax, dword ptr [0x10194308]
1000c6b1  add     ebx, ebp
1000c6b3  mov     ebp, edx
1000c6b5  sar     ebp, 2
1000c6b8  shr     edi, 0x13
1000c6bb  and     ebp, 0xf8
1000c6c1  imul    edi, ecx
1000c6c4  imul    ebp, dword ptr [0x1019431c]
1000c6cb  and     edx, 0x1f
1000c6ce  add     edi, ebp
1000c6d0  shr     eax, 0x13
1000c6d3  shl     edx, 3
1000c6d6  imul    eax, ecx
1000c6d9  imul    edx, dword ptr [0x1019431c]
1000c6e0  shl     ebx, 3
1000c6e3  and     ebx, 0xfc1f
1000c6e9  add     eax, edx
1000c6eb  mov     edx, dword ptr [esp + 0x24]
1000c6ef  mov     dword ptr [0x10194304], ecx
1000c6f5  sar     edi, 2
1000c6f8  or      ebx, edi
1000c6fa  mov     edi, dword ptr [esp + 0x14]
1000c6fe  and     ebx, 0xffe0
1000c704  mov     ecx, dword ptr [esp + 0x28]
1000c708  sar     eax, 7
1000c70b  or      ebx, eax
1000c70d  add     edi, edx
1000c70f  mov     edx, dword ptr [esp + 0x40]
1000c713  mov     word ptr [esi - 2], bx
1000c717  mov     eax, dword ptr [0x10194310]
1000c71c  mov     ebx, dword ptr [esp + 0x18]
1000c720  mov     ebp, dword ptr [0x1019430c]
1000c726  add     eax, edx
1000c728  mov     edx, dword ptr [0x10194308]
1000c72e  mov     dword ptr [0x10194310], eax
1000c733  mov     eax, dword ptr [esp + 0x44]
1000c737  add     ebx, ecx
1000c739  mov     ecx, dword ptr [esp + 0x48]
1000c73d  add     ebp, eax
1000c73f  mov     eax, dword ptr [esp + 0x2c]
1000c743  add     edx, ecx
1000c745  mov     dword ptr [esp + 0x14], edi
1000c749  mov     dword ptr [esp + 0x18], ebx
1000c74d  mov     dword ptr [0x1019430c], ebp
1000c753  mov     dword ptr [0x10194308], edx
1000c759  dec     eax
1000c75a  mov     dword ptr [esp + 0x2c], eax
1000c75e  jne     0x1000c637
1000c764  mov     ebp, dword ptr [0x10194710]
1000c76a  mov     eax, dword ptr [esp + 0x20]
1000c76e  cmp     dword ptr [esp + 0x10], eax
1000c772  jg      0x1000c5a7
1000c778  mov     ecx, dword ptr [0x10194708]
1000c77e  mov     edx, dword ptr [esp + 0x10]
1000c782  test    edx, edx
1000c784  jle     0x1000c94d
1000c78a  mov     eax, dword ptr [0x101943a4]
1000c78f  imul    eax, edx
1000c792  add     ecx, eax
1000c794  or      eax, 0xffffffff
1000c797  mov     dword ptr [0x10194708], ecx
1000c79d  or      ch, 1
1000c7a0  sar     ecx, 8
1000c7a3  xor     edx, edx
1000c7a5  div     ecx
1000c7a7  mov     edx, dword ptr [0x101943a8]
1000c7ad  mov     ecx, dword ptr [esp + 0x10]
1000c7b1  imul    edx, ecx
1000c7b4  add     ebp, edx
1000c7b6  mov     edx, dword ptr [ecx*4 + 0x101944f4]
1000c7bd  mov     dword ptr [0x10194710], ebp
1000c7c3  sar     ebp, 0x10
1000c7c6  shr     eax, 2
1000c7c9  imul    ebp, eax
1000c7cc  mov     dword ptr [0x10194704], ebp
1000c7d2  sub     ebp, edi
1000c7d4  sar     ebp, 0xc
1000c7d7  imul    ebp, edx
1000c7da  sar     ebp, 4
1000c7dd  mov     dword ptr [esp + 0x24], ebp
1000c7e1  mov     ebp, dword ptr [0x101943ac]
1000c7e7  imul    ebp, ecx
1000c7ea  mov     ecx, dword ptr [0x10194714]
1000c7f0  add     ecx, ebp
1000c7f2  mov     dword ptr [0x10194714], ecx
1000c7f8  sar     ecx, 0x10
1000c7fb  imul    ecx, eax
1000c7fe  mov     eax, ecx
1000c800  mov     dword ptr [0x1019470c], eax
1000c805  sub     eax, ebx
1000c807  sar     eax, 0xc
1000c80a  imul    eax, edx
1000c80d  sar     eax, 4
1000c810  mov     dword ptr [esp + 0x28], eax
1000c814  mov     eax, dword ptr [esp + 0x10]
1000c818  test    eax, eax
1000c81a  jle     0x1000c94d
1000c820  mov     dword ptr [esp + 0x2c], eax
1000c824  mov     ecx, dword ptr [esp + 0x30]
1000c828  xor     eax, eax
1000c82a  sar     ebx, 0x10
1000c82d  and     ebx, ecx
1000c82f  mov     ecx, dword ptr [esp + 0x34]
1000c833  shl     ebx, cl
1000c835  mov     ecx, dword ptr [esp + 0x38]
1000c839  xor     edx, edx
1000c83b  sar     edi, 0x10
1000c83e  and     edi, ecx
1000c840  mov     ecx, dword ptr [esp + 0x3c]
1000c844  add     ebx, edi
1000c846  mov     dx, word ptr [esi]
1000c849  mov     ebp, edx
1000c84b  add     esi, 2
1000c84e  mov     ax, word ptr [ecx + ebx*2]
1000c852  mov     ecx, 0x10
1000c857  mov     ebx, eax
1000c859  mov     edi, eax
1000c85b  shr     ebx, 8
1000c85e  and     ebx, 0xf
1000c861  imul    ebx, dword ptr [0x10194310]
1000c868  shr     edi, 0xc
1000c86b  sar     ebp, 7
1000c86e  sub     ecx, edi
1000c870  and     ebp, 0xf8
1000c876  shr     ebx, 0x13
1000c879  imul    ebp, ecx
1000c87c  imul    ebx, edi
1000c87f  add     ebx, ebp
1000c881  mov     ebp, eax
1000c883  shr     ebp, 4
1000c886  and     ebp, 0xf
1000c889  and     eax, 0xf
1000c88c  imul    ebp, dword ptr [0x1019430c]
1000c893  imul    eax, dword ptr [0x10194308]
1000c89a  shr     ebp, 0x13
1000c89d  mov     dword ptr [0x10194304], edi
1000c8a3  imul    ebp, edi
1000c8a6  mov     edi, edx
1000c8a8  and     edx, 0x1f
1000c8ab  sar     edi, 2
1000c8ae  and     edi, 0xf8
1000c8b4  mov     dword ptr [0x1019431c], ecx
1000c8ba  imul    edi, ecx
1000c8bd  shr     eax, 0x13
1000c8c0  imul    eax, dword ptr [0x10194304]
1000c8c7  shl     edx, 3
1000c8ca  imul    edx, ecx
1000c8cd  shl     ebx, 3
1000c8d0  add     ebp, edi
1000c8d2  mov     edi, dword ptr [esp + 0x14]
1000c8d6  and     ebx, 0xfc1f
1000c8dc  add     eax, edx
1000c8de  mov     edx, dword ptr [esp + 0x24]
1000c8e2  mov     ecx, dword ptr [esp + 0x28]
1000c8e6  sar     ebp, 2
1000c8e9  or      ebx, ebp
1000c8eb  add     edi, edx
1000c8ed  mov     edx, dword ptr [esp + 0x40]
1000c8f1  and     ebx, 0xffe0
1000c8f7  sar     eax, 7
1000c8fa  or      ebx, eax
1000c8fc  mov     dword ptr [esp + 0x14], edi
1000c900  mov     word ptr [esi - 2], bx
1000c904  mov     eax, dword ptr [0x10194310]
1000c909  mov     ebx, dword ptr [esp + 0x18]
1000c90d  mov     ebp, dword ptr [0x1019430c]
1000c913  add     eax, edx
1000c915  mov     edx, dword ptr [0x10194308]
1000c91b  mov     dword ptr [0x10194310], eax
1000c920  mov     eax, dword ptr [esp + 0x44]
1000c924  add     ebx, ecx
1000c926  mov     ecx, dword ptr [esp + 0x48]
1000c92a  add     ebp, eax
1000c92c  mov     eax, dword ptr [esp + 0x2c]
1000c930  add     edx, ecx
1000c932  mov     dword ptr [esp + 0x18], ebx
1000c936  mov     dword ptr [0x1019430c], ebp
1000c93c  mov     dword ptr [0x10194308], edx
1000c942  dec     eax
1000c943  mov     dword ptr [esp + 0x2c], eax
1000c947  jne     0x1000c824
1000c94d  pop     edi
1000c94e  pop     esi
1000c94f  pop     ebp
1000c950  pop     ebx
1000c951  add     esp, 0x48
1000c954  ret     

; ---- Rop19_565  0x1000c960, 1235 bytes
1000c960  sub     esp, 0x48
1000c963  mov     ecx, dword ptr [0x10194384]
1000c969  mov     edx, dword ptr [0x101944b4]
1000c96f  mov     eax, dword ptr [0x10194380]
1000c974  mov     dword ptr [esp + 0xc], ecx
1000c978  mov     ecx, dword ptr [0x101944b8]
1000c97e  mov     dword ptr [esp + 0x28], edx
1000c982  mov     edx, dword ptr [0x101944a0]
1000c988  mov     dword ptr [esp + 0x20], ecx
1000c98c  mov     ecx, dword ptr [0x101944ac]
1000c992  mov     dword ptr [esp + 0x2c], edx
1000c996  mov     edx, dword ptr [0x101943b0]
1000c99c  mov     dword ptr [esp + 0x24], ecx
1000c9a0  mov     ecx, dword ptr [0x101943b4]
1000c9a6  push    ebx
1000c9a7  mov     dword ptr [esp + 0x38], ecx
1000c9ab  mov     ecx, dword ptr [0x10194388]
1000c9b1  mov     dword ptr [esp + 0x14], eax
1000c9b5  mov     eax, dword ptr [0x101944b0]
1000c9ba  mov     dword ptr [esp + 0x34], edx
1000c9be  mov     edx, dword ptr [0x101943b8]
1000c9c4  push    ebp
1000c9c5  push    esi
1000c9c6  mov     esi, dword ptr [0x1019449c]
1000c9cc  push    edi
1000c9cd  test    ecx, ecx
1000c9cf  mov     dword ptr [esp + 0x10], eax
1000c9d3  mov     dword ptr [esp + 0x48], edx
1000c9d7  je      0x1000ca06
1000c9d9  mov     edi, dword ptr [0x10194710]
1000c9df  mov     ebx, dword ptr [0x10194714]
1000c9e5  mov     ecx, dword ptr [0x101943a8]
1000c9eb  mov     edx, dword ptr [0x101943ac]
1000c9f1  mov     dword ptr [esp + 0x14], edi
1000c9f5  mov     dword ptr [esp + 0x18], ebx
1000c9f9  mov     dword ptr [esp + 0x24], ecx
1000c9fd  mov     dword ptr [esp + 0x28], edx
1000ca01  jmp     0x1000ccf7
1000ca06  mov     ecx, dword ptr [0x10194708]
1000ca0c  or      eax, 0xffffffff
1000ca0f  mov     edi, ecx
1000ca11  xor     edx, edx
1000ca13  or      edi, 0x100
1000ca19  mov     ebp, dword ptr [0x10194710]
1000ca1f  sar     edi, 8
1000ca22  div     edi
1000ca24  mov     ebx, dword ptr [0x10194714]
1000ca2a  mov     edi, ebp
1000ca2c  sar     edi, 0x10
1000ca2f  sar     ebx, 0x10
1000ca32  mov     edx, dword ptr [esp + 0x10]
1000ca36  shr     eax, 2
1000ca39  imul    edi, eax
1000ca3c  imul    ebx, eax
1000ca3f  mov     eax, dword ptr [esp + 0x20]
1000ca43  mov     dword ptr [0x10194704], edi
1000ca49  cmp     edx, eax
1000ca4b  mov     dword ptr [0x1019470c], ebx
1000ca51  mov     dword ptr [esp + 0x14], edi
1000ca55  mov     dword ptr [esp + 0x18], ebx
1000ca59  jle     0x1000cc61
1000ca5f  mov     ecx, dword ptr [esp + 0x1c]
1000ca63  mov     eax, dword ptr [0x101943a8]
1000ca68  mov     edx, dword ptr [0x101943a4]
1000ca6e  shl     eax, cl
1000ca70  shl     edx, cl
1000ca72  mov     dword ptr [esp + 0x50], eax
1000ca76  mov     eax, dword ptr [0x101943ac]
1000ca7b  shl     eax, cl
1000ca7d  mov     dword ptr [esp + 0x4c], edx
1000ca81  mov     dword ptr [esp + 0x54], eax
1000ca85  jmp     0x1000ca8b
1000ca87  mov     edx, dword ptr [esp + 0x4c]
1000ca8b  mov     eax, dword ptr [0x10194708]
1000ca90  add     eax, edx
1000ca92  xor     edx, edx
1000ca94  mov     ecx, eax
1000ca96  mov     dword ptr [0x10194708], eax
1000ca9b  or      ch, 1
1000ca9e  or      eax, 0xffffffff
1000caa1  sar     ecx, 8
1000caa4  div     ecx
1000caa6  mov     edx, dword ptr [esp + 0x20]
1000caaa  mov     ecx, dword ptr [esp + 0x10]
1000caae  sub     ecx, edx
1000cab0  mov     edx, dword ptr [esp + 0x50]
1000cab4  add     ebp, edx
1000cab6  mov     dword ptr [esp + 0x10], ecx
1000caba  mov     edx, ebp
1000cabc  mov     ecx, dword ptr [esp + 0x1c]
1000cac0  sar     edx, 0x10
1000cac3  mov     dword ptr [0x10194710], ebp
1000cac9  shr     eax, 2
1000cacc  imul    edx, eax
1000cacf  mov     dword ptr [0x10194704], edx
1000cad5  sub     edx, edi
1000cad7  sar     edx, cl
1000cad9  mov     ecx, dword ptr [esp + 0x54]
1000cadd  mov     dword ptr [esp + 0x24], edx
1000cae1  mov     edx, dword ptr [0x10194714]
1000cae7  add     edx, ecx
1000cae9  mov     ecx, dword ptr [esp + 0x1c]
1000caed  mov     dword ptr [0x10194714], edx
1000caf3  sar     edx, 0x10
1000caf6  imul    edx, eax
1000caf9  mov     eax, dword ptr [esp + 0x20]
1000cafd  mov     dword ptr [0x1019470c], edx
1000cb03  sub     edx, ebx
1000cb05  sar     edx, cl
1000cb07  test    eax, eax
1000cb09  mov     dword ptr [esp + 0x28], edx
1000cb0d  jle     0x1000cc4d
1000cb13  mov     dword ptr [esp + 0x2c], eax
1000cb17  mov     ecx, dword ptr [esp + 0x30]
1000cb1b  xor     eax, eax
1000cb1d  sar     ebx, 0x10
1000cb20  and     ebx, ecx
1000cb22  mov     ecx, dword ptr [esp + 0x34]
1000cb26  shl     ebx, cl
1000cb28  mov     ecx, dword ptr [esp + 0x38]
1000cb2c  xor     edx, edx
1000cb2e  sar     edi, 0x10
1000cb31  and     edi, ecx
1000cb33  mov     ecx, dword ptr [esp + 0x3c]
1000cb37  add     ebx, edi
1000cb39  mov     dx, word ptr [esi]
1000cb3c  mov     ebp, edx
1000cb3e  mov     edi, 0x10
1000cb43  mov     ax, word ptr [ecx + ebx*2]
1000cb47  add     esi, 2
1000cb4a  mov     ebx, eax
1000cb4c  mov     ecx, eax
1000cb4e  shr     ebx, 8
1000cb51  and     ebx, 0xf
1000cb54  imul    ebx, dword ptr [0x10194310]
1000cb5b  shr     ecx, 0xc
1000cb5e  sar     ebp, 8
1000cb61  sub     edi, ecx
1000cb63  and     ebp, 0xf8
1000cb69  mov     dword ptr [0x1019431c], edi
1000cb6f  imul    ebp, edi
1000cb72  shr     ebx, 0x13
1000cb75  mov     edi, eax
1000cb77  imul    ebx, ecx
1000cb7a  shr     edi, 4
1000cb7d  and     edi, 0xf
1000cb80  and     eax, 0xf
1000cb83  imul    edi, dword ptr [0x1019430c]
1000cb8a  imul    eax, dword ptr [0x10194308]
1000cb91  add     ebx, ebp
1000cb93  mov     ebp, edx
1000cb95  sar     ebp, 3
1000cb98  shr     edi, 0x13
1000cb9b  and     ebp, 0xfc
1000cba1  imul    edi, ecx
1000cba4  imul    ebp, dword ptr [0x1019431c]
1000cbab  and     edx, 0x1f
1000cbae  add     edi, ebp
1000cbb0  shr     eax, 0x13
1000cbb3  shl     edx, 3
1000cbb6  imul    eax, ecx
1000cbb9  imul    edx, dword ptr [0x1019431c]
1000cbc0  shl     ebx, 4
1000cbc3  and     ebx, 0xf81f
1000cbc9  add     eax, edx
1000cbcb  mov     edx, dword ptr [esp + 0x24]
1000cbcf  mov     dword ptr [0x10194304], ecx
1000cbd5  sar     edi, 1
1000cbd7  or      ebx, edi
1000cbd9  mov     edi, dword ptr [esp + 0x14]
1000cbdd  and     ebx, 0xffe0
1000cbe3  mov     ecx, dword ptr [esp + 0x28]
1000cbe7  sar     eax, 7
1000cbea  or      ebx, eax
1000cbec  add     edi, edx
1000cbee  mov     edx, dword ptr [esp + 0x40]
1000cbf2  mov     word ptr [esi - 2], bx
1000cbf6  mov     eax, dword ptr [0x10194310]
1000cbfb  mov     ebx, dword ptr [esp + 0x18]
1000cbff  mov     ebp, dword ptr [0x1019430c]
1000cc05  add     eax, edx
1000cc07  mov     edx, dword ptr [0x10194308]
1000cc0d  mov     dword ptr [0x10194310], eax
1000cc12  mov     eax, dword ptr [esp + 0x44]
1000cc16  add     ebx, ecx
1000cc18  mov     ecx, dword ptr [esp + 0x48]
1000cc1c  add     ebp, eax
1000cc1e  mov     eax, dword ptr [esp + 0x2c]
1000cc22  add     edx, ecx
1000cc24  mov     dword ptr [esp + 0x14], edi
1000cc28  mov     dword ptr [esp + 0x18], ebx
1000cc2c  mov     dword ptr [0x1019430c], ebp
1000cc32  mov     dword ptr [0x10194308], edx
1000cc38  dec     eax
1000cc39  mov     dword ptr [esp + 0x2c], eax
1000cc3d  jne     0x1000cb17
1000cc43  mov     ebp, dword ptr [0x10194710]
1000cc49  mov     eax, dword ptr [esp + 0x20]
1000cc4d  cmp     dword ptr [esp + 0x10], eax
1000cc51  jg      0x1000ca87
1000cc57  mov     ecx, dword ptr [0x10194708]
1000cc5d  mov     edx, dword ptr [esp + 0x10]
1000cc61  test    edx, edx
1000cc63  jle     0x1000ce2b
1000cc69  mov     eax, dword ptr [0x101943a4]
1000cc6e  imul    eax, edx
1000cc71  add     ecx, eax
1000cc73  or      eax, 0xffffffff
1000cc76  mov     dword ptr [0x10194708], ecx
1000cc7c  or      ch, 1
1000cc7f  sar     ecx, 8
1000cc82  xor     edx, edx
1000cc84  div     ecx
1000cc86  mov     edx, dword ptr [0x101943a8]
1000cc8c  mov     ecx, dword ptr [esp + 0x10]
1000cc90  imul    edx, ecx
1000cc93  add     ebp, edx
1000cc95  mov     edx, dword ptr [ecx*4 + 0x101944f4]
1000cc9c  mov     dword ptr [0x10194710], ebp
1000cca2  sar     ebp, 0x10
1000cca5  shr     eax, 2
1000cca8  imul    ebp, eax
1000ccab  mov     dword ptr [0x10194704], ebp
1000ccb1  sub     ebp, edi
1000ccb3  sar     ebp, 0xc
1000ccb6  imul    ebp, edx
1000ccb9  sar     ebp, 4
1000ccbc  mov     dword ptr [esp + 0x24], ebp
1000ccc0  mov     ebp, dword ptr [0x101943ac]
1000ccc6  imul    ebp, ecx
1000ccc9  mov     ecx, dword ptr [0x10194714]
1000cccf  add     ecx, ebp
1000ccd1  mov     dword ptr [0x10194714], ecx
1000ccd7  sar     ecx, 0x10
1000ccda  imul    ecx, eax
1000ccdd  mov     eax, ecx
1000ccdf  mov     dword ptr [0x1019470c], eax
1000cce4  sub     eax, ebx
1000cce6  sar     eax, 0xc
1000cce9  imul    eax, edx
1000ccec  sar     eax, 4
1000ccef  mov     dword ptr [esp + 0x28], eax
1000ccf3  mov     eax, dword ptr [esp + 0x10]
1000ccf7  test    eax, eax
1000ccf9  jle     0x1000ce2b
1000ccff  mov     dword ptr [esp + 0x2c], eax
1000cd03  mov     ecx, dword ptr [esp + 0x30]
1000cd07  xor     eax, eax
1000cd09  sar     ebx, 0x10
1000cd0c  and     ebx, ecx
1000cd0e  mov     ecx, dword ptr [esp + 0x34]
1000cd12  shl     ebx, cl
1000cd14  mov     ecx, dword ptr [esp + 0x38]
1000cd18  xor     edx, edx
1000cd1a  sar     edi, 0x10
1000cd1d  and     edi, ecx
1000cd1f  mov     ecx, dword ptr [esp + 0x3c]
1000cd23  add     ebx, edi
1000cd25  mov     dx, word ptr [esi]
1000cd28  mov     ebp, edx
1000cd2a  add     esi, 2
1000cd2d  mov     ax, word ptr [ecx + ebx*2]
1000cd31  mov     ecx, 0x10
1000cd36  mov     ebx, eax
1000cd38  mov     edi, eax
1000cd3a  shr     ebx, 8
1000cd3d  and     ebx, 0xf
1000cd40  imul    ebx, dword ptr [0x10194310]
1000cd47  shr     edi, 0xc
1000cd4a  sar     ebp, 8
1000cd4d  sub     ecx, edi
1000cd4f  and     ebp, 0xf8
1000cd55  shr     ebx, 0x13
1000cd58  imul    ebp, ecx
1000cd5b  imul    ebx, edi
1000cd5e  add     ebx, ebp
1000cd60  mov     ebp, eax
1000cd62  shr     ebp, 4
1000cd65  and     ebp, 0xf
1000cd68  and     eax, 0xf
1000cd6b  imul    ebp, dword ptr [0x1019430c]
1000cd72  imul    eax, dword ptr [0x10194308]
1000cd79  shr     ebp, 0x13
1000cd7c  mov     dword ptr [0x10194304], edi
1000cd82  imul    ebp, edi
1000cd85  mov     edi, edx
1000cd87  and     edx, 0x1f
1000cd8a  sar     edi, 3
1000cd8d  and     edi, 0xfc
1000cd93  mov     dword ptr [0x1019431c], ecx
1000cd99  imul    edi, ecx
1000cd9c  shr     eax, 0x13
1000cd9f  imul    eax, dword ptr [0x10194304]
1000cda6  shl     edx, 3
1000cda9  imul    edx, ecx
1000cdac  shl     ebx, 4
1000cdaf  add     ebp, edi
1000cdb1  mov     edi, dword ptr [esp + 0x14]
1000cdb5  and     ebx, 0xf81f
1000cdbb  add     eax, edx
1000cdbd  mov     edx, dword ptr [esp + 0x24]
1000cdc1  mov     ecx, dword ptr [esp + 0x28]
1000cdc5  sar     ebp, 1
1000cdc7  or      ebx, ebp
1000cdc9  add     edi, edx
1000cdcb  mov     edx, dword ptr [esp + 0x40]
1000cdcf  and     ebx, 0xffe0
1000cdd5  sar     eax, 7
1000cdd8  or      ebx, eax
1000cdda  mov     dword ptr [esp + 0x14], edi
1000cdde  mov     word ptr [esi - 2], bx
1000cde2  mov     eax, dword ptr [0x10194310]
1000cde7  mov     ebx, dword ptr [esp + 0x18]
1000cdeb  mov     ebp, dword ptr [0x1019430c]
1000cdf1  add     eax, edx
1000cdf3  mov     edx, dword ptr [0x10194308]
1000cdf9  mov     dword ptr [0x10194310], eax
1000cdfe  mov     eax, dword ptr [esp + 0x44]
1000ce02  add     ebx, ecx
1000ce04  mov     ecx, dword ptr [esp + 0x48]
1000ce08  add     ebp, eax
1000ce0a  mov     eax, dword ptr [esp + 0x2c]
1000ce0e  add     edx, ecx
1000ce10  mov     dword ptr [esp + 0x18], ebx
1000ce14  mov     dword ptr [0x1019430c], ebp
1000ce1a  mov     dword ptr [0x10194308], edx
1000ce20  dec     eax
1000ce21  mov     dword ptr [esp + 0x2c], eax
1000ce25  jne     0x1000cd03
1000ce2b  pop     edi
1000ce2c  pop     esi
1000ce2d  pop     ebp
1000ce2e  pop     ebx
1000ce2f  add     esp, 0x48
1000ce32  ret     

; ---- Rop20_555  0x1000ce40, 1401 bytes
1000ce40  sub     esp, 0x58
1000ce43  mov     ecx, dword ptr [0x10194384]
1000ce49  mov     edx, dword ptr [0x101944b4]
1000ce4f  mov     dword ptr [esp + 4], ecx
1000ce53  mov     ecx, dword ptr [0x101944b8]
1000ce59  mov     eax, dword ptr [0x10194380]
1000ce5e  mov     dword ptr [esp + 0x30], ecx
1000ce62  mov     ecx, dword ptr [0x101944ac]
1000ce68  mov     dword ptr [esp + 0x38], edx
1000ce6c  mov     edx, dword ptr [0x101944a0]
1000ce72  mov     dword ptr [esp + 0x34], ecx
1000ce76  mov     ecx, dword ptr [0x101943b0]
1000ce7c  mov     dword ptr [esp + 0x3c], edx
1000ce80  mov     edx, dword ptr [0x101944e4]
1000ce86  mov     dword ptr [esp + 0x40], ecx
1000ce8a  mov     ecx, dword ptr [0x101943b8]
1000ce90  push    ebx
1000ce91  mov     dword ptr [esp + 0x4c], ecx
1000ce95  mov     ecx, dword ptr [0x10194388]
1000ce9b  push    ebp
1000ce9c  mov     ebp, dword ptr [0x101943c0]
1000cea2  mov     dword ptr [esp + 0x1c], eax
1000cea6  mov     eax, dword ptr [0x101944b0]
1000ceab  mov     dword ptr [esp + 0x20], edx
1000ceaf  mov     edx, dword ptr [0x101943b4]
1000ceb5  push    esi
1000ceb6  mov     esi, dword ptr [0x1019449c]
1000cebc  test    ecx, ecx
1000cebe  push    edi
1000cebf  mov     dword ptr [esp + 0x10], eax
1000cec3  mov     dword ptr [esp + 0x3c], ebp
1000cec7  mov     dword ptr [esp + 0x54], edx
1000cecb  je      0x1000cf0e
1000cecd  mov     edx, dword ptr [0x101943a8]
1000ced3  mov     edi, dword ptr [0x10194710]
1000ced9  mov     ebx, dword ptr [0x10194714]
1000cedf  mov     ecx, dword ptr [0x101943ac]
1000cee5  mov     ebp, dword ptr [0x10194708]
1000ceeb  mov     dword ptr [esp + 0x2c], edx
1000ceef  mov     edx, dword ptr [0x101943a4]
1000cef5  mov     dword ptr [esp + 0x18], edi
1000cef9  mov     dword ptr [esp + 0x1c], ebx
1000cefd  mov     dword ptr [esp + 0x30], ecx
1000cf01  mov     dword ptr [esp + 0x20], ebp
1000cf05  mov     dword ptr [esp + 0x34], edx
1000cf09  jmp     0x1000d25e
1000cf0e  mov     ecx, dword ptr [0x10194708]
1000cf14  or      eax, 0xffffffff
1000cf17  mov     edi, ecx
1000cf19  xor     edx, edx
1000cf1b  or      edi, 0x100
1000cf21  mov     ebx, dword ptr [0x10194714]
1000cf27  sar     edi, 8
1000cf2a  div     edi
1000cf2c  mov     edi, dword ptr [0x10194710]
1000cf32  mov     edx, dword ptr [esp + 0x10]
1000cf36  sar     edi, 0x10
1000cf39  sar     ebx, 0x10
1000cf3c  shr     eax, 2
1000cf3f  imul    edi, eax
1000cf42  imul    ebx, eax
1000cf45  sar     eax, 4
1000cf48  imul    eax, ebp
1000cf4b  mov     ebp, eax
1000cf4d  mov     eax, dword ptr [esp + 0x24]
1000cf51  cmp     edx, eax
1000cf53  mov     dword ptr [0x10194704], edi
1000cf59  mov     dword ptr [0x1019470c], ebx
1000cf5f  mov     dword ptr [esp + 0x18], edi
1000cf63  mov     dword ptr [esp + 0x1c], ebx
1000cf67  mov     dword ptr [esp + 0x20], ebp
1000cf6b  jle     0x1000d1a0
1000cf71  mov     ecx, dword ptr [esp + 0x14]
1000cf75  mov     eax, dword ptr [0x101943a8]
1000cf7a  mov     edx, dword ptr [0x101943a4]
1000cf80  shl     eax, cl
1000cf82  shl     edx, cl
1000cf84  mov     dword ptr [esp + 0x60], eax
1000cf88  mov     eax, dword ptr [0x101943ac]
1000cf8d  shl     eax, cl
1000cf8f  mov     dword ptr [esp + 0x5c], edx
1000cf93  mov     dword ptr [esp + 0x64], eax
1000cf97  jmp     0x1000cf9d
1000cf99  mov     edx, dword ptr [esp + 0x5c]
1000cf9d  mov     eax, dword ptr [0x10194708]
1000cfa2  add     eax, edx
1000cfa4  xor     edx, edx
1000cfa6  mov     ecx, eax
1000cfa8  mov     dword ptr [0x10194708], eax
1000cfad  or      ch, 1
1000cfb0  or      eax, 0xffffffff
1000cfb3  sar     ecx, 8
1000cfb6  div     ecx
1000cfb8  mov     edx, dword ptr [esp + 0x24]
1000cfbc  mov     ecx, dword ptr [esp + 0x10]
1000cfc0  sub     ecx, edx
1000cfc2  mov     edx, dword ptr [0x10194710]
1000cfc8  mov     dword ptr [esp + 0x10], ecx
1000cfcc  mov     ecx, dword ptr [esp + 0x60]
1000cfd0  add     edx, ecx
1000cfd2  mov     ecx, dword ptr [esp + 0x14]
1000cfd6  mov     dword ptr [0x10194710], edx
1000cfdc  sar     edx, 0x10
1000cfdf  shr     eax, 2
1000cfe2  imul    edx, eax
1000cfe5  mov     dword ptr [0x10194704], edx
1000cfeb  sub     edx, edi
1000cfed  sar     edx, cl
1000cfef  mov     ecx, dword ptr [esp + 0x64]
1000cff3  mov     dword ptr [esp + 0x2c], edx
1000cff7  mov     edx, dword ptr [0x10194714]
1000cffd  add     edx, ecx
1000cfff  mov     ecx, dword ptr [esp + 0x14]
1000d003  mov     dword ptr [0x10194714], edx
1000d009  sar     edx, 0x10
1000d00c  imul    edx, eax
1000d00f  sar     eax, 4
1000d012  imul    eax, dword ptr [esp + 0x3c]
1000d017  sub     eax, ebp
1000d019  mov     dword ptr [0x1019470c], edx
1000d01f  sar     eax, cl
1000d021  sub     edx, ebx
1000d023  sar     edx, cl
1000d025  mov     dword ptr [esp + 0x34], eax
1000d029  mov     eax, dword ptr [esp + 0x24]
1000d02d  test    eax, eax
1000d02f  mov     dword ptr [esp + 0x30], edx
1000d033  jle     0x1000d18c
1000d039  mov     dword ptr [esp + 0x38], eax
1000d03d  mov     ecx, dword ptr [esp + 0x40]
1000d041  mov     eax, dword ptr [esp + 0x28]
1000d045  sar     ebx, 0x10
1000d048  and     ebx, ecx
1000d04a  mov     ecx, dword ptr [esp + 0x44]
1000d04e  sar     ebp, 0x10
1000d051  shl     ebx, cl
1000d053  mov     ecx, dword ptr [esp + 0x48]
1000d057  mov     word ptr [eax], bp
1000d05a  sar     edi, 0x10
1000d05d  add     eax, 2
1000d060  and     edi, ecx
1000d062  mov     ecx, dword ptr [esp + 0x4c]
1000d066  mov     dword ptr [esp + 0x28], eax
1000d06a  add     ebx, edi
1000d06c  xor     eax, eax
1000d06e  xor     edx, edx
1000d070  mov     edi, 0x10
1000d075  mov     ax, word ptr [ecx + ebx*2]
1000d079  mov     dx, word ptr [esi]
1000d07c  mov     ebx, eax
1000d07e  mov     ecx, eax
1000d080  shr     ebx, 8
1000d083  and     ebx, 0xf
1000d086  mov     ebp, edx
1000d088  imul    ebx, dword ptr [0x10194310]
1000d08f  shr     ecx, 0xc
1000d092  sar     ebp, 7
1000d095  sub     edi, ecx
1000d097  and     ebp, 0xf8
1000d09d  mov     dword ptr [0x1019431c], edi
1000d0a3  imul    ebp, edi
1000d0a6  shr     ebx, 0x13
1000d0a9  mov     edi, eax
1000d0ab  imul    ebx, ecx
1000d0ae  shr     edi, 4
1000d0b1  and     edi, 0xf
1000d0b4  and     eax, 0xf
1000d0b7  imul    edi, dword ptr [0x1019430c]
1000d0be  imul    eax, dword ptr [0x10194308]
1000d0c5  add     ebx, ebp
1000d0c7  mov     ebp, edx
1000d0c9  sar     ebp, 2
1000d0cc  shr     edi, 0x13
1000d0cf  and     ebp, 0xf8
1000d0d5  imul    edi, ecx
1000d0d8  imul    ebp, dword ptr [0x1019431c]
1000d0df  and     edx, 0x1f
1000d0e2  add     edi, ebp
1000d0e4  shr     eax, 0x13
1000d0e7  shl     edx, 3
1000d0ea  imul    eax, ecx
1000d0ed  imul    edx, dword ptr [0x1019431c]
1000d0f4  shl     ebx, 3
1000d0f7  and     ebx, 0xfc1f
1000d0fd  add     eax, edx
1000d0ff  mov     edx, dword ptr [esp + 0x2c]
1000d103  mov     dword ptr [0x10194304], ecx
1000d109  sar     edi, 2
1000d10c  or      ebx, edi
1000d10e  mov     edi, dword ptr [esp + 0x18]
1000d112  and     ebx, 0xffe0
1000d118  mov     ecx, dword ptr [esp + 0x30]
1000d11c  sar     eax, 7
1000d11f  or      ebx, eax
1000d121  add     edi, edx
1000d123  mov     edx, dword ptr [esp + 0x50]
1000d127  mov     word ptr [esi], bx
1000d12a  mov     eax, dword ptr [0x10194310]
1000d12f  mov     ebx, dword ptr [esp + 0x1c]
1000d133  mov     ebp, dword ptr [0x1019430c]
1000d139  add     eax, edx
1000d13b  mov     dword ptr [0x10194310], eax
1000d140  mov     eax, dword ptr [esp + 0x54]
1000d144  add     esi, 2
1000d147  add     ebx, ecx
1000d149  mov     ecx, dword ptr [esp + 0x58]
1000d14d  add     ebp, eax
1000d14f  mov     dword ptr [esp + 0x18], edi
1000d153  mov     dword ptr [esp + 0x1c], ebx
1000d157  mov     dword ptr [0x1019430c], ebp
1000d15d  mov     edx, dword ptr [0x10194308]
1000d163  mov     ebp, dword ptr [esp + 0x20]
1000d167  mov     eax, dword ptr [esp + 0x38]
1000d16b  add     edx, ecx
1000d16d  mov     ecx, dword ptr [esp + 0x34]
1000d171  mov     dword ptr [0x10194308], edx
1000d177  add     ebp, ecx
1000d179  dec     eax
1000d17a  mov     dword ptr [esp + 0x20], ebp
1000d17e  mov     dword ptr [esp + 0x38], eax
1000d182  jne     0x1000d03d
1000d188  mov     eax, dword ptr [esp + 0x24]
1000d18c  cmp     dword ptr [esp + 0x10], eax
1000d190  jg      0x1000cf99
1000d196  mov     ecx, dword ptr [0x10194708]
1000d19c  mov     edx, dword ptr [esp + 0x10]
1000d1a0  test    edx, edx
1000d1a2  jle     0x1000d3b1
1000d1a8  mov     eax, dword ptr [0x101943a4]
1000d1ad  imul    eax, edx
1000d1b0  add     ecx, eax
1000d1b2  or      eax, 0xffffffff
1000d1b5  mov     dword ptr [0x10194708], ecx
1000d1bb  or      ch, 1
1000d1be  sar     ecx, 8
1000d1c1  xor     edx, edx
1000d1c3  div     ecx
1000d1c5  mov     edx, dword ptr [0x101943a8]
1000d1cb  mov     ecx, dword ptr [0x10194710]
1000d1d1  imul    edx, dword ptr [esp + 0x10]
1000d1d6  add     ecx, edx
1000d1d8  mov     edx, dword ptr [esp + 0x10]
1000d1dc  mov     dword ptr [0x10194710], ecx
1000d1e2  sar     ecx, 0x10
1000d1e5  mov     edx, dword ptr [edx*4 + 0x101944f4]
1000d1ec  mov     dword ptr [esp + 0x64], edx
1000d1f0  shr     eax, 2
1000d1f3  imul    ecx, eax
1000d1f6  mov     dword ptr [0x10194704], ecx
1000d1fc  sub     ecx, edi
1000d1fe  sar     ecx, 0xc
1000d201  imul    ecx, edx
1000d204  mov     edx, dword ptr [0x101943ac]
1000d20a  imul    edx, dword ptr [esp + 0x10]
1000d20f  sar     ecx, 4
1000d212  mov     dword ptr [esp + 0x2c], ecx
1000d216  mov     ecx, dword ptr [0x10194714]
1000d21c  add     ecx, edx
1000d21e  mov     edx, dword ptr [esp + 0x64]
1000d222  mov     dword ptr [0x10194714], ecx
1000d228  sar     ecx, 0x10
1000d22b  imul    ecx, eax
1000d22e  sar     eax, 4
1000d231  imul    eax, dword ptr [esp + 0x3c]
1000d236  mov     dword ptr [0x1019470c], ecx
1000d23c  sub     ecx, ebx
1000d23e  sub     eax, ebp
1000d240  sar     ecx, 0xc
1000d243  sar     eax, 0xc
1000d246  imul    ecx, edx
1000d249  imul    eax, edx
1000d24c  sar     ecx, 4
1000d24f  sar     eax, 4
1000d252  mov     dword ptr [esp + 0x34], eax
1000d256  mov     eax, dword ptr [esp + 0x10]
1000d25a  mov     dword ptr [esp + 0x30], ecx
1000d25e  test    eax, eax
1000d260  jle     0x1000d3b1
1000d266  mov     dword ptr [esp + 0x3c], eax
1000d26a  mov     ecx, dword ptr [esp + 0x40]
1000d26e  mov     eax, dword ptr [esp + 0x28]
1000d272  sar     ebx, 0x10
1000d275  and     ebx, ecx
1000d277  mov     ecx, dword ptr [esp + 0x44]
1000d27b  sar     ebp, 0x10
1000d27e  shl     ebx, cl
1000d280  mov     ecx, dword ptr [esp + 0x48]
1000d284  mov     word ptr [eax], bp
1000d287  sar     edi, 0x10
1000d28a  add     eax, 2
1000d28d  and     edi, ecx
1000d28f  mov     ecx, dword ptr [esp + 0x4c]
1000d293  mov     dword ptr [esp + 0x28], eax
1000d297  add     ebx, edi
1000d299  xor     eax, eax
1000d29b  xor     edx, edx
1000d29d  mov     ax, word ptr [ecx + ebx*2]
1000d2a1  mov     dx, word ptr [esi]
1000d2a4  mov     ebx, eax
1000d2a6  mov     edi, eax
1000d2a8  shr     ebx, 8
1000d2ab  and     ebx, 0xf
1000d2ae  mov     ebp, edx
1000d2b0  imul    ebx, dword ptr [0x10194310]
1000d2b7  shr     edi, 0xc
1000d2ba  mov     ecx, 0x10
1000d2bf  mov     dword ptr [0x10194304], edi
1000d2c5  sar     ebp, 7
1000d2c8  sub     ecx, edi
1000d2ca  and     ebp, 0xf8
1000d2d0  shr     ebx, 0x13
1000d2d3  imul    ebp, ecx
1000d2d6  imul    ebx, edi
1000d2d9  add     ebx, ebp
1000d2db  mov     ebp, eax
1000d2dd  shr     ebp, 4
1000d2e0  and     ebp, 0xf
1000d2e3  and     eax, 0xf
1000d2e6  imul    ebp, dword ptr [0x1019430c]
1000d2ed  imul    eax, dword ptr [0x10194308]
1000d2f4  shr     ebp, 0x13
1000d2f7  imul    ebp, edi
1000d2fa  mov     edi, edx
1000d2fc  and     edx, 0x1f
1000d2ff  sar     edi, 2
1000d302  and     edi, 0xf8
1000d308  mov     dword ptr [0x1019431c], ecx
1000d30e  imul    edi, ecx
1000d311  shr     eax, 0x13
1000d314  imul    eax, dword ptr [0x10194304]
1000d31b  shl     edx, 3
1000d31e  imul    edx, ecx
1000d321  shl     ebx, 3
1000d324  add     ebp, edi
1000d326  mov     edi, dword ptr [esp + 0x18]
1000d32a  and     ebx, 0xfc1f
1000d330  add     eax, edx
1000d332  mov     edx, dword ptr [esp + 0x2c]
1000d336  mov     ecx, dword ptr [esp + 0x30]
1000d33a  sar     ebp, 2
1000d33d  or      ebx, ebp
1000d33f  add     edi, edx
1000d341  mov     edx, dword ptr [esp + 0x50]
1000d345  and     ebx, 0xffe0
1000d34b  sar     eax, 7
1000d34e  or      ebx, eax
1000d350  mov     dword ptr [esp + 0x18], edi
1000d354  mov     word ptr [esi], bx
1000d357  mov     eax, dword ptr [0x10194310]
1000d35c  mov     ebx, dword ptr [esp + 0x1c]
1000d360  mov     ebp, dword ptr [0x1019430c]
1000d366  add     eax, edx
1000d368  add     esi, 2
1000d36b  mov     dword ptr [0x10194310], eax
1000d370  mov     eax, dword ptr [esp + 0x54]
1000d374  add     ebx, ecx
1000d376  mov     ecx, dword ptr [esp + 0x58]
1000d37a  add     ebp, eax
1000d37c  mov     dword ptr [esp + 0x1c], ebx
1000d380  mov     dword ptr [0x1019430c], ebp
1000d386  mov     edx, dword ptr [0x10194308]
1000d38c  mov     ebp, dword ptr [esp + 0x20]
1000d390  mov     eax, dword ptr [esp + 0x3c]
1000d394  add     edx, ecx
1000d396  mov     ecx, dword ptr [esp + 0x34]
1000d39a  mov     dword ptr [0x10194308], edx
1000d3a0  add     ebp, ecx
1000d3a2  dec     eax
1000d3a3  mov     dword ptr [esp + 0x20], ebp
1000d3a7  mov     dword ptr [esp + 0x3c], eax
1000d3ab  jne     0x1000d26a
1000d3b1  pop     edi
1000d3b2  pop     esi
1000d3b3  pop     ebp
1000d3b4  pop     ebx
1000d3b5  add     esp, 0x58
1000d3b8  ret     

; ---- Rop20_565  0x1000d3c0, 1399 bytes
1000d3c0  sub     esp, 0x58
1000d3c3  mov     ecx, dword ptr [0x10194384]
1000d3c9  mov     edx, dword ptr [0x101944b4]
1000d3cf  mov     dword ptr [esp + 4], ecx
1000d3d3  mov     ecx, dword ptr [0x101944b8]
1000d3d9  mov     eax, dword ptr [0x10194380]
1000d3de  mov     dword ptr [esp + 0x30], ecx
1000d3e2  mov     ecx, dword ptr [0x101944ac]
1000d3e8  mov     dword ptr [esp + 0x38], edx
1000d3ec  mov     edx, dword ptr [0x101944a0]
1000d3f2  mov     dword ptr [esp + 0x34], ecx
1000d3f6  mov     ecx, dword ptr [0x101943b0]
1000d3fc  mov     dword ptr [esp + 0x3c], edx
1000d400  mov     edx, dword ptr [0x101944e4]
1000d406  mov     dword ptr [esp + 0x40], ecx
1000d40a  mov     ecx, dword ptr [0x101943b8]
1000d410  push    ebx
1000d411  mov     dword ptr [esp + 0x4c], ecx
1000d415  mov     ecx, dword ptr [0x10194388]
1000d41b  push    ebp
1000d41c  mov     ebp, dword ptr [0x101943c0]
1000d422  mov     dword ptr [esp + 0x1c], eax
1000d426  mov     eax, dword ptr [0x101944b0]
1000d42b  mov     dword ptr [esp + 0x20], edx
1000d42f  mov     edx, dword ptr [0x101943b4]
1000d435  push    esi
1000d436  mov     esi, dword ptr [0x1019449c]
1000d43c  test    ecx, ecx
1000d43e  push    edi
1000d43f  mov     dword ptr [esp + 0x10], eax
1000d443  mov     dword ptr [esp + 0x3c], ebp
1000d447  mov     dword ptr [esp + 0x54], edx
1000d44b  je      0x1000d48e
1000d44d  mov     edx, dword ptr [0x101943a8]
1000d453  mov     edi, dword ptr [0x10194710]
1000d459  mov     ebx, dword ptr [0x10194714]
1000d45f  mov     ecx, dword ptr [0x101943ac]
1000d465  mov     ebp, dword ptr [0x10194708]
1000d46b  mov     dword ptr [esp + 0x2c], edx
1000d46f  mov     edx, dword ptr [0x101943a4]
1000d475  mov     dword ptr [esp + 0x18], edi
1000d479  mov     dword ptr [esp + 0x1c], ebx
1000d47d  mov     dword ptr [esp + 0x30], ecx
1000d481  mov     dword ptr [esp + 0x20], ebp
1000d485  mov     dword ptr [esp + 0x34], edx
1000d489  jmp     0x1000d7dd
1000d48e  mov     ecx, dword ptr [0x10194708]
1000d494  or      eax, 0xffffffff
1000d497  mov     edi, ecx
1000d499  xor     edx, edx
1000d49b  or      edi, 0x100
1000d4a1  mov     ebx, dword ptr [0x10194714]
1000d4a7  sar     edi, 8
1000d4aa  div     edi
1000d4ac  mov     edi, dword ptr [0x10194710]
1000d4b2  mov     edx, dword ptr [esp + 0x10]
1000d4b6  sar     edi, 0x10
1000d4b9  sar     ebx, 0x10
1000d4bc  shr     eax, 2
1000d4bf  imul    edi, eax
1000d4c2  imul    ebx, eax
1000d4c5  sar     eax, 4
1000d4c8  imul    eax, ebp
1000d4cb  mov     ebp, eax
1000d4cd  mov     eax, dword ptr [esp + 0x24]
1000d4d1  cmp     edx, eax
1000d4d3  mov     dword ptr [0x10194704], edi
1000d4d9  mov     dword ptr [0x1019470c], ebx
1000d4df  mov     dword ptr [esp + 0x18], edi
1000d4e3  mov     dword ptr [esp + 0x1c], ebx
1000d4e7  mov     dword ptr [esp + 0x20], ebp
1000d4eb  jle     0x1000d71f
1000d4f1  mov     ecx, dword ptr [esp + 0x14]
1000d4f5  mov     eax, dword ptr [0x101943a8]
1000d4fa  mov     edx, dword ptr [0x101943a4]
1000d500  shl     eax, cl
1000d502  shl     edx, cl
1000d504  mov     dword ptr [esp + 0x60], eax
1000d508  mov     eax, dword ptr [0x101943ac]
1000d50d  shl     eax, cl
1000d50f  mov     dword ptr [esp + 0x5c], edx
1000d513  mov     dword ptr [esp + 0x64], eax
1000d517  jmp     0x1000d51d
1000d519  mov     edx, dword ptr [esp + 0x5c]
1000d51d  mov     eax, dword ptr [0x10194708]
1000d522  add     eax, edx
1000d524  xor     edx, edx
1000d526  mov     ecx, eax
1000d528  mov     dword ptr [0x10194708], eax
1000d52d  or      ch, 1
1000d530  or      eax, 0xffffffff
1000d533  sar     ecx, 8
1000d536  div     ecx
1000d538  mov     edx, dword ptr [esp + 0x24]
1000d53c  mov     ecx, dword ptr [esp + 0x10]
1000d540  sub     ecx, edx
1000d542  mov     edx, dword ptr [0x10194710]
1000d548  mov     dword ptr [esp + 0x10], ecx
1000d54c  mov     ecx, dword ptr [esp + 0x60]
1000d550  add     edx, ecx
1000d552  mov     ecx, dword ptr [esp + 0x14]
1000d556  mov     dword ptr [0x10194710], edx
1000d55c  sar     edx, 0x10
1000d55f  shr     eax, 2
1000d562  imul    edx, eax
1000d565  mov     dword ptr [0x10194704], edx
1000d56b  sub     edx, edi
1000d56d  sar     edx, cl
1000d56f  mov     ecx, dword ptr [esp + 0x64]
1000d573  mov     dword ptr [esp + 0x2c], edx
1000d577  mov     edx, dword ptr [0x10194714]
1000d57d  add     edx, ecx
1000d57f  mov     ecx, dword ptr [esp + 0x14]
1000d583  mov     dword ptr [0x10194714], edx
1000d589  sar     edx, 0x10
1000d58c  imul    edx, eax
1000d58f  sar     eax, 4
1000d592  imul    eax, dword ptr [esp + 0x3c]
1000d597  sub     eax, ebp
1000d599  mov     dword ptr [0x1019470c], edx
1000d59f  sar     eax, cl
1000d5a1  sub     edx, ebx
1000d5a3  sar     edx, cl
1000d5a5  mov     dword ptr [esp + 0x34], eax
1000d5a9  mov     eax, dword ptr [esp + 0x24]
1000d5ad  test    eax, eax
1000d5af  mov     dword ptr [esp + 0x30], edx
1000d5b3  jle     0x1000d70b
1000d5b9  mov     dword ptr [esp + 0x38], eax
1000d5bd  mov     ecx, dword ptr [esp + 0x40]
1000d5c1  mov     eax, dword ptr [esp + 0x28]
1000d5c5  sar     ebx, 0x10
1000d5c8  and     ebx, ecx
1000d5ca  mov     ecx, dword ptr [esp + 0x44]
1000d5ce  sar     ebp, 0x10
1000d5d1  shl     ebx, cl
1000d5d3  mov     ecx, dword ptr [esp + 0x48]
1000d5d7  mov     word ptr [eax], bp
1000d5da  sar     edi, 0x10
1000d5dd  add     eax, 2
1000d5e0  and     edi, ecx
1000d5e2  mov     ecx, dword ptr [esp + 0x4c]
1000d5e6  mov     dword ptr [esp + 0x28], eax
1000d5ea  add     ebx, edi
1000d5ec  xor     eax, eax
1000d5ee  xor     edx, edx
1000d5f0  mov     edi, 0x10
1000d5f5  mov     ax, word ptr [ecx + ebx*2]
1000d5f9  mov     dx, word ptr [esi]
1000d5fc  mov     ebx, eax
1000d5fe  mov     ecx, eax
1000d600  shr     ebx, 8
1000d603  and     ebx, 0xf
1000d606  mov     ebp, edx
1000d608  imul    ebx, dword ptr [0x10194310]
1000d60f  shr     ecx, 0xc
1000d612  sar     ebp, 8
1000d615  sub     edi, ecx
1000d617  and     ebp, 0xf8
1000d61d  mov     dword ptr [0x1019431c], edi
1000d623  imul    ebp, edi
1000d626  shr     ebx, 0x13
1000d629  mov     edi, eax
1000d62b  imul    ebx, ecx
1000d62e  shr     edi, 4
1000d631  and     edi, 0xf
1000d634  and     eax, 0xf
1000d637  imul    edi, dword ptr [0x1019430c]
1000d63e  imul    eax, dword ptr [0x10194308]
1000d645  add     ebx, ebp
1000d647  mov     ebp, edx
1000d649  sar     ebp, 3
1000d64c  shr     edi, 0x13
1000d64f  and     ebp, 0xfc
1000d655  imul    edi, ecx
1000d658  imul    ebp, dword ptr [0x1019431c]
1000d65f  and     edx, 0x1f
1000d662  add     edi, ebp
1000d664  shr     eax, 0x13
1000d667  shl     edx, 3
1000d66a  imul    eax, ecx
1000d66d  imul    edx, dword ptr [0x1019431c]
1000d674  shl     ebx, 4
1000d677  and     ebx, 0xf81f
1000d67d  add     eax, edx
1000d67f  mov     edx, dword ptr [esp + 0x2c]
1000d683  mov     dword ptr [0x10194304], ecx
1000d689  sar     edi, 1
1000d68b  or      ebx, edi
1000d68d  mov     edi, dword ptr [esp + 0x18]
1000d691  and     ebx, 0xffe0
1000d697  mov     ecx, dword ptr [esp + 0x30]
1000d69b  sar     eax, 7
1000d69e  or      ebx, eax
1000d6a0  add     edi, edx
1000d6a2  mov     edx, dword ptr [esp + 0x50]
1000d6a6  mov     word ptr [esi], bx
1000d6a9  mov     eax, dword ptr [0x10194310]
1000d6ae  mov     ebx, dword ptr [esp + 0x1c]
1000d6b2  mov     ebp, dword ptr [0x1019430c]
1000d6b8  add     eax, edx
1000d6ba  mov     dword ptr [0x10194310], eax
1000d6bf  mov     eax, dword ptr [esp + 0x54]
1000d6c3  add     esi, 2
1000d6c6  add     ebx, ecx
1000d6c8  mov     ecx, dword ptr [esp + 0x58]
1000d6cc  add     ebp, eax
1000d6ce  mov     dword ptr [esp + 0x18], edi
1000d6d2  mov     dword ptr [esp + 0x1c], ebx
1000d6d6  mov     dword ptr [0x1019430c], ebp
1000d6dc  mov     edx, dword ptr [0x10194308]
1000d6e2  mov     ebp, dword ptr [esp + 0x20]
1000d6e6  mov     eax, dword ptr [esp + 0x38]
1000d6ea  add     edx, ecx
1000d6ec  mov     ecx, dword ptr [esp + 0x34]
1000d6f0  mov     dword ptr [0x10194308], edx
1000d6f6  add     ebp, ecx
1000d6f8  dec     eax
1000d6f9  mov     dword ptr [esp + 0x20], ebp
1000d6fd  mov     dword ptr [esp + 0x38], eax
1000d701  jne     0x1000d5bd
1000d707  mov     eax, dword ptr [esp + 0x24]
1000d70b  cmp     dword ptr [esp + 0x10], eax
1000d70f  jg      0x1000d519
1000d715  mov     ecx, dword ptr [0x10194708]
1000d71b  mov     edx, dword ptr [esp + 0x10]
1000d71f  test    edx, edx
1000d721  jle     0x1000d92f
1000d727  mov     eax, dword ptr [0x101943a4]
1000d72c  imul    eax, edx
1000d72f  add     ecx, eax
1000d731  or      eax, 0xffffffff
1000d734  mov     dword ptr [0x10194708], ecx
1000d73a  or      ch, 1
1000d73d  sar     ecx, 8
1000d740  xor     edx, edx
1000d742  div     ecx
1000d744  mov     edx, dword ptr [0x101943a8]
1000d74a  mov     ecx, dword ptr [0x10194710]
1000d750  imul    edx, dword ptr [esp + 0x10]
1000d755  add     ecx, edx
1000d757  mov     edx, dword ptr [esp + 0x10]
1000d75b  mov     dword ptr [0x10194710], ecx
1000d761  sar     ecx, 0x10
1000d764  mov     edx, dword ptr [edx*4 + 0x101944f4]
1000d76b  mov     dword ptr [esp + 0x64], edx
1000d76f  shr     eax, 2
1000d772  imul    ecx, eax
1000d775  mov     dword ptr [0x10194704], ecx
1000d77b  sub     ecx, edi
1000d77d  sar     ecx, 0xc
1000d780  imul    ecx, edx
1000d783  mov     edx, dword ptr [0x101943ac]
1000d789  imul    edx, dword ptr [esp + 0x10]
1000d78e  sar     ecx, 4
1000d791  mov     dword ptr [esp + 0x2c], ecx
1000d795  mov     ecx, dword ptr [0x10194714]
1000d79b  add     ecx, edx
1000d79d  mov     edx, dword ptr [esp + 0x64]
1000d7a1  mov     dword ptr [0x10194714], ecx
1000d7a7  sar     ecx, 0x10
1000d7aa  imul    ecx, eax
1000d7ad  sar     eax, 4
1000d7b0  imul    eax, dword ptr [esp + 0x3c]
1000d7b5  mov     dword ptr [0x1019470c], ecx
1000d7bb  sub     ecx, ebx
1000d7bd  sub     eax, ebp
1000d7bf  sar     ecx, 0xc
1000d7c2  sar     eax, 0xc
1000d7c5  imul    ecx, edx
1000d7c8  imul    eax, edx
1000d7cb  sar     ecx, 4
1000d7ce  sar     eax, 4
1000d7d1  mov     dword ptr [esp + 0x34], eax
1000d7d5  mov     eax, dword ptr [esp + 0x10]
1000d7d9  mov     dword ptr [esp + 0x30], ecx
1000d7dd  test    eax, eax
1000d7df  jle     0x1000d92f
1000d7e5  mov     dword ptr [esp + 0x3c], eax
1000d7e9  mov     ecx, dword ptr [esp + 0x40]
1000d7ed  mov     eax, dword ptr [esp + 0x28]
1000d7f1  sar     ebx, 0x10
1000d7f4  and     ebx, ecx
1000d7f6  mov     ecx, dword ptr [esp + 0x44]
1000d7fa  sar     ebp, 0x10
1000d7fd  shl     ebx, cl
1000d7ff  mov     ecx, dword ptr [esp + 0x48]
1000d803  mov     word ptr [eax], bp
1000d806  sar     edi, 0x10
1000d809  add     eax, 2
1000d80c  and     edi, ecx
1000d80e  mov     ecx, dword ptr [esp + 0x4c]
1000d812  mov     dword ptr [esp + 0x28], eax
1000d816  add     ebx, edi
1000d818  xor     eax, eax
1000d81a  xor     edx, edx
1000d81c  mov     ax, word ptr [ecx + ebx*2]
1000d820  mov     dx, word ptr [esi]
1000d823  mov     ebx, eax
1000d825  mov     edi, eax
1000d827  shr     ebx, 8
1000d82a  and     ebx, 0xf
1000d82d  mov     ebp, edx
1000d82f  imul    ebx, dword ptr [0x10194310]
1000d836  shr     edi, 0xc
1000d839  mov     ecx, 0x10
1000d83e  mov     dword ptr [0x10194304], edi
1000d844  sar     ebp, 8
1000d847  sub     ecx, edi
1000d849  and     ebp, 0xf8
1000d84f  shr     ebx, 0x13
1000d852  imul    ebp, ecx
1000d855  imul    ebx, edi
1000d858  add     ebx, ebp
1000d85a  mov     ebp, eax
1000d85c  shr     ebp, 4
1000d85f  and     ebp, 0xf
1000d862  and     eax, 0xf
1000d865  imul    ebp, dword ptr [0x1019430c]
1000d86c  imul    eax, dword ptr [0x10194308]
1000d873  shr     ebp, 0x13
1000d876  imul    ebp, edi
1000d879  mov     edi, edx
1000d87b  and     edx, 0x1f
1000d87e  sar     edi, 3
1000d881  and     edi, 0xfc
1000d887  mov     dword ptr [0x1019431c], ecx
1000d88d  imul    edi, ecx
1000d890  shr     eax, 0x13
1000d893  imul    eax, dword ptr [0x10194304]
1000d89a  shl     edx, 3
1000d89d  imul    edx, ecx
1000d8a0  shl     ebx, 4
1000d8a3  add     ebp, edi
1000d8a5  mov     edi, dword ptr [esp + 0x18]
1000d8a9  and     ebx, 0xf81f
1000d8af  add     eax, edx
1000d8b1  mov     edx, dword ptr [esp + 0x2c]
1000d8b5  mov     ecx, dword ptr [esp + 0x30]
1000d8b9  sar     ebp, 1
1000d8bb  or      ebx, ebp
1000d8bd  add     edi, edx
1000d8bf  mov     edx, dword ptr [esp + 0x50]
1000d8c3  and     ebx, 0xffe0
1000d8c9  sar     eax, 7
1000d8cc  or      ebx, eax
1000d8ce  mov     dword ptr [esp + 0x18], edi
1000d8d2  mov     word ptr [esi], bx
1000d8d5  mov     eax, dword ptr [0x10194310]
1000d8da  mov     ebx, dword ptr [esp + 0x1c]
1000d8de  mov     ebp, dword ptr [0x1019430c]
1000d8e4  add     eax, edx
1000d8e6  add     esi, 2
1000d8e9  mov     dword ptr [0x10194310], eax
1000d8ee  mov     eax, dword ptr [esp + 0x54]
1000d8f2  add     ebx, ecx
1000d8f4  mov     ecx, dword ptr [esp + 0x58]
1000d8f8  add     ebp, eax
1000d8fa  mov     dword ptr [esp + 0x1c], ebx
1000d8fe  mov     dword ptr [0x1019430c], ebp
1000d904  mov     edx, dword ptr [0x10194308]
1000d90a  mov     ebp, dword ptr [esp + 0x20]
1000d90e  mov     eax, dword ptr [esp + 0x3c]
1000d912  add     edx, ecx
1000d914  mov     ecx, dword ptr [esp + 0x34]
1000d918  mov     dword ptr [0x10194308], edx
1000d91e  add     ebp, ecx
1000d920  dec     eax
1000d921  mov     dword ptr [esp + 0x20], ebp
1000d925  mov     dword ptr [esp + 0x3c], eax
1000d929  jne     0x1000d7e9
1000d92f  pop     edi
1000d930  pop     esi
1000d931  pop     ebp
1000d932  pop     ebx
1000d933  add     esp, 0x58
1000d936  ret     

; ---- Rop21_555  0x1000d940, 1446 bytes
1000d940  sub     esp, 0x58
1000d943  mov     ecx, dword ptr [0x10194384]
1000d949  mov     edx, dword ptr [0x101944b4]
1000d94f  mov     dword ptr [esp + 8], ecx
1000d953  mov     ecx, dword ptr [0x101944b8]
1000d959  mov     eax, dword ptr [0x10194380]
1000d95e  mov     dword ptr [esp + 0x30], ecx
1000d962  mov     ecx, dword ptr [0x101944ac]
1000d968  mov     dword ptr [esp + 0x38], edx
1000d96c  mov     edx, dword ptr [0x101944a0]
1000d972  mov     dword ptr [esp + 0x34], ecx
1000d976  mov     ecx, dword ptr [0x101943b0]
1000d97c  mov     dword ptr [esp + 0x3c], edx
1000d980  mov     edx, dword ptr [0x101943c0]
1000d986  mov     dword ptr [esp + 0x40], ecx
1000d98a  mov     ecx, dword ptr [0x101943b8]
1000d990  push    ebx
1000d991  mov     dword ptr [esp + 0x4c], ecx
1000d995  mov     ecx, dword ptr [0x10194388]
1000d99b  push    ebp
1000d99c  mov     ebp, dword ptr [0x101944e4]
1000d9a2  mov     dword ptr [esp + 0x1c], eax
1000d9a6  mov     eax, dword ptr [0x101944b0]
1000d9ab  mov     dword ptr [esp + 0x2c], edx
1000d9af  mov     edx, dword ptr [0x101943b4]
1000d9b5  push    esi
1000d9b6  push    edi
1000d9b7  mov     edi, dword ptr [0x1019449c]
1000d9bd  mov     dword ptr [esp + 0x10], eax
1000d9c1  test    ecx, ecx
1000d9c3  mov     dword ptr [esp + 0x54], edx
1000d9c7  je      0x1000da0a
1000d9c9  mov     edx, dword ptr [0x101943a8]
1000d9cf  mov     ecx, dword ptr [0x101943ac]
1000d9d5  mov     esi, dword ptr [0x10194710]
1000d9db  mov     ebx, dword ptr [0x10194714]
1000d9e1  mov     dword ptr [esp + 0x28], edx
1000d9e5  mov     edx, dword ptr [0x10194708]
1000d9eb  mov     dword ptr [esp + 0x2c], ecx
1000d9ef  mov     ecx, dword ptr [0x101943a4]
1000d9f5  mov     dword ptr [esp + 0x1c], esi
1000d9f9  mov     dword ptr [esp + 0x20], ebx
1000d9fd  mov     dword ptr [esp + 0x14], edx
1000da01  mov     dword ptr [esp + 0x30], ecx
1000da05  jmp     0x1000dd76
1000da0a  mov     ecx, dword ptr [0x10194708]
1000da10  or      eax, 0xffffffff
1000da13  mov     esi, ecx
1000da15  xor     edx, edx
1000da17  or      esi, 0x100
1000da1d  mov     ebx, dword ptr [0x10194714]
1000da23  sar     esi, 8
1000da26  div     esi
1000da28  mov     esi, dword ptr [0x10194710]
1000da2e  mov     edx, dword ptr [esp + 0x10]
1000da32  sar     esi, 0x10
1000da35  sar     ebx, 0x10
1000da38  shr     eax, 2
1000da3b  imul    esi, eax
1000da3e  imul    ebx, eax
1000da41  sar     eax, 4
1000da44  imul    eax, dword ptr [esp + 0x34]
1000da49  mov     dword ptr [esp + 0x14], eax
1000da4d  mov     eax, dword ptr [esp + 0x24]
1000da51  cmp     edx, eax
1000da53  mov     dword ptr [0x10194704], esi
1000da59  mov     dword ptr [0x1019470c], ebx
1000da5f  mov     dword ptr [esp + 0x1c], esi
1000da63  mov     dword ptr [esp + 0x20], ebx
1000da67  jle     0x1000dcb3
1000da6d  mov     ecx, dword ptr [esp + 0x18]
1000da71  mov     eax, dword ptr [0x101943a8]
1000da76  mov     edx, dword ptr [0x101943a4]
1000da7c  shl     eax, cl
1000da7e  shl     edx, cl
1000da80  mov     dword ptr [esp + 0x60], eax
1000da84  mov     eax, dword ptr [0x101943ac]
1000da89  shl     eax, cl
1000da8b  mov     dword ptr [esp + 0x5c], edx
1000da8f  mov     dword ptr [esp + 0x64], eax
1000da93  jmp     0x1000da99
1000da95  mov     edx, dword ptr [esp + 0x5c]
1000da99  mov     eax, dword ptr [0x10194708]
1000da9e  add     eax, edx
1000daa0  xor     edx, edx
1000daa2  mov     ecx, eax
1000daa4  mov     dword ptr [0x10194708], eax
1000daa9  or      ch, 1
1000daac  or      eax, 0xffffffff
1000daaf  sar     ecx, 8
1000dab2  div     ecx
1000dab4  mov     edx, dword ptr [esp + 0x24]
1000dab8  mov     ecx, dword ptr [esp + 0x10]
1000dabc  sub     ecx, edx
1000dabe  mov     edx, dword ptr [0x10194710]
1000dac4  mov     dword ptr [esp + 0x10], ecx
1000dac8  mov     ecx, dword ptr [esp + 0x60]
1000dacc  add     edx, ecx
1000dace  mov     ecx, dword ptr [esp + 0x18]
1000dad2  mov     dword ptr [0x10194710], edx
1000dad8  sar     edx, 0x10
1000dadb  shr     eax, 2
1000dade  imul    edx, eax
1000dae1  mov     dword ptr [0x10194704], edx
1000dae7  sub     edx, esi
1000dae9  sar     edx, cl
1000daeb  mov     ecx, dword ptr [esp + 0x64]
1000daef  mov     dword ptr [esp + 0x28], edx
1000daf3  mov     edx, dword ptr [0x10194714]
1000daf9  add     edx, ecx
1000dafb  mov     ecx, dword ptr [esp + 0x18]
1000daff  mov     dword ptr [0x10194714], edx
1000db05  sar     edx, 0x10
1000db08  imul    edx, eax
1000db0b  sar     eax, 4
1000db0e  imul    eax, dword ptr [esp + 0x34]
1000db13  mov     dword ptr [0x1019470c], edx
1000db19  sub     edx, ebx
1000db1b  sar     edx, cl
1000db1d  mov     dword ptr [esp + 0x2c], edx
1000db21  mov     edx, dword ptr [esp + 0x14]
1000db25  sub     eax, edx
1000db27  sar     eax, cl
1000db29  mov     dword ptr [esp + 0x30], eax
1000db2d  mov     eax, dword ptr [esp + 0x24]
1000db31  test    eax, eax
1000db33  jle     0x1000dc9f
1000db39  mov     dword ptr [esp + 0x3c], eax
1000db3d  xor     eax, eax
1000db3f  mov     ax, word ptr [ebp]
1000db43  sar     edx, 0x10
1000db46  cmp     eax, edx
1000db48  jle     0x1000dc30
1000db4e  mov     ecx, dword ptr [esp + 0x40]
1000db52  xor     eax, eax
1000db54  sar     ebx, 0x10
1000db57  and     ebx, ecx
1000db59  mov     ecx, dword ptr [esp + 0x44]
1000db5d  shl     ebx, cl
1000db5f  mov     ecx, dword ptr [esp + 0x48]
1000db63  xor     edx, edx
1000db65  sar     esi, 0x10
1000db68  and     esi, ecx
1000db6a  mov     ecx, dword ptr [esp + 0x4c]
1000db6e  add     ebx, esi
1000db70  mov     dx, word ptr [edi]
1000db73  add     ebp, 2
1000db76  mov     esi, 0x10
1000db7b  mov     ax, word ptr [ecx + ebx*2]
1000db7f  mov     dword ptr [esp + 0x38], ebp
1000db83  mov     ebx, eax
1000db85  mov     ecx, eax
1000db87  shr     ebx, 8
1000db8a  and     ebx, 0xf
1000db8d  mov     ebp, edx
1000db8f  imul    ebx, dword ptr [0x10194310]
1000db96  shr     ecx, 0xc
1000db99  sar     ebp, 7
1000db9c  sub     esi, ecx
1000db9e  and     ebp, 0xf8
1000dba4  mov     dword ptr [0x1019431c], esi
1000dbaa  imul    ebp, esi
1000dbad  shr     ebx, 0x13
1000dbb0  mov     esi, eax
1000dbb2  imul    ebx, ecx
1000dbb5  shr     esi, 4
1000dbb8  and     esi, 0xf
1000dbbb  and     eax, 0xf
1000dbbe  imul    esi, dword ptr [0x1019430c]
1000dbc5  imul    eax, dword ptr [0x10194308]
1000dbcc  add     ebx, ebp
1000dbce  mov     ebp, edx
1000dbd0  sar     ebp, 2
1000dbd3  shr     esi, 0x13
1000dbd6  and     ebp, 0xf8
1000dbdc  imul    esi, ecx
1000dbdf  imul    ebp, dword ptr [0x1019431c]
1000dbe6  and     edx, 0x1f
1000dbe9  add     esi, ebp
1000dbeb  shr     eax, 0x13
1000dbee  shl     edx, 3
1000dbf1  imul    eax, ecx
1000dbf4  imul    edx, dword ptr [0x1019431c]
1000dbfb  shl     ebx, 3
1000dbfe  and     ebx, 0xfc1f
1000dc04  mov     ebp, dword ptr [esp + 0x38]
1000dc08  sar     esi, 2
1000dc0b  or      ebx, esi
1000dc0d  mov     esi, dword ptr [esp + 0x1c]
1000dc11  add     eax, edx
1000dc13  and     ebx, 0xffe0
1000dc19  sar     eax, 7
1000dc1c  or      ebx, eax
1000dc1e  mov     dword ptr [0x10194304], ecx
1000dc24  mov     word ptr [edi], bx
1000dc27  mov     ebx, dword ptr [esp + 0x20]
1000dc2b  add     edi, 2
1000dc2e  jmp     0x1000dc36
1000dc30  add     ebp, 2
1000dc33  add     edi, 2
1000dc36  mov     edx, dword ptr [esp + 0x28]
1000dc3a  mov     eax, dword ptr [0x10194310]
1000dc3f  mov     ecx, dword ptr [esp + 0x2c]
1000dc43  add     esi, edx
1000dc45  mov     edx, dword ptr [esp + 0x50]
1000dc49  add     ebx, ecx
1000dc4b  mov     ecx, dword ptr [0x1019430c]
1000dc51  add     eax, edx
1000dc53  mov     edx, dword ptr [0x10194308]
1000dc59  mov     dword ptr [0x10194310], eax
1000dc5e  mov     eax, dword ptr [esp + 0x54]
1000dc62  mov     dword ptr [esp + 0x1c], esi
1000dc66  add     ecx, eax
1000dc68  mov     eax, dword ptr [esp + 0x3c]
1000dc6c  mov     dword ptr [0x1019430c], ecx
1000dc72  mov     ecx, dword ptr [esp + 0x58]
1000dc76  add     edx, ecx
1000dc78  mov     ecx, dword ptr [esp + 0x30]
1000dc7c  mov     dword ptr [0x10194308], edx
1000dc82  mov     edx, dword ptr [esp + 0x14]
1000dc86  add     edx, ecx
1000dc88  dec     eax
1000dc89  mov     dword ptr [esp + 0x20], ebx
1000dc8d  mov     dword ptr [esp + 0x14], edx
1000dc91  mov     dword ptr [esp + 0x3c], eax
1000dc95  jne     0x1000db3d
1000dc9b  mov     eax, dword ptr [esp + 0x24]
1000dc9f  cmp     dword ptr [esp + 0x10], eax
1000dca3  jg      0x1000da95
1000dca9  mov     ecx, dword ptr [0x10194708]
1000dcaf  mov     edx, dword ptr [esp + 0x10]
1000dcb3  test    edx, edx
1000dcb5  jle     0x1000dede
1000dcbb  mov     eax, dword ptr [0x101943a4]
1000dcc0  imul    eax, edx
1000dcc3  add     ecx, eax
1000dcc5  or      eax, 0xffffffff
1000dcc8  mov     dword ptr [0x10194708], ecx
1000dcce  or      ch, 1
1000dcd1  sar     ecx, 8
1000dcd4  xor     edx, edx
1000dcd6  div     ecx
1000dcd8  mov     edx, dword ptr [0x101943a8]
1000dcde  mov     ecx, dword ptr [0x10194710]
1000dce4  imul    edx, dword ptr [esp + 0x10]
1000dce9  add     ecx, edx
1000dceb  mov     edx, dword ptr [esp + 0x10]
1000dcef  mov     dword ptr [0x10194710], ecx
1000dcf5  sar     ecx, 0x10
1000dcf8  shr     eax, 2
1000dcfb  imul    ecx, eax
1000dcfe  mov     dword ptr [0x10194704], ecx
1000dd04  sub     ecx, esi
1000dd06  sar     ecx, 0xc
1000dd09  imul    ecx, dword ptr [edx*4 + 0x101944f4]
1000dd11  mov     edx, dword ptr [0x101943ac]
1000dd17  imul    edx, dword ptr [esp + 0x10]
1000dd1c  sar     ecx, 4
1000dd1f  mov     dword ptr [esp + 0x28], ecx
1000dd23  mov     ecx, dword ptr [0x10194714]
1000dd29  add     ecx, edx
1000dd2b  mov     edx, dword ptr [esp + 0x10]
1000dd2f  mov     dword ptr [0x10194714], ecx
1000dd35  sar     ecx, 0x10
1000dd38  imul    ecx, eax
1000dd3b  mov     edx, dword ptr [edx*4 + 0x101944f4]
1000dd42  mov     dword ptr [0x1019470c], ecx
1000dd48  sub     ecx, ebx
1000dd4a  sar     ecx, 0xc
1000dd4d  imul    ecx, edx
1000dd50  sar     eax, 4
1000dd53  imul    eax, dword ptr [esp + 0x34]
1000dd58  sar     ecx, 4
1000dd5b  mov     dword ptr [esp + 0x2c], ecx
1000dd5f  mov     ecx, dword ptr [esp + 0x14]
1000dd63  sub     eax, ecx
1000dd65  sar     eax, 0xc
1000dd68  imul    eax, edx
1000dd6b  sar     eax, 4
1000dd6e  mov     dword ptr [esp + 0x30], eax
1000dd72  mov     eax, dword ptr [esp + 0x10]
1000dd76  test    eax, eax
1000dd78  jle     0x1000dede
1000dd7e  mov     dword ptr [esp + 0x3c], eax
1000dd82  mov     eax, dword ptr [esp + 0x14]
1000dd86  xor     ecx, ecx
1000dd88  mov     cx, word ptr [ebp]
1000dd8c  sar     eax, 0x10
1000dd8f  cmp     ecx, eax
1000dd91  jle     0x1000de75
1000dd97  mov     ecx, dword ptr [esp + 0x40]
1000dd9b  xor     eax, eax
1000dd9d  sar     ebx, 0x10
1000dda0  and     ebx, ecx
1000dda2  mov     ecx, dword ptr [esp + 0x44]
1000dda6  shl     ebx, cl
1000dda8  mov     ecx, dword ptr [esp + 0x48]
1000ddac  xor     edx, edx
1000ddae  sar     esi, 0x10
1000ddb1  and     esi, ecx
1000ddb3  mov     ecx, dword ptr [esp + 0x4c]
1000ddb7  add     ebx, esi
1000ddb9  mov     dx, word ptr [edi]
1000ddbc  add     ebp, 2
1000ddbf  mov     esi, 0x10
1000ddc4  mov     ax, word ptr [ecx + ebx*2]
1000ddc8  mov     dword ptr [esp + 0x38], ebp
1000ddcc  mov     ebx, eax
1000ddce  mov     ecx, eax
1000ddd0  shr     ebx, 8
1000ddd3  and     ebx, 0xf
1000ddd6  mov     ebp, edx
1000ddd8  imul    ebx, dword ptr [0x10194310]
1000dddf  shr     ecx, 0xc
1000dde2  sar     ebp, 7
1000dde5  sub     esi, ecx
1000dde7  and     ebp, 0xf8
1000dded  shr     ebx, 0x13
1000ddf0  imul    ebp, esi
1000ddf3  imul    ebx, ecx
1000ddf6  add     ebx, ebp
1000ddf8  mov     ebp, eax
1000ddfa  shr     ebp, 4
1000ddfd  and     ebp, 0xf
1000de00  and     eax, 0xf
1000de03  imul    ebp, dword ptr [0x1019430c]
1000de0a  imul    eax, dword ptr [0x10194308]
1000de11  shr     ebp, 0x13
1000de14  mov     dword ptr [0x10194304], ecx
1000de1a  imul    ebp, ecx
1000de1d  mov     ecx, edx
1000de1f  and     edx, 0x1f
1000de22  sar     ecx, 2
1000de25  and     ecx, 0xf8
1000de2b  mov     dword ptr [0x1019431c], esi
1000de31  imul    ecx, esi
1000de34  shr     eax, 0x13
1000de37  imul    eax, dword ptr [0x10194304]
1000de3e  shl     edx, 3
1000de41  imul    edx, esi
1000de44  shl     ebx, 3
1000de47  add     ebp, ecx
1000de49  and     ebx, 0xfc1f
1000de4f  sar     ebp, 2
1000de52  mov     esi, dword ptr [esp + 0x1c]
1000de56  or      ebx, ebp
1000de58  mov     ebp, dword ptr [esp + 0x38]
1000de5c  add     eax, edx
1000de5e  and     ebx, 0xffe0
1000de64  sar     eax, 7
1000de67  or      ebx, eax
1000de69  mov     word ptr [edi], bx
1000de6c  mov     ebx, dword ptr [esp + 0x20]
1000de70  add     edi, 2
1000de73  jmp     0x1000de7b
1000de75  add     ebp, 2
1000de78  add     edi, 2
1000de7b  mov     edx, dword ptr [esp + 0x28]
1000de7f  mov     eax, dword ptr [0x10194310]
1000de84  mov     ecx, dword ptr [esp + 0x2c]
1000de88  add     esi, edx
1000de8a  mov     edx, dword ptr [esp + 0x50]
1000de8e  add     ebx, ecx
1000de90  mov     ecx, dword ptr [0x1019430c]
1000de96  add     eax, edx
1000de98  mov     dword ptr [0x10194310], eax
1000de9d  mov     eax, dword ptr [esp + 0x54]
1000dea1  add     ecx, eax
1000dea3  mov     eax, dword ptr [0x10194308]
1000dea8  mov     edx, dword ptr [esp + 0x30]
1000deac  mov     dword ptr [0x1019430c], ecx
1000deb2  mov     ecx, dword ptr [esp + 0x58]
1000deb6  mov     dword ptr [esp + 0x1c], esi
1000deba  add     eax, ecx
1000debc  mov     ecx, dword ptr [esp + 0x3c]
1000dec0  mov     dword ptr [0x10194308], eax
1000dec5  mov     eax, dword ptr [esp + 0x14]
1000dec9  add     eax, edx
1000decb  dec     ecx
1000decc  mov     dword ptr [esp + 0x20], ebx
1000ded0  mov     dword ptr [esp + 0x14], eax
1000ded4  mov     dword ptr [esp + 0x3c], ecx
1000ded8  jne     0x1000dd86
1000dede  pop     edi
1000dedf  pop     esi
1000dee0  pop     ebp
1000dee1  pop     ebx
1000dee2  add     esp, 0x58
1000dee5  ret     

; ---- Rop21_565  0x1000def0, 1444 bytes
1000def0  sub     esp, 0x58
1000def3  mov     ecx, dword ptr [0x10194384]
1000def9  mov     edx, dword ptr [0x101944b4]
1000deff  mov     dword ptr [esp + 8], ecx
1000df03  mov     ecx, dword ptr [0x101944b8]
1000df09  mov     eax, dword ptr [0x10194380]
1000df0e  mov     dword ptr [esp + 0x30], ecx
1000df12  mov     ecx, dword ptr [0x101944ac]
1000df18  mov     dword ptr [esp + 0x38], edx
1000df1c  mov     edx, dword ptr [0x101944a0]
1000df22  mov     dword ptr [esp + 0x34], ecx
1000df26  mov     ecx, dword ptr [0x101943b0]
1000df2c  mov     dword ptr [esp + 0x3c], edx
1000df30  mov     edx, dword ptr [0x101943c0]
1000df36  mov     dword ptr [esp + 0x40], ecx
1000df3a  mov     ecx, dword ptr [0x101943b8]
1000df40  push    ebx
1000df41  mov     dword ptr [esp + 0x4c], ecx
1000df45  mov     ecx, dword ptr [0x10194388]
1000df4b  push    ebp
1000df4c  mov     ebp, dword ptr [0x101944e4]
1000df52  mov     dword ptr [esp + 0x1c], eax
1000df56  mov     eax, dword ptr [0x101944b0]
1000df5b  mov     dword ptr [esp + 0x2c], edx
1000df5f  mov     edx, dword ptr [0x101943b4]
1000df65  push    esi
1000df66  push    edi
1000df67  mov     edi, dword ptr [0x1019449c]
1000df6d  mov     dword ptr [esp + 0x10], eax
1000df71  test    ecx, ecx
1000df73  mov     dword ptr [esp + 0x54], edx
1000df77  je      0x1000dfba
1000df79  mov     edx, dword ptr [0x101943a8]
1000df7f  mov     ecx, dword ptr [0x101943ac]
1000df85  mov     esi, dword ptr [0x10194710]
1000df8b  mov     ebx, dword ptr [0x10194714]
1000df91  mov     dword ptr [esp + 0x28], edx
1000df95  mov     edx, dword ptr [0x10194708]
1000df9b  mov     dword ptr [esp + 0x2c], ecx
1000df9f  mov     ecx, dword ptr [0x101943a4]
1000dfa5  mov     dword ptr [esp + 0x1c], esi
1000dfa9  mov     dword ptr [esp + 0x20], ebx
1000dfad  mov     dword ptr [esp + 0x14], edx
1000dfb1  mov     dword ptr [esp + 0x30], ecx
1000dfb5  jmp     0x1000e325
1000dfba  mov     ecx, dword ptr [0x10194708]
1000dfc0  or      eax, 0xffffffff
1000dfc3  mov     esi, ecx
1000dfc5  xor     edx, edx
1000dfc7  or      esi, 0x100
1000dfcd  mov     ebx, dword ptr [0x10194714]
1000dfd3  sar     esi, 8
1000dfd6  div     esi
1000dfd8  mov     esi, dword ptr [0x10194710]
1000dfde  mov     edx, dword ptr [esp + 0x10]
1000dfe2  sar     esi, 0x10
1000dfe5  sar     ebx, 0x10
1000dfe8  shr     eax, 2
1000dfeb  imul    esi, eax
1000dfee  imul    ebx, eax
1000dff1  sar     eax, 4
1000dff4  imul    eax, dword ptr [esp + 0x34]
1000dff9  mov     dword ptr [esp + 0x14], eax
1000dffd  mov     eax, dword ptr [esp + 0x24]
1000e001  cmp     edx, eax
1000e003  mov     dword ptr [0x10194704], esi
1000e009  mov     dword ptr [0x1019470c], ebx
1000e00f  mov     dword ptr [esp + 0x1c], esi
1000e013  mov     dword ptr [esp + 0x20], ebx
1000e017  jle     0x1000e262
1000e01d  mov     ecx, dword ptr [esp + 0x18]
1000e021  mov     eax, dword ptr [0x101943a8]
1000e026  mov     edx, dword ptr [0x101943a4]
1000e02c  shl     eax, cl
1000e02e  shl     edx, cl
1000e030  mov     dword ptr [esp + 0x60], eax
1000e034  mov     eax, dword ptr [0x101943ac]
1000e039  shl     eax, cl
1000e03b  mov     dword ptr [esp + 0x5c], edx
1000e03f  mov     dword ptr [esp + 0x64], eax
1000e043  jmp     0x1000e049
1000e045  mov     edx, dword ptr [esp + 0x5c]
1000e049  mov     eax, dword ptr [0x10194708]
1000e04e  add     eax, edx
1000e050  xor     edx, edx
1000e052  mov     ecx, eax
1000e054  mov     dword ptr [0x10194708], eax
1000e059  or      ch, 1
1000e05c  or      eax, 0xffffffff
1000e05f  sar     ecx, 8
1000e062  div     ecx
1000e064  mov     edx, dword ptr [esp + 0x24]
1000e068  mov     ecx, dword ptr [esp + 0x10]
1000e06c  sub     ecx, edx
1000e06e  mov     edx, dword ptr [0x10194710]
1000e074  mov     dword ptr [esp + 0x10], ecx
1000e078  mov     ecx, dword ptr [esp + 0x60]
1000e07c  add     edx, ecx
1000e07e  mov     ecx, dword ptr [esp + 0x18]
1000e082  mov     dword ptr [0x10194710], edx
1000e088  sar     edx, 0x10
1000e08b  shr     eax, 2
1000e08e  imul    edx, eax
1000e091  mov     dword ptr [0x10194704], edx
1000e097  sub     edx, esi
1000e099  sar     edx, cl
1000e09b  mov     ecx, dword ptr [esp + 0x64]
1000e09f  mov     dword ptr [esp + 0x28], edx
1000e0a3  mov     edx, dword ptr [0x10194714]
1000e0a9  add     edx, ecx
1000e0ab  mov     ecx, dword ptr [esp + 0x18]
1000e0af  mov     dword ptr [0x10194714], edx
1000e0b5  sar     edx, 0x10
1000e0b8  imul    edx, eax
1000e0bb  sar     eax, 4
1000e0be  imul    eax, dword ptr [esp + 0x34]
1000e0c3  mov     dword ptr [0x1019470c], edx
1000e0c9  sub     edx, ebx
1000e0cb  sar     edx, cl
1000e0cd  mov     dword ptr [esp + 0x2c], edx
1000e0d1  mov     edx, dword ptr [esp + 0x14]
1000e0d5  sub     eax, edx
1000e0d7  sar     eax, cl
1000e0d9  mov     dword ptr [esp + 0x30], eax
1000e0dd  mov     eax, dword ptr [esp + 0x24]
1000e0e1  test    eax, eax
1000e0e3  jle     0x1000e24e
1000e0e9  mov     dword ptr [esp + 0x3c], eax
1000e0ed  xor     eax, eax
1000e0ef  mov     ax, word ptr [ebp]
1000e0f3  sar     edx, 0x10
1000e0f6  cmp     eax, edx
1000e0f8  jle     0x1000e1df
1000e0fe  mov     ecx, dword ptr [esp + 0x40]
1000e102  xor     eax, eax
1000e104  sar     ebx, 0x10
1000e107  and     ebx, ecx
1000e109  mov     ecx, dword ptr [esp + 0x44]
1000e10d  shl     ebx, cl
1000e10f  mov     ecx, dword ptr [esp + 0x48]
1000e113  xor     edx, edx
1000e115  sar     esi, 0x10
1000e118  and     esi, ecx
1000e11a  mov     ecx, dword ptr [esp + 0x4c]
1000e11e  add     ebx, esi
1000e120  mov     dx, word ptr [edi]
1000e123  add     ebp, 2
1000e126  mov     esi, 0x10
1000e12b  mov     ax, word ptr [ecx + ebx*2]
1000e12f  mov     dword ptr [esp + 0x38], ebp
1000e133  mov     ebx, eax
1000e135  mov     ecx, eax
1000e137  shr     ebx, 8
1000e13a  and     ebx, 0xf
1000e13d  mov     ebp, edx
1000e13f  imul    ebx, dword ptr [0x10194310]
1000e146  shr     ecx, 0xc
1000e149  sar     ebp, 8
1000e14c  sub     esi, ecx
1000e14e  and     ebp, 0xf8
1000e154  mov     dword ptr [0x1019431c], esi
1000e15a  imul    ebp, esi
1000e15d  shr     ebx, 0x13
1000e160  mov     esi, eax
1000e162  imul    ebx, ecx
1000e165  shr     esi, 4
1000e168  and     esi, 0xf
1000e16b  and     eax, 0xf
1000e16e  imul    esi, dword ptr [0x1019430c]
1000e175  imul    eax, dword ptr [0x10194308]
1000e17c  add     ebx, ebp
1000e17e  mov     ebp, edx
1000e180  sar     ebp, 3
1000e183  shr     esi, 0x13
1000e186  and     ebp, 0xfc
1000e18c  imul    esi, ecx
1000e18f  imul    ebp, dword ptr [0x1019431c]
1000e196  and     edx, 0x1f
1000e199  add     esi, ebp
1000e19b  shr     eax, 0x13
1000e19e  shl     edx, 3
1000e1a1  imul    eax, ecx
1000e1a4  imul    edx, dword ptr [0x1019431c]
1000e1ab  shl     ebx, 4
1000e1ae  and     ebx, 0xf81f
1000e1b4  mov     ebp, dword ptr [esp + 0x38]
1000e1b8  sar     esi, 1
1000e1ba  or      ebx, esi
1000e1bc  mov     esi, dword ptr [esp + 0x1c]
1000e1c0  add     eax, edx
1000e1c2  and     ebx, 0xffe0
1000e1c8  sar     eax, 7
1000e1cb  or      ebx, eax
1000e1cd  mov     dword ptr [0x10194304], ecx
1000e1d3  mov     word ptr [edi], bx
1000e1d6  mov     ebx, dword ptr [esp + 0x20]
1000e1da  add     edi, 2
1000e1dd  jmp     0x1000e1e5
1000e1df  add     ebp, 2
1000e1e2  add     edi, 2
1000e1e5  mov     edx, dword ptr [esp + 0x28]
1000e1e9  mov     eax, dword ptr [0x10194310]
1000e1ee  mov     ecx, dword ptr [esp + 0x2c]
1000e1f2  add     esi, edx
1000e1f4  mov     edx, dword ptr [esp + 0x50]
1000e1f8  add     ebx, ecx
1000e1fa  mov     ecx, dword ptr [0x1019430c]
1000e200  add     eax, edx
1000e202  mov     edx, dword ptr [0x10194308]
1000e208  mov     dword ptr [0x10194310], eax
1000e20d  mov     eax, dword ptr [esp + 0x54]
1000e211  mov     dword ptr [esp + 0x1c], esi
1000e215  add     ecx, eax
1000e217  mov     eax, dword ptr [esp + 0x3c]
1000e21b  mov     dword ptr [0x1019430c], ecx
1000e221  mov     ecx, dword ptr [esp + 0x58]
1000e225  add     edx, ecx
1000e227  mov     ecx, dword ptr [esp + 0x30]
1000e22b  mov     dword ptr [0x10194308], edx
1000e231  mov     edx, dword ptr [esp + 0x14]
1000e235  add     edx, ecx
1000e237  dec     eax
1000e238  mov     dword ptr [esp + 0x20], ebx
1000e23c  mov     dword ptr [esp + 0x14], edx
1000e240  mov     dword ptr [esp + 0x3c], eax
1000e244  jne     0x1000e0ed
1000e24a  mov     eax, dword ptr [esp + 0x24]
1000e24e  cmp     dword ptr [esp + 0x10], eax
1000e252  jg      0x1000e045
1000e258  mov     ecx, dword ptr [0x10194708]
1000e25e  mov     edx, dword ptr [esp + 0x10]
1000e262  test    edx, edx
1000e264  jle     0x1000e48c
1000e26a  mov     eax, dword ptr [0x101943a4]
1000e26f  imul    eax, edx
1000e272  add     ecx, eax
1000e274  or      eax, 0xffffffff
1000e277  mov     dword ptr [0x10194708], ecx
1000e27d  or      ch, 1
1000e280  sar     ecx, 8
1000e283  xor     edx, edx
1000e285  div     ecx
1000e287  mov     edx, dword ptr [0x101943a8]
1000e28d  mov     ecx, dword ptr [0x10194710]
1000e293  imul    edx, dword ptr [esp + 0x10]
1000e298  add     ecx, edx
1000e29a  mov     edx, dword ptr [esp + 0x10]
1000e29e  mov     dword ptr [0x10194710], ecx
1000e2a4  sar     ecx, 0x10
1000e2a7  shr     eax, 2
1000e2aa  imul    ecx, eax
1000e2ad  mov     dword ptr [0x10194704], ecx
1000e2b3  sub     ecx, esi
1000e2b5  sar     ecx, 0xc
1000e2b8  imul    ecx, dword ptr [edx*4 + 0x101944f4]
1000e2c0  mov     edx, dword ptr [0x101943ac]
1000e2c6  imul    edx, dword ptr [esp + 0x10]
1000e2cb  sar     ecx, 4
1000e2ce  mov     dword ptr [esp + 0x28], ecx
1000e2d2  mov     ecx, dword ptr [0x10194714]
1000e2d8  add     ecx, edx
1000e2da  mov     edx, dword ptr [esp + 0x10]
1000e2de  mov     dword ptr [0x10194714], ecx
1000e2e4  sar     ecx, 0x10
1000e2e7  imul    ecx, eax
1000e2ea  mov     edx, dword ptr [edx*4 + 0x101944f4]
1000e2f1  mov     dword ptr [0x1019470c], ecx
1000e2f7  sub     ecx, ebx
1000e2f9  sar     ecx, 0xc
1000e2fc  imul    ecx, edx
1000e2ff  sar     eax, 4
1000e302  imul    eax, dword ptr [esp + 0x34]
1000e307  sar     ecx, 4
1000e30a  mov     dword ptr [esp + 0x2c], ecx
1000e30e  mov     ecx, dword ptr [esp + 0x14]
1000e312  sub     eax, ecx
1000e314  sar     eax, 0xc
1000e317  imul    eax, edx
1000e31a  sar     eax, 4
1000e31d  mov     dword ptr [esp + 0x30], eax
1000e321  mov     eax, dword ptr [esp + 0x10]
1000e325  test    eax, eax
1000e327  jle     0x1000e48c
1000e32d  mov     dword ptr [esp + 0x3c], eax
1000e331  mov     eax, dword ptr [esp + 0x14]
1000e335  xor     ecx, ecx
1000e337  mov     cx, word ptr [ebp]
1000e33b  sar     eax, 0x10
1000e33e  cmp     ecx, eax
1000e340  jle     0x1000e423
1000e346  mov     ecx, dword ptr [esp + 0x40]
1000e34a  xor     eax, eax
1000e34c  sar     ebx, 0x10
1000e34f  and     ebx, ecx
1000e351  mov     ecx, dword ptr [esp + 0x44]
1000e355  shl     ebx, cl
1000e357  mov     ecx, dword ptr [esp + 0x48]
1000e35b  xor     edx, edx
1000e35d  sar     esi, 0x10
1000e360  and     esi, ecx
1000e362  mov     ecx, dword ptr [esp + 0x4c]
1000e366  add     ebx, esi
1000e368  mov     dx, word ptr [edi]
1000e36b  add     ebp, 2
1000e36e  mov     esi, 0x10
1000e373  mov     ax, word ptr [ecx + ebx*2]
1000e377  mov     dword ptr [esp + 0x38], ebp
1000e37b  mov     ebx, eax
1000e37d  mov     ecx, eax
1000e37f  shr     ebx, 8
1000e382  and     ebx, 0xf
1000e385  mov     ebp, edx
1000e387  imul    ebx, dword ptr [0x10194310]
1000e38e  shr     ecx, 0xc
1000e391  sar     ebp, 8
1000e394  sub     esi, ecx
1000e396  and     ebp, 0xf8
1000e39c  shr     ebx, 0x13
1000e39f  imul    ebp, esi
1000e3a2  imul    ebx, ecx
1000e3a5  add     ebx, ebp
1000e3a7  mov     ebp, eax
1000e3a9  shr     ebp, 4
1000e3ac  and     ebp, 0xf
1000e3af  and     eax, 0xf
1000e3b2  imul    ebp, dword ptr [0x1019430c]
1000e3b9  imul    eax, dword ptr [0x10194308]
1000e3c0  shr     ebp, 0x13
1000e3c3  mov     dword ptr [0x10194304], ecx
1000e3c9  imul    ebp, ecx
1000e3cc  mov     ecx, edx
1000e3ce  and     edx, 0x1f
1000e3d1  sar     ecx, 3
1000e3d4  and     ecx, 0xfc
1000e3da  mov     dword ptr [0x1019431c], esi
1000e3e0  imul    ecx, esi
1000e3e3  shr     eax, 0x13
1000e3e6  imul    eax, dword ptr [0x10194304]
1000e3ed  shl     edx, 3
1000e3f0  imul    edx, esi
1000e3f3  shl     ebx, 4
1000e3f6  add     ebp, ecx
1000e3f8  and     ebx, 0xf81f
1000e3fe  sar     ebp, 1
1000e400  mov     esi, dword ptr [esp + 0x1c]
1000e404  or      ebx, ebp
1000e406  mov     ebp, dword ptr [esp + 0x38]
1000e40a  add     eax, edx
1000e40c  and     ebx, 0xffe0
1000e412  sar     eax, 7
1000e415  or      ebx, eax
1000e417  mov     word ptr [edi], bx
1000e41a  mov     ebx, dword ptr [esp + 0x20]
1000e41e  add     edi, 2
1000e421  jmp     0x1000e429
1000e423  add     ebp, 2
1000e426  add     edi, 2
1000e429  mov     edx, dword ptr [esp + 0x28]
1000e42d  mov     eax, dword ptr [0x10194310]
1000e432  mov     ecx, dword ptr [esp + 0x2c]
1000e436  add     esi, edx
1000e438  mov     edx, dword ptr [esp + 0x50]
1000e43c  add     ebx, ecx
1000e43e  mov     ecx, dword ptr [0x1019430c]
1000e444  add     eax, edx
1000e446  mov     dword ptr [0x10194310], eax
1000e44b  mov     eax, dword ptr [esp + 0x54]
1000e44f  add     ecx, eax
1000e451  mov     eax, dword ptr [0x10194308]
1000e456  mov     edx, dword ptr [esp + 0x30]
1000e45a  mov     dword ptr [0x1019430c], ecx
1000e460  mov     ecx, dword ptr [esp + 0x58]
1000e464  mov     dword ptr [esp + 0x1c], esi
1000e468  add     eax, ecx
1000e46a  mov     ecx, dword ptr [esp + 0x3c]
1000e46e  mov     dword ptr [0x10194308], eax
1000e473  mov     eax, dword ptr [esp + 0x14]
1000e477  add     eax, edx
1000e479  dec     ecx
1000e47a  mov     dword ptr [esp + 0x20], ebx
1000e47e  mov     dword ptr [esp + 0x14], eax
1000e482  mov     dword ptr [esp + 0x3c], ecx
1000e486  jne     0x1000e335
1000e48c  pop     edi
1000e48d  pop     esi
1000e48e  pop     ebp
1000e48f  pop     ebx
1000e490  add     esp, 0x58
1000e493  ret     

; ---- Rop22_555  0x1000e4a0, 1448 bytes
1000e4a0  sub     esp, 0x58
1000e4a3  mov     ecx, dword ptr [0x10194384]
1000e4a9  mov     edx, dword ptr [0x101944b4]
1000e4af  mov     dword ptr [esp + 8], ecx
1000e4b3  mov     ecx, dword ptr [0x101944b8]
1000e4b9  mov     eax, dword ptr [0x10194380]
1000e4be  mov     dword ptr [esp + 0x30], ecx
1000e4c2  mov     ecx, dword ptr [0x101944ac]
1000e4c8  mov     dword ptr [esp + 0x38], edx
1000e4cc  mov     edx, dword ptr [0x101944a0]
1000e4d2  mov     dword ptr [esp + 0x34], ecx
1000e4d6  mov     ecx, dword ptr [0x101943b0]
1000e4dc  mov     dword ptr [esp + 0x3c], edx
1000e4e0  mov     edx, dword ptr [0x101943c0]
1000e4e6  mov     dword ptr [esp + 0x40], ecx
1000e4ea  mov     ecx, dword ptr [0x101943b8]
1000e4f0  push    ebx
1000e4f1  mov     dword ptr [esp + 0x4c], ecx
1000e4f5  mov     ecx, dword ptr [0x10194388]
1000e4fb  push    ebp
1000e4fc  mov     dword ptr [esp + 0x1c], eax
1000e500  mov     eax, dword ptr [0x101944b0]
1000e505  mov     dword ptr [esp + 0x2c], edx
1000e509  mov     edx, dword ptr [0x101943b4]
1000e50f  push    esi
1000e510  mov     esi, dword ptr [0x101944e4]
1000e516  push    edi
1000e517  mov     edi, dword ptr [0x1019449c]
1000e51d  mov     dword ptr [esp + 0x10], eax
1000e521  test    ecx, ecx
1000e523  mov     dword ptr [esp + 0x54], edx
1000e527  je      0x1000e56a
1000e529  mov     edx, dword ptr [0x101943a8]
1000e52f  mov     ecx, dword ptr [0x101943ac]
1000e535  mov     ebx, dword ptr [0x10194710]
1000e53b  mov     ebp, dword ptr [0x10194714]
1000e541  mov     dword ptr [esp + 0x28], edx
1000e545  mov     edx, dword ptr [0x10194708]
1000e54b  mov     dword ptr [esp + 0x2c], ecx
1000e54f  mov     ecx, dword ptr [0x101943a4]
1000e555  mov     dword ptr [esp + 0x1c], ebx
1000e559  mov     dword ptr [esp + 0x20], ebp
1000e55d  mov     dword ptr [esp + 0x14], edx
1000e561  mov     dword ptr [esp + 0x30], ecx
1000e565  jmp     0x1000e8d6
1000e56a  mov     ecx, dword ptr [0x10194708]
1000e570  or      eax, 0xffffffff
1000e573  mov     ebx, ecx
1000e575  xor     edx, edx
1000e577  or      bh, 1
1000e57a  mov     ebp, dword ptr [0x10194714]
1000e580  sar     ebx, 8
1000e583  div     ebx
1000e585  mov     ebx, dword ptr [0x10194710]
1000e58b  mov     edx, dword ptr [esp + 0x10]
1000e58f  sar     ebx, 0x10
1000e592  sar     ebp, 0x10
1000e595  shr     eax, 2
1000e598  imul    ebx, eax
1000e59b  imul    ebp, eax
1000e59e  sar     eax, 4
1000e5a1  imul    eax, dword ptr [esp + 0x34]
1000e5a6  mov     dword ptr [esp + 0x14], eax
1000e5aa  mov     eax, dword ptr [esp + 0x24]
1000e5ae  cmp     edx, eax
1000e5b0  mov     dword ptr [0x10194704], ebx
1000e5b6  mov     dword ptr [0x1019470c], ebp
1000e5bc  mov     dword ptr [esp + 0x1c], ebx
1000e5c0  mov     dword ptr [esp + 0x20], ebp
1000e5c4  jle     0x1000e814
1000e5ca  mov     ecx, dword ptr [esp + 0x18]
1000e5ce  mov     eax, dword ptr [0x101943a8]
1000e5d3  mov     edx, dword ptr [0x101943a4]
1000e5d9  shl     eax, cl
1000e5db  shl     edx, cl
1000e5dd  mov     dword ptr [esp + 0x60], eax
1000e5e1  mov     eax, dword ptr [0x101943ac]
1000e5e6  shl     eax, cl
1000e5e8  mov     dword ptr [esp + 0x5c], edx
1000e5ec  mov     dword ptr [esp + 0x64], eax
1000e5f0  jmp     0x1000e5f6
1000e5f2  mov     edx, dword ptr [esp + 0x5c]
1000e5f6  mov     eax, dword ptr [0x10194708]
1000e5fb  add     eax, edx
1000e5fd  xor     edx, edx
1000e5ff  mov     ecx, eax
1000e601  mov     dword ptr [0x10194708], eax
1000e606  or      ch, 1
1000e609  or      eax, 0xffffffff
1000e60c  sar     ecx, 8
1000e60f  div     ecx
1000e611  mov     edx, dword ptr [esp + 0x24]
1000e615  mov     ecx, dword ptr [esp + 0x10]
1000e619  sub     ecx, edx
1000e61b  mov     edx, dword ptr [0x10194710]
1000e621  mov     dword ptr [esp + 0x10], ecx
1000e625  mov     ecx, dword ptr [esp + 0x60]
1000e629  add     edx, ecx
1000e62b  mov     ecx, dword ptr [esp + 0x18]
1000e62f  mov     dword ptr [0x10194710], edx
1000e635  sar     edx, 0x10
1000e638  shr     eax, 2
1000e63b  imul    edx, eax
1000e63e  mov     dword ptr [0x10194704], edx
1000e644  sub     edx, ebx
1000e646  sar     edx, cl
1000e648  mov     ecx, dword ptr [esp + 0x64]
1000e64c  mov     dword ptr [esp + 0x28], edx
1000e650  mov     edx, dword ptr [0x10194714]
1000e656  add     edx, ecx
1000e658  mov     ecx, dword ptr [esp + 0x18]
1000e65c  mov     dword ptr [0x10194714], edx
1000e662  sar     edx, 0x10
1000e665  imul    edx, eax
1000e668  sar     eax, 4
1000e66b  imul    eax, dword ptr [esp + 0x34]
1000e670  mov     dword ptr [0x1019470c], edx
1000e676  sub     edx, ebp
1000e678  sar     edx, cl
1000e67a  mov     dword ptr [esp + 0x2c], edx
1000e67e  mov     edx, dword ptr [esp + 0x14]
1000e682  sub     eax, edx
1000e684  sar     eax, cl
1000e686  mov     dword ptr [esp + 0x30], eax
1000e68a  mov     eax, dword ptr [esp + 0x24]
1000e68e  test    eax, eax
1000e690  jle     0x1000e800
1000e696  mov     dword ptr [esp + 0x3c], eax
1000e69a  mov     eax, edx
1000e69c  xor     ecx, ecx
1000e69e  mov     cx, word ptr [esi]
1000e6a1  sar     eax, 0x10
1000e6a4  cmp     ecx, eax
1000e6a6  jle     0x1000e791
1000e6ac  mov     ecx, dword ptr [esp + 0x40]
1000e6b0  mov     word ptr [esi], ax
1000e6b3  sar     ebp, 0x10
1000e6b6  and     ebp, ecx
1000e6b8  mov     ecx, dword ptr [esp + 0x44]
1000e6bc  shl     ebp, cl
1000e6be  mov     ecx, dword ptr [esp + 0x48]
1000e6c2  xor     eax, eax
1000e6c4  sar     ebx, 0x10
1000e6c7  and     ebx, ecx
1000e6c9  mov     ecx, dword ptr [esp + 0x4c]
1000e6cd  add     ebp, ebx
1000e6cf  xor     edx, edx
1000e6d1  mov     dx, word ptr [edi]
1000e6d4  add     esi, 2
1000e6d7  mov     ax, word ptr [ecx + ebp*2]
1000e6db  mov     ebp, edx
1000e6dd  mov     ebx, eax
1000e6df  mov     ecx, eax
1000e6e1  shr     ebx, 8
1000e6e4  and     ebx, 0xf
1000e6e7  mov     dword ptr [esp + 0x38], esi
1000e6eb  imul    ebx, dword ptr [0x10194310]
1000e6f2  shr     ecx, 0xc
1000e6f5  mov     esi, 0x10
1000e6fa  mov     dword ptr [0x10194304], ecx
1000e700  sar     ebp, 7
1000e703  sub     esi, ecx
1000e705  and     ebp, 0xf8
1000e70b  mov     dword ptr [0x1019431c], esi
1000e711  imul    ebp, esi
1000e714  shr     ebx, 0x13
1000e717  mov     esi, eax
1000e719  imul    ebx, ecx
1000e71c  shr     esi, 4
1000e71f  and     esi, 0xf
1000e722  and     eax, 0xf
1000e725  imul    esi, dword ptr [0x1019430c]
1000e72c  imul    eax, dword ptr [0x10194308]
1000e733  add     ebx, ebp
1000e735  mov     ebp, edx
1000e737  sar     ebp, 2
1000e73a  shr     esi, 0x13
1000e73d  and     ebp, 0xf8
1000e743  imul    esi, ecx
1000e746  imul    ebp, dword ptr [0x1019431c]
1000e74d  and     edx, 0x1f
1000e750  add     esi, ebp
1000e752  shr     eax, 0x13
1000e755  shl     edx, 3
1000e758  imul    eax, ecx
1000e75b  imul    edx, dword ptr [0x1019431c]
1000e762  shl     ebx, 3
1000e765  and     ebx, 0xfc1f
1000e76b  mov     ebp, dword ptr [esp + 0x20]
1000e76f  sar     esi, 2
1000e772  or      ebx, esi
1000e774  mov     esi, dword ptr [esp + 0x38]
1000e778  add     eax, edx
1000e77a  and     ebx, 0xffe0
1000e780  sar     eax, 7
1000e783  or      ebx, eax
1000e785  mov     word ptr [edi], bx
1000e788  mov     ebx, dword ptr [esp + 0x1c]
1000e78c  add     edi, 2
1000e78f  jmp     0x1000e797
1000e791  add     esi, 2
1000e794  add     edi, 2
1000e797  mov     edx, dword ptr [esp + 0x28]
1000e79b  mov     eax, dword ptr [0x10194310]
1000e7a0  mov     ecx, dword ptr [esp + 0x2c]
1000e7a4  add     ebx, edx
1000e7a6  mov     edx, dword ptr [esp + 0x50]
1000e7aa  add     ebp, ecx
1000e7ac  mov     ecx, dword ptr [0x1019430c]
1000e7b2  add     eax, edx
1000e7b4  mov     edx, dword ptr [0x10194308]
1000e7ba  mov     dword ptr [0x10194310], eax
1000e7bf  mov     eax, dword ptr [esp + 0x54]
1000e7c3  mov     dword ptr [esp + 0x1c], ebx
1000e7c7  add     ecx, eax
1000e7c9  mov     eax, dword ptr [esp + 0x3c]
1000e7cd  mov     dword ptr [0x1019430c], ecx
1000e7d3  mov     ecx, dword ptr [esp + 0x58]
1000e7d7  add     edx, ecx
1000e7d9  mov     ecx, dword ptr [esp + 0x30]
1000e7dd  mov     dword ptr [0x10194308], edx
1000e7e3  mov     edx, dword ptr [esp + 0x14]
1000e7e7  add     edx, ecx
1000e7e9  dec     eax
1000e7ea  mov     dword ptr [esp + 0x20], ebp
1000e7ee  mov     dword ptr [esp + 0x14], edx
1000e7f2  mov     dword ptr [esp + 0x3c], eax
1000e7f6  jne     0x1000e69a
1000e7fc  mov     eax, dword ptr [esp + 0x24]
1000e800  cmp     dword ptr [esp + 0x10], eax
1000e804  jg      0x1000e5f2
1000e80a  mov     ecx, dword ptr [0x10194708]
1000e810  mov     edx, dword ptr [esp + 0x10]
1000e814  test    edx, edx
1000e816  jle     0x1000ea40
1000e81c  mov     eax, dword ptr [0x101943a4]
1000e821  imul    eax, edx
1000e824  add     ecx, eax
1000e826  or      eax, 0xffffffff
1000e829  mov     dword ptr [0x10194708], ecx
1000e82f  or      ch, 1
1000e832  sar     ecx, 8
1000e835  xor     edx, edx
1000e837  div     ecx
1000e839  mov     edx, dword ptr [0x101943a8]
1000e83f  mov     ecx, dword ptr [0x10194710]
1000e845  imul    edx, dword ptr [esp + 0x10]
1000e84a  add     ecx, edx
1000e84c  mov     edx, dword ptr [esp + 0x10]
1000e850  mov     dword ptr [0x10194710], ecx
1000e856  sar     ecx, 0x10
1000e859  mov     edx, dword ptr [edx*4 + 0x101944f4]
1000e860  mov     dword ptr [esp + 0x64], edx
1000e864  shr     eax, 2
1000e867  imul    ecx, eax
1000e86a  mov     dword ptr [0x10194704], ecx
1000e870  sub     ecx, ebx
1000e872  sar     ecx, 0xc
1000e875  imul    ecx, edx
1000e878  mov     edx, dword ptr [0x101943ac]
1000e87e  imul    edx, dword ptr [esp + 0x10]
1000e883  sar     ecx, 4
1000e886  mov     dword ptr [esp + 0x28], ecx
1000e88a  mov     ecx, dword ptr [0x10194714]
1000e890  add     ecx, edx
1000e892  mov     edx, dword ptr [esp + 0x64]
1000e896  mov     dword ptr [0x10194714], ecx
1000e89c  sar     ecx, 0x10
1000e89f  imul    ecx, eax
1000e8a2  mov     dword ptr [0x1019470c], ecx
1000e8a8  sub     ecx, ebp
1000e8aa  sar     ecx, 0xc
1000e8ad  imul    ecx, edx
1000e8b0  sar     eax, 4
1000e8b3  imul    eax, dword ptr [esp + 0x34]
1000e8b8  sar     ecx, 4
1000e8bb  mov     dword ptr [esp + 0x2c], ecx
1000e8bf  mov     ecx, dword ptr [esp + 0x14]
1000e8c3  sub     eax, ecx
1000e8c5  sar     eax, 0xc
1000e8c8  imul    eax, edx
1000e8cb  sar     eax, 4
1000e8ce  mov     dword ptr [esp + 0x30], eax
1000e8d2  mov     eax, dword ptr [esp + 0x10]
1000e8d6  test    eax, eax
1000e8d8  jle     0x1000ea40
1000e8de  mov     dword ptr [esp + 0x3c], eax
1000e8e2  mov     eax, dword ptr [esp + 0x14]
1000e8e6  xor     ecx, ecx
1000e8e8  mov     cx, word ptr [esi]
1000e8eb  sar     eax, 0x10
1000e8ee  cmp     ecx, eax
1000e8f0  jle     0x1000e9d7
1000e8f6  mov     ecx, dword ptr [esp + 0x40]
1000e8fa  mov     word ptr [esi], ax
1000e8fd  sar     ebp, 0x10
1000e900  and     ebp, ecx
1000e902  mov     ecx, dword ptr [esp + 0x44]
1000e906  shl     ebp, cl
1000e908  mov     ecx, dword ptr [esp + 0x48]
1000e90c  xor     eax, eax
1000e90e  sar     ebx, 0x10
1000e911  and     ebx, ecx
1000e913  mov     ecx, dword ptr [esp + 0x4c]
1000e917  add     ebp, ebx
1000e919  xor     edx, edx
1000e91b  mov     dx, word ptr [edi]
1000e91e  add     esi, 2
1000e921  mov     ax, word ptr [ecx + ebp*2]
1000e925  mov     ebp, edx
1000e927  mov     ebx, eax
1000e929  mov     ecx, eax
1000e92b  shr     ebx, 8
1000e92e  and     ebx, 0xf
1000e931  mov     dword ptr [esp + 0x38], esi
1000e935  imul    ebx, dword ptr [0x10194310]
1000e93c  shr     ecx, 0xc
1000e93f  mov     esi, 0x10
1000e944  mov     dword ptr [0x10194304], ecx
1000e94a  sar     ebp, 7
1000e94d  sub     esi, ecx
1000e94f  and     ebp, 0xf8
1000e955  shr     ebx, 0x13
1000e958  imul    ebp, esi
1000e95b  imul    ebx, ecx
1000e95e  add     ebx, ebp
1000e960  mov     ebp, eax
1000e962  shr     ebp, 4
1000e965  and     ebp, 0xf
1000e968  and     eax, 0xf
1000e96b  imul    ebp, dword ptr [0x1019430c]
1000e972  imul    eax, dword ptr [0x10194308]
1000e979  shr     ebp, 0x13
1000e97c  imul    ebp, ecx
1000e97f  mov     ecx, edx
1000e981  and     edx, 0x1f
1000e984  sar     ecx, 2
1000e987  and     ecx, 0xf8
1000e98d  mov     dword ptr [0x1019431c], esi
1000e993  imul    ecx, esi
1000e996  shr     eax, 0x13
1000e999  imul    eax, dword ptr [0x10194304]
1000e9a0  shl     edx, 3
1000e9a3  imul    edx, esi
1000e9a6  shl     ebx, 3
1000e9a9  add     ebp, ecx
1000e9ab  and     ebx, 0xfc1f
1000e9b1  sar     ebp, 2
1000e9b4  mov     esi, dword ptr [esp + 0x38]
1000e9b8  or      ebx, ebp
1000e9ba  mov     ebp, dword ptr [esp + 0x20]
1000e9be  add     eax, edx
1000e9c0  and     ebx, 0xffe0
1000e9c6  sar     eax, 7
1000e9c9  or      ebx, eax
1000e9cb  mov     word ptr [edi], bx
1000e9ce  mov     ebx, dword ptr [esp + 0x1c]
1000e9d2  add     edi, 2
1000e9d5  jmp     0x1000e9dd
1000e9d7  add     esi, 2
1000e9da  add     edi, 2
1000e9dd  mov     edx, dword ptr [esp + 0x28]
1000e9e1  mov     eax, dword ptr [0x10194310]
1000e9e6  mov     ecx, dword ptr [esp + 0x2c]
1000e9ea  add     ebx, edx
1000e9ec  mov     edx, dword ptr [esp + 0x50]
1000e9f0  add     ebp, ecx
1000e9f2  mov     ecx, dword ptr [0x1019430c]
1000e9f8  add     eax, edx
1000e9fa  mov     dword ptr [0x10194310], eax
1000e9ff  mov     eax, dword ptr [esp + 0x54]
1000ea03  add     ecx, eax
1000ea05  mov     eax, dword ptr [0x10194308]
1000ea0a  mov     edx, dword ptr [esp + 0x30]
1000ea0e  mov     dword ptr [0x1019430c], ecx
1000ea14  mov     ecx, dword ptr [esp + 0x58]
1000ea18  mov     dword ptr [esp + 0x1c], ebx
1000ea1c  add     eax, ecx
1000ea1e  mov     ecx, dword ptr [esp + 0x3c]
1000ea22  mov     dword ptr [0x10194308], eax
1000ea27  mov     eax, dword ptr [esp + 0x14]
1000ea2b  add     eax, edx
1000ea2d  dec     ecx
1000ea2e  mov     dword ptr [esp + 0x20], ebp
1000ea32  mov     dword ptr [esp + 0x14], eax
1000ea36  mov     dword ptr [esp + 0x3c], ecx
1000ea3a  jne     0x1000e8e6
1000ea40  pop     edi
1000ea41  pop     esi
1000ea42  pop     ebp
1000ea43  pop     ebx
1000ea44  add     esp, 0x58
1000ea47  ret     

; ---- Rop22_565  0x1000ea50, 1446 bytes
1000ea50  sub     esp, 0x58
1000ea53  mov     ecx, dword ptr [0x10194384]
1000ea59  mov     edx, dword ptr [0x101944b4]
1000ea5f  mov     dword ptr [esp + 8], ecx
1000ea63  mov     ecx, dword ptr [0x101944b8]
1000ea69  mov     eax, dword ptr [0x10194380]
1000ea6e  mov     dword ptr [esp + 0x30], ecx
1000ea72  mov     ecx, dword ptr [0x101944ac]
1000ea78  mov     dword ptr [esp + 0x38], edx
1000ea7c  mov     edx, dword ptr [0x101944a0]
1000ea82  mov     dword ptr [esp + 0x34], ecx
1000ea86  mov     ecx, dword ptr [0x101943b0]
1000ea8c  mov     dword ptr [esp + 0x3c], edx
1000ea90  mov     edx, dword ptr [0x101943c0]
1000ea96  mov     dword ptr [esp + 0x40], ecx
1000ea9a  mov     ecx, dword ptr [0x101943b8]
1000eaa0  push    ebx
1000eaa1  mov     dword ptr [esp + 0x4c], ecx
1000eaa5  mov     ecx, dword ptr [0x10194388]
1000eaab  push    ebp
1000eaac  mov     dword ptr [esp + 0x1c], eax
1000eab0  mov     eax, dword ptr [0x101944b0]
1000eab5  mov     dword ptr [esp + 0x2c], edx
1000eab9  mov     edx, dword ptr [0x101943b4]
1000eabf  push    esi
1000eac0  mov     esi, dword ptr [0x101944e4]
1000eac6  push    edi
1000eac7  mov     edi, dword ptr [0x1019449c]
1000eacd  mov     dword ptr [esp + 0x10], eax
1000ead1  test    ecx, ecx
1000ead3  mov     dword ptr [esp + 0x54], edx
1000ead7  je      0x1000eb1a
1000ead9  mov     edx, dword ptr [0x101943a8]
1000eadf  mov     ecx, dword ptr [0x101943ac]
1000eae5  mov     ebx, dword ptr [0x10194710]
1000eaeb  mov     ebp, dword ptr [0x10194714]
1000eaf1  mov     dword ptr [esp + 0x28], edx
1000eaf5  mov     edx, dword ptr [0x10194708]
1000eafb  mov     dword ptr [esp + 0x2c], ecx
1000eaff  mov     ecx, dword ptr [0x101943a4]
1000eb05  mov     dword ptr [esp + 0x1c], ebx
1000eb09  mov     dword ptr [esp + 0x20], ebp
1000eb0d  mov     dword ptr [esp + 0x14], edx
1000eb11  mov     dword ptr [esp + 0x30], ecx
1000eb15  jmp     0x1000ee85
1000eb1a  mov     ecx, dword ptr [0x10194708]
1000eb20  or      eax, 0xffffffff
1000eb23  mov     ebx, ecx
1000eb25  xor     edx, edx
1000eb27  or      bh, 1
1000eb2a  mov     ebp, dword ptr [0x10194714]
1000eb30  sar     ebx, 8
1000eb33  div     ebx
1000eb35  mov     ebx, dword ptr [0x10194710]
1000eb3b  mov     edx, dword ptr [esp + 0x10]
1000eb3f  sar     ebx, 0x10
1000eb42  sar     ebp, 0x10
1000eb45  shr     eax, 2
1000eb48  imul    ebx, eax
1000eb4b  imul    ebp, eax
1000eb4e  sar     eax, 4
1000eb51  imul    eax, dword ptr [esp + 0x34]
1000eb56  mov     dword ptr [esp + 0x14], eax
1000eb5a  mov     eax, dword ptr [esp + 0x24]
1000eb5e  cmp     edx, eax
1000eb60  mov     dword ptr [0x10194704], ebx
1000eb66  mov     dword ptr [0x1019470c], ebp
1000eb6c  mov     dword ptr [esp + 0x1c], ebx
1000eb70  mov     dword ptr [esp + 0x20], ebp
1000eb74  jle     0x1000edc3
1000eb7a  mov     ecx, dword ptr [esp + 0x18]
1000eb7e  mov     eax, dword ptr [0x101943a8]
1000eb83  mov     edx, dword ptr [0x101943a4]
1000eb89  shl     eax, cl
1000eb8b  shl     edx, cl
1000eb8d  mov     dword ptr [esp + 0x60], eax
1000eb91  mov     eax, dword ptr [0x101943ac]
1000eb96  shl     eax, cl
1000eb98  mov     dword ptr [esp + 0x5c], edx
1000eb9c  mov     dword ptr [esp + 0x64], eax
1000eba0  jmp     0x1000eba6
1000eba2  mov     edx, dword ptr [esp + 0x5c]
1000eba6  mov     eax, dword ptr [0x10194708]
1000ebab  add     eax, edx
1000ebad  xor     edx, edx
1000ebaf  mov     ecx, eax
1000ebb1  mov     dword ptr [0x10194708], eax
1000ebb6  or      ch, 1
1000ebb9  or      eax, 0xffffffff
1000ebbc  sar     ecx, 8
1000ebbf  div     ecx
1000ebc1  mov     edx, dword ptr [esp + 0x24]
1000ebc5  mov     ecx, dword ptr [esp + 0x10]
1000ebc9  sub     ecx, edx
1000ebcb  mov     edx, dword ptr [0x10194710]
1000ebd1  mov     dword ptr [esp + 0x10], ecx
1000ebd5  mov     ecx, dword ptr [esp + 0x60]
1000ebd9  add     edx, ecx
1000ebdb  mov     ecx, dword ptr [esp + 0x18]
1000ebdf  mov     dword ptr [0x10194710], edx
1000ebe5  sar     edx, 0x10
1000ebe8  shr     eax, 2
1000ebeb  imul    edx, eax
1000ebee  mov     dword ptr [0x10194704], edx
1000ebf4  sub     edx, ebx
1000ebf6  sar     edx, cl
1000ebf8  mov     ecx, dword ptr [esp + 0x64]
1000ebfc  mov     dword ptr [esp + 0x28], edx
1000ec00  mov     edx, dword ptr [0x10194714]
1000ec06  add     edx, ecx
1000ec08  mov     ecx, dword ptr [esp + 0x18]
1000ec0c  mov     dword ptr [0x10194714], edx
1000ec12  sar     edx, 0x10
1000ec15  imul    edx, eax
1000ec18  sar     eax, 4
1000ec1b  imul    eax, dword ptr [esp + 0x34]
1000ec20  mov     dword ptr [0x1019470c], edx
1000ec26  sub     edx, ebp
1000ec28  sar     edx, cl
1000ec2a  mov     dword ptr [esp + 0x2c], edx
1000ec2e  mov     edx, dword ptr [esp + 0x14]
1000ec32  sub     eax, edx
1000ec34  sar     eax, cl
1000ec36  mov     dword ptr [esp + 0x30], eax
1000ec3a  mov     eax, dword ptr [esp + 0x24]
1000ec3e  test    eax, eax
1000ec40  jle     0x1000edaf
1000ec46  mov     dword ptr [esp + 0x3c], eax
1000ec4a  mov     eax, edx
1000ec4c  xor     ecx, ecx
1000ec4e  mov     cx, word ptr [esi]
1000ec51  sar     eax, 0x10
1000ec54  cmp     ecx, eax
1000ec56  jle     0x1000ed40
1000ec5c  mov     ecx, dword ptr [esp + 0x40]
1000ec60  mov     word ptr [esi], ax
1000ec63  sar     ebp, 0x10
1000ec66  and     ebp, ecx
1000ec68  mov     ecx, dword ptr [esp + 0x44]
1000ec6c  shl     ebp, cl
1000ec6e  mov     ecx, dword ptr [esp + 0x48]
1000ec72  xor     eax, eax
1000ec74  sar     ebx, 0x10
1000ec77  and     ebx, ecx
1000ec79  mov     ecx, dword ptr [esp + 0x4c]
1000ec7d  add     ebp, ebx
1000ec7f  xor     edx, edx
1000ec81  mov     dx, word ptr [edi]
1000ec84  add     esi, 2
1000ec87  mov     ax, word ptr [ecx + ebp*2]
1000ec8b  mov     ebp, edx
1000ec8d  mov     ebx, eax
1000ec8f  mov     ecx, eax
1000ec91  shr     ebx, 8
1000ec94  and     ebx, 0xf
1000ec97  mov     dword ptr [esp + 0x38], esi
1000ec9b  imul    ebx, dword ptr [0x10194310]
1000eca2  shr     ecx, 0xc
1000eca5  mov     esi, 0x10
1000ecaa  mov     dword ptr [0x10194304], ecx
1000ecb0  sar     ebp, 8
1000ecb3  sub     esi, ecx
1000ecb5  and     ebp, 0xf8
1000ecbb  mov     dword ptr [0x1019431c], esi
1000ecc1  imul    ebp, esi
1000ecc4  shr     ebx, 0x13
1000ecc7  mov     esi, eax
1000ecc9  imul    ebx, ecx
1000eccc  shr     esi, 4
1000eccf  and     esi, 0xf
1000ecd2  and     eax, 0xf
1000ecd5  imul    esi, dword ptr [0x1019430c]
1000ecdc  imul    eax, dword ptr [0x10194308]
1000ece3  add     ebx, ebp
1000ece5  mov     ebp, edx
1000ece7  sar     ebp, 3
1000ecea  shr     esi, 0x13
1000eced  and     ebp, 0xfc
1000ecf3  imul    esi, ecx
1000ecf6  imul    ebp, dword ptr [0x1019431c]
1000ecfd  and     edx, 0x1f
1000ed00  add     esi, ebp
1000ed02  shr     eax, 0x13
1000ed05  shl     edx, 3
1000ed08  imul    eax, ecx
1000ed0b  imul    edx, dword ptr [0x1019431c]
1000ed12  shl     ebx, 4
1000ed15  and     ebx, 0xf81f
1000ed1b  mov     ebp, dword ptr [esp + 0x20]
1000ed1f  sar     esi, 1
1000ed21  or      ebx, esi
1000ed23  mov     esi, dword ptr [esp + 0x38]
1000ed27  add     eax, edx
1000ed29  and     ebx, 0xffe0
1000ed2f  sar     eax, 7
1000ed32  or      ebx, eax
1000ed34  mov     word ptr [edi], bx
1000ed37  mov     ebx, dword ptr [esp + 0x1c]
1000ed3b  add     edi, 2
1000ed3e  jmp     0x1000ed46
1000ed40  add     esi, 2
1000ed43  add     edi, 2
1000ed46  mov     edx, dword ptr [esp + 0x28]
1000ed4a  mov     eax, dword ptr [0x10194310]
1000ed4f  mov     ecx, dword ptr [esp + 0x2c]
1000ed53  add     ebx, edx
1000ed55  mov     edx, dword ptr [esp + 0x50]
1000ed59  add     ebp, ecx
1000ed5b  mov     ecx, dword ptr [0x1019430c]
1000ed61  add     eax, edx
1000ed63  mov     edx, dword ptr [0x10194308]
1000ed69  mov     dword ptr [0x10194310], eax
1000ed6e  mov     eax, dword ptr [esp + 0x54]
1000ed72  mov     dword ptr [esp + 0x1c], ebx
1000ed76  add     ecx, eax
1000ed78  mov     eax, dword ptr [esp + 0x3c]
1000ed7c  mov     dword ptr [0x1019430c], ecx
1000ed82  mov     ecx, dword ptr [esp + 0x58]
1000ed86  add     edx, ecx
1000ed88  mov     ecx, dword ptr [esp + 0x30]
1000ed8c  mov     dword ptr [0x10194308], edx
1000ed92  mov     edx, dword ptr [esp + 0x14]
1000ed96  add     edx, ecx
1000ed98  dec     eax
1000ed99  mov     dword ptr [esp + 0x20], ebp
1000ed9d  mov     dword ptr [esp + 0x14], edx
1000eda1  mov     dword ptr [esp + 0x3c], eax
1000eda5  jne     0x1000ec4a
1000edab  mov     eax, dword ptr [esp + 0x24]
1000edaf  cmp     dword ptr [esp + 0x10], eax
1000edb3  jg      0x1000eba2
1000edb9  mov     ecx, dword ptr [0x10194708]
1000edbf  mov     edx, dword ptr [esp + 0x10]
1000edc3  test    edx, edx
1000edc5  jle     0x1000efee
1000edcb  mov     eax, dword ptr [0x101943a4]
1000edd0  imul    eax, edx
1000edd3  add     ecx, eax
1000edd5  or      eax, 0xffffffff
1000edd8  mov     dword ptr [0x10194708], ecx
1000edde  or      ch, 1
1000ede1  sar     ecx, 8
1000ede4  xor     edx, edx
1000ede6  div     ecx
1000ede8  mov     edx, dword ptr [0x101943a8]
1000edee  mov     ecx, dword ptr [0x10194710]
1000edf4  imul    edx, dword ptr [esp + 0x10]
1000edf9  add     ecx, edx
1000edfb  mov     edx, dword ptr [esp + 0x10]
1000edff  mov     dword ptr [0x10194710], ecx
1000ee05  sar     ecx, 0x10
1000ee08  mov     edx, dword ptr [edx*4 + 0x101944f4]
1000ee0f  mov     dword ptr [esp + 0x64], edx
1000ee13  shr     eax, 2
1000ee16  imul    ecx, eax
1000ee19  mov     dword ptr [0x10194704], ecx
1000ee1f  sub     ecx, ebx
1000ee21  sar     ecx, 0xc
1000ee24  imul    ecx, edx
1000ee27  mov     edx, dword ptr [0x101943ac]
1000ee2d  imul    edx, dword ptr [esp + 0x10]
1000ee32  sar     ecx, 4
1000ee35  mov     dword ptr [esp + 0x28], ecx
1000ee39  mov     ecx, dword ptr [0x10194714]
1000ee3f  add     ecx, edx
1000ee41  mov     edx, dword ptr [esp + 0x64]
1000ee45  mov     dword ptr [0x10194714], ecx
1000ee4b  sar     ecx, 0x10
1000ee4e  imul    ecx, eax
1000ee51  mov     dword ptr [0x1019470c], ecx
1000ee57  sub     ecx, ebp
1000ee59  sar     ecx, 0xc
1000ee5c  imul    ecx, edx
1000ee5f  sar     eax, 4
1000ee62  imul    eax, dword ptr [esp + 0x34]
1000ee67  sar     ecx, 4
1000ee6a  mov     dword ptr [esp + 0x2c], ecx
1000ee6e  mov     ecx, dword ptr [esp + 0x14]
1000ee72  sub     eax, ecx
1000ee74  sar     eax, 0xc
1000ee77  imul    eax, edx
1000ee7a  sar     eax, 4
1000ee7d  mov     dword ptr [esp + 0x30], eax
1000ee81  mov     eax, dword ptr [esp + 0x10]
1000ee85  test    eax, eax
1000ee87  jle     0x1000efee
1000ee8d  mov     dword ptr [esp + 0x3c], eax
1000ee91  mov     eax, dword ptr [esp + 0x14]
1000ee95  xor     ecx, ecx
1000ee97  mov     cx, word ptr [esi]
1000ee9a  sar     eax, 0x10
1000ee9d  cmp     ecx, eax
1000ee9f  jle     0x1000ef85
1000eea5  mov     ecx, dword ptr [esp + 0x40]
1000eea9  mov     word ptr [esi], ax
1000eeac  sar     ebp, 0x10
1000eeaf  and     ebp, ecx
1000eeb1  mov     ecx, dword ptr [esp + 0x44]
1000eeb5  shl     ebp, cl
1000eeb7  mov     ecx, dword ptr [esp + 0x48]
1000eebb  xor     eax, eax
1000eebd  sar     ebx, 0x10
1000eec0  and     ebx, ecx
1000eec2  mov     ecx, dword ptr [esp + 0x4c]
1000eec6  add     ebp, ebx
1000eec8  xor     edx, edx
1000eeca  mov     dx, word ptr [edi]
1000eecd  add     esi, 2
1000eed0  mov     ax, word ptr [ecx + ebp*2]
1000eed4  mov     ebp, edx
1000eed6  mov     ebx, eax
1000eed8  mov     ecx, eax
1000eeda  shr     ebx, 8
1000eedd  and     ebx, 0xf
1000eee0  mov     dword ptr [esp + 0x38], esi
1000eee4  imul    ebx, dword ptr [0x10194310]
1000eeeb  shr     ecx, 0xc
1000eeee  mov     esi, 0x10
1000eef3  mov     dword ptr [0x10194304], ecx
1000eef9  sar     ebp, 8
1000eefc  sub     esi, ecx
1000eefe  and     ebp, 0xf8
1000ef04  shr     ebx, 0x13
1000ef07  imul    ebp, esi
1000ef0a  imul    ebx, ecx
1000ef0d  add     ebx, ebp
1000ef0f  mov     ebp, eax
1000ef11  shr     ebp, 4
1000ef14  and     ebp, 0xf
1000ef17  and     eax, 0xf
1000ef1a  imul    ebp, dword ptr [0x1019430c]
1000ef21  imul    eax, dword ptr [0x10194308]
1000ef28  shr     ebp, 0x13
1000ef2b  imul    ebp, ecx
1000ef2e  mov     ecx, edx
1000ef30  and     edx, 0x1f
1000ef33  sar     ecx, 3
1000ef36  and     ecx, 0xfc
1000ef3c  mov     dword ptr [0x1019431c], esi
1000ef42  imul    ecx, esi
1000ef45  shr     eax, 0x13
1000ef48  imul    eax, dword ptr [0x10194304]
1000ef4f  shl     edx, 3
1000ef52  imul    edx, esi
1000ef55  shl     ebx, 4
1000ef58  add     ebp, ecx
1000ef5a  and     ebx, 0xf81f
1000ef60  sar     ebp, 1
1000ef62  mov     esi, dword ptr [esp + 0x38]
1000ef66  or      ebx, ebp
1000ef68  mov     ebp, dword ptr [esp + 0x20]
1000ef6c  add     eax, edx
1000ef6e  and     ebx, 0xffe0
1000ef74  sar     eax, 7
1000ef77  or      ebx, eax
1000ef79  mov     word ptr [edi], bx
1000ef7c  mov     ebx, dword ptr [esp + 0x1c]
1000ef80  add     edi, 2
1000ef83  jmp     0x1000ef8b
1000ef85  add     esi, 2
1000ef88  add     edi, 2
1000ef8b  mov     edx, dword ptr [esp + 0x28]
1000ef8f  mov     eax, dword ptr [0x10194310]
1000ef94  mov     ecx, dword ptr [esp + 0x2c]
1000ef98  add     ebx, edx
1000ef9a  mov     edx, dword ptr [esp + 0x50]
1000ef9e  add     ebp, ecx
1000efa0  mov     ecx, dword ptr [0x1019430c]
1000efa6  add     eax, edx
1000efa8  mov     dword ptr [0x10194310], eax
1000efad  mov     eax, dword ptr [esp + 0x54]
1000efb1  add     ecx, eax
1000efb3  mov     eax, dword ptr [0x10194308]
1000efb8  mov     edx, dword ptr [esp + 0x30]
1000efbc  mov     dword ptr [0x1019430c], ecx
1000efc2  mov     ecx, dword ptr [esp + 0x58]
1000efc6  mov     dword ptr [esp + 0x1c], ebx
1000efca  add     eax, ecx
1000efcc  mov     ecx, dword ptr [esp + 0x3c]
1000efd0  mov     dword ptr [0x10194308], eax
1000efd5  mov     eax, dword ptr [esp + 0x14]
1000efd9  add     eax, edx
1000efdb  dec     ecx
1000efdc  mov     dword ptr [esp + 0x20], ebp
1000efe0  mov     dword ptr [esp + 0x14], eax
1000efe4  mov     dword ptr [esp + 0x3c], ecx
1000efe8  jne     0x1000ee95
1000efee  pop     edi
1000efef  pop     esi
1000eff0  pop     ebp
1000eff1  pop     ebx
1000eff2  add     esp, 0x58
1000eff5  ret     

; ---- Rop23_555  0x1000f000, 1498 bytes
1000f000  sub     esp, 0x48
1000f003  mov     ecx, dword ptr [0x101944b4]
1000f009  mov     eax, dword ptr [0x10194380]
1000f00e  mov     edx, dword ptr [0x101944b8]
1000f014  mov     dword ptr [esp + 0x30], ecx
1000f018  mov     ecx, dword ptr [0x101944a0]
1000f01e  push    ebx
1000f01f  mov     dword ptr [esp + 0x38], ecx
1000f023  mov     ecx, dword ptr [0x10194388]
1000f029  push    ebp
1000f02a  mov     ebp, dword ptr [0x10194384]
1000f030  mov     dword ptr [esp + 0x1c], eax
1000f034  mov     eax, dword ptr [0x101944b0]
1000f039  mov     dword ptr [esp + 0x30], edx
1000f03d  mov     edx, dword ptr [0x101944ac]
1000f043  push    esi
1000f044  mov     esi, dword ptr [0x1019449c]
1000f04a  test    ecx, ecx
1000f04c  push    edi
1000f04d  mov     dword ptr [esp + 0x54], ebp
1000f051  mov     dword ptr [esp + 0x10], eax
1000f055  mov     dword ptr [esp + 0x3c], edx
1000f059  je      0x1000f0ed
1000f05f  mov     edi, dword ptr [0x10194710]
1000f065  mov     ebx, dword ptr [0x10194714]
1000f06b  mov     ecx, dword ptr [0x101943ac]
1000f071  mov     ebp, eax
1000f073  mov     eax, dword ptr [0x101943a8]
1000f078  mov     dword ptr [esp + 0x10], ebp
1000f07c  mov     dword ptr [esp + 0x18], edi
1000f080  mov     dword ptr [esp + 0x20], ebx
1000f084  mov     dword ptr [esp + 0x14], eax
1000f088  mov     dword ptr [esp + 0x1c], ecx
1000f08c  mov     dword ptr [0x10194704], edi
1000f092  mov     dword ptr [0x1019470c], ebx
1000f098  call    0x10015d70   ; Rop_SetupConstants
1000f09d  mov     edx, dword ptr [0x10194318]
1000f0a3  mov     eax, dword ptr [0x10194320]
1000f0a8  mov     ecx, dword ptr [0x10194314]
1000f0ae  mov     dword ptr [0x10194310], edx
1000f0b4  mov     edx, dword ptr [esp + 0x14]
1000f0b8  mov     dword ptr [0x1019430c], eax
1000f0bd  mov     eax, dword ptr [esp + 0x10]
1000f0c1  mov     dword ptr [0x10194308], ecx
1000f0c7  mov     ecx, dword ptr [esp + 0x1c]
1000f0cb  imul    edx, eax
1000f0ce  imul    ecx, eax
1000f0d1  mov     ebp, dword ptr [ebp*4 + 0x101944f4]
1000f0d8  add     edx, edi
1000f0da  add     ecx, ebx
1000f0dc  mov     dword ptr [0x10194704], edx
1000f0e2  mov     dword ptr [0x1019470c], ecx
1000f0e8  jmp     0x1000f446
1000f0ed  mov     ecx, dword ptr [0x10194708]
1000f0f3  or      eax, 0xffffffff
1000f0f6  or      ch, 1
1000f0f9  xor     edx, edx
1000f0fb  sar     ecx, 8
1000f0fe  div     ecx
1000f100  mov     edi, dword ptr [0x10194710]
1000f106  mov     ebx, dword ptr [0x10194714]
1000f10c  sar     edi, 0x10
1000f10f  sar     ebx, 0x10
1000f112  shr     eax, 2
1000f115  imul    edi, eax
1000f118  imul    ebx, eax
1000f11b  mov     dword ptr [0x10194704], edi
1000f121  mov     dword ptr [0x1019470c], ebx
1000f127  mov     dword ptr [esp + 0x18], edi
1000f12b  mov     dword ptr [esp + 0x20], ebx
1000f12f  call    0x10015d70   ; Rop_SetupConstants
1000f134  mov     eax, dword ptr [0x10194320]
1000f139  mov     ecx, dword ptr [0x10194314]
1000f13f  mov     edx, dword ptr [0x10194318]
1000f145  mov     dword ptr [0x1019430c], eax
1000f14a  mov     eax, dword ptr [esp + 0x10]
1000f14e  mov     dword ptr [0x10194308], ecx
1000f154  mov     ecx, dword ptr [esp + 0x24]
1000f158  mov     dword ptr [0x10194310], edx
1000f15e  cmp     eax, ecx
1000f160  jle     0x1000f3a7
1000f166  mov     edx, dword ptr [0x101943a8]
1000f16c  mov     eax, dword ptr [0x101943a4]
1000f171  mov     ecx, ebp
1000f173  shl     edx, cl
1000f175  shl     eax, cl
1000f177  mov     dword ptr [esp + 0x4c], edx
1000f17b  mov     edx, dword ptr [0x101943ac]
1000f181  shl     edx, cl
1000f183  mov     dword ptr [esp + 0x48], eax
1000f187  mov     dword ptr [esp + 0x50], edx
1000f18b  jmp     0x1000f191
1000f18d  mov     eax, dword ptr [esp + 0x48]
1000f191  mov     ecx, dword ptr [0x10194708]
1000f197  xor     edx, edx
1000f199  add     ecx, eax
1000f19b  or      eax, 0xffffffff
1000f19e  mov     dword ptr [0x10194708], ecx
1000f1a4  or      ch, 1
1000f1a7  sar     ecx, 8
1000f1aa  div     ecx
1000f1ac  mov     edx, dword ptr [esp + 0x24]
1000f1b0  mov     ecx, dword ptr [esp + 0x10]
1000f1b4  sub     ecx, edx
1000f1b6  mov     edx, dword ptr [esp + 0x4c]
1000f1ba  mov     dword ptr [esp + 0x10], ecx
1000f1be  mov     ecx, dword ptr [0x10194710]
1000f1c4  add     ecx, edx
1000f1c6  mov     dword ptr [0x10194710], ecx
1000f1cc  sar     ecx, 0x10
1000f1cf  shr     eax, 2
1000f1d2  imul    ecx, eax
1000f1d5  mov     edx, ecx
1000f1d7  mov     ecx, ebp
1000f1d9  mov     dword ptr [0x10194704], edx
1000f1df  sub     edx, edi
1000f1e1  sar     edx, cl
1000f1e3  mov     ecx, dword ptr [0x10194714]
1000f1e9  mov     dword ptr [esp + 0x14], edx
1000f1ed  mov     edx, dword ptr [esp + 0x50]
1000f1f1  add     ecx, edx
1000f1f3  mov     dword ptr [0x10194714], ecx
1000f1f9  sar     ecx, 0x10
1000f1fc  imul    ecx, eax
1000f1ff  mov     eax, ecx
1000f201  mov     ecx, ebp
1000f203  mov     dword ptr [0x1019470c], eax
1000f208  sub     eax, ebx
1000f20a  sar     eax, cl
1000f20c  mov     dword ptr [esp + 0x1c], eax
1000f210  call    0x10015d70   ; Rop_SetupConstants
1000f215  mov     eax, dword ptr [0x10194318]
1000f21a  mov     ecx, dword ptr [0x10194310]
1000f220  sub     eax, ecx
1000f222  mov     ecx, ebp
1000f224  sar     eax, cl
1000f226  mov     ecx, dword ptr [0x1019430c]
1000f22c  mov     dword ptr [esp + 0x28], eax
1000f230  mov     eax, dword ptr [0x10194320]
1000f235  sub     eax, ecx
1000f237  mov     ecx, ebp
1000f239  sar     eax, cl
1000f23b  mov     ecx, dword ptr [0x10194308]
1000f241  mov     dword ptr [esp + 0x2c], eax
1000f245  mov     eax, dword ptr [0x10194314]
1000f24a  sub     eax, ecx
1000f24c  mov     ecx, ebp
1000f24e  sar     eax, cl
1000f250  mov     dword ptr [esp + 0x30], eax
1000f254  mov     eax, dword ptr [esp + 0x24]
1000f258  test    eax, eax
1000f25a  jle     0x1000f399
1000f260  mov     dword ptr [esp + 0x34], eax
1000f264  mov     ecx, dword ptr [esp + 0x38]
1000f268  xor     eax, eax
1000f26a  sar     ebx, 0x10
1000f26d  and     ebx, ecx
1000f26f  mov     ecx, dword ptr [esp + 0x3c]
1000f273  shl     ebx, cl
1000f275  mov     ecx, dword ptr [esp + 0x40]
1000f279  xor     edx, edx
1000f27b  sar     edi, 0x10
1000f27e  and     edi, ecx
1000f280  mov     ecx, dword ptr [esp + 0x44]
1000f284  add     ebx, edi
1000f286  mov     dx, word ptr [esi]
1000f289  mov     ebp, edx
1000f28b  mov     edi, 0x10
1000f290  mov     ax, word ptr [ecx + ebx*2]
1000f294  add     esi, 2
1000f297  mov     ebx, eax
1000f299  mov     ecx, eax
1000f29b  shr     ebx, 8
1000f29e  and     ebx, 0xf
1000f2a1  imul    ebx, dword ptr [0x10194310]
1000f2a8  shr     ecx, 0xc
1000f2ab  sar     ebp, 7
1000f2ae  sub     edi, ecx
1000f2b0  and     ebp, 0xf8
1000f2b6  mov     dword ptr [0x1019431c], edi
1000f2bc  imul    ebp, edi
1000f2bf  shr     ebx, 0x13
1000f2c2  mov     edi, eax
1000f2c4  imul    ebx, ecx
1000f2c7  shr     edi, 4
1000f2ca  and     edi, 0xf
1000f2cd  and     eax, 0xf
1000f2d0  imul    edi, dword ptr [0x1019430c]
1000f2d7  imul    eax, dword ptr [0x10194308]
1000f2de  add     ebx, ebp
1000f2e0  mov     ebp, edx
1000f2e2  sar     ebp, 2
1000f2e5  shr     edi, 0x13
1000f2e8  and     ebp, 0xf8
1000f2ee  imul    edi, ecx
1000f2f1  imul    ebp, dword ptr [0x1019431c]
1000f2f8  and     edx, 0x1f
1000f2fb  add     edi, ebp
1000f2fd  shr     eax, 0x13
1000f300  shl     edx, 3
1000f303  imul    eax, ecx
1000f306  imul    edx, dword ptr [0x1019431c]
1000f30d  shl     ebx, 3
1000f310  and     ebx, 0xfc1f
1000f316  add     eax, edx
1000f318  mov     edx, dword ptr [esp + 0x14]
1000f31c  mov     dword ptr [0x10194304], ecx
1000f322  sar     edi, 2
1000f325  or      ebx, edi
1000f327  mov     edi, dword ptr [esp + 0x18]
1000f32b  and     ebx, 0xffe0
1000f331  mov     ecx, dword ptr [esp + 0x1c]
1000f335  sar     eax, 7
1000f338  or      ebx, eax
1000f33a  add     edi, edx
1000f33c  mov     edx, dword ptr [esp + 0x28]
1000f340  mov     word ptr [esi - 2], bx
1000f344  mov     eax, dword ptr [0x10194310]
1000f349  mov     ebx, dword ptr [esp + 0x20]
1000f34d  mov     ebp, dword ptr [0x1019430c]
1000f353  add     eax, edx
1000f355  mov     edx, dword ptr [0x10194308]
1000f35b  mov     dword ptr [0x10194310], eax
1000f360  mov     eax, dword ptr [esp + 0x2c]
1000f364  add     ebx, ecx
1000f366  mov     ecx, dword ptr [esp + 0x30]
1000f36a  add     ebp, eax
1000f36c  mov     eax, dword ptr [esp + 0x34]
1000f370  add     edx, ecx
1000f372  mov     dword ptr [esp + 0x18], edi
1000f376  mov     dword ptr [esp + 0x20], ebx
1000f37a  mov     dword ptr [0x1019430c], ebp
1000f380  mov     dword ptr [0x10194308], edx
1000f386  dec     eax
1000f387  mov     dword ptr [esp + 0x34], eax
1000f38b  jne     0x1000f264
1000f391  mov     ebp, dword ptr [esp + 0x54]
1000f395  mov     eax, dword ptr [esp + 0x24]
1000f399  mov     ecx, dword ptr [esp + 0x10]
1000f39d  cmp     ecx, eax
1000f39f  jg      0x1000f18d
1000f3a5  mov     eax, ecx
1000f3a7  test    eax, eax
1000f3a9  jle     0x1000f5d2
1000f3af  mov     edx, dword ptr [0x101943a4]
1000f3b5  mov     ecx, dword ptr [0x10194708]
1000f3bb  imul    edx, eax
1000f3be  mov     ebp, dword ptr [eax*4 + 0x101944f4]
1000f3c5  add     ecx, edx
1000f3c7  mov     dword ptr [0x10194708], ecx
1000f3cd  or      ch, 1
1000f3d0  sar     ecx, 8
1000f3d3  or      eax, 0xffffffff
1000f3d6  xor     edx, edx
1000f3d8  div     ecx
1000f3da  mov     edx, dword ptr [0x101943a8]
1000f3e0  mov     ecx, dword ptr [0x10194710]
1000f3e6  imul    edx, dword ptr [esp + 0x10]
1000f3eb  add     ecx, edx
1000f3ed  mov     edx, dword ptr [0x101943ac]
1000f3f3  mov     dword ptr [0x10194710], ecx
1000f3f9  imul    edx, dword ptr [esp + 0x10]
1000f3fe  sar     ecx, 0x10
1000f401  shr     eax, 2
1000f404  imul    ecx, eax
1000f407  mov     dword ptr [0x10194704], ecx
1000f40d  sub     ecx, edi
1000f40f  sar     ecx, 0xc
1000f412  imul    ecx, ebp
1000f415  sar     ecx, 4
1000f418  mov     dword ptr [esp + 0x14], ecx
1000f41c  mov     ecx, dword ptr [0x10194714]
1000f422  add     ecx, edx
1000f424  mov     dword ptr [0x10194714], ecx
1000f42a  sar     ecx, 0x10
1000f42d  imul    ecx, eax
1000f430  mov     eax, ecx
1000f432  mov     dword ptr [0x1019470c], eax
1000f437  sub     eax, ebx
1000f439  sar     eax, 0xc
1000f43c  imul    eax, ebp
1000f43f  sar     eax, 4
1000f442  mov     dword ptr [esp + 0x1c], eax
1000f446  call    0x10015d70   ; Rop_SetupConstants
1000f44b  mov     eax, dword ptr [0x10194318]
1000f450  mov     edx, dword ptr [0x10194310]
1000f456  sub     eax, edx
1000f458  mov     ecx, dword ptr [0x1019430c]
1000f45e  sar     eax, 0xc
1000f461  imul    eax, ebp
1000f464  sar     eax, 4
1000f467  mov     dword ptr [esp + 0x28], eax
1000f46b  mov     eax, dword ptr [0x10194320]
1000f470  sub     eax, ecx
1000f472  mov     edx, dword ptr [0x10194308]
1000f478  sar     eax, 0xc
1000f47b  imul    eax, ebp
1000f47e  sar     eax, 4
1000f481  mov     dword ptr [esp + 0x2c], eax
1000f485  mov     eax, dword ptr [0x10194314]
1000f48a  sub     eax, edx
1000f48c  sar     eax, 0xc
1000f48f  imul    eax, ebp
1000f492  sar     eax, 4
1000f495  mov     dword ptr [esp + 0x30], eax
1000f499  mov     eax, dword ptr [esp + 0x10]
1000f49d  test    eax, eax
1000f49f  jle     0x1000f5d2
1000f4a5  mov     dword ptr [esp + 0x34], eax
1000f4a9  mov     ecx, dword ptr [esp + 0x38]
1000f4ad  xor     eax, eax
1000f4af  sar     ebx, 0x10
1000f4b2  and     ebx, ecx
1000f4b4  mov     ecx, dword ptr [esp + 0x3c]
1000f4b8  shl     ebx, cl
1000f4ba  mov     ecx, dword ptr [esp + 0x40]
1000f4be  xor     edx, edx
1000f4c0  sar     edi, 0x10
1000f4c3  and     edi, ecx
1000f4c5  mov     ecx, dword ptr [esp + 0x44]
1000f4c9  add     ebx, edi
1000f4cb  mov     dx, word ptr [esi]
1000f4ce  mov     ebp, edx
1000f4d0  add     esi, 2
1000f4d3  mov     ax, word ptr [ecx + ebx*2]
1000f4d7  mov     ecx, 0x10
1000f4dc  mov     ebx, eax
1000f4de  mov     edi, eax
1000f4e0  shr     ebx, 8
1000f4e3  and     ebx, 0xf
1000f4e6  imul    ebx, dword ptr [0x10194310]
1000f4ed  shr     edi, 0xc
1000f4f0  sar     ebp, 7
1000f4f3  sub     ecx, edi
1000f4f5  and     ebp, 0xf8
1000f4fb  shr     ebx, 0x13
1000f4fe  imul    ebp, ecx
1000f501  imul    ebx, edi
1000f504  add     ebx, ebp
1000f506  mov     ebp, eax
1000f508  shr     ebp, 4
1000f50b  and     ebp, 0xf
1000f50e  and     eax, 0xf
1000f511  imul    ebp, dword ptr [0x1019430c]
1000f518  imul    eax, dword ptr [0x10194308]
1000f51f  shr     ebp, 0x13
1000f522  mov     dword ptr [0x10194304], edi
1000f528  imul    ebp, edi
1000f52b  mov     edi, edx
1000f52d  and     edx, 0x1f
1000f530  sar     edi, 2
1000f533  and     edi, 0xf8
1000f539  mov     dword ptr [0x1019431c], ecx
1000f53f  imul    edi, ecx
1000f542  shr     eax, 0x13
1000f545  imul    eax, dword ptr [0x10194304]
1000f54c  shl     edx, 3
1000f54f  imul    edx, ecx
1000f552  shl     ebx, 3
1000f555  add     ebp, edi
1000f557  mov     edi, dword ptr [esp + 0x18]
1000f55b  and     ebx, 0xfc1f
1000f561  add     eax, edx
1000f563  mov     edx, dword ptr [esp + 0x14]
1000f567  mov     ecx, dword ptr [esp + 0x1c]
1000f56b  sar     ebp, 2
1000f56e  or      ebx, ebp
1000f570  add     edi, edx
1000f572  mov     edx, dword ptr [esp + 0x28]
1000f576  and     ebx, 0xffe0
1000f57c  sar     eax, 7
1000f57f  or      ebx, eax
1000f581  mov     dword ptr [esp + 0x18], edi
1000f585  mov     word ptr [esi - 2], bx
1000f589  mov     eax, dword ptr [0x10194310]
1000f58e  mov     ebx, dword ptr [esp + 0x20]
1000f592  mov     ebp, dword ptr [0x1019430c]
1000f598  add     eax, edx
1000f59a  mov     edx, dword ptr [0x10194308]
1000f5a0  mov     dword ptr [0x10194310], eax
1000f5a5  mov     eax, dword ptr [esp + 0x2c]
1000f5a9  add     ebx, ecx
1000f5ab  mov     ecx, dword ptr [esp + 0x30]
1000f5af  add     ebp, eax
1000f5b1  mov     eax, dword ptr [esp + 0x34]
1000f5b5  add     edx, ecx
1000f5b7  mov     dword ptr [esp + 0x20], ebx
1000f5bb  mov     dword ptr [0x1019430c], ebp
1000f5c1  mov     dword ptr [0x10194308], edx
1000f5c7  dec     eax
1000f5c8  mov     dword ptr [esp + 0x34], eax
1000f5cc  jne     0x1000f4a9
1000f5d2  pop     edi
1000f5d3  pop     esi
1000f5d4  pop     ebp
1000f5d5  pop     ebx
1000f5d6  add     esp, 0x48
1000f5d9  ret     

; ---- Rop23_565  0x1000f5e0, 1496 bytes
1000f5e0  sub     esp, 0x48
1000f5e3  mov     ecx, dword ptr [0x101944b4]
1000f5e9  mov     eax, dword ptr [0x10194380]
1000f5ee  mov     edx, dword ptr [0x101944b8]
1000f5f4  mov     dword ptr [esp + 0x30], ecx
1000f5f8  mov     ecx, dword ptr [0x101944a0]
1000f5fe  push    ebx
1000f5ff  mov     dword ptr [esp + 0x38], ecx
1000f603  mov     ecx, dword ptr [0x10194388]
1000f609  push    ebp
1000f60a  mov     ebp, dword ptr [0x10194384]
1000f610  mov     dword ptr [esp + 0x1c], eax
1000f614  mov     eax, dword ptr [0x101944b0]
1000f619  mov     dword ptr [esp + 0x30], edx
1000f61d  mov     edx, dword ptr [0x101944ac]
1000f623  push    esi
1000f624  mov     esi, dword ptr [0x1019449c]
1000f62a  test    ecx, ecx
1000f62c  push    edi
1000f62d  mov     dword ptr [esp + 0x54], ebp
1000f631  mov     dword ptr [esp + 0x10], eax
1000f635  mov     dword ptr [esp + 0x3c], edx
1000f639  je      0x1000f6cd
1000f63f  mov     edi, dword ptr [0x10194710]
1000f645  mov     ebx, dword ptr [0x10194714]
1000f64b  mov     ecx, dword ptr [0x101943ac]
1000f651  mov     ebp, eax
1000f653  mov     eax, dword ptr [0x101943a8]
1000f658  mov     dword ptr [esp + 0x10], ebp
1000f65c  mov     dword ptr [esp + 0x18], edi
1000f660  mov     dword ptr [esp + 0x20], ebx
1000f664  mov     dword ptr [esp + 0x14], eax
1000f668  mov     dword ptr [esp + 0x1c], ecx
1000f66c  mov     dword ptr [0x10194704], edi
1000f672  mov     dword ptr [0x1019470c], ebx
1000f678  call    0x10015d70   ; Rop_SetupConstants
1000f67d  mov     edx, dword ptr [0x10194318]
1000f683  mov     eax, dword ptr [0x10194320]
1000f688  mov     ecx, dword ptr [0x10194314]
1000f68e  mov     dword ptr [0x10194310], edx
1000f694  mov     edx, dword ptr [esp + 0x14]
1000f698  mov     dword ptr [0x1019430c], eax
1000f69d  mov     eax, dword ptr [esp + 0x10]
1000f6a1  mov     dword ptr [0x10194308], ecx
1000f6a7  mov     ecx, dword ptr [esp + 0x1c]
1000f6ab  imul    edx, eax
1000f6ae  imul    ecx, eax
1000f6b1  mov     ebp, dword ptr [ebp*4 + 0x101944f4]
1000f6b8  add     edx, edi
1000f6ba  add     ecx, ebx
1000f6bc  mov     dword ptr [0x10194704], edx
1000f6c2  mov     dword ptr [0x1019470c], ecx
1000f6c8  jmp     0x1000fa25
1000f6cd  mov     ecx, dword ptr [0x10194708]
1000f6d3  or      eax, 0xffffffff
1000f6d6  or      ch, 1
1000f6d9  xor     edx, edx
1000f6db  sar     ecx, 8
1000f6de  div     ecx
1000f6e0  mov     edi, dword ptr [0x10194710]
1000f6e6  mov     ebx, dword ptr [0x10194714]
1000f6ec  sar     edi, 0x10
1000f6ef  sar     ebx, 0x10
1000f6f2  shr     eax, 2
1000f6f5  imul    edi, eax
1000f6f8  imul    ebx, eax
1000f6fb  mov     dword ptr [0x10194704], edi
1000f701  mov     dword ptr [0x1019470c], ebx
1000f707  mov     dword ptr [esp + 0x18], edi
1000f70b  mov     dword ptr [esp + 0x20], ebx
1000f70f  call    0x10015d70   ; Rop_SetupConstants
1000f714  mov     eax, dword ptr [0x10194320]
1000f719  mov     ecx, dword ptr [0x10194314]
1000f71f  mov     edx, dword ptr [0x10194318]
1000f725  mov     dword ptr [0x1019430c], eax
1000f72a  mov     eax, dword ptr [esp + 0x10]
1000f72e  mov     dword ptr [0x10194308], ecx
1000f734  mov     ecx, dword ptr [esp + 0x24]
1000f738  mov     dword ptr [0x10194310], edx
1000f73e  cmp     eax, ecx
1000f740  jle     0x1000f986
1000f746  mov     edx, dword ptr [0x101943a8]
1000f74c  mov     eax, dword ptr [0x101943a4]
1000f751  mov     ecx, ebp
1000f753  shl     edx, cl
1000f755  shl     eax, cl
1000f757  mov     dword ptr [esp + 0x4c], edx
1000f75b  mov     edx, dword ptr [0x101943ac]
1000f761  shl     edx, cl
1000f763  mov     dword ptr [esp + 0x48], eax
1000f767  mov     dword ptr [esp + 0x50], edx
1000f76b  jmp     0x1000f771
1000f76d  mov     eax, dword ptr [esp + 0x48]
1000f771  mov     ecx, dword ptr [0x10194708]
1000f777  xor     edx, edx
1000f779  add     ecx, eax
1000f77b  or      eax, 0xffffffff
1000f77e  mov     dword ptr [0x10194708], ecx
1000f784  or      ch, 1
1000f787  sar     ecx, 8
1000f78a  div     ecx
1000f78c  mov     edx, dword ptr [esp + 0x24]
1000f790  mov     ecx, dword ptr [esp + 0x10]
1000f794  sub     ecx, edx
1000f796  mov     edx, dword ptr [esp + 0x4c]
1000f79a  mov     dword ptr [esp + 0x10], ecx
1000f79e  mov     ecx, dword ptr [0x10194710]
1000f7a4  add     ecx, edx
1000f7a6  mov     dword ptr [0x10194710], ecx
1000f7ac  sar     ecx, 0x10
1000f7af  shr     eax, 2
1000f7b2  imul    ecx, eax
1000f7b5  mov     edx, ecx
1000f7b7  mov     ecx, ebp
1000f7b9  mov     dword ptr [0x10194704], edx
1000f7bf  sub     edx, edi
1000f7c1  sar     edx, cl
1000f7c3  mov     ecx, dword ptr [0x10194714]
1000f7c9  mov     dword ptr [esp + 0x14], edx
1000f7cd  mov     edx, dword ptr [esp + 0x50]
1000f7d1  add     ecx, edx
1000f7d3  mov     dword ptr [0x10194714], ecx
1000f7d9  sar     ecx, 0x10
1000f7dc  imul    ecx, eax
1000f7df  mov     eax, ecx
1000f7e1  mov     ecx, ebp
1000f7e3  mov     dword ptr [0x1019470c], eax
1000f7e8  sub     eax, ebx
1000f7ea  sar     eax, cl
1000f7ec  mov     dword ptr [esp + 0x1c], eax
1000f7f0  call    0x10015d70   ; Rop_SetupConstants
1000f7f5  mov     eax, dword ptr [0x10194318]
1000f7fa  mov     ecx, dword ptr [0x10194310]
1000f800  sub     eax, ecx
1000f802  mov     ecx, ebp
1000f804  sar     eax, cl
1000f806  mov     ecx, dword ptr [0x1019430c]
1000f80c  mov     dword ptr [esp + 0x28], eax
1000f810  mov     eax, dword ptr [0x10194320]
1000f815  sub     eax, ecx
1000f817  mov     ecx, ebp
1000f819  sar     eax, cl
1000f81b  mov     ecx, dword ptr [0x10194308]
1000f821  mov     dword ptr [esp + 0x2c], eax
1000f825  mov     eax, dword ptr [0x10194314]
1000f82a  sub     eax, ecx
1000f82c  mov     ecx, ebp
1000f82e  sar     eax, cl
1000f830  mov     dword ptr [esp + 0x30], eax
1000f834  mov     eax, dword ptr [esp + 0x24]
1000f838  test    eax, eax
1000f83a  jle     0x1000f978
1000f840  mov     dword ptr [esp + 0x34], eax
1000f844  mov     ecx, dword ptr [esp + 0x38]
1000f848  xor     eax, eax
1000f84a  sar     ebx, 0x10
1000f84d  and     ebx, ecx
1000f84f  mov     ecx, dword ptr [esp + 0x3c]
1000f853  shl     ebx, cl
1000f855  mov     ecx, dword ptr [esp + 0x40]
1000f859  xor     edx, edx
1000f85b  sar     edi, 0x10
1000f85e  and     edi, ecx
1000f860  mov     ecx, dword ptr [esp + 0x44]
1000f864  add     ebx, edi
1000f866  mov     dx, word ptr [esi]
1000f869  mov     ebp, edx
1000f86b  mov     edi, 0x10
1000f870  mov     ax, word ptr [ecx + ebx*2]
1000f874  add     esi, 2
1000f877  mov     ebx, eax
1000f879  mov     ecx, eax
1000f87b  shr     ebx, 8
1000f87e  and     ebx, 0xf
1000f881  imul    ebx, dword ptr [0x10194310]
1000f888  shr     ecx, 0xc
1000f88b  sar     ebp, 8
1000f88e  sub     edi, ecx
1000f890  and     ebp, 0xf8
1000f896  mov     dword ptr [0x1019431c], edi
1000f89c  imul    ebp, edi
1000f89f  shr     ebx, 0x13
1000f8a2  mov     edi, eax
1000f8a4  imul    ebx, ecx
1000f8a7  shr     edi, 4
1000f8aa  and     edi, 0xf
1000f8ad  and     eax, 0xf
1000f8b0  imul    edi, dword ptr [0x1019430c]
1000f8b7  imul    eax, dword ptr [0x10194308]
1000f8be  add     ebx, ebp
1000f8c0  mov     ebp, edx
1000f8c2  sar     ebp, 3
1000f8c5  shr     edi, 0x13
1000f8c8  and     ebp, 0xfc
1000f8ce  imul    edi, ecx
1000f8d1  imul    ebp, dword ptr [0x1019431c]
1000f8d8  and     edx, 0x1f
1000f8db  add     edi, ebp
1000f8dd  shr     eax, 0x13
1000f8e0  shl     edx, 3
1000f8e3  imul    eax, ecx
1000f8e6  imul    edx, dword ptr [0x1019431c]
1000f8ed  shl     ebx, 4
1000f8f0  and     ebx, 0xf81f
1000f8f6  add     eax, edx
1000f8f8  mov     edx, dword ptr [esp + 0x14]
1000f8fc  mov     dword ptr [0x10194304], ecx
1000f902  sar     edi, 1
1000f904  or      ebx, edi
1000f906  mov     edi, dword ptr [esp + 0x18]
1000f90a  and     ebx, 0xffe0
1000f910  mov     ecx, dword ptr [esp + 0x1c]
1000f914  sar     eax, 7
1000f917  or      ebx, eax
1000f919  add     edi, edx
1000f91b  mov     edx, dword ptr [esp + 0x28]
1000f91f  mov     word ptr [esi - 2], bx
1000f923  mov     eax, dword ptr [0x10194310]
1000f928  mov     ebx, dword ptr [esp + 0x20]
1000f92c  mov     ebp, dword ptr [0x1019430c]
1000f932  add     eax, edx
1000f934  mov     edx, dword ptr [0x10194308]
1000f93a  mov     dword ptr [0x10194310], eax
1000f93f  mov     eax, dword ptr [esp + 0x2c]
1000f943  add     ebx, ecx
1000f945  mov     ecx, dword ptr [esp + 0x30]
1000f949  add     ebp, eax
1000f94b  mov     eax, dword ptr [esp + 0x34]
1000f94f  add     edx, ecx
1000f951  mov     dword ptr [esp + 0x18], edi
1000f955  mov     dword ptr [esp + 0x20], ebx
1000f959  mov     dword ptr [0x1019430c], ebp
1000f95f  mov     dword ptr [0x10194308], edx
1000f965  dec     eax
1000f966  mov     dword ptr [esp + 0x34], eax
1000f96a  jne     0x1000f844
1000f970  mov     ebp, dword ptr [esp + 0x54]
1000f974  mov     eax, dword ptr [esp + 0x24]
1000f978  mov     ecx, dword ptr [esp + 0x10]
1000f97c  cmp     ecx, eax
1000f97e  jg      0x1000f76d
1000f984  mov     eax, ecx
1000f986  test    eax, eax
1000f988  jle     0x1000fbb0
1000f98e  mov     edx, dword ptr [0x101943a4]
1000f994  mov     ecx, dword ptr [0x10194708]
1000f99a  imul    edx, eax
1000f99d  mov     ebp, dword ptr [eax*4 + 0x101944f4]
1000f9a4  add     ecx, edx
1000f9a6  mov     dword ptr [0x10194708], ecx
1000f9ac  or      ch, 1
1000f9af  sar     ecx, 8
1000f9b2  or      eax, 0xffffffff
1000f9b5  xor     edx, edx
1000f9b7  div     ecx
1000f9b9  mov     edx, dword ptr [0x101943a8]
1000f9bf  mov     ecx, dword ptr [0x10194710]
1000f9c5  imul    edx, dword ptr [esp + 0x10]
1000f9ca  add     ecx, edx
1000f9cc  mov     edx, dword ptr [0x101943ac]
1000f9d2  mov     dword ptr [0x10194710], ecx
1000f9d8  imul    edx, dword ptr [esp + 0x10]
1000f9dd  sar     ecx, 0x10
1000f9e0  shr     eax, 2
1000f9e3  imul    ecx, eax
1000f9e6  mov     dword ptr [0x10194704], ecx
1000f9ec  sub     ecx, edi
1000f9ee  sar     ecx, 0xc
1000f9f1  imul    ecx, ebp
1000f9f4  sar     ecx, 4
1000f9f7  mov     dword ptr [esp + 0x14], ecx
1000f9fb  mov     ecx, dword ptr [0x10194714]
1000fa01  add     ecx, edx
1000fa03  mov     dword ptr [0x10194714], ecx
1000fa09  sar     ecx, 0x10
1000fa0c  imul    ecx, eax
1000fa0f  mov     eax, ecx
1000fa11  mov     dword ptr [0x1019470c], eax
1000fa16  sub     eax, ebx
1000fa18  sar     eax, 0xc
1000fa1b  imul    eax, ebp
1000fa1e  sar     eax, 4
1000fa21  mov     dword ptr [esp + 0x1c], eax
1000fa25  call    0x10015d70   ; Rop_SetupConstants
1000fa2a  mov     eax, dword ptr [0x10194318]
1000fa2f  mov     edx, dword ptr [0x10194310]
1000fa35  sub     eax, edx
1000fa37  mov     ecx, dword ptr [0x1019430c]
1000fa3d  sar     eax, 0xc
1000fa40  imul    eax, ebp
1000fa43  sar     eax, 4
1000fa46  mov     dword ptr [esp + 0x28], eax
1000fa4a  mov     eax, dword ptr [0x10194320]
1000fa4f  sub     eax, ecx
1000fa51  mov     edx, dword ptr [0x10194308]
1000fa57  sar     eax, 0xc
1000fa5a  imul    eax, ebp
1000fa5d  sar     eax, 4
1000fa60  mov     dword ptr [esp + 0x2c], eax
1000fa64  mov     eax, dword ptr [0x10194314]
1000fa69  sub     eax, edx
1000fa6b  sar     eax, 0xc
1000fa6e  imul    eax, ebp
1000fa71  sar     eax, 4
1000fa74  mov     dword ptr [esp + 0x30], eax
1000fa78  mov     eax, dword ptr [esp + 0x10]
1000fa7c  test    eax, eax
1000fa7e  jle     0x1000fbb0
1000fa84  mov     dword ptr [esp + 0x34], eax
1000fa88  mov     ecx, dword ptr [esp + 0x38]
1000fa8c  xor     eax, eax
1000fa8e  sar     ebx, 0x10
1000fa91  and     ebx, ecx
1000fa93  mov     ecx, dword ptr [esp + 0x3c]
1000fa97  shl     ebx, cl
1000fa99  mov     ecx, dword ptr [esp + 0x40]
1000fa9d  xor     edx, edx
1000fa9f  sar     edi, 0x10
1000faa2  and     edi, ecx
1000faa4  mov     ecx, dword ptr [esp + 0x44]
1000faa8  add     ebx, edi
1000faaa  mov     dx, word ptr [esi]
1000faad  mov     ebp, edx
1000faaf  add     esi, 2
1000fab2  mov     ax, word ptr [ecx + ebx*2]
1000fab6  mov     ecx, 0x10
1000fabb  mov     ebx, eax
1000fabd  mov     edi, eax
1000fabf  shr     ebx, 8
1000fac2  and     ebx, 0xf
1000fac5  imul    ebx, dword ptr [0x10194310]
1000facc  shr     edi, 0xc
1000facf  sar     ebp, 8
1000fad2  sub     ecx, edi
1000fad4  and     ebp, 0xf8
1000fada  shr     ebx, 0x13
1000fadd  imul    ebp, ecx
1000fae0  imul    ebx, edi
1000fae3  add     ebx, ebp
1000fae5  mov     ebp, eax
1000fae7  shr     ebp, 4
1000faea  and     ebp, 0xf
1000faed  and     eax, 0xf
1000faf0  imul    ebp, dword ptr [0x1019430c]
1000faf7  imul    eax, dword ptr [0x10194308]
1000fafe  shr     ebp, 0x13
1000fb01  mov     dword ptr [0x10194304], edi
1000fb07  imul    ebp, edi
1000fb0a  mov     edi, edx
1000fb0c  and     edx, 0x1f
1000fb0f  sar     edi, 3
1000fb12  and     edi, 0xfc
1000fb18  mov     dword ptr [0x1019431c], ecx
1000fb1e  imul    edi, ecx
1000fb21  shr     eax, 0x13
1000fb24  imul    eax, dword ptr [0x10194304]
1000fb2b  shl     edx, 3
1000fb2e  imul    edx, ecx
1000fb31  shl     ebx, 4
1000fb34  add     ebp, edi
1000fb36  mov     edi, dword ptr [esp + 0x18]
1000fb3a  and     ebx, 0xf81f
1000fb40  add     eax, edx
1000fb42  mov     edx, dword ptr [esp + 0x14]
1000fb46  mov     ecx, dword ptr [esp + 0x1c]
1000fb4a  sar     ebp, 1
1000fb4c  or      ebx, ebp
1000fb4e  add     edi, edx
1000fb50  mov     edx, dword ptr [esp + 0x28]
1000fb54  and     ebx, 0xffe0
1000fb5a  sar     eax, 7
1000fb5d  or      ebx, eax
1000fb5f  mov     dword ptr [esp + 0x18], edi
1000fb63  mov     word ptr [esi - 2], bx
1000fb67  mov     eax, dword ptr [0x10194310]
1000fb6c  mov     ebx, dword ptr [esp + 0x20]
1000fb70  mov     ebp, dword ptr [0x1019430c]
1000fb76  add     eax, edx
1000fb78  mov     edx, dword ptr [0x10194308]
1000fb7e  mov     dword ptr [0x10194310], eax
1000fb83  mov     eax, dword ptr [esp + 0x2c]
1000fb87  add     ebx, ecx
1000fb89  mov     ecx, dword ptr [esp + 0x30]
1000fb8d  add     ebp, eax
1000fb8f  mov     eax, dword ptr [esp + 0x34]
1000fb93  add     edx, ecx
1000fb95  mov     dword ptr [esp + 0x20], ebx
1000fb99  mov     dword ptr [0x1019430c], ebp
1000fb9f  mov     dword ptr [0x10194308], edx
1000fba5  dec     eax
1000fba6  mov     dword ptr [esp + 0x34], eax
1000fbaa  jne     0x1000fa88
1000fbb0  pop     edi
1000fbb1  pop     esi
1000fbb2  pop     ebp
1000fbb3  pop     ebx
1000fbb4  add     esp, 0x48
1000fbb7  ret     

; ---- Rop24_555  0x1000fbc0, 1667 bytes
1000fbc0  sub     esp, 0x58
1000fbc3  mov     ecx, dword ptr [0x10194384]
1000fbc9  mov     edx, dword ptr [0x101944b4]
1000fbcf  mov     eax, dword ptr [0x10194380]
1000fbd4  mov     dword ptr [esp + 4], ecx
1000fbd8  mov     ecx, dword ptr [0x101944b8]
1000fbde  mov     dword ptr [esp + 0x44], edx
1000fbe2  mov     edx, dword ptr [0x101944a0]
1000fbe8  mov     dword ptr [esp + 0x3c], ecx
1000fbec  mov     ecx, dword ptr [0x101944ac]
1000fbf2  push    ebx
1000fbf3  mov     dword ptr [esp + 0x44], ecx
1000fbf7  mov     ecx, dword ptr [0x101943c0]
1000fbfd  mov     dword ptr [esp + 0x2c], ecx
1000fc01  mov     ecx, dword ptr [0x10194388]
1000fc07  mov     dword ptr [esp + 0x20], eax
1000fc0b  mov     eax, dword ptr [0x101944b0]
1000fc10  mov     dword ptr [esp + 0x4c], edx
1000fc14  mov     edx, dword ptr [0x101944e4]
1000fc1a  push    ebp
1000fc1b  push    esi
1000fc1c  mov     esi, dword ptr [0x1019449c]
1000fc22  push    edi
1000fc23  test    ecx, ecx
1000fc25  mov     dword ptr [esp + 0x10], eax
1000fc29  mov     dword ptr [esp + 0x30], edx
1000fc2d  je      0x1000fcd7
1000fc33  mov     edi, dword ptr [0x10194710]
1000fc39  mov     ebx, dword ptr [0x10194714]
1000fc3f  mov     edx, dword ptr [0x101943a8]
1000fc45  mov     ebp, dword ptr [0x10194708]
1000fc4b  mov     ecx, dword ptr [0x101943a4]
1000fc51  mov     dword ptr [esp + 0x10], eax
1000fc55  mov     eax, dword ptr [0x101943ac]
1000fc5a  mov     dword ptr [esp + 0x1c], edi
1000fc5e  mov     dword ptr [esp + 0x24], ebx
1000fc62  mov     dword ptr [esp + 0x18], edx
1000fc66  mov     dword ptr [esp + 0x20], eax
1000fc6a  mov     dword ptr [esp + 0x28], ebp
1000fc6e  mov     dword ptr [esp + 0x34], ecx
1000fc72  mov     dword ptr [0x10194704], edi
1000fc78  mov     dword ptr [0x1019470c], ebx
1000fc7e  call    0x10015d70   ; Rop_SetupConstants
1000fc83  mov     eax, dword ptr [0x10194320]
1000fc88  mov     edx, dword ptr [0x10194318]
1000fc8e  mov     ecx, dword ptr [0x10194314]
1000fc94  mov     dword ptr [0x1019430c], eax
1000fc99  mov     eax, dword ptr [esp + 0x10]
1000fc9d  mov     dword ptr [0x10194310], edx
1000fca3  mov     dword ptr [0x10194308], ecx
1000fca9  mov     ecx, dword ptr [esp + 0x18]
1000fcad  mov     edx, dword ptr [eax*4 + 0x101944f4]
1000fcb4  imul    ecx, eax
1000fcb7  mov     dword ptr [esp + 0x2c], edx
1000fcbb  mov     edx, dword ptr [esp + 0x20]
1000fcbf  imul    edx, eax
1000fcc2  add     ecx, edi
1000fcc4  add     edx, ebx
1000fcc6  mov     dword ptr [0x10194704], ecx
1000fccc  mov     dword ptr [0x1019470c], edx
1000fcd2  jmp     0x1001008d
1000fcd7  mov     ecx, dword ptr [0x10194708]
1000fcdd  or      eax, 0xffffffff
1000fce0  or      ch, 1
1000fce3  xor     edx, edx
1000fce5  sar     ecx, 8
1000fce8  div     ecx
1000fcea  mov     edi, dword ptr [0x10194710]
1000fcf0  mov     ebx, dword ptr [0x10194714]
1000fcf6  sar     edi, 0x10
1000fcf9  sar     ebx, 0x10
1000fcfc  mov     ebp, eax
1000fcfe  shr     ebp, 2
1000fd01  imul    edi, ebp
1000fd04  imul    ebx, ebp
1000fd07  mov     dword ptr [0x10194704], edi
1000fd0d  mov     dword ptr [0x1019470c], ebx
1000fd13  mov     dword ptr [esp + 0x1c], edi
1000fd17  mov     dword ptr [esp + 0x24], ebx
1000fd1b  call    0x10015d70   ; Rop_SetupConstants
1000fd20  mov     eax, dword ptr [0x10194320]
1000fd25  mov     ecx, dword ptr [0x10194314]
1000fd2b  sar     ebp, 4
1000fd2e  imul    ebp, dword ptr [esp + 0x38]
1000fd33  mov     edx, dword ptr [0x10194318]
1000fd39  mov     dword ptr [0x1019430c], eax
1000fd3e  mov     eax, dword ptr [esp + 0x10]
1000fd42  mov     dword ptr [0x10194308], ecx
1000fd48  mov     ecx, dword ptr [esp + 0x2c]
1000fd4c  mov     dword ptr [0x10194310], edx
1000fd52  cmp     eax, ecx
1000fd54  mov     dword ptr [esp + 0x28], ebp
1000fd58  jle     0x1000ffce
1000fd5e  mov     ecx, dword ptr [esp + 0x14]
1000fd62  mov     edx, dword ptr [0x101943a8]
1000fd68  mov     eax, dword ptr [0x101943a4]
1000fd6d  shl     edx, cl
1000fd6f  shl     eax, cl
1000fd71  mov     dword ptr [esp + 0x60], edx
1000fd75  mov     edx, dword ptr [0x101943ac]
1000fd7b  shl     edx, cl
1000fd7d  mov     dword ptr [esp + 0x5c], eax
1000fd81  mov     dword ptr [esp + 0x64], edx
1000fd85  jmp     0x1000fd8b
1000fd87  mov     eax, dword ptr [esp + 0x5c]
1000fd8b  mov     ecx, dword ptr [0x10194708]
1000fd91  xor     edx, edx
1000fd93  add     ecx, eax
1000fd95  or      eax, 0xffffffff
1000fd98  mov     dword ptr [0x10194708], ecx
1000fd9e  or      ch, 1
1000fda1  sar     ecx, 8
1000fda4  div     ecx
1000fda6  mov     edx, dword ptr [esp + 0x2c]
1000fdaa  mov     ecx, dword ptr [esp + 0x10]
1000fdae  sub     ecx, edx
1000fdb0  mov     edx, dword ptr [esp + 0x60]
1000fdb4  mov     dword ptr [esp + 0x10], ecx
1000fdb8  mov     ecx, dword ptr [0x10194710]
1000fdbe  add     ecx, edx
1000fdc0  mov     dword ptr [0x10194710], ecx
1000fdc6  sar     ecx, 0x10
1000fdc9  shr     eax, 2
1000fdcc  imul    ecx, eax
1000fdcf  mov     edx, ecx
1000fdd1  mov     ecx, dword ptr [esp + 0x14]
1000fdd5  mov     dword ptr [0x10194704], edx
1000fddb  sub     edx, edi
1000fddd  sar     edx, cl
1000fddf  mov     ecx, dword ptr [0x10194714]
1000fde5  mov     dword ptr [esp + 0x18], edx
1000fde9  mov     edx, dword ptr [esp + 0x64]
1000fded  add     ecx, edx
1000fdef  mov     dword ptr [0x10194714], ecx
1000fdf5  sar     ecx, 0x10
1000fdf8  imul    ecx, eax
1000fdfb  sar     eax, 4
1000fdfe  imul    eax, dword ptr [esp + 0x38]
1000fe03  mov     edx, ecx
1000fe05  mov     ecx, dword ptr [esp + 0x14]
1000fe09  mov     dword ptr [0x1019470c], edx
1000fe0f  sub     edx, ebx
1000fe11  sub     eax, ebp
1000fe13  sar     edx, cl
1000fe15  sar     eax, cl
1000fe17  mov     dword ptr [esp + 0x20], edx
1000fe1b  mov     dword ptr [esp + 0x34], eax
1000fe1f  call    0x10015d70   ; Rop_SetupConstants
1000fe24  mov     eax, dword ptr [0x10194318]
1000fe29  mov     ecx, dword ptr [0x10194310]
1000fe2f  sub     eax, ecx
1000fe31  mov     ecx, dword ptr [esp + 0x14]
1000fe35  mov     edx, dword ptr [0x1019430c]
1000fe3b  sar     eax, cl
1000fe3d  mov     dword ptr [esp + 0x3c], eax
1000fe41  mov     eax, dword ptr [0x10194320]
1000fe46  sub     eax, edx
1000fe48  mov     edx, dword ptr [0x10194308]
1000fe4e  sar     eax, cl
1000fe50  mov     dword ptr [esp + 0x40], eax
1000fe54  mov     eax, dword ptr [0x10194314]
1000fe59  sub     eax, edx
1000fe5b  sar     eax, cl
1000fe5d  mov     dword ptr [esp + 0x44], eax
1000fe61  mov     eax, dword ptr [esp + 0x2c]
1000fe65  test    eax, eax
1000fe67  jle     0x1000ffc0
1000fe6d  mov     dword ptr [esp + 0x48], eax
1000fe71  mov     ecx, dword ptr [esp + 0x4c]
1000fe75  mov     eax, dword ptr [esp + 0x30]
1000fe79  sar     ebx, 0x10
1000fe7c  and     ebx, ecx
1000fe7e  mov     ecx, dword ptr [esp + 0x50]
1000fe82  sar     ebp, 0x10
1000fe85  shl     ebx, cl
1000fe87  mov     ecx, dword ptr [esp + 0x54]
1000fe8b  mov     word ptr [eax], bp
1000fe8e  sar     edi, 0x10
1000fe91  add     eax, 2
1000fe94  and     edi, ecx
1000fe96  mov     ecx, dword ptr [esp + 0x58]
1000fe9a  mov     dword ptr [esp + 0x30], eax
1000fe9e  add     ebx, edi
1000fea0  xor     eax, eax
1000fea2  xor     edx, edx
1000fea4  mov     edi, 0x10
1000fea9  mov     ax, word ptr [ecx + ebx*2]
1000fead  mov     dx, word ptr [esi]
1000feb0  mov     ebx, eax
1000feb2  mov     ecx, eax
1000feb4  shr     ebx, 8
1000feb7  and     ebx, 0xf
1000feba  mov     ebp, edx
1000febc  imul    ebx, dword ptr [0x10194310]
1000fec3  shr     ecx, 0xc
1000fec6  sar     ebp, 7
1000fec9  sub     edi, ecx
1000fecb  and     ebp, 0xf8
1000fed1  mov     dword ptr [0x1019431c], edi
1000fed7  imul    ebp, edi
1000feda  shr     ebx, 0x13
1000fedd  mov     edi, eax
1000fedf  imul    ebx, ecx
1000fee2  shr     edi, 4
1000fee5  and     edi, 0xf
1000fee8  and     eax, 0xf
1000feeb  imul    edi, dword ptr [0x1019430c]
1000fef2  imul    eax, dword ptr [0x10194308]
1000fef9  add     ebx, ebp
1000fefb  mov     ebp, edx
1000fefd  sar     ebp, 2
1000ff00  shr     edi, 0x13
1000ff03  and     ebp, 0xf8
1000ff09  imul    edi, ecx
1000ff0c  imul    ebp, dword ptr [0x1019431c]
1000ff13  and     edx, 0x1f
1000ff16  add     edi, ebp
1000ff18  shr     eax, 0x13
1000ff1b  shl     edx, 3
1000ff1e  imul    eax, ecx
1000ff21  imul    edx, dword ptr [0x1019431c]
1000ff28  shl     ebx, 3
1000ff2b  and     ebx, 0xfc1f
1000ff31  add     eax, edx
1000ff33  mov     edx, dword ptr [esp + 0x18]
1000ff37  mov     dword ptr [0x10194304], ecx
1000ff3d  sar     edi, 2
1000ff40  or      ebx, edi
1000ff42  mov     edi, dword ptr [esp + 0x1c]
1000ff46  and     ebx, 0xffe0
1000ff4c  mov     ecx, dword ptr [esp + 0x20]
1000ff50  sar     eax, 7
1000ff53  or      ebx, eax
1000ff55  add     edi, edx
1000ff57  mov     edx, dword ptr [esp + 0x3c]
1000ff5b  mov     word ptr [esi], bx
1000ff5e  mov     eax, dword ptr [0x10194310]
1000ff63  mov     ebx, dword ptr [esp + 0x24]
1000ff67  mov     ebp, dword ptr [0x1019430c]
1000ff6d  add     eax, edx
1000ff6f  mov     dword ptr [0x10194310], eax
1000ff74  mov     eax, dword ptr [esp + 0x40]
1000ff78  add     esi, 2
1000ff7b  add     ebx, ecx
1000ff7d  mov     ecx, dword ptr [esp + 0x44]
1000ff81  add     ebp, eax
1000ff83  mov     dword ptr [esp + 0x1c], edi
1000ff87  mov     dword ptr [esp + 0x24], ebx
1000ff8b  mov     dword ptr [0x1019430c], ebp
1000ff91  mov     edx, dword ptr [0x10194308]
1000ff97  mov     ebp, dword ptr [esp + 0x28]
1000ff9b  mov     eax, dword ptr [esp + 0x48]
1000ff9f  add     edx, ecx
1000ffa1  mov     ecx, dword ptr [esp + 0x34]
1000ffa5  mov     dword ptr [0x10194308], edx
1000ffab  add     ebp, ecx
1000ffad  dec     eax
1000ffae  mov     dword ptr [esp + 0x28], ebp
1000ffb2  mov     dword ptr [esp + 0x48], eax
1000ffb6  jne     0x1000fe71
1000ffbc  mov     eax, dword ptr [esp + 0x2c]
1000ffc0  mov     ecx, dword ptr [esp + 0x10]
1000ffc4  cmp     ecx, eax
1000ffc6  jg      0x1000fd87
1000ffcc  mov     eax, ecx
1000ffce  test    eax, eax
1000ffd0  jle     0x1001023b
1000ffd6  mov     edx, dword ptr [eax*4 + 0x101944f4]
1000ffdd  mov     ecx, dword ptr [0x10194708]
1000ffe3  mov     dword ptr [esp + 0x2c], edx
1000ffe7  mov     edx, dword ptr [0x101943a4]
1000ffed  imul    edx, eax
1000fff0  add     ecx, edx
1000fff2  or      eax, 0xffffffff
1000fff5  mov     dword ptr [0x10194708], ecx
1000fffb  or      ch, 1
1000fffe  sar     ecx, 8
10010001  xor     edx, edx
10010003  div     ecx
10010005  mov     edx, dword ptr [0x101943a8]
1001000b  mov     ecx, dword ptr [0x10194710]
10010011  imul    edx, dword ptr [esp + 0x10]
10010016  add     ecx, edx
10010018  mov     edx, dword ptr [0x101943ac]
1001001e  mov     dword ptr [0x10194710], ecx
10010024  imul    edx, dword ptr [esp + 0x10]
10010029  sar     ecx, 0x10
1001002c  shr     eax, 2
1001002f  imul    ecx, eax
10010032  mov     dword ptr [0x10194704], ecx
10010038  sub     ecx, edi
1001003a  sar     ecx, 0xc
1001003d  imul    ecx, dword ptr [esp + 0x2c]
10010042  sar     ecx, 4
10010045  mov     dword ptr [esp + 0x18], ecx
10010049  mov     ecx, dword ptr [0x10194714]
1001004f  add     ecx, edx
10010051  mov     edx, dword ptr [esp + 0x2c]
10010055  mov     dword ptr [0x10194714], ecx
1001005b  sar     ecx, 0x10
1001005e  imul    ecx, eax
10010061  sar     eax, 4
10010064  imul    eax, dword ptr [esp + 0x38]
10010069  mov     dword ptr [0x1019470c], ecx
1001006f  sub     ecx, ebx
10010071  sub     eax, ebp
10010073  sar     ecx, 0xc
10010076  sar     eax, 0xc
10010079  imul    ecx, edx
1001007c  imul    eax, edx
1001007f  sar     ecx, 4
10010082  sar     eax, 4
10010085  mov     dword ptr [esp + 0x20], ecx
10010089  mov     dword ptr [esp + 0x34], eax
1001008d  call    0x10015d70   ; Rop_SetupConstants
10010092  mov     eax, dword ptr [0x10194318]
10010097  mov     edx, dword ptr [0x10194310]
1001009d  mov     ecx, dword ptr [esp + 0x2c]
100100a1  sub     eax, edx
100100a3  sar     eax, 0xc
100100a6  imul    eax, ecx
100100a9  mov     edx, dword ptr [0x1019430c]
100100af  sar     eax, 4
100100b2  mov     dword ptr [esp + 0x3c], eax
100100b6  mov     eax, dword ptr [0x10194320]
100100bb  sub     eax, edx
100100bd  mov     edx, dword ptr [0x10194308]
100100c3  sar     eax, 0xc
100100c6  imul    eax, ecx
100100c9  sar     eax, 4
100100cc  mov     dword ptr [esp + 0x40], eax
100100d0  mov     eax, dword ptr [0x10194314]
100100d5  sub     eax, edx
100100d7  sar     eax, 0xc
100100da  imul    eax, ecx
100100dd  sar     eax, 4
100100e0  mov     dword ptr [esp + 0x44], eax
100100e4  mov     eax, dword ptr [esp + 0x10]
100100e8  test    eax, eax
100100ea  jle     0x1001023b
100100f0  mov     dword ptr [esp + 0x48], eax
100100f4  mov     ecx, dword ptr [esp + 0x4c]
100100f8  mov     eax, dword ptr [esp + 0x30]
100100fc  sar     ebx, 0x10
100100ff  and     ebx, ecx
10010101  mov     ecx, dword ptr [esp + 0x50]
10010105  sar     ebp, 0x10
10010108  shl     ebx, cl
1001010a  mov     ecx, dword ptr [esp + 0x54]
1001010e  mov     word ptr [eax], bp
10010111  sar     edi, 0x10
10010114  add     eax, 2
10010117  and     edi, ecx
10010119  mov     ecx, dword ptr [esp + 0x58]
1001011d  mov     dword ptr [esp + 0x30], eax
10010121  add     ebx, edi
10010123  xor     eax, eax
10010125  xor     edx, edx
10010127  mov     ax, word ptr [ecx + ebx*2]
1001012b  mov     dx, word ptr [esi]
1001012e  mov     ebx, eax
10010130  mov     edi, eax
10010132  shr     ebx, 8
10010135  and     ebx, 0xf
10010138  mov     ebp, edx
1001013a  imul    ebx, dword ptr [0x10194310]
10010141  shr     edi, 0xc
10010144  mov     ecx, 0x10
10010149  mov     dword ptr [0x10194304], edi
1001014f  sar     ebp, 7
10010152  sub     ecx, edi
10010154  and     ebp, 0xf8
1001015a  shr     ebx, 0x13
1001015d  imul    ebp, ecx
10010160  imul    ebx, edi
10010163  add     ebx, ebp
10010165  mov     ebp, eax
10010167  shr     ebp, 4
1001016a  and     ebp, 0xf
1001016d  and     eax, 0xf
10010170  imul    ebp, dword ptr [0x1019430c]
10010177  imul    eax, dword ptr [0x10194308]
1001017e  shr     ebp, 0x13
10010181  imul    ebp, edi
10010184  mov     edi, edx
10010186  and     edx, 0x1f
10010189  sar     edi, 2
1001018c  and     edi, 0xf8
10010192  mov     dword ptr [0x1019431c], ecx
10010198  imul    edi, ecx
1001019b  shr     eax, 0x13
1001019e  imul    eax, dword ptr [0x10194304]
100101a5  shl     edx, 3
100101a8  imul    edx, ecx
100101ab  shl     ebx, 3
100101ae  add     ebp, edi
100101b0  mov     edi, dword ptr [esp + 0x1c]
100101b4  and     ebx, 0xfc1f
100101ba  add     eax, edx
100101bc  mov     edx, dword ptr [esp + 0x18]
100101c0  mov     ecx, dword ptr [esp + 0x20]
100101c4  sar     ebp, 2
100101c7  or      ebx, ebp
100101c9  add     edi, edx
100101cb  mov     edx, dword ptr [esp + 0x3c]
100101cf  and     ebx, 0xffe0
100101d5  sar     eax, 7
100101d8  or      ebx, eax
100101da  mov     dword ptr [esp + 0x1c], edi
100101de  mov     word ptr [esi], bx
100101e1  mov     eax, dword ptr [0x10194310]
100101e6  mov     ebx, dword ptr [esp + 0x24]
100101ea  mov     ebp, dword ptr [0x1019430c]
100101f0  add     eax, edx
100101f2  add     esi, 2
100101f5  mov     dword ptr [0x10194310], eax
100101fa  mov     eax, dword ptr [esp + 0x40]
100101fe  add     ebx, ecx
10010200  mov     ecx, dword ptr [esp + 0x44]
10010204  add     ebp, eax
10010206  mov     dword ptr [esp + 0x24], ebx
1001020a  mov     dword ptr [0x1019430c], ebp
10010210  mov     edx, dword ptr [0x10194308]
10010216  mov     ebp, dword ptr [esp + 0x28]
1001021a  mov     eax, dword ptr [esp + 0x48]
1001021e  add     edx, ecx
10010220  mov     ecx, dword ptr [esp + 0x34]
10010224  mov     dword ptr [0x10194308], edx
1001022a  add     ebp, ecx
1001022c  dec     eax
1001022d  mov     dword ptr [esp + 0x28], ebp
10010231  mov     dword ptr [esp + 0x48], eax
10010235  jne     0x100100f4
1001023b  pop     edi
1001023c  pop     esi
1001023d  pop     ebp
1001023e  pop     ebx
1001023f  add     esp, 0x58
10010242  ret     

; ---- Rop24_565  0x10010250, 1665 bytes
10010250  sub     esp, 0x58
10010253  mov     ecx, dword ptr [0x10194384]
10010259  mov     edx, dword ptr [0x101944b4]
1001025f  mov     eax, dword ptr [0x10194380]
10010264  mov     dword ptr [esp + 4], ecx
10010268  mov     ecx, dword ptr [0x101944b8]
1001026e  mov     dword ptr [esp + 0x44], edx
10010272  mov     edx, dword ptr [0x101944a0]
10010278  mov     dword ptr [esp + 0x3c], ecx
1001027c  mov     ecx, dword ptr [0x101944ac]
10010282  push    ebx
10010283  mov     dword ptr [esp + 0x44], ecx
10010287  mov     ecx, dword ptr [0x101943c0]
1001028d  mov     dword ptr [esp + 0x2c], ecx
10010291  mov     ecx, dword ptr [0x10194388]
10010297  mov     dword ptr [esp + 0x20], eax
1001029b  mov     eax, dword ptr [0x101944b0]
100102a0  mov     dword ptr [esp + 0x4c], edx
100102a4  mov     edx, dword ptr [0x101944e4]
100102aa  push    ebp
100102ab  push    esi
100102ac  mov     esi, dword ptr [0x1019449c]
100102b2  push    edi
100102b3  test    ecx, ecx
100102b5  mov     dword ptr [esp + 0x10], eax
100102b9  mov     dword ptr [esp + 0x30], edx
100102bd  je      0x10010367
100102c3  mov     edi, dword ptr [0x10194710]
100102c9  mov     ebx, dword ptr [0x10194714]
100102cf  mov     edx, dword ptr [0x101943a8]
100102d5  mov     ebp, dword ptr [0x10194708]
100102db  mov     ecx, dword ptr [0x101943a4]
100102e1  mov     dword ptr [esp + 0x10], eax
100102e5  mov     eax, dword ptr [0x101943ac]
100102ea  mov     dword ptr [esp + 0x1c], edi
100102ee  mov     dword ptr [esp + 0x24], ebx
100102f2  mov     dword ptr [esp + 0x18], edx
100102f6  mov     dword ptr [esp + 0x20], eax
100102fa  mov     dword ptr [esp + 0x28], ebp
100102fe  mov     dword ptr [esp + 0x34], ecx
10010302  mov     dword ptr [0x10194704], edi
10010308  mov     dword ptr [0x1019470c], ebx
1001030e  call    0x10015d70   ; Rop_SetupConstants
10010313  mov     eax, dword ptr [0x10194320]
10010318  mov     edx, dword ptr [0x10194318]
1001031e  mov     ecx, dword ptr [0x10194314]
10010324  mov     dword ptr [0x1019430c], eax
10010329  mov     eax, dword ptr [esp + 0x10]
1001032d  mov     dword ptr [0x10194310], edx
10010333  mov     dword ptr [0x10194308], ecx
10010339  mov     ecx, dword ptr [esp + 0x18]
1001033d  mov     edx, dword ptr [eax*4 + 0x101944f4]
10010344  imul    ecx, eax
10010347  mov     dword ptr [esp + 0x2c], edx
1001034b  mov     edx, dword ptr [esp + 0x20]
1001034f  imul    edx, eax
10010352  add     ecx, edi
10010354  add     edx, ebx
10010356  mov     dword ptr [0x10194704], ecx
1001035c  mov     dword ptr [0x1019470c], edx
10010362  jmp     0x1001071c
10010367  mov     ecx, dword ptr [0x10194708]
1001036d  or      eax, 0xffffffff
10010370  or      ch, 1
10010373  xor     edx, edx
10010375  sar     ecx, 8
10010378  div     ecx
1001037a  mov     edi, dword ptr [0x10194710]
10010380  mov     ebx, dword ptr [0x10194714]
10010386  sar     edi, 0x10
10010389  sar     ebx, 0x10
1001038c  mov     ebp, eax
1001038e  shr     ebp, 2
10010391  imul    edi, ebp
10010394  imul    ebx, ebp
10010397  mov     dword ptr [0x10194704], edi
1001039d  mov     dword ptr [0x1019470c], ebx
100103a3  mov     dword ptr [esp + 0x1c], edi
100103a7  mov     dword ptr [esp + 0x24], ebx
100103ab  call    0x10015d70   ; Rop_SetupConstants
100103b0  mov     eax, dword ptr [0x10194320]
100103b5  mov     ecx, dword ptr [0x10194314]
100103bb  sar     ebp, 4
100103be  imul    ebp, dword ptr [esp + 0x38]
100103c3  mov     edx, dword ptr [0x10194318]
100103c9  mov     dword ptr [0x1019430c], eax
100103ce  mov     eax, dword ptr [esp + 0x10]
100103d2  mov     dword ptr [0x10194308], ecx
100103d8  mov     ecx, dword ptr [esp + 0x2c]
100103dc  mov     dword ptr [0x10194310], edx
100103e2  cmp     eax, ecx
100103e4  mov     dword ptr [esp + 0x28], ebp
100103e8  jle     0x1001065d
100103ee  mov     ecx, dword ptr [esp + 0x14]
100103f2  mov     edx, dword ptr [0x101943a8]
100103f8  mov     eax, dword ptr [0x101943a4]
100103fd  shl     edx, cl
100103ff  shl     eax, cl
10010401  mov     dword ptr [esp + 0x60], edx
10010405  mov     edx, dword ptr [0x101943ac]
1001040b  shl     edx, cl
1001040d  mov     dword ptr [esp + 0x5c], eax
10010411  mov     dword ptr [esp + 0x64], edx
10010415  jmp     0x1001041b
10010417  mov     eax, dword ptr [esp + 0x5c]
1001041b  mov     ecx, dword ptr [0x10194708]
10010421  xor     edx, edx
10010423  add     ecx, eax
10010425  or      eax, 0xffffffff
10010428  mov     dword ptr [0x10194708], ecx
1001042e  or      ch, 1
10010431  sar     ecx, 8
10010434  div     ecx
10010436  mov     edx, dword ptr [esp + 0x2c]
1001043a  mov     ecx, dword ptr [esp + 0x10]
1001043e  sub     ecx, edx
10010440  mov     edx, dword ptr [esp + 0x60]
10010444  mov     dword ptr [esp + 0x10], ecx
10010448  mov     ecx, dword ptr [0x10194710]
1001044e  add     ecx, edx
10010450  mov     dword ptr [0x10194710], ecx
10010456  sar     ecx, 0x10
10010459  shr     eax, 2
1001045c  imul    ecx, eax
1001045f  mov     edx, ecx
10010461  mov     ecx, dword ptr [esp + 0x14]
10010465  mov     dword ptr [0x10194704], edx
1001046b  sub     edx, edi
1001046d  sar     edx, cl
1001046f  mov     ecx, dword ptr [0x10194714]
10010475  mov     dword ptr [esp + 0x18], edx
10010479  mov     edx, dword ptr [esp + 0x64]
1001047d  add     ecx, edx
1001047f  mov     dword ptr [0x10194714], ecx
10010485  sar     ecx, 0x10
10010488  imul    ecx, eax
1001048b  sar     eax, 4
1001048e  imul    eax, dword ptr [esp + 0x38]
10010493  mov     edx, ecx
10010495  mov     ecx, dword ptr [esp + 0x14]
10010499  mov     dword ptr [0x1019470c], edx
1001049f  sub     edx, ebx
100104a1  sub     eax, ebp
100104a3  sar     edx, cl
100104a5  sar     eax, cl
100104a7  mov     dword ptr [esp + 0x20], edx
100104ab  mov     dword ptr [esp + 0x34], eax
100104af  call    0x10015d70   ; Rop_SetupConstants
100104b4  mov     eax, dword ptr [0x10194318]
100104b9  mov     ecx, dword ptr [0x10194310]
100104bf  sub     eax, ecx
100104c1  mov     ecx, dword ptr [esp + 0x14]
100104c5  mov     edx, dword ptr [0x1019430c]
100104cb  sar     eax, cl
100104cd  mov     dword ptr [esp + 0x3c], eax
100104d1  mov     eax, dword ptr [0x10194320]
100104d6  sub     eax, edx
100104d8  mov     edx, dword ptr [0x10194308]
100104de  sar     eax, cl
100104e0  mov     dword ptr [esp + 0x40], eax
100104e4  mov     eax, dword ptr [0x10194314]
100104e9  sub     eax, edx
100104eb  sar     eax, cl
100104ed  mov     dword ptr [esp + 0x44], eax
100104f1  mov     eax, dword ptr [esp + 0x2c]
100104f5  test    eax, eax
100104f7  jle     0x1001064f
100104fd  mov     dword ptr [esp + 0x48], eax
10010501  mov     ecx, dword ptr [esp + 0x4c]
10010505  mov     eax, dword ptr [esp + 0x30]
10010509  sar     ebx, 0x10
1001050c  and     ebx, ecx
1001050e  mov     ecx, dword ptr [esp + 0x50]
10010512  sar     ebp, 0x10
10010515  shl     ebx, cl
10010517  mov     ecx, dword ptr [esp + 0x54]
1001051b  mov     word ptr [eax], bp
1001051e  sar     edi, 0x10
10010521  add     eax, 2
10010524  and     edi, ecx
10010526  mov     ecx, dword ptr [esp + 0x58]
1001052a  mov     dword ptr [esp + 0x30], eax
1001052e  add     ebx, edi
10010530  xor     eax, eax
10010532  xor     edx, edx
10010534  mov     edi, 0x10
10010539  mov     ax, word ptr [ecx + ebx*2]
1001053d  mov     dx, word ptr [esi]
10010540  mov     ebx, eax
10010542  mov     ecx, eax
10010544  shr     ebx, 8
10010547  and     ebx, 0xf
1001054a  mov     ebp, edx
1001054c  imul    ebx, dword ptr [0x10194310]
10010553  shr     ecx, 0xc
10010556  sar     ebp, 8
10010559  sub     edi, ecx
1001055b  and     ebp, 0xf8
10010561  mov     dword ptr [0x1019431c], edi
10010567  imul    ebp, edi
1001056a  shr     ebx, 0x13
1001056d  mov     edi, eax
1001056f  imul    ebx, ecx
10010572  shr     edi, 4
10010575  and     edi, 0xf
10010578  and     eax, 0xf
1001057b  imul    edi, dword ptr [0x1019430c]
10010582  imul    eax, dword ptr [0x10194308]
10010589  add     ebx, ebp
1001058b  mov     ebp, edx
1001058d  sar     ebp, 3
10010590  shr     edi, 0x13
10010593  and     ebp, 0xfc
10010599  imul    edi, ecx
1001059c  imul    ebp, dword ptr [0x1019431c]
100105a3  and     edx, 0x1f
100105a6  add     edi, ebp
100105a8  shr     eax, 0x13
100105ab  shl     edx, 3
100105ae  imul    eax, ecx
100105b1  imul    edx, dword ptr [0x1019431c]
100105b8  shl     ebx, 4
100105bb  and     ebx, 0xf81f
100105c1  add     eax, edx
100105c3  mov     edx, dword ptr [esp + 0x18]
100105c7  mov     dword ptr [0x10194304], ecx
100105cd  sar     edi, 1
100105cf  or      ebx, edi
100105d1  mov     edi, dword ptr [esp + 0x1c]
100105d5  and     ebx, 0xffe0
100105db  mov     ecx, dword ptr [esp + 0x20]
100105df  sar     eax, 7
100105e2  or      ebx, eax
100105e4  add     edi, edx
100105e6  mov     edx, dword ptr [esp + 0x3c]
100105ea  mov     word ptr [esi], bx
100105ed  mov     eax, dword ptr [0x10194310]
100105f2  mov     ebx, dword ptr [esp + 0x24]
100105f6  mov     ebp, dword ptr [0x1019430c]
100105fc  add     eax, edx
100105fe  mov     dword ptr [0x10194310], eax
10010603  mov     eax, dword ptr [esp + 0x40]
10010607  add     esi, 2
1001060a  add     ebx, ecx
1001060c  mov     ecx, dword ptr [esp + 0x44]
10010610  add     ebp, eax
10010612  mov     dword ptr [esp + 0x1c], edi
10010616  mov     dword ptr [esp + 0x24], ebx
1001061a  mov     dword ptr [0x1019430c], ebp
10010620  mov     edx, dword ptr [0x10194308]
10010626  mov     ebp, dword ptr [esp + 0x28]
1001062a  mov     eax, dword ptr [esp + 0x48]
1001062e  add     edx, ecx
10010630  mov     ecx, dword ptr [esp + 0x34]
10010634  mov     dword ptr [0x10194308], edx
1001063a  add     ebp, ecx
1001063c  dec     eax
1001063d  mov     dword ptr [esp + 0x28], ebp
10010641  mov     dword ptr [esp + 0x48], eax
10010645  jne     0x10010501
1001064b  mov     eax, dword ptr [esp + 0x2c]
1001064f  mov     ecx, dword ptr [esp + 0x10]
10010653  cmp     ecx, eax
10010655  jg      0x10010417
1001065b  mov     eax, ecx
1001065d  test    eax, eax
1001065f  jle     0x100108c9
10010665  mov     edx, dword ptr [eax*4 + 0x101944f4]
1001066c  mov     ecx, dword ptr [0x10194708]
10010672  mov     dword ptr [esp + 0x2c], edx
10010676  mov     edx, dword ptr [0x101943a4]
1001067c  imul    edx, eax
1001067f  add     ecx, edx
10010681  or      eax, 0xffffffff
10010684  mov     dword ptr [0x10194708], ecx
1001068a  or      ch, 1
1001068d  sar     ecx, 8
10010690  xor     edx, edx
10010692  div     ecx
10010694  mov     edx, dword ptr [0x101943a8]
1001069a  mov     ecx, dword ptr [0x10194710]
100106a0  imul    edx, dword ptr [esp + 0x10]
100106a5  add     ecx, edx
100106a7  mov     edx, dword ptr [0x101943ac]
100106ad  mov     dword ptr [0x10194710], ecx
100106b3  imul    edx, dword ptr [esp + 0x10]
100106b8  sar     ecx, 0x10
100106bb  shr     eax, 2
100106be  imul    ecx, eax
100106c1  mov     dword ptr [0x10194704], ecx
100106c7  sub     ecx, edi
100106c9  sar     ecx, 0xc
100106cc  imul    ecx, dword ptr [esp + 0x2c]
100106d1  sar     ecx, 4
100106d4  mov     dword ptr [esp + 0x18], ecx
100106d8  mov     ecx, dword ptr [0x10194714]
100106de  add     ecx, edx
100106e0  mov     edx, dword ptr [esp + 0x2c]
100106e4  mov     dword ptr [0x10194714], ecx
100106ea  sar     ecx, 0x10
100106ed  imul    ecx, eax
100106f0  sar     eax, 4
100106f3  imul    eax, dword ptr [esp + 0x38]
100106f8  mov     dword ptr [0x1019470c], ecx
100106fe  sub     ecx, ebx
10010700  sub     eax, ebp
10010702  sar     ecx, 0xc
10010705  sar     eax, 0xc
10010708  imul    ecx, edx
1001070b  imul    eax, edx
1001070e  sar     ecx, 4
10010711  sar     eax, 4
10010714  mov     dword ptr [esp + 0x20], ecx
10010718  mov     dword ptr [esp + 0x34], eax
1001071c  call    0x10015d70   ; Rop_SetupConstants
10010721  mov     eax, dword ptr [0x10194318]
10010726  mov     edx, dword ptr [0x10194310]
1001072c  mov     ecx, dword ptr [esp + 0x2c]
10010730  sub     eax, edx
10010732  sar     eax, 0xc
10010735  imul    eax, ecx
10010738  mov     edx, dword ptr [0x1019430c]
1001073e  sar     eax, 4
10010741  mov     dword ptr [esp + 0x3c], eax
10010745  mov     eax, dword ptr [0x10194320]
1001074a  sub     eax, edx
1001074c  mov     edx, dword ptr [0x10194308]
10010752  sar     eax, 0xc
10010755  imul    eax, ecx
10010758  sar     eax, 4
1001075b  mov     dword ptr [esp + 0x40], eax
1001075f  mov     eax, dword ptr [0x10194314]
10010764  sub     eax, edx
10010766  sar     eax, 0xc
10010769  imul    eax, ecx
1001076c  sar     eax, 4
1001076f  mov     dword ptr [esp + 0x44], eax
10010773  mov     eax, dword ptr [esp + 0x10]
10010777  test    eax, eax
10010779  jle     0x100108c9
1001077f  mov     dword ptr [esp + 0x48], eax
10010783  mov     ecx, dword ptr [esp + 0x4c]
10010787  mov     eax, dword ptr [esp + 0x30]
1001078b  sar     ebx, 0x10
1001078e  and     ebx, ecx
10010790  mov     ecx, dword ptr [esp + 0x50]
10010794  sar     ebp, 0x10
10010797  shl     ebx, cl
10010799  mov     ecx, dword ptr [esp + 0x54]
1001079d  mov     word ptr [eax], bp
100107a0  sar     edi, 0x10
100107a3  add     eax, 2
100107a6  and     edi, ecx
100107a8  mov     ecx, dword ptr [esp + 0x58]
100107ac  mov     dword ptr [esp + 0x30], eax
100107b0  add     ebx, edi
100107b2  xor     eax, eax
100107b4  xor     edx, edx
100107b6  mov     ax, word ptr [ecx + ebx*2]
100107ba  mov     dx, word ptr [esi]
100107bd  mov     ebx, eax
100107bf  mov     edi, eax
100107c1  shr     ebx, 8
100107c4  and     ebx, 0xf
100107c7  mov     ebp, edx
100107c9  imul    ebx, dword ptr [0x10194310]
100107d0  shr     edi, 0xc
100107d3  mov     ecx, 0x10
100107d8  mov     dword ptr [0x10194304], edi
100107de  sar     ebp, 8
100107e1  sub     ecx, edi
100107e3  and     ebp, 0xf8
100107e9  shr     ebx, 0x13
100107ec  imul    ebp, ecx
100107ef  imul    ebx, edi
100107f2  add     ebx, ebp
100107f4  mov     ebp, eax
100107f6  shr     ebp, 4
100107f9  and     ebp, 0xf
100107fc  and     eax, 0xf
100107ff  imul    ebp, dword ptr [0x1019430c]
10010806  imul    eax, dword ptr [0x10194308]
1001080d  shr     ebp, 0x13
10010810  imul    ebp, edi
10010813  mov     edi, edx
10010815  and     edx, 0x1f
10010818  sar     edi, 3
1001081b  and     edi, 0xfc
10010821  mov     dword ptr [0x1019431c], ecx
10010827  imul    edi, ecx
1001082a  shr     eax, 0x13
1001082d  imul    eax, dword ptr [0x10194304]
10010834  shl     edx, 3
10010837  imul    edx, ecx
1001083a  shl     ebx, 4
1001083d  add     ebp, edi
1001083f  mov     edi, dword ptr [esp + 0x1c]
10010843  and     ebx, 0xf81f
10010849  add     eax, edx
1001084b  mov     edx, dword ptr [esp + 0x18]
1001084f  mov     ecx, dword ptr [esp + 0x20]
10010853  sar     ebp, 1
10010855  or      ebx, ebp
10010857  add     edi, edx
10010859  mov     edx, dword ptr [esp + 0x3c]
1001085d  and     ebx, 0xffe0
10010863  sar     eax, 7
10010866  or      ebx, eax
10010868  mov     dword ptr [esp + 0x1c], edi
1001086c  mov     word ptr [esi], bx
1001086f  mov     eax, dword ptr [0x10194310]
10010874  mov     ebx, dword ptr [esp + 0x24]
10010878  mov     ebp, dword ptr [0x1019430c]
1001087e  add     eax, edx
10010880  add     esi, 2
10010883  mov     dword ptr [0x10194310], eax
10010888  mov     eax, dword ptr [esp + 0x40]
1001088c  add     ebx, ecx
1001088e  mov     ecx, dword ptr [esp + 0x44]
10010892  add     ebp, eax
10010894  mov     dword ptr [esp + 0x24], ebx
10010898  mov     dword ptr [0x1019430c], ebp
1001089e  mov     edx, dword ptr [0x10194308]
100108a4  mov     ebp, dword ptr [esp + 0x28]
100108a8  mov     eax, dword ptr [esp + 0x48]
100108ac  add     edx, ecx
100108ae  mov     ecx, dword ptr [esp + 0x34]
100108b2  mov     dword ptr [0x10194308], edx
100108b8  add     ebp, ecx
100108ba  dec     eax
100108bb  mov     dword ptr [esp + 0x28], ebp
100108bf  mov     dword ptr [esp + 0x48], eax
100108c3  jne     0x10010783
100108c9  pop     edi
100108ca  pop     esi
100108cb  pop     ebp
100108cc  pop     ebx
100108cd  add     esp, 0x58
100108d0  ret     

; ---- Rop25_555  0x100108e0, 1735 bytes
100108e0  sub     esp, 0x58
100108e3  mov     ecx, dword ptr [0x101944b4]
100108e9  mov     edx, dword ptr [0x101944b8]
100108ef  mov     eax, dword ptr [0x10194380]
100108f4  mov     dword ptr [esp + 0x40], ecx
100108f8  mov     ecx, dword ptr [0x101944a0]
100108fe  mov     dword ptr [esp + 0x38], edx
10010902  mov     edx, dword ptr [0x101944ac]
10010908  mov     dword ptr [esp + 0x44], ecx
1001090c  mov     ecx, dword ptr [0x101944e4]
10010912  push    ebx
10010913  mov     dword ptr [esp + 8], ecx
10010917  mov     ecx, dword ptr [0x10194388]
1001091d  push    ebp
1001091e  mov     ebp, dword ptr [0x10194384]
10010924  mov     dword ptr [esp + 0x24], eax
10010928  mov     eax, dword ptr [0x101944b0]
1001092d  mov     dword ptr [esp + 0x44], edx
10010931  mov     edx, dword ptr [0x101943c0]
10010937  push    esi
10010938  push    edi
10010939  mov     edi, dword ptr [0x1019449c]
1001093f  mov     dword ptr [esp + 0x64], ebp
10010943  test    ecx, ecx
10010945  mov     dword ptr [esp + 0x10], eax
10010949  mov     dword ptr [esp + 0x34], edx
1001094d  je      0x100109f4
10010953  mov     esi, dword ptr [0x10194710]
10010959  mov     ebx, dword ptr [0x10194714]
1001095f  mov     ecx, dword ptr [0x101943ac]
10010965  mov     edx, dword ptr [0x10194708]
1001096b  mov     ebp, eax
1001096d  mov     eax, dword ptr [0x101943a8]
10010972  mov     dword ptr [esp + 0x1c], eax
10010976  mov     eax, dword ptr [0x101943a4]
1001097b  mov     dword ptr [esp + 0x10], ebp
1001097f  mov     dword ptr [esp + 0x20], esi
10010983  mov     dword ptr [esp + 0x28], ebx
10010987  mov     dword ptr [esp + 0x24], ecx
1001098b  mov     dword ptr [esp + 0x18], edx
1001098f  mov     dword ptr [esp + 0x30], eax
10010993  mov     dword ptr [0x10194704], esi
10010999  mov     dword ptr [0x1019470c], ebx
1001099f  call    0x10015d70   ; Rop_SetupConstants
100109a4  mov     ecx, dword ptr [0x10194318]
100109aa  mov     eax, dword ptr [0x10194314]
100109af  mov     edx, dword ptr [0x10194320]
100109b5  mov     dword ptr [0x10194310], ecx
100109bb  mov     ecx, dword ptr [esp + 0x1c]
100109bf  mov     dword ptr [0x10194308], eax
100109c4  mov     eax, dword ptr [esp + 0x10]
100109c8  mov     dword ptr [0x1019430c], edx
100109ce  mov     edx, dword ptr [esp + 0x24]
100109d2  imul    ecx, eax
100109d5  imul    edx, eax
100109d8  mov     ebp, dword ptr [ebp*4 + 0x101944f4]
100109df  add     ecx, esi
100109e1  add     edx, ebx
100109e3  mov     dword ptr [0x10194704], ecx
100109e9  mov     dword ptr [0x1019470c], edx
100109ef  jmp     0x10010dd0
100109f4  mov     ecx, dword ptr [0x10194708]
100109fa  or      eax, 0xffffffff
100109fd  or      ch, 1
10010a00  xor     edx, edx
10010a02  sar     ecx, 8
10010a05  div     ecx
10010a07  mov     esi, dword ptr [0x10194710]
10010a0d  mov     ebx, dword ptr [0x10194714]
10010a13  sar     esi, 0x10
10010a16  sar     ebx, 0x10
10010a19  shr     eax, 2
10010a1c  imul    esi, eax
10010a1f  imul    ebx, eax
10010a22  mov     dword ptr [esp + 0x44], eax
10010a26  mov     dword ptr [0x10194704], esi
10010a2c  mov     dword ptr [0x1019470c], ebx
10010a32  mov     dword ptr [esp + 0x20], esi
10010a36  mov     dword ptr [esp + 0x28], ebx
10010a3a  call    0x10015d70   ; Rop_SetupConstants
10010a3f  mov     eax, dword ptr [0x10194320]
10010a44  mov     ecx, dword ptr [0x10194314]
10010a4a  mov     dword ptr [0x1019430c], eax
10010a4f  mov     eax, dword ptr [esp + 0x44]
10010a53  sar     eax, 4
10010a56  imul    eax, dword ptr [esp + 0x34]
10010a5b  mov     edx, dword ptr [0x10194318]
10010a61  mov     dword ptr [0x10194308], ecx
10010a67  mov     ecx, dword ptr [esp + 0x2c]
10010a6b  mov     dword ptr [esp + 0x18], eax
10010a6f  mov     eax, dword ptr [esp + 0x10]
10010a73  mov     dword ptr [0x10194310], edx
10010a79  cmp     eax, ecx
10010a7b  jle     0x10010d17
10010a81  mov     edx, dword ptr [0x101943a8]
10010a87  mov     eax, dword ptr [0x101943a4]
10010a8c  mov     ecx, ebp
10010a8e  shl     edx, cl
10010a90  shl     eax, cl
10010a92  mov     dword ptr [esp + 0x5c], edx
10010a96  mov     edx, dword ptr [0x101943ac]
10010a9c  shl     edx, cl
10010a9e  mov     dword ptr [esp + 0x58], eax
10010aa2  mov     dword ptr [esp + 0x60], edx
10010aa6  jmp     0x10010aac
10010aa8  mov     eax, dword ptr [esp + 0x58]
10010aac  mov     ecx, dword ptr [0x10194708]
10010ab2  xor     edx, edx
10010ab4  add     ecx, eax
10010ab6  or      eax, 0xffffffff
10010ab9  mov     dword ptr [0x10194708], ecx
10010abf  or      ch, 1
10010ac2  sar     ecx, 8
10010ac5  div     ecx
10010ac7  mov     edx, dword ptr [esp + 0x2c]
10010acb  mov     ecx, dword ptr [esp + 0x10]
10010acf  sub     ecx, edx
10010ad1  mov     edx, dword ptr [esp + 0x5c]
10010ad5  mov     dword ptr [esp + 0x10], ecx
10010ad9  mov     ecx, dword ptr [0x10194710]
10010adf  add     ecx, edx
10010ae1  mov     dword ptr [0x10194710], ecx
10010ae7  sar     ecx, 0x10
10010aea  shr     eax, 2
10010aed  imul    ecx, eax
10010af0  mov     edx, ecx
10010af2  mov     ecx, ebp
10010af4  mov     dword ptr [0x10194704], edx
10010afa  sub     edx, esi
10010afc  sar     edx, cl
10010afe  mov     ecx, dword ptr [0x10194714]
10010b04  mov     dword ptr [esp + 0x1c], edx
10010b08  mov     edx, dword ptr [esp + 0x60]
10010b0c  add     ecx, edx
10010b0e  mov     dword ptr [0x10194714], ecx
10010b14  sar     ecx, 0x10
10010b17  imul    ecx, eax
10010b1a  sar     eax, 4
10010b1d  imul    eax, dword ptr [esp + 0x34]
10010b22  mov     edx, ecx
10010b24  mov     ecx, ebp
10010b26  mov     dword ptr [0x1019470c], edx
10010b2c  sub     edx, ebx
10010b2e  sar     edx, cl
10010b30  mov     ecx, dword ptr [esp + 0x18]
10010b34  sub     eax, ecx
10010b36  mov     ecx, ebp
10010b38  sar     eax, cl
10010b3a  mov     dword ptr [esp + 0x24], edx
10010b3e  mov     dword ptr [esp + 0x30], eax
10010b42  call    0x10015d70   ; Rop_SetupConstants
10010b47  mov     eax, dword ptr [0x10194318]
10010b4c  mov     ecx, dword ptr [0x10194310]
10010b52  sub     eax, ecx
10010b54  mov     ecx, ebp
10010b56  sar     eax, cl
10010b58  mov     ecx, dword ptr [0x1019430c]
10010b5e  mov     dword ptr [esp + 0x38], eax
10010b62  mov     eax, dword ptr [0x10194320]
10010b67  sub     eax, ecx
10010b69  mov     ecx, ebp
10010b6b  sar     eax, cl
10010b6d  mov     ecx, dword ptr [0x10194308]
10010b73  mov     dword ptr [esp + 0x3c], eax
10010b77  mov     eax, dword ptr [0x10194314]
10010b7c  sub     eax, ecx
10010b7e  mov     ecx, ebp
10010b80  sar     eax, cl
10010b82  mov     dword ptr [esp + 0x40], eax
10010b86  mov     eax, dword ptr [esp + 0x2c]
10010b8a  test    eax, eax
10010b8c  jle     0x10010d09
10010b92  mov     dword ptr [esp + 0x44], eax
10010b96  mov     edx, dword ptr [esp + 0x14]
10010b9a  mov     eax, dword ptr [esp + 0x18]
10010b9e  xor     ecx, ecx
10010ba0  mov     cx, word ptr [edx]
10010ba3  sar     eax, 0x10
10010ba6  cmp     ecx, eax
10010ba8  jle     0x10010c92
10010bae  mov     ecx, dword ptr [esp + 0x48]
10010bb2  mov     eax, edx
10010bb4  sar     ebx, 0x10
10010bb7  and     ebx, ecx
10010bb9  mov     ecx, dword ptr [esp + 0x4c]
10010bbd  shl     ebx, cl
10010bbf  mov     ecx, dword ptr [esp + 0x50]
10010bc3  add     eax, 2
10010bc6  sar     esi, 0x10
10010bc9  and     esi, ecx
10010bcb  mov     ecx, dword ptr [esp + 0x54]
10010bcf  mov     dword ptr [esp + 0x14], eax
10010bd3  add     ebx, esi
10010bd5  xor     eax, eax
10010bd7  xor     edx, edx
10010bd9  mov     ax, word ptr [ecx + ebx*2]
10010bdd  mov     dx, word ptr [edi]
10010be0  mov     ebx, eax
10010be2  mov     ecx, eax
10010be4  shr     ebx, 8
10010be7  and     ebx, 0xf
10010bea  mov     ebp, edx
10010bec  imul    ebx, dword ptr [0x10194310]
10010bf3  shr     ecx, 0xc
10010bf6  mov     esi, 0x10
10010bfb  mov     dword ptr [0x10194304], ecx
10010c01  sar     ebp, 7
10010c04  sub     esi, ecx
10010c06  and     ebp, 0xf8
10010c0c  mov     dword ptr [0x1019431c], esi
10010c12  imul    ebp, esi
10010c15  shr     ebx, 0x13
10010c18  mov     esi, eax
10010c1a  imul    ebx, ecx
10010c1d  shr     esi, 4
10010c20  and     esi, 0xf
10010c23  and     eax, 0xf
10010c26  imul    esi, dword ptr [0x1019430c]
10010c2d  imul    eax, dword ptr [0x10194308]
10010c34  add     ebx, ebp
10010c36  mov     ebp, edx
10010c38  sar     ebp, 2
10010c3b  shr     esi, 0x13
10010c3e  and     ebp, 0xf8
10010c44  imul    esi, ecx
10010c47  imul    ebp, dword ptr [0x1019431c]
10010c4e  and     edx, 0x1f
10010c51  add     esi, ebp
10010c53  shr     eax, 0x13
10010c56  shl     edx, 3
10010c59  imul    eax, ecx
10010c5c  imul    edx, dword ptr [0x1019431c]
10010c63  shl     ebx, 3
10010c66  and     ebx, 0xfc1f
10010c6c  mov     ebp, dword ptr [esp + 0x64]
10010c70  sar     esi, 2
10010c73  or      ebx, esi
10010c75  mov     esi, dword ptr [esp + 0x20]
10010c79  add     eax, edx
10010c7b  and     ebx, 0xffe0
10010c81  sar     eax, 7
10010c84  or      ebx, eax
10010c86  mov     word ptr [edi], bx
10010c89  mov     ebx, dword ptr [esp + 0x28]
10010c8d  add     edi, 2
10010c90  jmp     0x10010ca0
10010c92  mov     ecx, dword ptr [esp + 0x14]
10010c96  add     ecx, 2
10010c99  add     edi, 2
10010c9c  mov     dword ptr [esp + 0x14], ecx
10010ca0  mov     edx, dword ptr [esp + 0x1c]
10010ca4  mov     eax, dword ptr [0x10194310]
10010ca9  mov     ecx, dword ptr [esp + 0x24]
10010cad  add     esi, edx
10010caf  mov     edx, dword ptr [esp + 0x38]
10010cb3  add     ebx, ecx
10010cb5  mov     ecx, dword ptr [0x1019430c]
10010cbb  add     eax, edx
10010cbd  mov     edx, dword ptr [0x10194308]
10010cc3  mov     dword ptr [0x10194310], eax
10010cc8  mov     eax, dword ptr [esp + 0x3c]
10010ccc  mov     dword ptr [esp + 0x20], esi
10010cd0  add     ecx, eax
10010cd2  mov     eax, dword ptr [esp + 0x44]
10010cd6  mov     dword ptr [0x1019430c], ecx
10010cdc  mov     ecx, dword ptr [esp + 0x40]
10010ce0  add     edx, ecx
10010ce2  mov     ecx, dword ptr [esp + 0x18]
10010ce6  mov     dword ptr [0x10194308], edx
10010cec  mov     edx, dword ptr [esp + 0x30]
10010cf0  add     ecx, edx
10010cf2  dec     eax
10010cf3  mov     dword ptr [esp + 0x28], ebx
10010cf7  mov     dword ptr [esp + 0x18], ecx
10010cfb  mov     dword ptr [esp + 0x44], eax
10010cff  jne     0x10010b96
10010d05  mov     eax, dword ptr [esp + 0x2c]
10010d09  mov     ecx, dword ptr [esp + 0x10]
10010d0d  cmp     ecx, eax
10010d0f  jg      0x10010aa8
10010d15  mov     eax, ecx
10010d17  test    eax, eax
10010d19  jle     0x10010f9f
10010d1f  mov     edx, dword ptr [0x101943a4]
10010d25  mov     ecx, dword ptr [0x10194708]
10010d2b  imul    edx, eax
10010d2e  mov     ebp, dword ptr [eax*4 + 0x101944f4]
10010d35  add     ecx, edx
10010d37  mov     dword ptr [0x10194708], ecx
10010d3d  or      ch, 1
10010d40  sar     ecx, 8
10010d43  or      eax, 0xffffffff
10010d46  xor     edx, edx
10010d48  div     ecx
10010d4a  mov     edx, dword ptr [0x101943a8]
10010d50  mov     ecx, dword ptr [0x10194710]
10010d56  imul    edx, dword ptr [esp + 0x10]
10010d5b  add     ecx, edx
10010d5d  mov     edx, dword ptr [0x101943ac]
10010d63  mov     dword ptr [0x10194710], ecx
10010d69  imul    edx, dword ptr [esp + 0x10]
10010d6e  sar     ecx, 0x10
10010d71  shr     eax, 2
10010d74  imul    ecx, eax
10010d77  mov     dword ptr [0x10194704], ecx
10010d7d  sub     ecx, esi
10010d7f  sar     ecx, 0xc
10010d82  imul    ecx, ebp
10010d85  sar     ecx, 4
10010d88  mov     dword ptr [esp + 0x1c], ecx
10010d8c  mov     ecx, dword ptr [0x10194714]
10010d92  add     ecx, edx
10010d94  mov     dword ptr [0x10194714], ecx
10010d9a  sar     ecx, 0x10
10010d9d  imul    ecx, eax
10010da0  mov     dword ptr [0x1019470c], ecx
10010da6  sub     ecx, ebx
10010da8  sar     ecx, 0xc
10010dab  imul    ecx, ebp
10010dae  sar     eax, 4
10010db1  imul    eax, dword ptr [esp + 0x34]
10010db6  sar     ecx, 4
10010db9  mov     dword ptr [esp + 0x24], ecx
10010dbd  mov     ecx, dword ptr [esp + 0x18]
10010dc1  sub     eax, ecx
10010dc3  sar     eax, 0xc
10010dc6  imul    eax, ebp
10010dc9  sar     eax, 4
10010dcc  mov     dword ptr [esp + 0x30], eax
10010dd0  call    0x10015d70   ; Rop_SetupConstants
10010dd5  mov     eax, dword ptr [0x10194318]
10010dda  mov     ecx, dword ptr [0x10194310]
10010de0  mov     edx, dword ptr [0x1019430c]
10010de6  sub     eax, ecx
10010de8  mov     ecx, dword ptr [0x10194320]
10010dee  sub     ecx, edx
10010df0  mov     edx, dword ptr [0x10194308]
10010df6  sar     ecx, 0xc
10010df9  imul    ecx, ebp
10010dfc  sar     ecx, 4
10010dff  mov     dword ptr [esp + 0x3c], ecx
10010e03  mov     ecx, dword ptr [0x10194314]
10010e09  sub     ecx, edx
10010e0b  sar     ecx, 0xc
10010e0e  imul    ecx, ebp
10010e11  sar     eax, 0xc
10010e14  imul    eax, ebp
10010e17  sar     ecx, 4
10010e1a  mov     dword ptr [esp + 0x40], ecx
10010e1e  mov     ecx, dword ptr [esp + 0x10]
10010e22  sar     eax, 4
10010e25  test    ecx, ecx
10010e27  mov     dword ptr [esp + 0x38], eax
10010e2b  jle     0x10010f9f
10010e31  mov     dword ptr [esp + 0x44], ecx
10010e35  mov     ebp, dword ptr [esp + 0x14]
10010e39  mov     ecx, dword ptr [esp + 0x18]
10010e3d  xor     edx, edx
10010e3f  mov     dx, word ptr [ebp]
10010e43  sar     ecx, 0x10
10010e46  cmp     edx, ecx
10010e48  jle     0x10010f2e
10010e4e  mov     ecx, dword ptr [esp + 0x48]
10010e52  mov     eax, ebp
10010e54  sar     ebx, 0x10
10010e57  and     ebx, ecx
10010e59  mov     ecx, dword ptr [esp + 0x4c]
10010e5d  shl     ebx, cl
10010e5f  mov     ecx, dword ptr [esp + 0x50]
10010e63  add     eax, 2
10010e66  sar     esi, 0x10
10010e69  and     esi, ecx
10010e6b  mov     ecx, dword ptr [esp + 0x54]
10010e6f  mov     dword ptr [esp + 0x14], eax
10010e73  add     ebx, esi
10010e75  xor     eax, eax
10010e77  xor     edx, edx
10010e79  mov     ax, word ptr [ecx + ebx*2]
10010e7d  mov     dx, word ptr [edi]
10010e80  mov     ebx, eax
10010e82  mov     ecx, eax
10010e84  shr     ebx, 8
10010e87  and     ebx, 0xf
10010e8a  mov     ebp, edx
10010e8c  imul    ebx, dword ptr [0x10194310]
10010e93  shr     ecx, 0xc
10010e96  mov     esi, 0x10
10010e9b  mov     dword ptr [0x10194304], ecx
10010ea1  sar     ebp, 7
10010ea4  sub     esi, ecx
10010ea6  and     ebp, 0xf8
10010eac  shr     ebx, 0x13
10010eaf  imul    ebp, esi
10010eb2  imul    ebx, ecx
10010eb5  add     ebx, ebp
10010eb7  mov     ebp, eax
10010eb9  shr     ebp, 4
10010ebc  and     ebp, 0xf
10010ebf  and     eax, 0xf
10010ec2  imul    ebp, dword ptr [0x1019430c]
10010ec9  imul    eax, dword ptr [0x10194308]
10010ed0  shr     ebp, 0x13
10010ed3  imul    ebp, ecx
10010ed6  mov     ecx, edx
10010ed8  and     edx, 0x1f
10010edb  sar     ecx, 2
10010ede  and     ecx, 0xf8
10010ee4  mov     dword ptr [0x1019431c], esi
10010eea  imul    ecx, esi
10010eed  shr     eax, 0x13
10010ef0  imul    eax, dword ptr [0x10194304]
10010ef7  shl     edx, 3
10010efa  imul    edx, esi
10010efd  shl     ebx, 3
10010f00  add     ebp, ecx
10010f02  and     ebx, 0xfc1f
10010f08  sar     ebp, 2
10010f0b  mov     esi, dword ptr [esp + 0x20]
10010f0f  or      ebx, ebp
10010f11  add     eax, edx
10010f13  and     ebx, 0xffe0
10010f19  sar     eax, 7
10010f1c  or      ebx, eax
10010f1e  mov     eax, dword ptr [esp + 0x38]
10010f22  mov     word ptr [edi], bx
10010f25  mov     ebx, dword ptr [esp + 0x28]
10010f29  add     edi, 2
10010f2c  jmp     0x10010f3c
10010f2e  mov     edx, dword ptr [esp + 0x14]
10010f32  add     edx, 2
10010f35  add     edi, 2
10010f38  mov     dword ptr [esp + 0x14], edx
10010f3c  mov     ebp, dword ptr [esp + 0x1c]
10010f40  mov     edx, dword ptr [esp + 0x24]
10010f44  mov     ecx, dword ptr [0x10194310]
10010f4a  add     esi, ebp
10010f4c  mov     ebp, dword ptr [0x1019430c]
10010f52  add     ebx, edx
10010f54  mov     edx, dword ptr [esp + 0x3c]
10010f58  add     ecx, eax
10010f5a  mov     dword ptr [0x10194310], ecx
10010f60  mov     ecx, dword ptr [esp + 0x40]
10010f64  add     ebp, edx
10010f66  mov     edx, dword ptr [0x10194308]
10010f6c  add     edx, ecx
10010f6e  mov     ecx, dword ptr [esp + 0x44]
10010f72  mov     dword ptr [0x1019430c], ebp
10010f78  mov     ebp, dword ptr [esp + 0x18]
10010f7c  mov     dword ptr [0x10194308], edx
10010f82  mov     edx, dword ptr [esp + 0x30]
10010f86  add     ebp, edx
10010f88  dec     ecx
10010f89  mov     dword ptr [esp + 0x20], esi
10010f8d  mov     dword ptr [esp + 0x28], ebx
10010f91  mov     dword ptr [esp + 0x18], ebp
10010f95  mov     dword ptr [esp + 0x44], ecx
10010f99  jne     0x10010e35
10010f9f  pop     edi
10010fa0  pop     esi
10010fa1  pop     ebp
10010fa2  pop     ebx
10010fa3  add     esp, 0x58
10010fa6  ret     

; ---- Rop25_565  0x10010fb0, 1733 bytes
10010fb0  sub     esp, 0x58
10010fb3  mov     ecx, dword ptr [0x101944b4]
10010fb9  mov     edx, dword ptr [0x101944b8]
10010fbf  mov     eax, dword ptr [0x10194380]
10010fc4  mov     dword ptr [esp + 0x40], ecx
10010fc8  mov     ecx, dword ptr [0x101944a0]
10010fce  mov     dword ptr [esp + 0x38], edx
10010fd2  mov     edx, dword ptr [0x101944ac]
10010fd8  mov     dword ptr [esp + 0x44], ecx
10010fdc  mov     ecx, dword ptr [0x101944e4]
10010fe2  push    ebx
10010fe3  mov     dword ptr [esp + 8], ecx
10010fe7  mov     ecx, dword ptr [0x10194388]
10010fed  push    ebp
10010fee  mov     ebp, dword ptr [0x10194384]
10010ff4  mov     dword ptr [esp + 0x24], eax
10010ff8  mov     eax, dword ptr [0x101944b0]
10010ffd  mov     dword ptr [esp + 0x44], edx
10011001  mov     edx, dword ptr [0x101943c0]
10011007  push    esi
10011008  push    edi
10011009  mov     edi, dword ptr [0x1019449c]
1001100f  mov     dword ptr [esp + 0x64], ebp
10011013  test    ecx, ecx
10011015  mov     dword ptr [esp + 0x10], eax
10011019  mov     dword ptr [esp + 0x34], edx
1001101d  je      0x100110c4
10011023  mov     esi, dword ptr [0x10194710]
10011029  mov     ebx, dword ptr [0x10194714]
1001102f  mov     ecx, dword ptr [0x101943ac]
10011035  mov     edx, dword ptr [0x10194708]
1001103b  mov     ebp, eax
1001103d  mov     eax, dword ptr [0x101943a8]
10011042  mov     dword ptr [esp + 0x1c], eax
10011046  mov     eax, dword ptr [0x101943a4]
1001104b  mov     dword ptr [esp + 0x10], ebp
1001104f  mov     dword ptr [esp + 0x20], esi
10011053  mov     dword ptr [esp + 0x28], ebx
10011057  mov     dword ptr [esp + 0x24], ecx
1001105b  mov     dword ptr [esp + 0x18], edx
1001105f  mov     dword ptr [esp + 0x30], eax
10011063  mov     dword ptr [0x10194704], esi
10011069  mov     dword ptr [0x1019470c], ebx
1001106f  call    0x10015d70   ; Rop_SetupConstants
10011074  mov     ecx, dword ptr [0x10194318]
1001107a  mov     eax, dword ptr [0x10194314]
1001107f  mov     edx, dword ptr [0x10194320]
10011085  mov     dword ptr [0x10194310], ecx
1001108b  mov     ecx, dword ptr [esp + 0x1c]
1001108f  mov     dword ptr [0x10194308], eax
10011094  mov     eax, dword ptr [esp + 0x10]
10011098  mov     dword ptr [0x1019430c], edx
1001109e  mov     edx, dword ptr [esp + 0x24]
100110a2  imul    ecx, eax
100110a5  imul    edx, eax
100110a8  mov     ebp, dword ptr [ebp*4 + 0x101944f4]
100110af  add     ecx, esi
100110b1  add     edx, ebx
100110b3  mov     dword ptr [0x10194704], ecx
100110b9  mov     dword ptr [0x1019470c], edx
100110bf  jmp     0x1001149f
100110c4  mov     ecx, dword ptr [0x10194708]
100110ca  or      eax, 0xffffffff
100110cd  or      ch, 1
100110d0  xor     edx, edx
100110d2  sar     ecx, 8
100110d5  div     ecx
100110d7  mov     esi, dword ptr [0x10194710]
100110dd  mov     ebx, dword ptr [0x10194714]
100110e3  sar     esi, 0x10
100110e6  sar     ebx, 0x10
100110e9  shr     eax, 2
100110ec  imul    esi, eax
100110ef  imul    ebx, eax
100110f2  mov     dword ptr [esp + 0x44], eax
100110f6  mov     dword ptr [0x10194704], esi
100110fc  mov     dword ptr [0x1019470c], ebx
10011102  mov     dword ptr [esp + 0x20], esi
10011106  mov     dword ptr [esp + 0x28], ebx
1001110a  call    0x10015d70   ; Rop_SetupConstants
1001110f  mov     eax, dword ptr [0x10194320]
10011114  mov     ecx, dword ptr [0x10194314]
1001111a  mov     dword ptr [0x1019430c], eax
1001111f  mov     eax, dword ptr [esp + 0x44]
10011123  sar     eax, 4
10011126  imul    eax, dword ptr [esp + 0x34]
1001112b  mov     edx, dword ptr [0x10194318]
10011131  mov     dword ptr [0x10194308], ecx
10011137  mov     ecx, dword ptr [esp + 0x2c]
1001113b  mov     dword ptr [esp + 0x18], eax
1001113f  mov     eax, dword ptr [esp + 0x10]
10011143  mov     dword ptr [0x10194310], edx
10011149  cmp     eax, ecx
1001114b  jle     0x100113e6
10011151  mov     edx, dword ptr [0x101943a8]
10011157  mov     eax, dword ptr [0x101943a4]
1001115c  mov     ecx, ebp
1001115e  shl     edx, cl
10011160  shl     eax, cl
10011162  mov     dword ptr [esp + 0x5c], edx
10011166  mov     edx, dword ptr [0x101943ac]
1001116c  shl     edx, cl
1001116e  mov     dword ptr [esp + 0x58], eax
10011172  mov     dword ptr [esp + 0x60], edx
10011176  jmp     0x1001117c
10011178  mov     eax, dword ptr [esp + 0x58]
1001117c  mov     ecx, dword ptr [0x10194708]
10011182  xor     edx, edx
10011184  add     ecx, eax
10011186  or      eax, 0xffffffff
10011189  mov     dword ptr [0x10194708], ecx
1001118f  or      ch, 1
10011192  sar     ecx, 8
10011195  div     ecx
10011197  mov     edx, dword ptr [esp + 0x2c]
1001119b  mov     ecx, dword ptr [esp + 0x10]
1001119f  sub     ecx, edx
100111a1  mov     edx, dword ptr [esp + 0x5c]
100111a5  mov     dword ptr [esp + 0x10], ecx
100111a9  mov     ecx, dword ptr [0x10194710]
100111af  add     ecx, edx
100111b1  mov     dword ptr [0x10194710], ecx
100111b7  sar     ecx, 0x10
100111ba  shr     eax, 2
100111bd  imul    ecx, eax
100111c0  mov     edx, ecx
100111c2  mov     ecx, ebp
100111c4  mov     dword ptr [0x10194704], edx
100111ca  sub     edx, esi
100111cc  sar     edx, cl
100111ce  mov     ecx, dword ptr [0x10194714]
100111d4  mov     dword ptr [esp + 0x1c], edx
100111d8  mov     edx, dword ptr [esp + 0x60]
100111dc  add     ecx, edx
100111de  mov     dword ptr [0x10194714], ecx
100111e4  sar     ecx, 0x10
100111e7  imul    ecx, eax
100111ea  sar     eax, 4
100111ed  imul    eax, dword ptr [esp + 0x34]
100111f2  mov     edx, ecx
100111f4  mov     ecx, ebp
100111f6  mov     dword ptr [0x1019470c], edx
100111fc  sub     edx, ebx
100111fe  sar     edx, cl
10011200  mov     ecx, dword ptr [esp + 0x18]
10011204  sub     eax, ecx
10011206  mov     ecx, ebp
10011208  sar     eax, cl
1001120a  mov     dword ptr [esp + 0x24], edx
1001120e  mov     dword ptr [esp + 0x30], eax
10011212  call    0x10015d70   ; Rop_SetupConstants
10011217  mov     eax, dword ptr [0x10194318]
1001121c  mov     ecx, dword ptr [0x10194310]
10011222  sub     eax, ecx
10011224  mov     ecx, ebp
10011226  sar     eax, cl
10011228  mov     ecx, dword ptr [0x1019430c]
1001122e  mov     dword ptr [esp + 0x38], eax
10011232  mov     eax, dword ptr [0x10194320]
10011237  sub     eax, ecx
10011239  mov     ecx, ebp
1001123b  sar     eax, cl
1001123d  mov     ecx, dword ptr [0x10194308]
10011243  mov     dword ptr [esp + 0x3c], eax
10011247  mov     eax, dword ptr [0x10194314]
1001124c  sub     eax, ecx
1001124e  mov     ecx, ebp
10011250  sar     eax, cl
10011252  mov     dword ptr [esp + 0x40], eax
10011256  mov     eax, dword ptr [esp + 0x2c]
1001125a  test    eax, eax
1001125c  jle     0x100113d8
10011262  mov     dword ptr [esp + 0x44], eax
10011266  mov     edx, dword ptr [esp + 0x14]
1001126a  mov     eax, dword ptr [esp + 0x18]
1001126e  xor     ecx, ecx
10011270  mov     cx, word ptr [edx]
10011273  sar     eax, 0x10
10011276  cmp     ecx, eax
10011278  jle     0x10011361
1001127e  mov     ecx, dword ptr [esp + 0x48]
10011282  mov     eax, edx
10011284  sar     ebx, 0x10
10011287  and     ebx, ecx
10011289  mov     ecx, dword ptr [esp + 0x4c]
1001128d  shl     ebx, cl
1001128f  mov     ecx, dword ptr [esp + 0x50]
10011293  add     eax, 2
10011296  sar     esi, 0x10
10011299  and     esi, ecx
1001129b  mov     ecx, dword ptr [esp + 0x54]
1001129f  mov     dword ptr [esp + 0x14], eax
100112a3  add     ebx, esi
100112a5  xor     eax, eax
100112a7  xor     edx, edx
100112a9  mov     ax, word ptr [ecx + ebx*2]
100112ad  mov     dx, word ptr [edi]
100112b0  mov     ebx, eax
100112b2  mov     ecx, eax
100112b4  shr     ebx, 8
100112b7  and     ebx, 0xf
100112ba  mov     ebp, edx
100112bc  imul    ebx, dword ptr [0x10194310]
100112c3  shr     ecx, 0xc
100112c6  mov     esi, 0x10
100112cb  mov     dword ptr [0x10194304], ecx
100112d1  sar     ebp, 8
100112d4  sub     esi, ecx
100112d6  and     ebp, 0xf8
100112dc  mov     dword ptr [0x1019431c], esi
100112e2  imul    ebp, esi
100112e5  shr     ebx, 0x13
100112e8  mov     esi, eax
100112ea  imul    ebx, ecx
100112ed  shr     esi, 4
100112f0  and     esi, 0xf
100112f3  and     eax, 0xf
100112f6  imul    esi, dword ptr [0x1019430c]
100112fd  imul    eax, dword ptr [0x10194308]
10011304  add     ebx, ebp
10011306  mov     ebp, edx
10011308  sar     ebp, 3
1001130b  shr     esi, 0x13
1001130e  and     ebp, 0xfc
10011314  imul    esi, ecx
10011317  imul    ebp, dword ptr [0x1019431c]
1001131e  and     edx, 0x1f
10011321  add     esi, ebp
10011323  shr     eax, 0x13
10011326  shl     edx, 3
10011329  imul    eax, ecx
1001132c  imul    edx, dword ptr [0x1019431c]
10011333  shl     ebx, 4
10011336  and     ebx, 0xf81f
1001133c  mov     ebp, dword ptr [esp + 0x64]
10011340  sar     esi, 1
10011342  or      ebx, esi
10011344  mov     esi, dword ptr [esp + 0x20]
10011348  add     eax, edx
1001134a  and     ebx, 0xffe0
10011350  sar     eax, 7
10011353  or      ebx, eax
10011355  mov     word ptr [edi], bx
10011358  mov     ebx, dword ptr [esp + 0x28]
1001135c  add     edi, 2
1001135f  jmp     0x1001136f
10011361  mov     ecx, dword ptr [esp + 0x14]
10011365  add     ecx, 2
10011368  add     edi, 2
1001136b  mov     dword ptr [esp + 0x14], ecx
1001136f  mov     edx, dword ptr [esp + 0x1c]
10011373  mov     eax, dword ptr [0x10194310]
10011378  mov     ecx, dword ptr [esp + 0x24]
1001137c  add     esi, edx
1001137e  mov     edx, dword ptr [esp + 0x38]
10011382  add     ebx, ecx
10011384  mov     ecx, dword ptr [0x1019430c]
1001138a  add     eax, edx
1001138c  mov     edx, dword ptr [0x10194308]
10011392  mov     dword ptr [0x10194310], eax
10011397  mov     eax, dword ptr [esp + 0x3c]
1001139b  mov     dword ptr [esp + 0x20], esi
1001139f  add     ecx, eax
100113a1  mov     eax, dword ptr [esp + 0x44]
100113a5  mov     dword ptr [0x1019430c], ecx
100113ab  mov     ecx, dword ptr [esp + 0x40]
100113af  add     edx, ecx
100113b1  mov     ecx, dword ptr [esp + 0x18]
100113b5  mov     dword ptr [0x10194308], edx
100113bb  mov     edx, dword ptr [esp + 0x30]
100113bf  add     ecx, edx
100113c1  dec     eax
100113c2  mov     dword ptr [esp + 0x28], ebx
100113c6  mov     dword ptr [esp + 0x18], ecx
100113ca  mov     dword ptr [esp + 0x44], eax
100113ce  jne     0x10011266
100113d4  mov     eax, dword ptr [esp + 0x2c]
100113d8  mov     ecx, dword ptr [esp + 0x10]
100113dc  cmp     ecx, eax
100113de  jg      0x10011178
100113e4  mov     eax, ecx
100113e6  test    eax, eax
100113e8  jle     0x1001166d
100113ee  mov     edx, dword ptr [0x101943a4]
100113f4  mov     ecx, dword ptr [0x10194708]
100113fa  imul    edx, eax
100113fd  mov     ebp, dword ptr [eax*4 + 0x101944f4]
10011404  add     ecx, edx
10011406  mov     dword ptr [0x10194708], ecx
1001140c  or      ch, 1
1001140f  sar     ecx, 8
10011412  or      eax, 0xffffffff
10011415  xor     edx, edx
10011417  div     ecx
10011419  mov     edx, dword ptr [0x101943a8]
1001141f  mov     ecx, dword ptr [0x10194710]
10011425  imul    edx, dword ptr [esp + 0x10]
1001142a  add     ecx, edx
1001142c  mov     edx, dword ptr [0x101943ac]
10011432  mov     dword ptr [0x10194710], ecx
10011438  imul    edx, dword ptr [esp + 0x10]
1001143d  sar     ecx, 0x10
10011440  shr     eax, 2
10011443  imul    ecx, eax
10011446  mov     dword ptr [0x10194704], ecx
1001144c  sub     ecx, esi
1001144e  sar     ecx, 0xc
10011451  imul    ecx, ebp
10011454  sar     ecx, 4
10011457  mov     dword ptr [esp + 0x1c], ecx
1001145b  mov     ecx, dword ptr [0x10194714]
10011461  add     ecx, edx
10011463  mov     dword ptr [0x10194714], ecx
10011469  sar     ecx, 0x10
1001146c  imul    ecx, eax
1001146f  mov     dword ptr [0x1019470c], ecx
10011475  sub     ecx, ebx
10011477  sar     ecx, 0xc
1001147a  imul    ecx, ebp
1001147d  sar     eax, 4
10011480  imul    eax, dword ptr [esp + 0x34]
10011485  sar     ecx, 4
10011488  mov     dword ptr [esp + 0x24], ecx
1001148c  mov     ecx, dword ptr [esp + 0x18]
10011490  sub     eax, ecx
10011492  sar     eax, 0xc
10011495  imul    eax, ebp
10011498  sar     eax, 4
1001149b  mov     dword ptr [esp + 0x30], eax
1001149f  call    0x10015d70   ; Rop_SetupConstants
100114a4  mov     eax, dword ptr [0x10194318]
100114a9  mov     ecx, dword ptr [0x10194310]
100114af  mov     edx, dword ptr [0x1019430c]
100114b5  sub     eax, ecx
100114b7  mov     ecx, dword ptr [0x10194320]
100114bd  sub     ecx, edx
100114bf  mov     edx, dword ptr [0x10194308]
100114c5  sar     ecx, 0xc
100114c8  imul    ecx, ebp
100114cb  sar     ecx, 4
100114ce  mov     dword ptr [esp + 0x3c], ecx
100114d2  mov     ecx, dword ptr [0x10194314]
100114d8  sub     ecx, edx
100114da  sar     ecx, 0xc
100114dd  imul    ecx, ebp
100114e0  sar     eax, 0xc
100114e3  imul    eax, ebp
100114e6  sar     ecx, 4
100114e9  mov     dword ptr [esp + 0x40], ecx
100114ed  mov     ecx, dword ptr [esp + 0x10]
100114f1  sar     eax, 4
100114f4  test    ecx, ecx
100114f6  mov     dword ptr [esp + 0x38], eax
100114fa  jle     0x1001166d
10011500  mov     dword ptr [esp + 0x44], ecx
10011504  mov     ebp, dword ptr [esp + 0x14]
10011508  mov     ecx, dword ptr [esp + 0x18]
1001150c  xor     edx, edx
1001150e  mov     dx, word ptr [ebp]
10011512  sar     ecx, 0x10
10011515  cmp     edx, ecx
10011517  jle     0x100115fc
1001151d  mov     ecx, dword ptr [esp + 0x48]
10011521  mov     eax, ebp
10011523  sar     ebx, 0x10
10011526  and     ebx, ecx
10011528  mov     ecx, dword ptr [esp + 0x4c]
1001152c  shl     ebx, cl
1001152e  mov     ecx, dword ptr [esp + 0x50]
10011532  add     eax, 2
10011535  sar     esi, 0x10
10011538  and     esi, ecx
1001153a  mov     ecx, dword ptr [esp + 0x54]
1001153e  mov     dword ptr [esp + 0x14], eax
10011542  add     ebx, esi
10011544  xor     eax, eax
10011546  xor     edx, edx
10011548  mov     ax, word ptr [ecx + ebx*2]
1001154c  mov     dx, word ptr [edi]
1001154f  mov     ebx, eax
10011551  mov     ecx, eax
10011553  shr     ebx, 8
10011556  and     ebx, 0xf
10011559  mov     ebp, edx
1001155b  imul    ebx, dword ptr [0x10194310]
10011562  shr     ecx, 0xc
10011565  mov     esi, 0x10
1001156a  mov     dword ptr [0x10194304], ecx
10011570  sar     ebp, 8
10011573  sub     esi, ecx
10011575  and     ebp, 0xf8
1001157b  shr     ebx, 0x13
1001157e  imul    ebp, esi
10011581  imul    ebx, ecx
10011584  add     ebx, ebp
10011586  mov     ebp, eax
10011588  shr     ebp, 4
1001158b  and     ebp, 0xf
1001158e  and     eax, 0xf
10011591  imul    ebp, dword ptr [0x1019430c]
10011598  imul    eax, dword ptr [0x10194308]
1001159f  shr     ebp, 0x13
100115a2  imul    ebp, ecx
100115a5  mov     ecx, edx
100115a7  and     edx, 0x1f
100115aa  sar     ecx, 3
100115ad  and     ecx, 0xfc
100115b3  mov     dword ptr [0x1019431c], esi
100115b9  imul    ecx, esi
100115bc  shr     eax, 0x13
100115bf  imul    eax, dword ptr [0x10194304]
100115c6  shl     edx, 3
100115c9  imul    edx, esi
100115cc  shl     ebx, 4
100115cf  add     ebp, ecx
100115d1  and     ebx, 0xf81f
100115d7  sar     ebp, 1
100115d9  mov     esi, dword ptr [esp + 0x20]
100115dd  or      ebx, ebp
100115df  add     eax, edx
100115e1  and     ebx, 0xffe0
100115e7  sar     eax, 7
100115ea  or      ebx, eax
100115ec  mov     eax, dword ptr [esp + 0x38]
100115f0  mov     word ptr [edi], bx
100115f3  mov     ebx, dword ptr [esp + 0x28]
100115f7  add     edi, 2
100115fa  jmp     0x1001160a
100115fc  mov     edx, dword ptr [esp + 0x14]
10011600  add     edx, 2
10011603  add     edi, 2
10011606  mov     dword ptr [esp + 0x14], edx
1001160a  mov     ebp, dword ptr [esp + 0x1c]
1001160e  mov     edx, dword ptr [esp + 0x24]
10011612  mov     ecx, dword ptr [0x10194310]
10011618  add     esi, ebp
1001161a  mov     ebp, dword ptr [0x1019430c]
10011620  add     ebx, edx
10011622  mov     edx, dword ptr [esp + 0x3c]
10011626  add     ecx, eax
10011628  mov     dword ptr [0x10194310], ecx
1001162e  mov     ecx, dword ptr [esp + 0x40]
10011632  add     ebp, edx
10011634  mov     edx, dword ptr [0x10194308]
1001163a  add     edx, ecx
1001163c  mov     ecx, dword ptr [esp + 0x44]
10011640  mov     dword ptr [0x1019430c], ebp
10011646  mov     ebp, dword ptr [esp + 0x18]
1001164a  mov     dword ptr [0x10194308], edx
10011650  mov     edx, dword ptr [esp + 0x30]
10011654  add     ebp, edx
10011656  dec     ecx
10011657  mov     dword ptr [esp + 0x20], esi
1001165b  mov     dword ptr [esp + 0x28], ebx
1001165f  mov     dword ptr [esp + 0x18], ebp
10011663  mov     dword ptr [esp + 0x44], ecx
10011667  jne     0x10011504
1001166d  pop     edi
1001166e  pop     esi
1001166f  pop     ebp
10011670  pop     ebx
10011671  add     esp, 0x58
10011674  ret     

; ---- Rop26_555  0x10011680, 1734 bytes
10011680  sub     esp, 0x58
10011683  mov     ecx, dword ptr [0x10194384]
10011689  mov     edx, dword ptr [0x101944b4]
1001168f  mov     eax, dword ptr [0x10194380]
10011694  mov     dword ptr [esp + 8], ecx
10011698  mov     ecx, dword ptr [0x101944b8]
1001169e  mov     dword ptr [esp + 0x44], edx
100116a2  mov     edx, dword ptr [0x101944a0]
100116a8  mov     dword ptr [esp + 0x3c], ecx
100116ac  mov     ecx, dword ptr [0x101944ac]
100116b2  push    ebx
100116b3  mov     dword ptr [esp + 0x44], ecx
100116b7  mov     ecx, dword ptr [0x10194388]
100116bd  push    ebp
100116be  mov     dword ptr [esp + 0x24], eax
100116c2  mov     eax, dword ptr [0x101944b0]
100116c7  mov     dword ptr [esp + 0x50], edx
100116cb  mov     edx, dword ptr [0x101943c0]
100116d1  push    esi
100116d2  mov     esi, dword ptr [0x101944e4]
100116d8  push    edi
100116d9  mov     edi, dword ptr [0x1019449c]
100116df  mov     dword ptr [esp + 0x10], eax
100116e3  test    ecx, ecx
100116e5  mov     dword ptr [esp + 0x34], edx
100116e9  je      0x10011792
100116ef  mov     ebx, dword ptr [0x10194710]
100116f5  mov     ebp, dword ptr [0x10194714]
100116fb  mov     ecx, dword ptr [0x101943ac]
10011701  mov     edx, dword ptr [0x10194708]
10011707  mov     dword ptr [esp + 0x10], eax
1001170b  mov     eax, dword ptr [0x101943a8]
10011710  mov     dword ptr [esp + 0x1c], eax
10011714  mov     eax, dword ptr [0x101943a4]
10011719  mov     dword ptr [esp + 0x20], ebx
1001171d  mov     dword ptr [esp + 0x28], ebp
10011721  mov     dword ptr [esp + 0x24], ecx
10011725  mov     dword ptr [esp + 0x14], edx
10011729  mov     dword ptr [esp + 0x30], eax
1001172d  mov     dword ptr [0x10194704], ebx
10011733  mov     dword ptr [0x1019470c], ebp
10011739  call    0x10015d70   ; Rop_SetupConstants
1001173e  mov     eax, dword ptr [0x10194314]
10011743  mov     ecx, dword ptr [0x10194318]
10011749  mov     edx, dword ptr [0x10194320]
1001174f  mov     dword ptr [0x10194308], eax
10011754  mov     eax, dword ptr [esp + 0x10]
10011758  mov     dword ptr [0x10194310], ecx
1001175e  mov     dword ptr [0x1019430c], edx
10011764  mov     edx, dword ptr [esp + 0x1c]
10011768  mov     ecx, dword ptr [eax*4 + 0x101944f4]
1001176f  imul    edx, eax
10011772  mov     dword ptr [esp + 0x2c], ecx
10011776  mov     ecx, dword ptr [esp + 0x24]
1001177a  imul    ecx, eax
1001177d  add     edx, ebx
1001177f  add     ecx, ebp
10011781  mov     dword ptr [0x10194704], edx
10011787  mov     dword ptr [0x1019470c], ecx
1001178d  jmp     0x10011b77
10011792  mov     ecx, dword ptr [0x10194708]
10011798  or      eax, 0xffffffff
1001179b  or      ch, 1
1001179e  xor     edx, edx
100117a0  sar     ecx, 8
100117a3  div     ecx
100117a5  mov     ebx, dword ptr [0x10194710]
100117ab  mov     ebp, dword ptr [0x10194714]
100117b1  sar     ebx, 0x10
100117b4  sar     ebp, 0x10
100117b7  shr     eax, 2
100117ba  imul    ebx, eax
100117bd  imul    ebp, eax
100117c0  mov     dword ptr [esp + 0x48], eax
100117c4  mov     dword ptr [0x10194704], ebx
100117ca  mov     dword ptr [0x1019470c], ebp
100117d0  mov     dword ptr [esp + 0x20], ebx
100117d4  mov     dword ptr [esp + 0x28], ebp
100117d8  call    0x10015d70   ; Rop_SetupConstants
100117dd  mov     eax, dword ptr [0x10194320]
100117e2  mov     ecx, dword ptr [0x10194314]
100117e8  mov     dword ptr [0x1019430c], eax
100117ed  mov     eax, dword ptr [esp + 0x48]
100117f1  sar     eax, 4
100117f4  imul    eax, dword ptr [esp + 0x34]
100117f9  mov     edx, dword ptr [0x10194318]
100117ff  mov     dword ptr [0x10194308], ecx
10011805  mov     ecx, dword ptr [esp + 0x2c]
10011809  mov     dword ptr [esp + 0x14], eax
1001180d  mov     eax, dword ptr [esp + 0x10]
10011811  mov     dword ptr [0x10194310], edx
10011817  cmp     eax, ecx
10011819  jle     0x10011ab4
1001181f  mov     ecx, dword ptr [esp + 0x18]
10011823  mov     edx, dword ptr [0x101943a8]
10011829  mov     eax, dword ptr [0x101943a4]
1001182e  shl     edx, cl
10011830  shl     eax, cl
10011832  mov     dword ptr [esp + 0x60], edx
10011836  mov     edx, dword ptr [0x101943ac]
1001183c  shl     edx, cl
1001183e  mov     dword ptr [esp + 0x5c], eax
10011842  mov     dword ptr [esp + 0x64], edx
10011846  jmp     0x1001184c
10011848  mov     eax, dword ptr [esp + 0x5c]
1001184c  mov     ecx, dword ptr [0x10194708]
10011852  xor     edx, edx
10011854  add     ecx, eax
10011856  or      eax, 0xffffffff
10011859  mov     dword ptr [0x10194708], ecx
1001185f  or      ch, 1
10011862  sar     ecx, 8
10011865  div     ecx
10011867  mov     edx, dword ptr [esp + 0x2c]
1001186b  mov     ecx, dword ptr [esp + 0x10]
1001186f  sub     ecx, edx
10011871  mov     edx, dword ptr [esp + 0x60]
10011875  mov     dword ptr [esp + 0x10], ecx
10011879  mov     ecx, dword ptr [0x10194710]
1001187f  add     ecx, edx
10011881  mov     dword ptr [0x10194710], ecx
10011887  sar     ecx, 0x10
1001188a  shr     eax, 2
1001188d  imul    ecx, eax
10011890  mov     edx, ecx
10011892  mov     ecx, dword ptr [esp + 0x18]
10011896  mov     dword ptr [0x10194704], edx
1001189c  sub     edx, ebx
1001189e  sar     edx, cl
100118a0  mov     ecx, dword ptr [0x10194714]
100118a6  mov     dword ptr [esp + 0x1c], edx
100118aa  mov     edx, dword ptr [esp + 0x64]
100118ae  add     ecx, edx
100118b0  mov     dword ptr [0x10194714], ecx
100118b6  sar     ecx, 0x10
100118b9  imul    ecx, eax
100118bc  sar     eax, 4
100118bf  imul    eax, dword ptr [esp + 0x34]
100118c4  mov     edx, ecx
100118c6  mov     ecx, dword ptr [esp + 0x18]
100118ca  mov     dword ptr [0x1019470c], edx
100118d0  sub     edx, ebp
100118d2  sar     edx, cl
100118d4  mov     ecx, dword ptr [esp + 0x14]
100118d8  sub     eax, ecx
100118da  mov     ecx, dword ptr [esp + 0x18]
100118de  sar     eax, cl
100118e0  mov     dword ptr [esp + 0x24], edx
100118e4  mov     dword ptr [esp + 0x30], eax
100118e8  call    0x10015d70   ; Rop_SetupConstants
100118ed  mov     eax, dword ptr [0x10194318]
100118f2  mov     ecx, dword ptr [0x10194310]
100118f8  mov     edx, dword ptr [0x10194320]
100118fe  sub     eax, ecx
10011900  sub     edx, dword ptr [0x1019430c]
10011906  mov     ecx, dword ptr [esp + 0x18]
1001190a  sar     eax, cl
1001190c  sar     edx, cl
1001190e  mov     ecx, dword ptr [0x10194308]
10011914  mov     dword ptr [esp + 0x3c], eax
10011918  mov     dword ptr [esp + 0x40], edx
1001191c  mov     edx, dword ptr [0x10194314]
10011922  sub     edx, ecx
10011924  mov     ecx, dword ptr [esp + 0x18]
10011928  sar     edx, cl
1001192a  mov     ecx, dword ptr [esp + 0x2c]
1001192e  test    ecx, ecx
10011930  mov     dword ptr [esp + 0x44], edx
10011934  jle     0x10011aa8
1001193a  mov     dword ptr [esp + 0x48], ecx
1001193e  mov     ecx, dword ptr [esp + 0x14]
10011942  xor     edx, edx
10011944  mov     dx, word ptr [esi]
10011947  sar     ecx, 0x10
1001194a  cmp     edx, ecx
1001194c  jle     0x10011a3b
10011952  mov     word ptr [esi], cx
10011955  mov     ecx, dword ptr [esp + 0x4c]
10011959  sar     ebp, 0x10
1001195c  and     ebp, ecx
1001195e  mov     ecx, dword ptr [esp + 0x50]
10011962  shl     ebp, cl
10011964  mov     ecx, dword ptr [esp + 0x54]
10011968  xor     eax, eax
1001196a  sar     ebx, 0x10
1001196d  and     ebx, ecx
1001196f  mov     ecx, dword ptr [esp + 0x58]
10011973  add     ebp, ebx
10011975  xor     edx, edx
10011977  mov     dx, word ptr [edi]
1001197a  add     esi, 2
1001197d  mov     ax, word ptr [ecx + ebp*2]
10011981  mov     ebp, edx
10011983  mov     ebx, eax
10011985  mov     ecx, eax
10011987  shr     ebx, 8
1001198a  and     ebx, 0xf
1001198d  mov     dword ptr [esp + 0x38], esi
10011991  imul    ebx, dword ptr [0x10194310]
10011998  shr     ecx, 0xc
1001199b  mov     esi, 0x10
100119a0  mov     dword ptr [0x10194304], ecx
100119a6  sar     ebp, 7
100119a9  sub     esi, ecx
100119ab  and     ebp, 0xf8
100119b1  mov     dword ptr [0x1019431c], esi
100119b7  imul    ebp, esi
100119ba  shr     ebx, 0x13
100119bd  mov     esi, eax
100119bf  imul    ebx, ecx
100119c2  shr     esi, 4
100119c5  and     esi, 0xf
100119c8  and     eax, 0xf
100119cb  imul    esi, dword ptr [0x1019430c]
100119d2  imul    eax, dword ptr [0x10194308]
100119d9  add     ebx, ebp
100119db  mov     ebp, edx
100119dd  sar     ebp, 2
100119e0  shr     esi, 0x13
100119e3  and     ebp, 0xf8
100119e9  imul    esi, ecx
100119ec  imul    ebp, dword ptr [0x1019431c]
100119f3  and     edx, 0x1f
100119f6  add     esi, ebp
100119f8  shr     eax, 0x13
100119fb  shl     edx, 3
100119fe  imul    eax, ecx
10011a01  imul    edx, dword ptr [0x1019431c]
10011a08  shl     ebx, 3
10011a0b  and     ebx, 0xfc1f
10011a11  mov     ebp, dword ptr [esp + 0x28]
10011a15  sar     esi, 2
10011a18  or      ebx, esi
10011a1a  mov     esi, dword ptr [esp + 0x38]
10011a1e  add     eax, edx
10011a20  and     ebx, 0xffe0
10011a26  sar     eax, 7
10011a29  or      ebx, eax
10011a2b  mov     eax, dword ptr [esp + 0x3c]
10011a2f  mov     word ptr [edi], bx
10011a32  mov     ebx, dword ptr [esp + 0x20]
10011a36  add     edi, 2
10011a39  jmp     0x10011a41
10011a3b  add     esi, 2
10011a3e  add     edi, 2
10011a41  mov     edx, dword ptr [esp + 0x1c]
10011a45  mov     ecx, dword ptr [esp + 0x24]
10011a49  add     ebx, edx
10011a4b  mov     edx, dword ptr [0x10194310]
10011a51  add     edx, eax
10011a53  add     ebp, ecx
10011a55  mov     ecx, dword ptr [0x1019430c]
10011a5b  mov     dword ptr [0x10194310], edx
10011a61  mov     edx, dword ptr [esp + 0x40]
10011a65  mov     dword ptr [esp + 0x20], ebx
10011a69  add     ecx, edx
10011a6b  mov     edx, dword ptr [0x10194308]
10011a71  mov     dword ptr [0x1019430c], ecx
10011a77  mov     ecx, dword ptr [esp + 0x44]
10011a7b  add     edx, ecx
10011a7d  mov     ecx, dword ptr [esp + 0x14]
10011a81  mov     dword ptr [0x10194308], edx
10011a87  mov     edx, dword ptr [esp + 0x30]
10011a8b  add     ecx, edx
10011a8d  mov     dword ptr [esp + 0x28], ebp
10011a91  mov     dword ptr [esp + 0x14], ecx
10011a95  mov     ecx, dword ptr [esp + 0x48]
10011a99  dec     ecx
10011a9a  mov     dword ptr [esp + 0x48], ecx
10011a9e  jne     0x1001193e
10011aa4  mov     ecx, dword ptr [esp + 0x2c]
10011aa8  mov     eax, dword ptr [esp + 0x10]
10011aac  cmp     eax, ecx
10011aae  jg      0x10011848
10011ab4  test    eax, eax
10011ab6  jle     0x10011d3e
10011abc  mov     edx, dword ptr [0x101943a4]
10011ac2  mov     ecx, dword ptr [eax*4 + 0x101944f4]
10011ac9  imul    edx, eax
10011acc  mov     dword ptr [esp + 0x2c], ecx
10011ad0  mov     ecx, dword ptr [0x10194708]
10011ad6  add     ecx, edx
10011ad8  or      eax, 0xffffffff
10011adb  mov     dword ptr [0x10194708], ecx
10011ae1  or      ch, 1
10011ae4  sar     ecx, 8
10011ae7  xor     edx, edx
10011ae9  div     ecx
10011aeb  mov     edx, dword ptr [0x101943a8]
10011af1  mov     ecx, dword ptr [0x10194710]
10011af7  imul    edx, dword ptr [esp + 0x10]
10011afc  add     ecx, edx
10011afe  mov     edx, dword ptr [0x101943ac]
10011b04  mov     dword ptr [0x10194710], ecx
10011b0a  imul    edx, dword ptr [esp + 0x10]
10011b0f  sar     ecx, 0x10
10011b12  shr     eax, 2
10011b15  imul    ecx, eax
10011b18  mov     dword ptr [0x10194704], ecx
10011b1e  sub     ecx, ebx
10011b20  sar     ecx, 0xc
10011b23  imul    ecx, dword ptr [esp + 0x2c]
10011b28  sar     ecx, 4
10011b2b  mov     dword ptr [esp + 0x1c], ecx
10011b2f  mov     ecx, dword ptr [0x10194714]
10011b35  add     ecx, edx
10011b37  mov     edx, dword ptr [esp + 0x2c]
10011b3b  mov     dword ptr [0x10194714], ecx
10011b41  sar     ecx, 0x10
10011b44  imul    ecx, eax
10011b47  mov     dword ptr [0x1019470c], ecx
10011b4d  sub     ecx, ebp
10011b4f  sar     ecx, 0xc
10011b52  imul    ecx, edx
10011b55  sar     eax, 4
10011b58  imul    eax, dword ptr [esp + 0x34]
10011b5d  sar     ecx, 4
10011b60  mov     dword ptr [esp + 0x24], ecx
10011b64  mov     ecx, dword ptr [esp + 0x14]
10011b68  sub     eax, ecx
10011b6a  sar     eax, 0xc
10011b6d  imul    eax, edx
10011b70  sar     eax, 4
10011b73  mov     dword ptr [esp + 0x30], eax
10011b77  call    0x10015d70   ; Rop_SetupConstants
10011b7c  mov     eax, dword ptr [0x10194318]
10011b81  mov     ecx, dword ptr [0x10194310]
10011b87  mov     edx, dword ptr [esp + 0x2c]
10011b8b  sub     eax, ecx
10011b8d  mov     ecx, dword ptr [0x10194320]
10011b93  sub     ecx, dword ptr [0x1019430c]
10011b99  sar     eax, 0xc
10011b9c  sar     ecx, 0xc
10011b9f  imul    eax, edx
10011ba2  imul    ecx, edx
10011ba5  sar     ecx, 4
10011ba8  mov     dword ptr [esp + 0x40], ecx
10011bac  mov     ecx, dword ptr [0x10194314]
10011bb2  sub     ecx, dword ptr [0x10194308]
10011bb8  sar     eax, 4
10011bbb  sar     ecx, 0xc
10011bbe  imul    ecx, edx
10011bc1  sar     ecx, 4
10011bc4  mov     dword ptr [esp + 0x44], ecx
10011bc8  mov     ecx, dword ptr [esp + 0x10]
10011bcc  test    ecx, ecx
10011bce  mov     dword ptr [esp + 0x3c], eax
10011bd2  jle     0x10011d3e
10011bd8  mov     dword ptr [esp + 0x48], ecx
10011bdc  mov     ecx, dword ptr [esp + 0x14]
10011be0  xor     edx, edx
10011be2  mov     dx, word ptr [esi]
10011be5  sar     ecx, 0x10
10011be8  cmp     edx, ecx
10011bea  jle     0x10011cd5
10011bf0  mov     word ptr [esi], cx
10011bf3  mov     ecx, dword ptr [esp + 0x4c]
10011bf7  sar     ebp, 0x10
10011bfa  and     ebp, ecx
10011bfc  mov     ecx, dword ptr [esp + 0x50]
10011c00  shl     ebp, cl
10011c02  mov     ecx, dword ptr [esp + 0x54]
10011c06  xor     eax, eax
10011c08  sar     ebx, 0x10
10011c0b  and     ebx, ecx
10011c0d  mov     ecx, dword ptr [esp + 0x58]
10011c11  add     ebp, ebx
10011c13  xor     edx, edx
10011c15  mov     dx, word ptr [edi]
10011c18  add     esi, 2
10011c1b  mov     ax, word ptr [ecx + ebp*2]
10011c1f  mov     ebp, edx
10011c21  mov     ebx, eax
10011c23  mov     ecx, eax
10011c25  shr     ebx, 8
10011c28  and     ebx, 0xf
10011c2b  mov     dword ptr [esp + 0x38], esi
10011c2f  imul    ebx, dword ptr [0x10194310]
10011c36  shr     ecx, 0xc
10011c39  mov     esi, 0x10
10011c3e  mov     dword ptr [0x10194304], ecx
10011c44  sar     ebp, 7
10011c47  sub     esi, ecx
10011c49  and     ebp, 0xf8
10011c4f  shr     ebx, 0x13
10011c52  imul    ebp, esi
10011c55  imul    ebx, ecx
10011c58  add     ebx, ebp
10011c5a  mov     ebp, eax
10011c5c  shr     ebp, 4
10011c5f  and     ebp, 0xf
10011c62  and     eax, 0xf
10011c65  imul    ebp, dword ptr [0x1019430c]
10011c6c  imul    eax, dword ptr [0x10194308]
10011c73  shr     ebp, 0x13
10011c76  imul    ebp, ecx
10011c79  mov     ecx, edx
10011c7b  and     edx, 0x1f
10011c7e  sar     ecx, 2
10011c81  and     ecx, 0xf8
10011c87  mov     dword ptr [0x1019431c], esi
10011c8d  imul    ecx, esi
10011c90  shr     eax, 0x13
10011c93  imul    eax, dword ptr [0x10194304]
10011c9a  shl     edx, 3
10011c9d  imul    edx, esi
10011ca0  shl     ebx, 3
10011ca3  add     ebp, ecx
10011ca5  and     ebx, 0xfc1f
10011cab  sar     ebp, 2
10011cae  mov     esi, dword ptr [esp + 0x38]
10011cb2  or      ebx, ebp
10011cb4  mov     ebp, dword ptr [esp + 0x28]
10011cb8  add     eax, edx
10011cba  and     ebx, 0xffe0
10011cc0  sar     eax, 7
10011cc3  or      ebx, eax
10011cc5  mov     eax, dword ptr [esp + 0x3c]
10011cc9  mov     word ptr [edi], bx
10011ccc  mov     ebx, dword ptr [esp + 0x20]
10011cd0  add     edi, 2
10011cd3  jmp     0x10011cdb
10011cd5  add     esi, 2
10011cd8  add     edi, 2
10011cdb  mov     edx, dword ptr [esp + 0x1c]
10011cdf  mov     ecx, dword ptr [esp + 0x24]
10011ce3  add     ebx, edx
10011ce5  mov     edx, dword ptr [0x10194310]
10011ceb  add     edx, eax
10011ced  add     ebp, ecx
10011cef  mov     ecx, dword ptr [0x1019430c]
10011cf5  mov     dword ptr [0x10194310], edx
10011cfb  mov     edx, dword ptr [esp + 0x40]
10011cff  mov     dword ptr [esp + 0x20], ebx
10011d03  add     ecx, edx
10011d05  mov     edx, dword ptr [0x10194308]
10011d0b  mov     dword ptr [0x1019430c], ecx
10011d11  mov     ecx, dword ptr [esp + 0x44]
10011d15  add     edx, ecx
10011d17  mov     ecx, dword ptr [esp + 0x14]
10011d1b  mov     dword ptr [0x10194308], edx
10011d21  mov     edx, dword ptr [esp + 0x30]
10011d25  add     ecx, edx
10011d27  mov     dword ptr [esp + 0x28], ebp
10011d2b  mov     dword ptr [esp + 0x14], ecx
10011d2f  mov     ecx, dword ptr [esp + 0x48]
10011d33  dec     ecx
10011d34  mov     dword ptr [esp + 0x48], ecx
10011d38  jne     0x10011bdc
10011d3e  pop     edi
10011d3f  pop     esi
10011d40  pop     ebp
10011d41  pop     ebx
10011d42  add     esp, 0x58
10011d45  ret     

; ---- Rop26_565  0x10011d50, 1732 bytes
10011d50  sub     esp, 0x58
10011d53  mov     ecx, dword ptr [0x10194384]
10011d59  mov     edx, dword ptr [0x101944b4]
10011d5f  mov     eax, dword ptr [0x10194380]
10011d64  mov     dword ptr [esp + 8], ecx
10011d68  mov     ecx, dword ptr [0x101944b8]
10011d6e  mov     dword ptr [esp + 0x44], edx
10011d72  mov     edx, dword ptr [0x101944a0]
10011d78  mov     dword ptr [esp + 0x3c], ecx
10011d7c  mov     ecx, dword ptr [0x101944ac]
10011d82  push    ebx
10011d83  mov     dword ptr [esp + 0x44], ecx
10011d87  mov     ecx, dword ptr [0x10194388]
10011d8d  push    ebp
10011d8e  mov     dword ptr [esp + 0x24], eax
10011d92  mov     eax, dword ptr [0x101944b0]
10011d97  mov     dword ptr [esp + 0x50], edx
10011d9b  mov     edx, dword ptr [0x101943c0]
10011da1  push    esi
10011da2  mov     esi, dword ptr [0x101944e4]
10011da8  push    edi
10011da9  mov     edi, dword ptr [0x1019449c]
10011daf  mov     dword ptr [esp + 0x10], eax
10011db3  test    ecx, ecx
10011db5  mov     dword ptr [esp + 0x34], edx
10011db9  je      0x10011e62
10011dbf  mov     ebx, dword ptr [0x10194710]
10011dc5  mov     ebp, dword ptr [0x10194714]
10011dcb  mov     ecx, dword ptr [0x101943ac]
10011dd1  mov     edx, dword ptr [0x10194708]
10011dd7  mov     dword ptr [esp + 0x10], eax
10011ddb  mov     eax, dword ptr [0x101943a8]
10011de0  mov     dword ptr [esp + 0x1c], eax
10011de4  mov     eax, dword ptr [0x101943a4]
10011de9  mov     dword ptr [esp + 0x20], ebx
10011ded  mov     dword ptr [esp + 0x28], ebp
10011df1  mov     dword ptr [esp + 0x24], ecx
10011df5  mov     dword ptr [esp + 0x14], edx
10011df9  mov     dword ptr [esp + 0x30], eax
10011dfd  mov     dword ptr [0x10194704], ebx
10011e03  mov     dword ptr [0x1019470c], ebp
10011e09  call    0x10015d70   ; Rop_SetupConstants
10011e0e  mov     eax, dword ptr [0x10194314]
10011e13  mov     ecx, dword ptr [0x10194318]
10011e19  mov     edx, dword ptr [0x10194320]
10011e1f  mov     dword ptr [0x10194308], eax
10011e24  mov     eax, dword ptr [esp + 0x10]
10011e28  mov     dword ptr [0x10194310], ecx
10011e2e  mov     dword ptr [0x1019430c], edx
10011e34  mov     edx, dword ptr [esp + 0x1c]
10011e38  mov     ecx, dword ptr [eax*4 + 0x101944f4]
10011e3f  imul    edx, eax
10011e42  mov     dword ptr [esp + 0x2c], ecx
10011e46  mov     ecx, dword ptr [esp + 0x24]
10011e4a  imul    ecx, eax
10011e4d  add     edx, ebx
10011e4f  add     ecx, ebp
10011e51  mov     dword ptr [0x10194704], edx
10011e57  mov     dword ptr [0x1019470c], ecx
10011e5d  jmp     0x10012246
10011e62  mov     ecx, dword ptr [0x10194708]
10011e68  or      eax, 0xffffffff
10011e6b  or      ch, 1
10011e6e  xor     edx, edx
10011e70  sar     ecx, 8
10011e73  div     ecx
10011e75  mov     ebx, dword ptr [0x10194710]
10011e7b  mov     ebp, dword ptr [0x10194714]
10011e81  sar     ebx, 0x10
10011e84  sar     ebp, 0x10
10011e87  shr     eax, 2
10011e8a  imul    ebx, eax
10011e8d  imul    ebp, eax
10011e90  mov     dword ptr [esp + 0x48], eax
10011e94  mov     dword ptr [0x10194704], ebx
10011e9a  mov     dword ptr [0x1019470c], ebp
10011ea0  mov     dword ptr [esp + 0x20], ebx
10011ea4  mov     dword ptr [esp + 0x28], ebp
10011ea8  call    0x10015d70   ; Rop_SetupConstants
10011ead  mov     eax, dword ptr [0x10194320]
10011eb2  mov     ecx, dword ptr [0x10194314]
10011eb8  mov     dword ptr [0x1019430c], eax
10011ebd  mov     eax, dword ptr [esp + 0x48]
10011ec1  sar     eax, 4
10011ec4  imul    eax, dword ptr [esp + 0x34]
10011ec9  mov     edx, dword ptr [0x10194318]
10011ecf  mov     dword ptr [0x10194308], ecx
10011ed5  mov     ecx, dword ptr [esp + 0x2c]
10011ed9  mov     dword ptr [esp + 0x14], eax
10011edd  mov     eax, dword ptr [esp + 0x10]
10011ee1  mov     dword ptr [0x10194310], edx
10011ee7  cmp     eax, ecx
10011ee9  jle     0x10012183
10011eef  mov     ecx, dword ptr [esp + 0x18]
10011ef3  mov     edx, dword ptr [0x101943a8]
10011ef9  mov     eax, dword ptr [0x101943a4]
10011efe  shl     edx, cl
10011f00  shl     eax, cl
10011f02  mov     dword ptr [esp + 0x60], edx
10011f06  mov     edx, dword ptr [0x101943ac]
10011f0c  shl     edx, cl
10011f0e  mov     dword ptr [esp + 0x5c], eax
10011f12  mov     dword ptr [esp + 0x64], edx
10011f16  jmp     0x10011f1c
10011f18  mov     eax, dword ptr [esp + 0x5c]
10011f1c  mov     ecx, dword ptr [0x10194708]
10011f22  xor     edx, edx
10011f24  add     ecx, eax
10011f26  or      eax, 0xffffffff
10011f29  mov     dword ptr [0x10194708], ecx
10011f2f  or      ch, 1
10011f32  sar     ecx, 8
10011f35  div     ecx
10011f37  mov     edx, dword ptr [esp + 0x2c]
10011f3b  mov     ecx, dword ptr [esp + 0x10]
10011f3f  sub     ecx, edx
10011f41  mov     edx, dword ptr [esp + 0x60]
10011f45  mov     dword ptr [esp + 0x10], ecx
10011f49  mov     ecx, dword ptr [0x10194710]
10011f4f  add     ecx, edx
10011f51  mov     dword ptr [0x10194710], ecx
10011f57  sar     ecx, 0x10
10011f5a  shr     eax, 2
10011f5d  imul    ecx, eax
10011f60  mov     edx, ecx
10011f62  mov     ecx, dword ptr [esp + 0x18]
10011f66  mov     dword ptr [0x10194704], edx
10011f6c  sub     edx, ebx
10011f6e  sar     edx, cl
10011f70  mov     ecx, dword ptr [0x10194714]
10011f76  mov     dword ptr [esp + 0x1c], edx
10011f7a  mov     edx, dword ptr [esp + 0x64]
10011f7e  add     ecx, edx
10011f80  mov     dword ptr [0x10194714], ecx
10011f86  sar     ecx, 0x10
10011f89  imul    ecx, eax
10011f8c  sar     eax, 4
10011f8f  imul    eax, dword ptr [esp + 0x34]
10011f94  mov     edx, ecx
10011f96  mov     ecx, dword ptr [esp + 0x18]
10011f9a  mov     dword ptr [0x1019470c], edx
10011fa0  sub     edx, ebp
10011fa2  sar     edx, cl
10011fa4  mov     ecx, dword ptr [esp + 0x14]
10011fa8  sub     eax, ecx
10011faa  mov     ecx, dword ptr [esp + 0x18]
10011fae  sar     eax, cl
10011fb0  mov     dword ptr [esp + 0x24], edx
10011fb4  mov     dword ptr [esp + 0x30], eax
10011fb8  call    0x10015d70   ; Rop_SetupConstants
10011fbd  mov     eax, dword ptr [0x10194318]
10011fc2  mov     ecx, dword ptr [0x10194310]
10011fc8  mov     edx, dword ptr [0x10194320]
10011fce  sub     eax, ecx
10011fd0  sub     edx, dword ptr [0x1019430c]
10011fd6  mov     ecx, dword ptr [esp + 0x18]
10011fda  sar     eax, cl
10011fdc  sar     edx, cl
10011fde  mov     ecx, dword ptr [0x10194308]
10011fe4  mov     dword ptr [esp + 0x3c], eax
10011fe8  mov     dword ptr [esp + 0x40], edx
10011fec  mov     edx, dword ptr [0x10194314]
10011ff2  sub     edx, ecx
10011ff4  mov     ecx, dword ptr [esp + 0x18]
10011ff8  sar     edx, cl
10011ffa  mov     ecx, dword ptr [esp + 0x2c]
10011ffe  test    ecx, ecx
10012000  mov     dword ptr [esp + 0x44], edx
10012004  jle     0x10012177
1001200a  mov     dword ptr [esp + 0x48], ecx
1001200e  mov     ecx, dword ptr [esp + 0x14]
10012012  xor     edx, edx
10012014  mov     dx, word ptr [esi]
10012017  sar     ecx, 0x10
1001201a  cmp     edx, ecx
1001201c  jle     0x1001210a
10012022  mov     word ptr [esi], cx
10012025  mov     ecx, dword ptr [esp + 0x4c]
10012029  sar     ebp, 0x10
1001202c  and     ebp, ecx
1001202e  mov     ecx, dword ptr [esp + 0x50]
10012032  shl     ebp, cl
10012034  mov     ecx, dword ptr [esp + 0x54]
10012038  xor     eax, eax
1001203a  sar     ebx, 0x10
1001203d  and     ebx, ecx
1001203f  mov     ecx, dword ptr [esp + 0x58]
10012043  add     ebp, ebx
10012045  xor     edx, edx
10012047  mov     dx, word ptr [edi]
1001204a  add     esi, 2
1001204d  mov     ax, word ptr [ecx + ebp*2]
10012051  mov     ebp, edx
10012053  mov     ebx, eax
10012055  mov     ecx, eax
10012057  shr     ebx, 8
1001205a  and     ebx, 0xf
1001205d  mov     dword ptr [esp + 0x38], esi
10012061  imul    ebx, dword ptr [0x10194310]
10012068  shr     ecx, 0xc
1001206b  mov     esi, 0x10
10012070  mov     dword ptr [0x10194304], ecx
10012076  sar     ebp, 8
10012079  sub     esi, ecx
1001207b  and     ebp, 0xf8
10012081  mov     dword ptr [0x1019431c], esi
10012087  imul    ebp, esi
1001208a  shr     ebx, 0x13
1001208d  mov     esi, eax
1001208f  imul    ebx, ecx
10012092  shr     esi, 4
10012095  and     esi, 0xf
10012098  and     eax, 0xf
1001209b  imul    esi, dword ptr [0x1019430c]
100120a2  imul    eax, dword ptr [0x10194308]
100120a9  add     ebx, ebp
100120ab  mov     ebp, edx
100120ad  sar     ebp, 3
100120b0  shr     esi, 0x13
100120b3  and     ebp, 0xfc
100120b9  imul    esi, ecx
100120bc  imul    ebp, dword ptr [0x1019431c]
100120c3  and     edx, 0x1f
100120c6  add     esi, ebp
100120c8  shr     eax, 0x13
100120cb  shl     edx, 3
100120ce  imul    eax, ecx
100120d1  imul    edx, dword ptr [0x1019431c]
100120d8  shl     ebx, 4
100120db  and     ebx, 0xf81f
100120e1  mov     ebp, dword ptr [esp + 0x28]
100120e5  sar     esi, 1
100120e7  or      ebx, esi
100120e9  mov     esi, dword ptr [esp + 0x38]
100120ed  add     eax, edx
100120ef  and     ebx, 0xffe0
100120f5  sar     eax, 7
100120f8  or      ebx, eax
100120fa  mov     eax, dword ptr [esp + 0x3c]
100120fe  mov     word ptr [edi], bx
10012101  mov     ebx, dword ptr [esp + 0x20]
10012105  add     edi, 2
10012108  jmp     0x10012110
1001210a  add     esi, 2
1001210d  add     edi, 2
10012110  mov     edx, dword ptr [esp + 0x1c]
10012114  mov     ecx, dword ptr [esp + 0x24]
10012118  add     ebx, edx
1001211a  mov     edx, dword ptr [0x10194310]
10012120  add     edx, eax
10012122  add     ebp, ecx
10012124  mov     ecx, dword ptr [0x1019430c]
1001212a  mov     dword ptr [0x10194310], edx
10012130  mov     edx, dword ptr [esp + 0x40]
10012134  mov     dword ptr [esp + 0x20], ebx
10012138  add     ecx, edx
1001213a  mov     edx, dword ptr [0x10194308]
10012140  mov     dword ptr [0x1019430c], ecx
10012146  mov     ecx, dword ptr [esp + 0x44]
1001214a  add     edx, ecx
1001214c  mov     ecx, dword ptr [esp + 0x14]
10012150  mov     dword ptr [0x10194308], edx
10012156  mov     edx, dword ptr [esp + 0x30]
1001215a  add     ecx, edx
1001215c  mov     dword ptr [esp + 0x28], ebp
10012160  mov     dword ptr [esp + 0x14], ecx
10012164  mov     ecx, dword ptr [esp + 0x48]
10012168  dec     ecx
10012169  mov     dword ptr [esp + 0x48], ecx
1001216d  jne     0x1001200e
10012173  mov     ecx, dword ptr [esp + 0x2c]
10012177  mov     eax, dword ptr [esp + 0x10]
1001217b  cmp     eax, ecx
1001217d  jg      0x10011f18
10012183  test    eax, eax
10012185  jle     0x1001240c
1001218b  mov     edx, dword ptr [0x101943a4]
10012191  mov     ecx, dword ptr [eax*4 + 0x101944f4]
10012198  imul    edx, eax
1001219b  mov     dword ptr [esp + 0x2c], ecx
1001219f  mov     ecx, dword ptr [0x10194708]
100121a5  add     ecx, edx
100121a7  or      eax, 0xffffffff
100121aa  mov     dword ptr [0x10194708], ecx
100121b0  or      ch, 1
100121b3  sar     ecx, 8
100121b6  xor     edx, edx
100121b8  div     ecx
100121ba  mov     edx, dword ptr [0x101943a8]
100121c0  mov     ecx, dword ptr [0x10194710]
100121c6  imul    edx, dword ptr [esp + 0x10]
100121cb  add     ecx, edx
100121cd  mov     edx, dword ptr [0x101943ac]
100121d3  mov     dword ptr [0x10194710], ecx
100121d9  imul    edx, dword ptr [esp + 0x10]
100121de  sar     ecx, 0x10
100121e1  shr     eax, 2
100121e4  imul    ecx, eax
100121e7  mov     dword ptr [0x10194704], ecx
100121ed  sub     ecx, ebx
100121ef  sar     ecx, 0xc
100121f2  imul    ecx, dword ptr [esp + 0x2c]
100121f7  sar     ecx, 4
100121fa  mov     dword ptr [esp + 0x1c], ecx
100121fe  mov     ecx, dword ptr [0x10194714]
10012204  add     ecx, edx
10012206  mov     edx, dword ptr [esp + 0x2c]
1001220a  mov     dword ptr [0x10194714], ecx
10012210  sar     ecx, 0x10
10012213  imul    ecx, eax
10012216  mov     dword ptr [0x1019470c], ecx
1001221c  sub     ecx, ebp
1001221e  sar     ecx, 0xc
10012221  imul    ecx, edx
10012224  sar     eax, 4
10012227  imul    eax, dword ptr [esp + 0x34]
1001222c  sar     ecx, 4
1001222f  mov     dword ptr [esp + 0x24], ecx
10012233  mov     ecx, dword ptr [esp + 0x14]
10012237  sub     eax, ecx
10012239  sar     eax, 0xc
1001223c  imul    eax, edx
1001223f  sar     eax, 4
10012242  mov     dword ptr [esp + 0x30], eax
10012246  call    0x10015d70   ; Rop_SetupConstants
1001224b  mov     eax, dword ptr [0x10194318]
10012250  mov     ecx, dword ptr [0x10194310]
10012256  mov     edx, dword ptr [esp + 0x2c]
1001225a  sub     eax, ecx
1001225c  mov     ecx, dword ptr [0x10194320]
10012262  sub     ecx, dword ptr [0x1019430c]
10012268  sar     eax, 0xc
1001226b  sar     ecx, 0xc
1001226e  imul    eax, edx
10012271  imul    ecx, edx
10012274  sar     ecx, 4
10012277  mov     dword ptr [esp + 0x40], ecx
1001227b  mov     ecx, dword ptr [0x10194314]
10012281  sub     ecx, dword ptr [0x10194308]
10012287  sar     eax, 4
1001228a  sar     ecx, 0xc
1001228d  imul    ecx, edx
10012290  sar     ecx, 4
10012293  mov     dword ptr [esp + 0x44], ecx
10012297  mov     ecx, dword ptr [esp + 0x10]
1001229b  test    ecx, ecx
1001229d  mov     dword ptr [esp + 0x3c], eax
100122a1  jle     0x1001240c
100122a7  mov     dword ptr [esp + 0x48], ecx
100122ab  mov     ecx, dword ptr [esp + 0x14]
100122af  xor     edx, edx
100122b1  mov     dx, word ptr [esi]
100122b4  sar     ecx, 0x10
100122b7  cmp     edx, ecx
100122b9  jle     0x100123a3
100122bf  mov     word ptr [esi], cx
100122c2  mov     ecx, dword ptr [esp + 0x4c]
100122c6  sar     ebp, 0x10
100122c9  and     ebp, ecx
100122cb  mov     ecx, dword ptr [esp + 0x50]
100122cf  shl     ebp, cl
100122d1  mov     ecx, dword ptr [esp + 0x54]
100122d5  xor     eax, eax
100122d7  sar     ebx, 0x10
100122da  and     ebx, ecx
100122dc  mov     ecx, dword ptr [esp + 0x58]
100122e0  add     ebp, ebx
100122e2  xor     edx, edx
100122e4  mov     dx, word ptr [edi]
100122e7  add     esi, 2
100122ea  mov     ax, word ptr [ecx + ebp*2]
100122ee  mov     ebp, edx
100122f0  mov     ebx, eax
100122f2  mov     ecx, eax
100122f4  shr     ebx, 8
100122f7  and     ebx, 0xf
100122fa  mov     dword ptr [esp + 0x38], esi
100122fe  imul    ebx, dword ptr [0x10194310]
10012305  shr     ecx, 0xc
10012308  mov     esi, 0x10
1001230d  mov     dword ptr [0x10194304], ecx
10012313  sar     ebp, 8
10012316  sub     esi, ecx
10012318  and     ebp, 0xf8
1001231e  shr     ebx, 0x13
10012321  imul    ebp, esi
10012324  imul    ebx, ecx
10012327  add     ebx, ebp
10012329  mov     ebp, eax
1001232b  shr     ebp, 4
1001232e  and     ebp, 0xf
10012331  and     eax, 0xf
10012334  imul    ebp, dword ptr [0x1019430c]
1001233b  imul    eax, dword ptr [0x10194308]
10012342  shr     ebp, 0x13
10012345  imul    ebp, ecx
10012348  mov     ecx, edx
1001234a  and     edx, 0x1f
1001234d  sar     ecx, 3
10012350  and     ecx, 0xfc
10012356  mov     dword ptr [0x1019431c], esi
1001235c  imul    ecx, esi
1001235f  shr     eax, 0x13
10012362  imul    eax, dword ptr [0x10194304]
10012369  shl     edx, 3
1001236c  imul    edx, esi
1001236f  shl     ebx, 4
10012372  add     ebp, ecx
10012374  and     ebx, 0xf81f
1001237a  sar     ebp, 1
1001237c  mov     esi, dword ptr [esp + 0x38]
10012380  or      ebx, ebp
10012382  mov     ebp, dword ptr [esp + 0x28]
10012386  add     eax, edx
10012388  and     ebx, 0xffe0
1001238e  sar     eax, 7
10012391  or      ebx, eax
10012393  mov     eax, dword ptr [esp + 0x3c]
10012397  mov     word ptr [edi], bx
1001239a  mov     ebx, dword ptr [esp + 0x20]
1001239e  add     edi, 2
100123a1  jmp     0x100123a9
100123a3  add     esi, 2
100123a6  add     edi, 2
100123a9  mov     edx, dword ptr [esp + 0x1c]
100123ad  mov     ecx, dword ptr [esp + 0x24]
100123b1  add     ebx, edx
100123b3  mov     edx, dword ptr [0x10194310]
100123b9  add     edx, eax
100123bb  add     ebp, ecx
100123bd  mov     ecx, dword ptr [0x1019430c]
100123c3  mov     dword ptr [0x10194310], edx
100123c9  mov     edx, dword ptr [esp + 0x40]
100123cd  mov     dword ptr [esp + 0x20], ebx
100123d1  add     ecx, edx
100123d3  mov     edx, dword ptr [0x10194308]
100123d9  mov     dword ptr [0x1019430c], ecx
100123df  mov     ecx, dword ptr [esp + 0x44]
100123e3  add     edx, ecx
100123e5  mov     ecx, dword ptr [esp + 0x14]
100123e9  mov     dword ptr [0x10194308], edx
100123ef  mov     edx, dword ptr [esp + 0x30]
100123f3  add     ecx, edx
100123f5  mov     dword ptr [esp + 0x28], ebp
100123f9  mov     dword ptr [esp + 0x14], ecx
100123fd  mov     ecx, dword ptr [esp + 0x48]
10012401  dec     ecx
10012402  mov     dword ptr [esp + 0x48], ecx
10012406  jne     0x100122ab
1001240c  pop     edi
1001240d  pop     esi
1001240e  pop     ebp
1001240f  pop     ebx
10012410  add     esp, 0x58
10012413  ret     

; ---- Rop27_555  0x10012420, 1715 bytes
10012420  sub     esp, 0x5c
10012423  mov     ecx, dword ptr [0x10194384]
10012429  mov     edx, dword ptr [0x101944b4]
1001242f  mov     eax, dword ptr [0x10194380]
10012434  mov     dword ptr [esp + 8], ecx
10012438  mov     ecx, dword ptr [0x101944b8]
1001243e  mov     dword ptr [esp + 0x44], edx
10012442  mov     edx, dword ptr [0x101944a0]
10012448  mov     dword ptr [esp + 0x3c], ecx
1001244c  mov     ecx, dword ptr [0x101944a4]
10012452  push    ebx
10012453  mov     dword ptr [esp + 0x50], ecx
10012457  mov     ecx, dword ptr [0x101943c0]
1001245d  mov     dword ptr [esp + 0x24], ecx
10012461  mov     ecx, dword ptr [0x10194388]
10012467  mov     dword ptr [esp + 0x1c], eax
1001246b  mov     eax, dword ptr [0x101944b0]
10012470  mov     dword ptr [esp + 0x4c], edx
10012474  mov     edx, dword ptr [0x101944ac]
1001247a  push    ebp
1001247b  mov     ebp, dword ptr [0x101944e4]
10012481  push    esi
10012482  mov     esi, dword ptr [0x1019449c]
10012488  test    ecx, ecx
1001248a  push    edi
1001248b  mov     dword ptr [esp + 0x10], eax
1001248f  mov     dword ptr [esp + 0x50], edx
10012493  je      0x10012539
10012499  mov     edx, dword ptr [0x101943a8]
1001249f  mov     edi, dword ptr [0x10194710]
100124a5  mov     ebx, dword ptr [0x10194714]
100124ab  mov     ecx, dword ptr [0x10194708]
100124b1  mov     dword ptr [esp + 0x10], eax
100124b5  mov     eax, dword ptr [0x101943ac]
100124ba  mov     dword ptr [esp + 0x1c], edx
100124be  mov     edx, dword ptr [0x101943a4]
100124c4  mov     dword ptr [esp + 0x24], ebx
100124c8  mov     dword ptr [esp + 0x20], eax
100124cc  mov     dword ptr [esp + 0x14], ecx
100124d0  mov     dword ptr [esp + 0x2c], edx
100124d4  mov     dword ptr [0x10194704], edi
100124da  mov     dword ptr [0x1019470c], ebx
100124e0  call    0x10015d70   ; Rop_SetupConstants
100124e5  mov     eax, dword ptr [0x10194318]
100124ea  mov     ecx, dword ptr [0x10194320]
100124f0  mov     edx, dword ptr [0x10194314]
100124f6  mov     dword ptr [0x10194310], eax
100124fb  mov     eax, dword ptr [esp + 0x10]
100124ff  mov     dword ptr [0x1019430c], ecx
10012505  mov     dword ptr [0x10194308], edx
1001250b  mov     edx, dword ptr [esp + 0x1c]
1001250f  mov     ecx, dword ptr [eax*4 + 0x101944f4]
10012516  imul    edx, eax
10012519  mov     dword ptr [esp + 0x28], ecx
1001251d  mov     ecx, dword ptr [esp + 0x20]
10012521  imul    ecx, eax
10012524  add     edx, edi
10012526  add     ecx, ebx
10012528  mov     dword ptr [0x10194704], edx
1001252e  mov     dword ptr [0x1019470c], ecx
10012534  jmp     0x1001290d
10012539  mov     ecx, dword ptr [0x10194708]
1001253f  or      eax, 0xffffffff
10012542  or      ch, 1
10012545  xor     edx, edx
10012547  sar     ecx, 8
1001254a  div     ecx
1001254c  mov     edi, dword ptr [0x10194710]
10012552  mov     ebx, dword ptr [0x10194714]
10012558  sar     edi, 0x10
1001255b  sar     ebx, 0x10
1001255e  shr     eax, 2
10012561  imul    edi, eax
10012564  imul    ebx, eax
10012567  mov     dword ptr [esp + 0x48], eax
1001256b  mov     dword ptr [0x10194704], edi
10012571  mov     dword ptr [0x1019470c], ebx
10012577  mov     dword ptr [esp + 0x24], ebx
1001257b  call    0x10015d70   ; Rop_SetupConstants
10012580  mov     eax, dword ptr [0x10194320]
10012585  mov     ecx, dword ptr [0x10194314]
1001258b  mov     dword ptr [0x1019430c], eax
10012590  mov     eax, dword ptr [esp + 0x48]
10012594  sar     eax, 4
10012597  imul    eax, dword ptr [esp + 0x30]
1001259c  mov     edx, dword ptr [0x10194318]
100125a2  mov     dword ptr [0x10194308], ecx
100125a8  mov     ecx, dword ptr [esp + 0x28]
100125ac  mov     dword ptr [esp + 0x14], eax
100125b0  mov     eax, dword ptr [esp + 0x10]
100125b4  mov     dword ptr [0x10194310], edx
100125ba  cmp     eax, ecx
100125bc  jle     0x1001284a
100125c2  mov     ecx, dword ptr [esp + 0x18]
100125c6  mov     edx, dword ptr [0x101943a8]
100125cc  mov     eax, dword ptr [0x101943a4]
100125d1  shl     edx, cl
100125d3  shl     eax, cl
100125d5  mov     dword ptr [esp + 0x64], edx
100125d9  mov     edx, dword ptr [0x101943ac]
100125df  shl     edx, cl
100125e1  mov     dword ptr [esp + 0x60], eax
100125e5  mov     dword ptr [esp + 0x68], edx
100125e9  jmp     0x100125ef
100125eb  mov     eax, dword ptr [esp + 0x60]
100125ef  mov     ecx, dword ptr [0x10194708]
100125f5  xor     edx, edx
100125f7  add     ecx, eax
100125f9  or      eax, 0xffffffff
100125fc  mov     dword ptr [0x10194708], ecx
10012602  or      ch, 1
10012605  sar     ecx, 8
10012608  div     ecx
1001260a  mov     edx, dword ptr [esp + 0x28]
1001260e  mov     ecx, dword ptr [esp + 0x10]
10012612  sub     ecx, edx
10012614  mov     edx, dword ptr [esp + 0x64]
10012618  mov     dword ptr [esp + 0x10], ecx
1001261c  mov     ecx, dword ptr [0x10194710]
10012622  add     ecx, edx
10012624  mov     dword ptr [0x10194710], ecx
1001262a  sar     ecx, 0x10
1001262d  shr     eax, 2
10012630  imul    ecx, eax
10012633  mov     edx, ecx
10012635  mov     ecx, dword ptr [esp + 0x18]
10012639  mov     dword ptr [0x10194704], edx
1001263f  sub     edx, edi
10012641  sar     edx, cl
10012643  mov     ecx, dword ptr [0x10194714]
10012649  mov     dword ptr [esp + 0x1c], edx
1001264d  mov     edx, dword ptr [esp + 0x68]
10012651  add     ecx, edx
10012653  mov     dword ptr [0x10194714], ecx
10012659  sar     ecx, 0x10
1001265c  imul    ecx, eax
1001265f  sar     eax, 4
10012662  imul    eax, dword ptr [esp + 0x30]
10012667  mov     edx, ecx
10012669  mov     ecx, dword ptr [esp + 0x18]
1001266d  mov     dword ptr [0x1019470c], edx
10012673  sub     edx, ebx
10012675  sar     edx, cl
10012677  mov     ecx, dword ptr [esp + 0x14]
1001267b  sub     eax, ecx
1001267d  mov     ecx, dword ptr [esp + 0x18]
10012681  sar     eax, cl
10012683  mov     dword ptr [esp + 0x20], edx
10012687  mov     dword ptr [esp + 0x2c], eax
1001268b  call    0x10015d70   ; Rop_SetupConstants
10012690  mov     eax, dword ptr [0x10194318]
10012695  mov     ecx, dword ptr [0x10194310]
1001269b  mov     edx, dword ptr [0x10194320]
100126a1  sub     eax, ecx
100126a3  sub     edx, dword ptr [0x1019430c]
100126a9  mov     ecx, dword ptr [esp + 0x18]
100126ad  sar     eax, cl
100126af  sar     edx, cl
100126b1  mov     ecx, dword ptr [0x10194308]
100126b7  mov     dword ptr [esp + 0x3c], eax
100126bb  mov     dword ptr [esp + 0x40], edx
100126bf  mov     edx, dword ptr [0x10194314]
100126c5  sub     edx, ecx
100126c7  mov     ecx, dword ptr [esp + 0x18]
100126cb  sar     edx, cl
100126cd  mov     ecx, dword ptr [esp + 0x28]
100126d1  test    ecx, ecx
100126d3  mov     dword ptr [esp + 0x44], edx
100126d7  jle     0x1001283e
100126dd  mov     dword ptr [esp + 0x48], ecx
100126e1  mov     ecx, dword ptr [esp + 0x14]
100126e5  xor     edx, edx
100126e7  mov     dx, word ptr [ebp]
100126eb  sar     ecx, 0x10
100126ee  cmp     edx, ecx
100126f0  jle     0x100127d5
100126f6  mov     word ptr [ebp], cx
100126fa  mov     ecx, dword ptr [esp + 0x4c]
100126fe  sar     ebx, 0x10
10012701  and     ebx, ecx
10012703  mov     ecx, dword ptr [esp + 0x50]
10012707  mov     eax, edi
10012709  xor     edx, edx
1001270b  shl     ebx, cl
1001270d  mov     ecx, dword ptr [esp + 0x54]
10012711  mov     dx, word ptr [esi]
10012714  sar     eax, 0x10
10012717  and     eax, ecx
10012719  mov     ecx, dword ptr [esp + 0x58]
1001271d  add     ecx, ebx
1001271f  xor     ebx, ebx
10012721  add     ebp, 2
10012724  mov     bl, byte ptr [eax + ecx]
10012727  mov     eax, dword ptr [esp + 0x5c]
1001272b  xor     ecx, ecx
1001272d  mov     dword ptr [esp + 0x38], ebp
10012731  mov     eax, dword ptr [eax + ebx*4]
10012734  mov     ebp, dword ptr [0x1019431c]
1001273a  mov     cl, ah
1001273c  mov     ebx, edx
1001273e  imul    ecx, dword ptr [0x1019430c]
10012745  sar     ebx, 2
10012748  shr     ecx, 0x17
1001274b  imul    ecx, dword ptr [0x10194304]
10012752  and     ebx, 0xf8
10012758  mov     dword ptr [esp + 0x34], eax
1001275c  imul    ebx, ebp
1001275f  and     eax, 0xff
10012764  add     ecx, ebx
10012766  imul    eax, dword ptr [0x10194310]
1001276d  mov     ebx, edx
1001276f  and     edx, 0x1f
10012772  sar     ebx, 7
10012775  shr     eax, 0x17
10012778  imul    eax, dword ptr [0x10194304]
1001277f  and     ebx, 0xf8
10012785  imul    ebx, ebp
10012788  add     eax, ebx
1001278a  mov     ebx, dword ptr [esp + 0x24]
1001278e  shl     eax, 3
10012791  sar     ecx, 2
10012794  and     eax, 0xfc1f
10012799  or      ecx, eax
1001279b  xor     eax, eax
1001279d  mov     al, byte ptr [esp + 0x36]
100127a1  and     ecx, 0xffe0
100127a7  imul    eax, dword ptr [0x10194308]
100127ae  shr     eax, 0x17
100127b1  imul    eax, dword ptr [0x10194304]
100127b8  shl     edx, 3
100127bb  imul    edx, ebp
100127be  mov     ebp, dword ptr [esp + 0x38]
100127c2  add     eax, edx
100127c4  sar     eax, 7
100127c7  or      ecx, eax
100127c9  mov     eax, dword ptr [esp + 0x3c]
100127cd  mov     word ptr [esi], cx
100127d0  add     esi, 2
100127d3  jmp     0x100127db
100127d5  add     ebp, 2
100127d8  add     esi, 2
100127db  mov     ecx, dword ptr [esp + 0x1c]
100127df  mov     edx, dword ptr [esp + 0x20]
100127e3  add     edi, ecx
100127e5  mov     ecx, dword ptr [0x10194310]
100127eb  add     ecx, eax
100127ed  add     ebx, edx
100127ef  mov     edx, dword ptr [0x1019430c]
100127f5  mov     dword ptr [0x10194310], ecx
100127fb  mov     ecx, dword ptr [esp + 0x40]
100127ff  mov     dword ptr [esp + 0x24], ebx
10012803  add     edx, ecx
10012805  mov     ecx, dword ptr [0x10194308]
1001280b  mov     dword ptr [0x1019430c], edx
10012811  mov     edx, dword ptr [esp + 0x44]
10012815  add     ecx, edx
10012817  mov     edx, dword ptr [esp + 0x14]
1001281b  mov     dword ptr [0x10194308], ecx
10012821  mov     ecx, dword ptr [esp + 0x2c]
10012825  add     edx, ecx
10012827  mov     ecx, dword ptr [esp + 0x48]
1001282b  dec     ecx
1001282c  mov     dword ptr [esp + 0x14], edx
10012830  mov     dword ptr [esp + 0x48], ecx
10012834  jne     0x100126e1
1001283a  mov     ecx, dword ptr [esp + 0x28]
1001283e  mov     eax, dword ptr [esp + 0x10]
10012842  cmp     eax, ecx
10012844  jg      0x100125eb
1001284a  test    eax, eax
1001284c  jle     0x10012acb
10012852  mov     edx, dword ptr [eax*4 + 0x101944f4]
10012859  mov     ecx, dword ptr [0x10194708]
1001285f  mov     dword ptr [esp + 0x28], edx
10012863  mov     edx, dword ptr [0x101943a4]
10012869  imul    edx, eax
1001286c  add     ecx, edx
1001286e  or      eax, 0xffffffff
10012871  mov     dword ptr [0x10194708], ecx
10012877  or      ch, 1
1001287a  sar     ecx, 8
1001287d  xor     edx, edx
1001287f  div     ecx
10012881  mov     edx, dword ptr [0x101943a8]
10012887  mov     ecx, dword ptr [0x10194710]
1001288d  imul    edx, dword ptr [esp + 0x10]
10012892  add     ecx, edx
10012894  mov     edx, dword ptr [0x101943ac]
1001289a  mov     dword ptr [0x10194710], ecx
100128a0  imul    edx, dword ptr [esp + 0x10]
100128a5  sar     ecx, 0x10
100128a8  shr     eax, 2
100128ab  imul    ecx, eax
100128ae  mov     dword ptr [0x10194704], ecx
100128b4  sub     ecx, edi
100128b6  sar     ecx, 0xc
100128b9  imul    ecx, dword ptr [esp + 0x28]
100128be  sar     ecx, 4
100128c1  mov     dword ptr [esp + 0x1c], ecx
100128c5  mov     ecx, dword ptr [0x10194714]
100128cb  add     ecx, edx
100128cd  mov     edx, dword ptr [esp + 0x28]
100128d1  mov     dword ptr [0x10194714], ecx
100128d7  sar     ecx, 0x10
100128da  imul    ecx, eax
100128dd  mov     dword ptr [0x1019470c], ecx
100128e3  sub     ecx, ebx
100128e5  sar     ecx, 0xc
100128e8  imul    ecx, edx
100128eb  sar     eax, 4
100128ee  imul    eax, dword ptr [esp + 0x30]
100128f3  sar     ecx, 4
100128f6  mov     dword ptr [esp + 0x20], ecx
100128fa  mov     ecx, dword ptr [esp + 0x14]
100128fe  sub     eax, ecx
10012900  sar     eax, 0xc
10012903  imul    eax, edx
10012906  sar     eax, 4
10012909  mov     dword ptr [esp + 0x2c], eax
1001290d  call    0x10015d70   ; Rop_SetupConstants
10012912  mov     eax, dword ptr [0x10194318]
10012917  mov     ecx, dword ptr [0x10194310]
1001291d  mov     edx, dword ptr [esp + 0x28]
10012921  sub     eax, ecx
10012923  mov     ecx, dword ptr [0x10194320]
10012929  sub     ecx, dword ptr [0x1019430c]
1001292f  sar     eax, 0xc
10012932  sar     ecx, 0xc
10012935  imul    eax, edx
10012938  imul    ecx, edx
1001293b  sar     ecx, 4
1001293e  mov     dword ptr [esp + 0x40], ecx
10012942  mov     ecx, dword ptr [0x10194314]
10012948  sub     ecx, dword ptr [0x10194308]
1001294e  sar     eax, 4
10012951  sar     ecx, 0xc
10012954  imul    ecx, edx
10012957  sar     ecx, 4
1001295a  mov     dword ptr [esp + 0x44], ecx
1001295e  mov     ecx, dword ptr [esp + 0x10]
10012962  test    ecx, ecx
10012964  mov     dword ptr [esp + 0x3c], eax
10012968  jle     0x10012acb
1001296e  mov     dword ptr [esp + 0x48], ecx
10012972  mov     ecx, dword ptr [esp + 0x14]
10012976  xor     edx, edx
10012978  mov     dx, word ptr [ebp]
1001297c  sar     ecx, 0x10
1001297f  cmp     edx, ecx
10012981  jle     0x10012a66
10012987  mov     word ptr [ebp], cx
1001298b  mov     ecx, dword ptr [esp + 0x4c]
1001298f  sar     ebx, 0x10
10012992  and     ebx, ecx
10012994  mov     ecx, dword ptr [esp + 0x50]
10012998  mov     eax, edi
1001299a  xor     edx, edx
1001299c  shl     ebx, cl
1001299e  mov     ecx, dword ptr [esp + 0x54]
100129a2  mov     dx, word ptr [esi]
100129a5  sar     eax, 0x10
100129a8  and     eax, ecx
100129aa  mov     ecx, dword ptr [esp + 0x58]
100129ae  add     ecx, ebx
100129b0  xor     ebx, ebx
100129b2  add     ebp, 2
100129b5  mov     bl, byte ptr [eax + ecx]
100129b8  mov     eax, dword ptr [esp + 0x5c]
100129bc  xor     ecx, ecx
100129be  mov     dword ptr [esp + 0x38], ebp
100129c2  mov     eax, dword ptr [eax + ebx*4]
100129c5  mov     ebp, dword ptr [0x1019431c]
100129cb  mov     cl, ah
100129cd  mov     ebx, edx
100129cf  imul    ecx, dword ptr [0x1019430c]
100129d6  sar     ebx, 2
100129d9  shr     ecx, 0x17
100129dc  imul    ecx, dword ptr [0x10194304]
100129e3  and     ebx, 0xf8
100129e9  mov     dword ptr [esp + 0x34], eax
100129ed  imul    ebx, ebp
100129f0  and     eax, 0xff
100129f5  add     ecx, ebx
100129f7  imul    eax, dword ptr [0x10194310]
100129fe  mov     ebx, edx
10012a00  and     edx, 0x1f
10012a03  sar     ebx, 7
10012a06  shr     eax, 0x17
10012a09  imul    eax, dword ptr [0x10194304]
10012a10  and     ebx, 0xf8
10012a16  imul    ebx, ebp
10012a19  add     eax, ebx
10012a1b  mov     ebx, dword ptr [esp + 0x24]
10012a1f  shl     eax, 3
10012a22  sar     ecx, 2
10012a25  and     eax, 0xfc1f
10012a2a  or      ecx, eax
10012a2c  xor     eax, eax
10012a2e  mov     al, byte ptr [esp + 0x36]
10012a32  and     ecx, 0xffe0
10012a38  imul    eax, dword ptr [0x10194308]
10012a3f  shr     eax, 0x17
10012a42  imul    eax, dword ptr [0x10194304]
10012a49  shl     edx, 3
10012a4c  imul    edx, ebp
10012a4f  mov     ebp, dword ptr [esp + 0x38]
10012a53  add     eax, edx
10012a55  sar     eax, 7
10012a58  or      ecx, eax
10012a5a  mov     eax, dword ptr [esp + 0x3c]
10012a5e  mov     word ptr [esi], cx
10012a61  add     esi, 2
10012a64  jmp     0x10012a6c
10012a66  add     ebp, 2
10012a69  add     esi, 2
10012a6c  mov     ecx, dword ptr [esp + 0x1c]
10012a70  mov     edx, dword ptr [esp + 0x20]
10012a74  add     edi, ecx
10012a76  mov     ecx, dword ptr [0x10194310]
10012a7c  add     ecx, eax
10012a7e  add     ebx, edx
10012a80  mov     edx, dword ptr [0x1019430c]
10012a86  mov     dword ptr [0x10194310], ecx
10012a8c  mov     ecx, dword ptr [esp + 0x40]
10012a90  mov     dword ptr [esp + 0x24], ebx
10012a94  add     edx, ecx
10012a96  mov     ecx, dword ptr [0x10194308]
10012a9c  mov     dword ptr [0x1019430c], edx
10012aa2  mov     edx, dword ptr [esp + 0x44]
10012aa6  add     ecx, edx
10012aa8  mov     edx, dword ptr [esp + 0x14]
10012aac  mov     dword ptr [0x10194308], ecx
10012ab2  mov     ecx, dword ptr [esp + 0x2c]
10012ab6  add     edx, ecx
10012ab8  mov     ecx, dword ptr [esp + 0x48]
10012abc  dec     ecx
10012abd  mov     dword ptr [esp + 0x14], edx
10012ac1  mov     dword ptr [esp + 0x48], ecx
10012ac5  jne     0x10012972
10012acb  pop     edi
10012acc  pop     esi
10012acd  pop     ebp
10012ace  pop     ebx
10012acf  add     esp, 0x5c
10012ad2  ret     

; ---- Rop27_565  0x10012ae0, 1713 bytes
10012ae0  sub     esp, 0x5c
10012ae3  mov     ecx, dword ptr [0x10194384]
10012ae9  mov     edx, dword ptr [0x101944b4]
10012aef  mov     eax, dword ptr [0x10194380]
10012af4  mov     dword ptr [esp + 8], ecx
10012af8  mov     ecx, dword ptr [0x101944b8]
10012afe  mov     dword ptr [esp + 0x44], edx
10012b02  mov     edx, dword ptr [0x101944a0]
10012b08  mov     dword ptr [esp + 0x3c], ecx
10012b0c  mov     ecx, dword ptr [0x101944a4]
10012b12  push    ebx
10012b13  mov     dword ptr [esp + 0x50], ecx
10012b17  mov     ecx, dword ptr [0x101943c0]
10012b1d  mov     dword ptr [esp + 0x24], ecx
10012b21  mov     ecx, dword ptr [0x10194388]
10012b27  mov     dword ptr [esp + 0x1c], eax
10012b2b  mov     eax, dword ptr [0x101944b0]
10012b30  mov     dword ptr [esp + 0x4c], edx
10012b34  mov     edx, dword ptr [0x101944ac]
10012b3a  push    ebp
10012b3b  mov     ebp, dword ptr [0x101944e4]
10012b41  push    esi
10012b42  mov     esi, dword ptr [0x1019449c]
10012b48  test    ecx, ecx
10012b4a  push    edi
10012b4b  mov     dword ptr [esp + 0x10], eax
10012b4f  mov     dword ptr [esp + 0x50], edx
10012b53  je      0x10012bf9
10012b59  mov     edx, dword ptr [0x101943a8]
10012b5f  mov     edi, dword ptr [0x10194710]
10012b65  mov     ebx, dword ptr [0x10194714]
10012b6b  mov     ecx, dword ptr [0x10194708]
10012b71  mov     dword ptr [esp + 0x10], eax
10012b75  mov     eax, dword ptr [0x101943ac]
10012b7a  mov     dword ptr [esp + 0x1c], edx
10012b7e  mov     edx, dword ptr [0x101943a4]
10012b84  mov     dword ptr [esp + 0x24], ebx
10012b88  mov     dword ptr [esp + 0x20], eax
10012b8c  mov     dword ptr [esp + 0x14], ecx
10012b90  mov     dword ptr [esp + 0x2c], edx
10012b94  mov     dword ptr [0x10194704], edi
10012b9a  mov     dword ptr [0x1019470c], ebx
10012ba0  call    0x10015d70   ; Rop_SetupConstants
10012ba5  mov     eax, dword ptr [0x10194318]
10012baa  mov     ecx, dword ptr [0x10194320]
10012bb0  mov     edx, dword ptr [0x10194314]
10012bb6  mov     dword ptr [0x10194310], eax
10012bbb  mov     eax, dword ptr [esp + 0x10]
10012bbf  mov     dword ptr [0x1019430c], ecx
10012bc5  mov     dword ptr [0x10194308], edx
10012bcb  mov     edx, dword ptr [esp + 0x1c]
10012bcf  mov     ecx, dword ptr [eax*4 + 0x101944f4]
10012bd6  imul    edx, eax
10012bd9  mov     dword ptr [esp + 0x28], ecx
10012bdd  mov     ecx, dword ptr [esp + 0x20]
10012be1  imul    ecx, eax
10012be4  add     edx, edi
10012be6  add     ecx, ebx
10012be8  mov     dword ptr [0x10194704], edx
10012bee  mov     dword ptr [0x1019470c], ecx
10012bf4  jmp     0x10012fcc
10012bf9  mov     ecx, dword ptr [0x10194708]
10012bff  or      eax, 0xffffffff
10012c02  or      ch, 1
10012c05  xor     edx, edx
10012c07  sar     ecx, 8
10012c0a  div     ecx
10012c0c  mov     edi, dword ptr [0x10194710]
10012c12  mov     ebx, dword ptr [0x10194714]
10012c18  sar     edi, 0x10
10012c1b  sar     ebx, 0x10
10012c1e  shr     eax, 2
10012c21  imul    edi, eax
10012c24  imul    ebx, eax
10012c27  mov     dword ptr [esp + 0x48], eax
10012c2b  mov     dword ptr [0x10194704], edi
10012c31  mov     dword ptr [0x1019470c], ebx
10012c37  mov     dword ptr [esp + 0x24], ebx
10012c3b  call    0x10015d70   ; Rop_SetupConstants
10012c40  mov     eax, dword ptr [0x10194320]
10012c45  mov     ecx, dword ptr [0x10194314]
10012c4b  mov     dword ptr [0x1019430c], eax
10012c50  mov     eax, dword ptr [esp + 0x48]
10012c54  sar     eax, 4
10012c57  imul    eax, dword ptr [esp + 0x30]
10012c5c  mov     edx, dword ptr [0x10194318]
10012c62  mov     dword ptr [0x10194308], ecx
10012c68  mov     ecx, dword ptr [esp + 0x28]
10012c6c  mov     dword ptr [esp + 0x14], eax
10012c70  mov     eax, dword ptr [esp + 0x10]
10012c74  mov     dword ptr [0x10194310], edx
10012c7a  cmp     eax, ecx
10012c7c  jle     0x10012f09
10012c82  mov     ecx, dword ptr [esp + 0x18]
10012c86  mov     edx, dword ptr [0x101943a8]
10012c8c  mov     eax, dword ptr [0x101943a4]
10012c91  shl     edx, cl
10012c93  shl     eax, cl
10012c95  mov     dword ptr [esp + 0x64], edx
10012c99  mov     edx, dword ptr [0x101943ac]
10012c9f  shl     edx, cl
10012ca1  mov     dword ptr [esp + 0x60], eax
10012ca5  mov     dword ptr [esp + 0x68], edx
10012ca9  jmp     0x10012caf
10012cab  mov     eax, dword ptr [esp + 0x60]
10012caf  mov     ecx, dword ptr [0x10194708]
10012cb5  xor     edx, edx
10012cb7  add     ecx, eax
10012cb9  or      eax, 0xffffffff
10012cbc  mov     dword ptr [0x10194708], ecx
10012cc2  or      ch, 1
10012cc5  sar     ecx, 8
10012cc8  div     ecx
10012cca  mov     edx, dword ptr [esp + 0x28]
10012cce  mov     ecx, dword ptr [esp + 0x10]
10012cd2  sub     ecx, edx
10012cd4  mov     edx, dword ptr [esp + 0x64]
10012cd8  mov     dword ptr [esp + 0x10], ecx
10012cdc  mov     ecx, dword ptr [0x10194710]
10012ce2  add     ecx, edx
10012ce4  mov     dword ptr [0x10194710], ecx
10012cea  sar     ecx, 0x10
10012ced  shr     eax, 2
10012cf0  imul    ecx, eax
10012cf3  mov     edx, ecx
10012cf5  mov     ecx, dword ptr [esp + 0x18]
10012cf9  mov     dword ptr [0x10194704], edx
10012cff  sub     edx, edi
10012d01  sar     edx, cl
10012d03  mov     ecx, dword ptr [0x10194714]
10012d09  mov     dword ptr [esp + 0x1c], edx
10012d0d  mov     edx, dword ptr [esp + 0x68]
10012d11  add     ecx, edx
10012d13  mov     dword ptr [0x10194714], ecx
10012d19  sar     ecx, 0x10
10012d1c  imul    ecx, eax
10012d1f  sar     eax, 4
10012d22  imul    eax, dword ptr [esp + 0x30]
10012d27  mov     edx, ecx
10012d29  mov     ecx, dword ptr [esp + 0x18]
10012d2d  mov     dword ptr [0x1019470c], edx
10012d33  sub     edx, ebx
10012d35  sar     edx, cl
10012d37  mov     ecx, dword ptr [esp + 0x14]
10012d3b  sub     eax, ecx
10012d3d  mov     ecx, dword ptr [esp + 0x18]
10012d41  sar     eax, cl
10012d43  mov     dword ptr [esp + 0x20], edx
10012d47  mov     dword ptr [esp + 0x2c], eax
10012d4b  call    0x10015d70   ; Rop_SetupConstants
10012d50  mov     eax, dword ptr [0x10194318]
10012d55  mov     ecx, dword ptr [0x10194310]
10012d5b  mov     edx, dword ptr [0x10194320]
10012d61  sub     eax, ecx
10012d63  sub     edx, dword ptr [0x1019430c]
10012d69  mov     ecx, dword ptr [esp + 0x18]
10012d6d  sar     eax, cl
10012d6f  sar     edx, cl
10012d71  mov     ecx, dword ptr [0x10194308]
10012d77  mov     dword ptr [esp + 0x3c], eax
10012d7b  mov     dword ptr [esp + 0x40], edx
10012d7f  mov     edx, dword ptr [0x10194314]
10012d85  sub     edx, ecx
10012d87  mov     ecx, dword ptr [esp + 0x18]
10012d8b  sar     edx, cl
10012d8d  mov     ecx, dword ptr [esp + 0x28]
10012d91  test    ecx, ecx
10012d93  mov     dword ptr [esp + 0x44], edx
10012d97  jle     0x10012efd
10012d9d  mov     dword ptr [esp + 0x48], ecx
10012da1  mov     ecx, dword ptr [esp + 0x14]
10012da5  xor     edx, edx
10012da7  mov     dx, word ptr [ebp]
10012dab  sar     ecx, 0x10
10012dae  cmp     edx, ecx
10012db0  jle     0x10012e94
10012db6  mov     word ptr [ebp], cx
10012dba  mov     ecx, dword ptr [esp + 0x4c]
10012dbe  sar     ebx, 0x10
10012dc1  and     ebx, ecx
10012dc3  mov     ecx, dword ptr [esp + 0x50]
10012dc7  mov     eax, edi
10012dc9  xor     edx, edx
10012dcb  shl     ebx, cl
10012dcd  mov     ecx, dword ptr [esp + 0x54]
10012dd1  mov     dx, word ptr [esi]
10012dd4  sar     eax, 0x10
10012dd7  and     eax, ecx
10012dd9  mov     ecx, dword ptr [esp + 0x58]
10012ddd  add     ecx, ebx
10012ddf  xor     ebx, ebx
10012de1  add     ebp, 2
10012de4  mov     bl, byte ptr [eax + ecx]
10012de7  mov     eax, dword ptr [esp + 0x5c]
10012deb  xor     ecx, ecx
10012ded  mov     dword ptr [esp + 0x38], ebp
10012df1  mov     eax, dword ptr [eax + ebx*4]
10012df4  mov     ebp, dword ptr [0x1019431c]
10012dfa  mov     cl, ah
10012dfc  mov     ebx, edx
10012dfe  imul    ecx, dword ptr [0x1019430c]
10012e05  sar     ebx, 3
10012e08  shr     ecx, 0x17
10012e0b  imul    ecx, dword ptr [0x10194304]
10012e12  and     ebx, 0xfc
10012e18  mov     dword ptr [esp + 0x34], eax
10012e1c  imul    ebx, ebp
10012e1f  and     eax, 0xff
10012e24  add     ecx, ebx
10012e26  imul    eax, dword ptr [0x10194310]
10012e2d  mov     ebx, edx
10012e2f  and     edx, 0x1f
10012e32  sar     ebx, 8
10012e35  shr     eax, 0x17
10012e38  imul    eax, dword ptr [0x10194304]
10012e3f  and     ebx, 0xf8
10012e45  imul    ebx, ebp
10012e48  add     eax, ebx
10012e4a  mov     ebx, dword ptr [esp + 0x24]
10012e4e  shl     eax, 4
10012e51  sar     ecx, 1
10012e53  and     eax, 0xf81f
10012e58  or      ecx, eax
10012e5a  xor     eax, eax
10012e5c  mov     al, byte ptr [esp + 0x36]
10012e60  and     ecx, 0xffe0
10012e66  imul    eax, dword ptr [0x10194308]
10012e6d  shr     eax, 0x17
10012e70  imul    eax, dword ptr [0x10194304]
10012e77  shl     edx, 3
10012e7a  imul    edx, ebp
10012e7d  mov     ebp, dword ptr [esp + 0x38]
10012e81  add     eax, edx
10012e83  sar     eax, 7
10012e86  or      ecx, eax
10012e88  mov     eax, dword ptr [esp + 0x3c]
10012e8c  mov     word ptr [esi], cx
10012e8f  add     esi, 2
10012e92  jmp     0x10012e9a
10012e94  add     ebp, 2
10012e97  add     esi, 2
10012e9a  mov     ecx, dword ptr [esp + 0x1c]
10012e9e  mov     edx, dword ptr [esp + 0x20]
10012ea2  add     edi, ecx
10012ea4  mov     ecx, dword ptr [0x10194310]
10012eaa  add     ecx, eax
10012eac  add     ebx, edx
10012eae  mov     edx, dword ptr [0x1019430c]
10012eb4  mov     dword ptr [0x10194310], ecx
10012eba  mov     ecx, dword ptr [esp + 0x40]
10012ebe  mov     dword ptr [esp + 0x24], ebx
10012ec2  add     edx, ecx
10012ec4  mov     ecx, dword ptr [0x10194308]
10012eca  mov     dword ptr [0x1019430c], edx
10012ed0  mov     edx, dword ptr [esp + 0x44]
10012ed4  add     ecx, edx
10012ed6  mov     edx, dword ptr [esp + 0x14]
10012eda  mov     dword ptr [0x10194308], ecx
10012ee0  mov     ecx, dword ptr [esp + 0x2c]
10012ee4  add     edx, ecx
10012ee6  mov     ecx, dword ptr [esp + 0x48]
10012eea  dec     ecx
10012eeb  mov     dword ptr [esp + 0x14], edx
10012eef  mov     dword ptr [esp + 0x48], ecx
10012ef3  jne     0x10012da1
10012ef9  mov     ecx, dword ptr [esp + 0x28]
10012efd  mov     eax, dword ptr [esp + 0x10]
10012f01  cmp     eax, ecx
10012f03  jg      0x10012cab
10012f09  test    eax, eax
10012f0b  jle     0x10013189
10012f11  mov     edx, dword ptr [eax*4 + 0x101944f4]
10012f18  mov     ecx, dword ptr [0x10194708]
10012f1e  mov     dword ptr [esp + 0x28], edx
10012f22  mov     edx, dword ptr [0x101943a4]
10012f28  imul    edx, eax
10012f2b  add     ecx, edx
10012f2d  or      eax, 0xffffffff
10012f30  mov     dword ptr [0x10194708], ecx
10012f36  or      ch, 1
10012f39  sar     ecx, 8
10012f3c  xor     edx, edx
10012f3e  div     ecx
10012f40  mov     edx, dword ptr [0x101943a8]
10012f46  mov     ecx, dword ptr [0x10194710]
10012f4c  imul    edx, dword ptr [esp + 0x10]
10012f51  add     ecx, edx
10012f53  mov     edx, dword ptr [0x101943ac]
10012f59  mov     dword ptr [0x10194710], ecx
10012f5f  imul    edx, dword ptr [esp + 0x10]
10012f64  sar     ecx, 0x10
10012f67  shr     eax, 2
10012f6a  imul    ecx, eax
10012f6d  mov     dword ptr [0x10194704], ecx
10012f73  sub     ecx, edi
10012f75  sar     ecx, 0xc
10012f78  imul    ecx, dword ptr [esp + 0x28]
10012f7d  sar     ecx, 4
10012f80  mov     dword ptr [esp + 0x1c], ecx
10012f84  mov     ecx, dword ptr [0x10194714]
10012f8a  add     ecx, edx
10012f8c  mov     edx, dword ptr [esp + 0x28]
10012f90  mov     dword ptr [0x10194714], ecx
10012f96  sar     ecx, 0x10
10012f99  imul    ecx, eax
10012f9c  mov     dword ptr [0x1019470c], ecx
10012fa2  sub     ecx, ebx
10012fa4  sar     ecx, 0xc
10012fa7  imul    ecx, edx
10012faa  sar     eax, 4
10012fad  imul    eax, dword ptr [esp + 0x30]
10012fb2  sar     ecx, 4
10012fb5  mov     dword ptr [esp + 0x20], ecx
10012fb9  mov     ecx, dword ptr [esp + 0x14]
10012fbd  sub     eax, ecx
10012fbf  sar     eax, 0xc
10012fc2  imul    eax, edx
10012fc5  sar     eax, 4
10012fc8  mov     dword ptr [esp + 0x2c], eax
10012fcc  call    0x10015d70   ; Rop_SetupConstants
10012fd1  mov     eax, dword ptr [0x10194318]
10012fd6  mov     ecx, dword ptr [0x10194310]
10012fdc  mov     edx, dword ptr [esp + 0x28]
10012fe0  sub     eax, ecx
10012fe2  mov     ecx, dword ptr [0x10194320]
10012fe8  sub     ecx, dword ptr [0x1019430c]
10012fee  sar     eax, 0xc
10012ff1  sar     ecx, 0xc
10012ff4  imul    eax, edx
10012ff7  imul    ecx, edx
10012ffa  sar     ecx, 4
10012ffd  mov     dword ptr [esp + 0x40], ecx
10013001  mov     ecx, dword ptr [0x10194314]
10013007  sub     ecx, dword ptr [0x10194308]
1001300d  sar     eax, 4
10013010  sar     ecx, 0xc
10013013  imul    ecx, edx
10013016  sar     ecx, 4
10013019  mov     dword ptr [esp + 0x44], ecx
1001301d  mov     ecx, dword ptr [esp + 0x10]
10013021  test    ecx, ecx
10013023  mov     dword ptr [esp + 0x3c], eax
10013027  jle     0x10013189
1001302d  mov     dword ptr [esp + 0x48], ecx
10013031  mov     ecx, dword ptr [esp + 0x14]
10013035  xor     edx, edx
10013037  mov     dx, word ptr [ebp]
1001303b  sar     ecx, 0x10
1001303e  cmp     edx, ecx
10013040  jle     0x10013124
10013046  mov     word ptr [ebp], cx
1001304a  mov     ecx, dword ptr [esp + 0x4c]
1001304e  sar     ebx, 0x10
10013051  and     ebx, ecx
10013053  mov     ecx, dword ptr [esp + 0x50]
10013057  mov     eax, edi
10013059  xor     edx, edx
1001305b  shl     ebx, cl
1001305d  mov     ecx, dword ptr [esp + 0x54]
10013061  mov     dx, word ptr [esi]
10013064  sar     eax, 0x10
10013067  and     eax, ecx
10013069  mov     ecx, dword ptr [esp + 0x58]
1001306d  add     ecx, ebx
1001306f  xor     ebx, ebx
10013071  add     ebp, 2
10013074  mov     bl, byte ptr [eax + ecx]
10013077  mov     eax, dword ptr [esp + 0x5c]
1001307b  xor     ecx, ecx
1001307d  mov     dword ptr [esp + 0x38], ebp
10013081  mov     eax, dword ptr [eax + ebx*4]
10013084  mov     ebp, dword ptr [0x1019431c]
1001308a  mov     cl, ah
1001308c  mov     ebx, edx
1001308e  imul    ecx, dword ptr [0x1019430c]
10013095  sar     ebx, 3
10013098  shr     ecx, 0x17
1001309b  imul    ecx, dword ptr [0x10194304]
100130a2  and     ebx, 0xfc
100130a8  mov     dword ptr [esp + 0x34], eax
100130ac  imul    ebx, ebp
100130af  and     eax, 0xff
100130b4  add     ecx, ebx
100130b6  imul    eax, dword ptr [0x10194310]
100130bd  mov     ebx, edx
100130bf  and     edx, 0x1f
100130c2  sar     ebx, 8
100130c5  shr     eax, 0x17
100130c8  imul    eax, dword ptr [0x10194304]
100130cf  and     ebx, 0xf8
100130d5  imul    ebx, ebp
100130d8  add     eax, ebx
100130da  mov     ebx, dword ptr [esp + 0x24]
100130de  shl     eax, 4
100130e1  sar     ecx, 1
100130e3  and     eax, 0xf81f
100130e8  or      ecx, eax
100130ea  xor     eax, eax
100130ec  mov     al, byte ptr [esp + 0x36]
100130f0  and     ecx, 0xffe0
100130f6  imul    eax, dword ptr [0x10194308]
100130fd  shr     eax, 0x17
10013100  imul    eax, dword ptr [0x10194304]
10013107  shl     edx, 3
1001310a  imul    edx, ebp
1001310d  mov     ebp, dword ptr [esp + 0x38]
10013111  add     eax, edx
10013113  sar     eax, 7
10013116  or      ecx, eax
10013118  mov     eax, dword ptr [esp + 0x3c]
1001311c  mov     word ptr [esi], cx
1001311f  add     esi, 2
10013122  jmp     0x1001312a
10013124  add     ebp, 2
10013127  add     esi, 2
1001312a  mov     ecx, dword ptr [esp + 0x1c]
1001312e  mov     edx, dword ptr [esp + 0x20]
10013132  add     edi, ecx
10013134  mov     ecx, dword ptr [0x10194310]
1001313a  add     ecx, eax
1001313c  add     ebx, edx
1001313e  mov     edx, dword ptr [0x1019430c]
10013144  mov     dword ptr [0x10194310], ecx
1001314a  mov     ecx, dword ptr [esp + 0x40]
1001314e  mov     dword ptr [esp + 0x24], ebx
10013152  add     edx, ecx
10013154  mov     ecx, dword ptr [0x10194308]
1001315a  mov     dword ptr [0x1019430c], edx
10013160  mov     edx, dword ptr [esp + 0x44]
10013164  add     ecx, edx
10013166  mov     edx, dword ptr [esp + 0x14]
1001316a  mov     dword ptr [0x10194308], ecx
10013170  mov     ecx, dword ptr [esp + 0x2c]
10013174  add     edx, ecx
10013176  mov     ecx, dword ptr [esp + 0x48]
1001317a  dec     ecx
1001317b  mov     dword ptr [esp + 0x14], edx
1001317f  mov     dword ptr [esp + 0x48], ecx
10013183  jne     0x10013031
10013189  pop     edi
1001318a  pop     esi
1001318b  pop     ebp
1001318c  pop     ebx
1001318d  add     esp, 0x5c
10013190  ret     

; ---- Rop28_555  0x100131a0, 1237 bytes
100131a0  sub     esp, 0x4c
100131a3  mov     ecx, dword ptr [0x10194384]
100131a9  mov     edx, dword ptr [0x101944b4]
100131af  mov     eax, dword ptr [0x10194380]
100131b4  mov     dword ptr [esp + 0xc], ecx
100131b8  mov     ecx, dword ptr [0x101944b8]
100131be  mov     dword ptr [esp + 0x2c], edx
100131c2  mov     edx, dword ptr [0x101944a0]
100131c8  mov     dword ptr [esp + 0x24], ecx
100131cc  mov     ecx, dword ptr [0x101944ac]
100131d2  mov     dword ptr [esp + 0x30], edx
100131d6  mov     edx, dword ptr [0x101943b0]
100131dc  mov     dword ptr [esp + 0x28], ecx
100131e0  mov     ecx, dword ptr [0x101943b4]
100131e6  push    ebx
100131e7  mov     dword ptr [esp + 0x3c], ecx
100131eb  mov     ecx, dword ptr [0x10194388]
100131f1  mov     dword ptr [esp + 0x14], eax
100131f5  mov     eax, dword ptr [0x101944b0]
100131fa  mov     dword ptr [esp + 0x38], edx
100131fe  mov     edx, dword ptr [0x101943b8]
10013204  push    ebp
10013205  push    esi
10013206  mov     esi, dword ptr [0x1019449c]
1001320c  push    edi
1001320d  test    ecx, ecx
1001320f  mov     dword ptr [esp + 0x10], eax
10013213  mov     dword ptr [esp + 0x4c], edx
10013217  je      0x10013246
10013219  mov     edi, dword ptr [0x10194710]
1001321f  mov     ebx, dword ptr [0x10194714]
10013225  mov     ecx, dword ptr [0x101943a8]
1001322b  mov     edx, dword ptr [0x101943ac]
10013231  mov     dword ptr [esp + 0x14], edi
10013235  mov     dword ptr [esp + 0x18], ebx
10013239  mov     dword ptr [esp + 0x24], ecx
1001323d  mov     dword ptr [esp + 0x28], edx
10013241  jmp     0x10013536
10013246  mov     ecx, dword ptr [0x10194708]
1001324c  or      eax, 0xffffffff
1001324f  mov     edi, ecx
10013251  xor     edx, edx
10013253  or      edi, 0x100
10013259  mov     ebp, dword ptr [0x10194710]
1001325f  sar     edi, 8
10013262  div     edi
10013264  mov     ebx, dword ptr [0x10194714]
1001326a  mov     edi, ebp
1001326c  sar     edi, 0x10
1001326f  sar     ebx, 0x10
10013272  mov     edx, dword ptr [esp + 0x10]
10013276  shr     eax, 2
10013279  imul    edi, eax
1001327c  imul    ebx, eax
1001327f  mov     eax, dword ptr [esp + 0x20]
10013283  mov     dword ptr [0x10194704], edi
10013289  cmp     edx, eax
1001328b  mov     dword ptr [0x1019470c], ebx
10013291  mov     dword ptr [esp + 0x14], edi
10013295  mov     dword ptr [esp + 0x18], ebx
10013299  jle     0x100134a0
1001329f  mov     ecx, dword ptr [esp + 0x1c]
100132a3  mov     eax, dword ptr [0x101943a8]
100132a8  mov     edx, dword ptr [0x101943a4]
100132ae  shl     eax, cl
100132b0  shl     edx, cl
100132b2  mov     dword ptr [esp + 0x54], eax
100132b6  mov     eax, dword ptr [0x101943ac]
100132bb  shl     eax, cl
100132bd  mov     dword ptr [esp + 0x50], edx
100132c1  mov     dword ptr [esp + 0x58], eax
100132c5  jmp     0x100132cb
100132c7  mov     edx, dword ptr [esp + 0x50]
100132cb  mov     eax, dword ptr [0x10194708]
100132d0  add     eax, edx
100132d2  xor     edx, edx
100132d4  mov     ecx, eax
100132d6  mov     dword ptr [0x10194708], eax
100132db  or      ch, 1
100132de  or      eax, 0xffffffff
100132e1  sar     ecx, 8
100132e4  div     ecx
100132e6  mov     edx, dword ptr [esp + 0x20]
100132ea  mov     ecx, dword ptr [esp + 0x10]
100132ee  sub     ecx, edx
100132f0  mov     edx, dword ptr [esp + 0x54]
100132f4  add     ebp, edx
100132f6  mov     dword ptr [esp + 0x10], ecx
100132fa  mov     edx, ebp
100132fc  mov     ecx, dword ptr [esp + 0x1c]
10013300  sar     edx, 0x10
10013303  mov     dword ptr [0x10194710], ebp
10013309  shr     eax, 2
1001330c  imul    edx, eax
1001330f  mov     dword ptr [0x10194704], edx
10013315  sub     edx, edi
10013317  sar     edx, cl
10013319  mov     ecx, dword ptr [esp + 0x58]
1001331d  mov     dword ptr [esp + 0x24], edx
10013321  mov     edx, dword ptr [0x10194714]
10013327  add     edx, ecx
10013329  mov     ecx, dword ptr [esp + 0x1c]
1001332d  mov     dword ptr [0x10194714], edx
10013333  sar     edx, 0x10
10013336  imul    edx, eax
10013339  mov     eax, dword ptr [esp + 0x20]
1001333d  mov     dword ptr [0x1019470c], edx
10013343  sub     edx, ebx
10013345  sar     edx, cl
10013347  test    eax, eax
10013349  mov     dword ptr [esp + 0x28], edx
1001334d  jle     0x1001348c
10013353  mov     dword ptr [esp + 0x30], eax
10013357  mov     eax, dword ptr [esp + 0x34]
1001335b  mov     ecx, dword ptr [esp + 0x38]
1001335f  sar     ebx, 0x10
10013362  and     ebx, eax
10013364  mov     eax, dword ptr [esp + 0x3c]
10013368  shl     ebx, cl
1001336a  mov     ecx, dword ptr [esp + 0x40]
1001336e  xor     edx, edx
10013370  sar     edi, 0x10
10013373  and     edi, eax
10013375  xor     eax, eax
10013377  add     ebx, edi
10013379  mov     dx, word ptr [esi]
1001337c  mov     ebp, edx
1001337e  mov     edi, 0x10
10013383  mov     ax, word ptr [ecx + ebx*2]
10013387  add     esi, 2
1001338a  mov     ecx, eax
1001338c  mov     ebx, eax
1001338e  shr     ecx, 0xc
10013391  imul    ecx, dword ptr [0x10194304]
10013398  shr     ebx, 8
1001339b  and     ebx, 0xf
1001339e  imul    ebx, dword ptr [0x10194310]
100133a5  shr     ecx, 4
100133a8  sar     ebp, 7
100133ab  sub     edi, ecx
100133ad  and     ebp, 0xf8
100133b3  mov     dword ptr [esp + 0x2c], edi
100133b7  imul    ebp, edi
100133ba  shr     ebx, 0x13
100133bd  mov     edi, eax
100133bf  imul    ebx, ecx
100133c2  shr     edi, 4
100133c5  and     edi, 0xf
100133c8  and     eax, 0xf
100133cb  imul    edi, dword ptr [0x1019430c]
100133d2  imul    eax, dword ptr [0x10194308]
100133d9  add     ebx, ebp
100133db  mov     ebp, edx
100133dd  sar     ebp, 2
100133e0  shr     edi, 0x13
100133e3  and     ebp, 0xf8
100133e9  imul    edi, ecx
100133ec  imul    ebp, dword ptr [esp + 0x2c]
100133f1  and     edx, 0x1f
100133f4  add     edi, ebp
100133f6  shr     eax, 0x13
100133f9  shl     edx, 3
100133fc  imul    eax, ecx
100133ff  imul    edx, dword ptr [esp + 0x2c]
10013404  shl     ebx, 3
10013407  and     ebx, 0xfc1f
1001340d  add     eax, edx
1001340f  mov     edx, dword ptr [esp + 0x24]
10013413  mov     ecx, dword ptr [esp + 0x28]
10013417  sar     edi, 2
1001341a  or      ebx, edi
1001341c  mov     edi, dword ptr [esp + 0x14]
10013420  and     ebx, 0xffe0
10013426  add     edi, edx
10013428  mov     edx, dword ptr [esp + 0x44]
1001342c  mov     dword ptr [esp + 0x14], edi
10013430  sar     eax, 7
10013433  or      ebx, eax
10013435  mov     word ptr [esi - 2], bx
10013439  mov     eax, dword ptr [0x10194310]
1001343e  mov     ebx, dword ptr [esp + 0x18]
10013442  mov     ebp, dword ptr [0x1019430c]
10013448  add     eax, edx
1001344a  mov     edx, dword ptr [0x10194308]
10013450  mov     dword ptr [0x10194310], eax
10013455  mov     eax, dword ptr [esp + 0x48]
10013459  add     ebx, ecx
1001345b  mov     ecx, dword ptr [esp + 0x4c]
1001345f  add     ebp, eax
10013461  mov     eax, dword ptr [esp + 0x30]
10013465  add     edx, ecx
10013467  mov     dword ptr [esp + 0x18], ebx
1001346b  mov     dword ptr [0x1019430c], ebp
10013471  mov     dword ptr [0x10194308], edx
10013477  dec     eax
10013478  mov     dword ptr [esp + 0x30], eax
1001347c  jne     0x10013357
10013482  mov     ebp, dword ptr [0x10194710]
10013488  mov     eax, dword ptr [esp + 0x20]
1001348c  cmp     dword ptr [esp + 0x10], eax
10013490  jg      0x100132c7
10013496  mov     ecx, dword ptr [0x10194708]
1001349c  mov     edx, dword ptr [esp + 0x10]
100134a0  test    edx, edx
100134a2  jle     0x1001366d
100134a8  mov     eax, dword ptr [0x101943a4]
100134ad  imul    eax, edx
100134b0  add     ecx, eax
100134b2  or      eax, 0xffffffff
100134b5  mov     dword ptr [0x10194708], ecx
100134bb  or      ch, 1
100134be  sar     ecx, 8
100134c1  xor     edx, edx
100134c3  div     ecx
100134c5  mov     edx, dword ptr [0x101943a8]
100134cb  mov     ecx, dword ptr [esp + 0x10]
100134cf  imul    edx, ecx
100134d2  add     ebp, edx
100134d4  mov     edx, dword ptr [ecx*4 + 0x101944f4]
100134db  mov     dword ptr [0x10194710], ebp
100134e1  sar     ebp, 0x10
100134e4  shr     eax, 2
100134e7  imul    ebp, eax
100134ea  mov     dword ptr [0x10194704], ebp
100134f0  sub     ebp, edi
100134f2  sar     ebp, 0xc
100134f5  imul    ebp, edx
100134f8  sar     ebp, 4
100134fb  mov     dword ptr [esp + 0x24], ebp
100134ff  mov     ebp, dword ptr [0x101943ac]
10013505  imul    ebp, ecx
10013508  mov     ecx, dword ptr [0x10194714]
1001350e  add     ecx, ebp
10013510  mov     dword ptr [0x10194714], ecx
10013516  sar     ecx, 0x10
10013519  imul    ecx, eax
1001351c  mov     eax, ecx
1001351e  mov     dword ptr [0x1019470c], eax
10013523  sub     eax, ebx
10013525  sar     eax, 0xc
10013528  imul    eax, edx
1001352b  sar     eax, 4
1001352e  mov     dword ptr [esp + 0x28], eax
10013532  mov     eax, dword ptr [esp + 0x10]
10013536  test    eax, eax
10013538  jle     0x1001366d
1001353e  mov     dword ptr [esp + 0x2c], eax
10013542  mov     eax, dword ptr [esp + 0x34]
10013546  mov     ecx, dword ptr [esp + 0x38]
1001354a  sar     ebx, 0x10
1001354d  and     ebx, eax
1001354f  mov     eax, dword ptr [esp + 0x3c]
10013553  shl     ebx, cl
10013555  mov     ecx, dword ptr [esp + 0x40]
10013559  xor     edx, edx
1001355b  sar     edi, 0x10
1001355e  and     edi, eax
10013560  xor     eax, eax
10013562  add     ebx, edi
10013564  mov     dx, word ptr [esi]
10013567  mov     ebp, edx
10013569  mov     edi, 0x10
1001356e  mov     ax, word ptr [ecx + ebx*2]
10013572  add     esi, 2
10013575  mov     ecx, eax
10013577  mov     ebx, eax
10013579  shr     ecx, 0xc
1001357c  imul    ecx, dword ptr [0x10194304]
10013583  shr     ebx, 8
10013586  and     ebx, 0xf
10013589  imul    ebx, dword ptr [0x10194310]
10013590  shr     ecx, 4
10013593  sar     ebp, 7
10013596  sub     edi, ecx
10013598  and     ebp, 0xf8
1001359e  mov     dword ptr [esp + 0x30], edi
100135a2  imul    ebp, edi
100135a5  shr     ebx, 0x13
100135a8  mov     edi, eax
100135aa  imul    ebx, ecx
100135ad  shr     edi, 4
100135b0  and     edi, 0xf
100135b3  and     eax, 0xf
100135b6  imul    edi, dword ptr [0x1019430c]
100135bd  imul    eax, dword ptr [0x10194308]
100135c4  add     ebx, ebp
100135c6  mov     ebp, edx
100135c8  sar     ebp, 2
100135cb  shr     edi, 0x13
100135ce  and     ebp, 0xf8
100135d4  imul    edi, ecx
100135d7  imul    ebp, dword ptr [esp + 0x30]
100135dc  and     edx, 0x1f
100135df  add     edi, ebp
100135e1  shr     eax, 0x13
100135e4  shl     edx, 3
100135e7  imul    eax, ecx
100135ea  imul    edx, dword ptr [esp + 0x30]
100135ef  shl     ebx, 3
100135f2  and     ebx, 0xfc1f
100135f8  add     eax, edx
100135fa  mov     edx, dword ptr [esp + 0x24]
100135fe  mov     ecx, dword ptr [esp + 0x28]
10013602  sar     edi, 2
10013605  or      ebx, edi
10013607  mov     edi, dword ptr [esp + 0x14]
1001360b  and     ebx, 0xffe0
10013611  add     edi, edx
10013613  mov     edx, dword ptr [esp + 0x44]
10013617  mov     dword ptr [esp + 0x14], edi
1001361b  sar     eax, 7
1001361e  or      ebx, eax
10013620  mov     word ptr [esi - 2], bx
10013624  mov     eax, dword ptr [0x10194310]
10013629  mov     ebx, dword ptr [esp + 0x18]
1001362d  mov     ebp, dword ptr [0x1019430c]
10013633  add     eax, edx
10013635  mov     edx, dword ptr [0x10194308]
1001363b  mov     dword ptr [0x10194310], eax
10013640  mov     eax, dword ptr [esp + 0x48]
10013644  add     ebx, ecx
10013646  mov     ecx, dword ptr [esp + 0x4c]
1001364a  add     ebp, eax
1001364c  mov     eax, dword ptr [esp + 0x2c]
10013650  add     edx, ecx
10013652  mov     dword ptr [esp + 0x18], ebx
10013656  mov     dword ptr [0x1019430c], ebp
1001365c  mov     dword ptr [0x10194308], edx
10013662  dec     eax
10013663  mov     dword ptr [esp + 0x2c], eax
10013667  jne     0x10013542
1001366d  pop     edi
1001366e  pop     esi
1001366f  pop     ebp
10013670  pop     ebx
10013671  add     esp, 0x4c
10013674  ret     

; ---- Rop28_565  0x10013680, 1235 bytes
10013680  sub     esp, 0x4c
10013683  mov     ecx, dword ptr [0x10194384]
10013689  mov     edx, dword ptr [0x101944b4]
1001368f  mov     eax, dword ptr [0x10194380]
10013694  mov     dword ptr [esp + 0xc], ecx
10013698  mov     ecx, dword ptr [0x101944b8]
1001369e  mov     dword ptr [esp + 0x2c], edx
100136a2  mov     edx, dword ptr [0x101944a0]
100136a8  mov     dword ptr [esp + 0x24], ecx
100136ac  mov     ecx, dword ptr [0x101944ac]
100136b2  mov     dword ptr [esp + 0x30], edx
100136b6  mov     edx, dword ptr [0x101943b0]
100136bc  mov     dword ptr [esp + 0x28], ecx
100136c0  mov     ecx, dword ptr [0x101943b4]
100136c6  push    ebx
100136c7  mov     dword ptr [esp + 0x3c], ecx
100136cb  mov     ecx, dword ptr [0x10194388]
100136d1  mov     dword ptr [esp + 0x14], eax
100136d5  mov     eax, dword ptr [0x101944b0]
100136da  mov     dword ptr [esp + 0x38], edx
100136de  mov     edx, dword ptr [0x101943b8]
100136e4  push    ebp
100136e5  push    esi
100136e6  mov     esi, dword ptr [0x1019449c]
100136ec  push    edi
100136ed  test    ecx, ecx
100136ef  mov     dword ptr [esp + 0x10], eax
100136f3  mov     dword ptr [esp + 0x4c], edx
100136f7  je      0x10013726
100136f9  mov     edi, dword ptr [0x10194710]
100136ff  mov     ebx, dword ptr [0x10194714]
10013705  mov     ecx, dword ptr [0x101943a8]
1001370b  mov     edx, dword ptr [0x101943ac]
10013711  mov     dword ptr [esp + 0x14], edi
10013715  mov     dword ptr [esp + 0x18], ebx
10013719  mov     dword ptr [esp + 0x24], ecx
1001371d  mov     dword ptr [esp + 0x28], edx
10013721  jmp     0x10013a15
10013726  mov     ecx, dword ptr [0x10194708]
1001372c  or      eax, 0xffffffff
1001372f  mov     edi, ecx
10013731  xor     edx, edx
10013733  or      edi, 0x100
10013739  mov     ebp, dword ptr [0x10194710]
1001373f  sar     edi, 8
10013742  div     edi
10013744  mov     ebx, dword ptr [0x10194714]
1001374a  mov     edi, ebp
1001374c  sar     edi, 0x10
1001374f  sar     ebx, 0x10
10013752  mov     edx, dword ptr [esp + 0x10]
10013756  shr     eax, 2
10013759  imul    edi, eax
1001375c  imul    ebx, eax
1001375f  mov     eax, dword ptr [esp + 0x20]
10013763  mov     dword ptr [0x10194704], edi
10013769  cmp     edx, eax
1001376b  mov     dword ptr [0x1019470c], ebx
10013771  mov     dword ptr [esp + 0x14], edi
10013775  mov     dword ptr [esp + 0x18], ebx
10013779  jle     0x1001397f
1001377f  mov     ecx, dword ptr [esp + 0x1c]
10013783  mov     eax, dword ptr [0x101943a8]
10013788  mov     edx, dword ptr [0x101943a4]
1001378e  shl     eax, cl
10013790  shl     edx, cl
10013792  mov     dword ptr [esp + 0x54], eax
10013796  mov     eax, dword ptr [0x101943ac]
1001379b  shl     eax, cl
1001379d  mov     dword ptr [esp + 0x50], edx
100137a1  mov     dword ptr [esp + 0x58], eax
100137a5  jmp     0x100137ab
100137a7  mov     edx, dword ptr [esp + 0x50]
100137ab  mov     eax, dword ptr [0x10194708]
100137b0  add     eax, edx
100137b2  xor     edx, edx
100137b4  mov     ecx, eax
100137b6  mov     dword ptr [0x10194708], eax
100137bb  or      ch, 1
100137be  or      eax, 0xffffffff
100137c1  sar     ecx, 8
100137c4  div     ecx
100137c6  mov     edx, dword ptr [esp + 0x20]
100137ca  mov     ecx, dword ptr [esp + 0x10]
100137ce  sub     ecx, edx
100137d0  mov     edx, dword ptr [esp + 0x54]
100137d4  add     ebp, edx
100137d6  mov     dword ptr [esp + 0x10], ecx
100137da  mov     edx, ebp
100137dc  mov     ecx, dword ptr [esp + 0x1c]
100137e0  sar     edx, 0x10
100137e3  mov     dword ptr [0x10194710], ebp
100137e9  shr     eax, 2
100137ec  imul    edx, eax
100137ef  mov     dword ptr [0x10194704], edx
100137f5  sub     edx, edi
100137f7  sar     edx, cl
100137f9  mov     ecx, dword ptr [esp + 0x58]
100137fd  mov     dword ptr [esp + 0x24], edx
10013801  mov     edx, dword ptr [0x10194714]
10013807  add     edx, ecx
10013809  mov     ecx, dword ptr [esp + 0x1c]
1001380d  mov     dword ptr [0x10194714], edx
10013813  sar     edx, 0x10
10013816  imul    edx, eax
10013819  mov     eax, dword ptr [esp + 0x20]
1001381d  mov     dword ptr [0x1019470c], edx
10013823  sub     edx, ebx
10013825  sar     edx, cl
10013827  test    eax, eax
10013829  mov     dword ptr [esp + 0x28], edx
1001382d  jle     0x1001396b
10013833  mov     dword ptr [esp + 0x30], eax
10013837  mov     eax, dword ptr [esp + 0x34]
1001383b  mov     ecx, dword ptr [esp + 0x38]
1001383f  sar     ebx, 0x10
10013842  and     ebx, eax
10013844  mov     eax, dword ptr [esp + 0x3c]
10013848  shl     ebx, cl
1001384a  mov     ecx, dword ptr [esp + 0x40]
1001384e  xor     edx, edx
10013850  sar     edi, 0x10
10013853  and     edi, eax
10013855  xor     eax, eax
10013857  add     ebx, edi
10013859  mov     dx, word ptr [esi]
1001385c  mov     ebp, edx
1001385e  mov     edi, 0x10
10013863  mov     ax, word ptr [ecx + ebx*2]
10013867  add     esi, 2
1001386a  mov     ecx, eax
1001386c  mov     ebx, eax
1001386e  shr     ecx, 0xc
10013871  imul    ecx, dword ptr [0x10194304]
10013878  shr     ebx, 8
1001387b  and     ebx, 0xf
1001387e  imul    ebx, dword ptr [0x10194310]
10013885  shr     ecx, 4
10013888  sar     ebp, 8
1001388b  sub     edi, ecx
1001388d  and     ebp, 0xf8
10013893  mov     dword ptr [esp + 0x2c], edi
10013897  imul    ebp, edi
1001389a  shr     ebx, 0x13
1001389d  mov     edi, eax
1001389f  imul    ebx, ecx
100138a2  shr     edi, 4
100138a5  and     edi, 0xf
100138a8  and     eax, 0xf
100138ab  imul    edi, dword ptr [0x1019430c]
100138b2  imul    eax, dword ptr [0x10194308]
100138b9  add     ebx, ebp
100138bb  mov     ebp, edx
100138bd  sar     ebp, 3
100138c0  shr     edi, 0x13
100138c3  and     ebp, 0xfc
100138c9  imul    edi, ecx
100138cc  imul    ebp, dword ptr [esp + 0x2c]
100138d1  and     edx, 0x1f
100138d4  add     edi, ebp
100138d6  shr     eax, 0x13
100138d9  shl     edx, 3
100138dc  imul    eax, ecx
100138df  imul    edx, dword ptr [esp + 0x2c]
100138e4  shl     ebx, 4
100138e7  and     ebx, 0xf81f
100138ed  add     eax, edx
100138ef  mov     edx, dword ptr [esp + 0x24]
100138f3  mov     ecx, dword ptr [esp + 0x28]
100138f7  sar     edi, 1
100138f9  or      ebx, edi
100138fb  mov     edi, dword ptr [esp + 0x14]
100138ff  and     ebx, 0xffe0
10013905  add     edi, edx
10013907  mov     edx, dword ptr [esp + 0x44]
1001390b  mov     dword ptr [esp + 0x14], edi
1001390f  sar     eax, 7
10013912  or      ebx, eax
10013914  mov     word ptr [esi - 2], bx
10013918  mov     eax, dword ptr [0x10194310]
1001391d  mov     ebx, dword ptr [esp + 0x18]
10013921  mov     ebp, dword ptr [0x1019430c]
10013927  add     eax, edx
10013929  mov     edx, dword ptr [0x10194308]
1001392f  mov     dword ptr [0x10194310], eax
10013934  mov     eax, dword ptr [esp + 0x48]
10013938  add     ebx, ecx
1001393a  mov     ecx, dword ptr [esp + 0x4c]
1001393e  add     ebp, eax
10013940  mov     eax, dword ptr [esp + 0x30]
10013944  add     edx, ecx
10013946  mov     dword ptr [esp + 0x18], ebx
1001394a  mov     dword ptr [0x1019430c], ebp
10013950  mov     dword ptr [0x10194308], edx
10013956  dec     eax
10013957  mov     dword ptr [esp + 0x30], eax
1001395b  jne     0x10013837
10013961  mov     ebp, dword ptr [0x10194710]
10013967  mov     eax, dword ptr [esp + 0x20]
1001396b  cmp     dword ptr [esp + 0x10], eax
1001396f  jg      0x100137a7
10013975  mov     ecx, dword ptr [0x10194708]
1001397b  mov     edx, dword ptr [esp + 0x10]
1001397f  test    edx, edx
10013981  jle     0x10013b4b
10013987  mov     eax, dword ptr [0x101943a4]
1001398c  imul    eax, edx
1001398f  add     ecx, eax
10013991  or      eax, 0xffffffff
10013994  mov     dword ptr [0x10194708], ecx
1001399a  or      ch, 1
1001399d  sar     ecx, 8
100139a0  xor     edx, edx
100139a2  div     ecx
100139a4  mov     edx, dword ptr [0x101943a8]
100139aa  mov     ecx, dword ptr [esp + 0x10]
100139ae  imul    edx, ecx
100139b1  add     ebp, edx
100139b3  mov     edx, dword ptr [ecx*4 + 0x101944f4]
100139ba  mov     dword ptr [0x10194710], ebp
100139c0  sar     ebp, 0x10
100139c3  shr     eax, 2
100139c6  imul    ebp, eax
100139c9  mov     dword ptr [0x10194704], ebp
100139cf  sub     ebp, edi
100139d1  sar     ebp, 0xc
100139d4  imul    ebp, edx
100139d7  sar     ebp, 4
100139da  mov     dword ptr [esp + 0x24], ebp
100139de  mov     ebp, dword ptr [0x101943ac]
100139e4  imul    ebp, ecx
100139e7  mov     ecx, dword ptr [0x10194714]
100139ed  add     ecx, ebp
100139ef  mov     dword ptr [0x10194714], ecx
100139f5  sar     ecx, 0x10
100139f8  imul    ecx, eax
100139fb  mov     eax, ecx
100139fd  mov     dword ptr [0x1019470c], eax
10013a02  sub     eax, ebx
10013a04  sar     eax, 0xc
10013a07  imul    eax, edx
10013a0a  sar     eax, 4
10013a0d  mov     dword ptr [esp + 0x28], eax
10013a11  mov     eax, dword ptr [esp + 0x10]
10013a15  test    eax, eax
10013a17  jle     0x10013b4b
10013a1d  mov     dword ptr [esp + 0x2c], eax
10013a21  mov     eax, dword ptr [esp + 0x34]
10013a25  mov     ecx, dword ptr [esp + 0x38]
10013a29  sar     ebx, 0x10
10013a2c  and     ebx, eax
10013a2e  mov     eax, dword ptr [esp + 0x3c]
10013a32  shl     ebx, cl
10013a34  mov     ecx, dword ptr [esp + 0x40]
10013a38  xor     edx, edx
10013a3a  sar     edi, 0x10
10013a3d  and     edi, eax
10013a3f  xor     eax, eax
10013a41  add     ebx, edi
10013a43  mov     dx, word ptr [esi]
10013a46  mov     ebp, edx
10013a48  mov     edi, 0x10
10013a4d  mov     ax, word ptr [ecx + ebx*2]
10013a51  add     esi, 2
10013a54  mov     ecx, eax
10013a56  mov     ebx, eax
10013a58  shr     ecx, 0xc
10013a5b  imul    ecx, dword ptr [0x10194304]
10013a62  shr     ebx, 8
10013a65  and     ebx, 0xf
10013a68  imul    ebx, dword ptr [0x10194310]
10013a6f  shr     ecx, 4
10013a72  sar     ebp, 8
10013a75  sub     edi, ecx
10013a77  and     ebp, 0xf8
10013a7d  mov     dword ptr [esp + 0x30], edi
10013a81  imul    ebp, edi
10013a84  shr     ebx, 0x13
10013a87  mov     edi, eax
10013a89  imul    ebx, ecx
10013a8c  shr     edi, 4
10013a8f  and     edi, 0xf
10013a92  and     eax, 0xf
10013a95  imul    edi, dword ptr [0x1019430c]
10013a9c  imul    eax, dword ptr [0x10194308]
10013aa3  add     ebx, ebp
10013aa5  mov     ebp, edx
10013aa7  sar     ebp, 3
10013aaa  shr     edi, 0x13
10013aad  and     ebp, 0xfc
10013ab3  imul    edi, ecx
10013ab6  imul    ebp, dword ptr [esp + 0x30]
10013abb  and     edx, 0x1f
10013abe  add     edi, ebp
10013ac0  shr     eax, 0x13
10013ac3  shl     edx, 3
10013ac6  imul    eax, ecx
10013ac9  imul    edx, dword ptr [esp + 0x30]
10013ace  shl     ebx, 4
10013ad1  and     ebx, 0xf81f
10013ad7  add     eax, edx
10013ad9  mov     edx, dword ptr [esp + 0x24]
10013add  mov     ecx, dword ptr [esp + 0x28]
10013ae1  sar     edi, 1
10013ae3  or      ebx, edi
10013ae5  mov     edi, dword ptr [esp + 0x14]
10013ae9  and     ebx, 0xffe0
10013aef  add     edi, edx
10013af1  mov     edx, dword ptr [esp + 0x44]
10013af5  mov     dword ptr [esp + 0x14], edi
10013af9  sar     eax, 7
10013afc  or      ebx, eax
10013afe  mov     word ptr [esi - 2], bx
10013b02  mov     eax, dword ptr [0x10194310]
10013b07  mov     ebx, dword ptr [esp + 0x18]
10013b0b  mov     ebp, dword ptr [0x1019430c]
10013b11  add     eax, edx
10013b13  mov     edx, dword ptr [0x10194308]
10013b19  mov     dword ptr [0x10194310], eax
10013b1e  mov     eax, dword ptr [esp + 0x48]
10013b22  add     ebx, ecx
10013b24  mov     ecx, dword ptr [esp + 0x4c]
10013b28  add     ebp, eax
10013b2a  mov     eax, dword ptr [esp + 0x2c]
10013b2e  add     edx, ecx
10013b30  mov     dword ptr [esp + 0x18], ebx
10013b34  mov     dword ptr [0x1019430c], ebp
10013b3a  mov     dword ptr [0x10194308], edx
10013b40  dec     eax
10013b41  mov     dword ptr [esp + 0x2c], eax
10013b45  jne     0x10013a21
10013b4b  pop     edi
10013b4c  pop     esi
10013b4d  pop     ebp
10013b4e  pop     ebx
10013b4f  add     esp, 0x4c
10013b52  ret     

; ---- Rop29_555  0x10013b60, 1403 bytes
10013b60  sub     esp, 0x5c
10013b63  mov     ecx, dword ptr [0x10194384]
10013b69  mov     edx, dword ptr [0x101944b4]
10013b6f  mov     dword ptr [esp + 4], ecx
10013b73  mov     ecx, dword ptr [0x101944b8]
10013b79  mov     eax, dword ptr [0x10194380]
10013b7e  mov     dword ptr [esp + 0x34], ecx
10013b82  mov     ecx, dword ptr [0x101944ac]
10013b88  mov     dword ptr [esp + 0x3c], edx
10013b8c  mov     edx, dword ptr [0x101944a0]
10013b92  mov     dword ptr [esp + 0x38], ecx
10013b96  mov     ecx, dword ptr [0x101943b0]
10013b9c  mov     dword ptr [esp + 0x40], edx
10013ba0  mov     edx, dword ptr [0x101944e4]
10013ba6  mov     dword ptr [esp + 0x44], ecx
10013baa  mov     ecx, dword ptr [0x101943b8]
10013bb0  push    ebx
10013bb1  mov     dword ptr [esp + 0x50], ecx
10013bb5  mov     ecx, dword ptr [0x10194388]
10013bbb  push    ebp
10013bbc  mov     ebp, dword ptr [0x101943c0]
10013bc2  mov     dword ptr [esp + 0x1c], eax
10013bc6  mov     eax, dword ptr [0x101944b0]
10013bcb  mov     dword ptr [esp + 0x20], edx
10013bcf  mov     edx, dword ptr [0x101943b4]
10013bd5  push    esi
10013bd6  mov     esi, dword ptr [0x1019449c]
10013bdc  test    ecx, ecx
10013bde  push    edi
10013bdf  mov     dword ptr [esp + 0x10], eax
10013be3  mov     dword ptr [esp + 0x40], ebp
10013be7  mov     dword ptr [esp + 0x58], edx
10013beb  je      0x10013c2e
10013bed  mov     edx, dword ptr [0x101943a8]
10013bf3  mov     edi, dword ptr [0x10194710]
10013bf9  mov     ebx, dword ptr [0x10194714]
10013bff  mov     ecx, dword ptr [0x101943ac]
10013c05  mov     ebp, dword ptr [0x10194708]
10013c0b  mov     dword ptr [esp + 0x2c], edx
10013c0f  mov     edx, dword ptr [0x101943a4]
10013c15  mov     dword ptr [esp + 0x18], edi
10013c19  mov     dword ptr [esp + 0x1c], ebx
10013c1d  mov     dword ptr [esp + 0x30], ecx
10013c21  mov     dword ptr [esp + 0x20], ebp
10013c25  mov     dword ptr [esp + 0x34], edx
10013c29  jmp     0x10013f7d
10013c2e  mov     ecx, dword ptr [0x10194708]
10013c34  or      eax, 0xffffffff
10013c37  mov     edi, ecx
10013c39  xor     edx, edx
10013c3b  or      edi, 0x100
10013c41  mov     ebx, dword ptr [0x10194714]
10013c47  sar     edi, 8
10013c4a  div     edi
10013c4c  mov     edi, dword ptr [0x10194710]
10013c52  mov     edx, dword ptr [esp + 0x10]
10013c56  sar     edi, 0x10
10013c59  sar     ebx, 0x10
10013c5c  shr     eax, 2
10013c5f  imul    edi, eax
10013c62  imul    ebx, eax
10013c65  sar     eax, 4
10013c68  imul    eax, ebp
10013c6b  mov     ebp, eax
10013c6d  mov     eax, dword ptr [esp + 0x24]
10013c71  cmp     edx, eax
10013c73  mov     dword ptr [0x10194704], edi
10013c79  mov     dword ptr [0x1019470c], ebx
10013c7f  mov     dword ptr [esp + 0x18], edi
10013c83  mov     dword ptr [esp + 0x1c], ebx
10013c87  mov     dword ptr [esp + 0x20], ebp
10013c8b  jle     0x10013ebf
10013c91  mov     ecx, dword ptr [esp + 0x14]
10013c95  mov     eax, dword ptr [0x101943a8]
10013c9a  mov     edx, dword ptr [0x101943a4]
10013ca0  shl     eax, cl
10013ca2  shl     edx, cl
10013ca4  mov     dword ptr [esp + 0x64], eax
10013ca8  mov     eax, dword ptr [0x101943ac]
10013cad  shl     eax, cl
10013caf  mov     dword ptr [esp + 0x60], edx
10013cb3  mov     dword ptr [esp + 0x68], eax
10013cb7  jmp     0x10013cbd
10013cb9  mov     edx, dword ptr [esp + 0x60]
10013cbd  mov     eax, dword ptr [0x10194708]
10013cc2  add     eax, edx
10013cc4  xor     edx, edx
10013cc6  mov     ecx, eax
10013cc8  mov     dword ptr [0x10194708], eax
10013ccd  or      ch, 1
10013cd0  or      eax, 0xffffffff
10013cd3  sar     ecx, 8
10013cd6  div     ecx
10013cd8  mov     edx, dword ptr [esp + 0x24]
10013cdc  mov     ecx, dword ptr [esp + 0x10]
10013ce0  sub     ecx, edx
10013ce2  mov     edx, dword ptr [0x10194710]
10013ce8  mov     dword ptr [esp + 0x10], ecx
10013cec  mov     ecx, dword ptr [esp + 0x64]
10013cf0  add     edx, ecx
10013cf2  mov     ecx, dword ptr [esp + 0x14]
10013cf6  mov     dword ptr [0x10194710], edx
10013cfc  sar     edx, 0x10
10013cff  shr     eax, 2
10013d02  imul    edx, eax
10013d05  mov     dword ptr [0x10194704], edx
10013d0b  sub     edx, edi
10013d0d  sar     edx, cl
10013d0f  mov     ecx, dword ptr [esp + 0x68]
10013d13  mov     dword ptr [esp + 0x2c], edx
10013d17  mov     edx, dword ptr [0x10194714]
10013d1d  add     edx, ecx
10013d1f  mov     ecx, dword ptr [esp + 0x14]
10013d23  mov     dword ptr [0x10194714], edx
10013d29  sar     edx, 0x10
10013d2c  imul    edx, eax
10013d2f  sar     eax, 4
10013d32  imul    eax, dword ptr [esp + 0x40]
10013d37  sub     eax, ebp
10013d39  mov     dword ptr [0x1019470c], edx
10013d3f  sar     eax, cl
10013d41  sub     edx, ebx
10013d43  sar     edx, cl
10013d45  mov     dword ptr [esp + 0x34], eax
10013d49  mov     eax, dword ptr [esp + 0x24]
10013d4d  test    eax, eax
10013d4f  mov     dword ptr [esp + 0x30], edx
10013d53  jle     0x10013eab
10013d59  mov     dword ptr [esp + 0x3c], eax
10013d5d  mov     eax, dword ptr [esp + 0x28]
10013d61  mov     ecx, dword ptr [esp + 0x48]
10013d65  sar     ebp, 0x10
10013d68  mov     word ptr [eax], bp
10013d6b  add     eax, 2
10013d6e  mov     dword ptr [esp + 0x28], eax
10013d72  mov     eax, dword ptr [esp + 0x44]
10013d76  sar     ebx, 0x10
10013d79  and     ebx, eax
10013d7b  mov     eax, dword ptr [esp + 0x4c]
10013d7f  shl     ebx, cl
10013d81  mov     ecx, dword ptr [esp + 0x50]
10013d85  xor     edx, edx
10013d87  sar     edi, 0x10
10013d8a  and     edi, eax
10013d8c  xor     eax, eax
10013d8e  add     ebx, edi
10013d90  mov     dx, word ptr [esi]
10013d93  mov     ebp, edx
10013d95  mov     edi, 0x10
10013d9a  mov     ax, word ptr [ecx + ebx*2]
10013d9e  add     esi, 2
10013da1  mov     ecx, eax
10013da3  mov     ebx, eax
10013da5  shr     ecx, 0xc
10013da8  imul    ecx, dword ptr [0x10194304]
10013daf  shr     ebx, 8
10013db2  and     ebx, 0xf
10013db5  imul    ebx, dword ptr [0x10194310]
10013dbc  shr     ecx, 4
10013dbf  sar     ebp, 7
10013dc2  sub     edi, ecx
10013dc4  and     ebp, 0xf8
10013dca  mov     dword ptr [esp + 0x38], edi
10013dce  imul    ebp, edi
10013dd1  shr     ebx, 0x13
10013dd4  mov     edi, eax
10013dd6  imul    ebx, ecx
10013dd9  shr     edi, 4
10013ddc  and     edi, 0xf
10013ddf  and     eax, 0xf
10013de2  imul    edi, dword ptr [0x1019430c]
10013de9  imul    eax, dword ptr [0x10194308]
10013df0  add     ebx, ebp
10013df2  mov     ebp, edx
10013df4  sar     ebp, 2
10013df7  shr     edi, 0x13
10013dfa  and     ebp, 0xf8
10013e00  imul    edi, ecx
10013e03  imul    ebp, dword ptr [esp + 0x38]
10013e08  and     edx, 0x1f
10013e0b  add     edi, ebp
10013e0d  shr     eax, 0x13
10013e10  shl     edx, 3
10013e13  imul    eax, ecx
10013e16  imul    edx, dword ptr [esp + 0x38]
10013e1b  shl     ebx, 3
10013e1e  and     ebx, 0xfc1f
10013e24  add     eax, edx
10013e26  mov     edx, dword ptr [esp + 0x2c]
10013e2a  mov     ecx, dword ptr [esp + 0x30]
10013e2e  sar     edi, 2
10013e31  or      ebx, edi
10013e33  mov     edi, dword ptr [esp + 0x18]
10013e37  and     ebx, 0xffe0
10013e3d  add     edi, edx
10013e3f  mov     edx, dword ptr [esp + 0x54]
10013e43  mov     dword ptr [esp + 0x18], edi
10013e47  sar     eax, 7
10013e4a  or      ebx, eax
10013e4c  mov     word ptr [esi - 2], bx
10013e50  mov     eax, dword ptr [0x10194310]
10013e55  mov     ebx, dword ptr [esp + 0x1c]
10013e59  mov     ebp, dword ptr [0x1019430c]
10013e5f  add     eax, edx
10013e61  add     ebx, ecx
10013e63  mov     dword ptr [0x10194310], eax
10013e68  mov     eax, dword ptr [esp + 0x58]
10013e6c  add     ebp, eax
10013e6e  mov     dword ptr [esp + 0x1c], ebx
10013e72  mov     dword ptr [0x1019430c], ebp
10013e78  mov     ecx, dword ptr [esp + 0x5c]
10013e7c  mov     edx, dword ptr [0x10194308]
10013e82  mov     ebp, dword ptr [esp + 0x20]
10013e86  mov     eax, dword ptr [esp + 0x3c]
10013e8a  add     edx, ecx
10013e8c  mov     ecx, dword ptr [esp + 0x34]
10013e90  add     ebp, ecx
10013e92  dec     eax
10013e93  mov     dword ptr [0x10194308], edx
10013e99  mov     dword ptr [esp + 0x20], ebp
10013e9d  mov     dword ptr [esp + 0x3c], eax
10013ea1  jne     0x10013d5d
10013ea7  mov     eax, dword ptr [esp + 0x24]
10013eab  cmp     dword ptr [esp + 0x10], eax
10013eaf  jg      0x10013cb9
10013eb5  mov     ecx, dword ptr [0x10194708]
10013ebb  mov     edx, dword ptr [esp + 0x10]
10013ebf  test    edx, edx
10013ec1  jle     0x100140d3
10013ec7  mov     eax, dword ptr [0x101943a4]
10013ecc  imul    eax, edx
10013ecf  add     ecx, eax
10013ed1  or      eax, 0xffffffff
10013ed4  mov     dword ptr [0x10194708], ecx
10013eda  or      ch, 1
10013edd  sar     ecx, 8
10013ee0  xor     edx, edx
10013ee2  div     ecx
10013ee4  mov     edx, dword ptr [0x101943a8]
10013eea  mov     ecx, dword ptr [0x10194710]
10013ef0  imul    edx, dword ptr [esp + 0x10]
10013ef5  add     ecx, edx
10013ef7  mov     edx, dword ptr [esp + 0x10]
10013efb  mov     dword ptr [0x10194710], ecx
10013f01  sar     ecx, 0x10
10013f04  mov     edx, dword ptr [edx*4 + 0x101944f4]
10013f0b  mov     dword ptr [esp + 0x68], edx
10013f0f  shr     eax, 2
10013f12  imul    ecx, eax
10013f15  mov     dword ptr [0x10194704], ecx
10013f1b  sub     ecx, edi
10013f1d  sar     ecx, 0xc
10013f20  imul    ecx, edx
10013f23  mov     edx, dword ptr [0x101943ac]
10013f29  imul    edx, dword ptr [esp + 0x10]
10013f2e  sar     ecx, 4
10013f31  mov     dword ptr [esp + 0x2c], ecx
10013f35  mov     ecx, dword ptr [0x10194714]
10013f3b  add     ecx, edx
10013f3d  mov     edx, dword ptr [esp + 0x68]
10013f41  mov     dword ptr [0x10194714], ecx
10013f47  sar     ecx, 0x10
10013f4a  imul    ecx, eax
10013f4d  sar     eax, 4
10013f50  imul    eax, dword ptr [esp + 0x40]
10013f55  mov     dword ptr [0x1019470c], ecx
10013f5b  sub     ecx, ebx
10013f5d  sub     eax, ebp
10013f5f  sar     ecx, 0xc
10013f62  sar     eax, 0xc
10013f65  imul    ecx, edx
10013f68  imul    eax, edx
10013f6b  sar     ecx, 4
10013f6e  sar     eax, 4
10013f71  mov     dword ptr [esp + 0x34], eax
10013f75  mov     eax, dword ptr [esp + 0x10]
10013f79  mov     dword ptr [esp + 0x30], ecx
10013f7d  test    eax, eax
10013f7f  jle     0x100140d3
10013f85  mov     dword ptr [esp + 0x3c], eax
10013f89  mov     eax, dword ptr [esp + 0x28]
10013f8d  mov     ecx, dword ptr [esp + 0x48]
10013f91  sar     ebp, 0x10
10013f94  mov     word ptr [eax], bp
10013f97  add     eax, 2
10013f9a  mov     dword ptr [esp + 0x28], eax
10013f9e  mov     eax, dword ptr [esp + 0x44]
10013fa2  sar     ebx, 0x10
10013fa5  and     ebx, eax
10013fa7  mov     eax, dword ptr [esp + 0x4c]
10013fab  shl     ebx, cl
10013fad  mov     ecx, dword ptr [esp + 0x50]
10013fb1  xor     edx, edx
10013fb3  sar     edi, 0x10
10013fb6  and     edi, eax
10013fb8  xor     eax, eax
10013fba  add     ebx, edi
10013fbc  mov     dx, word ptr [esi]
10013fbf  mov     ebp, edx
10013fc1  mov     edi, 0x10
10013fc6  mov     ax, word ptr [ecx + ebx*2]
10013fca  add     esi, 2
10013fcd  mov     ecx, eax
10013fcf  mov     ebx, eax
10013fd1  shr     ecx, 0xc
10013fd4  imul    ecx, dword ptr [0x10194304]
10013fdb  shr     ebx, 8
10013fde  and     ebx, 0xf
10013fe1  imul    ebx, dword ptr [0x10194310]
10013fe8  shr     ecx, 4
10013feb  sar     ebp, 7
10013fee  sub     edi, ecx
10013ff0  and     ebp, 0xf8
10013ff6  mov     dword ptr [esp + 0x40], edi
10013ffa  imul    ebp, edi
10013ffd  shr     ebx, 0x13
10014000  mov     edi, eax
10014002  imul    ebx, ecx
10014005  shr     edi, 4
10014008  and     edi, 0xf
1001400b  and     eax, 0xf
1001400e  imul    edi, dword ptr [0x1019430c]
10014015  imul    eax, dword ptr [0x10194308]
1001401c  add     ebx, ebp
1001401e  mov     ebp, edx
10014020  sar     ebp, 2
10014023  shr     edi, 0x13
10014026  and     ebp, 0xf8
1001402c  imul    edi, ecx
1001402f  imul    ebp, dword ptr [esp + 0x40]
10014034  and     edx, 0x1f
10014037  add     edi, ebp
10014039  shr     eax, 0x13
1001403c  shl     edx, 3
1001403f  imul    eax, ecx
10014042  imul    edx, dword ptr [esp + 0x40]
10014047  shl     ebx, 3
1001404a  and     ebx, 0xfc1f
10014050  add     eax, edx
10014052  mov     edx, dword ptr [esp + 0x2c]
10014056  mov     ecx, dword ptr [esp + 0x30]
1001405a  sar     edi, 2
1001405d  or      ebx, edi
1001405f  mov     edi, dword ptr [esp + 0x18]
10014063  and     ebx, 0xffe0
10014069  add     edi, edx
1001406b  mov     edx, dword ptr [esp + 0x54]
1001406f  mov     dword ptr [esp + 0x18], edi
10014073  sar     eax, 7
10014076  or      ebx, eax
10014078  mov     word ptr [esi - 2], bx
1001407c  mov     eax, dword ptr [0x10194310]
10014081  mov     ebx, dword ptr [esp + 0x1c]
10014085  mov     ebp, dword ptr [0x1019430c]
1001408b  add     eax, edx
1001408d  add     ebx, ecx
1001408f  mov     dword ptr [0x10194310], eax
10014094  mov     eax, dword ptr [esp + 0x58]
10014098  add     ebp, eax
1001409a  mov     dword ptr [esp + 0x1c], ebx
1001409e  mov     dword ptr [0x1019430c], ebp
100140a4  mov     ecx, dword ptr [esp + 0x5c]
100140a8  mov     edx, dword ptr [0x10194308]
100140ae  mov     ebp, dword ptr [esp + 0x20]
100140b2  mov     eax, dword ptr [esp + 0x3c]
100140b6  add     edx, ecx
100140b8  mov     ecx, dword ptr [esp + 0x34]
100140bc  add     ebp, ecx
100140be  dec     eax
100140bf  mov     dword ptr [0x10194308], edx
100140c5  mov     dword ptr [esp + 0x20], ebp
100140c9  mov     dword ptr [esp + 0x3c], eax
100140cd  jne     0x10013f89
100140d3  pop     edi
100140d4  pop     esi
100140d5  pop     ebp
100140d6  pop     ebx
100140d7  add     esp, 0x5c
100140da  ret     

; ---- Rop29_565  0x100140e0, 1401 bytes
100140e0  sub     esp, 0x5c
100140e3  mov     ecx, dword ptr [0x10194384]
100140e9  mov     edx, dword ptr [0x101944b4]
100140ef  mov     dword ptr [esp + 4], ecx
100140f3  mov     ecx, dword ptr [0x101944b8]
100140f9  mov     eax, dword ptr [0x10194380]
100140fe  mov     dword ptr [esp + 0x34], ecx
10014102  mov     ecx, dword ptr [0x101944ac]
10014108  mov     dword ptr [esp + 0x3c], edx
1001410c  mov     edx, dword ptr [0x101944a0]
10014112  mov     dword ptr [esp + 0x38], ecx
10014116  mov     ecx, dword ptr [0x101943b0]
1001411c  mov     dword ptr [esp + 0x40], edx
10014120  mov     edx, dword ptr [0x101944e4]
10014126  mov     dword ptr [esp + 0x44], ecx
1001412a  mov     ecx, dword ptr [0x101943b8]
10014130  push    ebx
10014131  mov     dword ptr [esp + 0x50], ecx
10014135  mov     ecx, dword ptr [0x10194388]
1001413b  push    ebp
1001413c  mov     ebp, dword ptr [0x101943c0]
10014142  mov     dword ptr [esp + 0x1c], eax
10014146  mov     eax, dword ptr [0x101944b0]
1001414b  mov     dword ptr [esp + 0x20], edx
1001414f  mov     edx, dword ptr [0x101943b4]
10014155  push    esi
10014156  mov     esi, dword ptr [0x1019449c]
1001415c  test    ecx, ecx
1001415e  push    edi
1001415f  mov     dword ptr [esp + 0x10], eax
10014163  mov     dword ptr [esp + 0x40], ebp
10014167  mov     dword ptr [esp + 0x58], edx
1001416b  je      0x100141ae
1001416d  mov     edx, dword ptr [0x101943a8]
10014173  mov     edi, dword ptr [0x10194710]
10014179  mov     ebx, dword ptr [0x10194714]
1001417f  mov     ecx, dword ptr [0x101943ac]
10014185  mov     ebp, dword ptr [0x10194708]
1001418b  mov     dword ptr [esp + 0x2c], edx
1001418f  mov     edx, dword ptr [0x101943a4]
10014195  mov     dword ptr [esp + 0x18], edi
10014199  mov     dword ptr [esp + 0x1c], ebx
1001419d  mov     dword ptr [esp + 0x30], ecx
100141a1  mov     dword ptr [esp + 0x20], ebp
100141a5  mov     dword ptr [esp + 0x34], edx
100141a9  jmp     0x100144fc
100141ae  mov     ecx, dword ptr [0x10194708]
100141b4  or      eax, 0xffffffff
100141b7  mov     edi, ecx
100141b9  xor     edx, edx
100141bb  or      edi, 0x100
100141c1  mov     ebx, dword ptr [0x10194714]
100141c7  sar     edi, 8
100141ca  div     edi
100141cc  mov     edi, dword ptr [0x10194710]
100141d2  mov     edx, dword ptr [esp + 0x10]
100141d6  sar     edi, 0x10
100141d9  sar     ebx, 0x10
100141dc  shr     eax, 2
100141df  imul    edi, eax
100141e2  imul    ebx, eax
100141e5  sar     eax, 4
100141e8  imul    eax, ebp
100141eb  mov     ebp, eax
100141ed  mov     eax, dword ptr [esp + 0x24]
100141f1  cmp     edx, eax
100141f3  mov     dword ptr [0x10194704], edi
100141f9  mov     dword ptr [0x1019470c], ebx
100141ff  mov     dword ptr [esp + 0x18], edi
10014203  mov     dword ptr [esp + 0x1c], ebx
10014207  mov     dword ptr [esp + 0x20], ebp
1001420b  jle     0x1001443e
10014211  mov     ecx, dword ptr [esp + 0x14]
10014215  mov     eax, dword ptr [0x101943a8]
1001421a  mov     edx, dword ptr [0x101943a4]
10014220  shl     eax, cl
10014222  shl     edx, cl
10014224  mov     dword ptr [esp + 0x64], eax
10014228  mov     eax, dword ptr [0x101943ac]
1001422d  shl     eax, cl
1001422f  mov     dword ptr [esp + 0x60], edx
10014233  mov     dword ptr [esp + 0x68], eax
10014237  jmp     0x1001423d
10014239  mov     edx, dword ptr [esp + 0x60]
1001423d  mov     eax, dword ptr [0x10194708]
10014242  add     eax, edx
10014244  xor     edx, edx
10014246  mov     ecx, eax
10014248  mov     dword ptr [0x10194708], eax
1001424d  or      ch, 1
10014250  or      eax, 0xffffffff
10014253  sar     ecx, 8
10014256  div     ecx
10014258  mov     edx, dword ptr [esp + 0x24]
1001425c  mov     ecx, dword ptr [esp + 0x10]
10014260  sub     ecx, edx
10014262  mov     edx, dword ptr [0x10194710]
10014268  mov     dword ptr [esp + 0x10], ecx
1001426c  mov     ecx, dword ptr [esp + 0x64]
10014270  add     edx, ecx
10014272  mov     ecx, dword ptr [esp + 0x14]
10014276  mov     dword ptr [0x10194710], edx
1001427c  sar     edx, 0x10
1001427f  shr     eax, 2
10014282  imul    edx, eax
10014285  mov     dword ptr [0x10194704], edx
1001428b  sub     edx, edi
1001428d  sar     edx, cl
1001428f  mov     ecx, dword ptr [esp + 0x68]
10014293  mov     dword ptr [esp + 0x2c], edx
10014297  mov     edx, dword ptr [0x10194714]
1001429d  add     edx, ecx
1001429f  mov     ecx, dword ptr [esp + 0x14]
100142a3  mov     dword ptr [0x10194714], edx
100142a9  sar     edx, 0x10
100142ac  imul    edx, eax
100142af  sar     eax, 4
100142b2  imul    eax, dword ptr [esp + 0x40]
100142b7  sub     eax, ebp
100142b9  mov     dword ptr [0x1019470c], edx
100142bf  sar     eax, cl
100142c1  sub     edx, ebx
100142c3  sar     edx, cl
100142c5  mov     dword ptr [esp + 0x34], eax
100142c9  mov     eax, dword ptr [esp + 0x24]
100142cd  test    eax, eax
100142cf  mov     dword ptr [esp + 0x30], edx
100142d3  jle     0x1001442a
100142d9  mov     dword ptr [esp + 0x3c], eax
100142dd  mov     eax, dword ptr [esp + 0x28]
100142e1  mov     ecx, dword ptr [esp + 0x48]
100142e5  sar     ebp, 0x10
100142e8  mov     word ptr [eax], bp
100142eb  add     eax, 2
100142ee  mov     dword ptr [esp + 0x28], eax
100142f2  mov     eax, dword ptr [esp + 0x44]
100142f6  sar     ebx, 0x10
100142f9  and     ebx, eax
100142fb  mov     eax, dword ptr [esp + 0x4c]
100142ff  shl     ebx, cl
10014301  mov     ecx, dword ptr [esp + 0x50]
10014305  xor     edx, edx
10014307  sar     edi, 0x10
1001430a  and     edi, eax
1001430c  xor     eax, eax
1001430e  add     ebx, edi
10014310  mov     dx, word ptr [esi]
10014313  mov     ebp, edx
10014315  mov     edi, 0x10
1001431a  mov     ax, word ptr [ecx + ebx*2]
1001431e  add     esi, 2
10014321  mov     ecx, eax
10014323  mov     ebx, eax
10014325  shr     ecx, 0xc
10014328  imul    ecx, dword ptr [0x10194304]
1001432f  shr     ebx, 8
10014332  and     ebx, 0xf
10014335  imul    ebx, dword ptr [0x10194310]
1001433c  shr     ecx, 4
1001433f  sar     ebp, 8
10014342  sub     edi, ecx
10014344  and     ebp, 0xf8
1001434a  mov     dword ptr [esp + 0x38], edi
1001434e  imul    ebp, edi
10014351  shr     ebx, 0x13
10014354  mov     edi, eax
10014356  imul    ebx, ecx
10014359  shr     edi, 4
1001435c  and     edi, 0xf
1001435f  and     eax, 0xf
10014362  imul    edi, dword ptr [0x1019430c]
10014369  imul    eax, dword ptr [0x10194308]
10014370  add     ebx, ebp
10014372  mov     ebp, edx
10014374  sar     ebp, 3
10014377  shr     edi, 0x13
1001437a  and     ebp, 0xfc
10014380  imul    edi, ecx
10014383  imul    ebp, dword ptr [esp + 0x38]
10014388  and     edx, 0x1f
1001438b  add     edi, ebp
1001438d  shr     eax, 0x13
10014390  shl     edx, 3
10014393  imul    eax, ecx
10014396  imul    edx, dword ptr [esp + 0x38]
1001439b  shl     ebx, 4
1001439e  and     ebx, 0xf81f
100143a4  add     eax, edx
100143a6  mov     edx, dword ptr [esp + 0x2c]
100143aa  mov     ecx, dword ptr [esp + 0x30]
100143ae  sar     edi, 1
100143b0  or      ebx, edi
100143b2  mov     edi, dword ptr [esp + 0x18]
100143b6  and     ebx, 0xffe0
100143bc  add     edi, edx
100143be  mov     edx, dword ptr [esp + 0x54]
100143c2  mov     dword ptr [esp + 0x18], edi
100143c6  sar     eax, 7
100143c9  or      ebx, eax
100143cb  mov     word ptr [esi - 2], bx
100143cf  mov     eax, dword ptr [0x10194310]
100143d4  mov     ebx, dword ptr [esp + 0x1c]
100143d8  mov     ebp, dword ptr [0x1019430c]
100143de  add     eax, edx
100143e0  add     ebx, ecx
100143e2  mov     dword ptr [0x10194310], eax
100143e7  mov     eax, dword ptr [esp + 0x58]
100143eb  add     ebp, eax
100143ed  mov     dword ptr [esp + 0x1c], ebx
100143f1  mov     dword ptr [0x1019430c], ebp
100143f7  mov     ecx, dword ptr [esp + 0x5c]
100143fb  mov     edx, dword ptr [0x10194308]
10014401  mov     ebp, dword ptr [esp + 0x20]
10014405  mov     eax, dword ptr [esp + 0x3c]
10014409  add     edx, ecx
1001440b  mov     ecx, dword ptr [esp + 0x34]
1001440f  add     ebp, ecx
10014411  dec     eax
10014412  mov     dword ptr [0x10194308], edx
10014418  mov     dword ptr [esp + 0x20], ebp
1001441c  mov     dword ptr [esp + 0x3c], eax
10014420  jne     0x100142dd
10014426  mov     eax, dword ptr [esp + 0x24]
1001442a  cmp     dword ptr [esp + 0x10], eax
1001442e  jg      0x10014239
10014434  mov     ecx, dword ptr [0x10194708]
1001443a  mov     edx, dword ptr [esp + 0x10]
1001443e  test    edx, edx
10014440  jle     0x10014651
10014446  mov     eax, dword ptr [0x101943a4]
1001444b  imul    eax, edx
1001444e  add     ecx, eax
10014450  or      eax, 0xffffffff
10014453  mov     dword ptr [0x10194708], ecx
10014459  or      ch, 1
1001445c  sar     ecx, 8
1001445f  xor     edx, edx
10014461  div     ecx
10014463  mov     edx, dword ptr [0x101943a8]
10014469  mov     ecx, dword ptr [0x10194710]
1001446f  imul    edx, dword ptr [esp + 0x10]
10014474  add     ecx, edx
10014476  mov     edx, dword ptr [esp + 0x10]
1001447a  mov     dword ptr [0x10194710], ecx
10014480  sar     ecx, 0x10
10014483  mov     edx, dword ptr [edx*4 + 0x101944f4]
1001448a  mov     dword ptr [esp + 0x68], edx
1001448e  shr     eax, 2
10014491  imul    ecx, eax
10014494  mov     dword ptr [0x10194704], ecx
1001449a  sub     ecx, edi
1001449c  sar     ecx, 0xc
1001449f  imul    ecx, edx
100144a2  mov     edx, dword ptr [0x101943ac]
100144a8  imul    edx, dword ptr [esp + 0x10]
100144ad  sar     ecx, 4
100144b0  mov     dword ptr [esp + 0x2c], ecx
100144b4  mov     ecx, dword ptr [0x10194714]
100144ba  add     ecx, edx
100144bc  mov     edx, dword ptr [esp + 0x68]
100144c0  mov     dword ptr [0x10194714], ecx
100144c6  sar     ecx, 0x10
100144c9  imul    ecx, eax
100144cc  sar     eax, 4
100144cf  imul    eax, dword ptr [esp + 0x40]
100144d4  mov     dword ptr [0x1019470c], ecx
100144da  sub     ecx, ebx
100144dc  sub     eax, ebp
100144de  sar     ecx, 0xc
100144e1  sar     eax, 0xc
100144e4  imul    ecx, edx
100144e7  imul    eax, edx
100144ea  sar     ecx, 4
100144ed  sar     eax, 4
100144f0  mov     dword ptr [esp + 0x34], eax
100144f4  mov     eax, dword ptr [esp + 0x10]
100144f8  mov     dword ptr [esp + 0x30], ecx
100144fc  test    eax, eax
100144fe  jle     0x10014651
10014504  mov     dword ptr [esp + 0x3c], eax
10014508  mov     eax, dword ptr [esp + 0x28]
1001450c  mov     ecx, dword ptr [esp + 0x48]
10014510  sar     ebp, 0x10
10014513  mov     word ptr [eax], bp
10014516  add     eax, 2
10014519  mov     dword ptr [esp + 0x28], eax
1001451d  mov     eax, dword ptr [esp + 0x44]
10014521  sar     ebx, 0x10
10014524  and     ebx, eax
10014526  mov     eax, dword ptr [esp + 0x4c]
1001452a  shl     ebx, cl
1001452c  mov     ecx, dword ptr [esp + 0x50]
10014530  xor     edx, edx
10014532  sar     edi, 0x10
10014535  and     edi, eax
10014537  xor     eax, eax
10014539  add     ebx, edi
1001453b  mov     dx, word ptr [esi]
1001453e  mov     ebp, edx
10014540  mov     edi, 0x10
10014545  mov     ax, word ptr [ecx + ebx*2]
10014549  add     esi, 2
1001454c  mov     ecx, eax
1001454e  mov     ebx, eax
10014550  shr     ecx, 0xc
10014553  imul    ecx, dword ptr [0x10194304]
1001455a  shr     ebx, 8
1001455d  and     ebx, 0xf
10014560  imul    ebx, dword ptr [0x10194310]
10014567  shr     ecx, 4
1001456a  sar     ebp, 8
1001456d  sub     edi, ecx
1001456f  and     ebp, 0xf8
10014575  mov     dword ptr [esp + 0x40], edi
10014579  imul    ebp, edi
1001457c  shr     ebx, 0x13
1001457f  mov     edi, eax
10014581  imul    ebx, ecx
10014584  shr     edi, 4
10014587  and     edi, 0xf
1001458a  and     eax, 0xf
1001458d  imul    edi, dword ptr [0x1019430c]
10014594  imul    eax, dword ptr [0x10194308]
1001459b  add     ebx, ebp
1001459d  mov     ebp, edx
1001459f  sar     ebp, 3
100145a2  shr     edi, 0x13
100145a5  and     ebp, 0xfc
100145ab  imul    edi, ecx
100145ae  imul    ebp, dword ptr [esp + 0x40]
100145b3  and     edx, 0x1f
100145b6  add     edi, ebp
100145b8  shr     eax, 0x13
100145bb  shl     edx, 3
100145be  imul    eax, ecx
100145c1  imul    edx, dword ptr [esp + 0x40]
100145c6  shl     ebx, 4
100145c9  and     ebx, 0xf81f
100145cf  add     eax, edx
100145d1  mov     edx, dword ptr [esp + 0x2c]
100145d5  mov     ecx, dword ptr [esp + 0x30]
100145d9  sar     edi, 1
100145db  or      ebx, edi
100145dd  mov     edi, dword ptr [esp + 0x18]
100145e1  and     ebx, 0xffe0
100145e7  add     edi, edx
100145e9  mov     edx, dword ptr [esp + 0x54]
100145ed  mov     dword ptr [esp + 0x18], edi
100145f1  sar     eax, 7
100145f4  or      ebx, eax
100145f6  mov     word ptr [esi - 2], bx
100145fa  mov     eax, dword ptr [0x10194310]
100145ff  mov     ebx, dword ptr [esp + 0x1c]
10014603  mov     ebp, dword ptr [0x1019430c]
10014609  add     eax, edx
1001460b  add     ebx, ecx
1001460d  mov     dword ptr [0x10194310], eax
10014612  mov     eax, dword ptr [esp + 0x58]
10014616  add     ebp, eax
10014618  mov     dword ptr [esp + 0x1c], ebx
1001461c  mov     dword ptr [0x1019430c], ebp
10014622  mov     ecx, dword ptr [esp + 0x5c]
10014626  mov     edx, dword ptr [0x10194308]
1001462c  mov     ebp, dword ptr [esp + 0x20]
10014630  mov     eax, dword ptr [esp + 0x3c]
10014634  add     edx, ecx
10014636  mov     ecx, dword ptr [esp + 0x34]
1001463a  add     ebp, ecx
1001463c  dec     eax
1001463d  mov     dword ptr [0x10194308], edx
10014643  mov     dword ptr [esp + 0x20], ebp
10014647  mov     dword ptr [esp + 0x3c], eax
1001464b  jne     0x10014508
10014651  pop     edi
10014652  pop     esi
10014653  pop     ebp
10014654  pop     ebx
10014655  add     esp, 0x5c
10014658  ret     

; ---- Rop30_555  0x10014660, 1446 bytes
10014660  sub     esp, 0x5c
10014663  mov     ecx, dword ptr [0x10194384]
10014669  mov     edx, dword ptr [0x101944b4]
1001466f  mov     dword ptr [esp + 8], ecx
10014673  mov     ecx, dword ptr [0x101944b8]
10014679  mov     eax, dword ptr [0x10194380]
1001467e  mov     dword ptr [esp + 0x34], ecx
10014682  mov     ecx, dword ptr [0x101944ac]
10014688  mov     dword ptr [esp + 0x3c], edx
1001468c  mov     edx, dword ptr [0x101944a0]
10014692  mov     dword ptr [esp + 0x38], ecx
10014696  mov     ecx, dword ptr [0x101943b0]
1001469c  mov     dword ptr [esp + 0x40], edx
100146a0  mov     edx, dword ptr [0x101943c0]
100146a6  mov     dword ptr [esp + 0x44], ecx
100146aa  mov     ecx, dword ptr [0x101943b8]
100146b0  push    ebx
100146b1  mov     dword ptr [esp + 0x50], ecx
100146b5  mov     ecx, dword ptr [0x10194388]
100146bb  push    ebp
100146bc  mov     ebp, dword ptr [0x101944e4]
100146c2  mov     dword ptr [esp + 0x1c], eax
100146c6  mov     eax, dword ptr [0x101944b0]
100146cb  mov     dword ptr [esp + 0x2c], edx
100146cf  mov     edx, dword ptr [0x101943b4]
100146d5  push    esi
100146d6  push    edi
100146d7  mov     edi, dword ptr [0x1019449c]
100146dd  mov     dword ptr [esp + 0x10], eax
100146e1  test    ecx, ecx
100146e3  mov     dword ptr [esp + 0x58], edx
100146e7  je      0x1001472a
100146e9  mov     edx, dword ptr [0x101943a8]
100146ef  mov     ecx, dword ptr [0x101943ac]
100146f5  mov     esi, dword ptr [0x10194710]
100146fb  mov     ebx, dword ptr [0x10194714]
10014701  mov     dword ptr [esp + 0x28], edx
10014705  mov     edx, dword ptr [0x10194708]
1001470b  mov     dword ptr [esp + 0x2c], ecx
1001470f  mov     ecx, dword ptr [0x101943a4]
10014715  mov     dword ptr [esp + 0x1c], esi
10014719  mov     dword ptr [esp + 0x20], ebx
1001471d  mov     dword ptr [esp + 0x14], edx
10014721  mov     dword ptr [esp + 0x30], ecx
10014725  jmp     0x10014a94
1001472a  mov     ecx, dword ptr [0x10194708]
10014730  or      eax, 0xffffffff
10014733  mov     esi, ecx
10014735  xor     edx, edx
10014737  or      esi, 0x100
1001473d  mov     ebx, dword ptr [0x10194714]
10014743  sar     esi, 8
10014746  div     esi
10014748  mov     esi, dword ptr [0x10194710]
1001474e  mov     edx, dword ptr [esp + 0x10]
10014752  sar     esi, 0x10
10014755  sar     ebx, 0x10
10014758  shr     eax, 2
1001475b  imul    esi, eax
1001475e  imul    ebx, eax
10014761  sar     eax, 4
10014764  imul    eax, dword ptr [esp + 0x34]
10014769  mov     dword ptr [esp + 0x14], eax
1001476d  mov     eax, dword ptr [esp + 0x24]
10014771  cmp     edx, eax
10014773  mov     dword ptr [0x10194704], esi
10014779  mov     dword ptr [0x1019470c], ebx
1001477f  mov     dword ptr [esp + 0x1c], esi
10014783  mov     dword ptr [esp + 0x20], ebx
10014787  jle     0x100149d1
1001478d  mov     ecx, dword ptr [esp + 0x18]
10014791  mov     eax, dword ptr [0x101943a8]
10014796  mov     edx, dword ptr [0x101943a4]
1001479c  shl     eax, cl
1001479e  shl     edx, cl
100147a0  mov     dword ptr [esp + 0x64], eax
100147a4  mov     eax, dword ptr [0x101943ac]
100147a9  shl     eax, cl
100147ab  mov     dword ptr [esp + 0x60], edx
100147af  mov     dword ptr [esp + 0x68], eax
100147b3  jmp     0x100147b9
100147b5  mov     edx, dword ptr [esp + 0x60]
100147b9  mov     eax, dword ptr [0x10194708]
100147be  add     eax, edx
100147c0  xor     edx, edx
100147c2  mov     ecx, eax
100147c4  mov     dword ptr [0x10194708], eax
100147c9  or      ch, 1
100147cc  or      eax, 0xffffffff
100147cf  sar     ecx, 8
100147d2  div     ecx
100147d4  mov     edx, dword ptr [esp + 0x24]
100147d8  mov     ecx, dword ptr [esp + 0x10]
100147dc  sub     ecx, edx
100147de  mov     edx, dword ptr [0x10194710]
100147e4  mov     dword ptr [esp + 0x10], ecx
100147e8  mov     ecx, dword ptr [esp + 0x64]
100147ec  add     edx, ecx
100147ee  mov     ecx, dword ptr [esp + 0x18]
100147f2  mov     dword ptr [0x10194710], edx
100147f8  sar     edx, 0x10
100147fb  shr     eax, 2
100147fe  imul    edx, eax
10014801  mov     dword ptr [0x10194704], edx
10014807  sub     edx, esi
10014809  sar     edx, cl
1001480b  mov     ecx, dword ptr [esp + 0x68]
1001480f  mov     dword ptr [esp + 0x28], edx
10014813  mov     edx, dword ptr [0x10194714]
10014819  add     edx, ecx
1001481b  mov     ecx, dword ptr [esp + 0x18]
1001481f  mov     dword ptr [0x10194714], edx
10014825  sar     edx, 0x10
10014828  imul    edx, eax
1001482b  sar     eax, 4
1001482e  imul    eax, dword ptr [esp + 0x34]
10014833  mov     dword ptr [0x1019470c], edx
10014839  sub     edx, ebx
1001483b  sar     edx, cl
1001483d  mov     dword ptr [esp + 0x2c], edx
10014841  mov     edx, dword ptr [esp + 0x14]
10014845  sub     eax, edx
10014847  sar     eax, cl
10014849  mov     dword ptr [esp + 0x30], eax
1001484d  mov     eax, dword ptr [esp + 0x24]
10014851  test    eax, eax
10014853  jle     0x100149bd
10014859  mov     dword ptr [esp + 0x40], eax
1001485d  xor     eax, eax
1001485f  mov     ax, word ptr [ebp]
10014863  sar     edx, 0x10
10014866  cmp     eax, edx
10014868  jle     0x1001494e
1001486e  mov     eax, dword ptr [esp + 0x44]
10014872  mov     ecx, dword ptr [esp + 0x48]
10014876  sar     ebx, 0x10
10014879  and     ebx, eax
1001487b  mov     eax, dword ptr [esp + 0x4c]
1001487f  shl     ebx, cl
10014881  mov     ecx, dword ptr [esp + 0x50]
10014885  xor     edx, edx
10014887  sar     esi, 0x10
1001488a  and     esi, eax
1001488c  xor     eax, eax
1001488e  add     ebx, esi
10014890  mov     dx, word ptr [edi]
10014893  add     ebp, 2
10014896  mov     esi, 0x10
1001489b  mov     ax, word ptr [ecx + ebx*2]
1001489f  mov     dword ptr [esp + 0x38], ebp
100148a3  mov     ecx, eax
100148a5  mov     ebx, eax
100148a7  shr     ecx, 0xc
100148aa  imul    ecx, dword ptr [0x10194304]
100148b1  shr     ebx, 8
100148b4  and     ebx, 0xf
100148b7  mov     ebp, edx
100148b9  imul    ebx, dword ptr [0x10194310]
100148c0  shr     ecx, 4
100148c3  sar     ebp, 7
100148c6  sub     esi, ecx
100148c8  and     ebp, 0xf8
100148ce  mov     dword ptr [esp + 0x3c], esi
100148d2  imul    ebp, esi
100148d5  shr     ebx, 0x13
100148d8  mov     esi, eax
100148da  imul    ebx, ecx
100148dd  shr     esi, 4
100148e0  and     esi, 0xf
100148e3  and     eax, 0xf
100148e6  imul    esi, dword ptr [0x1019430c]
100148ed  imul    eax, dword ptr [0x10194308]
100148f4  add     ebx, ebp
100148f6  mov     ebp, edx
100148f8  sar     ebp, 2
100148fb  shr     esi, 0x13
100148fe  and     ebp, 0xf8
10014904  imul    esi, ecx
10014907  imul    ebp, dword ptr [esp + 0x3c]
1001490c  and     edx, 0x1f
1001490f  add     esi, ebp
10014911  shr     eax, 0x13
10014914  shl     edx, 3
10014917  imul    eax, ecx
1001491a  imul    edx, dword ptr [esp + 0x3c]
1001491f  shl     ebx, 3
10014922  and     ebx, 0xfc1f
10014928  mov     ebp, dword ptr [esp + 0x38]
1001492c  sar     esi, 2
1001492f  or      ebx, esi
10014931  mov     esi, dword ptr [esp + 0x1c]
10014935  add     eax, edx
10014937  and     ebx, 0xffe0
1001493d  sar     eax, 7
10014940  or      ebx, eax
10014942  mov     word ptr [edi], bx
10014945  mov     ebx, dword ptr [esp + 0x20]
10014949  add     edi, 2
1001494c  jmp     0x10014954
1001494e  add     ebp, 2
10014951  add     edi, 2
10014954  mov     edx, dword ptr [esp + 0x28]
10014958  mov     eax, dword ptr [0x10194310]
1001495d  mov     ecx, dword ptr [esp + 0x2c]
10014961  add     esi, edx
10014963  mov     edx, dword ptr [esp + 0x54]
10014967  add     ebx, ecx
10014969  mov     ecx, dword ptr [0x1019430c]
1001496f  add     eax, edx
10014971  mov     edx, dword ptr [0x10194308]
10014977  mov     dword ptr [0x10194310], eax
1001497c  mov     eax, dword ptr [esp + 0x58]
10014980  mov     dword ptr [esp + 0x1c], esi
10014984  add     ecx, eax
10014986  mov     eax, dword ptr [esp + 0x40]
1001498a  mov     dword ptr [0x1019430c], ecx
10014990  mov     ecx, dword ptr [esp + 0x5c]
10014994  add     edx, ecx
10014996  mov     ecx, dword ptr [esp + 0x30]
1001499a  mov     dword ptr [0x10194308], edx
100149a0  mov     edx, dword ptr [esp + 0x14]
100149a4  add     edx, ecx
100149a6  dec     eax
100149a7  mov     dword ptr [esp + 0x20], ebx
100149ab  mov     dword ptr [esp + 0x14], edx
100149af  mov     dword ptr [esp + 0x40], eax
100149b3  jne     0x1001485d
100149b9  mov     eax, dword ptr [esp + 0x24]
100149bd  cmp     dword ptr [esp + 0x10], eax
100149c1  jg      0x100147b5
100149c7  mov     ecx, dword ptr [0x10194708]
100149cd  mov     edx, dword ptr [esp + 0x10]
100149d1  test    edx, edx
100149d3  jle     0x10014bfe
100149d9  mov     eax, dword ptr [0x101943a4]
100149de  imul    eax, edx
100149e1  add     ecx, eax
100149e3  or      eax, 0xffffffff
100149e6  mov     dword ptr [0x10194708], ecx
100149ec  or      ch, 1
100149ef  sar     ecx, 8
100149f2  xor     edx, edx
100149f4  div     ecx
100149f6  mov     edx, dword ptr [0x101943a8]
100149fc  mov     ecx, dword ptr [0x10194710]
10014a02  imul    edx, dword ptr [esp + 0x10]
10014a07  add     ecx, edx
10014a09  mov     edx, dword ptr [esp + 0x10]
10014a0d  mov     dword ptr [0x10194710], ecx
10014a13  sar     ecx, 0x10
10014a16  shr     eax, 2
10014a19  imul    ecx, eax
10014a1c  mov     dword ptr [0x10194704], ecx
10014a22  sub     ecx, esi
10014a24  sar     ecx, 0xc
10014a27  imul    ecx, dword ptr [edx*4 + 0x101944f4]
10014a2f  mov     edx, dword ptr [0x101943ac]
10014a35  imul    edx, dword ptr [esp + 0x10]
10014a3a  sar     ecx, 4
10014a3d  mov     dword ptr [esp + 0x28], ecx
10014a41  mov     ecx, dword ptr [0x10194714]
10014a47  add     ecx, edx
10014a49  mov     edx, dword ptr [esp + 0x10]
10014a4d  mov     dword ptr [0x10194714], ecx
10014a53  sar     ecx, 0x10
10014a56  imul    ecx, eax
10014a59  mov     edx, dword ptr [edx*4 + 0x101944f4]
10014a60  mov     dword ptr [0x1019470c], ecx
10014a66  sub     ecx, ebx
10014a68  sar     ecx, 0xc
10014a6b  imul    ecx, edx
10014a6e  sar     eax, 4
10014a71  imul    eax, dword ptr [esp + 0x34]
10014a76  sar     ecx, 4
10014a79  mov     dword ptr [esp + 0x2c], ecx
10014a7d  mov     ecx, dword ptr [esp + 0x14]
10014a81  sub     eax, ecx
10014a83  sar     eax, 0xc
10014a86  imul    eax, edx
10014a89  sar     eax, 4
10014a8c  mov     dword ptr [esp + 0x30], eax
10014a90  mov     eax, dword ptr [esp + 0x10]
10014a94  test    eax, eax
10014a96  jle     0x10014bfe
10014a9c  mov     dword ptr [esp + 0x3c], eax
10014aa0  mov     eax, dword ptr [esp + 0x14]
10014aa4  xor     ecx, ecx
10014aa6  mov     cx, word ptr [ebp]
10014aaa  sar     eax, 0x10
10014aad  cmp     ecx, eax
10014aaf  jle     0x10014b95
10014ab5  mov     eax, dword ptr [esp + 0x44]
10014ab9  mov     ecx, dword ptr [esp + 0x48]
10014abd  sar     ebx, 0x10
10014ac0  and     ebx, eax
10014ac2  mov     eax, dword ptr [esp + 0x4c]
10014ac6  shl     ebx, cl
10014ac8  mov     ecx, dword ptr [esp + 0x50]
10014acc  xor     edx, edx
10014ace  sar     esi, 0x10
10014ad1  and     esi, eax
10014ad3  xor     eax, eax
10014ad5  add     ebx, esi
10014ad7  mov     dx, word ptr [edi]
10014ada  add     ebp, 2
10014add  mov     esi, 0x10
10014ae2  mov     ax, word ptr [ecx + ebx*2]
10014ae6  mov     dword ptr [esp + 0x38], ebp
10014aea  mov     ecx, eax
10014aec  mov     ebx, eax
10014aee  shr     ecx, 0xc
10014af1  imul    ecx, dword ptr [0x10194304]
10014af8  shr     ebx, 8
10014afb  and     ebx, 0xf
10014afe  mov     ebp, edx
10014b00  imul    ebx, dword ptr [0x10194310]
10014b07  shr     ecx, 4
10014b0a  sar     ebp, 7
10014b0d  sub     esi, ecx
10014b0f  and     ebp, 0xf8
10014b15  mov     dword ptr [esp + 0x40], esi
10014b19  imul    ebp, esi
10014b1c  shr     ebx, 0x13
10014b1f  mov     esi, eax
10014b21  imul    ebx, ecx
10014b24  shr     esi, 4
10014b27  and     esi, 0xf
10014b2a  and     eax, 0xf
10014b2d  imul    esi, dword ptr [0x1019430c]
10014b34  imul    eax, dword ptr [0x10194308]
10014b3b  add     ebx, ebp
10014b3d  mov     ebp, edx
10014b3f  sar     ebp, 2
10014b42  shr     esi, 0x13
10014b45  and     ebp, 0xf8
10014b4b  imul    esi, ecx
10014b4e  imul    ebp, dword ptr [esp + 0x40]
10014b53  and     edx, 0x1f
10014b56  add     esi, ebp
10014b58  shr     eax, 0x13
10014b5b  shl     edx, 3
10014b5e  imul    eax, ecx
10014b61  imul    edx, dword ptr [esp + 0x40]
10014b66  shl     ebx, 3
10014b69  and     ebx, 0xfc1f
10014b6f  mov     ebp, dword ptr [esp + 0x38]
10014b73  sar     esi, 2
10014b76  or      ebx, esi
10014b78  mov     esi, dword ptr [esp + 0x1c]
10014b7c  add     eax, edx
10014b7e  and     ebx, 0xffe0
10014b84  sar     eax, 7
10014b87  or      ebx, eax
10014b89  mov     word ptr [edi], bx
10014b8c  mov     ebx, dword ptr [esp + 0x20]
10014b90  add     edi, 2
10014b93  jmp     0x10014b9b
10014b95  add     ebp, 2
10014b98  add     edi, 2
10014b9b  mov     edx, dword ptr [esp + 0x28]
10014b9f  mov     eax, dword ptr [0x10194310]
10014ba4  mov     ecx, dword ptr [esp + 0x2c]
10014ba8  add     esi, edx
10014baa  mov     edx, dword ptr [esp + 0x54]
10014bae  add     ebx, ecx
10014bb0  mov     ecx, dword ptr [0x1019430c]
10014bb6  add     eax, edx
10014bb8  mov     dword ptr [0x10194310], eax
10014bbd  mov     eax, dword ptr [esp + 0x58]
10014bc1  add     ecx, eax
10014bc3  mov     eax, dword ptr [0x10194308]
10014bc8  mov     edx, dword ptr [esp + 0x30]
10014bcc  mov     dword ptr [0x1019430c], ecx
10014bd2  mov     ecx, dword ptr [esp + 0x5c]
10014bd6  mov     dword ptr [esp + 0x1c], esi
10014bda  add     eax, ecx
10014bdc  mov     ecx, dword ptr [esp + 0x3c]
10014be0  mov     dword ptr [0x10194308], eax
10014be5  mov     eax, dword ptr [esp + 0x14]
10014be9  add     eax, edx
10014beb  dec     ecx
10014bec  mov     dword ptr [esp + 0x20], ebx
10014bf0  mov     dword ptr [esp + 0x14], eax
10014bf4  mov     dword ptr [esp + 0x3c], ecx
10014bf8  jne     0x10014aa4
10014bfe  pop     edi
10014bff  pop     esi
10014c00  pop     ebp
10014c01  pop     ebx
10014c02  add     esp, 0x5c
10014c05  ret     

; ---- Rop30_565  0x10014c10, 1444 bytes
10014c10  sub     esp, 0x5c
10014c13  mov     ecx, dword ptr [0x10194384]
10014c19  mov     edx, dword ptr [0x101944b4]
10014c1f  mov     dword ptr [esp + 8], ecx
10014c23  mov     ecx, dword ptr [0x101944b8]
10014c29  mov     eax, dword ptr [0x10194380]
10014c2e  mov     dword ptr [esp + 0x34], ecx
10014c32  mov     ecx, dword ptr [0x101944ac]
10014c38  mov     dword ptr [esp + 0x3c], edx
10014c3c  mov     edx, dword ptr [0x101944a0]
10014c42  mov     dword ptr [esp + 0x38], ecx
10014c46  mov     ecx, dword ptr [0x101943b0]
10014c4c  mov     dword ptr [esp + 0x40], edx
10014c50  mov     edx, dword ptr [0x101943c0]
10014c56  mov     dword ptr [esp + 0x44], ecx
10014c5a  mov     ecx, dword ptr [0x101943b8]
10014c60  push    ebx
10014c61  mov     dword ptr [esp + 0x50], ecx
10014c65  mov     ecx, dword ptr [0x10194388]
10014c6b  push    ebp
10014c6c  mov     ebp, dword ptr [0x101944e4]
10014c72  mov     dword ptr [esp + 0x1c], eax
10014c76  mov     eax, dword ptr [0x101944b0]
10014c7b  mov     dword ptr [esp + 0x2c], edx
10014c7f  mov     edx, dword ptr [0x101943b4]
10014c85  push    esi
10014c86  push    edi
10014c87  mov     edi, dword ptr [0x1019449c]
10014c8d  mov     dword ptr [esp + 0x10], eax
10014c91  test    ecx, ecx
10014c93  mov     dword ptr [esp + 0x58], edx
10014c97  je      0x10014cda
10014c99  mov     edx, dword ptr [0x101943a8]
10014c9f  mov     ecx, dword ptr [0x101943ac]
10014ca5  mov     esi, dword ptr [0x10194710]
10014cab  mov     ebx, dword ptr [0x10194714]
10014cb1  mov     dword ptr [esp + 0x28], edx
10014cb5  mov     edx, dword ptr [0x10194708]
10014cbb  mov     dword ptr [esp + 0x2c], ecx
10014cbf  mov     ecx, dword ptr [0x101943a4]
10014cc5  mov     dword ptr [esp + 0x1c], esi
10014cc9  mov     dword ptr [esp + 0x20], ebx
10014ccd  mov     dword ptr [esp + 0x14], edx
10014cd1  mov     dword ptr [esp + 0x30], ecx
10014cd5  jmp     0x10015043
10014cda  mov     ecx, dword ptr [0x10194708]
10014ce0  or      eax, 0xffffffff
10014ce3  mov     esi, ecx
10014ce5  xor     edx, edx
10014ce7  or      esi, 0x100
10014ced  mov     ebx, dword ptr [0x10194714]
10014cf3  sar     esi, 8
10014cf6  div     esi
10014cf8  mov     esi, dword ptr [0x10194710]
10014cfe  mov     edx, dword ptr [esp + 0x10]
10014d02  sar     esi, 0x10
10014d05  sar     ebx, 0x10
10014d08  shr     eax, 2
10014d0b  imul    esi, eax
10014d0e  imul    ebx, eax
10014d11  sar     eax, 4
10014d14  imul    eax, dword ptr [esp + 0x34]
10014d19  mov     dword ptr [esp + 0x14], eax
10014d1d  mov     eax, dword ptr [esp + 0x24]
10014d21  cmp     edx, eax
10014d23  mov     dword ptr [0x10194704], esi
10014d29  mov     dword ptr [0x1019470c], ebx
10014d2f  mov     dword ptr [esp + 0x1c], esi
10014d33  mov     dword ptr [esp + 0x20], ebx
10014d37  jle     0x10014f80
10014d3d  mov     ecx, dword ptr [esp + 0x18]
10014d41  mov     eax, dword ptr [0x101943a8]
10014d46  mov     edx, dword ptr [0x101943a4]
10014d4c  shl     eax, cl
10014d4e  shl     edx, cl
10014d50  mov     dword ptr [esp + 0x64], eax
10014d54  mov     eax, dword ptr [0x101943ac]
10014d59  shl     eax, cl
10014d5b  mov     dword ptr [esp + 0x60], edx
10014d5f  mov     dword ptr [esp + 0x68], eax
10014d63  jmp     0x10014d69
10014d65  mov     edx, dword ptr [esp + 0x60]
10014d69  mov     eax, dword ptr [0x10194708]
10014d6e  add     eax, edx
10014d70  xor     edx, edx
10014d72  mov     ecx, eax
10014d74  mov     dword ptr [0x10194708], eax
10014d79  or      ch, 1
10014d7c  or      eax, 0xffffffff
10014d7f  sar     ecx, 8
10014d82  div     ecx
10014d84  mov     edx, dword ptr [esp + 0x24]
10014d88  mov     ecx, dword ptr [esp + 0x10]
10014d8c  sub     ecx, edx
10014d8e  mov     edx, dword ptr [0x10194710]
10014d94  mov     dword ptr [esp + 0x10], ecx
10014d98  mov     ecx, dword ptr [esp + 0x64]
10014d9c  add     edx, ecx
10014d9e  mov     ecx, dword ptr [esp + 0x18]
10014da2  mov     dword ptr [0x10194710], edx
10014da8  sar     edx, 0x10
10014dab  shr     eax, 2
10014dae  imul    edx, eax
10014db1  mov     dword ptr [0x10194704], edx
10014db7  sub     edx, esi
10014db9  sar     edx, cl
10014dbb  mov     ecx, dword ptr [esp + 0x68]
10014dbf  mov     dword ptr [esp + 0x28], edx
10014dc3  mov     edx, dword ptr [0x10194714]
10014dc9  add     edx, ecx
10014dcb  mov     ecx, dword ptr [esp + 0x18]
10014dcf  mov     dword ptr [0x10194714], edx
10014dd5  sar     edx, 0x10
10014dd8  imul    edx, eax
10014ddb  sar     eax, 4
10014dde  imul    eax, dword ptr [esp + 0x34]
10014de3  mov     dword ptr [0x1019470c], edx
10014de9  sub     edx, ebx
10014deb  sar     edx, cl
10014ded  mov     dword ptr [esp + 0x2c], edx
10014df1  mov     edx, dword ptr [esp + 0x14]
10014df5  sub     eax, edx
10014df7  sar     eax, cl
10014df9  mov     dword ptr [esp + 0x30], eax
10014dfd  mov     eax, dword ptr [esp + 0x24]
10014e01  test    eax, eax
10014e03  jle     0x10014f6c
10014e09  mov     dword ptr [esp + 0x40], eax
10014e0d  xor     eax, eax
10014e0f  mov     ax, word ptr [ebp]
10014e13  sar     edx, 0x10
10014e16  cmp     eax, edx
10014e18  jle     0x10014efd
10014e1e  mov     eax, dword ptr [esp + 0x44]
10014e22  mov     ecx, dword ptr [esp + 0x48]
10014e26  sar     ebx, 0x10
10014e29  and     ebx, eax
10014e2b  mov     eax, dword ptr [esp + 0x4c]
10014e2f  shl     ebx, cl
10014e31  mov     ecx, dword ptr [esp + 0x50]
10014e35  xor     edx, edx
10014e37  sar     esi, 0x10
10014e3a  and     esi, eax
10014e3c  xor     eax, eax
10014e3e  add     ebx, esi
10014e40  mov     dx, word ptr [edi]
10014e43  add     ebp, 2
10014e46  mov     esi, 0x10
10014e4b  mov     ax, word ptr [ecx + ebx*2]
10014e4f  mov     dword ptr [esp + 0x38], ebp
10014e53  mov     ecx, eax
10014e55  mov     ebx, eax
10014e57  shr     ecx, 0xc
10014e5a  imul    ecx, dword ptr [0x10194304]
10014e61  shr     ebx, 8
10014e64  and     ebx, 0xf
10014e67  mov     ebp, edx
10014e69  imul    ebx, dword ptr [0x10194310]
10014e70  shr     ecx, 4
10014e73  sar     ebp, 8
10014e76  sub     esi, ecx
10014e78  and     ebp, 0xf8
10014e7e  mov     dword ptr [esp + 0x3c], esi
10014e82  imul    ebp, esi
10014e85  shr     ebx, 0x13
10014e88  mov     esi, eax
10014e8a  imul    ebx, ecx
10014e8d  shr     esi, 4
10014e90  and     esi, 0xf
10014e93  and     eax, 0xf
10014e96  imul    esi, dword ptr [0x1019430c]
10014e9d  imul    eax, dword ptr [0x10194308]
10014ea4  add     ebx, ebp
10014ea6  mov     ebp, edx
10014ea8  sar     ebp, 3
10014eab  shr     esi, 0x13
10014eae  and     ebp, 0xfc
10014eb4  imul    esi, ecx
10014eb7  imul    ebp, dword ptr [esp + 0x3c]
10014ebc  and     edx, 0x1f
10014ebf  add     esi, ebp
10014ec1  shr     eax, 0x13
10014ec4  shl     edx, 3
10014ec7  imul    eax, ecx
10014eca  imul    edx, dword ptr [esp + 0x3c]
10014ecf  shl     ebx, 4
10014ed2  and     ebx, 0xf81f
10014ed8  mov     ebp, dword ptr [esp + 0x38]
10014edc  sar     esi, 1
10014ede  or      ebx, esi
10014ee0  mov     esi, dword ptr [esp + 0x1c]
10014ee4  add     eax, edx
10014ee6  and     ebx, 0xffe0
10014eec  sar     eax, 7
10014eef  or      ebx, eax
10014ef1  mov     word ptr [edi], bx
10014ef4  mov     ebx, dword ptr [esp + 0x20]
10014ef8  add     edi, 2
10014efb  jmp     0x10014f03
10014efd  add     ebp, 2
10014f00  add     edi, 2
10014f03  mov     edx, dword ptr [esp + 0x28]
10014f07  mov     eax, dword ptr [0x10194310]
10014f0c  mov     ecx, dword ptr [esp + 0x2c]
10014f10  add     esi, edx
10014f12  mov     edx, dword ptr [esp + 0x54]
10014f16  add     ebx, ecx
10014f18  mov     ecx, dword ptr [0x1019430c]
10014f1e  add     eax, edx
10014f20  mov     edx, dword ptr [0x10194308]
10014f26  mov     dword ptr [0x10194310], eax
10014f2b  mov     eax, dword ptr [esp + 0x58]
10014f2f  mov     dword ptr [esp + 0x1c], esi
10014f33  add     ecx, eax
10014f35  mov     eax, dword ptr [esp + 0x40]
10014f39  mov     dword ptr [0x1019430c], ecx
10014f3f  mov     ecx, dword ptr [esp + 0x5c]
10014f43  add     edx, ecx
10014f45  mov     ecx, dword ptr [esp + 0x30]
10014f49  mov     dword ptr [0x10194308], edx
10014f4f  mov     edx, dword ptr [esp + 0x14]
10014f53  add     edx, ecx
10014f55  dec     eax
10014f56  mov     dword ptr [esp + 0x20], ebx
10014f5a  mov     dword ptr [esp + 0x14], edx
10014f5e  mov     dword ptr [esp + 0x40], eax
10014f62  jne     0x10014e0d
10014f68  mov     eax, dword ptr [esp + 0x24]
10014f6c  cmp     dword ptr [esp + 0x10], eax
10014f70  jg      0x10014d65
10014f76  mov     ecx, dword ptr [0x10194708]
10014f7c  mov     edx, dword ptr [esp + 0x10]
10014f80  test    edx, edx
10014f82  jle     0x100151ac
10014f88  mov     eax, dword ptr [0x101943a4]
10014f8d  imul    eax, edx
10014f90  add     ecx, eax
10014f92  or      eax, 0xffffffff
10014f95  mov     dword ptr [0x10194708], ecx
10014f9b  or      ch, 1
10014f9e  sar     ecx, 8
10014fa1  xor     edx, edx
10014fa3  div     ecx
10014fa5  mov     edx, dword ptr [0x101943a8]
10014fab  mov     ecx, dword ptr [0x10194710]
10014fb1  imul    edx, dword ptr [esp + 0x10]
10014fb6  add     ecx, edx
10014fb8  mov     edx, dword ptr [esp + 0x10]
10014fbc  mov     dword ptr [0x10194710], ecx
10014fc2  sar     ecx, 0x10
10014fc5  shr     eax, 2
10014fc8  imul    ecx, eax
10014fcb  mov     dword ptr [0x10194704], ecx
10014fd1  sub     ecx, esi
10014fd3  sar     ecx, 0xc
10014fd6  imul    ecx, dword ptr [edx*4 + 0x101944f4]
10014fde  mov     edx, dword ptr [0x101943ac]
10014fe4  imul    edx, dword ptr [esp + 0x10]
10014fe9  sar     ecx, 4
10014fec  mov     dword ptr [esp + 0x28], ecx
10014ff0  mov     ecx, dword ptr [0x10194714]
10014ff6  add     ecx, edx
10014ff8  mov     edx, dword ptr [esp + 0x10]
10014ffc  mov     dword ptr [0x10194714], ecx
10015002  sar     ecx, 0x10
10015005  imul    ecx, eax
10015008  mov     edx, dword ptr [edx*4 + 0x101944f4]
1001500f  mov     dword ptr [0x1019470c], ecx
10015015  sub     ecx, ebx
10015017  sar     ecx, 0xc
1001501a  imul    ecx, edx
1001501d  sar     eax, 4
10015020  imul    eax, dword ptr [esp + 0x34]
10015025  sar     ecx, 4
10015028  mov     dword ptr [esp + 0x2c], ecx
1001502c  mov     ecx, dword ptr [esp + 0x14]
10015030  sub     eax, ecx
10015032  sar     eax, 0xc
10015035  imul    eax, edx
10015038  sar     eax, 4
1001503b  mov     dword ptr [esp + 0x30], eax
1001503f  mov     eax, dword ptr [esp + 0x10]
10015043  test    eax, eax
10015045  jle     0x100151ac
1001504b  mov     dword ptr [esp + 0x3c], eax
1001504f  mov     eax, dword ptr [esp + 0x14]
10015053  xor     ecx, ecx
10015055  mov     cx, word ptr [ebp]
10015059  sar     eax, 0x10
1001505c  cmp     ecx, eax
1001505e  jle     0x10015143
10015064  mov     eax, dword ptr [esp + 0x44]
10015068  mov     ecx, dword ptr [esp + 0x48]
1001506c  sar     ebx, 0x10
1001506f  and     ebx, eax
10015071  mov     eax, dword ptr [esp + 0x4c]
10015075  shl     ebx, cl
10015077  mov     ecx, dword ptr [esp + 0x50]
1001507b  xor     edx, edx
1001507d  sar     esi, 0x10
10015080  and     esi, eax
10015082  xor     eax, eax
10015084  add     ebx, esi
10015086  mov     dx, word ptr [edi]
10015089  add     ebp, 2
1001508c  mov     esi, 0x10
10015091  mov     ax, word ptr [ecx + ebx*2]
10015095  mov     dword ptr [esp + 0x38], ebp
10015099  mov     ecx, eax
1001509b  mov     ebx, eax
1001509d  shr     ecx, 0xc
100150a0  imul    ecx, dword ptr [0x10194304]
100150a7  shr     ebx, 8
100150aa  and     ebx, 0xf
100150ad  mov     ebp, edx
100150af  imul    ebx, dword ptr [0x10194310]
100150b6  shr     ecx, 4
100150b9  sar     ebp, 8
100150bc  sub     esi, ecx
100150be  and     ebp, 0xf8
100150c4  mov     dword ptr [esp + 0x40], esi
100150c8  imul    ebp, esi
100150cb  shr     ebx, 0x13
100150ce  mov     esi, eax
100150d0  imul    ebx, ecx
100150d3  shr     esi, 4
100150d6  and     esi, 0xf
100150d9  and     eax, 0xf
100150dc  imul    esi, dword ptr [0x1019430c]
100150e3  imul    eax, dword ptr [0x10194308]
100150ea  add     ebx, ebp
100150ec  mov     ebp, edx
100150ee  sar     ebp, 3
100150f1  shr     esi, 0x13
100150f4  and     ebp, 0xfc
100150fa  imul    esi, ecx
100150fd  imul    ebp, dword ptr [esp + 0x40]
10015102  and     edx, 0x1f
10015105  add     esi, ebp
10015107  shr     eax, 0x13
1001510a  shl     edx, 3
1001510d  imul    eax, ecx
10015110  imul    edx, dword ptr [esp + 0x40]
10015115  shl     ebx, 4
10015118  and     ebx, 0xf81f
1001511e  mov     ebp, dword ptr [esp + 0x38]
10015122  sar     esi, 1
10015124  or      ebx, esi
10015126  mov     esi, dword ptr [esp + 0x1c]
1001512a  add     eax, edx
1001512c  and     ebx, 0xffe0
10015132  sar     eax, 7
10015135  or      ebx, eax
10015137  mov     word ptr [edi], bx
1001513a  mov     ebx, dword ptr [esp + 0x20]
1001513e  add     edi, 2
10015141  jmp     0x10015149
10015143  add     ebp, 2
10015146  add     edi, 2
10015149  mov     edx, dword ptr [esp + 0x28]
1001514d  mov     eax, dword ptr [0x10194310]
10015152  mov     ecx, dword ptr [esp + 0x2c]
10015156  add     esi, edx
10015158  mov     edx, dword ptr [esp + 0x54]
1001515c  add     ebx, ecx
1001515e  mov     ecx, dword ptr [0x1019430c]
10015164  add     eax, edx
10015166  mov     dword ptr [0x10194310], eax
1001516b  mov     eax, dword ptr [esp + 0x58]
1001516f  add     ecx, eax
10015171  mov     eax, dword ptr [0x10194308]
10015176  mov     edx, dword ptr [esp + 0x30]
1001517a  mov     dword ptr [0x1019430c], ecx
10015180  mov     ecx, dword ptr [esp + 0x5c]
10015184  mov     dword ptr [esp + 0x1c], esi
10015188  add     eax, ecx
1001518a  mov     ecx, dword ptr [esp + 0x3c]
1001518e  mov     dword ptr [0x10194308], eax
10015193  mov     eax, dword ptr [esp + 0x14]
10015197  add     eax, edx
10015199  dec     ecx
1001519a  mov     dword ptr [esp + 0x20], ebx
1001519e  mov     dword ptr [esp + 0x14], eax
100151a2  mov     dword ptr [esp + 0x3c], ecx
100151a6  jne     0x10015053
100151ac  pop     edi
100151ad  pop     esi
100151ae  pop     ebp
100151af  pop     ebx
100151b0  add     esp, 0x5c
100151b3  ret     

; ---- Rop31_555  0x100151c0, 1448 bytes
100151c0  sub     esp, 0x5c
100151c3  mov     ecx, dword ptr [0x10194384]
100151c9  mov     edx, dword ptr [0x101944b4]
100151cf  mov     dword ptr [esp + 8], ecx
100151d3  mov     ecx, dword ptr [0x101944b8]
100151d9  mov     eax, dword ptr [0x10194380]
100151de  mov     dword ptr [esp + 0x34], ecx
100151e2  mov     ecx, dword ptr [0x101944ac]
100151e8  mov     dword ptr [esp + 0x3c], edx
100151ec  mov     edx, dword ptr [0x101944a0]
100151f2  mov     dword ptr [esp + 0x38], ecx
100151f6  mov     ecx, dword ptr [0x101943b0]
100151fc  mov     dword ptr [esp + 0x40], edx
10015200  mov     edx, dword ptr [0x101943c0]
10015206  mov     dword ptr [esp + 0x44], ecx
1001520a  mov     ecx, dword ptr [0x101943b8]
10015210  push    ebx
10015211  mov     dword ptr [esp + 0x50], ecx
10015215  mov     ecx, dword ptr [0x10194388]
1001521b  push    ebp
1001521c  mov     dword ptr [esp + 0x1c], eax
10015220  mov     eax, dword ptr [0x101944b0]
10015225  mov     dword ptr [esp + 0x2c], edx
10015229  mov     edx, dword ptr [0x101943b4]
1001522f  push    esi
10015230  mov     esi, dword ptr [0x101944e4]
10015236  push    edi
10015237  mov     edi, dword ptr [0x1019449c]
1001523d  mov     dword ptr [esp + 0x10], eax
10015241  test    ecx, ecx
10015243  mov     dword ptr [esp + 0x58], edx
10015247  je      0x1001528a
10015249  mov     edx, dword ptr [0x101943a8]
1001524f  mov     ecx, dword ptr [0x101943ac]
10015255  mov     ebx, dword ptr [0x10194710]
1001525b  mov     ebp, dword ptr [0x10194714]
10015261  mov     dword ptr [esp + 0x28], edx
10015265  mov     edx, dword ptr [0x10194708]
1001526b  mov     dword ptr [esp + 0x2c], ecx
1001526f  mov     ecx, dword ptr [0x101943a4]
10015275  mov     dword ptr [esp + 0x1c], ebx
10015279  mov     dword ptr [esp + 0x20], ebp
1001527d  mov     dword ptr [esp + 0x14], edx
10015281  mov     dword ptr [esp + 0x30], ecx
10015285  jmp     0x100155f4
1001528a  mov     ecx, dword ptr [0x10194708]
10015290  or      eax, 0xffffffff
10015293  mov     ebx, ecx
10015295  xor     edx, edx
10015297  or      bh, 1
1001529a  mov     ebp, dword ptr [0x10194714]
100152a0  sar     ebx, 8
100152a3  div     ebx
100152a5  mov     ebx, dword ptr [0x10194710]
100152ab  mov     edx, dword ptr [esp + 0x10]
100152af  sar     ebx, 0x10
100152b2  sar     ebp, 0x10
100152b5  shr     eax, 2
100152b8  imul    ebx, eax
100152bb  imul    ebp, eax
100152be  sar     eax, 4
100152c1  imul    eax, dword ptr [esp + 0x34]
100152c6  mov     dword ptr [esp + 0x14], eax
100152ca  mov     eax, dword ptr [esp + 0x24]
100152ce  cmp     edx, eax
100152d0  mov     dword ptr [0x10194704], ebx
100152d6  mov     dword ptr [0x1019470c], ebp
100152dc  mov     dword ptr [esp + 0x1c], ebx
100152e0  mov     dword ptr [esp + 0x20], ebp
100152e4  jle     0x10015532
100152ea  mov     ecx, dword ptr [esp + 0x18]
100152ee  mov     eax, dword ptr [0x101943a8]
100152f3  mov     edx, dword ptr [0x101943a4]
100152f9  shl     eax, cl
100152fb  shl     edx, cl
100152fd  mov     dword ptr [esp + 0x64], eax
10015301  mov     eax, dword ptr [0x101943ac]
10015306  shl     eax, cl
10015308  mov     dword ptr [esp + 0x60], edx
1001530c  mov     dword ptr [esp + 0x68], eax
10015310  jmp     0x10015316
10015312  mov     edx, dword ptr [esp + 0x60]
10015316  mov     eax, dword ptr [0x10194708]
1001531b  add     eax, edx
1001531d  xor     edx, edx
1001531f  mov     ecx, eax
10015321  mov     dword ptr [0x10194708], eax
10015326  or      ch, 1
10015329  or      eax, 0xffffffff
1001532c  sar     ecx, 8
1001532f  div     ecx
10015331  mov     edx, dword ptr [esp + 0x24]
10015335  mov     ecx, dword ptr [esp + 0x10]
10015339  sub     ecx, edx
1001533b  mov     edx, dword ptr [0x10194710]
10015341  mov     dword ptr [esp + 0x10], ecx
10015345  mov     ecx, dword ptr [esp + 0x64]
10015349  add     edx, ecx
1001534b  mov     ecx, dword ptr [esp + 0x18]
1001534f  mov     dword ptr [0x10194710], edx
10015355  sar     edx, 0x10
10015358  shr     eax, 2
1001535b  imul    edx, eax
1001535e  mov     dword ptr [0x10194704], edx
10015364  sub     edx, ebx
10015366  sar     edx, cl
10015368  mov     ecx, dword ptr [esp + 0x68]
1001536c  mov     dword ptr [esp + 0x28], edx
10015370  mov     edx, dword ptr [0x10194714]
10015376  add     edx, ecx
10015378  mov     ecx, dword ptr [esp + 0x18]
1001537c  mov     dword ptr [0x10194714], edx
10015382  sar     edx, 0x10
10015385  imul    edx, eax
10015388  sar     eax, 4
1001538b  imul    eax, dword ptr [esp + 0x34]
10015390  mov     dword ptr [0x1019470c], edx
10015396  sub     edx, ebp
10015398  sar     edx, cl
1001539a  mov     dword ptr [esp + 0x2c], edx
1001539e  mov     edx, dword ptr [esp + 0x14]
100153a2  sub     eax, edx
100153a4  sar     eax, cl
100153a6  mov     dword ptr [esp + 0x30], eax
100153aa  mov     eax, dword ptr [esp + 0x24]
100153ae  test    eax, eax
100153b0  jle     0x1001551e
100153b6  mov     dword ptr [esp + 0x40], eax
100153ba  mov     eax, edx
100153bc  xor     ecx, ecx
100153be  mov     cx, word ptr [esi]
100153c1  sar     eax, 0x10
100153c4  cmp     ecx, eax
100153c6  jle     0x100154af
100153cc  mov     ecx, dword ptr [esp + 0x44]
100153d0  mov     word ptr [esi], ax
100153d3  sar     ebp, 0x10
100153d6  and     ebp, ecx
100153d8  mov     ecx, dword ptr [esp + 0x48]
100153dc  shl     ebp, cl
100153de  mov     ecx, dword ptr [esp + 0x4c]
100153e2  xor     eax, eax
100153e4  sar     ebx, 0x10
100153e7  and     ebx, ecx
100153e9  mov     ecx, dword ptr [esp + 0x50]
100153ed  add     ebp, ebx
100153ef  xor     edx, edx
100153f1  mov     dx, word ptr [edi]
100153f4  add     esi, 2
100153f7  mov     ax, word ptr [ecx + ebp*2]
100153fb  mov     ebp, edx
100153fd  mov     ecx, eax
100153ff  mov     ebx, eax
10015401  shr     ecx, 0xc
10015404  imul    ecx, dword ptr [0x10194304]
1001540b  shr     ebx, 8
1001540e  and     ebx, 0xf
10015411  mov     dword ptr [esp + 0x38], esi
10015415  imul    ebx, dword ptr [0x10194310]
1001541c  shr     ecx, 4
1001541f  mov     esi, 0x10
10015424  sar     ebp, 7
10015427  sub     esi, ecx
10015429  and     ebp, 0xf8
1001542f  mov     dword ptr [esp + 0x3c], esi
10015433  imul    ebp, esi
10015436  shr     ebx, 0x13
10015439  mov     esi, eax
1001543b  imul    ebx, ecx
1001543e  shr     esi, 4
10015441  and     esi, 0xf
10015444  and     eax, 0xf
10015447  imul    esi, dword ptr [0x1019430c]
1001544e  imul    eax, dword ptr [0x10194308]
10015455  add     ebx, ebp
10015457  mov     ebp, edx
10015459  sar     ebp, 2
1001545c  shr     esi, 0x13
1001545f  and     ebp, 0xf8
10015465  imul    esi, ecx
10015468  imul    ebp, dword ptr [esp + 0x3c]
1001546d  and     edx, 0x1f
10015470  add     esi, ebp
10015472  shr     eax, 0x13
10015475  shl     edx, 3
10015478  imul    eax, ecx
1001547b  imul    edx, dword ptr [esp + 0x3c]
10015480  shl     ebx, 3
10015483  and     ebx, 0xfc1f
10015489  mov     ebp, dword ptr [esp + 0x20]
1001548d  sar     esi, 2
10015490  or      ebx, esi
10015492  mov     esi, dword ptr [esp + 0x38]
10015496  add     eax, edx
10015498  and     ebx, 0xffe0
1001549e  sar     eax, 7
100154a1  or      ebx, eax
100154a3  mov     word ptr [edi], bx
100154a6  mov     ebx, dword ptr [esp + 0x1c]
100154aa  add     edi, 2
100154ad  jmp     0x100154b5
100154af  add     esi, 2
100154b2  add     edi, 2
100154b5  mov     edx, dword ptr [esp + 0x28]
100154b9  mov     eax, dword ptr [0x10194310]
100154be  mov     ecx, dword ptr [esp + 0x2c]
100154c2  add     ebx, edx
100154c4  mov     edx, dword ptr [esp + 0x54]
100154c8  add     ebp, ecx
100154ca  mov     ecx, dword ptr [0x1019430c]
100154d0  add     eax, edx
100154d2  mov     edx, dword ptr [0x10194308]
100154d8  mov     dword ptr [0x10194310], eax
100154dd  mov     eax, dword ptr [esp + 0x58]
100154e1  mov     dword ptr [esp + 0x1c], ebx
100154e5  add     ecx, eax
100154e7  mov     eax, dword ptr [esp + 0x40]
100154eb  mov     dword ptr [0x1019430c], ecx
100154f1  mov     ecx, dword ptr [esp + 0x5c]
100154f5  add     edx, ecx
100154f7  mov     ecx, dword ptr [esp + 0x30]
100154fb  mov     dword ptr [0x10194308], edx
10015501  mov     edx, dword ptr [esp + 0x14]
10015505  add     edx, ecx
10015507  dec     eax
10015508  mov     dword ptr [esp + 0x20], ebp
1001550c  mov     dword ptr [esp + 0x14], edx
10015510  mov     dword ptr [esp + 0x40], eax
10015514  jne     0x100153ba
1001551a  mov     eax, dword ptr [esp + 0x24]
1001551e  cmp     dword ptr [esp + 0x10], eax
10015522  jg      0x10015312
10015528  mov     ecx, dword ptr [0x10194708]
1001552e  mov     edx, dword ptr [esp + 0x10]
10015532  test    edx, edx
10015534  jle     0x10015760
1001553a  mov     eax, dword ptr [0x101943a4]
1001553f  imul    eax, edx
10015542  add     ecx, eax
10015544  or      eax, 0xffffffff
10015547  mov     dword ptr [0x10194708], ecx
1001554d  or      ch, 1
10015550  sar     ecx, 8
10015553  xor     edx, edx
10015555  div     ecx
10015557  mov     edx, dword ptr [0x101943a8]
1001555d  mov     ecx, dword ptr [0x10194710]
10015563  imul    edx, dword ptr [esp + 0x10]
10015568  add     ecx, edx
1001556a  mov     edx, dword ptr [esp + 0x10]
1001556e  mov     dword ptr [0x10194710], ecx
10015574  sar     ecx, 0x10
10015577  mov     edx, dword ptr [edx*4 + 0x101944f4]
1001557e  mov     dword ptr [esp + 0x68], edx
10015582  shr     eax, 2
10015585  imul    ecx, eax
10015588  mov     dword ptr [0x10194704], ecx
1001558e  sub     ecx, ebx
10015590  sar     ecx, 0xc
10015593  imul    ecx, edx
10015596  mov     edx, dword ptr [0x101943ac]
1001559c  imul    edx, dword ptr [esp + 0x10]
100155a1  sar     ecx, 4
100155a4  mov     dword ptr [esp + 0x28], ecx
100155a8  mov     ecx, dword ptr [0x10194714]
100155ae  add     ecx, edx
100155b0  mov     edx, dword ptr [esp + 0x68]
100155b4  mov     dword ptr [0x10194714], ecx
100155ba  sar     ecx, 0x10
100155bd  imul    ecx, eax
100155c0  mov     dword ptr [0x1019470c], ecx
100155c6  sub     ecx, ebp
100155c8  sar     ecx, 0xc
100155cb  imul    ecx, edx
100155ce  sar     eax, 4
100155d1  imul    eax, dword ptr [esp + 0x34]
100155d6  sar     ecx, 4
100155d9  mov     dword ptr [esp + 0x2c], ecx
100155dd  mov     ecx, dword ptr [esp + 0x14]
100155e1  sub     eax, ecx
100155e3  sar     eax, 0xc
100155e6  imul    eax, edx
100155e9  sar     eax, 4
100155ec  mov     dword ptr [esp + 0x30], eax
100155f0  mov     eax, dword ptr [esp + 0x10]
100155f4  test    eax, eax
100155f6  jle     0x10015760
100155fc  mov     dword ptr [esp + 0x3c], eax
10015600  mov     eax, dword ptr [esp + 0x14]
10015604  xor     ecx, ecx
10015606  mov     cx, word ptr [esi]
10015609  sar     eax, 0x10
1001560c  cmp     ecx, eax
1001560e  jle     0x100156f7
10015614  mov     ecx, dword ptr [esp + 0x44]
10015618  mov     word ptr [esi], ax
1001561b  sar     ebp, 0x10
1001561e  and     ebp, ecx
10015620  mov     ecx, dword ptr [esp + 0x48]
10015624  shl     ebp, cl
10015626  mov     ecx, dword ptr [esp + 0x4c]
1001562a  xor     eax, eax
1001562c  sar     ebx, 0x10
1001562f  and     ebx, ecx
10015631  mov     ecx, dword ptr [esp + 0x50]
10015635  add     ebp, ebx
10015637  xor     edx, edx
10015639  mov     dx, word ptr [edi]
1001563c  add     esi, 2
1001563f  mov     ax, word ptr [ecx + ebp*2]
10015643  mov     ebp, edx
10015645  mov     ecx, eax
10015647  mov     ebx, eax
10015649  shr     ecx, 0xc
1001564c  imul    ecx, dword ptr [0x10194304]
10015653  shr     ebx, 8
10015656  and     ebx, 0xf
10015659  mov     dword ptr [esp + 0x38], esi
1001565d  imul    ebx, dword ptr [0x10194310]
10015664  shr     ecx, 4
10015667  mov     esi, 0x10
1001566c  sar     ebp, 7
1001566f  sub     esi, ecx
10015671  and     ebp, 0xf8
10015677  mov     dword ptr [esp + 0x40], esi
1001567b  imul    ebp, esi
1001567e  shr     ebx, 0x13
10015681  mov     esi, eax
10015683  imul    ebx, ecx
10015686  shr     esi, 4
10015689  and     esi, 0xf
1001568c  and     eax, 0xf
1001568f  imul    esi, dword ptr [0x1019430c]
10015696  imul    eax, dword ptr [0x10194308]
1001569d  add     ebx, ebp
1001569f  mov     ebp, edx
100156a1  sar     ebp, 2
100156a4  shr     esi, 0x13
100156a7  and     ebp, 0xf8
100156ad  imul    esi, ecx
100156b0  imul    ebp, dword ptr [esp + 0x40]
100156b5  and     edx, 0x1f
100156b8  add     esi, ebp
100156ba  shr     eax, 0x13
100156bd  shl     edx, 3
100156c0  imul    eax, ecx
100156c3  imul    edx, dword ptr [esp + 0x40]
100156c8  shl     ebx, 3
100156cb  and     ebx, 0xfc1f
100156d1  mov     ebp, dword ptr [esp + 0x20]
100156d5  sar     esi, 2
100156d8  or      ebx, esi
100156da  mov     esi, dword ptr [esp + 0x38]
100156de  add     eax, edx
100156e0  and     ebx, 0xffe0
100156e6  sar     eax, 7
100156e9  or      ebx, eax
100156eb  mov     word ptr [edi], bx
100156ee  mov     ebx, dword ptr [esp + 0x1c]
100156f2  add     edi, 2
100156f5  jmp     0x100156fd
100156f7  add     esi, 2
100156fa  add     edi, 2
100156fd  mov     edx, dword ptr [esp + 0x28]
10015701  mov     eax, dword ptr [0x10194310]
10015706  mov     ecx, dword ptr [esp + 0x2c]
1001570a  add     ebx, edx
1001570c  mov     edx, dword ptr [esp + 0x54]
10015710  add     ebp, ecx
10015712  mov     ecx, dword ptr [0x1019430c]
10015718  add     eax, edx
1001571a  mov     dword ptr [0x10194310], eax
1001571f  mov     eax, dword ptr [esp + 0x58]
10015723  add     ecx, eax
10015725  mov     eax, dword ptr [0x10194308]
1001572a  mov     edx, dword ptr [esp + 0x30]
1001572e  mov     dword ptr [0x1019430c], ecx
10015734  mov     ecx, dword ptr [esp + 0x5c]
10015738  mov     dword ptr [esp + 0x1c], ebx
1001573c  add     eax, ecx
1001573e  mov     ecx, dword ptr [esp + 0x3c]
10015742  mov     dword ptr [0x10194308], eax
10015747  mov     eax, dword ptr [esp + 0x14]
1001574b  add     eax, edx
1001574d  dec     ecx
1001574e  mov     dword ptr [esp + 0x20], ebp
10015752  mov     dword ptr [esp + 0x14], eax
10015756  mov     dword ptr [esp + 0x3c], ecx
1001575a  jne     0x10015604
10015760  pop     edi
10015761  pop     esi
10015762  pop     ebp
10015763  pop     ebx
10015764  add     esp, 0x5c
10015767  ret     

; ---- Rop31_565  0x10015770, 1446 bytes
10015770  sub     esp, 0x5c
10015773  mov     ecx, dword ptr [0x10194384]
10015779  mov     edx, dword ptr [0x101944b4]
1001577f  mov     dword ptr [esp + 8], ecx
10015783  mov     ecx, dword ptr [0x101944b8]
10015789  mov     eax, dword ptr [0x10194380]
1001578e  mov     dword ptr [esp + 0x34], ecx
10015792  mov     ecx, dword ptr [0x101944ac]
10015798  mov     dword ptr [esp + 0x3c], edx
1001579c  mov     edx, dword ptr [0x101944a0]
100157a2  mov     dword ptr [esp + 0x38], ecx
100157a6  mov     ecx, dword ptr [0x101943b0]
100157ac  mov     dword ptr [esp + 0x40], edx
100157b0  mov     edx, dword ptr [0x101943c0]
100157b6  mov     dword ptr [esp + 0x44], ecx
100157ba  mov     ecx, dword ptr [0x101943b8]
100157c0  push    ebx
100157c1  mov     dword ptr [esp + 0x50], ecx
100157c5  mov     ecx, dword ptr [0x10194388]
100157cb  push    ebp
100157cc  mov     dword ptr [esp + 0x1c], eax
100157d0  mov     eax, dword ptr [0x101944b0]
100157d5  mov     dword ptr [esp + 0x2c], edx
100157d9  mov     edx, dword ptr [0x101943b4]
100157df  push    esi
100157e0  mov     esi, dword ptr [0x101944e4]
100157e6  push    edi
100157e7  mov     edi, dword ptr [0x1019449c]
100157ed  mov     dword ptr [esp + 0x10], eax
100157f1  test    ecx, ecx
100157f3  mov     dword ptr [esp + 0x58], edx
100157f7  je      0x1001583a
100157f9  mov     edx, dword ptr [0x101943a8]
100157ff  mov     ecx, dword ptr [0x101943ac]
10015805  mov     ebx, dword ptr [0x10194710]
1001580b  mov     ebp, dword ptr [0x10194714]
10015811  mov     dword ptr [esp + 0x28], edx
10015815  mov     edx, dword ptr [0x10194708]
1001581b  mov     dword ptr [esp + 0x2c], ecx
1001581f  mov     ecx, dword ptr [0x101943a4]
10015825  mov     dword ptr [esp + 0x1c], ebx
10015829  mov     dword ptr [esp + 0x20], ebp
1001582d  mov     dword ptr [esp + 0x14], edx
10015831  mov     dword ptr [esp + 0x30], ecx
10015835  jmp     0x10015ba3
1001583a  mov     ecx, dword ptr [0x10194708]
10015840  or      eax, 0xffffffff
10015843  mov     ebx, ecx
10015845  xor     edx, edx
10015847  or      bh, 1
1001584a  mov     ebp, dword ptr [0x10194714]
10015850  sar     ebx, 8
10015853  div     ebx
10015855  mov     ebx, dword ptr [0x10194710]
1001585b  mov     edx, dword ptr [esp + 0x10]
1001585f  sar     ebx, 0x10
10015862  sar     ebp, 0x10
10015865  shr     eax, 2
10015868  imul    ebx, eax
1001586b  imul    ebp, eax
1001586e  sar     eax, 4
10015871  imul    eax, dword ptr [esp + 0x34]
10015876  mov     dword ptr [esp + 0x14], eax
1001587a  mov     eax, dword ptr [esp + 0x24]
1001587e  cmp     edx, eax
10015880  mov     dword ptr [0x10194704], ebx
10015886  mov     dword ptr [0x1019470c], ebp
1001588c  mov     dword ptr [esp + 0x1c], ebx
10015890  mov     dword ptr [esp + 0x20], ebp
10015894  jle     0x10015ae1
1001589a  mov     ecx, dword ptr [esp + 0x18]
1001589e  mov     eax, dword ptr [0x101943a8]
100158a3  mov     edx, dword ptr [0x101943a4]
100158a9  shl     eax, cl
100158ab  shl     edx, cl
100158ad  mov     dword ptr [esp + 0x64], eax
100158b1  mov     eax, dword ptr [0x101943ac]
100158b6  shl     eax, cl
100158b8  mov     dword ptr [esp + 0x60], edx
100158bc  mov     dword ptr [esp + 0x68], eax
100158c0  jmp     0x100158c6
100158c2  mov     edx, dword ptr [esp + 0x60]
100158c6  mov     eax, dword ptr [0x10194708]
100158cb  add     eax, edx
100158cd  xor     edx, edx
100158cf  mov     ecx, eax
100158d1  mov     dword ptr [0x10194708], eax
100158d6  or      ch, 1
100158d9  or      eax, 0xffffffff
100158dc  sar     ecx, 8
100158df  div     ecx
100158e1  mov     edx, dword ptr [esp + 0x24]
100158e5  mov     ecx, dword ptr [esp + 0x10]
100158e9  sub     ecx, edx
100158eb  mov     edx, dword ptr [0x10194710]
100158f1  mov     dword ptr [esp + 0x10], ecx
100158f5  mov     ecx, dword ptr [esp + 0x64]
100158f9  add     edx, ecx
100158fb  mov     ecx, dword ptr [esp + 0x18]
100158ff  mov     dword ptr [0x10194710], edx
10015905  sar     edx, 0x10
10015908  shr     eax, 2
1001590b  imul    edx, eax
1001590e  mov     dword ptr [0x10194704], edx
10015914  sub     edx, ebx
10015916  sar     edx, cl
10015918  mov     ecx, dword ptr [esp + 0x68]
1001591c  mov     dword ptr [esp + 0x28], edx
10015920  mov     edx, dword ptr [0x10194714]
10015926  add     edx, ecx
10015928  mov     ecx, dword ptr [esp + 0x18]
1001592c  mov     dword ptr [0x10194714], edx
10015932  sar     edx, 0x10
10015935  imul    edx, eax
10015938  sar     eax, 4
1001593b  imul    eax, dword ptr [esp + 0x34]
10015940  mov     dword ptr [0x1019470c], edx
10015946  sub     edx, ebp
10015948  sar     edx, cl
1001594a  mov     dword ptr [esp + 0x2c], edx
1001594e  mov     edx, dword ptr [esp + 0x14]
10015952  sub     eax, edx
10015954  sar     eax, cl
10015956  mov     dword ptr [esp + 0x30], eax
1001595a  mov     eax, dword ptr [esp + 0x24]
1001595e  test    eax, eax
10015960  jle     0x10015acd
10015966  mov     dword ptr [esp + 0x40], eax
1001596a  mov     eax, edx
1001596c  xor     ecx, ecx
1001596e  mov     cx, word ptr [esi]
10015971  sar     eax, 0x10
10015974  cmp     ecx, eax
10015976  jle     0x10015a5e
1001597c  mov     ecx, dword ptr [esp + 0x44]
10015980  mov     word ptr [esi], ax
10015983  sar     ebp, 0x10
10015986  and     ebp, ecx
10015988  mov     ecx, dword ptr [esp + 0x48]
1001598c  shl     ebp, cl
1001598e  mov     ecx, dword ptr [esp + 0x4c]
10015992  xor     eax, eax
10015994  sar     ebx, 0x10
10015997  and     ebx, ecx
10015999  mov     ecx, dword ptr [esp + 0x50]
1001599d  add     ebp, ebx
1001599f  xor     edx, edx
100159a1  mov     dx, word ptr [edi]
100159a4  add     esi, 2
100159a7  mov     ax, word ptr [ecx + ebp*2]
100159ab  mov     ebp, edx
100159ad  mov     ecx, eax
100159af  mov     ebx, eax
100159b1  shr     ecx, 0xc
100159b4  imul    ecx, dword ptr [0x10194304]
100159bb  shr     ebx, 8
100159be  and     ebx, 0xf
100159c1  mov     dword ptr [esp + 0x38], esi
100159c5  imul    ebx, dword ptr [0x10194310]
100159cc  shr     ecx, 4
100159cf  mov     esi, 0x10
100159d4  sar     ebp, 8
100159d7  sub     esi, ecx
100159d9  and     ebp, 0xf8
100159df  mov     dword ptr [esp + 0x3c], esi
100159e3  imul    ebp, esi
100159e6  shr     ebx, 0x13
100159e9  mov     esi, eax
100159eb  imul    ebx, ecx
100159ee  shr     esi, 4
100159f1  and     esi, 0xf
100159f4  and     eax, 0xf
100159f7  imul    esi, dword ptr [0x1019430c]
100159fe  imul    eax, dword ptr [0x10194308]
10015a05  add     ebx, ebp
10015a07  mov     ebp, edx
10015a09  sar     ebp, 3
10015a0c  shr     esi, 0x13
10015a0f  and     ebp, 0xfc
10015a15  imul    esi, ecx
10015a18  imul    ebp, dword ptr [esp + 0x3c]
10015a1d  and     edx, 0x1f
10015a20  add     esi, ebp
10015a22  shr     eax, 0x13
10015a25  shl     edx, 3
10015a28  imul    eax, ecx
10015a2b  imul    edx, dword ptr [esp + 0x3c]
10015a30  shl     ebx, 4
10015a33  and     ebx, 0xf81f
10015a39  mov     ebp, dword ptr [esp + 0x20]
10015a3d  sar     esi, 1
10015a3f  or      ebx, esi
10015a41  mov     esi, dword ptr [esp + 0x38]
10015a45  add     eax, edx
10015a47  and     ebx, 0xffe0
10015a4d  sar     eax, 7
10015a50  or      ebx, eax
10015a52  mov     word ptr [edi], bx
10015a55  mov     ebx, dword ptr [esp + 0x1c]
10015a59  add     edi, 2
10015a5c  jmp     0x10015a64
10015a5e  add     esi, 2
10015a61  add     edi, 2
10015a64  mov     edx, dword ptr [esp + 0x28]
10015a68  mov     eax, dword ptr [0x10194310]
10015a6d  mov     ecx, dword ptr [esp + 0x2c]
10015a71  add     ebx, edx
10015a73  mov     edx, dword ptr [esp + 0x54]
10015a77  add     ebp, ecx
10015a79  mov     ecx, dword ptr [0x1019430c]
10015a7f  add     eax, edx
10015a81  mov     edx, dword ptr [0x10194308]
10015a87  mov     dword ptr [0x10194310], eax
10015a8c  mov     eax, dword ptr [esp + 0x58]
10015a90  mov     dword ptr [esp + 0x1c], ebx
10015a94  add     ecx, eax
10015a96  mov     eax, dword ptr [esp + 0x40]
10015a9a  mov     dword ptr [0x1019430c], ecx
10015aa0  mov     ecx, dword ptr [esp + 0x5c]
10015aa4  add     edx, ecx
10015aa6  mov     ecx, dword ptr [esp + 0x30]
10015aaa  mov     dword ptr [0x10194308], edx
10015ab0  mov     edx, dword ptr [esp + 0x14]
10015ab4  add     edx, ecx
10015ab6  dec     eax
10015ab7  mov     dword ptr [esp + 0x20], ebp
10015abb  mov     dword ptr [esp + 0x14], edx
10015abf  mov     dword ptr [esp + 0x40], eax
10015ac3  jne     0x1001596a
10015ac9  mov     eax, dword ptr [esp + 0x24]
10015acd  cmp     dword ptr [esp + 0x10], eax
10015ad1  jg      0x100158c2
10015ad7  mov     ecx, dword ptr [0x10194708]
10015add  mov     edx, dword ptr [esp + 0x10]
10015ae1  test    edx, edx
10015ae3  jle     0x10015d0e
10015ae9  mov     eax, dword ptr [0x101943a4]
10015aee  imul    eax, edx
10015af1  add     ecx, eax
10015af3  or      eax, 0xffffffff
10015af6  mov     dword ptr [0x10194708], ecx
10015afc  or      ch, 1
10015aff  sar     ecx, 8
10015b02  xor     edx, edx
10015b04  div     ecx
10015b06  mov     edx, dword ptr [0x101943a8]
10015b0c  mov     ecx, dword ptr [0x10194710]
10015b12  imul    edx, dword ptr [esp + 0x10]
10015b17  add     ecx, edx
10015b19  mov     edx, dword ptr [esp + 0x10]
10015b1d  mov     dword ptr [0x10194710], ecx
10015b23  sar     ecx, 0x10
10015b26  mov     edx, dword ptr [edx*4 + 0x101944f4]
10015b2d  mov     dword ptr [esp + 0x68], edx
10015b31  shr     eax, 2
10015b34  imul    ecx, eax
10015b37  mov     dword ptr [0x10194704], ecx
10015b3d  sub     ecx, ebx
10015b3f  sar     ecx, 0xc
10015b42  imul    ecx, edx
10015b45  mov     edx, dword ptr [0x101943ac]
10015b4b  imul    edx, dword ptr [esp + 0x10]
10015b50  sar     ecx, 4
10015b53  mov     dword ptr [esp + 0x28], ecx
10015b57  mov     ecx, dword ptr [0x10194714]
10015b5d  add     ecx, edx
10015b5f  mov     edx, dword ptr [esp + 0x68]
10015b63  mov     dword ptr [0x10194714], ecx
10015b69  sar     ecx, 0x10
10015b6c  imul    ecx, eax
10015b6f  mov     dword ptr [0x1019470c], ecx
10015b75  sub     ecx, ebp
10015b77  sar     ecx, 0xc
10015b7a  imul    ecx, edx
10015b7d  sar     eax, 4
10015b80  imul    eax, dword ptr [esp + 0x34]
10015b85  sar     ecx, 4
10015b88  mov     dword ptr [esp + 0x2c], ecx
10015b8c  mov     ecx, dword ptr [esp + 0x14]
10015b90  sub     eax, ecx
10015b92  sar     eax, 0xc
10015b95  imul    eax, edx
10015b98  sar     eax, 4
10015b9b  mov     dword ptr [esp + 0x30], eax
10015b9f  mov     eax, dword ptr [esp + 0x10]
10015ba3  test    eax, eax
10015ba5  jle     0x10015d0e
10015bab  mov     dword ptr [esp + 0x3c], eax
10015baf  mov     eax, dword ptr [esp + 0x14]
10015bb3  xor     ecx, ecx
10015bb5  mov     cx, word ptr [esi]
10015bb8  sar     eax, 0x10
10015bbb  cmp     ecx, eax
10015bbd  jle     0x10015ca5
10015bc3  mov     ecx, dword ptr [esp + 0x44]
10015bc7  mov     word ptr [esi], ax
10015bca  sar     ebp, 0x10
10015bcd  and     ebp, ecx
10015bcf  mov     ecx, dword ptr [esp + 0x48]
10015bd3  shl     ebp, cl
10015bd5  mov     ecx, dword ptr [esp + 0x4c]
10015bd9  xor     eax, eax
10015bdb  sar     ebx, 0x10
10015bde  and     ebx, ecx
10015be0  mov     ecx, dword ptr [esp + 0x50]
10015be4  add     ebp, ebx
10015be6  xor     edx, edx
10015be8  mov     dx, word ptr [edi]
10015beb  add     esi, 2
10015bee  mov     ax, word ptr [ecx + ebp*2]
10015bf2  mov     ebp, edx
10015bf4  mov     ecx, eax
10015bf6  mov     ebx, eax
10015bf8  shr     ecx, 0xc
10015bfb  imul    ecx, dword ptr [0x10194304]
10015c02  shr     ebx, 8
10015c05  and     ebx, 0xf
10015c08  mov     dword ptr [esp + 0x38], esi
10015c0c  imul    ebx, dword ptr [0x10194310]
10015c13  shr     ecx, 4
10015c16  mov     esi, 0x10
10015c1b  sar     ebp, 8
10015c1e  sub     esi, ecx
10015c20  and     ebp, 0xf8
10015c26  mov     dword ptr [esp + 0x40], esi
10015c2a  imul    ebp, esi
10015c2d  shr     ebx, 0x13
10015c30  mov     esi, eax
10015c32  imul    ebx, ecx
10015c35  shr     esi, 4
10015c38  and     esi, 0xf
10015c3b  and     eax, 0xf
10015c3e  imul    esi, dword ptr [0x1019430c]
10015c45  imul    eax, dword ptr [0x10194308]
10015c4c  add     ebx, ebp
10015c4e  mov     ebp, edx
10015c50  sar     ebp, 3
10015c53  shr     esi, 0x13
10015c56  and     ebp, 0xfc
10015c5c  imul    esi, ecx
10015c5f  imul    ebp, dword ptr [esp + 0x40]
10015c64  and     edx, 0x1f
10015c67  add     esi, ebp
10015c69  shr     eax, 0x13
10015c6c  shl     edx, 3
10015c6f  imul    eax, ecx
10015c72  imul    edx, dword ptr [esp + 0x40]
10015c77  shl     ebx, 4
10015c7a  and     ebx, 0xf81f
10015c80  mov     ebp, dword ptr [esp + 0x20]
10015c84  sar     esi, 1
10015c86  or      ebx, esi
10015c88  mov     esi, dword ptr [esp + 0x38]
10015c8c  add     eax, edx
10015c8e  and     ebx, 0xffe0
10015c94  sar     eax, 7
10015c97  or      ebx, eax
10015c99  mov     word ptr [edi], bx
10015c9c  mov     ebx, dword ptr [esp + 0x1c]
10015ca0  add     edi, 2
10015ca3  jmp     0x10015cab
10015ca5  add     esi, 2
10015ca8  add     edi, 2
10015cab  mov     edx, dword ptr [esp + 0x28]
10015caf  mov     eax, dword ptr [0x10194310]
10015cb4  mov     ecx, dword ptr [esp + 0x2c]
10015cb8  add     ebx, edx
10015cba  mov     edx, dword ptr [esp + 0x54]
10015cbe  add     ebp, ecx
10015cc0  mov     ecx, dword ptr [0x1019430c]
10015cc6  add     eax, edx
10015cc8  mov     dword ptr [0x10194310], eax
10015ccd  mov     eax, dword ptr [esp + 0x58]
10015cd1  add     ecx, eax
10015cd3  mov     eax, dword ptr [0x10194308]
10015cd8  mov     edx, dword ptr [esp + 0x30]
10015cdc  mov     dword ptr [0x1019430c], ecx
10015ce2  mov     ecx, dword ptr [esp + 0x5c]
10015ce6  mov     dword ptr [esp + 0x1c], ebx
10015cea  add     eax, ecx
10015cec  mov     ecx, dword ptr [esp + 0x3c]
10015cf0  mov     dword ptr [0x10194308], eax
10015cf5  mov     eax, dword ptr [esp + 0x14]
10015cf9  add     eax, edx
10015cfb  dec     ecx
10015cfc  mov     dword ptr [esp + 0x20], ebp
10015d00  mov     dword ptr [esp + 0x14], eax
10015d04  mov     dword ptr [esp + 0x3c], ecx
10015d08  jne     0x10015bb3
10015d0e  pop     edi
10015d0f  pop     esi
10015d10  pop     ebp
10015d11  pop     ebx
10015d12  add     esp, 0x5c
10015d15  ret     

; ---- Rop_SelectTable  0x10015d20, 58 bytes
10015d20  push    esi
10015d21  lea     esi, [ecx*4 + 0x10021378]
10015d28  lea     ecx, [ecx + edx*2]
10015d2b  mov     eax, 0x10021374
10015d30  lea     edx, [ecx*4 + 0x10021378]
10015d37  mov     ecx, dword ptr [esi]
10015d39  mov     dword ptr [eax], ecx
10015d3b  mov     ecx, dword ptr [edx]
10015d3d  test    ecx, ecx
10015d3f  je      0x10015d43
10015d41  mov     dword ptr [eax], ecx
10015d43  add     eax, 0x20
10015d46  add     esi, 0x20
10015d49  add     edx, 0x20
10015d4c  cmp     eax, 0x10021774
10015d51  jl      0x10015d37
10015d53  mov     eax, 1
10015d58  pop     esi
10015d59  ret     

; ---- Rop_Get  0x10015d60, 10 bytes
10015d60  shl     ecx, 5
10015d63  mov     eax, dword ptr [ecx + 0x10021374]
10015d69  ret     

; ---- Rop_SetupConstants  0x10015d70, 426 bytes
10015d70  mov     ecx, dword ptr [0x10194704]
10015d76  sub     esp, 0xc
10015d79  push    ebx
10015d7a  push    ebp
10015d7b  push    esi
10015d7c  mov     esi, dword ptr [0x101944d4]
10015d82  sub     ecx, esi
10015d84  push    edi
10015d85  sar     ecx, 8
10015d88  imul    ecx, dword ptr [0x101944d8]
10015d8f  test    ecx, ecx
10015d91  jge     0x10015d95
10015d93  xor     ecx, ecx
10015d95  mov     eax, dword ptr [0x101944cc]
10015d9a  cmp     ecx, eax
10015d9c  jle     0x10015da0
10015d9e  mov     ecx, eax
10015da0  mov     eax, dword ptr [0x1019470c]
10015da5  mov     edi, dword ptr [0x101944dc]
10015dab  sub     eax, edi
10015dad  sar     eax, 8
10015db0  imul    eax, dword ptr [0x101944e0]
10015db7  test    eax, eax
10015db9  jge     0x10015dbd
10015dbb  xor     eax, eax
10015dbd  mov     edx, dword ptr [0x101944d0]
10015dc3  cmp     eax, edx
10015dc5  jle     0x10015dc9
10015dc7  mov     eax, edx
10015dc9  mov     edx, eax
10015dcb  mov     ebp, dword ptr [0x101944bc]
10015dd1  sar     edx, 0x10
10015dd4  mov     edi, edx
10015dd6  mov     ebx, ecx
10015dd8  imul    edi, dword ptr [0x101944c4]
10015ddf  sar     ebx, 0x10
10015de2  add     ebp, edi
10015de4  mov     edi, dword ptr [0x101944c8]
10015dea  lea     esi, [ebx + ebx*2]
10015ded  add     esi, ebp
10015def  dec     edi
10015df0  cmp     edx, edi
10015df2  jge     0x10015dff
10015df4  mov     edx, dword ptr [0x101944c4]
10015dfa  lea     edi, [edx + esi]
10015dfd  jmp     0x10015e01
10015dff  mov     edi, esi
10015e01  mov     edx, dword ptr [0x101944c0]
10015e07  dec     edx
10015e08  cmp     ebx, edx
10015e0a  jge     0x10015e14
10015e0c  lea     ebp, [esi + 3]
10015e0f  lea     ebx, [edi + 3]
10015e12  jmp     0x10015e18
10015e14  mov     ebp, esi
10015e16  mov     ebx, edi
10015e18  and     eax, 0xffff
10015e1d  xor     edx, edx
10015e1f  mov     dl, byte ptr [esi]
10015e21  mov     dword ptr [esp + 0x18], eax
10015e25  xor     eax, eax
10015e27  and     ecx, 0xffff
10015e2d  mov     al, byte ptr [ebp]
10015e30  mov     dword ptr [esp + 0x10], ebx
10015e34  sub     eax, edx
10015e36  imul    eax, ecx
10015e39  sar     eax, 0x10
10015e3c  add     eax, edx
10015e3e  xor     edx, edx
10015e40  mov     dl, byte ptr [edi]
10015e42  mov     dword ptr [esp + 0x14], edx
10015e46  xor     edx, edx
10015e48  mov     dl, byte ptr [ebx]
10015e4a  mov     ebx, edx
10015e4c  mov     edx, dword ptr [esp + 0x14]
10015e50  sub     ebx, edx
10015e52  imul    ebx, ecx
10015e55  sar     ebx, 0x10
10015e58  sub     ebx, eax
10015e5a  add     ebx, edx
10015e5c  xor     edx, edx
10015e5e  imul    ebx, dword ptr [esp + 0x18]
10015e63  sar     ebx, 1
10015e65  and     ebx, 0xffff8000
10015e6b  shl     eax, 0xf
10015e6e  add     ebx, eax
10015e70  inc     esi
10015e71  inc     ebp
10015e72  xor     eax, eax
10015e74  mov     dword ptr [0x10194318], ebx
10015e7a  mov     dl, byte ptr [esi]
10015e7c  mov     al, byte ptr [ebp]
10015e7f  xor     ebx, ebx
10015e81  sub     eax, edx
10015e83  mov     bl, byte ptr [edi + 1]
10015e86  imul    eax, ecx
10015e89  sar     eax, 0x10
10015e8c  add     eax, edx
10015e8e  mov     edx, dword ptr [esp + 0x10]
10015e92  inc     edi
10015e93  inc     edx
10015e94  mov     dword ptr [esp + 0x14], ebx
10015e98  xor     ebx, ebx
10015e9a  mov     bl, byte ptr [edx]
10015e9c  mov     dword ptr [esp + 0x10], edx
10015ea0  mov     edx, dword ptr [esp + 0x14]
10015ea4  sub     ebx, edx
10015ea6  imul    ebx, ecx
10015ea9  sar     ebx, 0x10
10015eac  sub     ebx, eax
10015eae  add     ebx, edx
10015eb0  mov     edx, ebx
10015eb2  mov     ebx, dword ptr [esp + 0x18]
10015eb6  imul    edx, ebx
10015eb9  sar     edx, 1
10015ebb  and     edx, 0xffff8000
10015ec1  shl     eax, 0xf
10015ec4  add     edx, eax
10015ec6  inc     esi
10015ec7  mov     dword ptr [0x10194320], edx
10015ecd  xor     edx, edx
10015ecf  mov     dl, byte ptr [esi]
10015ed1  xor     eax, eax
10015ed3  mov     al, byte ptr [ebp + 1]
10015ed6  sub     eax, edx
10015ed8  imul    eax, ecx
10015edb  sar     eax, 0x10
10015ede  add     eax, edx
10015ee0  inc     edi
10015ee1  xor     edx, edx
10015ee3  mov     dl, byte ptr [edi]
10015ee5  mov     edi, dword ptr [esp + 0x10]
10015ee9  mov     esi, edx
10015eeb  xor     edx, edx
10015eed  mov     dl, byte ptr [edi + 1]
10015ef0  sub     edx, esi
10015ef2  imul    edx, ecx
10015ef5  sar     edx, 0x10
10015ef8  sub     edx, eax
10015efa  pop     edi
10015efb  add     edx, esi
10015efd  pop     esi
10015efe  imul    edx, ebx
10015f01  sar     edx, 1
10015f03  and     edx, 0xffff8000
10015f09  pop     ebp
10015f0a  shl     eax, 0xf
10015f0d  add     edx, eax
10015f0f  pop     ebx
10015f10  mov     dword ptr [0x10194314], edx
10015f16  add     esp, 0xc
10015f19  ret     

; ---- SpanBuffer_Free  0x10015f20, 95 bytes
10015f20  mov     eax, dword ptr [0x10025c00]
10015f25  push    esi
10015f26  xor     esi, esi
10015f28  cmp     eax, esi
10015f2a  je      0x10015f3b
10015f2c  push    eax
10015f2d  call    0x10002c60   ; Ram_Free
10015f32  add     esp, 4
10015f35  mov     dword ptr [0x1019481c], esi
10015f3b  mov     eax, dword ptr [0x10025c0c]
10015f40  mov     dword ptr [0x10025c00], esi
10015f46  cmp     eax, esi
10015f48  je      0x10015f59
10015f4a  push    eax
10015f4b  call    0x10002c60   ; Ram_Free
10015f50  add     esp, 4
10015f53  mov     dword ptr [0x1019481c], esi
10015f59  mov     eax, dword ptr [0x10194300]
10015f5e  mov     dword ptr [0x10025c0c], esi
10015f64  cmp     eax, esi
10015f66  je      0x10015f77
10015f68  push    eax
10015f69  call    0x10002c60   ; Ram_Free
10015f6e  add     esp, 4
10015f71  mov     dword ptr [0x1019481c], esi
10015f77  mov     dword ptr [0x10194300], esi
10015f7d  pop     esi
10015f7e  ret     

; ---- SpanBuffer_Reset  0x10015f80, 42 bytes
10015f80  mov     edx, dword ptr [0x10025c04]
10015f86  xor     ecx, ecx
10015f88  xor     eax, eax
10015f8a  cmp     edx, ecx
10015f8c  jle     0x10015fa3
10015f8e  mov     edx, dword ptr [0x10025c00]
10015f94  inc     eax
10015f95  mov     dword ptr [edx + eax*4 - 4], ecx
10015f99  mov     edx, dword ptr [0x10025c04]
10015f9f  cmp     eax, edx
10015fa1  jl      0x10015f8e
10015fa3  mov     dword ptr [0x10025c08], ecx
10015fa9  ret     

; ---- SpanBuffer_Allocate  0x10015fb0, 207 bytes
10015fb0  push    esi
10015fb1  push    edi
10015fb2  call    0x10015f20   ; SpanBuffer_Free
10015fb7  mov     eax, dword ptr [esp + 0x10]
10015fbb  mov     esi, dword ptr [esp + 0x14]
10015fbf  mov     dword ptr [0x10025c04], eax
10015fc4  mov     dword ptr [0x10025c10], esi
10015fca  shl     eax, 2
10015fcd  push    eax
10015fce  call    0x10002c10   ; Ram_Allocate
10015fd3  xor     edi, edi
10015fd5  add     esp, 4
10015fd8  cmp     eax, edi
10015fda  mov     dword ptr [0x10025c00], eax
10015fdf  jne     0x10015fe6
10015fe1  pop     edi
10015fe2  xor     eax, eax
10015fe4  pop     esi
10015fe5  ret     
10015fe6  lea     ecx, [esi + esi*2]
10015fe9  shl     ecx, 2
10015fec  push    ecx
10015fed  call    0x10002c10   ; Ram_Allocate
10015ff2  mov     dword ptr [0x10025c0c], eax
10015ff7  mov     eax, dword ptr [0x10025c00]
10015ffc  add     esp, 4
10015fff  cmp     eax, edi
10016001  jne     0x1001601d
10016003  push    edi
10016004  call    0x10002c60   ; Ram_Free
10016009  add     esp, 4
1001600c  mov     dword ptr [0x1019481c], edi
10016012  mov     dword ptr [0x10025c00], edi
10016018  xor     eax, eax
1001601a  pop     edi
1001601b  pop     esi
1001601c  ret     
1001601d  mov     eax, dword ptr [esp + 0xc]
10016021  cdq     
10016022  sub     eax, edx
10016024  sar     eax, 1
10016026  shl     eax, 3
10016029  push    eax
1001602a  call    0x10002c10   ; Ram_Allocate
1001602f  add     esp, 4
10016032  cmp     eax, edi
10016034  mov     dword ptr [0x10194300], eax
10016039  jne     0x10016072
1001603b  mov     edx, dword ptr [0x10025c00]
10016041  push    edx
10016042  call    0x10002c60   ; Ram_Free
10016047  mov     eax, dword ptr [0x10025c0c]
1001604c  mov     dword ptr [0x1019481c], edi
10016052  push    eax
10016053  mov     dword ptr [0x10025c00], edi
10016059  call    0x10002c60   ; Ram_Free
1001605e  add     esp, 8
10016061  mov     dword ptr [0x1019481c], edi
10016067  mov     dword ptr [0x10025c0c], edi
1001606d  xor     eax, eax
1001606f  pop     edi
10016070  pop     esi
10016071  ret     
10016072  call    0x10015f80   ; SpanBuffer_Reset
10016077  pop     edi
10016078  mov     eax, 1
1001607d  pop     esi
1001607e  ret     

; ---- sub_10016080  0x10016080, 341 bytes
10016080  mov     eax, dword ptr [esp + 0xc]
10016084  mov     edx, dword ptr [esp + 4]
10016088  push    ebx
10016089  push    ebp
1001608a  mov     ebp, dword ptr [esp + 0x10]
1001608e  push    esi
1001608f  push    edi
10016090  mov     edi, dword ptr [0x10025c04]
10016096  lea     eax, [eax + ebp - 1]
1001609a  xor     esi, esi
1001609c  cmp     edx, edi
1001609e  mov     ecx, ebp
100160a0  mov     dword ptr [esp + 0x1c], eax
100160a4  mov     dword ptr [esp + 0x18], esi
100160a8  jl      0x100160b1
100160aa  pop     edi
100160ab  pop     esi
100160ac  pop     ebp
100160ad  xor     eax, eax
100160af  pop     ebx
100160b0  ret     
100160b1  mov     ebx, dword ptr [0x10025c00]
100160b7  mov     edi, dword ptr [0x10194300]
100160bd  mov     edx, dword ptr [ebx + edx*4]
100160c0  test    edx, edx
100160c2  je      0x10016130
100160c4  mov     ebx, dword ptr [edx]
100160c6  cmp     ecx, ebx
100160c8  jge     0x1001610a
100160ca  cmp     dword ptr [esp + 0x1c], ebx
100160ce  jl      0x1001612c
100160d0  mov     eax, ecx
100160d2  add     edi, 8
100160d5  sub     eax, ebp
100160d7  mov     dword ptr [edi - 8], eax
100160da  mov     eax, dword ptr [edx]
100160dc  sub     eax, ecx
100160de  mov     dword ptr [edi - 4], eax
100160e1  mov     eax, dword ptr [esp + 0x18]
100160e5  inc     eax
100160e6  mov     dword ptr [edx], ecx
100160e8  test    esi, esi
100160ea  mov     dword ptr [esp + 0x18], eax
100160ee  je      0x10016106
100160f0  mov     eax, dword ptr [esi + 4]
100160f3  inc     eax
100160f4  cmp     eax, ecx
100160f6  jne     0x10016106
100160f8  mov     eax, dword ptr [edx + 4]
100160fb  mov     dword ptr [esi + 4], eax
100160fe  mov     edx, dword ptr [edx + 8]
10016101  mov     dword ptr [esi + 8], edx
10016104  mov     edx, esi
10016106  mov     eax, dword ptr [esp + 0x1c]
1001610a  mov     esi, dword ptr [edx + 4]
1001610d  cmp     ecx, esi
1001610f  jg      0x10016118
10016111  lea     ecx, [esi + 1]
10016114  cmp     ecx, eax
10016116  jg      0x10016123
10016118  mov     esi, edx
1001611a  mov     edx, dword ptr [edx + 8]
1001611d  test    edx, edx
1001611f  jne     0x100160c4
10016121  jmp     0x10016130
10016123  mov     eax, dword ptr [esp + 0x18]
10016127  pop     edi
10016128  pop     esi
10016129  pop     ebp
1001612a  pop     ebx
1001612b  ret     
1001612c  mov     eax, dword ptr [esp + 0x1c]
10016130  mov     ebx, ecx
10016132  sub     ebx, ebp
10016134  mov     ebp, dword ptr [esp + 0x18]
10016138  mov     dword ptr [edi], ebx
1001613a  mov     ebx, eax
1001613c  sub     ebx, ecx
1001613e  inc     ebx
1001613f  inc     ebp
10016140  test    esi, esi
10016142  mov     dword ptr [edi + 4], ebx
10016145  mov     dword ptr [esp + 0x18], ebp
10016149  je      0x10016197
1001614b  mov     edi, dword ptr [esi + 4]
1001614e  inc     edi
1001614f  cmp     edi, ecx
10016151  jne     0x1001615d
10016153  mov     dword ptr [esi + 4], eax
10016156  pop     edi
10016157  mov     eax, ebp
10016159  pop     esi
1001615a  pop     ebp
1001615b  pop     ebx
1001615c  ret     
1001615d  mov     ebx, dword ptr [0x10025c08]
10016163  mov     edi, dword ptr [0x10025c10]
10016169  cmp     ebx, edi
1001616b  jge     0x100161ce
1001616d  mov     ebp, dword ptr [0x10025c0c]
10016173  lea     edi, [ebx + ebx*2]
10016176  inc     ebx
10016177  lea     edi, [ebp + edi*4]
1001617b  mov     ebp, dword ptr [esp + 0x18]
1001617f  mov     dword ptr [0x10025c08], ebx
10016185  mov     dword ptr [edi], ecx
10016187  mov     dword ptr [edi + 4], eax
1001618a  mov     dword ptr [edi + 8], edx
1001618d  mov     dword ptr [esi + 8], edi
10016190  pop     edi
10016191  mov     eax, ebp
10016193  pop     esi
10016194  pop     ebp
10016195  pop     ebx
10016196  ret     
10016197  mov     edi, dword ptr [0x10025c08]
1001619d  mov     esi, dword ptr [0x10025c10]
100161a3  cmp     edi, esi
100161a5  jge     0x100161ce
100161a7  mov     ebx, dword ptr [0x10025c0c]
100161ad  lea     esi, [edi + edi*2]
100161b0  inc     edi
100161b1  lea     esi, [ebx + esi*4]
100161b4  mov     dword ptr [0x10025c08], edi
100161ba  mov     dword ptr [esi], ecx
100161bc  mov     ecx, dword ptr [esp + 0x14]
100161c0  mov     dword ptr [esi + 4], eax
100161c3  mov     dword ptr [esi + 8], edx
100161c6  mov     eax, dword ptr [0x10025c00]
100161cb  mov     dword ptr [eax + ecx*4], esi
100161ce  pop     edi
100161cf  mov     eax, ebp
100161d1  pop     esi
100161d2  pop     ebp
100161d3  pop     ebx
100161d4  ret     

; ---- THandle_ReleaseAll  0x100161e0, 40 bytes
100161e0  push    esi
100161e1  push    edi
100161e2  mov     esi, 0x10025fa0
100161e7  mov     edi, 0x3a98
100161ec  cmp     dword ptr [esi], 0
100161ef  je      0x100161fa
100161f1  push    esi
100161f2  call    0x10016210   ; THandle_Release
100161f7  add     esp, 4
100161fa  add     esi, 0x64
100161fd  dec     edi
100161fe  jne     0x100161ec
10016200  pop     edi
10016201  mov     eax, 1
10016206  pop     esi
10016207  ret     

; ---- THandle_Release  0x10016210, 110 bytes
10016210  push    edi
10016211  mov     edi, dword ptr [esp + 8]
10016215  cmp     dword ptr [edi], 0
10016218  jne     0x1001621e
1001621a  xor     eax, eax
1001621c  pop     edi
1001621d  ret     
1001621e  mov     eax, dword ptr [edi + 0x58]
10016221  test    eax, eax
10016223  je      0x1001622e
10016225  push    eax
10016226  call    0x10016210   ; THandle_Release
1001622b  add     esp, 4
1001622e  mov     eax, dword ptr [edi + 0x5c]
10016231  test    eax, eax
10016233  je      0x1001623e
10016235  push    eax
10016236  call    0x10016210   ; THandle_Release
1001623b  add     esp, 4
1001623e  mov     eax, dword ptr [edi + 0xc]
10016241  push    ebx
10016242  xor     ebx, ebx
10016244  test    eax, eax
10016246  jle     0x1001626d
10016248  push    esi
10016249  lea     esi, [edi + 0x18]
1001624c  mov     eax, dword ptr [esi]
1001624e  test    eax, eax
10016250  je      0x1001625b
10016252  push    eax
10016253  call    0x100189f8   ; sub_100189f8
10016258  add     esp, 4
1001625b  mov     dword ptr [esi], 0
10016261  mov     eax, dword ptr [edi + 0xc]
10016264  inc     ebx
10016265  add     esi, 4
10016268  cmp     ebx, eax
1001626a  jl      0x1001624c
1001626c  pop     esi
1001626d  mov     ecx, 0x19
10016272  xor     eax, eax
10016274  rep stosddword ptr es:[edi], eax
10016276  pop     ebx
10016277  mov     eax, 1
1001627c  pop     edi
1001627d  ret     

; ---- DRV_THandle_Create  0x10016280, 404 bytes
10016280  push    ecx
10016281  push    ebx
10016282  push    ebp
10016283  push    esi
10016284  push    edi
10016285  mov     edi, edx
10016287  mov     esi, ecx
10016289  call    0x100164b0   ; sub_100164b0
1001628e  mov     ebx, eax
10016290  test    ebx, ebx
10016292  je      0x100163e5
10016298  mov     eax, dword ptr [esp + 0x1c]
1001629c  test    byte ptr [eax + 4], 2
100162a0  je      0x100162df
100162a2  cmp     esi, 0x100
100162a8  jg      0x100163e5
100162ae  cmp     edi, 0x100
100162b4  jg      0x100163e5
100162ba  push    esi
100162bb  call    0x10016420   ; THandle_FindFree
100162c0  push    edi
100162c1  mov     ebp, eax
100162c3  call    0x10016420   ; THandle_FindFree
100162c8  add     esp, 8
100162cb  cmp     esi, ebp
100162cd  jne     0x100163e5
100162d3  cmp     edi, eax
100162d5  jne     0x100163e5
100162db  mov     eax, dword ptr [esp + 0x1c]
100162df  mov     ecx, dword ptr [esp + 0x18]
100162e3  mov     dword ptr [ebx + 4], esi
100162e6  mov     dword ptr [ebx + 0xc], ecx
100162e9  mov     dword ptr [ebx + 8], edi
100162ec  mov     edx, dword ptr [eax]
100162ee  mov     dword ptr [esp + 0x10], 0
100162f6  mov     dword ptr [ebx + 0x10], edx
100162f9  mov     edx, dword ptr [eax + 4]
100162fc  test    ecx, ecx
100162fe  mov     dword ptr [ebx + 0x14], edx
10016301  jle     0x100163db
10016307  lea     ebp, [ebx + 0x18]
1001630a  jmp     0x10016310
1001630c  mov     eax, dword ptr [esp + 0x1c]
10016310  mov     cl, byte ptr [eax + 4]
10016313  mov     eax, dword ptr [eax]
10016315  test    cl, 8
10016318  je      0x1001633e
1001631a  cmp     eax, 0xd
1001631d  je      0x10016328
1001631f  cmp     eax, 0xf
10016322  jne     0x100163e5
10016328  mov     eax, esi
1001632a  imul    eax, edi
1001632d  shl     eax, 2
10016330  push    eax
10016331  call    0x10018ae1   ; _malloc
10016336  add     esp, 4
10016339  mov     dword ptr [ebp], eax
1001633c  jmp     0x1001639d
1001633e  dec     eax
1001633f  cmp     eax, 8
10016342  ja      0x100163e5
10016348  jmp     dword ptr [eax*4 + 0x100163f0]
1001634f  mov     ecx, esi
10016351  imul    ecx, edi
10016354  shl     ecx, 1
10016356  push    ecx
10016357  jmp     0x1001637d
10016359  mov     edx, esi
1001635b  imul    edx, edi
1001635e  shl     edx, 1
10016360  jmp     0x1001637c
10016362  mov     eax, esi
10016364  imul    eax, edi
10016367  shl     eax, 1
10016369  push    eax
1001636a  jmp     0x1001637d
1001636c  mov     ecx, esi
1001636e  imul    ecx, edi
10016371  push    ecx
10016372  jmp     0x1001637d
10016374  mov     eax, esi
10016376  imul    eax, edi
10016379  lea     edx, [eax + eax*2]
1001637c  push    edx
1001637d  call    0x10018ae1   ; _malloc
10016382  mov     dword ptr [ebp], eax
10016385  mov     eax, dword ptr [esp + 0x20]
10016389  add     esp, 4
1001638c  test    dword ptr [eax + 4], 0x20000
10016393  je      0x1001639d
10016395  mov     eax, dword ptr [ebx + 0x60]
10016398  or      al, 4
1001639a  mov     dword ptr [ebx + 0x60], eax
1001639d  mov     eax, esi
1001639f  cdq     
100163a0  sub     eax, edx
100163a2  sar     eax, 1
100163a4  mov     esi, eax
100163a6  cmp     esi, 1
100163a9  jge     0x100163b0
100163ab  mov     esi, 1
100163b0  mov     eax, edi
100163b2  cdq     
100163b3  sub     eax, edx
100163b5  sar     eax, 1
100163b7  mov     edi, eax
100163b9  cmp     edi, 1
100163bc  jge     0x100163c3
100163be  mov     edi, 1
100163c3  mov     eax, dword ptr [esp + 0x10]
100163c7  mov     ecx, dword ptr [esp + 0x18]
100163cb  inc     eax
100163cc  add     ebp, 4
100163cf  cmp     eax, ecx
100163d1  mov     dword ptr [esp + 0x10], eax
100163d5  jl      0x1001630c
100163db  pop     edi
100163dc  pop     esi
100163dd  mov     eax, ebx
100163df  pop     ebp
100163e0  pop     ebx
100163e1  pop     ecx
100163e2  ret     8
100163e5  pop     edi
100163e6  pop     esi
100163e7  pop     ebp
100163e8  xor     eax, eax
100163ea  pop     ebx
100163eb  pop     ecx
100163ec  ret     8
100163ef  nop     
100163f0  insb    byte ptr es:[edi], dx
100163f1  arpl    word ptr [ecx], ax
100163f3  adc     ch, ah
100163f5  arpl    word ptr [ecx], ax
100163f7  adc     byte ptr [edx + 0x63], ah
100163fa  add     dword ptr [eax], edx
100163fc  in      eax, 0x63
100163fe  add     dword ptr [eax], edx
10016400  pop     ecx
10016401  arpl    word ptr [ecx], ax
10016403  adc     ch, ah
10016405  arpl    word ptr [ecx], ax
10016407  adc     byte ptr [edi + 0x63], cl
1001640a  add     dword ptr [eax], edx
1001640c  in      eax, 0x63
1001640e  add     dword ptr [eax], edx
10016410  je      0x10016475
10016412  add     dword ptr [eax], edx

; ---- THandle_FindFree  0x10016420, 138 bytes
10016420  mov     eax, dword ptr [esp + 4]
10016424  cmp     eax, 1
10016427  jle     0x10016434
10016429  cmp     eax, 2
1001642c  jg      0x10016439
1001642e  mov     eax, 2
10016433  ret     
10016434  cmp     eax, 2
10016437  jle     0x10016444
10016439  cmp     eax, 4
1001643c  jg      0x10016449
1001643e  mov     eax, 4
10016443  ret     
10016444  cmp     eax, 4
10016447  jle     0x10016454
10016449  cmp     eax, 8
1001644c  jg      0x10016459
1001644e  mov     eax, 8
10016453  ret     
10016454  cmp     eax, 8
10016457  jle     0x10016464
10016459  cmp     eax, 0x10
1001645c  jg      0x10016469
1001645e  mov     eax, 0x10
10016463  ret     
10016464  cmp     eax, 0x10
10016467  jle     0x10016474
10016469  cmp     eax, 0x20
1001646c  jg      0x10016479
1001646e  mov     eax, 0x20
10016473  ret     
10016474  cmp     eax, 0x20
10016477  jle     0x10016484
10016479  cmp     eax, 0x40
1001647c  jg      0x10016489
1001647e  mov     eax, 0x40
10016483  ret     
10016484  cmp     eax, 0x40
10016487  jle     0x10016496
10016489  cmp     eax, 0x80
1001648e  jg      0x1001649d
10016490  mov     eax, 0x80
10016495  ret     
10016496  cmp     eax, 0x80
1001649b  jle     0x100164a9
1001649d  cmp     eax, 0x100
100164a2  jg      0x100164a9
100164a4  mov     eax, 0x100
100164a9  ret     

; ---- sub_100164b0  0x100164b0, 48 bytes
100164b0  mov     edx, 0x10025fa0
100164b5  xor     eax, eax
100164b7  cmp     dword ptr [edx], 0
100164ba  je      0x100164ca
100164bc  inc     eax
100164bd  add     edx, 0x64
100164c0  cmp     eax, 0x3a98
100164c5  jl      0x100164b7
100164c7  xor     eax, eax
100164c9  ret     
100164ca  push    edi
100164cb  mov     ecx, 0x19
100164d0  xor     eax, eax
100164d2  mov     edi, edx
100164d4  rep stosddword ptr es:[edi], eax
100164d6  mov     dword ptr [edx], 1
100164dc  mov     eax, edx
100164de  pop     edi
100164df  ret     

; ---- DRV_THandle_Slot54  0x100164e0, 87 bytes
100164e0  push    edi
100164e1  mov     edi, ecx
100164e3  cmp     dword ptr [edi], 0
100164e6  jne     0x100164ee
100164e8  xor     eax, eax
100164ea  pop     edi
100164eb  ret     4
100164ee  mov     eax, dword ptr [edi + 4]
100164f1  mov     ecx, edx
100164f3  sar     eax, cl
100164f5  push    esi
100164f6  mov     esi, dword ptr [esp + 0xc]
100164fa  mov     dword ptr [esi], eax
100164fc  mov     eax, dword ptr [edi + 8]
100164ff  sar     eax, cl
10016501  mov     dword ptr [esi + 4], eax
10016504  mov     eax, dword ptr [edi + 4]
10016507  sar     eax, cl
10016509  mov     dword ptr [esi + 0x10], 0
10016510  mov     dword ptr [esi + 8], eax
10016513  mov     eax, 1
10016518  mov     dword ptr [esi + 0xc], eax
1001651b  mov     ecx, dword ptr [edi + 0x10]
1001651e  mov     dword ptr [esi + 0x14], ecx
10016521  mov     edx, dword ptr [edi + 0x14]
10016524  mov     dword ptr [esi + 0x18], edx
10016527  mov     cl, byte ptr [edi + 0x60]
1001652a  test    cl, 4
1001652d  je      0x10016532
1001652f  mov     dword ptr [esi + 0x10], eax
10016532  pop     esi
10016533  pop     edi
10016534  ret     4

; ---- DRV_THandle_SetPalette  0x10016540, 9 bytes
10016540  mov     dword ptr [ecx + 0x58], edx
10016543  mov     eax, 1
10016548  ret     

; ---- DRV_THandle_GetPalette  0x10016550, 12 bytes
10016550  cmp     dword ptr [ecx], 0
10016553  jne     0x10016558
10016555  xor     eax, eax
10016557  ret     
10016558  mov     eax, dword ptr [ecx + 0x58]
1001655b  ret     

; ---- DRV_THandle_Slot4c  0x10016560, 32 bytes
10016560  cmp     dword ptr [ecx], 0
10016563  je      0x1001657d
10016565  test    dword ptr [ecx + 0x14], 0x10000
1001656c  je      0x1001657d
1001656e  test    byte ptr [edx + 0x14], 0x10
10016572  je      0x1001657d
10016574  mov     dword ptr [ecx + 0x5c], edx
10016577  mov     eax, 1
1001657c  ret     
1001657d  xor     eax, eax
1001657f  ret     

; ---- DRV_THandle_Slot50  0x10016580, 12 bytes
10016580  cmp     dword ptr [ecx], 0
10016583  jne     0x10016588
10016585  xor     eax, eax
10016587  ret     
10016588  mov     eax, dword ptr [ecx + 0x5c]
1001658b  ret     

; ---- DRV_THandle_Destroy  0x10016590, 10 bytes
10016590  push    ecx
10016591  call    0x10016210   ; THandle_Release
10016596  add     esp, 4
10016599  ret     

; ---- DRV_THandle_Lock  0x100165a0, 62 bytes
100165a0  mov     eax, ecx
100165a2  cmp     dword ptr [eax], 0
100165a5  jne     0x100165ac
100165a7  xor     eax, eax
100165a9  ret     4
100165ac  mov     ecx, dword ptr [eax + edx*4 + 0x18]
100165b0  test    ecx, ecx
100165b2  jne     0x100165b9
100165b4  xor     eax, eax
100165b6  ret     4
100165b9  push    esi
100165ba  mov     esi, 8
100165bf  mov     ecx, edx
100165c1  shl     esi, cl
100165c3  mov     ecx, dword ptr [eax + 0x60]
100165c6  or      ecx, esi
100165c8  pop     esi
100165c9  mov     dword ptr [eax + 0x60], ecx
100165cc  mov     ecx, dword ptr [esp + 4]
100165d0  mov     eax, dword ptr [eax + edx*4 + 0x18]
100165d4  mov     dword ptr [ecx], eax
100165d6  mov     eax, 1
100165db  ret     4

; ---- DRV_THandle_UnLock  0x100165e0, 39 bytes
100165e0  push    esi
100165e1  mov     esi, ecx
100165e3  mov     eax, 8
100165e8  mov     ecx, edx
100165ea  shl     eax, cl
100165ec  mov     ecx, dword ptr [esi + 0x60]
100165ef  test    eax, ecx
100165f1  jne     0x100165f7
100165f3  xor     eax, eax
100165f5  pop     esi
100165f6  ret     
100165f7  not     eax
100165f9  and     eax, ecx
100165fb  or      al, 1
100165fd  mov     dword ptr [esi + 0x60], eax
10016600  mov     eax, 1
10016605  pop     esi
10016606  ret     

; ---- DRV_EnumPixelFormats  0x10016610, 388 bytes
10016610  mov     eax, dword ptr [0x10025bf4]
10016615  sub     esp, 8
10016618  test    eax, eax
1001661a  push    ebx
1001661b  push    esi
1001661c  push    edi
1001661d  mov     esi, edx
1001661f  mov     edi, ecx
10016621  jne     0x1001662c
10016623  pop     edi
10016624  pop     esi
10016625  xor     eax, eax
10016627  pop     ebx
10016628  add     esp, 8
1001662b  ret     
1001662c  lea     eax, [esp + 0xc]
10016630  mov     ebx, 1
10016635  push    esi
10016636  push    eax
10016637  mov     dword ptr [esp + 0x14], ebx
1001663b  mov     dword ptr [esp + 0x18], 2
10016643  call    edi
10016645  add     esp, 8
10016648  test    eax, eax
1001664a  jne     0x10016655
1001664c  pop     edi
1001664d  mov     eax, ebx
1001664f  pop     esi
10016650  pop     ebx
10016651  add     esp, 8
10016654  ret     
10016655  lea     ecx, [esp + 0xc]
10016659  push    esi
1001665a  push    ecx
1001665b  mov     dword ptr [esp + 0x14], ebx
1001665f  mov     dword ptr [esp + 0x18], 0x40002
10016667  call    edi
10016669  add     esp, 8
1001666c  test    eax, eax
1001666e  jne     0x10016679
10016670  pop     edi
10016671  mov     eax, ebx
10016673  pop     esi
10016674  pop     ebx
10016675  add     esp, 8
10016678  ret     
10016679  lea     edx, [esp + 0xc]
1001667d  mov     ebx, 7
10016682  push    esi
10016683  push    edx
10016684  mov     dword ptr [esp + 0x14], ebx
10016688  mov     dword ptr [esp + 0x18], 2
10016690  call    edi
10016692  add     esp, 8
10016695  test    eax, eax
10016697  je      0x10016788
1001669d  lea     eax, [esp + 0xc]
100166a1  push    esi
100166a2  push    eax
100166a3  mov     dword ptr [esp + 0x14], ebx
100166a7  mov     dword ptr [esp + 0x18], 0x40002
100166af  call    edi
100166b1  add     esp, 8
100166b4  test    eax, eax
100166b6  je      0x10016788
100166bc  lea     ecx, [esp + 0xc]
100166c0  push    esi
100166c1  push    ecx
100166c2  mov     dword ptr [esp + 0x14], 0xf
100166ca  mov     dword ptr [esp + 0x18], 8
100166d2  call    edi
100166d4  add     esp, 8
100166d7  test    eax, eax
100166d9  je      0x10016788
100166df  cmp     dword ptr [0x10025be0], 0x3e0
100166e9  jne     0x10016732
100166eb  lea     edx, [esp + 0xc]
100166ef  mov     ebx, 3
100166f4  push    esi
100166f5  push    edx
100166f6  mov     dword ptr [esp + 0x14], ebx
100166fa  mov     dword ptr [esp + 0x18], 1
10016702  call    edi
10016704  add     esp, 8
10016707  test    eax, eax
10016709  je      0x10016788
1001670b  lea     eax, [esp + 0xc]
1001670f  push    esi
10016710  push    eax
10016711  mov     dword ptr [esp + 0x14], ebx
10016715  mov     dword ptr [esp + 0x18], 0x20001
1001671d  call    edi
1001671f  add     esp, 8
10016722  test    eax, eax
10016724  jne     0x1001676d
10016726  pop     edi
10016727  pop     esi
10016728  mov     eax, 1
1001672d  pop     ebx
1001672e  add     esp, 8
10016731  ret     
10016732  lea     ecx, [esp + 0xc]
10016736  mov     ebx, 5
1001673b  push    esi
1001673c  push    ecx
1001673d  mov     dword ptr [esp + 0x14], ebx
10016741  mov     dword ptr [esp + 0x18], 1
10016749  call    edi
1001674b  add     esp, 8
1001674e  test    eax, eax
10016750  je      0x10016788
10016752  lea     edx, [esp + 0xc]
10016756  push    esi
10016757  push    edx
10016758  mov     dword ptr [esp + 0x14], ebx
1001675c  mov     dword ptr [esp + 0x18], 0x20001
10016764  call    edi
10016766  add     esp, 8
10016769  test    eax, eax
1001676b  je      0x10016788
1001676d  lea     eax, [esp + 0xc]
10016771  push    esi
10016772  push    eax
10016773  mov     dword ptr [esp + 0x14], 9
1001677b  mov     dword ptr [esp + 0x18], 4
10016783  call    edi
10016785  add     esp, 8
10016788  pop     edi
10016789  pop     esi
1001678a  mov     eax, 1
1001678f  pop     ebx
10016790  add     esp, 8
10016793  ret     

; ---- SpanSetup_rop00  0x100167a0, 501 bytes
100167a0  push    ecx
100167a1  mov     eax, ecx
100167a3  dec     ecx
100167a4  test    eax, eax
100167a6  je      0x10016993
100167ac  mov     edx, dword ptr [0x101943d8]
100167b2  mov     eax, dword ptr [0x101943f8]
100167b7  push    ebx
100167b8  mov     ebx, dword ptr [0x10194444]
100167be  inc     ecx
100167bf  push    ebp
100167c0  push    esi
100167c1  mov     esi, dword ptr [0x10194408]
100167c7  mov     dword ptr [esp + 0xc], ecx
100167cb  mov     ecx, dword ptr [0x10194400]
100167d1  push    edi
100167d2  mov     edi, dword ptr [0x10194430]
100167d8  mov     ebp, dword ptr [0x101943c4]
100167de  sub     edi, ebp
100167e0  xor     ebp, ebp
100167e2  cmp     edi, ebp
100167e4  mov     dword ptr [0x101944b0], edi
100167ea  jle     0x1001687c
100167f0  mov     edx, dword ptr [0x101943cc]
100167f6  cmp     eax, ebp
100167f8  mov     dword ptr [0x1019449c], edx
100167fe  mov     dword ptr [0x10194310], eax
10016803  jge     0x10016812
10016805  mov     dword ptr [0x10194310], ebp
1001680b  mov     edx, 0x7f8000
10016810  jmp     0x10016821
10016812  mov     edx, 0x7f8000
10016817  cmp     eax, edx
10016819  jle     0x10016821
1001681b  mov     dword ptr [0x10194310], edx
10016821  cmp     ecx, ebp
10016823  mov     dword ptr [0x1019430c], ecx
10016829  jge     0x10016833
1001682b  mov     dword ptr [0x1019430c], ebp
10016831  jmp     0x1001683d
10016833  cmp     ecx, edx
10016835  jle     0x1001683d
10016837  mov     dword ptr [0x1019430c], edx
1001683d  cmp     esi, ebp
1001683f  mov     dword ptr [0x10194308], esi
10016845  jge     0x1001684f
10016847  mov     dword ptr [0x10194308], ebp
1001684d  jmp     0x10016859
1001684f  cmp     esi, edx
10016851  jle     0x10016859
10016853  mov     dword ptr [0x10194308], edx
10016859  call    dword ptr [0x10025f88]
1001685f  mov     ebx, dword ptr [0x10194444]
10016865  mov     edx, dword ptr [0x101943d8]
1001686b  mov     esi, dword ptr [0x10194408]
10016871  mov     ecx, dword ptr [0x10194400]
10016877  mov     eax, dword ptr [0x101943f8]
1001687c  mov     edi, dword ptr [0x101943c8]
10016882  mov     ebp, dword ptr [0x101943c4]
10016888  add     ebp, edi
1001688a  mov     edi, dword ptr [0x101943d0]
10016890  mov     dword ptr [0x101943c4], ebp
10016896  mov     ebp, dword ptr [0x101943cc]
1001689c  add     ebp, edi
1001689e  mov     edi, dword ptr [0x1019442c]
100168a4  dec     edi
100168a5  mov     dword ptr [0x101943cc], ebp
100168ab  mov     ebp, dword ptr [0x101943d4]
100168b1  mov     dword ptr [0x1019442c], edi
100168b7  mov     edi, dword ptr [0x101943dc]
100168bd  add     edi, ebp
100168bf  mov     ebp, dword ptr [0x101943fc]
100168c5  add     eax, ebp
100168c7  mov     ebp, dword ptr [0x10194404]
100168cd  add     ecx, ebp
100168cf  mov     ebp, dword ptr [0x1019440c]
100168d5  add     esi, ebp
100168d7  cmp     edi, edx
100168d9  mov     dword ptr [0x101943dc], edi
100168df  mov     dword ptr [0x101943f8], eax
100168e4  mov     dword ptr [0x10194400], ecx
100168ea  mov     dword ptr [0x10194408], esi
100168f0  jl      0x1001693f
100168f2  mov     ebp, dword ptr [0x101943c4]
100168f8  sub     edi, edx
100168fa  inc     ebp
100168fb  mov     dword ptr [0x101943dc], edi
10016901  mov     edi, dword ptr [0x1019441c]
10016907  mov     dword ptr [0x101943c4], ebp
1001690d  mov     ebp, dword ptr [0x101943cc]
10016913  add     eax, edi
10016915  mov     edi, dword ptr [0x10194424]
1001691b  add     ebp, 2
1001691e  mov     dword ptr [0x101943cc], ebp
10016924  mov     ebp, dword ptr [0x10194420]
1001692a  add     ecx, ebp
1001692c  add     esi, edi
1001692e  mov     dword ptr [0x101943f8], eax
10016933  mov     dword ptr [0x10194400], ecx
10016939  mov     dword ptr [0x10194408], esi
1001693f  mov     edi, dword ptr [0x10194434]
10016945  mov     ebp, dword ptr [0x10194430]
1001694b  add     ebp, edi
1001694d  mov     edi, dword ptr [0x10194448]
10016953  mov     dword ptr [0x10194430], ebp
10016959  mov     ebp, dword ptr [0x10194440]
1001695f  add     edi, ebp
10016961  cmp     edi, ebx
10016963  mov     dword ptr [0x10194448], edi
10016969  jl      0x10016980
1001696b  mov     ebp, dword ptr [0x10194430]
10016971  inc     ebp
10016972  sub     edi, ebx
10016974  mov     dword ptr [0x10194430], ebp
1001697a  mov     dword ptr [0x10194448], edi
10016980  mov     edi, dword ptr [esp + 0x10]
10016984  dec     edi
10016985  mov     dword ptr [esp + 0x10], edi
10016989  jne     0x100167d2
1001698f  pop     edi
10016990  pop     esi
10016991  pop     ebp
10016992  pop     ebx
10016993  pop     ecx
10016994  ret     

; ---- SpanSetup_rop01  0x100169a0, 553 bytes
100169a0  push    ecx
100169a1  mov     eax, ecx
100169a3  dec     ecx
100169a4  test    eax, eax
100169a6  je      0x10016bc7
100169ac  mov     edx, dword ptr [0x10194400]
100169b2  mov     eax, dword ptr [0x101943f8]
100169b7  push    ebx
100169b8  push    ebp
100169b9  inc     ecx
100169ba  push    esi
100169bb  mov     esi, dword ptr [0x101943d8]
100169c1  push    edi
100169c2  mov     edi, dword ptr [0x10194408]
100169c8  mov     dword ptr [esp + 0x10], ecx
100169cc  mov     ecx, dword ptr [0x101943cc]
100169d2  mov     ebx, dword ptr [0x10194430]
100169d8  mov     ebp, dword ptr [0x101943c4]
100169de  sub     ebx, ebp
100169e0  xor     ebp, ebp
100169e2  cmp     ebx, ebp
100169e4  mov     dword ptr [0x101944b0], ebx
100169ea  jle     0x10016a90
100169f0  mov     esi, dword ptr [0x101944f0]
100169f6  mov     dword ptr [0x1019449c], ecx
100169fc  add     esi, ecx
100169fe  mov     ecx, dword ptr [0x101943e0]
10016a04  cmp     eax, ebp
10016a06  mov     dword ptr [0x101944e4], esi
10016a0c  mov     dword ptr [0x10194708], ecx
10016a12  mov     dword ptr [0x10194310], eax
10016a17  jge     0x10016a26
10016a19  mov     dword ptr [0x10194310], ebp
10016a1f  mov     ecx, 0x7f8000
10016a24  jmp     0x10016a35
10016a26  mov     ecx, 0x7f8000
10016a2b  cmp     eax, ecx
10016a2d  jle     0x10016a35
10016a2f  mov     dword ptr [0x10194310], ecx
10016a35  cmp     edx, ebp
10016a37  mov     dword ptr [0x1019430c], edx
10016a3d  jge     0x10016a47
10016a3f  mov     dword ptr [0x1019430c], ebp
10016a45  jmp     0x10016a51
10016a47  cmp     edx, ecx
10016a49  jle     0x10016a51
10016a4b  mov     dword ptr [0x1019430c], ecx
10016a51  cmp     edi, ebp
10016a53  mov     dword ptr [0x10194308], edi
10016a59  jge     0x10016a63
10016a5b  mov     dword ptr [0x10194308], ebp
10016a61  jmp     0x10016a6d
10016a63  cmp     edi, ecx
10016a65  jle     0x10016a6d
10016a67  mov     dword ptr [0x10194308], ecx
10016a6d  call    dword ptr [0x10025f88]
10016a73  mov     esi, dword ptr [0x101943d8]
10016a79  mov     edi, dword ptr [0x10194408]
10016a7f  mov     edx, dword ptr [0x10194400]
10016a85  mov     eax, dword ptr [0x101943f8]
10016a8a  mov     ecx, dword ptr [0x101943cc]
10016a90  mov     ebx, dword ptr [0x101943c8]
10016a96  mov     ebp, dword ptr [0x101943c4]
10016a9c  add     ebp, ebx
10016a9e  mov     ebx, dword ptr [0x1019442c]
10016aa4  mov     dword ptr [0x101943c4], ebp
10016aaa  mov     ebp, dword ptr [0x101943d0]
10016ab0  add     ecx, ebp
10016ab2  mov     ebp, dword ptr [0x101943d4]
10016ab8  dec     ebx
10016ab9  mov     dword ptr [0x101943cc], ecx
10016abf  mov     dword ptr [0x1019442c], ebx
10016ac5  mov     ebx, dword ptr [0x101943dc]
10016acb  add     ebx, ebp
10016acd  mov     ebp, dword ptr [0x101943e4]
10016ad3  add     dword ptr [0x101943e0], ebp
10016ad9  mov     ebp, dword ptr [0x101943fc]
10016adf  add     eax, ebp
10016ae1  mov     ebp, dword ptr [0x10194404]
10016ae7  add     edx, ebp
10016ae9  mov     ebp, dword ptr [0x1019440c]
10016aef  add     edi, ebp
10016af1  cmp     ebx, esi
10016af3  mov     dword ptr [0x101943dc], ebx
10016af9  mov     dword ptr [0x101943f8], eax
10016afe  mov     dword ptr [0x10194400], edx
10016b04  mov     dword ptr [0x10194408], edi
10016b0a  jl      0x10016b67
10016b0c  mov     ebp, dword ptr [0x101943c4]
10016b12  sub     ebx, esi
10016b14  inc     ebp
10016b15  mov     dword ptr [0x101943dc], ebx
10016b1b  mov     ebx, dword ptr [0x10194410]
10016b21  mov     dword ptr [0x101943c4], ebp
10016b27  mov     ebp, dword ptr [0x101943e0]
10016b2d  add     ecx, 2
10016b30  add     ebp, ebx
10016b32  mov     ebx, dword ptr [0x1019441c]
10016b38  mov     dword ptr [0x101943e0], ebp
10016b3e  mov     ebp, dword ptr [0x10194420]
10016b44  add     eax, ebx
10016b46  mov     ebx, dword ptr [0x10194424]
10016b4c  add     edx, ebp
10016b4e  add     edi, ebx
10016b50  mov     dword ptr [0x101943cc], ecx
10016b56  mov     dword ptr [0x101943f8], eax
10016b5b  mov     dword ptr [0x10194400], edx
10016b61  mov     dword ptr [0x10194408], edi
10016b67  mov     ebx, dword ptr [0x10194434]
10016b6d  mov     ebp, dword ptr [0x10194430]
10016b73  add     ebp, ebx
10016b75  mov     ebx, dword ptr [0x10194440]
10016b7b  mov     dword ptr [0x10194430], ebp
10016b81  mov     ebp, dword ptr [0x10194448]
10016b87  add     ebp, ebx
10016b89  mov     ebx, dword ptr [0x10194444]
10016b8f  cmp     ebp, ebx
10016b91  mov     dword ptr [0x10194448], ebp
10016b97  jl      0x10016bb4
10016b99  mov     ebp, dword ptr [0x10194430]
10016b9f  inc     ebp
10016ba0  mov     dword ptr [0x10194430], ebp
10016ba6  mov     ebp, dword ptr [0x10194448]
10016bac  sub     ebp, ebx
10016bae  mov     dword ptr [0x10194448], ebp
10016bb4  mov     ebx, dword ptr [esp + 0x10]
10016bb8  dec     ebx
10016bb9  mov     dword ptr [esp + 0x10], ebx
10016bbd  jne     0x100169d2
10016bc3  pop     edi
10016bc4  pop     esi
10016bc5  pop     ebp
10016bc6  pop     ebx
10016bc7  pop     ecx
10016bc8  ret     

; ---- SpanSetup_rop08  0x10016bd0, 637 bytes
10016bd0  push    ecx
10016bd1  mov     eax, ecx
10016bd3  dec     ecx
10016bd4  test    eax, eax
10016bd6  je      0x10016e4b
10016bdc  mov     edx, dword ptr [0x101943d8]
10016be2  mov     eax, dword ptr [0x101943f8]
10016be7  push    ebx
10016be8  mov     ebx, dword ptr [0x10194444]
10016bee  inc     ecx
10016bef  push    ebp
10016bf0  push    esi
10016bf1  mov     esi, dword ptr [0x10194408]
10016bf7  mov     dword ptr [esp + 0xc], ecx
10016bfb  mov     ecx, dword ptr [0x10194400]
10016c01  push    edi
10016c02  mov     edi, dword ptr [0x10194430]
10016c08  mov     ebp, dword ptr [0x101943c4]
10016c0e  sub     edi, ebp
10016c10  xor     ebp, ebp
10016c12  cmp     edi, ebp
10016c14  mov     dword ptr [0x101944b0], edi
10016c1a  jle     0x10016cd0
10016c20  mov     edx, dword ptr [0x101943cc]
10016c26  cmp     eax, ebp
10016c28  mov     dword ptr [0x1019449c], edx
10016c2e  mov     edx, dword ptr [0x101943e8]
10016c34  mov     dword ptr [0x10194710], edx
10016c3a  mov     edx, dword ptr [0x101943f0]
10016c40  mov     dword ptr [0x10194714], edx
10016c46  mov     edx, dword ptr [0x101943e0]
10016c4c  mov     dword ptr [0x10194708], edx
10016c52  mov     dword ptr [0x10194310], eax
10016c57  jge     0x10016c66
10016c59  mov     dword ptr [0x10194310], ebp
10016c5f  mov     edx, 0x7f8000
10016c64  jmp     0x10016c75
10016c66  mov     edx, 0x7f8000
10016c6b  cmp     eax, edx
10016c6d  jle     0x10016c75
10016c6f  mov     dword ptr [0x10194310], edx
10016c75  cmp     ecx, ebp
10016c77  mov     dword ptr [0x1019430c], ecx
10016c7d  jge     0x10016c87
10016c7f  mov     dword ptr [0x1019430c], ebp
10016c85  jmp     0x10016c91
10016c87  cmp     ecx, edx
10016c89  jle     0x10016c91
10016c8b  mov     dword ptr [0x1019430c], edx
10016c91  cmp     esi, ebp
10016c93  mov     dword ptr [0x10194308], esi
10016c99  jge     0x10016ca3
10016c9b  mov     dword ptr [0x10194308], ebp
10016ca1  jmp     0x10016cad
10016ca3  cmp     esi, edx
10016ca5  jle     0x10016cad
10016ca7  mov     dword ptr [0x10194308], edx
10016cad  call    dword ptr [0x10025f88]
10016cb3  mov     ebx, dword ptr [0x10194444]
10016cb9  mov     edx, dword ptr [0x101943d8]
10016cbf  mov     esi, dword ptr [0x10194408]
10016cc5  mov     ecx, dword ptr [0x10194400]
10016ccb  mov     eax, dword ptr [0x101943f8]
10016cd0  mov     edi, dword ptr [0x101943c8]
10016cd6  mov     ebp, dword ptr [0x101943c4]
10016cdc  add     ebp, edi
10016cde  mov     edi, dword ptr [0x101943d0]
10016ce4  mov     dword ptr [0x101943c4], ebp
10016cea  mov     ebp, dword ptr [0x101943cc]
10016cf0  add     ebp, edi
10016cf2  mov     edi, dword ptr [0x1019442c]
10016cf8  dec     edi
10016cf9  mov     dword ptr [0x101943cc], ebp
10016cff  mov     ebp, dword ptr [0x101943d4]
10016d05  mov     dword ptr [0x1019442c], edi
10016d0b  mov     edi, dword ptr [0x101943dc]
10016d11  add     edi, ebp
10016d13  mov     ebp, dword ptr [0x101943ec]
10016d19  add     dword ptr [0x101943e8], ebp
10016d1f  mov     ebp, dword ptr [0x101943f4]
10016d25  add     dword ptr [0x101943f0], ebp
10016d2b  mov     ebp, dword ptr [0x101943e4]
10016d31  add     dword ptr [0x101943e0], ebp
10016d37  mov     ebp, dword ptr [0x101943fc]
10016d3d  add     eax, ebp
10016d3f  mov     ebp, dword ptr [0x10194404]
10016d45  add     ecx, ebp
10016d47  mov     ebp, dword ptr [0x1019440c]
10016d4d  add     esi, ebp
10016d4f  cmp     edi, edx
10016d51  mov     dword ptr [0x101943dc], edi
10016d57  mov     dword ptr [0x101943f8], eax
10016d5c  mov     dword ptr [0x10194400], ecx
10016d62  mov     dword ptr [0x10194408], esi
10016d68  jl      0x10016df7
10016d6e  mov     ebp, dword ptr [0x101943c4]
10016d74  sub     edi, edx
10016d76  inc     ebp
10016d77  mov     dword ptr [0x101943dc], edi
10016d7d  mov     edi, dword ptr [0x10194414]
10016d83  mov     dword ptr [0x101943c4], ebp
10016d89  mov     ebp, dword ptr [0x101943cc]
10016d8f  add     ebp, 2
10016d92  mov     dword ptr [0x101943cc], ebp
10016d98  mov     ebp, dword ptr [0x101943e8]
10016d9e  add     ebp, edi
10016da0  mov     edi, dword ptr [0x10194418]
10016da6  mov     dword ptr [0x101943e8], ebp
10016dac  mov     ebp, dword ptr [0x101943f0]
10016db2  add     ebp, edi
10016db4  mov     edi, dword ptr [0x10194410]
10016dba  mov     dword ptr [0x101943f0], ebp
10016dc0  mov     ebp, dword ptr [0x101943e0]
10016dc6  add     ebp, edi
10016dc8  mov     edi, dword ptr [0x1019441c]
10016dce  mov     dword ptr [0x101943e0], ebp
10016dd4  mov     ebp, dword ptr [0x10194420]
10016dda  add     eax, edi
10016ddc  mov     edi, dword ptr [0x10194424]
10016de2  add     ecx, ebp
10016de4  add     esi, edi
10016de6  mov     dword ptr [0x101943f8], eax
10016deb  mov     dword ptr [0x10194400], ecx
10016df1  mov     dword ptr [0x10194408], esi
10016df7  mov     edi, dword ptr [0x10194434]
10016dfd  mov     ebp, dword ptr [0x10194430]
10016e03  add     ebp, edi
10016e05  mov     edi, dword ptr [0x10194448]
10016e0b  mov     dword ptr [0x10194430], ebp
10016e11  mov     ebp, dword ptr [0x10194440]
10016e17  add     edi, ebp
10016e19  cmp     edi, ebx
10016e1b  mov     dword ptr [0x10194448], edi
10016e21  jl      0x10016e38
10016e23  mov     ebp, dword ptr [0x10194430]
10016e29  inc     ebp
10016e2a  sub     edi, ebx
10016e2c  mov     dword ptr [0x10194430], ebp
10016e32  mov     dword ptr [0x10194448], edi
10016e38  mov     edi, dword ptr [esp + 0x10]
10016e3c  dec     edi
10016e3d  mov     dword ptr [esp + 0x10], edi
10016e41  jne     0x10016c02
10016e47  pop     edi
10016e48  pop     esi
10016e49  pop     ebp
10016e4a  pop     ebx
10016e4b  pop     ecx
10016e4c  ret     

; ---- SpanSetup_rop09  0x10016e50, 645 bytes
10016e50  push    ecx
10016e51  mov     eax, ecx
10016e53  dec     ecx
10016e54  test    eax, eax
10016e56  je      0x100170d3
10016e5c  mov     edx, dword ptr [0x10194400]
10016e62  mov     eax, dword ptr [0x101943f8]
10016e67  push    ebx
10016e68  push    ebp
10016e69  inc     ecx
10016e6a  push    esi
10016e6b  mov     esi, dword ptr [0x101943d8]
10016e71  push    edi
10016e72  mov     edi, dword ptr [0x10194408]
10016e78  mov     dword ptr [esp + 0x10], ecx
10016e7c  mov     ecx, dword ptr [0x101943cc]
10016e82  mov     ebx, dword ptr [0x10194430]
10016e88  mov     ebp, dword ptr [0x101943c4]
10016e8e  sub     ebx, ebp
10016e90  xor     ebp, ebp
10016e92  cmp     ebx, ebp
10016e94  mov     dword ptr [0x101944b0], ebx
10016e9a  jle     0x10016f58
10016ea0  mov     esi, dword ptr [0x101944f0]
10016ea6  mov     dword ptr [0x1019449c], ecx
10016eac  add     esi, ecx
10016eae  mov     ecx, dword ptr [0x101943e8]
10016eb4  mov     dword ptr [0x10194710], ecx
10016eba  mov     ecx, dword ptr [0x101943f0]
10016ec0  mov     dword ptr [0x10194714], ecx
10016ec6  mov     ecx, dword ptr [0x101943e0]
10016ecc  cmp     eax, ebp
10016ece  mov     dword ptr [0x101944e4], esi
10016ed4  mov     dword ptr [0x10194708], ecx
10016eda  mov     dword ptr [0x10194310], eax
10016edf  jge     0x10016eee
10016ee1  mov     dword ptr [0x10194310], ebp
10016ee7  mov     ecx, 0x7f8000
10016eec  jmp     0x10016efd
10016eee  mov     ecx, 0x7f8000
10016ef3  cmp     eax, ecx
10016ef5  jle     0x10016efd
10016ef7  mov     dword ptr [0x10194310], ecx
10016efd  cmp     edx, ebp
10016eff  mov     dword ptr [0x1019430c], edx
10016f05  jge     0x10016f0f
10016f07  mov     dword ptr [0x1019430c], ebp
10016f0d  jmp     0x10016f19
10016f0f  cmp     edx, ecx
10016f11  jle     0x10016f19
10016f13  mov     dword ptr [0x1019430c], ecx
10016f19  cmp     edi, ebp
10016f1b  mov     dword ptr [0x10194308], edi
10016f21  jge     0x10016f2b
10016f23  mov     dword ptr [0x10194308], ebp
10016f29  jmp     0x10016f35
10016f2b  cmp     edi, ecx
10016f2d  jle     0x10016f35
10016f2f  mov     dword ptr [0x10194308], ecx
10016f35  call    dword ptr [0x10025f88]
10016f3b  mov     esi, dword ptr [0x101943d8]
10016f41  mov     edi, dword ptr [0x10194408]
10016f47  mov     edx, dword ptr [0x10194400]
10016f4d  mov     eax, dword ptr [0x101943f8]
10016f52  mov     ecx, dword ptr [0x101943cc]
10016f58  mov     ebx, dword ptr [0x101943c8]
10016f5e  mov     ebp, dword ptr [0x101943c4]
10016f64  add     ebp, ebx
10016f66  mov     ebx, dword ptr [0x1019442c]
10016f6c  mov     dword ptr [0x101943c4], ebp
10016f72  mov     ebp, dword ptr [0x101943d0]
10016f78  add     ecx, ebp
10016f7a  mov     ebp, dword ptr [0x101943d4]
10016f80  dec     ebx
10016f81  mov     dword ptr [0x101943cc], ecx
10016f87  mov     dword ptr [0x1019442c], ebx
10016f8d  mov     ebx, dword ptr [0x101943dc]
10016f93  add     ebx, ebp
10016f95  mov     ebp, dword ptr [0x101943ec]
10016f9b  add     dword ptr [0x101943e8], ebp
10016fa1  mov     ebp, dword ptr [0x101943f4]
10016fa7  add     dword ptr [0x101943f0], ebp
10016fad  mov     ebp, dword ptr [0x101943e4]
10016fb3  add     dword ptr [0x101943e0], ebp
10016fb9  mov     ebp, dword ptr [0x101943fc]
10016fbf  add     eax, ebp
10016fc1  mov     ebp, dword ptr [0x10194404]
10016fc7  add     edx, ebp
10016fc9  mov     ebp, dword ptr [0x1019440c]
10016fcf  add     edi, ebp
10016fd1  cmp     ebx, esi
10016fd3  mov     dword ptr [0x101943dc], ebx
10016fd9  mov     dword ptr [0x101943f8], eax
10016fde  mov     dword ptr [0x10194400], edx
10016fe4  mov     dword ptr [0x10194408], edi
10016fea  jl      0x10017073
10016ff0  mov     ebp, dword ptr [0x101943c4]
10016ff6  sub     ebx, esi
10016ff8  inc     ebp
10016ff9  mov     dword ptr [0x101943dc], ebx
10016fff  mov     ebx, dword ptr [0x10194414]
10017005  mov     dword ptr [0x101943c4], ebp
1001700b  mov     ebp, dword ptr [0x101943e8]
10017011  add     ecx, 2
10017014  add     ebp, ebx
10017016  mov     ebx, dword ptr [0x10194418]
1001701c  mov     dword ptr [0x101943e8], ebp
10017022  mov     ebp, dword ptr [0x101943f0]
10017028  add     ebp, ebx
1001702a  mov     ebx, dword ptr [0x10194410]
10017030  mov     dword ptr [0x101943f0], ebp
10017036  mov     ebp, dword ptr [0x101943e0]
1001703c  add     ebp, ebx
1001703e  mov     ebx, dword ptr [0x1019441c]
10017044  mov     dword ptr [0x101943e0], ebp
1001704a  mov     ebp, dword ptr [0x10194420]
10017050  add     eax, ebx
10017052  mov     ebx, dword ptr [0x10194424]
10017058  add     edx, ebp
1001705a  add     edi, ebx
1001705c  mov     dword ptr [0x101943cc], ecx
10017062  mov     dword ptr [0x101943f8], eax
10017067  mov     dword ptr [0x10194400], edx
1001706d  mov     dword ptr [0x10194408], edi
10017073  mov     ebx, dword ptr [0x10194434]
10017079  mov     ebp, dword ptr [0x10194430]
1001707f  add     ebp, ebx
10017081  mov     ebx, dword ptr [0x10194440]
10017087  mov     dword ptr [0x10194430], ebp
1001708d  mov     ebp, dword ptr [0x10194448]
10017093  add     ebp, ebx
10017095  mov     ebx, dword ptr [0x10194444]
1001709b  cmp     ebp, ebx
1001709d  mov     dword ptr [0x10194448], ebp
100170a3  jl      0x100170c0
100170a5  mov     ebp, dword ptr [0x10194430]
100170ab  inc     ebp
100170ac  mov     dword ptr [0x10194430], ebp
100170b2  mov     ebp, dword ptr [0x10194448]
100170b8  sub     ebp, ebx
100170ba  mov     dword ptr [0x10194448], ebp
100170c0  mov     ebx, dword ptr [esp + 0x10]
100170c4  dec     ebx
100170c5  mov     dword ptr [esp + 0x10], ebx
100170c9  jne     0x10016e82
100170cf  pop     edi
100170d0  pop     esi
100170d1  pop     ebp
100170d2  pop     ebx
100170d3  pop     ecx
100170d4  ret     

; ---- SpanSetup_rop12  0x100170e0, 529 bytes
100170e0  mov     eax, ecx
100170e2  dec     ecx
100170e3  test    eax, eax
100170e5  je      0x100172f0
100170eb  mov     edx, dword ptr [0x101943d8]
100170f1  mov     eax, dword ptr [0x101943c4]
100170f6  push    ebx
100170f7  push    ebp
100170f8  push    esi
100170f9  mov     esi, dword ptr [0x10194444]
100170ff  push    edi
10017100  lea     ebx, [ecx + 1]
10017103  mov     ecx, dword ptr [0x10194430]
10017109  sub     ecx, eax
1001710b  test    ecx, ecx
1001710d  mov     dword ptr [0x101944b0], ecx
10017113  jle     0x100171d6
10017119  push    ecx
1001711a  mov     ecx, dword ptr [0x10194428]
10017120  push    eax
10017121  push    ecx
10017122  call    0x10016080   ; sub_10016080
10017127  mov     esi, dword ptr [0x10194300]
1001712d  add     esp, 0xc
10017130  test    eax, eax
10017132  jle     0x100171c5
10017138  mov     edi, eax
1001713a  mov     edx, dword ptr [esi]
1001713c  mov     eax, dword ptr [0x101943cc]
10017141  mov     ebp, dword ptr [0x101943e0]
10017147  lea     ecx, [eax + edx*2]
1001714a  mov     dword ptr [0x1019449c], ecx
10017150  mov     edx, dword ptr [esi]
10017152  mov     ecx, dword ptr [0x101944f0]
10017158  lea     edx, [ecx + edx*2]
1001715b  add     edx, eax
1001715d  mov     dword ptr [0x101944e4], edx
10017163  mov     eax, dword ptr [esi]
10017165  imul    eax, dword ptr [0x101943a4]
1001716c  add     eax, ebp
1001716e  mov     edx, dword ptr [0x101943e8]
10017174  mov     dword ptr [0x10194708], eax
10017179  mov     ecx, dword ptr [esi]
1001717b  imul    ecx, dword ptr [0x101943a8]
10017182  add     ecx, edx
10017184  mov     dword ptr [0x10194710], ecx
1001718a  mov     edx, dword ptr [esi]
1001718c  imul    edx, dword ptr [0x101943ac]
10017193  add     edx, dword ptr [0x101943f0]
10017199  mov     dword ptr [0x10194714], edx
1001719f  mov     eax, dword ptr [esi + 4]
100171a2  mov     dword ptr [0x101944b0], eax
100171a7  mov     eax, dword ptr [0x101946fc]
100171ac  test    eax, eax
100171ae  jne     0x100171b5
100171b0  call    0x10017950   ; sub_10017950
100171b5  call    dword ptr [0x10025f88]
100171bb  add     esi, 8
100171be  dec     edi
100171bf  jne     0x1001713a
100171c5  mov     esi, dword ptr [0x10194444]
100171cb  mov     edx, dword ptr [0x101943d8]
100171d1  mov     eax, dword ptr [0x101943c4]
100171d6  mov     ebp, dword ptr [0x101943c8]
100171dc  mov     ecx, dword ptr [0x101943d0]
100171e2  mov     edi, dword ptr [0x101943cc]
100171e8  add     eax, ebp
100171ea  mov     ebp, dword ptr [0x1019442c]
100171f0  add     edi, ecx
100171f2  mov     ecx, dword ptr [0x101943dc]
100171f8  mov     dword ptr [0x101943cc], edi
100171fe  mov     edi, dword ptr [0x101943d4]
10017204  dec     ebp
10017205  mov     dword ptr [0x1019442c], ebp
1001720b  mov     ebp, dword ptr [0x101943ec]
10017211  add     ecx, edi
10017213  mov     edi, dword ptr [0x101943e8]
10017219  add     edi, ebp
1001721b  mov     ebp, dword ptr [0x101943f4]
10017221  add     dword ptr [0x101943f0], ebp
10017227  mov     ebp, dword ptr [0x101943e4]
1001722d  add     dword ptr [0x101943e0], ebp
10017233  mov     ebp, dword ptr [0x10194428]
10017239  inc     ebp
1001723a  cmp     ecx, edx
1001723c  mov     dword ptr [0x101943c4], eax
10017241  mov     dword ptr [0x101943dc], ecx
10017247  mov     dword ptr [0x101943e8], edi
1001724d  mov     dword ptr [0x10194428], ebp
10017253  jl      0x100172a8
10017255  mov     ebp, dword ptr [0x101943cc]
1001725b  sub     ecx, edx
1001725d  mov     dword ptr [0x101943dc], ecx
10017263  mov     ecx, dword ptr [0x10194414]
10017269  add     ebp, 2
1001726c  add     edi, ecx
1001726e  mov     ecx, dword ptr [0x10194418]
10017274  mov     dword ptr [0x101943cc], ebp
1001727a  mov     ebp, dword ptr [0x101943f0]
10017280  mov     dword ptr [0x101943e8], edi
10017286  mov     edi, dword ptr [0x101943e0]
1001728c  add     ebp, ecx
1001728e  mov     ecx, dword ptr [0x10194410]
10017294  inc     eax
10017295  add     edi, ecx
10017297  mov     dword ptr [0x101943c4], eax
1001729c  mov     dword ptr [0x101943f0], ebp
100172a2  mov     dword ptr [0x101943e0], edi
100172a8  mov     ecx, dword ptr [0x10194434]
100172ae  mov     edi, dword ptr [0x10194430]
100172b4  mov     ebp, dword ptr [0x10194440]
100172ba  add     edi, ecx
100172bc  mov     ecx, dword ptr [0x10194448]
100172c2  mov     dword ptr [0x10194430], edi
100172c8  add     ecx, ebp
100172ca  cmp     ecx, esi
100172cc  mov     dword ptr [0x10194448], ecx
100172d2  jl      0x100172e5
100172d4  mov     ebp, edi
100172d6  inc     ebp
100172d7  sub     ecx, esi
100172d9  mov     dword ptr [0x10194430], ebp
100172df  mov     dword ptr [0x10194448], ecx
100172e5  dec     ebx
100172e6  jne     0x10017103
100172ec  pop     edi
100172ed  pop     esi
100172ee  pop     ebp
100172ef  pop     ebx
100172f0  ret     

; ---- SpanSetup_rop13  0x10017300, 763 bytes
10017300  push    ecx
10017301  mov     eax, ecx
10017303  dec     ecx
10017304  test    eax, eax
10017306  je      0x100175f9
1001730c  mov     eax, dword ptr [0x101943c4]
10017311  push    ebx
10017312  inc     ecx
10017313  push    ebp
10017314  push    esi
10017315  mov     esi, dword ptr [0x10194444]
1001731b  mov     dword ptr [esp + 0xc], ecx
1001731f  mov     ecx, dword ptr [0x101943d8]
10017325  push    edi
10017326  xor     ebp, ebp
10017328  mov     ebx, 0x7f8000
1001732d  mov     edx, dword ptr [0x10194430]
10017333  sub     edx, eax
10017335  cmp     edx, ebp
10017337  mov     dword ptr [0x101944b0], edx
1001733d  jle     0x10017471
10017343  mov     ecx, dword ptr [0x10194428]
10017349  push    edx
1001734a  push    eax
1001734b  push    ecx
1001734c  call    0x10016080   ; sub_10016080
10017351  mov     esi, dword ptr [0x10194300]
10017357  add     esp, 0xc
1001735a  cmp     eax, ebp
1001735c  jle     0x10017460
10017362  mov     edi, eax
10017364  mov     edx, dword ptr [esi]
10017366  mov     eax, dword ptr [0x101943cc]
1001736b  lea     ecx, [eax + edx*2]
1001736e  mov     dword ptr [0x1019449c], ecx
10017374  mov     edx, dword ptr [esi]
10017376  mov     ecx, dword ptr [0x101944f0]
1001737c  lea     edx, [ecx + edx*2]
1001737f  mov     ecx, dword ptr [0x101943e0]
10017385  add     edx, eax
10017387  mov     dword ptr [0x101944e4], edx
1001738d  mov     eax, dword ptr [esi]
1001738f  imul    eax, dword ptr [0x101943a4]
10017396  add     eax, ecx
10017398  mov     edx, dword ptr [0x101943e8]
1001739e  mov     dword ptr [0x10194708], eax
100173a3  mov     ecx, dword ptr [esi]
100173a5  imul    ecx, dword ptr [0x101943a8]
100173ac  add     ecx, edx
100173ae  mov     eax, dword ptr [0x101943f0]
100173b3  mov     dword ptr [0x10194710], ecx
100173b9  mov     edx, dword ptr [esi]
100173bb  imul    edx, dword ptr [0x101943ac]
100173c2  add     edx, eax
100173c4  mov     ecx, dword ptr [0x101943f8]
100173ca  mov     dword ptr [0x10194714], edx
100173d0  mov     eax, dword ptr [esi]
100173d2  imul    eax, dword ptr [0x101943b0]
100173d9  add     eax, ecx
100173db  mov     dword ptr [0x10194310], eax
100173e0  jns     0x100173ea
100173e2  mov     dword ptr [0x10194310], ebp
100173e8  jmp     0x100173f4
100173ea  cmp     eax, ebx
100173ec  jle     0x100173f4
100173ee  mov     dword ptr [0x10194310], ebx
100173f4  mov     eax, dword ptr [esi]
100173f6  mov     ecx, dword ptr [0x10194400]
100173fc  imul    eax, dword ptr [0x101943b4]
10017403  add     eax, ecx
10017405  mov     dword ptr [0x1019430c], eax
1001740a  jns     0x10017414
1001740c  mov     dword ptr [0x1019430c], ebp
10017412  jmp     0x1001741e
10017414  cmp     eax, ebx
10017416  jle     0x1001741e
10017418  mov     dword ptr [0x1019430c], ebx
1001741e  mov     eax, dword ptr [esi]
10017420  mov     ecx, dword ptr [0x10194408]
10017426  imul    eax, dword ptr [0x101943b8]
1001742d  add     eax, ecx
1001742f  mov     dword ptr [0x10194308], eax
10017434  jns     0x1001743e
10017436  mov     dword ptr [0x10194308], ebp
1001743c  jmp     0x10017448
1001743e  cmp     eax, ebx
10017440  jle     0x10017448
10017442  mov     dword ptr [0x10194308], ebx
10017448  mov     eax, dword ptr [esi + 4]
1001744b  mov     dword ptr [0x101944b0], eax
10017450  call    dword ptr [0x10025f88]
10017456  add     esi, 8
10017459  dec     edi
1001745a  jne     0x10017364
10017460  mov     esi, dword ptr [0x10194444]
10017466  mov     ecx, dword ptr [0x101943d8]
1001746c  mov     eax, dword ptr [0x101943c4]
10017471  mov     edx, dword ptr [0x101943c8]
10017477  mov     edi, dword ptr [0x101943cc]
1001747d  add     eax, edx
1001747f  mov     edx, dword ptr [0x101943d0]
10017485  add     edi, edx
10017487  mov     edx, dword ptr [0x1019442c]
1001748d  dec     edx
1001748e  mov     dword ptr [0x101943cc], edi
10017494  mov     edi, dword ptr [0x101943d4]
1001749a  mov     dword ptr [0x1019442c], edx
100174a0  mov     edx, dword ptr [0x101943dc]
100174a6  mov     dword ptr [0x101943c4], eax
100174ab  add     edx, edi
100174ad  mov     edi, dword ptr [0x101943ec]
100174b3  add     dword ptr [0x101943e8], edi
100174b9  mov     edi, dword ptr [0x101943f4]
100174bf  add     dword ptr [0x101943f0], edi
100174c5  mov     edi, dword ptr [0x101943e4]
100174cb  add     dword ptr [0x101943e0], edi
100174d1  mov     edi, dword ptr [0x101943fc]
100174d7  add     dword ptr [0x101943f8], edi
100174dd  mov     edi, dword ptr [0x10194404]
100174e3  add     dword ptr [0x10194400], edi
100174e9  mov     edi, dword ptr [0x1019440c]
100174ef  add     dword ptr [0x10194408], edi
100174f5  mov     edi, dword ptr [0x10194428]
100174fb  inc     edi
100174fc  cmp     edx, ecx
100174fe  mov     dword ptr [0x101943dc], edx
10017504  mov     dword ptr [0x10194428], edi
1001750a  jl      0x100175a5
10017510  mov     edi, dword ptr [0x101943cc]
10017516  sub     edx, ecx
10017518  add     edi, 2
1001751b  mov     dword ptr [0x101943dc], edx
10017521  mov     edx, dword ptr [0x10194414]
10017527  mov     dword ptr [0x101943cc], edi
1001752d  mov     edi, dword ptr [0x101943e8]
10017533  inc     eax
10017534  add     edi, edx
10017536  mov     edx, dword ptr [0x10194418]
1001753c  mov     dword ptr [0x101943e8], edi
10017542  mov     edi, dword ptr [0x101943f0]
10017548  add     edi, edx
1001754a  mov     edx, dword ptr [0x10194410]
10017550  mov     dword ptr [0x101943f0], edi
10017556  mov     edi, dword ptr [0x101943e0]
1001755c  add     edi, edx
1001755e  mov     edx, dword ptr [0x1019441c]
10017564  mov     dword ptr [0x101943e0], edi
1001756a  mov     edi, dword ptr [0x101943f8]
10017570  add     edi, edx
10017572  mov     edx, dword ptr [0x10194420]
10017578  mov     dword ptr [0x101943f8], edi
1001757e  mov     edi, dword ptr [0x10194400]
10017584  add     edi, edx
10017586  mov     edx, dword ptr [0x10194424]
1001758c  mov     dword ptr [0x10194400], edi
10017592  mov     edi, dword ptr [0x10194408]
10017598  add     edi, edx
1001759a  mov     dword ptr [0x101943c4], eax
1001759f  mov     dword ptr [0x10194408], edi
100175a5  mov     edx, dword ptr [0x10194434]
100175ab  mov     edi, dword ptr [0x10194430]
100175b1  add     edi, edx
100175b3  mov     edx, dword ptr [0x10194448]
100175b9  mov     dword ptr [0x10194430], edi
100175bf  mov     edi, dword ptr [0x10194440]
100175c5  add     edx, edi
100175c7  cmp     edx, esi
100175c9  mov     dword ptr [0x10194448], edx
100175cf  jl      0x100175e6
100175d1  mov     edi, dword ptr [0x10194430]
100175d7  inc     edi
100175d8  sub     edx, esi
100175da  mov     dword ptr [0x10194430], edi
100175e0  mov     dword ptr [0x10194448], edx
100175e6  mov     edx, dword ptr [esp + 0x10]
100175ea  dec     edx
100175eb  mov     dword ptr [esp + 0x10], edx
100175ef  jne     0x1001732d
100175f5  pop     edi
100175f6  pop     esi
100175f7  pop     ebp
100175f8  pop     ebx
100175f9  pop     ecx
100175fa  ret     

; ---- SpanSetup_rop23  0x10017600, 416 bytes
10017600  mov     eax, ecx
10017602  dec     ecx
10017603  test    eax, eax
10017605  je      0x1001779f
1001760b  mov     edx, dword ptr [0x10194444]
10017611  mov     eax, dword ptr [0x101943d8]
10017616  push    ebx
10017617  push    ebp
10017618  push    esi
10017619  push    edi
1001761a  lea     esi, [ecx + 1]
1001761d  mov     ecx, dword ptr [0x10194430]
10017623  mov     ebx, dword ptr [0x101943c4]
10017629  sub     ecx, ebx
1001762b  test    ecx, ecx
1001762d  mov     dword ptr [0x101944b0], ecx
10017633  jle     0x10017682
10017635  mov     eax, dword ptr [0x101943f0]
1001763a  mov     ecx, dword ptr [0x101943cc]
10017640  mov     edx, dword ptr [0x101943e8]
10017646  mov     dword ptr [0x10194714], eax
1001764b  mov     eax, dword ptr [0x101946fc]
10017650  mov     dword ptr [0x1019449c], ecx
10017656  mov     ecx, dword ptr [0x101943e0]
1001765c  mov     dword ptr [0x10194710], edx
10017662  test    eax, eax
10017664  mov     dword ptr [0x10194708], ecx
1001766a  jne     0x10017671
1001766c  call    0x10017950   ; sub_10017950
10017671  call    dword ptr [0x10025f88]
10017677  mov     edx, dword ptr [0x10194444]
1001767d  mov     eax, dword ptr [0x101943d8]
10017682  mov     ecx, dword ptr [0x101943c8]
10017688  mov     ebx, dword ptr [0x101943c4]
1001768e  mov     edi, dword ptr [0x101943cc]
10017694  add     ebx, ecx
10017696  mov     ecx, dword ptr [0x101943d0]
1001769c  mov     ebp, dword ptr [0x101943d4]
100176a2  add     edi, ecx
100176a4  mov     ecx, dword ptr [0x1019442c]
100176aa  dec     ecx
100176ab  mov     dword ptr [0x101943c4], ebx
100176b1  mov     ebx, dword ptr [0x101943ec]
100176b7  mov     dword ptr [0x101943cc], edi
100176bd  mov     edi, dword ptr [0x101943e8]
100176c3  mov     dword ptr [0x1019442c], ecx
100176c9  mov     ecx, dword ptr [0x101943dc]
100176cf  add     edi, ebx
100176d1  mov     ebx, dword ptr [0x101943f0]
100176d7  add     ecx, ebp
100176d9  mov     ebp, dword ptr [0x101943f4]
100176df  mov     dword ptr [0x101943dc], ecx
100176e5  add     ebx, ebp
100176e7  mov     ebp, dword ptr [0x101943e4]
100176ed  add     dword ptr [0x101943e0], ebp
100176f3  cmp     ecx, eax
100176f5  mov     dword ptr [0x101943e8], edi
100176fb  mov     dword ptr [0x101943f0], ebx
10017701  jl      0x10017757
10017703  mov     ebp, dword ptr [0x101943c4]
10017709  sub     ecx, eax
1001770b  inc     ebp
1001770c  mov     dword ptr [0x101943dc], ecx
10017712  mov     ecx, dword ptr [0x10194414]
10017718  mov     dword ptr [0x101943c4], ebp
1001771e  mov     ebp, dword ptr [0x101943cc]
10017724  add     edi, ecx
10017726  mov     ecx, dword ptr [0x10194410]
1001772c  add     ebp, 2
1001772f  mov     dword ptr [0x101943cc], ebp
10017735  mov     ebp, dword ptr [0x10194418]
1001773b  mov     dword ptr [0x101943e8], edi
10017741  mov     edi, dword ptr [0x101943e0]
10017747  add     ebx, ebp
10017749  add     edi, ecx
1001774b  mov     dword ptr [0x101943f0], ebx
10017751  mov     dword ptr [0x101943e0], edi
10017757  mov     ecx, dword ptr [0x10194434]
1001775d  mov     ebp, dword ptr [0x10194430]
10017763  mov     ebx, dword ptr [0x10194440]
10017769  add     ebp, ecx
1001776b  mov     ecx, dword ptr [0x10194448]
10017771  mov     dword ptr [0x10194430], ebp
10017777  add     ecx, ebx
10017779  cmp     ecx, edx
1001777b  mov     dword ptr [0x10194448], ecx
10017781  jl      0x10017794
10017783  mov     ebx, ebp
10017785  inc     ebx
10017786  sub     ecx, edx
10017788  mov     dword ptr [0x10194430], ebx
1001778e  mov     dword ptr [0x10194448], ecx
10017794  dec     esi
10017795  jne     0x1001761d
1001779b  pop     edi
1001779c  pop     esi
1001779d  pop     ebp
1001779e  pop     ebx
1001779f  ret     

; ---- SpanSetup_rop14  0x100177a0, 419 bytes
100177a0  mov     eax, ecx
100177a2  dec     ecx
100177a3  test    eax, eax
100177a5  je      0x10017942
100177ab  mov     eax, dword ptr [0x101943cc]
100177b0  push    ebx
100177b1  push    ebp
100177b2  push    esi
100177b3  mov     esi, dword ptr [0x10194444]
100177b9  push    edi
100177ba  lea     edi, [ecx + 1]
100177bd  mov     ecx, dword ptr [0x101943d8]
100177c3  mov     edx, dword ptr [0x10194430]
100177c9  mov     ebp, dword ptr [0x101943c4]
100177cf  sub     edx, ebp
100177d1  test    edx, edx
100177d3  mov     dword ptr [0x101944b0], edx
100177d9  jle     0x10017835
100177db  mov     ecx, dword ptr [0x101944f0]
100177e1  mov     edx, dword ptr [0x101943e8]
100177e7  mov     dword ptr [0x1019449c], eax
100177ec  add     ecx, eax
100177ee  mov     eax, dword ptr [0x101943f0]
100177f3  mov     dword ptr [0x101944e4], ecx
100177f9  mov     ecx, dword ptr [0x101943e0]
100177ff  mov     dword ptr [0x10194714], eax
10017804  mov     eax, dword ptr [0x101946fc]
10017809  mov     dword ptr [0x10194710], edx
1001780f  test    eax, eax
10017811  mov     dword ptr [0x10194708], ecx
10017817  jne     0x1001781e
10017819  call    0x10017950   ; sub_10017950
1001781e  call    dword ptr [0x10025f88]
10017824  mov     esi, dword ptr [0x10194444]
1001782a  mov     ecx, dword ptr [0x101943d8]
10017830  mov     eax, dword ptr [0x101943cc]
10017835  mov     edx, dword ptr [0x101943c8]
1001783b  mov     ebx, dword ptr [0x101943c4]
10017841  mov     ebp, dword ptr [0x1019442c]
10017847  add     ebx, edx
10017849  mov     edx, dword ptr [0x101943d0]
1001784f  mov     dword ptr [0x101943c4], ebx
10017855  mov     ebx, dword ptr [0x101943d4]
1001785b  add     eax, edx
1001785d  mov     edx, dword ptr [0x101943dc]
10017863  dec     ebp
10017864  mov     dword ptr [0x1019442c], ebp
1001786a  mov     ebp, dword ptr [0x101943ec]
10017870  add     edx, ebx
10017872  mov     ebx, dword ptr [0x101943e8]
10017878  add     ebx, ebp
1001787a  mov     ebp, dword ptr [0x101943f4]
10017880  add     dword ptr [0x101943f0], ebp
10017886  mov     ebp, dword ptr [0x101943e4]
1001788c  add     dword ptr [0x101943e0], ebp
10017892  cmp     edx, ecx
10017894  mov     dword ptr [0x101943cc], eax
10017899  mov     dword ptr [0x101943dc], edx
1001789f  mov     dword ptr [0x101943e8], ebx
100178a5  jl      0x100178fa
100178a7  mov     ebp, dword ptr [0x101943c4]
100178ad  sub     edx, ecx
100178af  mov     dword ptr [0x101943dc], edx
100178b5  mov     edx, dword ptr [0x10194414]
100178bb  inc     ebp
100178bc  add     ebx, edx
100178be  mov     edx, dword ptr [0x10194418]
100178c4  mov     dword ptr [0x101943c4], ebp
100178ca  mov     ebp, dword ptr [0x101943f0]
100178d0  mov     dword ptr [0x101943e8], ebx
100178d6  mov     ebx, dword ptr [0x101943e0]
100178dc  add     ebp, edx
100178de  mov     edx, dword ptr [0x10194410]
100178e4  add     eax, 2
100178e7  add     ebx, edx
100178e9  mov     dword ptr [0x101943cc], eax
100178ee  mov     dword ptr [0x101943f0], ebp
100178f4  mov     dword ptr [0x101943e0], ebx
100178fa  mov     edx, dword ptr [0x10194434]
10017900  mov     ebx, dword ptr [0x10194430]
10017906  mov     ebp, dword ptr [0x10194440]
1001790c  add     ebx, edx
1001790e  mov     edx, dword ptr [0x10194448]
10017914  mov     dword ptr [0x10194430], ebx
1001791a  add     edx, ebp
1001791c  cmp     edx, esi
1001791e  mov     dword ptr [0x10194448], edx
10017924  jl      0x10017937
10017926  mov     ebp, ebx
10017928  inc     ebp
10017929  sub     edx, esi
1001792b  mov     dword ptr [0x10194430], ebp
10017931  mov     dword ptr [0x10194448], edx
10017937  dec     edi
10017938  jne     0x100177c3
1001793e  pop     edi
1001793f  pop     esi
10017940  pop     ebp
10017941  pop     ebx
10017942  ret     

; ---- sub_10017950  0x10017950, 192 bytes
10017950  sub     esp, 0x20
10017953  mov     eax, dword ptr [0x101944a8]
10017958  push    esi
10017959  lea     ecx, [esp + 4]
1001795d  push    edi
1001795e  push    ecx
1001795f  mov     dword ptr [0x101946fc], 1
10017969  mov     dword ptr [esp + 0x28], eax
1001796d  call    dword ptr [0x10194700]
10017973  fld     dword ptr [esp + 0x18]
10017977  fmul    dword ptr [0x1002016c]
1001797d  mov     edx, dword ptr [esp + 0xc]
10017981  mov     esi, dword ptr [esp + 0x14]
10017985  mov     edi, dword ptr [esp + 0x10]
10017989  add     esp, 4
1001798c  mov     dword ptr [0x101944bc], edx
10017992  mov     dword ptr [0x101944c0], esi
10017998  mov     dword ptr [0x101944c8], edi
1001799e  call    0x10018d10   ; __ftol
100179a3  fld     dword ptr [esp + 0x1c]
100179a7  fmul    dword ptr [0x10020168]
100179ad  mov     dword ptr [0x101944d4], eax
100179b2  call    0x10018d10   ; __ftol
100179b7  fld     dword ptr [esp + 0x18]
100179bb  fmul    dword ptr [0x1002016c]
100179c1  mov     dword ptr [0x101944d8], eax
100179c6  call    0x10018d10   ; __ftol
100179cb  fld     dword ptr [esp + 0x20]
100179cf  fmul    dword ptr [0x10020168]
100179d5  mov     dword ptr [0x101944dc], eax
100179da  call    0x10018d10   ; __ftol
100179df  mov     dword ptr [0x101944e0], eax
100179e4  lea     eax, [esi + esi*2]
100179e7  shl     esi, 0x10
100179ea  shl     edi, 0x10
100179ed  sub     esi, 0x10000
100179f3  sub     edi, 0x10000
100179f9  mov     dword ptr [0x101944d0], edi
100179ff  mov     dword ptr [0x101944cc], esi
10017a05  pop     edi
10017a06  mov     dword ptr [0x101944c4], eax
10017a0b  pop     esi
10017a0c  add     esp, 0x20
10017a0f  ret     

; ---- Triangle_SetRasterizer  0x10017a10, 83 bytes
10017a10  push    ecx
10017a11  mov     dword ptr [esp], ecx
10017a15  push    esi
10017a16  fild    dword ptr [esp + 4]
10017a1a  push    edi
10017a1b  mov     edi, edx
10017a1d  mov     esi, 1
10017a22  mov     ecx, 0x101944f8
10017a27  fstp    dword ptr [0x101946f8]
10017a2d  mov     eax, 0x10000
10017a32  add     ecx, 4
10017a35  cdq     
10017a36  idiv    esi
10017a38  inc     esi
10017a39  cmp     ecx, 0x101946f8
10017a3f  mov     dword ptr [ecx - 4], eax
10017a42  jl      0x10017a2d
10017a44  mov     eax, dword ptr [esp + 0x10]
10017a48  mov     ecx, dword ptr [esp + 0x14]
10017a4c  mov     dword ptr [0x101944ec], edi
10017a52  pop     edi
10017a53  mov     dword ptr [0x101944e8], eax
10017a58  mov     dword ptr [0x10194700], ecx
10017a5e  pop     esi
10017a5f  pop     ecx
10017a60  ret     8

; ---- Triangle_Draw  0x10017a70, 854 bytes
10017a70  sub     esp, 0x160
10017a76  push    ebx
10017a77  mov     ebx, dword ptr [esp + 0x16c]
10017a7e  push    ebp
10017a7f  push    esi
10017a80  mov     eax, dword ptr [ebx + 4]
10017a83  mov     esi, ecx
10017a85  mov     ecx, dword ptr [ebx + 0x28]
10017a88  mov     dword ptr [esp + 0x18], eax
10017a8c  lea     eax, [esi + esi*2]
10017a8f  push    edi
10017a90  shl     eax, 2
10017a93  mov     edi, edx
10017a95  mov     dword ptr [esp + 0x24], eax
10017a99  mov     eax, dword ptr [eax + 0x10021774]
10017a9f  mov     edx, dword ptr [ebx + 0x4c]
10017aa2  test    al, 1
10017aa4  mov     dword ptr [esp + 0x20], esi
10017aa8  mov     dword ptr [esp + 0x18], ecx
10017aac  mov     dword ptr [esp + 0x14], edx
10017ab0  mov     dword ptr [0x10194340], eax
10017ab5  je      0x10017be2
10017abb  mov     ebp, dword ptr [esp + 0x174]
10017ac2  mov     eax, dword ptr [edi + 8]
10017ac5  mov     esi, dword ptr [edi + 4]
10017ac8  mov     ecx, ebp
10017aca  sar     eax, cl
10017acc  sar     esi, cl
10017ace  push    ecx
10017acf  mov     edx, ebx
10017ad1  mov     dword ptr [esp + 0x2c], eax
10017ad5  fild    dword ptr [esp + 0x2c]
10017ad9  mov     dword ptr [esp + 0x14], esi
10017add  fstp    dword ptr [esp]
10017ae0  fild    dword ptr [esp + 0x14]
10017ae4  push    ecx
10017ae5  mov     ecx, 0x10194344
10017aea  fstp    dword ptr [esp]
10017aed  call    0x10017dd0   ; Triangle_ComputeGradients
10017af2  test    eax, eax
10017af4  je      0x10017db9
10017afa  mov     ecx, 1
10017aff  cmp     esi, 2
10017b02  mov     dword ptr [0x101944ac], ecx
10017b08  jle     0x10017b1c
10017b0a  inc     ecx
10017b0b  mov     eax, 1
10017b10  shl     eax, cl
10017b12  cmp     eax, esi
10017b14  jl      0x10017b0a
10017b16  mov     dword ptr [0x101944ac], ecx
10017b1c  test    byte ptr [0x10194340], 8
10017b23  je      0x10017b2f
10017b25  mov     dword ptr [0x101946fc], 0
10017b2f  mov     ecx, dword ptr [esp + 0x28]
10017b33  dec     esi
10017b34  dec     ecx
10017b35  mov     dword ptr [0x101944b4], esi
10017b3b  mov     dword ptr [0x101944b8], ecx
10017b41  mov     dword ptr [0x101944a8], ebp
10017b47  mov     edx, dword ptr [edi + ebp*4 + 0x18]
10017b4b  mov     dword ptr [0x101944a0], edx
10017b51  mov     edi, dword ptr [edi + 0x58]
10017b54  test    edi, edi
10017b56  je      0x10017b60
10017b58  mov     eax, dword ptr [edi + 0x18]
10017b5b  mov     dword ptr [0x101944a4], eax
10017b60  mov     esi, dword ptr [esp + 0x20]
10017b64  mov     eax, dword ptr [0x10194340]
10017b69  test    ah, 1
10017b6c  je      0x10017b87
10017b6e  mov     ecx, dword ptr [0x101944e8]
10017b74  mov     eax, dword ptr [0x101944ec]
10017b79  mov     edx, dword ptr [ecx + 0x18]
10017b7c  mov     ecx, dword ptr [eax + 0x18]
10017b7f  sub     edx, ecx
10017b81  mov     dword ptr [0x101944f0], edx
10017b87  mov     ecx, esi
10017b89  call    0x10015d60   ; Rop_Get
10017b8e  mov     dword ptr [0x10025f88], eax
10017b93  fld     dword ptr [ebx + 0x20]
10017b96  fmul    dword ptr [0x10020170]
10017b9c  call    0x10018d10   ; __ftol
10017ba1  fld     dword ptr [esp + 0x1c]
10017ba5  fcomp   dword ptr [esp + 0x18]
10017ba9  fld     dword ptr [esp + 0x14]
10017bad  mov     ecx, 0x10
10017bb2  mov     dword ptr [0x10194304], eax
10017bb7  sub     ecx, eax
10017bb9  fnstsw  ax
10017bbb  mov     dword ptr [0x1019431c], ecx
10017bc1  test    ah, 1
10017bc4  je      0x10017c32
10017bc6  fcomp   dword ptr [esp + 0x1c]
10017bca  fnstsw  ax
10017bcc  test    ah, 1
10017bcf  je      0x10017c05
10017bd1  mov     esi, 2
10017bd6  xor     edi, edi
10017bd8  mov     ebp, 1
10017bdd  jmp     0x10017c73
10017be2  push    0x3f800000
10017be7  push    0x3f800000
10017bec  mov     edx, ebx
10017bee  mov     ecx, 0x10194344
10017bf3  call    0x10017dd0   ; Triangle_ComputeGradients
10017bf8  test    eax, eax
10017bfa  je      0x10017db9
10017c00  jmp     0x10017b64
10017c05  fld     dword ptr [esp + 0x18]
10017c09  fcomp   dword ptr [esp + 0x14]
10017c0d  fnstsw  ax
10017c0f  test    ah, 1
10017c12  je      0x10017c22
10017c14  xor     esi, esi
10017c16  mov     edi, 1
10017c1b  mov     ebp, 2
10017c20  jmp     0x10017c73
10017c22  xor     esi, esi
10017c24  mov     edi, 2
10017c29  mov     ebp, 1
10017c2e  xor     ebx, ebx
10017c30  jmp     0x10017c78
10017c32  fcomp   dword ptr [esp + 0x18]
10017c36  fnstsw  ax
10017c38  test    ah, 1
10017c3b  je      0x10017c4d
10017c3d  xor     ebp, ebp
10017c3f  mov     esi, 2
10017c44  mov     edi, 1
10017c49  xor     ebx, ebx
10017c4b  jmp     0x10017c78
10017c4d  fld     dword ptr [esp + 0x1c]
10017c51  fcomp   dword ptr [esp + 0x14]
10017c55  mov     esi, 1
10017c5a  fnstsw  ax
10017c5c  test    ah, 1
10017c5f  je      0x10017c6c
10017c61  xor     edi, edi
10017c63  mov     ebp, 2
10017c68  xor     ebx, ebx
10017c6a  jmp     0x10017c78
10017c6c  mov     edi, 2
10017c71  xor     ebp, ebp
10017c73  mov     ebx, 1
10017c78  mov     edx, dword ptr [esp + 0x178]
10017c7f  push    ebx
10017c80  push    ebp
10017c81  push    esi
10017c82  push    edx
10017c83  mov     edx, 0x10194344
10017c88  lea     ecx, [esp + 0x114]
10017c8f  call    0x10018460   ; Edge_Setup
10017c94  xor     eax, eax
10017c96  mov     edx, 0x10194344
10017c9b  test    ebx, ebx
10017c9d  sete    al
10017ca0  push    eax
10017ca1  push    edi
10017ca2  push    esi
10017ca3  mov     esi, dword ptr [esp + 0x184]
10017caa  push    esi
10017cab  lea     ecx, [esp + 0xa8]
10017cb2  mov     dword ptr [esp + 0x20], eax
10017cb6  call    0x10018460   ; Edge_Setup
10017cbb  mov     edx, 0x10194344
10017cc0  lea     ecx, [esp + 0x2c]
10017cc4  mov     eax, dword ptr [esp + 0x10]
10017cc8  push    eax
10017cc9  push    ebp
10017cca  push    edi
10017ccb  push    esi
10017ccc  call    0x10018460   ; Edge_Setup
10017cd1  test    ebx, ebx
10017cd3  mov     ecx, 0x1b
10017cd8  je      0x10017cf6
10017cda  lea     esi, [esp + 0x104]
10017ce1  mov     edi, 0x101943c4
10017ce6  rep movsddword ptr es:[edi], dword ptr [esi]
10017ce8  mov     ecx, 0x1b
10017ced  lea     esi, [esp + 0x98]
10017cf4  jmp     0x10017d10
10017cf6  lea     esi, [esp + 0x98]
10017cfd  mov     edi, 0x101943c4
10017d02  rep movsddword ptr es:[edi], dword ptr [esi]
10017d04  mov     ecx, 0x1b
10017d09  lea     esi, [esp + 0x104]
10017d10  mov     edi, 0x10194430
10017d15  rep movsddword ptr es:[edi], dword ptr [esi]
10017d17  mov     eax, dword ptr [0x101944ec]
10017d1c  mov     edx, dword ptr [0x10194428]
10017d22  mov     esi, dword ptr [0x101943c4]
10017d28  mov     ebp, dword ptr [eax + 4]
10017d2b  mov     ecx, dword ptr [eax + 0x18]
10017d2e  imul    edx, ebp
10017d31  add     edx, esi
10017d33  mov     dword ptr [esp + 0x10], ecx
10017d37  lea     eax, [ecx + edx*2]
10017d3a  mov     ecx, dword ptr [0x101943c8]
10017d40  mov     edx, dword ptr [esp + 0x24]
10017d44  add     ecx, ebp
10017d46  shl     ecx, 1
10017d48  mov     dword ptr [0x101943d0], ecx
10017d4e  mov     ecx, dword ptr [esp + 0x100]
10017d55  mov     dword ptr [0x101943cc], eax
10017d5a  call    dword ptr [edx + 0x10021778]
10017d60  test    ebx, ebx
10017d62  mov     ecx, 0x1b
10017d67  lea     esi, [esp + 0x2c]
10017d6b  je      0x10017d76
10017d6d  mov     edi, 0x10194430
10017d72  rep movsddword ptr es:[edi], dword ptr [esi]
10017d74  jmp     0x10017da8
10017d76  mov     eax, dword ptr [esp + 0x90]
10017d7d  mov     edx, dword ptr [esp + 0x2c]
10017d81  imul    eax, ebp
10017d84  mov     edi, 0x101943c4
10017d89  add     eax, edx
10017d8b  rep movsddword ptr es:[edi], dword ptr [esi]
10017d8d  mov     ecx, dword ptr [esp + 0x10]
10017d91  lea     edx, [ecx + eax*2]
10017d94  mov     eax, dword ptr [0x101943c8]
10017d99  add     eax, ebp
10017d9b  mov     dword ptr [0x101943cc], edx
10017da1  shl     eax, 1
10017da3  mov     dword ptr [0x101943d0], eax
10017da8  mov     edx, dword ptr [esp + 0x24]
10017dac  mov     ecx, dword ptr [esp + 0x94]
10017db3  call    dword ptr [edx + 0x10021778]
10017db9  pop     edi
10017dba  pop     esi
10017dbb  pop     ebp
10017dbc  pop     ebx
10017dbd  add     esp, 0x160
10017dc3  ret     8

; ---- Triangle_ComputeGradients  0x10017dd0, 1597 bytes
10017dd0  sub     esp, 0x1c
10017dd3  push    esi
10017dd4  push    edi
10017dd5  mov     edi, edx
10017dd7  mov     esi, ecx
10017dd9  fld     dword ptr [edi]
10017ddb  fsub    dword ptr [edi + 0x48]
10017dde  fstp    dword ptr [esp + 0x14]
10017de2  fld     dword ptr [edi + 4]
10017de5  fsub    dword ptr [edi + 0x4c]
10017de8  fstp    dword ptr [esp + 8]
10017dec  fld     dword ptr [edi + 0x24]
10017def  fsub    dword ptr [edi + 0x48]
10017df2  fstp    dword ptr [esp + 0x18]
10017df6  fld     dword ptr [edi + 0x28]
10017df9  fsub    dword ptr [edi + 0x4c]
10017dfc  fstp    dword ptr [esp + 0xc]
10017e00  fld     dword ptr [esp + 0x18]
10017e04  fmul    dword ptr [esp + 8]
10017e08  fld     dword ptr [esp + 0xc]
10017e0c  fmul    dword ptr [esp + 0x14]
10017e10  fsubp   st(1)
10017e12  fcom    dword ptr [0x100201a0]
10017e18  fnstsw  ax
10017e1a  test    ah, 0x40
10017e1d  je      0x10017e2b
10017e1f  pop     edi
10017e20  xor     eax, eax
10017e22  fstp    st(0)
10017e24  pop     esi
10017e25  add     esp, 0x1c
10017e28  ret     8
10017e2b  fld     dword ptr [0x1002019c]
10017e31  fdiv    st(1)
10017e33  fstp    dword ptr [esp + 0x10]
10017e37  fstp    st(0)
10017e39  fld     dword ptr [esp + 0x10]
10017e3d  fchs    
10017e3f  fld     dword ptr [edi + 0x24]
10017e42  fld     dword ptr [edi + 0x48]
10017e45  fcompp  
10017e47  fnstsw  ax
10017e49  test    ah, 1
10017e4c  je      0x10017e53
10017e4e  fld     dword ptr [edi + 0x24]
10017e51  jmp     0x10017e56
10017e53  fld     dword ptr [edi + 0x48]
10017e56  fcomp   dword ptr [edi]
10017e58  fnstsw  ax
10017e5a  test    ah, 1
10017e5d  je      0x10017e67
10017e5f  mov     eax, dword ptr [edi]
10017e61  mov     dword ptr [esp + 0x1c], eax
10017e65  jmp     0x10017e82
10017e67  fld     dword ptr [edi + 0x24]
10017e6a  fld     dword ptr [edi + 0x48]
10017e6d  fcompp  
10017e6f  fnstsw  ax
10017e71  test    ah, 1
10017e74  je      0x10017e7b
10017e76  fld     dword ptr [edi + 0x24]
10017e79  jmp     0x10017e7e
10017e7b  fld     dword ptr [edi + 0x48]
10017e7e  fstp    dword ptr [esp + 0x1c]
10017e82  fld     dword ptr [edi + 0x24]
10017e85  fld     dword ptr [edi + 0x48]
10017e88  fcompp  
10017e8a  fnstsw  ax
10017e8c  test    ah, 0x41
10017e8f  jne     0x10017e96
10017e91  fld     dword ptr [edi + 0x24]
10017e94  jmp     0x10017e99
10017e96  fld     dword ptr [edi + 0x48]
10017e99  fcomp   dword ptr [edi]
10017e9b  fnstsw  ax
10017e9d  test    ah, 0x41
10017ea0  jne     0x10017eaa
10017ea2  mov     ecx, dword ptr [edi]
10017ea4  mov     dword ptr [esp + 0x20], ecx
10017ea8  jmp     0x10017ec5
10017eaa  fld     dword ptr [edi + 0x24]
10017ead  fld     dword ptr [edi + 0x48]
10017eb0  fcompp  
10017eb2  fnstsw  ax
10017eb4  test    ah, 0x41
10017eb7  jne     0x10017ebe
10017eb9  fld     dword ptr [edi + 0x24]
10017ebc  jmp     0x10017ec1
10017ebe  fld     dword ptr [edi + 0x48]
10017ec1  fstp    dword ptr [esp + 0x20]
10017ec5  fld     dword ptr [edi + 0x28]
10017ec8  fld     dword ptr [edi + 0x4c]
10017ecb  fcompp  
10017ecd  fnstsw  ax
10017ecf  test    ah, 0x41
10017ed2  jne     0x10017ed9
10017ed4  fld     dword ptr [edi + 0x28]
10017ed7  jmp     0x10017edc
10017ed9  fld     dword ptr [edi + 0x4c]
10017edc  fld     dword ptr [edi + 4]
10017edf  fcomp   st(1)
10017ee1  fnstsw  ax
10017ee3  test    ah, 1
10017ee6  fstp    st(0)
10017ee8  je      0x10017eef
10017eea  fld     dword ptr [edi + 4]
10017eed  jmp     0x10017f06
10017eef  fld     dword ptr [edi + 0x28]
10017ef2  fld     dword ptr [edi + 0x4c]
10017ef5  fcompp  
10017ef7  fnstsw  ax
10017ef9  test    ah, 0x41
10017efc  jne     0x10017f03
10017efe  fld     dword ptr [edi + 0x28]
10017f01  jmp     0x10017f06
10017f03  fld     dword ptr [edi + 0x4c]
10017f06  fld     dword ptr [edi + 0x28]
10017f09  fld     dword ptr [edi + 0x4c]
10017f0c  fcompp  
10017f0e  fnstsw  ax
10017f10  test    ah, 1
10017f13  je      0x10017f1a
10017f15  fld     dword ptr [edi + 0x28]
10017f18  jmp     0x10017f1d
10017f1a  fld     dword ptr [edi + 0x4c]
10017f1d  fld     dword ptr [edi + 4]
10017f20  fcomp   st(1)
10017f22  fnstsw  ax
10017f24  test    ah, 0x41
10017f27  fstp    st(0)
10017f29  jne     0x10017f30
10017f2b  fld     dword ptr [edi + 4]
10017f2e  jmp     0x10017f47
10017f30  fld     dword ptr [edi + 0x28]
10017f33  fld     dword ptr [edi + 0x4c]
10017f36  fcompp  
10017f38  fnstsw  ax
10017f3a  test    ah, 1
10017f3d  je      0x10017f44
10017f3f  fld     dword ptr [edi + 0x28]
10017f42  jmp     0x10017f47
10017f44  fld     dword ptr [edi + 0x4c]
10017f47  fld     dword ptr [esp + 0x1c]
10017f4b  fsub    dword ptr [esp + 0x20]
10017f4f  fstp    dword ptr [esp + 0x20]
10017f53  fsubrp  st(1)
10017f55  fld     dword ptr [esp + 0x20]
10017f59  fcomp   st(1)
10017f5b  fnstsw  ax
10017f5d  test    ah, 0x41
10017f60  jne     0x10017f68
10017f62  fstp    st(0)
10017f64  fld     dword ptr [esp + 0x20]
10017f68  fcomp   dword ptr [0x101946f8]
10017f6e  fnstsw  ax
10017f70  test    ah, 1
10017f73  je      0x10017f7e
10017f75  mov     dword ptr [esi + 0x44], 1
10017f7c  jmp     0x10017f85
10017f7e  mov     dword ptr [esi + 0x44], 0
10017f85  test    dword ptr [0x10194340], 0x101
10017f8f  je      0x100180fd
10017f95  fld     dword ptr [edi + 0x2c]
10017f98  fld     dword ptr [edi + 0x50]
10017f9b  fcompp  
10017f9d  fnstsw  ax
10017f9f  test    ah, 1
10017fa2  je      0x10017fa9
10017fa4  fld     dword ptr [edi + 0x2c]
10017fa7  jmp     0x10017fac
10017fa9  fld     dword ptr [edi + 0x50]
10017fac  fld     dword ptr [edi + 8]
10017faf  fcomp   st(1)
10017fb1  fnstsw  ax
10017fb3  test    ah, 0x41
10017fb6  fstp    st(0)
10017fb8  jne     0x10017fbf
10017fba  fld     dword ptr [edi + 8]
10017fbd  jmp     0x10017fd6
10017fbf  fld     dword ptr [edi + 0x2c]
10017fc2  fld     dword ptr [edi + 0x50]
10017fc5  fcompp  
10017fc7  fnstsw  ax
10017fc9  test    ah, 1
10017fcc  je      0x10017fd3
10017fce  fld     dword ptr [edi + 0x2c]
10017fd1  jmp     0x10017fd6
10017fd3  fld     dword ptr [edi + 0x50]
10017fd6  fstp    dword ptr [esp + 0x1c]
10017fda  fld     dword ptr [edi + 0x2c]
10017fdd  fld     dword ptr [edi + 0x50]
10017fe0  fcompp  
10017fe2  fnstsw  ax
10017fe4  test    ah, 0x41
10017fe7  jne     0x10017fee
10017fe9  fld     dword ptr [edi + 0x2c]
10017fec  jmp     0x10017ff1
10017fee  fld     dword ptr [edi + 0x50]
10017ff1  fld     dword ptr [edi + 8]
10017ff4  fcomp   st(1)
10017ff6  fnstsw  ax
10017ff8  test    ah, 1
10017ffb  fstp    st(0)
10017ffd  je      0x10018004
10017fff  fld     dword ptr [edi + 8]
10018002  jmp     0x1001801b
10018004  fld     dword ptr [edi + 0x2c]
10018007  fld     dword ptr [edi + 0x50]
1001800a  fcompp  
1001800c  fnstsw  ax
1001800e  test    ah, 0x41
10018011  jne     0x10018018
10018013  fld     dword ptr [edi + 0x2c]
10018016  jmp     0x1001801b
10018018  fld     dword ptr [edi + 0x50]
1001801b  fld     dword ptr [esp + 0x1c]
1001801f  fsub    st(1)
10018021  fcomp   dword ptr [0x10020198]
10018027  fnstsw  ax
10018029  test    ah, 0x41
1001802c  jne     0x10018033
1001802e  fstp    dword ptr [esi + 0x78]
10018031  jmp     0x10018067
10018033  fcom    dword ptr [0x10020194]
10018039  fnstsw  ax
1001803b  test    ah, 1
1001803e  je      0x10018045
10018040  fstp    dword ptr [esi + 0x78]
10018043  jmp     0x10018067
10018045  fstp    st(0)
10018047  fld     dword ptr [esp + 0x1c]
1001804b  fcomp   dword ptr [0x10020190]
10018051  fnstsw  ax
10018053  test    ah, 0x41
10018056  jne     0x10018060
10018058  mov     dword ptr [esp + 0x1c], 0x43fa0000
10018060  mov     edx, dword ptr [esp + 0x1c]
10018064  mov     dword ptr [esi + 0x78], edx
10018067  mov     eax, dword ptr [esi + 0x44]
1001806a  test    eax, eax
1001806c  jne     0x10018087
1001806e  fld     dword ptr [esi + 0x78]
10018071  fdiv    dword ptr [edi + 8]
10018074  fstp    dword ptr [esi]
10018076  fld     dword ptr [esi + 0x78]
10018079  fdiv    dword ptr [edi + 0x2c]
1001807c  fstp    dword ptr [esi + 4]
1001807f  fld     dword ptr [esi + 0x78]
10018082  fdiv    dword ptr [edi + 0x50]
10018085  jmp     0x100180a2
10018087  fld     dword ptr [0x1002019c]
1001808d  fdiv    dword ptr [esi + 0x78]
10018090  fld     st(0)
10018092  fmul    dword ptr [edi + 8]
10018095  fstp    dword ptr [esi]
10018097  fld     st(0)
10018099  fmul    dword ptr [edi + 0x2c]
1001809c  fstp    dword ptr [esi + 4]
1001809f  fmul    dword ptr [edi + 0x50]
100180a2  fstp    dword ptr [esi + 8]
100180a5  fld     dword ptr [esi]
100180a7  fsub    dword ptr [esi + 8]
100180aa  fld     dword ptr [esi + 4]
100180ad  fsub    dword ptr [esi + 8]
100180b0  fld     st(0)
100180b2  fmul    dword ptr [esp + 8]
100180b6  fld     st(2)
100180b8  fmul    dword ptr [esp + 0xc]
100180bc  fsubp   st(1)
100180be  fmul    dword ptr [esp + 0x10]
100180c2  fst     dword ptr [esp + 0x1c]
100180c6  fstp    dword ptr [esi + 0x24]
100180c9  fmul    dword ptr [esp + 0x14]
100180cd  fxch    st(1)
100180cf  fmul    dword ptr [esp + 0x18]
100180d3  fsubp   st(1)
100180d5  fmul    st(1)
100180d7  fstp    dword ptr [esi + 0x28]
100180da  fld     dword ptr [esp + 0x1c]
100180de  fmul    dword ptr [0x1002018c]
100180e4  call    0x10018d10   ; __ftol
100180e9  fld     dword ptr [esi + 0x78]
100180ec  fmul    dword ptr [0x10020168]
100180f2  mov     dword ptr [esi + 0x60], eax
100180f5  call    0x10018d10   ; __ftol
100180fa  mov     dword ptr [esi + 0x7c], eax
100180fd  test    byte ptr [0x10194340], 1
10018104  je      0x10018230
1001810a  fld     dword ptr [esp + 0x28]
1001810e  fmul    dword ptr [edi + 0xc]
10018111  mov     eax, dword ptr [esi + 0x44]
10018114  test    eax, eax
10018116  fadd    dword ptr [0x10020188]
1001811c  fstp    dword ptr [esi + 0xc]
1001811f  fld     dword ptr [esp + 0x2c]
10018123  fmul    dword ptr [edi + 0x10]
10018126  fadd    dword ptr [0x10020188]
1001812c  fstp    dword ptr [esi + 0x18]
1001812f  fld     dword ptr [esp + 0x28]
10018133  fmul    dword ptr [edi + 0x30]
10018136  fadd    dword ptr [0x10020188]
1001813c  fstp    dword ptr [esi + 0x10]
1001813f  fld     dword ptr [esp + 0x2c]
10018143  fmul    dword ptr [edi + 0x34]
10018146  fadd    dword ptr [0x10020188]
1001814c  fstp    dword ptr [esi + 0x1c]
1001814f  fld     dword ptr [esp + 0x28]
10018153  fmul    dword ptr [edi + 0x54]
10018156  fadd    dword ptr [0x10020188]
1001815c  fstp    dword ptr [esi + 0x14]
1001815f  fld     dword ptr [esp + 0x2c]
10018163  fmul    dword ptr [edi + 0x58]
10018166  fadd    dword ptr [0x10020188]
1001816c  fstp    dword ptr [esi + 0x20]
1001816f  jne     0x100181a5
10018171  fld     dword ptr [esi]
10018173  fmul    dword ptr [esi + 0xc]
10018176  fstp    dword ptr [esi + 0xc]
10018179  fld     dword ptr [esi + 0x18]
1001817c  fmul    dword ptr [esi]
1001817e  fstp    dword ptr [esi + 0x18]
10018181  fld     dword ptr [esi + 0x10]
10018184  fmul    dword ptr [esi + 4]
10018187  fstp    dword ptr [esi + 0x10]
1001818a  fld     dword ptr [esi + 4]
1001818d  fmul    dword ptr [esi + 0x1c]
10018190  fstp    dword ptr [esi + 0x1c]
10018193  fld     dword ptr [esi + 0x14]
10018196  fmul    dword ptr [esi + 8]
10018199  fstp    dword ptr [esi + 0x14]
1001819c  fld     dword ptr [esi + 0x20]
1001819f  fmul    dword ptr [esi + 8]
100181a2  fstp    dword ptr [esi + 0x20]
100181a5  fld     dword ptr [esi + 0xc]
100181a8  fsub    dword ptr [esi + 0x14]
100181ab  fld     dword ptr [esi + 0x10]
100181ae  fsub    dword ptr [esi + 0x14]
100181b1  fld     st(0)
100181b3  fmul    dword ptr [esp + 8]
100181b7  fld     st(2)
100181b9  fmul    dword ptr [esp + 0xc]
100181bd  fsubp   st(1)
100181bf  fmul    dword ptr [esp + 0x10]
100181c3  fstp    dword ptr [esi + 0x2c]
100181c6  fmul    dword ptr [esp + 0x14]
100181ca  fxch    st(1)
100181cc  fmul    dword ptr [esp + 0x18]
100181d0  fsubp   st(1)
100181d2  fmul    st(1)
100181d4  fstp    dword ptr [esi + 0x30]
100181d7  fld     dword ptr [esi + 0x18]
100181da  fsub    dword ptr [esi + 0x20]
100181dd  fld     dword ptr [esi + 0x1c]
100181e0  fsub    dword ptr [esi + 0x20]
100181e3  fld     st(0)
100181e5  fmul    dword ptr [esp + 8]
100181e9  fld     st(2)
100181eb  fmul    dword ptr [esp + 0xc]
100181ef  fsubp   st(1)
100181f1  fmul    dword ptr [esp + 0x10]
100181f5  fst     dword ptr [esp + 0x1c]
100181f9  fstp    dword ptr [esi + 0x34]
100181fc  fmul    dword ptr [esp + 0x14]
10018200  fxch    st(1)
10018202  fmul    dword ptr [esp + 0x18]
10018206  fsubp   st(1)
10018208  fmul    st(1)
1001820a  fstp    dword ptr [esi + 0x38]
1001820d  fld     dword ptr [esi + 0x2c]
10018210  fmul    dword ptr [0x10020184]
10018216  call    0x10018d10   ; __ftol
1001821b  fld     dword ptr [esp + 0x1c]
1001821f  fmul    dword ptr [0x10020184]
10018225  mov     dword ptr [esi + 0x64], eax
10018228  call    0x10018d10   ; __ftol
1001822d  mov     dword ptr [esi + 0x68], eax
10018230  test    byte ptr [0x10194340], 2
10018237  je      0x1001830f
1001823d  fld     dword ptr [edi + 0x14]
10018240  fsub    dword ptr [edi + 0x5c]
10018243  fld     dword ptr [edi + 0x38]
10018246  fsub    dword ptr [edi + 0x5c]
10018249  fld     st(0)
1001824b  fmul    dword ptr [esp + 8]
1001824f  fld     st(2)
10018251  fmul    dword ptr [esp + 0xc]
10018255  fsubp   st(1)
10018257  fmul    dword ptr [esp + 0x10]
1001825b  fstp    dword ptr [esi + 0x48]
1001825e  fmul    dword ptr [esp + 0x14]
10018262  fxch    st(1)
10018264  fmul    dword ptr [esp + 0x18]
10018268  fsubp   st(1)
1001826a  fmul    st(1)
1001826c  fstp    dword ptr [esi + 0x4c]
1001826f  fld     dword ptr [edi + 0x18]
10018272  fsub    dword ptr [edi + 0x60]
10018275  fld     dword ptr [edi + 0x3c]
10018278  fsub    dword ptr [edi + 0x60]
1001827b  fld     st(0)
1001827d  fmul    dword ptr [esp + 8]
10018281  fld     st(2)
10018283  fmul    dword ptr [esp + 0xc]
10018287  fsubp   st(1)
10018289  fmul    dword ptr [esp + 0x10]
1001828d  fstp    dword ptr [esi + 0x50]
10018290  fmul    dword ptr [esp + 0x14]
10018294  fxch    st(1)
10018296  fmul    dword ptr [esp + 0x18]
1001829a  fsubp   st(1)
1001829c  fmul    st(1)
1001829e  fstp    dword ptr [esi + 0x54]
100182a1  fld     dword ptr [edi + 0x1c]
100182a4  fsub    dword ptr [edi + 0x64]
100182a7  fld     dword ptr [edi + 0x40]
100182aa  fsub    dword ptr [edi + 0x64]
100182ad  fld     st(0)
100182af  fmul    dword ptr [esp + 8]
100182b3  fld     st(2)
100182b5  fmul    dword ptr [esp + 0xc]
100182b9  fsubp   st(1)
100182bb  fmul    dword ptr [esp + 0x10]
100182bf  fst     dword ptr [esp + 0x1c]
100182c3  fstp    dword ptr [esi + 0x58]
100182c6  fmul    dword ptr [esp + 0x14]
100182ca  fxch    st(1)
100182cc  fmul    dword ptr [esp + 0x18]
100182d0  fsubp   st(1)
100182d2  fmul    st(1)
100182d4  fstp    dword ptr [esi + 0x5c]
100182d7  fstp    st(0)
100182d9  fld     dword ptr [esi + 0x48]
100182dc  fmul    dword ptr [0x10020180]
100182e2  call    0x10018d10   ; __ftol
100182e7  fld     dword ptr [esi + 0x50]
100182ea  fmul    dword ptr [0x10020180]
100182f0  mov     dword ptr [esi + 0x6c], eax
100182f3  call    0x10018d10   ; __ftol
100182f8  fld     dword ptr [esp + 0x1c]
100182fc  fmul    dword ptr [0x10020180]
10018302  mov     dword ptr [esi + 0x70], eax
10018305  call    0x10018d10   ; __ftol
1001830a  mov     dword ptr [esi + 0x74], eax
1001830d  jmp     0x10018311
1001830f  fstp    st(0)
10018311  mov     eax, dword ptr [esi + 0x44]
10018314  test    eax, eax
10018316  jne     0x100183dc
1001831c  fld     dword ptr [esi + 0x28]
1001831f  fabs    
10018321  fld     dword ptr [esi + 0x24]
10018324  mov     al, byte ptr [0x10194340]
10018329  fabs    
1001832b  fxch    st(1)
1001832d  fxch    st(1)
1001832f  faddp   st(1)
10018331  test    al, 8
10018333  fstp    dword ptr [esp + 0x28]
10018337  je      0x10018354
10018339  mov     dword ptr [esi + 0x3c], 0x10
10018340  mov     dword ptr [esi + 0x40], 4
10018347  pop     edi
10018348  mov     eax, 1
1001834d  pop     esi
1001834e  add     esp, 0x1c
10018351  ret     8
10018354  fld     dword ptr [esp + 0x28]
10018358  fcomp   dword ptr [0x1002017c]
1001835e  fnstsw  ax
10018360  test    ah, 1
10018363  je      0x10018380
10018365  mov     dword ptr [esi + 0x3c], 0x80
1001836c  mov     dword ptr [esi + 0x40], 7
10018373  pop     edi
10018374  mov     eax, 1
10018379  pop     esi
1001837a  add     esp, 0x1c
1001837d  ret     8
10018380  fld     dword ptr [esp + 0x28]
10018384  fcomp   dword ptr [0x10020178]
1001838a  fnstsw  ax
1001838c  test    ah, 1
1001838f  je      0x100183ac
10018391  mov     dword ptr [esi + 0x3c], 0x40
10018398  mov     dword ptr [esi + 0x40], 6
1001839f  pop     edi
100183a0  mov     eax, 1
100183a5  pop     esi
100183a6  add     esp, 0x1c
100183a9  ret     8
100183ac  fld     dword ptr [esp + 0x28]
100183b0  fcomp   dword ptr [0x10020174]
100183b6  fnstsw  ax
100183b8  test    ah, 1
100183bb  je      0x10018339
100183c1  mov     dword ptr [esi + 0x3c], 0x20
100183c8  mov     dword ptr [esi + 0x40], 5
100183cf  pop     edi
100183d0  mov     eax, 1
100183d5  pop     esi
100183d6  add     esp, 0x1c
100183d9  ret     8
100183dc  mov     eax, dword ptr [esi + 0x7c]
100183df  mov     ecx, dword ptr [esi + 0x60]
100183e2  sar     eax, 8
100183e5  sar     ecx, 0xa
100183e8  imul    eax, ecx
100183eb  mov     ecx, dword ptr [esi + 0x64]
100183ee  mov     dword ptr [esi + 0x60], eax
100183f1  mov     eax, dword ptr [esi + 0x68]
100183f4  pop     edi
100183f5  sar     ecx, 4
100183f8  sar     eax, 4
100183fb  mov     dword ptr [esi + 0x64], ecx
100183fe  mov     dword ptr [esi + 0x68], eax
10018401  mov     eax, 1
10018406  pop     esi
10018407  add     esp, 0x1c
1001840a  ret     8

; ---- Edge_Step  0x10018410, 76 bytes
10018410  push    esi
10018411  mov     esi, edx
10018413  mov     eax, ecx
10018415  push    edi
10018416  test    ecx, ecx
10018418  cdq     
10018419  jl      0x10018433
1001841b  idiv    esi
1001841d  mov     edx, dword ptr [esp + 0xc]
10018421  pop     edi
10018422  mov     dword ptr [edx], eax
10018424  mov     eax, ecx
10018426  cdq     
10018427  idiv    esi
10018429  mov     eax, dword ptr [esp + 0xc]
1001842d  pop     esi
1001842e  mov     dword ptr [eax], edx
10018430  ret     8
10018433  idiv    esi
10018435  mov     edi, dword ptr [esp + 0xc]
10018439  mov     dword ptr [edi], eax
1001843b  mov     eax, ecx
1001843d  neg     eax
1001843f  cdq     
10018440  idiv    esi
10018442  mov     eax, dword ptr [esp + 0x10]
10018446  test    edx, edx
10018448  mov     dword ptr [eax], edx
1001844a  je      0x10018457
1001844c  mov     edx, dword ptr [edi]
1001844e  dec     edx
1001844f  mov     dword ptr [edi], edx
10018451  mov     ecx, dword ptr [eax]
10018453  sub     esi, ecx
10018455  mov     dword ptr [eax], esi
10018457  pop     edi
10018458  pop     esi
10018459  ret     8

; ---- Edge_Setup  0x10018460, 844 bytes
10018460  sub     esp, 0x10
10018463  mov     eax, dword ptr [esp + 0x18]
10018467  push    ebx
10018468  push    ebp
10018469  mov     ebp, dword ptr [esp + 0x1c]
1001846d  lea     eax, [eax + eax*8]
10018470  push    esi
10018471  push    edi
10018472  mov     edi, edx
10018474  fld     dword ptr [ebp + eax*4 + 4]
10018478  fmul    dword ptr [0x100201ac]
1001847e  lea     ebx, [ebp + eax*4]
10018482  mov     esi, ecx
10018484  mov     dword ptr [esp + 0x10], 0
1001848c  mov     dword ptr [esp + 0x1c], ebx
10018490  call    0x10018d10   ; __ftol
10018495  mov     dword ptr [esp + 0x24], eax
10018499  mov     eax, dword ptr [esp + 0x2c]
1001849d  lea     ecx, [eax + eax*8]
100184a0  fld     dword ptr [ebp + ecx*4 + 4]
100184a4  fmul    dword ptr [0x100201ac]
100184aa  lea     eax, [ebp + ecx*4]
100184ae  mov     dword ptr [esp + 0x2c], eax
100184b2  call    0x10018d10   ; __ftol
100184b7  mov     ecx, dword ptr [esp + 0x24]
100184bb  mov     ebp, eax
100184bd  call    0x100187b0   ; Edge_Helper
100184c2  mov     ecx, ebp
100184c4  mov     dword ptr [esi + 0x64], eax
100184c7  call    0x100187b0   ; Edge_Helper
100184cc  mov     ecx, dword ptr [esi + 0x64]
100184cf  sub     eax, ecx
100184d1  mov     dword ptr [esp + 0x14], ecx
100184d5  mov     dword ptr [esi + 0x68], eax
100184d8  je      0x100187a2
100184de  sub     ebp, dword ptr [esp + 0x24]
100184e2  test    ebp, ebp
100184e4  mov     dword ptr [esp + 0x18], ebp
100184e8  jle     0x1001855e
100184ea  fld     dword ptr [ebx]
100184ec  fmul    dword ptr [0x100201ac]
100184f2  call    0x10018d10   ; __ftol
100184f7  mov     edx, dword ptr [esp + 0x2c]
100184fb  mov     ebx, eax
100184fd  mov     dword ptr [esp + 0x10], ebx
10018501  fld     dword ptr [edx]
10018503  fmul    dword ptr [0x100201a8]
10018509  call    0x10018d10   ; __ftol
1001850e  neg     ebx
10018510  mov     ecx, dword ptr [esp + 0x24]
10018514  sub     ebx, eax
10018516  lea     eax, [esi + 0x18]
10018519  push    eax
1001851a  mov     eax, dword ptr [esp + 0x18]
1001851e  shl     eax, 4
10018521  sub     eax, ecx
10018523  mov     ecx, dword ptr [esp + 0x14]
10018527  add     ecx, 0x10
1001852a  imul    eax, ebx
1001852d  imul    ecx, dword ptr [esp + 0x1c]
10018532  shl     ebp, 4
10018535  push    esi
10018536  mov     edx, ebp
10018538  lea     ecx, [eax + ecx - 1]
1001853c  call    0x10018410   ; Edge_Step
10018541  lea     edx, [esi + 0x10]
10018544  lea     eax, [esi + 4]
10018547  mov     ecx, ebx
10018549  push    edx
1001854a  push    eax
1001854b  mov     edx, ebp
1001854d  shl     ecx, 4
10018550  call    0x10018410   ; Edge_Step
10018555  mov     dword ptr [esi + 0x14], ebp
10018558  mov     ebx, dword ptr [esp + 0x1c]
1001855c  jmp     0x1001856e
1001855e  mov     dword ptr [esi + 4], 0
10018565  fld     dword ptr [ebx]
10018567  call    0x10018d10   ; __ftol
1001856c  mov     dword ptr [esi], eax
1001856e  mov     eax, dword ptr [esp + 0x30]
10018572  test    eax, eax
10018574  je      0x100187a2
1001857a  fild    dword ptr [esi]
1001857c  fild    dword ptr [esp + 0x10]
10018580  test    dword ptr [0x10194340], 0x101
1001858a  fmul    dword ptr [0x100201a4]
10018590  fsubp   st(1)
10018592  fild    dword ptr [esi + 0x64]
10018595  fild    dword ptr [esp + 0x24]
10018599  fmul    dword ptr [0x100201a4]
1001859f  fsubp   st(1)
100185a1  je      0x100185e3
100185a3  mov     ebp, dword ptr [esp + 0x28]
100185a7  fld     st(0)
100185a9  fmul    dword ptr [edi + 0x28]
100185ac  fadd    dword ptr [edi + ebp*4]
100185af  fld     st(2)
100185b1  fmul    dword ptr [edi + 0x24]
100185b4  faddp   st(1)
100185b6  fmul    dword ptr [0x1002018c]
100185bc  call    0x10018d10   ; __ftol
100185c1  fild    dword ptr [esi + 4]
100185c4  mov     dword ptr [esi + 0x1c], eax
100185c7  fmul    dword ptr [edi + 0x24]
100185ca  fadd    dword ptr [edi + 0x28]
100185cd  fmul    dword ptr [0x1002018c]
100185d3  call    0x10018d10   ; __ftol
100185d8  mov     dword ptr [esi + 0x20], eax
100185db  mov     eax, dword ptr [edi + 0x60]
100185de  mov     dword ptr [esi + 0x4c], eax
100185e1  jmp     0x100185e7
100185e3  mov     ebp, dword ptr [esp + 0x28]
100185e7  test    byte ptr [0x10194340], 1
100185ee  je      0x10018665
100185f0  fld     st(0)
100185f2  fmul    dword ptr [edi + 0x30]
100185f5  fadd    dword ptr [edi + ebp*4 + 0xc]
100185f9  fld     st(2)
100185fb  fmul    dword ptr [edi + 0x2c]
100185fe  faddp   st(1)
10018600  fmul    dword ptr [0x10020184]
10018606  call    0x10018d10   ; __ftol
1001860b  fild    dword ptr [esi + 4]
1001860e  mov     dword ptr [esi + 0x24], eax
10018611  fld     st(0)
10018613  fmul    dword ptr [edi + 0x2c]
10018616  fadd    dword ptr [edi + 0x30]
10018619  fmul    dword ptr [0x10020184]
1001861f  call    0x10018d10   ; __ftol
10018624  mov     dword ptr [esi + 0x28], eax
10018627  mov     ecx, dword ptr [edi + 0x64]
1001862a  fld     st(1)
1001862c  mov     dword ptr [esi + 0x50], ecx
1001862f  fmul    dword ptr [edi + 0x38]
10018632  fadd    dword ptr [edi + ebp*4 + 0x18]
10018636  fld     st(3)
10018638  fmul    dword ptr [edi + 0x34]
1001863b  faddp   st(1)
1001863d  fmul    dword ptr [0x10020184]
10018643  call    0x10018d10   ; __ftol
10018648  mov     dword ptr [esi + 0x2c], eax
1001864b  fmul    dword ptr [edi + 0x34]
1001864e  fadd    dword ptr [edi + 0x38]
10018651  fmul    dword ptr [0x10020184]
10018657  call    0x10018d10   ; __ftol
1001865c  mov     dword ptr [esi + 0x30], eax
1001865f  mov     edx, dword ptr [edi + 0x68]
10018662  mov     dword ptr [esi + 0x54], edx
10018665  test    byte ptr [0x10194340], 2
1001866c  je      0x1001873a
10018672  fld     dword ptr [ebx + 0x14]
10018675  fld     st(2)
10018677  fmul    dword ptr [edi + 0x48]
1001867a  faddp   st(1)
1001867c  fld     st(1)
1001867e  fmul    dword ptr [edi + 0x4c]
10018681  faddp   st(1)
10018683  fadd    dword ptr [0x10020188]
10018689  fmul    dword ptr [0x10020180]
1001868f  call    0x10018d10   ; __ftol
10018694  fild    dword ptr [esi + 4]
10018697  mov     dword ptr [esi + 0x34], eax
1001869a  fld     st(0)
1001869c  fmul    dword ptr [edi + 0x48]
1001869f  fadd    dword ptr [edi + 0x4c]
100186a2  fmul    dword ptr [0x10020180]
100186a8  call    0x10018d10   ; __ftol
100186ad  mov     dword ptr [esi + 0x38], eax
100186b0  mov     eax, dword ptr [edi + 0x6c]
100186b3  mov     dword ptr [esi + 0x58], eax
100186b6  fld     dword ptr [ebx + 0x18]
100186b9  fld     st(3)
100186bb  fmul    dword ptr [edi + 0x50]
100186be  faddp   st(1)
100186c0  fld     st(2)
100186c2  fmul    dword ptr [edi + 0x54]
100186c5  faddp   st(1)
100186c7  fadd    dword ptr [0x10020188]
100186cd  fmul    dword ptr [0x10020180]
100186d3  call    0x10018d10   ; __ftol
100186d8  fld     st(0)
100186da  mov     dword ptr [esi + 0x3c], eax
100186dd  fmul    dword ptr [edi + 0x50]
100186e0  fadd    dword ptr [edi + 0x54]
100186e3  fmul    dword ptr [0x10020180]
100186e9  call    0x10018d10   ; __ftol
100186ee  mov     dword ptr [esi + 0x40], eax
100186f1  mov     ecx, dword ptr [edi + 0x70]
100186f4  mov     dword ptr [esi + 0x5c], ecx
100186f7  fld     dword ptr [ebx + 0x1c]
100186fa  fxch    st(3)
100186fc  fmul    dword ptr [edi + 0x58]
100186ff  faddp   st(3)
10018701  fxch    st(1)
10018703  fmul    dword ptr [edi + 0x5c]
10018706  faddp   st(2)
10018708  fxch    st(1)
1001870a  fadd    dword ptr [0x10020188]
10018710  fmul    dword ptr [0x10020180]
10018716  call    0x10018d10   ; __ftol
1001871b  mov     dword ptr [esi + 0x44], eax
1001871e  fmul    dword ptr [edi + 0x58]
10018721  fadd    dword ptr [edi + 0x5c]
10018724  fmul    dword ptr [0x10020180]
1001872a  call    0x10018d10   ; __ftol
1001872f  mov     dword ptr [esi + 0x48], eax
10018732  mov     edx, dword ptr [edi + 0x74]
10018735  mov     dword ptr [esi + 0x60], edx
10018738  jmp     0x1001873e
1001873a  fstp    st(0)
1001873c  fstp    st(0)
1001873e  mov     eax, dword ptr [edi + 0x44]
10018741  test    eax, eax
10018743  je      0x100187a2
10018745  test    dword ptr [0x10194340], 0x101
1001874f  je      0x10018775
10018751  mov     eax, dword ptr [esi + 0x1c]
10018754  mov     ecx, dword ptr [edi + 0x7c]
10018757  sar     eax, 0xa
1001875a  sar     ecx, 8
1001875d  imul    eax, ecx
10018760  mov     edx, dword ptr [esi + 0x20]
10018763  mov     dword ptr [esi + 0x1c], eax
10018766  mov     eax, dword ptr [edi + 0x7c]
10018769  sar     edx, 0xa
1001876c  sar     eax, 8
1001876f  imul    edx, eax
10018772  mov     dword ptr [esi + 0x20], edx
10018775  test    byte ptr [0x10194340], 1
1001877c  je      0x100187a2
1001877e  mov     edi, dword ptr [esi + 0x24]
10018781  mov     edx, dword ptr [esi + 0x28]
10018784  mov     ecx, dword ptr [esi + 0x2c]
10018787  mov     eax, dword ptr [esi + 0x30]
1001878a  sar     edi, 4
1001878d  sar     edx, 4
10018790  sar     ecx, 4
10018793  sar     eax, 4
10018796  mov     dword ptr [esi + 0x24], edi
10018799  mov     dword ptr [esi + 0x28], edx
1001879c  mov     dword ptr [esi + 0x2c], ecx
1001879f  mov     dword ptr [esi + 0x30], eax
100187a2  pop     edi
100187a3  pop     esi
100187a4  pop     ebp
100187a5  pop     ebx
100187a6  add     esp, 0x10
100187a9  ret     0x10

; ---- Edge_Helper  0x100187b0, 52 bytes
100187b0  lea     eax, [ecx + 0xf]
100187b3  test    eax, eax
100187b5  jl      0x100187c1
100187b7  cdq     
100187b8  and     edx, 0xf
100187bb  add     eax, edx
100187bd  sar     eax, 4
100187c0  ret     
100187c1  mov     ecx, eax
100187c3  neg     ecx
100187c5  and     ecx, 0x8000000f
100187cb  jns     0x100187d2
100187cd  dec     ecx
100187ce  or      ecx, 0xfffffff0
100187d1  inc     ecx
100187d2  neg     ecx
100187d4  cdq     
100187d5  sbb     ecx, ecx
100187d7  and     edx, 0xf
100187da  add     eax, edx
100187dc  neg     ecx
100187de  sar     eax, 4
100187e1  sub     eax, ecx
100187e3  ret     
