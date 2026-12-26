; CShutterControl::CShutterControl() :
=== B 44dba0 (A 0x44ea60 ('CShutterControl::CShutterControl() :', 'game/shuttercontrol.cpp', 'FUNCTION'))
         44dba0  push -1
         44dba2  push <b4e7ead>
         44dba7  mov eax, fs:[0]
         44dbad  push eax
         44dbae  mov fs:[0], esp
         44dbb5  sub esp, 0xd8
         44dbbb  push ebx
         44dbbc  push ebp
         44dbbd  push esi
         44dbbe  mov esi, ecx
         44dbc0  push edi
         44dbc1  mov [esp + 0x3c], esi
         44dbc5  call <MEControl::MEControl>
         44dbca  mov al, b.[esp + 0x2b]
         44dbce  xor ebx, ebx
         44dbd0  lea ebp, [esi + 0xb0]
         44dbd6  mov [esi + 0xa0], 3
         44dbe0  mov [esi + 0xa4], 0x3f333333
         44dbea  mov b.[esi + 0xa8], bl
         44dbf0  mov [esi + 0xac], ebx
         44dbf6  mov [esp + 0xf0], ebx
         44dbfd  mov b.[ebp], al
         44dc00  mov [ebp + 4], ebx
         44dc03  mov [ebp + 8], ebx
         44dc06  mov [ebp + 0xc], ebx
         44dc09  mov [esi + 0xc0], ebx
         44dc0f  mov [esi + 0xc4], ebx
         44dc15  mov [esi + 0xc8], ebx
         44dc1b  lea ecx, [esp + 0x40]
         44dc1f  mov b.[esp + 0xf0], 4
         44dc27  mov [esi + 0xcc], ebx
         44dc2d  mov [esi + 0xd0], ebx
         44dc33  mov [esi], <class CShutterControl : public MEControl {>
         44dc39  call <MEMaterial::MEMaterial>
         44dc3e  mov eax, [<b520f7c>]
         44dc43  mov b.[esp + 0xf0], 5
         44dc4b  cmp eax, 5
         44dc4e  ja L44dcb7
         44dc50  jmp [eax*4 + L44e264]
         44dc57  push 'Media\\Texture\\Main_Logo_Panel_german.bmp'
         44dc5c  lea ecx, [esp + 0x64]
         44dc60  call <??4CString@@QAEABV0@PBD@Z>
         44dc65  jmp L44dcc4
         44dc67  push 'Media\\Texture\\Main_Logo_Panel_english.bmp'
         44dc6c  lea ecx, [esp + 0x64]
         44dc70  call <??4CString@@QAEABV0@PBD@Z>
         44dc75  jmp L44dcc4
         44dc77  push 'Media\\Texture\\Main_Logo_Panel_french.bmp'
         44dc7c  lea ecx, [esp + 0x64]
         44dc80  call <??4CString@@QAEABV0@PBD@Z>
         44dc85  jmp L44dcc4
         44dc87  push 'Media\\Texture\\Main_Logo_Panel_spanish.bmp'
         44dc8c  lea ecx, [esp + 0x64]
         44dc90  call <??4CString@@QAEABV0@PBD@Z>
         44dc95  jmp L44dcc4
         44dc97  push 'Media\\Texture\\Main_Logo_Panel_italian.bmp'
         44dc9c  lea ecx, [esp + 0x64]
         44dca0  call <??4CString@@QAEABV0@PBD@Z>
         44dca5  jmp L44dcc4
         44dca7  push 'Media\\Texture\\Main_Logo_Panel.bmp'
         44dcac  lea ecx, [esp + 0x64]
         44dcb0  call <??4CString@@QAEABV0@PBD@Z>
         44dcb5  jmp L44dcc4
L44dcb7: 44dcb7  push 'Unknown language setting in registry\n'
         44dcbc  call <void MEDebugPrint>
         44dcc1  add esp, 4
L44dcc4: 44dcc4  lea ecx, [esp + 0x40]
         44dcc8  lea edx, [esp + 0x14]
         44dccc  push ecx
         44dccd  push edx
         44dcce  mov [esp + 0x70], 1
         44dcd6  mov b.[esp + 0x81], bl
         44dcdd  mov b.[esp + 0x82], bl
         44dce4  mov [esp + 0x7c], ebx
         44dce8  mov b.[esp + 0x88], 1
         44dcf0  call <MERefPtr<MEReferencable> MELoadMaterial>
         44dcf5  add esp, 8
         44dcf8  mov edi, eax
         44dcfa  mov ecx, [esi + 0xc4]
         44dd00  mov eax, [edi]
         44dd02  cmp ecx, eax
         44dd04  mov b.[esp + 0xf0], 6
         44dd0c  je L44dd2c
         44dd0e  cmp ecx, ebx
         44dd10  je L44dd1d
         44dd12  call <int MEReferencable::ReleaseCount>
         44dd17  mov [esi + 0xc4], ebx
L44dd1d: 44dd1d  mov eax, [edi]
         44dd1f  cmp eax, ebx
         44dd21  mov [esi + 0xc4], eax
         44dd27  je L44dd2c
         44dd29  inc [eax + 4]
L44dd2c: 44dd2c  mov ecx, [esp + 0x14]
         44dd30  mov b.[esp + 0xf0], 5
         44dd38  cmp ecx, ebx
         44dd3a  je L44dd41
         44dd3c  call <int MEReferencable::ReleaseCount>
L44dd41: 44dd41  lea ecx, [esp + 0x94]
         44dd48  call <MEMaterial::MEMaterial>
         44dd4d  push 'Media\\Texture\\loadboat.bmp'
         44dd52  lea ecx, [esp + 0xb8]
         44dd59  mov b.[esp + 0xf4], 7
         44dd61  mov [esp + 0xc0], 7
         44dd6c  call <??4CString@@QAEABV0@PBD@Z>
         44dd71  push 'Media\\Texture\\loadboat_alpha.bmp'
         44dd76  lea ecx, [esp + 0xbc]
         44dd7d  call <??4CString@@QAEABV0@PBD@Z>
         44dd82  lea eax, [esp + 0x94]
         44dd89  lea ecx, [esp + 0x14]
         44dd8d  push eax
         44dd8e  push ecx
         44dd8f  mov b.[esp + 0xd5], bl
         44dd96  mov b.[esp + 0xd6], bl
         44dd9d  mov [esp + 0xd0], ebx
         44dda4  mov b.[esp + 0xdc], 1
         44ddac  call <MERefPtr<MEReferencable> MELoadMaterial>
         44ddb1  add esp, 8
         44ddb4  mov edi, eax
         44ddb6  mov ecx, [esi + 0xc8]
         44ddbc  mov eax, [edi]
         44ddbe  cmp ecx, eax
         44ddc0  mov b.[esp + 0xf0], 8
         44ddc8  je L44dde8
         44ddca  cmp ecx, ebx
         44ddcc  je L44ddd9
         44ddce  call <int MEReferencable::ReleaseCount>
         44ddd3  mov [esi + 0xc8], ebx
L44ddd9: 44ddd9  mov edi, [edi]
         44dddb  cmp edi, ebx
         44dddd  mov [esi + 0xc8], edi
         44dde3  je L44dde8
         44dde5  inc [edi + 4]
L44dde8: 44dde8  mov ecx, [esp + 0x14]
         44ddec  mov b.[esp + 0xf0], 7
         44ddf4  cmp ecx, ebx
         44ddf6  je L44ddfd
         44ddf8  call <int MEReferencable::ReleaseCount>
L44ddfd: 44ddfd  push 0x10c
         44de02  call <??2@YAPAXI@Z>
         44de07  mov edi, eax
         44de09  add esp, 4
         44de0c  mov [esp + 0x38], edi
         44de10  cmp edi, ebx
         44de12  mov b.[esp + 0xf0], 9
         44de1a  je L44de75
         44de1c  mov edx, [<static const char* g_fontFile>]
         44de22  mov eax, [<static MEColor g_titleColor>]
         44de27  push ebx
         44de28  push 1
         44de2a  push 1
         44de2c  push edx
         44de2d  push eax
         44de2e  push 0x271c
         44de33  mov ecx, <CStringTable g_stringTable; // name guessed>
         44de38  call <const char* CStringTable::GetString>
         44de3d  push ecx
         44de3e  mov ecx, esp
         44de40  mov [esp + 0x44], esp
         44de44  push eax
         44de45  call <??0CString@@QAE@PBD@Z>
         44de4a  mov ecx, [<static const float g_charSpacing>]
         44de50  mov edx, [<static const float g_titleCharHeight>]
         44de56  mov eax, [<static const float g_titleCharWidth>]
         44de5b  push ecx
         44de5c  mov ecx, [<static const float g_titleY>]
         44de62  push edx
         44de63  mov edx, [<static const float g_titleX>]
         44de69  push eax
         44de6a  push ecx
         44de6b  push edx
         44de6c  mov ecx, edi
         44de6e  call <METextControl::METextControl>
         44de73  jmp L44de77
L44de75: 44de75  xor eax, eax
L44de77: 44de77  cmp eax, ebx
         44de79  mov [esp + 0x18], eax
         44de7d  je L44de82
         44de7f  inc [eax + 4]
L44de82: 44de82  mov eax, [ebp + 8]
         44de85  lea ecx, [esp + 0x18]
         44de89  push ecx
         44de8a  push 1
         44de8c  push eax
         44de8d  mov ecx, ebp
         44de8f  mov b.[esp + 0xfc], 0xa
         44de97  call <std::vector<MERefPtr<MEControl>,std::allocator<MERefPtr<MEControl> > >>
         44de9c  mov ecx, [esp + 0x18]
         44dea0  mov b.[esp + 0xf0], 7
         44dea8  cmp ecx, ebx
         44deaa  je L44deb1
         44deac  call <int MEReferencable::ReleaseCount>
L44deb1: 44deb1  mov eax, [esi + 0xb8]
         44deb7  mov [esp + 0x1c], ebx
         44debb  mov eax, [eax - 4]
         44debe  mov b.[eax + 0x19], bl
L44dec1: 44dec1  mov edx, [esp + 0x1c]
         44dec5  mov ecx, <CStringTable g_stringTable; // name guessed>
         44deca  add edx, 0x271d
         44ded0  push edx
         44ded1  call <const char* CStringTable::GetString>
         44ded6  push eax
         44ded7  lea ecx, [esp + 0x14]
         44dedb  call <??0CString@@QAE@PBD@Z>
         44dee0  mov eax, [<_afxPchNil>]
         44dee5  mov [esp + 0x18], eax
         44dee9  push 0x23
         44deeb  lea ecx, [esp + 0x14]
         44deef  mov b.[esp + 0xf4], 0xc
         44def7  call <?Find@CString@@QBEHD@Z>
         44defc  mov edi, eax
         44defe  cmp edi, -1
         44df01  je L44df71
         44df03  mov ecx, [esp + 0x10]
         44df07  lea edx, [esp + 0x2c]
         44df0b  mov eax, [ecx - 8]
         44df0e  lea ecx, [esp + 0x10]
         44df12  sub eax, edi
         44df14  dec eax
         44df15  push eax
         44df16  push edx
         44df17  call <?Right@CString@@QBE?AV1@H@Z>
         44df1c  push eax
         44df1d  lea ecx, [esp + 0x1c]
         44df21  mov b.[esp + 0xf4], 0xd
         44df29  call <??4CString@@QAEABV0@ABV0@@Z>
         44df2e  lea ecx, [esp + 0x2c]
         44df32  mov b.[esp + 0xf0], 0xc
         44df3a  call <??1CString@@QAE@XZ>
         44df3f  lea eax, [esp + 0x38]
         44df43  push edi
         44df44  push eax
         44df45  lea ecx, [esp + 0x18]
         44df49  call <?Left@CString@@QBE?AV1@H@Z>
         44df4e  push eax
         44df4f  lea ecx, [esp + 0x14]
         44df53  mov b.[esp + 0xf4], 0xe
         44df5b  call <??4CString@@QAEABV0@ABV0@@Z>
         44df60  lea ecx, [esp + 0x38]
         44df64  mov b.[esp + 0xf0], 0xc
         44df6c  call <??1CString@@QAE@XZ>
L44df71: 44df71  fld [{0.05}]
         44df77  fmul [{0.8}]
         44df7d  push 0x10c
         44df82  fstp [esp + 0x18]
         44df86  call <??2@YAPAXI@Z>
         44df8b  mov edi, eax
         44df8d  add esp, 4
         44df90  mov [esp + 0x30], edi
         44df94  cmp edi, ebx
         44df96  mov b.[esp + 0xf0], 0xf
         44df9e  je L44e000
         44dfa0  mov ecx, [<static const char* g_fontFile>]
         44dfa6  mov edx, [<static MEColor g_textColor>]
         44dfac  push ebx
         44dfad  push 1
         44dfaf  push 1
         44dfb1  push ecx
         44dfb2  push edx
         44dfb3  push ecx
         44dfb4  lea eax, [esp + 0x28]
         44dfb8  mov ecx, esp
         44dfba  mov [esp + 0x4c], esp
         44dfbe  push eax
         44dfbf  call <??0CString@@QAE@ABV0@@Z>
         44dfc4  fild [esp + 0x34]
         44dfc8  mov ecx, [<static const float g_charSpacing>]
         44dfce  mov edx, [<static const float g_charHeight>]
         44dfd4  mov eax, [<static const float g_charWidth>]
         44dfd9  push ecx
         44dfda  fmul [esp + 0x30]
         44dfde  push edx
         44dfdf  push eax
         44dfe0  push ecx
         44dfe1  mov ecx, [<static const float g_nameX>]
         44dfe7  fadd [{0.125}]
         44dfed  fadd [{0.06}]
         44dff3  fstp [esp]
         44dff6  push ecx
         44dff7  mov ecx, edi
         44dff9  call <METextControl::METextControl>
         44dffe  jmp L44e002
L44e000: 44e000  xor eax, eax
L44e002: 44e002  cmp eax, ebx
         44e004  mov [esp + 0x24], eax
         44e008  je L44e00d
         44e00a  inc [eax + 4]
L44e00d: 44e00d  mov eax, [ebp + 8]
         44e010  lea edx, [esp + 0x24]
         44e014  push edx
         44e015  push 1
         44e017  push eax
         44e018  mov ecx, ebp
         44e01a  mov b.[esp + 0xfc], 0x10
         44e022  call <std::vector<MERefPtr<MEControl>,std::allocator<MERefPtr<MEControl> > >>
         44e027  mov eax, [esp + 0x24]
         44e02b  mov b.[esp + 0xf0], 0xc
         44e033  cmp eax, ebx
         44e035  je L44e056
         44e037  mov edi, [eax + 4]
         44e03a  mov ecx, eax
         44e03c  add eax, 4
         44e03f  dec edi
         44e040  mov edx, edi
         44e042  cmp edx, ebx
         44e044  mov [eax], edi
         44e046  jne L44e052
         44e048  cmp ecx, ebx
         44e04a  je L44e052
         44e04c  mov eax, [ecx]
         44e04e  push 1
         44e050  call [eax]
L44e052: 44e052  mov [esp + 0x24], ebx
L44e056: 44e056  mov eax, [esi + 0xb8]
         44e05c  push 0x10c
         44e061  mov eax, [eax - 4]
         44e064  mov b.[eax + 0x19], bl
         44e067  call <??2@YAPAXI@Z>
         44e06c  mov edi, eax
         44e06e  add esp, 4
         44e071  mov [esp + 0x34], edi
         44e075  cmp edi, ebx
         44e077  mov b.[esp + 0xf0], 0x11
         44e07f  je L44e0e1
         44e081  mov ecx, [<static const char* g_fontFile>]
         44e087  mov edx, [<static MEColor g_textColor>]
         44e08d  push ebx
         44e08e  push 1
         44e090  push 1
         44e092  push ecx
         44e093  push edx
         44e094  push ecx
         44e095  lea eax, [esp + 0x30]
         44e099  mov ecx, esp
         44e09b  mov [esp + 0x48], esp
         44e09f  push eax
         44e0a0  call <??0CString@@QAE@ABV0@@Z>
         44e0a5  fild [esp + 0x34]
         44e0a9  mov ecx, [<static const float g_charSpacing>]
         44e0af  mov edx, [<static const float g_charHeight>]
         44e0b5  mov eax, [<static const float g_charWidth>]
         44e0ba  push ecx
         44e0bb  fmul [esp + 0x30]
         44e0bf  push edx
         44e0c0  push eax
         44e0c1  push ecx
         44e0c2  mov ecx, [<static const float g_valueX>]
         44e0c8  fadd [{0.125}]
         44e0ce  fadd [{0.06}]
         44e0d4  fstp [esp]
         44e0d7  push ecx
         44e0d8  mov ecx, edi
         44e0da  call <METextControl::METextControl>
         44e0df  jmp L44e0e3
L44e0e1: 44e0e1  xor eax, eax
L44e0e3: 44e0e3  cmp eax, ebx
         44e0e5  mov [esp + 0x20], eax
         44e0e9  je L44e0ee
         44e0eb  inc [eax + 4]
L44e0ee: 44e0ee  mov eax, [ebp + 8]
         44e0f1  lea edx, [esp + 0x20]
         44e0f5  push edx
         44e0f6  push 1
         44e0f8  push eax
         44e0f9  mov ecx, ebp
         44e0fb  mov b.[esp + 0xfc], 0x12
         44e103  call <std::vector<MERefPtr<MEControl>,std::allocator<MERefPtr<MEControl> > >>
         44e108  mov eax, [esp + 0x20]
         44e10c  mov b.[esp + 0xf0], 0xc
         44e114  cmp eax, ebx
         44e116  je L44e137
         44e118  mov edi, [eax + 4]
         44e11b  mov ecx, eax
         44e11d  add eax, 4
         44e120  dec edi
         44e121  mov edx, edi
         44e123  cmp edx, ebx
         44e125  mov [eax], edi
         44e127  jne L44e133
         44e129  cmp ecx, ebx
         44e12b  je L44e133
         44e12d  mov eax, [ecx]
         44e12f  push 1
         44e131  call [eax]
L44e133: 44e133  mov [esp + 0x20], ebx
L44e137: 44e137  mov eax, [esi + 0xb8]
         44e13d  lea ecx, [esp + 0x18]
         44e141  mov b.[esp + 0xf0], 0xb
         44e149  mov eax, [eax - 4]
         44e14c  mov b.[eax + 0x19], bl
         44e14f  call <??1CString@@QAE@XZ>
         44e154  lea ecx, [esp + 0x10]
         44e158  mov b.[esp + 0xf0], 7
         44e160  call <??1CString@@QAE@XZ>
         44e165  mov eax, [esp + 0x1c]
         44e169  inc eax
         44e16a  cmp eax, 8
         44e16d  mov [esp + 0x1c], eax
         44e171  jl L44dec1
         44e177  push 0x10c
         44e17c  call <??2@YAPAXI@Z>
         44e181  mov edi, eax
         44e183  add esp, 4
         44e186  mov [esp + 0x34], edi
         44e18a  cmp edi, ebx
         44e18c  mov b.[esp + 0xf0], 0x13
         44e194  je L44e1e6
         44e196  mov ecx, [<static const char* g_fontFile>]
         44e19c  mov edx, [<static MEColor g_textColor>]
         44e1a2  push ebx
         44e1a3  push 1
         44e1a5  push 1
         44e1a7  push ecx
         44e1a8  push edx
         44e1a9  push ecx
         44e1aa  mov ecx, esp
         44e1ac  mov [esp + 0x48], esp
         44e1b0  push <a50ace0>
         44e1b5  call <??0CString@@QAE@PBD@Z>
         44e1ba  mov eax, [<static const float g_charSpacing>]
         44e1bf  mov ecx, [<static const float g_charHeight>]
         44e1c5  mov edx, [<static const float g_charWidth>]
         44e1cb  push eax
         44e1cc  mov eax, [<static const float g_captionY>]
         44e1d1  push ecx
         44e1d2  mov ecx, [<static const float g_captionX>]
         44e1d8  push edx
         44e1d9  push eax
         44e1da  push ecx
         44e1db  mov ecx, edi
         44e1dd  call <METextControl::METextControl>
         44e1e2  mov edi, eax
         44e1e4  jmp L44e1e8
L44e1e6: 44e1e6  xor edi, edi
L44e1e8: 44e1e8  mov ecx, [esi + 0xc0]
         44e1ee  mov b.[esp + 0xf0], 7
         44e1f6  cmp ecx, edi
         44e1f8  je L44e224
         44e1fa  cmp ecx, ebx
         44e1fc  je L44e217
         44e1fe  mov eax, [ecx + 4]
         44e201  dec eax
         44e202  mov [ecx + 4], eax
         44e205  jne L44e211
         44e207  cmp ecx, ebx
         44e209  je L44e211
         44e20b  mov edx, [ecx]
         44e20d  push 1
         44e20f  call [edx]
L44e211: 44e211  mov [esi + 0xc0], ebx
L44e217: 44e217  cmp edi, ebx
         44e219  mov [esi + 0xc0], edi
         44e21f  je L44e224
         44e221  inc [edi + 4]
L44e224: 44e224  lea ecx, [esp + 0x94]
         44e22b  mov b.[esp + 0xf0], 5
         44e233  call <MEMaterial::~MEMaterial>
         44e238  lea ecx, [esp + 0x40]
         44e23c  mov b.[esp + 0xf0], 4
         44e244  call <MEMaterial::~MEMaterial>
         44e249  mov ecx, [esp + 0xe8]
         44e250  mov eax, esi
         44e252  pop edi
         44e253  pop esi
         44e254  pop ebp
         44e255  mov fs:[0], ecx
         44e25c  pop ebx
         44e25d  add esp, 0xe4
         44e263  ret
         44e264  cmpsd [esi], es:[edi]
         44e265  fadd qword ptr [eax + eax + 0x57]
         44e269  fadd qword ptr [eax + eax + 0x67]
         44e26d  fadd qword ptr [eax + eax + 0x77]
         44e271  fadd qword ptr [eax + eax - 0x79]
         44e275  fadd qword ptr [eax + eax - 0x69]
         44e279  .byte 0xdc
         44e27a  inc esp
         44e27b  .byte 0x00
