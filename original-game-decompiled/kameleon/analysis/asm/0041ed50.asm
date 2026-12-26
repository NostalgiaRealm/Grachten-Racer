; CGameModule::CGameModule()
=== B 41ed50 (A 0x41f860 ('CGameModule::CGameModule()', 'game/gamemodule.cpp', 'FUNCTION'))
         41ed50  push -1
         41ed52  push <b4e5b9b>
         41ed57  mov eax, fs:[0]
         41ed5d  push eax
         41ed5e  mov fs:[0], esp
         41ed65  sub esp, 8
         41ed68  push esi
         41ed69  mov esi, ecx
         41ed6b  mov [esp + 8], esi
         41ed6f  call <CModule::CModule>
         41ed74  xor eax, eax
         41ed76  mov cl, 1
         41ed78  mov b.[esi + 4], al
         41ed7b  mov b.[esi + 5], cl
         41ed7e  mov b.[esi + 6], al
         41ed81  mov b.[esi + 7], al
         41ed84  mov b.[esi + 8], cl
         41ed87  mov [esp + 0x14], eax
         41ed8b  mov [esi + 0xc], eax
         41ed8e  mov [esi + 0x10], eax
         41ed91  mov [esi + 0x14], eax
         41ed94  mov [esi + 0x18], eax
         41ed97  mov [esi + 0x1c], eax
         41ed9a  mov [esi + 0x20], eax
         41ed9d  mov [esi + 0x24], eax
         41eda0  mov [esi + 0x28], eax
         41eda3  mov [esi + 0x30], 5
         41edaa  mov [esi + 0x38], eax
         41edad  mov cl, b.[esp + 7]
         41edb1  mov [esi + 0x40], eax
         41edb4  mov b.[esi + 0x3c], cl
         41edb7  mov [esi + 0x44], eax
         41edba  mov [esi + 0x48], eax
         41edbd  mov ecx, <a51ffa8>
         41edc2  mov b.[esp + 0x14], 9
         41edc7  mov [esi], <class CGameModule : public CModule {>
         41edcd  call <int CGameConfig::GetViewDistance>
         41edd2  dec eax
         41edd3  je L41ee18
         41edd5  dec eax
         41edd6  je L41edfd
         41edd8  dec eax
         41edd9  je L41ede3
         41eddb  mov edx, [<b4eed84>]
         41ede1  jmp L41ee1e
L41ede3: 41ede3  mov eax, [<static const float g_viewDistanceNear>]
         41ede8  mov [esi + 0x2c], eax
         41edeb  mov eax, esi
         41eded  pop esi
         41edee  mov ecx, [esp + 8]
         41edf2  mov fs:[0], ecx
         41edf9  add esp, 0x14
         41edfc  ret
L41edfd: 41edfd  mov ecx, [<static const float g_viewDistanceFar>]
         41ee03  mov eax, esi
         41ee05  mov [esi + 0x2c], ecx
         41ee08  pop esi
         41ee09  mov ecx, [esp + 8]
         41ee0d  mov fs:[0], ecx
         41ee14  add esp, 0x14
         41ee17  ret
L41ee18: 41ee18  mov edx, [<static const float g_viewDistanceMedium>]
L41ee1e: 41ee1e  mov ecx, [esp + 0xc]
         41ee22  mov [esi + 0x2c], edx
         41ee25  mov eax, esi
         41ee27  pop esi
         41ee28  mov fs:[0], ecx
         41ee2f  add esp, 0x14
         41ee32  ret
