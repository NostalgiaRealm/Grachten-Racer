#ifndef PORT_FILES_H
#define PORT_FILES_H

#include <stdio.h>
#include <string>

// The files of the game, by the names it knows them under: C:\MEDIA\..., in any case. The
// drive C: is the installed game. What has no folder in front (\profile.iff) is what the game
// itself writes: the profiles, the settings and the high scores.

// Its name when it is there, else "".
std::string PortFindFile(const char* p_path);
// The path of a copy that the C++ library can open; there is only one at a time.
std::string PortCopyFile(const char* p_path);
std::string PortPathToWrite(const char* p_path); // "" when the game may not write there
bool PortReplaceFile(const char* p_from, const char* p_to);
unsigned long long PortGetFileTime(const char* p_path); // 0 without the file

FILE* PortOpenFile(const char* p_path, const char* p_mode);
FILE* PortOpenTexture(unsigned long p_offset); // of its data in TextureDB.dat
int PortCloseFile(FILE* p_file);

#endif // PORT_FILES_H
