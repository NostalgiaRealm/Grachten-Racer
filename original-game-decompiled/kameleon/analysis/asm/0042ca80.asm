; CMovieModule::CMovieModule(CString p_file) : m_file(p_file), m_replacedAPI(false)
=== B 42ca80 (A 0x42d800 ('CMovieModule::CMovieModule(CString p_file) : m_file(p_file), m_replacedAPI(false)', 'game/moviemodule.cpp', 'FUNCTION'))
         42ca80  push -1
         42ca82  push <b4e69b0>
         42ca87  mov eax, fs:[0]
         42ca8d  push eax
         42ca8e  mov fs:[0], esp
         42ca95  push ecx
         42ca96  push esi
         42ca97  mov esi, ecx
         42ca99  mov [esp + 4], esi
         42ca9d  mov [esp + 0x10], 0
         42caa5  call <CModule::CModule>
         42caaa  lea eax, [esp + 0x18]
         42caae  lea ecx, [esi + 4]
         42cab1  push eax
         42cab2  mov b.[esp + 0x14], 1
         42cab7  call <??0CString@@QAE@ABV0@@Z>
         42cabc  lea ecx, [esp + 0x18]
         42cac0  mov b.[esi + 8], 0
         42cac4  mov [esi], <SIZE 0x54>
         42caca  mov [esp + 0x10], 0xffffffff
         42cad2  call <??1CString@@QAE@XZ>
         42cad7  mov ecx, [esp + 8]
         42cadb  mov eax, esi
         42cadd  pop esi
         42cade  mov fs:[0], ecx
         42cae5  add esp, 0x10
         42cae8  ret 4
