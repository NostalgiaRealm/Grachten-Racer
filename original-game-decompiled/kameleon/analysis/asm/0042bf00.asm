; int CCreditsModule::Update()
=== B 42bf00 (A None None)
         42bf00  mov eax, [<MEKeyboard* g_keyboard>]
         42bf05  mov dl, b.[eax + 0x14b]
         42bf0b  test dl, dl
         42bf0d  je L42bf15
         42bf0f  mov eax, 0x16
         42bf14  ret
L42bf15: 42bf15  jmp <int CGameModule::Update>
