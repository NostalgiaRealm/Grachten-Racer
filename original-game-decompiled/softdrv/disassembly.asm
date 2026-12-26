; SoftDrv.dll: address-labelled disassembly made by scripts/make_program_listing.py (capstone).
; Names are ours unless functions.tsv says otherwise. The library code is left out: see functions.tsv.

; ---- DDraw_Shutdown  0x10001080, 109 bytes
10001080  mov     eax, dword ptr [0x102bc9e8]
10001085  push    esi
10001086  xor     esi, esi
10001088  cmp     eax, esi
1000108a  je      0x100010de
1000108c  mov     ecx, dword ptr [esp + 8]
10001090  mov     eax, dword ptr [ecx + 0x1458]
10001096  lea     eax, [eax + eax*2]
10001099  test    byte ptr [ecx + eax*8 + 0x864], 0x40
100010a1  jne     0x100010b2
100010a3  mov     eax, dword ptr [0x102bc9e4]
100010a8  cmp     eax, esi
100010aa  je      0x100010b8
100010ac  mov     ecx, dword ptr [eax]
100010ae  push    eax
100010af  call    dword ptr [ecx + 8]
100010b2  mov     dword ptr [0x102bc9e4], esi
100010b8  mov     eax, dword ptr [0x102bc9f0]
100010bd  cmp     eax, esi
100010bf  je      0x100010cd
100010c1  mov     edx, dword ptr [eax]
100010c3  push    eax
100010c4  call    dword ptr [edx + 8]
100010c7  mov     dword ptr [0x102bc9f0], esi
100010cd  mov     eax, dword ptr [0x102bc9e8]
100010d2  push    eax
100010d3  mov     ecx, dword ptr [eax]
100010d5  call    dword ptr [ecx + 8]
100010d8  mov     dword ptr [0x102bc9e8], esi
100010de  mov     edx, dword ptr [0x102bc9ec]
100010e4  push    edx
100010e5  call    dword ptr [0x1002a048]   ; KERNEL32.dll!FreeLibrary
100010eb  pop     esi
100010ec  ret     

; ---- DDraw_RestoreAll  0x100010f0, 148 bytes
100010f0  mov     eax, dword ptr [0x102bc9e8]
100010f5  mov     edx, dword ptr [0x10067938]
100010fb  push    0x11
100010fd  push    edx
100010fe  mov     ecx, dword ptr [eax]
10001100  push    eax
10001101  call    dword ptr [ecx + 0x50]
10001104  test    eax, eax
10001106  je      0x1000111f
10001108  push    eax
10001109  call    0x10001fc0   ; DDraw_ErrorText
1000110e  push    eax
1000110f  push    0x1002c0c0   ; 'Error During SetCooperativeLevel() in RestoreAll()\n%s\n'
10001114  call    0x10006890   ; Debug_Print
10001119  add     esp, 0xc
1000111c  xor     eax, eax
1000111e  ret     
1000111f  mov     edx, dword ptr [0x1002f920]
10001125  mov     eax, dword ptr [0x102bc9e8]
1000112a  push    0
1000112c  push    0
1000112e  mov     ecx, dword ptr [eax]
10001130  push    edx
10001131  mov     edx, dword ptr [0x10067928]
10001137  push    edx
10001138  mov     edx, dword ptr [0x1006792c]
1000113e  push    edx
1000113f  push    eax
10001140  call    dword ptr [ecx + 0x54]
10001143  test    eax, eax
10001145  je      0x1000115e
10001147  push    eax
10001148  call    0x10001fc0   ; DDraw_ErrorText
1000114d  push    eax
1000114e  push    0x1002c08c   ; 'Error During SetDisplayMode() in RestoreAll()\n%s\n'
10001153  call    0x10006890   ; Debug_Print
10001158  add     esp, 0xc
1000115b  xor     eax, eax
1000115d  ret     
1000115e  mov     eax, dword ptr [0x102bc9e8]
10001163  push    eax
10001164  mov     ecx, dword ptr [eax]
10001166  call    dword ptr [ecx + 0x64]
10001169  test    eax, eax
1000116b  je      0x10001181
1000116d  push    eax
1000116e  call    0x10001fc0   ; DDraw_ErrorText
10001173  push    eax
10001174  push    0x1002c054   ; 'Error During RestoreAllSurfaces() in RestoreAll()\n%s\n'
10001179  call    0x10006890   ; Debug_Print
1000117e  add     esp, 0xc
10001181  xor     eax, eax
10001183  ret     

; ---- sub_10001190  0x10001190, 10 bytes
10001190  mov     eax, dword ptr [esp + 4]
10001194  mov     dword ptr [0x10067938], eax
10001199  ret     

; ---- LockDDrawBackBuffer  0x100011a0, 356 bytes
100011a0  mov     eax, dword ptr [0x1002c030]
100011a5  sub     esp, 0x7c
100011a8  test    eax, eax
100011aa  push    ebx
100011ab  push    esi
100011ac  push    edi
100011ad  jne     0x100011bb
100011af  pop     edi
100011b0  pop     esi
100011b1  mov     eax, 1
100011b6  pop     ebx
100011b7  add     esp, 0x7c
100011ba  ret     
100011bb  xor     eax, eax
100011bd  lea     edx, [esp + 0xc]
100011c1  mov     dword ptr [esp + 0xc], eax
100011c5  mov     dword ptr [esp + 0xc], 0x7c
100011cd  mov     dword ptr [esp + 0x10], eax
100011d1  mov     dword ptr [esp + 0x10], 6
100011d9  mov     dword ptr [esp + 0x14], eax
100011dd  push    edx
100011de  mov     dword ptr [esp + 0x1c], eax
100011e2  mov     eax, dword ptr [0x102bc9e4]
100011e7  push    eax
100011e8  mov     ecx, dword ptr [eax]
100011ea  call    dword ptr [ecx + 0x58]
100011ed  mov     edi, dword ptr [esp + 0x90]
100011f4  mov     eax, dword ptr [esp + 0x18]
100011f8  cmp     eax, dword ptr [edi + 8]
100011fb  jl      0x100012c1
10001201  mov     ecx, dword ptr [esp + 0x14]
10001205  mov     eax, dword ptr [edi + 0xc]
10001208  cmp     ecx, eax
1000120a  jl      0x100012c1
10001210  mov     ebx, dword ptr [0x1002a040]   ; KERNEL32.dll!SleepEx
10001216  mov     eax, dword ptr [0x102bc9e4]
1000121b  push    0
1000121d  lea     ecx, [esp + 0x10]
10001221  push    0
10001223  mov     edx, dword ptr [eax]
10001225  push    ecx
10001226  push    edi
10001227  push    eax
10001228  call    dword ptr [edx + 0x64]
1000122b  test    eax, eax
1000122d  je      0x1000129b
1000122f  cmp     eax, 0x887601c2
10001234  jne     0x10001248
10001236  call    0x100010f0   ; DDraw_RestoreAll
1000123b  mov     esi, eax
1000123d  test    esi, esi
1000123f  jne     0x10001257
10001241  push    eax
10001242  push    5
10001244  call    ebx
10001246  jmp     0x10001216
10001248  cmp     eax, 0x8876021c
1000124d  jne     0x1000127e
1000124f  push    0
10001251  push    5
10001253  call    ebx
10001255  jmp     0x10001216
10001257  push    0x1002c1f0   ; 'Error During Lock() in LockDDrawBackBuffer()...\n'
1000125c  call    0x10006890   ; Debug_Print
10001261  push    esi
10001262  call    0x10001fc0   ; DDraw_ErrorText
10001267  push    eax
10001268  push    0x1002c1b0   ; 'DirectDraw Surfaces were lost and could not be restored : %s\n'
1000126d  call    0x10006890   ; Debug_Print
10001272  add     esp, 0x10
10001275  xor     eax, eax
10001277  pop     edi
10001278  pop     esi
10001279  pop     ebx
1000127a  add     esp, 0x7c
1000127d  ret     
1000127e  push    eax
1000127f  call    0x10001fc0   ; DDraw_ErrorText
10001284  push    eax
10001285  push    0x1002c17c   ; 'Error During Lock() in LockDDrawBackBuffer() : %s\n'
1000128a  call    0x10006890   ; Debug_Print
1000128f  add     esp, 0xc
10001292  xor     eax, eax
10001294  pop     edi
10001295  pop     esi
10001296  pop     ebx
10001297  add     esp, 0x7c
1000129a  ret     
1000129b  mov     eax, dword ptr [esp + 0x8c]
100012a2  mov     edx, dword ptr [esp + 0x30]
100012a6  mov     ecx, dword ptr [esp + 0x1c]
100012aa  pop     edi
100012ab  mov     dword ptr [eax + 4], edx
100012ae  mov     dword ptr [eax + 0x10], ecx
100012b1  mov     eax, 1
100012b6  pop     esi
100012b7  mov     dword ptr [0x10067948], eax
100012bc  pop     ebx
100012bd  add     esp, 0x7c
100012c0  ret     
100012c1  push    0x1002c128   ; 'ERROR:  World render rect passed by the engine is larger than the drawing surface.\n'
100012c6  call    0x10006890   ; Debug_Print
100012cb  mov     edx, dword ptr [edi + 0xc]
100012ce  mov     eax, dword ptr [edi + 8]
100012d1  mov     ecx, dword ptr [edi + 4]
100012d4  push    edx
100012d5  mov     edx, dword ptr [edi]
100012d7  push    eax
100012d8  push    ecx
100012d9  push    edx
100012da  push    0x1002c10c   ; 'WorldRect: %d, %d, %d, %d\n'
100012df  call    0x10006890   ; Debug_Print
100012e4  mov     eax, dword ptr [esp + 0x2c]
100012e8  mov     ecx, dword ptr [esp + 0x30]
100012ec  push    eax
100012ed  push    ecx
100012ee  push    0x1002c0f8   ; 'Surface:  %d, %d\n'
100012f3  call    0x10006890   ; Debug_Print
100012f8  add     esp, 0x24
100012fb  xor     eax, eax
100012fd  pop     edi
100012fe  pop     esi
100012ff  pop     ebx
10001300  add     esp, 0x7c
10001303  ret     

; ---- UnlockDDrawBackBuffer  0x10001310, 159 bytes
10001310  mov     eax, dword ptr [0x1002c030]
10001315  push    esi
10001316  test    eax, eax
10001318  push    edi
10001319  je      0x100013a7
1000131f  mov     edi, dword ptr [0x1002a040]   ; KERNEL32.dll!SleepEx
10001325  mov     eax, dword ptr [0x102bc9e4]
1000132a  push    0
1000132c  push    eax
1000132d  mov     ecx, dword ptr [eax]
1000132f  call    dword ptr [ecx + 0x80]
10001335  test    eax, eax
10001337  je      0x1000139d
10001339  cmp     eax, 0x887601c2
1000133e  jne     0x10001352
10001340  call    0x100010f0   ; DDraw_RestoreAll
10001345  mov     esi, eax
10001347  test    esi, esi
10001349  jne     0x10001361
1000134b  push    eax
1000134c  push    5
1000134e  call    edi
10001350  jmp     0x10001325
10001352  cmp     eax, 0x8876021c
10001357  jne     0x10001384
10001359  push    0
1000135b  push    5
1000135d  call    edi
1000135f  jmp     0x10001325
10001361  push    0x1002c25c   ; 'Error During Unlock() in UnlockDDrawBackBuffer()...\n'
10001366  call    0x10006890   ; Debug_Print
1000136b  push    esi
1000136c  call    0x10001fc0   ; DDraw_ErrorText
10001371  push    eax
10001372  push    0x1002c1b0   ; 'DirectDraw Surfaces were lost and could not be restored : %s\n'
10001377  call    0x10006890   ; Debug_Print
1000137c  add     esp, 0x10
1000137f  xor     eax, eax
10001381  pop     edi
10001382  pop     esi
10001383  ret     
10001384  push    eax
10001385  call    0x10001fc0   ; DDraw_ErrorText
1000138a  push    eax
1000138b  push    0x1002c224   ; 'Error During Unlock() in UnlockDDrawBackBuffer() : %s\n'
10001390  call    0x10006890   ; Debug_Print
10001395  add     esp, 0xc
10001398  xor     eax, eax
1000139a  pop     edi
1000139b  pop     esi
1000139c  ret     
1000139d  mov     dword ptr [0x10067948], 0
100013a7  pop     edi
100013a8  mov     eax, 1
100013ad  pop     esi
100013ae  ret     

; ---- RefreshDDraw  0x100013b0, 631 bytes
100013b0  mov     eax, dword ptr [0x1002c030]
100013b5  sub     esp, 0x7c
100013b8  test    eax, eax
100013ba  push    esi
100013bb  push    edi
100013bc  je      0x1000161c
100013c2  xor     eax, eax
100013c4  mov     edi, 0x7c
100013c9  mov     dword ptr [esp + 8], eax
100013cd  mov     esi, 6
100013d2  mov     dword ptr [esp + 0xc], eax
100013d6  lea     edx, [esp + 8]
100013da  mov     dword ptr [esp + 0x10], eax
100013de  mov     dword ptr [esp + 8], edi
100013e2  mov     dword ptr [esp + 0x14], eax
100013e6  mov     eax, dword ptr [0x102bc9e4]
100013eb  mov     dword ptr [esp + 0xc], esi
100013ef  push    edx
100013f0  mov     ecx, dword ptr [eax]
100013f2  push    eax
100013f3  call    dword ptr [ecx + 0x58]
100013f6  xor     eax, eax
100013f8  lea     edx, [esp + 8]
100013fc  mov     dword ptr [esp + 8], eax
10001400  mov     dword ptr [esp + 8], edi
10001404  mov     dword ptr [esp + 0xc], eax
10001408  mov     dword ptr [esp + 0xc], esi
1000140c  mov     dword ptr [esp + 0x10], eax
10001410  push    edx
10001411  mov     dword ptr [esp + 0x18], eax
10001415  mov     eax, dword ptr [0x102bc9f0]
1000141a  push    eax
1000141b  mov     ecx, dword ptr [eax]
1000141d  call    dword ptr [ecx + 0x58]
10001420  mov     eax, dword ptr [esp + 0x8c]
10001427  mov     eax, dword ptr [eax + 0x10]
1000142a  test    al, 2
1000142c  je      0x100014a8
1000142e  test    al, 0x10
10001430  je      0x100014a8
10001432  mov     edi, dword ptr [0x1002a040]   ; KERNEL32.dll!SleepEx
10001438  mov     edx, dword ptr [0x102bc9e4]
1000143e  mov     eax, dword ptr [0x102bc9f0]
10001443  push    0
10001445  push    0
10001447  mov     ecx, dword ptr [eax]
10001449  push    edx
1000144a  push    0
1000144c  push    0
1000144e  push    eax
1000144f  call    dword ptr [ecx + 0x1c]
10001452  test    eax, eax
10001454  je      0x1000161c
1000145a  cmp     eax, 0x887601c2
1000145f  jne     0x10001473
10001461  call    0x100010f0   ; DDraw_RestoreAll
10001466  mov     esi, eax
10001468  test    esi, esi
1000146a  jne     0x10001482
1000146c  push    eax
1000146d  push    5
1000146f  call    edi
10001471  jmp     0x10001438
10001473  cmp     eax, 0x8876021c
10001478  jne     0x1000148c
1000147a  push    0
1000147c  push    5
1000147e  call    edi
10001480  jmp     0x10001438
10001482  push    0x1002c3e4   ; 'Error During BltFast() in RefreshDDraw()...\n'
10001487  jmp     0x100015df
1000148c  push    eax
1000148d  call    0x10001fc0   ; DDraw_ErrorText
10001492  push    eax
10001493  push    0x1002c3b4   ; 'Error During BltFast() in RefreshDDraw() : %s\n'
10001498  call    0x10006890   ; Debug_Print
1000149d  add     esp, 0xc
100014a0  xor     eax, eax
100014a2  pop     edi
100014a3  pop     esi
100014a4  add     esp, 0x7c
100014a7  ret     
100014a8  test    al, 0x40
100014aa  je      0x1000151c
100014ac  mov     edi, dword ptr [0x1002a040]   ; KERNEL32.dll!SleepEx
100014b2  mov     eax, dword ptr [0x102bc9f0]
100014b7  mov     edx, dword ptr [0x102bc9e4]
100014bd  push    8
100014bf  push    edx
100014c0  mov     ecx, dword ptr [eax]
100014c2  push    eax
100014c3  call    dword ptr [ecx + 0x2c]
100014c6  test    eax, eax
100014c8  je      0x1000161c
100014ce  cmp     eax, 0x887601c2
100014d3  jne     0x100014e7
100014d5  call    0x100010f0   ; DDraw_RestoreAll
100014da  mov     esi, eax
100014dc  test    esi, esi
100014de  jne     0x100014f6
100014e0  push    eax
100014e1  push    5
100014e3  call    edi
100014e5  jmp     0x100014b2
100014e7  cmp     eax, 0x8876021c
100014ec  jne     0x10001500
100014ee  push    0
100014f0  push    5
100014f2  call    edi
100014f4  jmp     0x100014b2
100014f6  push    0x1002c388   ; 'Error During Flip() in RefreshDDraw()...\n'
100014fb  jmp     0x100015df
10001500  push    eax
10001501  call    0x10001fc0   ; DDraw_ErrorText
10001506  push    eax
10001507  push    0x1002c35c   ; 'Error During Flip() in RefreshDDraw() : %s\n'
1000150c  call    0x10006890   ; Debug_Print
10001511  add     esp, 0xc
10001514  xor     eax, eax
10001516  pop     edi
10001517  pop     esi
10001518  add     esp, 0x7c
1000151b  ret     
1000151c  mov     edi, dword ptr [0x1002a040]   ; KERNEL32.dll!SleepEx
10001522  test    ah, 2
10001525  je      0x10001594
10001527  mov     eax, dword ptr [0x102bc9f0]
1000152c  mov     edx, dword ptr [0x102bc9e4]
10001532  push    0
10001534  push    0
10001536  mov     ecx, dword ptr [eax]
10001538  push    0
1000153a  push    edx
1000153b  push    0
1000153d  push    eax
1000153e  call    dword ptr [ecx + 0x14]
10001541  test    eax, eax
10001543  je      0x1000161c
10001549  cmp     eax, 0x887601c2
1000154e  jne     0x10001562
10001550  call    0x100010f0   ; DDraw_RestoreAll
10001555  mov     esi, eax
10001557  test    esi, esi
10001559  jne     0x10001571
1000155b  push    eax
1000155c  push    5
1000155e  call    edi
10001560  jmp     0x10001527
10001562  cmp     eax, 0x8876021c
10001567  jne     0x10001578
10001569  push    0
1000156b  push    5
1000156d  call    edi
1000156f  jmp     0x10001527
10001571  push    0x1002c324   ; 'Error During StretchMode Blt() in RefreshDDraw()...\n'
10001576  jmp     0x100015df
10001578  push    eax
10001579  call    0x10001fc0   ; DDraw_ErrorText
1000157e  push    eax
1000157f  push    0x1002c2ec   ; 'Error During StretchMode Blt() in RefreshDDraw() : %s\n'
10001584  call    0x10006890   ; Debug_Print
10001589  add     esp, 0xc
1000158c  xor     eax, eax
1000158e  pop     edi
1000158f  pop     esi
10001590  add     esp, 0x7c
10001593  ret     
10001594  mov     eax, dword ptr [0x102bc9f0]
10001599  mov     edx, dword ptr [0x102bc9e4]
1000159f  push    0
100015a1  push    0
100015a3  mov     ecx, dword ptr [eax]
100015a5  push    0
100015a7  push    edx
100015a8  push    0
100015aa  push    eax
100015ab  call    dword ptr [ecx + 0x14]
100015ae  test    eax, eax
100015b0  je      0x1000161c
100015b2  cmp     eax, 0x887601c2
100015b7  jne     0x100015cb
100015b9  call    0x100010f0   ; DDraw_RestoreAll
100015be  mov     esi, eax
100015c0  test    esi, esi
100015c2  jne     0x100015da
100015c4  push    eax
100015c5  push    5
100015c7  call    edi
100015c9  jmp     0x10001594
100015cb  cmp     eax, 0x8876021c
100015d0  jne     0x10001600
100015d2  push    0
100015d4  push    5
100015d6  call    edi
100015d8  jmp     0x10001594
100015da  push    0x1002c2c0   ; 'Error During Blt() in RefreshDDraw()...\n'
100015df  call    0x10006890   ; Debug_Print
100015e4  push    esi
100015e5  call    0x10001fc0   ; DDraw_ErrorText
100015ea  push    eax
100015eb  push    0x1002c1b0   ; 'DirectDraw Surfaces were lost and could not be restored : %s\n'
100015f0  call    0x10006890   ; Debug_Print
100015f5  add     esp, 0x10
100015f8  xor     eax, eax
100015fa  pop     edi
100015fb  pop     esi
100015fc  add     esp, 0x7c
100015ff  ret     
10001600  push    eax
10001601  call    0x10001fc0   ; DDraw_ErrorText
10001606  push    eax
10001607  push    0x1002c294   ; 'Error During Blt() in RefreshDDraw() : %s\n'
1000160c  call    0x10006890   ; Debug_Print
10001611  add     esp, 0xc
10001614  xor     eax, eax
10001616  pop     edi
10001617  pop     esi
10001618  add     esp, 0x7c
1000161b  ret     
1000161c  pop     edi
1000161d  mov     eax, 1
10001622  pop     esi
10001623  add     esp, 0x7c
10001626  ret     

; ---- sub_10001630  0x10001630, 1209 bytes
10001630  sub     esp, 0x8c
10001636  push    ebx
10001637  mov     ebx, dword ptr [esp + 0x98]
1000163e  push    ebp
1000163f  push    esi
10001640  push    edi
10001641  mov     edi, dword ptr [esp + 0xa0]
10001648  lea     eax, [edi + edi*2]
1000164b  lea     esi, [ebx + eax*8]
1000164e  mov     eax, dword ptr [ebx + eax*8 + 0x860]
10001655  test    ah, 2
10001658  je      0x100016e2
1000165e  mov     ecx, dword ptr [esi + 0x854]
10001664  cmp     ecx, 0x280
1000166a  ja      0x100016af
1000166c  jne     0x1000167e
1000166e  lea     edx, [edi + edi*2 + 0x10b]
10001675  cmp     dword ptr [ebx + edx*8], 0x1e0
1000167c  ja      0x100016af
1000167e  mov     edx, dword ptr [esi + 0x868]
10001684  mov     eax, dword ptr [0x102bc9e8]
10001689  push    0
1000168b  push    0
1000168d  mov     ecx, dword ptr [eax]
1000168f  push    edx
10001690  push    0x1e0
10001695  push    0x280
1000169a  push    eax
1000169b  call    dword ptr [ecx + 0x54]
1000169e  mov     ecx, dword ptr [esi + 0x864]
100016a4  or      ch, 2
100016a7  mov     dword ptr [esi + 0x864], ecx
100016ad  jmp     0x1000170a
100016af  mov     ebp, dword ptr [esi + 0x868]
100016b5  mov     eax, dword ptr [0x102bc9e8]
100016ba  push    0
100016bc  push    0
100016be  mov     edx, dword ptr [eax]
100016c0  push    ebp
100016c1  lea     ebp, [edi + edi*2 + 0x10b]
100016c8  mov     ebp, dword ptr [ebx + ebp*8]
100016cb  push    ebp
100016cc  push    ecx
100016cd  push    eax
100016ce  call    dword ptr [edx + 0x54]
100016d1  mov     ecx, dword ptr [esi + 0x864]
100016d7  or      ch, 2
100016da  mov     dword ptr [esi + 0x864], ecx
100016e0  jmp     0x1000170a
100016e2  mov     edx, dword ptr [esi + 0x868]
100016e8  mov     eax, dword ptr [0x102bc9e8]
100016ed  push    0
100016ef  push    0
100016f1  push    edx
100016f2  mov     ecx, dword ptr [eax]
100016f4  lea     edx, [edi + edi*2 + 0x10b]
100016fb  mov     edx, dword ptr [ebx + edx*8]
100016fe  push    edx
100016ff  mov     edx, dword ptr [esi + 0x854]
10001705  push    edx
10001706  push    eax
10001707  call    dword ptr [ecx + 0x54]
1000170a  test    eax, eax
1000170c  je      0x1000171b
1000170e  pop     edi
1000170f  pop     esi
10001710  pop     ebp
10001711  xor     eax, eax
10001713  pop     ebx
10001714  add     esp, 0x8c
1000171a  ret     
1000171b  lea     eax, [edi + edi*2 + 0x10b]
10001722  mov     ebp, 0x7c
10001727  mov     ecx, dword ptr [ebx + eax*8]
1000172a  lea     ebx, [ebx + eax*8]
1000172d  mov     dword ptr [0x10067928], ecx
10001733  mov     edx, dword ptr [esi + 0x854]
10001739  mov     dword ptr [0x1006792c], edx
1000173f  mov     eax, dword ptr [esi + 0x868]
10001745  mov     dword ptr [0x1002f920], eax
1000174a  mov     eax, dword ptr [esi + 0x860]
10001750  test    ah, 4
10001753  jne     0x100019ff
10001759  mov     ecx, 0x1f
1000175e  xor     eax, eax
10001760  lea     edi, [esp + 0x20]
10001764  push    0
10001766  rep stosddword ptr es:[edi], eax
10001768  mov     eax, dword ptr [0x102bc9e8]
1000176d  lea     edx, [esp + 0x24]
10001771  mov     dword ptr [esp + 0x24], ebp
10001775  mov     dword ptr [esp + 0x28], 1
1000177d  mov     dword ptr [esp + 0x8c], 0x4200
10001788  mov     ecx, dword ptr [eax]
1000178a  push    0x102bc9f0
1000178f  push    edx
10001790  push    eax
10001791  call    dword ptr [ecx + 0x18]
10001794  test    eax, eax
10001796  jne     0x100018e5
1000179c  mov     ecx, 0x1f
100017a1  lea     edi, [esp + 0x20]
100017a5  rep stosddword ptr es:[edi], eax
100017a7  mov     eax, dword ptr [esi + 0x860]
100017ad  mov     dword ptr [esp + 0x20], ebp
100017b1  test    ah, 2
100017b4  mov     dword ptr [esp + 0x24], 7
100017bc  mov     dword ptr [esp + 0x88], 0x800
100017c7  je      0x100017fa
100017c9  mov     eax, dword ptr [esi + 0x854]
100017cf  cmp     eax, 0x280
100017d4  ja      0x100017e8
100017d6  jne     0x100017e0
100017d8  cmp     dword ptr [ebx], 0x1e0
100017de  ja      0x100017e8
100017e0  mov     ecx, dword ptr [ebx]
100017e2  mov     dword ptr [esp + 0x28], ecx
100017e6  jmp     0x10001806
100017e8  mov     dword ptr [esp + 0x28], 0x280
100017f0  mov     dword ptr [esp + 0x2c], 0x1e0
100017f8  jmp     0x1000180a
100017fa  mov     edx, dword ptr [ebx]
100017fc  mov     eax, dword ptr [esi + 0x854]
10001802  mov     dword ptr [esp + 0x28], edx
10001806  mov     dword ptr [esp + 0x2c], eax
1000180a  mov     eax, dword ptr [0x102bc9e8]
1000180f  push    0
10001811  lea     edx, [esp + 0x24]
10001815  push    0x102bc9e4
1000181a  mov     ecx, dword ptr [eax]
1000181c  push    edx
1000181d  push    eax
1000181e  call    dword ptr [ecx + 0x18]
10001821  test    eax, eax
10001823  jne     0x100019e5
10001829  mov     dword ptr [esp + 0x20], eax
1000182d  lea     edx, [esp + 0x20]
10001831  mov     dword ptr [esp + 0x24], eax
10001835  mov     dword ptr [esp + 0x20], ebp
10001839  mov     dword ptr [esp + 0x28], eax
1000183d  mov     dword ptr [esp + 0x24], 6
10001845  mov     dword ptr [esp + 0x2c], eax
10001849  mov     eax, dword ptr [0x102bc9e4]
1000184e  push    edx
1000184f  push    eax
10001850  mov     ecx, dword ptr [eax]
10001852  call    dword ptr [ecx + 0x58]
10001855  mov     eax, dword ptr [esp + 0x30]
10001859  xor     ecx, ecx
1000185b  mov     dword ptr [esp + 0x10], ecx
1000185f  mov     dword ptr [esi + 0x85c], eax
10001865  mov     eax, dword ptr [0x102bc9f0]
1000186a  mov     dword ptr [esp + 0x14], ecx
1000186e  mov     dword ptr [esp + 0x18], ecx
10001872  mov     dword ptr [esp + 0x1c], ecx
10001876  mov     edx, dword ptr [eax]
10001878  lea     ecx, [esp + 0x10]
1000187c  push    ecx
1000187d  push    eax
1000187e  call    dword ptr [edx + 0x38]
10001881  mov     eax, dword ptr [esp + 0x10]
10001885  mov     edi, 0x4000
1000188a  test    edi, eax
1000188c  je      0x100019e5
10001892  xor     edx, edx
10001894  mov     eax, dword ptr [0x102bc9e4]
10001899  mov     dword ptr [esp + 0x10], edx
1000189d  mov     dword ptr [esp + 0x14], edx
100018a1  mov     dword ptr [esp + 0x18], edx
100018a5  mov     dword ptr [esp + 0x1c], edx
100018a9  mov     ecx, dword ptr [eax]
100018ab  lea     edx, [esp + 0x10]
100018af  push    edx
100018b0  push    eax
100018b1  call    dword ptr [ecx + 0x38]
100018b4  test    dword ptr [esp + 0x10], edi
100018b8  je      0x100019e5
100018be  mov     edx, dword ptr [esi + 0x864]
100018c4  or      edx, 2
100018c7  mov     dword ptr [esi + 0x864], edx
100018cd  mov     ecx, dword ptr [esi + 0x860]
100018d3  test    ch, 2
100018d6  mov     eax, edx
100018d8  jne     0x100019e5
100018de  or      al, 0x10
100018e0  jmp     0x100019df
100018e5  mov     eax, dword ptr [esi + 0x864]
100018eb  test    al, 2
100018ed  jne     0x100019e5
100018f3  test    ah, 2
100018f6  jne     0x100019e5
100018fc  mov     eax, dword ptr [0x102bc9e4]
10001901  test    eax, eax
10001903  je      0x1000190b
10001905  mov     ecx, dword ptr [eax]
10001907  push    eax
10001908  call    dword ptr [ecx + 8]
1000190b  mov     eax, dword ptr [0x102bc9f0]
10001910  test    eax, eax
10001912  je      0x1000191a
10001914  mov     edx, dword ptr [eax]
10001916  push    eax
10001917  call    dword ptr [edx + 8]
1000191a  mov     ecx, 0x1f
1000191f  xor     eax, eax
10001921  lea     edi, [esp + 0x20]
10001925  push    0
10001927  rep stosddword ptr es:[edi], eax
10001929  mov     eax, dword ptr [0x102bc9e8]
1000192e  lea     edx, [esp + 0x24]
10001932  mov     dword ptr [esp + 0x24], ebp
10001936  mov     dword ptr [esp + 0x28], 1
1000193e  mov     dword ptr [esp + 0x8c], 0x200
10001949  mov     ecx, dword ptr [eax]
1000194b  push    0x102bc9f0
10001950  push    edx
10001951  push    eax
10001952  call    dword ptr [ecx + 0x18]
10001955  test    eax, eax
10001957  jne     0x100019e5
1000195d  mov     ecx, 0x1f
10001962  lea     edi, [esp + 0x20]
10001966  rep stosddword ptr es:[edi], eax
10001968  mov     eax, dword ptr [ebx]
1000196a  mov     ecx, dword ptr [esi + 0x854]
10001970  mov     dword ptr [esp + 0x28], eax
10001974  mov     eax, dword ptr [0x102bc9e8]
10001979  mov     dword ptr [esp + 0x2c], ecx
1000197d  push    0
1000197f  lea     ecx, [esp + 0x24]
10001983  mov     dword ptr [esp + 0x24], ebp
10001987  mov     dword ptr [esp + 0x28], 7
1000198f  mov     edx, dword ptr [eax]
10001991  push    0x102bc9e4
10001996  push    ecx
10001997  push    eax
10001998  call    dword ptr [edx + 0x18]
1000199b  test    eax, eax
1000199d  jne     0x100019e5
1000199f  xor     edx, edx
100019a1  mov     eax, dword ptr [0x102bc9e4]
100019a6  mov     dword ptr [esp + 0x20], edx
100019aa  mov     dword ptr [esp + 0x20], ebp
100019ae  mov     dword ptr [esp + 0x24], edx
100019b2  mov     dword ptr [esp + 0x24], 6
100019ba  mov     dword ptr [esp + 0x28], edx
100019be  mov     dword ptr [esp + 0x2c], edx
100019c2  mov     ecx, dword ptr [eax]
100019c4  lea     edx, [esp + 0x20]
100019c8  push    edx
100019c9  push    eax
100019ca  call    dword ptr [ecx + 0x58]
100019cd  mov     eax, dword ptr [esp + 0x30]
100019d1  mov     dword ptr [esi + 0x85c], eax
100019d7  mov     eax, dword ptr [esi + 0x864]
100019dd  or      al, 0x21
100019df  mov     dword ptr [esi + 0x864], eax
100019e5  mov     eax, dword ptr [esi + 0x860]
100019eb  test    ah, 4
100019ee  jne     0x100019ff
100019f0  mov     eax, dword ptr [0x102bc9e4]
100019f5  test    eax, eax
100019f7  jne     0x10001ad9
100019fd  jmp     0x10001a0e
100019ff  mov     eax, dword ptr [0x102bc9e4]
10001a04  test    eax, eax
10001a06  je      0x10001a0e
10001a08  mov     ecx, dword ptr [eax]
10001a0a  push    eax
10001a0b  call    dword ptr [ecx + 8]
10001a0e  mov     eax, dword ptr [0x102bc9f0]
10001a13  test    eax, eax
10001a15  je      0x10001a1d
10001a17  mov     edx, dword ptr [eax]
10001a19  push    eax
10001a1a  call    dword ptr [edx + 8]
10001a1d  mov     ecx, 0x1f
10001a22  xor     eax, eax
10001a24  lea     edi, [esp + 0x20]
10001a28  push    0
10001a2a  rep stosddword ptr es:[edi], eax
10001a2c  mov     eax, dword ptr [0x102bc9e8]
10001a31  lea     edx, [esp + 0x24]
10001a35  mov     dword ptr [esp + 0x24], ebp
10001a39  mov     dword ptr [esp + 0x28], 0x21
10001a41  mov     dword ptr [esp + 0x8c], 0x218
10001a4c  mov     dword ptr [esp + 0x38], 1
10001a54  mov     ecx, dword ptr [eax]
10001a56  push    0x102bc9f0
10001a5b  push    edx
10001a5c  push    eax
10001a5d  call    dword ptr [ecx + 0x18]
10001a60  test    eax, eax
10001a62  jne     0x10001ad9
10001a64  mov     dword ptr [esp + 0x10], eax
10001a68  lea     edx, [esp + 0x10]
10001a6c  mov     dword ptr [esp + 0x14], eax
10001a70  mov     dword ptr [esp + 0x10], 4
10001a78  mov     dword ptr [esp + 0x18], eax
10001a7c  push    0x102bc9e4
10001a81  mov     dword ptr [esp + 0x20], eax
10001a85  mov     eax, dword ptr [0x102bc9f0]
10001a8a  push    edx
10001a8b  push    eax
10001a8c  mov     ecx, dword ptr [eax]
10001a8e  call    dword ptr [ecx + 0x30]
10001a91  test    eax, eax
10001a93  jne     0x10001ad9
10001a95  mov     dword ptr [esp + 0x20], eax
10001a99  lea     edx, [esp + 0x20]
10001a9d  mov     dword ptr [esp + 0x24], eax
10001aa1  mov     dword ptr [esp + 0x20], ebp
10001aa5  mov     dword ptr [esp + 0x28], eax
10001aa9  mov     dword ptr [esp + 0x24], 6
10001ab1  mov     dword ptr [esp + 0x2c], eax
10001ab5  mov     eax, dword ptr [0x102bc9e4]
10001aba  push    edx
10001abb  push    eax
10001abc  mov     ecx, dword ptr [eax]
10001abe  call    dword ptr [ecx + 0x58]
10001ac1  mov     eax, dword ptr [esp + 0x30]
10001ac5  mov     dword ptr [esi + 0x85c], eax
10001acb  mov     eax, dword ptr [esi + 0x864]
10001ad1  or      al, 0x41
10001ad3  mov     dword ptr [esi + 0x864], eax
10001ad9  pop     edi
10001ada  pop     esi
10001adb  pop     ebp
10001adc  mov     eax, 1
10001ae1  pop     ebx
10001ae2  add     esp, 0x8c
10001ae8  ret     

; ---- DoDDrawInit  0x10001af0, 252 bytes
10001af0  push    0x1002c048   ; 'ddraw.dll'
10001af5  mov     dword ptr [0x10067930], 0
10001aff  call    dword ptr [0x1002a03c]   ; KERNEL32.dll!LoadLibraryA
10001b05  test    eax, eax
10001b07  mov     dword ptr [0x102bc9ec], eax
10001b0c  je      0x10001b54
10001b0e  mov     eax, dword ptr [esp + 4]
10001b12  push    eax
10001b13  call    0x10001190   ; sub_10001190
10001b18  mov     ecx, dword ptr [0x102bc9ec]
10001b1e  add     esp, 4
10001b21  push    0x1002c034   ; 'DirectDrawCreate'
10001b26  push    ecx
10001b27  call    dword ptr [0x1002a038]   ; KERNEL32.dll!GetProcAddress
10001b2d  test    eax, eax
10001b2f  je      0x10001b54
10001b31  push    0
10001b33  push    0x102bc9e0
10001b38  push    0
10001b3a  call    eax
10001b3c  test    eax, eax
10001b3e  je      0x10001b57
10001b40  push    eax
10001b41  call    0x10001fc0   ; DDraw_ErrorText
10001b46  push    eax
10001b47  push    0x1002c498   ; 'Non Fatal Error During DirectDrawCreate() in DoDDrawInit()\n%s\n'
10001b4c  call    0x10006890   ; Debug_Print
10001b51  add     esp, 0xc
10001b54  xor     eax, eax
10001b56  ret     
10001b57  mov     eax, dword ptr [0x102bc9e0]
10001b5c  push    0x102bc9e8
10001b61  push    0x1002a190
10001b66  push    eax
10001b67  mov     edx, dword ptr [eax]
10001b69  call    dword ptr [edx]
10001b6b  test    eax, eax
10001b6d  je      0x10001b86
10001b6f  push    eax
10001b70  call    0x10001fc0   ; DDraw_ErrorText
10001b75  push    eax
10001b76  push    0x1002c458   ; 'Non Fatal Error During QueryInterface() in DoDDrawInit()\n%s\n'
10001b7b  call    0x10006890   ; Debug_Print
10001b80  add     esp, 0xc
10001b83  xor     eax, eax
10001b85  ret     
10001b86  mov     eax, dword ptr [0x102bc9e0]
10001b8b  push    eax
10001b8c  mov     ecx, dword ptr [eax]
10001b8e  call    dword ptr [ecx + 8]
10001b91  mov     eax, dword ptr [0x102bc9e8]
10001b96  mov     ecx, dword ptr [0x10067938]
10001b9c  mov     dword ptr [0x102bc9e0], 0
10001ba6  push    0x11
10001ba8  mov     edx, dword ptr [eax]
10001baa  push    ecx
10001bab  push    eax
10001bac  call    dword ptr [edx + 0x50]
10001baf  test    eax, eax
10001bb1  je      0x10001bca
10001bb3  push    eax
10001bb4  call    0x10001fc0   ; DDraw_ErrorText
10001bb9  push    eax
10001bba  push    0x1002c414   ; 'Non Fatal Error During SetCooperativeLevel() in DoDDrawInit()\n%s\n'
10001bbf  call    0x10006890   ; Debug_Print
10001bc4  add     esp, 0xc
10001bc7  xor     eax, eax
10001bc9  ret     
10001bca  mov     edx, dword ptr [0x102bc9ec]
10001bd0  push    edx
10001bd1  call    dword ptr [0x1002a048]   ; KERNEL32.dll!FreeLibrary
10001bd7  mov     eax, 1
10001bdc  mov     dword ptr [0x1002f924], 0
10001be6  mov     dword ptr [0x10067930], eax
10001beb  ret     

; ---- DoEnumeration  0x10001bf0, 278 bytes
10001bf0  sub     esp, 8
10001bf3  push    ebx
10001bf4  push    esi
10001bf5  push    0x1002c048   ; 'ddraw.dll'
10001bfa  mov     dword ptr [esp + 0xc], 0
10001c02  mov     dword ptr [0x10067930], 0
10001c0c  call    dword ptr [0x1002a03c]   ; KERNEL32.dll!LoadLibraryA
10001c12  test    eax, eax
10001c14  mov     dword ptr [0x102bc9ec], eax
10001c19  je      0x10001c5c
10001c1b  push    0x1002c034   ; 'DirectDrawCreate'
10001c20  push    eax
10001c21  call    dword ptr [0x1002a038]   ; KERNEL32.dll!GetProcAddress
10001c27  test    eax, eax
10001c29  je      0x10001c5c
10001c2b  lea     ecx, [esp + 0xc]
10001c2f  push    0
10001c31  push    ecx
10001c32  push    0
10001c34  call    eax
10001c36  mov     esi, dword ptr [esp + 0x14]
10001c3a  test    eax, eax
10001c3c  mov     dword ptr [esi + 0x850], 0
10001c46  je      0x10001c64
10001c48  push    eax
10001c49  call    0x10001fc0   ; DDraw_ErrorText
10001c4e  push    eax
10001c4f  push    0x1002c518   ; 'Non Fatal Error During DirectDrawCreate() in DoEnumeration()\n%s\n'
10001c54  call    0x10006890   ; Debug_Print
10001c59  add     esp, 0xc
10001c5c  pop     esi
10001c5d  xor     eax, eax
10001c5f  pop     ebx
10001c60  add     esp, 8
10001c63  ret     
10001c64  push    edi
10001c65  mov     ecx, 0x10a
10001c6a  xor     eax, eax
10001c6c  mov     edi, esi
10001c6e  rep stosddword ptr es:[edi], eax
10001c70  lea     ebx, [esi + 0x428]
10001c76  mov     ecx, 0x10a
10001c7b  mov     edi, ebx
10001c7d  rep stosddword ptr es:[edi], eax
10001c7f  mov     eax, dword ptr [esp + 0x10]
10001c83  lea     ecx, [esp + 0xc]
10001c87  push    ecx
10001c88  push    0x1002a190
10001c8d  mov     edx, dword ptr [eax]
10001c8f  push    eax
10001c90  call    dword ptr [edx]
10001c92  test    eax, eax
10001c94  pop     edi
10001c95  je      0x10001cb3
10001c97  push    eax
10001c98  call    0x10001fc0   ; DDraw_ErrorText
10001c9d  push    eax
10001c9e  push    0x1002c4d8   ; 'Non Fatal Error During QueryInterface() in DoEnumeration()\n%s\n'
10001ca3  call    0x10006890   ; Debug_Print
10001ca8  add     esp, 0xc
10001cab  xor     eax, eax
10001cad  pop     esi
10001cae  pop     ebx
10001caf  add     esp, 8
10001cb2  ret     
10001cb3  mov     eax, dword ptr [esp + 8]
10001cb7  push    0
10001cb9  push    esi
10001cba  push    eax
10001cbb  mov     edx, dword ptr [eax]
10001cbd  call    dword ptr [edx + 0x6c]
10001cc0  mov     eax, dword ptr [esp + 8]
10001cc4  push    1
10001cc6  push    ebx
10001cc7  push    eax
10001cc8  mov     ecx, dword ptr [eax]
10001cca  call    dword ptr [ecx + 0x6c]
10001ccd  mov     eax, dword ptr [esp + 8]
10001cd1  test    eax, eax
10001cd3  je      0x10001cdb
10001cd5  mov     edx, dword ptr [eax]
10001cd7  push    eax
10001cd8  call    dword ptr [edx + 8]
10001cdb  mov     eax, dword ptr [0x102bc9ec]
10001ce0  push    eax
10001ce1  call    dword ptr [0x1002a048]   ; KERNEL32.dll!FreeLibrary
10001ce7  mov     eax, dword ptr [0x100851f8]
10001cec  cmp     eax, 0x10
10001cef  jge     0x10001c5c
10001cf5  inc     eax
10001cf6  pop     esi
10001cf7  mov     dword ptr [0x100851f8], eax
10001cfc  mov     eax, 1
10001d01  pop     ebx
10001d02  add     esp, 8
10001d05  ret     

; ---- DoModeEnumeration  0x10001d10, 448 bytes
10001d10  sub     esp, 0x17c
10001d16  mov     dword ptr [0x10067930], 0
10001d20  push    0x1002c048   ; 'ddraw.dll'
10001d25  call    dword ptr [0x1002a03c]   ; KERNEL32.dll!LoadLibraryA
10001d2b  test    eax, eax
10001d2d  mov     dword ptr [0x102bc9ec], eax
10001d32  je      0x10001d67
10001d34  push    0x1002c034   ; 'DirectDrawCreate'
10001d39  push    eax
10001d3a  call    dword ptr [0x1002a038]   ; KERNEL32.dll!GetProcAddress
10001d40  test    eax, eax
10001d42  je      0x10001d67
10001d44  push    0
10001d46  push    0x102bc9e0
10001d4b  push    0
10001d4d  call    eax
10001d4f  test    eax, eax
10001d51  je      0x10001d70
10001d53  push    eax
10001d54  call    0x10001fc0   ; DDraw_ErrorText
10001d59  push    eax
10001d5a  push    0x1002c694   ; 'DirectDrawCreate FAILED : DoModeEnumeration\n%s\n'
10001d5f  call    0x10006890   ; Debug_Print
10001d64  add     esp, 0xc
10001d67  xor     eax, eax
10001d69  add     esp, 0x17c
10001d6f  ret     
10001d70  mov     eax, dword ptr [0x102bc9e0]
10001d75  push    0x102bc9e8
10001d7a  push    0x1002a190
10001d7f  push    eax
10001d80  mov     ecx, dword ptr [eax]
10001d82  call    dword ptr [ecx]
10001d84  test    eax, eax
10001d86  je      0x10001da5
10001d88  push    eax
10001d89  call    0x10001fc0   ; DDraw_ErrorText
10001d8e  push    eax
10001d8f  push    0x1002c664   ; 'QueryInterface FAILED : DoModeEnumeration\n%s\n'
10001d94  call    0x10006890   ; Debug_Print
10001d99  add     esp, 0xc
10001d9c  xor     eax, eax
10001d9e  add     esp, 0x17c
10001da4  ret     
10001da5  mov     eax, dword ptr [0x102bc9e0]
10001daa  push    edi
10001dab  push    eax
10001dac  mov     edx, dword ptr [eax]
10001dae  call    dword ptr [edx + 8]
10001db1  mov     ecx, 0x5f
10001db6  xor     eax, eax
10001db8  lea     edi, [esp + 4]
10001dbc  lea     edx, [esp + 4]
10001dc0  rep stosddword ptr es:[edi], eax
10001dc2  mov     eax, dword ptr [0x102bc9e8]
10001dc7  mov     dword ptr [0x102bc9e0], 0
10001dd1  mov     dword ptr [esp + 4], 0x17c
10001dd9  push    0
10001ddb  mov     ecx, dword ptr [eax]
10001ddd  push    edx
10001dde  push    eax
10001ddf  call    dword ptr [ecx + 0x2c]
10001de2  mov     eax, dword ptr [esp + 8]
10001de6  mov     edi, 1
10001deb  test    eax, 0x80000000
10001df0  je      0x10001e6e
10001df2  push    0x1002c640   ; 'System to video blits supported\n'
10001df7  call    0x10006890   ; Debug_Print
10001dfc  mov     al, byte ptr [esp + 0xe0]
10001e03  add     esp, 4
10001e06  test    al, 0x80
10001e08  je      0x10001e17
10001e0a  push    0x1002c614   ; 'DMA Asynch Video to System blits supported\n'
10001e0f  call    0x10006890   ; Debug_Print
10001e14  add     esp, 4
10001e17  test    byte ptr [esp + 0x108], 0x80
10001e1f  je      0x10001e2e
10001e21  push    0x1002c5e4   ; 'DMA Asynch System to System blits supported\n'
10001e26  call    0x10006890   ; Debug_Print
10001e2b  add     esp, 4
10001e2e  test    byte ptr [esp + 0xb0], 0x80
10001e36  je      0x10001e6e
10001e38  push    0x1002c5b8   ; 'DMA Asynch System to Video blits supported\n'
10001e3d  mov     dword ptr [0x1006793c], edi
10001e43  call    0x10006890   ; Debug_Print
10001e48  mov     eax, dword ptr [esp + 0xc]
10001e4c  add     esp, 4
10001e4f  test    ah, 8
10001e52  je      0x10001e5b
10001e54  push    0x1002c594   ; 'DMA Asynch page lock not required\n'
10001e59  jmp     0x10001e66
10001e5b  mov     dword ptr [0x10067944], edi
10001e61  push    0x1002c574   ; 'DMA Asynch page lock required\n'
10001e66  call    0x10006890   ; Debug_Print
10001e6b  add     esp, 4
10001e6e  test    byte ptr [esp + 0xc], 0x40
10001e73  je      0x10001e88
10001e75  push    0x1002c55c   ; 'Hardware Blt supported\n'
10001e7a  call    0x10006890   ; Debug_Print
10001e7f  add     esp, 4
10001e82  mov     dword ptr [0x10067940], edi
10001e88  mov     edx, dword ptr [esp + 0x184]
10001e8f  mov     eax, dword ptr [0x102bc9e8]
10001e94  push    0x10001000
10001e99  push    edx
10001e9a  mov     ecx, dword ptr [eax]
10001e9c  push    0
10001e9e  push    0
10001ea0  push    eax
10001ea1  call    dword ptr [ecx + 0x20]
10001ea4  mov     eax, dword ptr [0x102bc9e8]
10001ea9  push    eax
10001eaa  mov     ecx, dword ptr [eax]
10001eac  call    dword ptr [ecx + 8]
10001eaf  mov     edx, dword ptr [0x102bc9ec]
10001eb5  mov     dword ptr [0x102bc9e8], 0
10001ebf  push    edx
10001ec0  call    dword ptr [0x1002a048]   ; KERNEL32.dll!FreeLibrary
10001ec6  mov     eax, edi
10001ec8  pop     edi
10001ec9  add     esp, 0x17c
10001ecf  ret     

; ---- sub_10001ed0  0x10001ed0, 239 bytes
10001ed0  sub     esp, 0x20
10001ed3  mov     eax, dword ptr [0x102bc9f0]
10001ed8  lea     edx, [esp]
10001edc  push    esi
10001edd  mov     dword ptr [esp + 4], 0x20
10001ee5  mov     ecx, dword ptr [eax]
10001ee7  push    edx
10001ee8  push    eax
10001ee9  call    dword ptr [ecx + 0x54]
10001eec  test    byte ptr [esp + 8], 0x40
10001ef1  je      0x10001fba
10001ef7  mov     ecx, dword ptr [esp + 0x10]
10001efb  mov     eax, dword ptr [esp + 0x28]
10001eff  mov     edx, dword ptr [esp + 0x14]
10001f03  push    ebx
10001f04  mov     ebx, dword ptr [esp + 0x1c]
10001f08  xor     esi, esi
10001f0a  shr     ecx, 3
10001f0d  mov     dword ptr [eax + 0x14], ecx
10001f10  mov     ecx, dword ptr [esp + 0x20]
10001f14  mov     dword ptr [eax + 0x2c], ecx
10001f17  mov     dword ptr [eax + 0x24], edx
10001f1a  test    dl, 1
10001f1d  mov     dword ptr [eax + 0x28], ebx
10001f20  mov     ecx, edx
10001f22  jne     0x10001f2c
10001f24  shr     ecx, 1
10001f26  inc     esi
10001f27  test    cl, 1
10001f2a  je      0x10001f24
10001f2c  mov     dword ptr [eax + 0x18], esi
10001f2f  xor     esi, esi
10001f31  test    bl, 1
10001f34  mov     ecx, ebx
10001f36  jne     0x10001f40
10001f38  shr     ecx, 1
10001f3a  inc     esi
10001f3b  test    cl, 1
10001f3e  je      0x10001f38
10001f40  mov     ebx, dword ptr [esp + 0x20]
10001f44  mov     dword ptr [eax + 0x1c], esi
10001f47  xor     esi, esi
10001f49  mov     ecx, ebx
10001f4b  test    bl, 1
10001f4e  jne     0x10001f58
10001f50  shr     ecx, 1
10001f52  inc     esi
10001f53  test    cl, 1
10001f56  je      0x10001f50
10001f58  mov     ecx, dword ptr [eax + 0x18]
10001f5b  mov     dword ptr [eax + 0x20], esi
10001f5e  shr     edx, cl
10001f60  mov     dword ptr [eax + 0x30], 0
10001f67  test    edx, edx
10001f69  je      0x10001f78
10001f6b  mov     ecx, dword ptr [eax + 0x30]
10001f6e  shr     edx, 1
10001f70  inc     ecx
10001f71  test    edx, edx
10001f73  mov     dword ptr [eax + 0x30], ecx
10001f76  jne     0x10001f6b
10001f78  mov     ecx, dword ptr [eax + 0x1c]
10001f7b  mov     edx, dword ptr [esp + 0x1c]
10001f7f  shr     edx, cl
10001f81  mov     dword ptr [eax + 0x34], 0
10001f88  mov     ecx, edx
10001f8a  test    ecx, ecx
10001f8c  je      0x10001f9b
10001f8e  mov     edx, dword ptr [eax + 0x34]
10001f91  shr     ecx, 1
10001f93  inc     edx
10001f94  test    ecx, ecx
10001f96  mov     dword ptr [eax + 0x34], edx
10001f99  jne     0x10001f8e
10001f9b  mov     ecx, esi
10001f9d  mov     dword ptr [eax + 0x38], 0
10001fa4  shr     ebx, cl
10001fa6  mov     ecx, ebx
10001fa8  pop     ebx
10001fa9  test    ecx, ecx
10001fab  je      0x10001fba
10001fad  mov     esi, dword ptr [eax + 0x38]
10001fb0  shr     ecx, 1
10001fb2  inc     esi
10001fb3  test    ecx, ecx
10001fb5  mov     dword ptr [eax + 0x38], esi
10001fb8  jne     0x10001fad
10001fba  pop     esi
10001fbb  add     esp, 0x20
10001fbe  ret     

; ---- DDraw_ErrorText  0x10001fc0, 1684 bytes
10001fc0  mov     eax, dword ptr [esp + 4]
10001fc4  cmp     eax, 0x88760183
10001fc9  jg      0x10002194
10001fcf  je      0x1000218e
10001fd5  cmp     eax, 0x887600d4
10001fda  jg      0x100020f1
10001fe0  je      0x100020eb
10001fe6  cmp     eax, 0x88760064
10001feb  jg      0x10002092
10001ff1  je      0x1000208c
10001ff7  cmp     eax, 0x8876000a
10001ffc  jg      0x10002051
10001ffe  je      0x1000204b
10002000  cmp     eax, 0x8007000e
10002005  jg      0x1000202d
10002007  je      0x10002027
10002009  cmp     eax, 0x80004001
1000200e  je      0x10002021
10002010  cmp     eax, 0x80004005
10002015  jne     0x100022f5
1000201b  mov     eax, 0x1002e0b0   ; 'Generic failure.'
10002020  ret     
10002021  mov     eax, 0x1002e098   ; 'Action not supported.'
10002026  ret     
10002027  mov     eax, 0x1002e054   ; 'DirectDraw does not have enough memory to perform the operation.'
1000202c  ret     
1000202d  cmp     eax, 0x80070057
10002032  je      0x10002045
10002034  cmp     eax, 0x88760005
10002039  jne     0x100022f5
1000203f  mov     eax, 0x1002e02c   ; 'This object is already initialized.'
10002044  ret     
10002045  mov     eax, 0x1002dfe4   ; 'One or more of the parameters passed to the function are incorrect.'
1000204a  ret     
1000204b  mov     eax, 0x1002dfa8   ; 'This surface can not be attached to the requested surface.'
10002050  ret     
10002051  add     eax, 0x7789ffec
10002056  cmp     eax, 0x4b
10002059  ja      0x100022f5
1000205f  xor     ecx, ecx
10002061  mov     cl, byte ptr [eax + 0x10002314]
10002067  jmp     dword ptr [ecx*4 + 0x100022fc]
1000206e  mov     eax, 0x1002df68   ; 'This surface can not be detached from the requested surface.'
10002073  ret     
10002074  mov     eax, 0x1002df40   ; 'Support is currently not available.'
10002079  ret     
1000207a  mov     eax, 0x1002def8   ; 'An exception was encountered while performing the requested operation.'
1000207f  ret     
10002080  mov     eax, 0x1002deb4   ; 'Height of rectangle provided is not a multiple of reqd alignment.'
10002085  ret     
10002086  mov     eax, 0x1002de60   ; 'Unable to match primary surface creation request with existing primary surface.'
1000208b  ret     
1000208c  mov     eax, 0x1002de1c   ; 'One or more of the caps bits passed to the callback are incorrect.'
10002091  ret     
10002092  add     eax, 0x7789ff92
10002097  cmp     eax, 0x64
1000209a  ja      0x100022f5
100020a0  xor     edx, edx
100020a2  mov     dl, byte ptr [eax + 0x1000238c]
100020a8  jmp     dword ptr [edx*4 + 0x10002360]
100020af  mov     eax, 0x1002dde8   ; 'DirectDraw does not support the provided cliplist.'
100020b4  ret     
100020b5  mov     eax, 0x1002ddb4   ; 'DirectDraw does not support the requested mode.'
100020ba  ret     
100020bb  mov     eax, 0x1002dd6c   ; 'DirectDraw received a pointer that was an invalid DIRECTDRAW object.'
100020c0  ret     
100020c1  mov     eax, 0x1002dd40   ; 'The pixel format was invalid as specified.'
100020c6  ret     
100020c7  mov     eax, 0x1002dd1c   ; 'Rectangle provided was invalid.'
100020cc  ret     
100020cd  mov     eax, 0x1002dccc   ; 'Operation could not be carried out because one or more surfaces are locked.'
100020d2  ret     
100020d3  mov     eax, 0x1002dcb0   ; 'There is no 3D present.'
100020d8  ret     
100020d9  mov     eax, 0x1002dc44   ; 'Operation could not be carried out because there is no alpha accleration hardware present or availa
100020de  ret     
100020df  mov     eax, 0x1002dc2c   ; 'No cliplist available.'
100020e4  ret     
100020e5  mov     eax, 0x1002dbc4   ; 'Operation could not be carried out because there is no color conversion hardware present or availab
100020ea  ret     
100020eb  mov     eax, 0x1002db68   ; 'Create function called without DirectDraw object method SetCooperativeLevel being called.'
100020f0  ret     
100020f1  add     eax, 0x7789ff29
100020f6  cmp     eax, 0xa9
100020fb  ja      0x100022f5
10002101  xor     ecx, ecx
10002103  mov     cl, byte ptr [eax + 0x10002450]
10002109  jmp     dword ptr [ecx*4 + 0x100023f4]
10002110  mov     eax, 0x1002db3c   ; "Surface doesn't currently have a color key"
10002115  ret     
10002116  mov     eax, 0x1002dad4   ; 'Operation could not be carried out because there is no hardware support of the destination color ke
1000211b  ret     
1000211c  mov     eax, 0x1002da64   ; 'Operation requires the application to have exclusive mode but the application does not have exclusi
10002121  ret     
10002122  mov     eax, 0x1002da34   ; 'Flipping visible surfaces is not supported.'
10002127  ret     
10002128  mov     eax, 0x1002da18   ; 'There is no GDI present.'
1000212d  ret     
1000212e  mov     eax, 0x1002d9c0   ; 'Operation could not be carried out because there is no hardware present or available.'
10002133  ret     
10002134  mov     eax, 0x1002d960   ; 'Operation could not be carried out because there is no overlay hardware present or available.'
10002139  ret     
1000213a  mov     eax, 0x1002d8f0   ; 'Operation could not be carried out because there is no appropriate raster op hardware present or av
1000213f  ret     
10002140  mov     eax, 0x1002d890   ; 'Operation could not be carried out because there is no rotation hardware present or available.'
10002145  ret     
10002146  mov     eax, 0x1002d834   ; 'Operation could not be carried out because there is no hardware support for stretching.'
1000214b  ret     
1000214c  mov     eax, 0x1002d7c8   ; 'DirectDrawSurface is not in 4 bit color palette and the requested operation requires 4 bit color pa
10002151  ret     
10002152  mov     eax, 0x1002d750   ; 'DirectDrawSurface is not in 4 bit color index palette and the requested operation requires 4 bit co
10002157  ret     
10002158  mov     eax, 0x1002d6f0   ; 'DirectDrawSurface is not in 8 bit color mode and the requested operation requires 8 bit color.'
1000215d  ret     
1000215e  mov     eax, 0x1002d688   ; 'Operation could not be carried out because there is no texture mapping hardware present or availabl
10002163  ret     
10002164  mov     eax, 0x1002d668   ; 'Requested item was not found.'
10002169  ret     
1000216a  mov     eax, 0x1002d5f0   ; 'Operation could not be carried out because there is no hardware support for vertical blank synchron
1000216f  ret     
10002170  mov     eax, 0x1002d590   ; 'Operation could not be carried out because there is no hardware support for zbuffer blitting.'
10002175  ret     
10002176  mov     eax, 0x1002d510   ; 'Overlay surfaces could not be z layered based on their BltOrder because the hardware does not suppo
1000217b  ret     
1000217c  mov     eax, 0x1002d4c0   ; 'The hardware needed for the requested operation has already been allocated.'
10002181  ret     
10002182  mov     eax, 0x1002d48c   ; 'The hardware does not support clipped overlays.'
10002187  ret     
10002188  mov     eax, 0x1002d44c   ; 'Can only have ony color key active at one time for overlays.'
1000218d  ret     
1000218e  mov     eax, 0x1002d3e8   ; 'Access to this palette is being refused because the palette is already locked by another thread.'
10002193  ret     
10002194  cmp     eax, 0x88760238
10002199  jg      0x1000224e
1000219f  je      0x10002248
100021a5  add     eax, 0x7789fe70
100021aa  cmp     eax, 0xa7
100021af  ja      0x100022f5
100021b5  xor     edx, edx
100021b7  mov     dl, byte ptr [eax + 0x10002558]
100021bd  jmp     dword ptr [edx*4 + 0x100024fc]
100021c4  mov     eax, 0x1002d388   ; 'An attempt was made to set a cliplist for a clipper object that is already monitoring an hwnd.'
100021c9  ret     
100021ca  mov     eax, 0x1002d358   ; 'No src color key specified for this operation.'
100021cf  ret     
100021d0  mov     eax, 0x1002d2fc   ; 'A DirectDraw object representing this driver has already been created for this process.'
100021d5  ret     
100021d6  mov     eax, 0x1002d2a8   ; 'The GUID passed to DirectDrawCreate is not a valid DirectDraw driver identifier.'
100021db  ret     
100021dc  mov     eax, 0x1002d240   ; 'A hardware-only DirectDraw object creation was attempted but the driver did not support any hardwar
100021e1  ret     
100021e2  mov     eax, 0x1002d21c   ; 'Software emulation not available.'
100021e7  ret     
100021e8  mov     eax, 0x1002d1e4   ; 'This process already has created a primary surface.'
100021ed  ret     
100021ee  mov     eax, 0x1002d1ac   ; 'Region passed to Clipper::GetClipList is too small.'
100021f3  ret     
100021f4  mov     eax, 0x1002d160   ; 'This surface is already attached to the surface it is being attached to.'
100021f9  ret     
100021fa  mov     eax, 0x1002d108   ; 'This surface is already a dependency of the surface it is being made a dependency of.'
100021ff  ret     
10002200  mov     eax, 0x1002d0a4   ; 'Access to this surface is being refused because the surface is already locked by another thread.'
10002205  ret     
10002206  mov     eax, 0x1002d068   ; 'Access to surface refused because the surface is obscured.'
1000220b  ret     
1000220c  mov     eax, 0x1002cfc0   ; 'Access to this surface is being refused because the surface memory is gone. The DirectDrawSurface o
10002211  ret     
10002212  mov     eax, 0x1002cf98   ; 'The requested surface is not attached.'
10002217  ret     
10002218  mov     eax, 0x1002cf68   ; 'Height requested by DirectDraw is too large.'
1000221d  ret     
1000221e  mov     eax, 0x1002cf10   ; 'Size requested by DirectDraw is too large, but the individual height and width are OK.'
10002223  ret     
10002224  mov     eax, 0x1002cee0   ; 'Width requested by DirectDraw is too large.'
10002229  ret     
1000222a  mov     eax, 0x1002cea8   ; 'FOURCC format requested is unsupported by DirectDraw.'
1000222f  ret     
10002230  mov     eax, 0x1002ce60   ; 'Bitmask in the pixel format requested is unsupported by DirectDraw.'
10002235  ret     
10002236  mov     eax, 0x1002ce40   ; 'Vertical blank is in progress.'
1000223b  ret     
1000223c  mov     eax, 0x1002cdcc   ; 'Informs DirectDraw that the previous Blt which is transfering information to or from this Surface i
10002241  ret     
10002242  mov     eax, 0x1002cd84   ; 'Rectangle provided was not horizontally aligned on required boundary.'
10002247  ret     
10002248  mov     eax, 0x1002cd54   ; 'No clipper object attached to surface object.'
1000224d  ret     
1000224e  test    eax, eax
10002250  jg      0x100022f5
10002256  je      0x100022ef
1000225c  add     eax, 0x7789fdc7
10002261  cmp     eax, 0x14
10002264  ja      0x100022f5
1000226a  jmp     dword ptr [eax*4 + 0x10002600]
10002271  mov     eax, 0x1002ccf8   ; 'Return if a clipper object is attached to the source surface passed into a BltFast call.'
10002276  ret     
10002277  mov     eax, 0x1002ccd0   ; 'Windows can not create any more DCs.'
1000227c  ret     
1000227d  mov     eax, 0x1002cc7c   ; "Can't duplicate primary & 3D surfaces, or surfaces that are implicitly created."
10002282  ret     
10002283  mov     eax, 0x1002cc24   ; 'An attempt was made to set the cooperative level when it was already set to exclusive.'
10002288  ret     
10002289  mov     eax, 0x1002cba8   ; 'The CooperativeLevel HWND has already been set. It can not be reset while the process has surfaces 
1000228e  ret     
1000228f  mov     eax, 0x1002cb38   ; 'HWND used by DirectDraw CooperativeLevel has been subclassed, this prevents DirectDraw from restori
10002294  ret     
10002295  mov     eax, 0x1002cae8   ; 'This surface can not be restored because it is an implicitly created surface.'
1000229a  ret     
1000229b  mov     eax, 0x1002ca80   ; 'Returned when the position of the overlay on the destination is no longer legal for that destinatio
100022a0  ret     
100022a1  mov     eax, 0x1002ca60   ; 'No blitter hardware present.'
100022a6  ret     
100022a7  mov     eax, 0x1002ca34   ; 'No DC was ever created for this surface.'
100022ac  ret     
100022ad  mov     eax, 0x1002ca14   ; 'No DirectDraw ROP hardware.'
100022b2  ret     
100022b3  mov     eax, 0x1002c9ac   ; 'Clipper notification requires an HWND or no HWND has previously been set as the CooperativeLevel HW
100022b8  ret     
100022b9  mov     eax, 0x1002c928   ; 'Returned when GetOverlayPosition is called on an overlay that UpdateOverlay has never been called o
100022be  ret     
100022bf  mov     eax, 0x1002c8f8   ; 'No palette object attached to this surface.'
100022c4  ret     
100022c5  mov     eax, 0x1002c8c4   ; 'No hardware support for 16 or 256 color palettes.'
100022ca  ret     
100022cb  mov     eax, 0x1002c87c   ; 'Returned when an overlay member is called for a non-overlay surface.'
100022d0  ret     
100022d1  mov     eax, 0x1002c838   ; 'An attempt has been made to flip a surface that is not flippable.'
100022d6  ret     
100022d7  mov     eax, 0x1002c7b8   ; 'Surface was not locked.  An attempt to unlock a surface that was not locked at all, or by this proc
100022dc  ret     
100022dd  mov     eax, 0x1002c780   ; 'The surface being used is not a palette-based surface.'
100022e2  ret     
100022e3  mov     eax, 0x1002c73c   ; 'Returned when GetOverlayPosition is called on a hidden overlay.'
100022e8  ret     
100022e9  mov     eax, 0x1002c6ec   ; 'This surface can not be restored because it was created in a different mode.'
100022ee  ret     
100022ef  mov     eax, 0x1002c6e0   ; 'No error.'
100022f4  ret     
100022f5  mov     eax, 0x1002c6c4   ; 'Unrecognized error value.'
100022fa  ret     
100022fb  nop     
100022fc  outsb   dx, byte ptr [esi]
100022fd  and     byte ptr [eax], al
100022ff  adc     byte ptr [eax], dh
10002303  adc     byte ptr [edx + 0x20], bh
10002306  add     byte ptr [eax], dl
10002308  and     byte ptr [eax], 0
1000230b  adc     byte ptr [esi - 0xaefffe0], al
10002311  and     al, byte ptr [eax]
10002313  adc     byte ptr [eax], al
10002315  add     eax, 0x5050505
1000231a  add     eax, 0x5050505
1000231f  add     eax, 0x5050505
10002324  add     eax, 0x1050505
10002329  add     eax, 0x5050505
1000232e  add     eax, 0x5050505
10002333  add     eax, 0x2050505
10002338  add     eax, 0x5050505
1000233d  add     eax, 0x5050505
10002342  add     eax, 0x5050505
10002347  add     eax, 0x5050505
1000234c  add     eax, 0x5050505
10002351  add     eax, 0x5050505
10002356  add     eax, 0x3050505
1000235b  add     eax, 0x4050505
10002360  scasd   eax, dword ptr es:[edi]
10002361  and     byte ptr [eax], al
10002363  adc     byte ptr [ebp - 0x44efffe0], dh
10002369  and     byte ptr [eax], al
1000236b  adc     cl, al
1000236d  and     byte ptr [eax], al
1000236f  adc     bh, al
10002371  and     byte ptr [eax], al
10002373  adc     ch, cl
10002375  and     byte ptr [eax], al
10002377  adc     bl, dl
10002379  and     byte ptr [eax], al
1000237b  adc     cl, bl
1000237d  and     byte ptr [eax], al
1000237f  adc     bh, bl
10002381  and     byte ptr [eax], al
10002383  adc     ch, ah
10002385  and     byte ptr [eax], al
10002387  adc     ch, dh
10002389  and     al, byte ptr [eax]
1000238b  adc     byte ptr [eax], al
1000238d  or      cl, byte ptr [edx]
1000238f  or      cl, byte ptr [edx]
10002391  or      cl, byte ptr [edx]
10002393  or      cl, byte ptr [edx]
10002395  or      al, byte ptr [ecx]
10002397  or      cl, byte ptr [edx]
10002399  or      cl, byte ptr [edx]
1000239b  or      cl, byte ptr [edx]
1000239d  or      cl, byte ptr [edx]
1000239f  or      al, byte ptr [edx]
100023a1  or      cl, byte ptr [edx]
100023a3  or      cl, byte ptr [edx]
100023a5  or      cl, byte ptr [edx]
100023a7  or      cl, byte ptr [edx]
100023a9  or      cl, byte ptr [edx]
100023ab  or      cl, byte ptr [edx]
100023ad  or      cl, byte ptr [edx]
100023af  add     ecx, dword ptr [edx]
100023b1  or      cl, byte ptr [edx]
100023b3  or      al, byte ptr [edx + ecx]
100023b6  or      cl, byte ptr [edx]
100023b8  or      cl, byte ptr [edx]
100023ba  or      cl, byte ptr [edx]
100023bc  or      cl, byte ptr [edx]
100023be  add     eax, 0xa0a0a0a
100023c3  or      cl, byte ptr [edx]
100023c5  or      cl, byte ptr [edx]
100023c7  or      al, byte ptr [esi]
100023c9  or      cl, byte ptr [edx]
100023cb  or      cl, byte ptr [edx]
100023cd  or      cl, byte ptr [edx]
100023cf  or      cl, byte ptr [edx]
100023d1  or      al, byte ptr [edi]
100023d3  or      cl, byte ptr [edx]
100023d5  or      cl, byte ptr [edx]
100023d7  or      cl, byte ptr [edx]
100023d9  or      cl, byte ptr [edx]
100023db  or      cl, byte ptr [edx]
100023dd  or      cl, byte ptr [edx]
100023df  or      cl, byte ptr [edx]
100023e1  or      cl, byte ptr [edx]
100023e3  or      cl, byte ptr [edx]
100023e5  or      cl, byte ptr [edx]
100023e7  or      cl, byte ptr [edx]
100023e9  or      cl, byte ptr [edx]
100023eb  or      byte ptr [edx], cl
100023ed  or      cl, byte ptr [edx]
100023ef  or      cl, byte ptr [ecx]
100023f1  lea     ecx, [ecx]
100023f4  adc     byte ptr [ecx], ah
100023f6  add     byte ptr [eax], dl
100023f8  push    ss
100023f9  and     dword ptr [eax], eax
100023fb  adc     byte ptr [ecx], bl
100023fe  add     byte ptr [eax], dl
10002400  and     ah, byte ptr [ecx]
10002402  add     byte ptr [eax], dl
10002404  sub     byte ptr [ecx], ah
10002406  add     byte ptr [eax], dl
10002408  and     dword ptr cs:[eax], eax
1000240b  adc     byte ptr [ecx], ah
1000240f  adc     byte ptr [ecx], dh
10002412  add     byte ptr [eax], dl
10002414  cmp     ah, byte ptr [ecx]
10002416  add     byte ptr [eax], dl
10002418  inc     eax
10002419  and     dword ptr [eax], eax
1000241b  adc     byte ptr [esi + 0x21], al
1000241e  add     byte ptr [eax], dl
10002420  dec     esp
10002421  and     dword ptr [eax], eax
10002423  adc     byte ptr [edx + 0x21], dl
10002426  add     byte ptr [eax], dl
10002428  pop     eax
10002429  and     dword ptr [eax], eax
1000242b  adc     byte ptr [esi + 0x21], bl
1000242e  add     byte ptr [eax], dl
10002430  push    0x21
10002432  add     byte ptr [eax], dl
10002434  jo      0x10002457
10002436  add     byte ptr [eax], dl
10002438  jbe     0x1000245b
1000243a  add     byte ptr [eax], dl
1000243c  jl      0x1000245f
1000243e  add     byte ptr [eax], dl
10002440  daa     
10002441  and     byte ptr [eax], al
10002443  adc     byte ptr [edx - 0x77efffdf], al
10002449  and     dword ptr [eax], eax
1000244b  adc     ch, dh
1000244d  and     al, byte ptr [eax]
1000244f  adc     byte ptr [eax], al
10002451  push    ss
10002452  push    ss
10002453  push    ss
10002454  push    ss
10002455  add     dword ptr [esi], edx
10002457  push    ss
10002458  push    ss
10002459  push    ss
1000245a  add     dl, byte ptr [esi]
1000245c  push    ss
1000245d  push    ss
1000245e  push    ss
1000245f  add     edx, dword ptr [esi]
10002461  push    ss
10002462  push    ss
10002463  push    ss
10002464  push    ss
10002465  push    ss
10002466  push    ss
10002467  push    ss
10002468  push    ss
10002469  add     al, 0x16
1000246b  push    ss
1000246c  push    ss
1000246d  push    ss
1000246e  push    ss
1000246f  push    ss
10002470  push    ss
10002471  push    ss
10002472  push    ss
10002473  add     eax, 0x16161616
10002478  push    es
10002479  push    ss
1000247a  push    ss
1000247b  push    ss
1000247c  push    ss
1000247d  pop     es
1000247e  push    ss
1000247f  push    ss
10002480  push    ss
10002481  push    ss
10002482  push    ss
10002483  push    ss
10002484  push    ss
10002485  push    ss
10002486  push    ss
10002487  push    ss
10002488  push    ss
10002489  push    ss
1000248a  push    ss
1000248b  push    ss
1000248c  push    ss
1000248d  push    ss
1000248e  push    ss
1000248f  push    ss
10002490  push    ss
10002491  or      byte ptr [esi], dl
10002493  push    ss
10002494  push    ss
10002495  push    ss
10002496  push    ss
10002497  push    ss
10002498  push    ss
10002499  push    ss
1000249a  push    ss
1000249b  or      dword ptr [esi], edx
1000249d  push    ss
1000249e  push    ss
1000249f  push    ss
100024a0  push    ss
100024a1  push    ss
100024a2  push    ss
100024a3  push    ss
100024a4  push    ss
100024a5  push    ss
100024a6  push    ss
100024a7  push    ss
100024a8  push    ss
100024a9  push    ss
100024aa  push    ss
100024ab  push    ss
100024ac  push    ss
100024ad  push    ss
100024ae  push    ss
100024af  or      dl, byte ptr [esi]
100024b1  push    ss
100024b2  push    ss
100024b3  push    ss
100024b4  push    ss
100024b5  or      ecx, dword ptr [esi + edx]
100024b8  push    ss
100024b9  or      eax, 0x16161616
100024be  push    ss
100024bf  push    ss
100024c0  push    ss
100024c1  push    ss
100024c2  push    ss
100024c3  push    cs
100024c4  push    ss
100024c5  push    ss
100024c6  push    ss
100024c7  push    ss
100024c8  movhps  xmm2, qword ptr [esi]
100024cb  push    ss
100024cc  push    ss
100024cd  adc     byte ptr [esi], dl
100024cf  push    ss
100024d0  push    ss
100024d1  push    ss
100024d2  push    ss
100024d3  push    ss
100024d4  push    ss
100024d5  push    ss
100024d6  push    ss
100024d7  adc     dword ptr [esi], edx
100024d9  push    ss
100024da  push    ss
100024db  push    ss
100024dc  push    ss
100024dd  push    ss
100024de  push    ss
100024df  push    ss
100024e0  push    ss
100024e1  adc     dl, byte ptr [esi]
100024e3  push    ss
100024e4  push    ss
100024e5  push    ss
100024e6  push    ss
100024e7  push    ss
100024e8  push    ss
100024e9  push    ss
100024ea  push    ss
100024eb  push    ss
100024ec  push    ss
100024ed  push    ss
100024ee  push    ss
100024ef  push    ss
100024f0  push    ss
100024f1  push    ss
100024f2  push    ss
100024f3  push    ss
100024f4  push    ss
100024f5  adc     edx, dword ptr [esi]
100024f7  adc     al, 0x16
100024f9  adc     eax, 0x21caff8b
100024fe  add     byte ptr [eax], dl
10002500  hlt     
10002501  and     dword ptr [eax], eax
10002503  adc     dl, bh
10002505  and     dword ptr [eax], eax
10002507  adc     byte ptr [eax], al
10002509  and     al, byte ptr [eax]
1000250b  adc     byte ptr [esi], al
1000250d  and     al, byte ptr [eax]
1000250f  adc     byte ptr [edx], cl
10002512  add     byte ptr [eax], dl
10002514  adc     ah, byte ptr [edx]
10002516  add     byte ptr [eax], dl
10002518  sbb     byte ptr [edx], ah
1000251a  add     byte ptr [eax], dl
1000251c  push    ds
1000251d  and     al, byte ptr [eax]
1000251f  adc     byte ptr [edx], ah
10002522  add     byte ptr [eax], dl
10002524  sub     ah, byte ptr [edx]
10002526  add     byte ptr [eax], dl
10002528  xor     byte ptr [edx], ah
1000252a  add     byte ptr [eax], dl
1000252c  and     al, byte ptr ss:[eax]
1000252f  adc     byte ptr [edx], bh
10002532  add     byte ptr [eax], dl
10002534  inc     edx
10002535  and     al, byte ptr [eax]
10002537  adc     dh, dl
10002539  and     dword ptr [eax], eax
1000253b  adc     al, dl
1000253d  and     dword ptr [eax], eax
1000253f  adc     ah, bl
10002541  and     dword ptr [eax], eax
10002543  adc     al, ch
10002545  and     dword ptr [eax], eax
10002547  adc     dl, ah
10002549  and     dword ptr [eax], eax
1000254b  adc     dh, ch
1000254d  and     dword ptr [eax], eax
1000254f  adc     ah, al
10002551  and     dword ptr [eax], eax
10002553  adc     ch, dh
10002555  and     al, byte ptr [eax]
10002557  adc     byte ptr [eax], al
10002559  push    ss
1000255a  push    ss
1000255b  push    ss
1000255c  push    ss
1000255d  push    ss
1000255e  push    ss
1000255f  push    ss
10002560  push    ss
10002561  push    ss
10002562  add     dword ptr [esi], edx
10002564  push    ss
10002565  push    ss
10002566  push    ss
10002567  push    ss
10002568  push    ss
10002569  push    ss
1000256a  push    ss
1000256b  push    ss
1000256c  add     dl, byte ptr [esi]
1000256e  push    ss
1000256f  push    ss
10002570  push    ss
10002571  push    ss
10002572  push    ss
10002573  push    ss
10002574  push    ss
10002575  push    ss
10002576  add     edx, dword ptr [esi]
10002578  push    ss
10002579  push    ss
1000257a  push    ss
1000257b  push    ss
1000257c  push    ss
1000257d  push    ss
1000257e  push    ss
1000257f  push    ss
10002580  add     al, 0x16
10002582  push    ss
10002583  push    ss
10002584  push    ss
10002585  push    ss
10002586  push    ss
10002587  push    ss
10002588  push    ss
10002589  push    ss
1000258a  add     eax, 0x16161616
1000258f  push    ss
10002590  push    ss
10002591  push    ss
10002592  push    ss
10002593  push    ss
10002594  push    es
10002595  push    ss
10002596  push    ss
10002597  push    ss
10002598  push    ss
10002599  push    ss
1000259a  push    ss
1000259b  push    ss
1000259c  push    ss
1000259d  push    ss
1000259e  pop     es
1000259f  push    ss
100025a0  push    ss
100025a1  push    ss
100025a2  push    ss
100025a3  push    ss
100025a4  push    ss
100025a5  push    ss
100025a6  push    ss
100025a7  push    ss
100025a8  or      byte ptr [esi], dl
100025aa  push    ss
100025ab  push    ss
100025ac  push    ss
100025ad  push    ss
100025ae  push    ss
100025af  push    ss
100025b0  push    ss
100025b1  push    ss
100025b2  or      dword ptr [esi], edx
100025b4  push    ss
100025b5  push    ss
100025b6  push    ss
100025b7  push    ss
100025b8  push    ss
100025b9  push    ss
100025ba  push    ss
100025bb  push    ss
100025bc  push    ss
100025bd  push    ss
100025be  push    ss
100025bf  push    ss
100025c0  push    ss
100025c1  push    ss
100025c2  push    ss
100025c3  push    ss
100025c4  push    ss
100025c5  push    ss
100025c6  or      dl, byte ptr [esi]
100025c8  push    ss
100025c9  push    ss
100025ca  push    ss
100025cb  push    ss
100025cc  push    ss
100025cd  push    ss
100025ce  push    ss
100025cf  push    ss
100025d0  or      edx, dword ptr [esi]
100025d2  push    ss
100025d3  push    ss
100025d4  push    ss
100025d5  push    ss
100025d6  push    ss
100025d7  push    ss
100025d8  push    ss
100025d9  push    ss
100025da  push    ss
100025db  push    ss
100025dc  push    ss
100025dd  push    ss
100025de  push    ss
100025df  push    ss
100025e0  push    ss
100025e1  or      al, 0x16
100025e3  push    ss
100025e4  or      eax, 0x16161616
100025e9  push    ss
100025ea  push    ss
100025eb  push    ss
100025ec  push    ss
100025ed  push    ss
100025ee  push    ss
100025ef  push    ss
100025f0  push    ss
100025f1  push    ss
100025f2  push    ss
100025f3  push    ss
100025f4  push    ss
100025f5  push    ss
100025f6  push    ss
100025f7  push    ss
100025f8  push    cs
100025f9  movups  xmm2, xmmword ptr [ecx]
100025fc  adc     dl, byte ptr [ebx]
100025fe  adc     al, 0x15
10002600  mov     bl, 0x22
10002602  add     byte ptr [eax], dl
10002604  .byte   0x8f
10002605  and     al, byte ptr [eax]
10002607  adc     byte ptr [ecx - 0x40efffde], cl
1000260d  and     al, byte ptr [eax]
1000260f  adc     ch, al
10002611  and     al, byte ptr [eax]
10002613  adc     byte ptr [ecx + 0x22], dh
10002616  add     byte ptr [eax], dl
10002618  mov     eax, dword ptr [0xad100022]
1000261d  and     al, byte ptr [eax]
1000261f  adc     bl, ah
10002621  and     al, byte ptr [eax]
10002623  adc     byte ptr [ecx - 0x64efffde], bh
10002629  and     al, byte ptr [eax]
1000262b  adc     bl, cl
1000262d  and     al, byte ptr [eax]
1000262f  adc     byte ptr [ebx - 0x2eefffde], al
10002635  and     al, byte ptr [eax]
10002637  adc     byte ptr [ebp + 0x22], bh
1000263a  add     byte ptr [eax], dl
1000263c  xlatb   
1000263d  and     al, byte ptr [eax]
1000263f  adc     byte ptr [edi + 0x22], dh
10002642  add     byte ptr [eax], dl
10002644  cmpsd   dword ptr [esi], dword ptr es:[edi]
10002645  and     al, byte ptr [eax]
10002647  adc     cl, ch
10002649  and     al, byte ptr [eax]
1000264b  adc     byte ptr [ebp - 0x22efffde], dl
10002651  and     al, byte ptr [eax]
10002653  .byte   0x10

; ---- sub_10002660  0x10002660, 70 bytes
10002660  mov     eax, dword ptr [0x1002c030]
10002665  sub     esp, 0x64
10002668  test    eax, eax
1000266a  je      0x100026a2
1000266c  push    edi
1000266d  mov     ecx, 0x19
10002672  xor     eax, eax
10002674  lea     edi, [esp + 4]
10002678  lea     edx, [esp + 4]
1000267c  rep stosddword ptr es:[edi], eax
1000267e  mov     dword ptr [esp + 0x54], eax
10002682  mov     eax, dword ptr [0x102bc9e4]
10002687  push    edx
10002688  push    0x400
1000268d  push    0
1000268f  mov     dword ptr [esp + 0x10], 0x64
10002697  mov     ecx, dword ptr [eax]
10002699  push    0
1000269b  push    0
1000269d  push    eax
1000269e  call    dword ptr [ecx + 0x14]
100026a1  pop     edi
100026a2  add     esp, 0x64
100026a5  ret     

; ---- DRV_SetActive  0x100026b0, 208 bytes
100026b0  mov     eax, dword ptr [0x10067930]
100026b5  push    esi
100026b6  test    eax, eax
100026b8  mov     dword ptr [0x1002c030], ecx
100026be  je      0x10002761
100026c4  test    ecx, ecx
100026c6  je      0x10002761
100026cc  push    0x1002e148   ; 'Regaining Focus\n'
100026d1  call    0x10006890   ; Debug_Print
100026d6  mov     esi, dword ptr [0x1002a044]   ; KERNEL32.dll!OutputDebugStringA
100026dc  add     esp, 4
100026df  push    0x1002e148   ; 'Regaining Focus\n'
100026e4  call    esi
100026e6  mov     eax, dword ptr [0x102bc9f0]
100026eb  push    eax
100026ec  mov     ecx, dword ptr [eax]
100026ee  call    dword ptr [ecx + 0x60]
100026f1  cmp     eax, 0x887601c2
100026f6  jne     0x10002746
100026f8  call    0x100010f0   ; DDraw_RestoreAll
100026fd  test    eax, eax
100026ff  jne     0x1000272b
10002701  push    0x1002e110   ; 'Regained focus and restored all DirectDraw surfaces\n'
10002706  call    0x10006890   ; Debug_Print
1000270b  add     esp, 4
1000270e  push    0x1002e110   ; 'Regained focus and restored all DirectDraw surfaces\n'
10002713  call    esi
10002715  mov     edx, dword ptr [0x10067938]
1000271b  push    1
1000271d  push    edx
1000271e  call    dword ptr [0x1002a130]   ; USER32.dll!ShowWindow
10002724  mov     eax, 1
10002729  pop     esi
1000272a  ret     
1000272b  push    0x1002e0f4   ; "Couldn't restore surfaces!\n"
10002730  call    0x10006890   ; Debug_Print
10002735  add     esp, 4
10002738  push    0x1002e0f4   ; "Couldn't restore surfaces!\n"
1000273d  call    esi
1000273f  mov     eax, 1
10002744  pop     esi
10002745  ret     
10002746  push    0x1002e0d0   ; 'Regained focus, no surfaces lost\n'
1000274b  call    0x10006890   ; Debug_Print
10002750  add     esp, 4
10002753  push    0x1002e0d0   ; 'Regained focus, no surfaces lost\n'
10002758  call    esi
1000275a  mov     eax, 1
1000275f  pop     esi
10002760  ret     
10002761  push    0x1002e0c4   ; 'Lost Focus\n'
10002766  call    0x10006890   ; Debug_Print
1000276b  add     esp, 4
1000276e  push    0x1002e0c4   ; 'Lost Focus\n'
10002773  call    dword ptr [0x1002a044]   ; KERNEL32.dll!OutputDebugStringA
10002779  mov     eax, 1
1000277e  pop     esi
1000277f  ret     

; ---- THandle_FindFree  0x10002780, 48 bytes
10002780  mov     edx, 0x1014e5e0
10002785  xor     eax, eax
10002787  cmp     dword ptr [edx], 0
1000278a  je      0x1000279a
1000278c  inc     eax
1000278d  add     edx, 0x64
10002790  cmp     eax, 0x3a98
10002795  jl      0x10002787
10002797  xor     eax, eax
10002799  ret     
1000279a  push    edi
1000279b  mov     ecx, 0x19
100027a0  xor     eax, eax
100027a2  mov     edi, edx
100027a4  rep stosddword ptr es:[edi], eax
100027a6  mov     dword ptr [edx], 1
100027ac  mov     eax, edx
100027ae  pop     edi
100027af  ret     

; ---- THandle_Release  0x100027b0, 119 bytes
100027b0  push    edi
100027b1  mov     edi, dword ptr [esp + 8]
100027b5  cmp     dword ptr [edi], 0
100027b8  jne     0x100027be
100027ba  xor     eax, eax
100027bc  pop     edi
100027bd  ret     
100027be  mov     eax, dword ptr [edi + 0x58]
100027c1  test    eax, eax
100027c3  je      0x100027ce
100027c5  push    eax
100027c6  call    0x100027b0   ; THandle_Release
100027cb  add     esp, 4
100027ce  mov     eax, dword ptr [edi + 0x5c]
100027d1  test    eax, eax
100027d3  je      0x100027de
100027d5  push    eax
100027d6  call    0x100027b0   ; THandle_Release
100027db  add     esp, 4
100027de  mov     eax, dword ptr [edi + 0xc]
100027e1  push    ebx
100027e2  xor     ebx, ebx
100027e4  test    eax, eax
100027e6  jle     0x10002816
100027e8  push    esi
100027e9  lea     esi, [edi + 0x18]
100027ec  mov     eax, dword ptr [0x100851f0]
100027f1  test    eax, eax
100027f3  jne     0x10002804
100027f5  mov     eax, dword ptr [esi]
100027f7  test    eax, eax
100027f9  je      0x10002804
100027fb  push    eax
100027fc  call    0x10018362   ; sub_10018362
10002801  add     esp, 4
10002804  mov     dword ptr [esi], 0
1000280a  mov     eax, dword ptr [edi + 0xc]
1000280d  inc     ebx
1000280e  add     esi, 4
10002811  cmp     ebx, eax
10002813  jl      0x100027ec
10002815  pop     esi
10002816  mov     ecx, 0x19
1000281b  xor     eax, eax
1000281d  rep stosddword ptr es:[edi], eax
1000281f  pop     ebx
10002820  mov     eax, 1
10002825  pop     edi
10002826  ret     

; ---- THandle_ReleaseAll  0x10002830, 40 bytes
10002830  push    esi
10002831  push    edi
10002832  mov     esi, 0x1014e5e0
10002837  mov     edi, 0x3a98
1000283c  cmp     dword ptr [esi], 0
1000283f  je      0x1000284a
10002841  push    esi
10002842  call    0x100027b0   ; THandle_Release
10002847  add     esp, 4
1000284a  add     esi, 0x64
1000284d  dec     edi
1000284e  jne     0x1000283c
10002850  pop     edi
10002851  mov     eax, 1
10002856  pop     esi
10002857  ret     

; ---- SOFT_CreateTexture  0x10002860, 508 bytes
10002860  push    ecx
10002861  push    ebx
10002862  push    ebp
10002863  push    esi
10002864  push    edi
10002865  mov     edi, edx
10002867  mov     esi, ecx
10002869  call    0x10002780   ; THandle_FindFree
1000286e  mov     ebx, eax
10002870  test    ebx, ebx
10002872  jne     0x1000288d
10002874  push    0x1002e220   ; 'SOFT_CreateTexture: No more handles left.'
10002879  push    7
1000287b  call    0x100063c0   ; SetLastDrvError
10002880  add     esp, 8
10002883  xor     eax, eax
10002885  pop     edi
10002886  pop     esi
10002887  pop     ebp
10002888  pop     ebx
10002889  pop     ecx
1000288a  ret     8
1000288d  mov     eax, dword ptr [esp + 0x1c]
10002891  test    byte ptr [eax + 4], 2
10002895  je      0x1000292c
1000289b  cmp     esi, 0x100
100028a1  jle     0x100028bc
100028a3  push    0x1002e1fc   ; 'SOFT_CreateTexture: Width > 256.'
100028a8  push    7
100028aa  call    0x100063c0   ; SetLastDrvError
100028af  add     esp, 8
100028b2  xor     eax, eax
100028b4  pop     edi
100028b5  pop     esi
100028b6  pop     ebp
100028b7  pop     ebx
100028b8  pop     ecx
100028b9  ret     8
100028bc  cmp     edi, 0x100
100028c2  jle     0x100028dd
100028c4  push    0x1002e1d8   ; 'SOFT_CreateTexture: Height > 256.'
100028c9  push    7
100028cb  call    0x100063c0   ; SetLastDrvError
100028d0  add     esp, 8
100028d3  xor     eax, eax
100028d5  pop     edi
100028d6  pop     esi
100028d7  pop     ebp
100028d8  pop     ebx
100028d9  pop     ecx
100028da  ret     8
100028dd  push    esi
100028de  call    0x10002b90   ; sub_10002b90
100028e3  push    edi
100028e4  mov     ebp, eax
100028e6  call    0x10002b90   ; sub_10002b90
100028eb  add     esp, 8
100028ee  cmp     esi, ebp
100028f0  je      0x1000290b
100028f2  push    0x1002e1b0   ; 'SOFT_CreateTexture: Not a power of 2.'
100028f7  push    7
100028f9  call    0x100063c0   ; SetLastDrvError
100028fe  add     esp, 8
10002901  xor     eax, eax
10002903  pop     edi
10002904  pop     esi
10002905  pop     ebp
10002906  pop     ebx
10002907  pop     ecx
10002908  ret     8
1000290b  cmp     edi, eax
1000290d  je      0x10002928
1000290f  push    0x1002e1b0   ; 'SOFT_CreateTexture: Not a power of 2.'
10002914  push    7
10002916  call    0x100063c0   ; SetLastDrvError
1000291b  add     esp, 8
1000291e  xor     eax, eax
10002920  pop     edi
10002921  pop     esi
10002922  pop     ebp
10002923  pop     ebx
10002924  pop     ecx
10002925  ret     8
10002928  mov     eax, dword ptr [esp + 0x1c]
1000292c  mov     ecx, dword ptr [esp + 0x18]
10002930  mov     dword ptr [ebx + 4], esi
10002933  mov     dword ptr [ebx + 0xc], ecx
10002936  mov     dword ptr [ebx + 8], edi
10002939  mov     edx, dword ptr [eax]
1000293b  mov     dword ptr [ebx + 0x10], edx
1000293e  mov     edx, dword ptr [eax + 4]
10002941  mov     dword ptr [ebx + 0x14], edx
10002944  xor     edx, edx
10002946  cmp     ecx, edx
10002948  mov     dword ptr [ebx + 0x60], edx
1000294b  mov     dword ptr [esp + 0x10], edx
1000294f  jle     0x100029f9
10002955  lea     ebp, [ebx + 0x18]
10002958  jmp     0x1000295e
1000295a  mov     eax, dword ptr [esp + 0x1c]
1000295e  mov     cl, byte ptr [eax + 4]
10002961  mov     eax, dword ptr [eax]
10002963  test    cl, 8
10002966  je      0x1000298c
10002968  cmp     eax, 0x11
1000296b  je      0x10002976
1000296d  cmp     eax, 0xd
10002970  jne     0x10002a03
10002976  mov     eax, esi
10002978  imul    eax, edi
1000297b  shl     eax, 2
1000297e  push    eax
1000297f  call    0x100183aa   ; _malloc
10002984  add     esp, 4
10002987  mov     dword ptr [ebp], eax
1000298a  jmp     0x100029e1
1000298c  dec     eax
1000298d  cmp     eax, 8
10002990  ja      0x10002a1c
10002996  jmp     dword ptr [eax*4 + 0x10002a38]
1000299d  mov     ecx, esi
1000299f  imul    ecx, edi
100029a2  shl     ecx, 1
100029a4  jmp     0x100029c0
100029a6  mov     edx, esi
100029a8  imul    edx, edi
100029ab  shl     edx, 1
100029ad  push    edx
100029ae  jmp     0x100029c1
100029b0  mov     eax, esi
100029b2  imul    eax, edi
100029b5  push    eax
100029b6  jmp     0x100029c1
100029b8  mov     eax, esi
100029ba  imul    eax, edi
100029bd  lea     ecx, [eax + eax*2]
100029c0  push    ecx
100029c1  call    0x100183aa   ; _malloc
100029c6  mov     edx, dword ptr [esp + 0x20]
100029ca  mov     dword ptr [ebp], eax
100029cd  add     esp, 4
100029d0  test    dword ptr [edx + 4], 0x20000
100029d7  je      0x100029e1
100029d9  mov     eax, dword ptr [ebx + 0x60]
100029dc  or      al, 4
100029de  mov     dword ptr [ebx + 0x60], eax
100029e1  mov     eax, dword ptr [esp + 0x10]
100029e5  mov     ecx, dword ptr [esp + 0x18]
100029e9  inc     eax
100029ea  add     ebp, 4
100029ed  cmp     eax, ecx
100029ef  mov     dword ptr [esp + 0x10], eax
100029f3  jl      0x1000295a
100029f9  pop     edi
100029fa  pop     esi
100029fb  mov     eax, ebx
100029fd  pop     ebp
100029fe  pop     ebx
100029ff  pop     ecx
10002a00  ret     8
10002a03  push    0x1002e18c   ; 'SOFT_CreateTexture: Bad Pal format.'
10002a08  push    7
10002a0a  call    0x100063c0   ; SetLastDrvError
10002a0f  add     esp, 8
10002a12  xor     eax, eax
10002a14  pop     edi
10002a15  pop     esi
10002a16  pop     ebp
10002a17  pop     ebx
10002a18  pop     ecx
10002a19  ret     8
10002a1c  push    0x1002e160   ; 'SOFT_Create3DTexture: Invalid pixel format.'
10002a21  push    7
10002a23  call    0x100063c0   ; SetLastDrvError
10002a28  add     esp, 8
10002a2b  xor     eax, eax
10002a2d  pop     edi
10002a2e  pop     esi
10002a2f  pop     ebp
10002a30  pop     ebx
10002a31  pop     ecx
10002a32  ret     8
10002a35  lea     ecx, [ecx]
10002a38  mov     al, 0x29
10002a3a  add     byte ptr [eax], dl
10002a3c  sbb     al, 0x2a
10002a3e  add     byte ptr [eax], dl
10002a40  cmpsb   byte ptr [esi], byte ptr es:[edi]
10002a41  sub     dword ptr [eax], eax
10002a43  adc     byte ptr [edx + ebp], bl
10002a46  add     byte ptr [eax], dl
10002a48  popfd   
10002a49  sub     dword ptr [eax], eax
10002a4b  adc     byte ptr [edx + ebp], bl
10002a4e  add     byte ptr [eax], dl
10002a50  sbb     al, 0x2a
10002a52  add     byte ptr [eax], dl
10002a54  sbb     al, 0x2a
10002a56  add     byte ptr [eax], dl
10002a58  .byte   0xb8
10002a59  sub     dword ptr [eax], eax
10002a5b  .byte   0x10

; ---- DRV_THandle_Slot54  0x10002a60, 90 bytes
10002a60  push    esi
10002a61  push    edi
10002a62  mov     esi, dword ptr [esp + 0xc]
10002a66  mov     edi, ecx
10002a68  mov     ecx, edx
10002a6a  mov     eax, dword ptr [edi + 4]
10002a6d  sar     eax, cl
10002a6f  mov     dword ptr [esi], eax
10002a71  mov     eax, dword ptr [edi + 8]
10002a74  sar     eax, cl
10002a76  mov     ecx, dword ptr [esi]
10002a78  mov     dword ptr [esi + 0x10], 0
10002a7f  mov     dword ptr [esi + 8], ecx
10002a82  mov     dword ptr [esi + 4], eax
10002a85  mov     edx, dword ptr [edi + 0x10]
10002a88  mov     dword ptr [esi + 0x14], edx
10002a8b  mov     eax, dword ptr [edi + 0x14]
10002a8e  mov     dword ptr [esi + 0x18], eax
10002a91  mov     ecx, dword ptr [0x100851f0]
10002a97  test    ecx, ecx
10002a99  mov     eax, 1
10002a9e  je      0x10002aa9
10002aa0  mov     dword ptr [esi + 0xc], 0xff
10002aa7  jmp     0x10002aac
10002aa9  mov     dword ptr [esi + 0xc], eax
10002aac  test    byte ptr [edi + 0x60], 4
10002ab0  je      0x10002ab5
10002ab2  mov     dword ptr [esi + 0x10], eax
10002ab5  pop     edi
10002ab6  pop     esi
10002ab7  ret     4

; ---- DRV_THandle_SetPalette  0x10002ac0, 9 bytes
10002ac0  mov     dword ptr [ecx + 0x58], edx
10002ac3  mov     eax, 1
10002ac8  ret     

; ---- DRV_THandle_GetPalette  0x10002ad0, 4 bytes
10002ad0  mov     eax, dword ptr [ecx + 0x58]
10002ad3  ret     

; ---- DRV_THandle_Slot4c  0x10002ae0, 27 bytes
10002ae0  test    dword ptr [ecx + 0x14], 0x10000
10002ae7  je      0x10002af8
10002ae9  test    byte ptr [edx + 0x14], 0x10
10002aed  je      0x10002af8
10002aef  mov     dword ptr [ecx + 0x5c], edx
10002af2  mov     eax, 1
10002af7  ret     
10002af8  xor     eax, eax
10002afa  ret     

; ---- DRV_THandle_Slot50  0x10002b00, 4 bytes
10002b00  mov     eax, dword ptr [ecx + 0x5c]
10002b03  ret     

; ---- DRV_THandle_Destroy  0x10002b10, 10 bytes
10002b10  push    ecx
10002b11  call    0x100027b0   ; THandle_Release
10002b16  add     esp, 4
10002b19  ret     

; ---- DRV_THandle_Lock  0x10002b20, 39 bytes
10002b20  mov     eax, ecx
10002b22  push    esi
10002b23  mov     esi, 8
10002b28  mov     ecx, edx
10002b2a  shl     esi, cl
10002b2c  mov     ecx, dword ptr [eax + 0x60]
10002b2f  or      ecx, esi
10002b31  pop     esi
10002b32  mov     dword ptr [eax + 0x60], ecx
10002b35  mov     ecx, dword ptr [esp + 4]
10002b39  mov     eax, dword ptr [eax + edx*4 + 0x18]
10002b3d  mov     dword ptr [ecx], eax
10002b3f  mov     eax, 1
10002b44  ret     4

; ---- DRV_THandle_UnLock  0x10002b50, 39 bytes
10002b50  push    esi
10002b51  mov     esi, ecx
10002b53  mov     eax, 8
10002b58  mov     ecx, edx
10002b5a  shl     eax, cl
10002b5c  mov     ecx, dword ptr [esi + 0x60]
10002b5f  test    eax, ecx
10002b61  jne     0x10002b67
10002b63  xor     eax, eax
10002b65  pop     esi
10002b66  ret     
10002b67  not     eax
10002b69  and     eax, ecx
10002b6b  or      al, 1
10002b6d  mov     dword ptr [esi + 0x60], eax
10002b70  mov     eax, 1
10002b75  pop     esi
10002b76  ret     

; ---- DRV_Reset  0x10002b80, 5 bytes
10002b80  jmp     0x10002830   ; THandle_ReleaseAll

; ---- sub_10002b90  0x10002b90, 138 bytes
10002b90  mov     eax, dword ptr [esp + 4]
10002b94  cmp     eax, 1
10002b97  jle     0x10002ba4
10002b99  cmp     eax, 2
10002b9c  jg      0x10002ba9
10002b9e  mov     eax, 2
10002ba3  ret     
10002ba4  cmp     eax, 2
10002ba7  jle     0x10002bb4
10002ba9  cmp     eax, 4
10002bac  jg      0x10002bb9
10002bae  mov     eax, 4
10002bb3  ret     
10002bb4  cmp     eax, 4
10002bb7  jle     0x10002bc4
10002bb9  cmp     eax, 8
10002bbc  jg      0x10002bc9
10002bbe  mov     eax, 8
10002bc3  ret     
10002bc4  cmp     eax, 8
10002bc7  jle     0x10002bd4
10002bc9  cmp     eax, 0x10
10002bcc  jg      0x10002bd9
10002bce  mov     eax, 0x10
10002bd3  ret     
10002bd4  cmp     eax, 0x10
10002bd7  jle     0x10002be4
10002bd9  cmp     eax, 0x20
10002bdc  jg      0x10002be9
10002bde  mov     eax, 0x20
10002be3  ret     
10002be4  cmp     eax, 0x20
10002be7  jle     0x10002bf4
10002be9  cmp     eax, 0x40
10002bec  jg      0x10002bf9
10002bee  mov     eax, 0x40
10002bf3  ret     
10002bf4  cmp     eax, 0x40
10002bf7  jle     0x10002c06
10002bf9  cmp     eax, 0x80
10002bfe  jg      0x10002c0d
10002c00  mov     eax, 0x80
10002c05  ret     
10002c06  cmp     eax, 0x80
10002c0b  jle     0x10002c19
10002c0d  cmp     eax, 0x100
10002c12  jg      0x10002c19
10002c14  mov     eax, 0x100
10002c19  ret     

; ---- DRV_RenderGouraudPoly  0x10002c20, 595 bytes
10002c20  mov     eax, dword ptr [0x1002c030]
10002c25  sub     esp, 0x6c
10002c28  test    eax, eax
10002c2a  push    ebx
10002c2b  push    ebp
10002c2c  push    esi
10002c2d  push    edi
10002c2e  mov     ebp, ecx
10002c30  je      0x10002e64
10002c36  mov     eax, dword ptr [0x100851f0]
10002c3b  test    eax, eax
10002c3d  je      0x10002d39
10002c43  mov     al, byte ptr [esp + 0x80]
10002c4a  test    al, 4
10002c4c  je      0x10002c6a
10002c4e  test    al, 8
10002c50  je      0x10002c5e
10002c52  mov     dword ptr [0x10067980], 0x10021ef2   ; sub_10021ef2
10002c5c  jmp     0x10002c82
10002c5e  mov     dword ptr [0x10067980], 0x1002216b   ; sub_1002216b
10002c68  jmp     0x10002c82
10002c6a  test    al, 8
10002c6c  mov     dword ptr [0x10067980], 0x10022087   ; sub_10022087
10002c76  jne     0x10002c82
10002c78  mov     dword ptr [0x10067980], 0x10021fa0   ; sub_10021fa0
10002c82  cmp     edx, 3
10002c85  jne     0x10002ccc
10002c87  mov     ecx, 9
10002c8c  mov     esi, ebp
10002c8e  lea     edi, [esp + 0x58]
10002c92  lea     eax, [esp + 0x10]
10002c96  rep movsddword ptr es:[edi], dword ptr [esi]
10002c98  lea     esi, [ebp + 0x24]
10002c9b  mov     ecx, 9
10002ca0  lea     edi, [esp + 0x34]
10002ca4  push    eax
10002ca5  rep movsddword ptr es:[edi], dword ptr [esi]
10002ca7  lea     esi, [ebp + 0x48]
10002caa  mov     ecx, 9
10002caf  lea     edi, [esp + 0x14]
10002cb3  rep movsddword ptr es:[edi], dword ptr [esi]
10002cb5  call    0x10004dd0   ; sub_10004dd0
10002cba  add     esp, 4
10002cbd  mov     eax, 1
10002cc2  pop     edi
10002cc3  pop     esi
10002cc4  pop     ebp
10002cc5  pop     ebx
10002cc6  add     esp, 0x6c
10002cc9  ret     4
10002ccc  lea     eax, [edx - 2]
10002ccf  test    eax, eax
10002cd1  jle     0x10002e64
10002cd7  lea     ebx, [ebp + 0x48]
10002cda  mov     dword ptr [esp + 0x80], eax
10002ce1  mov     ecx, 9
10002ce6  mov     esi, ebp
10002ce8  lea     edi, [esp + 0x10]
10002cec  rep movsddword ptr es:[edi], dword ptr [esi]
10002cee  lea     esi, [ebx - 0x24]
10002cf1  mov     ecx, 9
10002cf6  lea     edi, [esp + 0x34]
10002cfa  rep movsddword ptr es:[edi], dword ptr [esi]
10002cfc  mov     ecx, 9
10002d01  mov     esi, ebx
10002d03  lea     edi, [esp + 0x58]
10002d07  rep movsddword ptr es:[edi], dword ptr [esi]
10002d09  lea     ecx, [esp + 0x10]
10002d0d  push    ecx
10002d0e  call    0x10004dd0   ; sub_10004dd0
10002d13  mov     eax, dword ptr [esp + 0x84]
10002d1a  add     esp, 4
10002d1d  add     ebx, 0x24
10002d20  dec     eax
10002d21  mov     dword ptr [esp + 0x80], eax
10002d28  jne     0x10002ce1
10002d2a  pop     edi
10002d2b  pop     esi
10002d2c  pop     ebp
10002d2d  mov     eax, 1
10002d32  pop     ebx
10002d33  add     esp, 0x6c
10002d36  ret     4
10002d39  mov     eax, dword ptr [0x10085178]
10002d3e  cmp     eax, 0x3e0
10002d43  mov     al, byte ptr [esp + 0x80]
10002d4a  jne     0x10002d88
10002d4c  test    al, 4
10002d4e  je      0x10002d6c
10002d50  test    al, 8
10002d52  je      0x10002d60
10002d54  mov     dword ptr [0x10067a00], 0x10009df0   ; sub_10009df0
10002d5e  jmp     0x10002dc0
10002d60  mov     dword ptr [0x10067a00], 0x10009ff0   ; sub_10009ff0
10002d6a  jmp     0x10002dc0
10002d6c  test    al, 8
10002d6e  je      0x10002d7c
10002d70  mov     dword ptr [0x10067a00], 0x1000a4b0   ; sub_1000a4b0
10002d7a  jmp     0x10002dc0
10002d7c  mov     dword ptr [0x10067a00], 0x1000a250   ; sub_1000a250
10002d86  jmp     0x10002dc0
10002d88  test    al, 4
10002d8a  je      0x10002da8
10002d8c  test    al, 8
10002d8e  je      0x10002d9c
10002d90  mov     dword ptr [0x10067a00], 0x10012070   ; sub_10012070
10002d9a  jmp     0x10002dc0
10002d9c  mov     dword ptr [0x10067a00], 0x10012270   ; sub_10012270
10002da6  jmp     0x10002dc0
10002da8  test    al, 8
10002daa  mov     dword ptr [0x10067a00], 0x10012730   ; sub_10012730
10002db4  jne     0x10002dc0
10002db6  mov     dword ptr [0x10067a00], 0x100124d0   ; sub_100124d0
10002dc0  cmp     edx, 3
10002dc3  jne     0x10002e0a
10002dc5  mov     ecx, 9
10002dca  mov     esi, ebp
10002dcc  lea     edi, [esp + 0x58]
10002dd0  lea     edx, [esp + 0x10]
10002dd4  rep movsddword ptr es:[edi], dword ptr [esi]
10002dd6  lea     esi, [ebp + 0x24]
10002dd9  mov     ecx, 9
10002dde  lea     edi, [esp + 0x34]
10002de2  push    edx
10002de3  rep movsddword ptr es:[edi], dword ptr [esi]
10002de5  lea     esi, [ebp + 0x48]
10002de8  mov     ecx, 9
10002ded  lea     edi, [esp + 0x14]
10002df1  rep movsddword ptr es:[edi], dword ptr [esi]
10002df3  call    0x10005070   ; sub_10005070
10002df8  add     esp, 4
10002dfb  mov     eax, 1
10002e00  pop     edi
10002e01  pop     esi
10002e02  pop     ebp
10002e03  pop     ebx
10002e04  add     esp, 0x6c
10002e07  ret     4
10002e0a  lea     eax, [edx - 2]
10002e0d  test    eax, eax
10002e0f  jle     0x10002e64
10002e11  lea     ebx, [ebp + 0x48]
10002e14  mov     dword ptr [esp + 0x80], eax
10002e1b  mov     ecx, 9
10002e20  mov     esi, ebp
10002e22  lea     edi, [esp + 0x10]
10002e26  lea     eax, [esp + 0x10]
10002e2a  rep movsddword ptr es:[edi], dword ptr [esi]
10002e2c  lea     esi, [ebx - 0x24]
10002e2f  mov     ecx, 9
10002e34  lea     edi, [esp + 0x34]
10002e38  push    eax
10002e39  rep movsddword ptr es:[edi], dword ptr [esi]
10002e3b  mov     ecx, 9
10002e40  mov     esi, ebx
10002e42  lea     edi, [esp + 0x5c]
10002e46  rep movsddword ptr es:[edi], dword ptr [esi]
10002e48  call    0x10005070   ; sub_10005070
10002e4d  mov     eax, dword ptr [esp + 0x84]
10002e54  add     esp, 4
10002e57  add     ebx, 0x24
10002e5a  dec     eax
10002e5b  mov     dword ptr [esp + 0x80], eax
10002e62  jne     0x10002e1b
10002e64  pop     edi
10002e65  pop     esi
10002e66  pop     ebp
10002e67  mov     eax, 1
10002e6c  pop     ebx
10002e6d  add     esp, 0x6c
10002e70  ret     4

; ---- sub_10002e80  0x10002e80, 181 bytes
10002e80  push    ebp
10002e81  mov     ebp, esp
10002e83  sub     esp, 0xc
10002e86  push    ebx
10002e87  push    esi
10002e88  push    edi
10002e89  push    ecx
10002e8a  push    ebx
10002e8b  push    esi
10002e8c  push    edi
10002e8d  push    edx
10002e8e  mov     eax, dword ptr [ebp + 8]
10002e91  fld     dword ptr [eax + 0xc]
10002e94  fadd    dword ptr [eax + 0x1c]
10002e97  fld     dword ptr [eax + 0x10]
10002e9a  fadd    dword ptr [eax + 0x20]
10002e9d  fld     dword ptr [eax + 0x14]
10002ea0  fadd    dword ptr [eax + 0x24]
10002ea3  fld     dword ptr [eax + 0x18]
10002ea6  fadd    dword ptr [eax + 0x28]
10002ea9  fxch    st(2)
10002eab  fst     dword ptr [eax + 0x10]
10002eae  fadd    dword ptr [0x1002e320]
10002eb4  fxch    st(2)
10002eb6  fst     dword ptr [eax + 0x18]
10002eb9  fadd    dword ptr [0x1002e320]
10002ebf  fxch    st(1)
10002ec1  fst     dword ptr [eax + 0x14]
10002ec4  fadd    dword ptr [0x1002e320]
10002eca  fxch    st(2)
10002ecc  fstp    dword ptr [ebp - 0xc]
10002ecf  fstp    dword ptr [ebp - 8]
10002ed2  fstp    dword ptr [ebp - 4]
10002ed5  mov     edx, dword ptr [0x1002e320]
10002edb  mov     ebx, dword ptr [ebp - 0xc]
10002ede  mov     ecx, dword ptr [ebp - 4]
10002ee1  sub     ebx, edx
10002ee3  mov     esi, dword ptr [ebp - 8]
10002ee6  sub     ecx, edx
10002ee8  sub     esi, edx
10002eea  and     ebx, 0xfc
10002ef0  fst     dword ptr [eax + 0xc]
10002ef3  and     ecx, 0xfc
10002ef9  and     esi, 0xfc
10002eff  fsub    dword ptr [0x1002e324]
10002f05  mov     dword ptr [eax + 0x2c], ebx
10002f08  mov     dword ptr [eax + 0x30], ecx
10002f0b  fadd    dword ptr [0x1002e320]
10002f11  mov     dword ptr [eax + 0x34], esi
10002f14  fstp    dword ptr [eax]
10002f16  sub     dword ptr [eax], edx
10002f18  pop     edx
10002f19  pop     edi
10002f1a  pop     esi
10002f1b  pop     ebx
10002f1c  pop     ecx
10002f1d  mov     eax, dword ptr [ebp + 8]
10002f20  pop     edi
10002f21  pop     esi
10002f22  pop     ebx
10002f23  mov     edx, dword ptr [eax + 4]
10002f26  mov     ecx, dword ptr [eax + 8]
10002f29  inc     edx
10002f2a  dec     ecx
10002f2b  mov     dword ptr [eax + 4], edx
10002f2e  mov     dword ptr [eax + 8], ecx
10002f31  mov     esp, ebp
10002f33  pop     ebp
10002f34  ret     

; ---- sub_10002f40  0x10002f40, 314 bytes
10002f40  push    ebp
10002f41  mov     ebp, esp
10002f43  sub     esp, 0xc
10002f46  push    ebx
10002f47  push    esi
10002f48  push    edi
10002f49  push    ebx
10002f4a  mov     eax, dword ptr [ebp + 0x14]
10002f4d  mov     edx, dword ptr [ebp + 0x10]
10002f50  shl     eax, 2
10002f53  mov     ebx, dword ptr [ebp + 0xc]
10002f56  shl     edx, 2
10002f59  lea     eax, [eax + eax*8]
10002f5c  lea     edx, [edx + edx*8]
10002f5f  fld     dword ptr [ebx + eax + 4]
10002f63  fld     dword ptr [ebx + edx + 4]
10002f67  fsub    st(1), st(0)
10002f69  fld     dword ptr [ebx + eax + 4]
10002f6d  fadd    dword ptr [0x1002e324]
10002f73  fadd    dword ptr [0x1002e320]
10002f79  fxch    st(2)
10002f7b  fstp    dword ptr [ebp - 0xc]
10002f7e  fadd    dword ptr [0x1002e324]
10002f84  fadd    dword ptr [0x1002e320]
10002f8a  fxch    st(1)
10002f8c  fstp    dword ptr [ebp - 8]
10002f8f  fld     dword ptr [ebx + edx]
10002f92  fxch    st(1)
10002f94  fstp    dword ptr [ebp - 4]
10002f97  fadd    dword ptr [0x1002e320]
10002f9d  mov     ebx, dword ptr [0x1002e320]
10002fa3  mov     eax, dword ptr [ebp + 8]
10002fa6  sub     dword ptr [ebp - 8], ebx
10002fa9  fstp    dword ptr [eax]
10002fab  sub     dword ptr [ebp - 4], ebx
10002fae  sub     dword ptr [eax], ebx
10002fb0  pop     ebx
10002fb1  mov     eax, dword ptr [ebp - 8]
10002fb4  mov     edx, dword ptr [ebp - 4]
10002fb7  mov     esi, dword ptr [ebp + 8]
10002fba  mov     ecx, dword ptr [ebp + 0x10]
10002fbd  mov     ebx, dword ptr [ebp + 0xc]
10002fc0  sub     eax, edx
10002fc2  mov     dword ptr [esi + 8], eax
10002fc5  test    eax, eax
10002fc7  mov     eax, dword ptr [ebp + 0x14]
10002fca  jle     0x10002fe2
10002fcc  lea     edx, [eax + eax*8]
10002fcf  lea     edi, [ecx + ecx*8]
10002fd2  fld     dword ptr [ebx + edx*4 + 4]
10002fd6  fsub    dword ptr [ebx + edi*4 + 4]
10002fda  fdivr   dword ptr [0x1002a228]
10002fe0  jmp     0x10002fe8
10002fe2  fld     dword ptr [0x1002a228]
10002fe8  mov     edx, dword ptr [ebp - 4]
10002feb  lea     ecx, [ecx + ecx*8]
10002fee  mov     dword ptr [esi + 4], edx
10002ff1  lea     edx, [eax + eax*8]
10002ff4  fld     dword ptr [ebx + ecx*4]
10002ff7  lea     edi, [ebx + ecx*4]
10002ffa  lea     ebx, [ebx + edx*4]
10002ffd  fst     dword ptr [esi + 0xc]
10003000  fld     dword ptr [ebx]
10003002  fsub    st(1)
10003004  fmul    st(2)
10003006  fstp    dword ptr [esi + 0x1c]
10003009  fstp    st(0)
1000300b  fld     dword ptr [edi + 0x14]
1000300e  fst     dword ptr [esi + 0x10]
10003011  fld     dword ptr [ebx + 0x14]
10003014  fsub    st(1)
10003016  fmul    st(2)
10003018  fstp    dword ptr [esi + 0x20]
1000301b  fstp    st(0)
1000301d  fld     dword ptr [edi + 0x14]
10003020  call    0x10018488   ; __ftol
10003025  and     eax, 0xfc
1000302a  mov     dword ptr [esi + 0x2c], eax
1000302d  fld     dword ptr [edi + 0x18]
10003030  fst     dword ptr [esi + 0x14]
10003033  fld     dword ptr [ebx + 0x18]
10003036  fsub    st(1)
10003038  fmul    st(2)
1000303a  fstp    dword ptr [esi + 0x24]
1000303d  fstp    st(0)
1000303f  fld     dword ptr [edi + 0x18]
10003042  call    0x10018488   ; __ftol
10003047  and     eax, 0xfc
1000304c  mov     dword ptr [esi + 0x30], eax
1000304f  fld     dword ptr [edi + 0x1c]
10003052  fst     dword ptr [esi + 0x18]
10003055  fld     dword ptr [ebx + 0x1c]
10003058  fsub    st(1)
1000305a  fmul    st(2)
1000305c  fstp    dword ptr [esi + 0x28]
1000305f  fstp    st(0)
10003061  fstp    st(0)
10003063  fld     dword ptr [edi + 0x1c]
10003066  call    0x10018488   ; __ftol
1000306b  and     eax, 0xfc
10003070  pop     edi
10003071  mov     dword ptr [esi + 0x34], eax
10003074  pop     esi
10003075  pop     ebx
10003076  mov     esp, ebp
10003078  pop     ebp
10003079  ret     

; ---- sub_10003080  0x10003080, 680 bytes
10003080  mov     ecx, dword ptr [0x1014e5c8]
10003086  push    ebx
10003087  push    ebp
10003088  push    esi
10003089  mov     esi, dword ptr [esp + 0x10]
1000308d  push    edi
1000308e  mov     edi, dword ptr [esp + 0x18]
10003092  mov     eax, dword ptr [esi + 4]
10003095  mov     ebp, dword ptr [esi + 0x38]
10003098  mov     ebx, dword ptr [edi + 0x38]
1000309b  mov     dword ptr [esp + 0x18], eax
1000309f  test    ecx, ecx
100030a1  jne     0x1000311b
100030a3  mov     ecx, dword ptr [0x1014e4d0]
100030a9  mov     dword ptr [0x1014e5c8], 1
100030b3  inc     ecx
100030b4  mov     dword ptr [0x1014e4d0], ecx
100030ba  mov     ecx, dword ptr [0x1014e594]
100030c0  test    ecx, ecx
100030c2  je      0x10003111
100030c4  mov     eax, dword ptr [0x100851f0]
100030c9  test    eax, eax
100030cb  je      0x100030ee
100030cd  call    0x1002940e   ; sub_1002940e
100030d2  mov     ecx, dword ptr [0x1014e594]
100030d8  lea     eax, [esp + 0x14]
100030dc  push    eax
100030dd  push    ecx
100030de  call    dword ptr [0x1002e44c]
100030e4  add     esp, 8
100030e7  call    0x1002940e   ; sub_1002940e
100030ec  jmp     0x100030fd
100030ee  lea     edx, [esp + 0x14]
100030f2  push    edx
100030f3  push    ecx
100030f4  call    dword ptr [0x1002e44c]
100030fa  add     esp, 8
100030fd  mov     eax, dword ptr [0x1014e594]
10003102  mov     ecx, dword ptr [eax + 0xc]
10003105  mov     eax, dword ptr [esp + 0x18]
10003109  mov     dword ptr [0x1014e52c], ecx
1000310f  jmp     0x1000311b
10003111  mov     dword ptr [0x1014e52c], 0
1000311b  mov     ecx, dword ptr [0x1014e554]
10003121  test    ecx, ecx
10003123  je      0x1000312d
10003125  test    al, 1
10003127  je      0x100032f0
1000312d  mov     ecx, dword ptr [0x1014e580]
10003133  mov     edx, ebx
10003135  sub     edx, ebp
10003137  lea     edx, [ecx + edx + 1]
1000313b  mov     ecx, dword ptr [0x100851f0]
10003141  test    ecx, ecx
10003143  mov     dword ptr [0x1014e580], edx
10003149  je      0x100031d5
1000314f  mov     ecx, dword ptr [0x1014e4e0]
10003155  cmp     ecx, 3
10003158  ja      0x100032f0
1000315e  jmp     dword ptr [ecx*4 + 0x100032f8]
10003165  push    eax
10003166  push    ebx
10003167  push    ebp
10003168  call    0x10023eac   ; sub_10023eac
1000316d  add     esp, 0xc
10003170  pop     edi
10003171  pop     esi
10003172  pop     ebp
10003173  pop     ebx
10003174  ret     
10003175  mov     ecx, dword ptr [edi + 0x18]
10003178  mov     edx, dword ptr [edi + 0x14]
1000317b  push    ecx
1000317c  mov     ecx, dword ptr [edi + 0x10]
1000317f  push    edx
10003180  mov     edx, dword ptr [esi + 0x18]
10003183  push    ecx
10003184  mov     ecx, dword ptr [esi + 0x14]
10003187  push    edx
10003188  mov     edx, dword ptr [esi + 0x10]
1000318b  push    ecx
1000318c  push    edx
1000318d  push    eax
1000318e  push    ebx
1000318f  push    ebp
10003190  call    0x10024def   ; sub_10024def
10003195  add     esp, 0x24
10003198  pop     edi
10003199  pop     esi
1000319a  pop     ebp
1000319b  pop     ebx
1000319c  ret     
1000319d  push    eax
1000319e  push    ebx
1000319f  push    ebp
100031a0  call    0x10022dbe   ; sub_10022dbe
100031a5  add     esp, 0xc
100031a8  pop     edi
100031a9  pop     esi
100031aa  pop     ebp
100031ab  pop     ebx
100031ac  ret     
100031ad  mov     ecx, dword ptr [edi + 0x18]
100031b0  mov     edx, dword ptr [edi + 0x14]
100031b3  push    ecx
100031b4  mov     ecx, dword ptr [edi + 0x10]
100031b7  push    edx
100031b8  mov     edx, dword ptr [esi + 0x18]
100031bb  push    ecx
100031bc  mov     ecx, dword ptr [esi + 0x14]
100031bf  push    edx
100031c0  mov     edx, dword ptr [esi + 0x10]
100031c3  push    ecx
100031c4  push    edx
100031c5  push    eax
100031c6  push    ebx
100031c7  push    ebp
100031c8  call    0x10025a35   ; sub_10025a35
100031cd  add     esp, 0x24
100031d0  pop     edi
100031d1  pop     esi
100031d2  pop     ebp
100031d3  pop     ebx
100031d4  ret     
100031d5  mov     ecx, dword ptr [0x1014e538]
100031db  mov     dword ptr [0x10067a04], ecx
100031e1  mov     ecx, dword ptr [0x10085178]
100031e7  cmp     ecx, 0x3e0
100031ed  mov     ecx, dword ptr [0x1014e4e0]
100031f3  jne     0x10003279
100031f9  cmp     ecx, 3
100031fc  ja      0x100032f0
10003202  jmp     dword ptr [ecx*4 + 0x10003308]
10003209  push    eax
1000320a  push    ebx
1000320b  push    ebp
1000320c  call    0x1000b9d0   ; sub_1000b9d0
10003211  add     esp, 0xc
10003214  pop     edi
10003215  pop     esi
10003216  pop     ebp
10003217  pop     ebx
10003218  ret     
10003219  mov     edx, dword ptr [edi + 0x34]
1000321c  mov     ecx, dword ptr [edi + 0x30]
1000321f  push    edx
10003220  mov     edx, dword ptr [edi + 0x2c]
10003223  push    ecx
10003224  mov     ecx, dword ptr [esi + 0x34]
10003227  push    edx
10003228  mov     edx, dword ptr [esi + 0x30]
1000322b  push    ecx
1000322c  mov     ecx, dword ptr [esi + 0x2c]
1000322f  push    edx
10003230  push    ecx
10003231  push    eax
10003232  push    ebx
10003233  push    ebp
10003234  call    0x1000dd40   ; sub_1000dd40
10003239  add     esp, 0x24
1000323c  pop     edi
1000323d  pop     esi
1000323e  pop     ebp
1000323f  pop     ebx
10003240  ret     
10003241  push    eax
10003242  push    ebx
10003243  push    ebp
10003244  call    0x1000a710   ; sub_1000a710
10003249  add     esp, 0xc
1000324c  pop     edi
1000324d  pop     esi
1000324e  pop     ebp
1000324f  pop     ebx
10003250  ret     
10003251  mov     edx, dword ptr [edi + 0x34]
10003254  mov     ecx, dword ptr [edi + 0x30]
10003257  push    edx
10003258  mov     edx, dword ptr [edi + 0x2c]
1000325b  push    ecx
1000325c  mov     ecx, dword ptr [esi + 0x34]
1000325f  push    edx
10003260  mov     edx, dword ptr [esi + 0x30]
10003263  push    ecx
10003264  mov     ecx, dword ptr [esi + 0x2c]
10003267  push    edx
10003268  push    ecx
10003269  push    eax
1000326a  push    ebx
1000326b  push    ebp
1000326c  call    0x1000cc50   ; sub_1000cc50
10003271  add     esp, 0x24
10003274  pop     edi
10003275  pop     esi
10003276  pop     ebp
10003277  pop     ebx
10003278  ret     
10003279  cmp     ecx, 3
1000327c  ja      0x100032f0
1000327e  jmp     dword ptr [ecx*4 + 0x10003318]
10003285  push    eax
10003286  push    ebx
10003287  push    ebp
10003288  call    0x10013c50   ; sub_10013c50
1000328d  add     esp, 0xc
10003290  pop     edi
10003291  pop     esi
10003292  pop     ebp
10003293  pop     ebx
10003294  ret     
10003295  mov     edx, dword ptr [edi + 0x34]
10003298  mov     ecx, dword ptr [edi + 0x30]
1000329b  push    edx
1000329c  mov     edx, dword ptr [edi + 0x2c]
1000329f  push    ecx
100032a0  mov     ecx, dword ptr [esi + 0x34]
100032a3  push    edx
100032a4  mov     edx, dword ptr [esi + 0x30]
100032a7  push    ecx
100032a8  mov     ecx, dword ptr [esi + 0x2c]
100032ab  push    edx
100032ac  push    ecx
100032ad  push    eax
100032ae  push    ebx
100032af  push    ebp
100032b0  call    0x10015fe0   ; sub_10015fe0
100032b5  add     esp, 0x24
100032b8  pop     edi
100032b9  pop     esi
100032ba  pop     ebp
100032bb  pop     ebx
100032bc  ret     
100032bd  push    eax
100032be  push    ebx
100032bf  push    ebp
100032c0  call    0x10012990   ; sub_10012990
100032c5  add     esp, 0xc
100032c8  pop     edi
100032c9  pop     esi
100032ca  pop     ebp
100032cb  pop     ebx
100032cc  ret     
100032cd  mov     edx, dword ptr [edi + 0x34]
100032d0  mov     ecx, dword ptr [edi + 0x30]
100032d3  push    edx
100032d4  mov     edx, dword ptr [edi + 0x2c]
100032d7  push    ecx
100032d8  mov     ecx, dword ptr [esi + 0x34]
100032db  push    edx
100032dc  mov     edx, dword ptr [esi + 0x30]
100032df  push    ecx
100032e0  mov     ecx, dword ptr [esi + 0x2c]
100032e3  push    edx
100032e4  push    ecx
100032e5  push    eax
100032e6  push    ebx
100032e7  push    ebp
100032e8  call    0x10014ed0   ; sub_10014ed0
100032ed  add     esp, 0x24
100032f0  pop     edi
100032f1  pop     esi
100032f2  pop     ebp
100032f3  pop     ebx
100032f4  ret     
100032f5  lea     ecx, [ecx]
100032f8  xor     dword ptr gs:[eax], eax
100032fb  adc     byte ptr [ebp + 0x31], dh
100032fe  add     byte ptr [eax], dl
10003300  popfd   
10003301  xor     dword ptr [eax], eax
10003303  adc     byte ptr [ebp + 0x9100031], ch
10003309  xor     al, byte ptr [eax]
1000330b  adc     byte ptr [ecx], bl
1000330d  xor     al, byte ptr [eax]
1000330f  adc     byte ptr [ecx + 0x32], al
10003312  add     byte ptr [eax], dl
10003314  push    ecx
10003315  xor     al, byte ptr [eax]
10003317  adc     byte ptr [ebp - 0x6aefffce], al
1000331d  xor     al, byte ptr [eax]
1000331f  adc     byte ptr [ebp - 0x32efffce], bh
10003325  xor     al, byte ptr [eax]
10003327  .byte   0x10

; ---- sub_10003330  0x10003330, 590 bytes
10003330  push    ecx
10003331  mov     eax, dword ptr [esp + 0xc]
10003335  push    ebx
10003336  push    ebp
10003337  mov     ebp, dword ptr [esp + 0x10]
1000333b  push    esi
1000333c  push    edi
1000333d  mov     edi, dword ptr [ebp]
10003340  mov     edx, dword ptr [ebp + 4]
10003343  mov     dword ptr [ebp + 0x38], edi
10003346  mov     ebx, dword ptr [eax]
10003348  mov     dword ptr [eax + 0x38], ebx
1000334b  mov     ecx, dword ptr [0x10067b28]
10003351  cmp     ecx, 3
10003354  mov     dword ptr [esp + 0x10], 0
1000335c  mov     dword ptr [esp + 0x18], edx
10003360  jne     0x10003372
10003362  push    eax
10003363  push    ebp
10003364  call    0x10003080   ; sub_10003080
10003369  add     esp, 8
1000336c  pop     edi
1000336d  pop     esi
1000336e  pop     ebp
1000336f  pop     ebx
10003370  pop     ecx
10003371  ret     
10003372  mov     esi, dword ptr [edx*8 + 0x1014cb40]
10003379  test    esi, esi
1000337b  jne     0x100033c4
1000337d  call    0x10006ef0   ; sub_10006ef0
10003382  mov     ecx, dword ptr [esp + 0x18]
10003386  xor     edx, edx
10003388  mov     dword ptr [ecx*8 + 0x1014cb40], eax
1000338f  mov     dword ptr [eax + 0x18], edx
10003392  mov     eax, dword ptr [ecx*8 + 0x1014cb40]
10003399  mov     dword ptr [eax + 0x1c], edx
1000339c  mov     edx, dword ptr [ecx*8 + 0x1014cb40]
100033a3  mov     dword ptr [edx + 4], edi
100033a6  mov     edx, dword ptr [esp + 0x1c]
100033aa  mov     eax, dword ptr [ecx*8 + 0x1014cb40]
100033b1  push    edx
100033b2  push    ebp
100033b3  mov     dword ptr [eax + 8], ebx
100033b6  call    0x10003080   ; sub_10003080
100033bb  add     esp, 8
100033be  pop     edi
100033bf  pop     esi
100033c0  pop     ebp
100033c1  pop     ebx
100033c2  pop     ecx
100033c3  ret     
100033c4  mov     ecx, dword ptr [esi + 4]
100033c7  cmp     edi, ecx
100033c9  jl      0x100033d4
100033cb  cmp     ebx, dword ptr [esi + 8]
100033ce  jle     0x10003578
100033d4  mov     eax, dword ptr [esp + 0x10]
100033d8  test    eax, eax
100033da  jne     0x10003411
100033dc  cmp     esi, dword ptr [edx*8 + 0x1014cb40]
100033e3  jne     0x100033ed
100033e5  cmp     ebx, ecx
100033e7  jl      0x100034b8
100033ed  mov     eax, dword ptr [esi + 0x1c]
100033f0  test    eax, eax
100033f2  je      0x10003406
100033f4  cmp     edi, dword ptr [esi + 8]
100033f7  jle     0x10003402
100033f9  cmp     ebx, dword ptr [eax + 4]
100033fc  jl      0x100034ef
10003402  test    eax, eax
10003404  jne     0x10003419
10003406  cmp     edi, dword ptr [esi + 8]
10003409  jg      0x10003520
1000340f  jmp     0x10003419
10003411  cmp     ebx, ecx
10003413  jl      0x1000356a
10003419  cmp     edi, ecx
1000341b  jge     0x1000346d
1000341d  cmp     ebx, dword ptr [esi + 8]
10003420  jle     0x1000346d
10003422  mov     eax, dword ptr [esp + 0x1c]
10003426  mov     ecx, dword ptr [esi + 4]
10003429  push    eax
1000342a  push    ebp
1000342b  mov     dword ptr [eax + 0x38], ecx
1000342e  mov     dword ptr [ebp + 0x38], edi
10003431  mov     dword ptr [esi + 4], edi
10003434  call    0x10003080   ; sub_10003080
10003439  mov     edi, dword ptr [esi + 8]
1000343c  mov     edx, dword ptr [esp + 0x24]
10003440  mov     eax, dword ptr [esp + 0x18]
10003444  add     esp, 8
10003447  mov     dword ptr [ebp + 0x38], edi
1000344a  mov     dword ptr [edx + 0x38], ebx
1000344d  test    eax, eax
1000344f  mov     dword ptr [esi + 8], ebx
10003452  je      0x10003460
10003454  mov     edx, dword ptr [esp + 0x18]
10003458  mov     dword ptr [eax + 8], ebx
1000345b  mov     esi, dword ptr [esi + 0x1c]
1000345e  jmp     0x1000349c
10003460  mov     edx, dword ptr [esp + 0x18]
10003464  mov     dword ptr [esp + 0x10], esi
10003468  mov     esi, dword ptr [esi + 0x1c]
1000346b  jmp     0x1000349c
1000346d  mov     eax, dword ptr [esi + 8]
10003470  cmp     edi, eax
10003472  jg      0x1000348d
10003474  cmp     ebx, eax
10003476  jle     0x1000348d
10003478  mov     edi, eax
1000347a  mov     eax, dword ptr [esp + 0x1c]
1000347e  mov     dword ptr [ebp + 0x38], edi
10003481  mov     dword ptr [esp + 0x10], esi
10003485  mov     dword ptr [eax + 0x38], ebx
10003488  mov     dword ptr [esi + 8], ebx
1000348b  jmp     0x10003499
1000348d  cmp     edi, ecx
1000348f  jge     0x10003499
10003491  cmp     ebx, ecx
10003493  jge     0x1000354c
10003499  mov     esi, dword ptr [esi + 0x1c]
1000349c  test    esi, esi
1000349e  jne     0x100033c4
100034a4  mov     edx, dword ptr [esp + 0x1c]
100034a8  push    edx
100034a9  push    ebp
100034aa  call    0x10003080   ; sub_10003080
100034af  add     esp, 8
100034b2  pop     edi
100034b3  pop     esi
100034b4  pop     ebp
100034b5  pop     ebx
100034b6  pop     ecx
100034b7  ret     
100034b8  call    0x10006ef0   ; sub_10006ef0
100034bd  mov     ecx, dword ptr [esp + 0x18]
100034c1  mov     edx, dword ptr [esp + 0x1c]
100034c5  mov     dword ptr [eax + 0x1c], esi
100034c8  mov     dword ptr [eax + 0x18], 0
100034cf  mov     dword ptr [esi + 0x18], eax
100034d2  push    edx
100034d3  mov     dword ptr [ecx*8 + 0x1014cb40], eax
100034da  push    ebp
100034db  mov     dword ptr [eax + 4], edi
100034de  mov     dword ptr [eax + 8], ebx
100034e1  call    0x10003080   ; sub_10003080
100034e6  add     esp, 8
100034e9  pop     edi
100034ea  pop     esi
100034eb  pop     ebp
100034ec  pop     ebx
100034ed  pop     ecx
100034ee  ret     
100034ef  call    0x10006ef0   ; sub_10006ef0
100034f4  mov     edx, dword ptr [esi + 0x1c]
100034f7  mov     dword ptr [eax + 0x18], esi
100034fa  mov     dword ptr [eax + 0x1c], edx
100034fd  mov     ecx, dword ptr [esi + 0x1c]
10003500  mov     edx, dword ptr [esp + 0x1c]
10003504  mov     dword ptr [ecx + 0x18], eax
10003507  push    edx
10003508  mov     dword ptr [esi + 0x1c], eax
1000350b  push    ebp
1000350c  mov     dword ptr [eax + 4], edi
1000350f  mov     dword ptr [eax + 8], ebx
10003512  call    0x10003080   ; sub_10003080
10003517  add     esp, 8
1000351a  pop     edi
1000351b  pop     esi
1000351c  pop     ebp
1000351d  pop     ebx
1000351e  pop     ecx
1000351f  ret     
10003520  call    0x10006ef0   ; sub_10006ef0
10003525  mov     edx, dword ptr [esp + 0x1c]
10003529  mov     dword ptr [esi + 0x1c], eax
1000352c  push    edx
1000352d  push    ebp
1000352e  mov     dword ptr [eax + 0x1c], 0
10003535  mov     dword ptr [eax + 0x18], esi
10003538  mov     dword ptr [eax + 4], edi
1000353b  mov     dword ptr [eax + 8], ebx
1000353e  call    0x10003080   ; sub_10003080
10003543  add     esp, 8
10003546  pop     edi
10003547  pop     esi
10003548  pop     ebp
10003549  pop     ebx
1000354a  pop     ecx
1000354b  ret     
1000354c  mov     eax, dword ptr [esp + 0x1c]
10003550  mov     edx, dword ptr [esi + 4]
10003553  mov     dword ptr [eax + 0x38], edx
10003556  mov     eax, dword ptr [esp + 0x10]
1000355a  mov     dword ptr [esi + 4], edi
1000355d  mov     dword ptr [ebp + 0x38], edi
10003560  test    eax, eax
10003562  je      0x1000356a
10003564  mov     ecx, dword ptr [esi + 8]
10003567  mov     dword ptr [eax + 8], ecx
1000356a  mov     edx, dword ptr [esp + 0x1c]
1000356e  push    edx
1000356f  push    ebp
10003570  call    0x10003080   ; sub_10003080
10003575  add     esp, 8
10003578  pop     edi
10003579  pop     esi
1000357a  pop     ebp
1000357b  pop     ebx
1000357c  pop     ecx
1000357d  ret     

; ---- sub_10003580  0x10003580, 614 bytes
10003580  sub     esp, 0xcc
10003586  mov     ecx, dword ptr [esp + 0xd0]
1000358d  push    ebx
1000358e  push    ebp
1000358f  push    esi
10003590  mov     eax, dword ptr [ecx + 0x28]
10003593  mov     edx, dword ptr [ecx + 0x4c]
10003596  fld     dword ptr [ecx + 4]
10003599  mov     dword ptr [esp + 0x14], eax
1000359d  mov     dword ptr [esp + 0x10], edx
100035a1  fcom    dword ptr [esp + 0x14]
100035a5  fld     dword ptr [esp + 0x10]
100035a9  push    edi
100035aa  fnstsw  ax
100035ac  test    ah, 1
100035af  je      0x1000360b
100035b1  fcomp   st(1)
100035b3  fnstsw  ax
100035b5  test    ah, 1
100035b8  fstp    st(0)
100035ba  je      0x100035d4
100035bc  mov     ebx, 1
100035c1  xor     ebp, ebp
100035c3  mov     dword ptr [esp + 0x10], 2
100035cb  xor     esi, esi
100035cd  mov     edi, ebx
100035cf  jmp     0x1000365c
100035d4  fld     dword ptr [esp + 0x18]
100035d8  fcomp   dword ptr [esp + 0x14]
100035dc  mov     dword ptr [esp + 0x10], 0
100035e4  fnstsw  ax
100035e6  test    ah, 1
100035e9  je      0x100035fb
100035eb  mov     ebp, 1
100035f0  mov     ebx, 2
100035f5  mov     esi, ebp
100035f7  mov     edi, ebx
100035f9  jmp     0x1000365c
100035fb  mov     ebp, 2
10003600  mov     ebx, 1
10003605  mov     esi, ebp
10003607  mov     edi, ebx
10003609  jmp     0x1000365c
1000360b  fcomp   dword ptr [esp + 0x18]
1000360f  fnstsw  ax
10003611  test    ah, 1
10003614  je      0x1000362b
10003616  mov     ebp, 1
1000361b  mov     dword ptr [esp + 0x10], 2
10003623  fstp    st(0)
10003625  mov     esi, ebp
10003627  xor     ebx, ebx
10003629  jmp     0x1000365a
1000362b  fcomp   dword ptr [esp + 0x14]
1000362f  mov     dword ptr [esp + 0x10], 1
10003637  fnstsw  ax
10003639  test    ah, 1
1000363c  je      0x1000364e
1000363e  mov     ebx, 2
10003643  xor     esi, esi
10003645  mov     edi, ebx
10003647  mov     ebp, 3
1000364c  jmp     0x1000365c
1000364e  mov     ebp, 2
10003653  mov     ebx, 3
10003658  mov     esi, ebp
1000365a  xor     edi, edi
1000365c  mov     eax, dword ptr [esp + 0x10]
10003660  push    edi
10003661  push    eax
10003662  push    ecx
10003663  lea     ecx, [esp + 0x28]
10003667  push    ecx
10003668  call    0x10002f40   ; sub_10002f40
1000366d  mov     edx, dword ptr [esp + 0x20]
10003671  mov     eax, dword ptr [esp + 0xf0]
10003678  push    esi
10003679  push    edx
1000367a  lea     ecx, [esp + 0x74]
1000367e  push    eax
1000367f  push    ecx
10003680  call    0x10002f40   ; sub_10002f40
10003685  mov     edx, dword ptr [esp + 0x100]
1000368c  push    edi
1000368d  push    esi
1000368e  lea     eax, [esp + 0xc4]
10003695  push    edx
10003696  push    eax
10003697  call    0x10002f40   ; sub_10002f40
1000369c  add     esp, 0x30
1000369f  cmp     ebx, ebp
100036a1  jle     0x100036af
100036a3  xor     ebp, ebp
100036a5  lea     esi, [esp + 0x1c]
100036a9  lea     edi, [esp + 0x5c]
100036ad  jmp     0x100036bc
100036af  mov     ebp, 1
100036b4  lea     esi, [esp + 0x5c]
100036b8  lea     edi, [esp + 0x1c]
100036bc  mov     eax, dword ptr [esi + 4]
100036bf  mov     edx, dword ptr [0x10085154]
100036c5  mov     ecx, eax
100036c7  imul    eax, dword ptr [0x10085158]
100036ce  imul    ecx, dword ptr [0x10085160]
100036d5  add     ecx, edx
100036d7  mov     edx, dword ptr [0x1014e4f8]
100036dd  mov     dword ptr [0x1014e54c], ecx
100036e3  lea     eax, [edx + eax*2]
100036e6  mov     dword ptr [0x1014e538], eax
100036eb  mov     dword ptr [0x10067a04], eax
100036f0  mov     eax, dword ptr [esp + 0x64]
100036f4  test    eax, eax
100036f6  je      0x10003756
100036f8  lea     ebx, [eax]
100036fa  mov     eax, dword ptr [0x1014e4f0]
100036ff  test    eax, eax
10003701  je      0x10003709
10003703  test    byte ptr [esi + 4], 1
10003707  je      0x10003713
10003709  push    edi
1000370a  push    esi
1000370b  call    0x10003330   ; sub_10003330
10003710  add     esp, 8
10003713  push    esi
10003714  call    0x10002e80   ; sub_10002e80
10003719  push    edi
1000371a  call    0x10002e80   ; sub_10002e80
1000371f  mov     eax, dword ptr [0x10085160]
10003724  mov     ecx, dword ptr [0x1014e54c]
1000372a  cdq     
1000372b  sub     eax, edx
1000372d  add     esp, 8
10003730  sar     eax, 1
10003732  dec     ebx
10003733  lea     edx, [ecx + eax*2]
10003736  mov     eax, dword ptr [0x1014e538]
1000373b  mov     ecx, dword ptr [0x10085158]
10003741  mov     dword ptr [0x1014e54c], edx
10003747  lea     eax, [eax + ecx*2]
1000374a  mov     dword ptr [0x1014e538], eax
1000374f  mov     dword ptr [0x10067a04], eax
10003754  jne     0x100036fa
10003756  test    ebp, ebp
10003758  je      0x10003767
1000375a  lea     esi, [esp + 0x9c]
10003761  lea     edi, [esp + 0x1c]
10003765  jmp     0x10003772
10003767  lea     esi, [esp + 0x1c]
1000376b  lea     edi, [esp + 0x9c]
10003772  mov     eax, dword ptr [esp + 0xa4]
10003779  test    eax, eax
1000377b  je      0x100037db
1000377d  lea     ebx, [eax]
1000377f  mov     eax, dword ptr [0x1014e4f0]
10003784  test    eax, eax
10003786  je      0x1000378e
10003788  test    byte ptr [esi + 4], 1
1000378c  je      0x10003798
1000378e  push    edi
1000378f  push    esi
10003790  call    0x10003330   ; sub_10003330
10003795  add     esp, 8
10003798  push    esi
10003799  call    0x10002e80   ; sub_10002e80
1000379e  push    edi
1000379f  call    0x10002e80   ; sub_10002e80
100037a4  mov     eax, dword ptr [0x10085160]
100037a9  mov     ecx, dword ptr [0x1014e538]
100037af  cdq     
100037b0  sub     eax, edx
100037b2  mov     edx, dword ptr [0x1014e54c]
100037b8  sar     eax, 1
100037ba  add     esp, 8
100037bd  dec     ebx
100037be  lea     eax, [edx + eax*2]
100037c1  mov     edx, dword ptr [0x10085158]
100037c7  mov     dword ptr [0x1014e54c], eax
100037cc  lea     eax, [ecx + edx*2]
100037cf  mov     dword ptr [0x1014e538], eax
100037d4  mov     dword ptr [0x10067a04], eax
100037d9  jne     0x1000377f
100037db  pop     edi
100037dc  pop     esi
100037dd  pop     ebp
100037de  pop     ebx
100037df  add     esp, 0xcc
100037e5  ret     

; ---- sub_100037f0  0x100037f0, 511 bytes
100037f0  sub     esp, 0xcc
100037f6  mov     ecx, dword ptr [esp + 0xd0]
100037fd  push    ebx
100037fe  push    ebp
100037ff  push    esi
10003800  mov     eax, dword ptr [ecx + 0x28]
10003803  mov     edx, dword ptr [ecx + 0x4c]
10003806  fld     dword ptr [ecx + 4]
10003809  mov     dword ptr [esp + 0x14], eax
1000380d  mov     dword ptr [esp + 0x10], edx
10003811  fcom    dword ptr [esp + 0x14]
10003815  fld     dword ptr [esp + 0x10]
10003819  push    edi
1000381a  fnstsw  ax
1000381c  test    ah, 1
1000381f  je      0x1000387b
10003821  fcomp   st(1)
10003823  fnstsw  ax
10003825  test    ah, 1
10003828  fstp    st(0)
1000382a  je      0x10003844
1000382c  mov     ebx, 1
10003831  xor     ebp, ebp
10003833  mov     dword ptr [esp + 0x10], 2
1000383b  xor     esi, esi
1000383d  mov     edi, ebx
1000383f  jmp     0x100038cc
10003844  fld     dword ptr [esp + 0x18]
10003848  fcomp   dword ptr [esp + 0x14]
1000384c  mov     dword ptr [esp + 0x10], 0
10003854  fnstsw  ax
10003856  test    ah, 1
10003859  je      0x1000386b
1000385b  mov     ebp, 1
10003860  mov     ebx, 2
10003865  mov     esi, ebp
10003867  mov     edi, ebx
10003869  jmp     0x100038cc
1000386b  mov     ebp, 2
10003870  mov     ebx, 1
10003875  mov     esi, ebp
10003877  mov     edi, ebx
10003879  jmp     0x100038cc
1000387b  fcomp   dword ptr [esp + 0x18]
1000387f  fnstsw  ax
10003881  test    ah, 1
10003884  je      0x1000389b
10003886  mov     ebp, 1
1000388b  mov     dword ptr [esp + 0x10], 2
10003893  fstp    st(0)
10003895  mov     esi, ebp
10003897  xor     ebx, ebx
10003899  jmp     0x100038ca
1000389b  fcomp   dword ptr [esp + 0x14]
1000389f  mov     dword ptr [esp + 0x10], 1
100038a7  fnstsw  ax
100038a9  test    ah, 1
100038ac  je      0x100038be
100038ae  mov     ebx, 2
100038b3  xor     esi, esi
100038b5  mov     edi, ebx
100038b7  mov     ebp, 3
100038bc  jmp     0x100038cc
100038be  mov     ebp, 2
100038c3  mov     ebx, 3
100038c8  mov     esi, ebp
100038ca  xor     edi, edi
100038cc  mov     eax, dword ptr [esp + 0x10]
100038d0  push    edi
100038d1  push    eax
100038d2  push    ecx
100038d3  lea     ecx, [esp + 0x28]
100038d7  push    ecx
100038d8  call    0x10002f40   ; sub_10002f40
100038dd  mov     edx, dword ptr [esp + 0x20]
100038e1  mov     eax, dword ptr [esp + 0xf0]
100038e8  push    esi
100038e9  push    edx
100038ea  lea     ecx, [esp + 0x74]
100038ee  push    eax
100038ef  push    ecx
100038f0  call    0x10002f40   ; sub_10002f40
100038f5  mov     edx, dword ptr [esp + 0x100]
100038fc  push    edi
100038fd  push    esi
100038fe  lea     eax, [esp + 0xc4]
10003905  push    edx
10003906  push    eax
10003907  call    0x10002f40   ; sub_10002f40
1000390c  add     esp, 0x30
1000390f  call    0x1002940e   ; sub_1002940e
10003914  cmp     ebx, ebp
10003916  jle     0x10003924
10003918  xor     ebp, ebp
1000391a  lea     esi, [esp + 0x1c]
1000391e  lea     edi, [esp + 0x5c]
10003922  jmp     0x10003931
10003924  mov     ebp, 1
10003929  lea     esi, [esp + 0x5c]
1000392d  lea     edi, [esp + 0x1c]
10003931  mov     ecx, dword ptr [esi + 4]
10003934  mov     edx, dword ptr [0x10085154]
1000393a  imul    ecx, dword ptr [0x10085160]
10003941  mov     eax, dword ptr [esp + 0x64]
10003945  add     ecx, edx
10003947  test    eax, eax
10003949  mov     dword ptr [0x1014e54c], ecx
1000394f  je      0x10003984
10003951  lea     ebx, [eax]
10003953  push    edi
10003954  push    esi
10003955  call    0x10003330   ; sub_10003330
1000395a  push    esi
1000395b  call    0x10029411   ; sub_10029411
10003960  push    edi
10003961  call    0x10029411   ; sub_10029411
10003966  mov     eax, dword ptr [0x10085160]
1000396b  add     esp, 0x10
1000396e  cdq     
1000396f  sub     eax, edx
10003971  mov     edx, dword ptr [0x1014e54c]
10003977  sar     eax, 1
10003979  dec     ebx
1000397a  lea     eax, [edx + eax*2]
1000397d  mov     dword ptr [0x1014e54c], eax
10003982  jne     0x10003953
10003984  test    ebp, ebp
10003986  je      0x10003995
10003988  lea     esi, [esp + 0x9c]
1000398f  lea     edi, [esp + 0x1c]
10003993  jmp     0x100039a0
10003995  lea     esi, [esp + 0x1c]
10003999  lea     edi, [esp + 0x9c]
100039a0  mov     eax, dword ptr [esp + 0xa4]
100039a7  test    eax, eax
100039a9  je      0x100039df
100039ab  lea     ebx, [eax]
100039ad  push    edi
100039ae  push    esi
100039af  call    0x10003330   ; sub_10003330
100039b4  push    esi
100039b5  call    0x10029411   ; sub_10029411
100039ba  push    edi
100039bb  call    0x10029411   ; sub_10029411
100039c0  mov     eax, dword ptr [0x10085160]
100039c5  mov     ecx, dword ptr [0x1014e54c]
100039cb  cdq     
100039cc  sub     eax, edx
100039ce  add     esp, 0x10
100039d1  sar     eax, 1
100039d3  dec     ebx
100039d4  lea     edx, [ecx + eax*2]
100039d7  mov     dword ptr [0x1014e54c], edx
100039dd  jne     0x100039ad
100039df  call    0x1002940e   ; sub_1002940e
100039e4  pop     edi
100039e5  pop     esi
100039e6  pop     ebp
100039e7  pop     ebx
100039e8  add     esp, 0xcc
100039ee  ret     

; ---- sub_100039f0  0x100039f0, 752 bytes
100039f0  sub     esp, 0xcc
100039f6  mov     ecx, dword ptr [esp + 0xd0]
100039fd  push    ebx
100039fe  push    ebp
100039ff  push    esi
10003a00  mov     eax, dword ptr [ecx + 0x28]
10003a03  mov     edx, dword ptr [ecx + 0x4c]
10003a06  fld     dword ptr [ecx + 4]
10003a09  mov     dword ptr [esp + 0x14], eax
10003a0d  mov     dword ptr [esp + 0x10], edx
10003a11  fcom    dword ptr [esp + 0x14]
10003a15  fld     dword ptr [esp + 0x10]
10003a19  push    edi
10003a1a  fnstsw  ax
10003a1c  test    ah, 1
10003a1f  je      0x10003a7b
10003a21  fcomp   st(1)
10003a23  fnstsw  ax
10003a25  test    ah, 1
10003a28  fstp    st(0)
10003a2a  je      0x10003a44
10003a2c  mov     ebx, 1
10003a31  xor     ebp, ebp
10003a33  mov     dword ptr [esp + 0x10], 2
10003a3b  xor     esi, esi
10003a3d  mov     edi, ebx
10003a3f  jmp     0x10003acc
10003a44  fld     dword ptr [esp + 0x18]
10003a48  fcomp   dword ptr [esp + 0x14]
10003a4c  mov     dword ptr [esp + 0x10], 0
10003a54  fnstsw  ax
10003a56  test    ah, 1
10003a59  je      0x10003a6b
10003a5b  mov     ebp, 1
10003a60  mov     ebx, 2
10003a65  mov     esi, ebp
10003a67  mov     edi, ebx
10003a69  jmp     0x10003acc
10003a6b  mov     ebp, 2
10003a70  mov     ebx, 1
10003a75  mov     esi, ebp
10003a77  mov     edi, ebx
10003a79  jmp     0x10003acc
10003a7b  fcomp   dword ptr [esp + 0x18]
10003a7f  fnstsw  ax
10003a81  test    ah, 1
10003a84  je      0x10003a9b
10003a86  mov     ebp, 1
10003a8b  mov     dword ptr [esp + 0x10], 2
10003a93  fstp    st(0)
10003a95  mov     esi, ebp
10003a97  xor     ebx, ebx
10003a99  jmp     0x10003aca
10003a9b  fcomp   dword ptr [esp + 0x14]
10003a9f  mov     dword ptr [esp + 0x10], 1
10003aa7  fnstsw  ax
10003aa9  test    ah, 1
10003aac  je      0x10003abe
10003aae  mov     ebx, 2
10003ab3  xor     esi, esi
10003ab5  mov     edi, ebx
10003ab7  mov     ebp, 3
10003abc  jmp     0x10003acc
10003abe  mov     ebp, 2
10003ac3  mov     ebx, 3
10003ac8  mov     esi, ebp
10003aca  xor     edi, edi
10003acc  mov     eax, dword ptr [esp + 0x10]
10003ad0  push    edi
10003ad1  push    eax
10003ad2  push    ecx
10003ad3  lea     ecx, [esp + 0x28]
10003ad7  push    ecx
10003ad8  call    0x10002f40   ; sub_10002f40
10003add  mov     edx, dword ptr [esp + 0x20]
10003ae1  mov     eax, dword ptr [esp + 0xf0]
10003ae8  push    esi
10003ae9  push    edx
10003aea  lea     ecx, [esp + 0x74]
10003aee  push    eax
10003aef  push    ecx
10003af0  call    0x10002f40   ; sub_10002f40
10003af5  mov     edx, dword ptr [esp + 0x100]
10003afc  push    edi
10003afd  push    esi
10003afe  lea     eax, [esp + 0xc4]
10003b05  push    edx
10003b06  push    eax
10003b07  call    0x10002f40   ; sub_10002f40
10003b0c  add     esp, 0x30
10003b0f  cmp     ebx, ebp
10003b11  jle     0x10003b1f
10003b13  xor     ebp, ebp
10003b15  lea     esi, [esp + 0x1c]
10003b19  lea     edi, [esp + 0x5c]
10003b1d  jmp     0x10003b2c
10003b1f  mov     ebp, 1
10003b24  lea     esi, [esp + 0x5c]
10003b28  lea     edi, [esp + 0x1c]
10003b2c  mov     eax, dword ptr [esi + 4]
10003b2f  mov     edx, dword ptr [0x10085154]
10003b35  mov     ecx, eax
10003b37  imul    eax, dword ptr [0x10085158]
10003b3e  imul    ecx, dword ptr [0x10085160]
10003b45  add     ecx, edx
10003b47  mov     edx, dword ptr [0x1014e4f8]
10003b4d  mov     dword ptr [0x1014e54c], ecx
10003b53  lea     eax, [edx + eax*2]
10003b56  mov     dword ptr [0x1014e538], eax
10003b5b  mov     dword ptr [0x10067a04], eax
10003b60  mov     eax, dword ptr [esp + 0x64]
10003b64  test    eax, eax
10003b66  je      0x10003c0b
10003b6c  lea     ebx, [eax]
10003b6e  mov     eax, dword ptr [0x1014e4f0]
10003b73  test    eax, eax
10003b75  je      0x10003b99
10003b77  mov     eax, dword ptr [esi + 4]
10003b7a  test    al, 1
10003b7c  je      0x10003bc4
10003b7e  mov     ecx, dword ptr [edi + 0x34]
10003b81  mov     edx, dword ptr [edi + 0x30]
10003b84  push    ecx
10003b85  mov     ecx, dword ptr [edi + 0x2c]
10003b88  push    edx
10003b89  mov     edx, dword ptr [esi + 0x34]
10003b8c  push    ecx
10003b8d  mov     ecx, dword ptr [esi + 0x30]
10003b90  push    edx
10003b91  mov     edx, dword ptr [esi + 0x2c]
10003b94  push    ecx
10003b95  push    edx
10003b96  push    eax
10003b97  jmp     0x10003bb5
10003b99  mov     edx, dword ptr [edi + 0x34]
10003b9c  mov     eax, dword ptr [edi + 0x30]
10003b9f  mov     ecx, dword ptr [edi + 0x2c]
10003ba2  push    edx
10003ba3  mov     edx, dword ptr [esi + 0x34]
10003ba6  push    eax
10003ba7  mov     eax, dword ptr [esi + 0x30]
10003baa  push    ecx
10003bab  mov     ecx, dword ptr [esi + 0x2c]
10003bae  push    edx
10003baf  mov     edx, dword ptr [esi + 4]
10003bb2  push    eax
10003bb3  push    ecx
10003bb4  push    edx
10003bb5  mov     eax, dword ptr [edi]
10003bb7  mov     ecx, dword ptr [esi]
10003bb9  push    eax
10003bba  push    ecx
10003bbb  call    dword ptr [0x100679ac]
10003bc1  add     esp, 0x24
10003bc4  push    esi
10003bc5  call    0x10002e80   ; sub_10002e80
10003bca  push    edi
10003bcb  call    0x10002e80   ; sub_10002e80
10003bd0  mov     eax, dword ptr [0x10085160]
10003bd5  mov     ecx, dword ptr [0x1014e538]
10003bdb  cdq     
10003bdc  sub     eax, edx
10003bde  mov     edx, dword ptr [0x1014e54c]
10003be4  sar     eax, 1
10003be6  add     esp, 8
10003be9  dec     ebx
10003bea  lea     eax, [edx + eax*2]
10003bed  mov     edx, dword ptr [0x10085158]
10003bf3  mov     dword ptr [0x1014e54c], eax
10003bf8  lea     eax, [ecx + edx*2]
10003bfb  mov     dword ptr [0x1014e538], eax
10003c00  mov     dword ptr [0x10067a04], eax
10003c05  jne     0x10003b6e
10003c0b  test    ebp, ebp
10003c0d  je      0x10003c1c
10003c0f  lea     esi, [esp + 0x9c]
10003c16  lea     edi, [esp + 0x1c]
10003c1a  jmp     0x10003c27
10003c1c  lea     esi, [esp + 0x1c]
10003c20  lea     edi, [esp + 0x9c]
10003c27  mov     eax, dword ptr [esp + 0xa4]
10003c2e  test    eax, eax
10003c30  je      0x10003cd5
10003c36  lea     ebx, [eax]
10003c38  mov     eax, dword ptr [0x1014e4f0]
10003c3d  test    eax, eax
10003c3f  je      0x10003c63
10003c41  mov     eax, dword ptr [esi + 4]
10003c44  test    al, 1
10003c46  je      0x10003c8e
10003c48  mov     ecx, dword ptr [edi + 0x34]
10003c4b  mov     edx, dword ptr [edi + 0x30]
10003c4e  push    ecx
10003c4f  mov     ecx, dword ptr [edi + 0x2c]
10003c52  push    edx
10003c53  mov     edx, dword ptr [esi + 0x34]
10003c56  push    ecx
10003c57  mov     ecx, dword ptr [esi + 0x30]
10003c5a  push    edx
10003c5b  mov     edx, dword ptr [esi + 0x2c]
10003c5e  push    ecx
10003c5f  push    edx
10003c60  push    eax
10003c61  jmp     0x10003c7f
10003c63  mov     edx, dword ptr [edi + 0x34]
10003c66  mov     eax, dword ptr [edi + 0x30]
10003c69  mov     ecx, dword ptr [edi + 0x2c]
10003c6c  push    edx
10003c6d  mov     edx, dword ptr [esi + 0x34]
10003c70  push    eax
10003c71  mov     eax, dword ptr [esi + 0x30]
10003c74  push    ecx
10003c75  mov     ecx, dword ptr [esi + 0x2c]
10003c78  push    edx
10003c79  mov     edx, dword ptr [esi + 4]
10003c7c  push    eax
10003c7d  push    ecx
10003c7e  push    edx
10003c7f  mov     eax, dword ptr [edi]
10003c81  mov     ecx, dword ptr [esi]
10003c83  push    eax
10003c84  push    ecx
10003c85  call    dword ptr [0x100679ac]
10003c8b  add     esp, 0x24
10003c8e  push    esi
10003c8f  call    0x10002e80   ; sub_10002e80
10003c94  push    edi
10003c95  call    0x10002e80   ; sub_10002e80
10003c9a  mov     eax, dword ptr [0x10085160]
10003c9f  mov     ecx, dword ptr [0x1014e538]
10003ca5  cdq     
10003ca6  sub     eax, edx
10003ca8  mov     edx, dword ptr [0x1014e54c]
10003cae  sar     eax, 1
10003cb0  add     esp, 8
10003cb3  dec     ebx
10003cb4  lea     eax, [edx + eax*2]
10003cb7  mov     edx, dword ptr [0x10085158]
10003cbd  mov     dword ptr [0x1014e54c], eax
10003cc2  lea     eax, [ecx + edx*2]
10003cc5  mov     dword ptr [0x1014e538], eax
10003cca  mov     dword ptr [0x10067a04], eax
10003ccf  jne     0x10003c38
10003cd5  pop     edi
10003cd6  pop     esi
10003cd7  pop     ebp
10003cd8  pop     ebx
10003cd9  add     esp, 0xcc
10003cdf  ret     

; ---- sub_10003ce0  0x10003ce0, 577 bytes
10003ce0  sub     esp, 0xcc
10003ce6  mov     ecx, dword ptr [esp + 0xd0]
10003ced  push    ebx
10003cee  push    ebp
10003cef  push    esi
10003cf0  mov     eax, dword ptr [ecx + 0x28]
10003cf3  mov     edx, dword ptr [ecx + 0x4c]
10003cf6  fld     dword ptr [ecx + 4]
10003cf9  mov     dword ptr [esp + 0x14], eax
10003cfd  mov     dword ptr [esp + 0x10], edx
10003d01  fcom    dword ptr [esp + 0x14]
10003d05  fld     dword ptr [esp + 0x10]
10003d09  push    edi
10003d0a  fnstsw  ax
10003d0c  test    ah, 1
10003d0f  je      0x10003d6b
10003d11  fcomp   st(1)
10003d13  fnstsw  ax
10003d15  test    ah, 1
10003d18  fstp    st(0)
10003d1a  je      0x10003d34
10003d1c  mov     ebx, 1
10003d21  xor     ebp, ebp
10003d23  mov     dword ptr [esp + 0x10], 2
10003d2b  xor     esi, esi
10003d2d  mov     edi, ebx
10003d2f  jmp     0x10003dbc
10003d34  fld     dword ptr [esp + 0x18]
10003d38  fcomp   dword ptr [esp + 0x14]
10003d3c  mov     dword ptr [esp + 0x10], 0
10003d44  fnstsw  ax
10003d46  test    ah, 1
10003d49  je      0x10003d5b
10003d4b  mov     ebp, 1
10003d50  mov     ebx, 2
10003d55  mov     esi, ebp
10003d57  mov     edi, ebx
10003d59  jmp     0x10003dbc
10003d5b  mov     ebp, 2
10003d60  mov     ebx, 1
10003d65  mov     esi, ebp
10003d67  mov     edi, ebx
10003d69  jmp     0x10003dbc
10003d6b  fcomp   dword ptr [esp + 0x18]
10003d6f  fnstsw  ax
10003d71  test    ah, 1
10003d74  je      0x10003d8b
10003d76  mov     ebp, 1
10003d7b  mov     dword ptr [esp + 0x10], 2
10003d83  fstp    st(0)
10003d85  mov     esi, ebp
10003d87  xor     ebx, ebx
10003d89  jmp     0x10003dba
10003d8b  fcomp   dword ptr [esp + 0x14]
10003d8f  mov     dword ptr [esp + 0x10], 1
10003d97  fnstsw  ax
10003d99  test    ah, 1
10003d9c  je      0x10003dae
10003d9e  mov     ebx, 2
10003da3  xor     esi, esi
10003da5  mov     edi, ebx
10003da7  mov     ebp, 3
10003dac  jmp     0x10003dbc
10003dae  mov     ebp, 2
10003db3  mov     ebx, 3
10003db8  mov     esi, ebp
10003dba  xor     edi, edi
10003dbc  mov     eax, dword ptr [esp + 0x10]
10003dc0  push    edi
10003dc1  push    eax
10003dc2  push    ecx
10003dc3  lea     ecx, [esp + 0x28]
10003dc7  push    ecx
10003dc8  call    0x10002f40   ; sub_10002f40
10003dcd  mov     edx, dword ptr [esp + 0x20]
10003dd1  mov     eax, dword ptr [esp + 0xf0]
10003dd8  push    esi
10003dd9  push    edx
10003dda  lea     ecx, [esp + 0x74]
10003dde  push    eax
10003ddf  push    ecx
10003de0  call    0x10002f40   ; sub_10002f40
10003de5  mov     edx, dword ptr [esp + 0x100]
10003dec  push    edi
10003ded  push    esi
10003dee  lea     eax, [esp + 0xc4]
10003df5  push    edx
10003df6  push    eax
10003df7  call    0x10002f40   ; sub_10002f40
10003dfc  add     esp, 0x30
10003dff  call    0x1002940e   ; sub_1002940e
10003e04  cmp     ebx, ebp
10003e06  jle     0x10003e14
10003e08  xor     ebp, ebp
10003e0a  lea     esi, [esp + 0x1c]
10003e0e  lea     edi, [esp + 0x5c]
10003e12  jmp     0x10003e21
10003e14  mov     ebp, 1
10003e19  lea     esi, [esp + 0x5c]
10003e1d  lea     edi, [esp + 0x1c]
10003e21  mov     ecx, dword ptr [esi + 4]
10003e24  mov     edx, dword ptr [0x10085154]
10003e2a  imul    ecx, dword ptr [0x10085160]
10003e31  mov     eax, dword ptr [esp + 0x64]
10003e35  add     ecx, edx
10003e37  test    eax, eax
10003e39  mov     dword ptr [0x1014e54c], ecx
10003e3f  je      0x10003e95
10003e41  lea     ebx, [eax]
10003e43  mov     edx, dword ptr [edi + 0x18]
10003e46  mov     eax, dword ptr [edi + 0x14]
10003e49  mov     ecx, dword ptr [edi + 0x10]
10003e4c  push    edx
10003e4d  mov     edx, dword ptr [esi + 0x18]
10003e50  push    eax
10003e51  mov     eax, dword ptr [esi + 0x14]
10003e54  push    ecx
10003e55  mov     ecx, dword ptr [esi + 0x10]
10003e58  push    edx
10003e59  mov     edx, dword ptr [esi + 4]
10003e5c  push    eax
10003e5d  mov     eax, dword ptr [edi]
10003e5f  push    ecx
10003e60  mov     ecx, dword ptr [esi]
10003e62  push    edx
10003e63  push    eax
10003e64  push    ecx
10003e65  call    dword ptr [0x100679bc]
10003e6b  push    esi
10003e6c  call    0x10029411   ; sub_10029411
10003e71  push    edi
10003e72  call    0x10029411   ; sub_10029411
10003e77  mov     eax, dword ptr [0x10085160]
10003e7c  add     esp, 0x2c
10003e7f  cdq     
10003e80  sub     eax, edx
10003e82  mov     edx, dword ptr [0x1014e54c]
10003e88  sar     eax, 1
10003e8a  dec     ebx
10003e8b  lea     eax, [edx + eax*2]
10003e8e  mov     dword ptr [0x1014e54c], eax
10003e93  jne     0x10003e43
10003e95  test    ebp, ebp
10003e97  je      0x10003ea6
10003e99  lea     esi, [esp + 0x9c]
10003ea0  lea     edi, [esp + 0x1c]
10003ea4  jmp     0x10003eb1
10003ea6  lea     esi, [esp + 0x1c]
10003eaa  lea     edi, [esp + 0x9c]
10003eb1  mov     eax, dword ptr [esp + 0xa4]
10003eb8  test    eax, eax
10003eba  je      0x10003f11
10003ebc  lea     ebx, [eax]
10003ebe  mov     ecx, dword ptr [edi + 0x18]
10003ec1  mov     edx, dword ptr [edi + 0x14]
10003ec4  mov     eax, dword ptr [edi + 0x10]
10003ec7  push    ecx
10003ec8  mov     ecx, dword ptr [esi + 0x18]
10003ecb  push    edx
10003ecc  mov     edx, dword ptr [esi + 0x14]
10003ecf  push    eax
10003ed0  mov     eax, dword ptr [esi + 0x10]
10003ed3  push    ecx
10003ed4  mov     ecx, dword ptr [esi + 4]
10003ed7  push    edx
10003ed8  mov     edx, dword ptr [edi]
10003eda  push    eax
10003edb  mov     eax, dword ptr [esi]
10003edd  push    ecx
10003ede  push    edx
10003edf  push    eax
10003ee0  call    dword ptr [0x100679bc]
10003ee6  push    esi
10003ee7  call    0x10029411   ; sub_10029411
10003eec  push    edi
10003eed  call    0x10029411   ; sub_10029411
10003ef2  mov     eax, dword ptr [0x10085160]
10003ef7  mov     ecx, dword ptr [0x1014e54c]
10003efd  cdq     
10003efe  sub     eax, edx
10003f00  add     esp, 0x2c
10003f03  sar     eax, 1
10003f05  dec     ebx
10003f06  lea     edx, [ecx + eax*2]
10003f09  mov     dword ptr [0x1014e54c], edx
10003f0f  jne     0x10003ebe
10003f11  call    0x1002940e   ; sub_1002940e
10003f16  pop     edi
10003f17  pop     esi
10003f18  pop     ebp
10003f19  pop     ebx
10003f1a  add     esp, 0xcc
10003f20  ret     

; ---- DRV_RenderWorldPoly  0x10003f30, 1368 bytes
10003f30  sub     esp, 0x74
10003f33  mov     eax, dword ptr [0x1002c030]
10003f38  push    ebp
10003f39  test    eax, eax
10003f3b  mov     dword ptr [esp + 8], edx
10003f3f  mov     ebp, ecx
10003f41  jne     0x10003f4f
10003f43  mov     eax, 1
10003f48  pop     ebp
10003f49  add     esp, 0x74
10003f4c  ret     0x10
10003f4f  mov     eax, dword ptr [0x1002e450]
10003f54  push    ebx
10003f55  mov     dword ptr [0x1014e528], eax
10003f5a  mov     ebx, dword ptr [esp + 0x84]
10003f61  fld     dword ptr [ebp + 0x24]
10003f64  fsub    dword ptr [ebp]
10003f67  fld     dword ptr [ebp + 0x28]
10003f6a  fsub    dword ptr [ebp + 4]
10003f6d  fld     dword ptr [ebp + 0x30]
10003f70  fsub    dword ptr [ebp + 0xc]
10003f73  push    esi
10003f74  push    edi
10003f75  fdiv    dword ptr [ebx + 8]
10003f78  fld     dword ptr [ebp + 0x34]
10003f7b  fsub    dword ptr [ebp + 0x10]
10003f7e  fdiv    dword ptr [ebx + 0xc]
10003f81  fld     st(0)
10003f83  fmul    st(1)
10003f85  fld     st(2)
10003f87  fmul    st(3)
10003f89  faddp   st(1)
10003f8b  fld     st(3)
10003f8d  fmul    st(4)
10003f8f  fld     st(5)
10003f91  fmul    st(6)
10003f93  faddp   st(1)
10003f95  fdivp   st(1)
10003f97  fstp    st(4)
10003f99  fstp    st(0)
10003f9b  fstp    st(0)
10003f9d  fstp    st(0)
10003f9f  fcom    dword ptr [0x1002a23c]
10003fa5  fnstsw  ax
10003fa7  test    ah, 0x41
10003faa  je      0x10003fb5
10003fac  fstp    st(0)
10003fae  mov     byte ptr [esp + 0x10], 0
10003fb3  jmp     0x10003fe2
10003fb5  fcom    dword ptr [0x1002a238]
10003fbb  fnstsw  ax
10003fbd  test    ah, 0x41
10003fc0  je      0x10003fcb
10003fc2  fstp    st(0)
10003fc4  mov     byte ptr [esp + 0x10], 1
10003fc9  jmp     0x10003fe2
10003fcb  fcomp   dword ptr [0x1002a234]
10003fd1  mov     byte ptr [esp + 0x10], 2
10003fd6  fnstsw  ax
10003fd8  test    ah, 0x41
10003fdb  jne     0x10003fe2
10003fdd  mov     byte ptr [esp + 0x10], 3
10003fe2  mov     edi, dword ptr [esp + 0x88]
10003fe9  mov     ecx, dword ptr [esp + 0x10]
10003fed  and     ecx, 0xff
10003ff3  mov     eax, dword ptr [edi + 0xc]
10003ff6  cmp     ecx, eax
10003ff8  jl      0x10004000
10003ffa  dec     al
10003ffc  mov     byte ptr [esp + 0x10], al
10004000  mov     esi, dword ptr [esp + 0x10]
10004004  mov     eax, dword ptr [edi + 4]
10004007  and     esi, 0xff
1000400d  mov     ecx, esi
1000400f  sar     eax, cl
10004011  mov     dword ptr [0x1014e4f4], eax
10004016  mov     edx, dword ptr [edi + 8]
10004019  sar     edx, cl
1000401b  dec     eax
1000401c  mov     dword ptr [0x1014e5ac], eax
10004021  mov     dword ptr [0x1014e4e4], edx
10004027  dec     edx
10004028  mov     dword ptr [0x1014e5b0], edx
1000402e  mov     edx, dword ptr [ebx + 0xc]
10004031  mov     eax, dword ptr [ebx + 8]
10004034  push    edx
10004035  push    eax
10004036  push    esi
10004037  call    0x10004490   ; sub_10004490
1000403c  mov     eax, dword ptr [0x100851f0]
10004041  mov     ecx, dword ptr [esp + 0x9c]
10004048  add     esp, 0xc
1000404b  mov     dword ptr [0x1014e55c], edi
10004051  test    eax, eax
10004053  mov     dword ptr [0x1014e594], ecx
10004059  je      0x10004073
1000405b  mov     edx, dword ptr [edi + esi*4 + 0x18]
1000405f  mov     dword ptr [0x1014e5a0], edx
10004065  mov     eax, dword ptr [edi + 0x58]
10004068  mov     edx, dword ptr [eax + 0x18]
1000406b  mov     dword ptr [0x1014e4c4], edx
10004071  jmp     0x10004091
10004073  mov     edx, dword ptr [0x1014e5ac]
10004079  mov     eax, dword ptr [edi + esi*4 + 0x18]
1000407d  shl     edx, 0x10
10004080  or      edx, 0xffff
10004086  mov     dword ptr [0x1014e508], eax
1000408b  mov     dword ptr [0x1014e4e8], edx
10004091  mov     al, byte ptr [esp + 0x10]
10004095  mov     byte ptr [0x1014e568], al
1000409a  mov     eax, 4
1000409f  sub     eax, esi
100040a1  mov     dword ptr [0x1014e4a0], eax
100040a6  lea     ebx, [eax + 8]
100040a9  mov     eax, 0x14
100040ae  sub     eax, esi
100040b0  mov     dword ptr [0x1014e4b8], ebx
100040b6  mov     dword ptr [0x1014e4ac], eax
100040bb  cdq     
100040bc  mov     dword ptr [0x10067ab0], eax
100040c1  mov     eax, ebx
100040c3  mov     dword ptr [0x10067ab4], edx
100040c9  xor     ebx, ebx
100040cb  cdq     
100040cc  cmp     ecx, ebx
100040ce  mov     dword ptr [0x10067ab8], eax
100040d3  mov     dword ptr [0x10067abc], edx
100040d9  je      0x10004114
100040db  movsx   eax, word ptr [ecx]
100040de  sub     eax, 2
100040e1  lea     edx, [eax + eax*2]
100040e4  mov     dword ptr [0x1014e5a4], edx
100040ea  xor     edx, edx
100040ec  movsx   eax, word ptr [ecx]
100040ef  mov     dword ptr [0x1014e5bc], eax
100040f4  mov     eax, dword ptr [0x10067b28]
100040f9  mov     ecx, dword ptr [ecx + 0xc]
100040fc  cmp     eax, 3
100040ff  setne   dl
10004102  dec     edx
10004103  mov     dword ptr [0x1014e52c], ecx
10004109  and     edx, 2
1000410c  mov     dword ptr [0x1014e4e0], edx
10004112  jmp     0x1000412e
10004114  mov     eax, dword ptr [0x10067b28]
10004119  mov     ecx, eax
1000411b  sub     ecx, 3
1000411e  neg     ecx
10004120  sbb     ecx, ecx
10004122  and     ecx, 0xfffffffe
10004125  add     ecx, 3
10004128  mov     dword ptr [0x1014e4e0], ecx
1000412e  mov     edx, dword ptr [esp + 0x94]
10004135  mov     ecx, 1
1000413a  and     edx, 0xff
10004140  mov     dword ptr [0x1014e5c8], ebx
10004146  and     edx, ecx
10004148  cmp     eax, ecx
1000414a  mov     dword ptr [0x1014e554], edx
10004150  je      0x100043a0
10004156  cmp     eax, 3
10004159  je      0x100043a0
1000415f  mov     eax, dword ptr [0x100851f0]
10004164  mov     dword ptr [0x1014e4f0], ebx
1000416a  cmp     eax, ebx
1000416c  je      0x1000428d
10004172  fld     dword ptr [ebp + 0x20]
10004175  fcomp   dword ptr [0x1002a230]
1000417b  fnstsw  ax
1000417d  test    cl, ah
1000417f  je      0x100041a8
10004181  fld     dword ptr [ebp + 0x20]
10004184  call    0x10018488   ; __ftol
10004189  mov     ecx, eax
1000418b  mov     dword ptr [0x100679bc], 0x1002808d   ; sub_1002808d
10004195  shl     ecx, 0x10
10004198  or      ecx, eax
1000419a  mov     dword ptr [0x10067ad0], ecx
100041a0  mov     dword ptr [0x10067ad4], ecx
100041a6  jmp     0x100041c7
100041a8  mov     eax, dword ptr [edi + 0x58]
100041ab  mov     ecx, dword ptr [eax + 0x10]
100041ae  mov     dword ptr [0x100679bc], 0x10026c40   ; sub_10026c40
100041b8  cmp     ecx, 0x11
100041bb  je      0x100041c7
100041bd  mov     dword ptr [0x100679bc], 0x10025a35   ; sub_10025a35
100041c7  mov     eax, dword ptr [esp + 0x14]
100041cb  cmp     eax, 3
100041ce  jne     0x1000421f
100041d0  mov     ecx, 9
100041d5  mov     esi, ebp
100041d7  lea     edi, [esp + 0x18]
100041db  rep movsddword ptr es:[edi], dword ptr [esi]
100041dd  mov     ecx, 9
100041e2  lea     esi, [ebp + 0x24]
100041e5  lea     edi, [esp + 0x3c]
100041e9  rep movsddword ptr es:[edi], dword ptr [esi]
100041eb  lea     esi, [ebp + 0x48]
100041ee  mov     ecx, 9
100041f3  lea     edi, [esp + 0x60]
100041f7  rep movsddword ptr es:[edi], dword ptr [esi]
100041f9  lea     ecx, [esp + 0x18]
100041fd  push    ecx
100041fe  call    0x10003ce0   ; sub_10003ce0
10004203  add     esp, 4
10004206  mov     dword ptr [0x1014e4f0], 0
10004210  mov     eax, 1
10004215  pop     edi
10004216  pop     esi
10004217  pop     ebx
10004218  pop     ebp
10004219  add     esp, 0x74
1000421c  ret     0x10
1000421f  add     eax, -2
10004222  cmp     eax, ebx
10004224  jle     0x10004387
1000422a  lea     ebx, [ebp + 0x48]
1000422d  mov     dword ptr [esp + 0x14], eax
10004231  mov     ecx, 9
10004236  mov     esi, ebp
10004238  lea     edi, [esp + 0x18]
1000423c  lea     edx, [esp + 0x18]
10004240  rep movsddword ptr es:[edi], dword ptr [esi]
10004242  lea     esi, [ebx - 0x24]
10004245  mov     ecx, 9
1000424a  lea     edi, [esp + 0x3c]
1000424e  push    edx
1000424f  rep movsddword ptr es:[edi], dword ptr [esi]
10004251  mov     ecx, 9
10004256  mov     esi, ebx
10004258  lea     edi, [esp + 0x64]
1000425c  rep movsddword ptr es:[edi], dword ptr [esi]
1000425e  call    0x10003ce0   ; sub_10003ce0
10004263  mov     eax, dword ptr [esp + 0x18]
10004267  add     esp, 4
1000426a  add     ebx, 0x24
1000426d  dec     eax
1000426e  mov     dword ptr [esp + 0x14], eax
10004272  jne     0x10004231
10004274  pop     edi
10004275  pop     esi
10004276  pop     ebx
10004277  mov     dword ptr [0x1014e4f0], 0
10004281  mov     eax, 1
10004286  pop     ebp
10004287  add     esp, 0x74
1000428a  ret     0x10
1000428d  fld     dword ptr [ebp + 0x20]
10004290  fcomp   dword ptr [0x1002a22c]
10004296  cmp     dword ptr [0x10085178], 0x3e0
100042a0  fnstsw  ax
100042a2  jne     0x100042bf
100042a4  test    ah, 0x41
100042a7  mov     dword ptr [0x100679ac], 0x1000ee00   ; sub_1000ee00
100042b1  je      0x100042d8
100042b3  mov     dword ptr [0x100679ac], 0x1000cc50   ; sub_1000cc50
100042bd  jmp     0x100042d8
100042bf  test    ah, 0x41
100042c2  mov     dword ptr [0x100679ac], 0x100170a0   ; sub_100170a0
100042cc  je      0x100042d8
100042ce  mov     dword ptr [0x100679ac], 0x10014ed0   ; sub_10014ed0
100042d8  mov     eax, dword ptr [esp + 0x14]
100042dc  mov     dword ptr [0x1014e4f0], ecx
100042e2  cmp     eax, 3
100042e5  jne     0x10004336
100042e7  mov     ecx, 9
100042ec  mov     esi, ebp
100042ee  lea     edi, [esp + 0x18]
100042f2  lea     eax, [esp + 0x18]
100042f6  rep movsddword ptr es:[edi], dword ptr [esi]
100042f8  mov     ecx, 9
100042fd  lea     esi, [ebp + 0x24]
10004300  lea     edi, [esp + 0x3c]
10004304  push    eax
10004305  rep movsddword ptr es:[edi], dword ptr [esi]
10004307  lea     esi, [ebp + 0x48]
1000430a  mov     ecx, 9
1000430f  lea     edi, [esp + 0x64]
10004313  rep movsddword ptr es:[edi], dword ptr [esi]
10004315  call    0x100039f0   ; sub_100039f0
1000431a  add     esp, 4
1000431d  mov     dword ptr [0x1014e4f0], 0
10004327  mov     eax, 1
1000432c  pop     edi
1000432d  pop     esi
1000432e  pop     ebx
1000432f  pop     ebp
10004330  add     esp, 0x74
10004333  ret     0x10
10004336  add     eax, -2
10004339  cmp     eax, ebx
1000433b  jle     0x10004387
1000433d  lea     ebx, [ebp + 0x48]
10004340  mov     dword ptr [esp + 0x14], eax
10004344  mov     ecx, 9
10004349  mov     esi, ebp
1000434b  lea     edi, [esp + 0x18]
1000434f  rep movsddword ptr es:[edi], dword ptr [esi]
10004351  lea     esi, [ebx - 0x24]
10004354  mov     ecx, 9
10004359  lea     edi, [esp + 0x3c]
1000435d  rep movsddword ptr es:[edi], dword ptr [esi]
1000435f  mov     ecx, 9
10004364  mov     esi, ebx
10004366  lea     edi, [esp + 0x60]
1000436a  rep movsddword ptr es:[edi], dword ptr [esi]
1000436c  lea     ecx, [esp + 0x18]
10004370  push    ecx
10004371  call    0x100039f0   ; sub_100039f0
10004376  mov     eax, dword ptr [esp + 0x18]
1000437a  add     esp, 4
1000437d  add     ebx, 0x24
10004380  dec     eax
10004381  mov     dword ptr [esp + 0x14], eax
10004385  jne     0x10004344
10004387  pop     edi
10004388  pop     esi
10004389  pop     ebx
1000438a  mov     dword ptr [0x1014e4f0], 0
10004394  mov     eax, 1
10004399  pop     ebp
1000439a  add     esp, 0x74
1000439d  ret     0x10
100043a0  mov     eax, dword ptr [esp + 0x14]
100043a4  cmp     eax, 3
100043a7  jne     0x10004413
100043a9  mov     eax, dword ptr [0x100851f0]
100043ae  mov     ecx, 9
100043b3  mov     esi, ebp
100043b5  lea     edi, [esp + 0x18]
100043b9  rep movsddword ptr es:[edi], dword ptr [esi]
100043bb  mov     ecx, 9
100043c0  lea     esi, [ebp + 0x24]
100043c3  lea     edi, [esp + 0x3c]
100043c7  cmp     eax, ebx
100043c9  rep movsddword ptr es:[edi], dword ptr [esi]
100043cb  lea     esi, [ebp + 0x48]
100043ce  mov     ecx, 9
100043d3  lea     edi, [esp + 0x60]
100043d7  rep movsddword ptr es:[edi], dword ptr [esi]
100043d9  je      0x100043f7
100043db  lea     edx, [esp + 0x18]
100043df  push    edx
100043e0  call    0x100037f0   ; sub_100037f0
100043e5  add     esp, 4
100043e8  mov     eax, 1
100043ed  pop     edi
100043ee  pop     esi
100043ef  pop     ebx
100043f0  pop     ebp
100043f1  add     esp, 0x74
100043f4  ret     0x10
100043f7  lea     eax, [esp + 0x18]
100043fb  push    eax
100043fc  call    0x10003580   ; sub_10003580
10004401  add     esp, 4
10004404  mov     eax, 1
10004409  pop     edi
1000440a  pop     esi
1000440b  pop     ebx
1000440c  pop     ebp
1000440d  add     esp, 0x74
10004410  ret     0x10
10004413  add     eax, -2
10004416  cmp     eax, ebx
10004418  jle     0x10004479
1000441a  lea     ebx, [ebp + 0x48]
1000441d  mov     dword ptr [esp + 0x14], eax
10004421  mov     eax, dword ptr [0x100851f0]
10004426  mov     ecx, 9
1000442b  mov     esi, ebp
1000442d  lea     edi, [esp + 0x18]
10004431  rep movsddword ptr es:[edi], dword ptr [esi]
10004433  lea     esi, [ebx - 0x24]
10004436  mov     ecx, 9
1000443b  lea     edi, [esp + 0x3c]
1000443f  rep movsddword ptr es:[edi], dword ptr [esi]
10004441  mov     ecx, 9
10004446  mov     esi, ebx
10004448  lea     edi, [esp + 0x60]
1000444c  test    eax, eax
1000444e  rep movsddword ptr es:[edi], dword ptr [esi]
10004450  je      0x1000445e
10004452  lea     ecx, [esp + 0x18]
10004456  push    ecx
10004457  call    0x100037f0   ; sub_100037f0
1000445c  jmp     0x10004468
1000445e  lea     edx, [esp + 0x18]
10004462  push    edx
10004463  call    0x10003580   ; sub_10003580
10004468  mov     eax, dword ptr [esp + 0x18]
1000446c  add     esp, 4
1000446f  add     ebx, 0x24
10004472  dec     eax
10004473  mov     dword ptr [esp + 0x14], eax
10004477  jne     0x10004421
10004479  pop     edi
1000447a  pop     esi
1000447b  pop     ebx
1000447c  mov     eax, 1
10004481  pop     ebp
10004482  add     esp, 0x74
10004485  ret     0x10

; ---- sub_10004490  0x10004490, 1296 bytes
10004490  sub     esp, 0x28
10004493  mov     eax, dword ptr [0x1014e528]
10004498  push    ebx
10004499  push    ebp
1000449a  push    esi
1000449b  lea     ecx, [eax + 0xa4]
100044a1  push    edi
100044a2  lea     edi, [eax + 0x94]
100044a8  lea     esi, [eax + 0x84]
100044ae  mov     edx, dword ptr [ecx]
100044b0  mov     dword ptr [esp + 0x2c], edx
100044b4  mov     edx, dword ptr [ecx + 4]
100044b7  mov     dword ptr [esp + 0x30], edx
100044bb  lea     edx, [eax + 0x88]
100044c1  mov     ecx, dword ptr [ecx + 8]
100044c4  mov     dword ptr [esp + 0x34], ecx
100044c8  lea     ecx, [esp + 0x2c]
100044cc  call    0x10006fd0   ; sub_10006fd0
100044d1  fsubr   dword ptr [edi]
100044d3  mov     edi, dword ptr [esp + 0x3c]
100044d7  mov     edx, 1
100044dc  mov     ecx, edi
100044de  push    0x100679e0
100044e3  fmul    dword ptr [esi]
100044e5  shl     edx, cl
100044e7  fdivr   dword ptr [0x1002a228]
100044ed  mov     dword ptr [esp + 0x40], edx
100044f1  mov     edx, dword ptr [0x1014e528]
100044f7  lea     ecx, [edx + 0x30]
100044fa  fstp    dword ptr [esp + 0x20]
100044fe  fld     dword ptr [0x1002a228]
10004504  fdiv    dword ptr [esi]
10004506  fstp    dword ptr [esp + 0x14]
1000450a  fld     dword ptr [0x1002a228]
10004510  fdiv    dword ptr [esp + 0x44]
10004514  fstp    dword ptr [esp + 0x18]
10004518  fld     dword ptr [0x1002a228]
1000451e  fdiv    dword ptr [esp + 0x48]
10004522  fstp    dword ptr [esp + 0x1c]
10004526  fild    dword ptr [esp + 0x40]
1000452a  fdivr   dword ptr [0x1002a228]
10004530  fstp    dword ptr [esp + 0x40]
10004534  call    0x10018290   ; sub_10018290
10004539  mov     eax, dword ptr [0x1014e528]
1000453e  push    0x100679f0
10004543  lea     edx, [eax + 0xc]
10004546  lea     ecx, [eax + 0x30]
10004549  call    0x10018290   ; sub_10018290
1000454e  mov     eax, dword ptr [esp + 0x14]
10004552  mov     edx, 0x100679a0
10004557  push    eax
10004558  mov     ecx, 0x100679e0
1000455d  call    0x10006ff0   ; sub_10006ff0
10004562  mov     ecx, dword ptr [esp + 0x18]
10004566  mov     edx, 0x10067990
1000456b  push    ecx
1000456c  mov     ecx, 0x100679f0
10004571  call    0x10006ff0   ; sub_10006ff0
10004576  mov     eax, dword ptr [0x1014e528]
1000457b  fld     dword ptr [esp + 0x3c]
1000457f  fmul    dword ptr [eax + 0x7c]
10004582  fmul    dword ptr [esp + 0x10]
10004586  fld     dword ptr [0x100679a0]
1000458c  fmul    st(1)
1000458e  fstp    dword ptr [0x1014e530]
10004594  fld     dword ptr [0x10067990]
1000459a  fmul    st(1)
1000459c  fstp    dword ptr [0x1014e598]
100045a2  fstp    st(0)
100045a4  fld     dword ptr [esp + 0x3c]
100045a8  fmul    dword ptr [eax + 0x80]
100045ae  fmul    dword ptr [esp + 0x10]
100045b2  fld     dword ptr [0x100679a4]
100045b8  fmul    st(1)
100045ba  fchs    
100045bc  fstp    dword ptr [0x1014e534]
100045c2  fld     dword ptr [0x10067994]
100045c8  fmul    st(1)
100045ca  fchs    
100045cc  fstp    dword ptr [0x1014e590]
100045d2  mov     edx, dword ptr [esp + 0x40]
100045d6  mov     ecx, dword ptr [esp + 0x44]
100045da  fstp    st(0)
100045dc  fld     dword ptr [0x100679a8]
100045e2  fmul    dword ptr [esp + 0x3c]
100045e6  mov     dword ptr [0x1014e5c4], edx
100045ec  mov     dword ptr [0x1014e5b8], ecx
100045f2  mov     edx, ecx
100045f4  mov     ecx, dword ptr [esp + 0x40]
100045f8  fmul    dword ptr [esp + 0x10]
100045fc  fld     dword ptr [0x1014e530]
10004602  mov     dword ptr [0x10067a88], edx
10004608  mov     dword ptr [0x10067a8c], ecx
1000460e  fmul    dword ptr [eax + 0x6c]
10004611  mov     ecx, dword ptr [esp + 0x3c]
10004615  lea     edx, [esp + 0x20]
10004619  push    ecx
1000461a  lea     ecx, [eax + 0x60]
1000461d  fsubp   st(1)
1000461f  fld     dword ptr [0x1014e534]
10004625  fmul    dword ptr [eax + 0x70]
10004628  fsubp   st(1)
1000462a  fstp    dword ptr [0x1014e584]
10004630  fld     dword ptr [0x10067998]
10004636  fmul    dword ptr [esp + 0x40]
1000463a  fmul    dword ptr [esp + 0x14]
1000463e  fld     dword ptr [0x1014e598]
10004644  fmul    dword ptr [eax + 0x6c]
10004647  fsubp   st(1)
10004649  fld     dword ptr [0x1014e590]
1000464f  fmul    dword ptr [eax + 0x70]
10004652  fsubp   st(1)
10004654  fstp    dword ptr [0x1014e570]
1000465a  call    0x10006ff0   ; sub_10006ff0
1000465f  fld     dword ptr [esp + 0x3c]
10004663  fmul    dword ptr [0x1002a24c]
10004669  mov     edx, 0x100679a0
1000466e  lea     ecx, [esp + 0x20]
10004672  fstp    dword ptr [esp + 0x44]
10004676  call    0x10006fd0   ; sub_10006fd0
1000467b  fmul    dword ptr [0x1002a24c]
10004681  fadd    dword ptr [0x1002a248]
10004687  call    0x10018488   ; __ftol
1000468c  mov     edx, 0x100679e0
10004691  lea     ecx, [esp + 0x20]
10004695  mov     dword ptr [0x1014e4d8], eax
1000469a  call    0x10006fd0   ; sub_10006fd0
1000469f  fmul    dword ptr [0x1002a24c]
100046a5  fadd    dword ptr [0x1002a248]
100046ab  call    0x10018488   ; __ftol
100046b0  mov     edx, dword ptr [0x1014e528]
100046b6  mov     ebx, eax
100046b8  mov     ecx, edi
100046ba  mov     eax, dword ptr [edx + 0x18]
100046bd  mov     edx, 0x10067990
100046c2  shl     eax, 0x10
100046c5  sar     eax, cl
100046c7  lea     ecx, [esp + 0x20]
100046cb  mov     dword ptr [0x1014e4dc], eax
100046d0  call    0x10006fd0   ; sub_10006fd0
100046d5  fmul    dword ptr [0x1002a24c]
100046db  fadd    dword ptr [0x1002a248]
100046e1  call    0x10018488   ; __ftol
100046e6  mov     edx, 0x100679f0
100046eb  lea     ecx, [esp + 0x20]
100046ef  mov     dword ptr [0x1014e558], eax
100046f4  call    0x10006fd0   ; sub_10006fd0
100046f9  fmul    dword ptr [0x1002a24c]
100046ff  fadd    dword ptr [0x1002a248]
10004705  call    0x10018488   ; __ftol
1000470a  mov     esi, dword ptr [0x1014e528]
10004710  mov     ebp, dword ptr [0x1014e4dc]
10004716  mov     ecx, edi
10004718  sub     ebx, ebp
1000471a  mov     edx, dword ptr [esi + 0x1c]
1000471d  mov     dword ptr [0x1014e4ec], ebx
10004723  shl     edx, 0x10
10004726  sar     edx, cl
10004728  mov     dword ptr [0x1014e550], edx
1000472e  sub     eax, edx
10004730  fild    dword ptr [0x1014e4dc]
10004736  mov     dword ptr [0x1014e560], eax
1000473b  fmul    dword ptr [esp + 0x14]
1000473f  call    0x10018488   ; __ftol
10004744  fild    dword ptr [0x1014e550]
1000474a  mov     ebp, eax
1000474c  mov     dword ptr [0x1014e4dc], ebp
10004752  fmul    dword ptr [esp + 0x18]
10004756  call    0x10018488   ; __ftol
1000475b  mov     ecx, dword ptr [0x1014e560]
10004761  mov     edx, dword ptr [0x1014e4ec]
10004767  fld     dword ptr [esp + 0x44]
1000476b  mov     ebx, eax
1000476d  mov     eax, dword ptr [0x1014e4d8]
10004772  mov     dword ptr [0x10067a80], ecx
10004778  mov     ecx, dword ptr [0x1014e558]
1000477e  sub     eax, ebp
10004780  sub     ecx, ebx
10004782  mov     dword ptr [0x1014e550], ebx
10004788  mov     dword ptr [0x10067a84], edx
1000478e  mov     dword ptr [0x1014e59c], eax
10004793  mov     dword ptr [0x1014e4a8], ecx
10004799  mov     dword ptr [0x10067aa0], ecx
1000479f  mov     dword ptr [0x10067aa4], eax
100047a4  fmul    dword ptr [esi + 0x28]
100047a7  call    0x10018488   ; __ftol
100047ac  mov     edx, dword ptr [0x1014e4d8]
100047b2  fld     dword ptr [esp + 0x44]
100047b6  add     edx, eax
100047b8  mov     dword ptr [0x1014e4d8], edx
100047be  fmul    dword ptr [esi + 0x2c]
100047c1  call    0x10018488   ; __ftol
100047c6  mov     ecx, dword ptr [0x1014e558]
100047cc  fld     dword ptr [esp + 0x44]
100047d0  add     ecx, eax
100047d2  mov     dword ptr [0x1014e558], ecx
100047d8  fmul    dword ptr [esi + 0x28]
100047db  call    0x10018488   ; __ftol
100047e0  fld     dword ptr [esp + 0x44]
100047e4  add     ebp, eax
100047e6  mov     dword ptr [0x1014e4dc], ebp
100047ec  fmul    dword ptr [esi + 0x2c]
100047ef  call    0x10018488   ; __ftol
100047f4  add     ebx, eax
100047f6  mov     dword ptr [0x10067aac], ebp
100047fc  mov     dword ptr [0x1014e550], ebx
10004802  mov     dword ptr [0x10067aa8], ebx
10004808  mov     eax, dword ptr [esi + 0x20]
1000480b  shl     eax, 0x10
1000480e  mov     dword ptr [esp + 0x44], eax
10004812  fild    dword ptr [esp + 0x44]
10004816  fmul    dword ptr [esp + 0x14]
1000481a  call    0x10018488   ; __ftol
1000481f  mov     ecx, edi
10004821  sar     eax, cl
10004823  mov     dword ptr [0x1014e4bc], eax
10004828  mov     ecx, dword ptr [esi + 0x24]
1000482b  shl     ecx, 0x10
1000482e  mov     dword ptr [esp + 0x44], ecx
10004832  fild    dword ptr [esp + 0x44]
10004836  fmul    dword ptr [esp + 0x18]
1000483a  call    0x10018488   ; __ftol
1000483f  mov     ecx, edi
10004841  sar     eax, cl
10004843  mov     ecx, 1
10004848  mov     dword ptr [0x1014e4c0], eax
1000484d  mov     eax, dword ptr [0x1014e5ac]
10004852  shl     eax, 0x10
10004855  mov     dword ptr [0x10067a38], eax
1000485a  mov     dword ptr [0x10067a3c], eax
1000485f  mov     eax, dword ptr [0x1014e4f4]
10004864  cmp     eax, 2
10004867  jle     0x10004875
10004869  inc     ecx
1000486a  mov     edx, 1
1000486f  shl     edx, cl
10004871  cmp     edx, eax
10004873  jl      0x10004869
10004875  mov     eax, dword ptr [0x1014e5b0]
1000487a  mov     dword ptr [0x1014e5b4], ecx
10004880  shl     eax, cl
10004882  mov     dword ptr [0x1014e564], eax
10004887  shl     eax, 0x10
1000488a  mov     dword ptr [0x1014e5a8], eax
1000488f  mov     eax, 0x10
10004894  sub     eax, ecx
10004896  cdq     
10004897  mov     dword ptr [0x10067b10], eax
1000489c  mov     dword ptr [0x10067b14], edx
100048a2  fld     dword ptr [esi + 0x98]
100048a8  fmul    dword ptr [esi + 0x7c]
100048ab  fmul    dword ptr [esp + 0x1c]
100048af  fstp    dword ptr [0x1014e53c]
100048b5  fld     dword ptr [esi + 0x9c]
100048bb  fmul    dword ptr [esi + 0x80]
100048c1  fmul    dword ptr [esp + 0x1c]
100048c5  fchs    
100048c7  fstp    dword ptr [0x1014e540]
100048cd  fld     dword ptr [esp + 0x1c]
100048d1  fmul    dword ptr [esi + 0xa0]
100048d7  fld     dword ptr [0x1014e53c]
100048dd  fmul    dword ptr [esi + 0x6c]
100048e0  fsubp   st(1)
100048e2  fld     dword ptr [0x1014e540]
100048e8  fmul    dword ptr [esi + 0x70]
100048eb  fsubp   st(1)
100048ed  fstp    dword ptr [0x1014e518]
100048f3  fld     dword ptr [0x1014e530]
100048f9  fmul    dword ptr [0x1002a244]
100048ff  fst     dword ptr [0x1014e4cc]
10004905  fld     dword ptr [0x1014e598]
1000490b  fmul    dword ptr [0x1002a244]
10004911  fstp    dword ptr [0x1014e578]
10004917  fld     dword ptr [0x1014e53c]
1000491d  fmul    dword ptr [0x1002a244]
10004923  fstp    dword ptr [0x1014e4a4]
10004929  fld     dword ptr [0x1014e53c]
1000492f  fmul    dword ptr [0x1002a240]
10004935  call    0x10018488   ; __ftol
1000493a  mov     ecx, dword ptr [0x1014e530]
10004940  mov     edx, dword ptr [0x1014e598]
10004946  mov     dword ptr [0x10067af0], eax
1000494b  mov     dword ptr [0x10067af4], eax
10004950  mov     eax, dword ptr [0x1014e578]
10004955  mov     dword ptr [0x10067a6c], ecx
1000495b  mov     ecx, dword ptr [0x1014e590]
10004961  mov     dword ptr [0x10067a20], eax
10004966  mov     eax, dword ptr [0x1014e534]
1000496b  mov     dword ptr [0x10067a68], edx
10004971  mov     edx, dword ptr [0x1014e584]
10004977  mov     dword ptr [0x1014e524], eax
1000497c  mov     eax, dword ptr [0x1014e570]
10004981  pop     edi
10004982  fstp    dword ptr [0x10067a24]
10004988  pop     esi
10004989  pop     ebp
1000498a  mov     dword ptr [0x1014e520], ecx
10004990  mov     dword ptr [0x10067a4c], edx
10004996  mov     dword ptr [0x10067a48], eax
1000499b  pop     ebx
1000499c  add     esp, 0x28
1000499f  ret     

; ---- sub_100049a0  0x100049a0, 112 bytes
100049a0  push    ebp
100049a1  mov     ebp, esp
100049a3  mov     eax, dword ptr [ebp + 8]
100049a6  fld     dword ptr [eax + 0xc]
100049a9  fadd    dword ptr [eax + 0x28]
100049ac  fld     dword ptr [eax + 0x10]
100049af  fadd    dword ptr [eax + 0x2c]
100049b2  fld     dword ptr [eax + 0x14]
100049b5  fadd    dword ptr [eax + 0x30]
100049b8  fld     dword ptr [eax + 0x18]
100049bb  fadd    dword ptr [eax + 0x34]
100049be  fld     dword ptr [eax + 0x1c]
100049c1  fadd    dword ptr [eax + 0x38]
100049c4  fld     dword ptr [eax + 0x20]
100049c7  fadd    dword ptr [eax + 0x3c]
100049ca  fld     dword ptr [eax + 0x24]
100049cd  fadd    dword ptr [eax + 0x40]
100049d0  fxch    st(2)
100049d2  fstp    dword ptr [eax + 0x1c]
100049d5  fstp    dword ptr [eax + 0x20]
100049d8  fstp    dword ptr [eax + 0x24]
100049db  fstp    dword ptr [eax + 0x18]
100049de  fstp    dword ptr [eax + 0x14]
100049e1  fstp    dword ptr [eax + 0x10]
100049e4  fst     dword ptr [eax + 0xc]
100049e7  fsub    dword ptr [0x1002e324]
100049ed  fadd    dword ptr [0x1002e320]
100049f3  fstp    dword ptr [eax]
100049f5  mov     edx, dword ptr [0x1002e320]
100049fb  sub     dword ptr [eax], edx
100049fd  mov     eax, dword ptr [ebp + 8]
10004a00  mov     ecx, dword ptr [eax + 4]
10004a03  mov     edx, dword ptr [eax + 8]
10004a06  inc     ecx
10004a07  dec     edx
10004a08  mov     dword ptr [eax + 4], ecx
10004a0b  mov     dword ptr [eax + 8], edx
10004a0e  pop     ebp
10004a0f  ret     

; ---- sub_10004a10  0x10004a10, 202 bytes
10004a10  push    ebp
10004a11  mov     ebp, esp
10004a13  sub     esp, 0xc
10004a16  push    ebx
10004a17  push    esi
10004a18  push    ecx
10004a19  push    ebx
10004a1a  push    esi
10004a1b  mov     eax, dword ptr [ebp + 8]
10004a1e  fld     dword ptr [eax + 0xc]
10004a21  fadd    dword ptr [eax + 0x28]
10004a24  fld     dword ptr [eax + 0x10]
10004a27  fadd    dword ptr [eax + 0x2c]
10004a2a  fld     dword ptr [eax + 0x14]
10004a2d  fadd    dword ptr [eax + 0x30]
10004a30  fld     dword ptr [eax + 0x18]
10004a33  fadd    dword ptr [eax + 0x34]
10004a36  fld     dword ptr [eax + 0x1c]
10004a39  fadd    dword ptr [eax + 0x38]
10004a3c  fld     dword ptr [eax + 0x20]
10004a3f  fadd    dword ptr [eax + 0x3c]
10004a42  fld     dword ptr [eax + 0x24]
10004a45  fadd    dword ptr [eax + 0x40]
10004a48  fxch    st(2)
10004a4a  fst     dword ptr [eax + 0x1c]
10004a4d  fadd    dword ptr [0x1002e320]
10004a53  fxch    st(2)
10004a55  fst     dword ptr [eax + 0x24]
10004a58  fadd    dword ptr [0x1002e320]
10004a5e  fxch    st(1)
10004a60  fst     dword ptr [eax + 0x20]
10004a63  fadd    dword ptr [0x1002e320]
10004a69  fxch    st(2)
10004a6b  fstp    dword ptr [ebp - 0xc]
10004a6e  fstp    dword ptr [ebp - 8]
10004a71  fstp    dword ptr [ebp - 4]
10004a74  mov     edx, dword ptr [0x1002e320]
10004a7a  mov     ebx, dword ptr [ebp - 0xc]
10004a7d  fstp    dword ptr [eax + 0x18]
10004a80  mov     ecx, dword ptr [ebp - 4]
10004a83  sub     ebx, edx
10004a85  fstp    dword ptr [eax + 0x14]
10004a88  mov     esi, dword ptr [ebp - 8]
10004a8b  sub     ecx, edx
10004a8d  fstp    dword ptr [eax + 0x10]
10004a90  sub     esi, edx
10004a92  and     ebx, 0xfc
10004a98  fst     dword ptr [eax + 0xc]
10004a9b  and     ecx, 0xfc
10004aa1  and     esi, 0xfc
10004aa7  fsub    dword ptr [0x1002e324]
10004aad  mov     dword ptr [eax + 0x44], ebx
10004ab0  mov     dword ptr [eax + 0x48], ecx
10004ab3  fadd    dword ptr [0x1002e320]
10004ab9  mov     dword ptr [eax + 0x4c], esi
10004abc  fstp    dword ptr [eax]
10004abe  sub     dword ptr [eax], edx
10004ac0  pop     esi
10004ac1  pop     ebx
10004ac2  pop     ecx
10004ac3  mov     eax, dword ptr [ebp + 8]
10004ac6  pop     esi
10004ac7  pop     ebx
10004ac8  mov     edx, dword ptr [eax + 4]
10004acb  mov     ecx, dword ptr [eax + 8]
10004ace  inc     edx
10004acf  dec     ecx
10004ad0  mov     dword ptr [eax + 4], edx
10004ad3  mov     dword ptr [eax + 8], ecx
10004ad6  mov     esp, ebp
10004ad8  pop     ebp
10004ad9  ret     

; ---- sub_10004ae0  0x10004ae0, 337 bytes
10004ae0  push    ebp
10004ae1  mov     ebp, esp
10004ae3  sub     esp, 0xc
10004ae6  push    ebx
10004ae7  push    esi
10004ae8  push    ebx
10004ae9  mov     eax, dword ptr [ebp + 0x14]
10004aec  mov     edx, dword ptr [ebp + 0x10]
10004aef  shl     eax, 2
10004af2  mov     ebx, dword ptr [ebp + 0xc]
10004af5  shl     edx, 2
10004af8  lea     eax, [eax + eax*8]
10004afb  lea     edx, [edx + edx*8]
10004afe  fld     dword ptr [ebx + eax + 4]
10004b02  fld     dword ptr [ebx + edx + 4]
10004b06  fsub    st(1), st(0)
10004b08  fld     dword ptr [ebx + eax + 4]
10004b0c  fsub    dword ptr [0x1002e324]
10004b12  fadd    dword ptr [0x1002e320]
10004b18  fxch    st(2)
10004b1a  fstp    dword ptr [ebp - 0xc]
10004b1d  fsub    dword ptr [0x1002e324]
10004b23  fadd    dword ptr [0x1002e320]
10004b29  fxch    st(1)
10004b2b  fstp    dword ptr [ebp - 4]
10004b2e  fld     dword ptr [ebx + edx]
10004b31  fxch    st(1)
10004b33  fstp    dword ptr [ebp - 8]
10004b36  fsub    dword ptr [0x1002e324]
10004b3c  fadd    dword ptr [0x1002e320]
10004b42  mov     ebx, dword ptr [0x1002e320]
10004b48  mov     eax, dword ptr [ebp + 8]
10004b4b  sub     dword ptr [ebp - 4], ebx
10004b4e  fstp    dword ptr [eax]
10004b50  sub     dword ptr [ebp - 8], ebx
10004b53  sub     dword ptr [eax], ebx
10004b55  pop     ebx
10004b56  mov     ecx, dword ptr [ebp - 4]
10004b59  mov     edx, dword ptr [ebp - 8]
10004b5c  mov     eax, dword ptr [ebp + 8]
10004b5f  sub     ecx, edx
10004b61  test    ecx, ecx
10004b63  mov     dword ptr [ebp - 8], ecx
10004b66  mov     dword ptr [eax + 8], ecx
10004b69  jle     0x10004b76
10004b6b  fild    dword ptr [ebp - 8]
10004b6e  fdivr   dword ptr [0x1002a228]
10004b74  jmp     0x10004b7c
10004b76  fld     dword ptr [0x1002a228]
10004b7c  mov     ecx, dword ptr [ebp + 0x10]
10004b7f  mov     esi, dword ptr [ebp + 0xc]
10004b82  mov     dword ptr [eax + 4], edx
10004b85  mov     edx, dword ptr [ebp + 0x14]
10004b88  lea     ecx, [ecx + ecx*8]
10004b8b  lea     edx, [edx + edx*8]
10004b8e  fld     dword ptr [esi + ecx*4]
10004b91  lea     ecx, [esi + ecx*4]
10004b94  lea     edx, [esi + edx*4]
10004b97  fst     dword ptr [eax + 0xc]
10004b9a  fld     dword ptr [edx]
10004b9c  fsub    st(1)
10004b9e  pop     esi
10004b9f  pop     ebx
10004ba0  fmul    st(2)
10004ba2  fstp    dword ptr [eax + 0x28]
10004ba5  fstp    st(0)
10004ba7  fld     dword ptr [ecx + 0xc]
10004baa  fst     dword ptr [eax + 0x10]
10004bad  fld     dword ptr [edx + 0xc]
10004bb0  fsub    st(1)
10004bb2  fmul    st(2)
10004bb4  fstp    dword ptr [eax + 0x2c]
10004bb7  fstp    st(0)
10004bb9  fld     dword ptr [ecx + 0x10]
10004bbc  fst     dword ptr [eax + 0x14]
10004bbf  fld     dword ptr [edx + 0x10]
10004bc2  fsub    st(1)
10004bc4  fmul    st(2)
10004bc6  fstp    dword ptr [eax + 0x30]
10004bc9  fstp    st(0)
10004bcb  fld     dword ptr [0x1002a228]
10004bd1  fdiv    dword ptr [ecx + 8]
10004bd4  fmul    dword ptr [0x1002a250]
10004bda  fst     dword ptr [eax + 0x18]
10004bdd  fld     dword ptr [0x1002a228]
10004be3  fdiv    dword ptr [edx + 8]
10004be6  fmul    dword ptr [0x1002a250]
10004bec  fsub    st(1)
10004bee  fmul    st(2)
10004bf0  fstp    dword ptr [eax + 0x34]
10004bf3  fstp    st(0)
10004bf5  fld     dword ptr [ecx + 0x14]
10004bf8  fst     dword ptr [eax + 0x1c]
10004bfb  fld     dword ptr [edx + 0x14]
10004bfe  fsub    st(1)
10004c00  fmul    st(2)
10004c02  fstp    dword ptr [eax + 0x38]
10004c05  fstp    st(0)
10004c07  fld     dword ptr [ecx + 0x18]
10004c0a  fst     dword ptr [eax + 0x20]
10004c0d  fld     dword ptr [edx + 0x18]
10004c10  fsub    st(1)
10004c12  fmul    st(2)
10004c14  fstp    dword ptr [eax + 0x3c]
10004c17  fstp    st(0)
10004c19  fld     dword ptr [ecx + 0x1c]
10004c1c  fst     dword ptr [eax + 0x24]
10004c1f  fld     dword ptr [edx + 0x1c]
10004c22  fsub    st(1)
10004c24  fmul    st(2)
10004c26  fstp    dword ptr [eax + 0x40]
10004c29  fstp    st(0)
10004c2b  fstp    st(0)
10004c2d  mov     esp, ebp
10004c2f  pop     ebp
10004c30  ret     

; ---- sub_10004c40  0x10004c40, 388 bytes
10004c40  push    ebp
10004c41  mov     ebp, esp
10004c43  sub     esp, 0xc
10004c46  push    ebx
10004c47  push    esi
10004c48  push    edi
10004c49  push    ebx
10004c4a  mov     eax, dword ptr [ebp + 0x14]
10004c4d  mov     edx, dword ptr [ebp + 0x10]
10004c50  shl     eax, 2
10004c53  mov     ebx, dword ptr [ebp + 0xc]
10004c56  shl     edx, 2
10004c59  lea     eax, [eax + eax*8]
10004c5c  lea     edx, [edx + edx*8]
10004c5f  fld     dword ptr [ebx + eax + 4]
10004c63  fld     dword ptr [ebx + edx + 4]
10004c67  fsub    st(1), st(0)
10004c69  fld     dword ptr [ebx + eax + 4]
10004c6d  fsub    dword ptr [0x1002e324]
10004c73  fadd    dword ptr [0x1002e320]
10004c79  fxch    st(2)
10004c7b  fstp    dword ptr [ebp - 0xc]
10004c7e  fsub    dword ptr [0x1002e324]
10004c84  fadd    dword ptr [0x1002e320]
10004c8a  fxch    st(1)
10004c8c  fstp    dword ptr [ebp - 4]
10004c8f  fld     dword ptr [ebx + edx]
10004c92  fxch    st(1)
10004c94  fstp    dword ptr [ebp - 8]
10004c97  fsub    dword ptr [0x1002e324]
10004c9d  fadd    dword ptr [0x1002e320]
10004ca3  mov     ebx, dword ptr [0x1002e320]
10004ca9  mov     eax, dword ptr [ebp + 8]
10004cac  sub     dword ptr [ebp - 4], ebx
10004caf  fstp    dword ptr [eax]
10004cb1  sub     dword ptr [ebp - 8], ebx
10004cb4  sub     dword ptr [eax], ebx
10004cb6  pop     ebx
10004cb7  mov     eax, dword ptr [ebp - 4]
10004cba  mov     ecx, dword ptr [ebp - 8]
10004cbd  mov     esi, dword ptr [ebp + 8]
10004cc0  sub     eax, ecx
10004cc2  test    eax, eax
10004cc4  mov     dword ptr [ebp - 8], eax
10004cc7  mov     dword ptr [esi + 8], eax
10004cca  jle     0x10004cd7
10004ccc  fild    dword ptr [ebp - 8]
10004ccf  fdivr   dword ptr [0x1002a228]
10004cd5  jmp     0x10004cdd
10004cd7  fld     dword ptr [0x1002a228]
10004cdd  mov     eax, dword ptr [ebp + 0x10]
10004ce0  mov     dword ptr [esi + 4], ecx
10004ce3  mov     ecx, dword ptr [ebp + 0xc]
10004ce6  lea     eax, [eax + eax*8]
10004ce9  fld     dword ptr [ecx + eax*4]
10004cec  lea     edi, [ecx + eax*4]
10004cef  mov     eax, dword ptr [ebp + 0x14]
10004cf2  fst     dword ptr [esi + 0xc]
10004cf5  lea     edx, [eax + eax*8]
10004cf8  fld     dword ptr [ecx + edx*4]
10004cfb  lea     ebx, [ecx + edx*4]
10004cfe  fsub    st(1)
10004d00  fmul    st(2)
10004d02  fstp    dword ptr [esi + 0x28]
10004d05  fstp    st(0)
10004d07  fld     dword ptr [edi + 0xc]
10004d0a  fst     dword ptr [esi + 0x10]
10004d0d  fld     dword ptr [ebx + 0xc]
10004d10  fsub    st(1)
10004d12  fmul    st(2)
10004d14  fstp    dword ptr [esi + 0x2c]
10004d17  fstp    st(0)
10004d19  fld     dword ptr [edi + 0x10]
10004d1c  fst     dword ptr [esi + 0x14]
10004d1f  fld     dword ptr [ebx + 0x10]
10004d22  fsub    st(1)
10004d24  fmul    st(2)
10004d26  fstp    dword ptr [esi + 0x30]
10004d29  fstp    st(0)
10004d2b  fld     dword ptr [0x1002a228]
10004d31  fdiv    dword ptr [edi + 8]
10004d34  fmul    dword ptr [0x1002a250]
10004d3a  fst     dword ptr [esi + 0x18]
10004d3d  fld     dword ptr [0x1002a228]
10004d43  fdiv    dword ptr [ebx + 8]
10004d46  fmul    dword ptr [0x1002a250]
10004d4c  fsub    st(1)
10004d4e  fmul    st(2)
10004d50  fstp    dword ptr [esi + 0x34]
10004d53  fstp    st(0)
10004d55  fld     dword ptr [edi + 0x14]
10004d58  fst     dword ptr [esi + 0x1c]
10004d5b  fld     dword ptr [ebx + 0x14]
10004d5e  fsub    st(1)
10004d60  fmul    st(2)
10004d62  fstp    dword ptr [esi + 0x38]
10004d65  fstp    st(0)
10004d67  fld     dword ptr [edi + 0x14]
10004d6a  call    0x10018488   ; __ftol
10004d6f  and     eax, 0xfc
10004d74  mov     dword ptr [esi + 0x44], eax
10004d77  fld     dword ptr [edi + 0x18]
10004d7a  fst     dword ptr [esi + 0x20]
10004d7d  fld     dword ptr [ebx + 0x18]
10004d80  fsub    st(1)
10004d82  fmul    st(2)
10004d84  fstp    dword ptr [esi + 0x3c]
10004d87  fstp    st(0)
10004d89  fld     dword ptr [edi + 0x18]
10004d8c  call    0x10018488   ; __ftol
10004d91  and     eax, 0xfc
10004d96  mov     dword ptr [esi + 0x48], eax
10004d99  fld     dword ptr [edi + 0x1c]
10004d9c  fst     dword ptr [esi + 0x24]
10004d9f  fld     dword ptr [ebx + 0x1c]
10004da2  fsub    st(1)
10004da4  fmul    st(2)
10004da6  fstp    dword ptr [esi + 0x40]
10004da9  fstp    st(0)
10004dab  fstp    st(0)
10004dad  fld     dword ptr [edi + 0x1c]
10004db0  call    0x10018488   ; __ftol
10004db5  and     eax, 0xfc
10004dba  pop     edi
10004dbb  mov     dword ptr [esi + 0x4c], eax
10004dbe  pop     esi
10004dbf  pop     ebx
10004dc0  mov     esp, ebp
10004dc2  pop     ebp
10004dc3  ret     

; ---- sub_10004dd0  0x10004dd0, 664 bytes
10004dd0  sub     esp, 0xd8
10004dd6  mov     ecx, dword ptr [esp + 0xdc]
10004ddd  push    ebx
10004dde  push    ebp
10004ddf  push    esi
10004de0  mov     eax, dword ptr [ecx + 0x28]
10004de3  mov     edx, dword ptr [ecx + 0x4c]
10004de6  fld     dword ptr [ecx + 4]
10004de9  mov     dword ptr [esp + 0x14], eax
10004ded  mov     dword ptr [esp + 0x10], edx
10004df1  fcom    dword ptr [esp + 0x14]
10004df5  fld     dword ptr [esp + 0x10]
10004df9  push    edi
10004dfa  fnstsw  ax
10004dfc  test    ah, 1
10004dff  je      0x10004e5b
10004e01  fcomp   st(1)
10004e03  fnstsw  ax
10004e05  test    ah, 1
10004e08  fstp    st(0)
10004e0a  je      0x10004e24
10004e0c  mov     ebx, 1
10004e11  xor     ebp, ebp
10004e13  mov     dword ptr [esp + 0x10], 2
10004e1b  xor     esi, esi
10004e1d  mov     edi, ebx
10004e1f  jmp     0x10004eac
10004e24  fld     dword ptr [esp + 0x18]
10004e28  fcomp   dword ptr [esp + 0x14]
10004e2c  mov     dword ptr [esp + 0x10], 0
10004e34  fnstsw  ax
10004e36  test    ah, 1
10004e39  je      0x10004e4b
10004e3b  mov     ebp, 1
10004e40  mov     ebx, 2
10004e45  mov     esi, ebp
10004e47  mov     edi, ebx
10004e49  jmp     0x10004eac
10004e4b  mov     ebp, 2
10004e50  mov     ebx, 1
10004e55  mov     esi, ebp
10004e57  mov     edi, ebx
10004e59  jmp     0x10004eac
10004e5b  fcomp   dword ptr [esp + 0x18]
10004e5f  fnstsw  ax
10004e61  test    ah, 1
10004e64  je      0x10004e7b
10004e66  mov     ebp, 1
10004e6b  mov     dword ptr [esp + 0x10], 2
10004e73  fstp    st(0)
10004e75  mov     esi, ebp
10004e77  xor     ebx, ebx
10004e79  jmp     0x10004eaa
10004e7b  fcomp   dword ptr [esp + 0x14]
10004e7f  mov     dword ptr [esp + 0x10], 1
10004e87  fnstsw  ax
10004e89  test    ah, 1
10004e8c  je      0x10004e9e
10004e8e  mov     ebx, 2
10004e93  xor     esi, esi
10004e95  mov     edi, ebx
10004e97  mov     ebp, 3
10004e9c  jmp     0x10004eac
10004e9e  mov     ebp, 2
10004ea3  mov     ebx, 3
10004ea8  mov     esi, ebp
10004eaa  xor     edi, edi
10004eac  mov     eax, dword ptr [esp + 0x10]
10004eb0  push    edi
10004eb1  push    eax
10004eb2  push    ecx
10004eb3  lea     ecx, [esp + 0x28]
10004eb7  push    ecx
10004eb8  call    0x10004ae0   ; sub_10004ae0
10004ebd  mov     edx, dword ptr [esp + 0x20]
10004ec1  mov     eax, dword ptr [esp + 0xfc]
10004ec8  push    esi
10004ec9  push    edx
10004eca  lea     ecx, [esp + 0x78]
10004ece  push    eax
10004ecf  push    ecx
10004ed0  call    0x10004ae0   ; sub_10004ae0
10004ed5  mov     edx, dword ptr [esp + 0x10c]
10004edc  push    edi
10004edd  push    esi
10004ede  lea     eax, [esp + 0xcc]
10004ee5  push    edx
10004ee6  push    eax
10004ee7  call    0x10004ae0   ; sub_10004ae0
10004eec  add     esp, 0x30
10004eef  cmp     ebx, ebp
10004ef1  jle     0x10004eff
10004ef3  xor     ebp, ebp
10004ef5  lea     esi, [esp + 0x1c]
10004ef9  lea     edi, [esp + 0x60]
10004efd  jmp     0x10004f0c
10004eff  mov     ebp, 1
10004f04  lea     esi, [esp + 0x60]
10004f08  lea     edi, [esp + 0x1c]
10004f0c  mov     eax, dword ptr [esi + 4]
10004f0f  mov     edx, dword ptr [0x10085154]
10004f15  mov     ecx, eax
10004f17  imul    eax, dword ptr [0x10085158]
10004f1e  imul    ecx, dword ptr [0x10085160]
10004f25  add     ecx, edx
10004f27  mov     edx, dword ptr [0x1014e4f8]
10004f2d  mov     dword ptr [0x1014e54c], ecx
10004f33  lea     eax, [edx + eax*2]
10004f36  mov     dword ptr [0x1014e538], eax
10004f3b  mov     dword ptr [0x10067a04], eax
10004f40  mov     eax, dword ptr [esp + 0x68]
10004f44  test    eax, eax
10004f46  je      0x10004fbf
10004f48  lea     ebx, [eax]
10004f4a  mov     eax, dword ptr [0x1014e4f0]
10004f4f  test    eax, eax
10004f51  je      0x10004f65
10004f53  test    byte ptr [esi + 4], 1
10004f57  je      0x10004f7c
10004f59  mov     eax, dword ptr [esi]
10004f5b  mov     ecx, dword ptr [edi]
10004f5d  cmp     eax, ecx
10004f5f  jg      0x10004f71
10004f61  push    edi
10004f62  push    esi
10004f63  jmp     0x10004f73
10004f65  mov     ecx, dword ptr [esi]
10004f67  mov     eax, dword ptr [edi]
10004f69  cmp     ecx, eax
10004f6b  jg      0x10004f71
10004f6d  push    edi
10004f6e  push    esi
10004f6f  jmp     0x10004f73
10004f71  push    esi
10004f72  push    edi
10004f73  call    dword ptr [0x10067980]
10004f79  add     esp, 8
10004f7c  push    esi
10004f7d  call    0x100049a0   ; sub_100049a0
10004f82  push    edi
10004f83  call    0x100049a0   ; sub_100049a0
10004f88  mov     eax, dword ptr [0x10085160]
10004f8d  mov     ecx, dword ptr [0x1014e538]
10004f93  cdq     
10004f94  sub     eax, edx
10004f96  mov     edx, dword ptr [0x1014e54c]
10004f9c  sar     eax, 1
10004f9e  add     esp, 8
10004fa1  dec     ebx
10004fa2  lea     eax, [edx + eax*2]
10004fa5  mov     edx, dword ptr [0x10085158]
10004fab  mov     dword ptr [0x1014e54c], eax
10004fb0  lea     eax, [ecx + edx*2]
10004fb3  mov     dword ptr [0x1014e538], eax
10004fb8  mov     dword ptr [0x10067a04], eax
10004fbd  jne     0x10004f4a
10004fbf  test    ebp, ebp
10004fc1  je      0x10004fd0
10004fc3  lea     esi, [esp + 0xa4]
10004fca  lea     edi, [esp + 0x1c]
10004fce  jmp     0x10004fdb
10004fd0  lea     esi, [esp + 0x1c]
10004fd4  lea     edi, [esp + 0xa4]
10004fdb  mov     eax, dword ptr [esp + 0xac]
10004fe2  test    eax, eax
10004fe4  je      0x1000505d
10004fe6  lea     ebx, [eax]
10004fe8  mov     eax, dword ptr [0x1014e4f0]
10004fed  test    eax, eax
10004fef  je      0x10005003
10004ff1  test    byte ptr [esi + 4], 1
10004ff5  je      0x1000501a
10004ff7  mov     eax, dword ptr [esi]
10004ff9  mov     ecx, dword ptr [edi]
10004ffb  cmp     eax, ecx
10004ffd  jg      0x1000500f
10004fff  push    edi
10005000  push    esi
10005001  jmp     0x10005011
10005003  mov     ecx, dword ptr [esi]
10005005  mov     eax, dword ptr [edi]
10005007  cmp     ecx, eax
10005009  jg      0x1000500f
1000500b  push    edi
1000500c  push    esi
1000500d  jmp     0x10005011
1000500f  push    esi
10005010  push    edi
10005011  call    dword ptr [0x10067980]
10005017  add     esp, 8
1000501a  push    esi
1000501b  call    0x100049a0   ; sub_100049a0
10005020  push    edi
10005021  call    0x100049a0   ; sub_100049a0
10005026  mov     eax, dword ptr [0x10085160]
1000502b  mov     ecx, dword ptr [0x1014e538]
10005031  cdq     
10005032  sub     eax, edx
10005034  mov     edx, dword ptr [0x1014e54c]
1000503a  sar     eax, 1
1000503c  add     esp, 8
1000503f  dec     ebx
10005040  lea     eax, [edx + eax*2]
10005043  mov     edx, dword ptr [0x10085158]
10005049  mov     dword ptr [0x1014e54c], eax
1000504e  lea     eax, [ecx + edx*2]
10005051  mov     dword ptr [0x1014e538], eax
10005056  mov     dword ptr [0x10067a04], eax
1000505b  jne     0x10004fe8
1000505d  pop     edi
1000505e  pop     esi
1000505f  pop     ebp
10005060  pop     ebx
10005061  add     esp, 0xd8
10005067  ret     

; ---- sub_10005070  0x10005070, 667 bytes
10005070  sub     esp, 0xfc
10005076  mov     ecx, dword ptr [esp + 0x100]
1000507d  push    ebx
1000507e  push    ebp
1000507f  push    esi
10005080  mov     eax, dword ptr [ecx + 0x28]
10005083  mov     edx, dword ptr [ecx + 0x4c]
10005086  fld     dword ptr [ecx + 4]
10005089  mov     dword ptr [esp + 0x14], eax
1000508d  mov     dword ptr [esp + 0x10], edx
10005091  fcom    dword ptr [esp + 0x14]
10005095  fld     dword ptr [esp + 0x10]
10005099  push    edi
1000509a  fnstsw  ax
1000509c  test    ah, 1
1000509f  je      0x100050fb
100050a1  fcomp   st(1)
100050a3  fnstsw  ax
100050a5  test    ah, 1
100050a8  fstp    st(0)
100050aa  je      0x100050c4
100050ac  mov     ebx, 1
100050b1  xor     ebp, ebp
100050b3  mov     dword ptr [esp + 0x10], 2
100050bb  xor     esi, esi
100050bd  mov     edi, ebx
100050bf  jmp     0x1000514c
100050c4  fld     dword ptr [esp + 0x18]
100050c8  fcomp   dword ptr [esp + 0x14]
100050cc  mov     dword ptr [esp + 0x10], 0
100050d4  fnstsw  ax
100050d6  test    ah, 1
100050d9  je      0x100050eb
100050db  mov     ebp, 1
100050e0  mov     ebx, 2
100050e5  mov     esi, ebp
100050e7  mov     edi, ebx
100050e9  jmp     0x1000514c
100050eb  mov     ebp, 2
100050f0  mov     ebx, 1
100050f5  mov     esi, ebp
100050f7  mov     edi, ebx
100050f9  jmp     0x1000514c
100050fb  fcomp   dword ptr [esp + 0x18]
100050ff  fnstsw  ax
10005101  test    ah, 1
10005104  je      0x1000511b
10005106  mov     ebp, 1
1000510b  mov     dword ptr [esp + 0x10], 2
10005113  fstp    st(0)
10005115  mov     esi, ebp
10005117  xor     ebx, ebx
10005119  jmp     0x1000514a
1000511b  fcomp   dword ptr [esp + 0x14]
1000511f  mov     dword ptr [esp + 0x10], 1
10005127  fnstsw  ax
10005129  test    ah, 1
1000512c  je      0x1000513e
1000512e  mov     ebx, 2
10005133  xor     esi, esi
10005135  mov     edi, ebx
10005137  mov     ebp, 3
1000513c  jmp     0x1000514c
1000513e  mov     ebp, 2
10005143  mov     ebx, 3
10005148  mov     esi, ebp
1000514a  xor     edi, edi
1000514c  mov     eax, dword ptr [esp + 0x10]
10005150  push    edi
10005151  push    eax
10005152  push    ecx
10005153  lea     ecx, [esp + 0x28]
10005157  push    ecx
10005158  call    0x10004c40   ; sub_10004c40
1000515d  mov     edx, dword ptr [esp + 0x20]
10005161  mov     eax, dword ptr [esp + 0x120]
10005168  push    esi
10005169  push    edx
1000516a  lea     ecx, [esp + 0x84]
10005171  push    eax
10005172  push    ecx
10005173  call    0x10004c40   ; sub_10004c40
10005178  mov     edx, dword ptr [esp + 0x130]
1000517f  push    edi
10005180  push    esi
10005181  lea     eax, [esp + 0xe4]
10005188  push    edx
10005189  push    eax
1000518a  call    0x10004c40   ; sub_10004c40
1000518f  add     esp, 0x30
10005192  cmp     ebx, ebp
10005194  jle     0x100051a2
10005196  xor     ebp, ebp
10005198  lea     esi, [esp + 0x1c]
1000519c  lea     edi, [esp + 0x6c]
100051a0  jmp     0x100051af
100051a2  mov     ebp, 1
100051a7  lea     esi, [esp + 0x6c]
100051ab  lea     edi, [esp + 0x1c]
100051af  mov     eax, dword ptr [esi + 4]
100051b2  mov     edx, dword ptr [0x10085154]
100051b8  mov     ecx, eax
100051ba  imul    eax, dword ptr [0x10085158]
100051c1  imul    ecx, dword ptr [0x10085160]
100051c8  add     ecx, edx
100051ca  mov     edx, dword ptr [0x1014e4f8]
100051d0  mov     dword ptr [0x1014e54c], ecx
100051d6  lea     eax, [edx + eax*2]
100051d9  mov     dword ptr [0x1014e538], eax
100051de  mov     dword ptr [0x10067a04], eax
100051e3  mov     eax, dword ptr [esp + 0x74]
100051e7  test    eax, eax
100051e9  je      0x10005262
100051eb  lea     ebx, [eax]
100051ed  mov     eax, dword ptr [0x1014e4f0]
100051f2  test    eax, eax
100051f4  je      0x10005208
100051f6  test    byte ptr [esi + 4], 1
100051fa  je      0x1000521f
100051fc  mov     eax, dword ptr [esi]
100051fe  mov     ecx, dword ptr [edi]
10005200  cmp     eax, ecx
10005202  jg      0x10005214
10005204  push    edi
10005205  push    esi
10005206  jmp     0x10005216
10005208  mov     ecx, dword ptr [esi]
1000520a  mov     eax, dword ptr [edi]
1000520c  cmp     ecx, eax
1000520e  jg      0x10005214
10005210  push    edi
10005211  push    esi
10005212  jmp     0x10005216
10005214  push    esi
10005215  push    edi
10005216  call    dword ptr [0x10067a00]
1000521c  add     esp, 8
1000521f  push    esi
10005220  call    0x10004a10   ; sub_10004a10
10005225  push    edi
10005226  call    0x10004a10   ; sub_10004a10
1000522b  mov     eax, dword ptr [0x10085160]
10005230  mov     ecx, dword ptr [0x1014e538]
10005236  cdq     
10005237  sub     eax, edx
10005239  mov     edx, dword ptr [0x1014e54c]
1000523f  sar     eax, 1
10005241  add     esp, 8
10005244  dec     ebx
10005245  lea     eax, [edx + eax*2]
10005248  mov     edx, dword ptr [0x10085158]
1000524e  mov     dword ptr [0x1014e54c], eax
10005253  lea     eax, [ecx + edx*2]
10005256  mov     dword ptr [0x1014e538], eax
1000525b  mov     dword ptr [0x10067a04], eax
10005260  jne     0x100051ed
10005262  test    ebp, ebp
10005264  je      0x10005273
10005266  lea     esi, [esp + 0xbc]
1000526d  lea     edi, [esp + 0x1c]
10005271  jmp     0x1000527e
10005273  lea     esi, [esp + 0x1c]
10005277  lea     edi, [esp + 0xbc]
1000527e  mov     eax, dword ptr [esp + 0xc4]
10005285  test    eax, eax
10005287  je      0x10005300
10005289  lea     ebx, [eax]
1000528b  mov     eax, dword ptr [0x1014e4f0]
10005290  test    eax, eax
10005292  je      0x100052a6
10005294  test    byte ptr [esi + 4], 1
10005298  je      0x100052bd
1000529a  mov     eax, dword ptr [esi]
1000529c  mov     ecx, dword ptr [edi]
1000529e  cmp     eax, ecx
100052a0  jg      0x100052b2
100052a2  push    edi
100052a3  push    esi
100052a4  jmp     0x100052b4
100052a6  mov     ecx, dword ptr [esi]
100052a8  mov     eax, dword ptr [edi]
100052aa  cmp     ecx, eax
100052ac  jg      0x100052b2
100052ae  push    edi
100052af  push    esi
100052b0  jmp     0x100052b4
100052b2  push    esi
100052b3  push    edi
100052b4  call    dword ptr [0x10067a00]
100052ba  add     esp, 8
100052bd  push    esi
100052be  call    0x10004a10   ; sub_10004a10
100052c3  push    edi
100052c4  call    0x10004a10   ; sub_10004a10
100052c9  mov     eax, dword ptr [0x10085160]
100052ce  mov     ecx, dword ptr [0x1014e538]
100052d4  cdq     
100052d5  sub     eax, edx
100052d7  mov     edx, dword ptr [0x1014e54c]
100052dd  sar     eax, 1
100052df  add     esp, 8
100052e2  dec     ebx
100052e3  lea     eax, [edx + eax*2]
100052e6  mov     edx, dword ptr [0x10085158]
100052ec  mov     dword ptr [0x1014e54c], eax
100052f1  lea     eax, [ecx + edx*2]
100052f4  mov     dword ptr [0x1014e538], eax
100052f9  mov     dword ptr [0x10067a04], eax
100052fe  jne     0x1000528b
10005300  pop     edi
10005301  pop     esi
10005302  pop     ebp
10005303  pop     ebx
10005304  add     esp, 0xfc
1000530a  ret     

; ---- DRV_RenderMiscTexturePoly  0x10005310, 1465 bytes
10005310  sub     esp, 0x74
10005313  mov     eax, dword ptr [0x1002c030]
10005318  push    ebx
10005319  push    ebp
1000531a  mov     ebx, edx
1000531c  mov     ebp, ecx
1000531e  push    esi
1000531f  test    eax, eax
10005321  push    edi
10005322  mov     dword ptr [esp + 0x10], ebx
10005326  mov     dword ptr [esp + 0x14], ebp
1000532a  je      0x100058ba
10005330  mov     edi, dword ptr [esp + 0x88]
10005337  mov     byte ptr [0x1014e568], 0
1000533e  mov     eax, dword ptr [edi + 4]
10005341  mov     dword ptr [0x1014e4f4], eax
10005346  mov     edx, dword ptr [edi + 8]
10005349  mov     dword ptr [0x1014e4e4], edx
1000534f  lea     ecx, [eax - 1]
10005352  dec     edx
10005353  mov     dword ptr [0x1014e5ac], ecx
10005359  mov     dword ptr [0x1014e5b0], edx
1000535f  mov     esi, dword ptr [edi + 0x60]
10005362  and     esi, 0xff
10005368  shr     esi, 2
1000536b  and     esi, 1
1000536e  cmp     dword ptr [0x100851f0], 0
10005375  mov     dword ptr [0x1014e574], esi
1000537b  je      0x10005583
10005381  fild    dword ptr [0x1014e4e4]
10005387  shl     ecx, 0x10
1000538a  shl     edx, 0x10
1000538d  fstp    dword ptr [0x10067a30]
10005393  fild    dword ptr [0x1014e4f4]
10005399  mov     dword ptr [0x10067a3c], ecx
1000539f  cmp     eax, 2
100053a2  mov     dword ptr [0x10067a38], edx
100053a8  mov     ecx, 1
100053ad  fstp    dword ptr [0x10067a34]
100053b3  jle     0x100053c1
100053b5  inc     ecx
100053b6  mov     edx, 1
100053bb  shl     edx, cl
100053bd  cmp     edx, eax
100053bf  jl      0x100053b5
100053c1  mov     eax, 0x10
100053c6  sub     eax, ecx
100053c8  cdq     
100053c9  mov     dword ptr [0x10067b10], eax
100053ce  mov     dword ptr [0x10067b14], edx
100053d4  mov     eax, dword ptr [edi + 0x58]
100053d7  mov     ecx, dword ptr [eax + 0x18]
100053da  mov     dword ptr [0x1014e4c4], ecx
100053e0  mov     edx, dword ptr [edi + 0x18]
100053e3  mov     dword ptr [0x1014e5a0], edx
100053e9  mov     dword ptr [0x1014e4f0], 0
100053f3  test    dword ptr [edi + 0x14], 0x10000
100053fa  je      0x10005474
100053fc  mov     eax, dword ptr [edi + 0x5c]
100053ff  test    eax, eax
10005401  je      0x10005468
10005403  mov     eax, dword ptr [eax + 0x18]
10005406  mov     dword ptr [0x1014e57c], eax
1000540b  mov     ecx, dword ptr [edi + 0x5c]
1000540e  mov     edx, dword ptr [ecx + 0x58]
10005411  mov     eax, dword ptr [edx + 0x18]
10005414  mov     dword ptr [0x1014e4d4], eax
10005419  mov     al, byte ptr [esp + 0x8c]
10005420  test    al, 4
10005422  je      0x10005446
10005424  test    al, 8
10005426  je      0x10005437
10005428  mov     dword ptr [0x10067980], 0x10021742   ; sub_10021742
10005432  jmp     0x100054f3
10005437  mov     dword ptr [0x10067980], 0x10021af0   ; sub_10021af0
10005441  jmp     0x100054f3
10005446  test    al, 8
10005448  je      0x10005459
1000544a  mov     dword ptr [0x10067980], 0x10021cf0   ; sub_10021cf0
10005454  jmp     0x100054f3
10005459  mov     dword ptr [0x10067980], 0x100218eb   ; sub_100218eb
10005463  jmp     0x100054f3
10005468  mov     dword ptr [0x10067980], 0x10026a9b   ; sub_10026a9b
10005472  jmp     0x100054f3
10005474  mov     al, byte ptr [esp + 0x8c]
1000547b  test    al, 4
1000547d  je      0x100054bb
1000547f  test    al, 8
10005481  je      0x1000549f
10005483  test    esi, esi
10005485  je      0x10005493
10005487  mov     dword ptr [0x10067980], 0x10022252   ; sub_10022252
10005491  jmp     0x100054f3
10005493  mov     dword ptr [0x10067980], 0x100215dc   ; sub_100215dc
1000549d  jmp     0x100054f3
1000549f  test    esi, esi
100054a1  je      0x100054af
100054a3  mov     dword ptr [0x10067980], 0x10022a63   ; sub_10022a63
100054ad  jmp     0x100054f3
100054af  mov     dword ptr [0x10067980], 0x1002270e   ; sub_1002270e
100054b9  jmp     0x100054f3
100054bb  test    al, 8
100054bd  je      0x100054db
100054bf  test    esi, esi
100054c1  je      0x100054cf
100054c3  mov     dword ptr [0x10067980], 0x10022c14   ; sub_10022c14
100054cd  jmp     0x100054f3
100054cf  mov     dword ptr [0x10067980], 0x10022568   ; sub_10022568
100054d9  jmp     0x100054f3
100054db  test    esi, esi
100054dd  mov     dword ptr [0x10067980], 0x100228b2   ; sub_100228b2
100054e7  jne     0x100054f3
100054e9  mov     dword ptr [0x10067980], 0x100223bf   ; sub_100223bf
100054f3  cmp     ebx, 3
100054f6  jne     0x10005533
100054f8  mov     ecx, 9
100054fd  mov     esi, ebp
100054ff  lea     edi, [esp + 0x60]
10005503  rep movsddword ptr es:[edi], dword ptr [esi]
10005505  lea     esi, [ebp + 0x24]
10005508  mov     ecx, 9
1000550d  lea     edi, [esp + 0x3c]
10005511  rep movsddword ptr es:[edi], dword ptr [esi]
10005513  lea     esi, [ebp + 0x48]
10005516  mov     ecx, 9
1000551b  lea     edi, [esp + 0x18]
1000551f  rep movsddword ptr es:[edi], dword ptr [esi]
10005521  lea     ecx, [esp + 0x18]
10005525  push    ecx
10005526  call    0x10004dd0   ; sub_10004dd0
1000552b  add     esp, 4
1000552e  jmp     0x100058b0
10005533  add     ebx, -2
10005536  test    ebx, ebx
10005538  jle     0x100058b0
1000553e  add     ebp, 0x48
10005541  mov     esi, dword ptr [esp + 0x14]
10005545  mov     ecx, 9
1000554a  lea     edi, [esp + 0x18]
1000554e  lea     edx, [esp + 0x18]
10005552  rep movsddword ptr es:[edi], dword ptr [esi]
10005554  lea     esi, [ebp - 0x24]
10005557  mov     ecx, 9
1000555c  lea     edi, [esp + 0x3c]
10005560  push    edx
10005561  rep movsddword ptr es:[edi], dword ptr [esi]
10005563  mov     ecx, 9
10005568  mov     esi, ebp
1000556a  lea     edi, [esp + 0x64]
1000556e  rep movsddword ptr es:[edi], dword ptr [esi]
10005570  call    0x10004dd0   ; sub_10004dd0
10005575  add     esp, 4
10005578  add     ebp, 0x24
1000557b  dec     ebx
1000557c  jne     0x10005541
1000557e  jmp     0x100058b0
10005583  cmp     eax, 2
10005586  mov     ecx, 1
1000558b  jle     0x100055a1
1000558d  inc     ecx
1000558e  mov     ebx, 1
10005593  shl     ebx, cl
10005595  cmp     ebx, eax
10005597  jl      0x1000558d
10005599  mov     ebx, dword ptr [esp + 0x10]
1000559d  mov     ebp, dword ptr [esp + 0x14]
100055a1  shl     edx, cl
100055a3  mov     eax, 0x10
100055a8  sub     eax, ecx
100055aa  mov     dword ptr [0x1014e5b4], eax
100055af  mov     eax, dword ptr [0x10085178]
100055b4  mov     dword ptr [0x1014e564], edx
100055ba  mov     ecx, dword ptr [edi + 0x18]
100055bd  shr     ecx, 1
100055bf  mov     dword ptr [0x1014e56c], ecx
100055c5  mov     dword ptr [0x1014e4f0], 0
100055cf  cmp     eax, 0x3e0
100055d4  mov     eax, dword ptr [edi + 0x5c]
100055d7  jne     0x100056bb
100055dd  test    eax, eax
100055df  je      0x10005620
100055e1  mov     al, byte ptr [esp + 0x8c]
100055e8  mov     dword ptr [0x1014e4f0], 1
100055f2  test    al, 4
100055f4  je      0x10005609
100055f6  test    al, 8
100055f8  je      0x10005655
100055fa  mov     dword ptr [0x10067a00], 0x10008110   ; sub_10008110
10005604  jmp     0x10005785
10005609  test    al, 8
1000560b  je      0x1000569d
10005611  mov     dword ptr [0x10067a00], 0x10009570   ; sub_10009570
1000561b  jmp     0x10005785
10005620  mov     al, byte ptr [esp + 0x8c]
10005627  test    al, 4
10005629  je      0x10005673
1000562b  test    al, 8
1000562d  je      0x10005651
1000562f  test    esi, esi
10005631  je      0x10005642
10005633  mov     dword ptr [0x10067a00], 0x10008110   ; sub_10008110
1000563d  jmp     0x10005785
10005642  mov     dword ptr [0x10067a00], 0x10007d70   ; sub_10007d70
1000564c  jmp     0x10005785
10005651  test    esi, esi
10005653  je      0x10005664
10005655  mov     dword ptr [0x10067a00], 0x100099b0   ; sub_100099b0
1000565f  jmp     0x10005785
10005664  mov     dword ptr [0x10067a00], 0x10008d10   ; sub_10008d10
1000566e  jmp     0x10005785
10005673  test    al, 8
10005675  je      0x10005699
10005677  test    esi, esi
10005679  je      0x1000568a
1000567b  mov     dword ptr [0x10067a00], 0x10009570   ; sub_10009570
10005685  jmp     0x10005785
1000568a  mov     dword ptr [0x10067a00], 0x100088f0   ; sub_100088f0
10005694  jmp     0x10005785
10005699  test    esi, esi
1000569b  je      0x100056ac
1000569d  mov     dword ptr [0x10067a00], 0x10009130   ; sub_10009130
100056a7  jmp     0x10005785
100056ac  mov     dword ptr [0x10067a00], 0x100084d0   ; sub_100084d0
100056b6  jmp     0x10005785
100056bb  test    eax, eax
100056bd  je      0x10005706
100056bf  mov     al, byte ptr [esp + 0x8c]
100056c6  mov     dword ptr [0x1014e4f0], 1
100056d0  test    al, 4
100056d2  je      0x100056e7
100056d4  test    al, 8
100056d6  je      0x10005735
100056d8  mov     dword ptr [0x10067a00], 0x10010390   ; sub_10010390
100056e2  jmp     0x10005785
100056e7  test    al, 8
100056e9  je      0x100056fa
100056eb  mov     dword ptr [0x10067a00], 0x100117f0   ; sub_100117f0
100056f5  jmp     0x10005785
100056fa  mov     dword ptr [0x10067a00], 0x100113b0   ; sub_100113b0
10005704  jmp     0x10005785
10005706  mov     al, byte ptr [esp + 0x8c]
1000570d  test    al, 4
1000570f  je      0x1000574d
10005711  test    al, 8
10005713  je      0x10005731
10005715  test    esi, esi
10005717  je      0x10005725
10005719  mov     dword ptr [0x10067a00], 0x10010390   ; sub_10010390
10005723  jmp     0x10005785
10005725  mov     dword ptr [0x10067a00], 0x1000fff0   ; sub_1000fff0
1000572f  jmp     0x10005785
10005731  test    esi, esi
10005733  je      0x10005741
10005735  mov     dword ptr [0x10067a00], 0x10011c30   ; sub_10011c30
1000573f  jmp     0x10005785
10005741  mov     dword ptr [0x10067a00], 0x10010f90   ; sub_10010f90
1000574b  jmp     0x10005785
1000574d  test    al, 8
1000574f  je      0x1000576d
10005751  test    esi, esi
10005753  je      0x10005761
10005755  mov     dword ptr [0x10067a00], 0x100117f0   ; sub_100117f0
1000575f  jmp     0x10005785
10005761  mov     dword ptr [0x10067a00], 0x10010b70   ; sub_10010b70
1000576b  jmp     0x10005785
1000576d  test    esi, esi
1000576f  mov     dword ptr [0x10067a00], 0x100113b0   ; sub_100113b0
10005779  jne     0x10005785
1000577b  mov     dword ptr [0x10067a00], 0x10010750   ; sub_10010750
10005785  cmp     ebx, 3
10005788  jne     0x10005815
1000578e  fild    dword ptr [0x1014e5ac]
10005794  mov     ecx, 9
10005799  mov     esi, ebp
1000579b  lea     edi, [esp + 0x18]
1000579f  lea     edx, [esp + 0x18]
100057a3  rep movsddword ptr es:[edi], dword ptr [esi]
100057a5  fld     st(0)
100057a7  lea     esi, [ebp + 0x24]
100057aa  mov     ecx, 9
100057af  lea     edi, [esp + 0x3c]
100057b3  push    edx
100057b4  rep movsddword ptr es:[edi], dword ptr [esi]
100057b6  lea     esi, [ebp + 0x48]
100057b9  mov     ecx, 9
100057be  lea     edi, [esp + 0x64]
100057c2  rep movsddword ptr es:[edi], dword ptr [esi]
100057c4  fmul    dword ptr [esp + 0x28]
100057c8  fstp    dword ptr [esp + 0x28]
100057cc  fild    dword ptr [0x1014e5b0]
100057d2  fst     dword ptr [esp + 0x14]
100057d6  fmul    dword ptr [esp + 0x2c]
100057da  fstp    dword ptr [esp + 0x2c]
100057de  fld     st(0)
100057e0  fmul    dword ptr [esp + 0x4c]
100057e4  fstp    dword ptr [esp + 0x4c]
100057e8  fld     dword ptr [esp + 0x14]
100057ec  fmul    dword ptr [esp + 0x50]
100057f0  fstp    dword ptr [esp + 0x50]
100057f4  fmul    dword ptr [esp + 0x70]
100057f8  fstp    dword ptr [esp + 0x70]
100057fc  fld     dword ptr [esp + 0x14]
10005800  fmul    dword ptr [esp + 0x74]
10005804  fstp    dword ptr [esp + 0x74]
10005808  call    0x10005070   ; sub_10005070
1000580d  add     esp, 4
10005810  jmp     0x100058b0
10005815  add     ebx, -2
10005818  test    ebx, ebx
1000581a  jle     0x100058b0
10005820  add     ebp, 0x48
10005823  mov     esi, dword ptr [esp + 0x14]
10005827  mov     ecx, 9
1000582c  fild    dword ptr [0x1014e5ac]
10005832  lea     edi, [esp + 0x18]
10005836  lea     eax, [esp + 0x18]
1000583a  rep movsddword ptr es:[edi], dword ptr [esi]
1000583c  fld     st(0)
1000583e  lea     esi, [ebp - 0x24]
10005841  mov     ecx, 9
10005846  lea     edi, [esp + 0x3c]
1000584a  push    eax
1000584b  rep movsddword ptr es:[edi], dword ptr [esi]
1000584d  mov     ecx, 9
10005852  mov     esi, ebp
10005854  lea     edi, [esp + 0x64]
10005858  rep movsddword ptr es:[edi], dword ptr [esi]
1000585a  fmul    dword ptr [esp + 0x28]
1000585e  fstp    dword ptr [esp + 0x28]
10005862  fild    dword ptr [0x1014e5b0]
10005868  fst     dword ptr [esp + 0x14]
1000586c  fmul    dword ptr [esp + 0x2c]
10005870  fstp    dword ptr [esp + 0x2c]
10005874  fld     st(0)
10005876  fmul    dword ptr [esp + 0x4c]
1000587a  fstp    dword ptr [esp + 0x4c]
1000587e  fld     dword ptr [esp + 0x14]
10005882  fmul    dword ptr [esp + 0x50]
10005886  fstp    dword ptr [esp + 0x50]
1000588a  fmul    dword ptr [esp + 0x70]
1000588e  fstp    dword ptr [esp + 0x70]
10005892  fld     dword ptr [esp + 0x14]
10005896  fmul    dword ptr [esp + 0x74]
1000589a  fstp    dword ptr [esp + 0x74]
1000589e  call    0x10005070   ; sub_10005070
100058a3  add     esp, 4
100058a6  add     ebp, 0x24
100058a9  dec     ebx
100058aa  jne     0x10005823
100058b0  mov     dword ptr [0x1014e4f0], 0
100058ba  pop     edi
100058bb  pop     esi
100058bc  pop     ebp
100058bd  mov     eax, 1
100058c2  pop     ebx
100058c3  add     esp, 0x74
100058c6  ret     8

; ---- DRV_DrawDecal  0x100058d0, 874 bytes
100058d0  push    ebp
100058d1  mov     ebp, esp
100058d3  push    ecx
100058d4  mov     eax, dword ptr [0x1002c030]
100058d9  push    ebx
100058da  push    esi
100058db  push    edi
100058dc  test    eax, eax
100058de  je      0x10005c2c
100058e4  mov     edi, dword ptr [ecx + 4]
100058e7  mov     ebx, dword ptr [0x100851f0]
100058ed  mov     dword ptr [0x100679c4], edi
100058f3  mov     eax, dword ptr [ecx + 8]
100058f6  mov     dword ptr [0x10067988], eax
100058fb  mov     esi, dword ptr [ecx + 4]
100058fe  mov     dword ptr [0x10067978], esi
10005904  mov     eax, dword ptr [ecx + 8]
10005907  test    ebx, ebx
10005909  mov     dword ptr [0x100679d8], eax
1000590e  je      0x10005ab6
10005914  mov     ebx, dword ptr [ecx + 0x18]
10005917  mov     dword ptr [0x1006797c], ebx
1000591d  mov     ecx, dword ptr [ecx + 0x58]
10005920  test    ecx, ecx
10005922  jne     0x1000592f
10005924  xor     eax, eax
10005926  pop     edi
10005927  pop     esi
10005928  pop     ebx
10005929  mov     esp, ebp
1000592b  pop     ebp
1000592c  ret     8
1000592f  mov     ecx, dword ptr [ecx + 0x18]
10005932  test    edx, edx
10005934  mov     dword ptr [ebp - 4], ecx
10005937  je      0x10005967
10005939  mov     eax, dword ptr [edx + 4]
1000593c  mov     ecx, dword ptr [edx]
1000593e  imul    eax, esi
10005941  mov     ebx, dword ptr [0x1006797c]
10005947  add     eax, ecx
10005949  add     ebx, eax
1000594b  mov     dword ptr [0x1006797c], ebx
10005951  mov     eax, dword ptr [edx + 0xc]
10005954  sub     eax, dword ptr [edx + 4]
10005957  mov     dword ptr [0x100679d8], eax
1000595c  mov     esi, dword ptr [edx + 8]
1000595f  sub     esi, dword ptr [edx]
10005961  mov     dword ptr [0x10067978], esi
10005967  mov     ebx, dword ptr [ebp + 8]
1000596a  test    ebx, ebx
1000596c  jge     0x10005991
1000596e  add     esi, ebx
10005970  test    esi, esi
10005972  jle     0x10005c2c
10005978  mov     ecx, dword ptr [0x1006797c]
1000597e  mov     dword ptr [0x10067978], esi
10005984  sub     ecx, ebx
10005986  xor     ebx, ebx
10005988  mov     dword ptr [0x1006797c], ecx
1000598e  mov     dword ptr [ebp + 8], ebx
10005991  mov     ecx, dword ptr [ebp + 0xc]
10005994  test    ecx, ecx
10005996  jge     0x100059ba
10005998  add     eax, ecx
1000599a  test    eax, eax
1000599c  jle     0x10005c2c
100059a2  imul    edi, ecx
100059a5  mov     ecx, dword ptr [0x1006797c]
100059ab  mov     dword ptr [0x100679d8], eax
100059b0  sub     ecx, edi
100059b2  mov     dword ptr [0x1006797c], ecx
100059b8  xor     ecx, ecx
100059ba  mov     edx, dword ptr [0x10085158]
100059c0  cmp     ebx, edx
100059c2  jge     0x10005c2c
100059c8  cmp     ecx, dword ptr [0x1008515c]
100059ce  jge     0x10005c2c
100059d4  lea     edi, [esi + ebx]
100059d7  lea     ebx, [edx - 1]
100059da  cmp     edi, ebx
100059dc  jl      0x100059ec
100059de  mov     ebx, dword ptr [ebp + 8]
100059e1  mov     esi, edx
100059e3  sub     esi, ebx
100059e5  dec     esi
100059e6  mov     dword ptr [0x10067978], esi
100059ec  mov     ebx, dword ptr [0x1008515c]
100059f2  lea     edi, [eax + ecx]
100059f5  dec     ebx
100059f6  cmp     edi, ebx
100059f8  jl      0x10005a07
100059fa  mov     eax, dword ptr [0x1008515c]
100059ff  sub     eax, ecx
10005a01  dec     eax
10005a02  mov     dword ptr [0x100679d8], eax
10005a07  test    esi, esi
10005a09  jle     0x10005c2c
10005a0f  test    eax, eax
10005a11  jle     0x10005c2c
10005a17  imul    edx, ecx
10005a1a  mov     eax, dword ptr [ebp + 8]
10005a1d  mov     ecx, dword ptr [0x10085154]
10005a23  add     edx, eax
10005a25  lea     edx, [ecx + edx*4]
10005a28  mov     dword ptr [0x1014e5c0], edx
10005a2e  push    ecx
10005a2f  push    esi
10005a30  push    edi
10005a31  push    ebp
10005a32  mov     ebx, dword ptr [ebp - 4]
10005a35  mov     ebp, dword ptr [0x1014e5c0]
10005a3b  mov     edi, dword ptr [0x1006797c]
10005a41  mov     ecx, dword ptr [0x10067978]
10005a47  mov     edx, dword ptr [0x10085160]
10005a4d  shl     ecx, 2
10005a50  sub     edx, ecx
10005a52  mov     dword ptr [0x100679b4], edx
10005a58  mov     edx, dword ptr [0x100679c4]
10005a5e  mov     ecx, dword ptr [0x100679d8]
10005a64  sub     edx, dword ptr [0x10067978]
10005a6a  mov     dword ptr [0x100679c0], edx
10005a70  push    ecx
10005a71  mov     ecx, dword ptr [0x10067978]
10005a77  lea     ebp, [ebp + ecx*4]
10005a7b  add     edi, ecx
10005a7d  neg     ecx
10005a7f  xor     eax, eax
10005a81  mov     al, byte ptr [edi + ecx]
10005a84  cmp     al, 0xff
10005a86  je      0x10005a8f
10005a88  mov     eax, dword ptr [ebx + eax*4]
10005a8b  mov     dword ptr [ebp + ecx*4], eax
10005a8f  inc     ecx
10005a90  jne     0x10005a7f
10005a92  add     ebp, dword ptr [0x100679b4]
10005a98  add     edi, dword ptr [0x100679c0]
10005a9e  pop     ecx
10005a9f  sub     ecx, 1
10005aa2  jne     0x10005a70
10005aa4  pop     ebp
10005aa5  pop     edi
10005aa6  pop     esi
10005aa7  pop     ecx
10005aa8  mov     eax, 1
10005aad  pop     edi
10005aae  pop     esi
10005aaf  pop     ebx
10005ab0  mov     esp, ebp
10005ab2  pop     ebp
10005ab3  ret     8
10005ab6  mov     ecx, dword ptr [ecx + 0x18]
10005ab9  test    edx, edx
10005abb  mov     dword ptr [0x100679cc], ecx
10005ac1  je      0x10005aec
10005ac3  mov     eax, dword ptr [edx + 4]
10005ac6  mov     ebx, dword ptr [edx]
10005ac8  imul    eax, esi
10005acb  add     eax, ebx
10005acd  lea     ecx, [ecx + eax*2]
10005ad0  mov     dword ptr [0x100679cc], ecx
10005ad6  mov     eax, dword ptr [edx + 0xc]
10005ad9  sub     eax, dword ptr [edx + 4]
10005adc  mov     dword ptr [0x100679d8], eax
10005ae1  mov     esi, dword ptr [edx + 8]
10005ae4  sub     esi, dword ptr [edx]
10005ae6  mov     dword ptr [0x10067978], esi
10005aec  mov     ebx, dword ptr [ebp + 8]
10005aef  test    ebx, ebx
10005af1  jge     0x10005b13
10005af3  add     esi, ebx
10005af5  test    esi, esi
10005af7  jle     0x10005c2c
10005afd  neg     ebx
10005aff  mov     dword ptr [0x10067978], esi
10005b05  lea     ecx, [ecx + ebx*2]
10005b08  xor     ebx, ebx
10005b0a  mov     dword ptr [0x100679cc], ecx
10005b10  mov     dword ptr [ebp + 8], ebx
10005b13  mov     edx, dword ptr [ebp + 0xc]
10005b16  test    edx, edx
10005b18  jge     0x10005b39
10005b1a  add     eax, edx
10005b1c  test    eax, eax
10005b1e  jle     0x10005c2c
10005b24  imul    edi, edx
10005b27  neg     edi
10005b29  mov     dword ptr [0x100679d8], eax
10005b2e  xor     edx, edx
10005b30  lea     ecx, [ecx + edi*2]
10005b33  mov     dword ptr [0x100679cc], ecx
10005b39  mov     ecx, dword ptr [0x10085158]
10005b3f  cmp     ebx, ecx
10005b41  jge     0x10005c2c
10005b47  cmp     edx, dword ptr [0x1008515c]
10005b4d  jge     0x10005c2c
10005b53  lea     edi, [esi + ebx]
10005b56  lea     ebx, [ecx - 1]
10005b59  cmp     edi, ebx
10005b5b  jl      0x10005b69
10005b5d  sub     ecx, dword ptr [ebp + 8]
10005b60  dec     ecx
10005b61  mov     esi, ecx
10005b63  mov     dword ptr [0x10067978], esi
10005b69  mov     ecx, dword ptr [0x1008515c]
10005b6f  lea     edi, [eax + edx]
10005b72  lea     ebx, [ecx - 1]
10005b75  cmp     edi, ebx
10005b77  jl      0x10005b83
10005b79  sub     ecx, edx
10005b7b  dec     ecx
10005b7c  mov     eax, ecx
10005b7e  mov     dword ptr [0x100679d8], eax
10005b83  test    esi, esi
10005b85  jle     0x10005c2c
10005b8b  test    eax, eax
10005b8d  jle     0x10005c2c
10005b93  mov     eax, dword ptr [0x10085160]
10005b98  mov     ecx, dword ptr [ebp + 8]
10005b9b  sar     eax, 1
10005b9d  imul    eax, edx
10005ba0  add     eax, ecx
10005ba2  mov     ecx, dword ptr [0x10085154]
10005ba8  lea     edx, [ecx + eax*2]
10005bab  mov     dword ptr [0x1014e4c8], edx
10005bb1  push    ecx
10005bb2  push    esi
10005bb3  push    edi
10005bb4  push    ebp
10005bb5  mov     ebp, dword ptr [0x1014e4c8]
10005bbb  mov     edi, dword ptr [0x100679cc]
10005bc1  mov     ecx, dword ptr [0x10067978]
10005bc7  mov     edx, dword ptr [0x10085160]
10005bcd  sub     edx, ecx
10005bcf  sub     edx, ecx
10005bd1  mov     dword ptr [0x100679b4], edx
10005bd7  mov     edx, dword ptr [0x100679c4]
10005bdd  add     edx, dword ptr [0x100679c4]
10005be3  sub     edx, ecx
10005be5  sub     edx, ecx
10005be7  mov     dword ptr [0x100679c0], edx
10005bed  mov     ecx, dword ptr [0x100679d8]
10005bf3  push    ecx
10005bf4  mov     ecx, dword ptr [0x10067978]
10005bfa  shl     ecx, 1
10005bfc  add     ebp, ecx
10005bfe  add     edi, ecx
10005c00  neg     ecx
10005c02  mov     ax, word ptr [edi + ecx]
10005c06  cmp     ax, 1
10005c0a  je      0x10005c11
10005c0c  mov     word ptr [ebp + ecx], ax
10005c11  add     ecx, 2
10005c14  jne     0x10005c02
10005c16  add     ebp, dword ptr [0x100679b4]
10005c1c  add     edi, dword ptr [0x100679c0]
10005c22  pop     ecx
10005c23  sub     ecx, 1
10005c26  jne     0x10005bf3
10005c28  pop     ebp
10005c29  pop     edi
10005c2a  pop     esi
10005c2b  pop     ecx
10005c2c  pop     edi
10005c2d  pop     esi
10005c2e  mov     eax, 1
10005c33  pop     ebx
10005c34  mov     esp, ebp
10005c36  pop     ebp
10005c37  ret     8

; ---- sub_10005c40  0x10005c40, 38 bytes
10005c40  mov     eax, dword ptr [esp + 4]
10005c44  push    edi
10005c45  mov     edi, dword ptr [0x1014e4f8]
10005c4b  mov     ecx, dword ptr [eax + 0xc]
10005c4e  imul    ecx, dword ptr [eax + 8]
10005c52  shl     ecx, 1
10005c54  mov     edx, ecx
10005c56  xor     eax, eax
10005c58  shr     ecx, 2
10005c5b  rep stosddword ptr es:[edi], eax
10005c5d  mov     ecx, edx
10005c5f  and     ecx, 3
10005c62  rep stosbbyte ptr es:[edi], al
10005c64  pop     edi
10005c65  ret     

; ---- SOFT_RenderInit  0x10005c70, 56 bytes
10005c70  mov     eax, dword ptr [0x1008515c]
10005c75  imul    eax, dword ptr [0x10085158]
10005c7c  shl     eax, 1
10005c7e  push    eax
10005c7f  call    0x100183aa   ; _malloc
10005c84  add     esp, 4
10005c87  mov     dword ptr [0x1014e4f8], eax
10005c8c  test    eax, eax
10005c8e  jne     0x10005ca2
10005c90  push    0x1002e328   ; 'SOFT_RenderInit:  Not enough memory for ZBuffer.'
10005c95  push    5
10005c97  call    0x100063c0   ; SetLastDrvError
10005c9c  add     esp, 8
10005c9f  xor     eax, eax
10005ca1  ret     
10005ca2  mov     eax, 1
10005ca7  ret     

; ---- ZBuffer_Free  0x10005cb0, 34 bytes
10005cb0  mov     eax, dword ptr [0x1014e4f8]
10005cb5  test    eax, eax
10005cb7  je      0x10005ccc
10005cb9  push    eax
10005cba  call    0x10018362   ; sub_10018362
10005cbf  add     esp, 4
10005cc2  mov     dword ptr [0x1014e4f8], 0
10005ccc  mov     eax, 1
10005cd1  ret     

; ---- sub_10005ce0  0x10005ce0, 31 bytes
10005ce0  wait    
10005ce1  fnstcw  word ptr [0x1014e430]
10005ce7  mov     ax, word ptr [0x1014e430]
10005ced  and     eax, 0xfffffcff
10005cf2  mov     word ptr [0x1014e432], ax
10005cf8  fldcw   word ptr [0x1014e432]
10005cfe  ret     

; ---- sub_10005d00  0x10005d00, 7 bytes
10005d00  fldcw   word ptr [0x1014e430]
10005d06  ret     

; ---- DRV_BeginScene  0x10005d10, 346 bytes
10005d10  push    ecx
10005d11  mov     eax, dword ptr [0x100851f0]
10005d16  push    ebx
10005d17  push    esi
10005d18  xor     esi, esi
10005d1a  push    edi
10005d1b  cmp     eax, esi
10005d1d  mov     edi, edx
10005d1f  mov     ebx, ecx
10005d21  je      0x10005d28
10005d23  call    0x10005ce0   ; sub_10005ce0
10005d28  cmp     dword ptr [0x10067b28], esi
10005d2e  je      0x10005d48
10005d30  push    0x1002e37c   ; 'Still in some other render mode.'
10005d35  push    7
10005d37  call    0x100063c0   ; SetLastDrvError
10005d3c  add     esp, 8
10005d3f  xor     eax, eax
10005d41  pop     edi
10005d42  pop     esi
10005d43  pop     ebx
10005d44  pop     ecx
10005d45  ret     4
10005d48  mov     eax, dword ptr [0x10085158]
10005d4d  mov     ecx, dword ptr [0x1008515c]
10005d53  dec     eax
10005d54  dec     ecx
10005d55  mov     dword ptr [0x1014e428], eax
10005d5a  mov     eax, dword ptr [0x10067934]
10005d5f  cmp     eax, esi
10005d61  mov     dword ptr [0x1014e424], esi
10005d67  mov     dword ptr [0x1014e420], esi
10005d6d  mov     dword ptr [0x1014e42c], ecx
10005d73  jne     0x10005dd3
10005d75  mov     edx, dword ptr [0x10067b2c]
10005d7b  mov     eax, dword ptr [edx + 0xc]
10005d7e  test    ah, 2
10005d81  je      0x10005dd3
10005d83  fild    dword ptr [0x10085158]
10005d89  mov     dword ptr [0x1014e440], esi
10005d8f  fdivr   dword ptr [0x1002a258]
10005d95  fild    dword ptr [0x1008515c]
10005d9b  fdivr   dword ptr [0x1002a254]
10005da1  fstp    dword ptr [esp + 0xc]
10005da5  fild    dword ptr [0x1014e428]
10005dab  fmul    st(1)
10005dad  call    0x10018488   ; __ftol
10005db2  fstp    st(0)
10005db4  fild    dword ptr [0x1014e42c]
10005dba  mov     dword ptr [0x1014e448], eax
10005dbf  fmul    dword ptr [esp + 0xc]
10005dc3  call    0x10018488   ; __ftol
10005dc8  mov     dword ptr [0x1014e44c], eax
10005dcd  mov     dword ptr [0x1014e444], esi
10005dd3  cmp     edi, esi
10005dd5  mov     dword ptr [0x1014e580], esi
10005ddb  je      0x10005dea
10005ddd  push    0x10085150
10005de2  call    0x10005c40   ; sub_10005c40
10005de7  add     esp, 4
10005dea  cmp     ebx, esi
10005dec  je      0x10005e0d
10005dee  cmp     dword ptr [0x10067934], esi
10005df4  je      0x10005e00
10005df6  push    esi
10005df7  push    1
10005df9  call    0x10007b70   ; sub_10007b70
10005dfe  jmp     0x10005e0d
10005e00  push    0x10085150
10005e05  call    0x10002660   ; sub_10002660
10005e0a  add     esp, 4
10005e0d  cmp     dword ptr [0x10067934], esi
10005e13  je      0x10005e32
10005e15  push    0x10085160
10005e1a  push    0x10085154
10005e1f  push    1
10005e21  call    0x10007b90   ; sub_10007b90
10005e26  pop     edi
10005e27  pop     esi
10005e28  mov     eax, 1
10005e2d  pop     ebx
10005e2e  pop     ecx
10005e2f  ret     4
10005e32  push    0x1014e420
10005e37  push    0x10085150
10005e3c  call    0x100011a0   ; LockDDrawBackBuffer
10005e41  add     esp, 8
10005e44  test    eax, eax
10005e46  jne     0x10005e26
10005e48  push    0x1002e368   ; 'World rect invalid.'
10005e4d  push    1
10005e4f  call    0x100063c0   ; SetLastDrvError
10005e54  push    0x1002e35c   ; 'softdrv.log'
10005e59  call    0x100068e0   ; Log_WriteTimestamp
10005e5e  add     esp, 0xc
10005e61  xor     eax, eax
10005e63  pop     edi
10005e64  pop     esi
10005e65  pop     ebx
10005e66  pop     ecx
10005e67  ret     4

; ---- DRV_EndScene  0x10005e70, 121 bytes
10005e70  mov     eax, dword ptr [0x10067b28]
10005e75  test    eax, eax
10005e77  je      0x10005e8b
10005e79  push    0x1002e37c   ; 'Still in some other render mode.'
10005e7e  push    7
10005e80  call    0x100063c0   ; SetLastDrvError
10005e85  add     esp, 8
10005e88  xor     eax, eax
10005e8a  ret     
10005e8b  mov     eax, dword ptr [0x10067934]
10005e90  test    eax, eax
10005e92  je      0x10005ea9
10005e94  push    0
10005e96  push    1
10005e98  call    0x10007bc0   ; sub_10007bc0
10005e9d  call    0x10007670   ; sub_10007670
10005ea2  call    0x10007ae0   ; sub_10007ae0
10005ea7  jmp     0x10005ed5
10005ea9  push    0x1014e420
10005eae  push    0x10085150
10005eb3  call    0x10001310   ; UnlockDDrawBackBuffer
10005eb8  mov     eax, dword ptr [0x10067b2c]
10005ebd  push    0x1014e440
10005ec2  push    0x1014e420
10005ec7  push    eax
10005ec8  push    0x10085150
10005ecd  call    0x100013b0   ; RefreshDDraw
10005ed2  add     esp, 0x18
10005ed5  mov     eax, dword ptr [0x100851f0]
10005eda  test    eax, eax
10005edc  je      0x10005ee3
10005ede  call    0x10005d00   ; sub_10005d00
10005ee3  mov     eax, 1
10005ee8  ret     

; ---- DRV_BeginWorld  0x10005ef0, 62 bytes
10005ef0  mov     eax, dword ptr [0x10067b28]
10005ef5  test    eax, eax
10005ef7  je      0x10005f10
10005ef9  cmp     eax, 1
10005efc  je      0x10005f10
10005efe  push    0x1002e37c   ; 'Still in some other render mode.'
10005f03  push    7
10005f05  call    0x100063c0   ; SetLastDrvError
10005f0a  add     esp, 8
10005f0d  xor     eax, eax
10005f0f  ret     
10005f10  mov     eax, dword ptr [0x1008515c]
10005f15  push    eax
10005f16  call    0x10006f10   ; sub_10006f10
10005f1b  add     esp, 4
10005f1e  mov     dword ptr [0x10067b28], 1
10005f28  mov     eax, 1
10005f2d  ret     

; ---- DRV_BeginMeshes  0x10005f30, 67 bytes
10005f30  mov     eax, dword ptr [0x10067b28]
10005f35  test    eax, eax
10005f37  je      0x10005f4b
10005f39  push    0x1002e37c   ; 'Still in some other render mode.'
10005f3e  push    7
10005f40  call    0x100063c0   ; SetLastDrvError
10005f45  add     esp, 8
10005f48  xor     eax, eax
10005f4a  ret     
10005f4b  mov     eax, dword ptr [0x1008515c]
10005f50  push    eax
10005f51  call    0x10006f10   ; sub_10006f10
10005f56  add     esp, 4
10005f59  mov     dword ptr [0x1014e580], 0
10005f63  mov     dword ptr [0x10067b28], 2
10005f6d  mov     eax, 1
10005f72  ret     

; ---- DRV_EndWorldMeshesModels  0x10005f80, 16 bytes
10005f80  mov     dword ptr [0x10067b28], 0
10005f8a  mov     eax, 1
10005f8f  ret     

; ---- DRV_BeginModels  0x10005f90, 67 bytes
10005f90  mov     eax, dword ptr [0x10067b28]
10005f95  test    eax, eax
10005f97  je      0x10005fab
10005f99  push    0x1002e37c   ; 'Still in some other render mode.'
10005f9e  push    7
10005fa0  call    0x100063c0   ; SetLastDrvError
10005fa5  add     esp, 8
10005fa8  xor     eax, eax
10005faa  ret     
10005fab  mov     eax, dword ptr [0x1008515c]
10005fb0  push    eax
10005fb1  call    0x10006f10   ; sub_10006f10
10005fb6  add     esp, 4
10005fb9  mov     dword ptr [0x1014e580], 0
10005fc3  mov     dword ptr [0x10067b28], 3
10005fcd  mov     eax, 1
10005fd2  ret     

; ---- SOFT_DrvInit  0x10005fe0, 144 bytes
10005fe0  push    0x3c
10005fe2  push    0x3ff80000
10005fe7  push    0
10005fe9  mov     dword ptr [0x10085204], 0xcf800000
10005ff3  mov     dword ptr [0x10085200], 0xcf800000
10005ffd  mov     dword ptr [0x10085214], 0x45800000
10006007  mov     dword ptr [0x10085210], 0x45800000
10006011  mov     dword ptr [0x1008520c], 0x47800000
1000601b  mov     dword ptr [0x10085208], 0x47800000
10006025  mov     dword ptr [0x10085218], 0x43000000
1000602f  mov     dword ptr [0x1008521c], 0x43000000
10006039  call    0x100184af   ; sub_100184af
1000603e  fstp    qword ptr [0x1014e5d0]
10006044  push    0x24
10006046  push    0x3ff80000
1000604b  push    0
1000604d  call    0x100184af   ; sub_100184af
10006052  fstp    qword ptr [0x102bc980]
10006058  push    0x28
1000605a  push    0x3ff80000
1000605f  push    0
10006061  call    0x100184af   ; sub_100184af
10006066  fstp    qword ptr [0x102bc950]
1000606c  add     esp, 0x24
1000606f  ret     

; ---- DRV_Init  0x10006070, 619 bytes
10006070  sub     esp, 0x10
10006073  push    esi
10006074  mov     esi, ecx
10006076  push    edi
10006077  mov     eax, dword ptr [esi + 0x200]
1000607d  lea     ecx, [eax + eax*8]
10006080  lea     ecx, [ecx + ecx*8]
10006083  lea     eax, [eax + ecx*2]
10006086  shl     eax, 5
10006089  add     eax, 0x10067b38
1000608e  mov     dword ptr [0x1008514c], eax
10006093  mov     dword ptr [eax + 0x145c], 0x10
1000609d  call    0x100069a0   ; Cpu_Detect
100060a2  or      edi, 0xffffffff
100060a5  push    0
100060a7  mov     dword ptr [esp + 0xc], edi
100060ab  mov     dword ptr [esp + 0x10], edi
100060af  mov     dword ptr [esp + 0x14], edi
100060b3  mov     dword ptr [esp + 0x18], edi
100060b7  call    dword ptr [0x1002a04c]   ; KERNEL32.dll!SetLastError
100060bd  mov     edx, dword ptr [0x1008514c]
100060c3  push    edx
100060c4  call    0x10001bf0   ; DoEnumeration
100060c9  mov     eax, dword ptr [0x1008514c]
100060ce  push    eax
100060cf  call    0x10001d10   ; DoModeEnumeration
100060d4  mov     eax, dword ptr [0x1008514c]
100060d9  mov     ecx, dword ptr [esi + 0x404]
100060df  add     esp, 8
100060e2  cmp     ecx, dword ptr [eax + 0x1454]
100060e8  jne     0x1000620a
100060ee  push    0
100060f0  mov     dword ptr [0x10067934], 1
100060fa  call    0x10007710   ; SAL_Startup
100060ff  test    eax, eax
10006101  jne     0x10006124
10006103  push    0x1002e4ec   ; 'SOFT_DrvInit:  Could not initialize SAL.'
10006108  push    3
1000610a  call    0x100063c0   ; SetLastDrvError
1000610f  push    0x1002e35c   ; 'softdrv.log'
10006114  call    0x100068e0   ; Log_WriteTimestamp
10006119  add     esp, 0xc
1000611c  xor     eax, eax
1000611e  pop     edi
1000611f  pop     esi
10006120  add     esp, 0x10
10006123  ret     
10006124  mov     eax, dword ptr [esi + 0x610]
1000612a  lea     edx, [esp + 8]
1000612e  push    edx
1000612f  push    eax
10006130  call    dword ptr [0x1002a148]   ; USER32.dll!GetClientRect
10006136  test    eax, eax
10006138  je      0x100061ef
1000613e  cmp     dword ptr [esp + 0x10], edi
10006142  je      0x100061ef
10006148  cmp     dword ptr [esp + 0x14], edi
1000614c  je      0x100061ef
10006152  mov     ecx, dword ptr [esi + 0x610]
10006158  push    ecx
10006159  call    0x10007a00   ; sub_10007a00
1000615e  mov     edi, dword ptr [esp + 8]
10006162  mov     esi, dword ptr [esp + 0xc]
10006166  mov     eax, dword ptr [esp + 0x10]
1000616a  mov     ecx, dword ptr [esp + 0x14]
1000616e  mov     edx, dword ptr [0x100851f0]
10006174  sub     eax, edi
10006176  sub     ecx, esi
10006178  push    1
1000617a  test    edx, edx
1000617c  mov     dword ptr [0x10085158], eax
10006181  mov     dword ptr [0x1008515c], ecx
10006187  push    1
10006189  je      0x100061bd
1000618b  push    0x20
1000618d  push    ecx
1000618e  push    eax
1000618f  call    0x10007a20   ; SAL_TrySetDisplayMode
10006194  test    eax, eax
10006196  jne     0x1000629e
1000619c  push    0x1002e4c0   ; 'SOFT_DrvInit:  Could not set display mode.'
100061a1  push    3
100061a3  call    0x100063c0   ; SetLastDrvError
100061a8  push    0x1002e35c   ; 'softdrv.log'
100061ad  call    0x100068e0   ; Log_WriteTimestamp
100061b2  add     esp, 0xc
100061b5  xor     eax, eax
100061b7  pop     edi
100061b8  pop     esi
100061b9  add     esp, 0x10
100061bc  ret     
100061bd  push    0x10
100061bf  push    ecx
100061c0  push    eax
100061c1  call    0x10007a20   ; SAL_TrySetDisplayMode
100061c6  test    eax, eax
100061c8  jne     0x1000629e
100061ce  push    0x1002e4c0   ; 'SOFT_DrvInit:  Could not set display mode.'
100061d3  push    3
100061d5  call    0x100063c0   ; SetLastDrvError
100061da  push    0x1002e35c   ; 'softdrv.log'
100061df  call    0x100068e0   ; Log_WriteTimestamp
100061e4  add     esp, 0xc
100061e7  xor     eax, eax
100061e9  pop     edi
100061ea  pop     esi
100061eb  add     esp, 0x10
100061ee  ret     
100061ef  call    dword ptr [0x1002a034]   ; KERNEL32.dll!GetLastError
100061f5  push    0x1002e35c   ; 'softdrv.log'
100061fa  call    0x100068e0   ; Log_WriteTimestamp
100061ff  add     esp, 4
10006202  xor     eax, eax
10006204  pop     edi
10006205  pop     esi
10006206  add     esp, 0x10
10006209  ret     
1000620a  mov     edx, dword ptr [esi + 0x610]
10006210  push    eax
10006211  push    edx
10006212  call    0x10001af0   ; DoDDrawInit
10006217  add     esp, 8
1000621a  test    eax, eax
1000621c  jne     0x10006233
1000621e  push    0x1002e35c   ; 'softdrv.log'
10006223  call    0x100068e0   ; Log_WriteTimestamp
10006228  add     esp, 4
1000622b  xor     eax, eax
1000622d  pop     edi
1000622e  pop     esi
1000622f  add     esp, 0x10
10006232  ret     
10006233  mov     eax, dword ptr [esi + 0x608]
10006239  mov     edx, dword ptr [0x1008514c]
1000623f  mov     dword ptr [0x10085158], eax
10006244  mov     ecx, dword ptr [esi + 0x60c]
1000624a  mov     dword ptr [0x1008515c], ecx
10006250  mov     eax, dword ptr [esi + 0x404]
10006256  push    edx
10006257  push    eax
10006258  call    0x10001630   ; sub_10001630
1000625d  add     esp, 8
10006260  test    eax, eax
10006262  jne     0x1000626a
10006264  pop     edi
10006265  pop     esi
10006266  add     esp, 0x10
10006269  ret     
1000626a  mov     eax, dword ptr [esi + 0x404]
10006270  lea     ecx, [eax + eax*2]
10006273  mov     eax, dword ptr [0x1008514c]
10006278  mov     edx, dword ptr [eax + ecx*8 + 0x85c]
1000627f  shr     edx, 2
10006282  mov     dword ptr [0x10085160], edx
10006288  mov     esi, dword ptr [esi + 0x404]
1000628e  lea     ecx, [esi + esi*2]
10006291  lea     edx, [eax + ecx*8 + 0x854]
10006298  mov     dword ptr [0x10067b2c], edx
1000629e  call    0x10006f40   ; sub_10006f40
100062a3  test    eax, eax
100062a5  jne     0x100062bc
100062a7  push    0x1002e35c   ; 'softdrv.log'
100062ac  call    0x100068e0   ; Log_WriteTimestamp
100062b1  add     esp, 4
100062b4  xor     eax, eax
100062b6  pop     edi
100062b7  pop     esi
100062b8  add     esp, 0x10
100062bb  ret     
100062bc  push    0x1002e4a4   ; 'SOFT_DrvInit:  No error.'
100062c1  push    0
100062c3  call    0x100063c0   ; SetLastDrvError
100062c8  add     esp, 8
100062cb  call    0x10005fe0   ; SOFT_DrvInit
100062d0  pop     edi
100062d1  mov     eax, 1
100062d6  pop     esi
100062d7  add     esp, 0x10
100062da  ret     

; ---- DRV_Shutdown  0x100062e0, 71 bytes
100062e0  call    0x10006fc0   ; sub_10006fc0
100062e5  mov     eax, dword ptr [0x10067934]
100062ea  test    eax, eax
100062ec  je      0x10006306
100062ee  call    0x10007860   ; SAL_Shutdown
100062f3  push    0x1002e35c   ; 'softdrv.log'
100062f8  call    0x100068e0   ; Log_WriteTimestamp
100062fd  add     esp, 4
10006300  mov     eax, 1
10006305  ret     
10006306  mov     eax, dword ptr [0x1008514c]
1000630b  push    eax
1000630c  call    0x10001080   ; DDraw_Shutdown
10006311  add     esp, 4
10006314  push    0x1002e35c   ; 'softdrv.log'
10006319  call    0x100068e0   ; Log_WriteTimestamp
1000631e  add     esp, 4
10006321  mov     eax, 1
10006326  ret     

; ---- DRV_SetGamma  0x10006330, 8 bytes
10006330  mov     eax, 1
10006335  ret     4

; ---- DRV_GetGamma  0x10006340, 12 bytes
10006340  mov     dword ptr [ecx], 0x3f800000
10006346  mov     eax, 1
1000634b  ret     

; ---- DRV_UpdateWindow  0x10006350, 6 bytes
10006350  mov     eax, 1
10006355  ret     

; ---- DRV_SetFogEnable  0x10006360, 5 bytes
10006360  xor     eax, eax
10006362  ret     0x14

; ---- DriverHook  0x10006370, 71 bytes
10006370  mov     eax, dword ptr [esp + 4]
10006374  mov     dword ptr [0x1014e410], 3
1000637e  mov     dword ptr [0x1014e414], 9
10006388  mov     dword ptr [0x1002e448], 0x1014e410
10006392  push    0x1002e518   ; 'SOFT_DRV:  No error.'
10006397  mov     dword ptr [eax], 0x1002e3a0
1000639d  push    0
1000639f  mov     dword ptr [0x1002e3b0], 0x1014e340
100063a9  call    0x100063c0   ; SetLastDrvError
100063ae  add     esp, 8
100063b1  mov     eax, 1
100063b6  ret     

; ---- SetLastDrvError  0x100063c0, 96 bytes
100063c0  mov     edx, dword ptr [esp + 4]
100063c4  push    edi
100063c5  mov     edi, dword ptr [esp + 0xc]
100063c9  mov     dword ptr [0x1014e408], edx
100063cf  test    edi, edi
100063d1  je      0x10006407
100063d3  or      ecx, 0xffffffff
100063d6  xor     eax, eax
100063d8  repne scasbal, byte ptr es:[edi]
100063da  not     ecx
100063dc  sub     edi, ecx
100063de  push    esi
100063df  mov     eax, ecx
100063e1  mov     esi, edi
100063e3  mov     edi, 0x1014e340
100063e8  shr     ecx, 2
100063eb  rep movsddword ptr es:[edi], dword ptr [esi]
100063ed  mov     ecx, eax
100063ef  and     ecx, 3
100063f2  rep movsbbyte ptr es:[edi], byte ptr [esi]
100063f4  pop     esi
100063f5  mov     dword ptr [0x1002e3b0], 0x1014e340
100063ff  mov     dword ptr [0x1002e3ac], edx
10006405  pop     edi
10006406  ret     
10006407  mov     byte ptr [0x1014e340], 0
1000640e  mov     dword ptr [0x1002e3b0], 0x1014e340
10006418  mov     dword ptr [0x1002e3ac], edx
1000641e  pop     edi
1000641f  ret     

; ---- DRV_ScreenShot  0x10006420, 3 bytes
10006420  xor     eax, eax
10006422  ret     

; ---- DRV_EnumSubDrivers  0x10006430, 148 bytes
10006430  sub     esp, 0x100
10006436  mov     dword ptr [0x100851f8], 0
10006440  push    ebx
10006441  push    esi
10006442  push    edi
10006443  mov     edi, edx
10006445  mov     ebx, ecx
10006447  call    0x100069a0   ; Cpu_Detect
1000644c  mov     eax, dword ptr [0x100851f0]
10006451  test    eax, eax
10006453  je      0x100064b5
10006455  push    0x10067b38
1000645a  call    0x10001bf0   ; DoEnumeration
1000645f  mov     eax, dword ptr [0x100851f8]
10006464  add     esp, 4
10006467  xor     esi, esi
10006469  test    eax, eax
1000646b  jle     0x10006498
1000646d  lea     eax, [esp + 0xc]
10006471  push    0x1002e530   ; 'Software AMD 3DNow!(tm) v100.3.'
10006476  push    eax
10006477  call    0x10018310   ; sub_10018310
1000647c  lea     ecx, [esp + 0x14]
10006480  push    edi
10006481  push    ecx
10006482  push    esi
10006483  call    ebx
10006485  add     esp, 0x14
10006488  test    eax, eax
1000648a  je      0x100064b5
1000648c  mov     eax, dword ptr [0x100851f8]
10006491  inc     esi
10006492  cmp     esi, eax
10006494  jl      0x1000646d
10006496  test    eax, eax
10006498  jne     0x100064b5
1000649a  lea     edx, [esp + 0xc]
1000649e  push    0x1002e530   ; 'Software AMD 3DNow!(tm) v100.3.'
100064a3  push    edx
100064a4  call    0x10018310   ; sub_10018310
100064a9  lea     eax, [esp + 0x14]
100064ad  push    edi
100064ae  push    eax
100064af  push    esi
100064b0  call    ebx
100064b2  add     esp, 0x14
100064b5  pop     edi
100064b6  pop     esi
100064b7  mov     eax, 1
100064bc  pop     ebx
100064bd  add     esp, 0x100
100064c3  ret     

; ---- DRV_EnumModes  0x100064d0, 393 bytes
100064d0  sub     esp, 0x100
100064d6  push    esi
100064d7  mov     esi, ecx
100064d9  push    0
100064db  call    dword ptr [0x1002a04c]   ; KERNEL32.dll!SetLastError
100064e1  lea     eax, [esi + esi*8]
100064e4  lea     eax, [eax + eax*8]
100064e7  lea     eax, [esi + eax*2]
100064ea  shl     eax, 5
100064ed  add     eax, 0x10067b38
100064f2  mov     dword ptr [0x1008514c], eax
100064f7  mov     dword ptr [eax + 0x145c], 0x10
10006501  call    0x100069a0   ; Cpu_Detect
10006506  mov     eax, dword ptr [0x100851f0]
1000650b  test    eax, eax
1000650d  jne     0x1000651e
1000650f  mov     eax, 1
10006514  pop     esi
10006515  add     esp, 0x100
1000651b  ret     8
1000651e  mov     eax, dword ptr [0x100851f8]
10006523  test    eax, eax
10006525  je      0x10006536
10006527  mov     ecx, dword ptr [0x1008514c]
1000652d  push    ecx
1000652e  call    0x10001d10   ; DoModeEnumeration
10006533  add     esp, 4
10006536  mov     eax, dword ptr [0x1008514c]
1000653b  push    ebx
1000653c  mov     ebx, dword ptr [esp + 0x110]
10006543  push    ebp
10006544  mov     ecx, dword ptr [eax + 0x1454]
1000654a  mov     ebp, dword ptr [esp + 0x110]
10006551  push    edi
10006552  xor     edi, edi
10006554  test    ecx, ecx
10006556  jle     0x1000662f
1000655c  xor     esi, esi
1000655e  mov     ecx, dword ptr [esi + eax + 0x860]
10006565  test    ch, 4
10006568  je      0x10006589
1000656a  mov     edx, dword ptr [esi + eax + 0x868]
10006571  mov     ecx, dword ptr [esi + eax + 0x858]
10006578  push    edx
10006579  mov     edx, dword ptr [esi + eax + 0x854]
10006580  push    ecx
10006581  push    edx
10006582  push    0x1002e57c   ; '%dx%dx%d ModeX'
10006587  jmp     0x100065ef
10006589  test    ch, 2
1000658c  je      0x100065d2
1000658e  mov     ecx, dword ptr [esi + eax + 0x868]
10006595  mov     edx, dword ptr [esi + eax + 0x858]
1000659c  mov     eax, dword ptr [esi + eax + 0x854]
100065a3  push    ecx
100065a4  push    edx
100065a5  push    eax
100065a6  lea     ecx, [esp + 0x1c]
100065aa  push    0x1002e568   ; '%dx%dx%d Stretched'
100065af  push    ecx
100065b0  call    0x10018310   ; sub_10018310
100065b5  mov     eax, dword ptr [0x1008514c]
100065ba  push    ebx
100065bb  lea     ecx, [esp + 0x28]
100065bf  mov     edx, dword ptr [esi + eax + 0x858]
100065c6  mov     eax, dword ptr [esi + eax + 0x854]
100065cd  push    edx
100065ce  push    eax
100065cf  push    ecx
100065d0  jmp     0x10006614
100065d2  mov     edx, dword ptr [esi + eax + 0x868]
100065d9  mov     ecx, dword ptr [esi + eax + 0x858]
100065e0  push    edx
100065e1  mov     edx, dword ptr [esi + eax + 0x854]
100065e8  push    ecx
100065e9  push    edx
100065ea  push    0x1002e55c   ; '%dx%dx%d'
100065ef  lea     eax, [esp + 0x20]
100065f3  push    eax
100065f4  call    0x10018310   ; sub_10018310
100065f9  mov     eax, dword ptr [0x1008514c]
100065fe  push    ebx
100065ff  mov     ecx, dword ptr [esi + eax + 0x858]
10006606  mov     edx, dword ptr [esi + eax + 0x854]
1000660d  push    ecx
1000660e  lea     eax, [esp + 0x2c]
10006612  push    edx
10006613  push    eax
10006614  push    edi
10006615  call    ebp
10006617  mov     eax, dword ptr [0x1008514c]
1000661c  add     esp, 0x28
1000661f  inc     edi
10006620  add     esi, 0x18
10006623  cmp     edi, dword ptr [eax + 0x1454]
10006629  jl      0x1000655e
1000662f  push    ebx
10006630  push    -1
10006632  push    -1
10006634  push    0x1002e550   ; 'Window Mode'
10006639  push    edi
1000663a  call    ebp
1000663c  add     esp, 0x14
1000663f  push    0
10006641  call    dword ptr [0x1002a04c]   ; KERNEL32.dll!SetLastError
10006647  mov     eax, 1
1000664c  pop     edi
1000664d  pop     ebp
1000664e  pop     ebx
1000664f  pop     esi
10006650  add     esp, 0x100
10006656  ret     8

; ---- DRV_EnumPixelFormats  0x10006660, 478 bytes
10006660  mov     eax, dword ptr [0x10067b2c]
10006665  sub     esp, 8
10006668  test    eax, eax
1000666a  push    esi
1000666b  push    edi
1000666c  mov     esi, edx
1000666e  mov     edi, ecx
10006670  jne     0x10006683
10006672  mov     eax, dword ptr [0x10067934]
10006677  test    eax, eax
10006679  jne     0x10006683
1000667b  pop     edi
1000667c  xor     eax, eax
1000667e  pop     esi
1000667f  add     esp, 8
10006682  ret     
10006683  mov     eax, dword ptr [0x100851f0]
10006688  test    eax, eax
1000668a  je      0x10006770
10006690  lea     eax, [esp + 8]
10006694  push    esi
10006695  push    eax
10006696  mov     dword ptr [esp + 0x10], 1
1000669e  mov     dword ptr [esp + 0x14], 0x40002
100066a6  call    edi
100066a8  add     esp, 8
100066ab  test    eax, eax
100066ad  je      0x10006833
100066b3  lea     ecx, [esp + 8]
100066b7  push    esi
100066b8  push    ecx
100066b9  mov     dword ptr [esp + 0x14], 0x20001
100066c1  call    edi
100066c3  add     esp, 8
100066c6  test    eax, eax
100066c8  je      0x10006833
100066ce  lea     edx, [esp + 8]
100066d2  push    esi
100066d3  push    edx
100066d4  mov     dword ptr [esp + 0x14], 2
100066dc  call    edi
100066de  add     esp, 8
100066e1  test    eax, eax
100066e3  je      0x10006833
100066e9  lea     eax, [esp + 8]
100066ed  push    esi
100066ee  push    eax
100066ef  mov     dword ptr [esp + 0x14], 0x12
100066f7  call    edi
100066f9  add     esp, 8
100066fc  test    eax, eax
100066fe  je      0x10006833
10006704  lea     ecx, [esp + 8]
10006708  push    esi
10006709  push    ecx
1000670a  mov     dword ptr [esp + 0x14], 0x10002
10006712  call    edi
10006714  add     esp, 8
10006717  test    eax, eax
10006719  je      0x10006833
1000671f  lea     edx, [esp + 8]
10006723  push    esi
10006724  push    edx
10006725  mov     dword ptr [esp + 0x10], 0xd
1000672d  mov     dword ptr [esp + 0x14], 8
10006735  call    edi
10006737  add     esp, 8
1000673a  test    eax, eax
1000673c  je      0x10006833
10006742  lea     eax, [esp + 8]
10006746  push    esi
10006747  push    eax
10006748  mov     dword ptr [esp + 0x10], 0x11
10006750  mov     dword ptr [esp + 0x14], 8
10006758  call    edi
1000675a  add     esp, 8
1000675d  test    eax, eax
1000675f  jne     0x10006818
10006765  pop     edi
10006766  mov     eax, 1
1000676b  pop     esi
1000676c  add     esp, 8
1000676f  ret     
10006770  mov     ecx, dword ptr [0x10085178]
10006776  lea     edx, [esp + 8]
1000677a  sub     ecx, 0x3e0
10006780  push    esi
10006781  neg     ecx
10006783  sbb     ecx, ecx
10006785  push    edx
10006786  and     ecx, 2
10006789  mov     dword ptr [esp + 0x14], 0x40002
10006791  add     ecx, 3
10006794  mov     dword ptr [esp + 0x10], ecx
10006798  call    edi
1000679a  add     esp, 8
1000679d  test    eax, eax
1000679f  je      0x10006833
100067a5  lea     eax, [esp + 8]
100067a9  push    esi
100067aa  push    eax
100067ab  mov     dword ptr [esp + 0x14], 2
100067b3  call    edi
100067b5  add     esp, 8
100067b8  test    eax, eax
100067ba  je      0x10006833
100067bc  lea     ecx, [esp + 8]
100067c0  push    esi
100067c1  push    ecx
100067c2  mov     dword ptr [esp + 0x14], 1
100067ca  call    edi
100067cc  add     esp, 8
100067cf  test    eax, eax
100067d1  je      0x10006833
100067d3  lea     edx, [esp + 8]
100067d7  push    esi
100067d8  push    edx
100067d9  mov     dword ptr [esp + 0x14], 0x60002
100067e1  call    edi
100067e3  add     esp, 8
100067e6  test    eax, eax
100067e8  je      0x10006833
100067ea  lea     eax, [esp + 8]
100067ee  push    esi
100067ef  push    eax
100067f0  mov     dword ptr [esp + 0x14], 0x20002
100067f8  call    edi
100067fa  add     esp, 8
100067fd  test    eax, eax
100067ff  je      0x10006833
10006801  lea     ecx, [esp + 8]
10006805  push    esi
10006806  push    ecx
10006807  mov     dword ptr [esp + 0x14], 0x20001
1000680f  call    edi
10006811  add     esp, 8
10006814  test    eax, eax
10006816  je      0x10006833
10006818  lea     edx, [esp + 8]
1000681c  push    esi
1000681d  push    edx
1000681e  mov     dword ptr [esp + 0x10], 9
10006826  mov     dword ptr [esp + 0x14], 4
1000682e  call    edi
10006830  add     esp, 8
10006833  pop     edi
10006834  mov     eax, 1
10006839  pop     esi
1000683a  add     esp, 8
1000683d  ret     

; ---- sub_10006840  0x10006840, 66 bytes
10006840  push    ebx
10006841  xor     eax, eax
10006843  push    esi
10006844  push    edi
10006845  mov     dword ptr [0x10085220], eax
1000684a  mov     dword ptr [0x10085224], eax
1000684f  pushal  
10006850  pushfd  
10006851  pop     eax
10006852  mov     ebx, eax
10006854  xor     eax, 0x200000
10006859  push    eax
1000685a  popfd   
1000685b  xor     eax, ebx
1000685d  je      0x1000687d
1000685f  mov     eax, 1
10006864  mov     dword ptr [0x10085220], eax
10006869  cpuid   
1000686b  test    edx, 0x10
10006871  je      0x1000687d
10006873  mov     dword ptr [0x10085224], 1
1000687d  popal   
1000687e  pop     edi
1000687f  pop     esi
10006880  pop     ebx
10006881  ret     

; ---- Debug_Print  0x10006890, 73 bytes
10006890  mov     ecx, dword ptr [esp + 4]
10006894  push    esi
10006895  lea     eax, [esp + 0xc]
10006899  push    edi
1000689a  push    eax
1000689b  push    ecx
1000689c  push    0x1007c14c
100068a1  call    0x10018695   ; sub_10018695
100068a6  mov     edi, 0x1007c14c
100068ab  or      ecx, 0xffffffff
100068ae  xor     eax, eax
100068b0  add     esp, 0xc
100068b3  repne scasbal, byte ptr es:[edi]
100068b5  not     ecx
100068b7  sub     edi, ecx
100068b9  mov     esi, edi
100068bb  mov     edx, ecx
100068bd  mov     edi, 0x1007d14c
100068c2  or      ecx, 0xffffffff
100068c5  repne scasbal, byte ptr es:[edi]
100068c7  mov     ecx, edx
100068c9  dec     edi
100068ca  shr     ecx, 2
100068cd  rep movsddword ptr es:[edi], dword ptr [esi]
100068cf  mov     ecx, edx
100068d1  and     ecx, 3
100068d4  rep movsbbyte ptr es:[edi], byte ptr [esi]
100068d6  pop     edi
100068d7  pop     esi
100068d8  ret     

; ---- Log_WriteTimestamp  0x100068e0, 188 bytes
100068e0  mov     eax, dword ptr [esp + 4]
100068e4  sub     esp, 0x10
100068e7  push    esi
100068e8  push    0x1002e5f8
100068ed  push    eax
100068ee  call    0x10018909   ; sub_10018909
100068f3  mov     esi, eax
100068f5  add     esp, 8
100068f8  test    esi, esi
100068fa  je      0x10006997
10006900  lea     ecx, [esp + 4]
10006904  push    edi
10006905  push    ecx
10006906  call    dword ptr [0x1002a050]   ; KERNEL32.dll!GetSystemTime
1000690c  push    0x1002e5b4   ; '=================================================================\n'
10006911  push    esi
10006912  call    0x1001889c   ; sub_1001889c
10006917  mov     edx, dword ptr [esp + 0x1c]
1000691b  mov     eax, dword ptr [esp + 0x1a]
1000691f  mov     ecx, dword ptr [esp + 0x18]
10006923  and     edx, 0xffff
10006929  and     eax, 0xffff
1000692e  push    edx
1000692f  and     ecx, 0xffff
10006935  push    eax
10006936  push    ecx
10006937  push    0x1002e5a0   ; 'Time: %2i:%2i:%2i\n'
1000693c  push    esi
1000693d  call    0x1001889c   ; sub_1001889c
10006942  mov     edx, dword ptr [esp + 0x24]
10006946  mov     eax, dword ptr [esp + 0x2a]
1000694a  mov     ecx, dword ptr [esp + 0x26]
1000694e  and     edx, 0xffff
10006954  and     eax, 0xffff
10006959  push    edx
1000695a  and     ecx, 0xffff
10006960  push    eax
10006961  push    ecx
10006962  push    0x1002e58c   ; 'Date: %2i-%2i-%4i\n'
10006967  push    esi
10006968  call    0x1001889c   ; sub_1001889c
1000696d  mov     edi, 0x1007d14c
10006972  or      ecx, 0xffffffff
10006975  xor     eax, eax
10006977  push    esi
10006978  repne scasbal, byte ptr es:[edi]
1000697a  not     ecx
1000697c  dec     ecx
1000697d  push    ecx
1000697e  push    1
10006980  push    0x1007d14c
10006985  call    0x10018763   ; sub_10018763
1000698a  add     esp, 0x40
1000698d  push    esi
1000698e  call    0x100186e6   ; sub_100186e6
10006993  add     esp, 4
10006996  pop     edi
10006997  pop     esi
10006998  add     esp, 0x10
1000699b  ret     

; ---- Cpu_Detect  0x100069a0, 810 bytes
100069a0  push    esi
100069a1  push    edi
100069a2  mov     ecx, 0x1a
100069a7  xor     eax, eax
100069a9  mov     edi, 0x10085190
100069ae  push    0x10085194
100069b3  rep stosddword ptr es:[edi], eax
100069b5  push    eax
100069b6  call    0x10006dd0   ; sub_10006dd0
100069bb  push    0xc
100069bd  push    0x1002e700   ; 'AuthenticAMD'
100069c2  push    0x10085194
100069c7  mov     dword ptr [0x10085190], eax
100069cc  mov     byte ptr [0x100851a1], 0
100069d3  call    0x10018920   ; _strncmp
100069d8  add     esp, 0x14
100069db  test    eax, eax
100069dd  jne     0x10006a79
100069e3  push    0x80000000
100069e8  call    0x10006cd0   ; Cpu_VendorString
100069ed  add     esp, 4
100069f0  test    eax, eax
100069f2  je      0x10006bb6
100069f8  push    0x80000001
100069fd  call    0x10006d50   ; sub_10006d50
10006a02  push    0x100851a4
10006a07  push    0x80000002
10006a0c  mov     esi, eax
10006a0e  call    0x10006e60   ; sub_10006e60
10006a13  push    0x100851b4
10006a18  push    0x80000003
10006a1d  call    0x10006e60   ; sub_10006e60
10006a22  push    0x100851c4
10006a27  push    0x80000004
10006a2c  call    0x10006e60   ; sub_10006e60
10006a31  push    0x100851a4
10006a36  push    0x1002e6ec   ; 'CPU Family:  %s\n'
10006a3b  call    0x10006890   ; Debug_Print
10006a40  mov     eax, esi
10006a42  mov     ecx, esi
10006a44  mov     edx, esi
10006a46  add     esp, 0x24
10006a49  and     eax, 0x800000
10006a4e  and     ecx, 0x80000000
10006a54  and     edx, 0x10000
10006a5a  and     esi, 0x10
10006a5d  mov     dword ptr [0x100851ec], eax
10006a62  mov     dword ptr [0x100851f0], ecx
10006a68  mov     dword ptr [0x100851f4], edx
10006a6e  mov     dword ptr [0x100851e8], esi
10006a74  jmp     0x10006bef
10006a79  push    0xc
10006a7b  push    0x1002e6dc   ; 'GenuineIntel'
10006a80  push    0x10085194
10006a85  call    0x10018920   ; _strncmp
10006a8a  add     esp, 0xc
10006a8d  test    eax, eax
10006a8f  jne     0x10006b27
10006a95  push    1
10006a97  call    0x10006d50   ; sub_10006d50
10006a9c  mov     ecx, eax
10006a9e  mov     edx, eax
10006aa0  and     ecx, 0x800000
10006aa6  and     edx, 0x8001
10006aac  mov     dword ptr [0x100851ec], ecx
10006ab2  xor     ecx, ecx
10006ab4  cmp     edx, 0x8001
10006aba  push    1
10006abc  sete    cl
10006abf  and     eax, 0x10
10006ac2  mov     dword ptr [0x100851f4], ecx
10006ac8  mov     dword ptr [0x100851e8], eax
10006acd  call    0x10006cd0   ; Cpu_VendorString
10006ad2  mov     edx, eax
10006ad4  mov     ecx, eax
10006ad6  shr     edx, 0xc
10006ad9  and     edx, 3
10006adc  mov     dword ptr [0x100851d4], edx
10006ae2  mov     edx, eax
10006ae4  shr     ecx, 8
10006ae7  and     ecx, 0xf
10006aea  and     eax, 7
10006aed  shr     edx, 4
10006af0  and     edx, 0xf
10006af3  push    ecx
10006af4  push    0x1002e6c8   ; 'CPU Family:  %d\n'
10006af9  mov     dword ptr [0x100851d8], ecx
10006aff  mov     dword ptr [0x100851dc], edx
10006b05  mov     dword ptr [0x100851e0], eax
10006b0a  call    0x10006890   ; Debug_Print
10006b0f  mov     eax, dword ptr [0x100851dc]
10006b14  push    eax
10006b15  push    0x1002e6b8   ; 'CPU Model:  %d\n'
10006b1a  call    0x10006890   ; Debug_Print
10006b1f  add     esp, 0x18
10006b22  jmp     0x10006c2b
10006b27  push    0x80000000
10006b2c  call    0x10006cd0   ; Cpu_VendorString
10006b31  add     esp, 4
10006b34  test    eax, eax
10006b36  je      0x10006bb6
10006b38  push    0x80000001
10006b3d  call    0x10006d50   ; sub_10006d50
10006b42  push    0x100851a4
10006b47  push    0x80000002
10006b4c  mov     esi, eax
10006b4e  call    0x10006e60   ; sub_10006e60
10006b53  push    0x100851b4
10006b58  push    0x80000003
10006b5d  call    0x10006e60   ; sub_10006e60
10006b62  push    0x100851c4
10006b67  push    0x80000004
10006b6c  call    0x10006e60   ; sub_10006e60
10006b71  push    0x100851a4
10006b76  push    0x1002e6ec   ; 'CPU Family:  %s\n'
10006b7b  call    0x10006890   ; Debug_Print
10006b80  mov     ecx, esi
10006b82  mov     edx, esi
10006b84  mov     eax, esi
10006b86  add     esp, 0x24
10006b89  and     ecx, 0x800000
10006b8f  and     edx, 0x80000000
10006b95  and     eax, 0x10000
10006b9a  and     esi, 0x10
10006b9d  mov     dword ptr [0x100851ec], ecx
10006ba3  mov     dword ptr [0x100851f0], edx
10006ba9  mov     dword ptr [0x100851f4], eax
10006bae  mov     dword ptr [0x100851e8], esi
10006bb4  jmp     0x10006bef
10006bb6  push    1
10006bb8  call    0x10006d50   ; sub_10006d50
10006bbd  mov     ecx, eax
10006bbf  mov     edx, eax
10006bc1  and     ecx, 0x800000
10006bc7  and     edx, 0x8001
10006bcd  mov     dword ptr [0x100851ec], ecx
10006bd3  add     esp, 4
10006bd6  xor     ecx, ecx
10006bd8  cmp     edx, 0x8001
10006bde  sete    cl
10006be1  and     eax, 0x10
10006be4  mov     dword ptr [0x100851f4], ecx
10006bea  mov     dword ptr [0x100851e8], eax
10006bef  push    1
10006bf1  call    0x10006cd0   ; Cpu_VendorString
10006bf6  mov     edx, eax
10006bf8  mov     ecx, eax
10006bfa  shr     edx, 0xc
10006bfd  and     edx, 3
10006c00  add     esp, 4
10006c03  mov     dword ptr [0x100851d4], edx
10006c09  mov     edx, eax
10006c0b  shr     ecx, 8
10006c0e  shr     edx, 4
10006c11  and     ecx, 0xf
10006c14  and     edx, 0xf
10006c17  and     eax, 7
10006c1a  mov     dword ptr [0x100851d8], ecx
10006c20  mov     dword ptr [0x100851dc], edx
10006c26  mov     dword ptr [0x100851e0], eax
10006c2b  push    0x10085194
10006c30  push    0x1002e6a0   ; 'CPU Vendor String:  %s\n'
10006c35  call    0x10006890   ; Debug_Print
10006c3a  mov     eax, dword ptr [0x100851e4]
10006c3f  push    eax
10006c40  push    0x1002e688   ; 'Processor Speed:  %d\n'
10006c45  call    0x10006890   ; Debug_Print
10006c4a  mov     ecx, dword ptr [0x100851e0]
10006c50  push    ecx
10006c51  push    0x1002e678   ; 'Stepping:  %d\n'
10006c56  call    0x10006890   ; Debug_Print
10006c5b  mov     eax, dword ptr [0x100851ec]
10006c60  add     esp, 0x18
10006c63  test    eax, eax
10006c65  pop     edi
10006c66  pop     esi
10006c67  je      0x10006c76
10006c69  push    0x1002e65c   ; 'MMX instructions detected\n'
10006c6e  call    0x10006890   ; Debug_Print
10006c73  add     esp, 4
10006c76  mov     eax, dword ptr [0x100851f0]
10006c7b  test    eax, eax
10006c7d  je      0x10006c9f
10006c7f  mov     eax, dword ptr [0x1008514c]
10006c84  test    eax, eax
10006c86  je      0x10006c9f
10006c88  push    0x1002e63c   ; '3DNow instructions detected\n'
10006c8d  mov     dword ptr [eax + 0x145c], 0x20
10006c97  call    0x10006890   ; Debug_Print
10006c9c  add     esp, 4
10006c9f  mov     eax, dword ptr [0x100851f4]
10006ca4  test    eax, eax
10006ca6  je      0x10006cb5
10006ca8  push    0x1002e624   ; 'FCMOV feature detected\n'
10006cad  call    0x10006890   ; Debug_Print
10006cb2  add     esp, 4
10006cb5  mov     eax, dword ptr [0x100851e8]
10006cba  test    eax, eax
10006cbc  je      0x10006cc9
10006cbe  push    0x1002e5fc   ; 'Time Stamp Counter feature detected\n'
10006cc3  call    0x10006890   ; Debug_Print
10006cc8  pop     ecx
10006cc9  ret     

; ---- Cpu_VendorString  0x10006cd0, 126 bytes
10006cd0  push    ebp
10006cd1  mov     ebp, esp
10006cd3  push    -1
10006cd5  push    0x1002a260
10006cda  push    0x10018a50
10006cdf  mov     eax, dword ptr fs:[0]
10006ce5  push    eax
10006ce6  mov     dword ptr fs:[0], esp
10006ced  sub     esp, 0xc
10006cf0  push    ebx
10006cf1  push    esi
10006cf2  push    edi
10006cf3  mov     dword ptr [ebp - 0x18], esp
10006cf6  call    0x10006840   ; sub_10006840
10006cfb  xor     eax, eax
10006cfd  cmp     dword ptr [0x10085220], eax
10006d03  je      0x10006d3d
10006d05  mov     dword ptr [ebp - 4], eax
10006d08  mov     eax, dword ptr [ebp + 8]
10006d0b  cpuid   
10006d0d  mov     dword ptr [ebp - 0x1c], eax
10006d10  mov     dword ptr [ebp - 4], 0xffffffff
10006d17  mov     eax, dword ptr [ebp - 0x1c]
10006d1a  mov     ecx, dword ptr [ebp - 0x10]
10006d1d  mov     dword ptr fs:[0], ecx
10006d24  pop     edi
10006d25  pop     esi
10006d26  pop     ebx
10006d27  mov     esp, ebp
10006d29  pop     ebp
10006d2a  ret     
10006d2b  mov     eax, 1
10006d30  ret     
10006d31  mov     esp, dword ptr [ebp - 0x18]
10006d34  xor     eax, eax
10006d36  mov     dword ptr [ebp - 4], 0xffffffff
10006d3d  mov     ecx, dword ptr [ebp - 0x10]
10006d40  mov     dword ptr fs:[0], ecx
10006d47  pop     edi
10006d48  pop     esi
10006d49  pop     ebx
10006d4a  mov     esp, ebp
10006d4c  pop     ebp
10006d4d  ret     

; ---- sub_10006d50  0x10006d50, 126 bytes
10006d50  push    ebp
10006d51  mov     ebp, esp
10006d53  push    -1
10006d55  push    0x1002a270
10006d5a  push    0x10018a50
10006d5f  mov     eax, dword ptr fs:[0]
10006d65  push    eax
10006d66  mov     dword ptr fs:[0], esp
10006d6d  sub     esp, 0xc
10006d70  push    ebx
10006d71  push    esi
10006d72  push    edi
10006d73  mov     dword ptr [ebp - 0x18], esp
10006d76  call    0x10006840   ; sub_10006840
10006d7b  xor     eax, eax
10006d7d  cmp     dword ptr [0x10085220], eax
10006d83  je      0x10006dbd
10006d85  mov     dword ptr [ebp - 4], eax
10006d88  mov     eax, dword ptr [ebp + 8]
10006d8b  cpuid   
10006d8d  mov     dword ptr [ebp - 0x1c], edx
10006d90  mov     dword ptr [ebp - 4], 0xffffffff
10006d97  mov     eax, dword ptr [ebp - 0x1c]
10006d9a  mov     ecx, dword ptr [ebp - 0x10]
10006d9d  mov     dword ptr fs:[0], ecx
10006da4  pop     edi
10006da5  pop     esi
10006da6  pop     ebx
10006da7  mov     esp, ebp
10006da9  pop     ebp
10006daa  ret     
10006dab  mov     eax, 1
10006db0  ret     
10006db1  mov     esp, dword ptr [ebp - 0x18]
10006db4  xor     eax, eax
10006db6  mov     dword ptr [ebp - 4], 0xffffffff
10006dbd  mov     ecx, dword ptr [ebp - 0x10]
10006dc0  mov     dword ptr fs:[0], ecx
10006dc7  pop     edi
10006dc8  pop     esi
10006dc9  pop     ebx
10006dca  mov     esp, ebp
10006dcc  pop     ebp
10006dcd  ret     

; ---- sub_10006dd0  0x10006dd0, 137 bytes
10006dd0  push    ebp
10006dd1  mov     ebp, esp
10006dd3  push    -1
10006dd5  push    0x1002a280
10006dda  push    0x10018a50
10006ddf  mov     eax, dword ptr fs:[0]
10006de5  push    eax
10006de6  mov     dword ptr fs:[0], esp
10006ded  sub     esp, 0xc
10006df0  push    ebx
10006df1  push    esi
10006df2  push    edi
10006df3  mov     dword ptr [ebp - 0x18], esp
10006df6  call    0x10006840   ; sub_10006840
10006dfb  xor     eax, eax
10006dfd  cmp     dword ptr [0x10085220], eax
10006e03  je      0x10006e48
10006e05  mov     dword ptr [ebp - 4], eax
10006e08  mov     eax, dword ptr [ebp + 8]
10006e0b  cpuid   
10006e0d  mov     dword ptr [ebp - 0x1c], eax
10006e10  mov     eax, dword ptr [ebp + 0xc]
10006e13  mov     dword ptr [eax], ebx
10006e15  mov     dword ptr [eax + 4], edx
10006e18  mov     dword ptr [eax + 8], ecx
10006e1b  mov     dword ptr [ebp - 4], 0xffffffff
10006e22  mov     eax, dword ptr [ebp - 0x1c]
10006e25  mov     ecx, dword ptr [ebp - 0x10]
10006e28  mov     dword ptr fs:[0], ecx
10006e2f  pop     edi
10006e30  pop     esi
10006e31  pop     ebx
10006e32  mov     esp, ebp
10006e34  pop     ebp
10006e35  ret     
10006e36  mov     eax, 1
10006e3b  ret     
10006e3c  mov     esp, dword ptr [ebp - 0x18]
10006e3f  xor     eax, eax
10006e41  mov     dword ptr [ebp - 4], 0xffffffff
10006e48  mov     ecx, dword ptr [ebp - 0x10]
10006e4b  mov     dword ptr fs:[0], ecx
10006e52  pop     edi
10006e53  pop     esi
10006e54  pop     ebx
10006e55  mov     esp, ebp
10006e57  pop     ebp
10006e58  ret     

; ---- sub_10006e60  0x10006e60, 119 bytes
10006e60  push    ebp
10006e61  mov     ebp, esp
10006e63  push    -1
10006e65  push    0x1002a290
10006e6a  push    0x10018a50
10006e6f  mov     eax, dword ptr fs:[0]
10006e75  push    eax
10006e76  mov     dword ptr fs:[0], esp
10006e7d  sub     esp, 0xc
10006e80  push    ebx
10006e81  push    esi
10006e82  push    edi
10006e83  mov     dword ptr [ebp - 0x18], esp
10006e86  call    0x10006840   ; sub_10006840
10006e8b  mov     eax, dword ptr [0x10085220]
10006e90  test    eax, eax
10006e92  je      0x10006ec6
10006e94  mov     dword ptr [ebp - 4], 0
10006e9b  mov     eax, dword ptr [ebp + 8]
10006e9e  cpuid   
10006ea0  mov     dword ptr [ebp - 0x1c], eax
10006ea3  mov     eax, dword ptr [ebp + 0xc]
10006ea6  mov     dword ptr [eax + 4], ebx
10006ea9  mov     dword ptr [eax + 8], ecx
10006eac  mov     ebx, dword ptr [ebp - 0x1c]
10006eaf  mov     dword ptr [eax + 0xc], edx
10006eb2  mov     dword ptr [eax], ebx
10006eb4  jmp     0x10006ebf
10006eb6  mov     eax, 1
10006ebb  ret     
10006ebc  mov     esp, dword ptr [ebp - 0x18]
10006ebf  mov     dword ptr [ebp - 4], 0xffffffff
10006ec6  mov     ecx, dword ptr [ebp - 0x10]
10006ec9  mov     dword ptr fs:[0], ecx
10006ed0  pop     edi
10006ed1  pop     esi
10006ed2  pop     ebx
10006ed3  mov     esp, ebp
10006ed5  pop     ebp
10006ed6  ret     

; ---- sub_10006ee0  0x10006ee0, 11 bytes
10006ee0  mov     dword ptr [0x10088a20], 0
10006eea  ret     

; ---- sub_10006ef0  0x10006ef0, 21 bytes
10006ef0  mov     eax, dword ptr [0x10088a20]
10006ef5  inc     eax
10006ef6  mov     dword ptr [0x10088a20], eax
10006efb  shl     eax, 5
10006efe  lea     eax, [eax + 0x10088a20]
10006f04  ret     

; ---- sub_10006f10  0x10006f10, 45 bytes
10006f10  mov     ecx, dword ptr [esp + 4]
10006f14  test    ecx, ecx
10006f16  jbe     0x10006f38
10006f18  push    esi
10006f19  push    edi
10006f1a  xor     eax, eax
10006f1c  mov     edi, 0x1014bf40
10006f21  mov     esi, ecx
10006f23  mov     edx, 0x1014cb40
10006f28  rep stosddword ptr es:[edi], eax
10006f2a  mov     dword ptr [edx], 0
10006f30  add     edx, 8
10006f33  dec     esi
10006f34  jne     0x10006f2a
10006f36  pop     edi
10006f37  pop     esi
10006f38  jmp     0x10006ee0   ; sub_10006ee0

; ---- sub_10006f40  0x10006f40, 122 bytes
10006f40  mov     eax, dword ptr [0x10067934]
10006f45  test    eax, eax
10006f47  je      0x10006f99
10006f49  push    0x10085188
10006f4e  push    0x1008517c
10006f53  push    0x10085170
10006f58  push    0x10085184
10006f5d  push    0x10085178
10006f62  push    0x1008516c
10006f67  push    0x10085180
10006f6c  push    0x10085174
10006f71  push    0x10085168
10006f76  push    0x10085164
10006f7b  push    0x10085160
10006f80  call    0x10007be0   ; sub_10007be0
10006f85  push    0x10085150
10006f8a  call    0x10005c70   ; SOFT_RenderInit
10006f8f  add     esp, 4
10006f92  neg     eax
10006f94  sbb     eax, eax
10006f96  neg     eax
10006f98  ret     
10006f99  push    0x10085150
10006f9e  call    0x10001ed0   ; sub_10001ed0
10006fa3  add     esp, 4
10006fa6  push    0x10085150
10006fab  call    0x10005c70   ; SOFT_RenderInit
10006fb0  add     esp, 4
10006fb3  neg     eax
10006fb5  sbb     eax, eax
10006fb7  neg     eax
10006fb9  ret     

; ---- sub_10006fc0  0x10006fc0, 11 bytes
10006fc0  call    0x10005cb0   ; ZBuffer_Free
10006fc5  mov     eax, 1
10006fca  ret     

; ---- sub_10006fd0  0x10006fd0, 21 bytes
10006fd0  fld     dword ptr [ecx + 8]
10006fd3  fmul    dword ptr [edx + 8]
10006fd6  fld     dword ptr [ecx + 4]
10006fd9  fmul    dword ptr [edx + 4]
10006fdc  faddp   st(1)
10006fde  fld     dword ptr [ecx]
10006fe0  fmul    dword ptr [edx]
10006fe2  faddp   st(1)
10006fe4  ret     

; ---- sub_10006ff0  0x10006ff0, 31 bytes
10006ff0  fld     dword ptr [esp + 4]
10006ff4  fmul    dword ptr [ecx]
10006ff6  fstp    dword ptr [edx]
10006ff8  fld     dword ptr [esp + 4]
10006ffc  fmul    dword ptr [ecx + 4]
10006fff  fstp    dword ptr [edx + 4]
10007002  fld     dword ptr [esp + 4]
10007006  fmul    dword ptr [ecx + 8]
10007009  fstp    dword ptr [edx + 8]
1000700c  ret     4

; ---- sub_10007010  0x10007010, 26 bytes
10007010  mov     ecx, dword ptr [esp + 8]
10007014  mov     eax, 1
10007019  cmp     ecx, eax
1000701b  jne     0x10007027
1000701d  mov     ecx, dword ptr [esp + 4]
10007021  mov     dword ptr [0x1008548c], ecx
10007027  ret     0xc

; ---- sub_10007030  0x10007030, 1 bytes
10007030  ret     

; ---- sub_10007040  0x10007040, 100 bytes
10007040  mov     eax, dword ptr [0x100855d4]
10007045  push    esi
10007046  xor     esi, esi
10007048  push    edi
10007049  cmp     eax, esi
1000704b  je      0x10007053
1000704d  mov     dword ptr [0x10087638], esi
10007053  cmp     dword ptr [0x10085238], esi
10007059  je      0x10007071
1000705b  call    0x10007ad0   ; sub_10007ad0
10007060  test    eax, eax
10007062  je      0x10007071
10007064  push    esi
10007065  push    1
10007067  call    0x10007b70   ; sub_10007b70
1000706c  call    0x10007b60   ; sub_10007b60
10007071  mov     eax, dword ptr [0x10085484]
10007076  mov     edi, dword ptr [0x1002a02c]   ; GDI32.dll!DeleteObject
1000707c  cmp     eax, esi
1000707e  je      0x10007089
10007080  push    eax
10007081  call    edi
10007083  mov     dword ptr [0x10085484], esi
10007089  mov     eax, dword ptr [0x1008662c]
1000708e  cmp     eax, esi
10007090  je      0x1000709b
10007092  push    eax
10007093  call    edi
10007095  mov     dword ptr [0x1008662c], esi
1000709b  mov     dword ptr [0x10085238], esi
100070a1  pop     edi
100070a2  pop     esi
100070a3  ret     

; ---- SAL_SetDisplayMode  0x100070b0, 1287 bytes
100070b0  mov     edx, dword ptr [esp + 4]
100070b4  sub     esp, 0xd4
100070ba  xor     eax, eax
100070bc  xor     ecx, ecx
100070be  mov     dword ptr [0x100865e0], eax
100070c3  mov     dword ptr [0x10088658], eax
100070c8  push    ebx
100070c9  mov     dword ptr [0x100865e4], ecx
100070cf  mov     dword ptr [0x1008865c], ecx
100070d5  mov     ecx, dword ptr [0x10086620]
100070db  lea     eax, [esp + 4]
100070df  push    esi
100070e0  mov     esi, dword ptr [esp + 0xe4]
100070e7  push    eax
100070e8  push    ecx
100070e9  xor     ebx, ebx
100070eb  mov     dword ptr [0x100865e8], edx
100070f1  mov     dword ptr [0x100865ec], esi
100070f7  mov     dword ptr [0x10088660], edx
100070fd  mov     dword ptr [0x10088664], esi
10007103  call    dword ptr [0x1002a138]   ; USER32.dll!GetWindowRect
10007109  mov     eax, dword ptr [esp + 0xc]
1000710d  mov     edx, dword ptr [esp + 8]
10007111  mov     ecx, dword ptr [esp + 0x10]
10007115  mov     esi, dword ptr [0x1002a13c]   ; USER32.dll!GetWindowLongA
1000711b  mov     dword ptr [0x10086614], eax
10007120  mov     eax, dword ptr [0x10086620]
10007125  mov     dword ptr [0x10086610], edx
1000712b  mov     edx, dword ptr [esp + 0x14]
1000712f  push    -0x10
10007131  push    eax
10007132  mov     dword ptr [0x10086618], ecx
10007138  mov     dword ptr [0x1008661c], edx
1000713e  call    esi
10007140  mov     ecx, dword ptr [0x10086620]
10007146  push    -0x14
10007148  push    ecx
10007149  mov     dword ptr [0x100854a0], eax
1000714e  call    esi
10007150  mov     edx, dword ptr [0x100855d4]
10007156  mov     ecx, dword ptr [0x100865e8]
1000715c  mov     dword ptr [0x1008763c], eax
10007161  mov     eax, dword ptr [0x100865ec]
10007166  cmp     edx, ebx
10007168  je      0x10007174
1000716a  mov     dword ptr [0x10087638], 1
10007174  mov     edx, dword ptr [0x100854ac]
1000717a  mov     dword ptr [0x10085484], ebx
10007180  mov     dword ptr [0x10087640], ebx
10007186  mov     dword ptr [0x1008662c], ebx
1000718c  mov     dword ptr [edx], 0x28
10007192  mov     edx, dword ptr [0x100854ac]
10007198  neg     eax
1000719a  mov     dword ptr [edx + 4], ecx
1000719d  mov     ecx, dword ptr [0x100854ac]
100071a3  push    ebp
100071a4  push    edi
100071a5  mov     dword ptr [ecx + 8], eax
100071a8  mov     edx, dword ptr [0x100854ac]
100071ae  mov     cx, word ptr [esp + 0xf0]
100071b6  mov     word ptr [edx + 0xc], 1
100071bc  mov     eax, dword ptr [0x100854ac]
100071c1  mov     word ptr [eax + 0xe], cx
100071c5  mov     edx, dword ptr [0x100854ac]
100071cb  mov     dword ptr [edx + 0x14], ebx
100071ce  mov     eax, dword ptr [0x100854ac]
100071d3  mov     dword ptr [eax + 0x18], ebx
100071d6  mov     ecx, dword ptr [0x100854ac]
100071dc  mov     dword ptr [ecx + 0x1c], ebx
100071df  mov     edx, dword ptr [0x100854ac]
100071e5  mov     dword ptr [edx + 0x20], ebx
100071e8  mov     eax, dword ptr [0x100854ac]
100071ed  mov     dword ptr [eax + 0x24], ebx
100071f0  mov     ecx, dword ptr [0x10086620]
100071f6  push    ecx
100071f7  call    dword ptr [0x1002a140]   ; USER32.dll!GetDC
100071fd  mov     ebp, dword ptr [0x1002a018]   ; GDI32.dll!GetDeviceCaps
10007203  mov     esi, eax
10007205  push    0xe
10007207  push    esi
10007208  call    ebp
1000720a  push    0xc
1000720c  push    esi
1000720d  mov     edi, eax
1000720f  call    ebp
10007211  imul    edi, eax
10007214  mov     edx, dword ptr [0x100854bc]
1000721a  mov     eax, dword ptr [0x100854b8]
1000721f  push    edi
10007220  push    edx
10007221  push    eax
10007222  push    0x1002e79c   ; 'SAL: Desktop = %dx%d, %d BPP\n'
10007227  mov     dword ptr [0x10086628], edi
1000722d  call    0x100078b0   ; SAL_DebugPrint
10007232  mov     eax, dword ptr [0x10086628]
10007237  add     esp, 0x10
1000723a  cmp     eax, 8
1000723d  jle     0x10007403
10007243  mov     ecx, 0x25
10007248  xor     eax, eax
1000724a  lea     edi, [esp + 0x50]
1000724e  rep stosddword ptr es:[edi], eax
10007250  lea     ecx, [esp + 0x50]
10007254  mov     dword ptr [esp + 0x50], 0x94
1000725c  push    ecx
1000725d  call    dword ptr [0x1002a054]   ; KERNEL32.dll!GetVersionExA
10007263  cmp     dword ptr [esp + 0x60], 2
10007268  jne     0x100072fa
1000726e  push    8
10007270  push    8
10007272  push    esi
10007273  call    dword ptr [0x1002a014]   ; GDI32.dll!CreateCompatibleBitmap
10007279  mov     ebp, eax
1000727b  cmp     ebp, ebx
1000727d  je      0x10007403
10007283  mov     ecx, 0xb
10007288  xor     eax, eax
1000728a  lea     edi, [esp + 0x20]
1000728e  mov     dx, word ptr [0x10086628]
10007295  rep stosddword ptr es:[edi], eax
10007297  lea     eax, [esp + 0x20]
1000729b  push    ebx
1000729c  push    eax
1000729d  push    ebx
1000729e  push    ebx
1000729f  push    ebx
100072a0  push    ebp
100072a1  push    esi
100072a2  mov     dword ptr [esp + 0x3c], 0x2c
100072aa  mov     word ptr [esp + 0x4a], dx
100072af  mov     dword ptr [esp + 0x4c], 3
100072b7  call    dword ptr [0x1002a010]   ; GDI32.dll!GetDIBits
100072bd  test    eax, eax
100072bf  je      0x100072ee
100072c1  mov     edx, dword ptr [esp + 0x50]
100072c5  mov     ecx, dword ptr [esp + 0x4c]
100072c9  mov     eax, dword ptr [esp + 0x48]
100072cd  push    edx
100072ce  push    ecx
100072cf  push    eax
100072d0  push    0x1002e790   ; '(%x-%x-%x)\n'
100072d5  mov     dword ptr [0x10085234], eax
100072da  mov     dword ptr [0x10085230], ecx
100072e0  mov     dword ptr [0x100865f0], edx
100072e6  call    0x100078b0   ; SAL_DebugPrint
100072eb  add     esp, 0x10
100072ee  push    ebp
100072ef  call    dword ptr [0x1002a02c]   ; GDI32.dll!DeleteObject
100072f5  jmp     0x10007403
100072fa  mov     edi, dword ptr [0x1002a00c]   ; GDI32.dll!GetPixel
10007300  push    ebx
10007301  push    ebx
10007302  push    esi
10007303  call    edi
10007305  push    0x80808
1000730a  push    ebx
1000730b  push    ebx
1000730c  push    esi
1000730d  mov     ebp, eax
1000730f  call    dword ptr [0x1002a008]   ; GDI32.dll!SetPixel
10007315  push    ebx
10007316  push    ebx
10007317  push    esi
10007318  call    edi
1000731a  mov     edi, eax
1000731c  and     edi, 0xffffff
10007322  push    edi
10007323  push    0x1002e76c   ; 'SAL: Desktop pixel format = 0x%X '
10007328  call    0x100078b0   ; SAL_DebugPrint
1000732d  add     esp, 8
10007330  cmp     edi, ebx
10007332  je      0x100073ce
10007338  cmp     edi, 0x800
1000733e  je      0x100073ab
10007340  cmp     edi, 0x80808
10007346  je      0x1000737e
10007348  push    0x1002e750   ; '(Unsupported, using 5-6-5)\n'
1000734d  call    0x100078b0   ; SAL_DebugPrint
10007352  mov     eax, dword ptr [0x10086628]
10007357  add     esp, 4
1000735a  cmp     eax, 0xf
1000735d  je      0x10007368
1000735f  cmp     eax, 0x10
10007362  jne     0x100073f9
10007368  mov     dword ptr [0x10085234], 0xf800
10007372  mov     dword ptr [0x10085230], 0x7e0
1000737c  jmp     0x100073ef
1000737e  push    0x1002e744   ; '(8-8-8)\n'
10007383  call    0x100078b0   ; SAL_DebugPrint
10007388  add     esp, 4
1000738b  mov     dword ptr [0x10085234], 0xff0000
10007395  mov     dword ptr [0x10085230], 0xff00
1000739f  mov     dword ptr [0x100865f0], 0xff
100073a9  jmp     0x100073f9
100073ab  push    0x1002e738   ; '(5-6-5)\n'
100073b0  call    0x100078b0   ; SAL_DebugPrint
100073b5  add     esp, 4
100073b8  mov     dword ptr [0x10085234], 0xf800
100073c2  mov     dword ptr [0x10085230], 0x7e0
100073cc  jmp     0x100073ef
100073ce  push    0x1002e72c   ; '(5-5-5)\n'
100073d3  call    0x100078b0   ; SAL_DebugPrint
100073d8  add     esp, 4
100073db  mov     dword ptr [0x10085234], 0x7c00
100073e5  mov     dword ptr [0x10085230], 0x3e0
100073ef  mov     dword ptr [0x100865f0], 0x1f
100073f9  push    ebp
100073fa  push    ebx
100073fb  push    ebx
100073fc  push    esi
100073fd  call    dword ptr [0x1002a008]   ; GDI32.dll!SetPixel
10007403  mov     ecx, dword ptr [0x10086620]
10007409  mov     edi, dword ptr [0x1002a144]   ; USER32.dll!ReleaseDC
1000740f  push    esi
10007410  push    ecx
10007411  call    edi
10007413  mov     eax, dword ptr [esp + 0xf0]
1000741a  cmp     eax, 8
1000741d  je      0x10007524
10007423  cmp     eax, 0x10
10007426  je      0x1000747c
10007428  cmp     eax, 0x18
1000742b  jne     0x10007548
10007431  mov     edx, dword ptr [0x100854ac]
10007437  mov     ecx, 0xff0000
1000743c  mov     dword ptr [edx + 0x10], 3
10007443  mov     eax, dword ptr [0x100854a4]
10007448  mov     edx, 0xff00
1000744d  mov     dword ptr [eax + 0x28], ecx
10007450  mov     eax, dword ptr [0x100854a4]
10007455  mov     dword ptr [eax + 0x2c], edx
10007458  mov     esi, dword ptr [0x100854a4]
1000745e  mov     eax, 0xff
10007463  mov     dword ptr [esi + 0x30], eax
10007466  mov     dword ptr [0x10085480], ecx
1000746c  mov     dword ptr [0x100854a8], edx
10007472  mov     dword ptr [0x10086608], eax
10007477  jmp     0x10007548
1000747c  mov     ecx, dword ptr [0x100854ac]
10007482  mov     dword ptr [ecx + 0x10], 3
10007489  mov     eax, dword ptr [0x10086628]
1000748e  cmp     eax, 0xf
10007491  je      0x100074d5
10007493  cmp     eax, 0x10
10007496  je      0x100074d5
10007498  mov     edx, dword ptr [0x100854a4]
1000749e  mov     eax, 0xf800
100074a3  mov     ecx, 0x7e0
100074a8  mov     dword ptr [edx + 0x28], eax
100074ab  mov     edx, dword ptr [0x100854a4]
100074b1  mov     dword ptr [edx + 0x2c], ecx
100074b4  mov     esi, dword ptr [0x100854a4]
100074ba  mov     edx, 0x1f
100074bf  mov     dword ptr [esi + 0x30], edx
100074c2  mov     dword ptr [0x10085480], eax
100074c7  mov     dword ptr [0x100854a8], ecx
100074cd  mov     dword ptr [0x10086608], edx
100074d3  jmp     0x10007548
100074d5  mov     eax, dword ptr [0x100854a4]
100074da  mov     ecx, dword ptr [0x10085234]
100074e0  mov     dword ptr [eax + 0x28], ecx
100074e3  mov     edx, dword ptr [0x100854a4]
100074e9  mov     eax, dword ptr [0x10085230]
100074ee  mov     dword ptr [edx + 0x2c], eax
100074f1  mov     edx, dword ptr [0x100854a4]
100074f7  mov     ecx, dword ptr [0x100865f0]
100074fd  mov     dword ptr [edx + 0x30], ecx
10007500  mov     eax, dword ptr [0x10085234]
10007505  mov     ecx, dword ptr [0x10085230]
1000750b  mov     edx, dword ptr [0x100865f0]
10007511  mov     dword ptr [0x10085480], eax
10007516  mov     dword ptr [0x100854a8], ecx
1000751c  mov     dword ptr [0x10086608], edx
10007522  jmp     0x10007548
10007524  mov     eax, dword ptr [0x100854ac]
10007529  mov     dword ptr [eax + 0x10], ebx
1000752c  mov     ecx, dword ptr [0x10086624]
10007532  push    ecx
10007533  call    dword ptr [0x1002a004]   ; GDI32.dll!CreatePalette
10007539  mov     dword ptr [0x1008662c], eax
1000753e  mov     dword ptr [0x10085490], 1
10007548  mov     edx, dword ptr [0x10086620]
1000754e  push    edx
1000754f  call    dword ptr [0x1002a140]   ; USER32.dll!GetDC
10007555  push    ebx
10007556  mov     esi, eax
10007558  mov     eax, dword ptr [0x100854a4]
1000755d  push    ebx
1000755e  push    0x10087640
10007563  push    ebx
10007564  push    eax
10007565  push    esi
10007566  call    dword ptr [0x1002a000]   ; GDI32.dll!CreateDIBSection
1000756c  mov     ecx, dword ptr [0x10086620]
10007572  push    esi
10007573  push    ecx
10007574  mov     dword ptr [0x10085484], eax
10007579  call    edi
1000757b  mov     eax, dword ptr [0x10085484]
10007580  pop     edi
10007581  cmp     eax, ebx
10007583  pop     ebp
10007584  jne     0x100075a4
10007586  push    0x1002e710   ; 'CreateDIBSection() failed\n'
1000758b  push    ebx
1000758c  call    0x10007950   ; SAL_ErrorBox
10007591  add     esp, 8
10007594  call    0x10007040   ; sub_10007040
10007599  pop     esi
1000759a  xor     eax, eax
1000759c  pop     ebx
1000759d  add     esp, 0xd4
100075a3  ret     
100075a4  mov     eax, 1
100075a9  pop     esi
100075aa  mov     dword ptr [0x10085238], eax
100075af  pop     ebx
100075b0  add     esp, 0xd4
100075b6  ret     

; ---- SAL_BlitWindow  0x100075c0, 142 bytes
100075c0  mov     eax, dword ptr [0x10086620]
100075c5  push    esi
100075c6  push    eax
100075c7  call    dword ptr [0x1002a140]   ; USER32.dll!GetDC
100075cd  mov     esi, eax
100075cf  mov     eax, dword ptr [0x10086628]
100075d4  cmp     eax, 8
100075d7  jne     0x10007603
100075d9  mov     ecx, dword ptr [0x1008662c]
100075df  push    0
100075e1  push    ecx
100075e2  push    esi
100075e3  call    dword ptr [0x1002a028]   ; GDI32.dll!SelectPalette
100075e9  mov     eax, dword ptr [0x10085490]
100075ee  test    eax, eax
100075f0  je      0x10007603
100075f2  push    esi
100075f3  mov     dword ptr [0x10085490], 0
100075fd  call    dword ptr [0x1002a024]   ; GDI32.dll!RealizePalette
10007603  push    3
10007605  push    esi
10007606  call    dword ptr [0x1002a020]   ; GDI32.dll!SetStretchBltMode
1000760c  mov     edx, dword ptr [0x100854a4]
10007612  mov     eax, dword ptr [0x10087640]
10007617  mov     ecx, dword ptr [0x10085478]
1000761d  push    0xcc0020
10007622  push    0
10007624  push    edx
10007625  push    eax
10007626  mov     eax, dword ptr [0x1008547c]
1000762b  push    eax
1000762c  push    ecx
1000762d  push    0
1000762f  push    0
10007631  push    eax
10007632  push    ecx
10007633  push    0
10007635  push    0
10007637  push    esi
10007638  call    dword ptr [0x1002a01c]   ; GDI32.dll!StretchDIBits
1000763e  mov     ecx, dword ptr [0x10086620]
10007644  push    esi
10007645  push    ecx
10007646  call    dword ptr [0x1002a144]   ; USER32.dll!ReleaseDC
1000764c  pop     esi
1000764d  ret     

; ---- SAL_Unused_Sleep  0x10007650, 23 bytes
10007650  call    0x10007ad0   ; sub_10007ad0
10007655  test    eax, eax
10007657  jne     0x10007662
10007659  push    0xa
1000765b  call    dword ptr [0x1002a058]   ; KERNEL32.dll!Sleep
10007661  ret     
10007662  jmp     0x100075c0   ; SAL_BlitWindow

; ---- sub_10007670  0x10007670, 5 bytes
10007670  jmp     0x10007650   ; SAL_Unused_Sleep

; ---- sub_10007680  0x10007680, 71 bytes
10007680  mov     eax, dword ptr [0x100865d8]
10007685  push    ebx
10007686  cdq     
10007687  and     edx, 7
1000768a  push    edi
1000768b  add     eax, edx
1000768d  mov     edi, dword ptr [0x10087640]
10007693  mov     ecx, eax
10007695  mov     al, byte ptr [esp + 0x10]
10007699  sar     ecx, 3
1000769c  imul    ecx, dword ptr [0x1008547c]
100076a3  imul    ecx, dword ptr [0x10085478]
100076aa  mov     bl, al
100076ac  mov     edx, ecx
100076ae  mov     bh, bl
100076b0  mov     eax, ebx
100076b2  shl     eax, 0x10
100076b5  mov     ax, bx
100076b8  shr     ecx, 2
100076bb  rep stosddword ptr es:[edi], eax
100076bd  mov     ecx, edx
100076bf  and     ecx, 3
100076c2  rep stosbbyte ptr es:[edi], al
100076c4  pop     edi
100076c5  pop     ebx
100076c6  ret     

; ---- sub_100076d0  0x100076d0, 48 bytes
100076d0  mov     eax, dword ptr [esp + 8]
100076d4  test    eax, eax
100076d6  je      0x100076e0
100076d8  mov     ecx, dword ptr [0x10087640]
100076de  mov     dword ptr [eax], ecx
100076e0  mov     ecx, dword ptr [esp + 0xc]
100076e4  test    ecx, ecx
100076e6  je      0x100076ff
100076e8  mov     eax, dword ptr [0x100865d8]
100076ed  cdq     
100076ee  and     edx, 7
100076f1  add     eax, edx
100076f3  sar     eax, 3
100076f6  imul    eax, dword ptr [0x10085478]
100076fd  mov     dword ptr [ecx], eax
100076ff  ret     

; ---- sub_10007700  0x10007700, 14 bytes
10007700  mov     eax, dword ptr [esp + 8]
10007704  test    eax, eax
10007706  je      0x1000770d
10007708  jmp     0x10007b60   ; sub_10007b60
1000770d  ret     

; ---- SAL_Startup  0x10007710, 323 bytes
10007710  mov     eax, dword ptr [esp + 4]
10007714  push    esi
10007715  push    edi
10007716  mov     dword ptr [0x10086630], eax
1000771b  mov     edi, 0x1002e7bc   ; 'debug.txt'
10007720  or      ecx, 0xffffffff
10007723  xor     eax, eax
10007725  push    0x408
1000772a  repne scasbal, byte ptr es:[edi]
1000772c  not     ecx
1000772e  sub     edi, ecx
10007730  mov     dword ptr [0x10087634], 1
1000773a  mov     edx, ecx
1000773c  mov     esi, edi
1000773e  mov     edi, 0x100854c8
10007743  mov     dword ptr [0x100865e8], 0xffffffff
1000774d  shr     ecx, 2
10007750  rep movsddword ptr es:[edi], dword ptr [esi]
10007752  mov     ecx, edx
10007754  and     ecx, 3
10007757  rep movsbbyte ptr es:[edi], byte ptr [esi]
10007759  xor     esi, esi
1000775b  mov     dword ptr [0x1008522c], esi
10007761  mov     dword ptr [0x100855c8], esi
10007767  mov     dword ptr [0x100854c0], esi
1000776d  mov     dword ptr [0x10085498], esi
10007773  mov     dword ptr [0x100855d4], esi
10007779  mov     dword ptr [0x10087638], esi
1000777f  mov     dword ptr [0x10085488], esi
10007785  mov     dword ptr [0x1008864c], esi
1000778b  mov     dword ptr [0x10086620], esi
10007791  mov     dword ptr [0x100855d0], esi
10007797  mov     dword ptr [0x10088648], esi
1000779d  mov     dword ptr [0x100855cc], esi
100077a3  mov     dword ptr [0x10085238], esi
100077a9  mov     dword ptr [0x100854b0], esi
100077af  mov     dword ptr [0x1008549c], esi
100077b5  mov     dword ptr [0x100865d8], esi
100077bb  mov     dword ptr [0x10085478], esi
100077c1  mov     dword ptr [0x1008547c], esi
100077c7  mov     dword ptr [0x10085490], esi
100077cd  call    0x100183aa   ; _malloc
100077d2  mov     edi, eax
100077d4  add     esp, 4
100077d7  cmp     edi, esi
100077d9  mov     dword ptr [0x10086624], edi
100077df  jne     0x100077e8
100077e1  pop     edi
100077e2  xor     eax, eax
100077e4  pop     esi
100077e5  ret     4
100077e8  mov     ecx, 0x102
100077ed  xor     eax, eax
100077ef  rep stosddword ptr es:[edi], eax
100077f1  mov     eax, dword ptr [0x10086624]
100077f6  push    0x428
100077fb  mov     word ptr [eax], 0x300
10007800  mov     ecx, dword ptr [0x10086624]
10007806  mov     word ptr [ecx + 2], 0x100
1000780c  call    0x100183aa   ; _malloc
10007811  mov     edi, eax
10007813  add     esp, 4
10007816  cmp     edi, esi
10007818  mov     dword ptr [0x100854a4], edi
1000781e  jne     0x10007836
10007820  mov     edx, dword ptr [0x10086624]
10007826  push    edx
10007827  call    0x10018362   ; sub_10018362
1000782c  add     esp, 4
1000782f  xor     eax, eax
10007831  pop     edi
10007832  pop     esi
10007833  ret     4
10007836  mov     ecx, 0x10a
1000783b  xor     eax, eax
1000783d  rep stosddword ptr es:[edi], eax
1000783f  mov     eax, dword ptr [0x100854a4]
10007844  pop     edi
10007845  mov     dword ptr [0x100854ac], eax
1000784a  mov     eax, 1
1000784f  pop     esi
10007850  ret     4

; ---- SAL_Shutdown  0x10007860, 71 bytes
10007860  mov     eax, dword ptr [0x10085238]
10007865  test    eax, eax
10007867  je      0x1000786e
10007869  call    0x10007040   ; sub_10007040
1000786e  mov     eax, dword ptr [0x100854a4]
10007873  test    eax, eax
10007875  je      0x1000788a
10007877  push    eax
10007878  call    0x10018362   ; sub_10018362
1000787d  add     esp, 4
10007880  mov     dword ptr [0x100854a4], 0
1000788a  mov     eax, dword ptr [0x10086624]
1000788f  test    eax, eax
10007891  je      0x100078a6
10007893  push    eax
10007894  call    0x10018362   ; sub_10018362
10007899  add     esp, 4
1000789c  mov     dword ptr [0x10086624], 0
100078a6  ret     

; ---- SAL_DebugPrint  0x100078b0, 160 bytes
100078b0  mov     edx, dword ptr [esp + 4]
100078b4  push    esi
100078b5  test    edx, edx
100078b7  push    edi
100078b8  je      0x100078e3
100078ba  mov     edi, edx
100078bc  or      ecx, 0xffffffff
100078bf  xor     eax, eax
100078c1  repne scasbal, byte ptr es:[edi]
100078c3  not     ecx
100078c5  dec     ecx
100078c6  cmp     ecx, 0x1000
100078cc  ja      0x100078e3
100078ce  lea     eax, [esp + 0x10]
100078d2  push    eax
100078d3  push    edx
100078d4  push    0x10086634
100078d9  call    0x10018695   ; sub_10018695
100078de  add     esp, 0xc
100078e1  jmp     0x10007908
100078e3  mov     edi, 0x1002e7cc   ; '(String missing or too large)'
100078e8  or      ecx, 0xffffffff
100078eb  xor     eax, eax
100078ed  repne scasbal, byte ptr es:[edi]
100078ef  not     ecx
100078f1  sub     edi, ecx
100078f3  mov     edx, ecx
100078f5  mov     esi, edi
100078f7  mov     edi, 0x10086634
100078fc  shr     ecx, 2
100078ff  rep movsddword ptr es:[edi], dword ptr [esi]
10007901  mov     ecx, edx
10007903  and     ecx, 3
10007906  rep movsbbyte ptr es:[edi], byte ptr [esi]
10007908  mov     eax, dword ptr [0x10086630]
1000790d  test    eax, eax
1000790f  je      0x10007942
10007911  push    0x1002e5f8
10007916  push    0x100854c8
1000791b  call    0x10018909   ; sub_10018909
10007920  mov     esi, eax
10007922  add     esp, 8
10007925  test    esi, esi
10007927  je      0x10007942
10007929  push    0x10086634
1000792e  push    0x1002e7c8
10007933  push    esi
10007934  call    0x1001889c   ; sub_1001889c
10007939  push    esi
1000793a  call    0x100186e6   ; sub_100186e6
1000793f  add     esp, 0x10
10007942  push    0x10086634
10007947  call    dword ptr [0x1002a044]   ; KERNEL32.dll!OutputDebugStringA
1000794d  pop     edi
1000794e  pop     esi
1000794f  ret     

; ---- SAL_ErrorBox  0x10007950, 161 bytes
10007950  mov     edx, dword ptr [esp + 8]
10007954  push    edi
10007955  test    edx, edx
10007957  je      0x10007982
10007959  mov     edi, edx
1000795b  or      ecx, 0xffffffff
1000795e  xor     eax, eax
10007960  repne scasbal, byte ptr es:[edi]
10007962  not     ecx
10007964  dec     ecx
10007965  cmp     ecx, 0x1000
1000796b  ja      0x10007982
1000796d  lea     eax, [esp + 0x10]
10007971  push    eax
10007972  push    edx
10007973  push    0x100855d8
10007978  call    0x10018695   ; sub_10018695
1000797d  add     esp, 0xc
10007980  jmp     0x100079a9
10007982  mov     edi, 0x1002e7cc   ; '(String missing or too large)'
10007987  or      ecx, 0xffffffff
1000798a  xor     eax, eax
1000798c  push    esi
1000798d  repne scasbal, byte ptr es:[edi]
1000798f  not     ecx
10007991  sub     edi, ecx
10007993  mov     edx, ecx
10007995  mov     esi, edi
10007997  mov     edi, 0x100855d8
1000799c  shr     ecx, 2
1000799f  rep movsddword ptr es:[edi], dword ptr [esi]
100079a1  mov     ecx, edx
100079a3  and     ecx, 3
100079a6  rep movsbbyte ptr es:[edi], byte ptr [esi]
100079a8  pop     esi
100079a9  push    0x100855d8
100079ae  push    0x1002e7c8
100079b3  call    0x100078b0   ; SAL_DebugPrint
100079b8  mov     eax, dword ptr [esp + 0x10]
100079bc  add     esp, 8
100079bf  test    eax, eax
100079c1  pop     edi
100079c2  push    0
100079c4  jne     0x100079dd
100079c6  mov     eax, dword ptr [0x10086620]
100079cb  push    0x1002e7ec   ; 'SAL Error'
100079d0  push    0x100855d8
100079d5  push    eax
100079d6  call    dword ptr [0x1002a134]   ; USER32.dll!MessageBoxA
100079dc  ret     
100079dd  mov     ecx, dword ptr [0x10086620]
100079e3  push    eax
100079e4  push    0x100855d8
100079e9  push    ecx
100079ea  call    dword ptr [0x1002a134]   ; USER32.dll!MessageBoxA
100079f0  ret     

; ---- sub_10007a00  0x10007a00, 22 bytes
10007a00  mov     eax, dword ptr [esp + 4]
10007a04  mov     dword ptr [0x10086620], eax
10007a09  mov     eax, 1
10007a0e  mov     dword ptr [0x1008522c], eax
10007a13  ret     4

; ---- SAL_TrySetDisplayMode  0x10007a20, 164 bytes
10007a20  mov     eax, dword ptr [0x10085238]
10007a25  test    eax, eax
10007a27  je      0x10007a2e
10007a29  call    0x10007040   ; sub_10007040
10007a2e  mov     ecx, dword ptr [0x10085498]
10007a34  mov     eax, 1
10007a39  cmp     ecx, eax
10007a3b  mov     ecx, dword ptr [0x10087634]
10007a41  jge     0x10007a53
10007a43  test    ecx, ecx
10007a45  je      0x10007a5c
10007a47  mov     dword ptr [0x10087634], 0
10007a51  jmp     0x10007a5c
10007a53  test    ecx, ecx
10007a55  jne     0x10007a5c
10007a57  mov     dword ptr [0x10087634], eax
10007a5c  push    ebx
10007a5d  mov     ebx, dword ptr [esp + 0xc]
10007a61  push    ebp
10007a62  mov     ebp, dword ptr [esp + 0xc]
10007a66  push    esi
10007a67  mov     esi, dword ptr [esp + 0x1c]
10007a6b  push    edi
10007a6c  mov     edi, dword ptr [esp + 0x1c]
10007a70  test    esi, esi
10007a72  je      0x10007a8a
10007a74  cmp     esi, eax
10007a76  jne     0x10007a85
10007a78  push    edi
10007a79  push    ebx
10007a7a  push    ebp
10007a7b  call    0x100070b0   ; SAL_SetDisplayMode
10007a80  add     esp, 0xc
10007a83  jmp     0x10007a8e
10007a85  cmp     esi, 2
10007a88  jne     0x10007abb
10007a8a  mov     eax, dword ptr [esp + 0x20]
10007a8e  test    eax, eax
10007a90  je      0x10007abd
10007a92  mov     ecx, dword ptr [esp + 0x24]
10007a96  mov     dword ptr [0x100865d8], edi
10007a9c  mov     dword ptr [0x1008549c], esi
10007aa2  pop     edi
10007aa3  mov     dword ptr [0x10085478], ebp
10007aa9  pop     esi
10007aaa  mov     dword ptr [0x1008547c], ebx
10007ab0  pop     ebp
10007ab1  mov     dword ptr [0x100854b0], ecx
10007ab7  pop     ebx
10007ab8  ret     0x14
10007abb  xor     eax, eax
10007abd  pop     edi
10007abe  pop     esi
10007abf  pop     ebp
10007ac0  pop     ebx
10007ac1  ret     0x14

; ---- sub_10007ad0  0x10007ad0, 6 bytes
10007ad0  mov     eax, dword ptr [0x1008522c]
10007ad5  ret     

; ---- sub_10007ae0  0x10007ae0, 121 bytes
10007ae0  call    0x10007030   ; sub_10007030
10007ae5  mov     eax, dword ptr [0x10088648]
10007aea  test    eax, eax
10007aec  je      0x10007b58
10007aee  mov     eax, dword ptr [0x100854b0]
10007af3  test    eax, eax
10007af5  je      0x10007b58
10007af7  mov     eax, dword ptr [0x1008549c]
10007afc  mov     ecx, dword ptr [0x100865d8]
10007b02  mov     edx, dword ptr [0x1008547c]
10007b08  xor     eax, 1
10007b0b  push    1
10007b0d  push    eax
10007b0e  mov     eax, dword ptr [0x10085478]
10007b13  push    ecx
10007b14  push    edx
10007b15  push    eax
10007b16  mov     dword ptr [0x10088648], 0
10007b20  call    0x10007a20   ; SAL_TrySetDisplayMode
10007b25  test    eax, eax
10007b27  jne     0x10007b58
10007b29  push    0x1002e7f8   ; 'SAL: SAL_set_display_mode() failed, restoring old mode\n'
10007b2e  call    0x100078b0   ; SAL_DebugPrint
10007b33  mov     ecx, dword ptr [0x1008549c]
10007b39  mov     edx, dword ptr [0x100865d8]
10007b3f  mov     eax, dword ptr [0x1008547c]
10007b44  add     esp, 4
10007b47  push    1
10007b49  push    ecx
10007b4a  mov     ecx, dword ptr [0x10085478]
10007b50  push    edx
10007b51  push    eax
10007b52  push    ecx
10007b53  call    0x10007a20   ; SAL_TrySetDisplayMode
10007b58  ret     

; ---- sub_10007b60  0x10007b60, 15 bytes
10007b60  mov     eax, dword ptr [0x10085238]
10007b65  test    eax, eax
10007b67  je      0x10007b6e
10007b69  jmp     0x10007650   ; SAL_Unused_Sleep
10007b6e  ret     

; ---- sub_10007b70  0x10007b70, 30 bytes
10007b70  mov     eax, dword ptr [0x10085238]
10007b75  test    eax, eax
10007b77  je      0x10007b8b
10007b79  mov     eax, dword ptr [esp + 8]
10007b7d  mov     ecx, dword ptr [esp + 4]
10007b81  push    eax
10007b82  push    ecx
10007b83  call    0x10007680   ; sub_10007680
10007b88  add     esp, 8
10007b8b  ret     8

; ---- sub_10007b90  0x10007b90, 35 bytes
10007b90  mov     eax, dword ptr [0x10085238]
10007b95  test    eax, eax
10007b97  je      0x10007bb0
10007b99  mov     eax, dword ptr [esp + 0xc]
10007b9d  mov     ecx, dword ptr [esp + 8]
10007ba1  mov     edx, dword ptr [esp + 4]
10007ba5  push    eax
10007ba6  push    ecx
10007ba7  push    edx
10007ba8  call    0x100076d0   ; sub_100076d0
10007bad  add     esp, 0xc
10007bb0  ret     0xc

; ---- sub_10007bc0  0x10007bc0, 30 bytes
10007bc0  mov     eax, dword ptr [0x10085238]
10007bc5  test    eax, eax
10007bc7  je      0x10007bdb
10007bc9  mov     eax, dword ptr [esp + 8]
10007bcd  mov     ecx, dword ptr [esp + 4]
10007bd1  push    eax
10007bd2  push    ecx
10007bd3  call    0x10007700   ; sub_10007700
10007bd8  add     esp, 8
10007bdb  ret     8

; ---- sub_10007be0  0x10007be0, 386 bytes
10007be0  mov     eax, dword ptr [0x100865d8]
10007be5  sub     esp, 0xc
10007be8  cmp     eax, 8
10007beb  push    edi
10007bec  jne     0x10007c15
10007bee  mov     eax, dword ptr [esp + 0x14]
10007bf2  test    eax, eax
10007bf4  je      0x10007bfc
10007bf6  mov     dword ptr [eax], 1
10007bfc  mov     eax, dword ptr [esp + 0x18]
10007c00  test    eax, eax
10007c02  je      0x10007d5b
10007c08  mov     dword ptr [eax], 1
10007c0e  pop     edi
10007c0f  add     esp, 0xc
10007c12  ret     0x2c
10007c15  mov     ecx, dword ptr [0x10085238]
10007c1b  push    ebx
10007c1c  push    ebp
10007c1d  push    esi
10007c1e  test    ecx, ecx
10007c20  je      0x10007c69
10007c22  mov     ecx, dword ptr [esp + 0x20]
10007c26  test    ecx, ecx
10007c28  je      0x10007c3a
10007c2a  cdq     
10007c2b  and     edx, 7
10007c2e  add     eax, edx
10007c30  sar     eax, 3
10007c33  mov     dword ptr [ecx], eax
10007c35  mov     eax, dword ptr [0x100865d8]
10007c3a  mov     ecx, dword ptr [esp + 0x24]
10007c3e  test    ecx, ecx
10007c40  je      0x10007c4d
10007c42  cdq     
10007c43  and     edx, 7
10007c46  add     eax, edx
10007c48  sar     eax, 3
10007c4b  mov     dword ptr [ecx], eax
10007c4d  mov     edx, dword ptr [0x100854a8]
10007c53  mov     esi, dword ptr [0x10086608]
10007c59  mov     ebx, dword ptr [0x10085480]
10007c5f  mov     dword ptr [esp + 0x24], edx
10007c63  mov     dword ptr [esp + 0x10], esi
10007c67  jmp     0x10007c75
10007c69  mov     ebx, dword ptr [esp + 0x20]
10007c6d  mov     esi, dword ptr [esp + 0x10]
10007c71  mov     edx, dword ptr [esp + 0x24]
10007c75  mov     ebp, dword ptr [esp + 0x20]
10007c79  mov     ecx, 0x1f
10007c7e  mov     eax, 1
10007c83  shl     eax, cl
10007c85  test    ebx, eax
10007c87  je      0x10007c8b
10007c89  mov     ebp, ecx
10007c8b  test    edx, eax
10007c8d  je      0x10007c93
10007c8f  mov     dword ptr [esp + 0x14], ecx
10007c93  test    esi, eax
10007c95  je      0x10007c9b
10007c97  mov     dword ptr [esp + 0x18], ecx
10007c9b  dec     ecx
10007c9c  jns     0x10007c7e
10007c9e  mov     dword ptr [esp + 0x20], ebp
10007ca2  xor     ecx, ecx
10007ca4  mov     edx, dword ptr [esp + 0x20]
10007ca8  mov     esi, dword ptr [esp + 0x20]
10007cac  mov     edi, dword ptr [esp + 0x20]
10007cb0  jmp     0x10007cb6
10007cb2  mov     ebp, dword ptr [esp + 0x20]
10007cb6  mov     eax, 1
10007cbb  shl     eax, cl
10007cbd  test    ebx, eax
10007cbf  je      0x10007cc6
10007cc1  mov     edx, ecx
10007cc3  sub     edx, ebp
10007cc5  inc     edx
10007cc6  mov     ebp, dword ptr [esp + 0x24]
10007cca  test    ebp, eax
10007ccc  je      0x10007cd7
10007cce  mov     ebp, dword ptr [esp + 0x14]
10007cd2  mov     esi, ecx
10007cd4  sub     esi, ebp
10007cd6  inc     esi
10007cd7  mov     ebp, dword ptr [esp + 0x10]
10007cdb  test    ebp, eax
10007cdd  je      0x10007ce8
10007cdf  mov     eax, dword ptr [esp + 0x18]
10007ce3  mov     edi, ecx
10007ce5  sub     edi, eax
10007ce7  inc     edi
10007ce8  inc     ecx
10007ce9  cmp     ecx, 0x1f
10007cec  jle     0x10007cb2
10007cee  mov     eax, dword ptr [esp + 0x28]
10007cf2  test    eax, eax
10007cf4  je      0x10007cfc
10007cf6  mov     ecx, dword ptr [esp + 0x20]
10007cfa  mov     dword ptr [eax], ecx
10007cfc  mov     eax, dword ptr [esp + 0x34]
10007d00  test    eax, eax
10007d02  je      0x10007d0a
10007d04  mov     ecx, dword ptr [esp + 0x14]
10007d08  mov     dword ptr [eax], ecx
10007d0a  mov     eax, dword ptr [esp + 0x40]
10007d0e  test    eax, eax
10007d10  je      0x10007d18
10007d12  mov     ecx, dword ptr [esp + 0x18]
10007d16  mov     dword ptr [eax], ecx
10007d18  mov     eax, dword ptr [esp + 0x2c]
10007d1c  test    eax, eax
10007d1e  je      0x10007d22
10007d20  mov     dword ptr [eax], ebx
10007d22  mov     eax, dword ptr [esp + 0x38]
10007d26  test    eax, eax
10007d28  je      0x10007d30
10007d2a  mov     ecx, dword ptr [esp + 0x24]
10007d2e  mov     dword ptr [eax], ecx
10007d30  mov     eax, dword ptr [esp + 0x44]
10007d34  test    eax, eax
10007d36  je      0x10007d3a
10007d38  mov     dword ptr [eax], ebp
10007d3a  mov     eax, dword ptr [esp + 0x30]
10007d3e  test    eax, eax
10007d40  je      0x10007d44
10007d42  mov     dword ptr [eax], edx
10007d44  mov     eax, dword ptr [esp + 0x3c]
10007d48  test    eax, eax
10007d4a  je      0x10007d4e
10007d4c  mov     dword ptr [eax], esi
10007d4e  mov     eax, dword ptr [esp + 0x48]
10007d52  pop     esi
10007d53  pop     ebp
10007d54  pop     ebx
10007d55  test    eax, eax
10007d57  je      0x10007d5b
10007d59  mov     dword ptr [eax], edi
10007d5b  pop     edi
10007d5c  add     esp, 0xc
10007d5f  ret     0x2c

; ---- sub_10007d70  0x10007d70, 919 bytes
10007d70  push    ebp
10007d71  mov     ebp, esp
10007d73  mov     eax, dword ptr [0x1014e54c]
10007d78  push    ebx
10007d79  mov     dword ptr [0x1014e5d8], eax
10007d7e  xor     eax, eax
10007d80  push    esi
10007d81  push    edi
10007d82  mov     dword ptr [0x1014e510], eax
10007d87  mov     dword ptr [0x1014e514], eax
10007d8c  mov     dword ptr [0x1014e588], eax
10007d91  mov     dword ptr [0x1014e58c], eax
10007d96  push    ebx
10007d97  push    ecx
10007d98  push    esi
10007d99  push    edi
10007d9a  mov     ebx, dword ptr [ebp + 8]
10007d9d  mov     ecx, dword ptr [ebp + 0xc]
10007da0  mov     eax, dword ptr [ebx]
10007da2  mov     edx, dword ptr [ecx]
10007da4  sub     edx, eax
10007da6  jle     0x100080fe
10007dac  mov     esi, eax
10007dae  inc     edx
10007daf  shl     eax, 1
10007db1  add     dword ptr [0x1014e5d8], eax
10007db7  test    esi, 1
10007dbd  je      0x10007eeb
10007dc3  fld     dword ptr [ebx + 0x10]
10007dc6  fmul    dword ptr [0x1002e27c]
10007dcc  fld     dword ptr [ebx + 0x14]
10007dcf  fmul    dword ptr [0x1002e27c]
10007dd5  fld     dword ptr [ebx + 0x1c]
10007dd8  fld     dword ptr [ebx + 0x20]
10007ddb  fld     dword ptr [ebx + 0x24]
10007dde  fxch    st(4)
10007de0  fistp   dword ptr [0x10088668]
10007de6  fxch    st(2)
10007de8  fistp   dword ptr [0x1008866c]
10007dee  mov     dword ptr [0x1014e4fc], edx
10007df4  mov     ecx, dword ptr [0x1014e5b4]
10007dfa  mov     ebx, dword ptr [0x1014e564]
10007e00  mov     esi, dword ptr [0x1014e5ac]
10007e06  mov     edi, dword ptr [0x1008866c]
10007e0c  mov     edx, dword ptr [0x10088668]
10007e12  shr     edi, cl
10007e14  shr     edx, 0x10
10007e17  xor     eax, eax
10007e19  and     edi, ebx
10007e1b  and     edx, esi
10007e1d  add     edi, edx
10007e1f  add     edi, dword ptr [0x1014e56c]
10007e25  mov     ax, word ptr [edi*2]
10007e2d  mov     ebx, eax
10007e2f  and     eax, 0x7c007c00
10007e34  mov     ecx, ebx
10007e36  and     ebx, 0x3e003e0
10007e3c  mov     dword ptr [0x1014e588], eax
10007e41  and     ecx, 0x1f001f
10007e47  mov     dword ptr [0x1014e510], ebx
10007e4d  mov     dword ptr [0x1014e548], ecx
10007e53  fimul   dword ptr [0x1014e588]
10007e59  fxch    st(1)
10007e5b  fimul   dword ptr [0x1014e510]
10007e61  fxch    st(1)
10007e63  fadd    qword ptr [0x1014e5d0]
10007e69  fxch    st(2)
10007e6b  fimul   dword ptr [0x1014e548]
10007e71  fxch    st(1)
10007e73  fadd    qword ptr [0x1014e5d0]
10007e79  fxch    st(2)
10007e7b  fstp    qword ptr [0x1014e4b0]
10007e81  fadd    qword ptr [0x1014e5d0]
10007e87  fxch    st(1)
10007e89  fstp    qword ptr [0x1014e500]
10007e8f  mov     edx, dword ptr [0x1014e4b0]
10007e95  mov     eax, dword ptr [0x1014e500]
10007e9a  and     edx, 0x7c007c00
10007ea0  and     eax, 0x3e003e0
10007ea5  fstp    qword ptr [0x1014e4b0]
10007eab  mov     ecx, dword ptr [0x1014e5d8]
10007eb1  mov     ebx, dword ptr [0x1014e4b0]
10007eb7  and     ebx, 0x1f001f
10007ebd  or      edx, eax
10007ebf  add     dword ptr [0x1014e5d8], 2
10007ec6  or      edx, ebx
10007ec8  mov     ebx, dword ptr [ebp + 8]
10007ecb  mov     word ptr [ecx], dx
10007ece  mov     edx, dword ptr [0x1014e4fc]
10007ed4  mov     ecx, dword ptr [ebp + 0xc]
10007ed7  dec     edx
10007ed8  je      0x100080fe
10007ede  mov     esi, edx
10007ee0  and     esi, 1
10007ee3  sub     edx, esi
10007ee5  je      0x100080fe
10007eeb  mov     dword ptr [0x1014e4fc], edx
10007ef1  shr     edx, 1
10007ef3  fild    dword ptr [0x1014e4fc]
10007ef9  mov     dword ptr [0x1014e4fc], edx
10007eff  fld     dword ptr [ecx + 0x10]
10007f02  fld     dword ptr [ebx + 0x10]
10007f05  fsub    st(1), st(0)
10007f07  fld     dword ptr [ecx + 0x14]
10007f0a  fxch    st(1)
10007f0c  fmul    dword ptr [0x1002e27c]
10007f12  fld     dword ptr [ebx + 0x14]
10007f15  fsub    st(2), st(0)
10007f17  fild    dword ptr [ecx + 0x44]
10007f1a  fxch    st(3)
10007f1c  fmul    dword ptr [0x1002e27c]
10007f22  fild    dword ptr [ebx + 0x44]
10007f25  fsub    st(4), st(0)
10007f27  fxch    st(5)
10007f29  fmul    dword ptr [0x1002e27c]
10007f2f  fxch    st(2)
10007f31  fmul    dword ptr [0x1002e27c]
10007f37  fxch    st(3)
10007f39  fistp   dword ptr [0x10088668]
10007f3f  fxch    st(2)
10007f41  fistp   dword ptr [0x1008866c]
10007f47  fld1    
10007f49  fdivrp  st(5)
10007f4b  fmul    st(4)
10007f4d  fild    dword ptr [ecx + 0x48]
10007f50  fild    dword ptr [ebx + 0x48]
10007f53  fsub    st(1), st(0)
10007f55  fxch    st(2)
10007f57  fistp   dword ptr [0x10088674]
10007f5d  fild    dword ptr [ecx + 0x4c]
10007f60  fild    dword ptr [ebx + 0x4c]
10007f63  fsub    st(1), st(0)
10007f65  fxch    st(4)
10007f67  fmul    st(7)
10007f69  fxch    st(7)
10007f6b  fmul    dword ptr [0x1002a224]
10007f71  fxch    st(7)
10007f73  fxch    st(5)
10007f75  fmul    st(7)
10007f77  frndint 
10007f79  fxch    st(2)
10007f7b  fmul    st(7)
10007f7d  frndint 
10007f7f  fxch    st(7)
10007f81  fmulp   st(1)
10007f83  frndint 
10007f85  fxch    st(4)
10007f87  fistp   dword ptr [0x10088678]
10007f8d  push    ebp
10007f8e  mov     ecx, dword ptr [0x1014e5b4]
10007f94  mov     ebx, dword ptr [0x1014e564]
10007f9a  mov     ebp, dword ptr [0x1014e5ac]
10007fa0  mov     edi, dword ptr [0x1008866c]
10007fa6  mov     edx, dword ptr [0x10088668]
10007fac  mov     esi, edi
10007fae  mov     eax, edx
10007fb0  shr     edi, cl
10007fb2  add     esi, dword ptr [0x10088678]
10007fb8  shr     edx, 0x10
10007fbb  add     eax, dword ptr [0x10088674]
10007fc1  and     edi, ebx
10007fc3  and     edx, ebp
10007fc5  add     edi, edx
10007fc7  mov     edx, eax
10007fc9  add     edi, dword ptr [0x1014e56c]
10007fcf  add     eax, dword ptr [0x10088674]
10007fd5  mov     dword ptr [0x10088668], eax
10007fda  mov     ax, word ptr [edi*2]
10007fe2  mov     edi, esi
10007fe4  add     esi, dword ptr [0x10088678]
10007fea  shr     edx, 0x10
10007fed  mov     dword ptr [0x1008866c], esi
10007ff3  shr     edi, cl
10007ff5  and     edx, ebp
10007ff7  mov     esi, dword ptr [0x1014e56c]
10007ffd  and     edi, ebx
10007fff  shl     eax, 0x10
10008002  add     esi, edx
10008004  add     esi, edi
10008006  mov     ax, word ptr [esi*2]
1000800e  mov     ebx, eax
10008010  and     eax, 0x7c007c00
10008015  mov     ecx, ebx
10008017  and     ebx, 0x3e003e0
1000801d  mov     dword ptr [0x1014e588], eax
10008022  and     ecx, 0x1f001f
10008028  mov     dword ptr [0x1014e510], ebx
1000802e  mov     dword ptr [0x1014e548], ecx
10008034  fild    qword ptr [0x1014e588]
1000803a  fmul    st(5)
1000803c  fild    qword ptr [0x1014e510]
10008042  fmul    st(3)
10008044  fxch    st(6)
10008046  fadd    st(2)
10008048  fxch    st(3)
1000804a  fadd    st(7)
1000804c  fxch    st(6)
1000804e  fadd    qword ptr [0x1014e5d0]
10008054  fxch    st(1)
10008056  fadd    qword ptr [0x1014e5d0]
1000805c  fxch    st(1)
1000805e  fstp    qword ptr [0x1014e4b0]
10008064  fstp    qword ptr [0x1014e500]
1000806a  mov     edx, dword ptr [0x1014e4b0]
10008070  mov     eax, dword ptr [0x1014e500]
10008075  fild    dword ptr [0x1014e548]
1000807b  fmul    st(3)
1000807d  fxch    st(3)
1000807f  fadd    st(4)
10008081  fxch    st(3)
10008083  fadd    qword ptr [0x1014e5d0]
10008089  and     edx, 0x3e003e0
1000808f  and     eax, 0x7c007c00
10008094  fstp    qword ptr [0x1014e4b0]
1000809a  fstp    qword ptr [0x1014e500]
100080a0  mov     edi, edx
100080a2  mov     ebx, dword ptr [0x1014e4b0]
100080a8  or      edi, eax
100080aa  mov     ebp, dword ptr [0x1014e5d8]
100080b0  and     ebx, 0x1f001f
100080b6  fxch    st(3)
100080b8  or      edi, ebx
100080ba  fld     qword ptr [0x1014e500]
100080c0  rol     edi, 0x10
100080c3  add     dword ptr [0x1014e5d8], 4
100080ca  mov     dword ptr [ebp], edi
100080cd  dec     dword ptr [0x1014e4fc]
100080d3  jne     0x10007f8e
100080d9  pop     ebp
100080da  fstp    dword ptr [0x10088668]
100080e0  fstp    dword ptr [0x1008866c]
100080e6  fstp    dword ptr [0x10088668]
100080ec  fstp    dword ptr [0x1008866c]
100080f2  fstp    dword ptr [0x10088668]
100080f8  fstp    dword ptr [0x1008866c]
100080fe  pop     edi
100080ff  pop     esi
10008100  pop     ecx
10008101  pop     ebx
10008102  pop     edi
10008103  pop     esi
10008104  pop     ebx
10008105  pop     ebp
10008106  ret     

; ---- sub_10008110  0x10008110, 949 bytes
10008110  push    ebp
10008111  mov     ebp, esp
10008113  mov     eax, dword ptr [0x1014e54c]
10008118  push    ebx
10008119  mov     dword ptr [0x1014e5d8], eax
1000811e  xor     eax, eax
10008120  push    esi
10008121  push    edi
10008122  mov     dword ptr [0x1014e510], eax
10008127  mov     dword ptr [0x1014e514], eax
1000812c  mov     dword ptr [0x1014e588], eax
10008131  mov     dword ptr [0x1014e58c], eax
10008136  push    ebx
10008137  push    ecx
10008138  push    esi
10008139  push    edi
1000813a  mov     ebx, dword ptr [ebp + 8]
1000813d  mov     ecx, dword ptr [ebp + 0xc]
10008140  mov     eax, dword ptr [ebx]
10008142  mov     edx, dword ptr [ecx]
10008144  sub     edx, eax
10008146  jle     0x100084bc
1000814c  mov     esi, eax
1000814e  inc     edx
1000814f  shl     eax, 1
10008151  add     dword ptr [0x1014e5d8], eax
10008157  test    esi, 1
1000815d  je      0x1000829b
10008163  fld     dword ptr [ebx + 0x10]
10008166  fmul    dword ptr [0x1002e27c]
1000816c  fld     dword ptr [ebx + 0x14]
1000816f  fmul    dword ptr [0x1002e27c]
10008175  fild    dword ptr [ebx + 0x44]
10008178  fild    dword ptr [ebx + 0x48]
1000817b  fild    dword ptr [ebx + 0x4c]
1000817e  fxch    st(4)
10008180  fistp   dword ptr [0x10088668]
10008186  fxch    st(2)
10008188  fistp   dword ptr [0x1008866c]
1000818e  mov     dword ptr [0x1014e4fc], edx
10008194  mov     ecx, dword ptr [0x1014e5b4]
1000819a  mov     ebx, dword ptr [0x1014e564]
100081a0  mov     esi, dword ptr [0x1014e5ac]
100081a6  mov     edi, dword ptr [0x1008866c]
100081ac  mov     edx, dword ptr [0x10088668]
100081b2  shr     edi, cl
100081b4  shr     edx, 0x10
100081b7  xor     eax, eax
100081b9  and     edi, ebx
100081bb  and     edx, esi
100081bd  add     edi, edx
100081bf  add     edi, dword ptr [0x1014e56c]
100081c5  mov     ax, word ptr [edi*2]
100081cd  mov     word ptr [0x1014e544], ax
100081d3  mov     ebx, eax
100081d5  and     eax, 0x7c007c00
100081da  mov     ecx, ebx
100081dc  and     ebx, 0x3e003e0
100081e2  mov     dword ptr [0x1014e588], eax
100081e7  and     ecx, 0x1f001f
100081ed  mov     dword ptr [0x1014e510], ebx
100081f3  mov     dword ptr [0x1014e548], ecx
100081f9  fimul   dword ptr [0x1014e588]
100081ff  fxch    st(1)
10008201  fimul   dword ptr [0x1014e510]
10008207  fxch    st(1)
10008209  fadd    qword ptr [0x1014e5d0]
1000820f  fxch    st(2)
10008211  fimul   dword ptr [0x1014e548]
10008217  fxch    st(1)
10008219  fadd    qword ptr [0x1014e5d0]
1000821f  fxch    st(2)
10008221  fstp    qword ptr [0x1014e4b0]
10008227  fadd    qword ptr [0x1014e5d0]
1000822d  fxch    st(1)
1000822f  fstp    qword ptr [0x1014e500]
10008235  mov     edx, dword ptr [0x1014e4b0]
1000823b  mov     eax, dword ptr [0x1014e500]
10008240  and     edx, 0x7c007c00
10008246  and     eax, 0x3e003e0
1000824b  fstp    qword ptr [0x1014e4b0]
10008251  mov     ecx, dword ptr [0x1014e5d8]
10008257  mov     ebx, dword ptr [0x1014e4b0]
1000825d  and     ebx, 0x1f001f
10008263  or      edx, eax
10008265  add     dword ptr [0x1014e5d8], 2
1000826c  or      edx, ebx
1000826e  mov     ebx, dword ptr [ebp + 8]
10008271  cmp     word ptr [0x1014e544], 1
10008279  je      0x1000827e
1000827b  mov     word ptr [ecx], dx
1000827e  mov     edx, dword ptr [0x1014e4fc]
10008284  mov     ecx, dword ptr [ebp + 0xc]
10008287  dec     edx
10008288  je      0x100084bc
1000828e  mov     esi, edx
10008290  and     esi, 1
10008293  sub     edx, esi
10008295  je      0x100084bc
1000829b  mov     dword ptr [0x1014e4fc], edx
100082a1  shr     edx, 1
100082a3  fild    dword ptr [0x1014e4fc]
100082a9  mov     dword ptr [0x1014e4fc], edx
100082af  fld     dword ptr [ecx + 0x10]
100082b2  fld     dword ptr [ebx + 0x10]
100082b5  fsub    st(1), st(0)
100082b7  fld     dword ptr [ecx + 0x14]
100082ba  fxch    st(1)
100082bc  fmul    dword ptr [0x1002e27c]
100082c2  fld     dword ptr [ebx + 0x14]
100082c5  fsub    st(2), st(0)
100082c7  fild    dword ptr [ecx + 0x44]
100082ca  fxch    st(3)
100082cc  fmul    dword ptr [0x1002e27c]
100082d2  fild    dword ptr [ebx + 0x44]
100082d5  fsub    st(4), st(0)
100082d7  fxch    st(5)
100082d9  fmul    dword ptr [0x1002e27c]
100082df  fxch    st(2)
100082e1  fmul    dword ptr [0x1002e27c]
100082e7  fxch    st(3)
100082e9  fistp   dword ptr [0x10088668]
100082ef  fxch    st(2)
100082f1  fistp   dword ptr [0x1008866c]
100082f7  fld1    
100082f9  fdivrp  st(5)
100082fb  fmul    st(4)
100082fd  fild    dword ptr [ecx + 0x48]
10008300  fild    dword ptr [ebx + 0x48]
10008303  fsub    st(1), st(0)
10008305  fxch    st(2)
10008307  fistp   dword ptr [0x10088674]
1000830d  fild    dword ptr [ecx + 0x4c]
10008310  fild    dword ptr [ebx + 0x4c]
10008313  fsub    st(1), st(0)
10008315  fxch    st(4)
10008317  fmul    st(7)
10008319  fxch    st(7)
1000831b  fmul    dword ptr [0x1002a224]
10008321  fxch    st(7)
10008323  fxch    st(5)
10008325  fmul    st(7)
10008327  frndint 
10008329  fxch    st(2)
1000832b  fmul    st(7)
1000832d  frndint 
1000832f  fxch    st(7)
10008331  fmulp   st(1)
10008333  frndint 
10008335  fxch    st(4)
10008337  fistp   dword ptr [0x10088678]
1000833d  push    ebp
1000833e  mov     ecx, dword ptr [0x1014e5b4]
10008344  mov     ebx, dword ptr [0x1014e564]
1000834a  mov     ebp, dword ptr [0x1014e5ac]
10008350  mov     edi, dword ptr [0x1008866c]
10008356  mov     edx, dword ptr [0x10088668]
1000835c  mov     esi, edi
1000835e  mov     eax, edx
10008360  shr     edi, cl
10008362  add     esi, dword ptr [0x10088678]
10008368  shr     edx, 0x10
1000836b  add     eax, dword ptr [0x10088674]
10008371  and     edi, ebx
10008373  and     edx, ebp
10008375  add     edi, edx
10008377  mov     edx, eax
10008379  add     edi, dword ptr [0x1014e56c]
1000837f  add     eax, dword ptr [0x10088674]
10008385  mov     dword ptr [0x10088668], eax
1000838a  mov     ax, word ptr [edi*2]
10008392  mov     edi, esi
10008394  add     esi, dword ptr [0x10088678]
1000839a  shr     edx, 0x10
1000839d  mov     dword ptr [0x1008866c], esi
100083a3  shr     edi, cl
100083a5  and     edx, ebp
100083a7  mov     esi, dword ptr [0x1014e56c]
100083ad  and     edi, ebx
100083af  shl     eax, 0x10
100083b2  add     esi, edx
100083b4  add     esi, edi
100083b6  mov     ax, word ptr [esi*2]
100083be  mov     dword ptr [0x1014e544], eax
100083c3  mov     ebx, eax
100083c5  and     eax, 0x7c007c00
100083ca  mov     ecx, ebx
100083cc  and     ebx, 0x3e003e0
100083d2  mov     dword ptr [0x1014e588], eax
100083d7  and     ecx, 0x1f001f
100083dd  mov     dword ptr [0x1014e510], ebx
100083e3  mov     dword ptr [0x1014e548], ecx
100083e9  fild    qword ptr [0x1014e588]
100083ef  fmul    st(5)
100083f1  fild    qword ptr [0x1014e510]
100083f7  fmul    st(3)
100083f9  fxch    st(6)
100083fb  fadd    st(2)
100083fd  fxch    st(3)
100083ff  fadd    st(7)
10008401  fxch    st(6)
10008403  fadd    qword ptr [0x1014e5d0]
10008409  fxch    st(1)
1000840b  fadd    qword ptr [0x1014e5d0]
10008411  fxch    st(1)
10008413  fstp    qword ptr [0x1014e4b0]
10008419  fstp    qword ptr [0x1014e500]
1000841f  mov     edx, dword ptr [0x1014e4b0]
10008425  mov     eax, dword ptr [0x1014e500]
1000842a  fild    dword ptr [0x1014e548]
10008430  fmul    st(3)
10008432  fxch    st(3)
10008434  fadd    st(4)
10008436  fxch    st(3)
10008438  fadd    qword ptr [0x1014e5d0]
1000843e  and     edx, 0x3e003e0
10008444  and     eax, 0x7c007c00
10008449  fstp    qword ptr [0x1014e4b0]
1000844f  fstp    qword ptr [0x1014e500]
10008455  mov     edi, edx
10008457  mov     ebx, dword ptr [0x1014e4b0]
1000845d  or      edi, eax
1000845f  mov     ebp, dword ptr [0x1014e5d8]
10008465  and     ebx, 0x1f001f
1000846b  fxch    st(3)
1000846d  fld     qword ptr [0x1014e500]
10008473  or      edi, ebx
10008475  add     dword ptr [0x1014e5d8], 4
1000847c  cmp     dword ptr [0x1014e544], 0x10001
10008486  je      0x1000848b
10008488  mov     dword ptr [ebp], edi
1000848b  dec     dword ptr [0x1014e4fc]
10008491  jne     0x1000833e
10008497  pop     ebp
10008498  fstp    dword ptr [0x10088668]
1000849e  fstp    dword ptr [0x1008866c]
100084a4  fstp    dword ptr [0x10088668]
100084aa  fstp    dword ptr [0x1008866c]
100084b0  fstp    dword ptr [0x10088668]
100084b6  fstp    dword ptr [0x1008866c]
100084bc  pop     edi
100084bd  pop     esi
100084be  pop     ecx
100084bf  pop     ebx
100084c0  pop     edi
100084c1  pop     esi
100084c2  pop     ebx
100084c3  pop     ebp
100084c4  ret     

; ---- sub_100084d0  0x100084d0, 1052 bytes
100084d0  push    ebp
100084d1  mov     ebp, esp
100084d3  mov     eax, dword ptr [0x1014e54c]
100084d8  push    ebx
100084d9  mov     dword ptr [0x1014e5d8], eax
100084de  xor     eax, eax
100084e0  push    esi
100084e1  push    edi
100084e2  mov     dword ptr [0x1014e510], eax
100084e7  mov     dword ptr [0x1014e514], eax
100084ec  mov     dword ptr [0x1014e588], eax
100084f1  mov     dword ptr [0x1014e58c], eax
100084f6  push    ebx
100084f7  push    ecx
100084f8  push    esi
100084f9  push    edi
100084fa  mov     ebx, dword ptr [ebp + 8]
100084fd  mov     ecx, dword ptr [ebp + 0xc]
10008500  mov     eax, dword ptr [ebx]
10008502  mov     edx, dword ptr [ecx]
10008504  sub     edx, eax
10008506  jle     0x100088e3
1000850c  mov     esi, eax
1000850e  inc     edx
1000850f  shl     eax, 1
10008511  add     dword ptr [0x1014e5d8], eax
10008517  add     dword ptr [0x10067a04], eax
1000851d  test    esi, 1
10008523  je      0x10008677
10008529  fld     dword ptr [ebx + 0x10]
1000852c  fmul    dword ptr [0x1002e27c]
10008532  fld     dword ptr [ebx + 0x14]
10008535  fmul    dword ptr [0x1002e27c]
1000853b  fild    dword ptr [ebx + 0x44]
1000853e  fild    dword ptr [ebx + 0x48]
10008541  fild    dword ptr [ebx + 0x4c]
10008544  fxch    st(4)
10008546  fistp   dword ptr [0x10088668]
1000854c  fxch    st(2)
1000854e  fistp   dword ptr [0x1008866c]
10008554  fld     dword ptr [ebx + 0x18]
10008557  fistp   dword ptr [0x10088670]
1000855d  mov     dword ptr [0x1014e4fc], edx
10008563  mov     ecx, dword ptr [0x1014e5b4]
10008569  mov     ebx, dword ptr [0x1014e564]
1000856f  mov     esi, dword ptr [0x1014e5ac]
10008575  mov     edi, dword ptr [0x1008866c]
1000857b  mov     edx, dword ptr [0x10088668]
10008581  shr     edi, cl
10008583  shr     edx, 0x10
10008586  xor     eax, eax
10008588  and     edi, ebx
1000858a  and     edx, esi
1000858c  add     edi, edx
1000858e  add     edi, dword ptr [0x1014e56c]
10008594  mov     ax, word ptr [edi*2]
1000859c  mov     ebx, eax
1000859e  and     eax, 0x7c007c00
100085a3  mov     ecx, ebx
100085a5  and     ebx, 0x3e003e0
100085ab  mov     dword ptr [0x1014e588], eax
100085b0  and     ecx, 0x1f001f
100085b6  mov     dword ptr [0x1014e510], ebx
100085bc  mov     dword ptr [0x1014e548], ecx
100085c2  fimul   dword ptr [0x1014e588]
100085c8  fxch    st(1)
100085ca  fimul   dword ptr [0x1014e510]
100085d0  fxch    st(1)
100085d2  fadd    qword ptr [0x1014e5d0]
100085d8  fxch    st(2)
100085da  fimul   dword ptr [0x1014e548]
100085e0  fxch    st(1)
100085e2  fadd    qword ptr [0x1014e5d0]
100085e8  fxch    st(2)
100085ea  fstp    qword ptr [0x1014e4b0]
100085f0  fadd    qword ptr [0x1014e5d0]
100085f6  fxch    st(1)
100085f8  fstp    qword ptr [0x1014e500]
100085fe  mov     edx, dword ptr [0x1014e4b0]
10008604  mov     eax, dword ptr [0x1014e500]
10008609  and     edx, 0x7c007c00
1000860f  and     eax, 0x3e003e0
10008614  fstp    qword ptr [0x1014e4b0]
1000861a  mov     ecx, dword ptr [0x1014e5d8]
10008620  mov     ebx, dword ptr [0x1014e4b0]
10008626  mov     esi, dword ptr [0x10088670]
1000862c  and     ebx, 0x1f001f
10008632  shr     esi, 0x10
10008635  or      edx, eax
10008637  mov     eax, dword ptr [0x10067a04]
1000863c  add     dword ptr [0x1014e5d8], 2
10008643  cmp     word ptr [eax], si
10008646  jg      0x10008650
10008648  or      edx, ebx
1000864a  mov     word ptr [eax], si
1000864d  mov     word ptr [ecx], dx
10008650  mov     ebx, dword ptr [ebp + 8]
10008653  mov     edx, dword ptr [0x1014e4fc]
10008659  add     dword ptr [0x10067a04], 2
10008660  mov     ecx, dword ptr [ebp + 0xc]
10008663  dec     edx
10008664  je      0x100088e3
1000866a  mov     esi, edx
1000866c  and     esi, 1
1000866f  sub     edx, esi
10008671  je      0x100088e3
10008677  mov     dword ptr [0x1014e4fc], edx
1000867d  shr     edx, 1
1000867f  fild    dword ptr [0x1014e4fc]
10008685  mov     dword ptr [0x1014e4fc], edx
1000868b  fld     dword ptr [ecx + 0x10]
1000868e  fld     dword ptr [ebx + 0x10]
10008691  fsub    st(1), st(0)
10008693  fld     dword ptr [ecx + 0x14]
10008696  fxch    st(1)
10008698  fmul    dword ptr [0x1002e27c]
1000869e  fld     dword ptr [ebx + 0x14]
100086a1  fsub    st(2), st(0)
100086a3  fild    dword ptr [ecx + 0x44]
100086a6  fxch    st(3)
100086a8  fmul    dword ptr [0x1002e27c]
100086ae  fild    dword ptr [ebx + 0x44]
100086b1  fsub    st(4), st(0)
100086b3  fxch    st(5)
100086b5  fmul    dword ptr [0x1002e27c]
100086bb  fxch    st(2)
100086bd  fmul    dword ptr [0x1002e27c]
100086c3  fxch    st(3)
100086c5  fistp   dword ptr [0x10088668]
100086cb  fxch    st(2)
100086cd  fistp   dword ptr [0x1008866c]
100086d3  fld1    
100086d5  fdivrp  st(5)
100086d7  fmul    st(4)
100086d9  fild    dword ptr [ecx + 0x48]
100086dc  fild    dword ptr [ebx + 0x48]
100086df  fsub    st(1), st(0)
100086e1  fxch    st(2)
100086e3  fistp   dword ptr [0x10088674]
100086e9  fild    dword ptr [ecx + 0x4c]
100086ec  fild    dword ptr [ebx + 0x4c]
100086ef  fsub    st(1), st(0)
100086f1  fxch    st(4)
100086f3  fmul    st(7)
100086f5  fxch    st(7)
100086f7  fmul    dword ptr [0x1002a224]
100086fd  fxch    st(7)
100086ff  fxch    st(5)
10008701  fmul    st(7)
10008703  frndint 
10008705  fxch    st(2)
10008707  fmul    st(7)
10008709  frndint 
1000870b  fxch    st(1)
1000870d  fmul    st(7)
1000870f  frndint 
10008711  fxch    st(5)
10008713  fistp   dword ptr [0x10088678]
10008719  fld     dword ptr [ecx + 0x18]
1000871c  fsub    dword ptr [ebx + 0x18]
1000871f  fxch    st(7)
10008721  fmulp   st(7)
10008723  fld     dword ptr [ebx + 0x18]
10008726  fxch    st(7)
10008728  fistp   dword ptr [0x10088680]
1000872e  fxch    st(6)
10008730  fistp   dword ptr [0x10088670]
10008736  push    ebp
10008737  mov     ebx, dword ptr [0x10088680]
1000873d  add     dword ptr [0x10088670], ebx
10008743  mov     ecx, dword ptr [0x1014e5b4]
10008749  mov     edi, dword ptr [0x10088670]
1000874f  shr     edi, 0x10
10008752  mov     ebx, dword ptr [0x1014e564]
10008758  mov     ebp, dword ptr [0x1014e5ac]
1000875e  mov     edx, dword ptr [0x10088668]
10008764  mov     word ptr [0x1008867c], di
1000876b  mov     eax, edx
1000876d  shr     edx, 0x10
10008770  mov     edi, dword ptr [0x1008866c]
10008776  add     eax, dword ptr [0x10088674]
1000877c  mov     esi, edi
1000877e  shr     edi, cl
10008780  add     esi, dword ptr [0x10088678]
10008786  and     edi, ebx
10008788  and     edx, ebp
1000878a  add     edi, edx
1000878c  mov     edx, eax
1000878e  add     edi, dword ptr [0x1014e56c]
10008794  add     eax, dword ptr [0x10088674]
1000879a  mov     dword ptr [0x10088668], eax
1000879f  mov     ax, word ptr [edi*2]
100087a7  mov     edi, esi
100087a9  add     esi, dword ptr [0x10088678]
100087af  shr     edx, 0x10
100087b2  mov     dword ptr [0x1008866c], esi
100087b8  shr     edi, cl
100087ba  and     edx, ebp
100087bc  mov     esi, dword ptr [0x1014e56c]
100087c2  and     edi, ebx
100087c4  shl     eax, 0x10
100087c7  add     esi, edx
100087c9  add     esi, edi
100087cb  mov     ax, word ptr [esi*2]
100087d3  mov     ebx, eax
100087d5  and     eax, 0x7c007c00
100087da  mov     ecx, ebx
100087dc  and     ebx, 0x3e003e0
100087e2  mov     dword ptr [0x1014e588], eax
100087e7  and     ecx, 0x1f001f
100087ed  mov     dword ptr [0x1014e510], ebx
100087f3  mov     dword ptr [0x1014e548], ecx
100087f9  fild    qword ptr [0x1014e588]
100087ff  fmul    st(5)
10008801  fild    qword ptr [0x1014e510]
10008807  fmul    st(3)
10008809  fxch    st(6)
1000880b  fadd    st(2)
1000880d  fxch    st(3)
1000880f  fadd    st(7)
10008811  fxch    st(6)
10008813  fadd    qword ptr [0x1014e5d0]
10008819  fxch    st(1)
1000881b  fadd    qword ptr [0x1014e5d0]
10008821  fxch    st(1)
10008823  fstp    qword ptr [0x1014e4b0]
10008829  fstp    qword ptr [0x1014e500]
1000882f  mov     edx, dword ptr [0x1014e4b0]
10008835  mov     eax, dword ptr [0x1014e500]
1000883a  fild    dword ptr [0x1014e548]
10008840  fmul    st(3)
10008842  fxch    st(3)
10008844  fadd    st(4)
10008846  fxch    st(3)
10008848  fadd    qword ptr [0x1014e5d0]
1000884e  and     edx, 0x3e003e0
10008854  and     eax, 0x7c007c00
10008859  fstp    qword ptr [0x1014e4b0]
1000885f  fstp    qword ptr [0x1014e500]
10008865  mov     edi, edx
10008867  mov     ebx, dword ptr [0x1014e4b0]
1000886d  or      edi, eax
1000886f  mov     ebp, dword ptr [0x1014e5d8]
10008875  and     ebx, 0x1f001f
1000887b  fxch    st(3)
1000887d  fld     qword ptr [0x1014e500]
10008883  mov     si, word ptr [0x1008867c]
1000888a  add     dword ptr [0x1014e5d8], 4
10008891  mov     ecx, dword ptr [0x10067a04]
10008897  or      edi, ebx
10008899  cmp     word ptr [ecx], si
1000889c  jg      0x100088ab
1000889e  rol     edi, 0x10
100088a1  mov     word ptr [ecx], si
100088a4  mov     dword ptr [ebp], edi
100088a7  mov     word ptr [ecx + 2], si
100088ab  add     dword ptr [0x10067a04], 4
100088b2  dec     dword ptr [0x1014e4fc]
100088b8  jne     0x10008737
100088be  pop     ebp
100088bf  fstp    dword ptr [0x10088668]
100088c5  fstp    dword ptr [0x1008866c]
100088cb  fstp    dword ptr [0x10088668]
100088d1  fstp    dword ptr [0x1008866c]
100088d7  fstp    dword ptr [0x10088668]
100088dd  fstp    dword ptr [0x1008866c]
100088e3  pop     edi
100088e4  pop     esi
100088e5  pop     ecx
100088e6  pop     ebx
100088e7  pop     edi
100088e8  pop     esi
100088e9  pop     ebx
100088ea  pop     ebp
100088eb  ret     

; ---- sub_100088f0  0x100088f0, 1042 bytes
100088f0  push    ebp
100088f1  mov     ebp, esp
100088f3  mov     eax, dword ptr [0x1014e54c]
100088f8  push    ebx
100088f9  mov     dword ptr [0x1014e5d8], eax
100088fe  xor     eax, eax
10008900  push    esi
10008901  push    edi
10008902  mov     dword ptr [0x1014e510], eax
10008907  mov     dword ptr [0x1014e514], eax
1000890c  mov     dword ptr [0x1014e588], eax
10008911  mov     dword ptr [0x1014e58c], eax
10008916  push    ebx
10008917  push    ecx
10008918  push    esi
10008919  push    edi
1000891a  mov     ebx, dword ptr [ebp + 8]
1000891d  mov     ecx, dword ptr [ebp + 0xc]
10008920  mov     eax, dword ptr [ebx]
10008922  mov     edx, dword ptr [ecx]
10008924  sub     edx, eax
10008926  jle     0x10008cf9
1000892c  mov     esi, eax
1000892e  inc     edx
1000892f  shl     eax, 1
10008931  add     dword ptr [0x1014e5d8], eax
10008937  add     dword ptr [0x10067a04], eax
1000893d  test    esi, 1
10008943  je      0x10008a94
10008949  fld     dword ptr [ebx + 0x10]
1000894c  fmul    dword ptr [0x1002e27c]
10008952  fld     dword ptr [ebx + 0x14]
10008955  fmul    dword ptr [0x1002e27c]
1000895b  fild    dword ptr [ebx + 0x44]
1000895e  fild    dword ptr [ebx + 0x48]
10008961  fild    dword ptr [ebx + 0x4c]
10008964  fxch    st(4)
10008966  fistp   dword ptr [0x10088668]
1000896c  fxch    st(2)
1000896e  fistp   dword ptr [0x1008866c]
10008974  fld     dword ptr [ebx + 0x18]
10008977  fistp   dword ptr [0x10088670]
1000897d  mov     dword ptr [0x1014e4fc], edx
10008983  mov     ecx, dword ptr [0x1014e5b4]
10008989  mov     ebx, dword ptr [0x1014e564]
1000898f  mov     esi, dword ptr [0x1014e5ac]
10008995  mov     edi, dword ptr [0x1008866c]
1000899b  mov     edx, dword ptr [0x10088668]
100089a1  shr     edi, cl
100089a3  shr     edx, 0x10
100089a6  xor     eax, eax
100089a8  and     edi, ebx
100089aa  and     edx, esi
100089ac  add     edi, edx
100089ae  add     edi, dword ptr [0x1014e56c]
100089b4  mov     ax, word ptr [edi*2]
100089bc  mov     ebx, eax
100089be  and     eax, 0x7c007c00
100089c3  mov     ecx, ebx
100089c5  and     ebx, 0x3e003e0
100089cb  mov     dword ptr [0x1014e588], eax
100089d0  and     ecx, 0x1f001f
100089d6  mov     dword ptr [0x1014e510], ebx
100089dc  mov     dword ptr [0x1014e548], ecx
100089e2  fimul   dword ptr [0x1014e588]
100089e8  fxch    st(1)
100089ea  fimul   dword ptr [0x1014e510]
100089f0  fxch    st(1)
100089f2  fadd    qword ptr [0x1014e5d0]
100089f8  fxch    st(2)
100089fa  fimul   dword ptr [0x1014e548]
10008a00  fxch    st(1)
10008a02  fadd    qword ptr [0x1014e5d0]
10008a08  fxch    st(2)
10008a0a  fstp    qword ptr [0x1014e4b0]
10008a10  fadd    qword ptr [0x1014e5d0]
10008a16  fxch    st(1)
10008a18  fstp    qword ptr [0x1014e500]
10008a1e  mov     edx, dword ptr [0x1014e4b0]
10008a24  mov     eax, dword ptr [0x1014e500]
10008a29  and     edx, 0x7c007c00
10008a2f  and     eax, 0x3e003e0
10008a34  fstp    qword ptr [0x1014e4b0]
10008a3a  mov     ecx, dword ptr [0x1014e5d8]
10008a40  mov     ebx, dword ptr [0x1014e4b0]
10008a46  mov     esi, dword ptr [0x10088670]
10008a4c  and     ebx, 0x1f001f
10008a52  shr     esi, 0x10
10008a55  or      edx, eax
10008a57  mov     eax, dword ptr [0x10067a04]
10008a5c  add     dword ptr [0x1014e5d8], 2
10008a63  cmp     word ptr [eax], si
10008a66  jg      0x10008a6d
10008a68  or      edx, ebx
10008a6a  mov     word ptr [ecx], dx
10008a6d  mov     ebx, dword ptr [ebp + 8]
10008a70  mov     edx, dword ptr [0x1014e4fc]
10008a76  add     dword ptr [0x10067a04], 2
10008a7d  mov     ecx, dword ptr [ebp + 0xc]
10008a80  dec     edx
10008a81  je      0x10008cf9
10008a87  mov     esi, edx
10008a89  and     esi, 1
10008a8c  sub     edx, esi
10008a8e  je      0x10008cf9
10008a94  mov     dword ptr [0x1014e4fc], edx
10008a9a  shr     edx, 1
10008a9c  fild    dword ptr [0x1014e4fc]
10008aa2  mov     dword ptr [0x1014e4fc], edx
10008aa8  fld     dword ptr [ecx + 0x10]
10008aab  fld     dword ptr [ebx + 0x10]
10008aae  fsub    st(1), st(0)
10008ab0  fld     dword ptr [ecx + 0x14]
10008ab3  fxch    st(1)
10008ab5  fmul    dword ptr [0x1002e27c]
10008abb  fld     dword ptr [ebx + 0x14]
10008abe  fsub    st(2), st(0)
10008ac0  fild    dword ptr [ecx + 0x44]
10008ac3  fxch    st(3)
10008ac5  fmul    dword ptr [0x1002e27c]
10008acb  fild    dword ptr [ebx + 0x44]
10008ace  fsub    st(4), st(0)
10008ad0  fxch    st(5)
10008ad2  fmul    dword ptr [0x1002e27c]
10008ad8  fxch    st(2)
10008ada  fmul    dword ptr [0x1002e27c]
10008ae0  fxch    st(3)
10008ae2  fistp   dword ptr [0x10088668]
10008ae8  fxch    st(2)
10008aea  fistp   dword ptr [0x1008866c]
10008af0  fld1    
10008af2  fdivrp  st(5)
10008af4  fmul    st(4)
10008af6  fild    dword ptr [ecx + 0x48]
10008af9  fild    dword ptr [ebx + 0x48]
10008afc  fsub    st(1), st(0)
10008afe  fxch    st(2)
10008b00  fistp   dword ptr [0x10088674]
10008b06  fild    dword ptr [ecx + 0x4c]
10008b09  fild    dword ptr [ebx + 0x4c]
10008b0c  fsub    st(1), st(0)
10008b0e  fxch    st(4)
10008b10  fmul    st(7)
10008b12  fxch    st(7)
10008b14  fmul    dword ptr [0x1002a224]
10008b1a  fxch    st(7)
10008b1c  fxch    st(5)
10008b1e  fmul    st(7)
10008b20  frndint 
10008b22  fxch    st(2)
10008b24  fmul    st(7)
10008b26  frndint 
10008b28  fxch    st(1)
10008b2a  fmul    st(7)
10008b2c  frndint 
10008b2e  fxch    st(5)
10008b30  fistp   dword ptr [0x10088678]
10008b36  fld     dword ptr [ecx + 0x18]
10008b39  fsub    dword ptr [ebx + 0x18]
10008b3c  fxch    st(7)
10008b3e  fmulp   st(7)
10008b40  fld     dword ptr [ebx + 0x18]
10008b43  fxch    st(7)
10008b45  fistp   dword ptr [0x10088680]
10008b4b  fxch    st(6)
10008b4d  fistp   dword ptr [0x10088670]
10008b53  push    ebp
10008b54  mov     ebx, dword ptr [0x10088680]
10008b5a  add     dword ptr [0x10088670], ebx
10008b60  mov     ecx, dword ptr [0x1014e5b4]
10008b66  mov     edi, dword ptr [0x10088670]
10008b6c  shr     edi, 0x10
10008b6f  mov     ebx, dword ptr [0x1014e564]
10008b75  mov     ebp, dword ptr [0x1014e5ac]
10008b7b  mov     edx, dword ptr [0x10088668]
10008b81  mov     word ptr [0x1008867c], di
10008b88  mov     eax, edx
10008b8a  shr     edx, 0x10
10008b8d  mov     edi, dword ptr [0x1008866c]
10008b93  add     eax, dword ptr [0x10088674]
10008b99  mov     esi, edi
10008b9b  shr     edi, cl
10008b9d  add     esi, dword ptr [0x10088678]
10008ba3  and     edi, ebx
10008ba5  and     edx, ebp
10008ba7  add     edi, edx
10008ba9  mov     edx, eax
10008bab  add     edi, dword ptr [0x1014e56c]
10008bb1  add     eax, dword ptr [0x10088674]
10008bb7  mov     dword ptr [0x10088668], eax
10008bbc  mov     ax, word ptr [edi*2]
10008bc4  mov     edi, esi
10008bc6  add     esi, dword ptr [0x10088678]
10008bcc  shr     edx, 0x10
10008bcf  mov     dword ptr [0x1008866c], esi
10008bd5  shr     edi, cl
10008bd7  and     edx, ebp
10008bd9  mov     esi, dword ptr [0x1014e56c]
10008bdf  and     edi, ebx
10008be1  shl     eax, 0x10
10008be4  add     esi, edx
10008be6  add     esi, edi
10008be8  mov     ax, word ptr [esi*2]
10008bf0  mov     ebx, eax
10008bf2  and     eax, 0x7c007c00
10008bf7  mov     ecx, ebx
10008bf9  and     ebx, 0x3e003e0
10008bff  mov     dword ptr [0x1014e588], eax
10008c04  and     ecx, 0x1f001f
10008c0a  mov     dword ptr [0x1014e510], ebx
10008c10  mov     dword ptr [0x1014e548], ecx
10008c16  fild    qword ptr [0x1014e588]
10008c1c  fmul    st(5)
10008c1e  fild    qword ptr [0x1014e510]
10008c24  fmul    st(3)
10008c26  fxch    st(6)
10008c28  fadd    st(2)
10008c2a  fxch    st(3)
10008c2c  fadd    st(7)
10008c2e  fxch    st(6)
10008c30  fadd    qword ptr [0x1014e5d0]
10008c36  fxch    st(1)
10008c38  fadd    qword ptr [0x1014e5d0]
10008c3e  fxch    st(1)
10008c40  fstp    qword ptr [0x1014e4b0]
10008c46  fstp    qword ptr [0x1014e500]
10008c4c  mov     edx, dword ptr [0x1014e4b0]
10008c52  mov     eax, dword ptr [0x1014e500]
10008c57  fild    dword ptr [0x1014e548]
10008c5d  fmul    st(3)
10008c5f  fxch    st(3)
10008c61  fadd    st(4)
10008c63  fxch    st(3)
10008c65  fadd    qword ptr [0x1014e5d0]
10008c6b  and     edx, 0x3e003e0
10008c71  and     eax, 0x7c007c00
10008c76  fstp    qword ptr [0x1014e4b0]
10008c7c  fstp    qword ptr [0x1014e500]
10008c82  mov     edi, edx
10008c84  mov     ebx, dword ptr [0x1014e4b0]
10008c8a  or      edi, eax
10008c8c  mov     ebp, dword ptr [0x1014e5d8]
10008c92  and     ebx, 0x1f001f
10008c98  fxch    st(3)
10008c9a  fld     qword ptr [0x1014e500]
10008ca0  mov     si, word ptr [0x1008867c]
10008ca7  add     dword ptr [0x1014e5d8], 4
10008cae  mov     ecx, dword ptr [0x10067a04]
10008cb4  or      edi, ebx
10008cb6  cmp     word ptr [ecx], si
10008cb9  jg      0x10008cc1
10008cbb  rol     edi, 0x10
10008cbe  mov     dword ptr [ebp], edi
10008cc1  add     dword ptr [0x10067a04], 4
10008cc8  dec     dword ptr [0x1014e4fc]
10008cce  jne     0x10008b54
10008cd4  pop     ebp
10008cd5  fstp    dword ptr [0x10088668]
10008cdb  fstp    dword ptr [0x1008866c]
10008ce1  fstp    dword ptr [0x10088668]
10008ce7  fstp    dword ptr [0x1008866c]
10008ced  fstp    dword ptr [0x10088668]
10008cf3  fstp    dword ptr [0x1008866c]
10008cf9  pop     edi
10008cfa  pop     esi
10008cfb  pop     ecx
10008cfc  pop     ebx
10008cfd  pop     edi
10008cfe  pop     esi
10008cff  pop     ebx
10008d00  pop     ebp
10008d01  ret     

; ---- sub_10008d10  0x10008d10, 1042 bytes
10008d10  push    ebp
10008d11  mov     ebp, esp
10008d13  mov     eax, dword ptr [0x1014e54c]
10008d18  push    ebx
10008d19  mov     dword ptr [0x1014e5d8], eax
10008d1e  xor     eax, eax
10008d20  push    esi
10008d21  push    edi
10008d22  mov     dword ptr [0x1014e510], eax
10008d27  mov     dword ptr [0x1014e514], eax
10008d2c  mov     dword ptr [0x1014e588], eax
10008d31  mov     dword ptr [0x1014e58c], eax
10008d36  push    ebx
10008d37  push    ecx
10008d38  push    esi
10008d39  push    edi
10008d3a  mov     ebx, dword ptr [ebp + 8]
10008d3d  mov     ecx, dword ptr [ebp + 0xc]
10008d40  mov     eax, dword ptr [ebx]
10008d42  mov     edx, dword ptr [ecx]
10008d44  sub     edx, eax
10008d46  jle     0x10009119
10008d4c  mov     esi, eax
10008d4e  inc     edx
10008d4f  shl     eax, 1
10008d51  add     dword ptr [0x1014e5d8], eax
10008d57  add     dword ptr [0x10067a04], eax
10008d5d  test    esi, 1
10008d63  je      0x10008eb2
10008d69  fld     dword ptr [ebx + 0x10]
10008d6c  fmul    dword ptr [0x1002e27c]
10008d72  fld     dword ptr [ebx + 0x14]
10008d75  fmul    dword ptr [0x1002e27c]
10008d7b  fild    dword ptr [ebx + 0x44]
10008d7e  fild    dword ptr [ebx + 0x48]
10008d81  fild    dword ptr [ebx + 0x4c]
10008d84  fxch    st(4)
10008d86  fistp   dword ptr [0x10088668]
10008d8c  fxch    st(2)
10008d8e  fistp   dword ptr [0x1008866c]
10008d94  fld     dword ptr [ebx + 0x18]
10008d97  fistp   dword ptr [0x10088670]
10008d9d  mov     dword ptr [0x1014e4fc], edx
10008da3  mov     ecx, dword ptr [0x1014e5b4]
10008da9  mov     ebx, dword ptr [0x1014e564]
10008daf  mov     esi, dword ptr [0x1014e5ac]
10008db5  mov     edi, dword ptr [0x1008866c]
10008dbb  mov     edx, dword ptr [0x10088668]
10008dc1  shr     edi, cl
10008dc3  shr     edx, 0x10
10008dc6  xor     eax, eax
10008dc8  and     edi, ebx
10008dca  and     edx, esi
10008dcc  add     edi, edx
10008dce  add     edi, dword ptr [0x1014e56c]
10008dd4  mov     ax, word ptr [edi*2]
10008ddc  mov     ebx, eax
10008dde  and     eax, 0x7c007c00
10008de3  mov     ecx, ebx
10008de5  and     ebx, 0x3e003e0
10008deb  mov     dword ptr [0x1014e588], eax
10008df0  and     ecx, 0x1f001f
10008df6  mov     dword ptr [0x1014e510], ebx
10008dfc  mov     dword ptr [0x1014e548], ecx
10008e02  fimul   dword ptr [0x1014e588]
10008e08  fxch    st(1)
10008e0a  fimul   dword ptr [0x1014e510]
10008e10  fxch    st(1)
10008e12  fadd    qword ptr [0x1014e5d0]
10008e18  fxch    st(2)
10008e1a  fimul   dword ptr [0x1014e548]
10008e20  fxch    st(1)
10008e22  fadd    qword ptr [0x1014e5d0]
10008e28  fxch    st(2)
10008e2a  fstp    qword ptr [0x1014e4b0]
10008e30  fadd    qword ptr [0x1014e5d0]
10008e36  fxch    st(1)
10008e38  fstp    qword ptr [0x1014e500]
10008e3e  mov     edx, dword ptr [0x1014e4b0]
10008e44  mov     eax, dword ptr [0x1014e500]
10008e49  and     edx, 0x7c007c00
10008e4f  and     eax, 0x3e003e0
10008e54  fstp    qword ptr [0x1014e4b0]
10008e5a  mov     ecx, dword ptr [0x1014e5d8]
10008e60  mov     ebx, dword ptr [0x1014e4b0]
10008e66  mov     esi, dword ptr [0x10088670]
10008e6c  and     ebx, 0x1f001f
10008e72  shr     esi, 0x10
10008e75  or      edx, eax
10008e77  mov     eax, dword ptr [0x10067a04]
10008e7c  add     dword ptr [0x1014e5d8], 2
10008e83  or      edx, ebx
10008e85  mov     word ptr [eax], si
10008e88  mov     word ptr [ecx], dx
10008e8b  mov     ebx, dword ptr [ebp + 8]
10008e8e  mov     edx, dword ptr [0x1014e4fc]
10008e94  add     dword ptr [0x10067a04], 2
10008e9b  mov     ecx, dword ptr [ebp + 0xc]
10008e9e  dec     edx
10008e9f  je      0x10009119
10008ea5  mov     esi, edx
10008ea7  and     esi, 1
10008eaa  sub     edx, esi
10008eac  je      0x10009119
10008eb2  mov     dword ptr [0x1014e4fc], edx
10008eb8  shr     edx, 1
10008eba  fild    dword ptr [0x1014e4fc]
10008ec0  mov     dword ptr [0x1014e4fc], edx
10008ec6  fld     dword ptr [ecx + 0x10]
10008ec9  fld     dword ptr [ebx + 0x10]
10008ecc  fsub    st(1), st(0)
10008ece  fld     dword ptr [ecx + 0x14]
10008ed1  fxch    st(1)
10008ed3  fmul    dword ptr [0x1002e27c]
10008ed9  fld     dword ptr [ebx + 0x14]
10008edc  fsub    st(2), st(0)
10008ede  fild    dword ptr [ecx + 0x44]
10008ee1  fxch    st(3)
10008ee3  fmul    dword ptr [0x1002e27c]
10008ee9  fild    dword ptr [ebx + 0x44]
10008eec  fsub    st(4), st(0)
10008eee  fxch    st(5)
10008ef0  fmul    dword ptr [0x1002e27c]
10008ef6  fxch    st(2)
10008ef8  fmul    dword ptr [0x1002e27c]
10008efe  fxch    st(3)
10008f00  fistp   dword ptr [0x10088668]
10008f06  fxch    st(2)
10008f08  fistp   dword ptr [0x1008866c]
10008f0e  fld1    
10008f10  fdivrp  st(5)
10008f12  fmul    st(4)
10008f14  fild    dword ptr [ecx + 0x48]
10008f17  fild    dword ptr [ebx + 0x48]
10008f1a  fsub    st(1), st(0)
10008f1c  fxch    st(2)
10008f1e  fistp   dword ptr [0x10088674]
10008f24  fild    dword ptr [ecx + 0x4c]
10008f27  fild    dword ptr [ebx + 0x4c]
10008f2a  fsub    st(1), st(0)
10008f2c  fxch    st(4)
10008f2e  fmul    st(7)
10008f30  fxch    st(7)
10008f32  fmul    dword ptr [0x1002a224]
10008f38  fxch    st(7)
10008f3a  fxch    st(5)
10008f3c  fmul    st(7)
10008f3e  frndint 
10008f40  fxch    st(2)
10008f42  fmul    st(7)
10008f44  frndint 
10008f46  fxch    st(1)
10008f48  fmul    st(7)
10008f4a  frndint 
10008f4c  fxch    st(5)
10008f4e  fistp   dword ptr [0x10088678]
10008f54  fld     dword ptr [ecx + 0x18]
10008f57  fsub    dword ptr [ebx + 0x18]
10008f5a  fxch    st(7)
10008f5c  fmulp   st(7)
10008f5e  fld     dword ptr [ebx + 0x18]
10008f61  fxch    st(7)
10008f63  fistp   dword ptr [0x10088680]
10008f69  fxch    st(6)
10008f6b  fistp   dword ptr [0x10088670]
10008f71  push    ebp
10008f72  mov     ebx, dword ptr [0x10088680]
10008f78  add     dword ptr [0x10088670], ebx
10008f7e  mov     ecx, dword ptr [0x1014e5b4]
10008f84  mov     edi, dword ptr [0x10088670]
10008f8a  shr     edi, 0x10
10008f8d  mov     ebx, dword ptr [0x1014e564]
10008f93  mov     ebp, dword ptr [0x1014e5ac]
10008f99  mov     edx, dword ptr [0x10088668]
10008f9f  mov     word ptr [0x1008867c], di
10008fa6  mov     eax, edx
10008fa8  shr     edx, 0x10
10008fab  mov     edi, dword ptr [0x1008866c]
10008fb1  add     eax, dword ptr [0x10088674]
10008fb7  mov     esi, edi
10008fb9  shr     edi, cl
10008fbb  add     esi, dword ptr [0x10088678]
10008fc1  and     edi, ebx
10008fc3  and     edx, ebp
10008fc5  add     edi, edx
10008fc7  mov     edx, eax
10008fc9  add     edi, dword ptr [0x1014e56c]
10008fcf  add     eax, dword ptr [0x10088674]
10008fd5  mov     dword ptr [0x10088668], eax
10008fda  mov     ax, word ptr [edi*2]
10008fe2  mov     edi, esi
10008fe4  add     esi, dword ptr [0x10088678]
10008fea  shr     edx, 0x10
10008fed  mov     dword ptr [0x1008866c], esi
10008ff3  shr     edi, cl
10008ff5  and     edx, ebp
10008ff7  mov     esi, dword ptr [0x1014e56c]
10008ffd  and     edi, ebx
10008fff  shl     eax, 0x10
10009002  add     esi, edx
10009004  add     esi, edi
10009006  mov     ax, word ptr [esi*2]
1000900e  mov     ebx, eax
10009010  and     eax, 0x7c007c00
10009015  mov     ecx, ebx
10009017  and     ebx, 0x3e003e0
1000901d  mov     dword ptr [0x1014e588], eax
10009022  and     ecx, 0x1f001f
10009028  mov     dword ptr [0x1014e510], ebx
1000902e  mov     dword ptr [0x1014e548], ecx
10009034  fild    qword ptr [0x1014e588]
1000903a  fmul    st(5)
1000903c  fild    qword ptr [0x1014e510]
10009042  fmul    st(3)
10009044  fxch    st(6)
10009046  fadd    st(2)
10009048  fxch    st(3)
1000904a  fadd    st(7)
1000904c  fxch    st(6)
1000904e  fadd    qword ptr [0x1014e5d0]
10009054  fxch    st(1)
10009056  fadd    qword ptr [0x1014e5d0]
1000905c  fxch    st(1)
1000905e  fstp    qword ptr [0x1014e4b0]
10009064  fstp    qword ptr [0x1014e500]
1000906a  mov     edx, dword ptr [0x1014e4b0]
10009070  mov     eax, dword ptr [0x1014e500]
10009075  fild    dword ptr [0x1014e548]
1000907b  fmul    st(3)
1000907d  fxch    st(3)
1000907f  fadd    st(4)
10009081  fxch    st(3)
10009083  fadd    qword ptr [0x1014e5d0]
10009089  and     edx, 0x3e003e0
1000908f  and     eax, 0x7c007c00
10009094  fstp    qword ptr [0x1014e4b0]
1000909a  fstp    qword ptr [0x1014e500]
100090a0  mov     edi, edx
100090a2  mov     ebx, dword ptr [0x1014e4b0]
100090a8  or      edi, eax
100090aa  mov     ebp, dword ptr [0x1014e5d8]
100090b0  and     ebx, 0x1f001f
100090b6  fxch    st(3)
100090b8  fld     qword ptr [0x1014e500]
100090be  mov     si, word ptr [0x1008867c]
100090c5  add     dword ptr [0x1014e5d8], 4
100090cc  mov     ecx, dword ptr [0x10067a04]
100090d2  or      edi, ebx
100090d4  mov     word ptr [ecx], si
100090d7  rol     edi, 0x10
100090da  mov     dword ptr [ebp], edi
100090dd  mov     word ptr [ecx + 2], si
100090e1  add     dword ptr [0x10067a04], 4
100090e8  dec     dword ptr [0x1014e4fc]
100090ee  jne     0x10008f72
100090f4  pop     ebp
100090f5  fstp    dword ptr [0x10088668]
100090fb  fstp    dword ptr [0x1008866c]
10009101  fstp    dword ptr [0x10088668]
10009107  fstp    dword ptr [0x1008866c]
1000910d  fstp    dword ptr [0x10088668]
10009113  fstp    dword ptr [0x1008866c]
10009119  pop     edi
1000911a  pop     esi
1000911b  pop     ecx
1000911c  pop     ebx
1000911d  pop     edi
1000911e  pop     esi
1000911f  pop     ebx
10009120  pop     ebp
10009121  ret     

; ---- sub_10009130  0x10009130, 1085 bytes
10009130  push    ebp
10009131  mov     ebp, esp
10009133  mov     eax, dword ptr [0x1014e54c]
10009138  push    ebx
10009139  mov     dword ptr [0x1014e5d8], eax
1000913e  xor     eax, eax
10009140  push    esi
10009141  push    edi
10009142  mov     dword ptr [0x1014e510], eax
10009147  mov     dword ptr [0x1014e514], eax
1000914c  mov     dword ptr [0x1014e588], eax
10009151  mov     dword ptr [0x1014e58c], eax
10009156  push    ebx
10009157  push    ecx
10009158  push    esi
10009159  push    edi
1000915a  mov     ebx, dword ptr [ebp + 8]
1000915d  mov     ecx, dword ptr [ebp + 0xc]
10009160  mov     eax, dword ptr [ebx]
10009162  mov     edx, dword ptr [ecx]
10009164  sub     edx, eax
10009166  jle     0x10009564
1000916c  mov     esi, eax
1000916e  inc     edx
1000916f  shl     eax, 1
10009171  add     dword ptr [0x1014e5d8], eax
10009177  add     dword ptr [0x10067a04], eax
1000917d  test    esi, 1
10009183  je      0x100092e7
10009189  fld     dword ptr [ebx + 0x10]
1000918c  fmul    dword ptr [0x1002e27c]
10009192  fld     dword ptr [ebx + 0x14]
10009195  fmul    dword ptr [0x1002e27c]
1000919b  fild    dword ptr [ebx + 0x44]
1000919e  fild    dword ptr [ebx + 0x48]
100091a1  fild    dword ptr [ebx + 0x4c]
100091a4  fxch    st(4)
100091a6  fistp   dword ptr [0x10088668]
100091ac  fxch    st(2)
100091ae  fistp   dword ptr [0x1008866c]
100091b4  fld     dword ptr [ebx + 0x18]
100091b7  fistp   dword ptr [0x10088670]
100091bd  mov     dword ptr [0x1014e4fc], edx
100091c3  mov     ecx, dword ptr [0x1014e5b4]
100091c9  mov     ebx, dword ptr [0x1014e564]
100091cf  mov     esi, dword ptr [0x1014e5ac]
100091d5  mov     edi, dword ptr [0x1008866c]
100091db  mov     edx, dword ptr [0x10088668]
100091e1  shr     edi, cl
100091e3  shr     edx, 0x10
100091e6  xor     eax, eax
100091e8  and     edi, ebx
100091ea  and     edx, esi
100091ec  add     edi, edx
100091ee  add     edi, dword ptr [0x1014e56c]
100091f4  mov     ax, word ptr [edi*2]
100091fc  mov     word ptr [0x1014e544], ax
10009202  mov     ebx, eax
10009204  and     eax, 0x7c007c00
10009209  mov     ecx, ebx
1000920b  and     ebx, 0x3e003e0
10009211  mov     dword ptr [0x1014e588], eax
10009216  and     ecx, 0x1f001f
1000921c  mov     dword ptr [0x1014e510], ebx
10009222  mov     dword ptr [0x1014e548], ecx
10009228  fimul   dword ptr [0x1014e588]
1000922e  fxch    st(1)
10009230  fimul   dword ptr [0x1014e510]
10009236  fxch    st(1)
10009238  fadd    qword ptr [0x1014e5d0]
1000923e  fxch    st(2)
10009240  fimul   dword ptr [0x1014e548]
10009246  fxch    st(1)
10009248  fadd    qword ptr [0x1014e5d0]
1000924e  fxch    st(2)
10009250  fstp    qword ptr [0x1014e4b0]
10009256  fadd    qword ptr [0x1014e5d0]
1000925c  fxch    st(1)
1000925e  fstp    qword ptr [0x1014e500]
10009264  mov     edx, dword ptr [0x1014e4b0]
1000926a  mov     eax, dword ptr [0x1014e500]
1000926f  and     edx, 0x7c007c00
10009275  and     eax, 0x3e003e0
1000927a  fstp    qword ptr [0x1014e4b0]
10009280  mov     ecx, dword ptr [0x1014e5d8]
10009286  mov     ebx, dword ptr [0x1014e4b0]
1000928c  mov     esi, dword ptr [0x10088670]
10009292  and     ebx, 0x1f001f
10009298  shr     esi, 0x10
1000929b  or      edx, eax
1000929d  mov     eax, dword ptr [0x10067a04]
100092a2  add     dword ptr [0x1014e5d8], 2
100092a9  cmp     word ptr [0x1014e544], 1
100092b1  je      0x100092c0
100092b3  cmp     word ptr [eax], si
100092b6  jg      0x100092c0
100092b8  or      edx, ebx
100092ba  mov     word ptr [eax], si
100092bd  mov     word ptr [ecx], dx
100092c0  mov     ebx, dword ptr [ebp + 8]
100092c3  mov     edx, dword ptr [0x1014e4fc]
100092c9  add     dword ptr [0x10067a04], 2
100092d0  mov     ecx, dword ptr [ebp + 0xc]
100092d3  dec     edx
100092d4  je      0x10009564
100092da  mov     esi, edx
100092dc  and     esi, 1
100092df  sub     edx, esi
100092e1  je      0x10009564
100092e7  mov     dword ptr [0x1014e4fc], edx
100092ed  shr     edx, 1
100092ef  fild    dword ptr [0x1014e4fc]
100092f5  mov     dword ptr [0x1014e4fc], edx
100092fb  fld     dword ptr [ecx + 0x10]
100092fe  fld     dword ptr [ebx + 0x10]
10009301  fsub    st(1), st(0)
10009303  fld     dword ptr [ecx + 0x14]
10009306  fxch    st(1)
10009308  fmul    dword ptr [0x1002e27c]
1000930e  fld     dword ptr [ebx + 0x14]
10009311  fsub    st(2), st(0)
10009313  fild    dword ptr [ecx + 0x44]
10009316  fxch    st(3)
10009318  fmul    dword ptr [0x1002e27c]
1000931e  fild    dword ptr [ebx + 0x44]
10009321  fsub    st(4), st(0)
10009323  fxch    st(5)
10009325  fmul    dword ptr [0x1002e27c]
1000932b  fxch    st(2)
1000932d  fmul    dword ptr [0x1002e27c]
10009333  fxch    st(3)
10009335  fistp   dword ptr [0x10088668]
1000933b  fxch    st(2)
1000933d  fistp   dword ptr [0x1008866c]
10009343  fld1    
10009345  fdivrp  st(5)
10009347  fmul    st(4)
10009349  fild    dword ptr [ecx + 0x48]
1000934c  fild    dword ptr [ebx + 0x48]
1000934f  fsub    st(1), st(0)
10009351  fxch    st(2)
10009353  fistp   dword ptr [0x10088674]
10009359  fild    dword ptr [ecx + 0x4c]
1000935c  fild    dword ptr [ebx + 0x4c]
1000935f  fsub    st(1), st(0)
10009361  fxch    st(4)
10009363  fmul    st(7)
10009365  fxch    st(7)
10009367  fmul    dword ptr [0x1002a224]
1000936d  fxch    st(7)
1000936f  fxch    st(5)
10009371  fmul    st(7)
10009373  frndint 
10009375  fxch    st(2)
10009377  fmul    st(7)
10009379  frndint 
1000937b  fxch    st(1)
1000937d  fmul    st(7)
1000937f  frndint 
10009381  fxch    st(5)
10009383  fistp   dword ptr [0x10088678]
10009389  fld     dword ptr [ecx + 0x18]
1000938c  fsub    dword ptr [ebx + 0x18]
1000938f  fxch    st(7)
10009391  fmulp   st(7)
10009393  fld     dword ptr [ebx + 0x18]
10009396  fxch    st(7)
10009398  fistp   dword ptr [0x10088680]
1000939e  fxch    st(6)
100093a0  fistp   dword ptr [0x10088670]
100093a6  push    ebp
100093a7  mov     ebx, dword ptr [0x10088680]
100093ad  add     dword ptr [0x10088670], ebx
100093b3  mov     ecx, dword ptr [0x1014e5b4]
100093b9  mov     edi, dword ptr [0x10088670]
100093bf  shr     edi, 0x10
100093c2  mov     ebx, dword ptr [0x1014e564]
100093c8  mov     ebp, dword ptr [0x1014e5ac]
100093ce  mov     edx, dword ptr [0x10088668]
100093d4  mov     word ptr [0x1008867c], di
100093db  mov     eax, edx
100093dd  shr     edx, 0x10
100093e0  mov     edi, dword ptr [0x1008866c]
100093e6  add     eax, dword ptr [0x10088674]
100093ec  mov     esi, edi
100093ee  shr     edi, cl
100093f0  add     esi, dword ptr [0x10088678]
100093f6  and     edi, ebx
100093f8  and     edx, ebp
100093fa  add     edi, edx
100093fc  mov     edx, eax
100093fe  add     edi, dword ptr [0x1014e56c]
10009404  add     eax, dword ptr [0x10088674]
1000940a  mov     dword ptr [0x10088668], eax
1000940f  mov     ax, word ptr [edi*2]
10009417  mov     edi, esi
10009419  add     esi, dword ptr [0x10088678]
1000941f  shr     edx, 0x10
10009422  mov     dword ptr [0x1008866c], esi
10009428  shr     edi, cl
1000942a  and     edx, ebp
1000942c  mov     esi, dword ptr [0x1014e56c]
10009432  and     edi, ebx
10009434  shl     eax, 0x10
10009437  add     esi, edx
10009439  add     esi, edi
1000943b  mov     ax, word ptr [esi*2]
10009443  mov     dword ptr [0x1014e544], eax
10009448  mov     ebx, eax
1000944a  and     eax, 0x7c007c00
1000944f  mov     ecx, ebx
10009451  and     ebx, 0x3e003e0
10009457  mov     dword ptr [0x1014e588], eax
1000945c  and     ecx, 0x1f001f
10009462  mov     dword ptr [0x1014e510], ebx
10009468  mov     dword ptr [0x1014e548], ecx
1000946e  fild    qword ptr [0x1014e588]
10009474  fmul    st(5)
10009476  fild    qword ptr [0x1014e510]
1000947c  fmul    st(3)
1000947e  fxch    st(6)
10009480  fadd    st(2)
10009482  fxch    st(3)
10009484  fadd    st(7)
10009486  fxch    st(6)
10009488  fadd    qword ptr [0x1014e5d0]
1000948e  fxch    st(1)
10009490  fadd    qword ptr [0x1014e5d0]
10009496  fxch    st(1)
10009498  fstp    qword ptr [0x1014e4b0]
1000949e  fstp    qword ptr [0x1014e500]
100094a4  mov     edx, dword ptr [0x1014e4b0]
100094aa  mov     eax, dword ptr [0x1014e500]
100094af  fild    dword ptr [0x1014e548]
100094b5  fmul    st(3)
100094b7  fxch    st(3)
100094b9  fadd    st(4)
100094bb  fxch    st(3)
100094bd  fadd    qword ptr [0x1014e5d0]
100094c3  and     edx, 0x3e003e0
100094c9  and     eax, 0x7c007c00
100094ce  fstp    qword ptr [0x1014e4b0]
100094d4  fstp    qword ptr [0x1014e500]
100094da  mov     edi, edx
100094dc  mov     ebx, dword ptr [0x1014e4b0]
100094e2  or      edi, eax
100094e4  mov     ebp, dword ptr [0x1014e5d8]
100094ea  and     ebx, 0x1f001f
100094f0  fxch    st(3)
100094f2  fld     qword ptr [0x1014e500]
100094f8  mov     si, word ptr [0x1008867c]
100094ff  add     dword ptr [0x1014e5d8], 4
10009506  mov     ecx, dword ptr [0x10067a04]
1000950c  or      edi, ebx
1000950e  cmp     dword ptr [0x1014e544], 0x10001
10009518  je      0x1000952c
1000951a  rol     edi, 0x10
1000951d  cmp     word ptr [ecx], si
10009520  jg      0x1000952c
10009522  mov     word ptr [ecx], si
10009525  mov     dword ptr [ebp], edi
10009528  mov     word ptr [ecx + 2], si
1000952c  add     dword ptr [0x10067a04], 4
10009533  dec     dword ptr [0x1014e4fc]
10009539  jne     0x100093a7
1000953f  pop     ebp
10009540  fstp    dword ptr [0x10088668]
10009546  fstp    dword ptr [0x1008866c]
1000954c  fstp    dword ptr [0x10088668]
10009552  fstp    dword ptr [0x1008866c]
10009558  fstp    dword ptr [0x10088668]
1000955e  fstp    dword ptr [0x1008866c]
10009564  pop     edi
10009565  pop     esi
10009566  pop     ecx
10009567  pop     ebx
10009568  pop     edi
10009569  pop     esi
1000956a  pop     ebx
1000956b  pop     ebp
1000956c  ret     

; ---- sub_10009570  0x10009570, 1075 bytes
10009570  push    ebp
10009571  mov     ebp, esp
10009573  mov     eax, dword ptr [0x1014e54c]
10009578  push    ebx
10009579  mov     dword ptr [0x1014e5d8], eax
1000957e  xor     eax, eax
10009580  push    esi
10009581  push    edi
10009582  mov     dword ptr [0x1014e510], eax
10009587  mov     dword ptr [0x1014e514], eax
1000958c  mov     dword ptr [0x1014e588], eax
10009591  mov     dword ptr [0x1014e58c], eax
10009596  push    ebx
10009597  push    ecx
10009598  push    esi
10009599  push    edi
1000959a  mov     ebx, dword ptr [ebp + 8]
1000959d  mov     ecx, dword ptr [ebp + 0xc]
100095a0  mov     eax, dword ptr [ebx]
100095a2  mov     edx, dword ptr [ecx]
100095a4  sub     edx, eax
100095a6  jle     0x1000999a
100095ac  mov     esi, eax
100095ae  inc     edx
100095af  shl     eax, 1
100095b1  add     dword ptr [0x1014e5d8], eax
100095b7  add     dword ptr [0x10067a04], eax
100095bd  test    esi, 1
100095c3  je      0x10009724
100095c9  fld     dword ptr [ebx + 0x10]
100095cc  fmul    dword ptr [0x1002e27c]
100095d2  fld     dword ptr [ebx + 0x14]
100095d5  fmul    dword ptr [0x1002e27c]
100095db  fild    dword ptr [ebx + 0x44]
100095de  fild    dword ptr [ebx + 0x48]
100095e1  fild    dword ptr [ebx + 0x4c]
100095e4  fxch    st(4)
100095e6  fistp   dword ptr [0x10088668]
100095ec  fxch    st(2)
100095ee  fistp   dword ptr [0x1008866c]
100095f4  fld     dword ptr [ebx + 0x18]
100095f7  fistp   dword ptr [0x10088670]
100095fd  mov     dword ptr [0x1014e4fc], edx
10009603  mov     ecx, dword ptr [0x1014e5b4]
10009609  mov     ebx, dword ptr [0x1014e564]
1000960f  mov     esi, dword ptr [0x1014e5ac]
10009615  mov     edi, dword ptr [0x1008866c]
1000961b  mov     edx, dword ptr [0x10088668]
10009621  shr     edi, cl
10009623  shr     edx, 0x10
10009626  xor     eax, eax
10009628  and     edi, ebx
1000962a  and     edx, esi
1000962c  add     edi, edx
1000962e  add     edi, dword ptr [0x1014e56c]
10009634  mov     ax, word ptr [edi*2]
1000963c  mov     word ptr [0x1014e544], ax
10009642  mov     ebx, eax
10009644  and     eax, 0x7c007c00
10009649  mov     ecx, ebx
1000964b  and     ebx, 0x3e003e0
10009651  mov     dword ptr [0x1014e588], eax
10009656  and     ecx, 0x1f001f
1000965c  mov     dword ptr [0x1014e510], ebx
10009662  mov     dword ptr [0x1014e548], ecx
10009668  fimul   dword ptr [0x1014e588]
1000966e  fxch    st(1)
10009670  fimul   dword ptr [0x1014e510]
10009676  fxch    st(1)
10009678  fadd    qword ptr [0x1014e5d0]
1000967e  fxch    st(2)
10009680  fimul   dword ptr [0x1014e548]
10009686  fxch    st(1)
10009688  fadd    qword ptr [0x1014e5d0]
1000968e  fxch    st(2)
10009690  fstp    qword ptr [0x1014e4b0]
10009696  fadd    qword ptr [0x1014e5d0]
1000969c  fxch    st(1)
1000969e  fstp    qword ptr [0x1014e500]
100096a4  mov     edx, dword ptr [0x1014e4b0]
100096aa  mov     eax, dword ptr [0x1014e500]
100096af  and     edx, 0x7c007c00
100096b5  and     eax, 0x3e003e0
100096ba  fstp    qword ptr [0x1014e4b0]
100096c0  mov     ecx, dword ptr [0x1014e5d8]
100096c6  mov     ebx, dword ptr [0x1014e4b0]
100096cc  mov     esi, dword ptr [0x10088670]
100096d2  and     ebx, 0x1f001f
100096d8  shr     esi, 0x10
100096db  or      edx, eax
100096dd  mov     eax, dword ptr [0x10067a04]
100096e2  add     dword ptr [0x1014e5d8], 2
100096e9  cmp     word ptr [0x1014e544], 1
100096f1  je      0x100096fd
100096f3  cmp     word ptr [eax], si
100096f6  jg      0x100096fd
100096f8  or      edx, ebx
100096fa  mov     word ptr [ecx], dx
100096fd  mov     ebx, dword ptr [ebp + 8]
10009700  mov     edx, dword ptr [0x1014e4fc]
10009706  add     dword ptr [0x10067a04], 2
1000970d  mov     ecx, dword ptr [ebp + 0xc]
10009710  dec     edx
10009711  je      0x1000999a
10009717  mov     esi, edx
10009719  and     esi, 1
1000971c  sub     edx, esi
1000971e  je      0x1000999a
10009724  mov     dword ptr [0x1014e4fc], edx
1000972a  shr     edx, 1
1000972c  fild    dword ptr [0x1014e4fc]
10009732  mov     dword ptr [0x1014e4fc], edx
10009738  fld     dword ptr [ecx + 0x10]
1000973b  fld     dword ptr [ebx + 0x10]
1000973e  fsub    st(1), st(0)
10009740  fld     dword ptr [ecx + 0x14]
10009743  fxch    st(1)
10009745  fmul    dword ptr [0x1002e27c]
1000974b  fld     dword ptr [ebx + 0x14]
1000974e  fsub    st(2), st(0)
10009750  fild    dword ptr [ecx + 0x44]
10009753  fxch    st(3)
10009755  fmul    dword ptr [0x1002e27c]
1000975b  fild    dword ptr [ebx + 0x44]
1000975e  fsub    st(4), st(0)
10009760  fxch    st(5)
10009762  fmul    dword ptr [0x1002e27c]
10009768  fxch    st(2)
1000976a  fmul    dword ptr [0x1002e27c]
10009770  fxch    st(3)
10009772  fistp   dword ptr [0x10088668]
10009778  fxch    st(2)
1000977a  fistp   dword ptr [0x1008866c]
10009780  fld1    
10009782  fdivrp  st(5)
10009784  fmul    st(4)
10009786  fild    dword ptr [ecx + 0x48]
10009789  fild    dword ptr [ebx + 0x48]
1000978c  fsub    st(1), st(0)
1000978e  fxch    st(2)
10009790  fistp   dword ptr [0x10088674]
10009796  fild    dword ptr [ecx + 0x4c]
10009799  fild    dword ptr [ebx + 0x4c]
1000979c  fsub    st(1), st(0)
1000979e  fxch    st(4)
100097a0  fmul    st(7)
100097a2  fxch    st(7)
100097a4  fmul    dword ptr [0x1002a224]
100097aa  fxch    st(7)
100097ac  fxch    st(5)
100097ae  fmul    st(7)
100097b0  frndint 
100097b2  fxch    st(2)
100097b4  fmul    st(7)
100097b6  frndint 
100097b8  fxch    st(1)
100097ba  fmul    st(7)
100097bc  frndint 
100097be  fxch    st(5)
100097c0  fistp   dword ptr [0x10088678]
100097c6  fld     dword ptr [ecx + 0x18]
100097c9  fsub    dword ptr [ebx + 0x18]
100097cc  fxch    st(7)
100097ce  fmulp   st(7)
100097d0  fld     dword ptr [ebx + 0x18]
100097d3  fxch    st(7)
100097d5  fistp   dword ptr [0x10088680]
100097db  fxch    st(6)
100097dd  fistp   dword ptr [0x10088670]
100097e3  push    ebp
100097e4  mov     ebx, dword ptr [0x10088680]
100097ea  add     dword ptr [0x10088670], ebx
100097f0  mov     ecx, dword ptr [0x1014e5b4]
100097f6  mov     edi, dword ptr [0x10088670]
100097fc  shr     edi, 0x10
100097ff  mov     ebx, dword ptr [0x1014e564]
10009805  mov     ebp, dword ptr [0x1014e5ac]
1000980b  mov     edx, dword ptr [0x10088668]
10009811  mov     word ptr [0x1008867c], di
10009818  mov     eax, edx
1000981a  shr     edx, 0x10
1000981d  mov     edi, dword ptr [0x1008866c]
10009823  add     eax, dword ptr [0x10088674]
10009829  mov     esi, edi
1000982b  shr     edi, cl
1000982d  add     esi, dword ptr [0x10088678]
10009833  and     edi, ebx
10009835  and     edx, ebp
10009837  add     edi, edx
10009839  mov     edx, eax
1000983b  add     edi, dword ptr [0x1014e56c]
10009841  add     eax, dword ptr [0x10088674]
10009847  mov     dword ptr [0x10088668], eax
1000984c  mov     ax, word ptr [edi*2]
10009854  mov     edi, esi
10009856  add     esi, dword ptr [0x10088678]
1000985c  shr     edx, 0x10
1000985f  mov     dword ptr [0x1008866c], esi
10009865  shr     edi, cl
10009867  and     edx, ebp
10009869  mov     esi, dword ptr [0x1014e56c]
1000986f  and     edi, ebx
10009871  shl     eax, 0x10
10009874  add     esi, edx
10009876  add     esi, edi
10009878  mov     ax, word ptr [esi*2]
10009880  mov     dword ptr [0x1014e544], eax
10009885  mov     ebx, eax
10009887  and     eax, 0x7c007c00
1000988c  mov     ecx, ebx
1000988e  and     ebx, 0x3e003e0
10009894  mov     dword ptr [0x1014e588], eax
10009899  and     ecx, 0x1f001f
1000989f  mov     dword ptr [0x1014e510], ebx
100098a5  mov     dword ptr [0x1014e548], ecx
100098ab  fild    qword ptr [0x1014e588]
100098b1  fmul    st(5)
100098b3  fild    qword ptr [0x1014e510]
100098b9  fmul    st(3)
100098bb  fxch    st(6)
100098bd  fadd    st(2)
100098bf  fxch    st(3)
100098c1  fadd    st(7)
100098c3  fxch    st(6)
100098c5  fadd    qword ptr [0x1014e5d0]
100098cb  fxch    st(1)
100098cd  fadd    qword ptr [0x1014e5d0]
100098d3  fxch    st(1)
100098d5  fstp    qword ptr [0x1014e4b0]
100098db  fstp    qword ptr [0x1014e500]
100098e1  mov     edx, dword ptr [0x1014e4b0]
100098e7  mov     eax, dword ptr [0x1014e500]
100098ec  fild    dword ptr [0x1014e548]
100098f2  fmul    st(3)
100098f4  fxch    st(3)
100098f6  fadd    st(4)
100098f8  fxch    st(3)
100098fa  fadd    qword ptr [0x1014e5d0]
10009900  and     edx, 0x3e003e0
10009906  and     eax, 0x7c007c00
1000990b  fstp    qword ptr [0x1014e4b0]
10009911  fstp    qword ptr [0x1014e500]
10009917  mov     edi, edx
10009919  mov     ebx, dword ptr [0x1014e4b0]
1000991f  or      edi, eax
10009921  mov     ebp, dword ptr [0x1014e5d8]
10009927  and     ebx, 0x1f001f
1000992d  fxch    st(3)
1000992f  fld     qword ptr [0x1014e500]
10009935  mov     si, word ptr [0x1008867c]
1000993c  add     dword ptr [0x1014e5d8], 4
10009943  mov     ecx, dword ptr [0x10067a04]
10009949  or      edi, ebx
1000994b  cmp     dword ptr [0x1014e544], 0x10001
10009955  je      0x10009962
10009957  rol     edi, 0x10
1000995a  cmp     word ptr [ecx], si
1000995d  jg      0x10009962
1000995f  mov     dword ptr [ebp], edi
10009962  add     dword ptr [0x10067a04], 4
10009969  dec     dword ptr [0x1014e4fc]
1000996f  jne     0x100097e4
10009975  pop     ebp
10009976  fstp    dword ptr [0x10088668]
1000997c  fstp    dword ptr [0x1008866c]
10009982  fstp    dword ptr [0x10088668]
10009988  fstp    dword ptr [0x1008866c]
1000998e  fstp    dword ptr [0x10088668]
10009994  fstp    dword ptr [0x1008866c]
1000999a  pop     edi
1000999b  pop     esi
1000999c  pop     ecx
1000999d  pop     ebx
1000999e  pop     edi
1000999f  pop     esi
100099a0  pop     ebx
100099a1  pop     ebp
100099a2  ret     

; ---- sub_100099b0  0x100099b0, 1075 bytes
100099b0  push    ebp
100099b1  mov     ebp, esp
100099b3  mov     eax, dword ptr [0x1014e54c]
100099b8  push    ebx
100099b9  mov     dword ptr [0x1014e5d8], eax
100099be  xor     eax, eax
100099c0  push    esi
100099c1  push    edi
100099c2  mov     dword ptr [0x1014e510], eax
100099c7  mov     dword ptr [0x1014e514], eax
100099cc  mov     dword ptr [0x1014e588], eax
100099d1  mov     dword ptr [0x1014e58c], eax
100099d6  push    ebx
100099d7  push    ecx
100099d8  push    esi
100099d9  push    edi
100099da  mov     ebx, dword ptr [ebp + 8]
100099dd  mov     ecx, dword ptr [ebp + 0xc]
100099e0  mov     eax, dword ptr [ebx]
100099e2  mov     edx, dword ptr [ecx]
100099e4  sub     edx, eax
100099e6  jle     0x10009dda
100099ec  mov     esi, eax
100099ee  inc     edx
100099ef  shl     eax, 1
100099f1  add     dword ptr [0x1014e5d8], eax
100099f7  add     dword ptr [0x10067a04], eax
100099fd  test    esi, 1
10009a03  je      0x10009b62
10009a09  fld     dword ptr [ebx + 0x10]
10009a0c  fmul    dword ptr [0x1002e27c]
10009a12  fld     dword ptr [ebx + 0x14]
10009a15  fmul    dword ptr [0x1002e27c]
10009a1b  fild    dword ptr [ebx + 0x44]
10009a1e  fild    dword ptr [ebx + 0x48]
10009a21  fild    dword ptr [ebx + 0x4c]
10009a24  fxch    st(4)
10009a26  fistp   dword ptr [0x10088668]
10009a2c  fxch    st(2)
10009a2e  fistp   dword ptr [0x1008866c]
10009a34  fld     dword ptr [ebx + 0x18]
10009a37  fistp   dword ptr [0x10088670]
10009a3d  mov     dword ptr [0x1014e4fc], edx
10009a43  mov     ecx, dword ptr [0x1014e5b4]
10009a49  mov     ebx, dword ptr [0x1014e564]
10009a4f  mov     esi, dword ptr [0x1014e5ac]
10009a55  mov     edi, dword ptr [0x1008866c]
10009a5b  mov     edx, dword ptr [0x10088668]
10009a61  shr     edi, cl
10009a63  shr     edx, 0x10
10009a66  xor     eax, eax
10009a68  and     edi, ebx
10009a6a  and     edx, esi
10009a6c  add     edi, edx
10009a6e  add     edi, dword ptr [0x1014e56c]
10009a74  mov     ax, word ptr [edi*2]
10009a7c  mov     word ptr [0x1014e544], ax
10009a82  mov     ebx, eax
10009a84  and     eax, 0x7c007c00
10009a89  mov     ecx, ebx
10009a8b  and     ebx, 0x3e003e0
10009a91  mov     dword ptr [0x1014e588], eax
10009a96  and     ecx, 0x1f001f
10009a9c  mov     dword ptr [0x1014e510], ebx
10009aa2  mov     dword ptr [0x1014e548], ecx
10009aa8  fimul   dword ptr [0x1014e588]
10009aae  fxch    st(1)
10009ab0  fimul   dword ptr [0x1014e510]
10009ab6  fxch    st(1)
10009ab8  fadd    qword ptr [0x1014e5d0]
10009abe  fxch    st(2)
10009ac0  fimul   dword ptr [0x1014e548]
10009ac6  fxch    st(1)
10009ac8  fadd    qword ptr [0x1014e5d0]
10009ace  fxch    st(2)
10009ad0  fstp    qword ptr [0x1014e4b0]
10009ad6  fadd    qword ptr [0x1014e5d0]
10009adc  fxch    st(1)
10009ade  fstp    qword ptr [0x1014e500]
10009ae4  mov     edx, dword ptr [0x1014e4b0]
10009aea  mov     eax, dword ptr [0x1014e500]
10009aef  and     edx, 0x7c007c00
10009af5  and     eax, 0x3e003e0
10009afa  fstp    qword ptr [0x1014e4b0]
10009b00  mov     ecx, dword ptr [0x1014e5d8]
10009b06  mov     ebx, dword ptr [0x1014e4b0]
10009b0c  mov     esi, dword ptr [0x10088670]
10009b12  and     ebx, 0x1f001f
10009b18  shr     esi, 0x10
10009b1b  or      edx, eax
10009b1d  mov     eax, dword ptr [0x10067a04]
10009b22  add     dword ptr [0x1014e5d8], 2
10009b29  cmp     word ptr [0x1014e544], 1
10009b31  je      0x10009b3b
10009b33  or      edx, ebx
10009b35  mov     word ptr [eax], si
10009b38  mov     word ptr [ecx], dx
10009b3b  mov     ebx, dword ptr [ebp + 8]
10009b3e  mov     edx, dword ptr [0x1014e4fc]
10009b44  add     dword ptr [0x10067a04], 2
10009b4b  mov     ecx, dword ptr [ebp + 0xc]
10009b4e  dec     edx
10009b4f  je      0x10009dda
10009b55  mov     esi, edx
10009b57  and     esi, 1
10009b5a  sub     edx, esi
10009b5c  je      0x10009dda
10009b62  mov     dword ptr [0x1014e4fc], edx
10009b68  shr     edx, 1
10009b6a  fild    dword ptr [0x1014e4fc]
10009b70  mov     dword ptr [0x1014e4fc], edx
10009b76  fld     dword ptr [ecx + 0x10]
10009b79  fld     dword ptr [ebx + 0x10]
10009b7c  fsub    st(1), st(0)
10009b7e  fld     dword ptr [ecx + 0x14]
10009b81  fxch    st(1)
10009b83  fmul    dword ptr [0x1002e27c]
10009b89  fld     dword ptr [ebx + 0x14]
10009b8c  fsub    st(2), st(0)
10009b8e  fild    dword ptr [ecx + 0x44]
10009b91  fxch    st(3)
10009b93  fmul    dword ptr [0x1002e27c]
10009b99  fild    dword ptr [ebx + 0x44]
10009b9c  fsub    st(4), st(0)
10009b9e  fxch    st(5)
10009ba0  fmul    dword ptr [0x1002e27c]
10009ba6  fxch    st(2)
10009ba8  fmul    dword ptr [0x1002e27c]
10009bae  fxch    st(3)
10009bb0  fistp   dword ptr [0x10088668]
10009bb6  fxch    st(2)
10009bb8  fistp   dword ptr [0x1008866c]
10009bbe  fld1    
10009bc0  fdivrp  st(5)
10009bc2  fmul    st(4)
10009bc4  fild    dword ptr [ecx + 0x48]
10009bc7  fild    dword ptr [ebx + 0x48]
10009bca  fsub    st(1), st(0)
10009bcc  fxch    st(2)
10009bce  fistp   dword ptr [0x10088674]
10009bd4  fild    dword ptr [ecx + 0x4c]
10009bd7  fild    dword ptr [ebx + 0x4c]
10009bda  fsub    st(1), st(0)
10009bdc  fxch    st(4)
10009bde  fmul    st(7)
10009be0  fxch    st(7)
10009be2  fmul    dword ptr [0x1002a224]
10009be8  fxch    st(7)
10009bea  fxch    st(5)
10009bec  fmul    st(7)
10009bee  frndint 
10009bf0  fxch    st(2)
10009bf2  fmul    st(7)
10009bf4  frndint 
10009bf6  fxch    st(1)
10009bf8  fmul    st(7)
10009bfa  frndint 
10009bfc  fxch    st(5)
10009bfe  fistp   dword ptr [0x10088678]
10009c04  fld     dword ptr [ecx + 0x18]
10009c07  fsub    dword ptr [ebx + 0x18]
10009c0a  fxch    st(7)
10009c0c  fmulp   st(7)
10009c0e  fld     dword ptr [ebx + 0x18]
10009c11  fxch    st(7)
10009c13  fistp   dword ptr [0x10088680]
10009c19  fxch    st(6)
10009c1b  fistp   dword ptr [0x10088670]
10009c21  push    ebp
10009c22  mov     ebx, dword ptr [0x10088680]
10009c28  add     dword ptr [0x10088670], ebx
10009c2e  mov     ecx, dword ptr [0x1014e5b4]
10009c34  mov     edi, dword ptr [0x10088670]
10009c3a  shr     edi, 0x10
10009c3d  mov     ebx, dword ptr [0x1014e564]
10009c43  mov     ebp, dword ptr [0x1014e5ac]
10009c49  mov     edx, dword ptr [0x10088668]
10009c4f  mov     word ptr [0x1008867c], di
10009c56  mov     eax, edx
10009c58  shr     edx, 0x10
10009c5b  mov     edi, dword ptr [0x1008866c]
10009c61  add     eax, dword ptr [0x10088674]
10009c67  mov     esi, edi
10009c69  shr     edi, cl
10009c6b  add     esi, dword ptr [0x10088678]
10009c71  and     edi, ebx
10009c73  and     edx, ebp
10009c75  add     edi, edx
10009c77  mov     edx, eax
10009c79  add     edi, dword ptr [0x1014e56c]
10009c7f  add     eax, dword ptr [0x10088674]
10009c85  mov     dword ptr [0x10088668], eax
10009c8a  mov     ax, word ptr [edi*2]
10009c92  mov     edi, esi
10009c94  add     esi, dword ptr [0x10088678]
10009c9a  shr     edx, 0x10
10009c9d  mov     dword ptr [0x1008866c], esi
10009ca3  shr     edi, cl
10009ca5  and     edx, ebp
10009ca7  mov     esi, dword ptr [0x1014e56c]
10009cad  and     edi, ebx
10009caf  shl     eax, 0x10
10009cb2  add     esi, edx
10009cb4  add     esi, edi
10009cb6  mov     ax, word ptr [esi*2]
10009cbe  mov     dword ptr [0x1014e544], eax
10009cc3  mov     ebx, eax
10009cc5  and     eax, 0x7c007c00
10009cca  mov     ecx, ebx
10009ccc  and     ebx, 0x3e003e0
10009cd2  mov     dword ptr [0x1014e588], eax
10009cd7  and     ecx, 0x1f001f
10009cdd  mov     dword ptr [0x1014e510], ebx
10009ce3  mov     dword ptr [0x1014e548], ecx
10009ce9  fild    qword ptr [0x1014e588]
10009cef  fmul    st(5)
10009cf1  fild    qword ptr [0x1014e510]
10009cf7  fmul    st(3)
10009cf9  fxch    st(6)
10009cfb  fadd    st(2)
10009cfd  fxch    st(3)
10009cff  fadd    st(7)
10009d01  fxch    st(6)
10009d03  fadd    qword ptr [0x1014e5d0]
10009d09  fxch    st(1)
10009d0b  fadd    qword ptr [0x1014e5d0]
10009d11  fxch    st(1)
10009d13  fstp    qword ptr [0x1014e4b0]
10009d19  fstp    qword ptr [0x1014e500]
10009d1f  mov     edx, dword ptr [0x1014e4b0]
10009d25  mov     eax, dword ptr [0x1014e500]
10009d2a  fild    dword ptr [0x1014e548]
10009d30  fmul    st(3)
10009d32  fxch    st(3)
10009d34  fadd    st(4)
10009d36  fxch    st(3)
10009d38  fadd    qword ptr [0x1014e5d0]
10009d3e  and     edx, 0x3e003e0
10009d44  and     eax, 0x7c007c00
10009d49  fstp    qword ptr [0x1014e4b0]
10009d4f  fstp    qword ptr [0x1014e500]
10009d55  mov     edi, edx
10009d57  mov     ebx, dword ptr [0x1014e4b0]
10009d5d  or      edi, eax
10009d5f  mov     ebp, dword ptr [0x1014e5d8]
10009d65  and     ebx, 0x1f001f
10009d6b  fxch    st(3)
10009d6d  fld     qword ptr [0x1014e500]
10009d73  mov     si, word ptr [0x1008867c]
10009d7a  add     dword ptr [0x1014e5d8], 4
10009d81  mov     ecx, dword ptr [0x10067a04]
10009d87  or      edi, ebx
10009d89  cmp     dword ptr [0x1014e544], 0x10001
10009d93  je      0x10009da2
10009d95  mov     word ptr [ecx], si
10009d98  rol     edi, 0x10
10009d9b  mov     dword ptr [ebp], edi
10009d9e  mov     word ptr [ecx + 2], si
10009da2  add     dword ptr [0x10067a04], 4
10009da9  dec     dword ptr [0x1014e4fc]
10009daf  jne     0x10009c22
10009db5  pop     ebp
10009db6  fstp    dword ptr [0x10088668]
10009dbc  fstp    dword ptr [0x1008866c]
10009dc2  fstp    dword ptr [0x10088668]
10009dc8  fstp    dword ptr [0x1008866c]
10009dce  fstp    dword ptr [0x10088668]
10009dd4  fstp    dword ptr [0x1008866c]
10009dda  pop     edi
10009ddb  pop     esi
10009ddc  pop     ecx
10009ddd  pop     ebx
10009dde  pop     edi
10009ddf  pop     esi
10009de0  pop     ebx
10009de1  pop     ebp
10009de2  ret     

; ---- sub_10009df0  0x10009df0, 498 bytes
10009df0  push    ebp
10009df1  mov     ebp, esp
10009df3  mov     eax, dword ptr [0x1014e54c]
10009df8  push    ebx
10009df9  mov     dword ptr [0x1014e5d8], eax
10009dfe  xor     eax, eax
10009e00  push    esi
10009e01  push    edi
10009e02  mov     dword ptr [0x1014e510], eax
10009e07  mov     dword ptr [0x1014e514], eax
10009e0c  mov     dword ptr [0x1014e588], eax
10009e11  mov     dword ptr [0x1014e58c], eax
10009e16  push    ebx
10009e17  push    ecx
10009e18  push    esi
10009e19  push    edi
10009e1a  mov     ebx, dword ptr [ebp + 8]
10009e1d  mov     ecx, dword ptr [ebp + 0xc]
10009e20  mov     eax, dword ptr [ebx]
10009e22  mov     edx, dword ptr [ecx]
10009e24  sub     edx, eax
10009e26  jle     0x10009fd9
10009e2c  mov     esi, eax
10009e2e  inc     edx
10009e2f  shl     eax, 1
10009e31  add     dword ptr [0x1014e5d8], eax
10009e37  test    esi, 1
10009e3d  je      0x10009ed4
10009e43  fild    dword ptr [ebx + 0x4c]
10009e46  fmul    dword ptr [0x1002e250]
10009e4c  fadd    qword ptr [0x1014e5d0]
10009e52  fild    dword ptr [ebx + 0x48]
10009e55  fmul    dword ptr [0x1002e268]
10009e5b  fadd    qword ptr [0x1014e5d0]
10009e61  fild    dword ptr [ebx + 0x44]
10009e64  fmul    dword ptr [0x1002e26c]
10009e6a  fadd    qword ptr [0x1014e5d0]
10009e70  fxch    st(2)
10009e72  fstp    qword ptr [0x1014e4b0]
10009e78  fstp    qword ptr [0x1014e500]
10009e7e  mov     esi, dword ptr [0x1014e4b0]
10009e84  mov     eax, dword ptr [0x1014e500]
10009e89  and     esi, 0x1f001f
10009e8f  and     eax, 0x3e003e0
10009e94  fstp    qword ptr [0x1014e4b0]
10009e9a  mov     ecx, dword ptr [0x1014e5d8]
10009ea0  mov     ebx, dword ptr [0x1014e4b0]
10009ea6  and     ebx, 0x7c007c00
10009eac  or      esi, eax
10009eae  add     dword ptr [0x1014e5d8], 2
10009eb5  or      esi, ebx
10009eb7  mov     ebx, dword ptr [ebp + 8]
10009eba  mov     word ptr [ecx], si
10009ebd  mov     ecx, dword ptr [ebp + 0xc]
10009ec0  dec     edx
10009ec1  je      0x10009fd9
10009ec7  mov     esi, edx
10009ec9  and     esi, 1
10009ecc  sub     edx, esi
10009ece  je      0x10009fd9
10009ed4  shr     edx, 1
10009ed6  fld1    
10009ed8  mov     dword ptr [0x1014e4fc], edx
10009ede  fidiv   dword ptr [0x1014e4fc]
10009ee4  fild    dword ptr [ecx + 0x44]
10009ee7  fild    dword ptr [ebx + 0x44]
10009eea  fsub    st(1), st(0)
10009eec  fild    dword ptr [ecx + 0x48]
10009eef  fild    dword ptr [ebx + 0x48]
10009ef2  fsub    st(1), st(0)
10009ef4  fild    dword ptr [ecx + 0x4c]
10009ef7  fild    dword ptr [ebx + 0x4c]
10009efa  fsub    st(1), st(0)
10009efc  fxch    st(5)
10009efe  fmul    st(6)
10009f00  frndint 
10009f02  fxch    st(3)
10009f04  fmul    st(6)
10009f06  frndint 
10009f08  fxch    st(6)
10009f0a  fmulp   st(1)
10009f0c  frndint 
10009f0e  fld     qword ptr [0x1002e270]
10009f14  fmul    st(3), st(0)
10009f16  fmulp   st(4)
10009f18  fld     dword ptr [0x1002e268]
10009f1e  fmul    st(2), st(0)
10009f20  fmulp   st(6)
10009f22  fld     dword ptr [0x1002e250]
10009f28  fmul    st(1), st(0)
10009f2a  fmulp   st(5)
10009f2c  fld     st(3)
10009f2e  fadd    qword ptr [0x1014e5d0]
10009f34  fld     st(2)
10009f36  fadd    qword ptr [0x1014e5d0]
10009f3c  fxch    st(1)
10009f3e  fstp    qword ptr [0x1014e4b0]
10009f44  fstp    qword ptr [0x1014e500]
10009f4a  fld     st(4)
10009f4c  fadd    qword ptr [0x1014e5d0]
10009f52  mov     ecx, dword ptr [0x1014e4b0]
10009f58  mov     eax, dword ptr [0x1014e500]
10009f5d  fstp    qword ptr [0x1014e4b0]
10009f63  fadd    st(4), st(0)
10009f65  and     ecx, 0x7c007c00
10009f6b  and     eax, 0x3e003e0
10009f70  mov     ebx, dword ptr [0x1014e4b0]
10009f76  or      ecx, eax
10009f78  fstp    qword ptr [0x1014e4b0]
10009f7e  fadd    st(4)
10009f80  fstp    qword ptr [0x1014e500]
10009f86  fadd    st(1), st(0)
10009f88  fld     qword ptr [0x1014e500]
10009f8e  fld     qword ptr [0x1014e4b0]
10009f94  and     ebx, 0x1f001f
10009f9a  mov     edi, dword ptr [0x1014e5d8]
10009fa0  or      ecx, ebx
10009fa2  add     dword ptr [0x1014e5d8], 4
10009fa9  rol     ecx, 0x10
10009fac  mov     dword ptr [edi], ecx
10009fae  dec     edx
10009faf  jne     0x10009f2c
10009fb5  fstp    dword ptr [0x10088668]
10009fbb  fstp    dword ptr [0x1008866c]
10009fc1  fstp    dword ptr [0x10088668]
10009fc7  fstp    dword ptr [0x1008866c]
10009fcd  fstp    dword ptr [0x10088668]
10009fd3  fstp    dword ptr [0x1008866c]
10009fd9  pop     edi
10009fda  pop     esi
10009fdb  pop     ecx
10009fdc  pop     ebx
10009fdd  pop     edi
10009fde  pop     esi
10009fdf  pop     ebx
10009fe0  pop     ebp
10009fe1  ret     

; ---- sub_10009ff0  0x10009ff0, 599 bytes
10009ff0  push    ebp
10009ff1  mov     ebp, esp
10009ff3  mov     eax, dword ptr [0x1014e54c]
10009ff8  push    ebx
10009ff9  mov     dword ptr [0x1014e5d8], eax
10009ffe  xor     eax, eax
1000a000  push    esi
1000a001  push    edi
1000a002  mov     dword ptr [0x1014e510], eax
1000a007  mov     dword ptr [0x1014e514], eax
1000a00c  mov     dword ptr [0x1014e588], eax
1000a011  mov     dword ptr [0x1014e58c], eax
1000a016  push    ebx
1000a017  push    ecx
1000a018  push    esi
1000a019  push    edi
1000a01a  mov     ebx, dword ptr [ebp + 8]
1000a01d  mov     ecx, dword ptr [ebp + 0xc]
1000a020  mov     eax, dword ptr [ebx]
1000a022  mov     edx, dword ptr [ecx]
1000a024  sub     edx, eax
1000a026  jle     0x1000a23e
1000a02c  mov     esi, eax
1000a02e  inc     edx
1000a02f  shl     eax, 1
1000a031  add     dword ptr [0x1014e5d8], eax
1000a037  add     dword ptr [0x10067a04], eax
1000a03d  test    esi, 1
1000a043  je      0x1000a0fb
1000a049  fild    dword ptr [ebx + 0x4c]
1000a04c  fmul    dword ptr [0x1002e250]
1000a052  fadd    qword ptr [0x1014e5d0]
1000a058  fild    dword ptr [ebx + 0x48]
1000a05b  fmul    dword ptr [0x1002e268]
1000a061  fadd    qword ptr [0x1014e5d0]
1000a067  fild    dword ptr [ebx + 0x44]
1000a06a  fmul    dword ptr [0x1002e26c]
1000a070  fadd    qword ptr [0x1014e5d0]
1000a076  fxch    st(2)
1000a078  fstp    qword ptr [0x1014e4b0]
1000a07e  fstp    qword ptr [0x1014e500]
1000a084  fld     dword ptr [ebx + 0x18]
1000a087  fistp   dword ptr [0x10088670]
1000a08d  mov     esi, dword ptr [0x1014e4b0]
1000a093  mov     eax, dword ptr [0x1014e500]
1000a098  and     esi, 0x1f001f
1000a09e  and     eax, 0x3e003e0
1000a0a3  fstp    qword ptr [0x1014e4b0]
1000a0a9  mov     ecx, dword ptr [0x1014e5d8]
1000a0af  mov     ebx, dword ptr [0x1014e4b0]
1000a0b5  and     ebx, 0x7c007c00
1000a0bb  or      esi, eax
1000a0bd  mov     edi, dword ptr [0x10088670]
1000a0c3  mov     eax, dword ptr [0x10067a04]
1000a0c8  add     dword ptr [0x1014e5d8], 2
1000a0cf  or      esi, ebx
1000a0d1  shr     edi, 0x10
1000a0d4  mov     ebx, dword ptr [ebp + 8]
1000a0d7  mov     word ptr [eax], di
1000a0da  mov     word ptr [ecx], si
1000a0dd  mov     ecx, dword ptr [ebp + 0xc]
1000a0e0  dec     edx
1000a0e1  je      0x1000a23e
1000a0e7  mov     esi, edx
1000a0e9  add     dword ptr [0x10067a04], 2
1000a0f0  and     esi, 1
1000a0f3  sub     edx, esi
1000a0f5  je      0x1000a23e
1000a0fb  shr     edx, 1
1000a0fd  fld1    
1000a0ff  mov     dword ptr [0x1014e4fc], edx
1000a105  fidiv   dword ptr [0x1014e4fc]
1000a10b  fild    dword ptr [ecx + 0x44]
1000a10e  fild    dword ptr [ebx + 0x44]
1000a111  fsub    st(1), st(0)
1000a113  fild    dword ptr [ecx + 0x48]
1000a116  fild    dword ptr [ebx + 0x48]
1000a119  fsub    st(1), st(0)
1000a11b  fild    dword ptr [ecx + 0x4c]
1000a11e  fild    dword ptr [ebx + 0x4c]
1000a121  fsub    st(1), st(0)
1000a123  fxch    st(5)
1000a125  fmul    st(6)
1000a127  frndint 
1000a129  fxch    st(3)
1000a12b  fmul    st(6)
1000a12d  frndint 
1000a12f  fxch    st(6)
1000a131  fmulp   st(1)
1000a133  frndint 
1000a135  fld     qword ptr [0x1002e270]
1000a13b  fmul    st(3), st(0)
1000a13d  fmulp   st(4)
1000a13f  fld     dword ptr [0x1002e268]
1000a145  fmul    st(2), st(0)
1000a147  fmulp   st(6)
1000a149  fld     dword ptr [0x1002e250]
1000a14f  fmul    st(1), st(0)
1000a151  fmulp   st(5)
1000a153  fld     dword ptr [ecx + 0x18]
1000a156  fsub    dword ptr [ebx + 0x18]
1000a159  fld     dword ptr [ebx + 0x18]
1000a15c  fistp   dword ptr [0x10088670]
1000a162  fistp   dword ptr [0x10088680]
1000a168  fld     st(3)
1000a16a  fadd    qword ptr [0x1014e5d0]
1000a170  fld     st(2)
1000a172  fadd    qword ptr [0x1014e5d0]
1000a178  fxch    st(1)
1000a17a  fstp    qword ptr [0x1014e4b0]
1000a180  mov     edi, dword ptr [0x10088670]
1000a186  mov     esi, dword ptr [0x10067a04]
1000a18c  shr     edi, 0x10
1000a18f  mov     ebx, dword ptr [0x10088680]
1000a195  mov     word ptr [esi], di
1000a198  add     dword ptr [0x10088670], ebx
1000a19e  fstp    qword ptr [0x1014e500]
1000a1a4  fld     st(4)
1000a1a6  fadd    qword ptr [0x1014e5d0]
1000a1ac  mov     word ptr [esi + 2], di
1000a1b0  mov     ecx, dword ptr [0x1014e4b0]
1000a1b6  mov     eax, dword ptr [0x1014e500]
1000a1bb  fstp    qword ptr [0x1014e4b0]
1000a1c1  fadd    st(4), st(0)
1000a1c3  and     ecx, 0x7c007c00
1000a1c9  and     eax, 0x3e003e0
1000a1ce  mov     ebx, dword ptr [0x1014e4b0]
1000a1d4  or      ecx, eax
1000a1d6  fstp    qword ptr [0x1014e4b0]
1000a1dc  fadd    st(4)
1000a1de  fstp    qword ptr [0x1014e500]
1000a1e4  fadd    st(1), st(0)
1000a1e6  fld     qword ptr [0x1014e500]
1000a1ec  fld     qword ptr [0x1014e4b0]
1000a1f2  and     ebx, 0x1f001f
1000a1f8  mov     edi, dword ptr [0x1014e5d8]
1000a1fe  or      ecx, ebx
1000a200  add     dword ptr [0x1014e5d8], 4
1000a207  rol     ecx, 0x10
1000a20a  mov     dword ptr [edi], ecx
1000a20c  add     dword ptr [0x10067a04], 4
1000a213  dec     edx
1000a214  jne     0x1000a168
1000a21a  fstp    dword ptr [0x10088668]
1000a220  fstp    dword ptr [0x1008866c]
1000a226  fstp    dword ptr [0x10088668]
1000a22c  fstp    dword ptr [0x1008866c]
1000a232  fstp    dword ptr [0x10088668]
1000a238  fstp    dword ptr [0x1008866c]
1000a23e  pop     edi
1000a23f  pop     esi
1000a240  pop     ecx
1000a241  pop     ebx
1000a242  pop     edi
1000a243  pop     esi
1000a244  pop     ebx
1000a245  pop     ebp
1000a246  ret     

; ---- sub_1000a250  0x1000a250, 608 bytes
1000a250  push    ebp
1000a251  mov     ebp, esp
1000a253  mov     eax, dword ptr [0x1014e54c]
1000a258  push    ebx
1000a259  mov     dword ptr [0x1014e5d8], eax
1000a25e  xor     eax, eax
1000a260  push    esi
1000a261  push    edi
1000a262  mov     dword ptr [0x1014e510], eax
1000a267  mov     dword ptr [0x1014e514], eax
1000a26c  mov     dword ptr [0x1014e588], eax
1000a271  mov     dword ptr [0x1014e58c], eax
1000a276  push    ebx
1000a277  push    ecx
1000a278  push    esi
1000a279  push    edi
1000a27a  mov     ebx, dword ptr [ebp + 8]
1000a27d  mov     ecx, dword ptr [ebp + 0xc]
1000a280  mov     eax, dword ptr [ebx]
1000a282  mov     edx, dword ptr [ecx]
1000a284  sub     edx, eax
1000a286  jle     0x1000a4a7
1000a28c  mov     esi, eax
1000a28e  inc     edx
1000a28f  shl     eax, 1
1000a291  add     dword ptr [0x1014e5d8], eax
1000a297  add     dword ptr [0x10067a04], eax
1000a29d  test    esi, 1
1000a2a3  je      0x1000a360
1000a2a9  fild    dword ptr [ebx + 0x4c]
1000a2ac  fmul    dword ptr [0x1002e250]
1000a2b2  fadd    qword ptr [0x1014e5d0]
1000a2b8  fild    dword ptr [ebx + 0x48]
1000a2bb  fmul    dword ptr [0x1002e268]
1000a2c1  fadd    qword ptr [0x1014e5d0]
1000a2c7  fild    dword ptr [ebx + 0x44]
1000a2ca  fmul    dword ptr [0x1002e26c]
1000a2d0  fadd    qword ptr [0x1014e5d0]
1000a2d6  fxch    st(2)
1000a2d8  fstp    qword ptr [0x1014e4b0]
1000a2de  fstp    qword ptr [0x1014e500]
1000a2e4  fld     dword ptr [ebx + 0x18]
1000a2e7  fistp   dword ptr [0x10088670]
1000a2ed  mov     esi, dword ptr [0x1014e4b0]
1000a2f3  mov     eax, dword ptr [0x1014e500]
1000a2f8  and     esi, 0x1f001f
1000a2fe  and     eax, 0x3e003e0
1000a303  fstp    qword ptr [0x1014e4b0]
1000a309  mov     ecx, dword ptr [0x1014e5d8]
1000a30f  mov     ebx, dword ptr [0x1014e4b0]
1000a315  and     ebx, 0x7c007c00
1000a31b  or      esi, eax
1000a31d  mov     edi, dword ptr [0x10088670]
1000a323  mov     eax, dword ptr [0x10067a04]
1000a328  add     dword ptr [0x1014e5d8], 2
1000a32f  or      esi, ebx
1000a331  shr     edi, 0x10
1000a334  mov     ebx, dword ptr [ebp + 8]
1000a337  cmp     word ptr [eax], di
1000a33a  jg      0x1000a342
1000a33c  mov     word ptr [eax], di
1000a33f  mov     word ptr [ecx], si
1000a342  mov     ecx, dword ptr [ebp + 0xc]
1000a345  add     dword ptr [0x10067a04], 2
1000a34c  dec     edx
1000a34d  je      0x1000a4a7
1000a353  mov     esi, edx
1000a355  and     esi, 1
1000a358  sub     edx, esi
1000a35a  je      0x1000a4a7
1000a360  shr     edx, 1
1000a362  fld1    
1000a364  mov     dword ptr [0x1014e4fc], edx
1000a36a  fidiv   dword ptr [0x1014e4fc]
1000a370  fild    dword ptr [ecx + 0x44]
1000a373  fild    dword ptr [ebx + 0x44]
1000a376  fsub    st(1), st(0)
1000a378  fild    dword ptr [ecx + 0x48]
1000a37b  fild    dword ptr [ebx + 0x48]
1000a37e  fsub    st(1), st(0)
1000a380  fild    dword ptr [ecx + 0x4c]
1000a383  fild    dword ptr [ebx + 0x4c]
1000a386  fsub    st(1), st(0)
1000a388  fxch    st(5)
1000a38a  fmul    st(6)
1000a38c  frndint 
1000a38e  fxch    st(3)
1000a390  fmul    st(6)
1000a392  frndint 
1000a394  fxch    st(6)
1000a396  fmulp   st(1)
1000a398  frndint 
1000a39a  fld     qword ptr [0x1002e270]
1000a3a0  fmul    st(3), st(0)
1000a3a2  fmulp   st(4)
1000a3a4  fld     dword ptr [0x1002e268]
1000a3aa  fmul    st(2), st(0)
1000a3ac  fmulp   st(6)
1000a3ae  fld     dword ptr [0x1002e250]
1000a3b4  fmul    st(1), st(0)
1000a3b6  fmulp   st(5)
1000a3b8  fld     dword ptr [ecx + 0x18]
1000a3bb  fsub    dword ptr [ebx + 0x18]
1000a3be  fld     dword ptr [ebx + 0x18]
1000a3c1  fistp   dword ptr [0x10088670]
1000a3c7  fistp   dword ptr [0x10088680]
1000a3cd  fld     st(3)
1000a3cf  fadd    qword ptr [0x1014e5d0]
1000a3d5  fld     st(2)
1000a3d7  fadd    qword ptr [0x1014e5d0]
1000a3dd  fxch    st(1)
1000a3df  fstp    qword ptr [0x1014e4b0]
1000a3e5  fstp    qword ptr [0x1014e500]
1000a3eb  fld     st(4)
1000a3ed  fadd    qword ptr [0x1014e5d0]
1000a3f3  mov     ecx, dword ptr [0x1014e4b0]
1000a3f9  mov     eax, dword ptr [0x1014e500]
1000a3fe  fstp    qword ptr [0x1014e4b0]
1000a404  fadd    st(4), st(0)
1000a406  and     ecx, 0x7c007c00
1000a40c  and     eax, 0x3e003e0
1000a411  mov     ebx, dword ptr [0x1014e4b0]
1000a417  or      ecx, eax
1000a419  fstp    qword ptr [0x1014e4b0]
1000a41f  fadd    st(4)
1000a421  fstp    qword ptr [0x1014e500]
1000a427  fadd    st(1), st(0)
1000a429  fld     qword ptr [0x1014e500]
1000a42f  fld     qword ptr [0x1014e4b0]
1000a435  and     ebx, 0x1f001f
1000a43b  mov     edi, dword ptr [0x1014e5d8]
1000a441  or      ecx, ebx
1000a443  add     dword ptr [0x1014e5d8], 4
1000a44a  mov     eax, dword ptr [0x10088670]
1000a44f  mov     esi, dword ptr [0x10067a04]
1000a455  shr     eax, 0x10
1000a458  mov     ebx, dword ptr [0x10088680]
1000a45e  cmp     word ptr [esi], ax
1000a461  jg      0x1000a475
1000a463  mov     word ptr [esi], ax
1000a466  rol     ecx, 0x10
1000a469  add     dword ptr [0x10088670], ebx
1000a46f  mov     word ptr [esi + 2], ax
1000a473  mov     dword ptr [edi], ecx
1000a475  add     dword ptr [0x10067a04], 4
1000a47c  dec     edx
1000a47d  jne     0x1000a3cd
1000a483  fstp    dword ptr [0x10088668]
1000a489  fstp    dword ptr [0x1008866c]
1000a48f  fstp    dword ptr [0x10088668]
1000a495  fstp    dword ptr [0x1008866c]
1000a49b  fstp    dword ptr [0x10088668]
1000a4a1  fstp    dword ptr [0x1008866c]
1000a4a7  pop     edi
1000a4a8  pop     esi
1000a4a9  pop     ecx
1000a4aa  pop     ebx
1000a4ab  pop     edi
1000a4ac  pop     esi
1000a4ad  pop     ebx
1000a4ae  pop     ebp
1000a4af  ret     

; ---- sub_1000a4b0  0x1000a4b0, 598 bytes
1000a4b0  push    ebp
1000a4b1  mov     ebp, esp
1000a4b3  mov     eax, dword ptr [0x1014e54c]
1000a4b8  push    ebx
1000a4b9  mov     dword ptr [0x1014e5d8], eax
1000a4be  xor     eax, eax
1000a4c0  push    esi
1000a4c1  push    edi
1000a4c2  mov     dword ptr [0x1014e510], eax
1000a4c7  mov     dword ptr [0x1014e514], eax
1000a4cc  mov     dword ptr [0x1014e588], eax
1000a4d1  mov     dword ptr [0x1014e58c], eax
1000a4d6  push    ebx
1000a4d7  push    ecx
1000a4d8  push    esi
1000a4d9  push    edi
1000a4da  mov     ebx, dword ptr [ebp + 8]
1000a4dd  mov     ecx, dword ptr [ebp + 0xc]
1000a4e0  mov     eax, dword ptr [ebx]
1000a4e2  mov     edx, dword ptr [ecx]
1000a4e4  sub     edx, eax
1000a4e6  jle     0x1000a6fd
1000a4ec  mov     esi, eax
1000a4ee  inc     edx
1000a4ef  shl     eax, 1
1000a4f1  add     dword ptr [0x1014e5d8], eax
1000a4f7  add     dword ptr [0x10067a04], eax
1000a4fd  test    esi, 1
1000a503  je      0x1000a5bd
1000a509  fild    dword ptr [ebx + 0x4c]
1000a50c  fmul    dword ptr [0x1002e250]
1000a512  fadd    qword ptr [0x1014e5d0]
1000a518  fild    dword ptr [ebx + 0x48]
1000a51b  fmul    dword ptr [0x1002e268]
1000a521  fadd    qword ptr [0x1014e5d0]
1000a527  fild    dword ptr [ebx + 0x44]
1000a52a  fmul    dword ptr [0x1002e26c]
1000a530  fadd    qword ptr [0x1014e5d0]
1000a536  fxch    st(2)
1000a538  fstp    qword ptr [0x1014e4b0]
1000a53e  fstp    qword ptr [0x1014e500]
1000a544  fld     dword ptr [ebx + 0x18]
1000a547  fistp   dword ptr [0x10088670]
1000a54d  mov     esi, dword ptr [0x1014e4b0]
1000a553  mov     eax, dword ptr [0x1014e500]
1000a558  and     esi, 0x1f001f
1000a55e  and     eax, 0x3e003e0
1000a563  fstp    qword ptr [0x1014e4b0]
1000a569  mov     ecx, dword ptr [0x1014e5d8]
1000a56f  mov     ebx, dword ptr [0x1014e4b0]
1000a575  and     ebx, 0x7c007c00
1000a57b  or      esi, eax
1000a57d  mov     edi, dword ptr [0x10088670]
1000a583  mov     eax, dword ptr [0x10067a04]
1000a588  add     dword ptr [0x1014e5d8], 2
1000a58f  or      esi, ebx
1000a591  shr     edi, 0x10
1000a594  mov     ebx, dword ptr [ebp + 8]
1000a597  cmp     word ptr [eax], di
1000a59a  jg      0x1000a59f
1000a59c  mov     word ptr [ecx], si
1000a59f  mov     ecx, dword ptr [ebp + 0xc]
1000a5a2  add     dword ptr [0x10067a04], 2
1000a5a9  dec     edx
1000a5aa  je      0x1000a6fd
1000a5b0  mov     esi, edx
1000a5b2  and     esi, 1
1000a5b5  sub     edx, esi
1000a5b7  je      0x1000a6fd
1000a5bd  shr     edx, 1
1000a5bf  fld1    
1000a5c1  mov     dword ptr [0x1014e4fc], edx
1000a5c7  fidiv   dword ptr [0x1014e4fc]
1000a5cd  fild    dword ptr [ecx + 0x44]
1000a5d0  fild    dword ptr [ebx + 0x44]
1000a5d3  fsub    st(1), st(0)
1000a5d5  fild    dword ptr [ecx + 0x48]
1000a5d8  fild    dword ptr [ebx + 0x48]
1000a5db  fsub    st(1), st(0)
1000a5dd  fild    dword ptr [ecx + 0x4c]
1000a5e0  fild    dword ptr [ebx + 0x4c]
1000a5e3  fsub    st(1), st(0)
1000a5e5  fxch    st(5)
1000a5e7  fmul    st(6)
1000a5e9  frndint 
1000a5eb  fxch    st(3)
1000a5ed  fmul    st(6)
1000a5ef  frndint 
1000a5f1  fxch    st(6)
1000a5f3  fmulp   st(1)
1000a5f5  frndint 
1000a5f7  fld     qword ptr [0x1002e270]
1000a5fd  fmul    st(3), st(0)
1000a5ff  fmulp   st(4)
1000a601  fld     dword ptr [0x1002e268]
1000a607  fmul    st(2), st(0)
1000a609  fmulp   st(6)
1000a60b  fld     dword ptr [0x1002e250]
1000a611  fmul    st(1), st(0)
1000a613  fmulp   st(5)
1000a615  fld     dword ptr [ecx + 0x18]
1000a618  fsub    dword ptr [ebx + 0x18]
1000a61b  fld     dword ptr [ebx + 0x18]
1000a61e  fistp   dword ptr [0x10088670]
1000a624  fistp   dword ptr [0x10088680]
1000a62a  fld     st(3)
1000a62c  fadd    qword ptr [0x1014e5d0]
1000a632  fld     st(2)
1000a634  fadd    qword ptr [0x1014e5d0]
1000a63a  fxch    st(1)
1000a63c  fstp    qword ptr [0x1014e4b0]
1000a642  fstp    qword ptr [0x1014e500]
1000a648  fld     st(4)
1000a64a  fadd    qword ptr [0x1014e5d0]
1000a650  mov     ecx, dword ptr [0x1014e4b0]
1000a656  mov     eax, dword ptr [0x1014e500]
1000a65b  fstp    qword ptr [0x1014e4b0]
1000a661  fadd    st(4), st(0)
1000a663  and     ecx, 0x7c007c00
1000a669  and     eax, 0x3e003e0
1000a66e  mov     ebx, dword ptr [0x1014e4b0]
1000a674  or      ecx, eax
1000a676  fstp    qword ptr [0x1014e4b0]
1000a67c  fadd    st(4)
1000a67e  fstp    qword ptr [0x1014e500]
1000a684  fadd    st(1), st(0)
1000a686  fld     qword ptr [0x1014e500]
1000a68c  fld     qword ptr [0x1014e4b0]
1000a692  and     ebx, 0x1f001f
1000a698  mov     edi, dword ptr [0x1014e5d8]
1000a69e  or      ecx, ebx
1000a6a0  add     dword ptr [0x1014e5d8], 4
1000a6a7  mov     eax, dword ptr [0x10088670]
1000a6ac  mov     esi, dword ptr [0x10067a04]
1000a6b2  shr     eax, 0x10
1000a6b5  mov     ebx, dword ptr [0x10088680]
1000a6bb  cmp     word ptr [esi], ax
1000a6be  jg      0x1000a6cb
1000a6c0  rol     ecx, 0x10
1000a6c3  add     dword ptr [0x10088670], ebx
1000a6c9  mov     dword ptr [edi], ecx
1000a6cb  add     dword ptr [0x10067a04], 4
1000a6d2  dec     edx
1000a6d3  jne     0x1000a62a
1000a6d9  fstp    dword ptr [0x10088668]
1000a6df  fstp    dword ptr [0x1008866c]
1000a6e5  fstp    dword ptr [0x10088668]
1000a6eb  fstp    dword ptr [0x1008866c]
1000a6f1  fstp    dword ptr [0x10088668]
1000a6f7  fstp    dword ptr [0x1008866c]
1000a6fd  pop     edi
1000a6fe  pop     esi
1000a6ff  pop     ecx
1000a700  pop     ebx
1000a701  pop     edi
1000a702  pop     esi
1000a703  pop     ebx
1000a704  pop     ebp
1000a705  ret     

; ---- sub_1000a710  0x1000a710, 4800 bytes
1000a710  push    ebp
1000a711  mov     ebp, esp
1000a713  mov     eax, dword ptr [0x1014e54c]
1000a718  push    ebx
1000a719  push    esi
1000a71a  push    edi
1000a71b  mov     dword ptr [0x1014e5d8], eax
1000a720  push    ebx
1000a721  push    ecx
1000a722  push    esi
1000a723  push    edi
1000a724  mov     eax, dword ptr [ebp + 8]
1000a727  mov     ecx, dword ptr [ebp + 0xc]
1000a72a  sub     ecx, eax
1000a72c  jle     0x1000b9c7
1000a732  mov     edi, dword ptr [0x1014e508]
1000a738  mov     dword ptr [0x102bc968], edi
1000a73e  fild    dword ptr [ebp + 0x10]
1000a741  mov     esi, dword ptr [ebp + 8]
1000a744  mov     edi, dword ptr [0x1014e5d8]
1000a74a  shl     esi, 1
1000a74c  mov     eax, ecx
1000a74e  add     edi, esi
1000a750  add     dword ptr [0x10067a04], esi
1000a756  shr     ecx, 4
1000a759  and     eax, 0xf
1000a75c  jne     0x1000a764
1000a75e  dec     ecx
1000a75f  mov     eax, 0x10
1000a764  mov     dword ptr [0x102bc994], ecx
1000a76a  mov     dword ptr [0x102bc998], eax
1000a76f  fild    dword ptr [ebp + 8]
1000a772  fld     dword ptr [0x1014e534]
1000a778  fld     dword ptr [0x1014e530]
1000a77e  fmul    st(2)
1000a780  fld     dword ptr [0x1014e590]
1000a786  fld     dword ptr [0x1014e598]
1000a78c  fxch    st(3)
1000a78e  fmul    st(5)
1000a790  fxch    st(2)
1000a792  fadd    dword ptr [0x1014e584]
1000a798  fxch    st(3)
1000a79a  fmul    st(4)
1000a79c  fxch    st(2)
1000a79e  faddp   st(3)
1000a7a0  fmul    st(4)
1000a7a2  fxch    st(1)
1000a7a4  fadd    dword ptr [0x1014e570]
1000a7aa  fld     dword ptr [0x1014e53c]
1000a7b0  fld     dword ptr [0x1014e53c]
1000a7b6  fmul    dword ptr [0x1002e15c]
1000a7bc  fmul    dword ptr [0x1002a224]
1000a7c2  fistp   dword ptr [0x102bc958]
1000a7c8  fmulp   st(4)
1000a7ca  faddp   st(1)
1000a7cc  fld     dword ptr [0x1014e540]
1000a7d2  fmulp   st(4)
1000a7d4  fxch    st(2)
1000a7d6  fadd    dword ptr [0x1014e518]
1000a7dc  faddp   st(3)
1000a7de  fld1    
1000a7e0  fdiv    st(3)
1000a7e2  fld     st(0)
1000a7e4  fmul    st(3)
1000a7e6  fxch    st(4)
1000a7e8  fld     st(0)
1000a7ea  fmul    dword ptr [0x1002e15c]
1000a7f0  fistp   dword ptr [0x102bc9d8]
1000a7f6  fadd    dword ptr [0x1014e4a4]
1000a7fc  fxch    st(1)
1000a7fe  fmul    st(2)
1000a800  fxch    st(3)
1000a802  fadd    dword ptr [0x1014e578]
1000a808  fxch    st(2)
1000a80a  fadd    dword ptr [0x1014e4cc]
1000a810  fld1    
1000a812  fdiv    st(2)
1000a814  fld     st(0)
1000a816  fmul    st(4)
1000a818  fxch    st(1)
1000a81a  fmul    st(2)
1000a81c  test    ecx, ecx
1000a81e  je      0x1000b4f5
1000a824  fstp    dword ptr [0x102bc9dc]
1000a82a  fld     st(4)
1000a82c  fmul    dword ptr [0x1014e5c4]
1000a832  fld     st(5)
1000a834  fadd    qword ptr [0x102bc980]
1000a83a  fxch    st(1)
1000a83c  fadd    qword ptr [0x102bc980]
1000a842  fxch    st(1)
1000a844  fstp    qword ptr [0x1014e4b0]
1000a84a  fstp    qword ptr [0x1014e500]
1000a850  mov     ebx, dword ptr [0x1014e4b0]
1000a856  mov     eax, dword ptr [0x1014e500]
1000a85b  fld     st(5)
1000a85d  fmul    dword ptr [0x1014e5b8]
1000a863  add     ebx, dword ptr [0x1014e59c]
1000a869  add     eax, dword ptr [0x1014e4ec]
1000a86f  mov     dword ptr [0x10067968], ebx
1000a875  mov     dword ptr [0x102bc9a4], eax
1000a87a  fld     st(6)
1000a87c  fadd    qword ptr [0x102bc980]
1000a882  fxch    st(1)
1000a884  fadd    qword ptr [0x102bc980]
1000a88a  fxch    st(1)
1000a88c  fstp    qword ptr [0x1014e4b0]
1000a892  fstp    qword ptr [0x1014e500]
1000a898  fsubr   st(5), st(0)
1000a89a  mov     ebx, dword ptr [0x1014e4b0]
1000a8a0  mov     eax, dword ptr [0x1014e500]
1000a8a5  fld     dword ptr [0x102bc9dc]
1000a8ab  add     ebx, dword ptr [0x1014e4a8]
1000a8b1  add     eax, dword ptr [0x1014e560]
1000a8b7  mov     dword ptr [0x1006796c], ebx
1000a8bd  mov     dword ptr [0x102bc9bc], eax
1000a8c2  fsubr   st(5), st(0)
1000a8c4  fxch    st(6)
1000a8c6  fadd    qword ptr [0x102bc950]
1000a8cc  fxch    st(5)
1000a8ce  fadd    qword ptr [0x102bc950]
1000a8d4  fxch    st(5)
1000a8d6  fstp    qword ptr [0x102bc9b0]
1000a8dc  fxch    st(5)
1000a8de  fxch    st(4)
1000a8e0  fstp    qword ptr [0x102bc9a8]
1000a8e6  fadd    dword ptr [0x1014e4cc]
1000a8ec  fxch    st(1)
1000a8ee  fadd    dword ptr [0x1014e4a4]
1000a8f4  fxch    st(2)
1000a8f6  fadd    dword ptr [0x1014e578]
1000a8fc  fxch    st(2)
1000a8fe  fxch    st(1)
1000a900  fld1    
1000a902  fdiv    st(2)
1000a904  mov     ebx, dword ptr [0x102bc9a4]
1000a90a  cmp     ebx, dword ptr [0x1014e4bc]
1000a910  jle     0x1000a920
1000a912  mov     ecx, dword ptr [0x1014e4bc]
1000a918  mov     dword ptr [0x102bc9a4], ecx
1000a91e  jmp     0x1000a92f
1000a920  cmp     ebx, 0
1000a923  jge     0x1000a92f
1000a925  mov     dword ptr [0x102bc9a4], 0
1000a92f  mov     eax, dword ptr [0x102bc9bc]
1000a934  cmp     eax, dword ptr [0x1014e4c0]
1000a93a  jle     0x1000a94a
1000a93c  mov     ecx, dword ptr [0x1014e4c0]
1000a942  mov     dword ptr [0x102bc9bc], ecx
1000a948  jmp     0x1000a959
1000a94a  cmp     eax, 0
1000a94d  jge     0x1000a959
1000a94f  mov     dword ptr [0x102bc9bc], 0
1000a959  mov     esi, dword ptr [0x102bc9a4]
1000a95f  mov     eax, dword ptr [0x102bc9bc]
1000a964  mov     ecx, dword ptr [0x1014e4b8]
1000a96a  sar     esi, cl
1000a96c  sar     eax, cl
1000a96e  and     esi, 0xff
1000a974  and     eax, 0xff
1000a979  mov     dword ptr [0x102bc96c], esi
1000a97f  mov     dword ptr [0x102bc9a0], eax
1000a984  mov     esi, dword ptr [0x102bc9a4]
1000a98a  mov     eax, dword ptr [0x102bc9bc]
1000a98f  mov     ecx, dword ptr [0x1014e4ac]
1000a995  shr     esi, cl
1000a997  shr     eax, cl
1000a999  imul    eax, dword ptr [0x1014e5bc]
1000a9a0  add     esi, eax
1000a9a2  mov     edx, esi
1000a9a4  shl     esi, 1
1000a9a6  add     edx, esi
1000a9a8  add     edx, dword ptr [0x1014e52c]
1000a9ae  xor     ecx, ecx
1000a9b0  mov     cl, byte ptr [edx + 3]
1000a9b3  mov     eax, ecx
1000a9b5  mov     cl, byte ptr [edx]
1000a9b7  sub     eax, ecx
1000a9b9  imul    eax, dword ptr [0x102bc96c]
1000a9c0  shl     ecx, 8
1000a9c3  add     eax, ecx
1000a9c5  mov     dword ptr [0x102bc98c], eax
1000a9ca  xor     ecx, ecx
1000a9cc  mov     cl, byte ptr [edx + 4]
1000a9cf  mov     eax, ecx
1000a9d1  mov     cl, byte ptr [edx + 1]
1000a9d4  sub     eax, ecx
1000a9d6  imul    eax, dword ptr [0x102bc96c]
1000a9dd  shl     ecx, 8
1000a9e0  add     eax, ecx
1000a9e2  mov     dword ptr [0x102bc978], eax
1000a9e7  xor     ecx, ecx
1000a9e9  mov     cl, byte ptr [edx + 5]
1000a9ec  mov     eax, ecx
1000a9ee  mov     cl, byte ptr [edx + 2]
1000a9f1  sub     eax, ecx
1000a9f3  imul    eax, dword ptr [0x102bc96c]
1000a9fa  shl     ecx, 8
1000a9fd  add     eax, ecx
1000a9ff  mov     dword ptr [0x102bc970], eax
1000aa04  add     edx, dword ptr [0x1014e5bc]
1000aa0a  add     edx, dword ptr [0x1014e5bc]
1000aa10  add     edx, dword ptr [0x1014e5bc]
1000aa16  xor     ecx, ecx
1000aa18  mov     cl, byte ptr [edx + 3]
1000aa1b  mov     eax, ecx
1000aa1d  mov     cl, byte ptr [edx]
1000aa1f  sub     eax, ecx
1000aa21  imul    eax, dword ptr [0x102bc96c]
1000aa28  shl     ecx, 8
1000aa2b  add     eax, ecx
1000aa2d  mov     dword ptr [0x102bc990], eax
1000aa32  xor     ecx, ecx
1000aa34  mov     cl, byte ptr [edx + 4]
1000aa37  mov     eax, ecx
1000aa39  mov     cl, byte ptr [edx + 1]
1000aa3c  sub     eax, ecx
1000aa3e  imul    eax, dword ptr [0x102bc96c]
1000aa45  shl     ecx, 8
1000aa48  add     eax, ecx
1000aa4a  mov     dword ptr [0x102bc97c], eax
1000aa4f  xor     ecx, ecx
1000aa51  mov     cl, byte ptr [edx + 5]
1000aa54  mov     eax, ecx
1000aa56  mov     cl, byte ptr [edx + 2]
1000aa59  sub     eax, ecx
1000aa5b  imul    eax, dword ptr [0x102bc96c]
1000aa62  shl     ecx, 8
1000aa65  add     eax, ecx
1000aa67  mov     dword ptr [0x102bc974], eax
1000aa6c  mov     eax, dword ptr [0x102bc990]
1000aa71  sub     eax, dword ptr [0x102bc98c]
1000aa77  imul    eax, dword ptr [0x102bc9a0]
1000aa7e  sar     eax, 8
1000aa81  add     eax, dword ptr [0x102bc98c]
1000aa87  shr     eax, 8
1000aa8a  and     eax, 0xfe
1000aa8f  mov     dword ptr [0x102bc9b8], eax
1000aa94  mov     eax, dword ptr [0x102bc97c]
1000aa99  sub     eax, dword ptr [0x102bc978]
1000aa9f  imul    eax, dword ptr [0x102bc9a0]
1000aaa6  sar     eax, 8
1000aaa9  add     eax, dword ptr [0x102bc978]
1000aaaf  shr     eax, 8
1000aab2  and     eax, 0xfe
1000aab7  mov     dword ptr [0x102bc99c], eax
1000aabc  mov     eax, dword ptr [0x102bc974]
1000aac1  sub     eax, dword ptr [0x102bc970]
1000aac7  imul    eax, dword ptr [0x102bc9a0]
1000aace  sar     eax, 8
1000aad1  add     eax, dword ptr [0x102bc970]
1000aad7  shr     eax, 8
1000aada  and     eax, 0xfe
1000aadf  mov     dword ptr [0x102bc988], eax
1000aae4  fstp    dword ptr [0x102bc9c4]
1000aaea  fstp    dword ptr [0x102bc9c0]
1000aaf0  fstp    dword ptr [0x102bc9cc]
1000aaf6  fstp    dword ptr [0x102bc9c8]
1000aafc  fstp    dword ptr [0x102bc9d4]
1000ab02  fstp    dword ptr [0x102bc9d0]
1000ab08  fild    dword ptr [0x102bc9b8]
1000ab0e  fild    dword ptr [0x102bc99c]
1000ab14  fild    dword ptr [0x102bc988]
1000ab1a  mov     ebx, dword ptr [0x10067968]
1000ab20  mov     eax, dword ptr [0x1006796c]
1000ab25  add     ebx, dword ptr [0x1014e4dc]
1000ab2b  add     eax, dword ptr [0x1014e550]
1000ab31  mov     ecx, dword ptr [0x1014e5b4]
1000ab37  mov     dword ptr [0x1014e4b0], ebx
1000ab3d  shl     eax, cl
1000ab3f  push    ebp
1000ab40  mov     dword ptr [0x1014e500], eax
1000ab45  mov     ebp, dword ptr [0x102bc9b0]
1000ab4b  and     eax, dword ptr [0x1014e5a8]
1000ab51  and     ebx, dword ptr [0x1014e4e8]
1000ab57  shl     ebp, cl
1000ab59  add     eax, ebx
1000ab5b  mov     edx, dword ptr [0x1014e500]
1000ab61  mov     esi, dword ptr [0x102bc968]
1000ab67  shr     eax, 0x10
1000ab6a  mov     dword ptr [0x102bc9b0], ebp
1000ab70  mov     ebx, dword ptr [0x1014e4b0]
1000ab76  mov     ax, word ptr [esi + eax*2]
1000ab7a  add     edx, dword ptr [0x102bc9b0]
1000ab80  xor     eax, 0
1000ab83  mov     ecx, edx
1000ab85  add     ebx, dword ptr [0x102bc9a8]
1000ab8b  and     ecx, dword ptr [0x1014e5a8]
1000ab91  rol     eax, 0x10
1000ab94  and     ebx, dword ptr [0x1014e4e8]
1000ab9a  xor     eax, 0
1000ab9d  add     ecx, ebx
1000ab9f  add     edx, dword ptr [0x102bc9b0]
1000aba5  mov     esi, dword ptr [0x102bc968]
1000abab  shr     ecx, 0x10
1000abae  add     ebx, dword ptr [0x102bc9a8]
1000abb4  mov     ax, word ptr [esi + ecx*2]
1000abb8  mov     ecx, edx
1000abba  xor     eax, 0
1000abbd  and     ecx, dword ptr [0x1014e5a8]
1000abc3  mov     esi, eax
1000abc5  mov     ebp, eax
1000abc7  and     esi, 0x7c007c00
1000abcd  and     ebp, 0x3e003e0
1000abd3  mov     dword ptr [0x1014e588], esi
1000abd9  mov     dword ptr [0x1014e510], ebp
1000abdf  fild    qword ptr [0x1014e588]
1000abe5  mov     ebp, eax
1000abe7  fmul    st(3)
1000abe9  fild    qword ptr [0x1014e510]
1000abef  and     ebp, 0x1f001f
1000abf5  and     ebx, dword ptr [0x1014e4e8]
1000abfb  mov     dword ptr [0x1014e548], ebp
1000ac01  fmul    st(3)
1000ac03  fild    dword ptr [0x1014e548]
1000ac09  fmul    st(3)
1000ac0b  fxch    st(2)
1000ac0d  fadd    qword ptr [0x1014e5d0]
1000ac13  fxch    st(1)
1000ac15  fadd    qword ptr [0x1014e5d0]
1000ac1b  fxch    st(2)
1000ac1d  fadd    qword ptr [0x1014e5d0]
1000ac23  fxch    st(1)
1000ac25  fstp    qword ptr [0x1014e4b0]
1000ac2b  fstp    qword ptr [0x1014e500]
1000ac31  mov     eax, dword ptr [0x1014e4b0]
1000ac36  mov     ebp, dword ptr [0x1014e500]
1000ac3c  fstp    qword ptr [0x1014e4b0]
1000ac42  and     eax, 0x7c007c00
1000ac47  and     ebp, 0x1f001f
1000ac4d  mov     esi, dword ptr [0x1014e4b0]
1000ac53  or      ebp, eax
1000ac55  add     ecx, ebx
1000ac57  and     esi, 0x3e003e0
1000ac5d  shr     ecx, 0x10
1000ac60  or      ebp, esi
1000ac62  xor     eax, 0
1000ac65  mov     esi, dword ptr [0x102bc968]
1000ac6b  rol     ebp, 0x10
1000ac6e  add     edx, dword ptr [0x102bc9b0]
1000ac74  mov     ax, word ptr [esi + ecx*2]
1000ac78  mov     ecx, dword ptr [0x102bc9d8]
1000ac7e  mov     esi, dword ptr [0x102bc9d8]
1000ac84  add     ecx, dword ptr [0x102bc958]
1000ac8a  shr     esi, 0x10
1000ac8d  mov     dword ptr [0x102bc9d8], ecx
1000ac93  mov     ecx, dword ptr [0x10067a04]
1000ac99  cmp     si, word ptr [ecx]
1000ac9c  jle     0x1000aca7
1000ac9e  mov     dword ptr [edi], ebp
1000aca0  mov     word ptr [ecx], si
1000aca3  mov     word ptr [ecx + 2], si
1000aca7  mov     ecx, edx
1000aca9  add     ebx, dword ptr [0x102bc9a8]
1000acaf  and     ecx, dword ptr [0x1014e5a8]
1000acb5  and     ebx, dword ptr [0x1014e4e8]
1000acbb  xor     eax, 0
1000acbe  add     ecx, ebx
1000acc0  mov     esi, dword ptr [0x102bc968]
1000acc6  rol     eax, 0x10
1000acc9  add     edx, dword ptr [0x102bc9b0]
1000accf  shr     ecx, 0x10
1000acd2  add     ebx, dword ptr [0x102bc9a8]
1000acd8  mov     ax, word ptr [esi + ecx*2]
1000acdc  mov     ecx, edx
1000acde  xor     eax, 0
1000ace1  and     ecx, dword ptr [0x1014e5a8]
1000ace7  mov     esi, eax
1000ace9  mov     ebp, eax
1000aceb  and     esi, 0x7c007c00
1000acf1  and     ebp, 0x3e003e0
1000acf7  mov     dword ptr [0x1014e588], esi
1000acfd  mov     dword ptr [0x1014e510], ebp
1000ad03  fild    qword ptr [0x1014e588]
1000ad09  mov     ebp, eax
1000ad0b  fmul    st(3)
1000ad0d  fild    qword ptr [0x1014e510]
1000ad13  and     ebp, 0x1f001f
1000ad19  and     ebx, dword ptr [0x1014e4e8]
1000ad1f  mov     dword ptr [0x1014e548], ebp
1000ad25  fmul    st(3)
1000ad27  fild    dword ptr [0x1014e548]
1000ad2d  fmul    st(3)
1000ad2f  fxch    st(2)
1000ad31  fadd    qword ptr [0x1014e5d0]
1000ad37  fxch    st(1)
1000ad39  fadd    qword ptr [0x1014e5d0]
1000ad3f  fxch    st(2)
1000ad41  fadd    qword ptr [0x1014e5d0]
1000ad47  fxch    st(1)
1000ad49  fstp    qword ptr [0x1014e4b0]
1000ad4f  fstp    qword ptr [0x1014e500]
1000ad55  mov     eax, dword ptr [0x1014e4b0]
1000ad5a  mov     ebp, dword ptr [0x1014e500]
1000ad60  fstp    qword ptr [0x1014e4b0]
1000ad66  and     eax, 0x7c007c00
1000ad6b  and     ebp, 0x1f001f
1000ad71  mov     esi, dword ptr [0x1014e4b0]
1000ad77  or      ebp, eax
1000ad79  add     ecx, ebx
1000ad7b  and     esi, 0x3e003e0
1000ad81  shr     ecx, 0x10
1000ad84  or      ebp, esi
1000ad86  xor     eax, 0
1000ad89  mov     esi, dword ptr [0x102bc968]
1000ad8f  rol     ebp, 0x10
1000ad92  add     edx, dword ptr [0x102bc9b0]
1000ad98  mov     ax, word ptr [esi + ecx*2]
1000ad9c  mov     ecx, dword ptr [0x102bc9d8]
1000ada2  mov     esi, dword ptr [0x102bc9d8]
1000ada8  add     ecx, dword ptr [0x102bc958]
1000adae  shr     esi, 0x10
1000adb1  mov     dword ptr [0x102bc9d8], ecx
1000adb7  mov     ecx, dword ptr [0x10067a04]
1000adbd  cmp     si, word ptr [ecx + 4]
1000adc1  jle     0x1000adce
1000adc3  mov     dword ptr [edi + 4], ebp
1000adc6  mov     word ptr [ecx + 4], si
1000adca  mov     word ptr [ecx + 6], si
1000adce  mov     ecx, edx
1000add0  add     ebx, dword ptr [0x102bc9a8]
1000add6  and     ecx, dword ptr [0x1014e5a8]
1000addc  and     ebx, dword ptr [0x1014e4e8]
1000ade2  xor     eax, 0
1000ade5  add     ecx, ebx
1000ade7  mov     esi, dword ptr [0x102bc968]
1000aded  rol     eax, 0x10
1000adf0  add     edx, dword ptr [0x102bc9b0]
1000adf6  shr     ecx, 0x10
1000adf9  add     ebx, dword ptr [0x102bc9a8]
1000adff  mov     ax, word ptr [esi + ecx*2]
1000ae03  mov     ecx, edx
1000ae05  xor     eax, 0
1000ae08  and     ecx, dword ptr [0x1014e5a8]
1000ae0e  mov     esi, eax
1000ae10  mov     ebp, eax
1000ae12  and     esi, 0x7c007c00
1000ae18  and     ebp, 0x3e003e0
1000ae1e  mov     dword ptr [0x1014e588], esi
1000ae24  mov     dword ptr [0x1014e510], ebp
1000ae2a  fild    qword ptr [0x1014e588]
1000ae30  mov     ebp, eax
1000ae32  fmul    st(3)
1000ae34  fild    qword ptr [0x1014e510]
1000ae3a  and     ebp, 0x1f001f
1000ae40  and     ebx, dword ptr [0x1014e4e8]
1000ae46  mov     dword ptr [0x1014e548], ebp
1000ae4c  fmul    st(3)
1000ae4e  fild    dword ptr [0x1014e548]
1000ae54  fmul    st(3)
1000ae56  fxch    st(2)
1000ae58  fadd    qword ptr [0x1014e5d0]
1000ae5e  fxch    st(1)
1000ae60  fadd    qword ptr [0x1014e5d0]
1000ae66  fxch    st(2)
1000ae68  fadd    qword ptr [0x1014e5d0]
1000ae6e  fxch    st(1)
1000ae70  fstp    qword ptr [0x1014e4b0]
1000ae76  fstp    qword ptr [0x1014e500]
1000ae7c  mov     eax, dword ptr [0x1014e4b0]
1000ae81  mov     ebp, dword ptr [0x1014e500]
1000ae87  fstp    qword ptr [0x1014e4b0]
1000ae8d  and     eax, 0x7c007c00
1000ae92  and     ebp, 0x1f001f
1000ae98  mov     esi, dword ptr [0x1014e4b0]
1000ae9e  or      ebp, eax
1000aea0  add     ecx, ebx
1000aea2  and     esi, 0x3e003e0
1000aea8  shr     ecx, 0x10
1000aeab  or      ebp, esi
1000aead  xor     eax, 0
1000aeb0  mov     esi, dword ptr [0x102bc968]
1000aeb6  rol     ebp, 0x10
1000aeb9  add     edx, dword ptr [0x102bc9b0]
1000aebf  mov     ax, word ptr [esi + ecx*2]
1000aec3  mov     ecx, dword ptr [0x102bc9d8]
1000aec9  mov     esi, dword ptr [0x102bc9d8]
1000aecf  add     ecx, dword ptr [0x102bc958]
1000aed5  shr     esi, 0x10
1000aed8  mov     dword ptr [0x102bc9d8], ecx
1000aede  mov     ecx, dword ptr [0x10067a04]
1000aee4  cmp     si, word ptr [ecx + 8]
1000aee8  jle     0x1000aef5
1000aeea  mov     dword ptr [edi + 8], ebp
1000aeed  mov     word ptr [ecx + 8], si
1000aef1  mov     word ptr [ecx + 0xa], si
1000aef5  mov     ecx, edx
1000aef7  add     ebx, dword ptr [0x102bc9a8]
1000aefd  and     ecx, dword ptr [0x1014e5a8]
1000af03  and     ebx, dword ptr [0x1014e4e8]
1000af09  xor     eax, 0
1000af0c  add     ecx, ebx
1000af0e  mov     esi, dword ptr [0x102bc968]
1000af14  shr     ecx, 0x10
1000af17  add     edx, dword ptr [0x102bc9b0]
1000af1d  rol     eax, 0x10
1000af20  mov     ax, word ptr [esi + ecx*2]
1000af24  mov     ecx, edx
1000af26  xor     eax, 0
1000af29  and     ecx, dword ptr [0x1014e5a8]
1000af2f  mov     esi, eax
1000af31  mov     ebp, eax
1000af33  and     esi, 0x7c007c00
1000af39  and     ebp, 0x3e003e0
1000af3f  mov     dword ptr [0x1014e588], esi
1000af45  mov     dword ptr [0x1014e510], ebp
1000af4b  add     ebx, dword ptr [0x102bc9a8]
1000af51  fild    qword ptr [0x1014e588]
1000af57  mov     ebp, eax
1000af59  fmul    st(3)
1000af5b  fild    qword ptr [0x1014e510]
1000af61  and     ebp, 0x1f001f
1000af67  and     ebx, dword ptr [0x1014e4e8]
1000af6d  mov     dword ptr [0x1014e548], ebp
1000af73  fmul    st(3)
1000af75  fild    dword ptr [0x1014e548]
1000af7b  fmul    st(3)
1000af7d  fxch    st(2)
1000af7f  fadd    qword ptr [0x1014e5d0]
1000af85  fxch    st(1)
1000af87  fadd    qword ptr [0x1014e5d0]
1000af8d  fxch    st(2)
1000af8f  fadd    qword ptr [0x1014e5d0]
1000af95  fxch    st(1)
1000af97  fstp    qword ptr [0x1014e4b0]
1000af9d  fstp    qword ptr [0x1014e500]
1000afa3  mov     eax, dword ptr [0x1014e4b0]
1000afa8  mov     ebp, dword ptr [0x1014e500]
1000afae  fstp    qword ptr [0x1014e4b0]
1000afb4  and     eax, 0x7c007c00
1000afb9  and     ebp, 0x1f001f
1000afbf  mov     esi, dword ptr [0x1014e4b0]
1000afc5  or      ebp, eax
1000afc7  add     ecx, ebx
1000afc9  and     esi, 0x3e003e0
1000afcf  shr     ecx, 0x10
1000afd2  or      ebp, esi
1000afd4  xor     eax, 0
1000afd7  mov     esi, dword ptr [0x102bc968]
1000afdd  rol     ebp, 0x10
1000afe0  add     edx, dword ptr [0x102bc9b0]
1000afe6  mov     ax, word ptr [esi + ecx*2]
1000afea  mov     ecx, dword ptr [0x102bc9d8]
1000aff0  mov     esi, dword ptr [0x102bc9d8]
1000aff6  add     ecx, dword ptr [0x102bc958]
1000affc  shr     esi, 0x10
1000afff  mov     dword ptr [0x102bc9d8], ecx
1000b005  mov     ecx, dword ptr [0x10067a04]
1000b00b  cmp     si, word ptr [ecx + 0xc]
1000b00f  jle     0x1000b01c
1000b011  mov     dword ptr [edi + 0xc], ebp
1000b014  mov     word ptr [ecx + 0xc], si
1000b018  mov     word ptr [ecx + 0xe], si
1000b01c  mov     ecx, edx
1000b01e  add     ebx, dword ptr [0x102bc9a8]
1000b024  and     ecx, dword ptr [0x1014e5a8]
1000b02a  and     ebx, dword ptr [0x1014e4e8]
1000b030  xor     eax, 0
1000b033  add     ecx, ebx
1000b035  mov     esi, dword ptr [0x102bc968]
1000b03b  shr     ecx, 0x10
1000b03e  add     edx, dword ptr [0x102bc9b0]
1000b044  rol     eax, 0x10
1000b047  mov     ax, word ptr [esi + ecx*2]
1000b04b  mov     ecx, edx
1000b04d  xor     eax, 0
1000b050  and     ecx, dword ptr [0x1014e5a8]
1000b056  mov     esi, eax
1000b058  mov     ebp, eax
1000b05a  and     esi, 0x7c007c00
1000b060  and     ebp, 0x3e003e0
1000b066  mov     dword ptr [0x1014e588], esi
1000b06c  mov     dword ptr [0x1014e510], ebp
1000b072  add     ebx, dword ptr [0x102bc9a8]
1000b078  fild    qword ptr [0x1014e588]
1000b07e  mov     ebp, eax
1000b080  fmul    st(3)
1000b082  fild    qword ptr [0x1014e510]
1000b088  and     ebp, 0x1f001f
1000b08e  and     ebx, dword ptr [0x1014e4e8]
1000b094  mov     dword ptr [0x1014e548], ebp
1000b09a  fmul    st(3)
1000b09c  fild    dword ptr [0x1014e548]
1000b0a2  fmul    st(3)
1000b0a4  fxch    st(2)
1000b0a6  fadd    qword ptr [0x1014e5d0]
1000b0ac  fxch    st(1)
1000b0ae  fadd    qword ptr [0x1014e5d0]
1000b0b4  fxch    st(2)
1000b0b6  fadd    qword ptr [0x1014e5d0]
1000b0bc  fxch    st(1)
1000b0be  fstp    qword ptr [0x1014e4b0]
1000b0c4  fstp    qword ptr [0x1014e500]
1000b0ca  mov     eax, dword ptr [0x1014e4b0]
1000b0cf  mov     ebp, dword ptr [0x1014e500]
1000b0d5  fstp    qword ptr [0x1014e4b0]
1000b0db  and     eax, 0x7c007c00
1000b0e0  and     ebp, 0x1f001f
1000b0e6  mov     esi, dword ptr [0x1014e4b0]
1000b0ec  or      ebp, eax
1000b0ee  add     ecx, ebx
1000b0f0  and     esi, 0x3e003e0
1000b0f6  shr     ecx, 0x10
1000b0f9  or      ebp, esi
1000b0fb  xor     eax, 0
1000b0fe  mov     esi, dword ptr [0x102bc968]
1000b104  rol     ebp, 0x10
1000b107  add     edx, dword ptr [0x102bc9b0]
1000b10d  mov     ax, word ptr [esi + ecx*2]
1000b111  mov     ecx, dword ptr [0x102bc9d8]
1000b117  mov     esi, dword ptr [0x102bc9d8]
1000b11d  add     ecx, dword ptr [0x102bc958]
1000b123  shr     esi, 0x10
1000b126  mov     dword ptr [0x102bc9d8], ecx
1000b12c  mov     ecx, dword ptr [0x10067a04]
1000b132  cmp     si, word ptr [ecx + 0x10]
1000b136  jle     0x1000b143
1000b138  mov     dword ptr [edi + 0x10], ebp
1000b13b  mov     word ptr [ecx + 0x10], si
1000b13f  mov     word ptr [ecx + 0x12], si
1000b143  mov     ecx, edx
1000b145  add     ebx, dword ptr [0x102bc9a8]
1000b14b  and     ecx, dword ptr [0x1014e5a8]
1000b151  and     ebx, dword ptr [0x1014e4e8]
1000b157  xor     eax, 0
1000b15a  add     ecx, ebx
1000b15c  mov     esi, dword ptr [0x102bc968]
1000b162  shr     ecx, 0x10
1000b165  add     edx, dword ptr [0x102bc9b0]
1000b16b  rol     eax, 0x10
1000b16e  mov     ax, word ptr [esi + ecx*2]
1000b172  mov     ecx, edx
1000b174  xor     eax, 0
1000b177  and     ecx, dword ptr [0x1014e5a8]
1000b17d  mov     esi, eax
1000b17f  mov     ebp, eax
1000b181  and     esi, 0x7c007c00
1000b187  and     ebp, 0x3e003e0
1000b18d  mov     dword ptr [0x1014e588], esi
1000b193  mov     dword ptr [0x1014e510], ebp
1000b199  add     ebx, dword ptr [0x102bc9a8]
1000b19f  fild    qword ptr [0x1014e588]
1000b1a5  mov     ebp, eax
1000b1a7  fmul    st(3)
1000b1a9  fild    qword ptr [0x1014e510]
1000b1af  and     ebp, 0x1f001f
1000b1b5  and     ebx, dword ptr [0x1014e4e8]
1000b1bb  mov     dword ptr [0x1014e548], ebp
1000b1c1  fmul    st(3)
1000b1c3  fild    dword ptr [0x1014e548]
1000b1c9  fmul    st(3)
1000b1cb  fxch    st(2)
1000b1cd  fadd    qword ptr [0x1014e5d0]
1000b1d3  fxch    st(1)
1000b1d5  fadd    qword ptr [0x1014e5d0]
1000b1db  fxch    st(2)
1000b1dd  fadd    qword ptr [0x1014e5d0]
1000b1e3  fxch    st(1)
1000b1e5  fstp    qword ptr [0x1014e4b0]
1000b1eb  fstp    qword ptr [0x1014e500]
1000b1f1  mov     eax, dword ptr [0x1014e4b0]
1000b1f6  mov     ebp, dword ptr [0x1014e500]
1000b1fc  fstp    qword ptr [0x1014e4b0]
1000b202  and     eax, 0x7c007c00
1000b207  and     ebp, 0x1f001f
1000b20d  mov     esi, dword ptr [0x1014e4b0]
1000b213  or      ebp, eax
1000b215  add     ecx, ebx
1000b217  and     esi, 0x3e003e0
1000b21d  shr     ecx, 0x10
1000b220  or      ebp, esi
1000b222  xor     eax, 0
1000b225  mov     esi, dword ptr [0x102bc968]
1000b22b  rol     ebp, 0x10
1000b22e  add     edx, dword ptr [0x102bc9b0]
1000b234  mov     ax, word ptr [esi + ecx*2]
1000b238  mov     ecx, dword ptr [0x102bc9d8]
1000b23e  mov     esi, dword ptr [0x102bc9d8]
1000b244  add     ecx, dword ptr [0x102bc958]
1000b24a  shr     esi, 0x10
1000b24d  mov     dword ptr [0x102bc9d8], ecx
1000b253  mov     ecx, dword ptr [0x10067a04]
1000b259  cmp     si, word ptr [ecx + 0x14]
1000b25d  jle     0x1000b26a
1000b25f  mov     dword ptr [edi + 0x14], ebp
1000b262  mov     word ptr [ecx + 0x14], si
1000b266  mov     word ptr [ecx + 0x16], si
1000b26a  mov     ecx, edx
1000b26c  add     ebx, dword ptr [0x102bc9a8]
1000b272  and     ecx, dword ptr [0x1014e5a8]
1000b278  and     ebx, dword ptr [0x1014e4e8]
1000b27e  xor     eax, 0
1000b281  add     ecx, ebx
1000b283  mov     esi, dword ptr [0x102bc968]
1000b289  shr     ecx, 0x10
1000b28c  add     edx, dword ptr [0x102bc9b0]
1000b292  rol     eax, 0x10
1000b295  mov     ax, word ptr [esi + ecx*2]
1000b299  mov     ecx, edx
1000b29b  xor     eax, 0
1000b29e  and     ecx, dword ptr [0x1014e5a8]
1000b2a4  mov     esi, eax
1000b2a6  mov     ebp, eax
1000b2a8  and     esi, 0x7c007c00
1000b2ae  and     ebp, 0x3e003e0
1000b2b4  mov     dword ptr [0x1014e588], esi
1000b2ba  mov     dword ptr [0x1014e510], ebp
1000b2c0  add     ebx, dword ptr [0x102bc9a8]
1000b2c6  fild    qword ptr [0x1014e588]
1000b2cc  mov     ebp, eax
1000b2ce  fmul    st(3)
1000b2d0  fild    qword ptr [0x1014e510]
1000b2d6  and     ebp, 0x1f001f
1000b2dc  and     ebx, dword ptr [0x1014e4e8]
1000b2e2  mov     dword ptr [0x1014e548], ebp
1000b2e8  fmul    st(3)
1000b2ea  fild    dword ptr [0x1014e548]
1000b2f0  fmul    st(3)
1000b2f2  fxch    st(2)
1000b2f4  fadd    qword ptr [0x1014e5d0]
1000b2fa  fxch    st(1)
1000b2fc  fadd    qword ptr [0x1014e5d0]
1000b302  fxch    st(2)
1000b304  fadd    qword ptr [0x1014e5d0]
1000b30a  fxch    st(1)
1000b30c  fstp    qword ptr [0x1014e4b0]
1000b312  fstp    qword ptr [0x1014e500]
1000b318  mov     eax, dword ptr [0x1014e4b0]
1000b31d  mov     ebp, dword ptr [0x1014e500]
1000b323  fstp    qword ptr [0x1014e4b0]
1000b329  and     eax, 0x7c007c00
1000b32e  and     ebp, 0x1f001f
1000b334  mov     esi, dword ptr [0x1014e4b0]
1000b33a  or      ebp, eax
1000b33c  add     ecx, ebx
1000b33e  and     esi, 0x3e003e0
1000b344  shr     ecx, 0x10
1000b347  or      ebp, esi
1000b349  xor     eax, 0
1000b34c  mov     esi, dword ptr [0x102bc968]
1000b352  rol     ebp, 0x10
1000b355  add     edx, dword ptr [0x102bc9b0]
1000b35b  mov     ax, word ptr [esi + ecx*2]
1000b35f  mov     ecx, dword ptr [0x102bc9d8]
1000b365  mov     esi, dword ptr [0x102bc9d8]
1000b36b  add     ecx, dword ptr [0x102bc958]
1000b371  shr     esi, 0x10
1000b374  mov     dword ptr [0x102bc9d8], ecx
1000b37a  mov     ecx, dword ptr [0x10067a04]
1000b380  cmp     si, word ptr [ecx + 0x18]
1000b384  jle     0x1000b391
1000b386  mov     dword ptr [edi + 0x18], ebp
1000b389  mov     word ptr [ecx + 0x18], si
1000b38d  mov     word ptr [ecx + 0x1a], si
1000b391  mov     ecx, edx
1000b393  add     ebx, dword ptr [0x102bc9a8]
1000b399  and     ecx, dword ptr [0x1014e5a8]
1000b39f  and     ebx, dword ptr [0x1014e4e8]
1000b3a5  xor     eax, 0
1000b3a8  add     ecx, ebx
1000b3aa  mov     esi, dword ptr [0x102bc968]
1000b3b0  shr     ecx, 0x10
1000b3b3  add     edx, dword ptr [0x102bc9b0]
1000b3b9  rol     eax, 0x10
1000b3bc  mov     ax, word ptr [esi + ecx*2]
1000b3c0  mov     ecx, edx
1000b3c2  xor     eax, 0
1000b3c5  and     ecx, dword ptr [0x1014e5a8]
1000b3cb  mov     esi, eax
1000b3cd  mov     ebp, eax
1000b3cf  and     esi, 0x7c007c00
1000b3d5  and     ebp, 0x3e003e0
1000b3db  mov     dword ptr [0x1014e588], esi
1000b3e1  mov     dword ptr [0x1014e510], ebp
1000b3e7  add     ebx, dword ptr [0x102bc9a8]
1000b3ed  fild    qword ptr [0x1014e588]
1000b3f3  mov     ebp, eax
1000b3f5  fmul    st(3)
1000b3f7  fild    qword ptr [0x1014e510]
1000b3fd  and     ebp, 0x1f001f
1000b403  and     ebx, dword ptr [0x1014e4e8]
1000b409  mov     dword ptr [0x1014e548], ebp
1000b40f  fmul    st(3)
1000b411  fild    dword ptr [0x1014e548]
1000b417  fmul    st(3)
1000b419  fxch    st(2)
1000b41b  fadd    qword ptr [0x1014e5d0]
1000b421  fxch    st(1)
1000b423  fadd    qword ptr [0x1014e5d0]
1000b429  fxch    st(2)
1000b42b  fadd    qword ptr [0x1014e5d0]
1000b431  fxch    st(1)
1000b433  fstp    qword ptr [0x1014e4b0]
1000b439  fstp    qword ptr [0x1014e500]
1000b43f  mov     eax, dword ptr [0x1014e4b0]
1000b444  mov     ebp, dword ptr [0x1014e500]
1000b44a  fstp    qword ptr [0x1014e4b0]
1000b450  and     eax, 0x7c007c00
1000b455  and     ebp, 0x1f001f
1000b45b  mov     esi, dword ptr [0x1014e4b0]
1000b461  or      ebp, eax
1000b463  fstp    dword ptr [0x1014e4b0]
1000b469  fstp    dword ptr [0x1014e500]
1000b46f  fstp    dword ptr [0x1014e4b0]
1000b475  and     esi, 0x3e003e0
1000b47b  fld     dword ptr [0x102bc9d0]
1000b481  fld     dword ptr [0x102bc9d4]
1000b487  or      ebp, esi
1000b489  fld     dword ptr [0x102bc9c8]
1000b48f  fld     dword ptr [0x102bc9cc]
1000b495  rol     ebp, 0x10
1000b498  fld     dword ptr [0x102bc9c0]
1000b49e  fld     dword ptr [0x102bc9c4]
1000b4a4  mov     ecx, dword ptr [0x102bc9d8]
1000b4aa  mov     esi, dword ptr [0x102bc9d8]
1000b4b0  add     ecx, dword ptr [0x102bc958]
1000b4b6  shr     esi, 0x10
1000b4b9  mov     dword ptr [0x102bc9d8], ecx
1000b4bf  mov     ecx, dword ptr [0x10067a04]
1000b4c5  cmp     si, word ptr [ecx + 0x1c]
1000b4c9  jle     0x1000b4d6
1000b4cb  mov     dword ptr [edi + 0x1c], ebp
1000b4ce  mov     word ptr [ecx + 0x1c], si
1000b4d2  mov     word ptr [ecx + 0x1e], si
1000b4d6  pop     ebp
1000b4d7  fld     st(0)
1000b4d9  fmul    st(4)
1000b4db  fxch    st(1)
1000b4dd  fmul    st(2)
1000b4df  add     edi, 0x20
1000b4e2  add     dword ptr [0x10067a04], 0x20
1000b4e9  dec     dword ptr [0x102bc994]
1000b4ef  jne     0x1000a824
1000b4f5  mov     esi, dword ptr [0x102bc968]
1000b4fb  cmp     dword ptr [0x102bc998], 0
1000b502  je      0x1000b9b9
1000b508  fstp    dword ptr [0x102bc9dc]
1000b50e  fld     st(4)
1000b510  fmul    dword ptr [0x1014e5c4]
1000b516  fld     st(5)
1000b518  fadd    qword ptr [0x102bc980]
1000b51e  fxch    st(1)
1000b520  fadd    qword ptr [0x102bc980]
1000b526  fxch    st(1)
1000b528  fstp    qword ptr [0x1014e4b0]
1000b52e  fstp    qword ptr [0x1014e500]
1000b534  mov     ebx, dword ptr [0x1014e4b0]
1000b53a  mov     eax, dword ptr [0x1014e500]
1000b53f  fld     st(5)
1000b541  fmul    dword ptr [0x1014e5b8]
1000b547  add     ebx, dword ptr [0x1014e59c]
1000b54d  add     eax, dword ptr [0x1014e4ec]
1000b553  mov     dword ptr [0x10067968], ebx
1000b559  mov     dword ptr [0x102bc9a4], eax
1000b55e  fld     st(6)
1000b560  fadd    qword ptr [0x102bc980]
1000b566  fxch    st(1)
1000b568  fadd    qword ptr [0x102bc980]
1000b56e  fxch    st(1)
1000b570  fstp    qword ptr [0x1014e4b0]
1000b576  fstp    qword ptr [0x1014e500]
1000b57c  mov     ebx, dword ptr [0x1014e4b0]
1000b582  mov     eax, dword ptr [0x1014e500]
1000b587  fld     dword ptr [0x102bc9dc]
1000b58d  add     ebx, dword ptr [0x1014e4a8]
1000b593  add     eax, dword ptr [0x1014e560]
1000b599  mov     dword ptr [0x1006796c], ebx
1000b59f  mov     dword ptr [0x102bc9bc], eax
1000b5a4  dec     dword ptr [0x102bc998]
1000b5aa  je      0x1000b66a
1000b5b0  fstp    dword ptr [0x102bc9dc]
1000b5b6  fstp    dword ptr [0x102bc9dc]
1000b5bc  fstp    dword ptr [0x102bc9dc]
1000b5c2  fstp    dword ptr [0x102bc9dc]
1000b5c8  fstp    dword ptr [0x102bc9dc]
1000b5ce  fild    dword ptr [ebp + 0x10]
1000b5d1  fild    dword ptr [ebp + 0xc]
1000b5d4  fld     dword ptr [0x1014e534]
1000b5da  fld     dword ptr [0x1014e530]
1000b5e0  fmul    st(2)
1000b5e2  fld     dword ptr [0x1014e590]
1000b5e8  fld     dword ptr [0x1014e598]
1000b5ee  fxch    st(3)
1000b5f0  fmul    st(5)
1000b5f2  fxch    st(2)
1000b5f4  fadd    dword ptr [0x1014e584]
1000b5fa  fxch    st(3)
1000b5fc  fmul    st(4)
1000b5fe  fxch    st(2)
1000b600  faddp   st(3)
1000b602  fmul    st(4)
1000b604  fxch    st(1)
1000b606  fadd    dword ptr [0x1014e570]
1000b60c  fld     dword ptr [0x1014e53c]
1000b612  fmulp   st(4)
1000b614  faddp   st(1)
1000b616  fld     dword ptr [0x1014e540]
1000b61c  fmulp   st(4)
1000b61e  fxch    st(2)
1000b620  fadd    dword ptr [0x1014e518]
1000b626  faddp   st(3)
1000b628  fld1    
1000b62a  fdiv    st(3)
1000b62c  fld     st(0)
1000b62e  fmul    st(3)
1000b630  fxch    st(1)
1000b632  fmul    st(2)
1000b634  fsubr   st(5), st(0)
1000b636  fxch    st(1)
1000b638  fsubr   st(6), st(0)
1000b63a  fxch    st(6)
1000b63c  fidiv   dword ptr [0x102bc998]
1000b642  fadd    qword ptr [0x102bc980]
1000b648  fxch    st(5)
1000b64a  fidiv   dword ptr [0x102bc998]
1000b650  fadd    qword ptr [0x102bc980]
1000b656  fxch    st(5)
1000b658  fstp    qword ptr [0x102bc9b0]
1000b65e  fxch    st(4)
1000b660  fstp    qword ptr [0x102bc9a8]
1000b666  fld     st(1)
1000b668  fld     st(2)
1000b66a  mov     ebx, dword ptr [0x102bc9a4]
1000b670  cmp     ebx, dword ptr [0x1014e4bc]
1000b676  jle     0x1000b686
1000b678  mov     ecx, dword ptr [0x1014e4bc]
1000b67e  mov     dword ptr [0x102bc9a4], ecx
1000b684  jmp     0x1000b695
1000b686  cmp     ebx, 0
1000b689  jge     0x1000b695
1000b68b  mov     dword ptr [0x102bc9a4], 0
1000b695  mov     eax, dword ptr [0x102bc9bc]
1000b69a  cmp     eax, dword ptr [0x1014e4c0]
1000b6a0  jle     0x1000b6b0
1000b6a2  mov     ecx, dword ptr [0x1014e4c0]
1000b6a8  mov     dword ptr [0x102bc9bc], ecx
1000b6ae  jmp     0x1000b6bf
1000b6b0  cmp     eax, 0
1000b6b3  jge     0x1000b6bf
1000b6b5  mov     dword ptr [0x102bc9bc], 0
1000b6bf  mov     esi, dword ptr [0x102bc9a4]
1000b6c5  mov     eax, dword ptr [0x102bc9bc]
1000b6ca  mov     ecx, dword ptr [0x1014e4b8]
1000b6d0  sar     esi, cl
1000b6d2  sar     eax, cl
1000b6d4  and     esi, 0xff
1000b6da  and     eax, 0xff
1000b6df  mov     dword ptr [0x102bc96c], esi
1000b6e5  mov     dword ptr [0x102bc9a0], eax
1000b6ea  mov     esi, dword ptr [0x102bc9a4]
1000b6f0  mov     eax, dword ptr [0x102bc9bc]
1000b6f5  mov     ecx, dword ptr [0x1014e4ac]
1000b6fb  shr     esi, cl
1000b6fd  shr     eax, cl
1000b6ff  imul    eax, dword ptr [0x1014e5bc]
1000b706  add     esi, eax
1000b708  mov     edx, esi
1000b70a  shl     esi, 1
1000b70c  add     edx, esi
1000b70e  add     edx, dword ptr [0x1014e52c]
1000b714  xor     ecx, ecx
1000b716  mov     cl, byte ptr [edx + 3]
1000b719  mov     eax, ecx
1000b71b  mov     cl, byte ptr [edx]
1000b71d  sub     eax, ecx
1000b71f  imul    eax, dword ptr [0x102bc96c]
1000b726  shl     ecx, 8
1000b729  add     eax, ecx
1000b72b  mov     dword ptr [0x102bc98c], eax
1000b730  xor     ecx, ecx
1000b732  mov     cl, byte ptr [edx + 4]
1000b735  mov     eax, ecx
1000b737  mov     cl, byte ptr [edx + 1]
1000b73a  sub     eax, ecx
1000b73c  imul    eax, dword ptr [0x102bc96c]
1000b743  shl     ecx, 8
1000b746  add     eax, ecx
1000b748  mov     dword ptr [0x102bc978], eax
1000b74d  xor     ecx, ecx
1000b74f  mov     cl, byte ptr [edx + 5]
1000b752  mov     eax, ecx
1000b754  mov     cl, byte ptr [edx + 2]
1000b757  sub     eax, ecx
1000b759  imul    eax, dword ptr [0x102bc96c]
1000b760  shl     ecx, 8
1000b763  add     eax, ecx
1000b765  mov     dword ptr [0x102bc970], eax
1000b76a  add     edx, dword ptr [0x1014e5bc]
1000b770  add     edx, dword ptr [0x1014e5bc]
1000b776  add     edx, dword ptr [0x1014e5bc]
1000b77c  xor     ecx, ecx
1000b77e  mov     cl, byte ptr [edx + 3]
1000b781  mov     eax, ecx
1000b783  mov     cl, byte ptr [edx]
1000b785  sub     eax, ecx
1000b787  imul    eax, dword ptr [0x102bc96c]
1000b78e  shl     ecx, 8
1000b791  add     eax, ecx
1000b793  mov     dword ptr [0x102bc990], eax
1000b798  xor     ecx, ecx
1000b79a  mov     cl, byte ptr [edx + 4]
1000b79d  mov     eax, ecx
1000b79f  mov     cl, byte ptr [edx + 1]
1000b7a2  sub     eax, ecx
1000b7a4  imul    eax, dword ptr [0x102bc96c]
1000b7ab  shl     ecx, 8
1000b7ae  add     eax, ecx
1000b7b0  mov     dword ptr [0x102bc97c], eax
1000b7b5  xor     ecx, ecx
1000b7b7  mov     cl, byte ptr [edx + 5]
1000b7ba  mov     eax, ecx
1000b7bc  mov     cl, byte ptr [edx + 2]
1000b7bf  sub     eax, ecx
1000b7c1  imul    eax, dword ptr [0x102bc96c]
1000b7c8  shl     ecx, 8
1000b7cb  add     eax, ecx
1000b7cd  mov     dword ptr [0x102bc974], eax
1000b7d2  mov     eax, dword ptr [0x102bc990]
1000b7d7  sub     eax, dword ptr [0x102bc98c]
1000b7dd  imul    eax, dword ptr [0x102bc9a0]
1000b7e4  sar     eax, 8
1000b7e7  add     eax, dword ptr [0x102bc98c]
1000b7ed  shr     eax, 8
1000b7f0  and     eax, 0xfe
1000b7f5  mov     dword ptr [0x102bc9b8], eax
1000b7fa  mov     eax, dword ptr [0x102bc97c]
1000b7ff  sub     eax, dword ptr [0x102bc978]
1000b805  imul    eax, dword ptr [0x102bc9a0]
1000b80c  sar     eax, 8
1000b80f  add     eax, dword ptr [0x102bc978]
1000b815  shr     eax, 8
1000b818  and     eax, 0xfe
1000b81d  mov     dword ptr [0x102bc99c], eax
1000b822  mov     eax, dword ptr [0x102bc974]
1000b827  sub     eax, dword ptr [0x102bc970]
1000b82d  imul    eax, dword ptr [0x102bc9a0]
1000b834  sar     eax, 8
1000b837  add     eax, dword ptr [0x102bc970]
1000b83d  shr     eax, 8
1000b840  and     eax, 0xfe
1000b845  mov     dword ptr [0x102bc988], eax
1000b84a  fstp    dword ptr [0x102bc9c4]
1000b850  fstp    dword ptr [0x102bc9c0]
1000b856  fstp    dword ptr [0x102bc9cc]
1000b85c  fstp    dword ptr [0x102bc9c8]
1000b862  fstp    dword ptr [0x102bc9d4]
1000b868  fstp    dword ptr [0x102bc9d0]
1000b86e  mov     ebx, dword ptr [0x10067968]
1000b874  mov     edx, dword ptr [0x1006796c]
1000b87a  fild    dword ptr [0x102bc9b8]
1000b880  fild    dword ptr [0x102bc99c]
1000b886  fild    dword ptr [0x102bc988]
1000b88c  mov     ecx, dword ptr [0x1014e5b4]
1000b892  add     edx, dword ptr [0x1014e550]
1000b898  add     ebx, dword ptr [0x1014e4dc]
1000b89e  mov     eax, dword ptr [0x102bc9b0]
1000b8a3  shl     eax, cl
1000b8a5  mov     esi, dword ptr [0x102bc968]
1000b8ab  shl     edx, cl
1000b8ad  mov     dword ptr [0x102bc9b0], eax
1000b8b2  mov     eax, dword ptr [0x102bc958]
1000b8b7  mov     ecx, dword ptr [0x102bc9d8]
1000b8bd  sar     eax, 1
1000b8bf  push    ebp
1000b8c0  mov     dword ptr [0x102bc958], eax
1000b8c5  mov     eax, edx
1000b8c7  and     ebx, dword ptr [0x1014e4e8]
1000b8cd  and     eax, dword ptr [0x1014e5a8]
1000b8d3  add     eax, ebx
1000b8d5  add     ebx, dword ptr [0x102bc9a8]
1000b8db  shr     eax, 0x10
1000b8de  add     edi, 2
1000b8e1  mov     ax, word ptr [esi + eax*2]
1000b8e5  add     edx, dword ptr [0x102bc9b0]
1000b8eb  xor     eax, 0
1000b8ee  mov     esi, eax
1000b8f0  mov     ebp, eax
1000b8f2  and     esi, 0x7c007c00
1000b8f8  and     ebp, 0x3e003e0
1000b8fe  mov     dword ptr [0x1014e588], esi
1000b904  mov     dword ptr [0x1014e510], ebp
1000b90a  fild    qword ptr [0x1014e588]
1000b910  mov     ebp, eax
1000b912  fmul    st(3)
1000b914  fild    qword ptr [0x1014e510]
1000b91a  and     ebp, 0x1f001f
1000b920  mov     dword ptr [0x1014e548], ebp
1000b926  fmul    st(3)
1000b928  fild    dword ptr [0x1014e548]
1000b92e  fmul    st(3)
1000b930  fxch    st(2)
1000b932  fadd    qword ptr [0x1014e5d0]
1000b938  fxch    st(1)
1000b93a  fadd    qword ptr [0x1014e5d0]
1000b940  fxch    st(2)
1000b942  fadd    qword ptr [0x1014e5d0]
1000b948  fxch    st(1)
1000b94a  fstp    qword ptr [0x1014e4b0]
1000b950  fstp    qword ptr [0x1014e500]
1000b956  mov     eax, dword ptr [0x1014e4b0]
1000b95b  mov     ebp, dword ptr [0x1014e500]
1000b961  fstp    qword ptr [0x1014e4b0]
1000b967  and     eax, 0x7c007c00
1000b96c  and     ebp, 0x1f001f
1000b972  mov     esi, dword ptr [0x1014e4b0]
1000b978  or      ebp, eax
1000b97a  and     esi, 0x3e003e0
1000b980  mov     eax, ecx
1000b982  or      ebp, esi
1000b984  shr     eax, 0x10
1000b987  mov     esi, dword ptr [0x10067a04]
1000b98d  cmp     ax, word ptr [esi]
1000b990  jle     0x1000b999
1000b992  mov     word ptr [edi - 2], bp
1000b996  mov     word ptr [esi], ax
1000b999  add     ecx, dword ptr [0x102bc958]
1000b99f  mov     esi, dword ptr [0x102bc968]
1000b9a5  add     dword ptr [0x10067a04], 2
1000b9ac  dec     dword ptr [0x102bc998]
1000b9b2  jge     0x1000b8c5
1000b9b8  pop     ebp
1000b9b9  ffree   st(0)
1000b9bb  ffree   st(1)
1000b9bd  ffree   st(2)
1000b9bf  ffree   st(3)
1000b9c1  ffree   st(4)
1000b9c3  ffree   st(5)
1000b9c5  ffree   st(6)
1000b9c7  pop     edi
1000b9c8  pop     esi
1000b9c9  pop     ecx
1000b9ca  pop     ebx
1000b9cb  pop     edi
1000b9cc  pop     esi
1000b9cd  pop     ebx
1000b9ce  pop     ebp
1000b9cf  ret     

; ---- sub_1000b9d0  0x1000b9d0, 4722 bytes
1000b9d0  push    ebp
1000b9d1  mov     ebp, esp
1000b9d3  mov     eax, dword ptr [0x1014e54c]
1000b9d8  push    ebx
1000b9d9  push    esi
1000b9da  push    edi
1000b9db  mov     dword ptr [0x1014e5d8], eax
1000b9e0  push    ebx
1000b9e1  push    ecx
1000b9e2  push    esi
1000b9e3  push    edi
1000b9e4  mov     eax, dword ptr [ebp + 8]
1000b9e7  mov     ecx, dword ptr [ebp + 0xc]
1000b9ea  sub     ecx, eax
1000b9ec  jle     0x1000cc39
1000b9f2  mov     edi, dword ptr [0x1014e508]
1000b9f8  mov     dword ptr [0x102bc968], edi
1000b9fe  fild    dword ptr [ebp + 0x10]
1000ba01  mov     esi, dword ptr [ebp + 8]
1000ba04  mov     edi, dword ptr [0x1014e5d8]
1000ba0a  shl     esi, 1
1000ba0c  mov     eax, ecx
1000ba0e  add     edi, esi
1000ba10  add     dword ptr [0x10067a04], esi
1000ba16  shr     ecx, 4
1000ba19  and     eax, 0xf
1000ba1c  jne     0x1000ba24
1000ba1e  dec     ecx
1000ba1f  mov     eax, 0x10
1000ba24  mov     dword ptr [0x102bc994], ecx
1000ba2a  mov     dword ptr [0x102bc998], eax
1000ba2f  fild    dword ptr [ebp + 8]
1000ba32  fld     dword ptr [0x1014e534]
1000ba38  fld     dword ptr [0x1014e530]
1000ba3e  fmul    st(2)
1000ba40  fld     dword ptr [0x1014e590]
1000ba46  fld     dword ptr [0x1014e598]
1000ba4c  fxch    st(3)
1000ba4e  fmul    st(5)
1000ba50  fxch    st(2)
1000ba52  fadd    dword ptr [0x1014e584]
1000ba58  fxch    st(3)
1000ba5a  fmul    st(4)
1000ba5c  fxch    st(2)
1000ba5e  faddp   st(3)
1000ba60  fmul    st(4)
1000ba62  fxch    st(1)
1000ba64  fadd    dword ptr [0x1014e570]
1000ba6a  fld     dword ptr [0x1014e53c]
1000ba70  fld     dword ptr [0x1014e53c]
1000ba76  fmul    dword ptr [0x1002e15c]
1000ba7c  fmul    dword ptr [0x1002a224]
1000ba82  fistp   dword ptr [0x102bc958]
1000ba88  fmulp   st(4)
1000ba8a  faddp   st(1)
1000ba8c  fld     dword ptr [0x1014e540]
1000ba92  fmulp   st(4)
1000ba94  fxch    st(2)
1000ba96  fadd    dword ptr [0x1014e518]
1000ba9c  faddp   st(3)
1000ba9e  fld1    
1000baa0  fdiv    st(3)
1000baa2  fld     st(0)
1000baa4  fmul    st(3)
1000baa6  fxch    st(4)
1000baa8  fld     st(0)
1000baaa  fmul    dword ptr [0x1002e15c]
1000bab0  fistp   dword ptr [0x102bc9d8]
1000bab6  fadd    dword ptr [0x1014e4a4]
1000babc  fxch    st(1)
1000babe  fmul    st(2)
1000bac0  fxch    st(3)
1000bac2  fadd    dword ptr [0x1014e578]
1000bac8  fxch    st(2)
1000baca  fadd    dword ptr [0x1014e4cc]
1000bad0  fld1    
1000bad2  fdiv    st(2)
1000bad4  fld     st(0)
1000bad6  fmul    st(4)
1000bad8  fxch    st(1)
1000bada  fmul    st(2)
1000badc  test    ecx, ecx
1000bade  je      0x1000c76c
1000bae4  fstp    dword ptr [0x102bc9dc]
1000baea  fld     st(4)
1000baec  fmul    dword ptr [0x1014e5c4]
1000baf2  fld     st(5)
1000baf4  fadd    qword ptr [0x102bc980]
1000bafa  fxch    st(1)
1000bafc  fadd    qword ptr [0x102bc980]
1000bb02  fxch    st(1)
1000bb04  fstp    qword ptr [0x1014e4b0]
1000bb0a  fstp    qword ptr [0x1014e500]
1000bb10  mov     ebx, dword ptr [0x1014e4b0]
1000bb16  mov     eax, dword ptr [0x1014e500]
1000bb1b  fld     st(5)
1000bb1d  fmul    dword ptr [0x1014e5b8]
1000bb23  add     ebx, dword ptr [0x1014e59c]
1000bb29  add     eax, dword ptr [0x1014e4ec]
1000bb2f  mov     dword ptr [0x10067968], ebx
1000bb35  mov     dword ptr [0x102bc9a4], eax
1000bb3a  fld     st(6)
1000bb3c  fadd    qword ptr [0x102bc980]
1000bb42  fxch    st(1)
1000bb44  fadd    qword ptr [0x102bc980]
1000bb4a  fxch    st(1)
1000bb4c  fstp    qword ptr [0x1014e4b0]
1000bb52  fstp    qword ptr [0x1014e500]
1000bb58  fsubr   st(5), st(0)
1000bb5a  mov     ebx, dword ptr [0x1014e4b0]
1000bb60  mov     eax, dword ptr [0x1014e500]
1000bb65  fld     dword ptr [0x102bc9dc]
1000bb6b  add     ebx, dword ptr [0x1014e4a8]
1000bb71  add     eax, dword ptr [0x1014e560]
1000bb77  mov     dword ptr [0x1006796c], ebx
1000bb7d  mov     dword ptr [0x102bc9bc], eax
1000bb82  fsubr   st(5), st(0)
1000bb84  fxch    st(6)
1000bb86  fadd    qword ptr [0x102bc950]
1000bb8c  fxch    st(5)
1000bb8e  fadd    qword ptr [0x102bc950]
1000bb94  fxch    st(5)
1000bb96  fstp    qword ptr [0x102bc9b0]
1000bb9c  fxch    st(5)
1000bb9e  fxch    st(4)
1000bba0  fstp    qword ptr [0x102bc9a8]
1000bba6  fadd    dword ptr [0x1014e4cc]
1000bbac  fxch    st(1)
1000bbae  fadd    dword ptr [0x1014e4a4]
1000bbb4  fxch    st(2)
1000bbb6  fadd    dword ptr [0x1014e578]
1000bbbc  fxch    st(2)
1000bbbe  fxch    st(1)
1000bbc0  fld1    
1000bbc2  fdiv    st(2)
1000bbc4  mov     ebx, dword ptr [0x102bc9a4]
1000bbca  cmp     ebx, dword ptr [0x1014e4bc]
1000bbd0  jle     0x1000bbe0
1000bbd2  mov     ecx, dword ptr [0x1014e4bc]
1000bbd8  mov     dword ptr [0x102bc9a4], ecx
1000bbde  jmp     0x1000bbef
1000bbe0  cmp     ebx, 0
1000bbe3  jge     0x1000bbef
1000bbe5  mov     dword ptr [0x102bc9a4], 0
1000bbef  mov     eax, dword ptr [0x102bc9bc]
1000bbf4  cmp     eax, dword ptr [0x1014e4c0]
1000bbfa  jle     0x1000bc0a
1000bbfc  mov     ecx, dword ptr [0x1014e4c0]
1000bc02  mov     dword ptr [0x102bc9bc], ecx
1000bc08  jmp     0x1000bc19
1000bc0a  cmp     eax, 0
1000bc0d  jge     0x1000bc19
1000bc0f  mov     dword ptr [0x102bc9bc], 0
1000bc19  mov     esi, dword ptr [0x102bc9a4]
1000bc1f  mov     eax, dword ptr [0x102bc9bc]
1000bc24  mov     ecx, dword ptr [0x1014e4b8]
1000bc2a  sar     esi, cl
1000bc2c  sar     eax, cl
1000bc2e  and     esi, 0xff
1000bc34  and     eax, 0xff
1000bc39  mov     dword ptr [0x102bc96c], esi
1000bc3f  mov     dword ptr [0x102bc9a0], eax
1000bc44  mov     esi, dword ptr [0x102bc9a4]
1000bc4a  mov     eax, dword ptr [0x102bc9bc]
1000bc4f  mov     ecx, dword ptr [0x1014e4ac]
1000bc55  shr     esi, cl
1000bc57  shr     eax, cl
1000bc59  imul    eax, dword ptr [0x1014e5bc]
1000bc60  add     esi, eax
1000bc62  mov     edx, esi
1000bc64  shl     esi, 1
1000bc66  add     edx, esi
1000bc68  add     edx, dword ptr [0x1014e52c]
1000bc6e  xor     ecx, ecx
1000bc70  mov     cl, byte ptr [edx + 3]
1000bc73  mov     eax, ecx
1000bc75  mov     cl, byte ptr [edx]
1000bc77  sub     eax, ecx
1000bc79  imul    eax, dword ptr [0x102bc96c]
1000bc80  shl     ecx, 8
1000bc83  add     eax, ecx
1000bc85  mov     dword ptr [0x102bc98c], eax
1000bc8a  xor     ecx, ecx
1000bc8c  mov     cl, byte ptr [edx + 4]
1000bc8f  mov     eax, ecx
1000bc91  mov     cl, byte ptr [edx + 1]
1000bc94  sub     eax, ecx
1000bc96  imul    eax, dword ptr [0x102bc96c]
1000bc9d  shl     ecx, 8
1000bca0  add     eax, ecx
1000bca2  mov     dword ptr [0x102bc978], eax
1000bca7  xor     ecx, ecx
1000bca9  mov     cl, byte ptr [edx + 5]
1000bcac  mov     eax, ecx
1000bcae  mov     cl, byte ptr [edx + 2]
1000bcb1  sub     eax, ecx
1000bcb3  imul    eax, dword ptr [0x102bc96c]
1000bcba  shl     ecx, 8
1000bcbd  add     eax, ecx
1000bcbf  mov     dword ptr [0x102bc970], eax
1000bcc4  add     edx, dword ptr [0x1014e5bc]
1000bcca  add     edx, dword ptr [0x1014e5bc]
1000bcd0  add     edx, dword ptr [0x1014e5bc]
1000bcd6  xor     ecx, ecx
1000bcd8  mov     cl, byte ptr [edx + 3]
1000bcdb  mov     eax, ecx
1000bcdd  mov     cl, byte ptr [edx]
1000bcdf  sub     eax, ecx
1000bce1  imul    eax, dword ptr [0x102bc96c]
1000bce8  shl     ecx, 8
1000bceb  add     eax, ecx
1000bced  mov     dword ptr [0x102bc990], eax
1000bcf2  xor     ecx, ecx
1000bcf4  mov     cl, byte ptr [edx + 4]
1000bcf7  mov     eax, ecx
1000bcf9  mov     cl, byte ptr [edx + 1]
1000bcfc  sub     eax, ecx
1000bcfe  imul    eax, dword ptr [0x102bc96c]
1000bd05  shl     ecx, 8
1000bd08  add     eax, ecx
1000bd0a  mov     dword ptr [0x102bc97c], eax
1000bd0f  xor     ecx, ecx
1000bd11  mov     cl, byte ptr [edx + 5]
1000bd14  mov     eax, ecx
1000bd16  mov     cl, byte ptr [edx + 2]
1000bd19  sub     eax, ecx
1000bd1b  imul    eax, dword ptr [0x102bc96c]
1000bd22  shl     ecx, 8
1000bd25  add     eax, ecx
1000bd27  mov     dword ptr [0x102bc974], eax
1000bd2c  mov     eax, dword ptr [0x102bc990]
1000bd31  sub     eax, dword ptr [0x102bc98c]
1000bd37  imul    eax, dword ptr [0x102bc9a0]
1000bd3e  sar     eax, 8
1000bd41  add     eax, dword ptr [0x102bc98c]
1000bd47  shr     eax, 8
1000bd4a  and     eax, 0xfe
1000bd4f  mov     dword ptr [0x102bc9b8], eax
1000bd54  mov     eax, dword ptr [0x102bc97c]
1000bd59  sub     eax, dword ptr [0x102bc978]
1000bd5f  imul    eax, dword ptr [0x102bc9a0]
1000bd66  sar     eax, 8
1000bd69  add     eax, dword ptr [0x102bc978]
1000bd6f  shr     eax, 8
1000bd72  and     eax, 0xfe
1000bd77  mov     dword ptr [0x102bc99c], eax
1000bd7c  mov     eax, dword ptr [0x102bc974]
1000bd81  sub     eax, dword ptr [0x102bc970]
1000bd87  imul    eax, dword ptr [0x102bc9a0]
1000bd8e  sar     eax, 8
1000bd91  add     eax, dword ptr [0x102bc970]
1000bd97  shr     eax, 8
1000bd9a  and     eax, 0xfe
1000bd9f  mov     dword ptr [0x102bc988], eax
1000bda4  fstp    dword ptr [0x102bc9c4]
1000bdaa  fstp    dword ptr [0x102bc9c0]
1000bdb0  fstp    dword ptr [0x102bc9cc]
1000bdb6  fstp    dword ptr [0x102bc9c8]
1000bdbc  fstp    dword ptr [0x102bc9d4]
1000bdc2  fstp    dword ptr [0x102bc9d0]
1000bdc8  fild    dword ptr [0x102bc9b8]
1000bdce  fild    dword ptr [0x102bc99c]
1000bdd4  fild    dword ptr [0x102bc988]
1000bdda  mov     ebx, dword ptr [0x10067968]
1000bde0  mov     eax, dword ptr [0x1006796c]
1000bde5  add     ebx, dword ptr [0x1014e4dc]
1000bdeb  add     eax, dword ptr [0x1014e550]
1000bdf1  mov     ecx, dword ptr [0x1014e5b4]
1000bdf7  mov     dword ptr [0x1014e4b0], ebx
1000bdfd  shl     eax, cl
1000bdff  push    ebp
1000be00  mov     dword ptr [0x1014e500], eax
1000be05  mov     ebp, dword ptr [0x102bc9b0]
1000be0b  and     eax, dword ptr [0x1014e5a8]
1000be11  and     ebx, dword ptr [0x1014e4e8]
1000be17  shl     ebp, cl
1000be19  add     eax, ebx
1000be1b  mov     edx, dword ptr [0x1014e500]
1000be21  mov     esi, dword ptr [0x102bc968]
1000be27  shr     eax, 0x10
1000be2a  mov     dword ptr [0x102bc9b0], ebp
1000be30  mov     ebx, dword ptr [0x1014e4b0]
1000be36  mov     ax, word ptr [esi + eax*2]
1000be3a  add     edx, dword ptr [0x102bc9b0]
1000be40  xor     eax, 0
1000be43  mov     ecx, edx
1000be45  add     ebx, dword ptr [0x102bc9a8]
1000be4b  and     ecx, dword ptr [0x1014e5a8]
1000be51  rol     eax, 0x10
1000be54  and     ebx, dword ptr [0x1014e4e8]
1000be5a  xor     eax, 0
1000be5d  add     ecx, ebx
1000be5f  add     edx, dword ptr [0x102bc9b0]
1000be65  mov     esi, dword ptr [0x102bc968]
1000be6b  shr     ecx, 0x10
1000be6e  add     ebx, dword ptr [0x102bc9a8]
1000be74  mov     ax, word ptr [esi + ecx*2]
1000be78  mov     ecx, edx
1000be7a  xor     eax, 0
1000be7d  and     ecx, dword ptr [0x1014e5a8]
1000be83  mov     esi, eax
1000be85  mov     ebp, eax
1000be87  and     esi, 0x7c007c00
1000be8d  and     ebp, 0x3e003e0
1000be93  mov     dword ptr [0x1014e588], esi
1000be99  mov     dword ptr [0x1014e510], ebp
1000be9f  fild    qword ptr [0x1014e588]
1000bea5  mov     ebp, eax
1000bea7  fmul    st(3)
1000bea9  fild    qword ptr [0x1014e510]
1000beaf  and     ebp, 0x1f001f
1000beb5  and     ebx, dword ptr [0x1014e4e8]
1000bebb  mov     dword ptr [0x1014e548], ebp
1000bec1  fmul    st(3)
1000bec3  fild    dword ptr [0x1014e548]
1000bec9  fmul    st(3)
1000becb  fxch    st(2)
1000becd  fadd    qword ptr [0x1014e5d0]
1000bed3  fxch    st(1)
1000bed5  fadd    qword ptr [0x1014e5d0]
1000bedb  fxch    st(2)
1000bedd  fadd    qword ptr [0x1014e5d0]
1000bee3  fxch    st(1)
1000bee5  fstp    qword ptr [0x1014e4b0]
1000beeb  fstp    qword ptr [0x1014e500]
1000bef1  mov     eax, dword ptr [0x1014e4b0]
1000bef6  mov     ebp, dword ptr [0x1014e500]
1000befc  fstp    qword ptr [0x1014e4b0]
1000bf02  and     eax, 0x7c007c00
1000bf07  and     ebp, 0x1f001f
1000bf0d  mov     esi, dword ptr [0x1014e4b0]
1000bf13  or      ebp, eax
1000bf15  add     ecx, ebx
1000bf17  and     esi, 0x3e003e0
1000bf1d  shr     ecx, 0x10
1000bf20  or      ebp, esi
1000bf22  xor     eax, 0
1000bf25  mov     esi, dword ptr [0x102bc968]
1000bf2b  rol     ebp, 0x10
1000bf2e  add     edx, dword ptr [0x102bc9b0]
1000bf34  mov     ax, word ptr [esi + ecx*2]
1000bf38  mov     ecx, dword ptr [0x102bc9d8]
1000bf3e  mov     esi, dword ptr [0x102bc9d8]
1000bf44  add     ecx, dword ptr [0x102bc958]
1000bf4a  shr     esi, 0x10
1000bf4d  mov     dword ptr [0x102bc9d8], ecx
1000bf53  mov     ecx, dword ptr [0x10067a04]
1000bf59  mov     dword ptr [edi], ebp
1000bf5b  mov     word ptr [ecx], si
1000bf5e  mov     word ptr [ecx + 2], si
1000bf62  mov     ecx, edx
1000bf64  add     ebx, dword ptr [0x102bc9a8]
1000bf6a  and     ecx, dword ptr [0x1014e5a8]
1000bf70  and     ebx, dword ptr [0x1014e4e8]
1000bf76  xor     eax, 0
1000bf79  add     ecx, ebx
1000bf7b  mov     esi, dword ptr [0x102bc968]
1000bf81  rol     eax, 0x10
1000bf84  add     edx, dword ptr [0x102bc9b0]
1000bf8a  shr     ecx, 0x10
1000bf8d  add     ebx, dword ptr [0x102bc9a8]
1000bf93  mov     ax, word ptr [esi + ecx*2]
1000bf97  mov     ecx, edx
1000bf99  xor     eax, 0
1000bf9c  and     ecx, dword ptr [0x1014e5a8]
1000bfa2  mov     esi, eax
1000bfa4  mov     ebp, eax
1000bfa6  and     esi, 0x7c007c00
1000bfac  and     ebp, 0x3e003e0
1000bfb2  mov     dword ptr [0x1014e588], esi
1000bfb8  mov     dword ptr [0x1014e510], ebp
1000bfbe  fild    qword ptr [0x1014e588]
1000bfc4  mov     ebp, eax
1000bfc6  fmul    st(3)
1000bfc8  fild    qword ptr [0x1014e510]
1000bfce  and     ebp, 0x1f001f
1000bfd4  and     ebx, dword ptr [0x1014e4e8]
1000bfda  mov     dword ptr [0x1014e548], ebp
1000bfe0  fmul    st(3)
1000bfe2  fild    dword ptr [0x1014e548]
1000bfe8  fmul    st(3)
1000bfea  fxch    st(2)
1000bfec  fadd    qword ptr [0x1014e5d0]
1000bff2  fxch    st(1)
1000bff4  fadd    qword ptr [0x1014e5d0]
1000bffa  fxch    st(2)
1000bffc  fadd    qword ptr [0x1014e5d0]
1000c002  fxch    st(1)
1000c004  fstp    qword ptr [0x1014e4b0]
1000c00a  fstp    qword ptr [0x1014e500]
1000c010  mov     eax, dword ptr [0x1014e4b0]
1000c015  mov     ebp, dword ptr [0x1014e500]
1000c01b  fstp    qword ptr [0x1014e4b0]
1000c021  and     eax, 0x7c007c00
1000c026  and     ebp, 0x1f001f
1000c02c  mov     esi, dword ptr [0x1014e4b0]
1000c032  or      ebp, eax
1000c034  add     ecx, ebx
1000c036  and     esi, 0x3e003e0
1000c03c  shr     ecx, 0x10
1000c03f  or      ebp, esi
1000c041  xor     eax, 0
1000c044  mov     esi, dword ptr [0x102bc968]
1000c04a  rol     ebp, 0x10
1000c04d  add     edx, dword ptr [0x102bc9b0]
1000c053  mov     ax, word ptr [esi + ecx*2]
1000c057  mov     ecx, dword ptr [0x102bc9d8]
1000c05d  mov     esi, dword ptr [0x102bc9d8]
1000c063  add     ecx, dword ptr [0x102bc958]
1000c069  shr     esi, 0x10
1000c06c  mov     dword ptr [0x102bc9d8], ecx
1000c072  mov     ecx, dword ptr [0x10067a04]
1000c078  mov     dword ptr [edi + 4], ebp
1000c07b  mov     word ptr [ecx + 4], si
1000c07f  mov     word ptr [ecx + 6], si
1000c083  mov     ecx, edx
1000c085  add     ebx, dword ptr [0x102bc9a8]
1000c08b  and     ecx, dword ptr [0x1014e5a8]
1000c091  and     ebx, dword ptr [0x1014e4e8]
1000c097  xor     eax, 0
1000c09a  add     ecx, ebx
1000c09c  mov     esi, dword ptr [0x102bc968]
1000c0a2  rol     eax, 0x10
1000c0a5  add     edx, dword ptr [0x102bc9b0]
1000c0ab  shr     ecx, 0x10
1000c0ae  add     ebx, dword ptr [0x102bc9a8]
1000c0b4  mov     ax, word ptr [esi + ecx*2]
1000c0b8  mov     ecx, edx
1000c0ba  xor     eax, 0
1000c0bd  and     ecx, dword ptr [0x1014e5a8]
1000c0c3  mov     esi, eax
1000c0c5  mov     ebp, eax
1000c0c7  and     esi, 0x7c007c00
1000c0cd  and     ebp, 0x3e003e0
1000c0d3  mov     dword ptr [0x1014e588], esi
1000c0d9  mov     dword ptr [0x1014e510], ebp
1000c0df  fild    qword ptr [0x1014e588]
1000c0e5  mov     ebp, eax
1000c0e7  fmul    st(3)
1000c0e9  fild    qword ptr [0x1014e510]
1000c0ef  and     ebp, 0x1f001f
1000c0f5  and     ebx, dword ptr [0x1014e4e8]
1000c0fb  mov     dword ptr [0x1014e548], ebp
1000c101  fmul    st(3)
1000c103  fild    dword ptr [0x1014e548]
1000c109  fmul    st(3)
1000c10b  fxch    st(2)
1000c10d  fadd    qword ptr [0x1014e5d0]
1000c113  fxch    st(1)
1000c115  fadd    qword ptr [0x1014e5d0]
1000c11b  fxch    st(2)
1000c11d  fadd    qword ptr [0x1014e5d0]
1000c123  fxch    st(1)
1000c125  fstp    qword ptr [0x1014e4b0]
1000c12b  fstp    qword ptr [0x1014e500]
1000c131  mov     eax, dword ptr [0x1014e4b0]
1000c136  mov     ebp, dword ptr [0x1014e500]
1000c13c  fstp    qword ptr [0x1014e4b0]
1000c142  and     eax, 0x7c007c00
1000c147  and     ebp, 0x1f001f
1000c14d  mov     esi, dword ptr [0x1014e4b0]
1000c153  or      ebp, eax
1000c155  add     ecx, ebx
1000c157  and     esi, 0x3e003e0
1000c15d  shr     ecx, 0x10
1000c160  or      ebp, esi
1000c162  xor     eax, 0
1000c165  mov     esi, dword ptr [0x102bc968]
1000c16b  rol     ebp, 0x10
1000c16e  add     edx, dword ptr [0x102bc9b0]
1000c174  mov     ax, word ptr [esi + ecx*2]
1000c178  mov     ecx, dword ptr [0x102bc9d8]
1000c17e  mov     esi, dword ptr [0x102bc9d8]
1000c184  add     ecx, dword ptr [0x102bc958]
1000c18a  shr     esi, 0x10
1000c18d  mov     dword ptr [0x102bc9d8], ecx
1000c193  mov     ecx, dword ptr [0x10067a04]
1000c199  mov     dword ptr [edi + 8], ebp
1000c19c  mov     word ptr [ecx + 8], si
1000c1a0  mov     word ptr [ecx + 0xa], si
1000c1a4  mov     ecx, edx
1000c1a6  add     ebx, dword ptr [0x102bc9a8]
1000c1ac  and     ecx, dword ptr [0x1014e5a8]
1000c1b2  and     ebx, dword ptr [0x1014e4e8]
1000c1b8  xor     eax, 0
1000c1bb  add     ecx, ebx
1000c1bd  mov     esi, dword ptr [0x102bc968]
1000c1c3  shr     ecx, 0x10
1000c1c6  add     edx, dword ptr [0x102bc9b0]
1000c1cc  rol     eax, 0x10
1000c1cf  mov     ax, word ptr [esi + ecx*2]
1000c1d3  mov     ecx, edx
1000c1d5  xor     eax, 0
1000c1d8  and     ecx, dword ptr [0x1014e5a8]
1000c1de  mov     esi, eax
1000c1e0  mov     ebp, eax
1000c1e2  and     esi, 0x7c007c00
1000c1e8  and     ebp, 0x3e003e0
1000c1ee  mov     dword ptr [0x1014e588], esi
1000c1f4  mov     dword ptr [0x1014e510], ebp
1000c1fa  add     ebx, dword ptr [0x102bc9a8]
1000c200  fild    qword ptr [0x1014e588]
1000c206  mov     ebp, eax
1000c208  fmul    st(3)
1000c20a  fild    qword ptr [0x1014e510]
1000c210  and     ebp, 0x1f001f
1000c216  and     ebx, dword ptr [0x1014e4e8]
1000c21c  mov     dword ptr [0x1014e548], ebp
1000c222  fmul    st(3)
1000c224  fild    dword ptr [0x1014e548]
1000c22a  fmul    st(3)
1000c22c  fxch    st(2)
1000c22e  fadd    qword ptr [0x1014e5d0]
1000c234  fxch    st(1)
1000c236  fadd    qword ptr [0x1014e5d0]
1000c23c  fxch    st(2)
1000c23e  fadd    qword ptr [0x1014e5d0]
1000c244  fxch    st(1)
1000c246  fstp    qword ptr [0x1014e4b0]
1000c24c  fstp    qword ptr [0x1014e500]
1000c252  mov     eax, dword ptr [0x1014e4b0]
1000c257  mov     ebp, dword ptr [0x1014e500]
1000c25d  fstp    qword ptr [0x1014e4b0]
1000c263  and     eax, 0x7c007c00
1000c268  and     ebp, 0x1f001f
1000c26e  mov     esi, dword ptr [0x1014e4b0]
1000c274  or      ebp, eax
1000c276  add     ecx, ebx
1000c278  and     esi, 0x3e003e0
1000c27e  shr     ecx, 0x10
1000c281  or      ebp, esi
1000c283  xor     eax, 0
1000c286  mov     esi, dword ptr [0x102bc968]
1000c28c  rol     ebp, 0x10
1000c28f  add     edx, dword ptr [0x102bc9b0]
1000c295  mov     ax, word ptr [esi + ecx*2]
1000c299  mov     ecx, dword ptr [0x102bc9d8]
1000c29f  mov     esi, dword ptr [0x102bc9d8]
1000c2a5  add     ecx, dword ptr [0x102bc958]
1000c2ab  shr     esi, 0x10
1000c2ae  mov     dword ptr [0x102bc9d8], ecx
1000c2b4  mov     ecx, dword ptr [0x10067a04]
1000c2ba  mov     dword ptr [edi + 0xc], ebp
1000c2bd  mov     word ptr [ecx + 0xc], si
1000c2c1  mov     word ptr [ecx + 0xe], si
1000c2c5  mov     ecx, edx
1000c2c7  add     ebx, dword ptr [0x102bc9a8]
1000c2cd  and     ecx, dword ptr [0x1014e5a8]
1000c2d3  and     ebx, dword ptr [0x1014e4e8]
1000c2d9  xor     eax, 0
1000c2dc  add     ecx, ebx
1000c2de  mov     esi, dword ptr [0x102bc968]
1000c2e4  shr     ecx, 0x10
1000c2e7  add     edx, dword ptr [0x102bc9b0]
1000c2ed  rol     eax, 0x10
1000c2f0  mov     ax, word ptr [esi + ecx*2]
1000c2f4  mov     ecx, edx
1000c2f6  xor     eax, 0
1000c2f9  and     ecx, dword ptr [0x1014e5a8]
1000c2ff  mov     esi, eax
1000c301  mov     ebp, eax
1000c303  and     esi, 0x7c007c00
1000c309  and     ebp, 0x3e003e0
1000c30f  mov     dword ptr [0x1014e588], esi
1000c315  mov     dword ptr [0x1014e510], ebp
1000c31b  add     ebx, dword ptr [0x102bc9a8]
1000c321  fild    qword ptr [0x1014e588]
1000c327  mov     ebp, eax
1000c329  fmul    st(3)
1000c32b  fild    qword ptr [0x1014e510]
1000c331  and     ebp, 0x1f001f
1000c337  and     ebx, dword ptr [0x1014e4e8]
1000c33d  mov     dword ptr [0x1014e548], ebp
1000c343  fmul    st(3)
1000c345  fild    dword ptr [0x1014e548]
1000c34b  fmul    st(3)
1000c34d  fxch    st(2)
1000c34f  fadd    qword ptr [0x1014e5d0]
1000c355  fxch    st(1)
1000c357  fadd    qword ptr [0x1014e5d0]
1000c35d  fxch    st(2)
1000c35f  fadd    qword ptr [0x1014e5d0]
1000c365  fxch    st(1)
1000c367  fstp    qword ptr [0x1014e4b0]
1000c36d  fstp    qword ptr [0x1014e500]
1000c373  mov     eax, dword ptr [0x1014e4b0]
1000c378  mov     ebp, dword ptr [0x1014e500]
1000c37e  fstp    qword ptr [0x1014e4b0]
1000c384  and     eax, 0x7c007c00
1000c389  and     ebp, 0x1f001f
1000c38f  mov     esi, dword ptr [0x1014e4b0]
1000c395  or      ebp, eax
1000c397  add     ecx, ebx
1000c399  and     esi, 0x3e003e0
1000c39f  shr     ecx, 0x10
1000c3a2  or      ebp, esi
1000c3a4  xor     eax, 0
1000c3a7  mov     esi, dword ptr [0x102bc968]
1000c3ad  rol     ebp, 0x10
1000c3b0  add     edx, dword ptr [0x102bc9b0]
1000c3b6  mov     ax, word ptr [esi + ecx*2]
1000c3ba  mov     ecx, dword ptr [0x102bc9d8]
1000c3c0  mov     esi, dword ptr [0x102bc9d8]
1000c3c6  add     ecx, dword ptr [0x102bc958]
1000c3cc  shr     esi, 0x10
1000c3cf  mov     dword ptr [0x102bc9d8], ecx
1000c3d5  mov     ecx, dword ptr [0x10067a04]
1000c3db  mov     dword ptr [edi + 0x10], ebp
1000c3de  mov     word ptr [ecx + 0x10], si
1000c3e2  mov     word ptr [ecx + 0x12], si
1000c3e6  mov     ecx, edx
1000c3e8  add     ebx, dword ptr [0x102bc9a8]
1000c3ee  and     ecx, dword ptr [0x1014e5a8]
1000c3f4  and     ebx, dword ptr [0x1014e4e8]
1000c3fa  xor     eax, 0
1000c3fd  add     ecx, ebx
1000c3ff  mov     esi, dword ptr [0x102bc968]
1000c405  shr     ecx, 0x10
1000c408  add     edx, dword ptr [0x102bc9b0]
1000c40e  rol     eax, 0x10
1000c411  mov     ax, word ptr [esi + ecx*2]
1000c415  mov     ecx, edx
1000c417  xor     eax, 0
1000c41a  and     ecx, dword ptr [0x1014e5a8]
1000c420  mov     esi, eax
1000c422  mov     ebp, eax
1000c424  and     esi, 0x7c007c00
1000c42a  and     ebp, 0x3e003e0
1000c430  mov     dword ptr [0x1014e588], esi
1000c436  mov     dword ptr [0x1014e510], ebp
1000c43c  add     ebx, dword ptr [0x102bc9a8]
1000c442  fild    qword ptr [0x1014e588]
1000c448  mov     ebp, eax
1000c44a  fmul    st(3)
1000c44c  fild    qword ptr [0x1014e510]
1000c452  and     ebp, 0x1f001f
1000c458  and     ebx, dword ptr [0x1014e4e8]
1000c45e  mov     dword ptr [0x1014e548], ebp
1000c464  fmul    st(3)
1000c466  fild    dword ptr [0x1014e548]
1000c46c  fmul    st(3)
1000c46e  fxch    st(2)
1000c470  fadd    qword ptr [0x1014e5d0]
1000c476  fxch    st(1)
1000c478  fadd    qword ptr [0x1014e5d0]
1000c47e  fxch    st(2)
1000c480  fadd    qword ptr [0x1014e5d0]
1000c486  fxch    st(1)
1000c488  fstp    qword ptr [0x1014e4b0]
1000c48e  fstp    qword ptr [0x1014e500]
1000c494  mov     eax, dword ptr [0x1014e4b0]
1000c499  mov     ebp, dword ptr [0x1014e500]
1000c49f  fstp    qword ptr [0x1014e4b0]
1000c4a5  and     eax, 0x7c007c00
1000c4aa  and     ebp, 0x1f001f
1000c4b0  mov     esi, dword ptr [0x1014e4b0]
1000c4b6  or      ebp, eax
1000c4b8  add     ecx, ebx
1000c4ba  and     esi, 0x3e003e0
1000c4c0  shr     ecx, 0x10
1000c4c3  or      ebp, esi
1000c4c5  xor     eax, 0
1000c4c8  mov     esi, dword ptr [0x102bc968]
1000c4ce  rol     ebp, 0x10
1000c4d1  add     edx, dword ptr [0x102bc9b0]
1000c4d7  mov     ax, word ptr [esi + ecx*2]
1000c4db  mov     ecx, dword ptr [0x102bc9d8]
1000c4e1  mov     esi, dword ptr [0x102bc9d8]
1000c4e7  add     ecx, dword ptr [0x102bc958]
1000c4ed  shr     esi, 0x10
1000c4f0  mov     dword ptr [0x102bc9d8], ecx
1000c4f6  mov     ecx, dword ptr [0x10067a04]
1000c4fc  mov     dword ptr [edi + 0x14], ebp
1000c4ff  mov     word ptr [ecx + 0x14], si
1000c503  mov     word ptr [ecx + 0x16], si
1000c507  mov     ecx, edx
1000c509  add     ebx, dword ptr [0x102bc9a8]
1000c50f  and     ecx, dword ptr [0x1014e5a8]
1000c515  and     ebx, dword ptr [0x1014e4e8]
1000c51b  xor     eax, 0
1000c51e  add     ecx, ebx
1000c520  mov     esi, dword ptr [0x102bc968]
1000c526  shr     ecx, 0x10
1000c529  add     edx, dword ptr [0x102bc9b0]
1000c52f  rol     eax, 0x10
1000c532  mov     ax, word ptr [esi + ecx*2]
1000c536  mov     ecx, edx
1000c538  xor     eax, 0
1000c53b  and     ecx, dword ptr [0x1014e5a8]
1000c541  mov     esi, eax
1000c543  mov     ebp, eax
1000c545  and     esi, 0x7c007c00
1000c54b  and     ebp, 0x3e003e0
1000c551  mov     dword ptr [0x1014e588], esi
1000c557  mov     dword ptr [0x1014e510], ebp
1000c55d  add     ebx, dword ptr [0x102bc9a8]
1000c563  fild    qword ptr [0x1014e588]
1000c569  mov     ebp, eax
1000c56b  fmul    st(3)
1000c56d  fild    qword ptr [0x1014e510]
1000c573  and     ebp, 0x1f001f
1000c579  and     ebx, dword ptr [0x1014e4e8]
1000c57f  mov     dword ptr [0x1014e548], ebp
1000c585  fmul    st(3)
1000c587  fild    dword ptr [0x1014e548]
1000c58d  fmul    st(3)
1000c58f  fxch    st(2)
1000c591  fadd    qword ptr [0x1014e5d0]
1000c597  fxch    st(1)
1000c599  fadd    qword ptr [0x1014e5d0]
1000c59f  fxch    st(2)
1000c5a1  fadd    qword ptr [0x1014e5d0]
1000c5a7  fxch    st(1)
1000c5a9  fstp    qword ptr [0x1014e4b0]
1000c5af  fstp    qword ptr [0x1014e500]
1000c5b5  mov     eax, dword ptr [0x1014e4b0]
1000c5ba  mov     ebp, dword ptr [0x1014e500]
1000c5c0  fstp    qword ptr [0x1014e4b0]
1000c5c6  and     eax, 0x7c007c00
1000c5cb  and     ebp, 0x1f001f
1000c5d1  mov     esi, dword ptr [0x1014e4b0]
1000c5d7  or      ebp, eax
1000c5d9  add     ecx, ebx
1000c5db  and     esi, 0x3e003e0
1000c5e1  shr     ecx, 0x10
1000c5e4  or      ebp, esi
1000c5e6  xor     eax, 0
1000c5e9  mov     esi, dword ptr [0x102bc968]
1000c5ef  rol     ebp, 0x10
1000c5f2  add     edx, dword ptr [0x102bc9b0]
1000c5f8  mov     ax, word ptr [esi + ecx*2]
1000c5fc  mov     ecx, dword ptr [0x102bc9d8]
1000c602  mov     esi, dword ptr [0x102bc9d8]
1000c608  add     ecx, dword ptr [0x102bc958]
1000c60e  shr     esi, 0x10
1000c611  mov     dword ptr [0x102bc9d8], ecx
1000c617  mov     ecx, dword ptr [0x10067a04]
1000c61d  mov     dword ptr [edi + 0x18], ebp
1000c620  mov     word ptr [ecx + 0x18], si
1000c624  mov     word ptr [ecx + 0x1a], si
1000c628  mov     ecx, edx
1000c62a  add     ebx, dword ptr [0x102bc9a8]
1000c630  xor     eax, 0
1000c633  and     ecx, dword ptr [0x1014e5a8]
1000c639  mov     esi, dword ptr [0x102bc968]
1000c63f  add     ecx, ebx
1000c641  shr     ecx, 0x10
1000c644  add     edx, dword ptr [0x102bc9b0]
1000c64a  rol     eax, 0x10
1000c64d  mov     ax, word ptr [esi + ecx*2]
1000c651  xor     eax, 0
1000c654  mov     esi, eax
1000c656  mov     ebp, eax
1000c658  and     esi, 0x7c007c00
1000c65e  and     ebp, 0x3e003e0
1000c664  mov     dword ptr [0x1014e588], esi
1000c66a  mov     dword ptr [0x1014e510], ebp
1000c670  fild    qword ptr [0x1014e588]
1000c676  mov     ebp, eax
1000c678  fmul    st(3)
1000c67a  fild    qword ptr [0x1014e510]
1000c680  and     ebp, 0x1f001f
1000c686  mov     dword ptr [0x1014e548], ebp
1000c68c  fmul    st(3)
1000c68e  fild    dword ptr [0x1014e548]
1000c694  fmul    st(3)
1000c696  fxch    st(2)
1000c698  fadd    qword ptr [0x1014e5d0]
1000c69e  fxch    st(1)
1000c6a0  fadd    qword ptr [0x1014e5d0]
1000c6a6  fxch    st(2)
1000c6a8  fadd    qword ptr [0x1014e5d0]
1000c6ae  fxch    st(1)
1000c6b0  fstp    qword ptr [0x1014e4b0]
1000c6b6  fstp    qword ptr [0x1014e500]
1000c6bc  mov     eax, dword ptr [0x1014e4b0]
1000c6c1  mov     ebp, dword ptr [0x1014e500]
1000c6c7  fstp    qword ptr [0x1014e4b0]
1000c6cd  and     eax, 0x7c007c00
1000c6d2  and     ebp, 0x1f001f
1000c6d8  mov     esi, dword ptr [0x1014e4b0]
1000c6de  or      ebp, eax
1000c6e0  fstp    dword ptr [0x1014e4b0]
1000c6e6  fstp    dword ptr [0x1014e500]
1000c6ec  fstp    dword ptr [0x1014e4b0]
1000c6f2  and     esi, 0x3e003e0
1000c6f8  fld     dword ptr [0x102bc9d0]
1000c6fe  fld     dword ptr [0x102bc9d4]
1000c704  or      ebp, esi
1000c706  fld     dword ptr [0x102bc9c8]
1000c70c  fld     dword ptr [0x102bc9cc]
1000c712  rol     ebp, 0x10
1000c715  fld     dword ptr [0x102bc9c0]
1000c71b  fld     dword ptr [0x102bc9c4]
1000c721  mov     ecx, dword ptr [0x102bc9d8]
1000c727  mov     esi, dword ptr [0x102bc9d8]
1000c72d  add     ecx, dword ptr [0x102bc958]
1000c733  shr     esi, 0x10
1000c736  mov     dword ptr [0x102bc9d8], ecx
1000c73c  mov     ecx, dword ptr [0x10067a04]
1000c742  mov     dword ptr [edi + 0x1c], ebp
1000c745  mov     word ptr [ecx + 0x1c], si
1000c749  mov     word ptr [ecx + 0x1e], si
1000c74d  pop     ebp
1000c74e  fld     st(0)
1000c750  fmul    st(4)
1000c752  fxch    st(1)
1000c754  fmul    st(2)
1000c756  add     edi, 0x20
1000c759  add     dword ptr [0x10067a04], 0x20
1000c760  dec     dword ptr [0x102bc994]
1000c766  jne     0x1000bae4
1000c76c  mov     esi, dword ptr [0x102bc968]
1000c772  cmp     dword ptr [0x102bc998], 0
1000c779  je      0x1000cc2b
1000c77f  fstp    dword ptr [0x102bc9dc]
1000c785  fld     st(4)
1000c787  fmul    dword ptr [0x1014e5c4]
1000c78d  fld     st(5)
1000c78f  fadd    qword ptr [0x102bc980]
1000c795  fxch    st(1)
1000c797  fadd    qword ptr [0x102bc980]
1000c79d  fxch    st(1)
1000c79f  fstp    qword ptr [0x1014e4b0]
1000c7a5  fstp    qword ptr [0x1014e500]
1000c7ab  mov     ebx, dword ptr [0x1014e4b0]
1000c7b1  mov     eax, dword ptr [0x1014e500]
1000c7b6  fld     st(5)
1000c7b8  fmul    dword ptr [0x1014e5b8]
1000c7be  add     ebx, dword ptr [0x1014e59c]
1000c7c4  add     eax, dword ptr [0x1014e4ec]
1000c7ca  mov     dword ptr [0x10067968], ebx
1000c7d0  mov     dword ptr [0x102bc9a4], eax
1000c7d5  fld     st(6)
1000c7d7  fadd    qword ptr [0x102bc980]
1000c7dd  fxch    st(1)
1000c7df  fadd    qword ptr [0x102bc980]
1000c7e5  fxch    st(1)
1000c7e7  fstp    qword ptr [0x1014e4b0]
1000c7ed  fstp    qword ptr [0x1014e500]
1000c7f3  mov     ebx, dword ptr [0x1014e4b0]
1000c7f9  mov     eax, dword ptr [0x1014e500]
1000c7fe  fld     dword ptr [0x102bc9dc]
1000c804  add     ebx, dword ptr [0x1014e4a8]
1000c80a  add     eax, dword ptr [0x1014e560]
1000c810  mov     dword ptr [0x1006796c], ebx
1000c816  mov     dword ptr [0x102bc9bc], eax
1000c81b  dec     dword ptr [0x102bc998]
1000c821  je      0x1000c8e1
1000c827  fstp    dword ptr [0x102bc9dc]
1000c82d  fstp    dword ptr [0x102bc9dc]
1000c833  fstp    dword ptr [0x102bc9dc]
1000c839  fstp    dword ptr [0x102bc9dc]
1000c83f  fstp    dword ptr [0x102bc9dc]
1000c845  fild    dword ptr [ebp + 0x10]
1000c848  fild    dword ptr [ebp + 0xc]
1000c84b  fld     dword ptr [0x1014e534]
1000c851  fld     dword ptr [0x1014e530]
1000c857  fmul    st(2)
1000c859  fld     dword ptr [0x1014e590]
1000c85f  fld     dword ptr [0x1014e598]
1000c865  fxch    st(3)
1000c867  fmul    st(5)
1000c869  fxch    st(2)
1000c86b  fadd    dword ptr [0x1014e584]
1000c871  fxch    st(3)
1000c873  fmul    st(4)
1000c875  fxch    st(2)
1000c877  faddp   st(3)
1000c879  fmul    st(4)
1000c87b  fxch    st(1)
1000c87d  fadd    dword ptr [0x1014e570]
1000c883  fld     dword ptr [0x1014e53c]
1000c889  fmulp   st(4)
1000c88b  faddp   st(1)
1000c88d  fld     dword ptr [0x1014e540]
1000c893  fmulp   st(4)
1000c895  fxch    st(2)
1000c897  fadd    dword ptr [0x1014e518]
1000c89d  faddp   st(3)
1000c89f  fld1    
1000c8a1  fdiv    st(3)
1000c8a3  fld     st(0)
1000c8a5  fmul    st(3)
1000c8a7  fxch    st(1)
1000c8a9  fmul    st(2)
1000c8ab  fsubr   st(5), st(0)
1000c8ad  fxch    st(1)
1000c8af  fsubr   st(6), st(0)
1000c8b1  fxch    st(6)
1000c8b3  fidiv   dword ptr [0x102bc998]
1000c8b9  fadd    qword ptr [0x102bc980]
1000c8bf  fxch    st(5)
1000c8c1  fidiv   dword ptr [0x102bc998]
1000c8c7  fadd    qword ptr [0x102bc980]
1000c8cd  fxch    st(5)
1000c8cf  fstp    qword ptr [0x102bc9b0]
1000c8d5  fxch    st(4)
1000c8d7  fstp    qword ptr [0x102bc9a8]
1000c8dd  fld     st(1)
1000c8df  fld     st(2)
1000c8e1  mov     ebx, dword ptr [0x102bc9a4]
1000c8e7  cmp     ebx, dword ptr [0x1014e4bc]
1000c8ed  jle     0x1000c8fd
1000c8ef  mov     ecx, dword ptr [0x1014e4bc]
1000c8f5  mov     dword ptr [0x102bc9a4], ecx
1000c8fb  jmp     0x1000c90c
1000c8fd  cmp     ebx, 0
1000c900  jge     0x1000c90c
1000c902  mov     dword ptr [0x102bc9a4], 0
1000c90c  mov     eax, dword ptr [0x102bc9bc]
1000c911  cmp     eax, dword ptr [0x1014e4c0]
1000c917  jle     0x1000c927
1000c919  mov     ecx, dword ptr [0x1014e4c0]
1000c91f  mov     dword ptr [0x102bc9bc], ecx
1000c925  jmp     0x1000c936
1000c927  cmp     eax, 0
1000c92a  jge     0x1000c936
1000c92c  mov     dword ptr [0x102bc9bc], 0
1000c936  mov     esi, dword ptr [0x102bc9a4]
1000c93c  mov     eax, dword ptr [0x102bc9bc]
1000c941  mov     ecx, dword ptr [0x1014e4b8]
1000c947  sar     esi, cl
1000c949  sar     eax, cl
1000c94b  and     esi, 0xff
1000c951  and     eax, 0xff
1000c956  mov     dword ptr [0x102bc96c], esi
1000c95c  mov     dword ptr [0x102bc9a0], eax
1000c961  mov     esi, dword ptr [0x102bc9a4]
1000c967  mov     eax, dword ptr [0x102bc9bc]
1000c96c  mov     ecx, dword ptr [0x1014e4ac]
1000c972  shr     esi, cl
1000c974  shr     eax, cl
1000c976  imul    eax, dword ptr [0x1014e5bc]
1000c97d  add     esi, eax
1000c97f  mov     edx, esi
1000c981  shl     esi, 1
1000c983  add     edx, esi
1000c985  add     edx, dword ptr [0x1014e52c]
1000c98b  xor     ecx, ecx
1000c98d  mov     cl, byte ptr [edx + 3]
1000c990  mov     eax, ecx
1000c992  mov     cl, byte ptr [edx]
1000c994  sub     eax, ecx
1000c996  imul    eax, dword ptr [0x102bc96c]
1000c99d  shl     ecx, 8
1000c9a0  add     eax, ecx
1000c9a2  mov     dword ptr [0x102bc98c], eax
1000c9a7  xor     ecx, ecx
1000c9a9  mov     cl, byte ptr [edx + 4]
1000c9ac  mov     eax, ecx
1000c9ae  mov     cl, byte ptr [edx + 1]
1000c9b1  sub     eax, ecx
1000c9b3  imul    eax, dword ptr [0x102bc96c]
1000c9ba  shl     ecx, 8
1000c9bd  add     eax, ecx
1000c9bf  mov     dword ptr [0x102bc978], eax
1000c9c4  xor     ecx, ecx
1000c9c6  mov     cl, byte ptr [edx + 5]
1000c9c9  mov     eax, ecx
1000c9cb  mov     cl, byte ptr [edx + 2]
1000c9ce  sub     eax, ecx
1000c9d0  imul    eax, dword ptr [0x102bc96c]
1000c9d7  shl     ecx, 8
1000c9da  add     eax, ecx
1000c9dc  mov     dword ptr [0x102bc970], eax
1000c9e1  add     edx, dword ptr [0x1014e5bc]
1000c9e7  add     edx, dword ptr [0x1014e5bc]
1000c9ed  add     edx, dword ptr [0x1014e5bc]
1000c9f3  xor     ecx, ecx
1000c9f5  mov     cl, byte ptr [edx + 3]
1000c9f8  mov     eax, ecx
1000c9fa  mov     cl, byte ptr [edx]
1000c9fc  sub     eax, ecx
1000c9fe  imul    eax, dword ptr [0x102bc96c]
1000ca05  shl     ecx, 8
1000ca08  add     eax, ecx
1000ca0a  mov     dword ptr [0x102bc990], eax
1000ca0f  xor     ecx, ecx
1000ca11  mov     cl, byte ptr [edx + 4]
1000ca14  mov     eax, ecx
1000ca16  mov     cl, byte ptr [edx + 1]
1000ca19  sub     eax, ecx
1000ca1b  imul    eax, dword ptr [0x102bc96c]
1000ca22  shl     ecx, 8
1000ca25  add     eax, ecx
1000ca27  mov     dword ptr [0x102bc97c], eax
1000ca2c  xor     ecx, ecx
1000ca2e  mov     cl, byte ptr [edx + 5]
1000ca31  mov     eax, ecx
1000ca33  mov     cl, byte ptr [edx + 2]
1000ca36  sub     eax, ecx
1000ca38  imul    eax, dword ptr [0x102bc96c]
1000ca3f  shl     ecx, 8
1000ca42  add     eax, ecx
1000ca44  mov     dword ptr [0x102bc974], eax
1000ca49  mov     eax, dword ptr [0x102bc990]
1000ca4e  sub     eax, dword ptr [0x102bc98c]
1000ca54  imul    eax, dword ptr [0x102bc9a0]
1000ca5b  sar     eax, 8
1000ca5e  add     eax, dword ptr [0x102bc98c]
1000ca64  shr     eax, 8
1000ca67  and     eax, 0xfe
1000ca6c  mov     dword ptr [0x102bc9b8], eax
1000ca71  mov     eax, dword ptr [0x102bc97c]
1000ca76  sub     eax, dword ptr [0x102bc978]
1000ca7c  imul    eax, dword ptr [0x102bc9a0]
1000ca83  sar     eax, 8
1000ca86  add     eax, dword ptr [0x102bc978]
1000ca8c  shr     eax, 8
1000ca8f  and     eax, 0xfe
1000ca94  mov     dword ptr [0x102bc99c], eax
1000ca99  mov     eax, dword ptr [0x102bc974]
1000ca9e  sub     eax, dword ptr [0x102bc970]
1000caa4  imul    eax, dword ptr [0x102bc9a0]
1000caab  sar     eax, 8
1000caae  add     eax, dword ptr [0x102bc970]
1000cab4  shr     eax, 8
1000cab7  and     eax, 0xfe
1000cabc  mov     dword ptr [0x102bc988], eax
1000cac1  fstp    dword ptr [0x102bc9c4]
1000cac7  fstp    dword ptr [0x102bc9c0]
1000cacd  fstp    dword ptr [0x102bc9cc]
1000cad3  fstp    dword ptr [0x102bc9c8]
1000cad9  fstp    dword ptr [0x102bc9d4]
1000cadf  fstp    dword ptr [0x102bc9d0]
1000cae5  mov     ebx, dword ptr [0x10067968]
1000caeb  mov     edx, dword ptr [0x1006796c]
1000caf1  fild    dword ptr [0x102bc9b8]
1000caf7  fild    dword ptr [0x102bc99c]
1000cafd  fild    dword ptr [0x102bc988]
1000cb03  mov     ecx, dword ptr [0x1014e5b4]
1000cb09  add     edx, dword ptr [0x1014e550]
1000cb0f  add     ebx, dword ptr [0x1014e4dc]
1000cb15  mov     eax, dword ptr [0x102bc9b0]
1000cb1a  shl     eax, cl
1000cb1c  mov     esi, dword ptr [0x102bc968]
1000cb22  shl     edx, cl
1000cb24  mov     dword ptr [0x102bc9b0], eax
1000cb29  mov     eax, dword ptr [0x102bc958]
1000cb2e  mov     ecx, dword ptr [0x102bc9d8]
1000cb34  sar     eax, 1
1000cb36  push    ebp
1000cb37  mov     dword ptr [0x102bc958], eax
1000cb3c  mov     eax, edx
1000cb3e  and     ebx, dword ptr [0x1014e4e8]
1000cb44  and     eax, dword ptr [0x1014e5a8]
1000cb4a  add     eax, ebx
1000cb4c  add     ebx, dword ptr [0x102bc9a8]
1000cb52  shr     eax, 0x10
1000cb55  add     edi, 2
1000cb58  mov     ax, word ptr [esi + eax*2]
1000cb5c  add     edx, dword ptr [0x102bc9b0]
1000cb62  xor     eax, 0
1000cb65  mov     esi, eax
1000cb67  mov     ebp, eax
1000cb69  and     esi, 0x7c007c00
1000cb6f  and     ebp, 0x3e003e0
1000cb75  mov     dword ptr [0x1014e588], esi
1000cb7b  mov     dword ptr [0x1014e510], ebp
1000cb81  fild    qword ptr [0x1014e588]
1000cb87  mov     ebp, eax
1000cb89  fmul    st(3)
1000cb8b  fild    qword ptr [0x1014e510]
1000cb91  and     ebp, 0x1f001f
1000cb97  mov     dword ptr [0x1014e548], ebp
1000cb9d  fmul    st(3)
1000cb9f  fild    dword ptr [0x1014e548]
1000cba5  fmul    st(3)
1000cba7  fxch    st(2)
1000cba9  fadd    qword ptr [0x1014e5d0]
1000cbaf  fxch    st(1)
1000cbb1  fadd    qword ptr [0x1014e5d0]
1000cbb7  fxch    st(2)
1000cbb9  fadd    qword ptr [0x1014e5d0]
1000cbbf  fxch    st(1)
1000cbc1  fstp    qword ptr [0x1014e4b0]
1000cbc7  fstp    qword ptr [0x1014e500]
1000cbcd  mov     eax, dword ptr [0x1014e4b0]
1000cbd2  mov     ebp, dword ptr [0x1014e500]
1000cbd8  fstp    qword ptr [0x1014e4b0]
1000cbde  and     eax, 0x7c007c00
1000cbe3  and     ebp, 0x1f001f
1000cbe9  mov     esi, dword ptr [0x1014e4b0]
1000cbef  or      ebp, eax
1000cbf1  and     esi, 0x3e003e0
1000cbf7  mov     eax, ecx
1000cbf9  or      ebp, esi
1000cbfb  shr     eax, 0x10
1000cbfe  mov     esi, dword ptr [0x10067a04]
1000cc04  mov     word ptr [edi - 2], bp
1000cc08  mov     word ptr [esi], ax
1000cc0b  add     ecx, dword ptr [0x102bc958]
1000cc11  mov     esi, dword ptr [0x102bc968]
1000cc17  add     dword ptr [0x10067a04], 2
1000cc1e  dec     dword ptr [0x102bc998]
1000cc24  jge     0x1000cb3c
1000cc2a  pop     ebp
1000cc2b  ffree   st(0)
1000cc2d  ffree   st(1)
1000cc2f  ffree   st(2)
1000cc31  ffree   st(3)
1000cc33  ffree   st(4)
1000cc35  ffree   st(5)
1000cc37  ffree   st(6)
1000cc39  pop     edi
1000cc3a  pop     esi
1000cc3b  pop     ecx
1000cc3c  pop     ebx
1000cc3d  pop     edi
1000cc3e  pop     esi
1000cc3f  pop     ebx
1000cc40  pop     ebp
1000cc41  ret     

; ---- sub_1000cc50  0x1000cc50, 4332 bytes
1000cc50  push    ebp
1000cc51  mov     ebp, esp
1000cc53  mov     eax, dword ptr [ebp + 0x14]
1000cc56  mov     ecx, dword ptr [ebp + 0x18]
1000cc59  mov     edx, dword ptr [ebp + 0x1c]
1000cc5c  mov     dword ptr [0x102bc9b8], eax
1000cc61  mov     eax, dword ptr [0x1014e54c]
1000cc66  push    ebx
1000cc67  push    esi
1000cc68  push    edi
1000cc69  mov     dword ptr [0x102bc99c], ecx
1000cc6f  mov     dword ptr [0x102bc988], edx
1000cc75  mov     dword ptr [0x1014e5d8], eax
1000cc7a  push    ebx
1000cc7b  push    ecx
1000cc7c  push    esi
1000cc7d  push    edi
1000cc7e  mov     eax, dword ptr [ebp + 8]
1000cc81  mov     ecx, dword ptr [ebp + 0xc]
1000cc84  sub     ecx, eax
1000cc86  jle     0x1000dd33
1000cc8c  mov     edi, dword ptr [0x1014e508]
1000cc92  mov     dword ptr [0x102bc968], edi
1000cc98  fild    dword ptr [ebp + 0x10]
1000cc9b  mov     dword ptr [0x1014e4fc], ecx
1000cca1  fild    dword ptr [ebp + 8]
1000cca4  fild    dword ptr [0x1014e4fc]
1000ccaa  fld1    
1000ccac  fdivrp  st(1)
1000ccae  mov     esi, dword ptr [ebp + 8]
1000ccb1  mov     edi, dword ptr [0x1014e5d8]
1000ccb7  shl     esi, 1
1000ccb9  mov     eax, ecx
1000ccbb  add     edi, esi
1000ccbd  add     dword ptr [0x10067a04], esi
1000ccc3  mov     eax, ecx
1000ccc5  shr     ecx, 4
1000ccc8  and     eax, 0xf
1000cccb  jne     0x1000ccd3
1000cccd  dec     ecx
1000ccce  mov     eax, 0x10
1000ccd3  mov     dword ptr [0x102bc994], ecx
1000ccd9  mov     dword ptr [0x102bc998], eax
1000ccde  fild    dword ptr [ebp + 0x20]
1000cce1  fisub   dword ptr [ebp + 0x14]
1000cce4  fild    dword ptr [ebp + 0x24]
1000cce7  fisub   dword ptr [ebp + 0x18]
1000ccea  fild    dword ptr [ebp + 0x28]
1000cced  fisub   dword ptr [ebp + 0x1c]
1000ccf0  fxch    st(2)
1000ccf2  fmul    st(3)
1000ccf4  fxch    st(1)
1000ccf6  fmul    st(3)
1000ccf8  fxch    st(2)
1000ccfa  fmul    st(3)
1000ccfc  frndint 
1000ccfe  fstp    qword ptr [0x102bc960]
1000cd04  frndint 
1000cd06  fstp    qword ptr [0x102bc940]
1000cd0c  frndint 
1000cd0e  fstp    qword ptr [0x102bc948]
1000cd14  fstp    qword ptr [0x102bc9c4]
1000cd1a  fld     dword ptr [0x1014e534]
1000cd20  fld     dword ptr [0x1014e530]
1000cd26  fmul    st(2)
1000cd28  fld     dword ptr [0x1014e590]
1000cd2e  fld     dword ptr [0x1014e598]
1000cd34  fxch    st(3)
1000cd36  fmul    st(5)
1000cd38  fxch    st(2)
1000cd3a  fadd    dword ptr [0x1014e584]
1000cd40  fxch    st(3)
1000cd42  fmul    st(4)
1000cd44  fxch    st(2)
1000cd46  faddp   st(3)
1000cd48  fmul    st(4)
1000cd4a  fxch    st(1)
1000cd4c  fadd    dword ptr [0x1014e570]
1000cd52  fld     dword ptr [0x1014e53c]
1000cd58  fld     dword ptr [0x1014e53c]
1000cd5e  fmul    dword ptr [0x1002e15c]
1000cd64  fmul    dword ptr [0x1002a224]
1000cd6a  fistp   dword ptr [0x102bc958]
1000cd70  fmulp   st(4)
1000cd72  faddp   st(1)
1000cd74  fld     dword ptr [0x1014e540]
1000cd7a  fmulp   st(4)
1000cd7c  fxch    st(2)
1000cd7e  fadd    dword ptr [0x1014e518]
1000cd84  faddp   st(3)
1000cd86  fld1    
1000cd88  fdiv    st(3)
1000cd8a  fld     st(0)
1000cd8c  fmul    st(3)
1000cd8e  fxch    st(4)
1000cd90  fld     st(0)
1000cd92  fmul    dword ptr [0x1002e15c]
1000cd98  fistp   dword ptr [0x102bc9d8]
1000cd9e  fadd    dword ptr [0x1014e4a4]
1000cda4  fxch    st(1)
1000cda6  fmul    st(2)
1000cda8  fxch    st(3)
1000cdaa  fadd    dword ptr [0x1014e578]
1000cdb0  fxch    st(2)
1000cdb2  fadd    dword ptr [0x1014e4cc]
1000cdb8  fld1    
1000cdba  fdiv    st(2)
1000cdbc  fld     st(0)
1000cdbe  fmul    st(4)
1000cdc0  fxch    st(1)
1000cdc2  fmul    st(2)
1000cdc4  test    ecx, ecx
1000cdc6  je      0x1000d9ec
1000cdcc  fstp    dword ptr [0x102bc9dc]
1000cdd2  fld     st(4)
1000cdd4  fmul    dword ptr [0x1014e5c4]
1000cdda  fld     st(5)
1000cddc  fadd    qword ptr [0x102bc980]
1000cde2  fxch    st(1)
1000cde4  fadd    qword ptr [0x102bc980]
1000cdea  fxch    st(1)
1000cdec  fstp    qword ptr [0x1014e4b0]
1000cdf2  fstp    qword ptr [0x1014e500]
1000cdf8  mov     ebx, dword ptr [0x1014e4b0]
1000cdfe  mov     eax, dword ptr [0x1014e500]
1000ce03  fld     st(5)
1000ce05  fmul    dword ptr [0x1014e5b8]
1000ce0b  add     ebx, dword ptr [0x1014e59c]
1000ce11  add     eax, dword ptr [0x1014e4ec]
1000ce17  mov     dword ptr [0x10067968], ebx
1000ce1d  mov     dword ptr [0x102bc9a4], eax
1000ce22  fld     st(6)
1000ce24  fadd    qword ptr [0x102bc980]
1000ce2a  fxch    st(1)
1000ce2c  fadd    qword ptr [0x102bc980]
1000ce32  fxch    st(1)
1000ce34  fstp    qword ptr [0x1014e4b0]
1000ce3a  fstp    qword ptr [0x1014e500]
1000ce40  fsubr   st(5), st(0)
1000ce42  mov     ebx, dword ptr [0x1014e4b0]
1000ce48  mov     eax, dword ptr [0x1014e500]
1000ce4d  fld     dword ptr [0x102bc9dc]
1000ce53  add     ebx, dword ptr [0x1014e4a8]
1000ce59  add     eax, dword ptr [0x1014e560]
1000ce5f  mov     dword ptr [0x1006796c], ebx
1000ce65  mov     dword ptr [0x102bc9bc], eax
1000ce6a  fsubr   st(5), st(0)
1000ce6c  fxch    st(6)
1000ce6e  fadd    qword ptr [0x102bc950]
1000ce74  fxch    st(5)
1000ce76  fadd    qword ptr [0x102bc950]
1000ce7c  fxch    st(5)
1000ce7e  fstp    qword ptr [0x102bc9b0]
1000ce84  fxch    st(5)
1000ce86  fxch    st(4)
1000ce88  fstp    qword ptr [0x102bc9a8]
1000ce8e  fadd    dword ptr [0x1014e4cc]
1000ce94  fxch    st(1)
1000ce96  fadd    dword ptr [0x1014e4a4]
1000ce9c  fxch    st(2)
1000ce9e  fadd    dword ptr [0x1014e578]
1000cea4  fxch    st(2)
1000cea6  fxch    st(1)
1000cea8  fld1    
1000ceaa  fdiv    st(2)
1000ceac  mov     ebx, dword ptr [0x102bc9a4]
1000ceb2  cmp     ebx, dword ptr [0x1014e4bc]
1000ceb8  jle     0x1000cec8
1000ceba  mov     ecx, dword ptr [0x1014e4bc]
1000cec0  mov     dword ptr [0x102bc9a4], ecx
1000cec6  jmp     0x1000ced7
1000cec8  cmp     ebx, 0
1000cecb  jge     0x1000ced7
1000cecd  mov     dword ptr [0x102bc9a4], 0
1000ced7  mov     eax, dword ptr [0x102bc9bc]
1000cedc  cmp     eax, dword ptr [0x1014e4c0]
1000cee2  jle     0x1000cef2
1000cee4  mov     ecx, dword ptr [0x1014e4c0]
1000ceea  mov     dword ptr [0x102bc9bc], ecx
1000cef0  jmp     0x1000cf01
1000cef2  cmp     eax, 0
1000cef5  jge     0x1000cf01
1000cef7  mov     dword ptr [0x102bc9bc], 0
1000cf01  fstp    dword ptr [0x102bc9c4]
1000cf07  fstp    dword ptr [0x102bc9c0]
1000cf0d  fstp    dword ptr [0x102bc9cc]
1000cf13  fstp    dword ptr [0x102bc9c8]
1000cf19  fstp    dword ptr [0x102bc9d4]
1000cf1f  fstp    dword ptr [0x102bc9d0]
1000cf25  fild    dword ptr [0x102bc9b8]
1000cf2b  fild    dword ptr [0x102bc99c]
1000cf31  fild    dword ptr [0x102bc988]
1000cf37  mov     ebx, dword ptr [0x10067968]
1000cf3d  mov     eax, dword ptr [0x1006796c]
1000cf42  add     ebx, dword ptr [0x1014e4dc]
1000cf48  add     eax, dword ptr [0x1014e550]
1000cf4e  mov     ecx, dword ptr [0x1014e5b4]
1000cf54  mov     dword ptr [0x1014e4b0], ebx
1000cf5a  shl     eax, cl
1000cf5c  push    ebp
1000cf5d  mov     dword ptr [0x1014e500], eax
1000cf62  mov     ebp, dword ptr [0x102bc9b0]
1000cf68  and     eax, dword ptr [0x1014e5a8]
1000cf6e  and     ebx, dword ptr [0x1014e4e8]
1000cf74  shl     ebp, cl
1000cf76  add     eax, ebx
1000cf78  mov     edx, dword ptr [0x1014e500]
1000cf7e  mov     esi, dword ptr [0x102bc968]
1000cf84  shr     eax, 0x10
1000cf87  mov     dword ptr [0x102bc9b0], ebp
1000cf8d  mov     ebx, dword ptr [0x1014e4b0]
1000cf93  mov     ax, word ptr [esi + eax*2]
1000cf97  add     edx, dword ptr [0x102bc9b0]
1000cf9d  xor     eax, 0
1000cfa0  mov     ecx, edx
1000cfa2  add     ebx, dword ptr [0x102bc9a8]
1000cfa8  and     ecx, dword ptr [0x1014e5a8]
1000cfae  rol     eax, 0x10
1000cfb1  and     ebx, dword ptr [0x1014e4e8]
1000cfb7  xor     eax, 0
1000cfba  add     ecx, ebx
1000cfbc  add     edx, dword ptr [0x102bc9b0]
1000cfc2  mov     esi, dword ptr [0x102bc968]
1000cfc8  shr     ecx, 0x10
1000cfcb  add     ebx, dword ptr [0x102bc9a8]
1000cfd1  mov     ax, word ptr [esi + ecx*2]
1000cfd5  mov     ecx, edx
1000cfd7  xor     eax, 0
1000cfda  and     ecx, dword ptr [0x1014e5a8]
1000cfe0  mov     esi, eax
1000cfe2  mov     ebp, eax
1000cfe4  and     esi, 0x7c007c00
1000cfea  and     ebp, 0x3e003e0
1000cff0  mov     dword ptr [0x1014e588], esi
1000cff6  mov     dword ptr [0x1014e510], ebp
1000cffc  fild    qword ptr [0x1014e588]
1000d002  mov     ebp, eax
1000d004  fmul    st(3)
1000d006  fild    qword ptr [0x1014e510]
1000d00c  and     ebp, 0x1f001f
1000d012  and     ebx, dword ptr [0x1014e4e8]
1000d018  mov     dword ptr [0x1014e548], ebp
1000d01e  fmul    st(3)
1000d020  fild    dword ptr [0x1014e548]
1000d026  fmul    st(3)
1000d028  fxch    st(2)
1000d02a  fadd    qword ptr [0x1014e5d0]
1000d030  fxch    st(1)
1000d032  fadd    qword ptr [0x1014e5d0]
1000d038  fxch    st(2)
1000d03a  fadd    qword ptr [0x1014e5d0]
1000d040  fxch    st(1)
1000d042  fstp    qword ptr [0x1014e4b0]
1000d048  fstp    qword ptr [0x1014e500]
1000d04e  mov     eax, dword ptr [0x1014e4b0]
1000d053  mov     ebp, dword ptr [0x1014e500]
1000d059  fstp    qword ptr [0x1014e4b0]
1000d05f  fxch    st(1)
1000d061  fadd    qword ptr [0x102bc948]
1000d067  fxch    st(1)
1000d069  fadd    qword ptr [0x102bc960]
1000d06f  fxch    st(2)
1000d071  fadd    qword ptr [0x102bc940]
1000d077  fxch    st(2)
1000d079  and     eax, 0x7c007c00
1000d07e  and     ebp, 0x1f001f
1000d084  mov     esi, dword ptr [0x1014e4b0]
1000d08a  or      ebp, eax
1000d08c  add     ecx, ebx
1000d08e  and     esi, 0x3e003e0
1000d094  shr     ecx, 0x10
1000d097  or      ebp, esi
1000d099  xor     eax, 0
1000d09c  mov     esi, dword ptr [0x102bc968]
1000d0a2  rol     ebp, 0x10
1000d0a5  add     edx, dword ptr [0x102bc9b0]
1000d0ab  mov     ax, word ptr [esi + ecx*2]
1000d0af  mov     ecx, dword ptr [0x102bc9d8]
1000d0b5  mov     esi, dword ptr [0x102bc9d8]
1000d0bb  add     ecx, dword ptr [0x102bc958]
1000d0c1  shr     esi, 0x10
1000d0c4  mov     dword ptr [0x102bc9d8], ecx
1000d0ca  mov     ecx, dword ptr [0x10067a04]
1000d0d0  cmp     si, word ptr [ecx]
1000d0d3  jle     0x1000d0de
1000d0d5  mov     dword ptr [edi], ebp
1000d0d7  mov     word ptr [ecx], si
1000d0da  mov     word ptr [ecx + 2], si
1000d0de  mov     ecx, edx
1000d0e0  mov     esi, dword ptr [0x102bc968]
1000d0e6  add     ebx, dword ptr [0x102bc9a8]
1000d0ec  and     ecx, dword ptr [0x1014e5a8]
1000d0f2  and     ebx, dword ptr [0x1014e4e8]
1000d0f8  xor     eax, 0
1000d0fb  add     ecx, ebx
1000d0fd  rol     eax, 0x10
1000d100  add     edx, dword ptr [0x102bc9b0]
1000d106  shr     ecx, 0x10
1000d109  add     ebx, dword ptr [0x102bc9a8]
1000d10f  mov     ax, word ptr [esi + ecx*2]
1000d113  mov     ecx, edx
1000d115  xor     eax, 0
1000d118  and     ecx, dword ptr [0x1014e5a8]
1000d11e  mov     esi, eax
1000d120  mov     ebp, eax
1000d122  and     esi, 0x7c007c00
1000d128  and     ebp, 0x3e003e0
1000d12e  mov     dword ptr [0x1014e588], esi
1000d134  mov     dword ptr [0x1014e510], ebp
1000d13a  fild    qword ptr [0x1014e588]
1000d140  mov     ebp, eax
1000d142  fmul    st(3)
1000d144  fild    qword ptr [0x1014e510]
1000d14a  and     ebp, 0x1f001f
1000d150  and     ebx, dword ptr [0x1014e4e8]
1000d156  mov     dword ptr [0x1014e548], ebp
1000d15c  fmul    st(3)
1000d15e  fild    dword ptr [0x1014e548]
1000d164  fmul    st(3)
1000d166  fxch    st(2)
1000d168  fadd    qword ptr [0x1014e5d0]
1000d16e  fxch    st(1)
1000d170  fadd    qword ptr [0x1014e5d0]
1000d176  fxch    st(2)
1000d178  fadd    qword ptr [0x1014e5d0]
1000d17e  fxch    st(1)
1000d180  fstp    qword ptr [0x1014e4b0]
1000d186  fstp    qword ptr [0x1014e500]
1000d18c  mov     eax, dword ptr [0x1014e4b0]
1000d191  mov     ebp, dword ptr [0x1014e500]
1000d197  fstp    qword ptr [0x1014e4b0]
1000d19d  fxch    st(1)
1000d19f  fadd    qword ptr [0x102bc948]
1000d1a5  fxch    st(1)
1000d1a7  fadd    qword ptr [0x102bc960]
1000d1ad  fxch    st(2)
1000d1af  fadd    qword ptr [0x102bc940]
1000d1b5  fxch    st(2)
1000d1b7  and     eax, 0x7c007c00
1000d1bc  and     ebp, 0x1f001f
1000d1c2  mov     esi, dword ptr [0x1014e4b0]
1000d1c8  or      ebp, eax
1000d1ca  add     ecx, ebx
1000d1cc  and     esi, 0x3e003e0
1000d1d2  shr     ecx, 0x10
1000d1d5  or      ebp, esi
1000d1d7  xor     eax, 0
1000d1da  mov     esi, dword ptr [0x102bc968]
1000d1e0  rol     ebp, 0x10
1000d1e3  add     edx, dword ptr [0x102bc9b0]
1000d1e9  mov     ax, word ptr [esi + ecx*2]
1000d1ed  mov     ecx, dword ptr [0x102bc9d8]
1000d1f3  mov     esi, dword ptr [0x102bc9d8]
1000d1f9  add     ecx, dword ptr [0x102bc958]
1000d1ff  shr     esi, 0x10
1000d202  mov     dword ptr [0x102bc9d8], ecx
1000d208  mov     ecx, dword ptr [0x10067a04]
1000d20e  cmp     si, word ptr [ecx + 4]
1000d212  jle     0x1000d21f
1000d214  mov     dword ptr [edi + 4], ebp
1000d217  mov     word ptr [ecx + 4], si
1000d21b  mov     word ptr [ecx + 6], si
1000d21f  mov     ecx, edx
1000d221  mov     esi, dword ptr [0x102bc968]
1000d227  add     ebx, dword ptr [0x102bc9a8]
1000d22d  and     ecx, dword ptr [0x1014e5a8]
1000d233  and     ebx, dword ptr [0x1014e4e8]
1000d239  xor     eax, 0
1000d23c  add     ecx, ebx
1000d23e  rol     eax, 0x10
1000d241  add     edx, dword ptr [0x102bc9b0]
1000d247  shr     ecx, 0x10
1000d24a  add     ebx, dword ptr [0x102bc9a8]
1000d250  mov     ax, word ptr [esi + ecx*2]
1000d254  mov     ecx, edx
1000d256  xor     eax, 0
1000d259  and     ecx, dword ptr [0x1014e5a8]
1000d25f  mov     esi, eax
1000d261  mov     ebp, eax
1000d263  and     esi, 0x7c007c00
1000d269  and     ebp, 0x3e003e0
1000d26f  mov     dword ptr [0x1014e588], esi
1000d275  mov     dword ptr [0x1014e510], ebp
1000d27b  fild    qword ptr [0x1014e588]
1000d281  mov     ebp, eax
1000d283  fmul    st(3)
1000d285  fild    qword ptr [0x1014e510]
1000d28b  and     ebp, 0x1f001f
1000d291  and     ebx, dword ptr [0x1014e4e8]
1000d297  mov     dword ptr [0x1014e548], ebp
1000d29d  fmul    st(3)
1000d29f  fild    dword ptr [0x1014e548]
1000d2a5  fmul    st(3)
1000d2a7  fxch    st(2)
1000d2a9  fadd    qword ptr [0x1014e5d0]
1000d2af  fxch    st(1)
1000d2b1  fadd    qword ptr [0x1014e5d0]
1000d2b7  fxch    st(2)
1000d2b9  fadd    qword ptr [0x1014e5d0]
1000d2bf  fxch    st(1)
1000d2c1  fstp    qword ptr [0x1014e4b0]
1000d2c7  fstp    qword ptr [0x1014e500]
1000d2cd  mov     eax, dword ptr [0x1014e4b0]
1000d2d2  mov     ebp, dword ptr [0x1014e500]
1000d2d8  fstp    qword ptr [0x1014e4b0]
1000d2de  fxch    st(1)
1000d2e0  fadd    qword ptr [0x102bc948]
1000d2e6  fxch    st(1)
1000d2e8  fadd    qword ptr [0x102bc960]
1000d2ee  fxch    st(2)
1000d2f0  fadd    qword ptr [0x102bc940]
1000d2f6  fxch    st(2)
1000d2f8  and     eax, 0x7c007c00
1000d2fd  and     ebp, 0x1f001f
1000d303  mov     esi, dword ptr [0x1014e4b0]
1000d309  or      ebp, eax
1000d30b  add     ecx, ebx
1000d30d  and     esi, 0x3e003e0
1000d313  shr     ecx, 0x10
1000d316  or      ebp, esi
1000d318  xor     eax, 0
1000d31b  mov     esi, dword ptr [0x102bc968]
1000d321  rol     ebp, 0x10
1000d324  add     edx, dword ptr [0x102bc9b0]
1000d32a  mov     ax, word ptr [esi + ecx*2]
1000d32e  mov     ecx, dword ptr [0x102bc9d8]
1000d334  mov     esi, dword ptr [0x102bc9d8]
1000d33a  add     ecx, dword ptr [0x102bc958]
1000d340  shr     esi, 0x10
1000d343  mov     dword ptr [0x102bc9d8], ecx
1000d349  mov     ecx, dword ptr [0x10067a04]
1000d34f  cmp     si, word ptr [ecx + 8]
1000d353  jle     0x1000d360
1000d355  mov     dword ptr [edi + 8], ebp
1000d358  mov     word ptr [ecx + 8], si
1000d35c  mov     word ptr [ecx + 0xa], si
1000d360  mov     ecx, edx
1000d362  mov     esi, dword ptr [0x102bc968]
1000d368  add     ebx, dword ptr [0x102bc9a8]
1000d36e  and     ecx, dword ptr [0x1014e5a8]
1000d374  and     ebx, dword ptr [0x1014e4e8]
1000d37a  xor     eax, 0
1000d37d  add     ecx, ebx
1000d37f  shr     ecx, 0x10
1000d382  add     edx, dword ptr [0x102bc9b0]
1000d388  rol     eax, 0x10
1000d38b  mov     ax, word ptr [esi + ecx*2]
1000d38f  mov     ecx, edx
1000d391  xor     eax, 0
1000d394  and     ecx, dword ptr [0x1014e5a8]
1000d39a  mov     esi, eax
1000d39c  mov     ebp, eax
1000d39e  and     esi, 0x7c007c00
1000d3a4  and     ebp, 0x3e003e0
1000d3aa  mov     dword ptr [0x1014e588], esi
1000d3b0  mov     dword ptr [0x1014e510], ebp
1000d3b6  add     ebx, dword ptr [0x102bc9a8]
1000d3bc  fild    qword ptr [0x1014e588]
1000d3c2  mov     ebp, eax
1000d3c4  fmul    st(3)
1000d3c6  fild    qword ptr [0x1014e510]
1000d3cc  and     ebp, 0x1f001f
1000d3d2  and     ebx, dword ptr [0x1014e4e8]
1000d3d8  mov     dword ptr [0x1014e548], ebp
1000d3de  fmul    st(3)
1000d3e0  fild    dword ptr [0x1014e548]
1000d3e6  fmul    st(3)
1000d3e8  fxch    st(2)
1000d3ea  fadd    qword ptr [0x1014e5d0]
1000d3f0  fxch    st(1)
1000d3f2  fadd    qword ptr [0x1014e5d0]
1000d3f8  fxch    st(2)
1000d3fa  fadd    qword ptr [0x1014e5d0]
1000d400  fxch    st(1)
1000d402  fstp    qword ptr [0x1014e4b0]
1000d408  fstp    qword ptr [0x1014e500]
1000d40e  mov     eax, dword ptr [0x1014e4b0]
1000d413  mov     ebp, dword ptr [0x1014e500]
1000d419  fstp    qword ptr [0x1014e4b0]
1000d41f  fxch    st(1)
1000d421  fadd    qword ptr [0x102bc948]
1000d427  fxch    st(1)
1000d429  fadd    qword ptr [0x102bc960]
1000d42f  fxch    st(2)
1000d431  fadd    qword ptr [0x102bc940]
1000d437  fxch    st(2)
1000d439  and     eax, 0x7c007c00
1000d43e  and     ebp, 0x1f001f
1000d444  mov     esi, dword ptr [0x1014e4b0]
1000d44a  or      ebp, eax
1000d44c  add     ecx, ebx
1000d44e  and     esi, 0x3e003e0
1000d454  shr     ecx, 0x10
1000d457  or      ebp, esi
1000d459  xor     eax, 0
1000d45c  mov     esi, dword ptr [0x102bc968]
1000d462  rol     ebp, 0x10
1000d465  add     edx, dword ptr [0x102bc9b0]
1000d46b  mov     ax, word ptr [esi + ecx*2]
1000d46f  mov     ecx, dword ptr [0x102bc9d8]
1000d475  mov     esi, dword ptr [0x102bc9d8]
1000d47b  add     ecx, dword ptr [0x102bc958]
1000d481  shr     esi, 0x10
1000d484  mov     dword ptr [0x102bc9d8], ecx
1000d48a  mov     ecx, dword ptr [0x10067a04]
1000d490  cmp     si, word ptr [ecx + 0xc]
1000d494  jle     0x1000d4a1
1000d496  mov     dword ptr [edi + 0xc], ebp
1000d499  mov     word ptr [ecx + 0xc], si
1000d49d  mov     word ptr [ecx + 0xe], si
1000d4a1  mov     ecx, edx
1000d4a3  mov     esi, dword ptr [0x102bc968]
1000d4a9  add     ebx, dword ptr [0x102bc9a8]
1000d4af  and     ecx, dword ptr [0x1014e5a8]
1000d4b5  and     ebx, dword ptr [0x1014e4e8]
1000d4bb  xor     eax, 0
1000d4be  add     ecx, ebx
1000d4c0  shr     ecx, 0x10
1000d4c3  add     edx, dword ptr [0x102bc9b0]
1000d4c9  rol     eax, 0x10
1000d4cc  mov     ax, word ptr [esi + ecx*2]
1000d4d0  mov     ecx, edx
1000d4d2  xor     eax, 0
1000d4d5  and     ecx, dword ptr [0x1014e5a8]
1000d4db  mov     esi, eax
1000d4dd  mov     ebp, eax
1000d4df  and     esi, 0x7c007c00
1000d4e5  and     ebp, 0x3e003e0
1000d4eb  mov     dword ptr [0x1014e588], esi
1000d4f1  mov     dword ptr [0x1014e510], ebp
1000d4f7  add     ebx, dword ptr [0x102bc9a8]
1000d4fd  fild    qword ptr [0x1014e588]
1000d503  mov     ebp, eax
1000d505  fmul    st(3)
1000d507  fild    qword ptr [0x1014e510]
1000d50d  and     ebp, 0x1f001f
1000d513  and     ebx, dword ptr [0x1014e4e8]
1000d519  mov     dword ptr [0x1014e548], ebp
1000d51f  fmul    st(3)
1000d521  fild    dword ptr [0x1014e548]
1000d527  fmul    st(3)
1000d529  fxch    st(2)
1000d52b  fadd    qword ptr [0x1014e5d0]
1000d531  fxch    st(1)
1000d533  fadd    qword ptr [0x1014e5d0]
1000d539  fxch    st(2)
1000d53b  fadd    qword ptr [0x1014e5d0]
1000d541  fxch    st(1)
1000d543  fstp    qword ptr [0x1014e4b0]
1000d549  fstp    qword ptr [0x1014e500]
1000d54f  mov     eax, dword ptr [0x1014e4b0]
1000d554  mov     ebp, dword ptr [0x1014e500]
1000d55a  fstp    qword ptr [0x1014e4b0]
1000d560  fxch    st(1)
1000d562  fadd    qword ptr [0x102bc948]
1000d568  fxch    st(1)
1000d56a  fadd    qword ptr [0x102bc960]
1000d570  fxch    st(2)
1000d572  fadd    qword ptr [0x102bc940]
1000d578  fxch    st(2)
1000d57a  and     eax, 0x7c007c00
1000d57f  and     ebp, 0x1f001f
1000d585  mov     esi, dword ptr [0x1014e4b0]
1000d58b  or      ebp, eax
1000d58d  add     ecx, ebx
1000d58f  and     esi, 0x3e003e0
1000d595  shr     ecx, 0x10
1000d598  or      ebp, esi
1000d59a  xor     eax, 0
1000d59d  mov     esi, dword ptr [0x102bc968]
1000d5a3  rol     ebp, 0x10
1000d5a6  add     edx, dword ptr [0x102bc9b0]
1000d5ac  mov     ax, word ptr [esi + ecx*2]
1000d5b0  mov     ecx, dword ptr [0x102bc9d8]
1000d5b6  mov     esi, dword ptr [0x102bc9d8]
1000d5bc  add     ecx, dword ptr [0x102bc958]
1000d5c2  shr     esi, 0x10
1000d5c5  mov     dword ptr [0x102bc9d8], ecx
1000d5cb  mov     ecx, dword ptr [0x10067a04]
1000d5d1  cmp     si, word ptr [ecx + 0x10]
1000d5d5  jle     0x1000d5e2
1000d5d7  mov     dword ptr [edi + 0x10], ebp
1000d5da  mov     word ptr [ecx + 0x10], si
1000d5de  mov     word ptr [ecx + 0x12], si
1000d5e2  mov     ecx, edx
1000d5e4  mov     esi, dword ptr [0x102bc968]
1000d5ea  add     ebx, dword ptr [0x102bc9a8]
1000d5f0  and     ecx, dword ptr [0x1014e5a8]
1000d5f6  and     ebx, dword ptr [0x1014e4e8]
1000d5fc  xor     eax, 0
1000d5ff  add     ecx, ebx
1000d601  shr     ecx, 0x10
1000d604  add     edx, dword ptr [0x102bc9b0]
1000d60a  rol     eax, 0x10
1000d60d  mov     ax, word ptr [esi + ecx*2]
1000d611  mov     ecx, edx
1000d613  xor     eax, 0
1000d616  and     ecx, dword ptr [0x1014e5a8]
1000d61c  mov     esi, eax
1000d61e  mov     ebp, eax
1000d620  and     esi, 0x7c007c00
1000d626  and     ebp, 0x3e003e0
1000d62c  mov     dword ptr [0x1014e588], esi
1000d632  mov     dword ptr [0x1014e510], ebp
1000d638  add     ebx, dword ptr [0x102bc9a8]
1000d63e  fild    qword ptr [0x1014e588]
1000d644  mov     ebp, eax
1000d646  fmul    st(3)
1000d648  fild    qword ptr [0x1014e510]
1000d64e  and     ebp, 0x1f001f
1000d654  and     ebx, dword ptr [0x1014e4e8]
1000d65a  mov     dword ptr [0x1014e548], ebp
1000d660  fmul    st(3)
1000d662  fild    dword ptr [0x1014e548]
1000d668  fmul    st(3)
1000d66a  fxch    st(2)
1000d66c  fadd    qword ptr [0x1014e5d0]
1000d672  fxch    st(1)
1000d674  fadd    qword ptr [0x1014e5d0]
1000d67a  fxch    st(2)
1000d67c  fadd    qword ptr [0x1014e5d0]
1000d682  fxch    st(1)
1000d684  fstp    qword ptr [0x1014e4b0]
1000d68a  fstp    qword ptr [0x1014e500]
1000d690  mov     eax, dword ptr [0x1014e4b0]
1000d695  mov     ebp, dword ptr [0x1014e500]
1000d69b  fstp    qword ptr [0x1014e4b0]
1000d6a1  fxch    st(1)
1000d6a3  fadd    qword ptr [0x102bc948]
1000d6a9  fxch    st(1)
1000d6ab  fadd    qword ptr [0x102bc960]
1000d6b1  fxch    st(2)
1000d6b3  fadd    qword ptr [0x102bc940]
1000d6b9  fxch    st(2)
1000d6bb  and     eax, 0x7c007c00
1000d6c0  and     ebp, 0x1f001f
1000d6c6  mov     esi, dword ptr [0x1014e4b0]
1000d6cc  or      ebp, eax
1000d6ce  add     ecx, ebx
1000d6d0  and     esi, 0x3e003e0
1000d6d6  shr     ecx, 0x10
1000d6d9  or      ebp, esi
1000d6db  xor     eax, 0
1000d6de  mov     esi, dword ptr [0x102bc968]
1000d6e4  rol     ebp, 0x10
1000d6e7  add     edx, dword ptr [0x102bc9b0]
1000d6ed  mov     ax, word ptr [esi + ecx*2]
1000d6f1  mov     ecx, dword ptr [0x102bc9d8]
1000d6f7  mov     esi, dword ptr [0x102bc9d8]
1000d6fd  add     ecx, dword ptr [0x102bc958]
1000d703  shr     esi, 0x10
1000d706  mov     dword ptr [0x102bc9d8], ecx
1000d70c  mov     ecx, dword ptr [0x10067a04]
1000d712  cmp     si, word ptr [ecx + 0x14]
1000d716  jle     0x1000d723
1000d718  mov     dword ptr [edi + 0x14], ebp
1000d71b  mov     word ptr [ecx + 0x14], si
1000d71f  mov     word ptr [ecx + 0x16], si
1000d723  mov     ecx, edx
1000d725  mov     esi, dword ptr [0x102bc968]
1000d72b  add     ebx, dword ptr [0x102bc9a8]
1000d731  and     ecx, dword ptr [0x1014e5a8]
1000d737  and     ebx, dword ptr [0x1014e4e8]
1000d73d  xor     eax, 0
1000d740  add     ecx, ebx
1000d742  shr     ecx, 0x10
1000d745  add     edx, dword ptr [0x102bc9b0]
1000d74b  rol     eax, 0x10
1000d74e  mov     ax, word ptr [esi + ecx*2]
1000d752  mov     ecx, edx
1000d754  xor     eax, 0
1000d757  and     ecx, dword ptr [0x1014e5a8]
1000d75d  mov     esi, eax
1000d75f  mov     ebp, eax
1000d761  and     esi, 0x7c007c00
1000d767  and     ebp, 0x3e003e0
1000d76d  mov     dword ptr [0x1014e588], esi
1000d773  mov     dword ptr [0x1014e510], ebp
1000d779  add     ebx, dword ptr [0x102bc9a8]
1000d77f  fild    qword ptr [0x1014e588]
1000d785  mov     ebp, eax
1000d787  fmul    st(3)
1000d789  fild    qword ptr [0x1014e510]
1000d78f  and     ebp, 0x1f001f
1000d795  and     ebx, dword ptr [0x1014e4e8]
1000d79b  mov     dword ptr [0x1014e548], ebp
1000d7a1  fmul    st(3)
1000d7a3  fild    dword ptr [0x1014e548]
1000d7a9  fmul    st(3)
1000d7ab  fxch    st(2)
1000d7ad  fadd    qword ptr [0x1014e5d0]
1000d7b3  fxch    st(1)
1000d7b5  fadd    qword ptr [0x1014e5d0]
1000d7bb  fxch    st(2)
1000d7bd  fadd    qword ptr [0x1014e5d0]
1000d7c3  fxch    st(1)
1000d7c5  fstp    qword ptr [0x1014e4b0]
1000d7cb  fstp    qword ptr [0x1014e500]
1000d7d1  mov     eax, dword ptr [0x1014e4b0]
1000d7d6  mov     ebp, dword ptr [0x1014e500]
1000d7dc  fstp    qword ptr [0x1014e4b0]
1000d7e2  fxch    st(1)
1000d7e4  fadd    qword ptr [0x102bc948]
1000d7ea  fxch    st(1)
1000d7ec  fadd    qword ptr [0x102bc960]
1000d7f2  fxch    st(2)
1000d7f4  fadd    qword ptr [0x102bc940]
1000d7fa  fxch    st(2)
1000d7fc  and     eax, 0x7c007c00
1000d801  and     ebp, 0x1f001f
1000d807  mov     esi, dword ptr [0x1014e4b0]
1000d80d  or      ebp, eax
1000d80f  add     ecx, ebx
1000d811  and     esi, 0x3e003e0
1000d817  shr     ecx, 0x10
1000d81a  or      ebp, esi
1000d81c  xor     eax, 0
1000d81f  mov     esi, dword ptr [0x102bc968]
1000d825  rol     ebp, 0x10
1000d828  add     edx, dword ptr [0x102bc9b0]
1000d82e  mov     ax, word ptr [esi + ecx*2]
1000d832  mov     ecx, dword ptr [0x102bc9d8]
1000d838  mov     esi, dword ptr [0x102bc9d8]
1000d83e  add     ecx, dword ptr [0x102bc958]
1000d844  shr     esi, 0x10
1000d847  mov     dword ptr [0x102bc9d8], ecx
1000d84d  mov     ecx, dword ptr [0x10067a04]
1000d853  cmp     si, word ptr [ecx + 0x18]
1000d857  jle     0x1000d864
1000d859  mov     dword ptr [edi + 0x18], ebp
1000d85c  mov     word ptr [ecx + 0x18], si
1000d860  mov     word ptr [ecx + 0x1a], si
1000d864  mov     ecx, edx
1000d866  mov     esi, dword ptr [0x102bc968]
1000d86c  add     ebx, dword ptr [0x102bc9a8]
1000d872  and     ecx, dword ptr [0x1014e5a8]
1000d878  and     ebx, dword ptr [0x1014e4e8]
1000d87e  xor     eax, 0
1000d881  add     ecx, ebx
1000d883  shr     ecx, 0x10
1000d886  add     edx, dword ptr [0x102bc9b0]
1000d88c  rol     eax, 0x10
1000d88f  mov     ax, word ptr [esi + ecx*2]
1000d893  mov     ecx, edx
1000d895  xor     eax, 0
1000d898  and     ecx, dword ptr [0x1014e5a8]
1000d89e  mov     esi, eax
1000d8a0  mov     ebp, eax
1000d8a2  and     esi, 0x7c007c00
1000d8a8  and     ebp, 0x3e003e0
1000d8ae  mov     dword ptr [0x1014e588], esi
1000d8b4  mov     dword ptr [0x1014e510], ebp
1000d8ba  add     ebx, dword ptr [0x102bc9a8]
1000d8c0  fild    qword ptr [0x1014e588]
1000d8c6  mov     ebp, eax
1000d8c8  fmul    st(3)
1000d8ca  fild    qword ptr [0x1014e510]
1000d8d0  and     ebp, 0x1f001f
1000d8d6  and     ebx, dword ptr [0x1014e4e8]
1000d8dc  mov     dword ptr [0x1014e548], ebp
1000d8e2  fmul    st(3)
1000d8e4  fild    dword ptr [0x1014e548]
1000d8ea  fmul    st(3)
1000d8ec  fxch    st(2)
1000d8ee  fadd    qword ptr [0x1014e5d0]
1000d8f4  fxch    st(1)
1000d8f6  fadd    qword ptr [0x1014e5d0]
1000d8fc  fxch    st(2)
1000d8fe  fadd    qword ptr [0x1014e5d0]
1000d904  fxch    st(1)
1000d906  fstp    qword ptr [0x1014e4b0]
1000d90c  fstp    qword ptr [0x1014e500]
1000d912  mov     eax, dword ptr [0x1014e4b0]
1000d917  mov     ebp, dword ptr [0x1014e500]
1000d91d  fstp    qword ptr [0x1014e4b0]
1000d923  fadd    qword ptr [0x102bc960]
1000d929  fistp   dword ptr [0x102bc988]
1000d92f  fadd    qword ptr [0x102bc948]
1000d935  fistp   dword ptr [0x102bc99c]
1000d93b  fadd    qword ptr [0x102bc940]
1000d941  fistp   dword ptr [0x102bc9b8]
1000d947  and     eax, 0x7c007c00
1000d94c  and     ebp, 0x1f001f
1000d952  mov     esi, dword ptr [0x1014e4b0]
1000d958  or      ebp, eax
1000d95a  fstp    dword ptr [0x1014e4b0]
1000d960  fstp    dword ptr [0x1014e500]
1000d966  fstp    dword ptr [0x1014e4b0]
1000d96c  and     esi, 0x3e003e0
1000d972  fld     dword ptr [0x102bc9d0]
1000d978  fld     dword ptr [0x102bc9d4]
1000d97e  or      ebp, esi
1000d980  fld     dword ptr [0x102bc9c8]
1000d986  fld     dword ptr [0x102bc9cc]
1000d98c  rol     ebp, 0x10
1000d98f  fld     dword ptr [0x102bc9c0]
1000d995  fld     dword ptr [0x102bc9c4]
1000d99b  mov     ecx, dword ptr [0x102bc9d8]
1000d9a1  mov     esi, dword ptr [0x102bc9d8]
1000d9a7  add     ecx, dword ptr [0x102bc958]
1000d9ad  shr     esi, 0x10
1000d9b0  mov     dword ptr [0x102bc9d8], ecx
1000d9b6  mov     ecx, dword ptr [0x10067a04]
1000d9bc  cmp     si, word ptr [ecx + 0x1c]
1000d9c0  jle     0x1000d9cd
1000d9c2  mov     dword ptr [edi + 0x1c], ebp
1000d9c5  mov     word ptr [ecx + 0x1c], si
1000d9c9  mov     word ptr [ecx + 0x1e], si
1000d9cd  pop     ebp
1000d9ce  fld     st(0)
1000d9d0  fmul    st(4)
1000d9d2  fxch    st(1)
1000d9d4  fmul    st(2)
1000d9d6  add     edi, 0x20
1000d9d9  add     dword ptr [0x10067a04], 0x20
1000d9e0  dec     dword ptr [0x102bc994]
1000d9e6  jne     0x1000cdcc
1000d9ec  mov     esi, dword ptr [0x102bc968]
1000d9f2  cmp     dword ptr [0x102bc998], 0
1000d9f9  je      0x1000dd25
1000d9ff  fstp    dword ptr [0x102bc9dc]
1000da05  fld     st(4)
1000da07  fmul    dword ptr [0x1014e5c4]
1000da0d  fld     st(5)
1000da0f  fadd    qword ptr [0x102bc980]
1000da15  fxch    st(1)
1000da17  fadd    qword ptr [0x102bc980]
1000da1d  fxch    st(1)
1000da1f  fstp    qword ptr [0x1014e4b0]
1000da25  fstp    qword ptr [0x1014e500]
1000da2b  mov     ebx, dword ptr [0x1014e4b0]
1000da31  mov     eax, dword ptr [0x1014e500]
1000da36  fld     st(5)
1000da38  fmul    dword ptr [0x1014e5b8]
1000da3e  add     ebx, dword ptr [0x1014e59c]
1000da44  add     eax, dword ptr [0x1014e4ec]
1000da4a  mov     dword ptr [0x10067968], ebx
1000da50  mov     dword ptr [0x102bc9a4], eax
1000da55  fld     st(6)
1000da57  fadd    qword ptr [0x102bc980]
1000da5d  fxch    st(1)
1000da5f  fadd    qword ptr [0x102bc980]
1000da65  fxch    st(1)
1000da67  fstp    qword ptr [0x1014e4b0]
1000da6d  fstp    qword ptr [0x1014e500]
1000da73  mov     ebx, dword ptr [0x1014e4b0]
1000da79  mov     eax, dword ptr [0x1014e500]
1000da7e  fld     dword ptr [0x102bc9dc]
1000da84  add     ebx, dword ptr [0x1014e4a8]
1000da8a  add     eax, dword ptr [0x1014e560]
1000da90  mov     dword ptr [0x1006796c], ebx
1000da96  mov     dword ptr [0x102bc9bc], eax
1000da9b  dec     dword ptr [0x102bc998]
1000daa1  je      0x1000db61
1000daa7  fstp    dword ptr [0x102bc9dc]
1000daad  fstp    dword ptr [0x102bc9dc]
1000dab3  fstp    dword ptr [0x102bc9dc]
1000dab9  fstp    dword ptr [0x102bc9dc]
1000dabf  fstp    dword ptr [0x102bc9dc]
1000dac5  fild    dword ptr [ebp + 0x10]
1000dac8  fild    dword ptr [ebp + 0xc]
1000dacb  fld     dword ptr [0x1014e534]
1000dad1  fld     dword ptr [0x1014e530]
1000dad7  fmul    st(2)
1000dad9  fld     dword ptr [0x1014e590]
1000dadf  fld     dword ptr [0x1014e598]
1000dae5  fxch    st(3)
1000dae7  fmul    st(5)
1000dae9  fxch    st(2)
1000daeb  fadd    dword ptr [0x1014e584]
1000daf1  fxch    st(3)
1000daf3  fmul    st(4)
1000daf5  fxch    st(2)
1000daf7  faddp   st(3)
1000daf9  fmul    st(4)
1000dafb  fxch    st(1)
1000dafd  fadd    dword ptr [0x1014e570]
1000db03  fld     dword ptr [0x1014e53c]
1000db09  fmulp   st(4)
1000db0b  faddp   st(1)
1000db0d  fld     dword ptr [0x1014e540]
1000db13  fmulp   st(4)
1000db15  fxch    st(2)
1000db17  fadd    dword ptr [0x1014e518]
1000db1d  faddp   st(3)
1000db1f  fld1    
1000db21  fdiv    st(3)
1000db23  fld     st(0)
1000db25  fmul    st(3)
1000db27  fxch    st(1)
1000db29  fmul    st(2)
1000db2b  fsubr   st(5), st(0)
1000db2d  fxch    st(1)
1000db2f  fsubr   st(6), st(0)
1000db31  fxch    st(6)
1000db33  fidiv   dword ptr [0x102bc998]
1000db39  fadd    qword ptr [0x102bc980]
1000db3f  fxch    st(5)
1000db41  fidiv   dword ptr [0x102bc998]
1000db47  fadd    qword ptr [0x102bc980]
1000db4d  fxch    st(5)
1000db4f  fstp    qword ptr [0x102bc9b0]
1000db55  fxch    st(4)
1000db57  fstp    qword ptr [0x102bc9a8]
1000db5d  fld     st(1)
1000db5f  fld     st(2)
1000db61  mov     ebx, dword ptr [0x102bc9a4]
1000db67  cmp     ebx, dword ptr [0x1014e4bc]
1000db6d  jle     0x1000db7d
1000db6f  mov     ecx, dword ptr [0x1014e4bc]
1000db75  mov     dword ptr [0x102bc9a4], ecx
1000db7b  jmp     0x1000db8c
1000db7d  cmp     ebx, 0
1000db80  jge     0x1000db8c
1000db82  mov     dword ptr [0x102bc9a4], 0
1000db8c  mov     eax, dword ptr [0x102bc9bc]
1000db91  cmp     eax, dword ptr [0x1014e4c0]
1000db97  jle     0x1000dba7
1000db99  mov     ecx, dword ptr [0x1014e4c0]
1000db9f  mov     dword ptr [0x102bc9bc], ecx
1000dba5  jmp     0x1000dbb6
1000dba7  cmp     eax, 0
1000dbaa  jge     0x1000dbb6
1000dbac  mov     dword ptr [0x102bc9bc], 0
1000dbb6  fstp    dword ptr [0x102bc9c4]
1000dbbc  fstp    dword ptr [0x102bc9c0]
1000dbc2  fstp    dword ptr [0x102bc9cc]
1000dbc8  fstp    dword ptr [0x102bc9c8]
1000dbce  fstp    dword ptr [0x102bc9d4]
1000dbd4  fstp    dword ptr [0x102bc9d0]
1000dbda  mov     ebx, dword ptr [0x10067968]
1000dbe0  mov     edx, dword ptr [0x1006796c]
1000dbe6  fild    dword ptr [0x102bc9b8]
1000dbec  fild    dword ptr [0x102bc99c]
1000dbf2  fild    dword ptr [0x102bc988]
1000dbf8  mov     ecx, dword ptr [0x1014e5b4]
1000dbfe  add     edx, dword ptr [0x1014e550]
1000dc04  add     ebx, dword ptr [0x1014e4dc]
1000dc0a  mov     eax, dword ptr [0x102bc9b0]
1000dc0f  shl     eax, cl
1000dc11  mov     esi, dword ptr [0x102bc968]
1000dc17  shl     edx, cl
1000dc19  mov     dword ptr [0x102bc9b0], eax
1000dc1e  mov     eax, dword ptr [0x102bc958]
1000dc23  mov     ecx, dword ptr [0x102bc9d8]
1000dc29  sar     eax, 1
1000dc2b  push    ebp
1000dc2c  mov     dword ptr [0x102bc958], eax
1000dc31  mov     eax, edx
1000dc33  and     ebx, dword ptr [0x1014e4e8]
1000dc39  and     eax, dword ptr [0x1014e5a8]
1000dc3f  add     eax, ebx
1000dc41  add     ebx, dword ptr [0x102bc9a8]
1000dc47  shr     eax, 0x10
1000dc4a  add     edi, 2
1000dc4d  mov     ax, word ptr [esi + eax*2]
1000dc51  add     edx, dword ptr [0x102bc9b0]
1000dc57  xor     eax, 0
1000dc5a  mov     esi, eax
1000dc5c  mov     ebp, eax
1000dc5e  and     esi, 0x7c007c00
1000dc64  and     ebp, 0x3e003e0
1000dc6a  mov     dword ptr [0x1014e588], esi
1000dc70  mov     dword ptr [0x1014e510], ebp
1000dc76  fild    qword ptr [0x1014e588]
1000dc7c  mov     ebp, eax
1000dc7e  fmul    st(3)
1000dc80  fild    qword ptr [0x1014e510]
1000dc86  and     ebp, 0x1f001f
1000dc8c  mov     dword ptr [0x1014e548], ebp
1000dc92  fmul    st(3)
1000dc94  fild    dword ptr [0x1014e548]
1000dc9a  fmul    st(3)
1000dc9c  fxch    st(2)
1000dc9e  fadd    qword ptr [0x1014e5d0]
1000dca4  fxch    st(1)
1000dca6  fadd    qword ptr [0x1014e5d0]
1000dcac  fxch    st(2)
1000dcae  fadd    qword ptr [0x1014e5d0]
1000dcb4  fxch    st(1)
1000dcb6  fstp    qword ptr [0x1014e4b0]
1000dcbc  fstp    qword ptr [0x1014e500]
1000dcc2  mov     eax, dword ptr [0x1014e4b0]
1000dcc7  mov     ebp, dword ptr [0x1014e500]
1000dccd  fstp    qword ptr [0x1014e4b0]
1000dcd3  and     eax, 0x7c007c00
1000dcd8  and     ebp, 0x1f001f
1000dcde  mov     esi, dword ptr [0x1014e4b0]
1000dce4  or      ebp, eax
1000dce6  and     esi, 0x3e003e0
1000dcec  mov     eax, ecx
1000dcee  or      ebp, esi
1000dcf0  shr     eax, 0x10
1000dcf3  mov     esi, dword ptr [0x10067a04]
1000dcf9  cmp     ax, word ptr [esi]
1000dcfc  jle     0x1000dd05
1000dcfe  mov     word ptr [edi - 2], bp
1000dd02  mov     word ptr [esi], ax
1000dd05  add     ecx, dword ptr [0x102bc958]
1000dd0b  mov     esi, dword ptr [0x102bc968]
1000dd11  add     dword ptr [0x10067a04], 2
1000dd18  dec     dword ptr [0x102bc998]
1000dd1e  jge     0x1000dc31
1000dd24  pop     ebp
1000dd25  ffree   st(0)
1000dd27  ffree   st(1)
1000dd29  ffree   st(2)
1000dd2b  ffree   st(3)
1000dd2d  ffree   st(4)
1000dd2f  ffree   st(5)
1000dd31  ffree   st(6)
1000dd33  pop     edi
1000dd34  pop     esi
1000dd35  pop     ecx
1000dd36  pop     ebx
1000dd37  pop     edi
1000dd38  pop     esi
1000dd39  pop     ebx
1000dd3a  pop     ebp
1000dd3b  ret     

; ---- sub_1000dd40  0x1000dd40, 4280 bytes
1000dd40  push    ebp
1000dd41  mov     ebp, esp
1000dd43  mov     eax, dword ptr [ebp + 0x14]
1000dd46  mov     ecx, dword ptr [ebp + 0x18]
1000dd49  mov     edx, dword ptr [ebp + 0x1c]
1000dd4c  mov     dword ptr [0x102bc9b8], eax
1000dd51  mov     eax, dword ptr [0x1014e54c]
1000dd56  push    ebx
1000dd57  push    esi
1000dd58  push    edi
1000dd59  mov     dword ptr [0x102bc99c], ecx
1000dd5f  mov     dword ptr [0x102bc988], edx
1000dd65  mov     dword ptr [0x1014e5d8], eax
1000dd6a  push    ebx
1000dd6b  push    ecx
1000dd6c  push    esi
1000dd6d  push    edi
1000dd6e  mov     eax, dword ptr [ebp + 8]
1000dd71  mov     ecx, dword ptr [ebp + 0xc]
1000dd74  sub     ecx, eax
1000dd76  jle     0x1000edef
1000dd7c  mov     edi, dword ptr [0x1014e508]
1000dd82  mov     dword ptr [0x102bc968], edi
1000dd88  fild    dword ptr [ebp + 0x10]
1000dd8b  mov     dword ptr [0x1014e4fc], ecx
1000dd91  fild    dword ptr [ebp + 8]
1000dd94  fild    dword ptr [0x1014e4fc]
1000dd9a  fld1    
1000dd9c  fdivrp  st(1)
1000dd9e  mov     esi, dword ptr [ebp + 8]
1000dda1  mov     edi, dword ptr [0x1014e5d8]
1000dda7  shl     esi, 1
1000dda9  mov     eax, ecx
1000ddab  add     edi, esi
1000ddad  add     dword ptr [0x10067a04], esi
1000ddb3  mov     eax, ecx
1000ddb5  shr     ecx, 4
1000ddb8  and     eax, 0xf
1000ddbb  jne     0x1000ddc3
1000ddbd  dec     ecx
1000ddbe  mov     eax, 0x10
1000ddc3  mov     dword ptr [0x102bc994], ecx
1000ddc9  mov     dword ptr [0x102bc998], eax
1000ddce  fild    dword ptr [ebp + 0x20]
1000ddd1  fisub   dword ptr [ebp + 0x14]
1000ddd4  fild    dword ptr [ebp + 0x24]
1000ddd7  fisub   dword ptr [ebp + 0x18]
1000ddda  fild    dword ptr [ebp + 0x28]
1000dddd  fisub   dword ptr [ebp + 0x1c]
1000dde0  fxch    st(2)
1000dde2  fmul    st(3)
1000dde4  fxch    st(1)
1000dde6  fmul    st(3)
1000dde8  fxch    st(2)
1000ddea  fmul    st(3)
1000ddec  frndint 
1000ddee  fstp    qword ptr [0x102bc960]
1000ddf4  frndint 
1000ddf6  fstp    qword ptr [0x102bc940]
1000ddfc  frndint 
1000ddfe  fstp    qword ptr [0x102bc948]
1000de04  fstp    qword ptr [0x102bc9c4]
1000de0a  fld     dword ptr [0x1014e534]
1000de10  fld     dword ptr [0x1014e530]
1000de16  fmul    st(2)
1000de18  fld     dword ptr [0x1014e590]
1000de1e  fld     dword ptr [0x1014e598]
1000de24  fxch    st(3)
1000de26  fmul    st(5)
1000de28  fxch    st(2)
1000de2a  fadd    dword ptr [0x1014e584]
1000de30  fxch    st(3)
1000de32  fmul    st(4)
1000de34  fxch    st(2)
1000de36  faddp   st(3)
1000de38  fmul    st(4)
1000de3a  fxch    st(1)
1000de3c  fadd    dword ptr [0x1014e570]
1000de42  fld     dword ptr [0x1014e53c]
1000de48  fld     dword ptr [0x1014e53c]
1000de4e  fmul    dword ptr [0x1002e15c]
1000de54  fmul    dword ptr [0x1002a224]
1000de5a  fistp   dword ptr [0x102bc958]
1000de60  fmulp   st(4)
1000de62  faddp   st(1)
1000de64  fld     dword ptr [0x1014e540]
1000de6a  fmulp   st(4)
1000de6c  fxch    st(2)
1000de6e  fadd    dword ptr [0x1014e518]
1000de74  faddp   st(3)
1000de76  fld1    
1000de78  fdiv    st(3)
1000de7a  fld     st(0)
1000de7c  fmul    st(3)
1000de7e  fxch    st(4)
1000de80  fld     st(0)
1000de82  fmul    dword ptr [0x1002e15c]
1000de88  fistp   dword ptr [0x102bc9d8]
1000de8e  fadd    dword ptr [0x1014e4a4]
1000de94  fxch    st(1)
1000de96  fmul    st(2)
1000de98  fxch    st(3)
1000de9a  fadd    dword ptr [0x1014e578]
1000dea0  fxch    st(2)
1000dea2  fadd    dword ptr [0x1014e4cc]
1000dea8  fld1    
1000deaa  fdiv    st(2)
1000deac  fld     st(0)
1000deae  fmul    st(4)
1000deb0  fxch    st(1)
1000deb2  fmul    st(2)
1000deb4  test    ecx, ecx
1000deb6  je      0x1000eaad
1000debc  fstp    dword ptr [0x102bc9dc]
1000dec2  fld     st(4)
1000dec4  fmul    dword ptr [0x1014e5c4]
1000deca  fld     st(5)
1000decc  fadd    qword ptr [0x102bc980]
1000ded2  fxch    st(1)
1000ded4  fadd    qword ptr [0x102bc980]
1000deda  fxch    st(1)
1000dedc  fstp    qword ptr [0x1014e4b0]
1000dee2  fstp    qword ptr [0x1014e500]
1000dee8  mov     ebx, dword ptr [0x1014e4b0]
1000deee  mov     eax, dword ptr [0x1014e500]
1000def3  fld     st(5)
1000def5  fmul    dword ptr [0x1014e5b8]
1000defb  add     ebx, dword ptr [0x1014e59c]
1000df01  add     eax, dword ptr [0x1014e4ec]
1000df07  mov     dword ptr [0x10067968], ebx
1000df0d  mov     dword ptr [0x102bc9a4], eax
1000df12  fld     st(6)
1000df14  fadd    qword ptr [0x102bc980]
1000df1a  fxch    st(1)
1000df1c  fadd    qword ptr [0x102bc980]
1000df22  fxch    st(1)
1000df24  fstp    qword ptr [0x1014e4b0]
1000df2a  fstp    qword ptr [0x1014e500]
1000df30  fsubr   st(5), st(0)
1000df32  mov     ebx, dword ptr [0x1014e4b0]
1000df38  mov     eax, dword ptr [0x1014e500]
1000df3d  fld     dword ptr [0x102bc9dc]
1000df43  add     ebx, dword ptr [0x1014e4a8]
1000df49  add     eax, dword ptr [0x1014e560]
1000df4f  mov     dword ptr [0x1006796c], ebx
1000df55  mov     dword ptr [0x102bc9bc], eax
1000df5a  fsubr   st(5), st(0)
1000df5c  fxch    st(6)
1000df5e  fadd    qword ptr [0x102bc950]
1000df64  fxch    st(5)
1000df66  fadd    qword ptr [0x102bc950]
1000df6c  fxch    st(5)
1000df6e  fstp    qword ptr [0x102bc9b0]
1000df74  fxch    st(5)
1000df76  fxch    st(4)
1000df78  fstp    qword ptr [0x102bc9a8]
1000df7e  fadd    dword ptr [0x1014e4cc]
1000df84  fxch    st(1)
1000df86  fadd    dword ptr [0x1014e4a4]
1000df8c  fxch    st(2)
1000df8e  fadd    dword ptr [0x1014e578]
1000df94  fxch    st(2)
1000df96  fxch    st(1)
1000df98  fld1    
1000df9a  fdiv    st(2)
1000df9c  mov     ebx, dword ptr [0x102bc9a4]
1000dfa2  cmp     ebx, dword ptr [0x1014e4bc]
1000dfa8  jle     0x1000dfb8
1000dfaa  mov     ecx, dword ptr [0x1014e4bc]
1000dfb0  mov     dword ptr [0x102bc9a4], ecx
1000dfb6  jmp     0x1000dfc7
1000dfb8  cmp     ebx, 0
1000dfbb  jge     0x1000dfc7
1000dfbd  mov     dword ptr [0x102bc9a4], 0
1000dfc7  mov     eax, dword ptr [0x102bc9bc]
1000dfcc  cmp     eax, dword ptr [0x1014e4c0]
1000dfd2  jle     0x1000dfe2
1000dfd4  mov     ecx, dword ptr [0x1014e4c0]
1000dfda  mov     dword ptr [0x102bc9bc], ecx
1000dfe0  jmp     0x1000dff1
1000dfe2  cmp     eax, 0
1000dfe5  jge     0x1000dff1
1000dfe7  mov     dword ptr [0x102bc9bc], 0
1000dff1  fstp    dword ptr [0x102bc9c4]
1000dff7  fstp    dword ptr [0x102bc9c0]
1000dffd  fstp    dword ptr [0x102bc9cc]
1000e003  fstp    dword ptr [0x102bc9c8]
1000e009  fstp    dword ptr [0x102bc9d4]
1000e00f  fstp    dword ptr [0x102bc9d0]
1000e015  fild    dword ptr [0x102bc9b8]
1000e01b  fild    dword ptr [0x102bc99c]
1000e021  fild    dword ptr [0x102bc988]
1000e027  mov     ebx, dword ptr [0x10067968]
1000e02d  mov     eax, dword ptr [0x1006796c]
1000e032  add     ebx, dword ptr [0x1014e4dc]
1000e038  add     eax, dword ptr [0x1014e550]
1000e03e  mov     ecx, dword ptr [0x1014e5b4]
1000e044  mov     dword ptr [0x1014e4b0], ebx
1000e04a  shl     eax, cl
1000e04c  push    ebp
1000e04d  mov     dword ptr [0x1014e500], eax
1000e052  mov     ebp, dword ptr [0x102bc9b0]
1000e058  and     eax, dword ptr [0x1014e5a8]
1000e05e  and     ebx, dword ptr [0x1014e4e8]
1000e064  shl     ebp, cl
1000e066  add     eax, ebx
1000e068  mov     edx, dword ptr [0x1014e500]
1000e06e  mov     esi, dword ptr [0x102bc968]
1000e074  shr     eax, 0x10
1000e077  mov     dword ptr [0x102bc9b0], ebp
1000e07d  mov     ebx, dword ptr [0x1014e4b0]
1000e083  mov     ax, word ptr [esi + eax*2]
1000e087  add     edx, dword ptr [0x102bc9b0]
1000e08d  xor     eax, 0
1000e090  mov     ecx, edx
1000e092  add     ebx, dword ptr [0x102bc9a8]
1000e098  and     ecx, dword ptr [0x1014e5a8]
1000e09e  rol     eax, 0x10
1000e0a1  and     ebx, dword ptr [0x1014e4e8]
1000e0a7  xor     eax, 0
1000e0aa  add     ecx, ebx
1000e0ac  add     edx, dword ptr [0x102bc9b0]
1000e0b2  mov     esi, dword ptr [0x102bc968]
1000e0b8  shr     ecx, 0x10
1000e0bb  add     ebx, dword ptr [0x102bc9a8]
1000e0c1  mov     ax, word ptr [esi + ecx*2]
1000e0c5  mov     ecx, edx
1000e0c7  xor     eax, 0
1000e0ca  and     ecx, dword ptr [0x1014e5a8]
1000e0d0  mov     esi, eax
1000e0d2  mov     ebp, eax
1000e0d4  and     esi, 0x7c007c00
1000e0da  and     ebp, 0x3e003e0
1000e0e0  mov     dword ptr [0x1014e588], esi
1000e0e6  mov     dword ptr [0x1014e510], ebp
1000e0ec  fild    qword ptr [0x1014e588]
1000e0f2  mov     ebp, eax
1000e0f4  fmul    st(3)
1000e0f6  fild    qword ptr [0x1014e510]
1000e0fc  and     ebp, 0x1f001f
1000e102  and     ebx, dword ptr [0x1014e4e8]
1000e108  mov     dword ptr [0x1014e548], ebp
1000e10e  fmul    st(3)
1000e110  fild    dword ptr [0x1014e548]
1000e116  fmul    st(3)
1000e118  fxch    st(2)
1000e11a  fadd    qword ptr [0x1014e5d0]
1000e120  fxch    st(1)
1000e122  fadd    qword ptr [0x1014e5d0]
1000e128  fxch    st(2)
1000e12a  fadd    qword ptr [0x1014e5d0]
1000e130  fxch    st(1)
1000e132  fstp    qword ptr [0x1014e4b0]
1000e138  fstp    qword ptr [0x1014e500]
1000e13e  mov     eax, dword ptr [0x1014e4b0]
1000e143  mov     ebp, dword ptr [0x1014e500]
1000e149  fstp    qword ptr [0x1014e4b0]
1000e14f  fxch    st(1)
1000e151  fadd    qword ptr [0x102bc948]
1000e157  fxch    st(1)
1000e159  fadd    qword ptr [0x102bc960]
1000e15f  fxch    st(2)
1000e161  fadd    qword ptr [0x102bc940]
1000e167  fxch    st(2)
1000e169  and     eax, 0x7c007c00
1000e16e  and     ebp, 0x1f001f
1000e174  mov     esi, dword ptr [0x1014e4b0]
1000e17a  or      ebp, eax
1000e17c  add     ecx, ebx
1000e17e  and     esi, 0x3e003e0
1000e184  shr     ecx, 0x10
1000e187  or      ebp, esi
1000e189  xor     eax, 0
1000e18c  mov     esi, dword ptr [0x102bc968]
1000e192  rol     ebp, 0x10
1000e195  add     edx, dword ptr [0x102bc9b0]
1000e19b  mov     ax, word ptr [esi + ecx*2]
1000e19f  mov     ecx, dword ptr [0x102bc9d8]
1000e1a5  mov     esi, dword ptr [0x102bc9d8]
1000e1ab  add     ecx, dword ptr [0x102bc958]
1000e1b1  shr     esi, 0x10
1000e1b4  mov     dword ptr [0x102bc9d8], ecx
1000e1ba  mov     ecx, dword ptr [0x10067a04]
1000e1c0  mov     dword ptr [edi], ebp
1000e1c2  mov     word ptr [ecx], si
1000e1c5  mov     word ptr [ecx + 2], si
1000e1c9  mov     ecx, edx
1000e1cb  mov     esi, dword ptr [0x102bc968]
1000e1d1  add     ebx, dword ptr [0x102bc9a8]
1000e1d7  and     ecx, dword ptr [0x1014e5a8]
1000e1dd  and     ebx, dword ptr [0x1014e4e8]
1000e1e3  xor     eax, 0
1000e1e6  add     ecx, ebx
1000e1e8  rol     eax, 0x10
1000e1eb  add     edx, dword ptr [0x102bc9b0]
1000e1f1  shr     ecx, 0x10
1000e1f4  add     ebx, dword ptr [0x102bc9a8]
1000e1fa  mov     ax, word ptr [esi + ecx*2]
1000e1fe  mov     ecx, edx
1000e200  xor     eax, 0
1000e203  and     ecx, dword ptr [0x1014e5a8]
1000e209  mov     esi, eax
1000e20b  mov     ebp, eax
1000e20d  and     esi, 0x7c007c00
1000e213  and     ebp, 0x3e003e0
1000e219  mov     dword ptr [0x1014e588], esi
1000e21f  mov     dword ptr [0x1014e510], ebp
1000e225  fild    qword ptr [0x1014e588]
1000e22b  mov     ebp, eax
1000e22d  fmul    st(3)
1000e22f  fild    qword ptr [0x1014e510]
1000e235  and     ebp, 0x1f001f
1000e23b  and     ebx, dword ptr [0x1014e4e8]
1000e241  mov     dword ptr [0x1014e548], ebp
1000e247  fmul    st(3)
1000e249  fild    dword ptr [0x1014e548]
1000e24f  fmul    st(3)
1000e251  fxch    st(2)
1000e253  fadd    qword ptr [0x1014e5d0]
1000e259  fxch    st(1)
1000e25b  fadd    qword ptr [0x1014e5d0]
1000e261  fxch    st(2)
1000e263  fadd    qword ptr [0x1014e5d0]
1000e269  fxch    st(1)
1000e26b  fstp    qword ptr [0x1014e4b0]
1000e271  fstp    qword ptr [0x1014e500]
1000e277  mov     eax, dword ptr [0x1014e4b0]
1000e27c  mov     ebp, dword ptr [0x1014e500]
1000e282  fstp    qword ptr [0x1014e4b0]
1000e288  fxch    st(1)
1000e28a  fadd    qword ptr [0x102bc948]
1000e290  fxch    st(1)
1000e292  fadd    qword ptr [0x102bc960]
1000e298  fxch    st(2)
1000e29a  fadd    qword ptr [0x102bc940]
1000e2a0  fxch    st(2)
1000e2a2  and     eax, 0x7c007c00
1000e2a7  and     ebp, 0x1f001f
1000e2ad  mov     esi, dword ptr [0x1014e4b0]
1000e2b3  or      ebp, eax
1000e2b5  add     ecx, ebx
1000e2b7  and     esi, 0x3e003e0
1000e2bd  shr     ecx, 0x10
1000e2c0  or      ebp, esi
1000e2c2  xor     eax, 0
1000e2c5  mov     esi, dword ptr [0x102bc968]
1000e2cb  rol     ebp, 0x10
1000e2ce  add     edx, dword ptr [0x102bc9b0]
1000e2d4  mov     ax, word ptr [esi + ecx*2]
1000e2d8  mov     ecx, dword ptr [0x102bc9d8]
1000e2de  mov     esi, dword ptr [0x102bc9d8]
1000e2e4  add     ecx, dword ptr [0x102bc958]
1000e2ea  shr     esi, 0x10
1000e2ed  mov     dword ptr [0x102bc9d8], ecx
1000e2f3  mov     ecx, dword ptr [0x10067a04]
1000e2f9  mov     dword ptr [edi + 4], ebp
1000e2fc  mov     word ptr [ecx + 4], si
1000e300  mov     word ptr [ecx + 6], si
1000e304  mov     ecx, edx
1000e306  mov     esi, dword ptr [0x102bc968]
1000e30c  add     ebx, dword ptr [0x102bc9a8]
1000e312  and     ecx, dword ptr [0x1014e5a8]
1000e318  and     ebx, dword ptr [0x1014e4e8]
1000e31e  xor     eax, 0
1000e321  add     ecx, ebx
1000e323  rol     eax, 0x10
1000e326  add     edx, dword ptr [0x102bc9b0]
1000e32c  shr     ecx, 0x10
1000e32f  add     ebx, dword ptr [0x102bc9a8]
1000e335  mov     ax, word ptr [esi + ecx*2]
1000e339  mov     ecx, edx
1000e33b  xor     eax, 0
1000e33e  and     ecx, dword ptr [0x1014e5a8]
1000e344  mov     esi, eax
1000e346  mov     ebp, eax
1000e348  and     esi, 0x7c007c00
1000e34e  and     ebp, 0x3e003e0
1000e354  mov     dword ptr [0x1014e588], esi
1000e35a  mov     dword ptr [0x1014e510], ebp
1000e360  fild    qword ptr [0x1014e588]
1000e366  mov     ebp, eax
1000e368  fmul    st(3)
1000e36a  fild    qword ptr [0x1014e510]
1000e370  and     ebp, 0x1f001f
1000e376  and     ebx, dword ptr [0x1014e4e8]
1000e37c  mov     dword ptr [0x1014e548], ebp
1000e382  fmul    st(3)
1000e384  fild    dword ptr [0x1014e548]
1000e38a  fmul    st(3)
1000e38c  fxch    st(2)
1000e38e  fadd    qword ptr [0x1014e5d0]
1000e394  fxch    st(1)
1000e396  fadd    qword ptr [0x1014e5d0]
1000e39c  fxch    st(2)
1000e39e  fadd    qword ptr [0x1014e5d0]
1000e3a4  fxch    st(1)
1000e3a6  fstp    qword ptr [0x1014e4b0]
1000e3ac  fstp    qword ptr [0x1014e500]
1000e3b2  mov     eax, dword ptr [0x1014e4b0]
1000e3b7  mov     ebp, dword ptr [0x1014e500]
1000e3bd  fstp    qword ptr [0x1014e4b0]
1000e3c3  fxch    st(1)
1000e3c5  fadd    qword ptr [0x102bc948]
1000e3cb  fxch    st(1)
1000e3cd  fadd    qword ptr [0x102bc960]
1000e3d3  fxch    st(2)
1000e3d5  fadd    qword ptr [0x102bc940]
1000e3db  fxch    st(2)
1000e3dd  and     eax, 0x7c007c00
1000e3e2  and     ebp, 0x1f001f
1000e3e8  mov     esi, dword ptr [0x1014e4b0]
1000e3ee  or      ebp, eax
1000e3f0  add     ecx, ebx
1000e3f2  and     esi, 0x3e003e0
1000e3f8  shr     ecx, 0x10
1000e3fb  or      ebp, esi
1000e3fd  xor     eax, 0
1000e400  mov     esi, dword ptr [0x102bc968]
1000e406  rol     ebp, 0x10
1000e409  add     edx, dword ptr [0x102bc9b0]
1000e40f  mov     ax, word ptr [esi + ecx*2]
1000e413  mov     ecx, dword ptr [0x102bc9d8]
1000e419  mov     esi, dword ptr [0x102bc9d8]
1000e41f  add     ecx, dword ptr [0x102bc958]
1000e425  shr     esi, 0x10
1000e428  mov     dword ptr [0x102bc9d8], ecx
1000e42e  mov     ecx, dword ptr [0x10067a04]
1000e434  mov     dword ptr [edi + 8], ebp
1000e437  mov     word ptr [ecx + 8], si
1000e43b  mov     word ptr [ecx + 0xa], si
1000e43f  mov     ecx, edx
1000e441  mov     esi, dword ptr [0x102bc968]
1000e447  add     ebx, dword ptr [0x102bc9a8]
1000e44d  and     ecx, dword ptr [0x1014e5a8]
1000e453  and     ebx, dword ptr [0x1014e4e8]
1000e459  xor     eax, 0
1000e45c  add     ecx, ebx
1000e45e  shr     ecx, 0x10
1000e461  add     edx, dword ptr [0x102bc9b0]
1000e467  rol     eax, 0x10
1000e46a  mov     ax, word ptr [esi + ecx*2]
1000e46e  mov     ecx, edx
1000e470  xor     eax, 0
1000e473  and     ecx, dword ptr [0x1014e5a8]
1000e479  mov     esi, eax
1000e47b  mov     ebp, eax
1000e47d  and     esi, 0x7c007c00
1000e483  and     ebp, 0x3e003e0
1000e489  mov     dword ptr [0x1014e588], esi
1000e48f  mov     dword ptr [0x1014e510], ebp
1000e495  add     ebx, dword ptr [0x102bc9a8]
1000e49b  fild    qword ptr [0x1014e588]
1000e4a1  mov     ebp, eax
1000e4a3  fmul    st(3)
1000e4a5  fild    qword ptr [0x1014e510]
1000e4ab  and     ebp, 0x1f001f
1000e4b1  and     ebx, dword ptr [0x1014e4e8]
1000e4b7  mov     dword ptr [0x1014e548], ebp
1000e4bd  fmul    st(3)
1000e4bf  fild    dword ptr [0x1014e548]
1000e4c5  fmul    st(3)
1000e4c7  fxch    st(2)
1000e4c9  fadd    qword ptr [0x1014e5d0]
1000e4cf  fxch    st(1)
1000e4d1  fadd    qword ptr [0x1014e5d0]
1000e4d7  fxch    st(2)
1000e4d9  fadd    qword ptr [0x1014e5d0]
1000e4df  fxch    st(1)
1000e4e1  fstp    qword ptr [0x1014e4b0]
1000e4e7  fstp    qword ptr [0x1014e500]
1000e4ed  mov     eax, dword ptr [0x1014e4b0]
1000e4f2  mov     ebp, dword ptr [0x1014e500]
1000e4f8  fstp    qword ptr [0x1014e4b0]
1000e4fe  fxch    st(1)
1000e500  fadd    qword ptr [0x102bc948]
1000e506  fxch    st(1)
1000e508  fadd    qword ptr [0x102bc960]
1000e50e  fxch    st(2)
1000e510  fadd    qword ptr [0x102bc940]
1000e516  fxch    st(2)
1000e518  and     eax, 0x7c007c00
1000e51d  and     ebp, 0x1f001f
1000e523  mov     esi, dword ptr [0x1014e4b0]
1000e529  or      ebp, eax
1000e52b  add     ecx, ebx
1000e52d  and     esi, 0x3e003e0
1000e533  shr     ecx, 0x10
1000e536  or      ebp, esi
1000e538  xor     eax, 0
1000e53b  mov     esi, dword ptr [0x102bc968]
1000e541  rol     ebp, 0x10
1000e544  add     edx, dword ptr [0x102bc9b0]
1000e54a  mov     ax, word ptr [esi + ecx*2]
1000e54e  mov     ecx, dword ptr [0x102bc9d8]
1000e554  mov     esi, dword ptr [0x102bc9d8]
1000e55a  add     ecx, dword ptr [0x102bc958]
1000e560  shr     esi, 0x10
1000e563  mov     dword ptr [0x102bc9d8], ecx
1000e569  mov     ecx, dword ptr [0x10067a04]
1000e56f  mov     dword ptr [edi + 0xc], ebp
1000e572  mov     word ptr [ecx + 0xc], si
1000e576  mov     word ptr [ecx + 0xe], si
1000e57a  mov     ecx, edx
1000e57c  mov     esi, dword ptr [0x102bc968]
1000e582  add     ebx, dword ptr [0x102bc9a8]
1000e588  and     ecx, dword ptr [0x1014e5a8]
1000e58e  and     ebx, dword ptr [0x1014e4e8]
1000e594  xor     eax, 0
1000e597  add     ecx, ebx
1000e599  shr     ecx, 0x10
1000e59c  add     edx, dword ptr [0x102bc9b0]
1000e5a2  rol     eax, 0x10
1000e5a5  mov     ax, word ptr [esi + ecx*2]
1000e5a9  mov     ecx, edx
1000e5ab  xor     eax, 0
1000e5ae  and     ecx, dword ptr [0x1014e5a8]
1000e5b4  mov     esi, eax
1000e5b6  mov     ebp, eax
1000e5b8  and     esi, 0x7c007c00
1000e5be  and     ebp, 0x3e003e0
1000e5c4  mov     dword ptr [0x1014e588], esi
1000e5ca  mov     dword ptr [0x1014e510], ebp
1000e5d0  add     ebx, dword ptr [0x102bc9a8]
1000e5d6  fild    qword ptr [0x1014e588]
1000e5dc  mov     ebp, eax
1000e5de  fmul    st(3)
1000e5e0  fild    qword ptr [0x1014e510]
1000e5e6  and     ebp, 0x1f001f
1000e5ec  and     ebx, dword ptr [0x1014e4e8]
1000e5f2  mov     dword ptr [0x1014e548], ebp
1000e5f8  fmul    st(3)
1000e5fa  fild    dword ptr [0x1014e548]
1000e600  fmul    st(3)
1000e602  fxch    st(2)
1000e604  fadd    qword ptr [0x1014e5d0]
1000e60a  fxch    st(1)
1000e60c  fadd    qword ptr [0x1014e5d0]
1000e612  fxch    st(2)
1000e614  fadd    qword ptr [0x1014e5d0]
1000e61a  fxch    st(1)
1000e61c  fstp    qword ptr [0x1014e4b0]
1000e622  fstp    qword ptr [0x1014e500]
1000e628  mov     eax, dword ptr [0x1014e4b0]
1000e62d  mov     ebp, dword ptr [0x1014e500]
1000e633  fstp    qword ptr [0x1014e4b0]
1000e639  fxch    st(1)
1000e63b  fadd    qword ptr [0x102bc948]
1000e641  fxch    st(1)
1000e643  fadd    qword ptr [0x102bc960]
1000e649  fxch    st(2)
1000e64b  fadd    qword ptr [0x102bc940]
1000e651  fxch    st(2)
1000e653  and     eax, 0x7c007c00
1000e658  and     ebp, 0x1f001f
1000e65e  mov     esi, dword ptr [0x1014e4b0]
1000e664  or      ebp, eax
1000e666  add     ecx, ebx
1000e668  and     esi, 0x3e003e0
1000e66e  shr     ecx, 0x10
1000e671  or      ebp, esi
1000e673  xor     eax, 0
1000e676  mov     esi, dword ptr [0x102bc968]
1000e67c  rol     ebp, 0x10
1000e67f  add     edx, dword ptr [0x102bc9b0]
1000e685  mov     ax, word ptr [esi + ecx*2]
1000e689  mov     ecx, dword ptr [0x102bc9d8]
1000e68f  mov     esi, dword ptr [0x102bc9d8]
1000e695  add     ecx, dword ptr [0x102bc958]
1000e69b  shr     esi, 0x10
1000e69e  mov     dword ptr [0x102bc9d8], ecx
1000e6a4  mov     ecx, dword ptr [0x10067a04]
1000e6aa  mov     dword ptr [edi + 0x10], ebp
1000e6ad  mov     word ptr [ecx + 0x10], si
1000e6b1  mov     word ptr [ecx + 0x12], si
1000e6b5  mov     ecx, edx
1000e6b7  mov     esi, dword ptr [0x102bc968]
1000e6bd  add     ebx, dword ptr [0x102bc9a8]
1000e6c3  and     ecx, dword ptr [0x1014e5a8]
1000e6c9  and     ebx, dword ptr [0x1014e4e8]
1000e6cf  xor     eax, 0
1000e6d2  add     ecx, ebx
1000e6d4  shr     ecx, 0x10
1000e6d7  add     edx, dword ptr [0x102bc9b0]
1000e6dd  rol     eax, 0x10
1000e6e0  mov     ax, word ptr [esi + ecx*2]
1000e6e4  mov     ecx, edx
1000e6e6  xor     eax, 0
1000e6e9  and     ecx, dword ptr [0x1014e5a8]
1000e6ef  mov     esi, eax
1000e6f1  mov     ebp, eax
1000e6f3  and     esi, 0x7c007c00
1000e6f9  and     ebp, 0x3e003e0
1000e6ff  mov     dword ptr [0x1014e588], esi
1000e705  mov     dword ptr [0x1014e510], ebp
1000e70b  add     ebx, dword ptr [0x102bc9a8]
1000e711  fild    qword ptr [0x1014e588]
1000e717  mov     ebp, eax
1000e719  fmul    st(3)
1000e71b  fild    qword ptr [0x1014e510]
1000e721  and     ebp, 0x1f001f
1000e727  and     ebx, dword ptr [0x1014e4e8]
1000e72d  mov     dword ptr [0x1014e548], ebp
1000e733  fmul    st(3)
1000e735  fild    dword ptr [0x1014e548]
1000e73b  fmul    st(3)
1000e73d  fxch    st(2)
1000e73f  fadd    qword ptr [0x1014e5d0]
1000e745  fxch    st(1)
1000e747  fadd    qword ptr [0x1014e5d0]
1000e74d  fxch    st(2)
1000e74f  fadd    qword ptr [0x1014e5d0]
1000e755  fxch    st(1)
1000e757  fstp    qword ptr [0x1014e4b0]
1000e75d  fstp    qword ptr [0x1014e500]
1000e763  mov     eax, dword ptr [0x1014e4b0]
1000e768  mov     ebp, dword ptr [0x1014e500]
1000e76e  fstp    qword ptr [0x1014e4b0]
1000e774  fxch    st(1)
1000e776  fadd    qword ptr [0x102bc948]
1000e77c  fxch    st(1)
1000e77e  fadd    qword ptr [0x102bc960]
1000e784  fxch    st(2)
1000e786  fadd    qword ptr [0x102bc940]
1000e78c  fxch    st(2)
1000e78e  and     eax, 0x7c007c00
1000e793  and     ebp, 0x1f001f
1000e799  mov     esi, dword ptr [0x1014e4b0]
1000e79f  or      ebp, eax
1000e7a1  add     ecx, ebx
1000e7a3  and     esi, 0x3e003e0
1000e7a9  shr     ecx, 0x10
1000e7ac  or      ebp, esi
1000e7ae  xor     eax, 0
1000e7b1  mov     esi, dword ptr [0x102bc968]
1000e7b7  rol     ebp, 0x10
1000e7ba  add     edx, dword ptr [0x102bc9b0]
1000e7c0  mov     ax, word ptr [esi + ecx*2]
1000e7c4  mov     ecx, dword ptr [0x102bc9d8]
1000e7ca  mov     esi, dword ptr [0x102bc9d8]
1000e7d0  add     ecx, dword ptr [0x102bc958]
1000e7d6  shr     esi, 0x10
1000e7d9  mov     dword ptr [0x102bc9d8], ecx
1000e7df  mov     ecx, dword ptr [0x10067a04]
1000e7e5  mov     dword ptr [edi + 0x14], ebp
1000e7e8  mov     word ptr [ecx + 0x14], si
1000e7ec  mov     word ptr [ecx + 0x16], si
1000e7f0  mov     ecx, edx
1000e7f2  mov     esi, dword ptr [0x102bc968]
1000e7f8  add     ebx, dword ptr [0x102bc9a8]
1000e7fe  and     ecx, dword ptr [0x1014e5a8]
1000e804  and     ebx, dword ptr [0x1014e4e8]
1000e80a  xor     eax, 0
1000e80d  add     ecx, ebx
1000e80f  shr     ecx, 0x10
1000e812  add     edx, dword ptr [0x102bc9b0]
1000e818  rol     eax, 0x10
1000e81b  mov     ax, word ptr [esi + ecx*2]
1000e81f  mov     ecx, edx
1000e821  xor     eax, 0
1000e824  and     ecx, dword ptr [0x1014e5a8]
1000e82a  mov     esi, eax
1000e82c  mov     ebp, eax
1000e82e  and     esi, 0x7c007c00
1000e834  and     ebp, 0x3e003e0
1000e83a  mov     dword ptr [0x1014e588], esi
1000e840  mov     dword ptr [0x1014e510], ebp
1000e846  add     ebx, dword ptr [0x102bc9a8]
1000e84c  fild    qword ptr [0x1014e588]
1000e852  mov     ebp, eax
1000e854  fmul    st(3)
1000e856  fild    qword ptr [0x1014e510]
1000e85c  and     ebp, 0x1f001f
1000e862  and     ebx, dword ptr [0x1014e4e8]
1000e868  mov     dword ptr [0x1014e548], ebp
1000e86e  fmul    st(3)
1000e870  fild    dword ptr [0x1014e548]
1000e876  fmul    st(3)
1000e878  fxch    st(2)
1000e87a  fadd    qword ptr [0x1014e5d0]
1000e880  fxch    st(1)
1000e882  fadd    qword ptr [0x1014e5d0]
1000e888  fxch    st(2)
1000e88a  fadd    qword ptr [0x1014e5d0]
1000e890  fxch    st(1)
1000e892  fstp    qword ptr [0x1014e4b0]
1000e898  fstp    qword ptr [0x1014e500]
1000e89e  mov     eax, dword ptr [0x1014e4b0]
1000e8a3  mov     ebp, dword ptr [0x1014e500]
1000e8a9  fstp    qword ptr [0x1014e4b0]
1000e8af  fxch    st(1)
1000e8b1  fadd    qword ptr [0x102bc948]
1000e8b7  fxch    st(1)
1000e8b9  fadd    qword ptr [0x102bc960]
1000e8bf  fxch    st(2)
1000e8c1  fadd    qword ptr [0x102bc940]
1000e8c7  fxch    st(2)
1000e8c9  and     eax, 0x7c007c00
1000e8ce  and     ebp, 0x1f001f
1000e8d4  mov     esi, dword ptr [0x1014e4b0]
1000e8da  or      ebp, eax
1000e8dc  add     ecx, ebx
1000e8de  and     esi, 0x3e003e0
1000e8e4  shr     ecx, 0x10
1000e8e7  or      ebp, esi
1000e8e9  xor     eax, 0
1000e8ec  mov     esi, dword ptr [0x102bc968]
1000e8f2  rol     ebp, 0x10
1000e8f5  add     edx, dword ptr [0x102bc9b0]
1000e8fb  mov     ax, word ptr [esi + ecx*2]
1000e8ff  mov     ecx, dword ptr [0x102bc9d8]
1000e905  mov     esi, dword ptr [0x102bc9d8]
1000e90b  add     ecx, dword ptr [0x102bc958]
1000e911  shr     esi, 0x10
1000e914  mov     dword ptr [0x102bc9d8], ecx
1000e91a  mov     ecx, dword ptr [0x10067a04]
1000e920  mov     dword ptr [edi + 0x18], ebp
1000e923  mov     word ptr [ecx + 0x18], si
1000e927  mov     word ptr [ecx + 0x1a], si
1000e92b  mov     ecx, edx
1000e92d  mov     esi, dword ptr [0x102bc968]
1000e933  add     ebx, dword ptr [0x102bc9a8]
1000e939  and     ecx, dword ptr [0x1014e5a8]
1000e93f  and     ebx, dword ptr [0x1014e4e8]
1000e945  xor     eax, 0
1000e948  add     ecx, ebx
1000e94a  shr     ecx, 0x10
1000e94d  add     edx, dword ptr [0x102bc9b0]
1000e953  rol     eax, 0x10
1000e956  mov     ax, word ptr [esi + ecx*2]
1000e95a  mov     ecx, edx
1000e95c  xor     eax, 0
1000e95f  and     ecx, dword ptr [0x1014e5a8]
1000e965  mov     esi, eax
1000e967  mov     ebp, eax
1000e969  and     esi, 0x7c007c00
1000e96f  and     ebp, 0x3e003e0
1000e975  mov     dword ptr [0x1014e588], esi
1000e97b  mov     dword ptr [0x1014e510], ebp
1000e981  add     ebx, dword ptr [0x102bc9a8]
1000e987  fild    qword ptr [0x1014e588]
1000e98d  mov     ebp, eax
1000e98f  fmul    st(3)
1000e991  fild    qword ptr [0x1014e510]
1000e997  and     ebp, 0x1f001f
1000e99d  and     ebx, dword ptr [0x1014e4e8]
1000e9a3  mov     dword ptr [0x1014e548], ebp
1000e9a9  fmul    st(3)
1000e9ab  fild    dword ptr [0x1014e548]
1000e9b1  fmul    st(3)
1000e9b3  fxch    st(2)
1000e9b5  fadd    qword ptr [0x1014e5d0]
1000e9bb  fxch    st(1)
1000e9bd  fadd    qword ptr [0x1014e5d0]
1000e9c3  fxch    st(2)
1000e9c5  fadd    qword ptr [0x1014e5d0]
1000e9cb  fxch    st(1)
1000e9cd  fstp    qword ptr [0x1014e4b0]
1000e9d3  fstp    qword ptr [0x1014e500]
1000e9d9  mov     eax, dword ptr [0x1014e4b0]
1000e9de  mov     ebp, dword ptr [0x1014e500]
1000e9e4  fstp    qword ptr [0x1014e4b0]
1000e9ea  fadd    qword ptr [0x102bc960]
1000e9f0  fistp   dword ptr [0x102bc988]
1000e9f6  fadd    qword ptr [0x102bc948]
1000e9fc  fistp   dword ptr [0x102bc99c]
1000ea02  fadd    qword ptr [0x102bc940]
1000ea08  fistp   dword ptr [0x102bc9b8]
1000ea0e  and     eax, 0x7c007c00
1000ea13  and     ebp, 0x1f001f
1000ea19  mov     esi, dword ptr [0x1014e4b0]
1000ea1f  or      ebp, eax
1000ea21  fstp    dword ptr [0x1014e4b0]
1000ea27  fstp    dword ptr [0x1014e500]
1000ea2d  fstp    dword ptr [0x1014e4b0]
1000ea33  and     esi, 0x3e003e0
1000ea39  fld     dword ptr [0x102bc9d0]
1000ea3f  fld     dword ptr [0x102bc9d4]
1000ea45  or      ebp, esi
1000ea47  fld     dword ptr [0x102bc9c8]
1000ea4d  fld     dword ptr [0x102bc9cc]
1000ea53  rol     ebp, 0x10
1000ea56  fld     dword ptr [0x102bc9c0]
1000ea5c  fld     dword ptr [0x102bc9c4]
1000ea62  mov     ecx, dword ptr [0x102bc9d8]
1000ea68  mov     esi, dword ptr [0x102bc9d8]
1000ea6e  add     ecx, dword ptr [0x102bc958]
1000ea74  shr     esi, 0x10
1000ea77  mov     dword ptr [0x102bc9d8], ecx
1000ea7d  mov     ecx, dword ptr [0x10067a04]
1000ea83  mov     dword ptr [edi + 0x1c], ebp
1000ea86  mov     word ptr [ecx + 0x1c], si
1000ea8a  mov     word ptr [ecx + 0x1e], si
1000ea8e  pop     ebp
1000ea8f  fld     st(0)
1000ea91  fmul    st(4)
1000ea93  fxch    st(1)
1000ea95  fmul    st(2)
1000ea97  add     edi, 0x20
1000ea9a  add     dword ptr [0x10067a04], 0x20
1000eaa1  dec     dword ptr [0x102bc994]
1000eaa7  jne     0x1000debc
1000eaad  mov     esi, dword ptr [0x102bc968]
1000eab3  cmp     dword ptr [0x102bc998], 0
1000eaba  je      0x1000ede1
1000eac0  fstp    dword ptr [0x102bc9dc]
1000eac6  fld     st(4)
1000eac8  fmul    dword ptr [0x1014e5c4]
1000eace  fld     st(5)
1000ead0  fadd    qword ptr [0x102bc980]
1000ead6  fxch    st(1)
1000ead8  fadd    qword ptr [0x102bc980]
1000eade  fxch    st(1)
1000eae0  fstp    qword ptr [0x1014e4b0]
1000eae6  fstp    qword ptr [0x1014e500]
1000eaec  mov     ebx, dword ptr [0x1014e4b0]
1000eaf2  mov     eax, dword ptr [0x1014e500]
1000eaf7  fld     st(5)
1000eaf9  fmul    dword ptr [0x1014e5b8]
1000eaff  add     ebx, dword ptr [0x1014e59c]
1000eb05  add     eax, dword ptr [0x1014e4ec]
1000eb0b  mov     dword ptr [0x10067968], ebx
1000eb11  mov     dword ptr [0x102bc9a4], eax
1000eb16  fld     st(6)
1000eb18  fadd    qword ptr [0x102bc980]
1000eb1e  fxch    st(1)
1000eb20  fadd    qword ptr [0x102bc980]
1000eb26  fxch    st(1)
1000eb28  fstp    qword ptr [0x1014e4b0]
1000eb2e  fstp    qword ptr [0x1014e500]
1000eb34  mov     ebx, dword ptr [0x1014e4b0]
1000eb3a  mov     eax, dword ptr [0x1014e500]
1000eb3f  fld     dword ptr [0x102bc9dc]
1000eb45  add     ebx, dword ptr [0x1014e4a8]
1000eb4b  add     eax, dword ptr [0x1014e560]
1000eb51  mov     dword ptr [0x1006796c], ebx
1000eb57  mov     dword ptr [0x102bc9bc], eax
1000eb5c  dec     dword ptr [0x102bc998]
1000eb62  je      0x1000ec22
1000eb68  fstp    dword ptr [0x102bc9dc]
1000eb6e  fstp    dword ptr [0x102bc9dc]
1000eb74  fstp    dword ptr [0x102bc9dc]
1000eb7a  fstp    dword ptr [0x102bc9dc]
1000eb80  fstp    dword ptr [0x102bc9dc]
1000eb86  fild    dword ptr [ebp + 0x10]
1000eb89  fild    dword ptr [ebp + 0xc]
1000eb8c  fld     dword ptr [0x1014e534]
1000eb92  fld     dword ptr [0x1014e530]
1000eb98  fmul    st(2)
1000eb9a  fld     dword ptr [0x1014e590]
1000eba0  fld     dword ptr [0x1014e598]
1000eba6  fxch    st(3)
1000eba8  fmul    st(5)
1000ebaa  fxch    st(2)
1000ebac  fadd    dword ptr [0x1014e584]
1000ebb2  fxch    st(3)
1000ebb4  fmul    st(4)
1000ebb6  fxch    st(2)
1000ebb8  faddp   st(3)
1000ebba  fmul    st(4)
1000ebbc  fxch    st(1)
1000ebbe  fadd    dword ptr [0x1014e570]
1000ebc4  fld     dword ptr [0x1014e53c]
1000ebca  fmulp   st(4)
1000ebcc  faddp   st(1)
1000ebce  fld     dword ptr [0x1014e540]
1000ebd4  fmulp   st(4)
1000ebd6  fxch    st(2)
1000ebd8  fadd    dword ptr [0x1014e518]
1000ebde  faddp   st(3)
1000ebe0  fld1    
1000ebe2  fdiv    st(3)
1000ebe4  fld     st(0)
1000ebe6  fmul    st(3)
1000ebe8  fxch    st(1)
1000ebea  fmul    st(2)
1000ebec  fsubr   st(5), st(0)
1000ebee  fxch    st(1)
1000ebf0  fsubr   st(6), st(0)
1000ebf2  fxch    st(6)
1000ebf4  fidiv   dword ptr [0x102bc998]
1000ebfa  fadd    qword ptr [0x102bc980]
1000ec00  fxch    st(5)
1000ec02  fidiv   dword ptr [0x102bc998]
1000ec08  fadd    qword ptr [0x102bc980]
1000ec0e  fxch    st(5)
1000ec10  fstp    qword ptr [0x102bc9b0]
1000ec16  fxch    st(4)
1000ec18  fstp    qword ptr [0x102bc9a8]
1000ec1e  fld     st(1)
1000ec20  fld     st(2)
1000ec22  mov     ebx, dword ptr [0x102bc9a4]
1000ec28  cmp     ebx, dword ptr [0x1014e4bc]
1000ec2e  jle     0x1000ec3e
1000ec30  mov     ecx, dword ptr [0x1014e4bc]
1000ec36  mov     dword ptr [0x102bc9a4], ecx
1000ec3c  jmp     0x1000ec4d
1000ec3e  cmp     ebx, 0
1000ec41  jge     0x1000ec4d
1000ec43  mov     dword ptr [0x102bc9a4], 0
1000ec4d  mov     eax, dword ptr [0x102bc9bc]
1000ec52  cmp     eax, dword ptr [0x1014e4c0]
1000ec58  jle     0x1000ec68
1000ec5a  mov     ecx, dword ptr [0x1014e4c0]
1000ec60  mov     dword ptr [0x102bc9bc], ecx
1000ec66  jmp     0x1000ec77
1000ec68  cmp     eax, 0
1000ec6b  jge     0x1000ec77
1000ec6d  mov     dword ptr [0x102bc9bc], 0
1000ec77  fstp    dword ptr [0x102bc9c4]
1000ec7d  fstp    dword ptr [0x102bc9c0]
1000ec83  fstp    dword ptr [0x102bc9cc]
1000ec89  fstp    dword ptr [0x102bc9c8]
1000ec8f  fstp    dword ptr [0x102bc9d4]
1000ec95  fstp    dword ptr [0x102bc9d0]
1000ec9b  mov     ebx, dword ptr [0x10067968]
1000eca1  mov     edx, dword ptr [0x1006796c]
1000eca7  fild    dword ptr [0x102bc9b8]
1000ecad  fild    dword ptr [0x102bc99c]
1000ecb3  fild    dword ptr [0x102bc988]
1000ecb9  mov     ecx, dword ptr [0x1014e5b4]
1000ecbf  add     edx, dword ptr [0x1014e550]
1000ecc5  add     ebx, dword ptr [0x1014e4dc]
1000eccb  mov     eax, dword ptr [0x102bc9b0]
1000ecd0  shl     eax, cl
1000ecd2  mov     esi, dword ptr [0x102bc968]
1000ecd8  shl     edx, cl
1000ecda  mov     dword ptr [0x102bc9b0], eax
1000ecdf  mov     eax, dword ptr [0x102bc958]
1000ece4  mov     ecx, dword ptr [0x102bc9d8]
1000ecea  sar     eax, 1
1000ecec  push    ebp
1000eced  mov     dword ptr [0x102bc958], eax
1000ecf2  mov     eax, edx
1000ecf4  and     ebx, dword ptr [0x1014e4e8]
1000ecfa  and     eax, dword ptr [0x1014e5a8]
1000ed00  add     eax, ebx
1000ed02  add     ebx, dword ptr [0x102bc9a8]
1000ed08  shr     eax, 0x10
1000ed0b  add     edi, 2
1000ed0e  mov     ax, word ptr [esi + eax*2]
1000ed12  add     edx, dword ptr [0x102bc9b0]
1000ed18  xor     eax, 0
1000ed1b  mov     esi, eax
1000ed1d  mov     ebp, eax
1000ed1f  and     esi, 0x7c007c00
1000ed25  and     ebp, 0x3e003e0
1000ed2b  mov     dword ptr [0x1014e588], esi
1000ed31  mov     dword ptr [0x1014e510], ebp
1000ed37  fild    qword ptr [0x1014e588]
1000ed3d  mov     ebp, eax
1000ed3f  fmul    st(3)
1000ed41  fild    qword ptr [0x1014e510]
1000ed47  and     ebp, 0x1f001f
1000ed4d  mov     dword ptr [0x1014e548], ebp
1000ed53  fmul    st(3)
1000ed55  fild    dword ptr [0x1014e548]
1000ed5b  fmul    st(3)
1000ed5d  fxch    st(2)
1000ed5f  fadd    qword ptr [0x1014e5d0]
1000ed65  fxch    st(1)
1000ed67  fadd    qword ptr [0x1014e5d0]
1000ed6d  fxch    st(2)
1000ed6f  fadd    qword ptr [0x1014e5d0]
1000ed75  fxch    st(1)
1000ed77  fstp    qword ptr [0x1014e4b0]
1000ed7d  fstp    qword ptr [0x1014e500]
1000ed83  mov     eax, dword ptr [0x1014e4b0]
1000ed88  mov     ebp, dword ptr [0x1014e500]
1000ed8e  fstp    qword ptr [0x1014e4b0]
1000ed94  and     eax, 0x7c007c00
1000ed99  and     ebp, 0x1f001f
1000ed9f  mov     esi, dword ptr [0x1014e4b0]
1000eda5  or      ebp, eax
1000eda7  and     esi, 0x3e003e0
1000edad  mov     eax, ecx
1000edaf  or      ebp, esi
1000edb1  shr     eax, 0x10
1000edb4  mov     esi, dword ptr [0x10067a04]
1000edba  mov     word ptr [edi - 2], bp
1000edbe  mov     word ptr [esi], ax
1000edc1  add     ecx, dword ptr [0x102bc958]
1000edc7  mov     esi, dword ptr [0x102bc968]
1000edcd  add     dword ptr [0x10067a04], 2
1000edd4  dec     dword ptr [0x102bc998]
1000edda  jge     0x1000ecf2
1000ede0  pop     ebp
1000ede1  ffree   st(0)
1000ede3  ffree   st(1)
1000ede5  ffree   st(2)
1000ede7  ffree   st(3)
1000ede9  ffree   st(4)
1000edeb  ffree   st(5)
1000eded  ffree   st(6)
1000edef  pop     edi
1000edf0  pop     esi
1000edf1  pop     ecx
1000edf2  pop     ebx
1000edf3  pop     edi
1000edf4  pop     esi
1000edf5  pop     ebx
1000edf6  pop     ebp
1000edf7  ret     

; ---- sub_1000ee00  0x1000ee00, 4585 bytes
1000ee00  push    ebp
1000ee01  mov     ebp, esp
1000ee03  mov     eax, dword ptr [ebp + 0x14]
1000ee06  mov     ecx, dword ptr [ebp + 0x18]
1000ee09  mov     edx, dword ptr [ebp + 0x1c]
1000ee0c  mov     dword ptr [0x102bc9b8], eax
1000ee11  mov     eax, dword ptr [0x1014e54c]
1000ee16  push    ebx
1000ee17  push    esi
1000ee18  push    edi
1000ee19  mov     dword ptr [0x102bc99c], ecx
1000ee1f  mov     dword ptr [0x102bc988], edx
1000ee25  mov     dword ptr [0x1014e5d8], eax
1000ee2a  push    ebx
1000ee2b  push    ecx
1000ee2c  push    esi
1000ee2d  push    edi
1000ee2e  mov     eax, dword ptr [ebp + 8]
1000ee31  mov     ecx, dword ptr [ebp + 0xc]
1000ee34  sub     ecx, eax
1000ee36  jle     0x1000ffe0
1000ee3c  mov     edi, dword ptr [0x1014e508]
1000ee42  mov     dword ptr [0x102bc968], edi
1000ee48  fild    dword ptr [ebp + 0x10]
1000ee4b  mov     dword ptr [0x1014e4fc], ecx
1000ee51  fild    dword ptr [ebp + 8]
1000ee54  fild    dword ptr [0x1014e4fc]
1000ee5a  fld1    
1000ee5c  fdivrp  st(1)
1000ee5e  mov     esi, dword ptr [ebp + 8]
1000ee61  mov     edi, dword ptr [0x1014e5d8]
1000ee67  shl     esi, 1
1000ee69  mov     eax, ecx
1000ee6b  add     edi, esi
1000ee6d  add     dword ptr [0x10067a04], esi
1000ee73  mov     eax, ecx
1000ee75  shr     ecx, 4
1000ee78  and     eax, 0xf
1000ee7b  jne     0x1000ee83
1000ee7d  dec     ecx
1000ee7e  mov     eax, 0x10
1000ee83  mov     dword ptr [0x102bc994], ecx
1000ee89  mov     dword ptr [0x102bc998], eax
1000ee8e  fild    dword ptr [ebp + 0x20]
1000ee91  fisub   dword ptr [ebp + 0x14]
1000ee94  fild    dword ptr [ebp + 0x24]
1000ee97  fisub   dword ptr [ebp + 0x18]
1000ee9a  fild    dword ptr [ebp + 0x28]
1000ee9d  fisub   dword ptr [ebp + 0x1c]
1000eea0  fxch    st(2)
1000eea2  fmul    st(3)
1000eea4  fxch    st(1)
1000eea6  fmul    st(3)
1000eea8  fxch    st(2)
1000eeaa  fmul    st(3)
1000eeac  frndint 
1000eeae  fstp    qword ptr [0x102bc960]
1000eeb4  frndint 
1000eeb6  fstp    qword ptr [0x102bc940]
1000eebc  frndint 
1000eebe  fstp    qword ptr [0x102bc948]
1000eec4  fstp    qword ptr [0x102bc9c4]
1000eeca  fld     dword ptr [0x1014e534]
1000eed0  fld     dword ptr [0x1014e530]
1000eed6  fmul    st(2)
1000eed8  fld     dword ptr [0x1014e590]
1000eede  fld     dword ptr [0x1014e598]
1000eee4  fxch    st(3)
1000eee6  fmul    st(5)
1000eee8  fxch    st(2)
1000eeea  fadd    dword ptr [0x1014e584]
1000eef0  fxch    st(3)
1000eef2  fmul    st(4)
1000eef4  fxch    st(2)
1000eef6  faddp   st(3)
1000eef8  fmul    st(4)
1000eefa  fxch    st(1)
1000eefc  fadd    dword ptr [0x1014e570]
1000ef02  fld     dword ptr [0x1014e53c]
1000ef08  fld     dword ptr [0x1014e53c]
1000ef0e  fmul    dword ptr [0x1002e15c]
1000ef14  fmul    dword ptr [0x1002a224]
1000ef1a  fistp   dword ptr [0x102bc958]
1000ef20  fmulp   st(4)
1000ef22  faddp   st(1)
1000ef24  fld     dword ptr [0x1014e540]
1000ef2a  fmulp   st(4)
1000ef2c  fxch    st(2)
1000ef2e  fadd    dword ptr [0x1014e518]
1000ef34  faddp   st(3)
1000ef36  fld1    
1000ef38  fdiv    st(3)
1000ef3a  fld     st(0)
1000ef3c  fmul    st(3)
1000ef3e  fxch    st(4)
1000ef40  fld     st(0)
1000ef42  fmul    dword ptr [0x1002e15c]
1000ef48  fistp   dword ptr [0x102bc9d8]
1000ef4e  fadd    dword ptr [0x1014e4a4]
1000ef54  fxch    st(1)
1000ef56  fmul    st(2)
1000ef58  fxch    st(3)
1000ef5a  fadd    dword ptr [0x1014e578]
1000ef60  fxch    st(2)
1000ef62  fadd    dword ptr [0x1014e4cc]
1000ef68  fld1    
1000ef6a  fdiv    st(2)
1000ef6c  fld     st(0)
1000ef6e  fmul    st(4)
1000ef70  fxch    st(1)
1000ef72  fmul    st(2)
1000ef74  test    ecx, ecx
1000ef76  je      0x1000fc8a
1000ef7c  fstp    dword ptr [0x102bc9dc]
1000ef82  fld     st(4)
1000ef84  fmul    dword ptr [0x1014e5c4]
1000ef8a  fld     st(5)
1000ef8c  fadd    qword ptr [0x102bc980]
1000ef92  fxch    st(1)
1000ef94  fadd    qword ptr [0x102bc980]
1000ef9a  fxch    st(1)
1000ef9c  fstp    qword ptr [0x1014e4b0]
1000efa2  fstp    qword ptr [0x1014e500]
1000efa8  mov     ebx, dword ptr [0x1014e4b0]
1000efae  mov     eax, dword ptr [0x1014e500]
1000efb3  fld     st(5)
1000efb5  fmul    dword ptr [0x1014e5b8]
1000efbb  add     ebx, dword ptr [0x1014e59c]
1000efc1  add     eax, dword ptr [0x1014e4ec]
1000efc7  mov     dword ptr [0x10067968], ebx
1000efcd  mov     dword ptr [0x102bc9a4], eax
1000efd2  fld     st(6)
1000efd4  fadd    qword ptr [0x102bc980]
1000efda  fxch    st(1)
1000efdc  fadd    qword ptr [0x102bc980]
1000efe2  fxch    st(1)
1000efe4  fstp    qword ptr [0x1014e4b0]
1000efea  fstp    qword ptr [0x1014e500]
1000eff0  fsubr   st(5), st(0)
1000eff2  mov     ebx, dword ptr [0x1014e4b0]
1000eff8  mov     eax, dword ptr [0x1014e500]
1000effd  fld     dword ptr [0x102bc9dc]
1000f003  add     ebx, dword ptr [0x1014e4a8]
1000f009  add     eax, dword ptr [0x1014e560]
1000f00f  mov     dword ptr [0x1006796c], ebx
1000f015  mov     dword ptr [0x102bc9bc], eax
1000f01a  fsubr   st(5), st(0)
1000f01c  fxch    st(6)
1000f01e  fadd    qword ptr [0x102bc950]
1000f024  fxch    st(5)
1000f026  fadd    qword ptr [0x102bc950]
1000f02c  fxch    st(5)
1000f02e  fstp    qword ptr [0x102bc9b0]
1000f034  fxch    st(5)
1000f036  fxch    st(4)
1000f038  fstp    qword ptr [0x102bc9a8]
1000f03e  fadd    dword ptr [0x1014e4cc]
1000f044  fxch    st(1)
1000f046  fadd    dword ptr [0x1014e4a4]
1000f04c  fxch    st(2)
1000f04e  fadd    dword ptr [0x1014e578]
1000f054  fxch    st(2)
1000f056  fxch    st(1)
1000f058  fld1    
1000f05a  fdiv    st(2)
1000f05c  mov     ebx, dword ptr [0x102bc9a4]
1000f062  cmp     ebx, dword ptr [0x1014e4bc]
1000f068  jle     0x1000f078
1000f06a  mov     ecx, dword ptr [0x1014e4bc]
1000f070  mov     dword ptr [0x102bc9a4], ecx
1000f076  jmp     0x1000f087
1000f078  cmp     ebx, 0
1000f07b  jge     0x1000f087
1000f07d  mov     dword ptr [0x102bc9a4], 0
1000f087  mov     eax, dword ptr [0x102bc9bc]
1000f08c  cmp     eax, dword ptr [0x1014e4c0]
1000f092  jle     0x1000f0a2
1000f094  mov     ecx, dword ptr [0x1014e4c0]
1000f09a  mov     dword ptr [0x102bc9bc], ecx
1000f0a0  jmp     0x1000f0b1
1000f0a2  cmp     eax, 0
1000f0a5  jge     0x1000f0b1
1000f0a7  mov     dword ptr [0x102bc9bc], 0
1000f0b1  fstp    dword ptr [0x102bc9c4]
1000f0b7  fstp    dword ptr [0x102bc9c0]
1000f0bd  fstp    dword ptr [0x102bc9cc]
1000f0c3  fstp    dword ptr [0x102bc9c8]
1000f0c9  fstp    dword ptr [0x102bc9d4]
1000f0cf  fstp    dword ptr [0x102bc9d0]
1000f0d5  fild    dword ptr [0x102bc9b8]
1000f0db  fild    dword ptr [0x102bc99c]
1000f0e1  fild    dword ptr [0x102bc988]
1000f0e7  mov     ebx, dword ptr [0x10067968]
1000f0ed  mov     eax, dword ptr [0x1006796c]
1000f0f2  add     ebx, dword ptr [0x1014e4dc]
1000f0f8  add     eax, dword ptr [0x1014e550]
1000f0fe  mov     ecx, dword ptr [0x1014e5b4]
1000f104  mov     dword ptr [0x1014e4b0], ebx
1000f10a  shl     eax, cl
1000f10c  push    ebp
1000f10d  mov     dword ptr [0x1014e500], eax
1000f112  mov     ebp, dword ptr [0x102bc9b0]
1000f118  and     eax, dword ptr [0x1014e5a8]
1000f11e  and     ebx, dword ptr [0x1014e4e8]
1000f124  shl     ebp, cl
1000f126  add     eax, ebx
1000f128  mov     edx, dword ptr [0x1014e500]
1000f12e  mov     esi, dword ptr [0x102bc968]
1000f134  shr     eax, 0x10
1000f137  mov     dword ptr [0x102bc9b0], ebp
1000f13d  mov     ebx, dword ptr [0x1014e4b0]
1000f143  mov     ax, word ptr [esi + eax*2]
1000f147  add     edx, dword ptr [0x102bc9b0]
1000f14d  xor     eax, 0
1000f150  mov     ecx, edx
1000f152  mov     ebp, eax
1000f154  add     ebx, dword ptr [0x102bc9a8]
1000f15a  shr     ebp, 1
1000f15c  and     ecx, dword ptr [0x1014e5a8]
1000f162  rol     eax, 0x10
1000f165  mov     dword ptr [0x10067974], ebp
1000f16b  and     ebx, dword ptr [0x1014e4e8]
1000f171  xor     eax, 0
1000f174  add     ecx, ebx
1000f176  add     edx, dword ptr [0x102bc9b0]
1000f17c  mov     esi, dword ptr [0x102bc968]
1000f182  shr     ecx, 0x10
1000f185  add     ebx, dword ptr [0x102bc9a8]
1000f18b  mov     ax, word ptr [esi + ecx*2]
1000f18f  mov     ecx, edx
1000f191  xor     eax, 0
1000f194  and     ecx, dword ptr [0x1014e5a8]
1000f19a  mov     esi, eax
1000f19c  mov     ebp, eax
1000f19e  and     esi, 0x7c007c00
1000f1a4  and     ebp, 0x3e003e0
1000f1aa  mov     dword ptr [0x1014e588], esi
1000f1b0  mov     dword ptr [0x1014e510], ebp
1000f1b6  fild    qword ptr [0x1014e588]
1000f1bc  mov     ebp, eax
1000f1be  shr     eax, 1
1000f1c0  fmul    st(3)
1000f1c2  fild    qword ptr [0x1014e510]
1000f1c8  and     dword ptr [0x10067974], eax
1000f1ce  and     ebp, 0x1f001f
1000f1d4  and     ebx, dword ptr [0x1014e4e8]
1000f1da  mov     dword ptr [0x1014e548], ebp
1000f1e0  fmul    st(3)
1000f1e2  fild    dword ptr [0x1014e548]
1000f1e8  fmul    st(3)
1000f1ea  fxch    st(2)
1000f1ec  fadd    qword ptr [0x1014e5d0]
1000f1f2  fxch    st(1)
1000f1f4  fadd    qword ptr [0x1014e5d0]
1000f1fa  fxch    st(2)
1000f1fc  fadd    qword ptr [0x1014e5d0]
1000f202  fxch    st(1)
1000f204  fstp    qword ptr [0x1014e4b0]
1000f20a  fstp    qword ptr [0x1014e500]
1000f210  mov     eax, dword ptr [0x1014e4b0]
1000f215  mov     ebp, dword ptr [0x1014e500]
1000f21b  fstp    qword ptr [0x1014e4b0]
1000f221  fxch    st(1)
1000f223  fadd    qword ptr [0x102bc948]
1000f229  fxch    st(1)
1000f22b  fadd    qword ptr [0x102bc960]
1000f231  fxch    st(2)
1000f233  fadd    qword ptr [0x102bc940]
1000f239  fxch    st(2)
1000f23b  and     eax, 0x7c007c00
1000f240  and     ebp, 0x1f001f
1000f246  mov     esi, dword ptr [0x1014e4b0]
1000f24c  or      ebp, eax
1000f24e  add     ecx, ebx
1000f250  and     esi, 0x3e003e0
1000f256  shr     ecx, 0x10
1000f259  or      ebp, esi
1000f25b  xor     eax, 0
1000f25e  mov     esi, dword ptr [0x102bc968]
1000f264  rol     ebp, 0x10
1000f267  add     edx, dword ptr [0x102bc9b0]
1000f26d  mov     ax, word ptr [esi + ecx*2]
1000f271  mov     ecx, dword ptr [0x102bc9d8]
1000f277  mov     esi, dword ptr [0x102bc9d8]
1000f27d  add     ecx, dword ptr [0x102bc958]
1000f283  shr     esi, 0x10
1000f286  mov     dword ptr [0x102bc9d8], ecx
1000f28c  dec     dword ptr [0x10067974]
1000f292  jl      0x1000f2a8
1000f294  mov     ecx, dword ptr [0x10067a04]
1000f29a  cmp     si, word ptr [ecx]
1000f29d  jle     0x1000f2a8
1000f29f  mov     dword ptr [edi], ebp
1000f2a1  mov     word ptr [ecx], si
1000f2a4  mov     word ptr [ecx + 2], si
1000f2a8  mov     ecx, edx
1000f2aa  mov     esi, dword ptr [0x102bc968]
1000f2b0  xor     eax, 0
1000f2b3  add     ebx, dword ptr [0x102bc9a8]
1000f2b9  and     ecx, dword ptr [0x1014e5a8]
1000f2bf  mov     ebp, eax
1000f2c1  and     ebx, dword ptr [0x1014e4e8]
1000f2c7  shr     ebp, 1
1000f2c9  add     ecx, ebx
1000f2cb  rol     eax, 0x10
1000f2ce  add     edx, dword ptr [0x102bc9b0]
1000f2d4  shr     ecx, 0x10
1000f2d7  add     ebx, dword ptr [0x102bc9a8]
1000f2dd  mov     ax, word ptr [esi + ecx*2]
1000f2e1  mov     dword ptr [0x10067974], ebp
1000f2e7  mov     ecx, edx
1000f2e9  xor     eax, 0
1000f2ec  and     ecx, dword ptr [0x1014e5a8]
1000f2f2  mov     esi, eax
1000f2f4  mov     ebp, eax
1000f2f6  and     esi, 0x7c007c00
1000f2fc  and     ebp, 0x3e003e0
1000f302  mov     dword ptr [0x1014e588], esi
1000f308  mov     dword ptr [0x1014e510], ebp
1000f30e  fild    qword ptr [0x1014e588]
1000f314  mov     ebp, eax
1000f316  shr     eax, 1
1000f318  fmul    st(3)
1000f31a  fild    qword ptr [0x1014e510]
1000f320  and     dword ptr [0x10067974], eax
1000f326  and     ebp, 0x1f001f
1000f32c  and     ebx, dword ptr [0x1014e4e8]
1000f332  mov     dword ptr [0x1014e548], ebp
1000f338  fmul    st(3)
1000f33a  fild    dword ptr [0x1014e548]
1000f340  fmul    st(3)
1000f342  fxch    st(2)
1000f344  fadd    qword ptr [0x1014e5d0]
1000f34a  fxch    st(1)
1000f34c  fadd    qword ptr [0x1014e5d0]
1000f352  fxch    st(2)
1000f354  fadd    qword ptr [0x1014e5d0]
1000f35a  fxch    st(1)
1000f35c  fstp    qword ptr [0x1014e4b0]
1000f362  fstp    qword ptr [0x1014e500]
1000f368  mov     eax, dword ptr [0x1014e4b0]
1000f36d  mov     ebp, dword ptr [0x1014e500]
1000f373  fstp    qword ptr [0x1014e4b0]
1000f379  fxch    st(1)
1000f37b  fadd    qword ptr [0x102bc948]
1000f381  fxch    st(1)
1000f383  fadd    qword ptr [0x102bc960]
1000f389  fxch    st(2)
1000f38b  fadd    qword ptr [0x102bc940]
1000f391  fxch    st(2)
1000f393  and     eax, 0x7c007c00
1000f398  and     ebp, 0x1f001f
1000f39e  mov     esi, dword ptr [0x1014e4b0]
1000f3a4  or      ebp, eax
1000f3a6  add     ecx, ebx
1000f3a8  and     esi, 0x3e003e0
1000f3ae  shr     ecx, 0x10
1000f3b1  or      ebp, esi
1000f3b3  xor     eax, 0
1000f3b6  mov     esi, dword ptr [0x102bc968]
1000f3bc  rol     ebp, 0x10
1000f3bf  add     edx, dword ptr [0x102bc9b0]
1000f3c5  mov     ax, word ptr [esi + ecx*2]
1000f3c9  mov     ecx, dword ptr [0x102bc9d8]
1000f3cf  mov     esi, dword ptr [0x102bc9d8]
1000f3d5  add     ecx, dword ptr [0x102bc958]
1000f3db  shr     esi, 0x10
1000f3de  mov     dword ptr [0x102bc9d8], ecx
1000f3e4  dec     dword ptr [0x10067974]
1000f3ea  jl      0x1000f403
1000f3ec  mov     ecx, dword ptr [0x10067a04]
1000f3f2  cmp     si, word ptr [ecx + 4]
1000f3f6  jle     0x1000f403
1000f3f8  mov     dword ptr [edi + 4], ebp
1000f3fb  mov     word ptr [ecx + 4], si
1000f3ff  mov     word ptr [ecx + 6], si
1000f403  mov     ecx, edx
1000f405  mov     esi, dword ptr [0x102bc968]
1000f40b  xor     eax, 0
1000f40e  add     ebx, dword ptr [0x102bc9a8]
1000f414  and     ecx, dword ptr [0x1014e5a8]
1000f41a  mov     ebp, eax
1000f41c  and     ebx, dword ptr [0x1014e4e8]
1000f422  shr     ebp, 1
1000f424  add     ecx, ebx
1000f426  rol     eax, 0x10
1000f429  add     edx, dword ptr [0x102bc9b0]
1000f42f  shr     ecx, 0x10
1000f432  add     ebx, dword ptr [0x102bc9a8]
1000f438  mov     ax, word ptr [esi + ecx*2]
1000f43c  mov     dword ptr [0x10067974], ebp
1000f442  mov     ecx, edx
1000f444  xor     eax, 0
1000f447  and     ecx, dword ptr [0x1014e5a8]
1000f44d  mov     esi, eax
1000f44f  mov     ebp, eax
1000f451  and     esi, 0x7c007c00
1000f457  and     ebp, 0x3e003e0
1000f45d  mov     dword ptr [0x1014e588], esi
1000f463  mov     dword ptr [0x1014e510], ebp
1000f469  fild    qword ptr [0x1014e588]
1000f46f  mov     ebp, eax
1000f471  shr     eax, 1
1000f473  fmul    st(3)
1000f475  fild    qword ptr [0x1014e510]
1000f47b  and     dword ptr [0x10067974], eax
1000f481  and     ebp, 0x1f001f
1000f487  and     ebx, dword ptr [0x1014e4e8]
1000f48d  mov     dword ptr [0x1014e548], ebp
1000f493  fmul    st(3)
1000f495  fild    dword ptr [0x1014e548]
1000f49b  fmul    st(3)
1000f49d  fxch    st(2)
1000f49f  fadd    qword ptr [0x1014e5d0]
1000f4a5  fxch    st(1)
1000f4a7  fadd    qword ptr [0x1014e5d0]
1000f4ad  fxch    st(2)
1000f4af  fadd    qword ptr [0x1014e5d0]
1000f4b5  fxch    st(1)
1000f4b7  fstp    qword ptr [0x1014e4b0]
1000f4bd  fstp    qword ptr [0x1014e500]
1000f4c3  mov     eax, dword ptr [0x1014e4b0]
1000f4c8  mov     ebp, dword ptr [0x1014e500]
1000f4ce  fstp    qword ptr [0x1014e4b0]
1000f4d4  fxch    st(1)
1000f4d6  fadd    qword ptr [0x102bc948]
1000f4dc  fxch    st(1)
1000f4de  fadd    qword ptr [0x102bc960]
1000f4e4  fxch    st(2)
1000f4e6  fadd    qword ptr [0x102bc940]
1000f4ec  fxch    st(2)
1000f4ee  and     eax, 0x7c007c00
1000f4f3  and     ebp, 0x1f001f
1000f4f9  mov     esi, dword ptr [0x1014e4b0]
1000f4ff  or      ebp, eax
1000f501  add     ecx, ebx
1000f503  and     esi, 0x3e003e0
1000f509  shr     ecx, 0x10
1000f50c  or      ebp, esi
1000f50e  xor     eax, 0
1000f511  mov     esi, dword ptr [0x102bc968]
1000f517  rol     ebp, 0x10
1000f51a  add     edx, dword ptr [0x102bc9b0]
1000f520  mov     ax, word ptr [esi + ecx*2]
1000f524  mov     ecx, dword ptr [0x102bc9d8]
1000f52a  mov     esi, dword ptr [0x102bc9d8]
1000f530  add     ecx, dword ptr [0x102bc958]
1000f536  shr     esi, 0x10
1000f539  mov     dword ptr [0x102bc9d8], ecx
1000f53f  dec     dword ptr [0x10067974]
1000f545  jl      0x1000f55e
1000f547  mov     ecx, dword ptr [0x10067a04]
1000f54d  cmp     si, word ptr [ecx + 8]
1000f551  jle     0x1000f55e
1000f553  mov     dword ptr [edi + 8], ebp
1000f556  mov     word ptr [ecx + 8], si
1000f55a  mov     word ptr [ecx + 0xa], si
1000f55e  mov     ecx, edx
1000f560  mov     esi, dword ptr [0x102bc968]
1000f566  xor     eax, 0
1000f569  add     ebx, dword ptr [0x102bc9a8]
1000f56f  and     ecx, dword ptr [0x1014e5a8]
1000f575  mov     ebp, eax
1000f577  and     ebx, dword ptr [0x1014e4e8]
1000f57d  shr     ebp, 1
1000f57f  add     ecx, ebx
1000f581  rol     eax, 0x10
1000f584  add     edx, dword ptr [0x102bc9b0]
1000f58a  shr     ecx, 0x10
1000f58d  add     ebx, dword ptr [0x102bc9a8]
1000f593  mov     ax, word ptr [esi + ecx*2]
1000f597  mov     dword ptr [0x10067974], ebp
1000f59d  mov     ecx, edx
1000f59f  xor     eax, 0
1000f5a2  and     ecx, dword ptr [0x1014e5a8]
1000f5a8  mov     esi, eax
1000f5aa  mov     ebp, eax
1000f5ac  and     esi, 0x7c007c00
1000f5b2  and     ebp, 0x3e003e0
1000f5b8  mov     dword ptr [0x1014e588], esi
1000f5be  mov     dword ptr [0x1014e510], ebp
1000f5c4  add     ebx, dword ptr [0x102bc9a8]
1000f5ca  fild    qword ptr [0x1014e588]
1000f5d0  mov     ebp, eax
1000f5d2  shr     eax, 1
1000f5d4  fmul    st(3)
1000f5d6  fild    qword ptr [0x1014e510]
1000f5dc  and     dword ptr [0x10067974], eax
1000f5e2  and     ebp, 0x1f001f
1000f5e8  and     ebx, dword ptr [0x1014e4e8]
1000f5ee  mov     dword ptr [0x1014e548], ebp
1000f5f4  fmul    st(3)
1000f5f6  fild    dword ptr [0x1014e548]
1000f5fc  fmul    st(3)
1000f5fe  fxch    st(2)
1000f600  fadd    qword ptr [0x1014e5d0]
1000f606  fxch    st(1)
1000f608  fadd    qword ptr [0x1014e5d0]
1000f60e  fxch    st(2)
1000f610  fadd    qword ptr [0x1014e5d0]
1000f616  fxch    st(1)
1000f618  fstp    qword ptr [0x1014e4b0]
1000f61e  fstp    qword ptr [0x1014e500]
1000f624  mov     eax, dword ptr [0x1014e4b0]
1000f629  mov     ebp, dword ptr [0x1014e500]
1000f62f  fstp    qword ptr [0x1014e4b0]
1000f635  fxch    st(1)
1000f637  fadd    qword ptr [0x102bc948]
1000f63d  fxch    st(1)
1000f63f  fadd    qword ptr [0x102bc960]
1000f645  fxch    st(2)
1000f647  fadd    qword ptr [0x102bc940]
1000f64d  fxch    st(2)
1000f64f  and     eax, 0x7c007c00
1000f654  and     ebp, 0x1f001f
1000f65a  mov     esi, dword ptr [0x1014e4b0]
1000f660  or      ebp, eax
1000f662  add     ecx, ebx
1000f664  and     esi, 0x3e003e0
1000f66a  shr     ecx, 0x10
1000f66d  or      ebp, esi
1000f66f  xor     eax, 0
1000f672  mov     esi, dword ptr [0x102bc968]
1000f678  rol     ebp, 0x10
1000f67b  add     edx, dword ptr [0x102bc9b0]
1000f681  mov     ax, word ptr [esi + ecx*2]
1000f685  mov     ecx, dword ptr [0x102bc9d8]
1000f68b  mov     esi, dword ptr [0x102bc9d8]
1000f691  add     ecx, dword ptr [0x102bc958]
1000f697  shr     esi, 0x10
1000f69a  mov     dword ptr [0x102bc9d8], ecx
1000f6a0  dec     dword ptr [0x10067974]
1000f6a6  jl      0x1000f6bf
1000f6a8  mov     ecx, dword ptr [0x10067a04]
1000f6ae  cmp     si, word ptr [ecx + 0xc]
1000f6b2  jle     0x1000f6bf
1000f6b4  mov     dword ptr [edi + 0xc], ebp
1000f6b7  mov     word ptr [ecx + 0xc], si
1000f6bb  mov     word ptr [ecx + 0xe], si
1000f6bf  mov     ecx, edx
1000f6c1  mov     esi, dword ptr [0x102bc968]
1000f6c7  xor     eax, 0
1000f6ca  add     ebx, dword ptr [0x102bc9a8]
1000f6d0  and     ecx, dword ptr [0x1014e5a8]
1000f6d6  mov     ebp, eax
1000f6d8  and     ebx, dword ptr [0x1014e4e8]
1000f6de  shr     ebp, 1
1000f6e0  add     ecx, ebx
1000f6e2  rol     eax, 0x10
1000f6e5  add     edx, dword ptr [0x102bc9b0]
1000f6eb  shr     ecx, 0x10
1000f6ee  add     ebx, dword ptr [0x102bc9a8]
1000f6f4  mov     ax, word ptr [esi + ecx*2]
1000f6f8  mov     dword ptr [0x10067974], ebp
1000f6fe  mov     ecx, edx
1000f700  xor     eax, 0
1000f703  and     ecx, dword ptr [0x1014e5a8]
1000f709  mov     esi, eax
1000f70b  mov     ebp, eax
1000f70d  and     esi, 0x7c007c00
1000f713  and     ebp, 0x3e003e0
1000f719  mov     dword ptr [0x1014e588], esi
1000f71f  mov     dword ptr [0x1014e510], ebp
1000f725  add     ebx, dword ptr [0x102bc9a8]
1000f72b  fild    qword ptr [0x1014e588]
1000f731  mov     ebp, eax
1000f733  shr     eax, 1
1000f735  fmul    st(3)
1000f737  fild    qword ptr [0x1014e510]
1000f73d  and     dword ptr [0x10067974], eax
1000f743  and     ebp, 0x1f001f
1000f749  and     ebx, dword ptr [0x1014e4e8]
1000f74f  mov     dword ptr [0x1014e548], ebp
1000f755  fmul    st(3)
1000f757  fild    dword ptr [0x1014e548]
1000f75d  fmul    st(3)
1000f75f  fxch    st(2)
1000f761  fadd    qword ptr [0x1014e5d0]
1000f767  fxch    st(1)
1000f769  fadd    qword ptr [0x1014e5d0]
1000f76f  fxch    st(2)
1000f771  fadd    qword ptr [0x1014e5d0]
1000f777  fxch    st(1)
1000f779  fstp    qword ptr [0x1014e4b0]
1000f77f  fstp    qword ptr [0x1014e500]
1000f785  mov     eax, dword ptr [0x1014e4b0]
1000f78a  mov     ebp, dword ptr [0x1014e500]
1000f790  fstp    qword ptr [0x1014e4b0]
1000f796  fxch    st(1)
1000f798  fadd    qword ptr [0x102bc948]
1000f79e  fxch    st(1)
1000f7a0  fadd    qword ptr [0x102bc960]
1000f7a6  fxch    st(2)
1000f7a8  fadd    qword ptr [0x102bc940]
1000f7ae  fxch    st(2)
1000f7b0  and     eax, 0x7c007c00
1000f7b5  and     ebp, 0x1f001f
1000f7bb  mov     esi, dword ptr [0x1014e4b0]
1000f7c1  or      ebp, eax
1000f7c3  add     ecx, ebx
1000f7c5  and     esi, 0x3e003e0
1000f7cb  shr     ecx, 0x10
1000f7ce  or      ebp, esi
1000f7d0  xor     eax, 0
1000f7d3  mov     esi, dword ptr [0x102bc968]
1000f7d9  rol     ebp, 0x10
1000f7dc  add     edx, dword ptr [0x102bc9b0]
1000f7e2  mov     ax, word ptr [esi + ecx*2]
1000f7e6  mov     ecx, dword ptr [0x102bc9d8]
1000f7ec  mov     esi, dword ptr [0x102bc9d8]
1000f7f2  add     ecx, dword ptr [0x102bc958]
1000f7f8  shr     esi, 0x10
1000f7fb  mov     dword ptr [0x102bc9d8], ecx
1000f801  dec     dword ptr [0x10067974]
1000f807  jl      0x1000f820
1000f809  mov     ecx, dword ptr [0x10067a04]
1000f80f  cmp     si, word ptr [ecx + 0x10]
1000f813  jle     0x1000f820
1000f815  mov     dword ptr [edi + 0x10], ebp
1000f818  mov     word ptr [ecx + 0x10], si
1000f81c  mov     word ptr [ecx + 0x12], si
1000f820  mov     ecx, edx
1000f822  mov     esi, dword ptr [0x102bc968]
1000f828  xor     eax, 0
1000f82b  add     ebx, dword ptr [0x102bc9a8]
1000f831  and     ecx, dword ptr [0x1014e5a8]
1000f837  mov     ebp, eax
1000f839  and     ebx, dword ptr [0x1014e4e8]
1000f83f  shr     ebp, 1
1000f841  add     ecx, ebx
1000f843  rol     eax, 0x10
1000f846  add     edx, dword ptr [0x102bc9b0]
1000f84c  shr     ecx, 0x10
1000f84f  add     ebx, dword ptr [0x102bc9a8]
1000f855  mov     ax, word ptr [esi + ecx*2]
1000f859  mov     dword ptr [0x10067974], ebp
1000f85f  mov     ecx, edx
1000f861  xor     eax, 0
1000f864  and     ecx, dword ptr [0x1014e5a8]
1000f86a  mov     esi, eax
1000f86c  mov     ebp, eax
1000f86e  and     esi, 0x7c007c00
1000f874  and     ebp, 0x3e003e0
1000f87a  mov     dword ptr [0x1014e588], esi
1000f880  mov     dword ptr [0x1014e510], ebp
1000f886  add     ebx, dword ptr [0x102bc9a8]
1000f88c  fild    qword ptr [0x1014e588]
1000f892  mov     ebp, eax
1000f894  shr     eax, 1
1000f896  fmul    st(3)
1000f898  fild    qword ptr [0x1014e510]
1000f89e  and     dword ptr [0x10067974], eax
1000f8a4  and     ebp, 0x1f001f
1000f8aa  and     ebx, dword ptr [0x1014e4e8]
1000f8b0  mov     dword ptr [0x1014e548], ebp
1000f8b6  fmul    st(3)
1000f8b8  fild    dword ptr [0x1014e548]
1000f8be  fmul    st(3)
1000f8c0  fxch    st(2)
1000f8c2  fadd    qword ptr [0x1014e5d0]
1000f8c8  fxch    st(1)
1000f8ca  fadd    qword ptr [0x1014e5d0]
1000f8d0  fxch    st(2)
1000f8d2  fadd    qword ptr [0x1014e5d0]
1000f8d8  fxch    st(1)
1000f8da  fstp    qword ptr [0x1014e4b0]
1000f8e0  fstp    qword ptr [0x1014e500]
1000f8e6  mov     eax, dword ptr [0x1014e4b0]
1000f8eb  mov     ebp, dword ptr [0x1014e500]
1000f8f1  fstp    qword ptr [0x1014e4b0]
1000f8f7  fxch    st(1)
1000f8f9  fadd    qword ptr [0x102bc948]
1000f8ff  fxch    st(1)
1000f901  fadd    qword ptr [0x102bc960]
1000f907  fxch    st(2)
1000f909  fadd    qword ptr [0x102bc940]
1000f90f  fxch    st(2)
1000f911  and     eax, 0x7c007c00
1000f916  and     ebp, 0x1f001f
1000f91c  mov     esi, dword ptr [0x1014e4b0]
1000f922  or      ebp, eax
1000f924  add     ecx, ebx
1000f926  and     esi, 0x3e003e0
1000f92c  shr     ecx, 0x10
1000f92f  or      ebp, esi
1000f931  xor     eax, 0
1000f934  mov     esi, dword ptr [0x102bc968]
1000f93a  rol     ebp, 0x10
1000f93d  add     edx, dword ptr [0x102bc9b0]
1000f943  mov     ax, word ptr [esi + ecx*2]
1000f947  mov     ecx, dword ptr [0x102bc9d8]
1000f94d  mov     esi, dword ptr [0x102bc9d8]
1000f953  add     ecx, dword ptr [0x102bc958]
1000f959  shr     esi, 0x10
1000f95c  mov     dword ptr [0x102bc9d8], ecx
1000f962  dec     dword ptr [0x10067974]
1000f968  jl      0x1000f981
1000f96a  mov     ecx, dword ptr [0x10067a04]
1000f970  cmp     si, word ptr [ecx + 0x14]
1000f974  jle     0x1000f981
1000f976  mov     dword ptr [edi + 0x14], ebp
1000f979  mov     word ptr [ecx + 0x14], si
1000f97d  mov     word ptr [ecx + 0x16], si
1000f981  mov     ecx, edx
1000f983  mov     esi, dword ptr [0x102bc968]
1000f989  xor     eax, 0
1000f98c  add     ebx, dword ptr [0x102bc9a8]
1000f992  and     ecx, dword ptr [0x1014e5a8]
1000f998  mov     ebp, eax
1000f99a  and     ebx, dword ptr [0x1014e4e8]
1000f9a0  shr     ebp, 1
1000f9a2  add     ecx, ebx
1000f9a4  rol     eax, 0x10
1000f9a7  add     edx, dword ptr [0x102bc9b0]
1000f9ad  shr     ecx, 0x10
1000f9b0  add     ebx, dword ptr [0x102bc9a8]
1000f9b6  mov     ax, word ptr [esi + ecx*2]
1000f9ba  mov     dword ptr [0x10067974], ebp
1000f9c0  mov     ecx, edx
1000f9c2  xor     eax, 0
1000f9c5  and     ecx, dword ptr [0x1014e5a8]
1000f9cb  mov     esi, eax
1000f9cd  mov     ebp, eax
1000f9cf  and     esi, 0x7c007c00
1000f9d5  and     ebp, 0x3e003e0
1000f9db  mov     dword ptr [0x1014e588], esi
1000f9e1  mov     dword ptr [0x1014e510], ebp
1000f9e7  add     ebx, dword ptr [0x102bc9a8]
1000f9ed  fild    qword ptr [0x1014e588]
1000f9f3  mov     ebp, eax
1000f9f5  shr     eax, 1
1000f9f7  fmul    st(3)
1000f9f9  fild    qword ptr [0x1014e510]
1000f9ff  and     dword ptr [0x10067974], eax
1000fa05  and     ebp, 0x1f001f
1000fa0b  and     ebx, dword ptr [0x1014e4e8]
1000fa11  mov     dword ptr [0x1014e548], ebp
1000fa17  fmul    st(3)
1000fa19  fild    dword ptr [0x1014e548]
1000fa1f  fmul    st(3)
1000fa21  fxch    st(2)
1000fa23  fadd    qword ptr [0x1014e5d0]
1000fa29  fxch    st(1)
1000fa2b  fadd    qword ptr [0x1014e5d0]
1000fa31  fxch    st(2)
1000fa33  fadd    qword ptr [0x1014e5d0]
1000fa39  fxch    st(1)
1000fa3b  fstp    qword ptr [0x1014e4b0]
1000fa41  fstp    qword ptr [0x1014e500]
1000fa47  mov     eax, dword ptr [0x1014e4b0]
1000fa4c  mov     ebp, dword ptr [0x1014e500]
1000fa52  fstp    qword ptr [0x1014e4b0]
1000fa58  fxch    st(1)
1000fa5a  fadd    qword ptr [0x102bc948]
1000fa60  fxch    st(1)
1000fa62  fadd    qword ptr [0x102bc960]
1000fa68  fxch    st(2)
1000fa6a  fadd    qword ptr [0x102bc940]
1000fa70  fxch    st(2)
1000fa72  and     eax, 0x7c007c00
1000fa77  and     ebp, 0x1f001f
1000fa7d  mov     esi, dword ptr [0x1014e4b0]
1000fa83  or      ebp, eax
1000fa85  add     ecx, ebx
1000fa87  and     esi, 0x3e003e0
1000fa8d  shr     ecx, 0x10
1000fa90  or      ebp, esi
1000fa92  xor     eax, 0
1000fa95  mov     esi, dword ptr [0x102bc968]
1000fa9b  rol     ebp, 0x10
1000fa9e  add     edx, dword ptr [0x102bc9b0]
1000faa4  mov     ax, word ptr [esi + ecx*2]
1000faa8  mov     ecx, dword ptr [0x102bc9d8]
1000faae  mov     esi, dword ptr [0x102bc9d8]
1000fab4  add     ecx, dword ptr [0x102bc958]
1000faba  shr     esi, 0x10
1000fabd  mov     dword ptr [0x102bc9d8], ecx
1000fac3  dec     dword ptr [0x10067974]
1000fac9  jl      0x1000fae2
1000facb  mov     ecx, dword ptr [0x10067a04]
1000fad1  cmp     si, word ptr [ecx + 0x18]
1000fad5  jle     0x1000fae2
1000fad7  mov     dword ptr [edi + 0x18], ebp
1000fada  mov     word ptr [ecx + 0x18], si
1000fade  mov     word ptr [ecx + 0x1a], si
1000fae2  mov     ecx, edx
1000fae4  mov     esi, dword ptr [0x102bc968]
1000faea  xor     eax, 0
1000faed  add     ebx, dword ptr [0x102bc9a8]
1000faf3  and     ecx, dword ptr [0x1014e5a8]
1000faf9  mov     ebp, eax
1000fafb  and     ebx, dword ptr [0x1014e4e8]
1000fb01  shr     ebp, 1
1000fb03  add     ecx, ebx
1000fb05  rol     eax, 0x10
1000fb08  add     edx, dword ptr [0x102bc9b0]
1000fb0e  shr     ecx, 0x10
1000fb11  add     ebx, dword ptr [0x102bc9a8]
1000fb17  mov     ax, word ptr [esi + ecx*2]
1000fb1b  mov     dword ptr [0x10067974], ebp
1000fb21  mov     ecx, edx
1000fb23  xor     eax, 0
1000fb26  and     ecx, dword ptr [0x1014e5a8]
1000fb2c  mov     esi, eax
1000fb2e  mov     ebp, eax
1000fb30  and     esi, 0x7c007c00
1000fb36  and     ebp, 0x3e003e0
1000fb3c  mov     dword ptr [0x1014e588], esi
1000fb42  mov     dword ptr [0x1014e510], ebp
1000fb48  add     ebx, dword ptr [0x102bc9a8]
1000fb4e  fild    qword ptr [0x1014e588]
1000fb54  mov     ebp, eax
1000fb56  shr     eax, 1
1000fb58  fmul    st(3)
1000fb5a  fild    qword ptr [0x1014e510]
1000fb60  and     dword ptr [0x10067974], eax
1000fb66  and     ebp, 0x1f001f
1000fb6c  and     ebx, dword ptr [0x1014e4e8]
1000fb72  mov     dword ptr [0x1014e548], ebp
1000fb78  fmul    st(3)
1000fb7a  fild    dword ptr [0x1014e548]
1000fb80  fmul    st(3)
1000fb82  fxch    st(2)
1000fb84  fadd    qword ptr [0x1014e5d0]
1000fb8a  fxch    st(1)
1000fb8c  fadd    qword ptr [0x1014e5d0]
1000fb92  fxch    st(2)
1000fb94  fadd    qword ptr [0x1014e5d0]
1000fb9a  fxch    st(1)
1000fb9c  fstp    qword ptr [0x1014e4b0]
1000fba2  fstp    qword ptr [0x1014e500]
1000fba8  mov     eax, dword ptr [0x1014e4b0]
1000fbad  mov     ebp, dword ptr [0x1014e500]
1000fbb3  fstp    qword ptr [0x1014e4b0]
1000fbb9  fadd    qword ptr [0x102bc960]
1000fbbf  fistp   dword ptr [0x102bc988]
1000fbc5  fadd    qword ptr [0x102bc948]
1000fbcb  fistp   dword ptr [0x102bc99c]
1000fbd1  fadd    qword ptr [0x102bc940]
1000fbd7  fistp   dword ptr [0x102bc9b8]
1000fbdd  and     eax, 0x7c007c00
1000fbe2  and     ebp, 0x1f001f
1000fbe8  mov     esi, dword ptr [0x1014e4b0]
1000fbee  or      ebp, eax
1000fbf0  fstp    dword ptr [0x1014e4b0]
1000fbf6  fstp    dword ptr [0x1014e500]
1000fbfc  fstp    dword ptr [0x1014e4b0]
1000fc02  and     esi, 0x3e003e0
1000fc08  fld     dword ptr [0x102bc9d0]
1000fc0e  fld     dword ptr [0x102bc9d4]
1000fc14  or      ebp, esi
1000fc16  fld     dword ptr [0x102bc9c8]
1000fc1c  fld     dword ptr [0x102bc9cc]
1000fc22  rol     ebp, 0x10
1000fc25  fld     dword ptr [0x102bc9c0]
1000fc2b  fld     dword ptr [0x102bc9c4]
1000fc31  mov     eax, dword ptr [0x10067974]
1000fc36  mov     ecx, dword ptr [0x102bc9d8]
1000fc3c  mov     esi, dword ptr [0x102bc9d8]
1000fc42  add     ecx, dword ptr [0x102bc958]
1000fc48  shr     esi, 0x10
1000fc4b  mov     dword ptr [0x102bc9d8], ecx
1000fc51  dec     eax
1000fc52  jl      0x1000fc6b
1000fc54  mov     ecx, dword ptr [0x10067a04]
1000fc5a  cmp     si, word ptr [ecx + 0x1c]
1000fc5e  jle     0x1000fc6b
1000fc60  mov     dword ptr [edi + 0x1c], ebp
1000fc63  mov     word ptr [ecx + 0x1c], si
1000fc67  mov     word ptr [ecx + 0x1e], si
1000fc6b  pop     ebp
1000fc6c  fld     st(0)
1000fc6e  fmul    st(4)
1000fc70  fxch    st(1)
1000fc72  fmul    st(2)
1000fc74  add     edi, 0x20
1000fc77  add     dword ptr [0x10067a04], 0x20
1000fc7e  dec     dword ptr [0x102bc994]
1000fc84  jne     0x1000ef7c
1000fc8a  mov     esi, dword ptr [0x102bc968]
1000fc90  cmp     dword ptr [0x102bc998], 0
1000fc97  je      0x1000ffd2
1000fc9d  fstp    dword ptr [0x102bc9dc]
1000fca3  fld     st(4)
1000fca5  fmul    dword ptr [0x1014e5c4]
1000fcab  fld     st(5)
1000fcad  fadd    qword ptr [0x102bc980]
1000fcb3  fxch    st(1)
1000fcb5  fadd    qword ptr [0x102bc980]
1000fcbb  fxch    st(1)
1000fcbd  fstp    qword ptr [0x1014e4b0]
1000fcc3  fstp    qword ptr [0x1014e500]
1000fcc9  mov     ebx, dword ptr [0x1014e4b0]
1000fccf  mov     eax, dword ptr [0x1014e500]
1000fcd4  fld     st(5)
1000fcd6  fmul    dword ptr [0x1014e5b8]
1000fcdc  add     ebx, dword ptr [0x1014e59c]
1000fce2  add     eax, dword ptr [0x1014e4ec]
1000fce8  mov     dword ptr [0x10067968], ebx
1000fcee  mov     dword ptr [0x102bc9a4], eax
1000fcf3  fld     st(6)
1000fcf5  fadd    qword ptr [0x102bc980]
1000fcfb  fxch    st(1)
1000fcfd  fadd    qword ptr [0x102bc980]
1000fd03  fxch    st(1)
1000fd05  fstp    qword ptr [0x1014e4b0]
1000fd0b  fstp    qword ptr [0x1014e500]
1000fd11  mov     ebx, dword ptr [0x1014e4b0]
1000fd17  mov     eax, dword ptr [0x1014e500]
1000fd1c  fld     dword ptr [0x102bc9dc]
1000fd22  add     ebx, dword ptr [0x1014e4a8]
1000fd28  add     eax, dword ptr [0x1014e560]
1000fd2e  mov     dword ptr [0x1006796c], ebx
1000fd34  mov     dword ptr [0x102bc9bc], eax
1000fd39  dec     dword ptr [0x102bc998]
1000fd3f  je      0x1000fdff
1000fd45  fstp    dword ptr [0x102bc9dc]
1000fd4b  fstp    dword ptr [0x102bc9dc]
1000fd51  fstp    dword ptr [0x102bc9dc]
1000fd57  fstp    dword ptr [0x102bc9dc]
1000fd5d  fstp    dword ptr [0x102bc9dc]
1000fd63  fild    dword ptr [ebp + 0x10]
1000fd66  fild    dword ptr [ebp + 0xc]
1000fd69  fld     dword ptr [0x1014e534]
1000fd6f  fld     dword ptr [0x1014e530]
1000fd75  fmul    st(2)
1000fd77  fld     dword ptr [0x1014e590]
1000fd7d  fld     dword ptr [0x1014e598]
1000fd83  fxch    st(3)
1000fd85  fmul    st(5)
1000fd87  fxch    st(2)
1000fd89  fadd    dword ptr [0x1014e584]
1000fd8f  fxch    st(3)
1000fd91  fmul    st(4)
1000fd93  fxch    st(2)
1000fd95  faddp   st(3)
1000fd97  fmul    st(4)
1000fd99  fxch    st(1)
1000fd9b  fadd    dword ptr [0x1014e570]
1000fda1  fld     dword ptr [0x1014e53c]
1000fda7  fmulp   st(4)
1000fda9  faddp   st(1)
1000fdab  fld     dword ptr [0x1014e540]
1000fdb1  fmulp   st(4)
1000fdb3  fxch    st(2)
1000fdb5  fadd    dword ptr [0x1014e518]
1000fdbb  faddp   st(3)
1000fdbd  fld1    
1000fdbf  fdiv    st(3)
1000fdc1  fld     st(0)
1000fdc3  fmul    st(3)
1000fdc5  fxch    st(1)
1000fdc7  fmul    st(2)
1000fdc9  fsubr   st(5), st(0)
1000fdcb  fxch    st(1)
1000fdcd  fsubr   st(6), st(0)
1000fdcf  fxch    st(6)
1000fdd1  fidiv   dword ptr [0x102bc998]
1000fdd7  fadd    qword ptr [0x102bc980]
1000fddd  fxch    st(5)
1000fddf  fidiv   dword ptr [0x102bc998]
1000fde5  fadd    qword ptr [0x102bc980]
1000fdeb  fxch    st(5)
1000fded  fstp    qword ptr [0x102bc9b0]
1000fdf3  fxch    st(4)
1000fdf5  fstp    qword ptr [0x102bc9a8]
1000fdfb  fld     st(1)
1000fdfd  fld     st(2)
1000fdff  mov     ebx, dword ptr [0x102bc9a4]
1000fe05  cmp     ebx, dword ptr [0x1014e4bc]
1000fe0b  jle     0x1000fe1b
1000fe0d  mov     ecx, dword ptr [0x1014e4bc]
1000fe13  mov     dword ptr [0x102bc9a4], ecx
1000fe19  jmp     0x1000fe2a
1000fe1b  cmp     ebx, 0
1000fe1e  jge     0x1000fe2a
1000fe20  mov     dword ptr [0x102bc9a4], 0
1000fe2a  mov     eax, dword ptr [0x102bc9bc]
1000fe2f  cmp     eax, dword ptr [0x1014e4c0]
1000fe35  jle     0x1000fe45
1000fe37  mov     ecx, dword ptr [0x1014e4c0]
1000fe3d  mov     dword ptr [0x102bc9bc], ecx
1000fe43  jmp     0x1000fe54
1000fe45  cmp     eax, 0
1000fe48  jge     0x1000fe54
1000fe4a  mov     dword ptr [0x102bc9bc], 0
1000fe54  fstp    dword ptr [0x102bc9c4]
1000fe5a  fstp    dword ptr [0x102bc9c0]
1000fe60  fstp    dword ptr [0x102bc9cc]
1000fe66  fstp    dword ptr [0x102bc9c8]
1000fe6c  fstp    dword ptr [0x102bc9d4]
1000fe72  fstp    dword ptr [0x102bc9d0]
1000fe78  mov     ebx, dword ptr [0x10067968]
1000fe7e  mov     edx, dword ptr [0x1006796c]
1000fe84  fild    dword ptr [0x102bc9b8]
1000fe8a  fild    dword ptr [0x102bc99c]
1000fe90  fild    dword ptr [0x102bc988]
1000fe96  mov     ecx, dword ptr [0x1014e5b4]
1000fe9c  add     edx, dword ptr [0x1014e550]
1000fea2  add     ebx, dword ptr [0x1014e4dc]
1000fea8  mov     eax, dword ptr [0x102bc9b0]
1000fead  shl     eax, cl
1000feaf  mov     esi, dword ptr [0x102bc968]
1000feb5  shl     edx, cl
1000feb7  mov     dword ptr [0x102bc9b0], eax
1000febc  mov     eax, dword ptr [0x102bc958]
1000fec1  mov     ecx, dword ptr [0x102bc9d8]
1000fec7  sar     eax, 1
1000fec9  push    ebp
1000feca  mov     dword ptr [0x102bc958], eax
1000fecf  mov     eax, edx
1000fed1  and     ebx, dword ptr [0x1014e4e8]
1000fed7  and     eax, dword ptr [0x1014e5a8]
1000fedd  add     eax, ebx
1000fedf  add     ebx, dword ptr [0x102bc9a8]
1000fee5  shr     eax, 0x10
1000fee8  add     edi, 2
1000feeb  mov     ax, word ptr [esi + eax*2]
1000feef  add     edx, dword ptr [0x102bc9b0]
1000fef5  xor     eax, 0
1000fef8  mov     esi, eax
1000fefa  mov     ebp, eax
1000fefc  and     esi, 0x7c007c00
1000ff02  and     ebp, 0x3e003e0
1000ff08  mov     dword ptr [0x1014e588], esi
1000ff0e  mov     dword ptr [0x1014e510], ebp
1000ff14  fild    qword ptr [0x1014e588]
1000ff1a  mov     ebp, eax
1000ff1c  shr     eax, 1
1000ff1e  fmul    st(3)
1000ff20  fild    qword ptr [0x1014e510]
1000ff26  and     ebp, 0x1f001f
1000ff2c  mov     dword ptr [0x10067974], eax
1000ff31  mov     dword ptr [0x1014e548], ebp
1000ff37  fmul    st(3)
1000ff39  fild    dword ptr [0x1014e548]
1000ff3f  fmul    st(3)
1000ff41  fxch    st(2)
1000ff43  fadd    qword ptr [0x1014e5d0]
1000ff49  fxch    st(1)
1000ff4b  fadd    qword ptr [0x1014e5d0]
1000ff51  fxch    st(2)
1000ff53  fadd    qword ptr [0x1014e5d0]
1000ff59  fxch    st(1)
1000ff5b  fstp    qword ptr [0x1014e4b0]
1000ff61  fstp    qword ptr [0x1014e500]
1000ff67  mov     eax, dword ptr [0x1014e4b0]
1000ff6c  mov     ebp, dword ptr [0x1014e500]
1000ff72  fstp    qword ptr [0x1014e4b0]
1000ff78  and     eax, 0x7c007c00
1000ff7d  and     ebp, 0x1f001f
1000ff83  mov     esi, dword ptr [0x1014e4b0]
1000ff89  or      ebp, eax
1000ff8b  and     esi, 0x3e003e0
1000ff91  mov     eax, ecx
1000ff93  or      ebp, esi
1000ff95  shr     eax, 0x10
1000ff98  mov     esi, dword ptr [0x10067a04]
1000ff9e  dec     dword ptr [0x10067974]
1000ffa4  jl      0x1000ffb2
1000ffa6  cmp     ax, word ptr [esi]
1000ffa9  jle     0x1000ffb2
1000ffab  mov     word ptr [edi - 2], bp
1000ffaf  mov     word ptr [esi], ax
1000ffb2  add     ecx, dword ptr [0x102bc958]
1000ffb8  mov     esi, dword ptr [0x102bc968]
1000ffbe  add     dword ptr [0x10067a04], 2
1000ffc5  dec     dword ptr [0x102bc998]
1000ffcb  jge     0x1000fecf
1000ffd1  pop     ebp
1000ffd2  ffree   st(0)
1000ffd4  ffree   st(1)
1000ffd6  ffree   st(2)
1000ffd8  ffree   st(3)
1000ffda  ffree   st(4)
1000ffdc  ffree   st(5)
1000ffde  ffree   st(6)
1000ffe0  pop     edi
1000ffe1  pop     esi
1000ffe2  pop     ecx
1000ffe3  pop     ebx
1000ffe4  pop     edi
1000ffe5  pop     esi
1000ffe6  pop     ebx
1000ffe7  pop     ebp
1000ffe8  ret     

; ---- sub_1000fff0  0x1000fff0, 919 bytes
1000fff0  push    ebp
1000fff1  mov     ebp, esp
1000fff3  mov     eax, dword ptr [0x1014e54c]
1000fff8  push    ebx
1000fff9  mov     dword ptr [0x1014e5d8], eax
1000fffe  xor     eax, eax
10010000  push    esi
10010001  push    edi
10010002  mov     dword ptr [0x1014e510], eax
10010007  mov     dword ptr [0x1014e514], eax
1001000c  mov     dword ptr [0x1014e588], eax
10010011  mov     dword ptr [0x1014e58c], eax
10010016  push    ebx
10010017  push    ecx
10010018  push    esi
10010019  push    edi
1001001a  mov     ebx, dword ptr [ebp + 8]
1001001d  mov     ecx, dword ptr [ebp + 0xc]
10010020  mov     eax, dword ptr [ebx]
10010022  mov     edx, dword ptr [ecx]
10010024  sub     edx, eax
10010026  jle     0x1001037e
1001002c  mov     esi, eax
1001002e  inc     edx
1001002f  shl     eax, 1
10010031  add     dword ptr [0x1014e5d8], eax
10010037  test    esi, 1
1001003d  je      0x1001016b
10010043  fld     dword ptr [ebx + 0x10]
10010046  fmul    dword ptr [0x1002e27c]
1001004c  fld     dword ptr [ebx + 0x14]
1001004f  fmul    dword ptr [0x1002e27c]
10010055  fld     dword ptr [ebx + 0x1c]
10010058  fld     dword ptr [ebx + 0x20]
1001005b  fld     dword ptr [ebx + 0x24]
1001005e  fxch    st(4)
10010060  fistp   dword ptr [0x10088684]
10010066  fxch    st(2)
10010068  fistp   dword ptr [0x10088688]
1001006e  mov     dword ptr [0x1014e4fc], edx
10010074  mov     ecx, dword ptr [0x1014e5b4]
1001007a  mov     ebx, dword ptr [0x1014e564]
10010080  mov     esi, dword ptr [0x1014e5ac]
10010086  mov     edi, dword ptr [0x10088688]
1001008c  mov     edx, dword ptr [0x10088684]
10010092  shr     edi, cl
10010094  shr     edx, 0x10
10010097  xor     eax, eax
10010099  and     edi, ebx
1001009b  and     edx, esi
1001009d  add     edi, edx
1001009f  add     edi, dword ptr [0x1014e56c]
100100a5  mov     ax, word ptr [edi*2]
100100ad  mov     ebx, eax
100100af  and     eax, 0xf800f800
100100b4  mov     ecx, ebx
100100b6  and     ebx, 0x7e007e0
100100bc  mov     dword ptr [0x1014e588], eax
100100c1  and     ecx, 0x1f001f
100100c7  mov     dword ptr [0x1014e510], ebx
100100cd  mov     dword ptr [0x1014e548], ecx
100100d3  fimul   dword ptr [0x1014e588]
100100d9  fxch    st(1)
100100db  fimul   dword ptr [0x1014e510]
100100e1  fxch    st(1)
100100e3  fadd    qword ptr [0x1014e5d0]
100100e9  fxch    st(2)
100100eb  fimul   dword ptr [0x1014e548]
100100f1  fxch    st(1)
100100f3  fadd    qword ptr [0x1014e5d0]
100100f9  fxch    st(2)
100100fb  fstp    qword ptr [0x1014e4b0]
10010101  fadd    qword ptr [0x1014e5d0]
10010107  fxch    st(1)
10010109  fstp    qword ptr [0x1014e500]
1001010f  mov     edx, dword ptr [0x1014e4b0]
10010115  mov     eax, dword ptr [0x1014e500]
1001011a  and     edx, 0xf800f800
10010120  and     eax, 0x7e007e0
10010125  fstp    qword ptr [0x1014e4b0]
1001012b  mov     ecx, dword ptr [0x1014e5d8]
10010131  mov     ebx, dword ptr [0x1014e4b0]
10010137  and     ebx, 0x1f001f
1001013d  or      edx, eax
1001013f  add     dword ptr [0x1014e5d8], 2
10010146  or      edx, ebx
10010148  mov     ebx, dword ptr [ebp + 8]
1001014b  mov     word ptr [ecx], dx
1001014e  mov     edx, dword ptr [0x1014e4fc]
10010154  mov     ecx, dword ptr [ebp + 0xc]
10010157  dec     edx
10010158  je      0x1001037e
1001015e  mov     esi, edx
10010160  and     esi, 1
10010163  sub     edx, esi
10010165  je      0x1001037e
1001016b  mov     dword ptr [0x1014e4fc], edx
10010171  shr     edx, 1
10010173  fild    dword ptr [0x1014e4fc]
10010179  mov     dword ptr [0x1014e4fc], edx
1001017f  fld     dword ptr [ecx + 0x10]
10010182  fld     dword ptr [ebx + 0x10]
10010185  fsub    st(1), st(0)
10010187  fld     dword ptr [ecx + 0x14]
1001018a  fxch    st(1)
1001018c  fmul    dword ptr [0x1002e27c]
10010192  fld     dword ptr [ebx + 0x14]
10010195  fsub    st(2), st(0)
10010197  fild    dword ptr [ecx + 0x44]
1001019a  fxch    st(3)
1001019c  fmul    dword ptr [0x1002e27c]
100101a2  fild    dword ptr [ebx + 0x44]
100101a5  fsub    st(4), st(0)
100101a7  fxch    st(5)
100101a9  fmul    dword ptr [0x1002e27c]
100101af  fxch    st(2)
100101b1  fmul    dword ptr [0x1002e27c]
100101b7  fxch    st(3)
100101b9  fistp   dword ptr [0x10088684]
100101bf  fxch    st(2)
100101c1  fistp   dword ptr [0x10088688]
100101c7  fld1    
100101c9  fdivrp  st(5)
100101cb  fmul    st(4)
100101cd  fild    dword ptr [ecx + 0x48]
100101d0  fild    dword ptr [ebx + 0x48]
100101d3  fsub    st(1), st(0)
100101d5  fxch    st(2)
100101d7  fistp   dword ptr [0x10088690]
100101dd  fild    dword ptr [ecx + 0x4c]
100101e0  fild    dword ptr [ebx + 0x4c]
100101e3  fsub    st(1), st(0)
100101e5  fxch    st(4)
100101e7  fmul    st(7)
100101e9  fxch    st(7)
100101eb  fmul    dword ptr [0x1002a224]
100101f1  fxch    st(7)
100101f3  fxch    st(5)
100101f5  fmul    st(7)
100101f7  frndint 
100101f9  fxch    st(2)
100101fb  fmul    st(7)
100101fd  frndint 
100101ff  fxch    st(7)
10010201  fmulp   st(1)
10010203  frndint 
10010205  fxch    st(4)
10010207  fistp   dword ptr [0x10088694]
1001020d  push    ebp
1001020e  mov     ecx, dword ptr [0x1014e5b4]
10010214  mov     ebx, dword ptr [0x1014e564]
1001021a  mov     ebp, dword ptr [0x1014e5ac]
10010220  mov     edi, dword ptr [0x10088688]
10010226  mov     edx, dword ptr [0x10088684]
1001022c  mov     esi, edi
1001022e  mov     eax, edx
10010230  shr     edi, cl
10010232  add     esi, dword ptr [0x10088694]
10010238  shr     edx, 0x10
1001023b  add     eax, dword ptr [0x10088690]
10010241  and     edi, ebx
10010243  and     edx, ebp
10010245  add     edi, edx
10010247  mov     edx, eax
10010249  add     edi, dword ptr [0x1014e56c]
1001024f  add     eax, dword ptr [0x10088690]
10010255  mov     dword ptr [0x10088684], eax
1001025a  mov     ax, word ptr [edi*2]
10010262  mov     edi, esi
10010264  add     esi, dword ptr [0x10088694]
1001026a  shr     edx, 0x10
1001026d  mov     dword ptr [0x10088688], esi
10010273  shr     edi, cl
10010275  and     edx, ebp
10010277  mov     esi, dword ptr [0x1014e56c]
1001027d  and     edi, ebx
1001027f  shl     eax, 0x10
10010282  add     esi, edx
10010284  add     esi, edi
10010286  mov     ax, word ptr [esi*2]
1001028e  mov     ebx, eax
10010290  and     eax, 0xf800f800
10010295  mov     ecx, ebx
10010297  and     ebx, 0x7e007e0
1001029d  mov     dword ptr [0x1014e588], eax
100102a2  and     ecx, 0x1f001f
100102a8  mov     dword ptr [0x1014e510], ebx
100102ae  mov     dword ptr [0x1014e548], ecx
100102b4  fild    qword ptr [0x1014e588]
100102ba  fmul    st(5)
100102bc  fild    qword ptr [0x1014e510]
100102c2  fmul    st(3)
100102c4  fxch    st(6)
100102c6  fadd    st(2)
100102c8  fxch    st(3)
100102ca  fadd    st(7)
100102cc  fxch    st(6)
100102ce  fadd    qword ptr [0x1014e5d0]
100102d4  fxch    st(1)
100102d6  fadd    qword ptr [0x1014e5d0]
100102dc  fxch    st(1)
100102de  fstp    qword ptr [0x1014e4b0]
100102e4  fstp    qword ptr [0x1014e500]
100102ea  mov     edx, dword ptr [0x1014e4b0]
100102f0  mov     eax, dword ptr [0x1014e500]
100102f5  fild    dword ptr [0x1014e548]
100102fb  fmul    st(3)
100102fd  fxch    st(3)
100102ff  fadd    st(4)
10010301  fxch    st(3)
10010303  fadd    qword ptr [0x1014e5d0]
10010309  and     edx, 0x7e007e0
1001030f  and     eax, 0xf800f800
10010314  fstp    qword ptr [0x1014e4b0]
1001031a  fstp    qword ptr [0x1014e500]
10010320  mov     edi, edx
10010322  mov     ebx, dword ptr [0x1014e4b0]
10010328  or      edi, eax
1001032a  mov     ebp, dword ptr [0x1014e5d8]
10010330  and     ebx, 0x1f001f
10010336  fxch    st(3)
10010338  or      edi, ebx
1001033a  fld     qword ptr [0x1014e500]
10010340  rol     edi, 0x10
10010343  add     dword ptr [0x1014e5d8], 4
1001034a  mov     dword ptr [ebp], edi
1001034d  dec     dword ptr [0x1014e4fc]
10010353  jne     0x1001020e
10010359  pop     ebp
1001035a  fstp    dword ptr [0x10088684]
10010360  fstp    dword ptr [0x10088688]
10010366  fstp    dword ptr [0x10088684]
1001036c  fstp    dword ptr [0x10088688]
10010372  fstp    dword ptr [0x10088684]
10010378  fstp    dword ptr [0x10088688]
1001037e  pop     edi
1001037f  pop     esi
10010380  pop     ecx
10010381  pop     ebx
10010382  pop     edi
10010383  pop     esi
10010384  pop     ebx
10010385  pop     ebp
10010386  ret     

; ---- sub_10010390  0x10010390, 949 bytes
10010390  push    ebp
10010391  mov     ebp, esp
10010393  mov     eax, dword ptr [0x1014e54c]
10010398  push    ebx
10010399  mov     dword ptr [0x1014e5d8], eax
1001039e  xor     eax, eax
100103a0  push    esi
100103a1  push    edi
100103a2  mov     dword ptr [0x1014e510], eax
100103a7  mov     dword ptr [0x1014e514], eax
100103ac  mov     dword ptr [0x1014e588], eax
100103b1  mov     dword ptr [0x1014e58c], eax
100103b6  push    ebx
100103b7  push    ecx
100103b8  push    esi
100103b9  push    edi
100103ba  mov     ebx, dword ptr [ebp + 8]
100103bd  mov     ecx, dword ptr [ebp + 0xc]
100103c0  mov     eax, dword ptr [ebx]
100103c2  mov     edx, dword ptr [ecx]
100103c4  sub     edx, eax
100103c6  jle     0x1001073c
100103cc  mov     esi, eax
100103ce  inc     edx
100103cf  shl     eax, 1
100103d1  add     dword ptr [0x1014e5d8], eax
100103d7  test    esi, 1
100103dd  je      0x1001051b
100103e3  fld     dword ptr [ebx + 0x10]
100103e6  fmul    dword ptr [0x1002e27c]
100103ec  fld     dword ptr [ebx + 0x14]
100103ef  fmul    dword ptr [0x1002e27c]
100103f5  fild    dword ptr [ebx + 0x44]
100103f8  fild    dword ptr [ebx + 0x48]
100103fb  fild    dword ptr [ebx + 0x4c]
100103fe  fxch    st(4)
10010400  fistp   dword ptr [0x10088684]
10010406  fxch    st(2)
10010408  fistp   dword ptr [0x10088688]
1001040e  mov     dword ptr [0x1014e4fc], edx
10010414  mov     ecx, dword ptr [0x1014e5b4]
1001041a  mov     ebx, dword ptr [0x1014e564]
10010420  mov     esi, dword ptr [0x1014e5ac]
10010426  mov     edi, dword ptr [0x10088688]
1001042c  mov     edx, dword ptr [0x10088684]
10010432  shr     edi, cl
10010434  shr     edx, 0x10
10010437  xor     eax, eax
10010439  and     edi, ebx
1001043b  and     edx, esi
1001043d  add     edi, edx
1001043f  add     edi, dword ptr [0x1014e56c]
10010445  mov     ax, word ptr [edi*2]
1001044d  mov     word ptr [0x1014e544], ax
10010453  mov     ebx, eax
10010455  and     eax, 0xf800f800
1001045a  mov     ecx, ebx
1001045c  and     ebx, 0x7e007e0
10010462  mov     dword ptr [0x1014e588], eax
10010467  and     ecx, 0x1f001f
1001046d  mov     dword ptr [0x1014e510], ebx
10010473  mov     dword ptr [0x1014e548], ecx
10010479  fimul   dword ptr [0x1014e588]
1001047f  fxch    st(1)
10010481  fimul   dword ptr [0x1014e510]
10010487  fxch    st(1)
10010489  fadd    qword ptr [0x1014e5d0]
1001048f  fxch    st(2)
10010491  fimul   dword ptr [0x1014e548]
10010497  fxch    st(1)
10010499  fadd    qword ptr [0x1014e5d0]
1001049f  fxch    st(2)
100104a1  fstp    qword ptr [0x1014e4b0]
100104a7  fadd    qword ptr [0x1014e5d0]
100104ad  fxch    st(1)
100104af  fstp    qword ptr [0x1014e500]
100104b5  mov     edx, dword ptr [0x1014e4b0]
100104bb  mov     eax, dword ptr [0x1014e500]
100104c0  and     edx, 0xf800f800
100104c6  and     eax, 0x7e007e0
100104cb  fstp    qword ptr [0x1014e4b0]
100104d1  mov     ecx, dword ptr [0x1014e5d8]
100104d7  mov     ebx, dword ptr [0x1014e4b0]
100104dd  and     ebx, 0x1f001f
100104e3  or      edx, eax
100104e5  add     dword ptr [0x1014e5d8], 2
100104ec  or      edx, ebx
100104ee  mov     ebx, dword ptr [ebp + 8]
100104f1  cmp     word ptr [0x1014e544], 1
100104f9  je      0x100104fe
100104fb  mov     word ptr [ecx], dx
100104fe  mov     edx, dword ptr [0x1014e4fc]
10010504  mov     ecx, dword ptr [ebp + 0xc]
10010507  dec     edx
10010508  je      0x1001073c
1001050e  mov     esi, edx
10010510  and     esi, 1
10010513  sub     edx, esi
10010515  je      0x1001073c
1001051b  mov     dword ptr [0x1014e4fc], edx
10010521  shr     edx, 1
10010523  fild    dword ptr [0x1014e4fc]
10010529  mov     dword ptr [0x1014e4fc], edx
1001052f  fld     dword ptr [ecx + 0x10]
10010532  fld     dword ptr [ebx + 0x10]
10010535  fsub    st(1), st(0)
10010537  fld     dword ptr [ecx + 0x14]
1001053a  fxch    st(1)
1001053c  fmul    dword ptr [0x1002e27c]
10010542  fld     dword ptr [ebx + 0x14]
10010545  fsub    st(2), st(0)
10010547  fild    dword ptr [ecx + 0x44]
1001054a  fxch    st(3)
1001054c  fmul    dword ptr [0x1002e27c]
10010552  fild    dword ptr [ebx + 0x44]
10010555  fsub    st(4), st(0)
10010557  fxch    st(5)
10010559  fmul    dword ptr [0x1002e27c]
1001055f  fxch    st(2)
10010561  fmul    dword ptr [0x1002e27c]
10010567  fxch    st(3)
10010569  fistp   dword ptr [0x10088684]
1001056f  fxch    st(2)
10010571  fistp   dword ptr [0x10088688]
10010577  fld1    
10010579  fdivrp  st(5)
1001057b  fmul    st(4)
1001057d  fild    dword ptr [ecx + 0x48]
10010580  fild    dword ptr [ebx + 0x48]
10010583  fsub    st(1), st(0)
10010585  fxch    st(2)
10010587  fistp   dword ptr [0x10088690]
1001058d  fild    dword ptr [ecx + 0x4c]
10010590  fild    dword ptr [ebx + 0x4c]
10010593  fsub    st(1), st(0)
10010595  fxch    st(4)
10010597  fmul    st(7)
10010599  fxch    st(7)
1001059b  fmul    dword ptr [0x1002a224]
100105a1  fxch    st(7)
100105a3  fxch    st(5)
100105a5  fmul    st(7)
100105a7  frndint 
100105a9  fxch    st(2)
100105ab  fmul    st(7)
100105ad  frndint 
100105af  fxch    st(7)
100105b1  fmulp   st(1)
100105b3  frndint 
100105b5  fxch    st(4)
100105b7  fistp   dword ptr [0x10088694]
100105bd  push    ebp
100105be  mov     ecx, dword ptr [0x1014e5b4]
100105c4  mov     ebx, dword ptr [0x1014e564]
100105ca  mov     ebp, dword ptr [0x1014e5ac]
100105d0  mov     edi, dword ptr [0x10088688]
100105d6  mov     edx, dword ptr [0x10088684]
100105dc  mov     esi, edi
100105de  mov     eax, edx
100105e0  shr     edi, cl
100105e2  add     esi, dword ptr [0x10088694]
100105e8  shr     edx, 0x10
100105eb  add     eax, dword ptr [0x10088690]
100105f1  and     edi, ebx
100105f3  and     edx, ebp
100105f5  add     edi, edx
100105f7  mov     edx, eax
100105f9  add     edi, dword ptr [0x1014e56c]
100105ff  add     eax, dword ptr [0x10088690]
10010605  mov     dword ptr [0x10088684], eax
1001060a  mov     ax, word ptr [edi*2]
10010612  mov     edi, esi
10010614  add     esi, dword ptr [0x10088694]
1001061a  shr     edx, 0x10
1001061d  mov     dword ptr [0x10088688], esi
10010623  shr     edi, cl
10010625  and     edx, ebp
10010627  mov     esi, dword ptr [0x1014e56c]
1001062d  and     edi, ebx
1001062f  shl     eax, 0x10
10010632  add     esi, edx
10010634  add     esi, edi
10010636  mov     ax, word ptr [esi*2]
1001063e  mov     dword ptr [0x1014e544], eax
10010643  mov     ebx, eax
10010645  and     eax, 0xf800f800
1001064a  mov     ecx, ebx
1001064c  and     ebx, 0x7e007e0
10010652  mov     dword ptr [0x1014e588], eax
10010657  and     ecx, 0x1f001f
1001065d  mov     dword ptr [0x1014e510], ebx
10010663  mov     dword ptr [0x1014e548], ecx
10010669  fild    qword ptr [0x1014e588]
1001066f  fmul    st(5)
10010671  fild    qword ptr [0x1014e510]
10010677  fmul    st(3)
10010679  fxch    st(6)
1001067b  fadd    st(2)
1001067d  fxch    st(3)
1001067f  fadd    st(7)
10010681  fxch    st(6)
10010683  fadd    qword ptr [0x1014e5d0]
10010689  fxch    st(1)
1001068b  fadd    qword ptr [0x1014e5d0]
10010691  fxch    st(1)
10010693  fstp    qword ptr [0x1014e4b0]
10010699  fstp    qword ptr [0x1014e500]
1001069f  mov     edx, dword ptr [0x1014e4b0]
100106a5  mov     eax, dword ptr [0x1014e500]
100106aa  fild    dword ptr [0x1014e548]
100106b0  fmul    st(3)
100106b2  fxch    st(3)
100106b4  fadd    st(4)
100106b6  fxch    st(3)
100106b8  fadd    qword ptr [0x1014e5d0]
100106be  and     edx, 0x7e007e0
100106c4  and     eax, 0xf800f800
100106c9  fstp    qword ptr [0x1014e4b0]
100106cf  fstp    qword ptr [0x1014e500]
100106d5  mov     edi, edx
100106d7  mov     ebx, dword ptr [0x1014e4b0]
100106dd  or      edi, eax
100106df  mov     ebp, dword ptr [0x1014e5d8]
100106e5  and     ebx, 0x1f001f
100106eb  fxch    st(3)
100106ed  fld     qword ptr [0x1014e500]
100106f3  or      edi, ebx
100106f5  add     dword ptr [0x1014e5d8], 4
100106fc  cmp     dword ptr [0x1014e544], 0x10001
10010706  je      0x1001070b
10010708  mov     dword ptr [ebp], edi
1001070b  dec     dword ptr [0x1014e4fc]
10010711  jne     0x100105be
10010717  pop     ebp
10010718  fstp    dword ptr [0x10088684]
1001071e  fstp    dword ptr [0x10088688]
10010724  fstp    dword ptr [0x10088684]
1001072a  fstp    dword ptr [0x10088688]
10010730  fstp    dword ptr [0x10088684]
10010736  fstp    dword ptr [0x10088688]
1001073c  pop     edi
1001073d  pop     esi
1001073e  pop     ecx
1001073f  pop     ebx
10010740  pop     edi
10010741  pop     esi
10010742  pop     ebx
10010743  pop     ebp
10010744  ret     

; ---- sub_10010750  0x10010750, 1052 bytes
10010750  push    ebp
10010751  mov     ebp, esp
10010753  mov     eax, dword ptr [0x1014e54c]
10010758  push    ebx
10010759  mov     dword ptr [0x1014e5d8], eax
1001075e  xor     eax, eax
10010760  push    esi
10010761  push    edi
10010762  mov     dword ptr [0x1014e510], eax
10010767  mov     dword ptr [0x1014e514], eax
1001076c  mov     dword ptr [0x1014e588], eax
10010771  mov     dword ptr [0x1014e58c], eax
10010776  push    ebx
10010777  push    ecx
10010778  push    esi
10010779  push    edi
1001077a  mov     ebx, dword ptr [ebp + 8]
1001077d  mov     ecx, dword ptr [ebp + 0xc]
10010780  mov     eax, dword ptr [ebx]
10010782  mov     edx, dword ptr [ecx]
10010784  sub     edx, eax
10010786  jle     0x10010b63
1001078c  mov     esi, eax
1001078e  inc     edx
1001078f  shl     eax, 1
10010791  add     dword ptr [0x1014e5d8], eax
10010797  add     dword ptr [0x10067a04], eax
1001079d  test    esi, 1
100107a3  je      0x100108f7
100107a9  fld     dword ptr [ebx + 0x10]
100107ac  fmul    dword ptr [0x1002e27c]
100107b2  fld     dword ptr [ebx + 0x14]
100107b5  fmul    dword ptr [0x1002e27c]
100107bb  fild    dword ptr [ebx + 0x44]
100107be  fild    dword ptr [ebx + 0x48]
100107c1  fild    dword ptr [ebx + 0x4c]
100107c4  fxch    st(4)
100107c6  fistp   dword ptr [0x10088684]
100107cc  fxch    st(2)
100107ce  fistp   dword ptr [0x10088688]
100107d4  fld     dword ptr [ebx + 0x18]
100107d7  fistp   dword ptr [0x1008868c]
100107dd  mov     dword ptr [0x1014e4fc], edx
100107e3  mov     ecx, dword ptr [0x1014e5b4]
100107e9  mov     ebx, dword ptr [0x1014e564]
100107ef  mov     esi, dword ptr [0x1014e5ac]
100107f5  mov     edi, dword ptr [0x10088688]
100107fb  mov     edx, dword ptr [0x10088684]
10010801  shr     edi, cl
10010803  shr     edx, 0x10
10010806  xor     eax, eax
10010808  and     edi, ebx
1001080a  and     edx, esi
1001080c  add     edi, edx
1001080e  add     edi, dword ptr [0x1014e56c]
10010814  mov     ax, word ptr [edi*2]
1001081c  mov     ebx, eax
1001081e  and     eax, 0xf800f800
10010823  mov     ecx, ebx
10010825  and     ebx, 0x7e007e0
1001082b  mov     dword ptr [0x1014e588], eax
10010830  and     ecx, 0x1f001f
10010836  mov     dword ptr [0x1014e510], ebx
1001083c  mov     dword ptr [0x1014e548], ecx
10010842  fimul   dword ptr [0x1014e588]
10010848  fxch    st(1)
1001084a  fimul   dword ptr [0x1014e510]
10010850  fxch    st(1)
10010852  fadd    qword ptr [0x1014e5d0]
10010858  fxch    st(2)
1001085a  fimul   dword ptr [0x1014e548]
10010860  fxch    st(1)
10010862  fadd    qword ptr [0x1014e5d0]
10010868  fxch    st(2)
1001086a  fstp    qword ptr [0x1014e4b0]
10010870  fadd    qword ptr [0x1014e5d0]
10010876  fxch    st(1)
10010878  fstp    qword ptr [0x1014e500]
1001087e  mov     edx, dword ptr [0x1014e4b0]
10010884  mov     eax, dword ptr [0x1014e500]
10010889  and     edx, 0xf800f800
1001088f  and     eax, 0x7e007e0
10010894  fstp    qword ptr [0x1014e4b0]
1001089a  mov     ecx, dword ptr [0x1014e5d8]
100108a0  mov     ebx, dword ptr [0x1014e4b0]
100108a6  mov     esi, dword ptr [0x1008868c]
100108ac  and     ebx, 0x1f001f
100108b2  shr     esi, 0x10
100108b5  or      edx, eax
100108b7  mov     eax, dword ptr [0x10067a04]
100108bc  add     dword ptr [0x1014e5d8], 2
100108c3  cmp     word ptr [eax], si
100108c6  jg      0x100108d0
100108c8  or      edx, ebx
100108ca  mov     word ptr [eax], si
100108cd  mov     word ptr [ecx], dx
100108d0  mov     ebx, dword ptr [ebp + 8]
100108d3  mov     edx, dword ptr [0x1014e4fc]
100108d9  add     dword ptr [0x10067a04], 2
100108e0  mov     ecx, dword ptr [ebp + 0xc]
100108e3  dec     edx
100108e4  je      0x10010b63
100108ea  mov     esi, edx
100108ec  and     esi, 1
100108ef  sub     edx, esi
100108f1  je      0x10010b63
100108f7  mov     dword ptr [0x1014e4fc], edx
100108fd  shr     edx, 1
100108ff  fild    dword ptr [0x1014e4fc]
10010905  mov     dword ptr [0x1014e4fc], edx
1001090b  fld     dword ptr [ecx + 0x10]
1001090e  fld     dword ptr [ebx + 0x10]
10010911  fsub    st(1), st(0)
10010913  fld     dword ptr [ecx + 0x14]
10010916  fxch    st(1)
10010918  fmul    dword ptr [0x1002e27c]
1001091e  fld     dword ptr [ebx + 0x14]
10010921  fsub    st(2), st(0)
10010923  fild    dword ptr [ecx + 0x44]
10010926  fxch    st(3)
10010928  fmul    dword ptr [0x1002e27c]
1001092e  fild    dword ptr [ebx + 0x44]
10010931  fsub    st(4), st(0)
10010933  fxch    st(5)
10010935  fmul    dword ptr [0x1002e27c]
1001093b  fxch    st(2)
1001093d  fmul    dword ptr [0x1002e27c]
10010943  fxch    st(3)
10010945  fistp   dword ptr [0x10088684]
1001094b  fxch    st(2)
1001094d  fistp   dword ptr [0x10088688]
10010953  fld1    
10010955  fdivrp  st(5)
10010957  fmul    st(4)
10010959  fild    dword ptr [ecx + 0x48]
1001095c  fild    dword ptr [ebx + 0x48]
1001095f  fsub    st(1), st(0)
10010961  fxch    st(2)
10010963  fistp   dword ptr [0x10088690]
10010969  fild    dword ptr [ecx + 0x4c]
1001096c  fild    dword ptr [ebx + 0x4c]
1001096f  fsub    st(1), st(0)
10010971  fxch    st(4)
10010973  fmul    st(7)
10010975  fxch    st(7)
10010977  fmul    dword ptr [0x1002a224]
1001097d  fxch    st(7)
1001097f  fxch    st(5)
10010981  fmul    st(7)
10010983  frndint 
10010985  fxch    st(2)
10010987  fmul    st(7)
10010989  frndint 
1001098b  fxch    st(1)
1001098d  fmul    st(7)
1001098f  frndint 
10010991  fxch    st(5)
10010993  fistp   dword ptr [0x10088694]
10010999  fld     dword ptr [ecx + 0x18]
1001099c  fsub    dword ptr [ebx + 0x18]
1001099f  fxch    st(7)
100109a1  fmulp   st(7)
100109a3  fld     dword ptr [ebx + 0x18]
100109a6  fxch    st(7)
100109a8  fistp   dword ptr [0x1008869c]
100109ae  fxch    st(6)
100109b0  fistp   dword ptr [0x1008868c]
100109b6  push    ebp
100109b7  mov     ebx, dword ptr [0x1008869c]
100109bd  add     dword ptr [0x1008868c], ebx
100109c3  mov     ecx, dword ptr [0x1014e5b4]
100109c9  mov     edi, dword ptr [0x1008868c]
100109cf  shr     edi, 0x10
100109d2  mov     ebx, dword ptr [0x1014e564]
100109d8  mov     ebp, dword ptr [0x1014e5ac]
100109de  mov     edx, dword ptr [0x10088684]
100109e4  mov     word ptr [0x10088698], di
100109eb  mov     eax, edx
100109ed  shr     edx, 0x10
100109f0  mov     edi, dword ptr [0x10088688]
100109f6  add     eax, dword ptr [0x10088690]
100109fc  mov     esi, edi
100109fe  shr     edi, cl
10010a00  add     esi, dword ptr [0x10088694]
10010a06  and     edi, ebx
10010a08  and     edx, ebp
10010a0a  add     edi, edx
10010a0c  mov     edx, eax
10010a0e  add     edi, dword ptr [0x1014e56c]
10010a14  add     eax, dword ptr [0x10088690]
10010a1a  mov     dword ptr [0x10088684], eax
10010a1f  mov     ax, word ptr [edi*2]
10010a27  mov     edi, esi
10010a29  add     esi, dword ptr [0x10088694]
10010a2f  shr     edx, 0x10
10010a32  mov     dword ptr [0x10088688], esi
10010a38  shr     edi, cl
10010a3a  and     edx, ebp
10010a3c  mov     esi, dword ptr [0x1014e56c]
10010a42  and     edi, ebx
10010a44  shl     eax, 0x10
10010a47  add     esi, edx
10010a49  add     esi, edi
10010a4b  mov     ax, word ptr [esi*2]
10010a53  mov     ebx, eax
10010a55  and     eax, 0xf800f800
10010a5a  mov     ecx, ebx
10010a5c  and     ebx, 0x7e007e0
10010a62  mov     dword ptr [0x1014e588], eax
10010a67  and     ecx, 0x1f001f
10010a6d  mov     dword ptr [0x1014e510], ebx
10010a73  mov     dword ptr [0x1014e548], ecx
10010a79  fild    qword ptr [0x1014e588]
10010a7f  fmul    st(5)
10010a81  fild    qword ptr [0x1014e510]
10010a87  fmul    st(3)
10010a89  fxch    st(6)
10010a8b  fadd    st(2)
10010a8d  fxch    st(3)
10010a8f  fadd    st(7)
10010a91  fxch    st(6)
10010a93  fadd    qword ptr [0x1014e5d0]
10010a99  fxch    st(1)
10010a9b  fadd    qword ptr [0x1014e5d0]
10010aa1  fxch    st(1)
10010aa3  fstp    qword ptr [0x1014e4b0]
10010aa9  fstp    qword ptr [0x1014e500]
10010aaf  mov     edx, dword ptr [0x1014e4b0]
10010ab5  mov     eax, dword ptr [0x1014e500]
10010aba  fild    dword ptr [0x1014e548]
10010ac0  fmul    st(3)
10010ac2  fxch    st(3)
10010ac4  fadd    st(4)
10010ac6  fxch    st(3)
10010ac8  fadd    qword ptr [0x1014e5d0]
10010ace  and     edx, 0x7e007e0
10010ad4  and     eax, 0xf800f800
10010ad9  fstp    qword ptr [0x1014e4b0]
10010adf  fstp    qword ptr [0x1014e500]
10010ae5  mov     edi, edx
10010ae7  mov     ebx, dword ptr [0x1014e4b0]
10010aed  or      edi, eax
10010aef  mov     ebp, dword ptr [0x1014e5d8]
10010af5  and     ebx, 0x1f001f
10010afb  fxch    st(3)
10010afd  fld     qword ptr [0x1014e500]
10010b03  mov     si, word ptr [0x10088698]
10010b0a  add     dword ptr [0x1014e5d8], 4
10010b11  mov     ecx, dword ptr [0x10067a04]
10010b17  or      edi, ebx
10010b19  cmp     word ptr [ecx], si
10010b1c  jg      0x10010b2b
10010b1e  rol     edi, 0x10
10010b21  mov     word ptr [ecx], si
10010b24  mov     dword ptr [ebp], edi
10010b27  mov     word ptr [ecx + 2], si
10010b2b  add     dword ptr [0x10067a04], 4
10010b32  dec     dword ptr [0x1014e4fc]
10010b38  jne     0x100109b7
10010b3e  pop     ebp
10010b3f  fstp    dword ptr [0x10088684]
10010b45  fstp    dword ptr [0x10088688]
10010b4b  fstp    dword ptr [0x10088684]
10010b51  fstp    dword ptr [0x10088688]
10010b57  fstp    dword ptr [0x10088684]
10010b5d  fstp    dword ptr [0x10088688]
10010b63  pop     edi
10010b64  pop     esi
10010b65  pop     ecx
10010b66  pop     ebx
10010b67  pop     edi
10010b68  pop     esi
10010b69  pop     ebx
10010b6a  pop     ebp
10010b6b  ret     

; ---- sub_10010b70  0x10010b70, 1042 bytes
10010b70  push    ebp
10010b71  mov     ebp, esp
10010b73  mov     eax, dword ptr [0x1014e54c]
10010b78  push    ebx
10010b79  mov     dword ptr [0x1014e5d8], eax
10010b7e  xor     eax, eax
10010b80  push    esi
10010b81  push    edi
10010b82  mov     dword ptr [0x1014e510], eax
10010b87  mov     dword ptr [0x1014e514], eax
10010b8c  mov     dword ptr [0x1014e588], eax
10010b91  mov     dword ptr [0x1014e58c], eax
10010b96  push    ebx
10010b97  push    ecx
10010b98  push    esi
10010b99  push    edi
10010b9a  mov     ebx, dword ptr [ebp + 8]
10010b9d  mov     ecx, dword ptr [ebp + 0xc]
10010ba0  mov     eax, dword ptr [ebx]
10010ba2  mov     edx, dword ptr [ecx]
10010ba4  sub     edx, eax
10010ba6  jle     0x10010f79
10010bac  mov     esi, eax
10010bae  inc     edx
10010baf  shl     eax, 1
10010bb1  add     dword ptr [0x1014e5d8], eax
10010bb7  add     dword ptr [0x10067a04], eax
10010bbd  test    esi, 1
10010bc3  je      0x10010d14
10010bc9  fld     dword ptr [ebx + 0x10]
10010bcc  fmul    dword ptr [0x1002e27c]
10010bd2  fld     dword ptr [ebx + 0x14]
10010bd5  fmul    dword ptr [0x1002e27c]
10010bdb  fild    dword ptr [ebx + 0x44]
10010bde  fild    dword ptr [ebx + 0x48]
10010be1  fild    dword ptr [ebx + 0x4c]
10010be4  fxch    st(4)
10010be6  fistp   dword ptr [0x10088684]
10010bec  fxch    st(2)
10010bee  fistp   dword ptr [0x10088688]
10010bf4  fld     dword ptr [ebx + 0x18]
10010bf7  fistp   dword ptr [0x1008868c]
10010bfd  mov     dword ptr [0x1014e4fc], edx
10010c03  mov     ecx, dword ptr [0x1014e5b4]
10010c09  mov     ebx, dword ptr [0x1014e564]
10010c0f  mov     esi, dword ptr [0x1014e5ac]
10010c15  mov     edi, dword ptr [0x10088688]
10010c1b  mov     edx, dword ptr [0x10088684]
10010c21  shr     edi, cl
10010c23  shr     edx, 0x10
10010c26  xor     eax, eax
10010c28  and     edi, ebx
10010c2a  and     edx, esi
10010c2c  add     edi, edx
10010c2e  add     edi, dword ptr [0x1014e56c]
10010c34  mov     ax, word ptr [edi*2]
10010c3c  mov     ebx, eax
10010c3e  and     eax, 0xf800f800
10010c43  mov     ecx, ebx
10010c45  and     ebx, 0x7e007e0
10010c4b  mov     dword ptr [0x1014e588], eax
10010c50  and     ecx, 0x1f001f
10010c56  mov     dword ptr [0x1014e510], ebx
10010c5c  mov     dword ptr [0x1014e548], ecx
10010c62  fimul   dword ptr [0x1014e588]
10010c68  fxch    st(1)
10010c6a  fimul   dword ptr [0x1014e510]
10010c70  fxch    st(1)
10010c72  fadd    qword ptr [0x1014e5d0]
10010c78  fxch    st(2)
10010c7a  fimul   dword ptr [0x1014e548]
10010c80  fxch    st(1)
10010c82  fadd    qword ptr [0x1014e5d0]
10010c88  fxch    st(2)
10010c8a  fstp    qword ptr [0x1014e4b0]
10010c90  fadd    qword ptr [0x1014e5d0]
10010c96  fxch    st(1)
10010c98  fstp    qword ptr [0x1014e500]
10010c9e  mov     edx, dword ptr [0x1014e4b0]
10010ca4  mov     eax, dword ptr [0x1014e500]
10010ca9  and     edx, 0xf800f800
10010caf  and     eax, 0x7e007e0
10010cb4  fstp    qword ptr [0x1014e4b0]
10010cba  mov     ecx, dword ptr [0x1014e5d8]
10010cc0  mov     ebx, dword ptr [0x1014e4b0]
10010cc6  mov     esi, dword ptr [0x1008868c]
10010ccc  and     ebx, 0x1f001f
10010cd2  shr     esi, 0x10
10010cd5  or      edx, eax
10010cd7  mov     eax, dword ptr [0x10067a04]
10010cdc  add     dword ptr [0x1014e5d8], 2
10010ce3  cmp     word ptr [eax], si
10010ce6  jg      0x10010ced
10010ce8  or      edx, ebx
10010cea  mov     word ptr [ecx], dx
10010ced  mov     ebx, dword ptr [ebp + 8]
10010cf0  mov     edx, dword ptr [0x1014e4fc]
10010cf6  add     dword ptr [0x10067a04], 2
10010cfd  mov     ecx, dword ptr [ebp + 0xc]
10010d00  dec     edx
10010d01  je      0x10010f79
10010d07  mov     esi, edx
10010d09  and     esi, 1
10010d0c  sub     edx, esi
10010d0e  je      0x10010f79
10010d14  mov     dword ptr [0x1014e4fc], edx
10010d1a  shr     edx, 1
10010d1c  fild    dword ptr [0x1014e4fc]
10010d22  mov     dword ptr [0x1014e4fc], edx
10010d28  fld     dword ptr [ecx + 0x10]
10010d2b  fld     dword ptr [ebx + 0x10]
10010d2e  fsub    st(1), st(0)
10010d30  fld     dword ptr [ecx + 0x14]
10010d33  fxch    st(1)
10010d35  fmul    dword ptr [0x1002e27c]
10010d3b  fld     dword ptr [ebx + 0x14]
10010d3e  fsub    st(2), st(0)
10010d40  fild    dword ptr [ecx + 0x44]
10010d43  fxch    st(3)
10010d45  fmul    dword ptr [0x1002e27c]
10010d4b  fild    dword ptr [ebx + 0x44]
10010d4e  fsub    st(4), st(0)
10010d50  fxch    st(5)
10010d52  fmul    dword ptr [0x1002e27c]
10010d58  fxch    st(2)
10010d5a  fmul    dword ptr [0x1002e27c]
10010d60  fxch    st(3)
10010d62  fistp   dword ptr [0x10088684]
10010d68  fxch    st(2)
10010d6a  fistp   dword ptr [0x10088688]
10010d70  fld1    
10010d72  fdivrp  st(5)
10010d74  fmul    st(4)
10010d76  fild    dword ptr [ecx + 0x48]
10010d79  fild    dword ptr [ebx + 0x48]
10010d7c  fsub    st(1), st(0)
10010d7e  fxch    st(2)
10010d80  fistp   dword ptr [0x10088690]
10010d86  fild    dword ptr [ecx + 0x4c]
10010d89  fild    dword ptr [ebx + 0x4c]
10010d8c  fsub    st(1), st(0)
10010d8e  fxch    st(4)
10010d90  fmul    st(7)
10010d92  fxch    st(7)
10010d94  fmul    dword ptr [0x1002a224]
10010d9a  fxch    st(7)
10010d9c  fxch    st(5)
10010d9e  fmul    st(7)
10010da0  frndint 
10010da2  fxch    st(2)
10010da4  fmul    st(7)
10010da6  frndint 
10010da8  fxch    st(1)
10010daa  fmul    st(7)
10010dac  frndint 
10010dae  fxch    st(5)
10010db0  fistp   dword ptr [0x10088694]
10010db6  fld     dword ptr [ecx + 0x18]
10010db9  fsub    dword ptr [ebx + 0x18]
10010dbc  fxch    st(7)
10010dbe  fmulp   st(7)
10010dc0  fld     dword ptr [ebx + 0x18]
10010dc3  fxch    st(7)
10010dc5  fistp   dword ptr [0x1008869c]
10010dcb  fxch    st(6)
10010dcd  fistp   dword ptr [0x1008868c]
10010dd3  push    ebp
10010dd4  mov     ebx, dword ptr [0x1008869c]
10010dda  add     dword ptr [0x1008868c], ebx
10010de0  mov     ecx, dword ptr [0x1014e5b4]
10010de6  mov     edi, dword ptr [0x1008868c]
10010dec  shr     edi, 0x10
10010def  mov     ebx, dword ptr [0x1014e564]
10010df5  mov     ebp, dword ptr [0x1014e5ac]
10010dfb  mov     edx, dword ptr [0x10088684]
10010e01  mov     word ptr [0x10088698], di
10010e08  mov     eax, edx
10010e0a  shr     edx, 0x10
10010e0d  mov     edi, dword ptr [0x10088688]
10010e13  add     eax, dword ptr [0x10088690]
10010e19  mov     esi, edi
10010e1b  shr     edi, cl
10010e1d  add     esi, dword ptr [0x10088694]
10010e23  and     edi, ebx
10010e25  and     edx, ebp
10010e27  add     edi, edx
10010e29  mov     edx, eax
10010e2b  add     edi, dword ptr [0x1014e56c]
10010e31  add     eax, dword ptr [0x10088690]
10010e37  mov     dword ptr [0x10088684], eax
10010e3c  mov     ax, word ptr [edi*2]
10010e44  mov     edi, esi
10010e46  add     esi, dword ptr [0x10088694]
10010e4c  shr     edx, 0x10
10010e4f  mov     dword ptr [0x10088688], esi
10010e55  shr     edi, cl
10010e57  and     edx, ebp
10010e59  mov     esi, dword ptr [0x1014e56c]
10010e5f  and     edi, ebx
10010e61  shl     eax, 0x10
10010e64  add     esi, edx
10010e66  add     esi, edi
10010e68  mov     ax, word ptr [esi*2]
10010e70  mov     ebx, eax
10010e72  and     eax, 0xf800f800
10010e77  mov     ecx, ebx
10010e79  and     ebx, 0x7e007e0
10010e7f  mov     dword ptr [0x1014e588], eax
10010e84  and     ecx, 0x1f001f
10010e8a  mov     dword ptr [0x1014e510], ebx
10010e90  mov     dword ptr [0x1014e548], ecx
10010e96  fild    qword ptr [0x1014e588]
10010e9c  fmul    st(5)
10010e9e  fild    qword ptr [0x1014e510]
10010ea4  fmul    st(3)
10010ea6  fxch    st(6)
10010ea8  fadd    st(2)
10010eaa  fxch    st(3)
10010eac  fadd    st(7)
10010eae  fxch    st(6)
10010eb0  fadd    qword ptr [0x1014e5d0]
10010eb6  fxch    st(1)
10010eb8  fadd    qword ptr [0x1014e5d0]
10010ebe  fxch    st(1)
10010ec0  fstp    qword ptr [0x1014e4b0]
10010ec6  fstp    qword ptr [0x1014e500]
10010ecc  mov     edx, dword ptr [0x1014e4b0]
10010ed2  mov     eax, dword ptr [0x1014e500]
10010ed7  fild    dword ptr [0x1014e548]
10010edd  fmul    st(3)
10010edf  fxch    st(3)
10010ee1  fadd    st(4)
10010ee3  fxch    st(3)
10010ee5  fadd    qword ptr [0x1014e5d0]
10010eeb  and     edx, 0x7e007e0
10010ef1  and     eax, 0xf800f800
10010ef6  fstp    qword ptr [0x1014e4b0]
10010efc  fstp    qword ptr [0x1014e500]
10010f02  mov     edi, edx
10010f04  mov     ebx, dword ptr [0x1014e4b0]
10010f0a  or      edi, eax
10010f0c  mov     ebp, dword ptr [0x1014e5d8]
10010f12  and     ebx, 0x1f001f
10010f18  fxch    st(3)
10010f1a  fld     qword ptr [0x1014e500]
10010f20  mov     si, word ptr [0x10088698]
10010f27  add     dword ptr [0x1014e5d8], 4
10010f2e  mov     ecx, dword ptr [0x10067a04]
10010f34  or      edi, ebx
10010f36  cmp     word ptr [ecx], si
10010f39  jg      0x10010f41
10010f3b  rol     edi, 0x10
10010f3e  mov     dword ptr [ebp], edi
10010f41  add     dword ptr [0x10067a04], 4
10010f48  dec     dword ptr [0x1014e4fc]
10010f4e  jne     0x10010dd4
10010f54  pop     ebp
10010f55  fstp    dword ptr [0x10088684]
10010f5b  fstp    dword ptr [0x10088688]
10010f61  fstp    dword ptr [0x10088684]
10010f67  fstp    dword ptr [0x10088688]
10010f6d  fstp    dword ptr [0x10088684]
10010f73  fstp    dword ptr [0x10088688]
10010f79  pop     edi
10010f7a  pop     esi
10010f7b  pop     ecx
10010f7c  pop     ebx
10010f7d  pop     edi
10010f7e  pop     esi
10010f7f  pop     ebx
10010f80  pop     ebp
10010f81  ret     

; ---- sub_10010f90  0x10010f90, 1042 bytes
10010f90  push    ebp
10010f91  mov     ebp, esp
10010f93  mov     eax, dword ptr [0x1014e54c]
10010f98  push    ebx
10010f99  mov     dword ptr [0x1014e5d8], eax
10010f9e  xor     eax, eax
10010fa0  push    esi
10010fa1  push    edi
10010fa2  mov     dword ptr [0x1014e510], eax
10010fa7  mov     dword ptr [0x1014e514], eax
10010fac  mov     dword ptr [0x1014e588], eax
10010fb1  mov     dword ptr [0x1014e58c], eax
10010fb6  push    ebx
10010fb7  push    ecx
10010fb8  push    esi
10010fb9  push    edi
10010fba  mov     ebx, dword ptr [ebp + 8]
10010fbd  mov     ecx, dword ptr [ebp + 0xc]
10010fc0  mov     eax, dword ptr [ebx]
10010fc2  mov     edx, dword ptr [ecx]
10010fc4  sub     edx, eax
10010fc6  jle     0x10011399
10010fcc  mov     esi, eax
10010fce  inc     edx
10010fcf  shl     eax, 1
10010fd1  add     dword ptr [0x1014e5d8], eax
10010fd7  add     dword ptr [0x10067a04], eax
10010fdd  test    esi, 1
10010fe3  je      0x10011132
10010fe9  fld     dword ptr [ebx + 0x10]
10010fec  fmul    dword ptr [0x1002e27c]
10010ff2  fld     dword ptr [ebx + 0x14]
10010ff5  fmul    dword ptr [0x1002e27c]
10010ffb  fild    dword ptr [ebx + 0x44]
10010ffe  fild    dword ptr [ebx + 0x48]
10011001  fild    dword ptr [ebx + 0x4c]
10011004  fxch    st(4)
10011006  fistp   dword ptr [0x10088684]
1001100c  fxch    st(2)
1001100e  fistp   dword ptr [0x10088688]
10011014  fld     dword ptr [ebx + 0x18]
10011017  fistp   dword ptr [0x1008868c]
1001101d  mov     dword ptr [0x1014e4fc], edx
10011023  mov     ecx, dword ptr [0x1014e5b4]
10011029  mov     ebx, dword ptr [0x1014e564]
1001102f  mov     esi, dword ptr [0x1014e5ac]
10011035  mov     edi, dword ptr [0x10088688]
1001103b  mov     edx, dword ptr [0x10088684]
10011041  shr     edi, cl
10011043  shr     edx, 0x10
10011046  xor     eax, eax
10011048  and     edi, ebx
1001104a  and     edx, esi
1001104c  add     edi, edx
1001104e  add     edi, dword ptr [0x1014e56c]
10011054  mov     ax, word ptr [edi*2]
1001105c  mov     ebx, eax
1001105e  and     eax, 0xf800f800
10011063  mov     ecx, ebx
10011065  and     ebx, 0x7e007e0
1001106b  mov     dword ptr [0x1014e588], eax
10011070  and     ecx, 0x1f001f
10011076  mov     dword ptr [0x1014e510], ebx
1001107c  mov     dword ptr [0x1014e548], ecx
10011082  fimul   dword ptr [0x1014e588]
10011088  fxch    st(1)
1001108a  fimul   dword ptr [0x1014e510]
10011090  fxch    st(1)
10011092  fadd    qword ptr [0x1014e5d0]
10011098  fxch    st(2)
1001109a  fimul   dword ptr [0x1014e548]
100110a0  fxch    st(1)
100110a2  fadd    qword ptr [0x1014e5d0]
100110a8  fxch    st(2)
100110aa  fstp    qword ptr [0x1014e4b0]
100110b0  fadd    qword ptr [0x1014e5d0]
100110b6  fxch    st(1)
100110b8  fstp    qword ptr [0x1014e500]
100110be  mov     edx, dword ptr [0x1014e4b0]
100110c4  mov     eax, dword ptr [0x1014e500]
100110c9  and     edx, 0xf800f800
100110cf  and     eax, 0x7e007e0
100110d4  fstp    qword ptr [0x1014e4b0]
100110da  mov     ecx, dword ptr [0x1014e5d8]
100110e0  mov     ebx, dword ptr [0x1014e4b0]
100110e6  mov     esi, dword ptr [0x1008868c]
100110ec  and     ebx, 0x1f001f
100110f2  shr     esi, 0x10
100110f5  or      edx, eax
100110f7  mov     eax, dword ptr [0x10067a04]
100110fc  add     dword ptr [0x1014e5d8], 2
10011103  or      edx, ebx
10011105  mov     word ptr [eax], si
10011108  mov     word ptr [ecx], dx
1001110b  mov     ebx, dword ptr [ebp + 8]
1001110e  mov     edx, dword ptr [0x1014e4fc]
10011114  add     dword ptr [0x10067a04], 2
1001111b  mov     ecx, dword ptr [ebp + 0xc]
1001111e  dec     edx
1001111f  je      0x10011399
10011125  mov     esi, edx
10011127  and     esi, 1
1001112a  sub     edx, esi
1001112c  je      0x10011399
10011132  mov     dword ptr [0x1014e4fc], edx
10011138  shr     edx, 1
1001113a  fild    dword ptr [0x1014e4fc]
10011140  mov     dword ptr [0x1014e4fc], edx
10011146  fld     dword ptr [ecx + 0x10]
10011149  fld     dword ptr [ebx + 0x10]
1001114c  fsub    st(1), st(0)
1001114e  fld     dword ptr [ecx + 0x14]
10011151  fxch    st(1)
10011153  fmul    dword ptr [0x1002e27c]
10011159  fld     dword ptr [ebx + 0x14]
1001115c  fsub    st(2), st(0)
1001115e  fild    dword ptr [ecx + 0x44]
10011161  fxch    st(3)
10011163  fmul    dword ptr [0x1002e27c]
10011169  fild    dword ptr [ebx + 0x44]
1001116c  fsub    st(4), st(0)
1001116e  fxch    st(5)
10011170  fmul    dword ptr [0x1002e27c]
10011176  fxch    st(2)
10011178  fmul    dword ptr [0x1002e27c]
1001117e  fxch    st(3)
10011180  fistp   dword ptr [0x10088684]
10011186  fxch    st(2)
10011188  fistp   dword ptr [0x10088688]
1001118e  fld1    
10011190  fdivrp  st(5)
10011192  fmul    st(4)
10011194  fild    dword ptr [ecx + 0x48]
10011197  fild    dword ptr [ebx + 0x48]
1001119a  fsub    st(1), st(0)
1001119c  fxch    st(2)
1001119e  fistp   dword ptr [0x10088690]
100111a4  fild    dword ptr [ecx + 0x4c]
100111a7  fild    dword ptr [ebx + 0x4c]
100111aa  fsub    st(1), st(0)
100111ac  fxch    st(4)
100111ae  fmul    st(7)
100111b0  fxch    st(7)
100111b2  fmul    dword ptr [0x1002a224]
100111b8  fxch    st(7)
100111ba  fxch    st(5)
100111bc  fmul    st(7)
100111be  frndint 
100111c0  fxch    st(2)
100111c2  fmul    st(7)
100111c4  frndint 
100111c6  fxch    st(1)
100111c8  fmul    st(7)
100111ca  frndint 
100111cc  fxch    st(5)
100111ce  fistp   dword ptr [0x10088694]
100111d4  fld     dword ptr [ecx + 0x18]
100111d7  fsub    dword ptr [ebx + 0x18]
100111da  fxch    st(7)
100111dc  fmulp   st(7)
100111de  fld     dword ptr [ebx + 0x18]
100111e1  fxch    st(7)
100111e3  fistp   dword ptr [0x1008869c]
100111e9  fxch    st(6)
100111eb  fistp   dword ptr [0x1008868c]
100111f1  push    ebp
100111f2  mov     ebx, dword ptr [0x1008869c]
100111f8  add     dword ptr [0x1008868c], ebx
100111fe  mov     ecx, dword ptr [0x1014e5b4]
10011204  mov     edi, dword ptr [0x1008868c]
1001120a  shr     edi, 0x10
1001120d  mov     ebx, dword ptr [0x1014e564]
10011213  mov     ebp, dword ptr [0x1014e5ac]
10011219  mov     edx, dword ptr [0x10088684]
1001121f  mov     word ptr [0x10088698], di
10011226  mov     eax, edx
10011228  shr     edx, 0x10
1001122b  mov     edi, dword ptr [0x10088688]
10011231  add     eax, dword ptr [0x10088690]
10011237  mov     esi, edi
10011239  shr     edi, cl
1001123b  add     esi, dword ptr [0x10088694]
10011241  and     edi, ebx
10011243  and     edx, ebp
10011245  add     edi, edx
10011247  mov     edx, eax
10011249  add     edi, dword ptr [0x1014e56c]
1001124f  add     eax, dword ptr [0x10088690]
10011255  mov     dword ptr [0x10088684], eax
1001125a  mov     ax, word ptr [edi*2]
10011262  mov     edi, esi
10011264  add     esi, dword ptr [0x10088694]
1001126a  shr     edx, 0x10
1001126d  mov     dword ptr [0x10088688], esi
10011273  shr     edi, cl
10011275  and     edx, ebp
10011277  mov     esi, dword ptr [0x1014e56c]
1001127d  and     edi, ebx
1001127f  shl     eax, 0x10
10011282  add     esi, edx
10011284  add     esi, edi
10011286  mov     ax, word ptr [esi*2]
1001128e  mov     ebx, eax
10011290  and     eax, 0xf800f800
10011295  mov     ecx, ebx
10011297  and     ebx, 0x7e007e0
1001129d  mov     dword ptr [0x1014e588], eax
100112a2  and     ecx, 0x1f001f
100112a8  mov     dword ptr [0x1014e510], ebx
100112ae  mov     dword ptr [0x1014e548], ecx
100112b4  fild    qword ptr [0x1014e588]
100112ba  fmul    st(5)
100112bc  fild    qword ptr [0x1014e510]
100112c2  fmul    st(3)
100112c4  fxch    st(6)
100112c6  fadd    st(2)
100112c8  fxch    st(3)
100112ca  fadd    st(7)
100112cc  fxch    st(6)
100112ce  fadd    qword ptr [0x1014e5d0]
100112d4  fxch    st(1)
100112d6  fadd    qword ptr [0x1014e5d0]
100112dc  fxch    st(1)
100112de  fstp    qword ptr [0x1014e4b0]
100112e4  fstp    qword ptr [0x1014e500]
100112ea  mov     edx, dword ptr [0x1014e4b0]
100112f0  mov     eax, dword ptr [0x1014e500]
100112f5  fild    dword ptr [0x1014e548]
100112fb  fmul    st(3)
100112fd  fxch    st(3)
100112ff  fadd    st(4)
10011301  fxch    st(3)
10011303  fadd    qword ptr [0x1014e5d0]
10011309  and     edx, 0x7e007e0
1001130f  and     eax, 0xf800f800
10011314  fstp    qword ptr [0x1014e4b0]
1001131a  fstp    qword ptr [0x1014e500]
10011320  mov     edi, edx
10011322  mov     ebx, dword ptr [0x1014e4b0]
10011328  or      edi, eax
1001132a  mov     ebp, dword ptr [0x1014e5d8]
10011330  and     ebx, 0x1f001f
10011336  fxch    st(3)
10011338  fld     qword ptr [0x1014e500]
1001133e  mov     si, word ptr [0x10088698]
10011345  add     dword ptr [0x1014e5d8], 4
1001134c  mov     ecx, dword ptr [0x10067a04]
10011352  or      edi, ebx
10011354  mov     word ptr [ecx], si
10011357  rol     edi, 0x10
1001135a  mov     dword ptr [ebp], edi
1001135d  mov     word ptr [ecx + 2], si
10011361  add     dword ptr [0x10067a04], 4
10011368  dec     dword ptr [0x1014e4fc]
1001136e  jne     0x100111f2
10011374  pop     ebp
10011375  fstp    dword ptr [0x10088684]
1001137b  fstp    dword ptr [0x10088688]
10011381  fstp    dword ptr [0x10088684]
10011387  fstp    dword ptr [0x10088688]
1001138d  fstp    dword ptr [0x10088684]
10011393  fstp    dword ptr [0x10088688]
10011399  pop     edi
1001139a  pop     esi
1001139b  pop     ecx
1001139c  pop     ebx
1001139d  pop     edi
1001139e  pop     esi
1001139f  pop     ebx
100113a0  pop     ebp
100113a1  ret     

; ---- sub_100113b0  0x100113b0, 1085 bytes
100113b0  push    ebp
100113b1  mov     ebp, esp
100113b3  mov     eax, dword ptr [0x1014e54c]
100113b8  push    ebx
100113b9  mov     dword ptr [0x1014e5d8], eax
100113be  xor     eax, eax
100113c0  push    esi
100113c1  push    edi
100113c2  mov     dword ptr [0x1014e510], eax
100113c7  mov     dword ptr [0x1014e514], eax
100113cc  mov     dword ptr [0x1014e588], eax
100113d1  mov     dword ptr [0x1014e58c], eax
100113d6  push    ebx
100113d7  push    ecx
100113d8  push    esi
100113d9  push    edi
100113da  mov     ebx, dword ptr [ebp + 8]
100113dd  mov     ecx, dword ptr [ebp + 0xc]
100113e0  mov     eax, dword ptr [ebx]
100113e2  mov     edx, dword ptr [ecx]
100113e4  sub     edx, eax
100113e6  jle     0x100117e4
100113ec  mov     esi, eax
100113ee  inc     edx
100113ef  shl     eax, 1
100113f1  add     dword ptr [0x1014e5d8], eax
100113f7  add     dword ptr [0x10067a04], eax
100113fd  test    esi, 1
10011403  je      0x10011567
10011409  fld     dword ptr [ebx + 0x10]
1001140c  fmul    dword ptr [0x1002e27c]
10011412  fld     dword ptr [ebx + 0x14]
10011415  fmul    dword ptr [0x1002e27c]
1001141b  fild    dword ptr [ebx + 0x44]
1001141e  fild    dword ptr [ebx + 0x48]
10011421  fild    dword ptr [ebx + 0x4c]
10011424  fxch    st(4)
10011426  fistp   dword ptr [0x10088684]
1001142c  fxch    st(2)
1001142e  fistp   dword ptr [0x10088688]
10011434  fld     dword ptr [ebx + 0x18]
10011437  fistp   dword ptr [0x1008868c]
1001143d  mov     dword ptr [0x1014e4fc], edx
10011443  mov     ecx, dword ptr [0x1014e5b4]
10011449  mov     ebx, dword ptr [0x1014e564]
1001144f  mov     esi, dword ptr [0x1014e5ac]
10011455  mov     edi, dword ptr [0x10088688]
1001145b  mov     edx, dword ptr [0x10088684]
10011461  shr     edi, cl
10011463  shr     edx, 0x10
10011466  xor     eax, eax
10011468  and     edi, ebx
1001146a  and     edx, esi
1001146c  add     edi, edx
1001146e  add     edi, dword ptr [0x1014e56c]
10011474  mov     ax, word ptr [edi*2]
1001147c  mov     word ptr [0x1014e544], ax
10011482  mov     ebx, eax
10011484  and     eax, 0xf800f800
10011489  mov     ecx, ebx
1001148b  and     ebx, 0x7e007e0
10011491  mov     dword ptr [0x1014e588], eax
10011496  and     ecx, 0x1f001f
1001149c  mov     dword ptr [0x1014e510], ebx
100114a2  mov     dword ptr [0x1014e548], ecx
100114a8  fimul   dword ptr [0x1014e588]
100114ae  fxch    st(1)
100114b0  fimul   dword ptr [0x1014e510]
100114b6  fxch    st(1)
100114b8  fadd    qword ptr [0x1014e5d0]
100114be  fxch    st(2)
100114c0  fimul   dword ptr [0x1014e548]
100114c6  fxch    st(1)
100114c8  fadd    qword ptr [0x1014e5d0]
100114ce  fxch    st(2)
100114d0  fstp    qword ptr [0x1014e4b0]
100114d6  fadd    qword ptr [0x1014e5d0]
100114dc  fxch    st(1)
100114de  fstp    qword ptr [0x1014e500]
100114e4  mov     edx, dword ptr [0x1014e4b0]
100114ea  mov     eax, dword ptr [0x1014e500]
100114ef  and     edx, 0xf800f800
100114f5  and     eax, 0x7e007e0
100114fa  fstp    qword ptr [0x1014e4b0]
10011500  mov     ecx, dword ptr [0x1014e5d8]
10011506  mov     ebx, dword ptr [0x1014e4b0]
1001150c  mov     esi, dword ptr [0x1008868c]
10011512  and     ebx, 0x1f001f
10011518  shr     esi, 0x10
1001151b  or      edx, eax
1001151d  mov     eax, dword ptr [0x10067a04]
10011522  add     dword ptr [0x1014e5d8], 2
10011529  cmp     word ptr [0x1014e544], 1
10011531  je      0x10011540
10011533  cmp     word ptr [eax], si
10011536  jg      0x10011540
10011538  or      edx, ebx
1001153a  mov     word ptr [eax], si
1001153d  mov     word ptr [ecx], dx
10011540  mov     ebx, dword ptr [ebp + 8]
10011543  mov     edx, dword ptr [0x1014e4fc]
10011549  add     dword ptr [0x10067a04], 2
10011550  mov     ecx, dword ptr [ebp + 0xc]
10011553  dec     edx
10011554  je      0x100117e4
1001155a  mov     esi, edx
1001155c  and     esi, 1
1001155f  sub     edx, esi
10011561  je      0x100117e4
10011567  mov     dword ptr [0x1014e4fc], edx
1001156d  shr     edx, 1
1001156f  fild    dword ptr [0x1014e4fc]
10011575  mov     dword ptr [0x1014e4fc], edx
1001157b  fld     dword ptr [ecx + 0x10]
1001157e  fld     dword ptr [ebx + 0x10]
10011581  fsub    st(1), st(0)
10011583  fld     dword ptr [ecx + 0x14]
10011586  fxch    st(1)
10011588  fmul    dword ptr [0x1002e27c]
1001158e  fld     dword ptr [ebx + 0x14]
10011591  fsub    st(2), st(0)
10011593  fild    dword ptr [ecx + 0x44]
10011596  fxch    st(3)
10011598  fmul    dword ptr [0x1002e27c]
1001159e  fild    dword ptr [ebx + 0x44]
100115a1  fsub    st(4), st(0)
100115a3  fxch    st(5)
100115a5  fmul    dword ptr [0x1002e27c]
100115ab  fxch    st(2)
100115ad  fmul    dword ptr [0x1002e27c]
100115b3  fxch    st(3)
100115b5  fistp   dword ptr [0x10088684]
100115bb  fxch    st(2)
100115bd  fistp   dword ptr [0x10088688]
100115c3  fld1    
100115c5  fdivrp  st(5)
100115c7  fmul    st(4)
100115c9  fild    dword ptr [ecx + 0x48]
100115cc  fild    dword ptr [ebx + 0x48]
100115cf  fsub    st(1), st(0)
100115d1  fxch    st(2)
100115d3  fistp   dword ptr [0x10088690]
100115d9  fild    dword ptr [ecx + 0x4c]
100115dc  fild    dword ptr [ebx + 0x4c]
100115df  fsub    st(1), st(0)
100115e1  fxch    st(4)
100115e3  fmul    st(7)
100115e5  fxch    st(7)
100115e7  fmul    dword ptr [0x1002a224]
100115ed  fxch    st(7)
100115ef  fxch    st(5)
100115f1  fmul    st(7)
100115f3  frndint 
100115f5  fxch    st(2)
100115f7  fmul    st(7)
100115f9  frndint 
100115fb  fxch    st(1)
100115fd  fmul    st(7)
100115ff  frndint 
10011601  fxch    st(5)
10011603  fistp   dword ptr [0x10088694]
10011609  fld     dword ptr [ecx + 0x18]
1001160c  fsub    dword ptr [ebx + 0x18]
1001160f  fxch    st(7)
10011611  fmulp   st(7)
10011613  fld     dword ptr [ebx + 0x18]
10011616  fxch    st(7)
10011618  fistp   dword ptr [0x1008869c]
1001161e  fxch    st(6)
10011620  fistp   dword ptr [0x1008868c]
10011626  push    ebp
10011627  mov     ebx, dword ptr [0x1008869c]
1001162d  add     dword ptr [0x1008868c], ebx
10011633  mov     ecx, dword ptr [0x1014e5b4]
10011639  mov     edi, dword ptr [0x1008868c]
1001163f  shr     edi, 0x10
10011642  mov     ebx, dword ptr [0x1014e564]
10011648  mov     ebp, dword ptr [0x1014e5ac]
1001164e  mov     edx, dword ptr [0x10088684]
10011654  mov     word ptr [0x10088698], di
1001165b  mov     eax, edx
1001165d  shr     edx, 0x10
10011660  mov     edi, dword ptr [0x10088688]
10011666  add     eax, dword ptr [0x10088690]
1001166c  mov     esi, edi
1001166e  shr     edi, cl
10011670  add     esi, dword ptr [0x10088694]
10011676  and     edi, ebx
10011678  and     edx, ebp
1001167a  add     edi, edx
1001167c  mov     edx, eax
1001167e  add     edi, dword ptr [0x1014e56c]
10011684  add     eax, dword ptr [0x10088690]
1001168a  mov     dword ptr [0x10088684], eax
1001168f  mov     ax, word ptr [edi*2]
10011697  mov     edi, esi
10011699  add     esi, dword ptr [0x10088694]
1001169f  shr     edx, 0x10
100116a2  mov     dword ptr [0x10088688], esi
100116a8  shr     edi, cl
100116aa  and     edx, ebp
100116ac  mov     esi, dword ptr [0x1014e56c]
100116b2  and     edi, ebx
100116b4  shl     eax, 0x10
100116b7  add     esi, edx
100116b9  add     esi, edi
100116bb  mov     ax, word ptr [esi*2]
100116c3  mov     dword ptr [0x1014e544], eax
100116c8  mov     ebx, eax
100116ca  and     eax, 0xf800f800
100116cf  mov     ecx, ebx
100116d1  and     ebx, 0x7e007e0
100116d7  mov     dword ptr [0x1014e588], eax
100116dc  and     ecx, 0x1f001f
100116e2  mov     dword ptr [0x1014e510], ebx
100116e8  mov     dword ptr [0x1014e548], ecx
100116ee  fild    qword ptr [0x1014e588]
100116f4  fmul    st(5)
100116f6  fild    qword ptr [0x1014e510]
100116fc  fmul    st(3)
100116fe  fxch    st(6)
10011700  fadd    st(2)
10011702  fxch    st(3)
10011704  fadd    st(7)
10011706  fxch    st(6)
10011708  fadd    qword ptr [0x1014e5d0]
1001170e  fxch    st(1)
10011710  fadd    qword ptr [0x1014e5d0]
10011716  fxch    st(1)
10011718  fstp    qword ptr [0x1014e4b0]
1001171e  fstp    qword ptr [0x1014e500]
10011724  mov     edx, dword ptr [0x1014e4b0]
1001172a  mov     eax, dword ptr [0x1014e500]
1001172f  fild    dword ptr [0x1014e548]
10011735  fmul    st(3)
10011737  fxch    st(3)
10011739  fadd    st(4)
1001173b  fxch    st(3)
1001173d  fadd    qword ptr [0x1014e5d0]
10011743  and     edx, 0x7e007e0
10011749  and     eax, 0xf800f800
1001174e  fstp    qword ptr [0x1014e4b0]
10011754  fstp    qword ptr [0x1014e500]
1001175a  mov     edi, edx
1001175c  mov     ebx, dword ptr [0x1014e4b0]
10011762  or      edi, eax
10011764  mov     ebp, dword ptr [0x1014e5d8]
1001176a  and     ebx, 0x1f001f
10011770  fxch    st(3)
10011772  fld     qword ptr [0x1014e500]
10011778  mov     si, word ptr [0x10088698]
1001177f  add     dword ptr [0x1014e5d8], 4
10011786  mov     ecx, dword ptr [0x10067a04]
1001178c  or      edi, ebx
1001178e  cmp     dword ptr [0x1014e544], 0x10001
10011798  je      0x100117ac
1001179a  rol     edi, 0x10
1001179d  cmp     word ptr [ecx], si
100117a0  jg      0x100117ac
100117a2  mov     word ptr [ecx], si
100117a5  mov     dword ptr [ebp], edi
100117a8  mov     word ptr [ecx + 2], si
100117ac  add     dword ptr [0x10067a04], 4
100117b3  dec     dword ptr [0x1014e4fc]
100117b9  jne     0x10011627
100117bf  pop     ebp
100117c0  fstp    dword ptr [0x10088684]
100117c6  fstp    dword ptr [0x10088688]
100117cc  fstp    dword ptr [0x10088684]
100117d2  fstp    dword ptr [0x10088688]
100117d8  fstp    dword ptr [0x10088684]
100117de  fstp    dword ptr [0x10088688]
100117e4  pop     edi
100117e5  pop     esi
100117e6  pop     ecx
100117e7  pop     ebx
100117e8  pop     edi
100117e9  pop     esi
100117ea  pop     ebx
100117eb  pop     ebp
100117ec  ret     

; ---- sub_100117f0  0x100117f0, 1075 bytes
100117f0  push    ebp
100117f1  mov     ebp, esp
100117f3  mov     eax, dword ptr [0x1014e54c]
100117f8  push    ebx
100117f9  mov     dword ptr [0x1014e5d8], eax
100117fe  xor     eax, eax
10011800  push    esi
10011801  push    edi
10011802  mov     dword ptr [0x1014e510], eax
10011807  mov     dword ptr [0x1014e514], eax
1001180c  mov     dword ptr [0x1014e588], eax
10011811  mov     dword ptr [0x1014e58c], eax
10011816  push    ebx
10011817  push    ecx
10011818  push    esi
10011819  push    edi
1001181a  mov     ebx, dword ptr [ebp + 8]
1001181d  mov     ecx, dword ptr [ebp + 0xc]
10011820  mov     eax, dword ptr [ebx]
10011822  mov     edx, dword ptr [ecx]
10011824  sub     edx, eax
10011826  jle     0x10011c1a
1001182c  mov     esi, eax
1001182e  inc     edx
1001182f  shl     eax, 1
10011831  add     dword ptr [0x1014e5d8], eax
10011837  add     dword ptr [0x10067a04], eax
1001183d  test    esi, 1
10011843  je      0x100119a4
10011849  fld     dword ptr [ebx + 0x10]
1001184c  fmul    dword ptr [0x1002e27c]
10011852  fld     dword ptr [ebx + 0x14]
10011855  fmul    dword ptr [0x1002e27c]
1001185b  fild    dword ptr [ebx + 0x44]
1001185e  fild    dword ptr [ebx + 0x48]
10011861  fild    dword ptr [ebx + 0x4c]
10011864  fxch    st(4)
10011866  fistp   dword ptr [0x10088684]
1001186c  fxch    st(2)
1001186e  fistp   dword ptr [0x10088688]
10011874  fld     dword ptr [ebx + 0x18]
10011877  fistp   dword ptr [0x1008868c]
1001187d  mov     dword ptr [0x1014e4fc], edx
10011883  mov     ecx, dword ptr [0x1014e5b4]
10011889  mov     ebx, dword ptr [0x1014e564]
1001188f  mov     esi, dword ptr [0x1014e5ac]
10011895  mov     edi, dword ptr [0x10088688]
1001189b  mov     edx, dword ptr [0x10088684]
100118a1  shr     edi, cl
100118a3  shr     edx, 0x10
100118a6  xor     eax, eax
100118a8  and     edi, ebx
100118aa  and     edx, esi
100118ac  add     edi, edx
100118ae  add     edi, dword ptr [0x1014e56c]
100118b4  mov     ax, word ptr [edi*2]
100118bc  mov     word ptr [0x1014e544], ax
100118c2  mov     ebx, eax
100118c4  and     eax, 0xf800f800
100118c9  mov     ecx, ebx
100118cb  and     ebx, 0x7e007e0
100118d1  mov     dword ptr [0x1014e588], eax
100118d6  and     ecx, 0x1f001f
100118dc  mov     dword ptr [0x1014e510], ebx
100118e2  mov     dword ptr [0x1014e548], ecx
100118e8  fimul   dword ptr [0x1014e588]
100118ee  fxch    st(1)
100118f0  fimul   dword ptr [0x1014e510]
100118f6  fxch    st(1)
100118f8  fadd    qword ptr [0x1014e5d0]
100118fe  fxch    st(2)
10011900  fimul   dword ptr [0x1014e548]
10011906  fxch    st(1)
10011908  fadd    qword ptr [0x1014e5d0]
1001190e  fxch    st(2)
10011910  fstp    qword ptr [0x1014e4b0]
10011916  fadd    qword ptr [0x1014e5d0]
1001191c  fxch    st(1)
1001191e  fstp    qword ptr [0x1014e500]
10011924  mov     edx, dword ptr [0x1014e4b0]
1001192a  mov     eax, dword ptr [0x1014e500]
1001192f  and     edx, 0xf800f800
10011935  and     eax, 0x7e007e0
1001193a  fstp    qword ptr [0x1014e4b0]
10011940  mov     ecx, dword ptr [0x1014e5d8]
10011946  mov     ebx, dword ptr [0x1014e4b0]
1001194c  mov     esi, dword ptr [0x1008868c]
10011952  and     ebx, 0x1f001f
10011958  shr     esi, 0x10
1001195b  or      edx, eax
1001195d  mov     eax, dword ptr [0x10067a04]
10011962  add     dword ptr [0x1014e5d8], 2
10011969  cmp     word ptr [0x1014e544], 1
10011971  je      0x1001197d
10011973  cmp     word ptr [eax], si
10011976  jg      0x1001197d
10011978  or      edx, ebx
1001197a  mov     word ptr [ecx], dx
1001197d  mov     ebx, dword ptr [ebp + 8]
10011980  mov     edx, dword ptr [0x1014e4fc]
10011986  add     dword ptr [0x10067a04], 2
1001198d  mov     ecx, dword ptr [ebp + 0xc]
10011990  dec     edx
10011991  je      0x10011c1a
10011997  mov     esi, edx
10011999  and     esi, 1
1001199c  sub     edx, esi
1001199e  je      0x10011c1a
100119a4  mov     dword ptr [0x1014e4fc], edx
100119aa  shr     edx, 1
100119ac  fild    dword ptr [0x1014e4fc]
100119b2  mov     dword ptr [0x1014e4fc], edx
100119b8  fld     dword ptr [ecx + 0x10]
100119bb  fld     dword ptr [ebx + 0x10]
100119be  fsub    st(1), st(0)
100119c0  fld     dword ptr [ecx + 0x14]
100119c3  fxch    st(1)
100119c5  fmul    dword ptr [0x1002e27c]
100119cb  fld     dword ptr [ebx + 0x14]
100119ce  fsub    st(2), st(0)
100119d0  fild    dword ptr [ecx + 0x44]
100119d3  fxch    st(3)
100119d5  fmul    dword ptr [0x1002e27c]
100119db  fild    dword ptr [ebx + 0x44]
100119de  fsub    st(4), st(0)
100119e0  fxch    st(5)
100119e2  fmul    dword ptr [0x1002e27c]
100119e8  fxch    st(2)
100119ea  fmul    dword ptr [0x1002e27c]
100119f0  fxch    st(3)
100119f2  fistp   dword ptr [0x10088684]
100119f8  fxch    st(2)
100119fa  fistp   dword ptr [0x10088688]
10011a00  fld1    
10011a02  fdivrp  st(5)
10011a04  fmul    st(4)
10011a06  fild    dword ptr [ecx + 0x48]
10011a09  fild    dword ptr [ebx + 0x48]
10011a0c  fsub    st(1), st(0)
10011a0e  fxch    st(2)
10011a10  fistp   dword ptr [0x10088690]
10011a16  fild    dword ptr [ecx + 0x4c]
10011a19  fild    dword ptr [ebx + 0x4c]
10011a1c  fsub    st(1), st(0)
10011a1e  fxch    st(4)
10011a20  fmul    st(7)
10011a22  fxch    st(7)
10011a24  fmul    dword ptr [0x1002a224]
10011a2a  fxch    st(7)
10011a2c  fxch    st(5)
10011a2e  fmul    st(7)
10011a30  frndint 
10011a32  fxch    st(2)
10011a34  fmul    st(7)
10011a36  frndint 
10011a38  fxch    st(1)
10011a3a  fmul    st(7)
10011a3c  frndint 
10011a3e  fxch    st(5)
10011a40  fistp   dword ptr [0x10088694]
10011a46  fld     dword ptr [ecx + 0x18]
10011a49  fsub    dword ptr [ebx + 0x18]
10011a4c  fxch    st(7)
10011a4e  fmulp   st(7)
10011a50  fld     dword ptr [ebx + 0x18]
10011a53  fxch    st(7)
10011a55  fistp   dword ptr [0x1008869c]
10011a5b  fxch    st(6)
10011a5d  fistp   dword ptr [0x1008868c]
10011a63  push    ebp
10011a64  mov     ebx, dword ptr [0x1008869c]
10011a6a  add     dword ptr [0x1008868c], ebx
10011a70  mov     ecx, dword ptr [0x1014e5b4]
10011a76  mov     edi, dword ptr [0x1008868c]
10011a7c  shr     edi, 0x10
10011a7f  mov     ebx, dword ptr [0x1014e564]
10011a85  mov     ebp, dword ptr [0x1014e5ac]
10011a8b  mov     edx, dword ptr [0x10088684]
10011a91  mov     word ptr [0x10088698], di
10011a98  mov     eax, edx
10011a9a  shr     edx, 0x10
10011a9d  mov     edi, dword ptr [0x10088688]
10011aa3  add     eax, dword ptr [0x10088690]
10011aa9  mov     esi, edi
10011aab  shr     edi, cl
10011aad  add     esi, dword ptr [0x10088694]
10011ab3  and     edi, ebx
10011ab5  and     edx, ebp
10011ab7  add     edi, edx
10011ab9  mov     edx, eax
10011abb  add     edi, dword ptr [0x1014e56c]
10011ac1  add     eax, dword ptr [0x10088690]
10011ac7  mov     dword ptr [0x10088684], eax
10011acc  mov     ax, word ptr [edi*2]
10011ad4  mov     edi, esi
10011ad6  add     esi, dword ptr [0x10088694]
10011adc  shr     edx, 0x10
10011adf  mov     dword ptr [0x10088688], esi
10011ae5  shr     edi, cl
10011ae7  and     edx, ebp
10011ae9  mov     esi, dword ptr [0x1014e56c]
10011aef  and     edi, ebx
10011af1  shl     eax, 0x10
10011af4  add     esi, edx
10011af6  add     esi, edi
10011af8  mov     ax, word ptr [esi*2]
10011b00  mov     dword ptr [0x1014e544], eax
10011b05  mov     ebx, eax
10011b07  and     eax, 0xf800f800
10011b0c  mov     ecx, ebx
10011b0e  and     ebx, 0x7e007e0
10011b14  mov     dword ptr [0x1014e588], eax
10011b19  and     ecx, 0x1f001f
10011b1f  mov     dword ptr [0x1014e510], ebx
10011b25  mov     dword ptr [0x1014e548], ecx
10011b2b  fild    qword ptr [0x1014e588]
10011b31  fmul    st(5)
10011b33  fild    qword ptr [0x1014e510]
10011b39  fmul    st(3)
10011b3b  fxch    st(6)
10011b3d  fadd    st(2)
10011b3f  fxch    st(3)
10011b41  fadd    st(7)
10011b43  fxch    st(6)
10011b45  fadd    qword ptr [0x1014e5d0]
10011b4b  fxch    st(1)
10011b4d  fadd    qword ptr [0x1014e5d0]
10011b53  fxch    st(1)
10011b55  fstp    qword ptr [0x1014e4b0]
10011b5b  fstp    qword ptr [0x1014e500]
10011b61  mov     edx, dword ptr [0x1014e4b0]
10011b67  mov     eax, dword ptr [0x1014e500]
10011b6c  fild    dword ptr [0x1014e548]
10011b72  fmul    st(3)
10011b74  fxch    st(3)
10011b76  fadd    st(4)
10011b78  fxch    st(3)
10011b7a  fadd    qword ptr [0x1014e5d0]
10011b80  and     edx, 0x7e007e0
10011b86  and     eax, 0xf800f800
10011b8b  fstp    qword ptr [0x1014e4b0]
10011b91  fstp    qword ptr [0x1014e500]
10011b97  mov     edi, edx
10011b99  mov     ebx, dword ptr [0x1014e4b0]
10011b9f  or      edi, eax
10011ba1  mov     ebp, dword ptr [0x1014e5d8]
10011ba7  and     ebx, 0x1f001f
10011bad  fxch    st(3)
10011baf  fld     qword ptr [0x1014e500]
10011bb5  mov     si, word ptr [0x10088698]
10011bbc  add     dword ptr [0x1014e5d8], 4
10011bc3  mov     ecx, dword ptr [0x10067a04]
10011bc9  or      edi, ebx
10011bcb  cmp     dword ptr [0x1014e544], 0x10001
10011bd5  je      0x10011be2
10011bd7  rol     edi, 0x10
10011bda  cmp     word ptr [ecx], si
10011bdd  jg      0x10011be2
10011bdf  mov     dword ptr [ebp], edi
10011be2  add     dword ptr [0x10067a04], 4
10011be9  dec     dword ptr [0x1014e4fc]
10011bef  jne     0x10011a64
10011bf5  pop     ebp
10011bf6  fstp    dword ptr [0x10088684]
10011bfc  fstp    dword ptr [0x10088688]
10011c02  fstp    dword ptr [0x10088684]
10011c08  fstp    dword ptr [0x10088688]
10011c0e  fstp    dword ptr [0x10088684]
10011c14  fstp    dword ptr [0x10088688]
10011c1a  pop     edi
10011c1b  pop     esi
10011c1c  pop     ecx
10011c1d  pop     ebx
10011c1e  pop     edi
10011c1f  pop     esi
10011c20  pop     ebx
10011c21  pop     ebp
10011c22  ret     

; ---- sub_10011c30  0x10011c30, 1075 bytes
10011c30  push    ebp
10011c31  mov     ebp, esp
10011c33  mov     eax, dword ptr [0x1014e54c]
10011c38  push    ebx
10011c39  mov     dword ptr [0x1014e5d8], eax
10011c3e  xor     eax, eax
10011c40  push    esi
10011c41  push    edi
10011c42  mov     dword ptr [0x1014e510], eax
10011c47  mov     dword ptr [0x1014e514], eax
10011c4c  mov     dword ptr [0x1014e588], eax
10011c51  mov     dword ptr [0x1014e58c], eax
10011c56  push    ebx
10011c57  push    ecx
10011c58  push    esi
10011c59  push    edi
10011c5a  mov     ebx, dword ptr [ebp + 8]
10011c5d  mov     ecx, dword ptr [ebp + 0xc]
10011c60  mov     eax, dword ptr [ebx]
10011c62  mov     edx, dword ptr [ecx]
10011c64  sub     edx, eax
10011c66  jle     0x1001205a
10011c6c  mov     esi, eax
10011c6e  inc     edx
10011c6f  shl     eax, 1
10011c71  add     dword ptr [0x1014e5d8], eax
10011c77  add     dword ptr [0x10067a04], eax
10011c7d  test    esi, 1
10011c83  je      0x10011de2
10011c89  fld     dword ptr [ebx + 0x10]
10011c8c  fmul    dword ptr [0x1002e27c]
10011c92  fld     dword ptr [ebx + 0x14]
10011c95  fmul    dword ptr [0x1002e27c]
10011c9b  fild    dword ptr [ebx + 0x44]
10011c9e  fild    dword ptr [ebx + 0x48]
10011ca1  fild    dword ptr [ebx + 0x4c]
10011ca4  fxch    st(4)
10011ca6  fistp   dword ptr [0x10088684]
10011cac  fxch    st(2)
10011cae  fistp   dword ptr [0x10088688]
10011cb4  fld     dword ptr [ebx + 0x18]
10011cb7  fistp   dword ptr [0x1008868c]
10011cbd  mov     dword ptr [0x1014e4fc], edx
10011cc3  mov     ecx, dword ptr [0x1014e5b4]
10011cc9  mov     ebx, dword ptr [0x1014e564]
10011ccf  mov     esi, dword ptr [0x1014e5ac]
10011cd5  mov     edi, dword ptr [0x10088688]
10011cdb  mov     edx, dword ptr [0x10088684]
10011ce1  shr     edi, cl
10011ce3  shr     edx, 0x10
10011ce6  xor     eax, eax
10011ce8  and     edi, ebx
10011cea  and     edx, esi
10011cec  add     edi, edx
10011cee  add     edi, dword ptr [0x1014e56c]
10011cf4  mov     ax, word ptr [edi*2]
10011cfc  mov     word ptr [0x1014e544], ax
10011d02  mov     ebx, eax
10011d04  and     eax, 0xf800f800
10011d09  mov     ecx, ebx
10011d0b  and     ebx, 0x7e007e0
10011d11  mov     dword ptr [0x1014e588], eax
10011d16  and     ecx, 0x1f001f
10011d1c  mov     dword ptr [0x1014e510], ebx
10011d22  mov     dword ptr [0x1014e548], ecx
10011d28  fimul   dword ptr [0x1014e588]
10011d2e  fxch    st(1)
10011d30  fimul   dword ptr [0x1014e510]
10011d36  fxch    st(1)
10011d38  fadd    qword ptr [0x1014e5d0]
10011d3e  fxch    st(2)
10011d40  fimul   dword ptr [0x1014e548]
10011d46  fxch    st(1)
10011d48  fadd    qword ptr [0x1014e5d0]
10011d4e  fxch    st(2)
10011d50  fstp    qword ptr [0x1014e4b0]
10011d56  fadd    qword ptr [0x1014e5d0]
10011d5c  fxch    st(1)
10011d5e  fstp    qword ptr [0x1014e500]
10011d64  mov     edx, dword ptr [0x1014e4b0]
10011d6a  mov     eax, dword ptr [0x1014e500]
10011d6f  and     edx, 0xf800f800
10011d75  and     eax, 0x7e007e0
10011d7a  fstp    qword ptr [0x1014e4b0]
10011d80  mov     ecx, dword ptr [0x1014e5d8]
10011d86  mov     ebx, dword ptr [0x1014e4b0]
10011d8c  mov     esi, dword ptr [0x1008868c]
10011d92  and     ebx, 0x1f001f
10011d98  shr     esi, 0x10
10011d9b  or      edx, eax
10011d9d  mov     eax, dword ptr [0x10067a04]
10011da2  add     dword ptr [0x1014e5d8], 2
10011da9  cmp     word ptr [0x1014e544], 1
10011db1  je      0x10011dbb
10011db3  or      edx, ebx
10011db5  mov     word ptr [eax], si
10011db8  mov     word ptr [ecx], dx
10011dbb  mov     ebx, dword ptr [ebp + 8]
10011dbe  mov     edx, dword ptr [0x1014e4fc]
10011dc4  add     dword ptr [0x10067a04], 2
10011dcb  mov     ecx, dword ptr [ebp + 0xc]
10011dce  dec     edx
10011dcf  je      0x1001205a
10011dd5  mov     esi, edx
10011dd7  and     esi, 1
10011dda  sub     edx, esi
10011ddc  je      0x1001205a
10011de2  mov     dword ptr [0x1014e4fc], edx
10011de8  shr     edx, 1
10011dea  fild    dword ptr [0x1014e4fc]
10011df0  mov     dword ptr [0x1014e4fc], edx
10011df6  fld     dword ptr [ecx + 0x10]
10011df9  fld     dword ptr [ebx + 0x10]
10011dfc  fsub    st(1), st(0)
10011dfe  fld     dword ptr [ecx + 0x14]
10011e01  fxch    st(1)
10011e03  fmul    dword ptr [0x1002e27c]
10011e09  fld     dword ptr [ebx + 0x14]
10011e0c  fsub    st(2), st(0)
10011e0e  fild    dword ptr [ecx + 0x44]
10011e11  fxch    st(3)
10011e13  fmul    dword ptr [0x1002e27c]
10011e19  fild    dword ptr [ebx + 0x44]
10011e1c  fsub    st(4), st(0)
10011e1e  fxch    st(5)
10011e20  fmul    dword ptr [0x1002e27c]
10011e26  fxch    st(2)
10011e28  fmul    dword ptr [0x1002e27c]
10011e2e  fxch    st(3)
10011e30  fistp   dword ptr [0x10088684]
10011e36  fxch    st(2)
10011e38  fistp   dword ptr [0x10088688]
10011e3e  fld1    
10011e40  fdivrp  st(5)
10011e42  fmul    st(4)
10011e44  fild    dword ptr [ecx + 0x48]
10011e47  fild    dword ptr [ebx + 0x48]
10011e4a  fsub    st(1), st(0)
10011e4c  fxch    st(2)
10011e4e  fistp   dword ptr [0x10088690]
10011e54  fild    dword ptr [ecx + 0x4c]
10011e57  fild    dword ptr [ebx + 0x4c]
10011e5a  fsub    st(1), st(0)
10011e5c  fxch    st(4)
10011e5e  fmul    st(7)
10011e60  fxch    st(7)
10011e62  fmul    dword ptr [0x1002a224]
10011e68  fxch    st(7)
10011e6a  fxch    st(5)
10011e6c  fmul    st(7)
10011e6e  frndint 
10011e70  fxch    st(2)
10011e72  fmul    st(7)
10011e74  frndint 
10011e76  fxch    st(1)
10011e78  fmul    st(7)
10011e7a  frndint 
10011e7c  fxch    st(5)
10011e7e  fistp   dword ptr [0x10088694]
10011e84  fld     dword ptr [ecx + 0x18]
10011e87  fsub    dword ptr [ebx + 0x18]
10011e8a  fxch    st(7)
10011e8c  fmulp   st(7)
10011e8e  fld     dword ptr [ebx + 0x18]
10011e91  fxch    st(7)
10011e93  fistp   dword ptr [0x1008869c]
10011e99  fxch    st(6)
10011e9b  fistp   dword ptr [0x1008868c]
10011ea1  push    ebp
10011ea2  mov     ebx, dword ptr [0x1008869c]
10011ea8  add     dword ptr [0x1008868c], ebx
10011eae  mov     ecx, dword ptr [0x1014e5b4]
10011eb4  mov     edi, dword ptr [0x1008868c]
10011eba  shr     edi, 0x10
10011ebd  mov     ebx, dword ptr [0x1014e564]
10011ec3  mov     ebp, dword ptr [0x1014e5ac]
10011ec9  mov     edx, dword ptr [0x10088684]
10011ecf  mov     word ptr [0x10088698], di
10011ed6  mov     eax, edx
10011ed8  shr     edx, 0x10
10011edb  mov     edi, dword ptr [0x10088688]
10011ee1  add     eax, dword ptr [0x10088690]
10011ee7  mov     esi, edi
10011ee9  shr     edi, cl
10011eeb  add     esi, dword ptr [0x10088694]
10011ef1  and     edi, ebx
10011ef3  and     edx, ebp
10011ef5  add     edi, edx
10011ef7  mov     edx, eax
10011ef9  add     edi, dword ptr [0x1014e56c]
10011eff  add     eax, dword ptr [0x10088690]
10011f05  mov     dword ptr [0x10088684], eax
10011f0a  mov     ax, word ptr [edi*2]
10011f12  mov     edi, esi
10011f14  add     esi, dword ptr [0x10088694]
10011f1a  shr     edx, 0x10
10011f1d  mov     dword ptr [0x10088688], esi
10011f23  shr     edi, cl
10011f25  and     edx, ebp
10011f27  mov     esi, dword ptr [0x1014e56c]
10011f2d  and     edi, ebx
10011f2f  shl     eax, 0x10
10011f32  add     esi, edx
10011f34  add     esi, edi
10011f36  mov     ax, word ptr [esi*2]
10011f3e  mov     dword ptr [0x1014e544], eax
10011f43  mov     ebx, eax
10011f45  and     eax, 0xf800f800
10011f4a  mov     ecx, ebx
10011f4c  and     ebx, 0x7e007e0
10011f52  mov     dword ptr [0x1014e588], eax
10011f57  and     ecx, 0x1f001f
10011f5d  mov     dword ptr [0x1014e510], ebx
10011f63  mov     dword ptr [0x1014e548], ecx
10011f69  fild    qword ptr [0x1014e588]
10011f6f  fmul    st(5)
10011f71  fild    qword ptr [0x1014e510]
10011f77  fmul    st(3)
10011f79  fxch    st(6)
10011f7b  fadd    st(2)
10011f7d  fxch    st(3)
10011f7f  fadd    st(7)
10011f81  fxch    st(6)
10011f83  fadd    qword ptr [0x1014e5d0]
10011f89  fxch    st(1)
10011f8b  fadd    qword ptr [0x1014e5d0]
10011f91  fxch    st(1)
10011f93  fstp    qword ptr [0x1014e4b0]
10011f99  fstp    qword ptr [0x1014e500]
10011f9f  mov     edx, dword ptr [0x1014e4b0]
10011fa5  mov     eax, dword ptr [0x1014e500]
10011faa  fild    dword ptr [0x1014e548]
10011fb0  fmul    st(3)
10011fb2  fxch    st(3)
10011fb4  fadd    st(4)
10011fb6  fxch    st(3)
10011fb8  fadd    qword ptr [0x1014e5d0]
10011fbe  and     edx, 0x7e007e0
10011fc4  and     eax, 0xf800f800
10011fc9  fstp    qword ptr [0x1014e4b0]
10011fcf  fstp    qword ptr [0x1014e500]
10011fd5  mov     edi, edx
10011fd7  mov     ebx, dword ptr [0x1014e4b0]
10011fdd  or      edi, eax
10011fdf  mov     ebp, dword ptr [0x1014e5d8]
10011fe5  and     ebx, 0x1f001f
10011feb  fxch    st(3)
10011fed  fld     qword ptr [0x1014e500]
10011ff3  mov     si, word ptr [0x10088698]
10011ffa  add     dword ptr [0x1014e5d8], 4
10012001  mov     ecx, dword ptr [0x10067a04]
10012007  or      edi, ebx
10012009  cmp     dword ptr [0x1014e544], 0x10001
10012013  je      0x10012022
10012015  mov     word ptr [ecx], si
10012018  rol     edi, 0x10
1001201b  mov     dword ptr [ebp], edi
1001201e  mov     word ptr [ecx + 2], si
10012022  add     dword ptr [0x10067a04], 4
10012029  dec     dword ptr [0x1014e4fc]
1001202f  jne     0x10011ea2
10012035  pop     ebp
10012036  fstp    dword ptr [0x10088684]
1001203c  fstp    dword ptr [0x10088688]
10012042  fstp    dword ptr [0x10088684]
10012048  fstp    dword ptr [0x10088688]
1001204e  fstp    dword ptr [0x10088684]
10012054  fstp    dword ptr [0x10088688]
1001205a  pop     edi
1001205b  pop     esi
1001205c  pop     ecx
1001205d  pop     ebx
1001205e  pop     edi
1001205f  pop     esi
10012060  pop     ebx
10012061  pop     ebp
10012062  ret     

; ---- sub_10012070  0x10012070, 498 bytes
10012070  push    ebp
10012071  mov     ebp, esp
10012073  mov     eax, dword ptr [0x1014e54c]
10012078  push    ebx
10012079  mov     dword ptr [0x1014e5d8], eax
1001207e  xor     eax, eax
10012080  push    esi
10012081  push    edi
10012082  mov     dword ptr [0x1014e510], eax
10012087  mov     dword ptr [0x1014e514], eax
1001208c  mov     dword ptr [0x1014e588], eax
10012091  mov     dword ptr [0x1014e58c], eax
10012096  push    ebx
10012097  push    ecx
10012098  push    esi
10012099  push    edi
1001209a  mov     ebx, dword ptr [ebp + 8]
1001209d  mov     ecx, dword ptr [ebp + 0xc]
100120a0  mov     eax, dword ptr [ebx]
100120a2  mov     edx, dword ptr [ecx]
100120a4  sub     edx, eax
100120a6  jle     0x10012259
100120ac  mov     esi, eax
100120ae  inc     edx
100120af  shl     eax, 1
100120b1  add     dword ptr [0x1014e5d8], eax
100120b7  test    esi, 1
100120bd  je      0x10012154
100120c3  fild    dword ptr [ebx + 0x4c]
100120c6  fmul    dword ptr [0x1002e250]
100120cc  fadd    qword ptr [0x1014e5d0]
100120d2  fild    dword ptr [ebx + 0x48]
100120d5  fmul    dword ptr [0x1002e254]
100120db  fadd    qword ptr [0x1014e5d0]
100120e1  fild    dword ptr [ebx + 0x44]
100120e4  fmul    dword ptr [0x1002e258]
100120ea  fadd    qword ptr [0x1014e5d0]
100120f0  fxch    st(2)
100120f2  fstp    qword ptr [0x1014e4b0]
100120f8  fstp    qword ptr [0x1014e500]
100120fe  mov     esi, dword ptr [0x1014e4b0]
10012104  mov     eax, dword ptr [0x1014e500]
10012109  and     esi, 0x1f001f
1001210f  and     eax, 0x7e007e0
10012114  fstp    qword ptr [0x1014e4b0]
1001211a  mov     ecx, dword ptr [0x1014e5d8]
10012120  mov     ebx, dword ptr [0x1014e4b0]
10012126  and     ebx, 0xf800f800
1001212c  or      esi, eax
1001212e  add     dword ptr [0x1014e5d8], 2
10012135  or      esi, ebx
10012137  mov     ebx, dword ptr [ebp + 8]
1001213a  mov     word ptr [ecx], si
1001213d  mov     ecx, dword ptr [ebp + 0xc]
10012140  dec     edx
10012141  je      0x10012259
10012147  mov     esi, edx
10012149  and     esi, 1
1001214c  sub     edx, esi
1001214e  je      0x10012259
10012154  shr     edx, 1
10012156  fld1    
10012158  mov     dword ptr [0x1014e4fc], edx
1001215e  fidiv   dword ptr [0x1014e4fc]
10012164  fild    dword ptr [ecx + 0x44]
10012167  fild    dword ptr [ebx + 0x44]
1001216a  fsub    st(1), st(0)
1001216c  fild    dword ptr [ecx + 0x48]
1001216f  fild    dword ptr [ebx + 0x48]
10012172  fsub    st(1), st(0)
10012174  fild    dword ptr [ecx + 0x4c]
10012177  fild    dword ptr [ebx + 0x4c]
1001217a  fsub    st(1), st(0)
1001217c  fxch    st(5)
1001217e  fmul    st(6)
10012180  frndint 
10012182  fxch    st(3)
10012184  fmul    st(6)
10012186  frndint 
10012188  fxch    st(6)
1001218a  fmulp   st(1)
1001218c  frndint 
1001218e  fld     qword ptr [0x1002e260]
10012194  fmul    st(3), st(0)
10012196  fmulp   st(4)
10012198  fld     dword ptr [0x1002e254]
1001219e  fmul    st(2), st(0)
100121a0  fmulp   st(6)
100121a2  fld     dword ptr [0x1002e250]
100121a8  fmul    st(1), st(0)
100121aa  fmulp   st(5)
100121ac  fld     st(3)
100121ae  fadd    qword ptr [0x1014e5d0]
100121b4  fld     st(2)
100121b6  fadd    qword ptr [0x1014e5d0]
100121bc  fxch    st(1)
100121be  fstp    qword ptr [0x1014e4b0]
100121c4  fstp    qword ptr [0x1014e500]
100121ca  fld     st(4)
100121cc  fadd    qword ptr [0x1014e5d0]
100121d2  mov     ecx, dword ptr [0x1014e4b0]
100121d8  mov     eax, dword ptr [0x1014e500]
100121dd  fstp    qword ptr [0x1014e4b0]
100121e3  fadd    st(4), st(0)
100121e5  and     ecx, 0xf800f800
100121eb  and     eax, 0x7e007e0
100121f0  mov     ebx, dword ptr [0x1014e4b0]
100121f6  or      ecx, eax
100121f8  fstp    qword ptr [0x1014e4b0]
100121fe  fadd    st(4)
10012200  fstp    qword ptr [0x1014e500]
10012206  fadd    st(1), st(0)
10012208  fld     qword ptr [0x1014e500]
1001220e  fld     qword ptr [0x1014e4b0]
10012214  and     ebx, 0x1f001f
1001221a  mov     edi, dword ptr [0x1014e5d8]
10012220  or      ecx, ebx
10012222  add     dword ptr [0x1014e5d8], 4
10012229  rol     ecx, 0x10
1001222c  mov     dword ptr [edi], ecx
1001222e  dec     edx
1001222f  jne     0x100121ac
10012235  fstp    dword ptr [0x10088684]
1001223b  fstp    dword ptr [0x10088688]
10012241  fstp    dword ptr [0x10088684]
10012247  fstp    dword ptr [0x10088688]
1001224d  fstp    dword ptr [0x10088684]
10012253  fstp    dword ptr [0x10088688]
10012259  pop     edi
1001225a  pop     esi
1001225b  pop     ecx
1001225c  pop     ebx
1001225d  pop     edi
1001225e  pop     esi
1001225f  pop     ebx
10012260  pop     ebp
10012261  ret     

; ---- sub_10012270  0x10012270, 599 bytes
10012270  push    ebp
10012271  mov     ebp, esp
10012273  mov     eax, dword ptr [0x1014e54c]
10012278  push    ebx
10012279  mov     dword ptr [0x1014e5d8], eax
1001227e  xor     eax, eax
10012280  push    esi
10012281  push    edi
10012282  mov     dword ptr [0x1014e510], eax
10012287  mov     dword ptr [0x1014e514], eax
1001228c  mov     dword ptr [0x1014e588], eax
10012291  mov     dword ptr [0x1014e58c], eax
10012296  push    ebx
10012297  push    ecx
10012298  push    esi
10012299  push    edi
1001229a  mov     ebx, dword ptr [ebp + 8]
1001229d  mov     ecx, dword ptr [ebp + 0xc]
100122a0  mov     eax, dword ptr [ebx]
100122a2  mov     edx, dword ptr [ecx]
100122a4  sub     edx, eax
100122a6  jle     0x100124be
100122ac  mov     esi, eax
100122ae  inc     edx
100122af  shl     eax, 1
100122b1  add     dword ptr [0x1014e5d8], eax
100122b7  add     dword ptr [0x10067a04], eax
100122bd  test    esi, 1
100122c3  je      0x1001237b
100122c9  fild    dword ptr [ebx + 0x4c]
100122cc  fmul    dword ptr [0x1002e250]
100122d2  fadd    qword ptr [0x1014e5d0]
100122d8  fild    dword ptr [ebx + 0x48]
100122db  fmul    dword ptr [0x1002e254]
100122e1  fadd    qword ptr [0x1014e5d0]
100122e7  fild    dword ptr [ebx + 0x44]
100122ea  fmul    dword ptr [0x1002e258]
100122f0  fadd    qword ptr [0x1014e5d0]
100122f6  fxch    st(2)
100122f8  fstp    qword ptr [0x1014e4b0]
100122fe  fstp    qword ptr [0x1014e500]
10012304  fld     dword ptr [ebx + 0x18]
10012307  fistp   dword ptr [0x1008868c]
1001230d  mov     esi, dword ptr [0x1014e4b0]
10012313  mov     eax, dword ptr [0x1014e500]
10012318  and     esi, 0x1f001f
1001231e  and     eax, 0x7e007e0
10012323  fstp    qword ptr [0x1014e4b0]
10012329  mov     ecx, dword ptr [0x1014e5d8]
1001232f  mov     ebx, dword ptr [0x1014e4b0]
10012335  and     ebx, 0xf800f800
1001233b  or      esi, eax
1001233d  mov     edi, dword ptr [0x1008868c]
10012343  mov     eax, dword ptr [0x10067a04]
10012348  add     dword ptr [0x1014e5d8], 2
1001234f  or      esi, ebx
10012351  shr     edi, 0x10
10012354  mov     ebx, dword ptr [ebp + 8]
10012357  mov     word ptr [eax], di
1001235a  mov     word ptr [ecx], si
1001235d  mov     ecx, dword ptr [ebp + 0xc]
10012360  dec     edx
10012361  je      0x100124be
10012367  mov     esi, edx
10012369  add     dword ptr [0x10067a04], 2
10012370  and     esi, 1
10012373  sub     edx, esi
10012375  je      0x100124be
1001237b  shr     edx, 1
1001237d  fld1    
1001237f  mov     dword ptr [0x1014e4fc], edx
10012385  fidiv   dword ptr [0x1014e4fc]
1001238b  fild    dword ptr [ecx + 0x44]
1001238e  fild    dword ptr [ebx + 0x44]
10012391  fsub    st(1), st(0)
10012393  fild    dword ptr [ecx + 0x48]
10012396  fild    dword ptr [ebx + 0x48]
10012399  fsub    st(1), st(0)
1001239b  fild    dword ptr [ecx + 0x4c]
1001239e  fild    dword ptr [ebx + 0x4c]
100123a1  fsub    st(1), st(0)
100123a3  fxch    st(5)
100123a5  fmul    st(6)
100123a7  frndint 
100123a9  fxch    st(3)
100123ab  fmul    st(6)
100123ad  frndint 
100123af  fxch    st(6)
100123b1  fmulp   st(1)
100123b3  frndint 
100123b5  fld     qword ptr [0x1002e260]
100123bb  fmul    st(3), st(0)
100123bd  fmulp   st(4)
100123bf  fld     dword ptr [0x1002e254]
100123c5  fmul    st(2), st(0)
100123c7  fmulp   st(6)
100123c9  fld     dword ptr [0x1002e250]
100123cf  fmul    st(1), st(0)
100123d1  fmulp   st(5)
100123d3  fld     dword ptr [ecx + 0x18]
100123d6  fsub    dword ptr [ebx + 0x18]
100123d9  fld     dword ptr [ebx + 0x18]
100123dc  fistp   dword ptr [0x1008868c]
100123e2  fistp   dword ptr [0x1008869c]
100123e8  fld     st(3)
100123ea  fadd    qword ptr [0x1014e5d0]
100123f0  fld     st(2)
100123f2  fadd    qword ptr [0x1014e5d0]
100123f8  fxch    st(1)
100123fa  fstp    qword ptr [0x1014e4b0]
10012400  mov     edi, dword ptr [0x1008868c]
10012406  mov     esi, dword ptr [0x10067a04]
1001240c  shr     edi, 0x10
1001240f  mov     ebx, dword ptr [0x1008869c]
10012415  mov     word ptr [esi], di
10012418  add     dword ptr [0x1008868c], ebx
1001241e  fstp    qword ptr [0x1014e500]
10012424  fld     st(4)
10012426  fadd    qword ptr [0x1014e5d0]
1001242c  mov     word ptr [esi + 2], di
10012430  mov     ecx, dword ptr [0x1014e4b0]
10012436  mov     eax, dword ptr [0x1014e500]
1001243b  fstp    qword ptr [0x1014e4b0]
10012441  fadd    st(4), st(0)
10012443  and     ecx, 0xf800f800
10012449  and     eax, 0x7e007e0
1001244e  mov     ebx, dword ptr [0x1014e4b0]
10012454  or      ecx, eax
10012456  fstp    qword ptr [0x1014e4b0]
1001245c  fadd    st(4)
1001245e  fstp    qword ptr [0x1014e500]
10012464  fadd    st(1), st(0)
10012466  fld     qword ptr [0x1014e500]
1001246c  fld     qword ptr [0x1014e4b0]
10012472  and     ebx, 0x1f001f
10012478  mov     edi, dword ptr [0x1014e5d8]
1001247e  or      ecx, ebx
10012480  add     dword ptr [0x1014e5d8], 4
10012487  rol     ecx, 0x10
1001248a  mov     dword ptr [edi], ecx
1001248c  add     dword ptr [0x10067a04], 4
10012493  dec     edx
10012494  jne     0x100123e8
1001249a  fstp    dword ptr [0x10088684]
100124a0  fstp    dword ptr [0x10088688]
100124a6  fstp    dword ptr [0x10088684]
100124ac  fstp    dword ptr [0x10088688]
100124b2  fstp    dword ptr [0x10088684]
100124b8  fstp    dword ptr [0x10088688]
100124be  pop     edi
100124bf  pop     esi
100124c0  pop     ecx
100124c1  pop     ebx
100124c2  pop     edi
100124c3  pop     esi
100124c4  pop     ebx
100124c5  pop     ebp
100124c6  ret     

; ---- sub_100124d0  0x100124d0, 608 bytes
100124d0  push    ebp
100124d1  mov     ebp, esp
100124d3  mov     eax, dword ptr [0x1014e54c]
100124d8  push    ebx
100124d9  mov     dword ptr [0x1014e5d8], eax
100124de  xor     eax, eax
100124e0  push    esi
100124e1  push    edi
100124e2  mov     dword ptr [0x1014e510], eax
100124e7  mov     dword ptr [0x1014e514], eax
100124ec  mov     dword ptr [0x1014e588], eax
100124f1  mov     dword ptr [0x1014e58c], eax
100124f6  push    ebx
100124f7  push    ecx
100124f8  push    esi
100124f9  push    edi
100124fa  mov     ebx, dword ptr [ebp + 8]
100124fd  mov     ecx, dword ptr [ebp + 0xc]
10012500  mov     eax, dword ptr [ebx]
10012502  mov     edx, dword ptr [ecx]
10012504  sub     edx, eax
10012506  jle     0x10012727
1001250c  mov     esi, eax
1001250e  inc     edx
1001250f  shl     eax, 1
10012511  add     dword ptr [0x1014e5d8], eax
10012517  add     dword ptr [0x10067a04], eax
1001251d  test    esi, 1
10012523  je      0x100125e0
10012529  fild    dword ptr [ebx + 0x4c]
1001252c  fmul    dword ptr [0x1002e250]
10012532  fadd    qword ptr [0x1014e5d0]
10012538  fild    dword ptr [ebx + 0x48]
1001253b  fmul    dword ptr [0x1002e254]
10012541  fadd    qword ptr [0x1014e5d0]
10012547  fild    dword ptr [ebx + 0x44]
1001254a  fmul    dword ptr [0x1002e258]
10012550  fadd    qword ptr [0x1014e5d0]
10012556  fxch    st(2)
10012558  fstp    qword ptr [0x1014e4b0]
1001255e  fstp    qword ptr [0x1014e500]
10012564  fld     dword ptr [ebx + 0x18]
10012567  fistp   dword ptr [0x1008868c]
1001256d  mov     esi, dword ptr [0x1014e4b0]
10012573  mov     eax, dword ptr [0x1014e500]
10012578  and     esi, 0x1f001f
1001257e  and     eax, 0x7e007e0
10012583  fstp    qword ptr [0x1014e4b0]
10012589  mov     ecx, dword ptr [0x1014e5d8]
1001258f  mov     ebx, dword ptr [0x1014e4b0]
10012595  and     ebx, 0xf800f800
1001259b  or      esi, eax
1001259d  mov     edi, dword ptr [0x1008868c]
100125a3  mov     eax, dword ptr [0x10067a04]
100125a8  add     dword ptr [0x1014e5d8], 2
100125af  or      esi, ebx
100125b1  shr     edi, 0x10
100125b4  mov     ebx, dword ptr [ebp + 8]
100125b7  cmp     word ptr [eax], di
100125ba  jg      0x100125c2
100125bc  mov     word ptr [eax], di
100125bf  mov     word ptr [ecx], si
100125c2  mov     ecx, dword ptr [ebp + 0xc]
100125c5  add     dword ptr [0x10067a04], 2
100125cc  dec     edx
100125cd  je      0x10012727
100125d3  mov     esi, edx
100125d5  and     esi, 1
100125d8  sub     edx, esi
100125da  je      0x10012727
100125e0  shr     edx, 1
100125e2  fld1    
100125e4  mov     dword ptr [0x1014e4fc], edx
100125ea  fidiv   dword ptr [0x1014e4fc]
100125f0  fild    dword ptr [ecx + 0x44]
100125f3  fild    dword ptr [ebx + 0x44]
100125f6  fsub    st(1), st(0)
100125f8  fild    dword ptr [ecx + 0x48]
100125fb  fild    dword ptr [ebx + 0x48]
100125fe  fsub    st(1), st(0)
10012600  fild    dword ptr [ecx + 0x4c]
10012603  fild    dword ptr [ebx + 0x4c]
10012606  fsub    st(1), st(0)
10012608  fxch    st(5)
1001260a  fmul    st(6)
1001260c  frndint 
1001260e  fxch    st(3)
10012610  fmul    st(6)
10012612  frndint 
10012614  fxch    st(6)
10012616  fmulp   st(1)
10012618  frndint 
1001261a  fld     qword ptr [0x1002e260]
10012620  fmul    st(3), st(0)
10012622  fmulp   st(4)
10012624  fld     dword ptr [0x1002e254]
1001262a  fmul    st(2), st(0)
1001262c  fmulp   st(6)
1001262e  fld     dword ptr [0x1002e250]
10012634  fmul    st(1), st(0)
10012636  fmulp   st(5)
10012638  fld     dword ptr [ecx + 0x18]
1001263b  fsub    dword ptr [ebx + 0x18]
1001263e  fld     dword ptr [ebx + 0x18]
10012641  fistp   dword ptr [0x1008868c]
10012647  fistp   dword ptr [0x1008869c]
1001264d  fld     st(3)
1001264f  fadd    qword ptr [0x1014e5d0]
10012655  fld     st(2)
10012657  fadd    qword ptr [0x1014e5d0]
1001265d  fxch    st(1)
1001265f  fstp    qword ptr [0x1014e4b0]
10012665  fstp    qword ptr [0x1014e500]
1001266b  fld     st(4)
1001266d  fadd    qword ptr [0x1014e5d0]
10012673  mov     ecx, dword ptr [0x1014e4b0]
10012679  mov     eax, dword ptr [0x1014e500]
1001267e  fstp    qword ptr [0x1014e4b0]
10012684  fadd    st(4), st(0)
10012686  and     ecx, 0xf800f800
1001268c  and     eax, 0x7e007e0
10012691  mov     ebx, dword ptr [0x1014e4b0]
10012697  or      ecx, eax
10012699  fstp    qword ptr [0x1014e4b0]
1001269f  fadd    st(4)
100126a1  fstp    qword ptr [0x1014e500]
100126a7  fadd    st(1), st(0)
100126a9  fld     qword ptr [0x1014e500]
100126af  fld     qword ptr [0x1014e4b0]
100126b5  and     ebx, 0x1f001f
100126bb  mov     edi, dword ptr [0x1014e5d8]
100126c1  or      ecx, ebx
100126c3  add     dword ptr [0x1014e5d8], 4
100126ca  mov     eax, dword ptr [0x1008868c]
100126cf  mov     esi, dword ptr [0x10067a04]
100126d5  shr     eax, 0x10
100126d8  mov     ebx, dword ptr [0x1008869c]
100126de  cmp     word ptr [esi], ax
100126e1  jg      0x100126f5
100126e3  mov     word ptr [esi], ax
100126e6  rol     ecx, 0x10
100126e9  add     dword ptr [0x1008868c], ebx
100126ef  mov     word ptr [esi + 2], ax
100126f3  mov     dword ptr [edi], ecx
100126f5  add     dword ptr [0x10067a04], 4
100126fc  dec     edx
100126fd  jne     0x1001264d
10012703  fstp    dword ptr [0x10088684]
10012709  fstp    dword ptr [0x10088688]
1001270f  fstp    dword ptr [0x10088684]
10012715  fstp    dword ptr [0x10088688]
1001271b  fstp    dword ptr [0x10088684]
10012721  fstp    dword ptr [0x10088688]
10012727  pop     edi
10012728  pop     esi
10012729  pop     ecx
1001272a  pop     ebx
1001272b  pop     edi
1001272c  pop     esi
1001272d  pop     ebx
1001272e  pop     ebp
1001272f  ret     

; ---- sub_10012730  0x10012730, 598 bytes
10012730  push    ebp
10012731  mov     ebp, esp
10012733  mov     eax, dword ptr [0x1014e54c]
10012738  push    ebx
10012739  mov     dword ptr [0x1014e5d8], eax
1001273e  xor     eax, eax
10012740  push    esi
10012741  push    edi
10012742  mov     dword ptr [0x1014e510], eax
10012747  mov     dword ptr [0x1014e514], eax
1001274c  mov     dword ptr [0x1014e588], eax
10012751  mov     dword ptr [0x1014e58c], eax
10012756  push    ebx
10012757  push    ecx
10012758  push    esi
10012759  push    edi
1001275a  mov     ebx, dword ptr [ebp + 8]
1001275d  mov     ecx, dword ptr [ebp + 0xc]
10012760  mov     eax, dword ptr [ebx]
10012762  mov     edx, dword ptr [ecx]
10012764  sub     edx, eax
10012766  jle     0x1001297d
1001276c  mov     esi, eax
1001276e  inc     edx
1001276f  shl     eax, 1
10012771  add     dword ptr [0x1014e5d8], eax
10012777  add     dword ptr [0x10067a04], eax
1001277d  test    esi, 1
10012783  je      0x1001283d
10012789  fild    dword ptr [ebx + 0x4c]
1001278c  fmul    dword ptr [0x1002e250]
10012792  fadd    qword ptr [0x1014e5d0]
10012798  fild    dword ptr [ebx + 0x48]
1001279b  fmul    dword ptr [0x1002e254]
100127a1  fadd    qword ptr [0x1014e5d0]
100127a7  fild    dword ptr [ebx + 0x44]
100127aa  fmul    dword ptr [0x1002e258]
100127b0  fadd    qword ptr [0x1014e5d0]
100127b6  fxch    st(2)
100127b8  fstp    qword ptr [0x1014e4b0]
100127be  fstp    qword ptr [0x1014e500]
100127c4  fld     dword ptr [ebx + 0x18]
100127c7  fistp   dword ptr [0x1008868c]
100127cd  mov     esi, dword ptr [0x1014e4b0]
100127d3  mov     eax, dword ptr [0x1014e500]
100127d8  and     esi, 0x1f001f
100127de  and     eax, 0x7e007e0
100127e3  fstp    qword ptr [0x1014e4b0]
100127e9  mov     ecx, dword ptr [0x1014e5d8]
100127ef  mov     ebx, dword ptr [0x1014e4b0]
100127f5  and     ebx, 0xf800f800
100127fb  or      esi, eax
100127fd  mov     edi, dword ptr [0x1008868c]
10012803  mov     eax, dword ptr [0x10067a04]
10012808  add     dword ptr [0x1014e5d8], 2
1001280f  or      esi, ebx
10012811  shr     edi, 0x10
10012814  mov     ebx, dword ptr [ebp + 8]
10012817  cmp     word ptr [eax], di
1001281a  jg      0x1001281f
1001281c  mov     word ptr [ecx], si
1001281f  mov     ecx, dword ptr [ebp + 0xc]
10012822  add     dword ptr [0x10067a04], 2
10012829  dec     edx
1001282a  je      0x1001297d
10012830  mov     esi, edx
10012832  and     esi, 1
10012835  sub     edx, esi
10012837  je      0x1001297d
1001283d  shr     edx, 1
1001283f  fld1    
10012841  mov     dword ptr [0x1014e4fc], edx
10012847  fidiv   dword ptr [0x1014e4fc]
1001284d  fild    dword ptr [ecx + 0x44]
10012850  fild    dword ptr [ebx + 0x44]
10012853  fsub    st(1), st(0)
10012855  fild    dword ptr [ecx + 0x48]
10012858  fild    dword ptr [ebx + 0x48]
1001285b  fsub    st(1), st(0)
1001285d  fild    dword ptr [ecx + 0x4c]
10012860  fild    dword ptr [ebx + 0x4c]
10012863  fsub    st(1), st(0)
10012865  fxch    st(5)
10012867  fmul    st(6)
10012869  frndint 
1001286b  fxch    st(3)
1001286d  fmul    st(6)
1001286f  frndint 
10012871  fxch    st(6)
10012873  fmulp   st(1)
10012875  frndint 
10012877  fld     qword ptr [0x1002e260]
1001287d  fmul    st(3), st(0)
1001287f  fmulp   st(4)
10012881  fld     dword ptr [0x1002e254]
10012887  fmul    st(2), st(0)
10012889  fmulp   st(6)
1001288b  fld     dword ptr [0x1002e250]
10012891  fmul    st(1), st(0)
10012893  fmulp   st(5)
10012895  fld     dword ptr [ecx + 0x18]
10012898  fsub    dword ptr [ebx + 0x18]
1001289b  fld     dword ptr [ebx + 0x18]
1001289e  fistp   dword ptr [0x1008868c]
100128a4  fistp   dword ptr [0x1008869c]
100128aa  fld     st(3)
100128ac  fadd    qword ptr [0x1014e5d0]
100128b2  fld     st(2)
100128b4  fadd    qword ptr [0x1014e5d0]
100128ba  fxch    st(1)
100128bc  fstp    qword ptr [0x1014e4b0]
100128c2  fstp    qword ptr [0x1014e500]
100128c8  fld     st(4)
100128ca  fadd    qword ptr [0x1014e5d0]
100128d0  mov     ecx, dword ptr [0x1014e4b0]
100128d6  mov     eax, dword ptr [0x1014e500]
100128db  fstp    qword ptr [0x1014e4b0]
100128e1  fadd    st(4), st(0)
100128e3  and     ecx, 0xf800f800
100128e9  and     eax, 0x7e007e0
100128ee  mov     ebx, dword ptr [0x1014e4b0]
100128f4  or      ecx, eax
100128f6  fstp    qword ptr [0x1014e4b0]
100128fc  fadd    st(4)
100128fe  fstp    qword ptr [0x1014e500]
10012904  fadd    st(1), st(0)
10012906  fld     qword ptr [0x1014e500]
1001290c  fld     qword ptr [0x1014e4b0]
10012912  and     ebx, 0x1f001f
10012918  mov     edi, dword ptr [0x1014e5d8]
1001291e  or      ecx, ebx
10012920  add     dword ptr [0x1014e5d8], 4
10012927  mov     eax, dword ptr [0x1008868c]
1001292c  mov     esi, dword ptr [0x10067a04]
10012932  shr     eax, 0x10
10012935  mov     ebx, dword ptr [0x1008869c]
1001293b  cmp     word ptr [esi], ax
1001293e  jg      0x1001294b
10012940  rol     ecx, 0x10
10012943  add     dword ptr [0x1008868c], ebx
10012949  mov     dword ptr [edi], ecx
1001294b  add     dword ptr [0x10067a04], 4
10012952  dec     edx
10012953  jne     0x100128aa
10012959  fstp    dword ptr [0x10088684]
1001295f  fstp    dword ptr [0x10088688]
10012965  fstp    dword ptr [0x10088684]
1001296b  fstp    dword ptr [0x10088688]
10012971  fstp    dword ptr [0x10088684]
10012977  fstp    dword ptr [0x10088688]
1001297d  pop     edi
1001297e  pop     esi
1001297f  pop     ecx
10012980  pop     ebx
10012981  pop     edi
10012982  pop     esi
10012983  pop     ebx
10012984  pop     ebp
10012985  ret     

; ---- sub_10012990  0x10012990, 4800 bytes
10012990  push    ebp
10012991  mov     ebp, esp
10012993  mov     eax, dword ptr [0x1014e54c]
10012998  push    ebx
10012999  push    esi
1001299a  push    edi
1001299b  mov     dword ptr [0x1014e5d8], eax
100129a0  push    ebx
100129a1  push    ecx
100129a2  push    esi
100129a3  push    edi
100129a4  mov     eax, dword ptr [ebp + 8]
100129a7  mov     ecx, dword ptr [ebp + 0xc]
100129aa  sub     ecx, eax
100129ac  jle     0x10013c47
100129b2  mov     edi, dword ptr [0x1014e508]
100129b8  mov     dword ptr [0x102bc968], edi
100129be  fild    dword ptr [ebp + 0x10]
100129c1  mov     esi, dword ptr [ebp + 8]
100129c4  mov     edi, dword ptr [0x1014e5d8]
100129ca  shl     esi, 1
100129cc  mov     eax, ecx
100129ce  add     edi, esi
100129d0  add     dword ptr [0x10067a04], esi
100129d6  shr     ecx, 4
100129d9  and     eax, 0xf
100129dc  jne     0x100129e4
100129de  dec     ecx
100129df  mov     eax, 0x10
100129e4  mov     dword ptr [0x102bc994], ecx
100129ea  mov     dword ptr [0x102bc998], eax
100129ef  fild    dword ptr [ebp + 8]
100129f2  fld     dword ptr [0x1014e534]
100129f8  fld     dword ptr [0x1014e530]
100129fe  fmul    st(2)
10012a00  fld     dword ptr [0x1014e590]
10012a06  fld     dword ptr [0x1014e598]
10012a0c  fxch    st(3)
10012a0e  fmul    st(5)
10012a10  fxch    st(2)
10012a12  fadd    dword ptr [0x1014e584]
10012a18  fxch    st(3)
10012a1a  fmul    st(4)
10012a1c  fxch    st(2)
10012a1e  faddp   st(3)
10012a20  fmul    st(4)
10012a22  fxch    st(1)
10012a24  fadd    dword ptr [0x1014e570]
10012a2a  fld     dword ptr [0x1014e53c]
10012a30  fld     dword ptr [0x1014e53c]
10012a36  fmul    dword ptr [0x1002e15c]
10012a3c  fmul    dword ptr [0x1002a224]
10012a42  fistp   dword ptr [0x102bc958]
10012a48  fmulp   st(4)
10012a4a  faddp   st(1)
10012a4c  fld     dword ptr [0x1014e540]
10012a52  fmulp   st(4)
10012a54  fxch    st(2)
10012a56  fadd    dword ptr [0x1014e518]
10012a5c  faddp   st(3)
10012a5e  fld1    
10012a60  fdiv    st(3)
10012a62  fld     st(0)
10012a64  fmul    st(3)
10012a66  fxch    st(4)
10012a68  fld     st(0)
10012a6a  fmul    dword ptr [0x1002e15c]
10012a70  fistp   dword ptr [0x102bc9d8]
10012a76  fadd    dword ptr [0x1014e4a4]
10012a7c  fxch    st(1)
10012a7e  fmul    st(2)
10012a80  fxch    st(3)
10012a82  fadd    dword ptr [0x1014e578]
10012a88  fxch    st(2)
10012a8a  fadd    dword ptr [0x1014e4cc]
10012a90  fld1    
10012a92  fdiv    st(2)
10012a94  fld     st(0)
10012a96  fmul    st(4)
10012a98  fxch    st(1)
10012a9a  fmul    st(2)
10012a9c  test    ecx, ecx
10012a9e  je      0x10013775
10012aa4  fstp    dword ptr [0x102bc9dc]
10012aaa  fld     st(4)
10012aac  fmul    dword ptr [0x1014e5c4]
10012ab2  fld     st(5)
10012ab4  fadd    qword ptr [0x102bc980]
10012aba  fxch    st(1)
10012abc  fadd    qword ptr [0x102bc980]
10012ac2  fxch    st(1)
10012ac4  fstp    qword ptr [0x1014e4b0]
10012aca  fstp    qword ptr [0x1014e500]
10012ad0  mov     ebx, dword ptr [0x1014e4b0]
10012ad6  mov     eax, dword ptr [0x1014e500]
10012adb  fld     st(5)
10012add  fmul    dword ptr [0x1014e5b8]
10012ae3  add     ebx, dword ptr [0x1014e59c]
10012ae9  add     eax, dword ptr [0x1014e4ec]
10012aef  mov     dword ptr [0x10067968], ebx
10012af5  mov     dword ptr [0x102bc9a4], eax
10012afa  fld     st(6)
10012afc  fadd    qword ptr [0x102bc980]
10012b02  fxch    st(1)
10012b04  fadd    qword ptr [0x102bc980]
10012b0a  fxch    st(1)
10012b0c  fstp    qword ptr [0x1014e4b0]
10012b12  fstp    qword ptr [0x1014e500]
10012b18  fsubr   st(5), st(0)
10012b1a  mov     ebx, dword ptr [0x1014e4b0]
10012b20  mov     eax, dword ptr [0x1014e500]
10012b25  fld     dword ptr [0x102bc9dc]
10012b2b  add     ebx, dword ptr [0x1014e4a8]
10012b31  add     eax, dword ptr [0x1014e560]
10012b37  mov     dword ptr [0x1006796c], ebx
10012b3d  mov     dword ptr [0x102bc9bc], eax
10012b42  fsubr   st(5), st(0)
10012b44  fxch    st(6)
10012b46  fadd    qword ptr [0x102bc950]
10012b4c  fxch    st(5)
10012b4e  fadd    qword ptr [0x102bc950]
10012b54  fxch    st(5)
10012b56  fstp    qword ptr [0x102bc9b0]
10012b5c  fxch    st(5)
10012b5e  fxch    st(4)
10012b60  fstp    qword ptr [0x102bc9a8]
10012b66  fadd    dword ptr [0x1014e4cc]
10012b6c  fxch    st(1)
10012b6e  fadd    dword ptr [0x1014e4a4]
10012b74  fxch    st(2)
10012b76  fadd    dword ptr [0x1014e578]
10012b7c  fxch    st(2)
10012b7e  fxch    st(1)
10012b80  fld1    
10012b82  fdiv    st(2)
10012b84  mov     ebx, dword ptr [0x102bc9a4]
10012b8a  cmp     ebx, dword ptr [0x1014e4bc]
10012b90  jle     0x10012ba0
10012b92  mov     ecx, dword ptr [0x1014e4bc]
10012b98  mov     dword ptr [0x102bc9a4], ecx
10012b9e  jmp     0x10012baf
10012ba0  cmp     ebx, 0
10012ba3  jge     0x10012baf
10012ba5  mov     dword ptr [0x102bc9a4], 0
10012baf  mov     eax, dword ptr [0x102bc9bc]
10012bb4  cmp     eax, dword ptr [0x1014e4c0]
10012bba  jle     0x10012bca
10012bbc  mov     ecx, dword ptr [0x1014e4c0]
10012bc2  mov     dword ptr [0x102bc9bc], ecx
10012bc8  jmp     0x10012bd9
10012bca  cmp     eax, 0
10012bcd  jge     0x10012bd9
10012bcf  mov     dword ptr [0x102bc9bc], 0
10012bd9  mov     esi, dword ptr [0x102bc9a4]
10012bdf  mov     eax, dword ptr [0x102bc9bc]
10012be4  mov     ecx, dword ptr [0x1014e4b8]
10012bea  sar     esi, cl
10012bec  sar     eax, cl
10012bee  and     esi, 0xff
10012bf4  and     eax, 0xff
10012bf9  mov     dword ptr [0x102bc96c], esi
10012bff  mov     dword ptr [0x102bc9a0], eax
10012c04  mov     esi, dword ptr [0x102bc9a4]
10012c0a  mov     eax, dword ptr [0x102bc9bc]
10012c0f  mov     ecx, dword ptr [0x1014e4ac]
10012c15  shr     esi, cl
10012c17  shr     eax, cl
10012c19  imul    eax, dword ptr [0x1014e5bc]
10012c20  add     esi, eax
10012c22  mov     edx, esi
10012c24  shl     esi, 1
10012c26  add     edx, esi
10012c28  add     edx, dword ptr [0x1014e52c]
10012c2e  xor     ecx, ecx
10012c30  mov     cl, byte ptr [edx + 3]
10012c33  mov     eax, ecx
10012c35  mov     cl, byte ptr [edx]
10012c37  sub     eax, ecx
10012c39  imul    eax, dword ptr [0x102bc96c]
10012c40  shl     ecx, 8
10012c43  add     eax, ecx
10012c45  mov     dword ptr [0x102bc98c], eax
10012c4a  xor     ecx, ecx
10012c4c  mov     cl, byte ptr [edx + 4]
10012c4f  mov     eax, ecx
10012c51  mov     cl, byte ptr [edx + 1]
10012c54  sub     eax, ecx
10012c56  imul    eax, dword ptr [0x102bc96c]
10012c5d  shl     ecx, 8
10012c60  add     eax, ecx
10012c62  mov     dword ptr [0x102bc978], eax
10012c67  xor     ecx, ecx
10012c69  mov     cl, byte ptr [edx + 5]
10012c6c  mov     eax, ecx
10012c6e  mov     cl, byte ptr [edx + 2]
10012c71  sub     eax, ecx
10012c73  imul    eax, dword ptr [0x102bc96c]
10012c7a  shl     ecx, 8
10012c7d  add     eax, ecx
10012c7f  mov     dword ptr [0x102bc970], eax
10012c84  add     edx, dword ptr [0x1014e5bc]
10012c8a  add     edx, dword ptr [0x1014e5bc]
10012c90  add     edx, dword ptr [0x1014e5bc]
10012c96  xor     ecx, ecx
10012c98  mov     cl, byte ptr [edx + 3]
10012c9b  mov     eax, ecx
10012c9d  mov     cl, byte ptr [edx]
10012c9f  sub     eax, ecx
10012ca1  imul    eax, dword ptr [0x102bc96c]
10012ca8  shl     ecx, 8
10012cab  add     eax, ecx
10012cad  mov     dword ptr [0x102bc990], eax
10012cb2  xor     ecx, ecx
10012cb4  mov     cl, byte ptr [edx + 4]
10012cb7  mov     eax, ecx
10012cb9  mov     cl, byte ptr [edx + 1]
10012cbc  sub     eax, ecx
10012cbe  imul    eax, dword ptr [0x102bc96c]
10012cc5  shl     ecx, 8
10012cc8  add     eax, ecx
10012cca  mov     dword ptr [0x102bc97c], eax
10012ccf  xor     ecx, ecx
10012cd1  mov     cl, byte ptr [edx + 5]
10012cd4  mov     eax, ecx
10012cd6  mov     cl, byte ptr [edx + 2]
10012cd9  sub     eax, ecx
10012cdb  imul    eax, dword ptr [0x102bc96c]
10012ce2  shl     ecx, 8
10012ce5  add     eax, ecx
10012ce7  mov     dword ptr [0x102bc974], eax
10012cec  mov     eax, dword ptr [0x102bc990]
10012cf1  sub     eax, dword ptr [0x102bc98c]
10012cf7  imul    eax, dword ptr [0x102bc9a0]
10012cfe  sar     eax, 8
10012d01  add     eax, dword ptr [0x102bc98c]
10012d07  shr     eax, 8
10012d0a  and     eax, 0xfe
10012d0f  mov     dword ptr [0x102bc9b8], eax
10012d14  mov     eax, dword ptr [0x102bc97c]
10012d19  sub     eax, dword ptr [0x102bc978]
10012d1f  imul    eax, dword ptr [0x102bc9a0]
10012d26  sar     eax, 8
10012d29  add     eax, dword ptr [0x102bc978]
10012d2f  shr     eax, 8
10012d32  and     eax, 0xfe
10012d37  mov     dword ptr [0x102bc99c], eax
10012d3c  mov     eax, dword ptr [0x102bc974]
10012d41  sub     eax, dword ptr [0x102bc970]
10012d47  imul    eax, dword ptr [0x102bc9a0]
10012d4e  sar     eax, 8
10012d51  add     eax, dword ptr [0x102bc970]
10012d57  shr     eax, 8
10012d5a  and     eax, 0xfe
10012d5f  mov     dword ptr [0x102bc988], eax
10012d64  fstp    dword ptr [0x102bc9c4]
10012d6a  fstp    dword ptr [0x102bc9c0]
10012d70  fstp    dword ptr [0x102bc9cc]
10012d76  fstp    dword ptr [0x102bc9c8]
10012d7c  fstp    dword ptr [0x102bc9d4]
10012d82  fstp    dword ptr [0x102bc9d0]
10012d88  fild    dword ptr [0x102bc9b8]
10012d8e  fild    dword ptr [0x102bc99c]
10012d94  fild    dword ptr [0x102bc988]
10012d9a  mov     ebx, dword ptr [0x10067968]
10012da0  mov     eax, dword ptr [0x1006796c]
10012da5  add     ebx, dword ptr [0x1014e4dc]
10012dab  add     eax, dword ptr [0x1014e550]
10012db1  mov     ecx, dword ptr [0x1014e5b4]
10012db7  mov     dword ptr [0x1014e4b0], ebx
10012dbd  shl     eax, cl
10012dbf  push    ebp
10012dc0  mov     dword ptr [0x1014e500], eax
10012dc5  mov     ebp, dword ptr [0x102bc9b0]
10012dcb  and     eax, dword ptr [0x1014e5a8]
10012dd1  and     ebx, dword ptr [0x1014e4e8]
10012dd7  shl     ebp, cl
10012dd9  add     eax, ebx
10012ddb  mov     edx, dword ptr [0x1014e500]
10012de1  mov     esi, dword ptr [0x102bc968]
10012de7  shr     eax, 0x10
10012dea  mov     dword ptr [0x102bc9b0], ebp
10012df0  mov     ebx, dword ptr [0x1014e4b0]
10012df6  mov     ax, word ptr [esi + eax*2]
10012dfa  add     edx, dword ptr [0x102bc9b0]
10012e00  xor     eax, 0
10012e03  mov     ecx, edx
10012e05  add     ebx, dword ptr [0x102bc9a8]
10012e0b  and     ecx, dword ptr [0x1014e5a8]
10012e11  rol     eax, 0x10
10012e14  and     ebx, dword ptr [0x1014e4e8]
10012e1a  xor     eax, 0
10012e1d  add     ecx, ebx
10012e1f  add     edx, dword ptr [0x102bc9b0]
10012e25  mov     esi, dword ptr [0x102bc968]
10012e2b  shr     ecx, 0x10
10012e2e  add     ebx, dword ptr [0x102bc9a8]
10012e34  mov     ax, word ptr [esi + ecx*2]
10012e38  mov     ecx, edx
10012e3a  xor     eax, 0
10012e3d  and     ecx, dword ptr [0x1014e5a8]
10012e43  mov     esi, eax
10012e45  mov     ebp, eax
10012e47  and     esi, 0xf800f800
10012e4d  and     ebp, 0x7e007e0
10012e53  mov     dword ptr [0x1014e588], esi
10012e59  mov     dword ptr [0x1014e510], ebp
10012e5f  fild    qword ptr [0x1014e588]
10012e65  mov     ebp, eax
10012e67  fmul    st(3)
10012e69  fild    qword ptr [0x1014e510]
10012e6f  and     ebp, 0x1f001f
10012e75  and     ebx, dword ptr [0x1014e4e8]
10012e7b  mov     dword ptr [0x1014e548], ebp
10012e81  fmul    st(3)
10012e83  fild    dword ptr [0x1014e548]
10012e89  fmul    st(3)
10012e8b  fxch    st(2)
10012e8d  fadd    qword ptr [0x1014e5d0]
10012e93  fxch    st(1)
10012e95  fadd    qword ptr [0x1014e5d0]
10012e9b  fxch    st(2)
10012e9d  fadd    qword ptr [0x1014e5d0]
10012ea3  fxch    st(1)
10012ea5  fstp    qword ptr [0x1014e4b0]
10012eab  fstp    qword ptr [0x1014e500]
10012eb1  mov     eax, dword ptr [0x1014e4b0]
10012eb6  mov     ebp, dword ptr [0x1014e500]
10012ebc  fstp    qword ptr [0x1014e4b0]
10012ec2  and     eax, 0xf800f800
10012ec7  and     ebp, 0x1f001f
10012ecd  mov     esi, dword ptr [0x1014e4b0]
10012ed3  or      ebp, eax
10012ed5  add     ecx, ebx
10012ed7  and     esi, 0x7e007e0
10012edd  shr     ecx, 0x10
10012ee0  or      ebp, esi
10012ee2  xor     eax, 0
10012ee5  mov     esi, dword ptr [0x102bc968]
10012eeb  rol     ebp, 0x10
10012eee  add     edx, dword ptr [0x102bc9b0]
10012ef4  mov     ax, word ptr [esi + ecx*2]
10012ef8  mov     ecx, dword ptr [0x102bc9d8]
10012efe  mov     esi, dword ptr [0x102bc9d8]
10012f04  add     ecx, dword ptr [0x102bc958]
10012f0a  shr     esi, 0x10
10012f0d  mov     dword ptr [0x102bc9d8], ecx
10012f13  mov     ecx, dword ptr [0x10067a04]
10012f19  cmp     si, word ptr [ecx]
10012f1c  jle     0x10012f27
10012f1e  mov     dword ptr [edi], ebp
10012f20  mov     word ptr [ecx], si
10012f23  mov     word ptr [ecx + 2], si
10012f27  mov     ecx, edx
10012f29  add     ebx, dword ptr [0x102bc9a8]
10012f2f  and     ecx, dword ptr [0x1014e5a8]
10012f35  and     ebx, dword ptr [0x1014e4e8]
10012f3b  xor     eax, 0
10012f3e  add     ecx, ebx
10012f40  mov     esi, dword ptr [0x102bc968]
10012f46  rol     eax, 0x10
10012f49  add     edx, dword ptr [0x102bc9b0]
10012f4f  shr     ecx, 0x10
10012f52  add     ebx, dword ptr [0x102bc9a8]
10012f58  mov     ax, word ptr [esi + ecx*2]
10012f5c  mov     ecx, edx
10012f5e  xor     eax, 0
10012f61  and     ecx, dword ptr [0x1014e5a8]
10012f67  mov     esi, eax
10012f69  mov     ebp, eax
10012f6b  and     esi, 0xf800f800
10012f71  and     ebp, 0x7e007e0
10012f77  mov     dword ptr [0x1014e588], esi
10012f7d  mov     dword ptr [0x1014e510], ebp
10012f83  fild    qword ptr [0x1014e588]
10012f89  mov     ebp, eax
10012f8b  fmul    st(3)
10012f8d  fild    qword ptr [0x1014e510]
10012f93  and     ebp, 0x1f001f
10012f99  and     ebx, dword ptr [0x1014e4e8]
10012f9f  mov     dword ptr [0x1014e548], ebp
10012fa5  fmul    st(3)
10012fa7  fild    dword ptr [0x1014e548]
10012fad  fmul    st(3)
10012faf  fxch    st(2)
10012fb1  fadd    qword ptr [0x1014e5d0]
10012fb7  fxch    st(1)
10012fb9  fadd    qword ptr [0x1014e5d0]
10012fbf  fxch    st(2)
10012fc1  fadd    qword ptr [0x1014e5d0]
10012fc7  fxch    st(1)
10012fc9  fstp    qword ptr [0x1014e4b0]
10012fcf  fstp    qword ptr [0x1014e500]
10012fd5  mov     eax, dword ptr [0x1014e4b0]
10012fda  mov     ebp, dword ptr [0x1014e500]
10012fe0  fstp    qword ptr [0x1014e4b0]
10012fe6  and     eax, 0xf800f800
10012feb  and     ebp, 0x1f001f
10012ff1  mov     esi, dword ptr [0x1014e4b0]
10012ff7  or      ebp, eax
10012ff9  add     ecx, ebx
10012ffb  and     esi, 0x7e007e0
10013001  shr     ecx, 0x10
10013004  or      ebp, esi
10013006  xor     eax, 0
10013009  mov     esi, dword ptr [0x102bc968]
1001300f  rol     ebp, 0x10
10013012  add     edx, dword ptr [0x102bc9b0]
10013018  mov     ax, word ptr [esi + ecx*2]
1001301c  mov     ecx, dword ptr [0x102bc9d8]
10013022  mov     esi, dword ptr [0x102bc9d8]
10013028  add     ecx, dword ptr [0x102bc958]
1001302e  shr     esi, 0x10
10013031  mov     dword ptr [0x102bc9d8], ecx
10013037  mov     ecx, dword ptr [0x10067a04]
1001303d  cmp     si, word ptr [ecx + 4]
10013041  jle     0x1001304e
10013043  mov     dword ptr [edi + 4], ebp
10013046  mov     word ptr [ecx + 4], si
1001304a  mov     word ptr [ecx + 6], si
1001304e  mov     ecx, edx
10013050  add     ebx, dword ptr [0x102bc9a8]
10013056  and     ecx, dword ptr [0x1014e5a8]
1001305c  and     ebx, dword ptr [0x1014e4e8]
10013062  xor     eax, 0
10013065  add     ecx, ebx
10013067  mov     esi, dword ptr [0x102bc968]
1001306d  rol     eax, 0x10
10013070  add     edx, dword ptr [0x102bc9b0]
10013076  shr     ecx, 0x10
10013079  add     ebx, dword ptr [0x102bc9a8]
1001307f  mov     ax, word ptr [esi + ecx*2]
10013083  mov     ecx, edx
10013085  xor     eax, 0
10013088  and     ecx, dword ptr [0x1014e5a8]
1001308e  mov     esi, eax
10013090  mov     ebp, eax
10013092  and     esi, 0xf800f800
10013098  and     ebp, 0x7e007e0
1001309e  mov     dword ptr [0x1014e588], esi
100130a4  mov     dword ptr [0x1014e510], ebp
100130aa  fild    qword ptr [0x1014e588]
100130b0  mov     ebp, eax
100130b2  fmul    st(3)
100130b4  fild    qword ptr [0x1014e510]
100130ba  and     ebp, 0x1f001f
100130c0  and     ebx, dword ptr [0x1014e4e8]
100130c6  mov     dword ptr [0x1014e548], ebp
100130cc  fmul    st(3)
100130ce  fild    dword ptr [0x1014e548]
100130d4  fmul    st(3)
100130d6  fxch    st(2)
100130d8  fadd    qword ptr [0x1014e5d0]
100130de  fxch    st(1)
100130e0  fadd    qword ptr [0x1014e5d0]
100130e6  fxch    st(2)
100130e8  fadd    qword ptr [0x1014e5d0]
100130ee  fxch    st(1)
100130f0  fstp    qword ptr [0x1014e4b0]
100130f6  fstp    qword ptr [0x1014e500]
100130fc  mov     eax, dword ptr [0x1014e4b0]
10013101  mov     ebp, dword ptr [0x1014e500]
10013107  fstp    qword ptr [0x1014e4b0]
1001310d  and     eax, 0xf800f800
10013112  and     ebp, 0x1f001f
10013118  mov     esi, dword ptr [0x1014e4b0]
1001311e  or      ebp, eax
10013120  add     ecx, ebx
10013122  and     esi, 0x7e007e0
10013128  shr     ecx, 0x10
1001312b  or      ebp, esi
1001312d  xor     eax, 0
10013130  mov     esi, dword ptr [0x102bc968]
10013136  rol     ebp, 0x10
10013139  add     edx, dword ptr [0x102bc9b0]
1001313f  mov     ax, word ptr [esi + ecx*2]
10013143  mov     ecx, dword ptr [0x102bc9d8]
10013149  mov     esi, dword ptr [0x102bc9d8]
1001314f  add     ecx, dword ptr [0x102bc958]
10013155  shr     esi, 0x10
10013158  mov     dword ptr [0x102bc9d8], ecx
1001315e  mov     ecx, dword ptr [0x10067a04]
10013164  cmp     si, word ptr [ecx + 8]
10013168  jle     0x10013175
1001316a  mov     dword ptr [edi + 8], ebp
1001316d  mov     word ptr [ecx + 8], si
10013171  mov     word ptr [ecx + 0xa], si
10013175  mov     ecx, edx
10013177  add     ebx, dword ptr [0x102bc9a8]
1001317d  and     ecx, dword ptr [0x1014e5a8]
10013183  and     ebx, dword ptr [0x1014e4e8]
10013189  xor     eax, 0
1001318c  add     ecx, ebx
1001318e  mov     esi, dword ptr [0x102bc968]
10013194  shr     ecx, 0x10
10013197  add     edx, dword ptr [0x102bc9b0]
1001319d  rol     eax, 0x10
100131a0  mov     ax, word ptr [esi + ecx*2]
100131a4  mov     ecx, edx
100131a6  xor     eax, 0
100131a9  and     ecx, dword ptr [0x1014e5a8]
100131af  mov     esi, eax
100131b1  mov     ebp, eax
100131b3  and     esi, 0xf800f800
100131b9  and     ebp, 0x7e007e0
100131bf  mov     dword ptr [0x1014e588], esi
100131c5  mov     dword ptr [0x1014e510], ebp
100131cb  add     ebx, dword ptr [0x102bc9a8]
100131d1  fild    qword ptr [0x1014e588]
100131d7  mov     ebp, eax
100131d9  fmul    st(3)
100131db  fild    qword ptr [0x1014e510]
100131e1  and     ebp, 0x1f001f
100131e7  and     ebx, dword ptr [0x1014e4e8]
100131ed  mov     dword ptr [0x1014e548], ebp
100131f3  fmul    st(3)
100131f5  fild    dword ptr [0x1014e548]
100131fb  fmul    st(3)
100131fd  fxch    st(2)
100131ff  fadd    qword ptr [0x1014e5d0]
10013205  fxch    st(1)
10013207  fadd    qword ptr [0x1014e5d0]
1001320d  fxch    st(2)
1001320f  fadd    qword ptr [0x1014e5d0]
10013215  fxch    st(1)
10013217  fstp    qword ptr [0x1014e4b0]
1001321d  fstp    qword ptr [0x1014e500]
10013223  mov     eax, dword ptr [0x1014e4b0]
10013228  mov     ebp, dword ptr [0x1014e500]
1001322e  fstp    qword ptr [0x1014e4b0]
10013234  and     eax, 0xf800f800
10013239  and     ebp, 0x1f001f
1001323f  mov     esi, dword ptr [0x1014e4b0]
10013245  or      ebp, eax
10013247  add     ecx, ebx
10013249  and     esi, 0x7e007e0
1001324f  shr     ecx, 0x10
10013252  or      ebp, esi
10013254  xor     eax, 0
10013257  mov     esi, dword ptr [0x102bc968]
1001325d  rol     ebp, 0x10
10013260  add     edx, dword ptr [0x102bc9b0]
10013266  mov     ax, word ptr [esi + ecx*2]
1001326a  mov     ecx, dword ptr [0x102bc9d8]
10013270  mov     esi, dword ptr [0x102bc9d8]
10013276  add     ecx, dword ptr [0x102bc958]
1001327c  shr     esi, 0x10
1001327f  mov     dword ptr [0x102bc9d8], ecx
10013285  mov     ecx, dword ptr [0x10067a04]
1001328b  cmp     si, word ptr [ecx + 0xc]
1001328f  jle     0x1001329c
10013291  mov     dword ptr [edi + 0xc], ebp
10013294  mov     word ptr [ecx + 0xc], si
10013298  mov     word ptr [ecx + 0xe], si
1001329c  mov     ecx, edx
1001329e  add     ebx, dword ptr [0x102bc9a8]
100132a4  and     ecx, dword ptr [0x1014e5a8]
100132aa  and     ebx, dword ptr [0x1014e4e8]
100132b0  xor     eax, 0
100132b3  add     ecx, ebx
100132b5  mov     esi, dword ptr [0x102bc968]
100132bb  shr     ecx, 0x10
100132be  add     edx, dword ptr [0x102bc9b0]
100132c4  rol     eax, 0x10
100132c7  mov     ax, word ptr [esi + ecx*2]
100132cb  mov     ecx, edx
100132cd  xor     eax, 0
100132d0  and     ecx, dword ptr [0x1014e5a8]
100132d6  mov     esi, eax
100132d8  mov     ebp, eax
100132da  and     esi, 0xf800f800
100132e0  and     ebp, 0x7e007e0
100132e6  mov     dword ptr [0x1014e588], esi
100132ec  mov     dword ptr [0x1014e510], ebp
100132f2  add     ebx, dword ptr [0x102bc9a8]
100132f8  fild    qword ptr [0x1014e588]
100132fe  mov     ebp, eax
10013300  fmul    st(3)
10013302  fild    qword ptr [0x1014e510]
10013308  and     ebp, 0x1f001f
1001330e  and     ebx, dword ptr [0x1014e4e8]
10013314  mov     dword ptr [0x1014e548], ebp
1001331a  fmul    st(3)
1001331c  fild    dword ptr [0x1014e548]
10013322  fmul    st(3)
10013324  fxch    st(2)
10013326  fadd    qword ptr [0x1014e5d0]
1001332c  fxch    st(1)
1001332e  fadd    qword ptr [0x1014e5d0]
10013334  fxch    st(2)
10013336  fadd    qword ptr [0x1014e5d0]
1001333c  fxch    st(1)
1001333e  fstp    qword ptr [0x1014e4b0]
10013344  fstp    qword ptr [0x1014e500]
1001334a  mov     eax, dword ptr [0x1014e4b0]
1001334f  mov     ebp, dword ptr [0x1014e500]
10013355  fstp    qword ptr [0x1014e4b0]
1001335b  and     eax, 0xf800f800
10013360  and     ebp, 0x1f001f
10013366  mov     esi, dword ptr [0x1014e4b0]
1001336c  or      ebp, eax
1001336e  add     ecx, ebx
10013370  and     esi, 0x7e007e0
10013376  shr     ecx, 0x10
10013379  or      ebp, esi
1001337b  xor     eax, 0
1001337e  mov     esi, dword ptr [0x102bc968]
10013384  rol     ebp, 0x10
10013387  add     edx, dword ptr [0x102bc9b0]
1001338d  mov     ax, word ptr [esi + ecx*2]
10013391  mov     ecx, dword ptr [0x102bc9d8]
10013397  mov     esi, dword ptr [0x102bc9d8]
1001339d  add     ecx, dword ptr [0x102bc958]
100133a3  shr     esi, 0x10
100133a6  mov     dword ptr [0x102bc9d8], ecx
100133ac  mov     ecx, dword ptr [0x10067a04]
100133b2  cmp     si, word ptr [ecx + 0x10]
100133b6  jle     0x100133c3
100133b8  mov     dword ptr [edi + 0x10], ebp
100133bb  mov     word ptr [ecx + 0x10], si
100133bf  mov     word ptr [ecx + 0x12], si
100133c3  mov     ecx, edx
100133c5  add     ebx, dword ptr [0x102bc9a8]
100133cb  and     ecx, dword ptr [0x1014e5a8]
100133d1  and     ebx, dword ptr [0x1014e4e8]
100133d7  xor     eax, 0
100133da  add     ecx, ebx
100133dc  mov     esi, dword ptr [0x102bc968]
100133e2  shr     ecx, 0x10
100133e5  add     edx, dword ptr [0x102bc9b0]
100133eb  rol     eax, 0x10
100133ee  mov     ax, word ptr [esi + ecx*2]
100133f2  mov     ecx, edx
100133f4  xor     eax, 0
100133f7  and     ecx, dword ptr [0x1014e5a8]
100133fd  mov     esi, eax
100133ff  mov     ebp, eax
10013401  and     esi, 0xf800f800
10013407  and     ebp, 0x7e007e0
1001340d  mov     dword ptr [0x1014e588], esi
10013413  mov     dword ptr [0x1014e510], ebp
10013419  add     ebx, dword ptr [0x102bc9a8]
1001341f  fild    qword ptr [0x1014e588]
10013425  mov     ebp, eax
10013427  fmul    st(3)
10013429  fild    qword ptr [0x1014e510]
1001342f  and     ebp, 0x1f001f
10013435  and     ebx, dword ptr [0x1014e4e8]
1001343b  mov     dword ptr [0x1014e548], ebp
10013441  fmul    st(3)
10013443  fild    dword ptr [0x1014e548]
10013449  fmul    st(3)
1001344b  fxch    st(2)
1001344d  fadd    qword ptr [0x1014e5d0]
10013453  fxch    st(1)
10013455  fadd    qword ptr [0x1014e5d0]
1001345b  fxch    st(2)
1001345d  fadd    qword ptr [0x1014e5d0]
10013463  fxch    st(1)
10013465  fstp    qword ptr [0x1014e4b0]
1001346b  fstp    qword ptr [0x1014e500]
10013471  mov     eax, dword ptr [0x1014e4b0]
10013476  mov     ebp, dword ptr [0x1014e500]
1001347c  fstp    qword ptr [0x1014e4b0]
10013482  and     eax, 0xf800f800
10013487  and     ebp, 0x1f001f
1001348d  mov     esi, dword ptr [0x1014e4b0]
10013493  or      ebp, eax
10013495  add     ecx, ebx
10013497  and     esi, 0x7e007e0
1001349d  shr     ecx, 0x10
100134a0  or      ebp, esi
100134a2  xor     eax, 0
100134a5  mov     esi, dword ptr [0x102bc968]
100134ab  rol     ebp, 0x10
100134ae  add     edx, dword ptr [0x102bc9b0]
100134b4  mov     ax, word ptr [esi + ecx*2]
100134b8  mov     ecx, dword ptr [0x102bc9d8]
100134be  mov     esi, dword ptr [0x102bc9d8]
100134c4  add     ecx, dword ptr [0x102bc958]
100134ca  shr     esi, 0x10
100134cd  mov     dword ptr [0x102bc9d8], ecx
100134d3  mov     ecx, dword ptr [0x10067a04]
100134d9  cmp     si, word ptr [ecx + 0x14]
100134dd  jle     0x100134ea
100134df  mov     dword ptr [edi + 0x14], ebp
100134e2  mov     word ptr [ecx + 0x14], si
100134e6  mov     word ptr [ecx + 0x16], si
100134ea  mov     ecx, edx
100134ec  add     ebx, dword ptr [0x102bc9a8]
100134f2  and     ecx, dword ptr [0x1014e5a8]
100134f8  and     ebx, dword ptr [0x1014e4e8]
100134fe  xor     eax, 0
10013501  add     ecx, ebx
10013503  mov     esi, dword ptr [0x102bc968]
10013509  shr     ecx, 0x10
1001350c  add     edx, dword ptr [0x102bc9b0]
10013512  rol     eax, 0x10
10013515  mov     ax, word ptr [esi + ecx*2]
10013519  mov     ecx, edx
1001351b  xor     eax, 0
1001351e  and     ecx, dword ptr [0x1014e5a8]
10013524  mov     esi, eax
10013526  mov     ebp, eax
10013528  and     esi, 0xf800f800
1001352e  and     ebp, 0x7e007e0
10013534  mov     dword ptr [0x1014e588], esi
1001353a  mov     dword ptr [0x1014e510], ebp
10013540  add     ebx, dword ptr [0x102bc9a8]
10013546  fild    qword ptr [0x1014e588]
1001354c  mov     ebp, eax
1001354e  fmul    st(3)
10013550  fild    qword ptr [0x1014e510]
10013556  and     ebp, 0x1f001f
1001355c  and     ebx, dword ptr [0x1014e4e8]
10013562  mov     dword ptr [0x1014e548], ebp
10013568  fmul    st(3)
1001356a  fild    dword ptr [0x1014e548]
10013570  fmul    st(3)
10013572  fxch    st(2)
10013574  fadd    qword ptr [0x1014e5d0]
1001357a  fxch    st(1)
1001357c  fadd    qword ptr [0x1014e5d0]
10013582  fxch    st(2)
10013584  fadd    qword ptr [0x1014e5d0]
1001358a  fxch    st(1)
1001358c  fstp    qword ptr [0x1014e4b0]
10013592  fstp    qword ptr [0x1014e500]
10013598  mov     eax, dword ptr [0x1014e4b0]
1001359d  mov     ebp, dword ptr [0x1014e500]
100135a3  fstp    qword ptr [0x1014e4b0]
100135a9  and     eax, 0xf800f800
100135ae  and     ebp, 0x1f001f
100135b4  mov     esi, dword ptr [0x1014e4b0]
100135ba  or      ebp, eax
100135bc  add     ecx, ebx
100135be  and     esi, 0x7e007e0
100135c4  shr     ecx, 0x10
100135c7  or      ebp, esi
100135c9  xor     eax, 0
100135cc  mov     esi, dword ptr [0x102bc968]
100135d2  rol     ebp, 0x10
100135d5  add     edx, dword ptr [0x102bc9b0]
100135db  mov     ax, word ptr [esi + ecx*2]
100135df  mov     ecx, dword ptr [0x102bc9d8]
100135e5  mov     esi, dword ptr [0x102bc9d8]
100135eb  add     ecx, dword ptr [0x102bc958]
100135f1  shr     esi, 0x10
100135f4  mov     dword ptr [0x102bc9d8], ecx
100135fa  mov     ecx, dword ptr [0x10067a04]
10013600  cmp     si, word ptr [ecx + 0x18]
10013604  jle     0x10013611
10013606  mov     dword ptr [edi + 0x18], ebp
10013609  mov     word ptr [ecx + 0x18], si
1001360d  mov     word ptr [ecx + 0x1a], si
10013611  mov     ecx, edx
10013613  add     ebx, dword ptr [0x102bc9a8]
10013619  and     ecx, dword ptr [0x1014e5a8]
1001361f  and     ebx, dword ptr [0x1014e4e8]
10013625  xor     eax, 0
10013628  add     ecx, ebx
1001362a  mov     esi, dword ptr [0x102bc968]
10013630  shr     ecx, 0x10
10013633  add     edx, dword ptr [0x102bc9b0]
10013639  rol     eax, 0x10
1001363c  mov     ax, word ptr [esi + ecx*2]
10013640  mov     ecx, edx
10013642  xor     eax, 0
10013645  and     ecx, dword ptr [0x1014e5a8]
1001364b  mov     esi, eax
1001364d  mov     ebp, eax
1001364f  and     esi, 0xf800f800
10013655  and     ebp, 0x7e007e0
1001365b  mov     dword ptr [0x1014e588], esi
10013661  mov     dword ptr [0x1014e510], ebp
10013667  add     ebx, dword ptr [0x102bc9a8]
1001366d  fild    qword ptr [0x1014e588]
10013673  mov     ebp, eax
10013675  fmul    st(3)
10013677  fild    qword ptr [0x1014e510]
1001367d  and     ebp, 0x1f001f
10013683  and     ebx, dword ptr [0x1014e4e8]
10013689  mov     dword ptr [0x1014e548], ebp
1001368f  fmul    st(3)
10013691  fild    dword ptr [0x1014e548]
10013697  fmul    st(3)
10013699  fxch    st(2)
1001369b  fadd    qword ptr [0x1014e5d0]
100136a1  fxch    st(1)
100136a3  fadd    qword ptr [0x1014e5d0]
100136a9  fxch    st(2)
100136ab  fadd    qword ptr [0x1014e5d0]
100136b1  fxch    st(1)
100136b3  fstp    qword ptr [0x1014e4b0]
100136b9  fstp    qword ptr [0x1014e500]
100136bf  mov     eax, dword ptr [0x1014e4b0]
100136c4  mov     ebp, dword ptr [0x1014e500]
100136ca  fstp    qword ptr [0x1014e4b0]
100136d0  and     eax, 0xf800f800
100136d5  and     ebp, 0x1f001f
100136db  mov     esi, dword ptr [0x1014e4b0]
100136e1  or      ebp, eax
100136e3  fstp    dword ptr [0x1014e4b0]
100136e9  fstp    dword ptr [0x1014e500]
100136ef  fstp    dword ptr [0x1014e4b0]
100136f5  and     esi, 0x7e007e0
100136fb  fld     dword ptr [0x102bc9d0]
10013701  fld     dword ptr [0x102bc9d4]
10013707  or      ebp, esi
10013709  fld     dword ptr [0x102bc9c8]
1001370f  fld     dword ptr [0x102bc9cc]
10013715  rol     ebp, 0x10
10013718  fld     dword ptr [0x102bc9c0]
1001371e  fld     dword ptr [0x102bc9c4]
10013724  mov     ecx, dword ptr [0x102bc9d8]
1001372a  mov     esi, dword ptr [0x102bc9d8]
10013730  add     ecx, dword ptr [0x102bc958]
10013736  shr     esi, 0x10
10013739  mov     dword ptr [0x102bc9d8], ecx
1001373f  mov     ecx, dword ptr [0x10067a04]
10013745  cmp     si, word ptr [ecx + 0x1c]
10013749  jle     0x10013756
1001374b  mov     dword ptr [edi + 0x1c], ebp
1001374e  mov     word ptr [ecx + 0x1c], si
10013752  mov     word ptr [ecx + 0x1e], si
10013756  pop     ebp
10013757  fld     st(0)
10013759  fmul    st(4)
1001375b  fxch    st(1)
1001375d  fmul    st(2)
1001375f  add     edi, 0x20
10013762  add     dword ptr [0x10067a04], 0x20
10013769  dec     dword ptr [0x102bc994]
1001376f  jne     0x10012aa4
10013775  mov     esi, dword ptr [0x102bc968]
1001377b  cmp     dword ptr [0x102bc998], 0
10013782  je      0x10013c39
10013788  fstp    dword ptr [0x102bc9dc]
1001378e  fld     st(4)
10013790  fmul    dword ptr [0x1014e5c4]
10013796  fld     st(5)
10013798  fadd    qword ptr [0x102bc980]
1001379e  fxch    st(1)
100137a0  fadd    qword ptr [0x102bc980]
100137a6  fxch    st(1)
100137a8  fstp    qword ptr [0x1014e4b0]
100137ae  fstp    qword ptr [0x1014e500]
100137b4  mov     ebx, dword ptr [0x1014e4b0]
100137ba  mov     eax, dword ptr [0x1014e500]
100137bf  fld     st(5)
100137c1  fmul    dword ptr [0x1014e5b8]
100137c7  add     ebx, dword ptr [0x1014e59c]
100137cd  add     eax, dword ptr [0x1014e4ec]
100137d3  mov     dword ptr [0x10067968], ebx
100137d9  mov     dword ptr [0x102bc9a4], eax
100137de  fld     st(6)
100137e0  fadd    qword ptr [0x102bc980]
100137e6  fxch    st(1)
100137e8  fadd    qword ptr [0x102bc980]
100137ee  fxch    st(1)
100137f0  fstp    qword ptr [0x1014e4b0]
100137f6  fstp    qword ptr [0x1014e500]
100137fc  mov     ebx, dword ptr [0x1014e4b0]
10013802  mov     eax, dword ptr [0x1014e500]
10013807  fld     dword ptr [0x102bc9dc]
1001380d  add     ebx, dword ptr [0x1014e4a8]
10013813  add     eax, dword ptr [0x1014e560]
10013819  mov     dword ptr [0x1006796c], ebx
1001381f  mov     dword ptr [0x102bc9bc], eax
10013824  dec     dword ptr [0x102bc998]
1001382a  je      0x100138ea
10013830  fstp    dword ptr [0x102bc9dc]
10013836  fstp    dword ptr [0x102bc9dc]
1001383c  fstp    dword ptr [0x102bc9dc]
10013842  fstp    dword ptr [0x102bc9dc]
10013848  fstp    dword ptr [0x102bc9dc]
1001384e  fild    dword ptr [ebp + 0x10]
10013851  fild    dword ptr [ebp + 0xc]
10013854  fld     dword ptr [0x1014e534]
1001385a  fld     dword ptr [0x1014e530]
10013860  fmul    st(2)
10013862  fld     dword ptr [0x1014e590]
10013868  fld     dword ptr [0x1014e598]
1001386e  fxch    st(3)
10013870  fmul    st(5)
10013872  fxch    st(2)
10013874  fadd    dword ptr [0x1014e584]
1001387a  fxch    st(3)
1001387c  fmul    st(4)
1001387e  fxch    st(2)
10013880  faddp   st(3)
10013882  fmul    st(4)
10013884  fxch    st(1)
10013886  fadd    dword ptr [0x1014e570]
1001388c  fld     dword ptr [0x1014e53c]
10013892  fmulp   st(4)
10013894  faddp   st(1)
10013896  fld     dword ptr [0x1014e540]
1001389c  fmulp   st(4)
1001389e  fxch    st(2)
100138a0  fadd    dword ptr [0x1014e518]
100138a6  faddp   st(3)
100138a8  fld1    
100138aa  fdiv    st(3)
100138ac  fld     st(0)
100138ae  fmul    st(3)
100138b0  fxch    st(1)
100138b2  fmul    st(2)
100138b4  fsubr   st(5), st(0)
100138b6  fxch    st(1)
100138b8  fsubr   st(6), st(0)
100138ba  fxch    st(6)
100138bc  fidiv   dword ptr [0x102bc998]
100138c2  fadd    qword ptr [0x102bc980]
100138c8  fxch    st(5)
100138ca  fidiv   dword ptr [0x102bc998]
100138d0  fadd    qword ptr [0x102bc980]
100138d6  fxch    st(5)
100138d8  fstp    qword ptr [0x102bc9b0]
100138de  fxch    st(4)
100138e0  fstp    qword ptr [0x102bc9a8]
100138e6  fld     st(1)
100138e8  fld     st(2)
100138ea  mov     ebx, dword ptr [0x102bc9a4]
100138f0  cmp     ebx, dword ptr [0x1014e4bc]
100138f6  jle     0x10013906
100138f8  mov     ecx, dword ptr [0x1014e4bc]
100138fe  mov     dword ptr [0x102bc9a4], ecx
10013904  jmp     0x10013915
10013906  cmp     ebx, 0
10013909  jge     0x10013915
1001390b  mov     dword ptr [0x102bc9a4], 0
10013915  mov     eax, dword ptr [0x102bc9bc]
1001391a  cmp     eax, dword ptr [0x1014e4c0]
10013920  jle     0x10013930
10013922  mov     ecx, dword ptr [0x1014e4c0]
10013928  mov     dword ptr [0x102bc9bc], ecx
1001392e  jmp     0x1001393f
10013930  cmp     eax, 0
10013933  jge     0x1001393f
10013935  mov     dword ptr [0x102bc9bc], 0
1001393f  mov     esi, dword ptr [0x102bc9a4]
10013945  mov     eax, dword ptr [0x102bc9bc]
1001394a  mov     ecx, dword ptr [0x1014e4b8]
10013950  sar     esi, cl
10013952  sar     eax, cl
10013954  and     esi, 0xff
1001395a  and     eax, 0xff
1001395f  mov     dword ptr [0x102bc96c], esi
10013965  mov     dword ptr [0x102bc9a0], eax
1001396a  mov     esi, dword ptr [0x102bc9a4]
10013970  mov     eax, dword ptr [0x102bc9bc]
10013975  mov     ecx, dword ptr [0x1014e4ac]
1001397b  shr     esi, cl
1001397d  shr     eax, cl
1001397f  imul    eax, dword ptr [0x1014e5bc]
10013986  add     esi, eax
10013988  mov     edx, esi
1001398a  shl     esi, 1
1001398c  add     edx, esi
1001398e  add     edx, dword ptr [0x1014e52c]
10013994  xor     ecx, ecx
10013996  mov     cl, byte ptr [edx + 3]
10013999  mov     eax, ecx
1001399b  mov     cl, byte ptr [edx]
1001399d  sub     eax, ecx
1001399f  imul    eax, dword ptr [0x102bc96c]
100139a6  shl     ecx, 8
100139a9  add     eax, ecx
100139ab  mov     dword ptr [0x102bc98c], eax
100139b0  xor     ecx, ecx
100139b2  mov     cl, byte ptr [edx + 4]
100139b5  mov     eax, ecx
100139b7  mov     cl, byte ptr [edx + 1]
100139ba  sub     eax, ecx
100139bc  imul    eax, dword ptr [0x102bc96c]
100139c3  shl     ecx, 8
100139c6  add     eax, ecx
100139c8  mov     dword ptr [0x102bc978], eax
100139cd  xor     ecx, ecx
100139cf  mov     cl, byte ptr [edx + 5]
100139d2  mov     eax, ecx
100139d4  mov     cl, byte ptr [edx + 2]
100139d7  sub     eax, ecx
100139d9  imul    eax, dword ptr [0x102bc96c]
100139e0  shl     ecx, 8
100139e3  add     eax, ecx
100139e5  mov     dword ptr [0x102bc970], eax
100139ea  add     edx, dword ptr [0x1014e5bc]
100139f0  add     edx, dword ptr [0x1014e5bc]
100139f6  add     edx, dword ptr [0x1014e5bc]
100139fc  xor     ecx, ecx
100139fe  mov     cl, byte ptr [edx + 3]
10013a01  mov     eax, ecx
10013a03  mov     cl, byte ptr [edx]
10013a05  sub     eax, ecx
10013a07  imul    eax, dword ptr [0x102bc96c]
10013a0e  shl     ecx, 8
10013a11  add     eax, ecx
10013a13  mov     dword ptr [0x102bc990], eax
10013a18  xor     ecx, ecx
10013a1a  mov     cl, byte ptr [edx + 4]
10013a1d  mov     eax, ecx
10013a1f  mov     cl, byte ptr [edx + 1]
10013a22  sub     eax, ecx
10013a24  imul    eax, dword ptr [0x102bc96c]
10013a2b  shl     ecx, 8
10013a2e  add     eax, ecx
10013a30  mov     dword ptr [0x102bc97c], eax
10013a35  xor     ecx, ecx
10013a37  mov     cl, byte ptr [edx + 5]
10013a3a  mov     eax, ecx
10013a3c  mov     cl, byte ptr [edx + 2]
10013a3f  sub     eax, ecx
10013a41  imul    eax, dword ptr [0x102bc96c]
10013a48  shl     ecx, 8
10013a4b  add     eax, ecx
10013a4d  mov     dword ptr [0x102bc974], eax
10013a52  mov     eax, dword ptr [0x102bc990]
10013a57  sub     eax, dword ptr [0x102bc98c]
10013a5d  imul    eax, dword ptr [0x102bc9a0]
10013a64  sar     eax, 8
10013a67  add     eax, dword ptr [0x102bc98c]
10013a6d  shr     eax, 8
10013a70  and     eax, 0xfe
10013a75  mov     dword ptr [0x102bc9b8], eax
10013a7a  mov     eax, dword ptr [0x102bc97c]
10013a7f  sub     eax, dword ptr [0x102bc978]
10013a85  imul    eax, dword ptr [0x102bc9a0]
10013a8c  sar     eax, 8
10013a8f  add     eax, dword ptr [0x102bc978]
10013a95  shr     eax, 8
10013a98  and     eax, 0xfe
10013a9d  mov     dword ptr [0x102bc99c], eax
10013aa2  mov     eax, dword ptr [0x102bc974]
10013aa7  sub     eax, dword ptr [0x102bc970]
10013aad  imul    eax, dword ptr [0x102bc9a0]
10013ab4  sar     eax, 8
10013ab7  add     eax, dword ptr [0x102bc970]
10013abd  shr     eax, 8
10013ac0  and     eax, 0xfe
10013ac5  mov     dword ptr [0x102bc988], eax
10013aca  fstp    dword ptr [0x102bc9c4]
10013ad0  fstp    dword ptr [0x102bc9c0]
10013ad6  fstp    dword ptr [0x102bc9cc]
10013adc  fstp    dword ptr [0x102bc9c8]
10013ae2  fstp    dword ptr [0x102bc9d4]
10013ae8  fstp    dword ptr [0x102bc9d0]
10013aee  mov     ebx, dword ptr [0x10067968]
10013af4  mov     edx, dword ptr [0x1006796c]
10013afa  fild    dword ptr [0x102bc9b8]
10013b00  fild    dword ptr [0x102bc99c]
10013b06  fild    dword ptr [0x102bc988]
10013b0c  mov     ecx, dword ptr [0x1014e5b4]
10013b12  add     edx, dword ptr [0x1014e550]
10013b18  add     ebx, dword ptr [0x1014e4dc]
10013b1e  mov     eax, dword ptr [0x102bc9b0]
10013b23  shl     eax, cl
10013b25  mov     esi, dword ptr [0x102bc968]
10013b2b  shl     edx, cl
10013b2d  mov     dword ptr [0x102bc9b0], eax
10013b32  mov     eax, dword ptr [0x102bc958]
10013b37  mov     ecx, dword ptr [0x102bc9d8]
10013b3d  sar     eax, 1
10013b3f  push    ebp
10013b40  mov     dword ptr [0x102bc958], eax
10013b45  mov     eax, edx
10013b47  and     ebx, dword ptr [0x1014e4e8]
10013b4d  and     eax, dword ptr [0x1014e5a8]
10013b53  add     eax, ebx
10013b55  add     ebx, dword ptr [0x102bc9a8]
10013b5b  shr     eax, 0x10
10013b5e  add     edi, 2
10013b61  mov     ax, word ptr [esi + eax*2]
10013b65  add     edx, dword ptr [0x102bc9b0]
10013b6b  xor     eax, 0
10013b6e  mov     esi, eax
10013b70  mov     ebp, eax
10013b72  and     esi, 0xf800f800
10013b78  and     ebp, 0x7e007e0
10013b7e  mov     dword ptr [0x1014e588], esi
10013b84  mov     dword ptr [0x1014e510], ebp
10013b8a  fild    qword ptr [0x1014e588]
10013b90  mov     ebp, eax
10013b92  fmul    st(3)
10013b94  fild    qword ptr [0x1014e510]
10013b9a  and     ebp, 0x1f001f
10013ba0  mov     dword ptr [0x1014e548], ebp
10013ba6  fmul    st(3)
10013ba8  fild    dword ptr [0x1014e548]
10013bae  fmul    st(3)
10013bb0  fxch    st(2)
10013bb2  fadd    qword ptr [0x1014e5d0]
10013bb8  fxch    st(1)
10013bba  fadd    qword ptr [0x1014e5d0]
10013bc0  fxch    st(2)
10013bc2  fadd    qword ptr [0x1014e5d0]
10013bc8  fxch    st(1)
10013bca  fstp    qword ptr [0x1014e4b0]
10013bd0  fstp    qword ptr [0x1014e500]
10013bd6  mov     eax, dword ptr [0x1014e4b0]
10013bdb  mov     ebp, dword ptr [0x1014e500]
10013be1  fstp    qword ptr [0x1014e4b0]
10013be7  and     eax, 0xf800f800
10013bec  and     ebp, 0x1f001f
10013bf2  mov     esi, dword ptr [0x1014e4b0]
10013bf8  or      ebp, eax
10013bfa  and     esi, 0x7e007e0
10013c00  mov     eax, ecx
10013c02  or      ebp, esi
10013c04  shr     eax, 0x10
10013c07  mov     esi, dword ptr [0x10067a04]
10013c0d  cmp     ax, word ptr [esi]
10013c10  jle     0x10013c19
10013c12  mov     word ptr [edi - 2], bp
10013c16  mov     word ptr [esi], ax
10013c19  add     ecx, dword ptr [0x102bc958]
10013c1f  mov     esi, dword ptr [0x102bc968]
10013c25  add     dword ptr [0x10067a04], 2
10013c2c  dec     dword ptr [0x102bc998]
10013c32  jge     0x10013b45
10013c38  pop     ebp
10013c39  ffree   st(0)
10013c3b  ffree   st(1)
10013c3d  ffree   st(2)
10013c3f  ffree   st(3)
10013c41  ffree   st(4)
10013c43  ffree   st(5)
10013c45  ffree   st(6)
10013c47  pop     edi
10013c48  pop     esi
10013c49  pop     ecx
10013c4a  pop     ebx
10013c4b  pop     edi
10013c4c  pop     esi
10013c4d  pop     ebx
10013c4e  pop     ebp
10013c4f  ret     

; ---- sub_10013c50  0x10013c50, 4728 bytes
10013c50  push    ebp
10013c51  mov     ebp, esp
10013c53  mov     eax, dword ptr [0x1014e54c]
10013c58  push    ebx
10013c59  push    esi
10013c5a  push    edi
10013c5b  mov     dword ptr [0x1014e5d8], eax
10013c60  push    ebx
10013c61  push    ecx
10013c62  push    esi
10013c63  push    edi
10013c64  mov     eax, dword ptr [ebp + 8]
10013c67  mov     ecx, dword ptr [ebp + 0xc]
10013c6a  sub     ecx, eax
10013c6c  jle     0x10014ebf
10013c72  mov     edi, dword ptr [0x1014e508]
10013c78  mov     dword ptr [0x102bc968], edi
10013c7e  fild    dword ptr [ebp + 0x10]
10013c81  mov     esi, dword ptr [ebp + 8]
10013c84  mov     edi, dword ptr [0x1014e5d8]
10013c8a  shl     esi, 1
10013c8c  mov     eax, ecx
10013c8e  add     edi, esi
10013c90  add     dword ptr [0x10067a04], esi
10013c96  shr     ecx, 4
10013c99  and     eax, 0xf
10013c9c  jne     0x10013ca4
10013c9e  dec     ecx
10013c9f  mov     eax, 0x10
10013ca4  mov     dword ptr [0x102bc994], ecx
10013caa  mov     dword ptr [0x102bc998], eax
10013caf  fild    dword ptr [ebp + 8]
10013cb2  fld     dword ptr [0x1014e534]
10013cb8  fld     dword ptr [0x1014e530]
10013cbe  fmul    st(2)
10013cc0  fld     dword ptr [0x1014e590]
10013cc6  fld     dword ptr [0x1014e598]
10013ccc  fxch    st(3)
10013cce  fmul    st(5)
10013cd0  fxch    st(2)
10013cd2  fadd    dword ptr [0x1014e584]
10013cd8  fxch    st(3)
10013cda  fmul    st(4)
10013cdc  fxch    st(2)
10013cde  faddp   st(3)
10013ce0  fmul    st(4)
10013ce2  fxch    st(1)
10013ce4  fadd    dword ptr [0x1014e570]
10013cea  fld     dword ptr [0x1014e53c]
10013cf0  fld     dword ptr [0x1014e53c]
10013cf6  fmul    dword ptr [0x1002e15c]
10013cfc  fmul    dword ptr [0x1002a224]
10013d02  fistp   dword ptr [0x102bc958]
10013d08  fmulp   st(4)
10013d0a  faddp   st(1)
10013d0c  fld     dword ptr [0x1014e540]
10013d12  fmulp   st(4)
10013d14  fxch    st(2)
10013d16  fadd    dword ptr [0x1014e518]
10013d1c  faddp   st(3)
10013d1e  fld1    
10013d20  fdiv    st(3)
10013d22  fld     st(0)
10013d24  fmul    st(3)
10013d26  fxch    st(4)
10013d28  fld     st(0)
10013d2a  fmul    dword ptr [0x1002e15c]
10013d30  fistp   dword ptr [0x102bc9d8]
10013d36  fadd    dword ptr [0x1014e4a4]
10013d3c  fxch    st(1)
10013d3e  fmul    st(2)
10013d40  fxch    st(3)
10013d42  fadd    dword ptr [0x1014e578]
10013d48  fxch    st(2)
10013d4a  fadd    dword ptr [0x1014e4cc]
10013d50  fld1    
10013d52  fdiv    st(2)
10013d54  fld     st(0)
10013d56  fmul    st(4)
10013d58  fxch    st(1)
10013d5a  fmul    st(2)
10013d5c  test    ecx, ecx
10013d5e  je      0x100149f2
10013d64  fstp    dword ptr [0x102bc9dc]
10013d6a  fld     st(4)
10013d6c  fmul    dword ptr [0x1014e5c4]
10013d72  fld     st(5)
10013d74  fadd    qword ptr [0x102bc980]
10013d7a  fxch    st(1)
10013d7c  fadd    qword ptr [0x102bc980]
10013d82  fxch    st(1)
10013d84  fstp    qword ptr [0x1014e4b0]
10013d8a  fstp    qword ptr [0x1014e500]
10013d90  mov     ebx, dword ptr [0x1014e4b0]
10013d96  mov     eax, dword ptr [0x1014e500]
10013d9b  fld     st(5)
10013d9d  fmul    dword ptr [0x1014e5b8]
10013da3  add     ebx, dword ptr [0x1014e59c]
10013da9  add     eax, dword ptr [0x1014e4ec]
10013daf  mov     dword ptr [0x10067968], ebx
10013db5  mov     dword ptr [0x102bc9a4], eax
10013dba  fld     st(6)
10013dbc  fadd    qword ptr [0x102bc980]
10013dc2  fxch    st(1)
10013dc4  fadd    qword ptr [0x102bc980]
10013dca  fxch    st(1)
10013dcc  fstp    qword ptr [0x1014e4b0]
10013dd2  fstp    qword ptr [0x1014e500]
10013dd8  fsubr   st(5), st(0)
10013dda  mov     ebx, dword ptr [0x1014e4b0]
10013de0  mov     eax, dword ptr [0x1014e500]
10013de5  fld     dword ptr [0x102bc9dc]
10013deb  add     ebx, dword ptr [0x1014e4a8]
10013df1  add     eax, dword ptr [0x1014e560]
10013df7  mov     dword ptr [0x1006796c], ebx
10013dfd  mov     dword ptr [0x102bc9bc], eax
10013e02  fsubr   st(5), st(0)
10013e04  fxch    st(6)
10013e06  fadd    qword ptr [0x102bc950]
10013e0c  fxch    st(5)
10013e0e  fadd    qword ptr [0x102bc950]
10013e14  fxch    st(5)
10013e16  fstp    qword ptr [0x102bc9b0]
10013e1c  fxch    st(5)
10013e1e  fxch    st(4)
10013e20  fstp    qword ptr [0x102bc9a8]
10013e26  fadd    dword ptr [0x1014e4cc]
10013e2c  fxch    st(1)
10013e2e  fadd    dword ptr [0x1014e4a4]
10013e34  fxch    st(2)
10013e36  fadd    dword ptr [0x1014e578]
10013e3c  fxch    st(2)
10013e3e  fxch    st(1)
10013e40  fld1    
10013e42  fdiv    st(2)
10013e44  mov     ebx, dword ptr [0x102bc9a4]
10013e4a  cmp     ebx, dword ptr [0x1014e4bc]
10013e50  jle     0x10013e60
10013e52  mov     ecx, dword ptr [0x1014e4bc]
10013e58  mov     dword ptr [0x102bc9a4], ecx
10013e5e  jmp     0x10013e6f
10013e60  cmp     ebx, 0
10013e63  jge     0x10013e6f
10013e65  mov     dword ptr [0x102bc9a4], 0
10013e6f  mov     eax, dword ptr [0x102bc9bc]
10013e74  cmp     eax, dword ptr [0x1014e4c0]
10013e7a  jle     0x10013e8a
10013e7c  mov     ecx, dword ptr [0x1014e4c0]
10013e82  mov     dword ptr [0x102bc9bc], ecx
10013e88  jmp     0x10013e99
10013e8a  cmp     eax, 0
10013e8d  jge     0x10013e99
10013e8f  mov     dword ptr [0x102bc9bc], 0
10013e99  mov     esi, dword ptr [0x102bc9a4]
10013e9f  mov     eax, dword ptr [0x102bc9bc]
10013ea4  mov     ecx, dword ptr [0x1014e4b8]
10013eaa  sar     esi, cl
10013eac  sar     eax, cl
10013eae  and     esi, 0xff
10013eb4  and     eax, 0xff
10013eb9  mov     dword ptr [0x102bc96c], esi
10013ebf  mov     dword ptr [0x102bc9a0], eax
10013ec4  mov     esi, dword ptr [0x102bc9a4]
10013eca  mov     eax, dword ptr [0x102bc9bc]
10013ecf  mov     ecx, dword ptr [0x1014e4ac]
10013ed5  shr     esi, cl
10013ed7  shr     eax, cl
10013ed9  imul    eax, dword ptr [0x1014e5bc]
10013ee0  add     esi, eax
10013ee2  mov     edx, esi
10013ee4  shl     esi, 1
10013ee6  add     edx, esi
10013ee8  add     edx, dword ptr [0x1014e52c]
10013eee  xor     ecx, ecx
10013ef0  mov     cl, byte ptr [edx + 3]
10013ef3  mov     eax, ecx
10013ef5  mov     cl, byte ptr [edx]
10013ef7  sub     eax, ecx
10013ef9  imul    eax, dword ptr [0x102bc96c]
10013f00  shl     ecx, 8
10013f03  add     eax, ecx
10013f05  mov     dword ptr [0x102bc98c], eax
10013f0a  xor     ecx, ecx
10013f0c  mov     cl, byte ptr [edx + 4]
10013f0f  mov     eax, ecx
10013f11  mov     cl, byte ptr [edx + 1]
10013f14  sub     eax, ecx
10013f16  imul    eax, dword ptr [0x102bc96c]
10013f1d  shl     ecx, 8
10013f20  add     eax, ecx
10013f22  mov     dword ptr [0x102bc978], eax
10013f27  xor     ecx, ecx
10013f29  mov     cl, byte ptr [edx + 5]
10013f2c  mov     eax, ecx
10013f2e  mov     cl, byte ptr [edx + 2]
10013f31  sub     eax, ecx
10013f33  imul    eax, dword ptr [0x102bc96c]
10013f3a  shl     ecx, 8
10013f3d  add     eax, ecx
10013f3f  mov     dword ptr [0x102bc970], eax
10013f44  add     edx, dword ptr [0x1014e5bc]
10013f4a  add     edx, dword ptr [0x1014e5bc]
10013f50  add     edx, dword ptr [0x1014e5bc]
10013f56  xor     ecx, ecx
10013f58  mov     cl, byte ptr [edx + 3]
10013f5b  mov     eax, ecx
10013f5d  mov     cl, byte ptr [edx]
10013f5f  sub     eax, ecx
10013f61  imul    eax, dword ptr [0x102bc96c]
10013f68  shl     ecx, 8
10013f6b  add     eax, ecx
10013f6d  mov     dword ptr [0x102bc990], eax
10013f72  xor     ecx, ecx
10013f74  mov     cl, byte ptr [edx + 4]
10013f77  mov     eax, ecx
10013f79  mov     cl, byte ptr [edx + 1]
10013f7c  sub     eax, ecx
10013f7e  imul    eax, dword ptr [0x102bc96c]
10013f85  shl     ecx, 8
10013f88  add     eax, ecx
10013f8a  mov     dword ptr [0x102bc97c], eax
10013f8f  xor     ecx, ecx
10013f91  mov     cl, byte ptr [edx + 5]
10013f94  mov     eax, ecx
10013f96  mov     cl, byte ptr [edx + 2]
10013f99  sub     eax, ecx
10013f9b  imul    eax, dword ptr [0x102bc96c]
10013fa2  shl     ecx, 8
10013fa5  add     eax, ecx
10013fa7  mov     dword ptr [0x102bc974], eax
10013fac  mov     eax, dword ptr [0x102bc990]
10013fb1  sub     eax, dword ptr [0x102bc98c]
10013fb7  imul    eax, dword ptr [0x102bc9a0]
10013fbe  sar     eax, 8
10013fc1  add     eax, dword ptr [0x102bc98c]
10013fc7  shr     eax, 8
10013fca  and     eax, 0xfe
10013fcf  mov     dword ptr [0x102bc9b8], eax
10013fd4  mov     eax, dword ptr [0x102bc97c]
10013fd9  sub     eax, dword ptr [0x102bc978]
10013fdf  imul    eax, dword ptr [0x102bc9a0]
10013fe6  sar     eax, 8
10013fe9  add     eax, dword ptr [0x102bc978]
10013fef  shr     eax, 8
10013ff2  and     eax, 0xfe
10013ff7  mov     dword ptr [0x102bc99c], eax
10013ffc  mov     eax, dword ptr [0x102bc974]
10014001  sub     eax, dword ptr [0x102bc970]
10014007  imul    eax, dword ptr [0x102bc9a0]
1001400e  sar     eax, 8
10014011  add     eax, dword ptr [0x102bc970]
10014017  shr     eax, 8
1001401a  and     eax, 0xfe
1001401f  mov     dword ptr [0x102bc988], eax
10014024  fstp    dword ptr [0x102bc9c4]
1001402a  fstp    dword ptr [0x102bc9c0]
10014030  fstp    dword ptr [0x102bc9cc]
10014036  fstp    dword ptr [0x102bc9c8]
1001403c  fstp    dword ptr [0x102bc9d4]
10014042  fstp    dword ptr [0x102bc9d0]
10014048  fild    dword ptr [0x102bc9b8]
1001404e  fild    dword ptr [0x102bc99c]
10014054  fild    dword ptr [0x102bc988]
1001405a  mov     ebx, dword ptr [0x10067968]
10014060  mov     eax, dword ptr [0x1006796c]
10014065  add     ebx, dword ptr [0x1014e4dc]
1001406b  add     eax, dword ptr [0x1014e550]
10014071  mov     ecx, dword ptr [0x1014e5b4]
10014077  mov     dword ptr [0x1014e4b0], ebx
1001407d  shl     eax, cl
1001407f  push    ebp
10014080  mov     dword ptr [0x1014e500], eax
10014085  mov     ebp, dword ptr [0x102bc9b0]
1001408b  and     eax, dword ptr [0x1014e5a8]
10014091  and     ebx, dword ptr [0x1014e4e8]
10014097  shl     ebp, cl
10014099  add     eax, ebx
1001409b  mov     edx, dword ptr [0x1014e500]
100140a1  mov     esi, dword ptr [0x102bc968]
100140a7  shr     eax, 0x10
100140aa  mov     dword ptr [0x102bc9b0], ebp
100140b0  mov     ebx, dword ptr [0x1014e4b0]
100140b6  mov     ax, word ptr [esi + eax*2]
100140ba  add     edx, dword ptr [0x102bc9b0]
100140c0  xor     eax, 0
100140c3  mov     ecx, edx
100140c5  add     ebx, dword ptr [0x102bc9a8]
100140cb  and     ecx, dword ptr [0x1014e5a8]
100140d1  rol     eax, 0x10
100140d4  and     ebx, dword ptr [0x1014e4e8]
100140da  xor     eax, 0
100140dd  add     ecx, ebx
100140df  add     edx, dword ptr [0x102bc9b0]
100140e5  mov     esi, dword ptr [0x102bc968]
100140eb  shr     ecx, 0x10
100140ee  add     ebx, dword ptr [0x102bc9a8]
100140f4  mov     ax, word ptr [esi + ecx*2]
100140f8  mov     ecx, edx
100140fa  xor     eax, 0
100140fd  and     ecx, dword ptr [0x1014e5a8]
10014103  mov     esi, eax
10014105  mov     ebp, eax
10014107  and     esi, 0xf800f800
1001410d  and     ebp, 0x7e007e0
10014113  mov     dword ptr [0x1014e588], esi
10014119  mov     dword ptr [0x1014e510], ebp
1001411f  fild    qword ptr [0x1014e588]
10014125  mov     ebp, eax
10014127  fmul    st(3)
10014129  fild    qword ptr [0x1014e510]
1001412f  and     ebp, 0x1f001f
10014135  and     ebx, dword ptr [0x1014e4e8]
1001413b  mov     dword ptr [0x1014e548], ebp
10014141  fmul    st(3)
10014143  fild    dword ptr [0x1014e548]
10014149  fmul    st(3)
1001414b  fxch    st(2)
1001414d  fadd    qword ptr [0x1014e5d0]
10014153  fxch    st(1)
10014155  fadd    qword ptr [0x1014e5d0]
1001415b  fxch    st(2)
1001415d  fadd    qword ptr [0x1014e5d0]
10014163  fxch    st(1)
10014165  fstp    qword ptr [0x1014e4b0]
1001416b  fstp    qword ptr [0x1014e500]
10014171  mov     eax, dword ptr [0x1014e4b0]
10014176  mov     ebp, dword ptr [0x1014e500]
1001417c  fstp    qword ptr [0x1014e4b0]
10014182  and     eax, 0xf800f800
10014187  and     ebp, 0x1f001f
1001418d  mov     esi, dword ptr [0x1014e4b0]
10014193  or      ebp, eax
10014195  add     ecx, ebx
10014197  and     esi, 0x7e007e0
1001419d  shr     ecx, 0x10
100141a0  or      ebp, esi
100141a2  xor     eax, 0
100141a5  mov     esi, dword ptr [0x102bc968]
100141ab  rol     ebp, 0x10
100141ae  add     edx, dword ptr [0x102bc9b0]
100141b4  mov     ax, word ptr [esi + ecx*2]
100141b8  mov     ecx, dword ptr [0x102bc9d8]
100141be  mov     esi, dword ptr [0x102bc9d8]
100141c4  add     ecx, dword ptr [0x102bc958]
100141ca  shr     esi, 0x10
100141cd  mov     dword ptr [0x102bc9d8], ecx
100141d3  mov     ecx, dword ptr [0x10067a04]
100141d9  mov     dword ptr [edi], ebp
100141db  mov     word ptr [ecx], si
100141de  mov     word ptr [ecx + 2], si
100141e2  mov     ecx, edx
100141e4  add     ebx, dword ptr [0x102bc9a8]
100141ea  and     ecx, dword ptr [0x1014e5a8]
100141f0  and     ebx, dword ptr [0x1014e4e8]
100141f6  xor     eax, 0
100141f9  add     ecx, ebx
100141fb  mov     esi, dword ptr [0x102bc968]
10014201  rol     eax, 0x10
10014204  add     edx, dword ptr [0x102bc9b0]
1001420a  shr     ecx, 0x10
1001420d  add     ebx, dword ptr [0x102bc9a8]
10014213  mov     ax, word ptr [esi + ecx*2]
10014217  mov     ecx, edx
10014219  xor     eax, 0
1001421c  and     ecx, dword ptr [0x1014e5a8]
10014222  mov     esi, eax
10014224  mov     ebp, eax
10014226  and     esi, 0xf800f800
1001422c  and     ebp, 0x7e007e0
10014232  mov     dword ptr [0x1014e588], esi
10014238  mov     dword ptr [0x1014e510], ebp
1001423e  fild    qword ptr [0x1014e588]
10014244  mov     ebp, eax
10014246  fmul    st(3)
10014248  fild    qword ptr [0x1014e510]
1001424e  and     ebp, 0x1f001f
10014254  and     ebx, dword ptr [0x1014e4e8]
1001425a  mov     dword ptr [0x1014e548], ebp
10014260  fmul    st(3)
10014262  fild    dword ptr [0x1014e548]
10014268  fmul    st(3)
1001426a  fxch    st(2)
1001426c  fadd    qword ptr [0x1014e5d0]
10014272  fxch    st(1)
10014274  fadd    qword ptr [0x1014e5d0]
1001427a  fxch    st(2)
1001427c  fadd    qword ptr [0x1014e5d0]
10014282  fxch    st(1)
10014284  fstp    qword ptr [0x1014e4b0]
1001428a  fstp    qword ptr [0x1014e500]
10014290  mov     eax, dword ptr [0x1014e4b0]
10014295  mov     ebp, dword ptr [0x1014e500]
1001429b  fstp    qword ptr [0x1014e4b0]
100142a1  and     eax, 0xf800f800
100142a6  and     ebp, 0x1f001f
100142ac  mov     esi, dword ptr [0x1014e4b0]
100142b2  or      ebp, eax
100142b4  add     ecx, ebx
100142b6  and     esi, 0x7e007e0
100142bc  shr     ecx, 0x10
100142bf  or      ebp, esi
100142c1  xor     eax, 0
100142c4  mov     esi, dword ptr [0x102bc968]
100142ca  rol     ebp, 0x10
100142cd  add     edx, dword ptr [0x102bc9b0]
100142d3  mov     ax, word ptr [esi + ecx*2]
100142d7  mov     ecx, dword ptr [0x102bc9d8]
100142dd  mov     esi, dword ptr [0x102bc9d8]
100142e3  add     ecx, dword ptr [0x102bc958]
100142e9  shr     esi, 0x10
100142ec  mov     dword ptr [0x102bc9d8], ecx
100142f2  mov     ecx, dword ptr [0x10067a04]
100142f8  mov     dword ptr [edi + 4], ebp
100142fb  mov     word ptr [ecx + 4], si
100142ff  mov     word ptr [ecx + 6], si
10014303  mov     ecx, edx
10014305  add     ebx, dword ptr [0x102bc9a8]
1001430b  and     ecx, dword ptr [0x1014e5a8]
10014311  and     ebx, dword ptr [0x1014e4e8]
10014317  xor     eax, 0
1001431a  add     ecx, ebx
1001431c  mov     esi, dword ptr [0x102bc968]
10014322  rol     eax, 0x10
10014325  add     edx, dword ptr [0x102bc9b0]
1001432b  shr     ecx, 0x10
1001432e  add     ebx, dword ptr [0x102bc9a8]
10014334  mov     ax, word ptr [esi + ecx*2]
10014338  mov     ecx, edx
1001433a  xor     eax, 0
1001433d  and     ecx, dword ptr [0x1014e5a8]
10014343  mov     esi, eax
10014345  mov     ebp, eax
10014347  and     esi, 0xf800f800
1001434d  and     ebp, 0x7e007e0
10014353  mov     dword ptr [0x1014e588], esi
10014359  mov     dword ptr [0x1014e510], ebp
1001435f  fild    qword ptr [0x1014e588]
10014365  mov     ebp, eax
10014367  fmul    st(3)
10014369  fild    qword ptr [0x1014e510]
1001436f  and     ebp, 0x1f001f
10014375  and     ebx, dword ptr [0x1014e4e8]
1001437b  mov     dword ptr [0x1014e548], ebp
10014381  fmul    st(3)
10014383  fild    dword ptr [0x1014e548]
10014389  fmul    st(3)
1001438b  fxch    st(2)
1001438d  fadd    qword ptr [0x1014e5d0]
10014393  fxch    st(1)
10014395  fadd    qword ptr [0x1014e5d0]
1001439b  fxch    st(2)
1001439d  fadd    qword ptr [0x1014e5d0]
100143a3  fxch    st(1)
100143a5  fstp    qword ptr [0x1014e4b0]
100143ab  fstp    qword ptr [0x1014e500]
100143b1  mov     eax, dword ptr [0x1014e4b0]
100143b6  mov     ebp, dword ptr [0x1014e500]
100143bc  fstp    qword ptr [0x1014e4b0]
100143c2  and     eax, 0xf800f800
100143c7  and     ebp, 0x1f001f
100143cd  mov     esi, dword ptr [0x1014e4b0]
100143d3  or      ebp, eax
100143d5  add     ecx, ebx
100143d7  and     esi, 0x7e007e0
100143dd  shr     ecx, 0x10
100143e0  or      ebp, esi
100143e2  xor     eax, 0
100143e5  mov     esi, dword ptr [0x102bc968]
100143eb  rol     ebp, 0x10
100143ee  add     edx, dword ptr [0x102bc9b0]
100143f4  mov     ax, word ptr [esi + ecx*2]
100143f8  mov     ecx, dword ptr [0x102bc9d8]
100143fe  mov     esi, dword ptr [0x102bc9d8]
10014404  add     ecx, dword ptr [0x102bc958]
1001440a  shr     esi, 0x10
1001440d  mov     dword ptr [0x102bc9d8], ecx
10014413  mov     ecx, dword ptr [0x10067a04]
10014419  mov     dword ptr [edi + 8], ebp
1001441c  mov     word ptr [ecx + 8], si
10014420  mov     word ptr [ecx + 0xa], si
10014424  mov     ecx, edx
10014426  add     ebx, dword ptr [0x102bc9a8]
1001442c  and     ecx, dword ptr [0x1014e5a8]
10014432  and     ebx, dword ptr [0x1014e4e8]
10014438  xor     eax, 0
1001443b  add     ecx, ebx
1001443d  mov     esi, dword ptr [0x102bc968]
10014443  shr     ecx, 0x10
10014446  add     edx, dword ptr [0x102bc9b0]
1001444c  rol     eax, 0x10
1001444f  mov     ax, word ptr [esi + ecx*2]
10014453  mov     ecx, edx
10014455  xor     eax, 0
10014458  and     ecx, dword ptr [0x1014e5a8]
1001445e  mov     esi, eax
10014460  mov     ebp, eax
10014462  and     esi, 0xf800f800
10014468  and     ebp, 0x7e007e0
1001446e  mov     dword ptr [0x1014e588], esi
10014474  mov     dword ptr [0x1014e510], ebp
1001447a  add     ebx, dword ptr [0x102bc9a8]
10014480  fild    qword ptr [0x1014e588]
10014486  mov     ebp, eax
10014488  fmul    st(3)
1001448a  fild    qword ptr [0x1014e510]
10014490  and     ebp, 0x1f001f
10014496  and     ebx, dword ptr [0x1014e4e8]
1001449c  mov     dword ptr [0x1014e548], ebp
100144a2  fmul    st(3)
100144a4  fild    dword ptr [0x1014e548]
100144aa  fmul    st(3)
100144ac  fxch    st(2)
100144ae  fadd    qword ptr [0x1014e5d0]
100144b4  fxch    st(1)
100144b6  fadd    qword ptr [0x1014e5d0]
100144bc  fxch    st(2)
100144be  fadd    qword ptr [0x1014e5d0]
100144c4  fxch    st(1)
100144c6  fstp    qword ptr [0x1014e4b0]
100144cc  fstp    qword ptr [0x1014e500]
100144d2  mov     eax, dword ptr [0x1014e4b0]
100144d7  mov     ebp, dword ptr [0x1014e500]
100144dd  fstp    qword ptr [0x1014e4b0]
100144e3  and     eax, 0xf800f800
100144e8  and     ebp, 0x1f001f
100144ee  mov     esi, dword ptr [0x1014e4b0]
100144f4  or      ebp, eax
100144f6  add     ecx, ebx
100144f8  and     esi, 0x7e007e0
100144fe  shr     ecx, 0x10
10014501  or      ebp, esi
10014503  xor     eax, 0
10014506  mov     esi, dword ptr [0x102bc968]
1001450c  rol     ebp, 0x10
1001450f  add     edx, dword ptr [0x102bc9b0]
10014515  mov     ax, word ptr [esi + ecx*2]
10014519  mov     ecx, dword ptr [0x102bc9d8]
1001451f  mov     esi, dword ptr [0x102bc9d8]
10014525  add     ecx, dword ptr [0x102bc958]
1001452b  shr     esi, 0x10
1001452e  mov     dword ptr [0x102bc9d8], ecx
10014534  mov     ecx, dword ptr [0x10067a04]
1001453a  mov     dword ptr [edi + 0xc], ebp
1001453d  mov     word ptr [ecx + 0xc], si
10014541  mov     word ptr [ecx + 0xe], si
10014545  mov     ecx, edx
10014547  add     ebx, dword ptr [0x102bc9a8]
1001454d  and     ecx, dword ptr [0x1014e5a8]
10014553  and     ebx, dword ptr [0x1014e4e8]
10014559  xor     eax, 0
1001455c  add     ecx, ebx
1001455e  mov     esi, dword ptr [0x102bc968]
10014564  shr     ecx, 0x10
10014567  add     edx, dword ptr [0x102bc9b0]
1001456d  rol     eax, 0x10
10014570  mov     ax, word ptr [esi + ecx*2]
10014574  mov     ecx, edx
10014576  xor     eax, 0
10014579  and     ecx, dword ptr [0x1014e5a8]
1001457f  mov     esi, eax
10014581  mov     ebp, eax
10014583  and     esi, 0xf800f800
10014589  and     ebp, 0x7e007e0
1001458f  mov     dword ptr [0x1014e588], esi
10014595  mov     dword ptr [0x1014e510], ebp
1001459b  add     ebx, dword ptr [0x102bc9a8]
100145a1  fild    qword ptr [0x1014e588]
100145a7  mov     ebp, eax
100145a9  fmul    st(3)
100145ab  fild    qword ptr [0x1014e510]
100145b1  and     ebp, 0x1f001f
100145b7  and     ebx, dword ptr [0x1014e4e8]
100145bd  mov     dword ptr [0x1014e548], ebp
100145c3  fmul    st(3)
100145c5  fild    dword ptr [0x1014e548]
100145cb  fmul    st(3)
100145cd  fxch    st(2)
100145cf  fadd    qword ptr [0x1014e5d0]
100145d5  fxch    st(1)
100145d7  fadd    qword ptr [0x1014e5d0]
100145dd  fxch    st(2)
100145df  fadd    qword ptr [0x1014e5d0]
100145e5  fxch    st(1)
100145e7  fstp    qword ptr [0x1014e4b0]
100145ed  fstp    qword ptr [0x1014e500]
100145f3  mov     eax, dword ptr [0x1014e4b0]
100145f8  mov     ebp, dword ptr [0x1014e500]
100145fe  fstp    qword ptr [0x1014e4b0]
10014604  and     eax, 0xf800f800
10014609  and     ebp, 0x1f001f
1001460f  mov     esi, dword ptr [0x1014e4b0]
10014615  or      ebp, eax
10014617  add     ecx, ebx
10014619  and     esi, 0x7e007e0
1001461f  shr     ecx, 0x10
10014622  or      ebp, esi
10014624  xor     eax, 0
10014627  mov     esi, dword ptr [0x102bc968]
1001462d  rol     ebp, 0x10
10014630  add     edx, dword ptr [0x102bc9b0]
10014636  mov     ax, word ptr [esi + ecx*2]
1001463a  mov     ecx, dword ptr [0x102bc9d8]
10014640  mov     esi, dword ptr [0x102bc9d8]
10014646  add     ecx, dword ptr [0x102bc958]
1001464c  shr     esi, 0x10
1001464f  mov     dword ptr [0x102bc9d8], ecx
10014655  mov     ecx, dword ptr [0x10067a04]
1001465b  mov     dword ptr [edi + 0x10], ebp
1001465e  mov     word ptr [ecx + 0x10], si
10014662  mov     word ptr [ecx + 0x12], si
10014666  mov     ecx, edx
10014668  add     ebx, dword ptr [0x102bc9a8]
1001466e  and     ecx, dword ptr [0x1014e5a8]
10014674  and     ebx, dword ptr [0x1014e4e8]
1001467a  xor     eax, 0
1001467d  add     ecx, ebx
1001467f  mov     esi, dword ptr [0x102bc968]
10014685  shr     ecx, 0x10
10014688  add     edx, dword ptr [0x102bc9b0]
1001468e  rol     eax, 0x10
10014691  mov     ax, word ptr [esi + ecx*2]
10014695  mov     ecx, edx
10014697  xor     eax, 0
1001469a  and     ecx, dword ptr [0x1014e5a8]
100146a0  mov     esi, eax
100146a2  mov     ebp, eax
100146a4  and     esi, 0xf800f800
100146aa  and     ebp, 0x7e007e0
100146b0  mov     dword ptr [0x1014e588], esi
100146b6  mov     dword ptr [0x1014e510], ebp
100146bc  add     ebx, dword ptr [0x102bc9a8]
100146c2  fild    qword ptr [0x1014e588]
100146c8  mov     ebp, eax
100146ca  fmul    st(3)
100146cc  fild    qword ptr [0x1014e510]
100146d2  and     ebp, 0x1f001f
100146d8  and     ebx, dword ptr [0x1014e4e8]
100146de  mov     dword ptr [0x1014e548], ebp
100146e4  fmul    st(3)
100146e6  fild    dword ptr [0x1014e548]
100146ec  fmul    st(3)
100146ee  fxch    st(2)
100146f0  fadd    qword ptr [0x1014e5d0]
100146f6  fxch    st(1)
100146f8  fadd    qword ptr [0x1014e5d0]
100146fe  fxch    st(2)
10014700  fadd    qword ptr [0x1014e5d0]
10014706  fxch    st(1)
10014708  fstp    qword ptr [0x1014e4b0]
1001470e  fstp    qword ptr [0x1014e500]
10014714  mov     eax, dword ptr [0x1014e4b0]
10014719  mov     ebp, dword ptr [0x1014e500]
1001471f  fstp    qword ptr [0x1014e4b0]
10014725  and     eax, 0xf800f800
1001472a  and     ebp, 0x1f001f
10014730  mov     esi, dword ptr [0x1014e4b0]
10014736  or      ebp, eax
10014738  add     ecx, ebx
1001473a  and     esi, 0x7e007e0
10014740  shr     ecx, 0x10
10014743  or      ebp, esi
10014745  xor     eax, 0
10014748  mov     esi, dword ptr [0x102bc968]
1001474e  rol     ebp, 0x10
10014751  add     edx, dword ptr [0x102bc9b0]
10014757  mov     ax, word ptr [esi + ecx*2]
1001475b  mov     ecx, dword ptr [0x102bc9d8]
10014761  mov     esi, dword ptr [0x102bc9d8]
10014767  add     ecx, dword ptr [0x102bc958]
1001476d  shr     esi, 0x10
10014770  mov     dword ptr [0x102bc9d8], ecx
10014776  mov     ecx, dword ptr [0x10067a04]
1001477c  mov     dword ptr [edi + 0x14], ebp
1001477f  mov     word ptr [ecx + 0x14], si
10014783  mov     word ptr [ecx + 0x16], si
10014787  mov     ecx, edx
10014789  add     ebx, dword ptr [0x102bc9a8]
1001478f  and     ecx, dword ptr [0x1014e5a8]
10014795  and     ebx, dword ptr [0x1014e4e8]
1001479b  xor     eax, 0
1001479e  add     ecx, ebx
100147a0  mov     esi, dword ptr [0x102bc968]
100147a6  shr     ecx, 0x10
100147a9  add     edx, dword ptr [0x102bc9b0]
100147af  rol     eax, 0x10
100147b2  mov     ax, word ptr [esi + ecx*2]
100147b6  mov     ecx, edx
100147b8  xor     eax, 0
100147bb  and     ecx, dword ptr [0x1014e5a8]
100147c1  mov     esi, eax
100147c3  mov     ebp, eax
100147c5  and     esi, 0xf800f800
100147cb  and     ebp, 0x7e007e0
100147d1  mov     dword ptr [0x1014e588], esi
100147d7  mov     dword ptr [0x1014e510], ebp
100147dd  add     ebx, dword ptr [0x102bc9a8]
100147e3  fild    qword ptr [0x1014e588]
100147e9  mov     ebp, eax
100147eb  fmul    st(3)
100147ed  fild    qword ptr [0x1014e510]
100147f3  and     ebp, 0x1f001f
100147f9  and     ebx, dword ptr [0x1014e4e8]
100147ff  mov     dword ptr [0x1014e548], ebp
10014805  fmul    st(3)
10014807  fild    dword ptr [0x1014e548]
1001480d  fmul    st(3)
1001480f  fxch    st(2)
10014811  fadd    qword ptr [0x1014e5d0]
10014817  fxch    st(1)
10014819  fadd    qword ptr [0x1014e5d0]
1001481f  fxch    st(2)
10014821  fadd    qword ptr [0x1014e5d0]
10014827  fxch    st(1)
10014829  fstp    qword ptr [0x1014e4b0]
1001482f  fstp    qword ptr [0x1014e500]
10014835  mov     eax, dword ptr [0x1014e4b0]
1001483a  mov     ebp, dword ptr [0x1014e500]
10014840  fstp    qword ptr [0x1014e4b0]
10014846  and     eax, 0xf800f800
1001484b  and     ebp, 0x1f001f
10014851  mov     esi, dword ptr [0x1014e4b0]
10014857  or      ebp, eax
10014859  add     ecx, ebx
1001485b  and     esi, 0x7e007e0
10014861  shr     ecx, 0x10
10014864  or      ebp, esi
10014866  xor     eax, 0
10014869  mov     esi, dword ptr [0x102bc968]
1001486f  rol     ebp, 0x10
10014872  add     edx, dword ptr [0x102bc9b0]
10014878  mov     ax, word ptr [esi + ecx*2]
1001487c  mov     ecx, dword ptr [0x102bc9d8]
10014882  mov     esi, dword ptr [0x102bc9d8]
10014888  add     ecx, dword ptr [0x102bc958]
1001488e  shr     esi, 0x10
10014891  mov     dword ptr [0x102bc9d8], ecx
10014897  mov     ecx, dword ptr [0x10067a04]
1001489d  mov     dword ptr [edi + 0x18], ebp
100148a0  mov     word ptr [ecx + 0x18], si
100148a4  mov     word ptr [ecx + 0x1a], si
100148a8  mov     ecx, edx
100148aa  add     ebx, dword ptr [0x102bc9a8]
100148b0  xor     eax, 0
100148b3  and     ebx, dword ptr [0x1014e4e8]
100148b9  and     ecx, dword ptr [0x1014e5a8]
100148bf  mov     esi, dword ptr [0x102bc968]
100148c5  add     ecx, ebx
100148c7  shr     ecx, 0x10
100148ca  add     edx, dword ptr [0x102bc9b0]
100148d0  rol     eax, 0x10
100148d3  mov     ax, word ptr [esi + ecx*2]
100148d7  xor     eax, 0
100148da  mov     esi, eax
100148dc  mov     ebp, eax
100148de  and     esi, 0xf800f800
100148e4  and     ebp, 0x7e007e0
100148ea  mov     dword ptr [0x1014e588], esi
100148f0  mov     dword ptr [0x1014e510], ebp
100148f6  fild    qword ptr [0x1014e588]
100148fc  mov     ebp, eax
100148fe  fmul    st(3)
10014900  fild    qword ptr [0x1014e510]
10014906  and     ebp, 0x1f001f
1001490c  mov     dword ptr [0x1014e548], ebp
10014912  fmul    st(3)
10014914  fild    dword ptr [0x1014e548]
1001491a  fmul    st(3)
1001491c  fxch    st(2)
1001491e  fadd    qword ptr [0x1014e5d0]
10014924  fxch    st(1)
10014926  fadd    qword ptr [0x1014e5d0]
1001492c  fxch    st(2)
1001492e  fadd    qword ptr [0x1014e5d0]
10014934  fxch    st(1)
10014936  fstp    qword ptr [0x1014e4b0]
1001493c  fstp    qword ptr [0x1014e500]
10014942  mov     eax, dword ptr [0x1014e4b0]
10014947  mov     ebp, dword ptr [0x1014e500]
1001494d  fstp    qword ptr [0x1014e4b0]
10014953  and     eax, 0xf800f800
10014958  and     ebp, 0x1f001f
1001495e  mov     esi, dword ptr [0x1014e4b0]
10014964  or      ebp, eax
10014966  fstp    dword ptr [0x1014e4b0]
1001496c  fstp    dword ptr [0x1014e500]
10014972  fstp    dword ptr [0x1014e4b0]
10014978  and     esi, 0x7e007e0
1001497e  fld     dword ptr [0x102bc9d0]
10014984  fld     dword ptr [0x102bc9d4]
1001498a  or      ebp, esi
1001498c  fld     dword ptr [0x102bc9c8]
10014992  fld     dword ptr [0x102bc9cc]
10014998  rol     ebp, 0x10
1001499b  fld     dword ptr [0x102bc9c0]
100149a1  fld     dword ptr [0x102bc9c4]
100149a7  mov     ecx, dword ptr [0x102bc9d8]
100149ad  mov     esi, dword ptr [0x102bc9d8]
100149b3  add     ecx, dword ptr [0x102bc958]
100149b9  shr     esi, 0x10
100149bc  mov     dword ptr [0x102bc9d8], ecx
100149c2  mov     ecx, dword ptr [0x10067a04]
100149c8  mov     dword ptr [edi + 0x1c], ebp
100149cb  mov     word ptr [ecx + 0x1c], si
100149cf  mov     word ptr [ecx + 0x1e], si
100149d3  pop     ebp
100149d4  fld     st(0)
100149d6  fmul    st(4)
100149d8  fxch    st(1)
100149da  fmul    st(2)
100149dc  add     edi, 0x20
100149df  add     dword ptr [0x10067a04], 0x20
100149e6  dec     dword ptr [0x102bc994]
100149ec  jne     0x10013d64
100149f2  mov     esi, dword ptr [0x102bc968]
100149f8  cmp     dword ptr [0x102bc998], 0
100149ff  je      0x10014eb1
10014a05  fstp    dword ptr [0x102bc9dc]
10014a0b  fld     st(4)
10014a0d  fmul    dword ptr [0x1014e5c4]
10014a13  fld     st(5)
10014a15  fadd    qword ptr [0x102bc980]
10014a1b  fxch    st(1)
10014a1d  fadd    qword ptr [0x102bc980]
10014a23  fxch    st(1)
10014a25  fstp    qword ptr [0x1014e4b0]
10014a2b  fstp    qword ptr [0x1014e500]
10014a31  mov     ebx, dword ptr [0x1014e4b0]
10014a37  mov     eax, dword ptr [0x1014e500]
10014a3c  fld     st(5)
10014a3e  fmul    dword ptr [0x1014e5b8]
10014a44  add     ebx, dword ptr [0x1014e59c]
10014a4a  add     eax, dword ptr [0x1014e4ec]
10014a50  mov     dword ptr [0x10067968], ebx
10014a56  mov     dword ptr [0x102bc9a4], eax
10014a5b  fld     st(6)
10014a5d  fadd    qword ptr [0x102bc980]
10014a63  fxch    st(1)
10014a65  fadd    qword ptr [0x102bc980]
10014a6b  fxch    st(1)
10014a6d  fstp    qword ptr [0x1014e4b0]
10014a73  fstp    qword ptr [0x1014e500]
10014a79  mov     ebx, dword ptr [0x1014e4b0]
10014a7f  mov     eax, dword ptr [0x1014e500]
10014a84  fld     dword ptr [0x102bc9dc]
10014a8a  add     ebx, dword ptr [0x1014e4a8]
10014a90  add     eax, dword ptr [0x1014e560]
10014a96  mov     dword ptr [0x1006796c], ebx
10014a9c  mov     dword ptr [0x102bc9bc], eax
10014aa1  dec     dword ptr [0x102bc998]
10014aa7  je      0x10014b67
10014aad  fstp    dword ptr [0x102bc9dc]
10014ab3  fstp    dword ptr [0x102bc9dc]
10014ab9  fstp    dword ptr [0x102bc9dc]
10014abf  fstp    dword ptr [0x102bc9dc]
10014ac5  fstp    dword ptr [0x102bc9dc]
10014acb  fild    dword ptr [ebp + 0x10]
10014ace  fild    dword ptr [ebp + 0xc]
10014ad1  fld     dword ptr [0x1014e534]
10014ad7  fld     dword ptr [0x1014e530]
10014add  fmul    st(2)
10014adf  fld     dword ptr [0x1014e590]
10014ae5  fld     dword ptr [0x1014e598]
10014aeb  fxch    st(3)
10014aed  fmul    st(5)
10014aef  fxch    st(2)
10014af1  fadd    dword ptr [0x1014e584]
10014af7  fxch    st(3)
10014af9  fmul    st(4)
10014afb  fxch    st(2)
10014afd  faddp   st(3)
10014aff  fmul    st(4)
10014b01  fxch    st(1)
10014b03  fadd    dword ptr [0x1014e570]
10014b09  fld     dword ptr [0x1014e53c]
10014b0f  fmulp   st(4)
10014b11  faddp   st(1)
10014b13  fld     dword ptr [0x1014e540]
10014b19  fmulp   st(4)
10014b1b  fxch    st(2)
10014b1d  fadd    dword ptr [0x1014e518]
10014b23  faddp   st(3)
10014b25  fld1    
10014b27  fdiv    st(3)
10014b29  fld     st(0)
10014b2b  fmul    st(3)
10014b2d  fxch    st(1)
10014b2f  fmul    st(2)
10014b31  fsubr   st(5), st(0)
10014b33  fxch    st(1)
10014b35  fsubr   st(6), st(0)
10014b37  fxch    st(6)
10014b39  fidiv   dword ptr [0x102bc998]
10014b3f  fadd    qword ptr [0x102bc980]
10014b45  fxch    st(5)
10014b47  fidiv   dword ptr [0x102bc998]
10014b4d  fadd    qword ptr [0x102bc980]
10014b53  fxch    st(5)
10014b55  fstp    qword ptr [0x102bc9b0]
10014b5b  fxch    st(4)
10014b5d  fstp    qword ptr [0x102bc9a8]
10014b63  fld     st(1)
10014b65  fld     st(2)
10014b67  mov     ebx, dword ptr [0x102bc9a4]
10014b6d  cmp     ebx, dword ptr [0x1014e4bc]
10014b73  jle     0x10014b83
10014b75  mov     ecx, dword ptr [0x1014e4bc]
10014b7b  mov     dword ptr [0x102bc9a4], ecx
10014b81  jmp     0x10014b92
10014b83  cmp     ebx, 0
10014b86  jge     0x10014b92
10014b88  mov     dword ptr [0x102bc9a4], 0
10014b92  mov     eax, dword ptr [0x102bc9bc]
10014b97  cmp     eax, dword ptr [0x1014e4c0]
10014b9d  jle     0x10014bad
10014b9f  mov     ecx, dword ptr [0x1014e4c0]
10014ba5  mov     dword ptr [0x102bc9bc], ecx
10014bab  jmp     0x10014bbc
10014bad  cmp     eax, 0
10014bb0  jge     0x10014bbc
10014bb2  mov     dword ptr [0x102bc9bc], 0
10014bbc  mov     esi, dword ptr [0x102bc9a4]
10014bc2  mov     eax, dword ptr [0x102bc9bc]
10014bc7  mov     ecx, dword ptr [0x1014e4b8]
10014bcd  sar     esi, cl
10014bcf  sar     eax, cl
10014bd1  and     esi, 0xff
10014bd7  and     eax, 0xff
10014bdc  mov     dword ptr [0x102bc96c], esi
10014be2  mov     dword ptr [0x102bc9a0], eax
10014be7  mov     esi, dword ptr [0x102bc9a4]
10014bed  mov     eax, dword ptr [0x102bc9bc]
10014bf2  mov     ecx, dword ptr [0x1014e4ac]
10014bf8  shr     esi, cl
10014bfa  shr     eax, cl
10014bfc  imul    eax, dword ptr [0x1014e5bc]
10014c03  add     esi, eax
10014c05  mov     edx, esi
10014c07  shl     esi, 1
10014c09  add     edx, esi
10014c0b  add     edx, dword ptr [0x1014e52c]
10014c11  xor     ecx, ecx
10014c13  mov     cl, byte ptr [edx + 3]
10014c16  mov     eax, ecx
10014c18  mov     cl, byte ptr [edx]
10014c1a  sub     eax, ecx
10014c1c  imul    eax, dword ptr [0x102bc96c]
10014c23  shl     ecx, 8
10014c26  add     eax, ecx
10014c28  mov     dword ptr [0x102bc98c], eax
10014c2d  xor     ecx, ecx
10014c2f  mov     cl, byte ptr [edx + 4]
10014c32  mov     eax, ecx
10014c34  mov     cl, byte ptr [edx + 1]
10014c37  sub     eax, ecx
10014c39  imul    eax, dword ptr [0x102bc96c]
10014c40  shl     ecx, 8
10014c43  add     eax, ecx
10014c45  mov     dword ptr [0x102bc978], eax
10014c4a  xor     ecx, ecx
10014c4c  mov     cl, byte ptr [edx + 5]
10014c4f  mov     eax, ecx
10014c51  mov     cl, byte ptr [edx + 2]
10014c54  sub     eax, ecx
10014c56  imul    eax, dword ptr [0x102bc96c]
10014c5d  shl     ecx, 8
10014c60  add     eax, ecx
10014c62  mov     dword ptr [0x102bc970], eax
10014c67  add     edx, dword ptr [0x1014e5bc]
10014c6d  add     edx, dword ptr [0x1014e5bc]
10014c73  add     edx, dword ptr [0x1014e5bc]
10014c79  xor     ecx, ecx
10014c7b  mov     cl, byte ptr [edx + 3]
10014c7e  mov     eax, ecx
10014c80  mov     cl, byte ptr [edx]
10014c82  sub     eax, ecx
10014c84  imul    eax, dword ptr [0x102bc96c]
10014c8b  shl     ecx, 8
10014c8e  add     eax, ecx
10014c90  mov     dword ptr [0x102bc990], eax
10014c95  xor     ecx, ecx
10014c97  mov     cl, byte ptr [edx + 4]
10014c9a  mov     eax, ecx
10014c9c  mov     cl, byte ptr [edx + 1]
10014c9f  sub     eax, ecx
10014ca1  imul    eax, dword ptr [0x102bc96c]
10014ca8  shl     ecx, 8
10014cab  add     eax, ecx
10014cad  mov     dword ptr [0x102bc97c], eax
10014cb2  xor     ecx, ecx
10014cb4  mov     cl, byte ptr [edx + 5]
10014cb7  mov     eax, ecx
10014cb9  mov     cl, byte ptr [edx + 2]
10014cbc  sub     eax, ecx
10014cbe  imul    eax, dword ptr [0x102bc96c]
10014cc5  shl     ecx, 8
10014cc8  add     eax, ecx
10014cca  mov     dword ptr [0x102bc974], eax
10014ccf  mov     eax, dword ptr [0x102bc990]
10014cd4  sub     eax, dword ptr [0x102bc98c]
10014cda  imul    eax, dword ptr [0x102bc9a0]
10014ce1  sar     eax, 8
10014ce4  add     eax, dword ptr [0x102bc98c]
10014cea  shr     eax, 8
10014ced  and     eax, 0xfe
10014cf2  mov     dword ptr [0x102bc9b8], eax
10014cf7  mov     eax, dword ptr [0x102bc97c]
10014cfc  sub     eax, dword ptr [0x102bc978]
10014d02  imul    eax, dword ptr [0x102bc9a0]
10014d09  sar     eax, 8
10014d0c  add     eax, dword ptr [0x102bc978]
10014d12  shr     eax, 8
10014d15  and     eax, 0xfe
10014d1a  mov     dword ptr [0x102bc99c], eax
10014d1f  mov     eax, dword ptr [0x102bc974]
10014d24  sub     eax, dword ptr [0x102bc970]
10014d2a  imul    eax, dword ptr [0x102bc9a0]
10014d31  sar     eax, 8
10014d34  add     eax, dword ptr [0x102bc970]
10014d3a  shr     eax, 8
10014d3d  and     eax, 0xfe
10014d42  mov     dword ptr [0x102bc988], eax
10014d47  fstp    dword ptr [0x102bc9c4]
10014d4d  fstp    dword ptr [0x102bc9c0]
10014d53  fstp    dword ptr [0x102bc9cc]
10014d59  fstp    dword ptr [0x102bc9c8]
10014d5f  fstp    dword ptr [0x102bc9d4]
10014d65  fstp    dword ptr [0x102bc9d0]
10014d6b  mov     ebx, dword ptr [0x10067968]
10014d71  mov     edx, dword ptr [0x1006796c]
10014d77  fild    dword ptr [0x102bc9b8]
10014d7d  fild    dword ptr [0x102bc99c]
10014d83  fild    dword ptr [0x102bc988]
10014d89  mov     ecx, dword ptr [0x1014e5b4]
10014d8f  add     edx, dword ptr [0x1014e550]
10014d95  add     ebx, dword ptr [0x1014e4dc]
10014d9b  mov     eax, dword ptr [0x102bc9b0]
10014da0  shl     eax, cl
10014da2  mov     esi, dword ptr [0x102bc968]
10014da8  shl     edx, cl
10014daa  mov     dword ptr [0x102bc9b0], eax
10014daf  mov     eax, dword ptr [0x102bc958]
10014db4  mov     ecx, dword ptr [0x102bc9d8]
10014dba  sar     eax, 1
10014dbc  push    ebp
10014dbd  mov     dword ptr [0x102bc958], eax
10014dc2  mov     eax, edx
10014dc4  and     ebx, dword ptr [0x1014e4e8]
10014dca  and     eax, dword ptr [0x1014e5a8]
10014dd0  add     eax, ebx
10014dd2  add     ebx, dword ptr [0x102bc9a8]
10014dd8  shr     eax, 0x10
10014ddb  add     edi, 2
10014dde  mov     ax, word ptr [esi + eax*2]
10014de2  add     edx, dword ptr [0x102bc9b0]
10014de8  xor     eax, 0
10014deb  mov     esi, eax
10014ded  mov     ebp, eax
10014def  and     esi, 0xf800f800
10014df5  and     ebp, 0x7e007e0
10014dfb  mov     dword ptr [0x1014e588], esi
10014e01  mov     dword ptr [0x1014e510], ebp
10014e07  fild    qword ptr [0x1014e588]
10014e0d  mov     ebp, eax
10014e0f  fmul    st(3)
10014e11  fild    qword ptr [0x1014e510]
10014e17  and     ebp, 0x1f001f
10014e1d  mov     dword ptr [0x1014e548], ebp
10014e23  fmul    st(3)
10014e25  fild    dword ptr [0x1014e548]
10014e2b  fmul    st(3)
10014e2d  fxch    st(2)
10014e2f  fadd    qword ptr [0x1014e5d0]
10014e35  fxch    st(1)
10014e37  fadd    qword ptr [0x1014e5d0]
10014e3d  fxch    st(2)
10014e3f  fadd    qword ptr [0x1014e5d0]
10014e45  fxch    st(1)
10014e47  fstp    qword ptr [0x1014e4b0]
10014e4d  fstp    qword ptr [0x1014e500]
10014e53  mov     eax, dword ptr [0x1014e4b0]
10014e58  mov     ebp, dword ptr [0x1014e500]
10014e5e  fstp    qword ptr [0x1014e4b0]
10014e64  and     eax, 0xf800f800
10014e69  and     ebp, 0x1f001f
10014e6f  mov     esi, dword ptr [0x1014e4b0]
10014e75  or      ebp, eax
10014e77  and     esi, 0x7e007e0
10014e7d  mov     eax, ecx
10014e7f  or      ebp, esi
10014e81  shr     eax, 0x10
10014e84  mov     esi, dword ptr [0x10067a04]
10014e8a  mov     word ptr [edi - 2], bp
10014e8e  mov     word ptr [esi], ax
10014e91  add     ecx, dword ptr [0x102bc958]
10014e97  mov     esi, dword ptr [0x102bc968]
10014e9d  add     dword ptr [0x10067a04], 2
10014ea4  dec     dword ptr [0x102bc998]
10014eaa  jge     0x10014dc2
10014eb0  pop     ebp
10014eb1  ffree   st(0)
10014eb3  ffree   st(1)
10014eb5  ffree   st(2)
10014eb7  ffree   st(3)
10014eb9  ffree   st(4)
10014ebb  ffree   st(5)
10014ebd  ffree   st(6)
10014ebf  pop     edi
10014ec0  pop     esi
10014ec1  pop     ecx
10014ec2  pop     ebx
10014ec3  pop     edi
10014ec4  pop     esi
10014ec5  pop     ebx
10014ec6  pop     ebp
10014ec7  ret     

; ---- sub_10014ed0  0x10014ed0, 4359 bytes
10014ed0  push    ebp
10014ed1  mov     ebp, esp
10014ed3  mov     eax, dword ptr [ebp + 0x14]
10014ed6  mov     ecx, dword ptr [ebp + 0x18]
10014ed9  mov     edx, dword ptr [ebp + 0x1c]
10014edc  mov     dword ptr [0x102bc9b8], eax
10014ee1  mov     eax, dword ptr [0x1014e54c]
10014ee6  push    ebx
10014ee7  mov     dword ptr [0x1014e5d8], eax
10014eec  xor     eax, eax
10014eee  push    esi
10014eef  push    edi
10014ef0  mov     dword ptr [0x102bc99c], ecx
10014ef6  mov     dword ptr [0x102bc988], edx
10014efc  mov     dword ptr [0x1014e548], eax
10014f01  mov     dword ptr [0x1014e510], eax
10014f06  mov     dword ptr [0x1014e514], eax
10014f0b  mov     dword ptr [0x1014e588], eax
10014f10  mov     dword ptr [0x1014e58c], eax
10014f15  push    ebx
10014f16  push    ecx
10014f17  push    esi
10014f18  push    edi
10014f19  mov     eax, dword ptr [ebp + 8]
10014f1c  mov     ecx, dword ptr [ebp + 0xc]
10014f1f  sub     ecx, eax
10014f21  jle     0x10015fce
10014f27  mov     edi, dword ptr [0x1014e508]
10014f2d  mov     dword ptr [0x102bc968], edi
10014f33  fild    dword ptr [ebp + 0x10]
10014f36  mov     dword ptr [0x1014e4fc], ecx
10014f3c  fild    dword ptr [ebp + 8]
10014f3f  fild    dword ptr [0x1014e4fc]
10014f45  fld1    
10014f47  fdivrp  st(1)
10014f49  mov     esi, dword ptr [ebp + 8]
10014f4c  mov     edi, dword ptr [0x1014e5d8]
10014f52  shl     esi, 1
10014f54  mov     eax, ecx
10014f56  add     edi, esi
10014f58  add     dword ptr [0x10067a04], esi
10014f5e  mov     eax, ecx
10014f60  shr     ecx, 4
10014f63  and     eax, 0xf
10014f66  jne     0x10014f6e
10014f68  dec     ecx
10014f69  mov     eax, 0x10
10014f6e  mov     dword ptr [0x102bc994], ecx
10014f74  mov     dword ptr [0x102bc998], eax
10014f79  fild    dword ptr [ebp + 0x20]
10014f7c  fisub   dword ptr [ebp + 0x14]
10014f7f  fild    dword ptr [ebp + 0x24]
10014f82  fisub   dword ptr [ebp + 0x18]
10014f85  fild    dword ptr [ebp + 0x28]
10014f88  fisub   dword ptr [ebp + 0x1c]
10014f8b  fxch    st(2)
10014f8d  fmul    st(3)
10014f8f  fxch    st(1)
10014f91  fmul    st(3)
10014f93  fxch    st(2)
10014f95  fmul    st(3)
10014f97  frndint 
10014f99  fstp    qword ptr [0x102bc960]
10014f9f  frndint 
10014fa1  fstp    qword ptr [0x102bc940]
10014fa7  frndint 
10014fa9  fstp    qword ptr [0x102bc948]
10014faf  fstp    qword ptr [0x102bc9c4]
10014fb5  fld     dword ptr [0x1014e534]
10014fbb  fld     dword ptr [0x1014e530]
10014fc1  fmul    st(2)
10014fc3  fld     dword ptr [0x1014e590]
10014fc9  fld     dword ptr [0x1014e598]
10014fcf  fxch    st(3)
10014fd1  fmul    st(5)
10014fd3  fxch    st(2)
10014fd5  fadd    dword ptr [0x1014e584]
10014fdb  fxch    st(3)
10014fdd  fmul    st(4)
10014fdf  fxch    st(2)
10014fe1  faddp   st(3)
10014fe3  fmul    st(4)
10014fe5  fxch    st(1)
10014fe7  fadd    dword ptr [0x1014e570]
10014fed  fld     dword ptr [0x1014e53c]
10014ff3  fld     dword ptr [0x1014e53c]
10014ff9  fmul    dword ptr [0x1002e15c]
10014fff  fmul    dword ptr [0x1002a224]
10015005  fistp   dword ptr [0x102bc958]
1001500b  fmulp   st(4)
1001500d  faddp   st(1)
1001500f  fld     dword ptr [0x1014e540]
10015015  fmulp   st(4)
10015017  fxch    st(2)
10015019  fadd    dword ptr [0x1014e518]
1001501f  faddp   st(3)
10015021  fld1    
10015023  fdiv    st(3)
10015025  fld     st(0)
10015027  fmul    st(3)
10015029  fxch    st(4)
1001502b  fld     st(0)
1001502d  fmul    dword ptr [0x1002e15c]
10015033  fistp   dword ptr [0x102bc9d8]
10015039  fadd    dword ptr [0x1014e4a4]
1001503f  fxch    st(1)
10015041  fmul    st(2)
10015043  fxch    st(3)
10015045  fadd    dword ptr [0x1014e578]
1001504b  fxch    st(2)
1001504d  fadd    dword ptr [0x1014e4cc]
10015053  fld1    
10015055  fdiv    st(2)
10015057  fld     st(0)
10015059  fmul    st(4)
1001505b  fxch    st(1)
1001505d  fmul    st(2)
1001505f  test    ecx, ecx
10015061  je      0x10015c87
10015067  fstp    dword ptr [0x102bc9dc]
1001506d  fld     st(4)
1001506f  fmul    dword ptr [0x1014e5c4]
10015075  fld     st(5)
10015077  fadd    qword ptr [0x102bc980]
1001507d  fxch    st(1)
1001507f  fadd    qword ptr [0x102bc980]
10015085  fxch    st(1)
10015087  fstp    qword ptr [0x1014e4b0]
1001508d  fstp    qword ptr [0x1014e500]
10015093  mov     ebx, dword ptr [0x1014e4b0]
10015099  mov     eax, dword ptr [0x1014e500]
1001509e  fld     st(5)
100150a0  fmul    dword ptr [0x1014e5b8]
100150a6  add     ebx, dword ptr [0x1014e59c]
100150ac  add     eax, dword ptr [0x1014e4ec]
100150b2  mov     dword ptr [0x10067968], ebx
100150b8  mov     dword ptr [0x102bc9a4], eax
100150bd  fld     st(6)
100150bf  fadd    qword ptr [0x102bc980]
100150c5  fxch    st(1)
100150c7  fadd    qword ptr [0x102bc980]
100150cd  fxch    st(1)
100150cf  fstp    qword ptr [0x1014e4b0]
100150d5  fstp    qword ptr [0x1014e500]
100150db  fsubr   st(5), st(0)
100150dd  mov     ebx, dword ptr [0x1014e4b0]
100150e3  mov     eax, dword ptr [0x1014e500]
100150e8  fld     dword ptr [0x102bc9dc]
100150ee  add     ebx, dword ptr [0x1014e4a8]
100150f4  add     eax, dword ptr [0x1014e560]
100150fa  mov     dword ptr [0x1006796c], ebx
10015100  mov     dword ptr [0x102bc9bc], eax
10015105  fsubr   st(5), st(0)
10015107  fxch    st(6)
10015109  fadd    qword ptr [0x102bc950]
1001510f  fxch    st(5)
10015111  fadd    qword ptr [0x102bc950]
10015117  fxch    st(5)
10015119  fstp    qword ptr [0x102bc9b0]
1001511f  fxch    st(5)
10015121  fxch    st(4)
10015123  fstp    qword ptr [0x102bc9a8]
10015129  fadd    dword ptr [0x1014e4cc]
1001512f  fxch    st(1)
10015131  fadd    dword ptr [0x1014e4a4]
10015137  fxch    st(2)
10015139  fadd    dword ptr [0x1014e578]
1001513f  fxch    st(2)
10015141  fxch    st(1)
10015143  fld1    
10015145  fdiv    st(2)
10015147  mov     ebx, dword ptr [0x102bc9a4]
1001514d  cmp     ebx, dword ptr [0x1014e4bc]
10015153  jle     0x10015163
10015155  mov     ecx, dword ptr [0x1014e4bc]
1001515b  mov     dword ptr [0x102bc9a4], ecx
10015161  jmp     0x10015172
10015163  cmp     ebx, 0
10015166  jge     0x10015172
10015168  mov     dword ptr [0x102bc9a4], 0
10015172  mov     eax, dword ptr [0x102bc9bc]
10015177  cmp     eax, dword ptr [0x1014e4c0]
1001517d  jle     0x1001518d
1001517f  mov     ecx, dword ptr [0x1014e4c0]
10015185  mov     dword ptr [0x102bc9bc], ecx
1001518b  jmp     0x1001519c
1001518d  cmp     eax, 0
10015190  jge     0x1001519c
10015192  mov     dword ptr [0x102bc9bc], 0
1001519c  fstp    dword ptr [0x102bc9c4]
100151a2  fstp    dword ptr [0x102bc9c0]
100151a8  fstp    dword ptr [0x102bc9cc]
100151ae  fstp    dword ptr [0x102bc9c8]
100151b4  fstp    dword ptr [0x102bc9d4]
100151ba  fstp    dword ptr [0x102bc9d0]
100151c0  fild    dword ptr [0x102bc9b8]
100151c6  fild    dword ptr [0x102bc99c]
100151cc  fild    dword ptr [0x102bc988]
100151d2  mov     ebx, dword ptr [0x10067968]
100151d8  mov     eax, dword ptr [0x1006796c]
100151dd  add     ebx, dword ptr [0x1014e4dc]
100151e3  add     eax, dword ptr [0x1014e550]
100151e9  mov     ecx, dword ptr [0x1014e5b4]
100151ef  mov     dword ptr [0x1014e4b0], ebx
100151f5  shl     eax, cl
100151f7  push    ebp
100151f8  mov     dword ptr [0x1014e500], eax
100151fd  mov     ebp, dword ptr [0x102bc9b0]
10015203  and     eax, dword ptr [0x1014e5a8]
10015209  and     ebx, dword ptr [0x1014e4e8]
1001520f  shl     ebp, cl
10015211  add     eax, ebx
10015213  mov     edx, dword ptr [0x1014e500]
10015219  mov     esi, dword ptr [0x102bc968]
1001521f  shr     eax, 0x10
10015222  mov     dword ptr [0x102bc9b0], ebp
10015228  mov     ebx, dword ptr [0x1014e4b0]
1001522e  mov     ax, word ptr [esi + eax*2]
10015232  add     edx, dword ptr [0x102bc9b0]
10015238  xor     eax, 0
1001523b  mov     ecx, edx
1001523d  add     ebx, dword ptr [0x102bc9a8]
10015243  and     ecx, dword ptr [0x1014e5a8]
10015249  rol     eax, 0x10
1001524c  and     ebx, dword ptr [0x1014e4e8]
10015252  xor     eax, 0
10015255  add     ecx, ebx
10015257  add     edx, dword ptr [0x102bc9b0]
1001525d  mov     esi, dword ptr [0x102bc968]
10015263  shr     ecx, 0x10
10015266  add     ebx, dword ptr [0x102bc9a8]
1001526c  mov     ax, word ptr [esi + ecx*2]
10015270  mov     ecx, edx
10015272  xor     eax, 0
10015275  and     ecx, dword ptr [0x1014e5a8]
1001527b  mov     esi, eax
1001527d  mov     ebp, eax
1001527f  and     esi, 0xf800f800
10015285  and     ebp, 0x7e007e0
1001528b  mov     dword ptr [0x1014e588], esi
10015291  mov     dword ptr [0x1014e510], ebp
10015297  fild    qword ptr [0x1014e588]
1001529d  mov     ebp, eax
1001529f  fmul    st(3)
100152a1  fild    qword ptr [0x1014e510]
100152a7  and     ebp, 0x1f001f
100152ad  and     ebx, dword ptr [0x1014e4e8]
100152b3  mov     dword ptr [0x1014e548], ebp
100152b9  fmul    st(3)
100152bb  fild    dword ptr [0x1014e548]
100152c1  fmul    st(3)
100152c3  fxch    st(2)
100152c5  fadd    qword ptr [0x1014e5d0]
100152cb  fxch    st(1)
100152cd  fadd    qword ptr [0x1014e5d0]
100152d3  fxch    st(2)
100152d5  fadd    qword ptr [0x1014e5d0]
100152db  fxch    st(1)
100152dd  fstp    qword ptr [0x1014e4b0]
100152e3  fstp    qword ptr [0x1014e500]
100152e9  mov     eax, dword ptr [0x1014e4b0]
100152ee  mov     ebp, dword ptr [0x1014e500]
100152f4  fstp    qword ptr [0x1014e4b0]
100152fa  fxch    st(1)
100152fc  fadd    qword ptr [0x102bc948]
10015302  fxch    st(1)
10015304  fadd    qword ptr [0x102bc960]
1001530a  fxch    st(2)
1001530c  fadd    qword ptr [0x102bc940]
10015312  fxch    st(2)
10015314  and     eax, 0xf800f800
10015319  and     ebp, 0x1f001f
1001531f  mov     esi, dword ptr [0x1014e4b0]
10015325  or      ebp, eax
10015327  add     ecx, ebx
10015329  and     esi, 0x7e007e0
1001532f  shr     ecx, 0x10
10015332  or      ebp, esi
10015334  xor     eax, 0
10015337  mov     esi, dword ptr [0x102bc968]
1001533d  rol     ebp, 0x10
10015340  add     edx, dword ptr [0x102bc9b0]
10015346  mov     ax, word ptr [esi + ecx*2]
1001534a  mov     ecx, dword ptr [0x102bc9d8]
10015350  mov     esi, dword ptr [0x102bc9d8]
10015356  add     ecx, dword ptr [0x102bc958]
1001535c  shr     esi, 0x10
1001535f  mov     dword ptr [0x102bc9d8], ecx
10015365  mov     ecx, dword ptr [0x10067a04]
1001536b  cmp     si, word ptr [ecx]
1001536e  jle     0x10015379
10015370  mov     dword ptr [edi], ebp
10015372  mov     word ptr [ecx], si
10015375  mov     word ptr [ecx + 2], si
10015379  mov     ecx, edx
1001537b  mov     esi, dword ptr [0x102bc968]
10015381  add     ebx, dword ptr [0x102bc9a8]
10015387  and     ecx, dword ptr [0x1014e5a8]
1001538d  and     ebx, dword ptr [0x1014e4e8]
10015393  xor     eax, 0
10015396  add     ecx, ebx
10015398  rol     eax, 0x10
1001539b  add     edx, dword ptr [0x102bc9b0]
100153a1  shr     ecx, 0x10
100153a4  add     ebx, dword ptr [0x102bc9a8]
100153aa  mov     ax, word ptr [esi + ecx*2]
100153ae  mov     ecx, edx
100153b0  xor     eax, 0
100153b3  and     ecx, dword ptr [0x1014e5a8]
100153b9  mov     esi, eax
100153bb  mov     ebp, eax
100153bd  and     esi, 0xf800f800
100153c3  and     ebp, 0x7e007e0
100153c9  mov     dword ptr [0x1014e588], esi
100153cf  mov     dword ptr [0x1014e510], ebp
100153d5  fild    qword ptr [0x1014e588]
100153db  mov     ebp, eax
100153dd  fmul    st(3)
100153df  fild    qword ptr [0x1014e510]
100153e5  and     ebp, 0x1f001f
100153eb  and     ebx, dword ptr [0x1014e4e8]
100153f1  mov     dword ptr [0x1014e548], ebp
100153f7  fmul    st(3)
100153f9  fild    dword ptr [0x1014e548]
100153ff  fmul    st(3)
10015401  fxch    st(2)
10015403  fadd    qword ptr [0x1014e5d0]
10015409  fxch    st(1)
1001540b  fadd    qword ptr [0x1014e5d0]
10015411  fxch    st(2)
10015413  fadd    qword ptr [0x1014e5d0]
10015419  fxch    st(1)
1001541b  fstp    qword ptr [0x1014e4b0]
10015421  fstp    qword ptr [0x1014e500]
10015427  mov     eax, dword ptr [0x1014e4b0]
1001542c  mov     ebp, dword ptr [0x1014e500]
10015432  fstp    qword ptr [0x1014e4b0]
10015438  fxch    st(1)
1001543a  fadd    qword ptr [0x102bc948]
10015440  fxch    st(1)
10015442  fadd    qword ptr [0x102bc960]
10015448  fxch    st(2)
1001544a  fadd    qword ptr [0x102bc940]
10015450  fxch    st(2)
10015452  and     eax, 0xf800f800
10015457  and     ebp, 0x1f001f
1001545d  mov     esi, dword ptr [0x1014e4b0]
10015463  or      ebp, eax
10015465  add     ecx, ebx
10015467  and     esi, 0x7e007e0
1001546d  shr     ecx, 0x10
10015470  or      ebp, esi
10015472  xor     eax, 0
10015475  mov     esi, dword ptr [0x102bc968]
1001547b  rol     ebp, 0x10
1001547e  add     edx, dword ptr [0x102bc9b0]
10015484  mov     ax, word ptr [esi + ecx*2]
10015488  mov     ecx, dword ptr [0x102bc9d8]
1001548e  mov     esi, dword ptr [0x102bc9d8]
10015494  add     ecx, dword ptr [0x102bc958]
1001549a  shr     esi, 0x10
1001549d  mov     dword ptr [0x102bc9d8], ecx
100154a3  mov     ecx, dword ptr [0x10067a04]
100154a9  cmp     si, word ptr [ecx + 4]
100154ad  jle     0x100154ba
100154af  mov     dword ptr [edi + 4], ebp
100154b2  mov     word ptr [ecx + 4], si
100154b6  mov     word ptr [ecx + 6], si
100154ba  mov     ecx, edx
100154bc  mov     esi, dword ptr [0x102bc968]
100154c2  add     ebx, dword ptr [0x102bc9a8]
100154c8  and     ecx, dword ptr [0x1014e5a8]
100154ce  and     ebx, dword ptr [0x1014e4e8]
100154d4  xor     eax, 0
100154d7  add     ecx, ebx
100154d9  rol     eax, 0x10
100154dc  add     edx, dword ptr [0x102bc9b0]
100154e2  shr     ecx, 0x10
100154e5  add     ebx, dword ptr [0x102bc9a8]
100154eb  mov     ax, word ptr [esi + ecx*2]
100154ef  mov     ecx, edx
100154f1  xor     eax, 0
100154f4  and     ecx, dword ptr [0x1014e5a8]
100154fa  mov     esi, eax
100154fc  mov     ebp, eax
100154fe  and     esi, 0xf800f800
10015504  and     ebp, 0x7e007e0
1001550a  mov     dword ptr [0x1014e588], esi
10015510  mov     dword ptr [0x1014e510], ebp
10015516  fild    qword ptr [0x1014e588]
1001551c  mov     ebp, eax
1001551e  fmul    st(3)
10015520  fild    qword ptr [0x1014e510]
10015526  and     ebp, 0x1f001f
1001552c  and     ebx, dword ptr [0x1014e4e8]
10015532  mov     dword ptr [0x1014e548], ebp
10015538  fmul    st(3)
1001553a  fild    dword ptr [0x1014e548]
10015540  fmul    st(3)
10015542  fxch    st(2)
10015544  fadd    qword ptr [0x1014e5d0]
1001554a  fxch    st(1)
1001554c  fadd    qword ptr [0x1014e5d0]
10015552  fxch    st(2)
10015554  fadd    qword ptr [0x1014e5d0]
1001555a  fxch    st(1)
1001555c  fstp    qword ptr [0x1014e4b0]
10015562  fstp    qword ptr [0x1014e500]
10015568  mov     eax, dword ptr [0x1014e4b0]
1001556d  mov     ebp, dword ptr [0x1014e500]
10015573  fstp    qword ptr [0x1014e4b0]
10015579  fxch    st(1)
1001557b  fadd    qword ptr [0x102bc948]
10015581  fxch    st(1)
10015583  fadd    qword ptr [0x102bc960]
10015589  fxch    st(2)
1001558b  fadd    qword ptr [0x102bc940]
10015591  fxch    st(2)
10015593  and     eax, 0xf800f800
10015598  and     ebp, 0x1f001f
1001559e  mov     esi, dword ptr [0x1014e4b0]
100155a4  or      ebp, eax
100155a6  add     ecx, ebx
100155a8  and     esi, 0x7e007e0
100155ae  shr     ecx, 0x10
100155b1  or      ebp, esi
100155b3  xor     eax, 0
100155b6  mov     esi, dword ptr [0x102bc968]
100155bc  rol     ebp, 0x10
100155bf  add     edx, dword ptr [0x102bc9b0]
100155c5  mov     ax, word ptr [esi + ecx*2]
100155c9  mov     ecx, dword ptr [0x102bc9d8]
100155cf  mov     esi, dword ptr [0x102bc9d8]
100155d5  add     ecx, dword ptr [0x102bc958]
100155db  shr     esi, 0x10
100155de  mov     dword ptr [0x102bc9d8], ecx
100155e4  mov     ecx, dword ptr [0x10067a04]
100155ea  cmp     si, word ptr [ecx + 8]
100155ee  jle     0x100155fb
100155f0  mov     dword ptr [edi + 8], ebp
100155f3  mov     word ptr [ecx + 8], si
100155f7  mov     word ptr [ecx + 0xa], si
100155fb  mov     ecx, edx
100155fd  mov     esi, dword ptr [0x102bc968]
10015603  add     ebx, dword ptr [0x102bc9a8]
10015609  and     ecx, dword ptr [0x1014e5a8]
1001560f  and     ebx, dword ptr [0x1014e4e8]
10015615  xor     eax, 0
10015618  add     ecx, ebx
1001561a  shr     ecx, 0x10
1001561d  add     edx, dword ptr [0x102bc9b0]
10015623  rol     eax, 0x10
10015626  mov     ax, word ptr [esi + ecx*2]
1001562a  mov     ecx, edx
1001562c  xor     eax, 0
1001562f  and     ecx, dword ptr [0x1014e5a8]
10015635  mov     esi, eax
10015637  mov     ebp, eax
10015639  and     esi, 0xf800f800
1001563f  and     ebp, 0x7e007e0
10015645  mov     dword ptr [0x1014e588], esi
1001564b  mov     dword ptr [0x1014e510], ebp
10015651  add     ebx, dword ptr [0x102bc9a8]
10015657  fild    qword ptr [0x1014e588]
1001565d  mov     ebp, eax
1001565f  fmul    st(3)
10015661  fild    qword ptr [0x1014e510]
10015667  and     ebp, 0x1f001f
1001566d  and     ebx, dword ptr [0x1014e4e8]
10015673  mov     dword ptr [0x1014e548], ebp
10015679  fmul    st(3)
1001567b  fild    dword ptr [0x1014e548]
10015681  fmul    st(3)
10015683  fxch    st(2)
10015685  fadd    qword ptr [0x1014e5d0]
1001568b  fxch    st(1)
1001568d  fadd    qword ptr [0x1014e5d0]
10015693  fxch    st(2)
10015695  fadd    qword ptr [0x1014e5d0]
1001569b  fxch    st(1)
1001569d  fstp    qword ptr [0x1014e4b0]
100156a3  fstp    qword ptr [0x1014e500]
100156a9  mov     eax, dword ptr [0x1014e4b0]
100156ae  mov     ebp, dword ptr [0x1014e500]
100156b4  fstp    qword ptr [0x1014e4b0]
100156ba  fxch    st(1)
100156bc  fadd    qword ptr [0x102bc948]
100156c2  fxch    st(1)
100156c4  fadd    qword ptr [0x102bc960]
100156ca  fxch    st(2)
100156cc  fadd    qword ptr [0x102bc940]
100156d2  fxch    st(2)
100156d4  and     eax, 0xf800f800
100156d9  and     ebp, 0x1f001f
100156df  mov     esi, dword ptr [0x1014e4b0]
100156e5  or      ebp, eax
100156e7  add     ecx, ebx
100156e9  and     esi, 0x7e007e0
100156ef  shr     ecx, 0x10
100156f2  or      ebp, esi
100156f4  xor     eax, 0
100156f7  mov     esi, dword ptr [0x102bc968]
100156fd  rol     ebp, 0x10
10015700  add     edx, dword ptr [0x102bc9b0]
10015706  mov     ax, word ptr [esi + ecx*2]
1001570a  mov     ecx, dword ptr [0x102bc9d8]
10015710  mov     esi, dword ptr [0x102bc9d8]
10015716  add     ecx, dword ptr [0x102bc958]
1001571c  shr     esi, 0x10
1001571f  mov     dword ptr [0x102bc9d8], ecx
10015725  mov     ecx, dword ptr [0x10067a04]
1001572b  cmp     si, word ptr [ecx + 0xc]
1001572f  jle     0x1001573c
10015731  mov     dword ptr [edi + 0xc], ebp
10015734  mov     word ptr [ecx + 0xc], si
10015738  mov     word ptr [ecx + 0xe], si
1001573c  mov     ecx, edx
1001573e  mov     esi, dword ptr [0x102bc968]
10015744  add     ebx, dword ptr [0x102bc9a8]
1001574a  and     ecx, dword ptr [0x1014e5a8]
10015750  and     ebx, dword ptr [0x1014e4e8]
10015756  xor     eax, 0
10015759  add     ecx, ebx
1001575b  shr     ecx, 0x10
1001575e  add     edx, dword ptr [0x102bc9b0]
10015764  rol     eax, 0x10
10015767  mov     ax, word ptr [esi + ecx*2]
1001576b  mov     ecx, edx
1001576d  xor     eax, 0
10015770  and     ecx, dword ptr [0x1014e5a8]
10015776  mov     esi, eax
10015778  mov     ebp, eax
1001577a  and     esi, 0xf800f800
10015780  and     ebp, 0x7e007e0
10015786  mov     dword ptr [0x1014e588], esi
1001578c  mov     dword ptr [0x1014e510], ebp
10015792  add     ebx, dword ptr [0x102bc9a8]
10015798  fild    qword ptr [0x1014e588]
1001579e  mov     ebp, eax
100157a0  fmul    st(3)
100157a2  fild    qword ptr [0x1014e510]
100157a8  and     ebp, 0x1f001f
100157ae  and     ebx, dword ptr [0x1014e4e8]
100157b4  mov     dword ptr [0x1014e548], ebp
100157ba  fmul    st(3)
100157bc  fild    dword ptr [0x1014e548]
100157c2  fmul    st(3)
100157c4  fxch    st(2)
100157c6  fadd    qword ptr [0x1014e5d0]
100157cc  fxch    st(1)
100157ce  fadd    qword ptr [0x1014e5d0]
100157d4  fxch    st(2)
100157d6  fadd    qword ptr [0x1014e5d0]
100157dc  fxch    st(1)
100157de  fstp    qword ptr [0x1014e4b0]
100157e4  fstp    qword ptr [0x1014e500]
100157ea  mov     eax, dword ptr [0x1014e4b0]
100157ef  mov     ebp, dword ptr [0x1014e500]
100157f5  fstp    qword ptr [0x1014e4b0]
100157fb  fxch    st(1)
100157fd  fadd    qword ptr [0x102bc948]
10015803  fxch    st(1)
10015805  fadd    qword ptr [0x102bc960]
1001580b  fxch    st(2)
1001580d  fadd    qword ptr [0x102bc940]
10015813  fxch    st(2)
10015815  and     eax, 0xf800f800
1001581a  and     ebp, 0x1f001f
10015820  mov     esi, dword ptr [0x1014e4b0]
10015826  or      ebp, eax
10015828  add     ecx, ebx
1001582a  and     esi, 0x7e007e0
10015830  shr     ecx, 0x10
10015833  or      ebp, esi
10015835  xor     eax, 0
10015838  mov     esi, dword ptr [0x102bc968]
1001583e  rol     ebp, 0x10
10015841  add     edx, dword ptr [0x102bc9b0]
10015847  mov     ax, word ptr [esi + ecx*2]
1001584b  mov     ecx, dword ptr [0x102bc9d8]
10015851  mov     esi, dword ptr [0x102bc9d8]
10015857  add     ecx, dword ptr [0x102bc958]
1001585d  shr     esi, 0x10
10015860  mov     dword ptr [0x102bc9d8], ecx
10015866  mov     ecx, dword ptr [0x10067a04]
1001586c  cmp     si, word ptr [ecx + 0x10]
10015870  jle     0x1001587d
10015872  mov     dword ptr [edi + 0x10], ebp
10015875  mov     word ptr [ecx + 0x10], si
10015879  mov     word ptr [ecx + 0x12], si
1001587d  mov     ecx, edx
1001587f  mov     esi, dword ptr [0x102bc968]
10015885  add     ebx, dword ptr [0x102bc9a8]
1001588b  and     ecx, dword ptr [0x1014e5a8]
10015891  and     ebx, dword ptr [0x1014e4e8]
10015897  xor     eax, 0
1001589a  add     ecx, ebx
1001589c  shr     ecx, 0x10
1001589f  add     edx, dword ptr [0x102bc9b0]
100158a5  rol     eax, 0x10
100158a8  mov     ax, word ptr [esi + ecx*2]
100158ac  mov     ecx, edx
100158ae  xor     eax, 0
100158b1  and     ecx, dword ptr [0x1014e5a8]
100158b7  mov     esi, eax
100158b9  mov     ebp, eax
100158bb  and     esi, 0xf800f800
100158c1  and     ebp, 0x7e007e0
100158c7  mov     dword ptr [0x1014e588], esi
100158cd  mov     dword ptr [0x1014e510], ebp
100158d3  add     ebx, dword ptr [0x102bc9a8]
100158d9  fild    qword ptr [0x1014e588]
100158df  mov     ebp, eax
100158e1  fmul    st(3)
100158e3  fild    qword ptr [0x1014e510]
100158e9  and     ebp, 0x1f001f
100158ef  and     ebx, dword ptr [0x1014e4e8]
100158f5  mov     dword ptr [0x1014e548], ebp
100158fb  fmul    st(3)
100158fd  fild    dword ptr [0x1014e548]
10015903  fmul    st(3)
10015905  fxch    st(2)
10015907  fadd    qword ptr [0x1014e5d0]
1001590d  fxch    st(1)
1001590f  fadd    qword ptr [0x1014e5d0]
10015915  fxch    st(2)
10015917  fadd    qword ptr [0x1014e5d0]
1001591d  fxch    st(1)
1001591f  fstp    qword ptr [0x1014e4b0]
10015925  fstp    qword ptr [0x1014e500]
1001592b  mov     eax, dword ptr [0x1014e4b0]
10015930  mov     ebp, dword ptr [0x1014e500]
10015936  fstp    qword ptr [0x1014e4b0]
1001593c  fxch    st(1)
1001593e  fadd    qword ptr [0x102bc948]
10015944  fxch    st(1)
10015946  fadd    qword ptr [0x102bc960]
1001594c  fxch    st(2)
1001594e  fadd    qword ptr [0x102bc940]
10015954  fxch    st(2)
10015956  and     eax, 0xf800f800
1001595b  and     ebp, 0x1f001f
10015961  mov     esi, dword ptr [0x1014e4b0]
10015967  or      ebp, eax
10015969  add     ecx, ebx
1001596b  and     esi, 0x7e007e0
10015971  shr     ecx, 0x10
10015974  or      ebp, esi
10015976  xor     eax, 0
10015979  mov     esi, dword ptr [0x102bc968]
1001597f  rol     ebp, 0x10
10015982  add     edx, dword ptr [0x102bc9b0]
10015988  mov     ax, word ptr [esi + ecx*2]
1001598c  mov     ecx, dword ptr [0x102bc9d8]
10015992  mov     esi, dword ptr [0x102bc9d8]
10015998  add     ecx, dword ptr [0x102bc958]
1001599e  shr     esi, 0x10
100159a1  mov     dword ptr [0x102bc9d8], ecx
100159a7  mov     ecx, dword ptr [0x10067a04]
100159ad  cmp     si, word ptr [ecx + 0x14]
100159b1  jle     0x100159be
100159b3  mov     dword ptr [edi + 0x14], ebp
100159b6  mov     word ptr [ecx + 0x14], si
100159ba  mov     word ptr [ecx + 0x16], si
100159be  mov     ecx, edx
100159c0  mov     esi, dword ptr [0x102bc968]
100159c6  add     ebx, dword ptr [0x102bc9a8]
100159cc  and     ecx, dword ptr [0x1014e5a8]
100159d2  and     ebx, dword ptr [0x1014e4e8]
100159d8  xor     eax, 0
100159db  add     ecx, ebx
100159dd  shr     ecx, 0x10
100159e0  add     edx, dword ptr [0x102bc9b0]
100159e6  rol     eax, 0x10
100159e9  mov     ax, word ptr [esi + ecx*2]
100159ed  mov     ecx, edx
100159ef  xor     eax, 0
100159f2  and     ecx, dword ptr [0x1014e5a8]
100159f8  mov     esi, eax
100159fa  mov     ebp, eax
100159fc  and     esi, 0xf800f800
10015a02  and     ebp, 0x7e007e0
10015a08  mov     dword ptr [0x1014e588], esi
10015a0e  mov     dword ptr [0x1014e510], ebp
10015a14  add     ebx, dword ptr [0x102bc9a8]
10015a1a  fild    qword ptr [0x1014e588]
10015a20  mov     ebp, eax
10015a22  fmul    st(3)
10015a24  fild    qword ptr [0x1014e510]
10015a2a  and     ebp, 0x1f001f
10015a30  and     ebx, dword ptr [0x1014e4e8]
10015a36  mov     dword ptr [0x1014e548], ebp
10015a3c  fmul    st(3)
10015a3e  fild    dword ptr [0x1014e548]
10015a44  fmul    st(3)
10015a46  fxch    st(2)
10015a48  fadd    qword ptr [0x1014e5d0]
10015a4e  fxch    st(1)
10015a50  fadd    qword ptr [0x1014e5d0]
10015a56  fxch    st(2)
10015a58  fadd    qword ptr [0x1014e5d0]
10015a5e  fxch    st(1)
10015a60  fstp    qword ptr [0x1014e4b0]
10015a66  fstp    qword ptr [0x1014e500]
10015a6c  mov     eax, dword ptr [0x1014e4b0]
10015a71  mov     ebp, dword ptr [0x1014e500]
10015a77  fstp    qword ptr [0x1014e4b0]
10015a7d  fxch    st(1)
10015a7f  fadd    qword ptr [0x102bc948]
10015a85  fxch    st(1)
10015a87  fadd    qword ptr [0x102bc960]
10015a8d  fxch    st(2)
10015a8f  fadd    qword ptr [0x102bc940]
10015a95  fxch    st(2)
10015a97  and     eax, 0xf800f800
10015a9c  and     ebp, 0x1f001f
10015aa2  mov     esi, dword ptr [0x1014e4b0]
10015aa8  or      ebp, eax
10015aaa  add     ecx, ebx
10015aac  and     esi, 0x7e007e0
10015ab2  shr     ecx, 0x10
10015ab5  or      ebp, esi
10015ab7  xor     eax, 0
10015aba  mov     esi, dword ptr [0x102bc968]
10015ac0  rol     ebp, 0x10
10015ac3  add     edx, dword ptr [0x102bc9b0]
10015ac9  mov     ax, word ptr [esi + ecx*2]
10015acd  mov     ecx, dword ptr [0x102bc9d8]
10015ad3  mov     esi, dword ptr [0x102bc9d8]
10015ad9  add     ecx, dword ptr [0x102bc958]
10015adf  shr     esi, 0x10
10015ae2  mov     dword ptr [0x102bc9d8], ecx
10015ae8  mov     ecx, dword ptr [0x10067a04]
10015aee  cmp     si, word ptr [ecx + 0x18]
10015af2  jle     0x10015aff
10015af4  mov     dword ptr [edi + 0x18], ebp
10015af7  mov     word ptr [ecx + 0x18], si
10015afb  mov     word ptr [ecx + 0x1a], si
10015aff  mov     ecx, edx
10015b01  mov     esi, dword ptr [0x102bc968]
10015b07  add     ebx, dword ptr [0x102bc9a8]
10015b0d  and     ecx, dword ptr [0x1014e5a8]
10015b13  and     ebx, dword ptr [0x1014e4e8]
10015b19  xor     eax, 0
10015b1c  add     ecx, ebx
10015b1e  shr     ecx, 0x10
10015b21  add     edx, dword ptr [0x102bc9b0]
10015b27  rol     eax, 0x10
10015b2a  mov     ax, word ptr [esi + ecx*2]
10015b2e  mov     ecx, edx
10015b30  xor     eax, 0
10015b33  and     ecx, dword ptr [0x1014e5a8]
10015b39  mov     esi, eax
10015b3b  mov     ebp, eax
10015b3d  and     esi, 0xf800f800
10015b43  and     ebp, 0x7e007e0
10015b49  mov     dword ptr [0x1014e588], esi
10015b4f  mov     dword ptr [0x1014e510], ebp
10015b55  add     ebx, dword ptr [0x102bc9a8]
10015b5b  fild    qword ptr [0x1014e588]
10015b61  mov     ebp, eax
10015b63  fmul    st(3)
10015b65  fild    qword ptr [0x1014e510]
10015b6b  and     ebp, 0x1f001f
10015b71  and     ebx, dword ptr [0x1014e4e8]
10015b77  mov     dword ptr [0x1014e548], ebp
10015b7d  fmul    st(3)
10015b7f  fild    dword ptr [0x1014e548]
10015b85  fmul    st(3)
10015b87  fxch    st(2)
10015b89  fadd    qword ptr [0x1014e5d0]
10015b8f  fxch    st(1)
10015b91  fadd    qword ptr [0x1014e5d0]
10015b97  fxch    st(2)
10015b99  fadd    qword ptr [0x1014e5d0]
10015b9f  fxch    st(1)
10015ba1  fstp    qword ptr [0x1014e4b0]
10015ba7  fstp    qword ptr [0x1014e500]
10015bad  mov     eax, dword ptr [0x1014e4b0]
10015bb2  mov     ebp, dword ptr [0x1014e500]
10015bb8  fstp    qword ptr [0x1014e4b0]
10015bbe  fadd    qword ptr [0x102bc960]
10015bc4  fistp   dword ptr [0x102bc988]
10015bca  fadd    qword ptr [0x102bc948]
10015bd0  fistp   dword ptr [0x102bc99c]
10015bd6  fadd    qword ptr [0x102bc940]
10015bdc  fistp   dword ptr [0x102bc9b8]
10015be2  and     eax, 0xf800f800
10015be7  and     ebp, 0x1f001f
10015bed  mov     esi, dword ptr [0x1014e4b0]
10015bf3  or      ebp, eax
10015bf5  fstp    dword ptr [0x1014e4b0]
10015bfb  fstp    dword ptr [0x1014e500]
10015c01  fstp    dword ptr [0x1014e4b0]
10015c07  and     esi, 0x7e007e0
10015c0d  fld     dword ptr [0x102bc9d0]
10015c13  fld     dword ptr [0x102bc9d4]
10015c19  or      ebp, esi
10015c1b  fld     dword ptr [0x102bc9c8]
10015c21  fld     dword ptr [0x102bc9cc]
10015c27  rol     ebp, 0x10
10015c2a  fld     dword ptr [0x102bc9c0]
10015c30  fld     dword ptr [0x102bc9c4]
10015c36  mov     ecx, dword ptr [0x102bc9d8]
10015c3c  mov     esi, dword ptr [0x102bc9d8]
10015c42  add     ecx, dword ptr [0x102bc958]
10015c48  shr     esi, 0x10
10015c4b  mov     dword ptr [0x102bc9d8], ecx
10015c51  mov     ecx, dword ptr [0x10067a04]
10015c57  cmp     si, word ptr [ecx + 0x1c]
10015c5b  jle     0x10015c68
10015c5d  mov     dword ptr [edi + 0x1c], ebp
10015c60  mov     word ptr [ecx + 0x1c], si
10015c64  mov     word ptr [ecx + 0x1e], si
10015c68  pop     ebp
10015c69  fld     st(0)
10015c6b  fmul    st(4)
10015c6d  fxch    st(1)
10015c6f  fmul    st(2)
10015c71  add     edi, 0x20
10015c74  add     dword ptr [0x10067a04], 0x20
10015c7b  dec     dword ptr [0x102bc994]
10015c81  jne     0x10015067
10015c87  mov     esi, dword ptr [0x102bc968]
10015c8d  cmp     dword ptr [0x102bc998], 0
10015c94  je      0x10015fc0
10015c9a  fstp    dword ptr [0x102bc9dc]
10015ca0  fld     st(4)
10015ca2  fmul    dword ptr [0x1014e5c4]
10015ca8  fld     st(5)
10015caa  fadd    qword ptr [0x102bc980]
10015cb0  fxch    st(1)
10015cb2  fadd    qword ptr [0x102bc980]
10015cb8  fxch    st(1)
10015cba  fstp    qword ptr [0x1014e4b0]
10015cc0  fstp    qword ptr [0x1014e500]
10015cc6  mov     ebx, dword ptr [0x1014e4b0]
10015ccc  mov     eax, dword ptr [0x1014e500]
10015cd1  fld     st(5)
10015cd3  fmul    dword ptr [0x1014e5b8]
10015cd9  add     ebx, dword ptr [0x1014e59c]
10015cdf  add     eax, dword ptr [0x1014e4ec]
10015ce5  mov     dword ptr [0x10067968], ebx
10015ceb  mov     dword ptr [0x102bc9a4], eax
10015cf0  fld     st(6)
10015cf2  fadd    qword ptr [0x102bc980]
10015cf8  fxch    st(1)
10015cfa  fadd    qword ptr [0x102bc980]
10015d00  fxch    st(1)
10015d02  fstp    qword ptr [0x1014e4b0]
10015d08  fstp    qword ptr [0x1014e500]
10015d0e  mov     ebx, dword ptr [0x1014e4b0]
10015d14  mov     eax, dword ptr [0x1014e500]
10015d19  fld     dword ptr [0x102bc9dc]
10015d1f  add     ebx, dword ptr [0x1014e4a8]
10015d25  add     eax, dword ptr [0x1014e560]
10015d2b  mov     dword ptr [0x1006796c], ebx
10015d31  mov     dword ptr [0x102bc9bc], eax
10015d36  dec     dword ptr [0x102bc998]
10015d3c  je      0x10015dfc
10015d42  fstp    dword ptr [0x102bc9dc]
10015d48  fstp    dword ptr [0x102bc9dc]
10015d4e  fstp    dword ptr [0x102bc9dc]
10015d54  fstp    dword ptr [0x102bc9dc]
10015d5a  fstp    dword ptr [0x102bc9dc]
10015d60  fild    dword ptr [ebp + 0x10]
10015d63  fild    dword ptr [ebp + 0xc]
10015d66  fld     dword ptr [0x1014e534]
10015d6c  fld     dword ptr [0x1014e530]
10015d72  fmul    st(2)
10015d74  fld     dword ptr [0x1014e590]
10015d7a  fld     dword ptr [0x1014e598]
10015d80  fxch    st(3)
10015d82  fmul    st(5)
10015d84  fxch    st(2)
10015d86  fadd    dword ptr [0x1014e584]
10015d8c  fxch    st(3)
10015d8e  fmul    st(4)
10015d90  fxch    st(2)
10015d92  faddp   st(3)
10015d94  fmul    st(4)
10015d96  fxch    st(1)
10015d98  fadd    dword ptr [0x1014e570]
10015d9e  fld     dword ptr [0x1014e53c]
10015da4  fmulp   st(4)
10015da6  faddp   st(1)
10015da8  fld     dword ptr [0x1014e540]
10015dae  fmulp   st(4)
10015db0  fxch    st(2)
10015db2  fadd    dword ptr [0x1014e518]
10015db8  faddp   st(3)
10015dba  fld1    
10015dbc  fdiv    st(3)
10015dbe  fld     st(0)
10015dc0  fmul    st(3)
10015dc2  fxch    st(1)
10015dc4  fmul    st(2)
10015dc6  fsubr   st(5), st(0)
10015dc8  fxch    st(1)
10015dca  fsubr   st(6), st(0)
10015dcc  fxch    st(6)
10015dce  fidiv   dword ptr [0x102bc998]
10015dd4  fadd    qword ptr [0x102bc980]
10015dda  fxch    st(5)
10015ddc  fidiv   dword ptr [0x102bc998]
10015de2  fadd    qword ptr [0x102bc980]
10015de8  fxch    st(5)
10015dea  fstp    qword ptr [0x102bc9b0]
10015df0  fxch    st(4)
10015df2  fstp    qword ptr [0x102bc9a8]
10015df8  fld     st(1)
10015dfa  fld     st(2)
10015dfc  mov     ebx, dword ptr [0x102bc9a4]
10015e02  cmp     ebx, dword ptr [0x1014e4bc]
10015e08  jle     0x10015e18
10015e0a  mov     ecx, dword ptr [0x1014e4bc]
10015e10  mov     dword ptr [0x102bc9a4], ecx
10015e16  jmp     0x10015e27
10015e18  cmp     ebx, 0
10015e1b  jge     0x10015e27
10015e1d  mov     dword ptr [0x102bc9a4], 0
10015e27  mov     eax, dword ptr [0x102bc9bc]
10015e2c  cmp     eax, dword ptr [0x1014e4c0]
10015e32  jle     0x10015e42
10015e34  mov     ecx, dword ptr [0x1014e4c0]
10015e3a  mov     dword ptr [0x102bc9bc], ecx
10015e40  jmp     0x10015e51
10015e42  cmp     eax, 0
10015e45  jge     0x10015e51
10015e47  mov     dword ptr [0x102bc9bc], 0
10015e51  fstp    dword ptr [0x102bc9c4]
10015e57  fstp    dword ptr [0x102bc9c0]
10015e5d  fstp    dword ptr [0x102bc9cc]
10015e63  fstp    dword ptr [0x102bc9c8]
10015e69  fstp    dword ptr [0x102bc9d4]
10015e6f  fstp    dword ptr [0x102bc9d0]
10015e75  mov     ebx, dword ptr [0x10067968]
10015e7b  mov     edx, dword ptr [0x1006796c]
10015e81  fild    dword ptr [0x102bc9b8]
10015e87  fild    dword ptr [0x102bc99c]
10015e8d  fild    dword ptr [0x102bc988]
10015e93  mov     ecx, dword ptr [0x1014e5b4]
10015e99  add     edx, dword ptr [0x1014e550]
10015e9f  add     ebx, dword ptr [0x1014e4dc]
10015ea5  mov     eax, dword ptr [0x102bc9b0]
10015eaa  shl     eax, cl
10015eac  mov     esi, dword ptr [0x102bc968]
10015eb2  shl     edx, cl
10015eb4  mov     dword ptr [0x102bc9b0], eax
10015eb9  mov     eax, dword ptr [0x102bc958]
10015ebe  mov     ecx, dword ptr [0x102bc9d8]
10015ec4  sar     eax, 1
10015ec6  push    ebp
10015ec7  mov     dword ptr [0x102bc958], eax
10015ecc  mov     eax, edx
10015ece  and     ebx, dword ptr [0x1014e4e8]
10015ed4  and     eax, dword ptr [0x1014e5a8]
10015eda  add     eax, ebx
10015edc  add     ebx, dword ptr [0x102bc9a8]
10015ee2  shr     eax, 0x10
10015ee5  add     edi, 2
10015ee8  mov     ax, word ptr [esi + eax*2]
10015eec  add     edx, dword ptr [0x102bc9b0]
10015ef2  xor     eax, 0
10015ef5  mov     esi, eax
10015ef7  mov     ebp, eax
10015ef9  and     esi, 0xf800f800
10015eff  and     ebp, 0x7e007e0
10015f05  mov     dword ptr [0x1014e588], esi
10015f0b  mov     dword ptr [0x1014e510], ebp
10015f11  fild    qword ptr [0x1014e588]
10015f17  mov     ebp, eax
10015f19  fmul    st(3)
10015f1b  fild    qword ptr [0x1014e510]
10015f21  and     ebp, 0x1f001f
10015f27  mov     dword ptr [0x1014e548], ebp
10015f2d  fmul    st(3)
10015f2f  fild    dword ptr [0x1014e548]
10015f35  fmul    st(3)
10015f37  fxch    st(2)
10015f39  fadd    qword ptr [0x1014e5d0]
10015f3f  fxch    st(1)
10015f41  fadd    qword ptr [0x1014e5d0]
10015f47  fxch    st(2)
10015f49  fadd    qword ptr [0x1014e5d0]
10015f4f  fxch    st(1)
10015f51  fstp    qword ptr [0x1014e4b0]
10015f57  fstp    qword ptr [0x1014e500]
10015f5d  mov     eax, dword ptr [0x1014e4b0]
10015f62  mov     ebp, dword ptr [0x1014e500]
10015f68  fstp    qword ptr [0x1014e4b0]
10015f6e  and     eax, 0xf800f800
10015f73  and     ebp, 0x1f001f
10015f79  mov     esi, dword ptr [0x1014e4b0]
10015f7f  or      ebp, eax
10015f81  and     esi, 0x7e007e0
10015f87  mov     eax, ecx
10015f89  or      ebp, esi
10015f8b  shr     eax, 0x10
10015f8e  mov     esi, dword ptr [0x10067a04]
10015f94  cmp     ax, word ptr [esi]
10015f97  jle     0x10015fa0
10015f99  mov     word ptr [edi - 2], bp
10015f9d  mov     word ptr [esi], ax
10015fa0  add     ecx, dword ptr [0x102bc958]
10015fa6  mov     esi, dword ptr [0x102bc968]
10015fac  add     dword ptr [0x10067a04], 2
10015fb3  dec     dword ptr [0x102bc998]
10015fb9  jge     0x10015ecc
10015fbf  pop     ebp
10015fc0  ffree   st(0)
10015fc2  ffree   st(1)
10015fc4  ffree   st(2)
10015fc6  ffree   st(3)
10015fc8  ffree   st(4)
10015fca  ffree   st(5)
10015fcc  ffree   st(6)
10015fce  pop     edi
10015fcf  pop     esi
10015fd0  pop     ecx
10015fd1  pop     ebx
10015fd2  pop     edi
10015fd3  pop     esi
10015fd4  pop     ebx
10015fd5  pop     ebp
10015fd6  ret     

; ---- sub_10015fe0  0x10015fe0, 4280 bytes
10015fe0  push    ebp
10015fe1  mov     ebp, esp
10015fe3  mov     eax, dword ptr [ebp + 0x14]
10015fe6  mov     ecx, dword ptr [ebp + 0x18]
10015fe9  mov     edx, dword ptr [ebp + 0x1c]
10015fec  mov     dword ptr [0x102bc9b8], eax
10015ff1  mov     eax, dword ptr [0x1014e54c]
10015ff6  push    ebx
10015ff7  push    esi
10015ff8  push    edi
10015ff9  mov     dword ptr [0x102bc99c], ecx
10015fff  mov     dword ptr [0x102bc988], edx
10016005  mov     dword ptr [0x1014e5d8], eax
1001600a  push    ebx
1001600b  push    ecx
1001600c  push    esi
1001600d  push    edi
1001600e  mov     eax, dword ptr [ebp + 8]
10016011  mov     ecx, dword ptr [ebp + 0xc]
10016014  sub     ecx, eax
10016016  jle     0x1001708f
1001601c  mov     edi, dword ptr [0x1014e508]
10016022  mov     dword ptr [0x102bc968], edi
10016028  fild    dword ptr [ebp + 0x10]
1001602b  mov     dword ptr [0x1014e4fc], ecx
10016031  fild    dword ptr [ebp + 8]
10016034  fild    dword ptr [0x1014e4fc]
1001603a  fld1    
1001603c  fdivrp  st(1)
1001603e  mov     esi, dword ptr [ebp + 8]
10016041  mov     edi, dword ptr [0x1014e5d8]
10016047  shl     esi, 1
10016049  mov     eax, ecx
1001604b  add     edi, esi
1001604d  add     dword ptr [0x10067a04], esi
10016053  mov     eax, ecx
10016055  shr     ecx, 4
10016058  and     eax, 0xf
1001605b  jne     0x10016063
1001605d  dec     ecx
1001605e  mov     eax, 0x10
10016063  mov     dword ptr [0x102bc994], ecx
10016069  mov     dword ptr [0x102bc998], eax
1001606e  fild    dword ptr [ebp + 0x20]
10016071  fisub   dword ptr [ebp + 0x14]
10016074  fild    dword ptr [ebp + 0x24]
10016077  fisub   dword ptr [ebp + 0x18]
1001607a  fild    dword ptr [ebp + 0x28]
1001607d  fisub   dword ptr [ebp + 0x1c]
10016080  fxch    st(2)
10016082  fmul    st(3)
10016084  fxch    st(1)
10016086  fmul    st(3)
10016088  fxch    st(2)
1001608a  fmul    st(3)
1001608c  frndint 
1001608e  fstp    qword ptr [0x102bc960]
10016094  frndint 
10016096  fstp    qword ptr [0x102bc940]
1001609c  frndint 
1001609e  fstp    qword ptr [0x102bc948]
100160a4  fstp    qword ptr [0x102bc9c4]
100160aa  fld     dword ptr [0x1014e534]
100160b0  fld     dword ptr [0x1014e530]
100160b6  fmul    st(2)
100160b8  fld     dword ptr [0x1014e590]
100160be  fld     dword ptr [0x1014e598]
100160c4  fxch    st(3)
100160c6  fmul    st(5)
100160c8  fxch    st(2)
100160ca  fadd    dword ptr [0x1014e584]
100160d0  fxch    st(3)
100160d2  fmul    st(4)
100160d4  fxch    st(2)
100160d6  faddp   st(3)
100160d8  fmul    st(4)
100160da  fxch    st(1)
100160dc  fadd    dword ptr [0x1014e570]
100160e2  fld     dword ptr [0x1014e53c]
100160e8  fld     dword ptr [0x1014e53c]
100160ee  fmul    dword ptr [0x1002e15c]
100160f4  fmul    dword ptr [0x1002a224]
100160fa  fistp   dword ptr [0x102bc958]
10016100  fmulp   st(4)
10016102  faddp   st(1)
10016104  fld     dword ptr [0x1014e540]
1001610a  fmulp   st(4)
1001610c  fxch    st(2)
1001610e  fadd    dword ptr [0x1014e518]
10016114  faddp   st(3)
10016116  fld1    
10016118  fdiv    st(3)
1001611a  fld     st(0)
1001611c  fmul    st(3)
1001611e  fxch    st(4)
10016120  fld     st(0)
10016122  fmul    dword ptr [0x1002e15c]
10016128  fistp   dword ptr [0x102bc9d8]
1001612e  fadd    dword ptr [0x1014e4a4]
10016134  fxch    st(1)
10016136  fmul    st(2)
10016138  fxch    st(3)
1001613a  fadd    dword ptr [0x1014e578]
10016140  fxch    st(2)
10016142  fadd    dword ptr [0x1014e4cc]
10016148  fld1    
1001614a  fdiv    st(2)
1001614c  fld     st(0)
1001614e  fmul    st(4)
10016150  fxch    st(1)
10016152  fmul    st(2)
10016154  test    ecx, ecx
10016156  je      0x10016d4d
1001615c  fstp    dword ptr [0x102bc9dc]
10016162  fld     st(4)
10016164  fmul    dword ptr [0x1014e5c4]
1001616a  fld     st(5)
1001616c  fadd    qword ptr [0x102bc980]
10016172  fxch    st(1)
10016174  fadd    qword ptr [0x102bc980]
1001617a  fxch    st(1)
1001617c  fstp    qword ptr [0x1014e4b0]
10016182  fstp    qword ptr [0x1014e500]
10016188  mov     ebx, dword ptr [0x1014e4b0]
1001618e  mov     eax, dword ptr [0x1014e500]
10016193  fld     st(5)
10016195  fmul    dword ptr [0x1014e5b8]
1001619b  add     ebx, dword ptr [0x1014e59c]
100161a1  add     eax, dword ptr [0x1014e4ec]
100161a7  mov     dword ptr [0x10067968], ebx
100161ad  mov     dword ptr [0x102bc9a4], eax
100161b2  fld     st(6)
100161b4  fadd    qword ptr [0x102bc980]
100161ba  fxch    st(1)
100161bc  fadd    qword ptr [0x102bc980]
100161c2  fxch    st(1)
100161c4  fstp    qword ptr [0x1014e4b0]
100161ca  fstp    qword ptr [0x1014e500]
100161d0  fsubr   st(5), st(0)
100161d2  mov     ebx, dword ptr [0x1014e4b0]
100161d8  mov     eax, dword ptr [0x1014e500]
100161dd  fld     dword ptr [0x102bc9dc]
100161e3  add     ebx, dword ptr [0x1014e4a8]
100161e9  add     eax, dword ptr [0x1014e560]
100161ef  mov     dword ptr [0x1006796c], ebx
100161f5  mov     dword ptr [0x102bc9bc], eax
100161fa  fsubr   st(5), st(0)
100161fc  fxch    st(6)
100161fe  fadd    qword ptr [0x102bc950]
10016204  fxch    st(5)
10016206  fadd    qword ptr [0x102bc950]
1001620c  fxch    st(5)
1001620e  fstp    qword ptr [0x102bc9b0]
10016214  fxch    st(5)
10016216  fxch    st(4)
10016218  fstp    qword ptr [0x102bc9a8]
1001621e  fadd    dword ptr [0x1014e4cc]
10016224  fxch    st(1)
10016226  fadd    dword ptr [0x1014e4a4]
1001622c  fxch    st(2)
1001622e  fadd    dword ptr [0x1014e578]
10016234  fxch    st(2)
10016236  fxch    st(1)
10016238  fld1    
1001623a  fdiv    st(2)
1001623c  mov     ebx, dword ptr [0x102bc9a4]
10016242  cmp     ebx, dword ptr [0x1014e4bc]
10016248  jle     0x10016258
1001624a  mov     ecx, dword ptr [0x1014e4bc]
10016250  mov     dword ptr [0x102bc9a4], ecx
10016256  jmp     0x10016267
10016258  cmp     ebx, 0
1001625b  jge     0x10016267
1001625d  mov     dword ptr [0x102bc9a4], 0
10016267  mov     eax, dword ptr [0x102bc9bc]
1001626c  cmp     eax, dword ptr [0x1014e4c0]
10016272  jle     0x10016282
10016274  mov     ecx, dword ptr [0x1014e4c0]
1001627a  mov     dword ptr [0x102bc9bc], ecx
10016280  jmp     0x10016291
10016282  cmp     eax, 0
10016285  jge     0x10016291
10016287  mov     dword ptr [0x102bc9bc], 0
10016291  fstp    dword ptr [0x102bc9c4]
10016297  fstp    dword ptr [0x102bc9c0]
1001629d  fstp    dword ptr [0x102bc9cc]
100162a3  fstp    dword ptr [0x102bc9c8]
100162a9  fstp    dword ptr [0x102bc9d4]
100162af  fstp    dword ptr [0x102bc9d0]
100162b5  fild    dword ptr [0x102bc9b8]
100162bb  fild    dword ptr [0x102bc99c]
100162c1  fild    dword ptr [0x102bc988]
100162c7  mov     ebx, dword ptr [0x10067968]
100162cd  mov     eax, dword ptr [0x1006796c]
100162d2  add     ebx, dword ptr [0x1014e4dc]
100162d8  add     eax, dword ptr [0x1014e550]
100162de  mov     ecx, dword ptr [0x1014e5b4]
100162e4  mov     dword ptr [0x1014e4b0], ebx
100162ea  shl     eax, cl
100162ec  push    ebp
100162ed  mov     dword ptr [0x1014e500], eax
100162f2  mov     ebp, dword ptr [0x102bc9b0]
100162f8  and     eax, dword ptr [0x1014e5a8]
100162fe  and     ebx, dword ptr [0x1014e4e8]
10016304  shl     ebp, cl
10016306  add     eax, ebx
10016308  mov     edx, dword ptr [0x1014e500]
1001630e  mov     esi, dword ptr [0x102bc968]
10016314  shr     eax, 0x10
10016317  mov     dword ptr [0x102bc9b0], ebp
1001631d  mov     ebx, dword ptr [0x1014e4b0]
10016323  mov     ax, word ptr [esi + eax*2]
10016327  add     edx, dword ptr [0x102bc9b0]
1001632d  xor     eax, 0
10016330  mov     ecx, edx
10016332  add     ebx, dword ptr [0x102bc9a8]
10016338  and     ecx, dword ptr [0x1014e5a8]
1001633e  rol     eax, 0x10
10016341  and     ebx, dword ptr [0x1014e4e8]
10016347  xor     eax, 0
1001634a  add     ecx, ebx
1001634c  add     edx, dword ptr [0x102bc9b0]
10016352  mov     esi, dword ptr [0x102bc968]
10016358  shr     ecx, 0x10
1001635b  add     ebx, dword ptr [0x102bc9a8]
10016361  mov     ax, word ptr [esi + ecx*2]
10016365  mov     ecx, edx
10016367  xor     eax, 0
1001636a  and     ecx, dword ptr [0x1014e5a8]
10016370  mov     esi, eax
10016372  mov     ebp, eax
10016374  and     esi, 0xf800f800
1001637a  and     ebp, 0x7e007e0
10016380  mov     dword ptr [0x1014e588], esi
10016386  mov     dword ptr [0x1014e510], ebp
1001638c  fild    qword ptr [0x1014e588]
10016392  mov     ebp, eax
10016394  fmul    st(3)
10016396  fild    qword ptr [0x1014e510]
1001639c  and     ebp, 0x1f001f
100163a2  and     ebx, dword ptr [0x1014e4e8]
100163a8  mov     dword ptr [0x1014e548], ebp
100163ae  fmul    st(3)
100163b0  fild    dword ptr [0x1014e548]
100163b6  fmul    st(3)
100163b8  fxch    st(2)
100163ba  fadd    qword ptr [0x1014e5d0]
100163c0  fxch    st(1)
100163c2  fadd    qword ptr [0x1014e5d0]
100163c8  fxch    st(2)
100163ca  fadd    qword ptr [0x1014e5d0]
100163d0  fxch    st(1)
100163d2  fstp    qword ptr [0x1014e4b0]
100163d8  fstp    qword ptr [0x1014e500]
100163de  mov     eax, dword ptr [0x1014e4b0]
100163e3  mov     ebp, dword ptr [0x1014e500]
100163e9  fstp    qword ptr [0x1014e4b0]
100163ef  fxch    st(1)
100163f1  fadd    qword ptr [0x102bc948]
100163f7  fxch    st(1)
100163f9  fadd    qword ptr [0x102bc960]
100163ff  fxch    st(2)
10016401  fadd    qword ptr [0x102bc940]
10016407  fxch    st(2)
10016409  and     eax, 0xf800f800
1001640e  and     ebp, 0x1f001f
10016414  mov     esi, dword ptr [0x1014e4b0]
1001641a  or      ebp, eax
1001641c  add     ecx, ebx
1001641e  and     esi, 0x7e007e0
10016424  shr     ecx, 0x10
10016427  or      ebp, esi
10016429  xor     eax, 0
1001642c  mov     esi, dword ptr [0x102bc968]
10016432  rol     ebp, 0x10
10016435  add     edx, dword ptr [0x102bc9b0]
1001643b  mov     ax, word ptr [esi + ecx*2]
1001643f  mov     ecx, dword ptr [0x102bc9d8]
10016445  mov     esi, dword ptr [0x102bc9d8]
1001644b  add     ecx, dword ptr [0x102bc958]
10016451  shr     esi, 0x10
10016454  mov     dword ptr [0x102bc9d8], ecx
1001645a  mov     ecx, dword ptr [0x10067a04]
10016460  mov     dword ptr [edi], ebp
10016462  mov     word ptr [ecx], si
10016465  mov     word ptr [ecx + 2], si
10016469  mov     ecx, edx
1001646b  mov     esi, dword ptr [0x102bc968]
10016471  add     ebx, dword ptr [0x102bc9a8]
10016477  and     ecx, dword ptr [0x1014e5a8]
1001647d  and     ebx, dword ptr [0x1014e4e8]
10016483  xor     eax, 0
10016486  add     ecx, ebx
10016488  rol     eax, 0x10
1001648b  add     edx, dword ptr [0x102bc9b0]
10016491  shr     ecx, 0x10
10016494  add     ebx, dword ptr [0x102bc9a8]
1001649a  mov     ax, word ptr [esi + ecx*2]
1001649e  mov     ecx, edx
100164a0  xor     eax, 0
100164a3  and     ecx, dword ptr [0x1014e5a8]
100164a9  mov     esi, eax
100164ab  mov     ebp, eax
100164ad  and     esi, 0xf800f800
100164b3  and     ebp, 0x7e007e0
100164b9  mov     dword ptr [0x1014e588], esi
100164bf  mov     dword ptr [0x1014e510], ebp
100164c5  fild    qword ptr [0x1014e588]
100164cb  mov     ebp, eax
100164cd  fmul    st(3)
100164cf  fild    qword ptr [0x1014e510]
100164d5  and     ebp, 0x1f001f
100164db  and     ebx, dword ptr [0x1014e4e8]
100164e1  mov     dword ptr [0x1014e548], ebp
100164e7  fmul    st(3)
100164e9  fild    dword ptr [0x1014e548]
100164ef  fmul    st(3)
100164f1  fxch    st(2)
100164f3  fadd    qword ptr [0x1014e5d0]
100164f9  fxch    st(1)
100164fb  fadd    qword ptr [0x1014e5d0]
10016501  fxch    st(2)
10016503  fadd    qword ptr [0x1014e5d0]
10016509  fxch    st(1)
1001650b  fstp    qword ptr [0x1014e4b0]
10016511  fstp    qword ptr [0x1014e500]
10016517  mov     eax, dword ptr [0x1014e4b0]
1001651c  mov     ebp, dword ptr [0x1014e500]
10016522  fstp    qword ptr [0x1014e4b0]
10016528  fxch    st(1)
1001652a  fadd    qword ptr [0x102bc948]
10016530  fxch    st(1)
10016532  fadd    qword ptr [0x102bc960]
10016538  fxch    st(2)
1001653a  fadd    qword ptr [0x102bc940]
10016540  fxch    st(2)
10016542  and     eax, 0xf800f800
10016547  and     ebp, 0x1f001f
1001654d  mov     esi, dword ptr [0x1014e4b0]
10016553  or      ebp, eax
10016555  add     ecx, ebx
10016557  and     esi, 0x7e007e0
1001655d  shr     ecx, 0x10
10016560  or      ebp, esi
10016562  xor     eax, 0
10016565  mov     esi, dword ptr [0x102bc968]
1001656b  rol     ebp, 0x10
1001656e  add     edx, dword ptr [0x102bc9b0]
10016574  mov     ax, word ptr [esi + ecx*2]
10016578  mov     ecx, dword ptr [0x102bc9d8]
1001657e  mov     esi, dword ptr [0x102bc9d8]
10016584  add     ecx, dword ptr [0x102bc958]
1001658a  shr     esi, 0x10
1001658d  mov     dword ptr [0x102bc9d8], ecx
10016593  mov     ecx, dword ptr [0x10067a04]
10016599  mov     dword ptr [edi + 4], ebp
1001659c  mov     word ptr [ecx + 4], si
100165a0  mov     word ptr [ecx + 6], si
100165a4  mov     ecx, edx
100165a6  mov     esi, dword ptr [0x102bc968]
100165ac  add     ebx, dword ptr [0x102bc9a8]
100165b2  and     ecx, dword ptr [0x1014e5a8]
100165b8  and     ebx, dword ptr [0x1014e4e8]
100165be  xor     eax, 0
100165c1  add     ecx, ebx
100165c3  rol     eax, 0x10
100165c6  add     edx, dword ptr [0x102bc9b0]
100165cc  shr     ecx, 0x10
100165cf  add     ebx, dword ptr [0x102bc9a8]
100165d5  mov     ax, word ptr [esi + ecx*2]
100165d9  mov     ecx, edx
100165db  xor     eax, 0
100165de  and     ecx, dword ptr [0x1014e5a8]
100165e4  mov     esi, eax
100165e6  mov     ebp, eax
100165e8  and     esi, 0xf800f800
100165ee  and     ebp, 0x7e007e0
100165f4  mov     dword ptr [0x1014e588], esi
100165fa  mov     dword ptr [0x1014e510], ebp
10016600  fild    qword ptr [0x1014e588]
10016606  mov     ebp, eax
10016608  fmul    st(3)
1001660a  fild    qword ptr [0x1014e510]
10016610  and     ebp, 0x1f001f
10016616  and     ebx, dword ptr [0x1014e4e8]
1001661c  mov     dword ptr [0x1014e548], ebp
10016622  fmul    st(3)
10016624  fild    dword ptr [0x1014e548]
1001662a  fmul    st(3)
1001662c  fxch    st(2)
1001662e  fadd    qword ptr [0x1014e5d0]
10016634  fxch    st(1)
10016636  fadd    qword ptr [0x1014e5d0]
1001663c  fxch    st(2)
1001663e  fadd    qword ptr [0x1014e5d0]
10016644  fxch    st(1)
10016646  fstp    qword ptr [0x1014e4b0]
1001664c  fstp    qword ptr [0x1014e500]
10016652  mov     eax, dword ptr [0x1014e4b0]
10016657  mov     ebp, dword ptr [0x1014e500]
1001665d  fstp    qword ptr [0x1014e4b0]
10016663  fxch    st(1)
10016665  fadd    qword ptr [0x102bc948]
1001666b  fxch    st(1)
1001666d  fadd    qword ptr [0x102bc960]
10016673  fxch    st(2)
10016675  fadd    qword ptr [0x102bc940]
1001667b  fxch    st(2)
1001667d  and     eax, 0xf800f800
10016682  and     ebp, 0x1f001f
10016688  mov     esi, dword ptr [0x1014e4b0]
1001668e  or      ebp, eax
10016690  add     ecx, ebx
10016692  and     esi, 0x7e007e0
10016698  shr     ecx, 0x10
1001669b  or      ebp, esi
1001669d  xor     eax, 0
100166a0  mov     esi, dword ptr [0x102bc968]
100166a6  rol     ebp, 0x10
100166a9  add     edx, dword ptr [0x102bc9b0]
100166af  mov     ax, word ptr [esi + ecx*2]
100166b3  mov     ecx, dword ptr [0x102bc9d8]
100166b9  mov     esi, dword ptr [0x102bc9d8]
100166bf  add     ecx, dword ptr [0x102bc958]
100166c5  shr     esi, 0x10
100166c8  mov     dword ptr [0x102bc9d8], ecx
100166ce  mov     ecx, dword ptr [0x10067a04]
100166d4  mov     dword ptr [edi + 8], ebp
100166d7  mov     word ptr [ecx + 8], si
100166db  mov     word ptr [ecx + 0xa], si
100166df  mov     ecx, edx
100166e1  mov     esi, dword ptr [0x102bc968]
100166e7  add     ebx, dword ptr [0x102bc9a8]
100166ed  and     ecx, dword ptr [0x1014e5a8]
100166f3  and     ebx, dword ptr [0x1014e4e8]
100166f9  xor     eax, 0
100166fc  add     ecx, ebx
100166fe  shr     ecx, 0x10
10016701  add     edx, dword ptr [0x102bc9b0]
10016707  rol     eax, 0x10
1001670a  mov     ax, word ptr [esi + ecx*2]
1001670e  mov     ecx, edx
10016710  xor     eax, 0
10016713  and     ecx, dword ptr [0x1014e5a8]
10016719  mov     esi, eax
1001671b  mov     ebp, eax
1001671d  and     esi, 0xf800f800
10016723  and     ebp, 0x7e007e0
10016729  mov     dword ptr [0x1014e588], esi
1001672f  mov     dword ptr [0x1014e510], ebp
10016735  add     ebx, dword ptr [0x102bc9a8]
1001673b  fild    qword ptr [0x1014e588]
10016741  mov     ebp, eax
10016743  fmul    st(3)
10016745  fild    qword ptr [0x1014e510]
1001674b  and     ebp, 0x1f001f
10016751  and     ebx, dword ptr [0x1014e4e8]
10016757  mov     dword ptr [0x1014e548], ebp
1001675d  fmul    st(3)
1001675f  fild    dword ptr [0x1014e548]
10016765  fmul    st(3)
10016767  fxch    st(2)
10016769  fadd    qword ptr [0x1014e5d0]
1001676f  fxch    st(1)
10016771  fadd    qword ptr [0x1014e5d0]
10016777  fxch    st(2)
10016779  fadd    qword ptr [0x1014e5d0]
1001677f  fxch    st(1)
10016781  fstp    qword ptr [0x1014e4b0]
10016787  fstp    qword ptr [0x1014e500]
1001678d  mov     eax, dword ptr [0x1014e4b0]
10016792  mov     ebp, dword ptr [0x1014e500]
10016798  fstp    qword ptr [0x1014e4b0]
1001679e  fxch    st(1)
100167a0  fadd    qword ptr [0x102bc948]
100167a6  fxch    st(1)
100167a8  fadd    qword ptr [0x102bc960]
100167ae  fxch    st(2)
100167b0  fadd    qword ptr [0x102bc940]
100167b6  fxch    st(2)
100167b8  and     eax, 0xf800f800
100167bd  and     ebp, 0x1f001f
100167c3  mov     esi, dword ptr [0x1014e4b0]
100167c9  or      ebp, eax
100167cb  add     ecx, ebx
100167cd  and     esi, 0x7e007e0
100167d3  shr     ecx, 0x10
100167d6  or      ebp, esi
100167d8  xor     eax, 0
100167db  mov     esi, dword ptr [0x102bc968]
100167e1  rol     ebp, 0x10
100167e4  add     edx, dword ptr [0x102bc9b0]
100167ea  mov     ax, word ptr [esi + ecx*2]
100167ee  mov     ecx, dword ptr [0x102bc9d8]
100167f4  mov     esi, dword ptr [0x102bc9d8]
100167fa  add     ecx, dword ptr [0x102bc958]
10016800  shr     esi, 0x10
10016803  mov     dword ptr [0x102bc9d8], ecx
10016809  mov     ecx, dword ptr [0x10067a04]
1001680f  mov     dword ptr [edi + 0xc], ebp
10016812  mov     word ptr [ecx + 0xc], si
10016816  mov     word ptr [ecx + 0xe], si
1001681a  mov     ecx, edx
1001681c  mov     esi, dword ptr [0x102bc968]
10016822  add     ebx, dword ptr [0x102bc9a8]
10016828  and     ecx, dword ptr [0x1014e5a8]
1001682e  and     ebx, dword ptr [0x1014e4e8]
10016834  xor     eax, 0
10016837  add     ecx, ebx
10016839  shr     ecx, 0x10
1001683c  add     edx, dword ptr [0x102bc9b0]
10016842  rol     eax, 0x10
10016845  mov     ax, word ptr [esi + ecx*2]
10016849  mov     ecx, edx
1001684b  xor     eax, 0
1001684e  and     ecx, dword ptr [0x1014e5a8]
10016854  mov     esi, eax
10016856  mov     ebp, eax
10016858  and     esi, 0xf800f800
1001685e  and     ebp, 0x7e007e0
10016864  mov     dword ptr [0x1014e588], esi
1001686a  mov     dword ptr [0x1014e510], ebp
10016870  add     ebx, dword ptr [0x102bc9a8]
10016876  fild    qword ptr [0x1014e588]
1001687c  mov     ebp, eax
1001687e  fmul    st(3)
10016880  fild    qword ptr [0x1014e510]
10016886  and     ebp, 0x1f001f
1001688c  and     ebx, dword ptr [0x1014e4e8]
10016892  mov     dword ptr [0x1014e548], ebp
10016898  fmul    st(3)
1001689a  fild    dword ptr [0x1014e548]
100168a0  fmul    st(3)
100168a2  fxch    st(2)
100168a4  fadd    qword ptr [0x1014e5d0]
100168aa  fxch    st(1)
100168ac  fadd    qword ptr [0x1014e5d0]
100168b2  fxch    st(2)
100168b4  fadd    qword ptr [0x1014e5d0]
100168ba  fxch    st(1)
100168bc  fstp    qword ptr [0x1014e4b0]
100168c2  fstp    qword ptr [0x1014e500]
100168c8  mov     eax, dword ptr [0x1014e4b0]
100168cd  mov     ebp, dword ptr [0x1014e500]
100168d3  fstp    qword ptr [0x1014e4b0]
100168d9  fxch    st(1)
100168db  fadd    qword ptr [0x102bc948]
100168e1  fxch    st(1)
100168e3  fadd    qword ptr [0x102bc960]
100168e9  fxch    st(2)
100168eb  fadd    qword ptr [0x102bc940]
100168f1  fxch    st(2)
100168f3  and     eax, 0xf800f800
100168f8  and     ebp, 0x1f001f
100168fe  mov     esi, dword ptr [0x1014e4b0]
10016904  or      ebp, eax
10016906  add     ecx, ebx
10016908  and     esi, 0x7e007e0
1001690e  shr     ecx, 0x10
10016911  or      ebp, esi
10016913  xor     eax, 0
10016916  mov     esi, dword ptr [0x102bc968]
1001691c  rol     ebp, 0x10
1001691f  add     edx, dword ptr [0x102bc9b0]
10016925  mov     ax, word ptr [esi + ecx*2]
10016929  mov     ecx, dword ptr [0x102bc9d8]
1001692f  mov     esi, dword ptr [0x102bc9d8]
10016935  add     ecx, dword ptr [0x102bc958]
1001693b  shr     esi, 0x10
1001693e  mov     dword ptr [0x102bc9d8], ecx
10016944  mov     ecx, dword ptr [0x10067a04]
1001694a  mov     dword ptr [edi + 0x10], ebp
1001694d  mov     word ptr [ecx + 0x10], si
10016951  mov     word ptr [ecx + 0x12], si
10016955  mov     ecx, edx
10016957  mov     esi, dword ptr [0x102bc968]
1001695d  add     ebx, dword ptr [0x102bc9a8]
10016963  and     ecx, dword ptr [0x1014e5a8]
10016969  and     ebx, dword ptr [0x1014e4e8]
1001696f  xor     eax, 0
10016972  add     ecx, ebx
10016974  shr     ecx, 0x10
10016977  add     edx, dword ptr [0x102bc9b0]
1001697d  rol     eax, 0x10
10016980  mov     ax, word ptr [esi + ecx*2]
10016984  mov     ecx, edx
10016986  xor     eax, 0
10016989  and     ecx, dword ptr [0x1014e5a8]
1001698f  mov     esi, eax
10016991  mov     ebp, eax
10016993  and     esi, 0xf800f800
10016999  and     ebp, 0x7e007e0
1001699f  mov     dword ptr [0x1014e588], esi
100169a5  mov     dword ptr [0x1014e510], ebp
100169ab  add     ebx, dword ptr [0x102bc9a8]
100169b1  fild    qword ptr [0x1014e588]
100169b7  mov     ebp, eax
100169b9  fmul    st(3)
100169bb  fild    qword ptr [0x1014e510]
100169c1  and     ebp, 0x1f001f
100169c7  and     ebx, dword ptr [0x1014e4e8]
100169cd  mov     dword ptr [0x1014e548], ebp
100169d3  fmul    st(3)
100169d5  fild    dword ptr [0x1014e548]
100169db  fmul    st(3)
100169dd  fxch    st(2)
100169df  fadd    qword ptr [0x1014e5d0]
100169e5  fxch    st(1)
100169e7  fadd    qword ptr [0x1014e5d0]
100169ed  fxch    st(2)
100169ef  fadd    qword ptr [0x1014e5d0]
100169f5  fxch    st(1)
100169f7  fstp    qword ptr [0x1014e4b0]
100169fd  fstp    qword ptr [0x1014e500]
10016a03  mov     eax, dword ptr [0x1014e4b0]
10016a08  mov     ebp, dword ptr [0x1014e500]
10016a0e  fstp    qword ptr [0x1014e4b0]
10016a14  fxch    st(1)
10016a16  fadd    qword ptr [0x102bc948]
10016a1c  fxch    st(1)
10016a1e  fadd    qword ptr [0x102bc960]
10016a24  fxch    st(2)
10016a26  fadd    qword ptr [0x102bc940]
10016a2c  fxch    st(2)
10016a2e  and     eax, 0xf800f800
10016a33  and     ebp, 0x1f001f
10016a39  mov     esi, dword ptr [0x1014e4b0]
10016a3f  or      ebp, eax
10016a41  add     ecx, ebx
10016a43  and     esi, 0x7e007e0
10016a49  shr     ecx, 0x10
10016a4c  or      ebp, esi
10016a4e  xor     eax, 0
10016a51  mov     esi, dword ptr [0x102bc968]
10016a57  rol     ebp, 0x10
10016a5a  add     edx, dword ptr [0x102bc9b0]
10016a60  mov     ax, word ptr [esi + ecx*2]
10016a64  mov     ecx, dword ptr [0x102bc9d8]
10016a6a  mov     esi, dword ptr [0x102bc9d8]
10016a70  add     ecx, dword ptr [0x102bc958]
10016a76  shr     esi, 0x10
10016a79  mov     dword ptr [0x102bc9d8], ecx
10016a7f  mov     ecx, dword ptr [0x10067a04]
10016a85  mov     dword ptr [edi + 0x14], ebp
10016a88  mov     word ptr [ecx + 0x14], si
10016a8c  mov     word ptr [ecx + 0x16], si
10016a90  mov     ecx, edx
10016a92  mov     esi, dword ptr [0x102bc968]
10016a98  add     ebx, dword ptr [0x102bc9a8]
10016a9e  and     ecx, dword ptr [0x1014e5a8]
10016aa4  and     ebx, dword ptr [0x1014e4e8]
10016aaa  xor     eax, 0
10016aad  add     ecx, ebx
10016aaf  shr     ecx, 0x10
10016ab2  add     edx, dword ptr [0x102bc9b0]
10016ab8  rol     eax, 0x10
10016abb  mov     ax, word ptr [esi + ecx*2]
10016abf  mov     ecx, edx
10016ac1  xor     eax, 0
10016ac4  and     ecx, dword ptr [0x1014e5a8]
10016aca  mov     esi, eax
10016acc  mov     ebp, eax
10016ace  and     esi, 0xf800f800
10016ad4  and     ebp, 0x7e007e0
10016ada  mov     dword ptr [0x1014e588], esi
10016ae0  mov     dword ptr [0x1014e510], ebp
10016ae6  add     ebx, dword ptr [0x102bc9a8]
10016aec  fild    qword ptr [0x1014e588]
10016af2  mov     ebp, eax
10016af4  fmul    st(3)
10016af6  fild    qword ptr [0x1014e510]
10016afc  and     ebp, 0x1f001f
10016b02  and     ebx, dword ptr [0x1014e4e8]
10016b08  mov     dword ptr [0x1014e548], ebp
10016b0e  fmul    st(3)
10016b10  fild    dword ptr [0x1014e548]
10016b16  fmul    st(3)
10016b18  fxch    st(2)
10016b1a  fadd    qword ptr [0x1014e5d0]
10016b20  fxch    st(1)
10016b22  fadd    qword ptr [0x1014e5d0]
10016b28  fxch    st(2)
10016b2a  fadd    qword ptr [0x1014e5d0]
10016b30  fxch    st(1)
10016b32  fstp    qword ptr [0x1014e4b0]
10016b38  fstp    qword ptr [0x1014e500]
10016b3e  mov     eax, dword ptr [0x1014e4b0]
10016b43  mov     ebp, dword ptr [0x1014e500]
10016b49  fstp    qword ptr [0x1014e4b0]
10016b4f  fxch    st(1)
10016b51  fadd    qword ptr [0x102bc948]
10016b57  fxch    st(1)
10016b59  fadd    qword ptr [0x102bc960]
10016b5f  fxch    st(2)
10016b61  fadd    qword ptr [0x102bc940]
10016b67  fxch    st(2)
10016b69  and     eax, 0xf800f800
10016b6e  and     ebp, 0x1f001f
10016b74  mov     esi, dword ptr [0x1014e4b0]
10016b7a  or      ebp, eax
10016b7c  add     ecx, ebx
10016b7e  and     esi, 0x7e007e0
10016b84  shr     ecx, 0x10
10016b87  or      ebp, esi
10016b89  xor     eax, 0
10016b8c  mov     esi, dword ptr [0x102bc968]
10016b92  rol     ebp, 0x10
10016b95  add     edx, dword ptr [0x102bc9b0]
10016b9b  mov     ax, word ptr [esi + ecx*2]
10016b9f  mov     ecx, dword ptr [0x102bc9d8]
10016ba5  mov     esi, dword ptr [0x102bc9d8]
10016bab  add     ecx, dword ptr [0x102bc958]
10016bb1  shr     esi, 0x10
10016bb4  mov     dword ptr [0x102bc9d8], ecx
10016bba  mov     ecx, dword ptr [0x10067a04]
10016bc0  mov     dword ptr [edi + 0x18], ebp
10016bc3  mov     word ptr [ecx + 0x18], si
10016bc7  mov     word ptr [ecx + 0x1a], si
10016bcb  mov     ecx, edx
10016bcd  mov     esi, dword ptr [0x102bc968]
10016bd3  add     ebx, dword ptr [0x102bc9a8]
10016bd9  and     ecx, dword ptr [0x1014e5a8]
10016bdf  and     ebx, dword ptr [0x1014e4e8]
10016be5  xor     eax, 0
10016be8  add     ecx, ebx
10016bea  shr     ecx, 0x10
10016bed  add     edx, dword ptr [0x102bc9b0]
10016bf3  rol     eax, 0x10
10016bf6  mov     ax, word ptr [esi + ecx*2]
10016bfa  mov     ecx, edx
10016bfc  xor     eax, 0
10016bff  and     ecx, dword ptr [0x1014e5a8]
10016c05  mov     esi, eax
10016c07  mov     ebp, eax
10016c09  and     esi, 0xf800f800
10016c0f  and     ebp, 0x7e007e0
10016c15  mov     dword ptr [0x1014e588], esi
10016c1b  mov     dword ptr [0x1014e510], ebp
10016c21  add     ebx, dword ptr [0x102bc9a8]
10016c27  fild    qword ptr [0x1014e588]
10016c2d  mov     ebp, eax
10016c2f  fmul    st(3)
10016c31  fild    qword ptr [0x1014e510]
10016c37  and     ebp, 0x1f001f
10016c3d  and     ebx, dword ptr [0x1014e4e8]
10016c43  mov     dword ptr [0x1014e548], ebp
10016c49  fmul    st(3)
10016c4b  fild    dword ptr [0x1014e548]
10016c51  fmul    st(3)
10016c53  fxch    st(2)
10016c55  fadd    qword ptr [0x1014e5d0]
10016c5b  fxch    st(1)
10016c5d  fadd    qword ptr [0x1014e5d0]
10016c63  fxch    st(2)
10016c65  fadd    qword ptr [0x1014e5d0]
10016c6b  fxch    st(1)
10016c6d  fstp    qword ptr [0x1014e4b0]
10016c73  fstp    qword ptr [0x1014e500]
10016c79  mov     eax, dword ptr [0x1014e4b0]
10016c7e  mov     ebp, dword ptr [0x1014e500]
10016c84  fstp    qword ptr [0x1014e4b0]
10016c8a  fadd    qword ptr [0x102bc960]
10016c90  fistp   dword ptr [0x102bc988]
10016c96  fadd    qword ptr [0x102bc948]
10016c9c  fistp   dword ptr [0x102bc99c]
10016ca2  fadd    qword ptr [0x102bc940]
10016ca8  fistp   dword ptr [0x102bc9b8]
10016cae  and     eax, 0xf800f800
10016cb3  and     ebp, 0x1f001f
10016cb9  mov     esi, dword ptr [0x1014e4b0]
10016cbf  or      ebp, eax
10016cc1  fstp    dword ptr [0x1014e4b0]
10016cc7  fstp    dword ptr [0x1014e500]
10016ccd  fstp    dword ptr [0x1014e4b0]
10016cd3  and     esi, 0x7e007e0
10016cd9  fld     dword ptr [0x102bc9d0]
10016cdf  fld     dword ptr [0x102bc9d4]
10016ce5  or      ebp, esi
10016ce7  fld     dword ptr [0x102bc9c8]
10016ced  fld     dword ptr [0x102bc9cc]
10016cf3  rol     ebp, 0x10
10016cf6  fld     dword ptr [0x102bc9c0]
10016cfc  fld     dword ptr [0x102bc9c4]
10016d02  mov     ecx, dword ptr [0x102bc9d8]
10016d08  mov     esi, dword ptr [0x102bc9d8]
10016d0e  add     ecx, dword ptr [0x102bc958]
10016d14  shr     esi, 0x10
10016d17  mov     dword ptr [0x102bc9d8], ecx
10016d1d  mov     ecx, dword ptr [0x10067a04]
10016d23  mov     dword ptr [edi + 0x1c], ebp
10016d26  mov     word ptr [ecx + 0x1c], si
10016d2a  mov     word ptr [ecx + 0x1e], si
10016d2e  pop     ebp
10016d2f  fld     st(0)
10016d31  fmul    st(4)
10016d33  fxch    st(1)
10016d35  fmul    st(2)
10016d37  add     edi, 0x20
10016d3a  add     dword ptr [0x10067a04], 0x20
10016d41  dec     dword ptr [0x102bc994]
10016d47  jne     0x1001615c
10016d4d  mov     esi, dword ptr [0x102bc968]
10016d53  cmp     dword ptr [0x102bc998], 0
10016d5a  je      0x10017081
10016d60  fstp    dword ptr [0x102bc9dc]
10016d66  fld     st(4)
10016d68  fmul    dword ptr [0x1014e5c4]
10016d6e  fld     st(5)
10016d70  fadd    qword ptr [0x102bc980]
10016d76  fxch    st(1)
10016d78  fadd    qword ptr [0x102bc980]
10016d7e  fxch    st(1)
10016d80  fstp    qword ptr [0x1014e4b0]
10016d86  fstp    qword ptr [0x1014e500]
10016d8c  mov     ebx, dword ptr [0x1014e4b0]
10016d92  mov     eax, dword ptr [0x1014e500]
10016d97  fld     st(5)
10016d99  fmul    dword ptr [0x1014e5b8]
10016d9f  add     ebx, dword ptr [0x1014e59c]
10016da5  add     eax, dword ptr [0x1014e4ec]
10016dab  mov     dword ptr [0x10067968], ebx
10016db1  mov     dword ptr [0x102bc9a4], eax
10016db6  fld     st(6)
10016db8  fadd    qword ptr [0x102bc980]
10016dbe  fxch    st(1)
10016dc0  fadd    qword ptr [0x102bc980]
10016dc6  fxch    st(1)
10016dc8  fstp    qword ptr [0x1014e4b0]
10016dce  fstp    qword ptr [0x1014e500]
10016dd4  mov     ebx, dword ptr [0x1014e4b0]
10016dda  mov     eax, dword ptr [0x1014e500]
10016ddf  fld     dword ptr [0x102bc9dc]
10016de5  add     ebx, dword ptr [0x1014e4a8]
10016deb  add     eax, dword ptr [0x1014e560]
10016df1  mov     dword ptr [0x1006796c], ebx
10016df7  mov     dword ptr [0x102bc9bc], eax
10016dfc  dec     dword ptr [0x102bc998]
10016e02  je      0x10016ec2
10016e08  fstp    dword ptr [0x102bc9dc]
10016e0e  fstp    dword ptr [0x102bc9dc]
10016e14  fstp    dword ptr [0x102bc9dc]
10016e1a  fstp    dword ptr [0x102bc9dc]
10016e20  fstp    dword ptr [0x102bc9dc]
10016e26  fild    dword ptr [ebp + 0x10]
10016e29  fild    dword ptr [ebp + 0xc]
10016e2c  fld     dword ptr [0x1014e534]
10016e32  fld     dword ptr [0x1014e530]
10016e38  fmul    st(2)
10016e3a  fld     dword ptr [0x1014e590]
10016e40  fld     dword ptr [0x1014e598]
10016e46  fxch    st(3)
10016e48  fmul    st(5)
10016e4a  fxch    st(2)
10016e4c  fadd    dword ptr [0x1014e584]
10016e52  fxch    st(3)
10016e54  fmul    st(4)
10016e56  fxch    st(2)
10016e58  faddp   st(3)
10016e5a  fmul    st(4)
10016e5c  fxch    st(1)
10016e5e  fadd    dword ptr [0x1014e570]
10016e64  fld     dword ptr [0x1014e53c]
10016e6a  fmulp   st(4)
10016e6c  faddp   st(1)
10016e6e  fld     dword ptr [0x1014e540]
10016e74  fmulp   st(4)
10016e76  fxch    st(2)
10016e78  fadd    dword ptr [0x1014e518]
10016e7e  faddp   st(3)
10016e80  fld1    
10016e82  fdiv    st(3)
10016e84  fld     st(0)
10016e86  fmul    st(3)
10016e88  fxch    st(1)
10016e8a  fmul    st(2)
10016e8c  fsubr   st(5), st(0)
10016e8e  fxch    st(1)
10016e90  fsubr   st(6), st(0)
10016e92  fxch    st(6)
10016e94  fidiv   dword ptr [0x102bc998]
10016e9a  fadd    qword ptr [0x102bc980]
10016ea0  fxch    st(5)
10016ea2  fidiv   dword ptr [0x102bc998]
10016ea8  fadd    qword ptr [0x102bc980]
10016eae  fxch    st(5)
10016eb0  fstp    qword ptr [0x102bc9b0]
10016eb6  fxch    st(4)
10016eb8  fstp    qword ptr [0x102bc9a8]
10016ebe  fld     st(1)
10016ec0  fld     st(2)
10016ec2  mov     ebx, dword ptr [0x102bc9a4]
10016ec8  cmp     ebx, dword ptr [0x1014e4bc]
10016ece  jle     0x10016ede
10016ed0  mov     ecx, dword ptr [0x1014e4bc]
10016ed6  mov     dword ptr [0x102bc9a4], ecx
10016edc  jmp     0x10016eed
10016ede  cmp     ebx, 0
10016ee1  jge     0x10016eed
10016ee3  mov     dword ptr [0x102bc9a4], 0
10016eed  mov     eax, dword ptr [0x102bc9bc]
10016ef2  cmp     eax, dword ptr [0x1014e4c0]
10016ef8  jle     0x10016f08
10016efa  mov     ecx, dword ptr [0x1014e4c0]
10016f00  mov     dword ptr [0x102bc9bc], ecx
10016f06  jmp     0x10016f17
10016f08  cmp     eax, 0
10016f0b  jge     0x10016f17
10016f0d  mov     dword ptr [0x102bc9bc], 0
10016f17  fstp    dword ptr [0x102bc9c4]
10016f1d  fstp    dword ptr [0x102bc9c0]
10016f23  fstp    dword ptr [0x102bc9cc]
10016f29  fstp    dword ptr [0x102bc9c8]
10016f2f  fstp    dword ptr [0x102bc9d4]
10016f35  fstp    dword ptr [0x102bc9d0]
10016f3b  mov     ebx, dword ptr [0x10067968]
10016f41  mov     edx, dword ptr [0x1006796c]
10016f47  fild    dword ptr [0x102bc9b8]
10016f4d  fild    dword ptr [0x102bc99c]
10016f53  fild    dword ptr [0x102bc988]
10016f59  mov     ecx, dword ptr [0x1014e5b4]
10016f5f  add     edx, dword ptr [0x1014e550]
10016f65  add     ebx, dword ptr [0x1014e4dc]
10016f6b  mov     eax, dword ptr [0x102bc9b0]
10016f70  shl     eax, cl
10016f72  mov     esi, dword ptr [0x102bc968]
10016f78  shl     edx, cl
10016f7a  mov     dword ptr [0x102bc9b0], eax
10016f7f  mov     eax, dword ptr [0x102bc958]
10016f84  mov     ecx, dword ptr [0x102bc9d8]
10016f8a  sar     eax, 1
10016f8c  push    ebp
10016f8d  mov     dword ptr [0x102bc958], eax
10016f92  mov     eax, edx
10016f94  and     ebx, dword ptr [0x1014e4e8]
10016f9a  and     eax, dword ptr [0x1014e5a8]
10016fa0  add     eax, ebx
10016fa2  add     ebx, dword ptr [0x102bc9a8]
10016fa8  shr     eax, 0x10
10016fab  add     edi, 2
10016fae  mov     ax, word ptr [esi + eax*2]
10016fb2  add     edx, dword ptr [0x102bc9b0]
10016fb8  xor     eax, 0
10016fbb  mov     esi, eax
10016fbd  mov     ebp, eax
10016fbf  and     esi, 0xf800f800
10016fc5  and     ebp, 0x7e007e0
10016fcb  mov     dword ptr [0x1014e588], esi
10016fd1  mov     dword ptr [0x1014e510], ebp
10016fd7  fild    qword ptr [0x1014e588]
10016fdd  mov     ebp, eax
10016fdf  fmul    st(3)
10016fe1  fild    qword ptr [0x1014e510]
10016fe7  and     ebp, 0x1f001f
10016fed  mov     dword ptr [0x1014e548], ebp
10016ff3  fmul    st(3)
10016ff5  fild    dword ptr [0x1014e548]
10016ffb  fmul    st(3)
10016ffd  fxch    st(2)
10016fff  fadd    qword ptr [0x1014e5d0]
10017005  fxch    st(1)
10017007  fadd    qword ptr [0x1014e5d0]
1001700d  fxch    st(2)
1001700f  fadd    qword ptr [0x1014e5d0]
10017015  fxch    st(1)
10017017  fstp    qword ptr [0x1014e4b0]
1001701d  fstp    qword ptr [0x1014e500]
10017023  mov     eax, dword ptr [0x1014e4b0]
10017028  mov     ebp, dword ptr [0x1014e500]
1001702e  fstp    qword ptr [0x1014e4b0]
10017034  and     eax, 0xf800f800
10017039  and     ebp, 0x1f001f
1001703f  mov     esi, dword ptr [0x1014e4b0]
10017045  or      ebp, eax
10017047  and     esi, 0x7e007e0
1001704d  mov     eax, ecx
1001704f  or      ebp, esi
10017051  shr     eax, 0x10
10017054  mov     esi, dword ptr [0x10067a04]
1001705a  mov     word ptr [edi - 2], bp
1001705e  mov     word ptr [esi], ax
10017061  add     ecx, dword ptr [0x102bc958]
10017067  mov     esi, dword ptr [0x102bc968]
1001706d  add     dword ptr [0x10067a04], 2
10017074  dec     dword ptr [0x102bc998]
1001707a  jge     0x10016f92
10017080  pop     ebp
10017081  ffree   st(0)
10017083  ffree   st(1)
10017085  ffree   st(2)
10017087  ffree   st(3)
10017089  ffree   st(4)
1001708b  ffree   st(5)
1001708d  ffree   st(6)
1001708f  pop     edi
10017090  pop     esi
10017091  pop     ecx
10017092  pop     ebx
10017093  pop     edi
10017094  pop     esi
10017095  pop     ebx
10017096  pop     ebp
10017097  ret     

; ---- sub_100170a0  0x100170a0, 4585 bytes
100170a0  push    ebp
100170a1  mov     ebp, esp
100170a3  mov     eax, dword ptr [ebp + 0x14]
100170a6  mov     ecx, dword ptr [ebp + 0x18]
100170a9  mov     edx, dword ptr [ebp + 0x1c]
100170ac  mov     dword ptr [0x102bc9b8], eax
100170b1  mov     eax, dword ptr [0x1014e54c]
100170b6  push    ebx
100170b7  push    esi
100170b8  push    edi
100170b9  mov     dword ptr [0x102bc99c], ecx
100170bf  mov     dword ptr [0x102bc988], edx
100170c5  mov     dword ptr [0x1014e5d8], eax
100170ca  push    ebx
100170cb  push    ecx
100170cc  push    esi
100170cd  push    edi
100170ce  mov     eax, dword ptr [ebp + 8]
100170d1  mov     ecx, dword ptr [ebp + 0xc]
100170d4  sub     ecx, eax
100170d6  jle     0x10018280
100170dc  mov     edi, dword ptr [0x1014e508]
100170e2  mov     dword ptr [0x102bc968], edi
100170e8  fild    dword ptr [ebp + 0x10]
100170eb  mov     dword ptr [0x1014e4fc], ecx
100170f1  fild    dword ptr [ebp + 8]
100170f4  fild    dword ptr [0x1014e4fc]
100170fa  fld1    
100170fc  fdivrp  st(1)
100170fe  mov     esi, dword ptr [ebp + 8]
10017101  mov     edi, dword ptr [0x1014e5d8]
10017107  shl     esi, 1
10017109  mov     eax, ecx
1001710b  add     edi, esi
1001710d  add     dword ptr [0x10067a04], esi
10017113  mov     eax, ecx
10017115  shr     ecx, 4
10017118  and     eax, 0xf
1001711b  jne     0x10017123
1001711d  dec     ecx
1001711e  mov     eax, 0x10
10017123  mov     dword ptr [0x102bc994], ecx
10017129  mov     dword ptr [0x102bc998], eax
1001712e  fild    dword ptr [ebp + 0x20]
10017131  fisub   dword ptr [ebp + 0x14]
10017134  fild    dword ptr [ebp + 0x24]
10017137  fisub   dword ptr [ebp + 0x18]
1001713a  fild    dword ptr [ebp + 0x28]
1001713d  fisub   dword ptr [ebp + 0x1c]
10017140  fxch    st(2)
10017142  fmul    st(3)
10017144  fxch    st(1)
10017146  fmul    st(3)
10017148  fxch    st(2)
1001714a  fmul    st(3)
1001714c  frndint 
1001714e  fstp    qword ptr [0x102bc960]
10017154  frndint 
10017156  fstp    qword ptr [0x102bc940]
1001715c  frndint 
1001715e  fstp    qword ptr [0x102bc948]
10017164  fstp    qword ptr [0x102bc9c4]
1001716a  fld     dword ptr [0x1014e534]
10017170  fld     dword ptr [0x1014e530]
10017176  fmul    st(2)
10017178  fld     dword ptr [0x1014e590]
1001717e  fld     dword ptr [0x1014e598]
10017184  fxch    st(3)
10017186  fmul    st(5)
10017188  fxch    st(2)
1001718a  fadd    dword ptr [0x1014e584]
10017190  fxch    st(3)
10017192  fmul    st(4)
10017194  fxch    st(2)
10017196  faddp   st(3)
10017198  fmul    st(4)
1001719a  fxch    st(1)
1001719c  fadd    dword ptr [0x1014e570]
100171a2  fld     dword ptr [0x1014e53c]
100171a8  fld     dword ptr [0x1014e53c]
100171ae  fmul    dword ptr [0x1002e15c]
100171b4  fmul    dword ptr [0x1002a224]
100171ba  fistp   dword ptr [0x102bc958]
100171c0  fmulp   st(4)
100171c2  faddp   st(1)
100171c4  fld     dword ptr [0x1014e540]
100171ca  fmulp   st(4)
100171cc  fxch    st(2)
100171ce  fadd    dword ptr [0x1014e518]
100171d4  faddp   st(3)
100171d6  fld1    
100171d8  fdiv    st(3)
100171da  fld     st(0)
100171dc  fmul    st(3)
100171de  fxch    st(4)
100171e0  fld     st(0)
100171e2  fmul    dword ptr [0x1002e15c]
100171e8  fistp   dword ptr [0x102bc9d8]
100171ee  fadd    dword ptr [0x1014e4a4]
100171f4  fxch    st(1)
100171f6  fmul    st(2)
100171f8  fxch    st(3)
100171fa  fadd    dword ptr [0x1014e578]
10017200  fxch    st(2)
10017202  fadd    dword ptr [0x1014e4cc]
10017208  fld1    
1001720a  fdiv    st(2)
1001720c  fld     st(0)
1001720e  fmul    st(4)
10017210  fxch    st(1)
10017212  fmul    st(2)
10017214  test    ecx, ecx
10017216  je      0x10017f2a
1001721c  fstp    dword ptr [0x102bc9dc]
10017222  fld     st(4)
10017224  fmul    dword ptr [0x1014e5c4]
1001722a  fld     st(5)
1001722c  fadd    qword ptr [0x102bc980]
10017232  fxch    st(1)
10017234  fadd    qword ptr [0x102bc980]
1001723a  fxch    st(1)
1001723c  fstp    qword ptr [0x1014e4b0]
10017242  fstp    qword ptr [0x1014e500]
10017248  mov     ebx, dword ptr [0x1014e4b0]
1001724e  mov     eax, dword ptr [0x1014e500]
10017253  fld     st(5)
10017255  fmul    dword ptr [0x1014e5b8]
1001725b  add     ebx, dword ptr [0x1014e59c]
10017261  add     eax, dword ptr [0x1014e4ec]
10017267  mov     dword ptr [0x10067968], ebx
1001726d  mov     dword ptr [0x102bc9a4], eax
10017272  fld     st(6)
10017274  fadd    qword ptr [0x102bc980]
1001727a  fxch    st(1)
1001727c  fadd    qword ptr [0x102bc980]
10017282  fxch    st(1)
10017284  fstp    qword ptr [0x1014e4b0]
1001728a  fstp    qword ptr [0x1014e500]
10017290  fsubr   st(5), st(0)
10017292  mov     ebx, dword ptr [0x1014e4b0]
10017298  mov     eax, dword ptr [0x1014e500]
1001729d  fld     dword ptr [0x102bc9dc]
100172a3  add     ebx, dword ptr [0x1014e4a8]
100172a9  add     eax, dword ptr [0x1014e560]
100172af  mov     dword ptr [0x1006796c], ebx
100172b5  mov     dword ptr [0x102bc9bc], eax
100172ba  fsubr   st(5), st(0)
100172bc  fxch    st(6)
100172be  fadd    qword ptr [0x102bc950]
100172c4  fxch    st(5)
100172c6  fadd    qword ptr [0x102bc950]
100172cc  fxch    st(5)
100172ce  fstp    qword ptr [0x102bc9b0]
100172d4  fxch    st(5)
100172d6  fxch    st(4)
100172d8  fstp    qword ptr [0x102bc9a8]
100172de  fadd    dword ptr [0x1014e4cc]
100172e4  fxch    st(1)
100172e6  fadd    dword ptr [0x1014e4a4]
100172ec  fxch    st(2)
100172ee  fadd    dword ptr [0x1014e578]
100172f4  fxch    st(2)
100172f6  fxch    st(1)
100172f8  fld1    
100172fa  fdiv    st(2)
100172fc  mov     ebx, dword ptr [0x102bc9a4]
10017302  cmp     ebx, dword ptr [0x1014e4bc]
10017308  jle     0x10017318
1001730a  mov     ecx, dword ptr [0x1014e4bc]
10017310  mov     dword ptr [0x102bc9a4], ecx
10017316  jmp     0x10017327
10017318  cmp     ebx, 0
1001731b  jge     0x10017327
1001731d  mov     dword ptr [0x102bc9a4], 0
10017327  mov     eax, dword ptr [0x102bc9bc]
1001732c  cmp     eax, dword ptr [0x1014e4c0]
10017332  jle     0x10017342
10017334  mov     ecx, dword ptr [0x1014e4c0]
1001733a  mov     dword ptr [0x102bc9bc], ecx
10017340  jmp     0x10017351
10017342  cmp     eax, 0
10017345  jge     0x10017351
10017347  mov     dword ptr [0x102bc9bc], 0
10017351  fstp    dword ptr [0x102bc9c4]
10017357  fstp    dword ptr [0x102bc9c0]
1001735d  fstp    dword ptr [0x102bc9cc]
10017363  fstp    dword ptr [0x102bc9c8]
10017369  fstp    dword ptr [0x102bc9d4]
1001736f  fstp    dword ptr [0x102bc9d0]
10017375  fild    dword ptr [0x102bc9b8]
1001737b  fild    dword ptr [0x102bc99c]
10017381  fild    dword ptr [0x102bc988]
10017387  mov     ebx, dword ptr [0x10067968]
1001738d  mov     eax, dword ptr [0x1006796c]
10017392  add     ebx, dword ptr [0x1014e4dc]
10017398  add     eax, dword ptr [0x1014e550]
1001739e  mov     ecx, dword ptr [0x1014e5b4]
100173a4  mov     dword ptr [0x1014e4b0], ebx
100173aa  shl     eax, cl
100173ac  push    ebp
100173ad  mov     dword ptr [0x1014e500], eax
100173b2  mov     ebp, dword ptr [0x102bc9b0]
100173b8  and     eax, dword ptr [0x1014e5a8]
100173be  and     ebx, dword ptr [0x1014e4e8]
100173c4  shl     ebp, cl
100173c6  add     eax, ebx
100173c8  mov     edx, dword ptr [0x1014e500]
100173ce  mov     esi, dword ptr [0x102bc968]
100173d4  shr     eax, 0x10
100173d7  mov     dword ptr [0x102bc9b0], ebp
100173dd  mov     ebx, dword ptr [0x1014e4b0]
100173e3  mov     ax, word ptr [esi + eax*2]
100173e7  add     edx, dword ptr [0x102bc9b0]
100173ed  xor     eax, 0
100173f0  mov     ecx, edx
100173f2  mov     ebp, eax
100173f4  add     ebx, dword ptr [0x102bc9a8]
100173fa  shr     ebp, 1
100173fc  and     ecx, dword ptr [0x1014e5a8]
10017402  rol     eax, 0x10
10017405  mov     dword ptr [0x10067974], ebp
1001740b  and     ebx, dword ptr [0x1014e4e8]
10017411  xor     eax, 0
10017414  add     ecx, ebx
10017416  add     edx, dword ptr [0x102bc9b0]
1001741c  mov     esi, dword ptr [0x102bc968]
10017422  shr     ecx, 0x10
10017425  add     ebx, dword ptr [0x102bc9a8]
1001742b  mov     ax, word ptr [esi + ecx*2]
1001742f  mov     ecx, edx
10017431  xor     eax, 0
10017434  and     ecx, dword ptr [0x1014e5a8]
1001743a  mov     esi, eax
1001743c  mov     ebp, eax
1001743e  and     esi, 0xf800f800
10017444  and     ebp, 0x7e007e0
1001744a  mov     dword ptr [0x1014e588], esi
10017450  mov     dword ptr [0x1014e510], ebp
10017456  fild    qword ptr [0x1014e588]
1001745c  mov     ebp, eax
1001745e  shr     eax, 1
10017460  fmul    st(3)
10017462  fild    qword ptr [0x1014e510]
10017468  and     dword ptr [0x10067974], eax
1001746e  and     ebp, 0x1f001f
10017474  and     ebx, dword ptr [0x1014e4e8]
1001747a  mov     dword ptr [0x1014e548], ebp
10017480  fmul    st(3)
10017482  fild    dword ptr [0x1014e548]
10017488  fmul    st(3)
1001748a  fxch    st(2)
1001748c  fadd    qword ptr [0x1014e5d0]
10017492  fxch    st(1)
10017494  fadd    qword ptr [0x1014e5d0]
1001749a  fxch    st(2)
1001749c  fadd    qword ptr [0x1014e5d0]
100174a2  fxch    st(1)
100174a4  fstp    qword ptr [0x1014e4b0]
100174aa  fstp    qword ptr [0x1014e500]
100174b0  mov     eax, dword ptr [0x1014e4b0]
100174b5  mov     ebp, dword ptr [0x1014e500]
100174bb  fstp    qword ptr [0x1014e4b0]
100174c1  fxch    st(1)
100174c3  fadd    qword ptr [0x102bc948]
100174c9  fxch    st(1)
100174cb  fadd    qword ptr [0x102bc960]
100174d1  fxch    st(2)
100174d3  fadd    qword ptr [0x102bc940]
100174d9  fxch    st(2)
100174db  and     eax, 0xf800f800
100174e0  and     ebp, 0x1f001f
100174e6  mov     esi, dword ptr [0x1014e4b0]
100174ec  or      ebp, eax
100174ee  add     ecx, ebx
100174f0  and     esi, 0x7e007e0
100174f6  shr     ecx, 0x10
100174f9  or      ebp, esi
100174fb  xor     eax, 0
100174fe  mov     esi, dword ptr [0x102bc968]
10017504  rol     ebp, 0x10
10017507  add     edx, dword ptr [0x102bc9b0]
1001750d  mov     ax, word ptr [esi + ecx*2]
10017511  mov     ecx, dword ptr [0x102bc9d8]
10017517  mov     esi, dword ptr [0x102bc9d8]
1001751d  add     ecx, dword ptr [0x102bc958]
10017523  shr     esi, 0x10
10017526  mov     dword ptr [0x102bc9d8], ecx
1001752c  dec     dword ptr [0x10067974]
10017532  jl      0x10017548
10017534  mov     ecx, dword ptr [0x10067a04]
1001753a  cmp     si, word ptr [ecx]
1001753d  jle     0x10017548
1001753f  mov     dword ptr [edi], ebp
10017541  mov     word ptr [ecx], si
10017544  mov     word ptr [ecx + 2], si
10017548  mov     ecx, edx
1001754a  mov     esi, dword ptr [0x102bc968]
10017550  xor     eax, 0
10017553  add     ebx, dword ptr [0x102bc9a8]
10017559  and     ecx, dword ptr [0x1014e5a8]
1001755f  mov     ebp, eax
10017561  and     ebx, dword ptr [0x1014e4e8]
10017567  shr     ebp, 1
10017569  add     ecx, ebx
1001756b  rol     eax, 0x10
1001756e  add     edx, dword ptr [0x102bc9b0]
10017574  shr     ecx, 0x10
10017577  add     ebx, dword ptr [0x102bc9a8]
1001757d  mov     ax, word ptr [esi + ecx*2]
10017581  mov     dword ptr [0x10067974], ebp
10017587  mov     ecx, edx
10017589  xor     eax, 0
1001758c  and     ecx, dword ptr [0x1014e5a8]
10017592  mov     esi, eax
10017594  mov     ebp, eax
10017596  and     esi, 0xf800f800
1001759c  and     ebp, 0x7e007e0
100175a2  mov     dword ptr [0x1014e588], esi
100175a8  mov     dword ptr [0x1014e510], ebp
100175ae  fild    qword ptr [0x1014e588]
100175b4  mov     ebp, eax
100175b6  shr     eax, 1
100175b8  fmul    st(3)
100175ba  fild    qword ptr [0x1014e510]
100175c0  and     dword ptr [0x10067974], eax
100175c6  and     ebp, 0x1f001f
100175cc  and     ebx, dword ptr [0x1014e4e8]
100175d2  mov     dword ptr [0x1014e548], ebp
100175d8  fmul    st(3)
100175da  fild    dword ptr [0x1014e548]
100175e0  fmul    st(3)
100175e2  fxch    st(2)
100175e4  fadd    qword ptr [0x1014e5d0]
100175ea  fxch    st(1)
100175ec  fadd    qword ptr [0x1014e5d0]
100175f2  fxch    st(2)
100175f4  fadd    qword ptr [0x1014e5d0]
100175fa  fxch    st(1)
100175fc  fstp    qword ptr [0x1014e4b0]
10017602  fstp    qword ptr [0x1014e500]
10017608  mov     eax, dword ptr [0x1014e4b0]
1001760d  mov     ebp, dword ptr [0x1014e500]
10017613  fstp    qword ptr [0x1014e4b0]
10017619  fxch    st(1)
1001761b  fadd    qword ptr [0x102bc948]
10017621  fxch    st(1)
10017623  fadd    qword ptr [0x102bc960]
10017629  fxch    st(2)
1001762b  fadd    qword ptr [0x102bc940]
10017631  fxch    st(2)
10017633  and     eax, 0xf800f800
10017638  and     ebp, 0x1f001f
1001763e  mov     esi, dword ptr [0x1014e4b0]
10017644  or      ebp, eax
10017646  add     ecx, ebx
10017648  and     esi, 0x7e007e0
1001764e  shr     ecx, 0x10
10017651  or      ebp, esi
10017653  xor     eax, 0
10017656  mov     esi, dword ptr [0x102bc968]
1001765c  rol     ebp, 0x10
1001765f  add     edx, dword ptr [0x102bc9b0]
10017665  mov     ax, word ptr [esi + ecx*2]
10017669  mov     ecx, dword ptr [0x102bc9d8]
1001766f  mov     esi, dword ptr [0x102bc9d8]
10017675  add     ecx, dword ptr [0x102bc958]
1001767b  shr     esi, 0x10
1001767e  mov     dword ptr [0x102bc9d8], ecx
10017684  dec     dword ptr [0x10067974]
1001768a  jl      0x100176a3
1001768c  mov     ecx, dword ptr [0x10067a04]
10017692  cmp     si, word ptr [ecx + 4]
10017696  jle     0x100176a3
10017698  mov     dword ptr [edi + 4], ebp
1001769b  mov     word ptr [ecx + 4], si
1001769f  mov     word ptr [ecx + 6], si
100176a3  mov     ecx, edx
100176a5  mov     esi, dword ptr [0x102bc968]
100176ab  xor     eax, 0
100176ae  add     ebx, dword ptr [0x102bc9a8]
100176b4  and     ecx, dword ptr [0x1014e5a8]
100176ba  mov     ebp, eax
100176bc  and     ebx, dword ptr [0x1014e4e8]
100176c2  shr     ebp, 1
100176c4  add     ecx, ebx
100176c6  rol     eax, 0x10
100176c9  add     edx, dword ptr [0x102bc9b0]
100176cf  shr     ecx, 0x10
100176d2  add     ebx, dword ptr [0x102bc9a8]
100176d8  mov     ax, word ptr [esi + ecx*2]
100176dc  mov     dword ptr [0x10067974], ebp
100176e2  mov     ecx, edx
100176e4  xor     eax, 0
100176e7  and     ecx, dword ptr [0x1014e5a8]
100176ed  mov     esi, eax
100176ef  mov     ebp, eax
100176f1  and     esi, 0xf800f800
100176f7  and     ebp, 0x7e007e0
100176fd  mov     dword ptr [0x1014e588], esi
10017703  mov     dword ptr [0x1014e510], ebp
10017709  fild    qword ptr [0x1014e588]
1001770f  mov     ebp, eax
10017711  shr     eax, 1
10017713  fmul    st(3)
10017715  fild    qword ptr [0x1014e510]
1001771b  and     dword ptr [0x10067974], eax
10017721  and     ebp, 0x1f001f
10017727  and     ebx, dword ptr [0x1014e4e8]
1001772d  mov     dword ptr [0x1014e548], ebp
10017733  fmul    st(3)
10017735  fild    dword ptr [0x1014e548]
1001773b  fmul    st(3)
1001773d  fxch    st(2)
1001773f  fadd    qword ptr [0x1014e5d0]
10017745  fxch    st(1)
10017747  fadd    qword ptr [0x1014e5d0]
1001774d  fxch    st(2)
1001774f  fadd    qword ptr [0x1014e5d0]
10017755  fxch    st(1)
10017757  fstp    qword ptr [0x1014e4b0]
1001775d  fstp    qword ptr [0x1014e500]
10017763  mov     eax, dword ptr [0x1014e4b0]
10017768  mov     ebp, dword ptr [0x1014e500]
1001776e  fstp    qword ptr [0x1014e4b0]
10017774  fxch    st(1)
10017776  fadd    qword ptr [0x102bc948]
1001777c  fxch    st(1)
1001777e  fadd    qword ptr [0x102bc960]
10017784  fxch    st(2)
10017786  fadd    qword ptr [0x102bc940]
1001778c  fxch    st(2)
1001778e  and     eax, 0xf800f800
10017793  and     ebp, 0x1f001f
10017799  mov     esi, dword ptr [0x1014e4b0]
1001779f  or      ebp, eax
100177a1  add     ecx, ebx
100177a3  and     esi, 0x7e007e0
100177a9  shr     ecx, 0x10
100177ac  or      ebp, esi
100177ae  xor     eax, 0
100177b1  mov     esi, dword ptr [0x102bc968]
100177b7  rol     ebp, 0x10
100177ba  add     edx, dword ptr [0x102bc9b0]
100177c0  mov     ax, word ptr [esi + ecx*2]
100177c4  mov     ecx, dword ptr [0x102bc9d8]
100177ca  mov     esi, dword ptr [0x102bc9d8]
100177d0  add     ecx, dword ptr [0x102bc958]
100177d6  shr     esi, 0x10
100177d9  mov     dword ptr [0x102bc9d8], ecx
100177df  dec     dword ptr [0x10067974]
100177e5  jl      0x100177fe
100177e7  mov     ecx, dword ptr [0x10067a04]
100177ed  cmp     si, word ptr [ecx + 8]
100177f1  jle     0x100177fe
100177f3  mov     dword ptr [edi + 8], ebp
100177f6  mov     word ptr [ecx + 8], si
100177fa  mov     word ptr [ecx + 0xa], si
100177fe  mov     ecx, edx
10017800  mov     esi, dword ptr [0x102bc968]
10017806  xor     eax, 0
10017809  add     ebx, dword ptr [0x102bc9a8]
1001780f  and     ecx, dword ptr [0x1014e5a8]
10017815  mov     ebp, eax
10017817  and     ebx, dword ptr [0x1014e4e8]
1001781d  shr     ebp, 1
1001781f  add     ecx, ebx
10017821  rol     eax, 0x10
10017824  add     edx, dword ptr [0x102bc9b0]
1001782a  shr     ecx, 0x10
1001782d  add     ebx, dword ptr [0x102bc9a8]
10017833  mov     ax, word ptr [esi + ecx*2]
10017837  mov     dword ptr [0x10067974], ebp
1001783d  mov     ecx, edx
1001783f  xor     eax, 0
10017842  and     ecx, dword ptr [0x1014e5a8]
10017848  mov     esi, eax
1001784a  mov     ebp, eax
1001784c  and     esi, 0xf800f800
10017852  and     ebp, 0x7e007e0
10017858  mov     dword ptr [0x1014e588], esi
1001785e  mov     dword ptr [0x1014e510], ebp
10017864  add     ebx, dword ptr [0x102bc9a8]
1001786a  fild    qword ptr [0x1014e588]
10017870  mov     ebp, eax
10017872  shr     eax, 1
10017874  fmul    st(3)
10017876  fild    qword ptr [0x1014e510]
1001787c  and     dword ptr [0x10067974], eax
10017882  and     ebp, 0x1f001f
10017888  and     ebx, dword ptr [0x1014e4e8]
1001788e  mov     dword ptr [0x1014e548], ebp
10017894  fmul    st(3)
10017896  fild    dword ptr [0x1014e548]
1001789c  fmul    st(3)
1001789e  fxch    st(2)
100178a0  fadd    qword ptr [0x1014e5d0]
100178a6  fxch    st(1)
100178a8  fadd    qword ptr [0x1014e5d0]
100178ae  fxch    st(2)
100178b0  fadd    qword ptr [0x1014e5d0]
100178b6  fxch    st(1)
100178b8  fstp    qword ptr [0x1014e4b0]
100178be  fstp    qword ptr [0x1014e500]
100178c4  mov     eax, dword ptr [0x1014e4b0]
100178c9  mov     ebp, dword ptr [0x1014e500]
100178cf  fstp    qword ptr [0x1014e4b0]
100178d5  fxch    st(1)
100178d7  fadd    qword ptr [0x102bc948]
100178dd  fxch    st(1)
100178df  fadd    qword ptr [0x102bc960]
100178e5  fxch    st(2)
100178e7  fadd    qword ptr [0x102bc940]
100178ed  fxch    st(2)
100178ef  and     eax, 0xf800f800
100178f4  and     ebp, 0x1f001f
100178fa  mov     esi, dword ptr [0x1014e4b0]
10017900  or      ebp, eax
10017902  add     ecx, ebx
10017904  and     esi, 0x7e007e0
1001790a  shr     ecx, 0x10
1001790d  or      ebp, esi
1001790f  xor     eax, 0
10017912  mov     esi, dword ptr [0x102bc968]
10017918  rol     ebp, 0x10
1001791b  add     edx, dword ptr [0x102bc9b0]
10017921  mov     ax, word ptr [esi + ecx*2]
10017925  mov     ecx, dword ptr [0x102bc9d8]
1001792b  mov     esi, dword ptr [0x102bc9d8]
10017931  add     ecx, dword ptr [0x102bc958]
10017937  shr     esi, 0x10
1001793a  mov     dword ptr [0x102bc9d8], ecx
10017940  dec     dword ptr [0x10067974]
10017946  jl      0x1001795f
10017948  mov     ecx, dword ptr [0x10067a04]
1001794e  cmp     si, word ptr [ecx + 0xc]
10017952  jle     0x1001795f
10017954  mov     dword ptr [edi + 0xc], ebp
10017957  mov     word ptr [ecx + 0xc], si
1001795b  mov     word ptr [ecx + 0xe], si
1001795f  mov     ecx, edx
10017961  mov     esi, dword ptr [0x102bc968]
10017967  xor     eax, 0
1001796a  add     ebx, dword ptr [0x102bc9a8]
10017970  and     ecx, dword ptr [0x1014e5a8]
10017976  mov     ebp, eax
10017978  and     ebx, dword ptr [0x1014e4e8]
1001797e  shr     ebp, 1
10017980  add     ecx, ebx
10017982  rol     eax, 0x10
10017985  add     edx, dword ptr [0x102bc9b0]
1001798b  shr     ecx, 0x10
1001798e  add     ebx, dword ptr [0x102bc9a8]
10017994  mov     ax, word ptr [esi + ecx*2]
10017998  mov     dword ptr [0x10067974], ebp
1001799e  mov     ecx, edx
100179a0  xor     eax, 0
100179a3  and     ecx, dword ptr [0x1014e5a8]
100179a9  mov     esi, eax
100179ab  mov     ebp, eax
100179ad  and     esi, 0xf800f800
100179b3  and     ebp, 0x7e007e0
100179b9  mov     dword ptr [0x1014e588], esi
100179bf  mov     dword ptr [0x1014e510], ebp
100179c5  add     ebx, dword ptr [0x102bc9a8]
100179cb  fild    qword ptr [0x1014e588]
100179d1  mov     ebp, eax
100179d3  shr     eax, 1
100179d5  fmul    st(3)
100179d7  fild    qword ptr [0x1014e510]
100179dd  and     dword ptr [0x10067974], eax
100179e3  and     ebp, 0x1f001f
100179e9  and     ebx, dword ptr [0x1014e4e8]
100179ef  mov     dword ptr [0x1014e548], ebp
100179f5  fmul    st(3)
100179f7  fild    dword ptr [0x1014e548]
100179fd  fmul    st(3)
100179ff  fxch    st(2)
10017a01  fadd    qword ptr [0x1014e5d0]
10017a07  fxch    st(1)
10017a09  fadd    qword ptr [0x1014e5d0]
10017a0f  fxch    st(2)
10017a11  fadd    qword ptr [0x1014e5d0]
10017a17  fxch    st(1)
10017a19  fstp    qword ptr [0x1014e4b0]
10017a1f  fstp    qword ptr [0x1014e500]
10017a25  mov     eax, dword ptr [0x1014e4b0]
10017a2a  mov     ebp, dword ptr [0x1014e500]
10017a30  fstp    qword ptr [0x1014e4b0]
10017a36  fxch    st(1)
10017a38  fadd    qword ptr [0x102bc948]
10017a3e  fxch    st(1)
10017a40  fadd    qword ptr [0x102bc960]
10017a46  fxch    st(2)
10017a48  fadd    qword ptr [0x102bc940]
10017a4e  fxch    st(2)
10017a50  and     eax, 0xf800f800
10017a55  and     ebp, 0x1f001f
10017a5b  mov     esi, dword ptr [0x1014e4b0]
10017a61  or      ebp, eax
10017a63  add     ecx, ebx
10017a65  and     esi, 0x7e007e0
10017a6b  shr     ecx, 0x10
10017a6e  or      ebp, esi
10017a70  xor     eax, 0
10017a73  mov     esi, dword ptr [0x102bc968]
10017a79  rol     ebp, 0x10
10017a7c  add     edx, dword ptr [0x102bc9b0]
10017a82  mov     ax, word ptr [esi + ecx*2]
10017a86  mov     ecx, dword ptr [0x102bc9d8]
10017a8c  mov     esi, dword ptr [0x102bc9d8]
10017a92  add     ecx, dword ptr [0x102bc958]
10017a98  shr     esi, 0x10
10017a9b  mov     dword ptr [0x102bc9d8], ecx
10017aa1  dec     dword ptr [0x10067974]
10017aa7  jl      0x10017ac0
10017aa9  mov     ecx, dword ptr [0x10067a04]
10017aaf  cmp     si, word ptr [ecx + 0x10]
10017ab3  jle     0x10017ac0
10017ab5  mov     dword ptr [edi + 0x10], ebp
10017ab8  mov     word ptr [ecx + 0x10], si
10017abc  mov     word ptr [ecx + 0x12], si
10017ac0  mov     ecx, edx
10017ac2  mov     esi, dword ptr [0x102bc968]
10017ac8  xor     eax, 0
10017acb  add     ebx, dword ptr [0x102bc9a8]
10017ad1  and     ecx, dword ptr [0x1014e5a8]
10017ad7  mov     ebp, eax
10017ad9  and     ebx, dword ptr [0x1014e4e8]
10017adf  shr     ebp, 1
10017ae1  add     ecx, ebx
10017ae3  rol     eax, 0x10
10017ae6  add     edx, dword ptr [0x102bc9b0]
10017aec  shr     ecx, 0x10
10017aef  add     ebx, dword ptr [0x102bc9a8]
10017af5  mov     ax, word ptr [esi + ecx*2]
10017af9  mov     dword ptr [0x10067974], ebp
10017aff  mov     ecx, edx
10017b01  xor     eax, 0
10017b04  and     ecx, dword ptr [0x1014e5a8]
10017b0a  mov     esi, eax
10017b0c  mov     ebp, eax
10017b0e  and     esi, 0xf800f800
10017b14  and     ebp, 0x7e007e0
10017b1a  mov     dword ptr [0x1014e588], esi
10017b20  mov     dword ptr [0x1014e510], ebp
10017b26  add     ebx, dword ptr [0x102bc9a8]
10017b2c  fild    qword ptr [0x1014e588]
10017b32  mov     ebp, eax
10017b34  shr     eax, 1
10017b36  fmul    st(3)
10017b38  fild    qword ptr [0x1014e510]
10017b3e  and     dword ptr [0x10067974], eax
10017b44  and     ebp, 0x1f001f
10017b4a  and     ebx, dword ptr [0x1014e4e8]
10017b50  mov     dword ptr [0x1014e548], ebp
10017b56  fmul    st(3)
10017b58  fild    dword ptr [0x1014e548]
10017b5e  fmul    st(3)
10017b60  fxch    st(2)
10017b62  fadd    qword ptr [0x1014e5d0]
10017b68  fxch    st(1)
10017b6a  fadd    qword ptr [0x1014e5d0]
10017b70  fxch    st(2)
10017b72  fadd    qword ptr [0x1014e5d0]
10017b78  fxch    st(1)
10017b7a  fstp    qword ptr [0x1014e4b0]
10017b80  fstp    qword ptr [0x1014e500]
10017b86  mov     eax, dword ptr [0x1014e4b0]
10017b8b  mov     ebp, dword ptr [0x1014e500]
10017b91  fstp    qword ptr [0x1014e4b0]
10017b97  fxch    st(1)
10017b99  fadd    qword ptr [0x102bc948]
10017b9f  fxch    st(1)
10017ba1  fadd    qword ptr [0x102bc960]
10017ba7  fxch    st(2)
10017ba9  fadd    qword ptr [0x102bc940]
10017baf  fxch    st(2)
10017bb1  and     eax, 0xf800f800
10017bb6  and     ebp, 0x1f001f
10017bbc  mov     esi, dword ptr [0x1014e4b0]
10017bc2  or      ebp, eax
10017bc4  add     ecx, ebx
10017bc6  and     esi, 0x7e007e0
10017bcc  shr     ecx, 0x10
10017bcf  or      ebp, esi
10017bd1  xor     eax, 0
10017bd4  mov     esi, dword ptr [0x102bc968]
10017bda  rol     ebp, 0x10
10017bdd  add     edx, dword ptr [0x102bc9b0]
10017be3  mov     ax, word ptr [esi + ecx*2]
10017be7  mov     ecx, dword ptr [0x102bc9d8]
10017bed  mov     esi, dword ptr [0x102bc9d8]
10017bf3  add     ecx, dword ptr [0x102bc958]
10017bf9  shr     esi, 0x10
10017bfc  mov     dword ptr [0x102bc9d8], ecx
10017c02  dec     dword ptr [0x10067974]
10017c08  jl      0x10017c21
10017c0a  mov     ecx, dword ptr [0x10067a04]
10017c10  cmp     si, word ptr [ecx + 0x14]
10017c14  jle     0x10017c21
10017c16  mov     dword ptr [edi + 0x14], ebp
10017c19  mov     word ptr [ecx + 0x14], si
10017c1d  mov     word ptr [ecx + 0x16], si
10017c21  mov     ecx, edx
10017c23  mov     esi, dword ptr [0x102bc968]
10017c29  xor     eax, 0
10017c2c  add     ebx, dword ptr [0x102bc9a8]
10017c32  and     ecx, dword ptr [0x1014e5a8]
10017c38  mov     ebp, eax
10017c3a  and     ebx, dword ptr [0x1014e4e8]
10017c40  shr     ebp, 1
10017c42  add     ecx, ebx
10017c44  rol     eax, 0x10
10017c47  add     edx, dword ptr [0x102bc9b0]
10017c4d  shr     ecx, 0x10
10017c50  add     ebx, dword ptr [0x102bc9a8]
10017c56  mov     ax, word ptr [esi + ecx*2]
10017c5a  mov     dword ptr [0x10067974], ebp
10017c60  mov     ecx, edx
10017c62  xor     eax, 0
10017c65  and     ecx, dword ptr [0x1014e5a8]
10017c6b  mov     esi, eax
10017c6d  mov     ebp, eax
10017c6f  and     esi, 0xf800f800
10017c75  and     ebp, 0x7e007e0
10017c7b  mov     dword ptr [0x1014e588], esi
10017c81  mov     dword ptr [0x1014e510], ebp
10017c87  add     ebx, dword ptr [0x102bc9a8]
10017c8d  fild    qword ptr [0x1014e588]
10017c93  mov     ebp, eax
10017c95  shr     eax, 1
10017c97  fmul    st(3)
10017c99  fild    qword ptr [0x1014e510]
10017c9f  and     dword ptr [0x10067974], eax
10017ca5  and     ebp, 0x1f001f
10017cab  and     ebx, dword ptr [0x1014e4e8]
10017cb1  mov     dword ptr [0x1014e548], ebp
10017cb7  fmul    st(3)
10017cb9  fild    dword ptr [0x1014e548]
10017cbf  fmul    st(3)
10017cc1  fxch    st(2)
10017cc3  fadd    qword ptr [0x1014e5d0]
10017cc9  fxch    st(1)
10017ccb  fadd    qword ptr [0x1014e5d0]
10017cd1  fxch    st(2)
10017cd3  fadd    qword ptr [0x1014e5d0]
10017cd9  fxch    st(1)
10017cdb  fstp    qword ptr [0x1014e4b0]
10017ce1  fstp    qword ptr [0x1014e500]
10017ce7  mov     eax, dword ptr [0x1014e4b0]
10017cec  mov     ebp, dword ptr [0x1014e500]
10017cf2  fstp    qword ptr [0x1014e4b0]
10017cf8  fxch    st(1)
10017cfa  fadd    qword ptr [0x102bc948]
10017d00  fxch    st(1)
10017d02  fadd    qword ptr [0x102bc960]
10017d08  fxch    st(2)
10017d0a  fadd    qword ptr [0x102bc940]
10017d10  fxch    st(2)
10017d12  and     eax, 0xf800f800
10017d17  and     ebp, 0x1f001f
10017d1d  mov     esi, dword ptr [0x1014e4b0]
10017d23  or      ebp, eax
10017d25  add     ecx, ebx
10017d27  and     esi, 0x7e007e0
10017d2d  shr     ecx, 0x10
10017d30  or      ebp, esi
10017d32  xor     eax, 0
10017d35  mov     esi, dword ptr [0x102bc968]
10017d3b  rol     ebp, 0x10
10017d3e  add     edx, dword ptr [0x102bc9b0]
10017d44  mov     ax, word ptr [esi + ecx*2]
10017d48  mov     ecx, dword ptr [0x102bc9d8]
10017d4e  mov     esi, dword ptr [0x102bc9d8]
10017d54  add     ecx, dword ptr [0x102bc958]
10017d5a  shr     esi, 0x10
10017d5d  mov     dword ptr [0x102bc9d8], ecx
10017d63  dec     dword ptr [0x10067974]
10017d69  jl      0x10017d82
10017d6b  mov     ecx, dword ptr [0x10067a04]
10017d71  cmp     si, word ptr [ecx + 0x18]
10017d75  jle     0x10017d82
10017d77  mov     dword ptr [edi + 0x18], ebp
10017d7a  mov     word ptr [ecx + 0x18], si
10017d7e  mov     word ptr [ecx + 0x1a], si
10017d82  mov     ecx, edx
10017d84  mov     esi, dword ptr [0x102bc968]
10017d8a  xor     eax, 0
10017d8d  add     ebx, dword ptr [0x102bc9a8]
10017d93  and     ecx, dword ptr [0x1014e5a8]
10017d99  mov     ebp, eax
10017d9b  and     ebx, dword ptr [0x1014e4e8]
10017da1  shr     ebp, 1
10017da3  add     ecx, ebx
10017da5  rol     eax, 0x10
10017da8  add     edx, dword ptr [0x102bc9b0]
10017dae  shr     ecx, 0x10
10017db1  add     ebx, dword ptr [0x102bc9a8]
10017db7  mov     ax, word ptr [esi + ecx*2]
10017dbb  mov     dword ptr [0x10067974], ebp
10017dc1  mov     ecx, edx
10017dc3  xor     eax, 0
10017dc6  and     ecx, dword ptr [0x1014e5a8]
10017dcc  mov     esi, eax
10017dce  mov     ebp, eax
10017dd0  and     esi, 0xf800f800
10017dd6  and     ebp, 0x7e007e0
10017ddc  mov     dword ptr [0x1014e588], esi
10017de2  mov     dword ptr [0x1014e510], ebp
10017de8  add     ebx, dword ptr [0x102bc9a8]
10017dee  fild    qword ptr [0x1014e588]
10017df4  mov     ebp, eax
10017df6  shr     eax, 1
10017df8  fmul    st(3)
10017dfa  fild    qword ptr [0x1014e510]
10017e00  and     dword ptr [0x10067974], eax
10017e06  and     ebp, 0x1f001f
10017e0c  and     ebx, dword ptr [0x1014e4e8]
10017e12  mov     dword ptr [0x1014e548], ebp
10017e18  fmul    st(3)
10017e1a  fild    dword ptr [0x1014e548]
10017e20  fmul    st(3)
10017e22  fxch    st(2)
10017e24  fadd    qword ptr [0x1014e5d0]
10017e2a  fxch    st(1)
10017e2c  fadd    qword ptr [0x1014e5d0]
10017e32  fxch    st(2)
10017e34  fadd    qword ptr [0x1014e5d0]
10017e3a  fxch    st(1)
10017e3c  fstp    qword ptr [0x1014e4b0]
10017e42  fstp    qword ptr [0x1014e500]
10017e48  mov     eax, dword ptr [0x1014e4b0]
10017e4d  mov     ebp, dword ptr [0x1014e500]
10017e53  fstp    qword ptr [0x1014e4b0]
10017e59  fadd    qword ptr [0x102bc960]
10017e5f  fistp   dword ptr [0x102bc988]
10017e65  fadd    qword ptr [0x102bc948]
10017e6b  fistp   dword ptr [0x102bc99c]
10017e71  fadd    qword ptr [0x102bc940]
10017e77  fistp   dword ptr [0x102bc9b8]
10017e7d  and     eax, 0xf800f800
10017e82  and     ebp, 0x1f001f
10017e88  mov     esi, dword ptr [0x1014e4b0]
10017e8e  or      ebp, eax
10017e90  fstp    dword ptr [0x1014e4b0]
10017e96  fstp    dword ptr [0x1014e500]
10017e9c  fstp    dword ptr [0x1014e4b0]
10017ea2  and     esi, 0x7e007e0
10017ea8  fld     dword ptr [0x102bc9d0]
10017eae  fld     dword ptr [0x102bc9d4]
10017eb4  or      ebp, esi
10017eb6  fld     dword ptr [0x102bc9c8]
10017ebc  fld     dword ptr [0x102bc9cc]
10017ec2  rol     ebp, 0x10
10017ec5  fld     dword ptr [0x102bc9c0]
10017ecb  fld     dword ptr [0x102bc9c4]
10017ed1  mov     eax, dword ptr [0x10067974]
10017ed6  mov     ecx, dword ptr [0x102bc9d8]
10017edc  mov     esi, dword ptr [0x102bc9d8]
10017ee2  add     ecx, dword ptr [0x102bc958]
10017ee8  shr     esi, 0x10
10017eeb  mov     dword ptr [0x102bc9d8], ecx
10017ef1  dec     eax
10017ef2  jl      0x10017f0b
10017ef4  mov     ecx, dword ptr [0x10067a04]
10017efa  cmp     si, word ptr [ecx + 0x1c]
10017efe  jle     0x10017f0b
10017f00  mov     dword ptr [edi + 0x1c], ebp
10017f03  mov     word ptr [ecx + 0x1c], si
10017f07  mov     word ptr [ecx + 0x1e], si
10017f0b  pop     ebp
10017f0c  fld     st(0)
10017f0e  fmul    st(4)
10017f10  fxch    st(1)
10017f12  fmul    st(2)
10017f14  add     edi, 0x20
10017f17  add     dword ptr [0x10067a04], 0x20
10017f1e  dec     dword ptr [0x102bc994]
10017f24  jne     0x1001721c
10017f2a  mov     esi, dword ptr [0x102bc968]
10017f30  cmp     dword ptr [0x102bc998], 0
10017f37  je      0x10018272
10017f3d  fstp    dword ptr [0x102bc9dc]
10017f43  fld     st(4)
10017f45  fmul    dword ptr [0x1014e5c4]
10017f4b  fld     st(5)
10017f4d  fadd    qword ptr [0x102bc980]
10017f53  fxch    st(1)
10017f55  fadd    qword ptr [0x102bc980]
10017f5b  fxch    st(1)
10017f5d  fstp    qword ptr [0x1014e4b0]
10017f63  fstp    qword ptr [0x1014e500]
10017f69  mov     ebx, dword ptr [0x1014e4b0]
10017f6f  mov     eax, dword ptr [0x1014e500]
10017f74  fld     st(5)
10017f76  fmul    dword ptr [0x1014e5b8]
10017f7c  add     ebx, dword ptr [0x1014e59c]
10017f82  add     eax, dword ptr [0x1014e4ec]
10017f88  mov     dword ptr [0x10067968], ebx
10017f8e  mov     dword ptr [0x102bc9a4], eax
10017f93  fld     st(6)
10017f95  fadd    qword ptr [0x102bc980]
10017f9b  fxch    st(1)
10017f9d  fadd    qword ptr [0x102bc980]
10017fa3  fxch    st(1)
10017fa5  fstp    qword ptr [0x1014e4b0]
10017fab  fstp    qword ptr [0x1014e500]
10017fb1  mov     ebx, dword ptr [0x1014e4b0]
10017fb7  mov     eax, dword ptr [0x1014e500]
10017fbc  fld     dword ptr [0x102bc9dc]
10017fc2  add     ebx, dword ptr [0x1014e4a8]
10017fc8  add     eax, dword ptr [0x1014e560]
10017fce  mov     dword ptr [0x1006796c], ebx
10017fd4  mov     dword ptr [0x102bc9bc], eax
10017fd9  dec     dword ptr [0x102bc998]
10017fdf  je      0x1001809f
10017fe5  fstp    dword ptr [0x102bc9dc]
10017feb  fstp    dword ptr [0x102bc9dc]
10017ff1  fstp    dword ptr [0x102bc9dc]
10017ff7  fstp    dword ptr [0x102bc9dc]
10017ffd  fstp    dword ptr [0x102bc9dc]
10018003  fild    dword ptr [ebp + 0x10]
10018006  fild    dword ptr [ebp + 0xc]
10018009  fld     dword ptr [0x1014e534]
1001800f  fld     dword ptr [0x1014e530]
10018015  fmul    st(2)
10018017  fld     dword ptr [0x1014e590]
1001801d  fld     dword ptr [0x1014e598]
10018023  fxch    st(3)
10018025  fmul    st(5)
10018027  fxch    st(2)
10018029  fadd    dword ptr [0x1014e584]
1001802f  fxch    st(3)
10018031  fmul    st(4)
10018033  fxch    st(2)
10018035  faddp   st(3)
10018037  fmul    st(4)
10018039  fxch    st(1)
1001803b  fadd    dword ptr [0x1014e570]
10018041  fld     dword ptr [0x1014e53c]
10018047  fmulp   st(4)
10018049  faddp   st(1)
1001804b  fld     dword ptr [0x1014e540]
10018051  fmulp   st(4)
10018053  fxch    st(2)
10018055  fadd    dword ptr [0x1014e518]
1001805b  faddp   st(3)
1001805d  fld1    
1001805f  fdiv    st(3)
10018061  fld     st(0)
10018063  fmul    st(3)
10018065  fxch    st(1)
10018067  fmul    st(2)
10018069  fsubr   st(5), st(0)
1001806b  fxch    st(1)
1001806d  fsubr   st(6), st(0)
1001806f  fxch    st(6)
10018071  fidiv   dword ptr [0x102bc998]
10018077  fadd    qword ptr [0x102bc980]
1001807d  fxch    st(5)
1001807f  fidiv   dword ptr [0x102bc998]
10018085  fadd    qword ptr [0x102bc980]
1001808b  fxch    st(5)
1001808d  fstp    qword ptr [0x102bc9b0]
10018093  fxch    st(4)
10018095  fstp    qword ptr [0x102bc9a8]
1001809b  fld     st(1)
1001809d  fld     st(2)
1001809f  mov     ebx, dword ptr [0x102bc9a4]
100180a5  cmp     ebx, dword ptr [0x1014e4bc]
100180ab  jle     0x100180bb
100180ad  mov     ecx, dword ptr [0x1014e4bc]
100180b3  mov     dword ptr [0x102bc9a4], ecx
100180b9  jmp     0x100180ca
100180bb  cmp     ebx, 0
100180be  jge     0x100180ca
100180c0  mov     dword ptr [0x102bc9a4], 0
100180ca  mov     eax, dword ptr [0x102bc9bc]
100180cf  cmp     eax, dword ptr [0x1014e4c0]
100180d5  jle     0x100180e5
100180d7  mov     ecx, dword ptr [0x1014e4c0]
100180dd  mov     dword ptr [0x102bc9bc], ecx
100180e3  jmp     0x100180f4
100180e5  cmp     eax, 0
100180e8  jge     0x100180f4
100180ea  mov     dword ptr [0x102bc9bc], 0
100180f4  fstp    dword ptr [0x102bc9c4]
100180fa  fstp    dword ptr [0x102bc9c0]
10018100  fstp    dword ptr [0x102bc9cc]
10018106  fstp    dword ptr [0x102bc9c8]
1001810c  fstp    dword ptr [0x102bc9d4]
10018112  fstp    dword ptr [0x102bc9d0]
10018118  mov     ebx, dword ptr [0x10067968]
1001811e  mov     edx, dword ptr [0x1006796c]
10018124  fild    dword ptr [0x102bc9b8]
1001812a  fild    dword ptr [0x102bc99c]
10018130  fild    dword ptr [0x102bc988]
10018136  mov     ecx, dword ptr [0x1014e5b4]
1001813c  add     edx, dword ptr [0x1014e550]
10018142  add     ebx, dword ptr [0x1014e4dc]
10018148  mov     eax, dword ptr [0x102bc9b0]
1001814d  shl     eax, cl
1001814f  mov     esi, dword ptr [0x102bc968]
10018155  shl     edx, cl
10018157  mov     dword ptr [0x102bc9b0], eax
1001815c  mov     eax, dword ptr [0x102bc958]
10018161  mov     ecx, dword ptr [0x102bc9d8]
10018167  sar     eax, 1
10018169  push    ebp
1001816a  mov     dword ptr [0x102bc958], eax
1001816f  mov     eax, edx
10018171  and     ebx, dword ptr [0x1014e4e8]
10018177  and     eax, dword ptr [0x1014e5a8]
1001817d  add     eax, ebx
1001817f  add     ebx, dword ptr [0x102bc9a8]
10018185  shr     eax, 0x10
10018188  add     edi, 2
1001818b  mov     ax, word ptr [esi + eax*2]
1001818f  add     edx, dword ptr [0x102bc9b0]
10018195  xor     eax, 0
10018198  mov     esi, eax
1001819a  mov     ebp, eax
1001819c  and     esi, 0xf800f800
100181a2  and     ebp, 0x7e007e0
100181a8  mov     dword ptr [0x1014e588], esi
100181ae  mov     dword ptr [0x1014e510], ebp
100181b4  fild    qword ptr [0x1014e588]
100181ba  mov     ebp, eax
100181bc  shr     eax, 1
100181be  fmul    st(3)
100181c0  fild    qword ptr [0x1014e510]
100181c6  and     ebp, 0x1f001f
100181cc  mov     dword ptr [0x10067974], eax
100181d1  mov     dword ptr [0x1014e548], ebp
100181d7  fmul    st(3)
100181d9  fild    dword ptr [0x1014e548]
100181df  fmul    st(3)
100181e1  fxch    st(2)
100181e3  fadd    qword ptr [0x1014e5d0]
100181e9  fxch    st(1)
100181eb  fadd    qword ptr [0x1014e5d0]
100181f1  fxch    st(2)
100181f3  fadd    qword ptr [0x1014e5d0]
100181f9  fxch    st(1)
100181fb  fstp    qword ptr [0x1014e4b0]
10018201  fstp    qword ptr [0x1014e500]
10018207  mov     eax, dword ptr [0x1014e4b0]
1001820c  mov     ebp, dword ptr [0x1014e500]
10018212  fstp    qword ptr [0x1014e4b0]
10018218  and     eax, 0xf800f800
1001821d  and     ebp, 0x1f001f
10018223  mov     esi, dword ptr [0x1014e4b0]
10018229  or      ebp, eax
1001822b  and     esi, 0x7e007e0
10018231  mov     eax, ecx
10018233  or      ebp, esi
10018235  shr     eax, 0x10
10018238  mov     esi, dword ptr [0x10067a04]
1001823e  dec     dword ptr [0x10067974]
10018244  jl      0x10018252
10018246  cmp     ax, word ptr [esi]
10018249  jle     0x10018252
1001824b  mov     word ptr [edi - 2], bp
1001824f  mov     word ptr [esi], ax
10018252  add     ecx, dword ptr [0x102bc958]
10018258  mov     esi, dword ptr [0x102bc968]
1001825e  add     dword ptr [0x10067a04], 2
10018265  dec     dword ptr [0x102bc998]
1001826b  jge     0x1001816f
10018271  pop     ebp
10018272  ffree   st(0)
10018274  ffree   st(1)
10018276  ffree   st(2)
10018278  ffree   st(3)
1001827a  ffree   st(4)
1001827c  ffree   st(5)
1001827e  ffree   st(6)
10018280  pop     edi
10018281  pop     esi
10018282  pop     ecx
10018283  pop     ebx
10018284  pop     edi
10018285  pop     esi
10018286  pop     ebx
10018287  pop     ebp
10018288  ret     

; ---- sub_10018290  0x10018290, 115 bytes
10018290  sub     esp, 0xc
10018293  mov     eax, dword ptr [edx]
10018295  mov     dword ptr [esp], eax
10018299  mov     eax, dword ptr [edx + 4]
1001829c  mov     edx, dword ptr [edx + 8]
1001829f  mov     dword ptr [esp + 4], eax
100182a3  mov     dword ptr [esp + 8], edx
100182a7  mov     eax, dword ptr [esp + 0x10]
100182ab  fld     dword ptr [esp + 8]
100182af  fmul    dword ptr [ecx + 8]
100182b2  fld     dword ptr [esp + 4]
100182b6  fmul    dword ptr [ecx + 4]
100182b9  faddp   st(1)
100182bb  fld     dword ptr [esp]
100182bf  fmul    dword ptr [ecx]
100182c1  faddp   st(1)
100182c3  fstp    dword ptr [eax]
100182c5  fld     dword ptr [esp + 8]
100182c9  fmul    dword ptr [ecx + 0x14]
100182cc  fld     dword ptr [esp + 4]
100182d0  fmul    dword ptr [ecx + 0x10]
100182d3  faddp   st(1)
100182d5  fld     dword ptr [esp]
100182d9  fmul    dword ptr [ecx + 0xc]
100182dc  faddp   st(1)
100182de  fstp    dword ptr [eax + 4]
100182e1  fld     dword ptr [esp + 8]
100182e5  fmul    dword ptr [ecx + 0x20]
100182e8  fld     dword ptr [esp + 4]
100182ec  fmul    dword ptr [ecx + 0x1c]
100182ef  faddp   st(1)
100182f1  fld     dword ptr [esp]
100182f5  fmul    dword ptr [ecx + 0x18]
100182f8  faddp   st(1)
100182fa  fstp    dword ptr [eax + 8]
100182fd  add     esp, 0xc
10018300  ret     4
