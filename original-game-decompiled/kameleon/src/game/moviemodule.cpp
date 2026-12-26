#include "moviemodule.h"

#include "screens.h"

DECOMP_SIZE_ASSERT(CMovieModule, 0x0c)

// The Kameleon program can't play films: MEMovie and the DirectShow code are gone, and
// the film screens are over in their first frame. The CD has no Media/Movies folder.
// The names of the films are still made (see CGrachtenApp::OpenScreen).

// FUNCTION: GRACHTEN 0x0042d800
// FUNCTION: KAMELEON 0x0042ca80
CMovieModule::CMovieModule(CString p_file) : m_file(p_file), m_replacedAPI(false)
{
}

// FUNCTION: GRACHTEN 0x0042d8a0
// FUNCTION: KAMELEON 0x0042cb10
CMovieModule::~CMovieModule()
{
}

// FUNCTION: GRACHTEN 0x0042d910
// FUNCTION: KAMELEON 0x0042cb60
void CMovieModule::Open()
{
}

// FUNCTION: GRACHTEN 0x0042da90
// FUNCTION: KAMELEON 0x0042cb60
void CMovieModule::Close()
{
}

// FUNCTION: GRACHTEN 0x0042dae0
// FUNCTION: KAMELEON 0x0042cb70
int CMovieModule::Update()
{
    return CHOICE_MOVIE_DONE;
}
