; void CLevelEditor::SaveStage()
=== B 429470 (A 0x42a040 ('void CLevelEditor::SaveStage()', 'game/leveleditor.cpp', 'FUNCTION'))
         429470  mov eax, fs:[0]
         429476  push -1
         429478  push <b4e666e>
         42947d  push eax
         42947e  mov eax, [<a51fc7c>]
         429483  mov fs:[0], esp
         42948a  sub esp, 0x2ac
         429490  test eax, eax
         429492  push esi
         429493  push edi
         429494  mov edi, ecx
         429496  je L4296d0
         42949c  mov eax, [edi + 0x24]
         42949f  push <a50ace0>
         4294a4  push eax
         4294a5  call <__mbscmp>
         4294aa  add esp, 8
         4294ad  test eax, eax
         4294af  je L4296d0
         4294b5  mov ecx, [<CGame* g_game>]
         4294bb  push 1
         4294bd  call <void CGame::SetPaused>
         4294c2  mov ecx, [<MEInputDevice* g_activeInput>]
         4294c8  push 0
         4294ca  mov eax, [ecx]
         4294cc  call [eax + 0xc]
         4294cf  mov ecx, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         4294d5  push 1
         4294d7  mov edx, [ecx]
         4294d9  call [edx + 0x44]
         4294dc  mov eax, [edi + 0x30]
         4294df  lea esi, [edi + 0x30]
         4294e2  push <a50ace0>
         4294e7  push eax
         4294e8  call <__mbscmp>
         4294ed  add esp, 8
         4294f0  test eax, eax
         4294f2  jne L4294f8
         4294f4  xor ecx, ecx
         4294f6  jmp L4294fa
L4294f8: 4294f8  mov ecx, [esi]
L4294fa: 4294fa  mov eax, [<a51fecc>]
         4294ff  push eax
         429500  mov eax, [<static CString g_stageFilter>]
         429505  push eax
         429506  push 0x180e
         42950b  push ecx
         42950c  push '.iff'
         429511  push 0
         429513  lea ecx, [esp + 0xd4]
         42951a  call <??0CFileDialog@@QAE@HPBD0K0PAVCWnd@@@Z>
         42951f  lea ecx, [edi + 0x2c]
         429522  mov [esp + 0x2bc], 0
         42952d  push ecx
         42952e  lea ecx, [esp + 0x10]
         429532  call <??0CString@@QAE@ABV0@@Z>
         429537  mov edx, [esp + 0xc]
         42953b  lea ecx, [esp + 0xbc]
         429542  mov b.[esp + 0x2bc], 1
         42954a  mov [esp + 0x144], edx
         429551  call <?DoModal@CFileDialog@@UAEHXZ>
         429556  cmp eax, 1
         429559  jne L429663
         42955f  push ecx
         429560  lea ecx, [esp + 0xc0]
         429567  mov eax, esp
         429569  mov [esp + 0xc], esp
         42956d  push eax
         42956e  call <?GetPathName@CFileDialog@@QBE?AVCString@@XZ>
         429573  lea ecx, [esp + 0xc]
         429577  push ecx
         429578  call <CString MEGetFileName>
         42957d  add esp, 8
         429580  push eax
         429581  mov ecx, esi
         429583  mov b.[esp + 0x2c0], 2
         42958b  call <??4CString@@QAEABV0@ABV0@@Z>
         429590  lea ecx, [esp + 8]
         429594  mov b.[esp + 0x2bc], 1
         42959c  call <??1CString@@QAE@XZ>
         4295a1  lea edx, [esp + 8]
         4295a5  lea ecx, [esp + 0xbc]
         4295ac  push edx
         4295ad  call <?GetPathName@CFileDialog@@QBE?AVCString@@XZ>
         4295b2  mov eax, [eax]
         4295b4  mov esi, [<a51fc7c>]
         4295ba  push 1
         4295bc  push 0
         4295be  push eax
         4295bf  lea ecx, [esp + 0x20]
         4295c3  mov b.[esp + 0x2c8], 3
         4295cb  call <MEIFFOStream::MEIFFOStream>
         4295d0  mov eax, [esp + 0x14]
         4295d4  mov b.[esp + 0x2bc], 4
         4295dc  mov ecx, [eax + 4]
         4295df  mov eax, [esp + ecx + 0x18]
         4295e3  test eax, eax
         4295e5  je L4295fc
         4295e7  lea edx, [esp + 0x88]
         4295ee  mov [esp + 0x10], edx
         4295f2  mov b.[esp + 0x2bc], 5
         4295fa  jmp L42961d
L4295fc: 4295fc  lea eax, [esp + 0x14]
         429600  push esi
         429601  push eax
         429602  call <void WriteStage>
         429607  lea ecx, [esp + 0x90]
         42960e  add esp, 8
         429611  mov [esp + 0x10], ecx
         429615  mov b.[esp + 0x2bc], 6
L42961d: 42961d  lea ecx, [esp + 0x74]
         429621  call <??1?$_Tree@PAXU?$pair@QAXK@std@@U_Kfn@?$map@PAXKU?$less@PAX@std@@V?$al>
         429626  lea ecx, [esp + 0x6c]
         42962a  mov b.[esp + 0x2bc], 3
         429632  call <std::basic_ofstream<char,std::char_traits<char> >::~basic_ofstream<cha>
         429637  lea ecx, [esp + 0x88]
         42963e  mov [esp + 0x88], <class std::basic_ios<char, struct std::char_traits<char>>>
         429649  call <??1ios_base@std@@UAE@XZ>
         42964e  lea ecx, [esp + 8]
         429652  mov b.[esp + 0x2bc], 1
         42965a  call <??1CString@@QAE@XZ>
         42965f  mov b.[edi + 0x21], 0
L429663: 429663  mov ecx, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         429669  push 0
         42966b  mov edx, [ecx]
         42966d  call [edx + 0x44]
         429670  mov ecx, [<MEInputDevice* g_activeInput>]
         429676  push 1
         429678  mov eax, [ecx]
         42967a  call [eax + 0xc]
         42967d  mov ecx, [<CGame* g_game>]
         429683  push 0
         429685  call <void CGame::SetPaused>
         42968a  lea ecx, [esp + 0xc]
         42968e  mov [edi + 8], 0xfa
         429695  mov b.[esp + 0x2bc], 0
         42969d  call <??1CString@@QAE@XZ>
         4296a2  lea ecx, [esp + 0x168]
         4296a9  mov [esp + 0x2bc], 7
         4296b4  call <??1CString@@QAE@XZ>
         4296b9  lea ecx, [esp + 0xbc]
         4296c0  mov [esp + 0x2bc], 0xffffffff
         4296cb  call <??1CDialog@@UAE@XZ>
L4296d0: 4296d0  mov ecx, [esp + 0x2b4]
         4296d7  pop edi
         4296d8  mov fs:[0], ecx
         4296df  pop esi
         4296e0  add esp, 0x2b8
         4296e6  ret
