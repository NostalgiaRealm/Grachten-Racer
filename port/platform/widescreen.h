#ifndef PORT_WIDESCREEN_H
#define PORT_WIDESCREEN_H

// The game is made for screens of 4 by 3. It still gets one: the biggest that fits in the
// window (MEFrameAPI::UpdateSize). The picture goes on around it, to the edges of the window.

// How far the picture goes on at each side, in widths of the 4 by 3 screen, and above and
// below it, in heights.
float PortSideSpace();
float PortTopSpace();
float PortBottomSpace();
void PortSetSpace(float p_side, float p_top, float p_bottom);

// The horizontal angle of the whole picture, for one of p_fov on the 4 by 3 screen.
float PortWideAngle(float p_fov);

#endif // PORT_WIDESCREEN_H
