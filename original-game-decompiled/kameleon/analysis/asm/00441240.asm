; CHeliCamera::CHeliCamera() : MECameraControl(NULL), m_velocity(0.0f, 0.0f, 0.0f), m_justPlaced(true), m_targetInSight(true)
=== B 441240 (A 0x442410 ('CHeliCamera::CHeliCamera() : MECameraControl(NULL), m_velocity(0.0f, 0.0f, 0.0f), m_justPlaced(true)', 'game/helicamera.cpp', 'FUNCTION'))
         441240  push esi
         441241  mov esi, ecx
         441243  push 0
         441245  call <MECameraControl::MECameraControl>
         44124a  mov al, 1
         44124c  mov [esi + 0xac], 0
         441256  mov [esi + 0xb0], 0
         441260  mov [esi + 0xb4], 0
         44126a  mov b.[esi + 0xb8], al
         441270  mov b.[esi + 0xb9], al
         441276  mov [esi], <SIZE 0xbc>
         44127c  mov eax, esi
         44127e  pop esi
         44127f  ret
