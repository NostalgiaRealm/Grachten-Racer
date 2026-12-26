#ifndef PORT_HOST_H
#define PORT_HOST_H

#include <stdint.h>
#include <string>

// What the game needs from the page around it (source/engine/host.js). Everything that goes
// from C++ to JavaScript is declared here; host/exports.cpp has the other direction.

template <class T>
inline T HostMin(T p_a, T p_b) { return p_a < p_b ? p_a : p_b; }
template <class T>
inline T HostMax(T p_a, T p_b) { return p_a > p_b ? p_a : p_b; }
template <class T>
inline T HostClamp(T p_value, T p_low, T p_high) { return p_value < p_low ? p_low : p_value > p_high ? p_high : p_value; }

// The size of the picture the game draws, in its own pixels: the page's size times the render
// scale. The canvas can have another size.
struct HostPicture {
    int m_width;
    int m_height;
    int m_samples;    // of the multisample buffer, 0 for none
    int m_outWidth;   // of the canvas
    int m_outHeight;
    bool m_touch;     // there are buttons over the lower part
    float m_touchTop; // where those start in a tall picture, as a part of the height
};
extern HostPicture g_hostPicture;

// The game's clock, in whole milliseconds. Only the frame loop moves it on.
extern unsigned long g_hostTick;

// A file of the game, by its name in capitals with '/' between the folders. Copies it to
// memory of malloc; NULL when it isn't there.
unsigned char* HostReadFile(const char* p_name, int* p_size);
bool HostHasFile(const char* p_name);
// The levels and the palette of a texture, by its place in TextureDB.dat.
unsigned char* HostReadTexture(unsigned long p_offset, int* p_size);

// How much of the files for this screen the page has: 1 when it can open. The page loads what
// is missing. The files of a track are named by those of its city and its course.
float HostPrepareScreen(int p_screen, const char* p_scenery, const char* p_stage);

void HostSaved();                    // the files in /save have changed
void HostScreenOpened(int p_screen); // and is on the page from now on
void HostOpenSettings();             // the player chose the advanced options
void HostQuit();
void HostMovie(bool p_plays);

// Sound: every source of the game is a voice of the page's mixer.
enum HostBus { HOST_BUS_EFFECTS, HOST_BUS_MUSIC, HOST_BUS_MOVIE };
int HostVoiceNew();
void HostVoiceDelete(int p_voice);
bool HostVoiceLoad(int p_voice, const char* p_name); // a .wav file; false when it isn't there
void HostVoiceCopy(int p_voice, int p_from);
void HostVoiceSamples(int p_voice, const float* p_samples, int p_length, int p_rate); // left and right in turns
void HostVoiceBus(int p_voice, HostBus p_bus);
void HostVoicePlay(int p_voice, bool p_loop);
void HostVoiceStop(int p_voice);
bool HostVoicePlaying(int p_voice);
void HostVoiceSeek(int p_voice, double p_seconds);
double HostVoiceTime(int p_voice);
void HostVoiceSet(int p_voice, float p_pitch, float p_left, float p_right);
void HostBusVolume(HostBus p_bus, float p_volume);
void HostPauseSound(bool p_pause);

// The race music is a file that plays while it loads.
bool HostMusicLoad(int p_track);
void HostMusicPlay();
void HostMusicStop();
bool HostMusicPlaying();

#endif // PORT_HOST_H
