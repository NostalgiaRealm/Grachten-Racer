#ifndef MOVIEMODULE_H
#define MOVIEMODULE_H

#include "module.h"
#include "movie.h"
#include "screens.h"

class METexture;

// The port's version of src/game/moviemodule.h, which plays the videos through DirectShow
// and has the renderer of the game make place for that. Without the file, or when the
// settings say to skip the videos, it is over at once.
class CMovieModule : public CModule {
public:
    CMovieModule(const char* p_file);
    ~CMovieModule();
    void Open();
    void Close();
    int Update();

    void Skip() { m_skipped = true; }
    bool IsSkipped() const { return m_skipped; }

private:
    void KeepTime();
    void MakePicture();

    CString m_file;
    Movie m_movie;
    int m_voice; // its sound, of platform/host.h; 0 when there is none
    METexture* m_picture;
    double m_time;   // in seconds, from the first picture
    unsigned long m_last; // when KeepTime last ran, in milliseconds
    bool m_skipped;
};

#endif // MOVIEMODULE_H
