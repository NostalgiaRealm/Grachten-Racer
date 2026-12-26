#include "webaudio.h"

#include <math.h>
#include <string.h>

#include "engine/memixer.h"
#include "engine/meutil.h"
#include "host.h"

MEWebListener::MEWebListener() : m_position(0.0f, 0.0f, 0.0f), m_right(1.0f, 0.0f, 0.0f), m_velocity(0.0f, 0.0f, 0.0f)
{
}

void MEWebListener::SetPosition(float p_x, float p_y, float p_z)
{
    m_position = MEVector3(p_x, p_y, p_z);
}

// The game's coordinates are left-handed: up x front is right.
void MEWebListener::SetOrientation(float p_frontX, float p_frontY, float p_frontZ, float p_upX, float p_upY, float p_upZ)
{
    m_right = MEVector3(p_upY * p_frontZ - p_upZ * p_frontY, p_upZ * p_frontX - p_upX * p_frontZ,
                        p_upX * p_frontY - p_upY * p_frontX);
}

void MEWebListener::SetVelocity(float p_x, float p_y, float p_z)
{
    m_velocity = MEVector3(p_x, p_y, p_z);
}

MEWebAudioManager::MEWebAudioManager(const char* p_configFile) : MEAudioManager(p_configFile), m_volume(1.0f)
{
    m_updateTimer = 0; // the original leaves it as it is
    m_volumeBeforeMute = 1.0f;
    m_ready = true;
    delete g_audioManager;
    g_audioManager = this;
}

MEWebAudioManager::~MEWebAudioManager()
{
    DeleteSources();
}

CString MEWebAudioManager::GetName()
{
    return "Web Audiomanager";
}

MEListener* MEWebAudioManager::GetListener()
{
    if (!m_listener) {
        m_listener = new MEWebListener;
    }
    return m_listener;
}

void MEWebAudioManager::SetVolume(float p_volume)
{
    m_volume = HostClamp(p_volume, 0.0f, 1.0f);
    HostBusVolume(HOST_BUS_EFFECTS, m_volume);
}

float MEWebAudioManager::GetVolume()
{
    return m_volume;
}

void MEWebAudioManager::Flush()
{
    const MEWebListener& listener = *static_cast<MEWebListener*>(GetListener());
    for (unsigned int i = 0; i < m_sources.size(); i++) {
        if (MEWeb3DAudioSource* source = dynamic_cast<MEWeb3DAudioSource*>(m_sources[i])) {
            source->Place(listener);
        }
    }
}

// The original goes on asking a boat that is gone where it is.
void MEWebAudioManager::Forget(const void* p_object)
{
    for (unsigned int i = 0; i < m_sources.size(); i++) {
        if (m_sources[i]->m_object == p_object) {
            m_sources[i]->m_object = NULL;
        }
    }
}

void PortForgetSounds(const void* p_object)
{
    if (MEWebAudioManager* manager = dynamic_cast<MEWebAudioManager*>(g_audioManager)) {
        manager->Forget(p_object);
    }
}

ME3DAudioSource* MEWebAudioManager::Create3DSource(const char* p_name, MEObject* p_object)
{
    return new MEWeb3DAudioSource(p_name, p_object);
}

ME3DAudioSource* MEWebAudioManager::Clone3DSource(ME3DAudioSource* p_source, MEObject* p_object)
{
    return new MEWeb3DAudioSource(static_cast<MEWeb3DAudioSource*>(p_source), p_object);
}

// The page has read the file already, so it is all the same whether it was to be streamed.
MEStereoAudioSource* MEWebAudioManager::CreateStereoSource(const char* p_name, MEObject* p_object, bool)
{
    return new MEWebStereoAudioSource(p_name, p_object);
}

MEStereoAudioSource* MEWebAudioManager::CloneStereoSource(MEStereoAudioSource* p_source, MEObject* p_object)
{
    return new MEWebStereoAudioSource(static_cast<MEWebStereoAudioSource*>(p_source), p_object);
}

void MESetVolume(int, float p_volume)
{
    HostBusVolume(HOST_BUS_MUSIC, HostClamp(p_volume, 0.0f, 1.0f));
}

MEWebVoice::MEWebVoice() : m_voice(HostVoiceNew()), m_loaded(false), m_pitch(1.0f), m_left(1.0f), m_right(1.0f)
{
}

MEWebVoice::~MEWebVoice()
{
    HostVoiceDelete(m_voice);
}

void MEWebVoice::Load(const CString& p_name)
{
    CString name = MENormalizeName(p_name);
    name = CString((const char*) name + 3); // without the drive
    name.Replace('\\', '/');
    m_loaded = HostVoiceLoad(m_voice, name);
    if (!m_loaded) {
        MEDebugPrint("ERROR: sound: could not load %s\n", (const char*) p_name);
    }
}

void MEWebVoice::Copy(const MEWebVoice& p_voice)
{
    HostVoiceCopy(m_voice, p_voice.m_voice);
    m_loaded = p_voice.m_loaded;
}

// Calls to the page cost time, so only for what can be heard.
void MEWebVoice::Set(float p_pitch, float p_left, float p_right)
{
    if (!isfinite(p_pitch + p_left + p_right)) {
        MEDebugPrint("ERROR: sound: no number for pitch or volume\n");
        return;
    }
    p_pitch = HostClamp(p_pitch, 0.0f, 8.0f);
    if (fabs(p_pitch - m_pitch) > 0.0005f || fabs(p_left - m_left) > 0.0005f || fabs(p_right - m_right) > 0.0005f) {
        m_pitch = p_pitch;
        m_left = p_left;
        m_right = p_right;
        HostVoiceSet(m_voice, m_pitch, m_left, m_right);
    }
}

// What plays already goes on. What was stopped goes on where it was: the game calls
// Rewind when it wants the start.
void MEWebVoice::Play(bool p_loop)
{
    if (m_loaded) {
        HostVoicePlay(m_voice, p_loop);
    }
}

bool MEWebVoice::IsPlaying()
{
    return m_loaded && HostVoicePlaying(m_voice);
}

void MEWebVoice::Stop()
{
    HostVoiceStop(m_voice);
}

void MEWebVoice::SetPlayTime(float p_seconds)
{
    HostVoiceSeek(m_voice, HostMax(p_seconds, 0.0f));
}

MEWebStereoAudioSource::MEWebStereoAudioSource(const char* p_name, MEObject* p_object)
    : MEStereoAudioSource(p_name, p_object), m_volume(1.0f), m_left(1.0f), m_right(1.0f)
{
    if (p_name) {
        SetName(GetName());
    }
}

MEWebStereoAudioSource::MEWebStereoAudioSource(MEWebStereoAudioSource* p_source, MEObject* p_object)
    : MEStereoAudioSource(p_source, p_object), m_volume(1.0f), m_left(1.0f),
      m_right(1.0f)
{
    m_voice.Copy(p_source->m_voice);
}

bool MEWebStereoAudioSource::SetName(const char* p_name)
{
    MEAudioSource::SetName(p_name);
    m_voice.Load(GetName());
    return m_voice.m_loaded;
}

void MEWebStereoAudioSource::Place()
{
    m_voice.Set(m_voice.m_pitch, m_volume * m_left, m_volume * m_right);
}

void MEWebStereoAudioSource::SetVolume(float p_volume)
{
    m_volume = p_volume;
    Place();
}

void MEWebStereoAudioSource::SetPan(float p_left, float p_right)
{
    m_left = HostClamp(p_left, 0.0f, 1.0f);
    m_right = HostClamp(p_right, 0.0f, 1.0f);
    Place();
}

MEWeb3DAudioSource::MEWeb3DAudioSource(const char* p_name, MEObject* p_object)
    : ME3DAudioSource(p_name, p_object), m_position(0.0f, 0.0f, 0.0f), m_velocity(0.0f, 0.0f, 0.0f),
      m_volume(1.0f), m_pitch(1.0f), m_dopplerScale(1.0f), m_distanceScale(1.0f), m_min(1.0f), m_max(5000.0f),
      m_audible(true)
{
    if (p_name) {
        SetName(GetName());
    }
}

MEWeb3DAudioSource::MEWeb3DAudioSource(MEWeb3DAudioSource* p_source, MEObject* p_object)
    : ME3DAudioSource(p_source, p_object), m_position(0.0f, 0.0f, 0.0f),
      m_velocity(0.0f, 0.0f, 0.0f), m_volume(1.0f), m_pitch(1.0f), m_dopplerScale(1.0f), m_distanceScale(1.0f),
      m_min(1.0f), m_max(5000.0f), m_audible(true)
{
    m_voice.Copy(p_source->m_voice);
}

bool MEWeb3DAudioSource::SetName(const char* p_name)
{
    MEAudioSource::SetName(p_name);
    m_voice.Load(GetName());
    return m_voice.m_loaded;
}

void MEWeb3DAudioSource::SetPosition(float p_x, float p_y, float p_z)
{
    m_position = MEVector3(p_x, p_y, p_z);
}

void MEWeb3DAudioSource::SetVelocity(float p_x, float p_y, float p_z)
{
    m_velocity = MEVector3(p_x, p_y, p_z);
}

void MEWeb3DAudioSource::SetMinMaxDistance(float p_min, float p_max, bool p_audible)
{
    m_min = p_min;
    m_max = p_max;
    m_audible = p_audible;
}

// The manager places the sounds only now and then. A new one can't wait for that.
void MEWeb3DAudioSource::Play(bool p_loop)
{
    if (!IsPlaying()) {
        Update();
        Place(*static_cast<MEWebListener*>(g_audioManager->GetListener()));
    }
    m_voice.Play(p_loop);
}

// How A3D did this isn't known in detail. This is the usual way: half as loud at twice
// the distance, which the distance scale makes slower or faster; a shift in pitch by the
// speeds along the line between the two; and left and right by the angle.
void MEWeb3DAudioSource::Place(const MEWebListener& p_listener)
{
    const float speedOfSound = 343.0f;
    MEVector3 way = m_position - p_listener.m_position;
    float distance = sqrtf(way.Dot(way));

    float loudness = m_volume;
    if (distance > m_max && !m_audible) {
        loudness = 0.0f;
    }
    else {
        float heard = HostClamp(distance, m_min, m_max);
        loudness *= m_min / (m_min + m_distanceScale * (heard - m_min));
    }

    float side = 0.0f; // -1 left, 1 right
    float shift = 1.0f;
    if (distance > 0.001f) {
        MEVector3 direction = way * (1.0f / distance);
        side = direction.Dot(p_listener.m_right) * HostMin(distance, 1.0f);
        float limit = 0.5f * speedOfSound;
        float listener = HostClamp(p_listener.m_velocity.Dot(direction) * m_dopplerScale, -limit, limit);
        float source = HostClamp(m_velocity.Dot(direction) * m_dopplerScale, -limit, limit);
        shift = (speedOfSound + listener) / (speedOfSound + source);
    }
    // The other ear always hears something too.
    float angle = (HostClamp(side, -1.0f, 1.0f) * 0.8f + 1.0f) * (3.14159265f / 4.0f);

    m_voice.Set(m_pitch * shift, loudness * HostMin(1.0f, sqrtf(2.0f) * cosf(angle)),
                loudness * HostMin(1.0f, sqrtf(2.0f) * sinf(angle)));
}
