#include "input.h"

#include <string.h>

MEHostKeyboard::MEHostKeyboard()
{
    memset(m_down, 0, sizeof(m_down));
    memset(m_pressedSinceRead, 0, sizeof(m_pressedSinceRead));
}

// A key that went down and up between two frames still counts once.
bool MEHostKeyboard::Read()
{
    for (int i = 0; i < 0x100; i++) {
        m_keysHeld[i] = m_down[i] ? 0x80 : 0;
        m_keysPressed[i] = m_down[i] || m_pressedSinceRead[i];
        m_pressedSinceRead[i] = false;
    }
    return MEKeyboard::Read();
}

// What is down stays down: the page says when it goes up.
void MEHostKeyboard::Clear()
{
    MEKeyboard::Clear();
    memset(m_pressedSinceRead, 0, sizeof(m_pressedSinceRead));
}

void MEHostKeyboard::SetKey(int p_key, bool p_down)
{
    if (p_key <= 0 || p_key >= 0x100) {
        return;
    }
    m_down[p_key] = p_down;
    if (p_down) {
        m_pressedSinceRead[p_key] = true;
    }
}

MEHostJoystick::MEHostJoystick() : m_used(false), m_stickX(0.0f), m_stickY(0.0f)
{
    m_available = false;
}

bool MEHostJoystick::Read()
{
    m_x = m_stickX * g_axisScale;
    m_y = m_stickY * g_axisScale;
    return true;
}

void MEHostJoystick::Set(bool p_there, bool p_used, float p_x, float p_y)
{
    m_available = p_there;
    m_used = p_there && p_used;
    m_stickX = p_x;
    m_stickY = p_y;
}
