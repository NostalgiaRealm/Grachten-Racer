#include "advanceddlg.h"
#include "grachtenapp.h" // theApp.m_config

#include <istream> // VC6 ctype initialization for the dialog commands
#include "detaildlg.h"
#include "engine/medialog.h"
#include "gameconfig.h"

// The dialog's message map: four ON_COMMAND entries (0x3f5 up to 0x3f7 and 0x3fd),
// stored at 0x004efc00.
BEGIN_MESSAGE_MAP(CAdvancedDlg, CDialog)
    ON_COMMAND(0x3f5, OnVideo)
    ON_COMMAND(0x3f6, OnAudio)
    ON_COMMAND(0x3f7, OnDetails)
    ON_COMMAND(0x3fd, OnSound)
END_MESSAGE_MAP()

// FUNCTION: GRACHTEN 0x00460af0
void CAdvancedDlg::OnVideo()
{
    EnableWindow(FALSE);
    MEVideoDialog dialog(m_hWnd, 0x17);
    dialog.m_config = theApp.m_config.m_display;
    if (dialog.Run()) {
        theApp.m_config.m_display = dialog.m_config;
    }
    EnableWindow(TRUE);
}

// FUNCTION: GRACHTEN 0x00460c60
// FUNCTION: KAMELEON 0x00460640
// Kameleon: also sets the box for the sound.
void CAdvancedDlg::OnAudio()
{
    EnableWindow(FALSE);
    MEAudioDialog dialog(2, "Media\\AudioTest.wav", m_hWnd, 3);
    dialog.m_config = theApp.m_config.m_audio;
    if (dialog.Run()) {
        theApp.m_config.m_audio = dialog.m_config;
    }
    EnableWindow(TRUE);
    CWnd* sound = GetDlgItem(0x3fd); // name guessed
    if (sound) {
        ::SendMessage(sound->m_hWnd, BM_SETCHECK, theApp.m_config.m_audio.m_driver == 1, 0);
    }
}

// FUNCTION: GRACHTEN 0x00460d30
void CAdvancedDlg::OnDetails()
{
    CDetailDlg dialog;
    dialog.DoModal();
}

// The box for the sound: driver 1 is A3D, 0 is no sound. name guessed
// FUNCTION: KAMELEON 0x004604a0
void CAdvancedDlg::OnSound()
{
    theApp.m_config.m_audio.m_driver = ::SendMessage(GetDlgItem(0x3fd)->m_hWnd, BM_GETCHECK, 0, 0) == 1;
}
