#ifndef PORT_SMOOTH_H
#define PORT_SMOOTH_H

#include "engine/memath.h"
#include "engine/metransform.h"

class MEPhysicsNavigator;

// The physics move a boat 50 times a second, in steps of 20 milliseconds, and a picture can come
// at any moment. So between two steps the boat is shown on its way from the last place to the
// new one. Every boat remembers its own two places: nothing has to be matched. The place that is
// shown is in the matrix of the control, for the camera and the rest of the game as well; while
// the physics run, the real one is back.
class PortSmoothMove {
public:
    PortSmoothMove(MEPhysicsNavigator* p_navigator, METransform& p_matrix, const float& p_left, float p_step);
    ~PortSmoothMove();
    void BeforeStep();

private:
    MEPhysicsNavigator* m_navigator;
    METransform& m_matrix;
    const float& m_left; // time that is not in a step yet
    float m_step;
};

void PortForgetMove(MEPhysicsNavigator* p_navigator);

// What the original did once per picture and that changes the race, happens as often as with 60
// pictures a second: true once every 16 milliseconds of the game.
bool PortIsPictureTime();

// What the timers of a computer's boat count for each question to its controller: the time of
// one picture, as with 60 a second.
enum { PORT_PICTURE_TIME = 17 };

#endif // PORT_SMOOTH_H
