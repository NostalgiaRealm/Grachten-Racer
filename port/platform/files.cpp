#include "files.h"

#include <stdlib.h>
#include <string.h>
#include <unistd.h>

#include <map>
#include <string>

#include "host.h"

// The game's files are in the page's memory and only read; what the game writes is in /save,
// which the page keeps. See files.h for the names.

static const char* g_saveFolder = "/save/";
static std::map<FILE*, void*> g_open; // the memory under the files of the game that are open

// In capitals, with '/' between the folders and nothing in front.
static std::string Normalize(const char* p_path)
{
    if (toupper((unsigned char) p_path[0]) == 'C' && p_path[1] == ':') {
        p_path += 2;
    }
    std::string name;
    for (; *p_path; p_path++) {
        char c = *p_path == '\\' ? '/' : (char) toupper((unsigned char) *p_path);
        if (c == '/' && (name.empty() || name.back() == '/')) {
            continue;
        }
        name += c;
    }
    while (name.compare(0, 2, "./") == 0) {
        name.erase(0, 2);
    }
    return name;
}

static bool IsSaved(const std::string& p_name)
{
    return !p_name.empty() && p_name.find('/') == std::string::npos;
}

std::string PortFindFile(const char* p_path)
{
    std::string name = Normalize(p_path);
    if (IsSaved(name) && access((g_saveFolder + name).c_str(), R_OK) == 0) {
        return g_saveFolder + name;
    }
    return HostHasFile(name.c_str()) ? name : "";
}

std::string PortCopyFile(const char* p_path)
{
    std::string name = Normalize(p_path);
    if (IsSaved(name)) {
        return PortFindFile(p_path);
    }
    int size = 0;
    unsigned char* data = HostReadFile(name.c_str(), &size);
    if (!data) {
        return "";
    }
    std::string path = "/tmp/file";
    FILE* file = fopen(path.c_str(), "wb");
    if (file) {
        fwrite(data, 1, size, file);
        fclose(file);
    }
    free(data);
    return path;
}

std::string PortPathToWrite(const char* p_path)
{
    std::string name = Normalize(p_path);
    return IsSaved(name) ? g_saveFolder + name : "";
}

bool PortReplaceFile(const char* p_from, const char* p_to)
{
    std::string from = PortPathToWrite(p_from);
    std::string to = PortPathToWrite(p_to);
    return !from.empty() && !to.empty() && rename(from.c_str(), to.c_str()) == 0;
}

unsigned long long PortGetFileTime(const char* p_path)
{
    return PortFindFile(p_path).empty() ? 0 : 1;
}

static FILE* OpenMemory(unsigned char* p_data, int p_size)
{
    if (!p_data) {
        return NULL;
    }
    FILE* file = p_size > 0 ? fmemopen(p_data, p_size, "rb") : fopen("/dev/null", "rb");
    if (!file) {
        free(p_data);
        return NULL;
    }
    g_open[file] = p_data;
    return file;
}

FILE* PortOpenFile(const char* p_path, const char* p_mode)
{
    std::string name = Normalize(p_path);
    if (p_mode[0] != 'r') {
        return IsSaved(name) ? fopen((g_saveFolder + name).c_str(), p_mode) : NULL;
    }
    if (IsSaved(name)) {
        if (FILE* file = fopen((g_saveFolder + name).c_str(), p_mode)) {
            return file;
        }
    }
    int size = 0;
    unsigned char* data = HostReadFile(name.c_str(), &size);
    return OpenMemory(data, size);
}

FILE* PortOpenTexture(unsigned long p_offset)
{
    int size = 0;
    unsigned char* data = HostReadTexture(p_offset, &size);
    return OpenMemory(data, size);
}

int PortCloseFile(FILE* p_file)
{
    std::map<FILE*, void*>::iterator found = g_open.find(p_file);
    void* data = NULL;
    if (found != g_open.end()) {
        data = found->second;
        g_open.erase(found);
    }
    int result = fclose(p_file);
    free(data);
    return result;
}
