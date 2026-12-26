#include "demomodule.h"
#include "directorcamera.h"
#include "shuttercontrol.h"
#include "game.h"
#include "gameinfo.h"
#include "grachtenapp.h"
#include "sound.h"
#include "screens.h"
#include "engine/meinput.h"

// FUNCTION: GRACHTEN 0x0042ca10
CCreditsModule::CCreditsModule() : m_text(NULL)
{
}

// FUNCTION: GRACHTEN 0x0042ca50
CCreditsModule::~CCreditsModule()
{
    if (m_text) {
        m_text->Release();
        m_text = NULL;
    }
}

// The linker folds this one and CHighScoreModule's into a single copy, the
// same jump the vtables of both classes carry.
// FUNCTION: GRACHTEN 0x0042cac0
void CCreditsModule::Close()
{
    CDemoModule::Close();
}

void CHighScoreModule::Close()
{
    CDemoModule::Close();
}

// FUNCTION: GRACHTEN 0x0042cad0
// FUNCTION: KAMELEON 0x0042bd60
// Kameleon: another logo.
void CCreditsModule::Open()
{
    CDemoModule::Open();
    m_logo = 0;
    m_line = 10077;
    CRipplingTextControl* text = new CRipplingTextControl(); // name guessed
    if (m_text != text) {
        if (m_text) {
            m_text->Release();
            m_text = NULL;
        }
        m_text = text;
        if (text) {
            text->AddRef();
        }
    }
    g_world->AddChild(m_text);
    m_text->SetLogo("LBLogo.bmp", "LBLogo_alpha.bmp");
    m_text->SetLogo("BridgeLogo.bmp", "BridgeLogo_alpha.bmp");
}

// name guessed
inline void ShowLine(CRipplingTextControl* p_text, int p_id)
{
    p_text->SetText(g_stringTable.GetString(p_id));
}

// This does what Escape did in the still credits, which this module replaces.
// FUNCTION: KAMELEON 0x0042bf00
int CCreditsModule::Update()
{
    if (g_keyboard->IsKeyDown(VK_ESCAPE)) {
        return CHOICE_CREDITS_DONE;
    }
    return CGameModule::Update();
}

// FUNCTION: GRACHTEN 0x0042cbb0
// FUNCTION: KAMELEON 0x0042be40
// Kameleon: another logo, and Ctrl+Alt+L+I for the hidden tracks is gone.
void CCreditsModule::UpdateState()
{
    if (m_text->IsDone()) {
        m_line++;
        if (*g_stringTable.GetString(m_line) == '\0') {
            switch (m_logo) {
            case 0:
                m_logo = 1;
                m_line = 10089;
                break;
            case 1:
                m_logo = 0;
                m_line = 10078;
                break;
            }
        }
        ShowLine(m_text, m_line);
        switch (m_logo) {
        case 0:
            m_text->SetLogo("LBLogo.bmp", "LBLogo_alpha.bmp");
            break;
        case 1:
            m_text->SetLogo("BridgeLogo.bmp", "BridgeLogo_alpha.bmp");
            break;
        }
    }
    CDemoModule::UpdateState();
}
