#include "music.h"

#include "host.h"

// The port's version of src/game/music.cpp. The original plays the audio tracks of the CD;
// here the page plays them. Without them there is no music, as in the original without the CD.

// m_deviceId says which CMusic plays, as the CD drive has only one.
static unsigned int g_lastId;

CMusic::CMusic() : m_deviceId(0), m_from(0), m_length(0)
{
}

CMusic::~CMusic()
{
    Stop();
}

bool CMusic::Load(int p_track)
{
    Stop();
    if (!HostMusicLoad(p_track)) {
        return false;
    }
    m_deviceId = ++g_lastId;
    return true;
}

bool CMusic::Open(char, int p_track)
{
    return Load(p_track);
}

bool CMusic::Play()
{
    if (!m_deviceId || m_deviceId != g_lastId) {
        return false;
    }
    HostMusicPlay();
    return true;
}

void CMusic::Stop()
{
    if (m_deviceId && m_deviceId == g_lastId) {
        HostMusicStop();
    }
    m_deviceId = 0;
}

bool CMusic::IsPlaying()
{
    return m_deviceId && m_deviceId == g_lastId && HostMusicPlaying();
}
