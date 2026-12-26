; void CLevelEditor::SaveScenery()
=== B 428e30 (A 0x429930 ('void CLevelEditor::SaveScenery()', 'game/leveleditor.cpp', 'FUNCTION'))
         428e30  mov eax, fs:[0]
         428e36  push -1
         428e38  push <b4e6579>
         428e3d  push eax
         428e3e  mov eax, [<CObjectList g_objectList>]
         428e43  mov fs:[0], esp
         428e4a  sub esp, 0x2ac
         428e50  test eax, eax
         428e52  push ebx
         428e53  push ebp
         428e54  push esi
         428e55  push edi
         428e56  mov ebp, ecx
         428e58  je L4290dd
         428e5e  mov eax, [ebp + 0x24]
         428e61  lea edi, [ebp + 0x24]
         428e64  push <a50ace0>
         428e69  push eax
         428e6a  call <__mbscmp>
         428e6f  add esp, 8
         428e72  test eax, eax
         428e74  je L4290dd
         428e7a  mov ecx, [<CObjectList g_objectList>]
         428e80  push 0
         428e82  call <void CScenery::EnableAmbientSounds>
         428e87  mov ecx, [<CGame* g_game>]
         428e8d  mov ebx, 1
         428e92  push ebx
         428e93  call <void CGame::SetPaused>
         428e98  mov ecx, [<MEInputDevice* g_activeInput>]
         428e9e  push 0
         428ea0  mov eax, [ecx]
         428ea2  call [eax + 0xc]
         428ea5  mov ecx, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         428eab  push ebx
         428eac  mov edx, [ecx]
         428eae  call [edx + 0x44]
         428eb1  mov eax, [ebp + 0x28]
         428eb4  lea esi, [ebp + 0x28]
         428eb7  push <a50ace0>
         428ebc  push eax
         428ebd  call <__mbscmp>
         428ec2  add esp, 8
         428ec5  test eax, eax
         428ec7  jne L428ecd
         428ec9  xor ecx, ecx
         428ecb  jmp L428ecf
L428ecd: 428ecd  mov ecx, [esi]
L428ecf: 428ecf  mov eax, [<a51fecc>]
         428ed4  push eax
         428ed5  mov eax, [<static CString g_sceneryFilter>]
         428eda  push eax
         428edb  push 0x180e
         428ee0  push ecx
         428ee1  push '.iff'
         428ee6  push 0
         428ee8  lea ecx, [esp + 0xdc]
         428eef  call <??0CFileDialog@@QAE@HPBD0K0PAVCWnd@@@Z>
         428ef4  push edi
         428ef5  lea ecx, [esp + 0x18]
         428ef9  mov [esp + 0x2c8], 0
         428f04  call <??0CString@@QAE@ABV0@@Z>
         428f09  mov ecx, [esp + 0x14]
         428f0d  mov b.[esp + 0x2c4], bl
         428f14  mov [esp + 0x14c], ecx
         428f1b  lea ecx, [esp + 0xc4]
         428f22  call <?DoModal@CFileDialog@@UAEHXZ>
         428f27  cmp eax, ebx
         428f29  jne L429071
         428f2f  push ecx
         428f30  lea ecx, [esp + 0xc8]
         428f37  mov edx, esp
         428f39  mov [esp + 0x14], esp
         428f3d  push edx
         428f3e  call <?GetPathName@CFileDialog@@QBE?AVCString@@XZ>
         428f43  lea eax, [esp + 0x14]
         428f47  push eax
         428f48  call <CString MEGetFolder>
         428f4d  add esp, 8
         428f50  push eax
         428f51  mov ecx, edi
         428f53  mov b.[esp + 0x2c8], 2
         428f5b  call <??4CString@@QAEABV0@ABV0@@Z>
         428f60  lea ecx, [esp + 0x10]
         428f64  mov b.[esp + 0x2c4], bl
         428f6b  call <??1CString@@QAE@XZ>
         428f70  push ecx
         428f71  mov ecx, esp
         428f73  mov [esp + 0x14], esp
         428f77  push ecx
         428f78  lea ecx, [esp + 0xcc]
         428f7f  call <?GetPathName@CFileDialog@@QBE?AVCString@@XZ>
         428f84  lea edx, [esp + 0x14]
         428f88  push edx
         428f89  call <CString MEGetFileName>
         428f8e  add esp, 8
         428f91  push eax
         428f92  mov ecx, esi
         428f94  mov b.[esp + 0x2c8], 3
         428f9c  call <??4CString@@QAEABV0@ABV0@@Z>
         428fa1  lea ecx, [esp + 0x10]
         428fa5  mov b.[esp + 0x2c4], bl
         428fac  call <??1CString@@QAE@XZ>
         428fb1  lea eax, [esp + 0x10]
         428fb5  lea ecx, [esp + 0xc4]
         428fbc  push eax
         428fbd  call <?GetPathName@CFileDialog@@QBE?AVCString@@XZ>
         428fc2  mov eax, [eax]
         428fc4  mov esi, [<CObjectList g_objectList>]
         428fca  push ebx
         428fcb  push 0
         428fcd  push eax
         428fce  lea ecx, [esp + 0x28]
         428fd2  mov b.[esp + 0x2d0], 4
         428fda  call <MEIFFOStream::MEIFFOStream>
         428fdf  mov ecx, [esp + 0x1c]
         428fe3  mov b.[esp + 0x2c4], 5
         428feb  mov edx, [ecx + 4]
         428fee  mov eax, [esp + edx + 0x20]
         428ff2  test eax, eax
         428ff4  je L42900b
         428ff6  lea eax, [esp + 0x90]
         428ffd  mov [esp + 0x18], eax
         429001  mov b.[esp + 0x2c4], 6
         429009  jmp L42902c
L42900b: 42900b  lea ecx, [esp + 0x1c]
         42900f  push esi
         429010  push ecx
         429011  call <void WriteScenery>
         429016  lea edx, [esp + 0x98]
         42901d  add esp, 8
         429020  mov [esp + 0x18], edx
         429024  mov b.[esp + 0x2c4], 7
L42902c: 42902c  lea ecx, [esp + 0x7c]
         429030  call <??1?$_Tree@PAXU?$pair@QAXK@std@@U_Kfn@?$map@PAXKU?$less@PAX@std@@V?$al>
         429035  lea ecx, [esp + 0x74]
         429039  mov b.[esp + 0x2c4], 4
         429041  call <std::basic_ofstream<char,std::char_traits<char> >::~basic_ofstream<cha>
         429046  lea ecx, [esp + 0x90]
         42904d  mov [esp + 0x90], <class std::basic_ios<char, struct std::char_traits<char>>>
         429058  call <??1ios_base@std@@UAE@XZ>
         42905d  lea ecx, [esp + 0x10]
         429061  mov b.[esp + 0x2c4], bl
         429068  call <??1CString@@QAE@XZ>
         42906d  mov b.[ebp + 0x20], 0
L429071: 429071  mov ecx, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         429077  push 0
         429079  mov eax, [ecx]
         42907b  call [eax + 0x44]
         42907e  mov ecx, [<MEInputDevice* g_activeInput>]
         429084  push ebx
         429085  mov edx, [ecx]
         429087  call [edx + 0xc]
         42908a  mov ecx, [<CGame* g_game>]
         429090  push 0
         429092  call <void CGame::SetPaused>
         429097  lea ecx, [esp + 0x14]
         42909b  mov [ebp + 8], 0xfa
         4290a2  mov b.[esp + 0x2c4], 0
         4290aa  call <??1CString@@QAE@XZ>
         4290af  lea ecx, [esp + 0x170]
         4290b6  mov [esp + 0x2c4], 8
         4290c1  call <??1CString@@QAE@XZ>
         4290c6  lea ecx, [esp + 0xc4]
         4290cd  mov [esp + 0x2c4], 0xffffffff
         4290d8  call <??1CDialog@@UAE@XZ>
L4290dd: 4290dd  mov ecx, [esp + 0x2bc]
         4290e4  pop edi
         4290e5  pop esi
         4290e6  pop ebp
         4290e7  mov fs:[0], ecx
         4290ee  pop ebx
         4290ef  add esp, 0x2b8
         4290f5  ret
