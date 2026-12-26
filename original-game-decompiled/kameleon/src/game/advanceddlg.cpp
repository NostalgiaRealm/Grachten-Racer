#include "advanceddlg.h"
#include "grachtenapp.h" // theApp.m_config
#include "sound.h" // g_stringTable

DECOMP_SIZE_ASSERT(CAdvancedDlg, 0x14c)

// FUNCTION: GRACHTEN 0x004608f0
// FUNCTION: KAMELEON 0x004602c0
CAdvancedDlg::CAdvancedDlg(CWnd* p_parent) : CDialog(0x81, p_parent)
{
}

// FUNCTION: GRACHTEN 0x004609d0
// FUNCTION: KAMELEON 0x00460390
void CAdvancedDlg::DoDataExchange(CDataExchange* p_dx)
{
    DDX_Control(p_dx, IDOK, m_closeButton);
    DDX_Control(p_dx, 0x3f5, m_videoButton);
    DDX_Control(p_dx, 0x3f6, m_audioButton);
    DDX_Control(p_dx, 0x3f7, m_detailsButton);
}

// FUNCTION: GRACHTEN 0x00460a40
// FUNCTION: KAMELEON 0x004603e0
// Kameleon: no trouble button; the box for the sound shows what is set.
BOOL CAdvancedDlg::OnInitDialog()
{
    CDialog::OnInitDialog();
    SetWindowText(g_stringTable.GetString(10145));
    m_videoButton.SetWindowText(g_stringTable.GetString(100));
    m_audioButton.SetWindowText(g_stringTable.GetString(200));
    m_detailsButton.SetWindowText(g_stringTable.GetString(10166));
    m_closeButton.SetWindowText(g_stringTable.GetString(10168));
    CWnd* sound = GetDlgItem(0x3fd); // name guessed
    if (sound) {
        ::SendMessage(sound->m_hWnd, BM_SETCHECK, theApp.m_config.m_audio.m_driver == 1, 0);
    }
    return TRUE;
}
