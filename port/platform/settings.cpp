#include "settings.h"

PortSettings g_portSettings = {false, PORT_VIEW_4X, PORT_FOG_LIGHT, PORT_EDGES_SMOOTH, PORT_TEXTURES_SHARP, PORT_WATER_FINE};

PortEdgesChoice PortGetEdges()
{
    return g_portSettings.m_enhanced ? (PortEdgesChoice) g_portSettings.m_edges : PORT_EDGES_ORIGINAL;
}

PortTexturesChoice PortGetTextures()
{
    return g_portSettings.m_enhanced ? (PortTexturesChoice) g_portSettings.m_textures : PORT_TEXTURES_ORIGINAL;
}

PortWaterChoice PortGetWater()
{
    return g_portSettings.m_enhanced ? (PortWaterChoice) g_portSettings.m_water : PORT_WATER_ORIGINAL;
}

float PortViewDistance(float p_original)
{
    if (g_portSettings.m_enhanced) {
        switch (g_portSettings.m_view) {
        case PORT_VIEW_2X:
            return 400.0f;
        case PORT_VIEW_4X:
            return 800.0f;
        case PORT_VIEW_TRACK:
            return 3000.0f;
        }
    }
    return p_original;
}

int PortSectorDepth(int p_original)
{
    return g_portSettings.m_enhanced && g_portSettings.m_view != PORT_VIEW_ORIGINAL ? 40 : p_original;
}

bool PortFogRange(float* p_start, float* p_end)
{
    if (g_portSettings.m_enhanced) {
        if (g_portSettings.m_fog == PORT_FOG_OFF) {
            return false;
        }
        if (g_portSettings.m_fog == PORT_FOG_LIGHT) {
            // Halfway between where it started and the farthest there is to see.
            *p_start = (*p_start + 1.0f) * 0.5f;
            *p_end = 1.0f;
        }
    }
    return true;
}
