; void CGrachtenApp::OpenScreen(int p_screen)
=== B 4066a0 (A 0x4060b0 ('void CGrachtenApp::OpenScreen(int p_screen)', 'game/grachtenapp.cpp', 'FUNCTION'))
         4066a0  push -1
         4066a2  push <b4e4371>
         4066a7  mov eax, fs:[0]
         4066ad  push eax
         4066ae  mov fs:[0], esp
         4066b5  sub esp, 0x18
         4066b8  push ebx
         4066b9  push ebp
         4066ba  push esi
         4066bb  mov esi, ecx
         4066bd  xor ebx, ebx
         4066bf  push edi
         4066c0  mov ecx, [esi + 0xd0]
         4066c6  mov [esp + 0x10], ebx
         4066ca  cmp ecx, ebx
         4066cc  je L4066d3
         4066ce  mov eax, [ecx]
         4066d0  call [eax + 0x10]
L4066d3: 4066d3  mov ecx, [esi + 0xd0]
         4066d9  cmp ecx, ebx
         4066db  je L4066e3
         4066dd  mov edx, [ecx]
         4066df  push 1
         4066e1  call [edx]
L4066e3: 4066e3  mov [esi + 0xd0], ebx
         4066e9  call <void MEReleaseUnusedModels>
         4066ee  call <void MEReleaseUnusedMaterials>
         4066f3  mov eax, [esp + 0x38]
         4066f7  cmp eax, 0x1d
         4066fa  mov [esi + 0xc0], eax
         406700  ja L407091
         406706  jmp [eax*4 + L4070bc]
         40670d  mov ecx, [esi + 0x160]
         406713  cmp ecx, ebx
         406715  je L407091
         40671b  mov eax, [ecx]
         40671d  call [eax + 0x24]
         406720  mov ecx, [esi + 0x160]
         406726  mov edx, [ecx]
         406728  call [edx + 0x2c]
         40672b  jmp L407091
         406730  push 0x90
         406735  call <??2@YAPAXI@Z>
         40673a  add esp, 4
         40673d  mov [esp + 0x38], eax
         406741  cmp eax, ebx
         406743  mov [esp + 0x30], ebx
         406747  je L406752
         406749  mov ecx, eax
         40674b  call <CMainMenu::CMainMenu>
         406750  jmp L406754
L406752: 406752  xor eax, eax
L406754: 406754  mov [esp + 0x30], 0xffffffff
         40675c  mov [esi + 0xd0], eax
L406762: 406762  mov ecx, [esi + 0x160]
         406768  cmp ecx, ebx
         40676a  je L407091
         406770  mov eax, [ecx]
         406772  push 1
         406774  call [eax + 0x1c]
         406777  mov ecx, [esi + 0x160]
         40677d  mov eax, [esi + 0x12c]
         406783  push eax
         406784  mov edx, [ecx]
         406786  call [edx + 0x10]
         406789  jmp L407091
         40678e  push 0x78
         406790  call <??2@YAPAXI@Z>
         406795  add esp, 4
         406798  mov [esp + 0x38], eax
         40679c  cmp eax, ebx
         40679e  mov [esp + 0x30], 1
         4067a6  je L406f36
         4067ac  mov ecx, eax
         4067ae  call <CChampionshipMenu::CChampionshipMenu>
         4067b3  jmp L406f38
         4067b8  push 0x84
         4067bd  call <??2@YAPAXI@Z>
         4067c2  add esp, 4
         4067c5  mov [esp + 0x38], eax
         4067c9  cmp eax, ebx
         4067cb  mov [esp + 0x30], 2
         4067d3  je L406752
         4067d9  mov ecx, eax
         4067db  call <CCharacterMenu::CCharacterMenu>
         4067e0  jmp L406754
         4067e5  mov ecx, [esi + 0x160]
         4067eb  cmp ecx, ebx
         4067ed  je L4067ff
         4067ef  mov edx, [ecx]
         4067f1  call [edx + 0x24]
         4067f4  mov ecx, [esi + 0x160]
         4067fa  mov eax, [ecx]
         4067fc  call [eax + 0x2c]
L4067ff: 4067ff  push ebx
         406800  push 1
         406802  mov ecx, esi
         406804  call <void CGrachtenApp::MakeLoadShutter>
         406809  mov ecx, [esi + 0xc8]
         40680f  push ecx
         406810  mov ecx, <CObjectList g_objectList>
         406815  call <void CObjectList::SetSources>
         40681a  mov ecx, [esi + 0x16c]
         406820  lea edi, [esi + 0x16c]
         406826  cmp ecx, ebx
         406828  je L406838
         40682a  call <int MEReferencable::ReleaseCount>
         40682f  mov ecx, edi
         406831  mov [edi], ebx
         406833  call <void CRefHolder::AddRefHolder>
L406838: 406838  push 0x7c
         40683a  call <??2@YAPAXI@Z>
         40683f  add esp, 4
         406842  mov [esp + 0x38], eax
         406846  cmp eax, ebx
         406848  mov [esp + 0x30], 3
         406850  je L40685b
         406852  mov ecx, eax
         406854  call <CChampionshipRaceModule::CChampionshipRaceModule>
         406859  jmp L40685d
L40685b: 40685b  xor eax, eax
L40685d: 40685d  mov [esp + 0x30], 0xffffffff
         406865  mov [esi + 0xd0], eax
         40686b  jmp L407091
         406870  push 0x68
         406872  call <??2@YAPAXI@Z>
         406877  add esp, 4
         40687a  mov [esp + 0x38], eax
         40687e  cmp eax, ebx
         406880  mov [esp + 0x30], 4
         406888  je L406f36
         40688e  mov ecx, eax
         406890  call <CAwardModule::CAwardModule>
         406895  jmp L406f38
         40689a  push 0x78
         40689c  call <??2@YAPAXI@Z>
         4068a1  add esp, 4
         4068a4  mov [esp + 0x38], eax
         4068a8  cmp eax, ebx
         4068aa  mov [esp + 0x30], 5
         4068b2  je L406752
         4068b8  mov ecx, eax
         4068ba  call <CChampionshipMenu::CChampionshipMenu>
         4068bf  jmp L406754
         4068c4  push 0x7c
         4068c6  call <??2@YAPAXI@Z>
         4068cb  add esp, 4
         4068ce  mov [esp + 0x38], eax
         4068d2  cmp eax, ebx
         4068d4  mov [esp + 0x30], 6
         4068dc  je L406f36
         4068e2  mov ecx, eax
         4068e4  call <CTrackMenu::CTrackMenu>
         4068e9  jmp L406f38
         4068ee  push 0x84
         4068f3  call <??2@YAPAXI@Z>
         4068f8  add esp, 4
         4068fb  mov [esp + 0x38], eax
         4068ff  mov [esp + 0x30], 7
         406907  jmp L406aaf
         40690c  mov ecx, [esi + 0x160]
         406912  cmp ecx, ebx
         406914  je L406926
         406916  mov edx, [ecx]
         406918  call [edx + 0x24]
         40691b  mov ecx, [esi + 0x160]
         406921  mov eax, [ecx]
         406923  call [eax + 0x2c]
L406926: 406926  push ebx
         406927  push 1
         406929  mov ecx, esi
         40692b  call <void CGrachtenApp::MakeLoadShutter>
         406930  mov ecx, [esi + 0xc8]
         406936  push ecx
         406937  mov ecx, <CObjectList g_objectList>
         40693c  call <void CObjectList::SetSources>
         406941  mov ecx, [esi + 0x16c]
         406947  lea edi, [esi + 0x16c]
         40694d  cmp ecx, ebx
         40694f  je L40695f
         406951  call <int MEReferencable::ReleaseCount>
         406956  mov ecx, edi
         406958  mov [edi], ebx
         40695a  call <void CRefHolder::AddRefHolder>
L40695f: 40695f  push 0x7c
         406961  call <??2@YAPAXI@Z>
         406966  add esp, 4
         406969  mov [esp + 0x38], eax
         40696d  cmp eax, ebx
         40696f  mov [esp + 0x30], 8
         406977  je L40685b
         40697d  mov ecx, eax
         40697f  call <CRaceModule::CRaceModule>
         406984  jmp L40685d
         406989  call <CGameInfo* GetGameInfo>
         40698e  add eax, 0x20
         406991  push 0x7c
         406993  mov [esi + 0xc4], eax
         406999  call <??2@YAPAXI@Z>
         40699e  add esp, 4
         4069a1  mov [esp + 0x38], eax
         4069a5  cmp eax, ebx
         4069a7  mov [esp + 0x30], 9
         4069af  je L406f36
         4069b5  mov ecx, eax
         4069b7  call <CTrackMenu::CTrackMenu>
         4069bc  jmp L406f38
         4069c1  push 0x84
         4069c6  call <??2@YAPAXI@Z>
         4069cb  add esp, 4
         4069ce  mov [esp + 0x38], eax
         4069d2  mov [esp + 0x30], 0xa
         4069da  jmp L406aaf
         4069df  mov ecx, [esi + 0x160]
         4069e5  cmp ecx, ebx
         4069e7  je L4069f9
         4069e9  mov edx, [ecx]
         4069eb  call [edx + 0x24]
         4069ee  mov ecx, [esi + 0x160]
         4069f4  mov eax, [ecx]
         4069f6  call [eax + 0x2c]
L4069f9: 4069f9  push ebx
         4069fa  push 1
         4069fc  mov ecx, esi
         4069fe  call <void CGrachtenApp::MakeLoadShutter>
         406a03  mov ecx, [esi + 0xc8]
         406a09  push ecx
         406a0a  mov ecx, <CObjectList g_objectList>
         406a0f  call <void CObjectList::SetSources>
         406a14  mov ecx, [esi + 0x16c]
         406a1a  lea edi, [esi + 0x16c]
         406a20  cmp ecx, ebx
         406a22  je L406a32
         406a24  call <int MEReferencable::ReleaseCount>
         406a29  mov ecx, edi
         406a2b  mov [edi], ebx
         406a2d  call <void CRefHolder::AddRefHolder>
L406a32: 406a32  push 0x4c
         406a34  call <??2@YAPAXI@Z>
         406a39  add esp, 4
         406a3c  mov [esp + 0x38], eax
         406a40  cmp eax, ebx
         406a42  mov [esp + 0x30], 0xb
         406a4a  je L40685b
         406a50  mov ecx, eax
         406a52  call <CGameModule::CGameModule>
         406a57  jmp L40685d
         406a5c  call <CGameInfo* GetGameInfo>
         406a61  add eax, 0x8c
         406a66  push 0x7c
         406a68  mov [esi + 0xc4], eax
         406a6e  call <??2@YAPAXI@Z>
         406a73  add esp, 4
         406a76  mov [esp + 0x38], eax
         406a7a  cmp eax, ebx
         406a7c  mov [esp + 0x30], 0xc
         406a84  je L406f36
         406a8a  mov ecx, eax
         406a8c  call <CTrackMenu::CTrackMenu>
         406a91  jmp L406f38
         406a96  push 0x84
         406a9b  call <??2@YAPAXI@Z>
         406aa0  add esp, 4
         406aa3  mov [esp + 0x38], eax
         406aa7  mov [esp + 0x30], 0xd
L406aaf: 406aaf  cmp eax, ebx
         406ab1  je L406752
         406ab7  mov ecx, eax
         406ab9  call <CCharacterMenu::CCharacterMenu>
         406abe  jmp L406754
         406ac3  mov ecx, [esi + 0x160]
         406ac9  cmp ecx, ebx
         406acb  je L406add
         406acd  mov edx, [ecx]
         406acf  call [edx + 0x24]
         406ad2  mov ecx, [esi + 0x160]
         406ad8  mov eax, [ecx]
         406ada  call [eax + 0x2c]
L406add: 406add  push 1
         406adf  push ebx
         406ae0  mov ecx, esi
         406ae2  call <void CGrachtenApp::MakeLoadShutter>
         406ae7  mov ecx, [esi + 0xc8]
         406aed  push ecx
         406aee  mov ecx, <CObjectList g_objectList>
         406af3  call <void CObjectList::SetSources>
         406af8  mov ecx, [esi + 0x16c]
         406afe  lea edi, [esi + 0x16c]
         406b04  cmp ecx, ebx
         406b06  je L406b16
         406b08  call <int MEReferencable::ReleaseCount>
         406b0d  mov ecx, edi
         406b0f  mov [edi], ebx
         406b11  call <void CRefHolder::AddRefHolder>
L406b16: 406b16  push 0x7c
         406b18  call <??2@YAPAXI@Z>
         406b1d  add esp, 4
         406b20  mov [esp + 0x38], eax
         406b24  cmp eax, ebx
         406b26  mov [esp + 0x30], 0xe
         406b2e  je L40685b
         406b34  mov ecx, eax
         406b36  call <CRaceModule::CRaceModule>
         406b3b  jmp L40685d
         406b40  push 0x78
         406b42  call <??2@YAPAXI@Z>
         406b47  add esp, 4
         406b4a  mov [esp + 0x38], eax
         406b4e  cmp eax, ebx
         406b50  mov [esp + 0x30], 0xf
         406b58  je L406b63
         406b5a  mov ecx, eax
         406b5c  call <CLevelEditor::CLevelEditor>
         406b61  jmp L406b65
L406b63: 406b63  xor eax, eax
L406b65: 406b65  mov ecx, [esi + 0x160]
         406b6b  mov [esp + 0x30], 0xffffffff
         406b73  cmp ecx, ebx
         406b75  mov [esi + 0xd0], eax
         406b7b  je L407091
         406b81  mov edx, [ecx]
         406b83  call [edx + 0x24]
         406b86  mov ecx, [esi + 0x160]
         406b8c  mov eax, [ecx]
         406b8e  call [eax + 0x2c]
         406b91  jmp L407091
         406b96  mov ecx, [esi + 0x160]
         406b9c  cmp ecx, ebx
         406b9e  je L406bb0
         406ba0  mov edx, [ecx]
         406ba2  call [edx + 0x24]
         406ba5  mov ecx, [esi + 0x160]
         406bab  mov eax, [ecx]
         406bad  call [eax + 0x2c]
L406bb0: 406bb0  push ebx
         406bb1  push ebx
         406bb2  mov ecx, esi
         406bb4  call <void CGrachtenApp::MakeLoadShutter>
         406bb9  mov ecx, [esi + 0xc8]
         406bbf  push ecx
         406bc0  mov ecx, <CObjectList g_objectList>
         406bc5  call <void CObjectList::SetSources>
         406bca  mov ecx, [esi + 0x16c]
         406bd0  lea edi, [esi + 0x16c]
         406bd6  cmp ecx, ebx
         406bd8  je L406be8
         406bda  call <int MEReferencable::ReleaseCount>
         406bdf  mov ecx, edi
         406be1  mov [edi], ebx
         406be3  call <void CRefHolder::AddRefHolder>
L406be8: 406be8  push 0x64
         406bea  call <??2@YAPAXI@Z>
         406bef  add esp, 4
         406bf2  mov [esp + 0x38], eax
         406bf6  cmp eax, ebx
         406bf8  mov [esp + 0x30], 0x10
         406c00  je L40685b
         406c06  mov ecx, eax
         406c08  call <CCreditsModule::CCreditsModule>
         406c0d  jmp L40685d
         406c12  mov ecx, [esi + 0x160]
         406c18  cmp ecx, ebx
         406c1a  je L406c2c
         406c1c  mov edx, [ecx]
         406c1e  call [edx + 0x24]
         406c21  mov ecx, [esi + 0x160]
         406c27  mov eax, [ecx]
         406c29  call [eax + 0x2c]
L406c2c: 406c2c  push ebx
         406c2d  push ebx
         406c2e  mov ecx, esi
         406c30  call <void CGrachtenApp::MakeLoadShutter>
         406c35  mov ecx, [esi + 0xc8]
         406c3b  push ecx
         406c3c  mov ecx, <CObjectList g_objectList>
         406c41  call <void CObjectList::SetSources>
         406c46  mov ecx, [esi + 0x16c]
         406c4c  lea edi, [esi + 0x16c]
         406c52  cmp ecx, ebx
         406c54  je L406c64
         406c56  call <int MEReferencable::ReleaseCount>
         406c5b  mov ecx, edi
         406c5d  mov [edi], ebx
         406c5f  call <void CRefHolder::AddRefHolder>
L406c64: 406c64  push 0x68
         406c66  call <??2@YAPAXI@Z>
         406c6b  add esp, 4
         406c6e  mov [esp + 0x38], eax
         406c72  cmp eax, ebx
         406c74  mov [esp + 0x30], 0x11
         406c7c  je L40685b
         406c82  mov ecx, eax
         406c84  call <CHighScoreModule::CHighScoreModule>
         406c89  jmp L40685d
         406c8e  mov ecx, [esi + 0x160]
         406c94  cmp ecx, ebx
         406c96  je L406ca8
         406c98  mov edx, [ecx]
         406c9a  call [edx + 0x24]
         406c9d  mov ecx, [esi + 0x160]
         406ca3  mov eax, [ecx]
         406ca5  call [eax + 0x2c]
L406ca8: 406ca8  push ebx
         406ca9  push ebx
         406caa  mov ecx, esi
         406cac  call <void CGrachtenApp::MakeLoadShutter>
         406cb1  mov ecx, [esi + 0xc8]
         406cb7  push ecx
         406cb8  mov ecx, <CObjectList g_objectList>
         406cbd  call <void CObjectList::SetSources>
         406cc2  mov ecx, [esi + 0x16c]
         406cc8  cmp ecx, ebx
         406cca  je L406cd7
         406ccc  call <int MEReferencable::ReleaseCount>
         406cd1  mov [esi + 0x16c], ebx
L406cd7: 406cd7  push 0x58
         406cd9  call <??2@YAPAXI@Z>
         406cde  add esp, 4
         406ce1  mov [esp + 0x38], eax
         406ce5  cmp eax, ebx
         406ce7  mov [esp + 0x30], 0x12
         406cef  je L406cfa
         406cf1  mov ecx, eax
         406cf3  call <CDemoModule::CDemoModule>
         406cf8  jmp L406cfc
L406cfa: 406cfa  xor eax, eax
L406cfc: 406cfc  cmp eax, ebx
         406cfe  mov [esp + 0x30], 0xffffffff
         406d06  je L406d0f
         406d08  mov [eax + 0x50], 0x493e0
L406d0f: 406d0f  mov [esi + 0xd0], eax
         406d15  jmp L407091
         406d1a  mov edx, [<_afxPchNil>]
         406d20  mov [esp + 0x38], edx
         406d24  mov eax, [esi + 0x15c]
         406d2a  mov [esp + 0x30], 0x13
         406d32  cmp eax, 5
         406d35  ja L406d6f
         406d37  jmp [eax*4 + L407134]
         406d3e  push 'NL'
         406d43  jmp L406d66
         406d45  push 'DE'
         406d4a  jmp L406d66
         406d4c  push 'EN'
         406d51  jmp L406d66
         406d53  push 'FR'
         406d58  jmp L406d66
         406d5a  push 'SP'
         406d5f  jmp L406d66
         406d61  push 'IT'
L406d66: 406d66  lea ecx, [esp + 0x3c]
         406d6a  call <??4CString@@QAEABV0@PBD@Z>
L406d6f: 406d6f  push 0xc
         406d71  call <??2@YAPAXI@Z>
         406d76  mov ebp, eax
         406d78  add esp, 4
         406d7b  mov [esp + 0x20], ebp
         406d7f  test ebp, ebp
         406d81  mov b.[esp + 0x30], 0x14
         406d86  je L406dfc
         406d88  push '/Intro.mpg'
         406d8d  lea ecx, [esp + 0x20]
         406d91  call <??0CString@@QAE@PBD@Z>
         406d96  mov edi, eax
         406d98  mov [esp + 0x10], 1
         406da0  push 'Media/Movies/'
         406da5  lea ecx, [esp + 0x1c]
         406da9  mov b.[esp + 0x34], 0x15
         406dae  call <??0CString@@QAE@PBD@Z>
         406db3  mov [esp + 0x10], 3
         406dbb  lea ecx, [esp + 0x38]
         406dbf  lea edx, [esp + 0x14]
         406dc3  push ecx
         406dc4  push eax
         406dc5  push edx
         406dc6  mov [esp + 0x3c], 0x16
         406dce  call <??H@YG?AVCString@@ABV0@0@Z>
         406dd3  mov ebx, 7
         406dd8  mov [esp + 0x10], ebx
         406ddc  push ecx
         406ddd  mov [esp + 0x34], 0x17
         406de5  mov ecx, esp
         406de7  mov [esp + 0x28], esp
         406deb  push edi
         406dec  push eax
         406ded  push ecx
         406dee  call <??H@YG?AVCString@@ABV0@0@Z>
         406df3  mov ecx, ebp
         406df5  call <CMovieModule::CMovieModule>
         406dfa  jmp L406dfe
L406dfc: 406dfc  xor eax, eax
L406dfe: 406dfe  test bl, 4
         406e01  mov [esi + 0xd0], eax
         406e07  mov [esp + 0x30], 0x19
         406e0f  je L406e21
         406e11  and ebx, 0xfffffffb
         406e14  lea ecx, [esp + 0x14]
         406e18  mov [esp + 0x10], ebx
         406e1c  call <??1CString@@QAE@XZ>
L406e21: 406e21  test bl, 2
         406e24  mov [esp + 0x30], 0x18
         406e2c  je L406e3e
         406e2e  and ebx, 0xfffffffd
         406e31  lea ecx, [esp + 0x18]
         406e35  mov [esp + 0x10], ebx
         406e39  call <??1CString@@QAE@XZ>
L406e3e: 406e3e  test bl, 1
         406e41  mov [esp + 0x30], 0x13
         406e49  je L406e54
         406e4b  lea ecx, [esp + 0x1c]
         406e4f  call <??1CString@@QAE@XZ>
L406e54: 406e54  lea ecx, [esp + 0x38]
         406e58  mov [esp + 0x30], 0xffffffff
         406e60  call <??1CString@@QAE@XZ>
         406e65  xor ebx, ebx
         406e67  jmp L407091
         406e6c  push 0xc
         406e6e  call <??2@YAPAXI@Z>
         406e73  mov edi, eax
         406e75  add esp, 4
         406e78  mov [esp + 0x38], edi
         406e7c  cmp edi, ebx
         406e7e  mov [esp + 0x30], 0x1b
         406e86  je L406b63
         406e8c  push ecx
         406e8d  mov ecx, esp
         406e8f  mov [esp + 0x28], esp
         406e93  push 'Media/Movies/Winner.mpg'
         406e98  call <??0CString@@QAE@PBD@Z>
         406e9d  mov ecx, edi
         406e9f  call <CMovieModule::CMovieModule>
         406ea4  jmp L406b65
         406ea9  push 0x88
         406eae  call <??2@YAPAXI@Z>
         406eb3  mov edi, eax
         406eb5  add esp, 4
         406eb8  mov [esp + 0x38], edi
         406ebc  cmp edi, ebx
         406ebe  mov [esp + 0x30], 0x1c
         406ec6  je L406fbc
         406ecc  mov ecx, edi
         406ece  call <CSimpleMenu::CSimpleMenu>
         406ed3  mov [edi], <class COptionsMenu : public CSimpleMenu {>
         406ed9  jmp L406fbe
         406ede  push 0x88
         406ee3  call <??2@YAPAXI@Z>
         406ee8  mov edi, eax
         406eea  add esp, 4
         406eed  mov [esp + 0x38], edi
         406ef1  cmp edi, ebx
         406ef3  mov [esp + 0x30], 0x1d
         406efb  je L407014
         406f01  mov ecx, edi
         406f03  call <CSimpleMenu::CSimpleMenu>
         406f08  mov [edi], <class CProfileMenu : public CSimpleMenu {>
         406f0e  jmp L407016
         406f13  push 0x14
         406f15  call <??2@YAPAXI@Z>
         406f1a  add esp, 4
         406f1d  mov [esp + 0x38], eax
         406f21  cmp eax, ebx
         406f23  mov [esp + 0x30], 0x1e
         406f2b  je L406f36
         406f2d  mov ecx, eax
         406f2f  call <CNewProfileMenu::CNewProfileMenu>
         406f34  jmp L406f38
L406f36: 406f36  xor eax, eax
L406f38: 406f38  mov ecx, [esi + 0x160]
         406f3e  mov [esp + 0x30], 0xffffffff
         406f46  cmp ecx, ebx
         406f48  mov [esi + 0xd0], eax
         406f4e  je L407091
         406f54  jmp L407078
         406f59  push 0x88
         406f5e  call <??2@YAPAXI@Z>
         406f63  mov edi, eax
         406f65  add esp, 4
         406f68  mov [esp + 0x38], edi
         406f6c  cmp edi, ebx
         406f6e  mov [esp + 0x30], 0x1f
         406f76  je L407014
         406f7c  mov ecx, edi
         406f7e  call <CSimpleMenu::CSimpleMenu>
         406f83  mov [edi], <class CDifficultyMenu : public CSimpleMenu {>
         406f89  jmp L407016
         406f8e  push 0x88
         406f93  call <??2@YAPAXI@Z>
         406f98  mov edi, eax
         406f9a  add esp, 4
         406f9d  mov [esp + 0x38], edi
         406fa1  cmp edi, ebx
         406fa3  mov [esp + 0x30], 0x20
         406fab  je L406fbc
         406fad  mov ecx, edi
         406faf  call <CSimpleMenu::CSimpleMenu>
         406fb4  mov [edi], <class CControlsMenu : public CSimpleMenu {>
         406fba  jmp L406fbe
L406fbc: 406fbc  xor edi, edi
L406fbe: 406fbe  mov ecx, [esi + 0x160]
         406fc4  mov [esp + 0x30], 0xffffffff
         406fcc  cmp ecx, ebx
         406fce  mov [esi + 0xd0], edi
         406fd4  je L407091
         406fda  jmp L407078
         406fdf  push 0x8c
         406fe4  call <??2@YAPAXI@Z>
         406fe9  mov edi, eax
         406feb  add esp, 4
         406fee  mov [esp + 0x38], edi
         406ff2  cmp edi, ebx
         406ff4  mov [esp + 0x30], 0x21
         406ffc  je L407014
         406ffe  mov ecx, edi
         407000  call <CSimpleMenu::CSimpleMenu>
         407005  mov b.[edi + 0x88], 1
         40700c  mov [edi], <class CSoundVolumeMenu : public CSimpleMenu {>
         407012  jmp L407016
L407014: 407014  xor edi, edi
L407016: 407016  mov [esp + 0x30], 0xffffffff
         40701e  mov [esi + 0xd0], edi
         407024  jmp L406762
         407029  push 0x8c
         40702e  call <??2@YAPAXI@Z>
         407033  mov edi, eax
         407035  add esp, 4
         407038  mov [esp + 0x38], edi
         40703c  cmp edi, ebx
         40703e  mov [esp + 0x30], 0x22
         407046  je L40705e
         407048  mov ecx, edi
         40704a  call <CSimpleMenu::CSimpleMenu>
         40704f  mov b.[edi + 0x88], 0
         407056  mov [edi], <class CSoundVolumeMenu : public CSimpleMenu {>
         40705c  jmp L407060
L40705e: 40705e  xor edi, edi
L407060: 407060  mov ecx, [esi + 0x160]
         407066  mov [esp + 0x30], 0xffffffff
         40706e  cmp ecx, ebx
         407070  mov [esi + 0xd0], edi
         407076  je L407091
L407078: 407078  mov edx, [ecx]
         40707a  push 1
         40707c  call [edx + 0x1c]
         40707f  mov ecx, [esi + 0x160]
         407085  mov edx, [esi + 0x12c]
         40708b  push edx
         40708c  mov eax, [ecx]
         40708e  call [eax + 0x10]
L407091: 407091  call <bool MEClearInput>
         407096  mov esi, [esi + 0xd0]
         40709c  cmp esi, ebx
         40709e  je L4070a7
         4070a0  mov eax, [esi]
         4070a2  mov ecx, esi
         4070a4  call [eax + 0xc]
L4070a7: 4070a7  mov ecx, [esp + 0x28]
         4070ab  pop edi
         4070ac  pop esi
         4070ad  pop ebp
         4070ae  mov fs:[0], ecx
         4070b5  pop ebx
         4070b6  add esp, 0x24
         4070b9  ret 4
         4070bc  or eax, 0x30004067
         4070c1  inc eax
         4070c3  add b.[esi - 0x47ffbf99], cl
         4070c9  inc eax
         4070cb  add ch, ah
         4070cd  inc eax
         4070cf  add b.[eax + 0x68], dh
         4070d2  inc eax
         4070d3  add b.[edx - 0x3bffbf98], bl
         4070d9  push 0x68ee0040
         4070de  inc eax
         4070df  add b.[ecx + ebp*2], cl
         4070e2  inc eax
         4070e3  add b.[ecx - 0x3effbf97], cl
         4070e9  imul eax, [eax], L4069df
         4070f0  pop esp
         4070f1  push 0x40
         4070f3  add b.[esi - 0x3cffbf96], dl
         4070f9  push 0x40
         4070fb  add b.[eax + 0x6b], al
         4070fe  inc eax
         4070ff  add b.[esi - 0x69ffbf95], dl
         407105  imul eax, [eax], 0x12
         407109  insb b.es:[edi], dx
         40710a  inc eax
         40710b  add b.[esi + 0x1a00406c], cl
         407111  insd es:[edi], dx
         407112  inc eax
         407113  add b.[esi + ebp*2 + 0x40], ch
         407117  add b.[ecx - 0x21ffbf92], ch
         40711d  outsb dx, b.[esi]
         40711e  inc eax
         40711f  add b.[ebx], dl
         407121  outsd dx, [esi]
         407122  inc eax
         407123  add b.[ecx + 0x6f], bl
         407126  inc eax
         407127  add b.[esi - 0x20ffbf91], cl
         40712d  outsd dx, [esi]
         40712e  inc eax
         40712f  add b.[ecx], ch
         407131  jo <b407173>
         407133  add b.[esi], bh
         407135  insd es:[edi], dx
         407136  inc eax
         407137  add b.[ebp + 0x6d], al
         40713a  inc eax
         40713b  add b.[ebp + ebp*2 + 0x40], cl
         40713f  add b.[ebx + 0x6d], dl
         407142  inc eax
         407143  add b.[edx + 0x6d], bl
         407146  inc eax
         407147  add b.[ecx + 0x6d], ah
         40714a  inc eax
         40714b  .byte 0x00
