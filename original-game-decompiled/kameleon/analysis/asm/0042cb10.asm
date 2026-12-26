; CMovieModule::~CMovieModule()
=== B 42cb10 (A 0x42d8a0 ('CMovieModule::~CMovieModule()', 'game/moviemodule.cpp', 'FUNCTION'))
         42cb10  push -1
         42cb12  push <b4e69c8>
         42cb17  mov eax, fs:[0]
         42cb1d  push eax
         42cb1e  mov fs:[0], esp
         42cb25  push ecx
         42cb26  push esi
         42cb27  mov esi, ecx
         42cb29  mov [esp + 4], esi
         42cb2d  mov [esi], <SIZE 0x54>
         42cb33  lea ecx, [esi + 4]
         42cb36  mov [esp + 0x10], 0
         42cb3e  call <??1CString@@QAE@XZ>
         42cb43  mov ecx, [esp + 8]
         42cb47  mov [esi], <class CModule {>
         42cb4d  pop esi
         42cb4e  mov fs:[0], ecx
         42cb55  add esp, 0x10
         42cb58  ret
