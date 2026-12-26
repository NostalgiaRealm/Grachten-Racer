#include "host.h"

#include <emscripten.h>

HostPicture g_hostPicture = {640, 480, 0, 640, 480, false, 1.0f};
unsigned long g_hostTick = 1000;

// Module.host is source/engine/host.js.

EM_JS(unsigned char*, host_file, (const char* name, int* size), {
    const data = Module.host.readFile(UTF8ToString(name));
    if (!data) return 0;
    const at = _malloc(data.length || 1);
    HEAPU8.set(data, at);
    HEAP32[size >> 2] = data.length;
    return at;
});
unsigned char* HostReadFile(const char* p_name, int* p_size) { return host_file(p_name, p_size); }

EM_JS(int, host_has_file, (const char* name), { return Module.host.hasFile(UTF8ToString(name)) ? 1 : 0; });
bool HostHasFile(const char* p_name) { return host_has_file(p_name) != 0; }

EM_JS(unsigned char*, host_texture, (unsigned long offset, int* size), {
    const data = Module.host.readTexture(offset);
    if (!data) return 0;
    const at = _malloc(data.length);
    HEAPU8.set(data, at);
    HEAP32[size >> 2] = data.length;
    return at;
});
unsigned char* HostReadTexture(unsigned long p_offset, int* p_size) { return host_texture(p_offset, p_size); }

EM_JS(double, host_prepare, (int screen, const char* scenery, const char* stage), {
    return Module.host.prepareScreen(screen, UTF8ToString(scenery), UTF8ToString(stage));
});
float HostPrepareScreen(int p_screen, const char* p_scenery, const char* p_stage) { return host_prepare(p_screen, p_scenery, p_stage); }

EM_JS(void, host_saved, (), { Module.host.saved(); });
void HostSaved() { host_saved(); }
EM_JS(void, host_screen, (int screen), { Module.host.screenOpened(screen); });
void HostScreenOpened(int p_screen) { host_screen(p_screen); }
EM_JS(void, host_settings, (), { Module.host.openSettings(); });
void HostOpenSettings() { host_settings(); }
EM_JS(void, host_quit, (), { Module.host.quit(); });
void HostQuit() { host_quit(); }
EM_JS(void, host_movie, (int plays), { Module.host.movie(!!plays); });
void HostMovie(bool p_plays) { host_movie(p_plays); }

EM_JS(int, voice_new, (), { return Module.host.audio.create(); });
int HostVoiceNew() { return voice_new(); }
EM_JS(void, voice_delete, (int v), { Module.host.audio.destroy(v); });
void HostVoiceDelete(int p_voice) { voice_delete(p_voice); }
EM_JS(int, voice_load, (int v, const char* name), { return Module.host.audio.load(v, UTF8ToString(name)) ? 1 : 0; });
bool HostVoiceLoad(int p_voice, const char* p_name) { return voice_load(p_voice, p_name) != 0; }
EM_JS(void, voice_copy, (int v, int from), { Module.host.audio.copy(v, from); });
void HostVoiceCopy(int p_voice, int p_from) { voice_copy(p_voice, p_from); }
EM_JS(void, voice_samples, (int v, const float* samples, int length, int rate), {
    Module.host.audio.samples(v, HEAPF32.subarray(samples >> 2, (samples >> 2) + length * 2), rate);
});
void HostVoiceSamples(int p_voice, const float* p_samples, int p_length, int p_rate) { voice_samples(p_voice, p_samples, p_length, p_rate); }
EM_JS(void, voice_bus, (int v, int bus), { Module.host.audio.setBus(v, bus); });
void HostVoiceBus(int p_voice, HostBus p_bus) { voice_bus(p_voice, p_bus); }
EM_JS(void, voice_play, (int v, int loop), { Module.host.audio.play(v, !!loop); });
void HostVoicePlay(int p_voice, bool p_loop) { voice_play(p_voice, p_loop); }
EM_JS(void, voice_stop, (int v), { Module.host.audio.stop(v); });
void HostVoiceStop(int p_voice) { voice_stop(p_voice); }
EM_JS(int, voice_playing, (int v), { return Module.host.audio.playing(v) ? 1 : 0; });
bool HostVoicePlaying(int p_voice) { return voice_playing(p_voice) != 0; }
EM_JS(void, voice_seek, (int v, double seconds), { Module.host.audio.seek(v, seconds); });
void HostVoiceSeek(int p_voice, double p_seconds) { voice_seek(p_voice, p_seconds); }
EM_JS(double, voice_time, (int v), { return Module.host.audio.time(v); });
double HostVoiceTime(int p_voice) { return voice_time(p_voice); }
EM_JS(void, voice_set, (int v, float pitch, float left, float right), { Module.host.audio.set(v, pitch, left, right); });
void HostVoiceSet(int p_voice, float p_pitch, float p_left, float p_right) { voice_set(p_voice, p_pitch, p_left, p_right); }
EM_JS(void, bus_volume, (int bus, float volume), { Module.host.audio.setVolume(bus, volume); });
void HostBusVolume(HostBus p_bus, float p_volume) { bus_volume(p_bus, p_volume); }
EM_JS(void, pause_sound, (int pause), { Module.host.audio.pause(!!pause); });
void HostPauseSound(bool p_pause) { pause_sound(p_pause); }

EM_JS(int, music_load, (int track), { return Module.host.audio.musicLoad(track) ? 1 : 0; });
bool HostMusicLoad(int p_track) { return music_load(p_track) != 0; }
EM_JS(void, music_play, (), { Module.host.audio.musicPlay(); });
void HostMusicPlay() { music_play(); }
EM_JS(void, music_stop, (), { Module.host.audio.musicStop(); });
void HostMusicStop() { music_stop(); }
EM_JS(int, music_playing, (), { return Module.host.audio.musicPlaying() ? 1 : 0; });
bool HostMusicPlaying() { return music_playing() != 0; }
