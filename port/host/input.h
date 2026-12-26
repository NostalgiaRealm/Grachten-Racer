#ifndef PORT_HOST_INPUT_H
#define PORT_HOST_INPUT_H

#include "engine/meinput.h"

// The keys, by the numbers of Windows (VK_LEFT). The page gives those of a keyboard, a
// controller and its own buttons all the same way.
class MEHostKeyboard : public MEKeyboard {
public:
    MEHostKeyboard();
    CString GetName() { return "Page"; }
    bool Read();
    bool SetActive(bool) { Clear(); return true; }
    void Clear();
    void SetKey(int p_key, bool p_down);

private:
    bool m_down[0x100];
    bool m_pressedSinceRead[0x100];
};

// The stick of a controller, for steering; its buttons are keys.
class MEHostJoystick : public MEJoystick {
public:
    MEHostJoystick();
    CString GetName() { return "Page joystick"; }
    bool Read();
    bool SetActive(bool) { return true; }
    void Clear() {}
    void Set(bool p_there, bool p_used, float p_x, float p_y);

    bool m_used; // it is what the player used last

private:
    float m_stickX;
    float m_stickY;
};

// Nothing in the game uses it but the level editor.
class MEHostMouse : public MEMouse {
public:
    CString GetName() { return "Page mouse"; }
    bool Read() { return true; }
    bool SetActive(bool) { return true; }
    void Clear() {}
    void GetPosition(MEVector2& p_pos) { p_pos.m_x = 0.0f; p_pos.m_y = 0.0f; }
};

#endif // PORT_HOST_INPUT_H
