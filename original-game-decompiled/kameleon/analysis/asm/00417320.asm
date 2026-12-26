; void CCharacterMenu::ShowValues()
=== B 417320 (A 0x416820 ('void CCharacterMenu::ShowValues()', 'game/charactermenu.cpp', 'FUNCTION'))
         417320  mov eax, fs:[0]
         417326  push -1
         417328  push <b4e54a3>
         41732d  push eax
         41732e  mov fs:[0], esp
         417335  sub esp, 0x30
         417338  push ebx
         417339  push ebp
         41733a  lea ebp, [ecx + 0x78]
         41733d  push esi
         41733e  push edi
         41733f  mov ecx, [ebp]
         417342  test ecx, ecx
         417344  je L417366
         417346  call <void CTextBoxControl::Close>
         41734b  cmp [ebp], 0
         41734f  je L417366
         417351  mov ecx, ebp
         417353  call <MERefPtr<MEReferencable>::Clear>
         417358  mov ecx, ebp
         41735a  mov [ebp], 0
         417361  call <void CRefHolder::AddRefHolder>
L417366: 417366  mov al, 0xff
         417368  push 0x198
         41736d  mov [esp + 0x34], 0x3cf5c28f
         417375  mov [esp + 0x38], 0x3d4ccccd
         41737d  mov [esp + 0x2c], 0x3d23d70a
         417385  mov [esp + 0x30], 0x3d75c28f
         41738d  mov b.[esp + 0x1a], 0x7d
         417392  mov b.[esp + 0x19], 0xad
         417397  mov b.[esp + 0x18], al
         41739b  mov b.[esp + 0x1b], al
         41739f  call <??2@YAPAXI@Z>
         4173a4  add esp, 4
         4173a7  mov [esp + 0x18], eax
         4173ab  test eax, eax
         4173ad  mov [esp + 0x48], 0
         4173b5  je L4173db
         4173b7  lea ecx, [esp + 0x28]
         4173bb  lea edx, [esp + 0x30]
         4173bf  push ecx
         4173c0  push edx
         4173c1  push 'Media\\textures\\Font_Shadow.bmp'
         4173c6  push 'textbox_alpha.bmp'
         4173cb  push 'textbox.bmp'
         4173d0  mov ecx, eax
         4173d2  call <CTextBoxControl::CTextBoxControl>
         4173d7  mov esi, eax
         4173d9  jmp L4173dd
L4173db: 4173db  xor esi, esi
L4173dd: 4173dd  mov eax, [ebp]
         4173e0  or ebx, 0xffffffff
         4173e3  cmp eax, esi
         4173e5  mov [esp + 0x48], ebx
         4173e9  je L4173fc
         4173eb  mov ecx, ebp
         4173ed  call <MERefPtr<MEReferencable>::Clear>
         4173f2  mov ecx, ebp
         4173f4  mov [ebp], esi
         4173f7  call <void CRefHolder::AddRefHolder>
L4173fc: 4173fc  mov eax, [ebp]
         4173ff  push 0
         417401  push 0
         417403  push 0x3c9ba5e3
         417408  mov [eax + 0x124], 0xbb449ba6
         417412  mov eax, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         417417  mov ecx, [ebp]
         41741a  mov edx, [eax + 0x28]
         41741d  mov edi, [eax + 0x20]
         417420  mov esi, [eax + 0x1c]
         417423  sub edx, edi
         417425  mov [esp + 0x24], edx
         417429  mov edx, [eax + 0x24]
         41742c  fild [esp + 0x24]
         417430  sub edx, esi
         417432  mov [esp + 0x24], edx
         417436  fidiv [esp + 0x24]
         41743a  mov [esp + 0x24], 0x3c19999a
         417442  mov eax, [esp + 0x24]
         417446  mov [ecx + 0xcc], eax
         41744c  fdivr [{0.009375}]
         417452  fstp [esp + 0x28]
         417456  mov edx, [esp + 0x28]
         41745a  mov [ecx + 0xd0], edx
         417460  mov ecx, [ebp]
         417463  call <void CTextBoxControl::AddColumn>
         417468  mov ecx, [ebp]
         41746b  push 0
         41746d  push 0
         41746f  push 0x3e2f1aa0
         417474  call <void CTextBoxControl::AddColumn>
         417479  mov ecx, [ebp]
         41747c  push 0
         41747e  push 0
         417480  push 0x3c9ba5e3
         417485  call <void CTextBoxControl::AddColumn>
         41748a  mov ecx, [ebp]
         41748d  push 0
         41748f  push 0
         417491  push 0x3de978d5
         417496  call <void CTextBoxControl::AddColumn>
         41749b  mov ecx, [ebp]
         41749e  push 0
         4174a0  push 0
         4174a2  push 0x3c9ba5e3
         4174a7  call <void CTextBoxControl::AddColumn>
         4174ac  mov ecx, [ebp]
         4174af  push 0
         4174b1  push 2
         4174b3  push 0x3f11eb85
         4174b8  call <void CTextBoxControl::AddColumn>
         4174bd  mov ecx, [ebp]
         4174c0  push 0
         4174c2  push 0
         4174c4  push 0x3c9ba5e3
         4174c9  call <void CTextBoxControl::AddColumn>
         4174ce  mov ecx, [ebp]
         4174d1  lea eax, [esp + 0x14]
         4174d5  push 1
         4174d7  lea edx, [esp + 0x18]
         4174db  push eax
         4174dc  push edx
         4174dd  call <void CTextBoxControl::AddRow>
         4174e2  mov ecx, [ebp]
         4174e5  lea eax, [esp + 0x14]
         4174e9  push 1
         4174eb  lea edx, [esp + 0x18]
         4174ef  push eax
         4174f0  push edx
         4174f1  call <void CTextBoxControl::AddRow>
         4174f6  mov ecx, [ebp]
         4174f9  lea eax, [esp + 0x14]
         4174fd  push 1
         4174ff  lea edx, [esp + 0x18]
         417503  push eax
         417504  push edx
         417505  call <void CTextBoxControl::AddRow>
         41750a  push 0x2755
         41750f  mov ecx, <CStringTable g_stringTable; // name guessed>
         417514  call <const char* CStringTable::GetString>
         417519  mov esi, eax
         41751b  mov al, b.[esp + 0x13]
         41751f  push 0
         417521  lea ecx, [esp + 0x1c]
         417525  mov b.[esp + 0x1c], al
         417529  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         41752e  mov edi, esi
         417530  mov ecx, ebx
         417532  xor eax, eax
         417534  repne scasb al, b.es:[edi]
         417536  not ecx
         417538  dec ecx
         417539  push ecx
         41753a  push esi
         41753b  lea ecx, [esp + 0x20]
         41753f  call <?assign@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@Q>
         417544  mov ecx, [ebp]
         417547  lea edx, [esp + 0x18]
         41754b  push edx
         41754c  push 0
         41754e  push 1
         417550  mov [esp + 0x54], 1
         417558  call <void CTextBoxControl::SetCell>
         41755d  push 1
         41755f  lea ecx, [esp + 0x1c]
         417563  mov [esp + 0x4c], ebx
         417567  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         41756c  push 0x2756
         417571  mov ecx, <CStringTable g_stringTable; // name guessed>
         417576  call <const char* CStringTable::GetString>
         41757b  mov esi, eax
         41757d  mov al, b.[esp + 0x13]
         417581  push 0
         417583  lea ecx, [esp + 0x1c]
         417587  mov b.[esp + 0x1c], al
         41758b  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         417590  mov edi, esi
         417592  mov ecx, ebx
         417594  xor eax, eax
         417596  push 1
         417598  repne scasb al, b.es:[edi]
         41759a  not ecx
         41759c  dec ecx
         41759d  mov ebx, ecx
         41759f  lea ecx, [esp + 0x1c]
         4175a3  push ebx
         4175a4  call <?_Grow@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         4175a9  test al, al
         4175ab  je L4175cb
         4175ad  mov edi, [esp + 0x1c]
         4175b1  mov ecx, ebx
         4175b3  mov edx, ecx
         4175b5  push ebx
         4175b6  shr ecx, 2
         4175b9  rep movsd es:[edi], [esi]
         4175bb  mov ecx, edx
         4175bd  and ecx, 3
         4175c0  rep movsb b.es:[edi], b.[esi]
         4175c2  lea ecx, [esp + 0x1c]
         4175c6  call <?_Eos@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AAE>
L4175cb: 4175cb  mov ecx, [ebp]
         4175ce  lea eax, [esp + 0x18]
         4175d2  push eax
         4175d3  push 1
         4175d5  push 1
         4175d7  mov [esp + 0x54], 2
         4175df  call <void CTextBoxControl::SetCell>
         4175e4  push 1
         4175e6  lea ecx, [esp + 0x1c]
         4175ea  mov [esp + 0x4c], 0xffffffff
         4175f2  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         4175f7  push 0x2757
         4175fc  mov ecx, <CStringTable g_stringTable; // name guessed>
         417601  call <const char* CStringTable::GetString>
         417606  mov cl, b.[esp + 0x13]
         41760a  push 0
         41760c  mov b.[esp + 0x1c], cl
         417610  lea ecx, [esp + 0x1c]
         417614  mov esi, eax
         417616  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         41761b  mov edi, esi
         41761d  or ecx, 0xffffffff
         417620  xor eax, eax
         417622  push 1
         417624  repne scasb al, b.es:[edi]
         417626  not ecx
         417628  dec ecx
         417629  mov ebx, ecx
         41762b  lea ecx, [esp + 0x1c]
         41762f  push ebx
         417630  call <?_Grow@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         417635  test al, al
         417637  je L417657
         417639  mov edi, [esp + 0x1c]
         41763d  mov ecx, ebx
         41763f  mov edx, ecx
         417641  push ebx
         417642  shr ecx, 2
         417645  rep movsd es:[edi], [esi]
         417647  mov ecx, edx
         417649  and ecx, 3
         41764c  rep movsb b.es:[edi], b.[esi]
         41764e  lea ecx, [esp + 0x1c]
         417652  call <?_Eos@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AAE>
L417657: 417657  mov ecx, [ebp]
         41765a  lea eax, [esp + 0x18]
         41765e  push eax
         41765f  push 2
         417661  push 1
         417663  mov [esp + 0x54], 3
         41766b  call <void CTextBoxControl::SetCell>
         417670  push 1
         417672  lea ecx, [esp + 0x1c]
         417676  mov [esp + 0x4c], 0xffffffff
         41767e  call <?_Tidy@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AA>
         417683  mov ecx, [ebp]
         417686  lea edx, [esp + 0x38]
         41768a  push edx
         41768b  call <MEVector2 CTextBoxControl::GetSize>
         417690  fld [{1}]
         417696  fsub [eax + 4]
         417699  fsub [{0.025}]
         41769f  mov eax, [ebp]
         4176a2  mov [esp + 0x18], 0x3ccccccd
         4176aa  mov ecx, [esp + 0x18]
         4176ae  fstp [esp + 0x1c]
         4176b2  mov edx, [esp + 0x1c]
         4176b6  mov [eax + 0xa8], ecx
         4176bc  mov [eax + 0xac], edx
         4176c2  mov b.[eax + 0xb0], 1
         4176c9  mov ecx, [ebp]
         4176cc  call <void CTextBoxControl::Open>
         4176d1  mov eax, [ebp]
         4176d4  mov ecx, [<MEWorld* g_world; // name guessed>]
         4176da  push eax
         4176db  call <void MEContainerControl::AddChild>
         4176e0  mov ecx, [esp + 0x40]
         4176e4  pop edi
         4176e5  pop esi
         4176e6  pop ebp
         4176e7  pop ebx
         4176e8  mov fs:[0], ecx
         4176ef  add esp, 0x3c
         4176f2  ret
