// Made by port/editions/kameleon/update.py.
// The port's moviemodule.cpp, for a game without films.

#include "moviemodule.h"

#include <math.h>
#include <stdlib.h>

#include "engine/meimage.h"
#include "grachtenapp.h"
#include "host.h"
#include "meframe.h"

CMovieModule::CMovieModule(const char* p_file)
    : m_file(p_file), m_voice(0), m_picture(NULL), m_time(0.0), m_last(0), m_skipped(false)
{
}

CMovieModule::~CMovieModule()
{
    Close();
}

void CMovieModule::Open()
{
    if (theApp.m_config.GetSkipVideosByte()) {
        return;
    }
    CString name = m_file;
    name.MakeUpper();
    int size = 0;
    unsigned char* data = HostReadFile(name, &size);
    if (!data) {
        MEDebugPrint("movie: there is no %s\n", (const char*) m_file);
        return;
    }
    bool ok = m_movie.Open(data, size);
    free(data);
    if (!ok) {
        MEDebugPrint("ERROR: movie: could not play %s\n", (const char*) m_file);
        return;
    }
    MakePicture();
    if (m_movie.GetSound()) {
        m_voice = HostVoiceNew();
        HostVoiceBus(m_voice, HOST_BUS_MOVIE);
        HostVoiceSamples(m_voice, m_movie.GetSound(), m_movie.GetSoundLength(), m_movie.GetSoundRate());
    }
    m_last = g_hostTick;
    HostMovie(true);
}

void CMovieModule::Close()
{
    if (m_voice) {
        HostVoiceDelete(m_voice);
        m_voice = 0;
    }
    if (m_picture) {
        HostMovie(false);
    }
    delete m_picture;
    m_picture = NULL;
    m_movie.Close();
}

// The clock moves the video on, and what is heard corrects it: the clock of the sound
// device is a little different, and the sound counts in steps. When the two are far apart
// the sound moves instead. That is also what happens when there is no sound at first, as
// in a browser that waits for a click.
void CMovieModule::KeepTime()
{
    // The game stands still while its window isn't active, and so does the video.
    m_time += HostMin((g_hostTick - m_last) * 0.001, 0.1);
    m_last = g_hostTick;
    if (!m_voice) {
        return;
    }
    double wanted = m_time + m_movie.GetSoundLead();
    if (wanted < 0.0 || wanted * m_movie.GetSoundRate() >= m_movie.GetSoundLength()) {
        return; // before it starts, or after its end
    }
    double difference = HostVoiceTime(m_voice) - wanted;
    if (!HostVoicePlaying(m_voice) || fabs(difference) > 0.15) {
        HostVoiceSeek(m_voice, wanted);
        HostVoicePlay(m_voice, false);
    }
    else {
        m_time += difference * 0.05;
    }
}

void CMovieModule::MakePicture()
{
    MEColor* pixels = new MEColor[m_movie.GetWidth() * m_movie.GetHeight()]; // the image deletes it
    m_movie.GetPixels((unsigned char*) pixels);
    MEImage image(m_movie.GetWidth(), m_movie.GetHeight(), pixels, false);
    std::vector<MEImage*> images(1, &image);
    METextureOptions options = {};
    delete m_picture;
    m_picture = g_3dAPI->CreateTexture();
    m_picture->Create(images, options);
}

int CMovieModule::Update()
{
    if (m_skipped || m_movie.IsOver()) {
        return CHOICE_MOVIE_DONE;
    }
    KeepTime();
    if (m_movie.Advance(m_time)) {
        MakePicture();
    }
    if (g_3dAPI->BeginScene()) {
        static_cast<MEFrameAPI*>(g_3dAPI)->DrawPicture(m_picture);
        g_3dAPI->EndScene();
    }
    g_3dAPI->Flip();
    return 0;
}
