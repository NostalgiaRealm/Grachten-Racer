; BOOL WINAPI DriverEnumCallback(GUID* p_guid, LPSTR p_description, LPSTR p_name, LPVOID p_context, void* p_monitor)
=== B 4a03f0 (A 0x4a2040 ('BOOL WINAPI DriverEnumCallback(GUID* p_guid, LPSTR p_description, LPSTR p_name, LPVOID p_context, void* p_moni', 'engine/med3denum.cpp', 'FUNCTION'))
         4a03f0  sub esp, 0x10
         4a03f3  push ebx
         4a03f4  mov ebx, [esp + 0x1c]
         4a03f8  push ebp
         4a03f9  mov ebp, [esp + 0x24]
         4a03fd  push esi
         4a03fe  push edi
         4a03ff  push ebx
         4a0400  push ebp
         4a0401  push 'DIRECTX: Driver %s (%s)\n'
         4a0406  call <void MEDebugPrint>
         4a040b  push 0x370
         4a0410  call <??2@YAPAXI@Z>
         4a0415  mov esi, eax
         4a0417  add esp, 0x10
         4a041a  test esi, esi
         4a041c  jne L4a0428
         4a041e  pop edi
         4a041f  pop esi
         4a0420  pop ebp
         4a0421  pop ebx
         4a0422  add esp, 0x10
         4a0425  ret 0x14
L4a0428: 4a0428  mov ecx, 0xdc
         4a042d  xor eax, eax
         4a042f  mov edi, esi
         4a0431  rep stosd es:[edi], eax
         4a0433  mov edi, [esp + 0x24]
         4a0437  test edi, edi
         4a0439  je L4a0458
         4a043b  mov eax, edi
         4a043d  mov ecx, esi
         4a043f  mov edx, [eax]
         4a0441  mov [ecx], edx
         4a0443  mov edx, [eax + 4]
         4a0446  mov [ecx + 4], edx
         4a0449  mov edx, [eax + 8]
         4a044c  mov [ecx + 8], edx
         4a044f  mov eax, [eax + 0xc]
         4a0452  mov [esi + 0x10], esi
         4a0455  mov [ecx + 0xc], eax
L4a0458: 4a0458  push 0x27
         4a045a  lea ecx, [esi + 0x14]
         4a045d  push ebx
         4a045e  push ecx
         4a045f  call <_strncpy>
         4a0464  push 0x27
         4a0466  lea edx, [esi + 0x3c]
         4a0469  push ebp
         4a046a  push edx
         4a046b  call <_strncpy>
         4a0470  mov eax, [esp + 0x4c]
         4a0474  add esp, 0x18
         4a0477  mov [esi + 0x35c], eax
         4a047d  push 0
         4a047f  push <extern "C" const GUID IID_IDirectDraw7>
         4a0484  push <IMEDirectDraw7* g_pDD>
         4a0489  push edi
         4a048a  call [<DirectDrawCreateExFunc g_directDrawCreateEx>]
         4a0490  test eax, eax
         4a0492  jl L4a0592
         4a0498  xor ecx, ecx
         4a049a  mov eax, [<IMEDirectDraw7* g_pDD>]
         4a049f  mov [esp + 0x10], ecx
         4a04a3  mov [esp + 0x10], 0x5000
         4a04ab  mov [esp + 0x14], ecx
         4a04af  mov [esp + 0x18], ecx
         4a04b3  mov [esp + 0x1c], ecx
         4a04b7  mov edx, [eax]
         4a04b9  lea ecx, [esp + 0x2c]
         4a04bd  push ecx
         4a04be  lea ecx, [esi + 0x360]
         4a04c4  push ecx
         4a04c5  lea ecx, [esp + 0x18]
         4a04c9  push ecx
         4a04ca  push eax
         4a04cb  call [edx + 0x5c]
         4a04ce  lea eax, [esi + 0x64]
         4a04d1  lea ecx, [esi + 0x1e0]
         4a04d7  push ecx
         4a04d8  push eax
         4a04d9  mov [eax], 0x17c
         4a04df  mov [ecx], 0x17c
         4a04e5  mov edx, [<IMEDirectDraw7* g_pDD>]
         4a04eb  push edx
         4a04ec  mov edi, [edx]
         4a04ee  call [edi + 0x2c]
         4a04f1  mov eax, [<IMEDirectDraw7* g_pDD>]
         4a04f6  lea ecx, [esp + 0x28]
         4a04fa  mov [esp + 0x28], 0
         4a0502  push ecx
         4a0503  mov edx, [eax]
         4a0505  push <extern "C" const GUID IID_IDirect3D7>
         4a050a  push eax
         4a050b  call [edx]
         4a050d  test eax, eax
         4a050f  jge L4a052b
         4a0511  mov eax, [<IMEDirectDraw7* g_pDD>]
         4a0516  push eax
         4a0517  mov edx, [eax]
         4a0519  call [edx + 8]
         4a051c  pop edi
         4a051d  pop esi
         4a051e  pop ebp
         4a051f  mov eax, 1
         4a0524  pop ebx
         4a0525  add esp, 0x10
         4a0528  ret 0x14
L4a052b: 4a052b  mov eax, [esp + 0x28]
         4a052f  push esi
         4a0530  push <HRESULT WINAPI DeviceEnumCallback>
         4a0535  push eax
         4a0536  mov ecx, [eax]
         4a0538  call [ecx + 0xc]
         4a053b  mov eax, [esp + 0x28]
         4a053f  push eax
         4a0540  mov edx, [eax]
         4a0542  call [edx + 8]
         4a0545  mov eax, [<IMEDirectDraw7* g_pDD>]
         4a054a  push eax
         4a054b  mov ecx, [eax]
         4a054d  call [ecx + 8]
         4a0550  mov eax, [esi + 0x368]
         4a0556  test eax, eax
         4a0558  je L4a0589
         4a055a  mov eax, [<DdDriverData* g_firstDriver>]
         4a055f  mov ecx, <DdDriverData* g_firstDriver>
         4a0564  test eax, eax
         4a0566  je L4a0578
L4a0568: 4a0568  lea ecx, [eax + 0x36c]
         4a056e  mov eax, [eax + 0x36c]
         4a0574  test eax, eax
         4a0576  jne L4a0568
L4a0578: 4a0578  mov [ecx], esi
         4a057a  pop edi
         4a057b  pop esi
         4a057c  pop ebp
         4a057d  mov eax, 1
         4a0582  pop ebx
         4a0583  add esp, 0x10
         4a0586  ret 0x14
L4a0589: 4a0589  push esi
         4a058a  call <??3@YAXPAX@Z>
         4a058f  add esp, 4
L4a0592: 4a0592  pop edi
         4a0593  pop esi
         4a0594  pop ebp
         4a0595  mov eax, 1
         4a059a  pop ebx
         4a059b  add esp, 0x10
         4a059e  ret 0x14
