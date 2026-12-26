#include <windows.h>

#include <ctype.h>
#include <stdio.h>
#include <strings.h>

#include "host.h"

LONG CompareFileTime(const FILETIME* p_a, const FILETIME* p_b)
{
    uint64_t a = (uint64_t) p_a->dwHighDateTime << 32 | p_a->dwLowDateTime;
    uint64_t b = (uint64_t) p_b->dwHighDateTime << 32 | p_b->dwLowDateTime;
    return a < b ? -1 : a > b;
}

HANDLE FindFirstFile(const char*, WIN32_FIND_DATA*)
{
    return INVALID_HANDLE_VALUE;
}

BOOL FindNextFile(HANDLE, WIN32_FIND_DATA*)
{
    return FALSE;
}

BOOL FindClose(HANDLE)
{
    return TRUE;
}

int MessageBox(HWND, const char* p_text, const char*, UINT)
{
    fprintf(stderr, "%s\n", p_text);
    return 1;
}

BOOL GetClientRect(HWND, RECT* p_rect)
{
    p_rect->left = 0;
    p_rect->top = 0;
    p_rect->right = g_hostPicture.m_width;
    p_rect->bottom = g_hostPicture.m_height;
    return TRUE;
}

char* _strupr(char* p_text)
{
    for (char* c = p_text; *c; c++) {
        *c = (char) toupper((unsigned char) *c);
    }
    return p_text;
}

char* _strlwr(char* p_text)
{
    for (char* c = p_text; *c; c++) {
        *c = (char) tolower((unsigned char) *c);
    }
    return p_text;
}

int _stricmp(const char* p_a, const char* p_b)
{
    return strcasecmp(p_a, p_b);
}
