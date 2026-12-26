#include "module.h"

// The Kameleon program plays no CD tracks. CGameModule::UpdateState (0x0041fc60) still
// calls this at the start of a race; the linker folded it with other empty functions.
// FUNCTION: GRACHTEN 0x0042f7c0
// FUNCTION: KAMELEON 0x0042cb60
void CModule::PlayRandomTrack() // name guessed
{
}

// FUNCTION: GRACHTEN 0x0042f820
// FUNCTION: KAMELEON 0x0042eb50
int CModule::Update()
{
    return 0;
}
