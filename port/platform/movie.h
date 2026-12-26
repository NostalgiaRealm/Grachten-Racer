#ifndef PORT_MOVIE_H
#define PORT_MOVIE_H

#include <string>

// A video of the game: an MPEG-1 file, decoded by third_party/pl_mpeg. It knows nothing of
// the game; src/game/moviemodule.cpp shows the pictures and plays the sound. It has
// no containers in here (compat/vc6.h).
class Movie {
public:
    Movie();
    ~Movie();

    bool Open(const unsigned char* p_data, int p_size); // false when it isn't such a file
    void Close();

    int GetWidth() const { return m_width; }
    int GetHeight() const { return m_height; }
    // All of its sound at once, left and right in turns; NULL when it has none.
    const float* GetSound() const { return m_sound; }
    int GetSoundLength() const { return m_soundLength; }
    int GetSoundRate() const { return m_soundRate; }
    // How much sound there is before the first picture, in seconds. Below 0 it starts later.
    double GetSoundLead() const { return m_soundLead; }

    // Goes on to the picture at this time, in seconds from the first one. False when that is
    // the one it had.
    bool Advance(double p_time);
    bool IsOver() const { return m_over; } // that time was after the last picture
    // The picture, from the top left: blue, green, red and a byte that stays as it is.
    void GetPixels(unsigned char* p_pixels) const;

private:
    Movie(const Movie&);
    Movie& operator=(const Movie&);
    void ReadSound();

    struct Decoder;
    Decoder* m_decoder;
    int m_width;
    int m_height;
    float* m_sound;
    int m_soundLength;
    int m_soundRate;
    double m_soundLead;
    bool m_over;
};

#endif // PORT_MOVIE_H
