#include "widescreen.h"

#include <math.h>

static float g_side;
static float g_top;
static float g_bottom;

float PortSideSpace()
{
    return g_side;
}

float PortTopSpace()
{
    return g_top;
}

float PortBottomSpace()
{
    return g_bottom;
}

void PortSetSpace(float p_side, float p_top, float p_bottom)
{
    g_side = p_side;
    g_top = p_top;
    g_bottom = p_bottom;
}

float PortWideAngle(float p_fov)
{
    return 2.0f * atan(tan(p_fov * 0.5f) * (1.0f + 2.0f * g_side));
}
