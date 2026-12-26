#ifndef PORT_WEBAUDIO_H
#define PORT_WEBAUDIO_H

#include "engine/audio/meaudio.h"

// The port's sound driver, in the place of the original's for Aureal A3D
// (src/engine/audio/mea3daudio.h).

class MEWebListener : public MEListener {
public:
    MEWebListener();
    void SetPosition(float p_x, float p_y, float p_z);
    void SetOrientation(float p_frontX, float p_frontY, float p_frontZ, float p_upX, float p_upY, float p_upZ);
    void SetVelocity(float p_x, float p_y, float p_z);

    MEVector3 m_position;
    MEVector3 m_right;
    MEVector3 m_velocity;
};

class MEWebAudioManager : public MEAudioManager {
public:
    MEWebAudioManager(const char* p_configFile);
    ~MEWebAudioManager();

    CString GetName();
    MEListener* GetListener();
    void SetVolume(float p_volume);
    float GetVolume();
    void SetNumFallbackSources(DWORD) {} // the page has no limit
    void Clear() {}
    void Forget(const void* p_object);
    void Flush(); // gives the 3D sounds their place
    ME3DAudioSource* Create3DSource(const char* p_name, MEObject* p_object);
    ME3DAudioSource* Clone3DSource(ME3DAudioSource* p_source, MEObject* p_object);
    MEStereoAudioSource* CreateStereoSource(const char* p_name, MEObject* p_object, bool p_streamed);
    MEStereoAudioSource* CloneStereoSource(MEStereoAudioSource* p_source, MEObject* p_object);

private:
    float m_volume;
};

// What the stereo and the 3D sounds have in common.
class MEWebVoice {
public:
    MEWebVoice();
    ~MEWebVoice();
    void Load(const CString& p_name);
    void Copy(const MEWebVoice& p_voice);
    void Set(float p_pitch, float p_left, float p_right);
    void Play(bool p_loop);
    bool IsPlaying();
    void Stop();
    void SetPlayTime(float p_seconds);

    int m_voice; // of platform/host.h
    bool m_loaded;
    float m_pitch;
    float m_left;
    float m_right;
};

class MEWebStereoAudioSource : public MEStereoAudioSource {
public:
    MEWebStereoAudioSource(const char* p_name, MEObject* p_object);
    MEWebStereoAudioSource(MEWebStereoAudioSource* p_source, MEObject* p_object);
    bool SetName(const char* p_name);
    void SetPriority(float) {}
    void SetVolume(float p_volume);
    void SetPitch(float p_pitch) { m_voice.Set(p_pitch, m_voice.m_left, m_voice.m_right); }
    float GetPitch() { return m_voice.m_pitch; }
    void Play(bool p_loop) { m_voice.Play(p_loop); }
    bool IsPlaying() { return m_voice.IsPlaying(); }
    void Stop() { m_voice.Stop(); }
    void SetPlayTime(float p_seconds) { m_voice.SetPlayTime(p_seconds); }
    void SetPan(float p_left, float p_right);

private:
    void Place();

    MEWebVoice m_voice;
    float m_volume;
    float m_left;
    float m_right;
};

class MEWeb3DAudioSource : public ME3DAudioSource {
public:
    MEWeb3DAudioSource(const char* p_name, MEObject* p_object);
    MEWeb3DAudioSource(MEWeb3DAudioSource* p_source, MEObject* p_object);
    bool SetName(const char* p_name);
    void SetPriority(float) {}
    void SetVolume(float p_volume) { m_volume = p_volume; }
    void SetPitch(float p_pitch) { m_pitch = p_pitch; }
    float GetPitch() { return m_pitch; }
    void Play(bool p_loop);
    bool IsPlaying() { return m_voice.IsPlaying(); }
    void Stop() { m_voice.Stop(); }
    void SetPlayTime(float p_seconds) { m_voice.SetPlayTime(p_seconds); }
    void SetPosition(float p_x, float p_y, float p_z);
    void GetPosition(MEVector3& p_position) { p_position = m_position; }
    void SetOrientation(float, float, float, float, float, float) {} // they sound the same all round
    void SetVelocity(float p_x, float p_y, float p_z);
    void SetDopplerScale(float p_scale) { m_dopplerScale = p_scale; }
    void SetMinMaxDistance(float p_min, float p_max, bool p_audible);
    void SetDistanceScale(float p_scale) { m_distanceScale = p_scale; }

    void Place(const MEWebListener& p_listener); // how loud, where and how high it sounds

private:
    MEWebVoice m_voice;
    MEVector3 m_position;
    MEVector3 m_velocity;
    float m_volume;
    float m_pitch;
    float m_dopplerScale;
    float m_distanceScale;
    float m_min;
    float m_max;
    bool m_audible; // still heard beyond m_max
};

#endif // PORT_WEBAUDIO_H
