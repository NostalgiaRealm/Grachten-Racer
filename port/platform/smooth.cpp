#include "smooth.h"

#include <math.h>
#include <string.h>

#include <unordered_map>

#include "game/game.h"

struct Move {
    METransform m_before; // where it was one step ago
    METransform m_now;    // where it is
    METransform m_shown;
};

static std::unordered_map<MEPhysicsNavigator*, Move> g_moves;

static bool IsSame(const METransform& p_a, const METransform& p_b)
{
    return memcmp(p_a.m_values, p_b.m_values, sizeof(p_a.m_values)) == 0;
}

static void Normalize(float* p_v)
{
    float length = sqrtf(p_v[0] * p_v[0] + p_v[1] * p_v[1] + p_v[2] * p_v[2]);
    for (int i = 0; i < 3 && length > 0.0f; i++) {
        p_v[i] /= length;
    }
}

// In one step a boat turns only a little, so the axes can go straight.
static METransform Between(const METransform& p_a, const METransform& p_b, float p_part)
{
    METransform result = p_b;
    float axes[3][3];
    for (int row = 0; row < 3; row++) {
        for (int column = 0; column < 4; column++) {
            int i = row * 4 + column;
            float value = p_a.m_values[i] + (p_b.m_values[i] - p_a.m_values[i]) * p_part;
            result.m_values[i] = value;
            if (column < 3) {
                axes[column][row] = value;
            }
        }
    }
    Normalize(axes[2]);
    float along = axes[1][0] * axes[2][0] + axes[1][1] * axes[2][1] + axes[1][2] * axes[2][2];
    for (int i = 0; i < 3; i++) {
        axes[1][i] -= axes[2][i] * along;
    }
    Normalize(axes[1]);
    for (int i = 0; i < 3; i++) {
        int j = (i + 1) % 3;
        int k = (i + 2) % 3;
        axes[0][i] = axes[1][j] * axes[2][k] - axes[1][k] * axes[2][j];
    }
    if (axes[0][0] * p_b.m_values[0] + axes[0][1] * p_b.m_values[4] + axes[0][2] * p_b.m_values[8] < 0.0f) {
        return p_b; // it was no turn
    }
    for (int row = 0; row < 3; row++) {
        for (int column = 0; column < 3; column++) {
            result.m_values[row * 4 + column] = axes[column][row];
        }
    }
    return result;
}

PortSmoothMove::PortSmoothMove(MEPhysicsNavigator* p_navigator, METransform& p_matrix, const float& p_left, float p_step)
    : m_navigator(p_navigator), m_matrix(p_matrix), m_left(p_left), m_step(p_step)
{
    std::unordered_map<MEPhysicsNavigator*, Move>::iterator found = g_moves.find(p_navigator);
    if (found == g_moves.end() || !IsSame(p_matrix, found->second.m_shown)) {
        // New, or something else put it there: at the start, or back on the route.
        Move& move = g_moves[p_navigator];
        move.m_before = p_matrix;
        move.m_now = p_matrix;
        return;
    }
    p_matrix = found->second.m_now;
}

void PortSmoothMove::BeforeStep()
{
    g_moves[m_navigator].m_before = m_matrix;
}

PortSmoothMove::~PortSmoothMove()
{
    Move& move = g_moves[m_navigator];
    move.m_now = m_matrix;
    float far = 0.0f;
    float turned = 0.0f;
    for (int row = 0; row < 3; row++) {
        far = fmaxf(far, fabsf(move.m_now.m_values[row * 4 + 3] - move.m_before.m_values[row * 4 + 3]));
        for (int column = 0; column < 3; column++) {
            turned = fmaxf(turned, fabsf(move.m_now.m_values[row * 4 + column] - move.m_before.m_values[row * 4 + column]));
        }
    }
    // No boat goes 100 metres a second: then it was put somewhere else.
    if (far > 2.0f || turned > 0.7f || far + turned == 0.0f) {
        move.m_before = move.m_now;
        move.m_shown = move.m_now;
    }
    else {
#ifdef PORT_FAULTY_MATCH
        // Only for proving tools/check-flicker.mjs: now and then the place of another boat, as when
        // boats are matched by the order they are drawn in.
        static int count;
        if (++count % 90 == 0) {
            move.m_shown = Between(g_moves.begin()->second.m_before, move.m_now, 0.5f);
            m_matrix = move.m_shown;
            return;
        }
#endif
        move.m_shown = Between(move.m_before, move.m_now, fminf(m_left / m_step, 1.0f));
    }
    m_matrix = move.m_shown;
}

void PortForgetMove(MEPhysicsNavigator* p_navigator)
{
    g_moves.erase(p_navigator);
}

bool PortIsPictureTime()
{
    return g_game->m_time / 16 != (g_game->m_time - g_game->m_frameTime) / 16;
}
