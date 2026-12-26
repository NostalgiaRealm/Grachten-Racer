; void CLevelEditor::PlaceBoat(const MEVector2* p_point, const MEVector2* p_direction)
=== B 42a410 (A 0x42b0b0 ('void CLevelEditor::PlaceBoat(const MEVector2* p_point, const MEVector2* p_direction)', 'game/leveleditor.cpp', 'FUNCTION'))
         42a410  push -1
         42a412  push <b4e6825>
         42a417  mov eax, fs:[0]
         42a41d  push eax
         42a41e  mov fs:[0], esp
         42a425  sub esp, 0x250
         42a42b  push ebx
         42a42c  push ebp
         42a42d  mov ebp, ecx
         42a42f  xor ebx, ebx
         42a431  push esi
         42a432  push ebx
         42a433  mov ecx, [ebp + 0x4c]
         42a436  mov [esp + 0x14], ebx
         42a43a  mov eax, [ecx]
         42a43c  call [eax + 0x44]
         42a43f  mov eax, [ebp + 0x48]
         42a442  mov b.[eax + 0xa4], 1
         42a449  mov eax, [ebp + 0x4c]
         42a44c  mov b.[eax + 0xa4], bl
         42a452  mov eax, [ebp + 0x50]
         42a455  mov b.[eax + 0x19], 1
         42a459  mov ecx, [ebp + 0x58]
         42a45c  cmp ecx, ebx
         42a45e  je L42a469
         42a460  mov edx, [ebp + 0x48]
         42a463  push edx
         42a464  call <void CInGameInfoControl::SetTarget>
L42a469: 42a469  mov ecx, [ebp + 0x54]
         42a46c  cmp ecx, ebx
         42a46e  je L42a478
         42a470  mov eax, [ecx]
         42a472  call [eax + 4]
         42a475  mov [ebp + 0x54], ebx
L42a478: 42a478  lea ecx, [esp + 0x34]
         42a47c  call <METransform::METransform>
         42a481  mov esi, [esp + 0x270]
         42a488  mov ecx, esi
         42a48a  call <float MEVector2::LengthSquared>
         42a48f  fsqrt
         42a491  lea edx, [esp + 0x18]
         42a495  fstp [esp + 0xc]
         42a499  mov ecx, [esp + 0xc]
         42a49d  push ecx
         42a49e  push edx
         42a49f  mov ecx, esi
         42a4a1  call <MEVector2 MEVector2::operator/>
         42a4a6  fld [esp + 0x18]
         42a4aa  fchs
         42a4ac  fld [esp + 0x1c]
         42a4b0  fstp [esp + 0x34]
         42a4b4  lea edx, [esp + 0x24]
         42a4b8  mov [esp + 0x44], 0
         42a4c0  fstp [esp + 0x54]
         42a4c4  fld [esp + 0x18]
         42a4c8  fld [esp + 0x1c]
         42a4cc  fstp [esp + 0x2c]
         42a4d0  mov eax, [esp + 0x2c]
         42a4d4  push edx
         42a4d5  fstp [esp + 0x40]
         42a4d9  mov [esp + 0x60], eax
         42a4dd  mov eax, [esp + 0x270]
         42a4e4  mov [esp + 0x3c], 0
         42a4ec  mov [esp + 0x4c], 0x3f800000
         42a4f4  mov ecx, [eax]
         42a4f6  mov [esp + 0x5c], 0
         42a4fe  fld [eax + 4]
         42a501  mov [esp + 0x28], ecx
         42a505  lea ecx, [esp + 0x38]
         42a509  fstp [esp + 0x30]
         42a50d  mov [esp + 0x50], 0
         42a515  mov [esp + 0x2c], 0
         42a51d  call <void METransform::SetPosition>
         42a522  mov ecx, [<CGame* g_game>]
         42a528  push 1
         42a52a  call <void CGame::SetPaused>
         42a52f  mov ecx, [<MEInputDevice* g_activeInput>]
         42a535  push ebx
         42a536  mov eax, [ecx]
         42a538  call [eax + 0xc]
         42a53b  mov ecx, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         42a541  push 1
         42a543  mov edx, [ecx]
         42a545  call [edx + 0x44]
         42a548  mov eax, [<a51fecc>]
         42a54d  lea ecx, [esp + 0x64]
         42a551  push eax
         42a552  mov eax, [<static CString g_boatFilter>]
         42a557  push eax
         42a558  push 0x180e
         42a55d  push ebx
         42a55e  push '.bct'
         42a563  push 1
         42a565  call <??0CFileDialog@@QAE@HPBD0K0PAVCWnd@@@Z>
         42a56a  lea ecx, [esp + 0xc]
         42a56e  mov [esp + 0x264], ebx
         42a575  push ecx
         42a576  call <CString GetModulePath>
         42a57b  add esp, 4
         42a57e  push <static CString g_mediaBoats>
         42a583  lea edx, [esp + 0x18]
         42a587  push eax
         42a588  push edx
         42a589  mov b.[esp + 0x270], 1
         42a591  call <??H@YG?AVCString@@ABV0@0@Z>
         42a596  lea ecx, [esp + 0xc]
         42a59a  mov b.[esp + 0x264], 3
         42a5a2  call <??1CString@@QAE@XZ>
         42a5a7  mov eax, [esp + 0x14]
         42a5ab  lea ecx, [esp + 0x64]
         42a5af  mov [esp + 0xec], eax
         42a5b6  call <?DoModal@CFileDialog@@UAEHXZ>
         42a5bb  cmp eax, 1
         42a5be  jne L42a6ba
         42a5c4  push edi
         42a5c5  push 0x18c
         42a5ca  call <??2@YAPAXI@Z>
         42a5cf  mov edi, eax
         42a5d1  add esp, 4
         42a5d4  mov [esp + 0x34], edi
         42a5d8  cmp edi, ebx
         42a5da  mov b.[esp + 0x268], 4
         42a5e2  je L42a647
         42a5e4  push 0x10
         42a5e6  call <??2@YAPAXI@Z>
         42a5eb  mov esi, eax
         42a5ed  add esp, 4
         42a5f0  mov [esp + 0x14], esi
         42a5f4  cmp esi, ebx
         42a5f6  mov b.[esp + 0x268], 5
         42a5fe  je L42a612
         42a600  mov ecx, esi
         42a602  call <CController::CController>
         42a607  mov [esi + 8], ebx
         42a60a  mov [esi], <class CUserController : public CController {>
         42a610  jmp L42a614
L42a612: 42a612  xor esi, esi
L42a614: 42a614  lea ecx, [esp + 0x24]
         42a618  mov b.[esp + 0x268], 4
         42a620  push ecx
         42a621  lea ecx, [esp + 0x6c]
         42a625  mov [esp + 0x18], 1
         42a62d  call <?GetPathName@CFileDialog@@QBE?AVCString@@XZ>
         42a632  mov eax, [eax]
         42a634  push esi
         42a635  push eax
         42a636  mov ecx, edi
         42a638  mov b.[esp + 0x270], 6
         42a640  call <CBoatControl::CBoatControl>
         42a645  jmp L42a649
L42a647: 42a647  xor eax, eax
L42a649: 42a649  mov [ebp + 0x54], eax
         42a64c  mov al, b.[esp + 0x14]
         42a650  test al, 1
         42a652  mov [esp + 0x268], 3
         42a65d  je L42a668
         42a65f  lea ecx, [esp + 0x24]
         42a663  call <??1CString@@QAE@XZ>
L42a668: 42a668  mov eax, [ebp + 0x54]
         42a66b  mov ecx, 0xc
         42a670  lea esi, [esp + 0x38]
         42a674  lea edi, [eax + 0x64]
         42a677  rep movsd es:[edi], [esi]
         42a679  mov edx, [ebp + 0x54]
         42a67c  mov ecx, [<MEWorld* g_world; // name guessed>]
         42a682  push edx
         42a683  call <void MEContainerControl::AddChild>
         42a688  mov eax, [ebp + 0x48]
         42a68b  mov b.[eax + 0xa4], bl
         42a691  mov eax, [ebp + 0x4c]
         42a694  mov b.[eax + 0xa4], 1
         42a69b  mov ecx, [ebp + 0x4c]
         42a69e  mov edx, [ebp + 0x54]
         42a6a1  mov eax, [ecx]
         42a6a3  push edx
         42a6a4  call [eax + 0x44]
         42a6a7  mov eax, [ebp + 0x54]
         42a6aa  mov ecx, [ebp + 0x58]
         42a6ad  push eax
         42a6ae  call <void CInGameInfoControl::SetTarget>
         42a6b3  mov eax, [ebp + 0x50]
         42a6b6  pop edi
         42a6b7  mov b.[eax + 0x19], bl
L42a6ba: 42a6ba  mov ecx, [<ME3DAPI* g_3dAPI; // name guessed: the 3D API in use>]
         42a6c0  push ebx
         42a6c1  mov edx, [ecx]
         42a6c3  call [edx + 0x44]
         42a6c6  mov ecx, [<MEInputDevice* g_activeInput>]
         42a6cc  push 1
         42a6ce  mov eax, [ecx]
         42a6d0  call [eax + 0xc]
         42a6d3  mov ecx, [<CGame* g_game>]
         42a6d9  push ebx
         42a6da  call <void CGame::SetPaused>
         42a6df  lea ecx, [esp + 0x14]
         42a6e3  mov [ebp + 8], 0xfa
         42a6ea  mov b.[esp + 0x264], bl
         42a6f1  call <??1CString@@QAE@XZ>
         42a6f6  lea ecx, [esp + 0x110]
         42a6fd  mov [esp + 0x264], 8
         42a708  call <??1CString@@QAE@XZ>
         42a70d  lea ecx, [esp + 0x64]
         42a711  mov [esp + 0x264], 0xffffffff
         42a71c  call <??1CDialog@@UAE@XZ>
         42a721  mov ecx, [esp + 0x25c]
         42a728  pop esi
         42a729  pop ebp
         42a72a  pop ebx
         42a72b  mov fs:[0], ecx
         42a732  add esp, 0x25c
         42a738  ret 8
