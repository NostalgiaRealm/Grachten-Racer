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

// Of the page, as parts of the width and the height of the picture.
static float g_hudLeft;
static float g_hudBottom;
static float g_hudRight;
static float g_hudTop;
static float g_hudScale = 1.0f;

static float TallWidths() { return (1.0f + g_top + g_bottom) * 0.75f; }

float PortHudLeft() { return g_hudLeft * (1.0f + 2.0f * g_side) - g_side; }
float PortHudRight() { return g_side - g_hudRight * (1.0f + 2.0f * g_side); }
float PortHudTop() { return g_hudTop * TallWidths() - g_top * 0.75f; }
float PortHudBottom() { return g_bottom * 0.75f - g_hudBottom * TallWidths(); }
float PortHudScale() { return g_hudScale; }

void PortSetHud(float p_left, float p_bottom, float p_right, float p_top, float p_scale)
{
    g_hudLeft = p_left;
    g_hudBottom = p_bottom;
    g_hudRight = p_right;
    g_hudTop = p_top;
    g_hudScale = p_scale;
}

float PortWideAngle(float p_fov)
{
    return 2.0f * atan(tan(p_fov * 0.5f) * (1.0f + 2.0f * g_side));
}
