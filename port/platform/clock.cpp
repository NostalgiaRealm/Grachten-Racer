#include "clock.h"

#include "host.h"

static uint32_t g_random = 1;

unsigned long PortGetTickCount()
{
    return g_hostTick;
}

int PortRandom()
{
    g_random = g_random * 214013 + 2531011;
    return g_random >> 16 & 0x7fff;
}

void PortSetRandomSeed(unsigned int p_seed)
{
    g_random = p_seed;
}
