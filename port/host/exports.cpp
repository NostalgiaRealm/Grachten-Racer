#include <emscripten.h>
#include <math.h>
#include <stdlib.h>
#include <sys/stat.h>

#include <algorithm>
#include <string>
#include <vector>

#include "compare/racelog.h"
#include "engine/audio/meaudio.h"
#include "engine/mematerial.h"
#include "engine/metextureinfo.h"
#include "game/aicontroller.h"
#include "game/awardmodule.h"
#include "game/boatcontrol.h"
#include "game/demomodule.h"
#include "game/editcontrol.h"
#include "game/gameinfo.h"
#include "game/grachtenapp.h"
#include "game/menu.h"
#include "game/moviemodule.h"
#include "game/objectlist.h"
#include "game/racemodule.h"
#include "game/screens.h"
#include "game/shuttercontrol.h"
#include "game/sound.h"
#include "game/textboxcontrol.h"
#include "game/torpedocontrol.h"
#include "game/pickupcontrol.h"
#include "game/waterarea.h"
#include "host.h"
#include "input.h"
#include "mewebgl.h"
#include "settings.h"
#include "webaudio.h"
#include "widescreen.h"

// What the page calls: source/engine/engine.js. The page calls gr_frame for every picture,
// with the time since the last one.

void SetGameStrings();          // src/game/gamestrings.cpp
extern undefined4 g_nextScreen; // game/grachtenapp.cpp
void SaveGame();
bool ContinueOpenScreen();      // the same, false while the page still loads what it needs

static MEWebGL* g_renderer;
static MEHostKeyboard* g_keys;
static MEHostJoystick* g_stick;
static double g_left;         // time that is not in a whole step yet
static int g_longestStep = 17; // of a race, in milliseconds: 60 pictures a second
static int g_shortestStep = 4;
static int g_shownScreen = -1;
static int g_pictures; // of this screen
static bool g_autopilot;
static int g_raceState = -1;
static std::string g_text; // the last answer of gr_state
CString PortAwardLine(int p_text, int p_row); // grachtenapp.cpp
void PortDefaultPlayer();

static CGameModule* Race() { return dynamic_cast<CGameModule*>(theApp.m_module); }
static CMenuModule* Menu() { return dynamic_cast<CMenuModule*>(theApp.m_module); }

static void AddJson(std::string& p_to, const char* p_text)
{
    p_to += '"';
    for (; p_text && *p_text; p_text++) {
        unsigned char c = *p_text;
        char code[8];
        if (c < 0x20 || c == '"' || c == '\\' || c >= 0x7f) {
            snprintf(code, sizeof(code), "\\u%04x", c); // of 1252 what is the same in Unicode
            p_to += code;
        }
        else {
            p_to += c;
        }
    }
    p_to += '"';
}

static void Report(const char* p_event)
{
    printf("%s\n", p_event);
}

// One step of the game.
static void Step()
{
    int choice = theApp.m_module->Update();
    CRaceModule* race = dynamic_cast<CRaceModule*>(theApp.m_module);
    CObjectEntry* player = race ? g_objectList.FindPlayer() : NULL;
    if (player && race->m_state != g_raceState) {
        g_raceState = race->m_state;
        if (g_autopilot && g_raceState == 2) {
            race->HandToComputer(player->m_boat);
        }
        if (g_raceState == 7) { // the results, with maybe a new record
            SaveGame();
        }
    }
    if (choice) {
        bool raced = g_raceState >= 7 || theApp.m_screen == SCREEN_AWARD;
        g_raceState = -1;
        theApp.HandleChoice(choice);
        if (raced) { // the original saves when it closes; a browser tab can be gone without that
            SaveGame();
        }
    }
}

extern "C" {

// The size of the picture, in pixels, and of the canvas.
EMSCRIPTEN_KEEPALIVE void gr_resize(int p_width, int p_height, int p_outWidth, int p_outHeight, int p_samples)
{
    g_hostPicture.m_width = p_width;
    g_hostPicture.m_height = p_height;
    g_hostPicture.m_outWidth = p_outWidth;
    g_hostPicture.m_outHeight = p_outHeight;
    g_hostPicture.m_samples = p_samples;
    if (g_renderer) {
        g_renderer->UpdateSize();
    }
}

// The room the page needs beside the instruments (left and bottom) and beside the map (right and
// top), as parts of the picture, and the size of both.
EMSCRIPTEN_KEEPALIVE void gr_hud(float p_left, float p_bottom, float p_right, float p_top, float p_scale)
{
    PortSetHud(p_left, p_bottom, p_right, p_top, p_scale);
}

EMSCRIPTEN_KEEPALIVE int gr_most_samples() { return g_renderer ? g_renderer->GetMostSamples() : 0; }
EMSCRIPTEN_KEEPALIVE int gr_largest_target() { return g_renderer ? g_renderer->GetLargestTarget() : 0; }
EMSCRIPTEN_KEEPALIVE int gr_samples() { return g_renderer ? g_renderer->GetSamples() : 0; }

// After gr_resize, with the core files there. p_screen is the first one; 0 for none.
EMSCRIPTEN_KEEPALIVE int gr_start(int p_screen)
{
    mkdir("/save", 0777);
    g_renderer = new MEWebGL;
    if (!g_renderer->m_ok) {
        return 0;
    }
    g_textureCache.m_rootFolder = GetModulePath() + "\\";
    g_textureCache.LoadIndex("Media\\TextureDB.idx", "Media\\TextureDB.dat");
    MEInitialize();
    new MEWebAudioManager("Media\\audioinfo.iff");
    g_keys = new MEHostKeyboard; // these become g_keyboard, g_mouse and g_joystick
    new MEHostMouse;
    g_stick = new MEHostJoystick;
    g_activeInput = g_mouse;
    SetGameStrings();
    g_stringTable.Load("\\media\\language.iff");
    theApp.InitInstance();
    // After InitInstance, which says in which language it is.
    CGameInfo* info = GetGameInfo();
    if (!info->m_ok || info->GetChampionships().empty()) {
        Report("ERROR: Media/GameInfo.iff can't be read");
        return 0;
    }
    srand(p_screen ? (unsigned int) (emscripten_get_now() * 1000.0) : 1);
    if (p_screen != SCREEN_INTRO_MOVIE) { // a test that starts somewhere else
        PortDefaultPlayer();
    }
    g_nextScreen = p_screen;
    theApp.Start();
    return 1;
}

// Moves the game on by p_ms and draws it. 0 when nothing was drawn.
EMSCRIPTEN_KEEPALIVE int gr_frame(double p_ms)
{
    if (!g_renderer) {
        return 0;
    }
    if (!ContinueOpenScreen()) {
        g_hostTick += (unsigned long) HostClamp(p_ms, 1.0, 50.0);
        g_left = 0.0;
        g_renderer->Present();
        return 1;
    }
    if (!theApp.m_module) {
        return 0;
    }
    if (theApp.m_screen != g_shownScreen) {
        g_shownScreen = theApp.m_screen;
        g_left = g_shortestStep; // the time it took to load doesn't count
        p_ms = 0.0;
        HostScreenOpened(g_shownScreen);
        g_pictures = 0;
        g_renderer->SetBeside(g_colorBlack);
    }
    // After a long stop the game goes on where it was.
    g_left += p_ms;
    bool race = Race() != NULL;
    double most = race ? 100.0 : 50.0;
    if (g_left > most) {
        g_left = most;
    }
    int time = (int) g_left;
    if (time < g_shortestStep) {
        return 0;
    }
    g_left -= time;
    int steps = race ? (time + g_longestStep - 1) / g_longestStep : 1;
    CModule* module = theApp.m_module;
    for (int i = 0; i < steps; i++) {
        int now = time / (steps - i);
        time -= now;
        g_hostTick += now;
        g_renderer->SetSkipping(i < steps - 1);
        Step();
        if (theApp.m_module != module) { // another screen
            break;
        }
    }
    g_renderer->SetSkipping(false);
    g_renderer->Present();
    // The menus have a picture of 4 by 3 with one colour at its edges; that goes on beside it.
    // It fades in, so look for a while.
    if (++g_pictures < 120 && Menu()) {
        g_renderer->SetBeside(g_renderer->GetEdgeColour());
    }
    if (!g_renderer->m_ok) {
        Report("ERROR: the renderer stopped");
        return 0;
    }
    return 1;
}

EMSCRIPTEN_KEEPALIVE void gr_steps(int p_shortest, int p_longest)
{
    g_shortestStep = p_shortest;
    g_longestStep = p_longest;
}

EMSCRIPTEN_KEEPALIVE void gr_key(int p_key, int p_down)
{
    if (!g_keys) {
        return;
    }
    g_keys->SetKey(p_key, p_down != 0);
    if (p_down && g_activeEdit) {
        g_activeEdit->OnKeyDown(p_key, 1, 0);
    }
}

// A letter of the code page 1252, for the name of a player.
EMSCRIPTEN_KEEPALIVE void gr_text(int p_letter)
{
    CEditControl* edit = g_activeEdit;
    if (edit && !edit->IsClosed() && p_letter >= 0x20 && p_letter <= 0xff
        && edit->m_editText.GetLength() < (int) edit->m_maxLength) {
        edit->m_editText += (char) p_letter;
    }
}

EMSCRIPTEN_KEEPALIVE void gr_stick(int p_there, int p_used, float p_x, float p_y)
{
    if (g_stick) {
        g_stick->Set(p_there != 0, p_used != 0, p_x, p_y);
    }
}

// Whether the player is there. The game and its sound stop while he isn't.
EMSCRIPTEN_KEEPALIVE void gr_active(int p_active)
{
    theApp.SetActive(p_active != 0);
    HostPauseSound(!p_active);
    if (!p_active && g_keys) {
        for (int i = 1; i < 0x100; i++) {
            g_keys->SetKey(i, false);
        }
        g_keys->Clear();
    }
}

// Ends a video. True when there was one.
EMSCRIPTEN_KEEPALIVE int gr_skip()
{
    CMovieModule* movie = dynamic_cast<CMovieModule*>(theApp.m_module);
    if (movie) {
        movie->Skip();
    }
    return movie != NULL;
}

// What the player can do now. source/engine/engine.js has the names.
EMSCRIPTEN_KEEPALIVE int gr_mode()
{
    if (!theApp.m_module) {
        return 0; // loading
    }
    if (dynamic_cast<CMovieModule*>(theApp.m_module)) {
        return 1;
    }
    if (g_activeEdit) {
        return 3;
    }
    if (CMenuModule* menu = Menu()) {
        return menu->m_state == 2 ? 4 : 2; // a text to read, or a menu
    }
    if (dynamic_cast<CDemoModule*>(theApp.m_module)) {
        return 9;
    }
    if (CGameModule* race = Race()) {
        return race->m_showsHelp ? 4 : race->m_showsQuestion ? 5 : race->m_paused ? 6 : race->m_state == 2 || race->m_state == 6 ? 7 : race->m_state >= 7 ? 8 : 10;
    }
    return 9; // something to look at
}

// A click on the picture, in parts of it. Chooses from a menu; elsewhere it is Enter.
EMSCRIPTEN_KEEPALIVE int gr_tap(float p_x, float p_y)
{
    if (!g_renderer) {
        return 0;
    }
    // To the 4 by 3 screen of the game.
    float x = p_x * (1.0f + 2.0f * PortSideSpace()) - PortSideSpace();
    float y = p_y * (1.0f + PortTopSpace() + PortBottomSpace()) - PortTopSpace();
    CMenuModule* menu = Menu();
    CGameModule* race = Race();
    CTextBoxControl* box = NULL;
    if (menu && menu->m_state == 3) {
        box = menu->m_textBox;
    }
    else if (race && race->m_showsQuestion) {
        box = race->m_questionBox;
    }
    if (!box) {
        return -1;
    }
    float half = box->m_lineSpace * 0.5f;
    MEVector2 size = box->GetSize();
    if (x < box->m_position.m_x || x > box->m_position.m_x + size.m_x) {
        return 0;
    }
    for (int row = 0; row < (int) box->m_rows.size(); row++) {
        float top = box->m_position.m_y + box->GetCellPosition(0, row).m_y;
        if (y < top - half || y >= top + box->m_charHeight + half || !box->m_rows[row].m_canHighlight) {
            continue;
        }
        if (race) {
            box->SetHighlight(row);
            return 2;
        }
        bool pointed = menu->m_menu->m_index == row;
        for (int i = 0; i < (int) box->m_rows.size() && menu->m_menu->m_index != row; i++) {
            menu->m_menu->Next();
        }
        // These show what is pointed at, so there it takes a second click.
        bool shows = dynamic_cast<CChampionshipMenu*>(menu) || dynamic_cast<CTrackMenu*>(menu) || dynamic_cast<CCharacterMenu*>(menu);
        return pointed || !shows ? 2 : 1;
    }
    return 0;
}

EMSCRIPTEN_KEEPALIVE void gr_save() { SaveGame(); }
EMSCRIPTEN_KEEPALIVE int gr_can_close() { return !theApp.m_module || theApp.m_module->CanClose(); }

// The choices of platform/settings.h.
EMSCRIPTEN_KEEPALIVE void gr_enhance(int p_enhanced, int p_view, int p_fog, int p_edges, int p_textures, int p_water)
{
    PortSettings settings = {p_enhanced != 0, p_view, p_fog, p_edges, p_textures, p_water};
    g_portSettings = settings;
}

// The game as JSON, for the page and the tests.
EMSCRIPTEN_KEEPALIVE const char* gr_state()
{
    std::string& text = g_text;
    char part[256];
    CGameModule* race = Race();
    snprintf(part, sizeof(part), "{\"screen\":%d,\"mode\":%d,\"tick\":%lu,\"enhanced\":%d", theApp.m_screen, gr_mode(), g_hostTick,
             g_portSettings.m_enhanced ? 1 : 0);
    text = part;
    if (theApp.GetProfile()) {
        text += ",\"profile\":";
        AddJson(text, theApp.GetProfile()->m_name);
        text += ",\"won\":";
        AddJson(text, theApp.GetProfile()->m_championship);
        snprintf(part, sizeof(part), ",\"difficulty\":%lu,\"profiles\":%d", theApp.GetProfile()->m_difficulty, (int) theApp.m_entries.size());
        text += part;
    }
    if (theApp.m_track) {
        text += ",\"track\":";
        AddJson(text, theApp.m_track->m_name);
    }
    if (theApp.m_championship) {
        text += ",\"championship\":";
        AddJson(text, theApp.m_championship->m_info.m_name);
    }
    if (theApp.m_character) {
        text += ",\"character\":";
        AddJson(text, theApp.m_character->m_name);
    }
    if (CMenuModule* menu = Menu()) {
        snprintf(part, sizeof(part), ",\"menu\":{\"state\":%d,\"index\":%d,\"items\":[", menu->m_state, menu->m_menu ? menu->m_menu->m_index : -1);
        text += part;
        C3DMenuControl::Page* page = menu->m_menu ? menu->m_menu->GetPage() : NULL;
        for (int i = 0; page && i < page->Count(); i++) {
            text += i ? "," : "";
            AddJson(text, page->Get(i)->m_label);
        }
        text += "],\"active\":[";
        for (int i = 0; page && i < page->Count(); i++) {
            text += i ? "," : "";
            text += page->Get(i)->m_active ? "1" : "0";
        }
        text += "]}";
    }
    if (theApp.m_screen == SCREEN_AWARD) { // what a winner reads
        CGameInfo* info = GetGameInfo();
        bool last = info->FindChampionship(theApp.m_championship) == (int) info->GetChampionships().size() - 1;
        text += ",\"award\":[";
        for (int i = 0; i < 4; i++) {
            text += i ? "," : "";
            AddJson(text, PortAwardLine(last ? 0x278e : 0x2778, i));
        }
        text += "]";
    }
    if (g_activeEdit) {
        text += ",\"edit\":";
        AddJson(text, g_activeEdit->m_editText);
    }
    if (race) {
        snprintf(part, sizeof(part), ",\"race\":{\"state\":%d,\"paused\":%d,\"help\":%d,\"question\":%d,\"boats\":[", race->m_state,
                 race->m_paused, race->m_showsHelp, race->m_showsQuestion);
        text += part;
        CObjectEntry* player = g_objectList.FindPlayer();
        for (unsigned int i = 0; i < g_objectList.GetEntryCount(); i++) {
            CObjectEntry& entry = g_objectList.GetEntry(i);
            // Before the start there is nothing in there yet.
            if (!entry.m_boat || race->m_state == 0) {
                continue;
            }
            MEVector3 at = ((MEControl*) entry.m_boat)->m_matrix.GetPosition();
            text += text[text.size() - 1] == '[' ? "" : ",";
            text += "{\"name\":";
            AddJson(text, entry.m_character->m_name);
            snprintf(part, sizeof(part), ",\"player\":%d,\"laps\":%ld,\"waypoint\":%ld,\"time\":%.3f,\"points\":%d,\"at\":[%.2f,%.2f,%.2f]}", &entry == player,
                     (long) entry.m_race.m_laps, (long) entry.m_race.m_waypoint, entry.m_race.m_raceTime, entry.m_race.m_points, at.m_x, at.m_y, at.m_z);
            text += part;
        }
        text += "]}";
    }
    text += "}";
    return text.c_str();
}

// For the driver of the checks: metres along the route from every node to the line of the way point.
static std::vector<CPathNode*> g_nodes;
static std::vector<float> g_metres;

static float Length(CPathNode* p_from, CPathNode* p_to)
{
    return hypotf(p_to->m_position.m_x - p_from->m_position.m_x, p_to->m_position.m_y - p_from->m_position.m_y);
}

static float WayTo(CPathNode* p_node)
{
    size_t index = std::find(g_nodes.begin(), g_nodes.end(), p_node) - g_nodes.begin();
    return index < g_nodes.size() ? g_metres[index] : 1e9f;
}

static void Measure(CPathNode* p_start, CWaterArea* p_way)
{
    static CPathNode* start;
    static CWaterArea* way;
    if (start == p_start && way == p_way && !g_nodes.empty() && g_nodes[0] == p_start) {
        return;
    }
    start = p_start;
    way = p_way;
    g_nodes.assign(1, p_start);
    for (size_t i = 0; i < g_nodes.size(); i++) {
        for (size_t j = 0; j < g_nodes[i]->m_edges.size(); j++) {
            CPathNode* to = g_nodes[i]->m_edges[j].m_target;
            if (std::find(g_nodes.begin(), g_nodes.end(), to) == g_nodes.end()) {
                g_nodes.push_back(to);
            }
        }
    }
    g_metres.assign(g_nodes.size(), 1e9f);
    for (bool shorter = true; shorter;) {
        shorter = false;
        for (size_t i = 0; i < g_nodes.size(); i++) {
            for (size_t j = 0; j < g_nodes[i]->m_edges.size(); j++) {
                CPathNode* to = g_nodes[i]->m_edges[j].m_target;
                float metres = Length(g_nodes[i], to) + (p_way->Crosses(g_nodes[i]->m_position, to->m_position) ? 0.0f : WayTo(to));
                if (metres < g_metres[i] - 0.01f) {
                    g_metres[i] = metres;
                    shorter = true;
                }
            }
        }
    }
}

static CPathNode* Next(CPathNode* p_node)
{
    CPathNode* best = NULL;
    float metres = 0.0f;
    for (size_t i = 0; i < p_node->m_edges.size(); i++) {
        CPathNode* to = p_node->m_edges[i].m_target;
        float here = Length(p_node, to) + WayTo(to);
        if (!best || here < metres) {
            best = to;
            metres = here;
        }
    }
    return best;
}

// The leg to follow from here: of those about as near as the nearest, the one that leads on.
static void Leg(CPathNode* p_start, const MEVector2& p_at, CWaterArea* p_way, CPathHit& p_hit)
{
    Measure(p_start, p_way);
    p_start->FindNearest(p_at, p_hit);
    float nearest = p_hit.m_distance;
    float best = 1e9f;
    for (size_t i = 0; i < g_nodes.size(); i++) {
        for (size_t j = 0; j < g_nodes[i]->m_edges.size(); j++) {
            CPathNode* from = g_nodes[i];
            CPathNode* to = from->m_edges[j].m_target;
            float dx = to->m_position.m_x - from->m_position.m_x;
            float dy = to->m_position.m_y - from->m_position.m_y;
            float length = sqrtf(dx * dx + dy * dy);
            float t = ((p_at.m_x - from->m_position.m_x) * dx + (p_at.m_y - from->m_position.m_y) * dy) / (length * length);
            t = fmaxf(0.0f, fminf(1.0f, t));
            MEVector2 on(from->m_position.m_x + dx * t, from->m_position.m_y + dy * t);
            float distance = hypotf(p_at.m_x - on.m_x, p_at.m_y - on.m_y);
            float way = distance + length * (1.0f - t) + (p_way->Crosses(on, to->m_position) ? 0.0f : WayTo(to));
            if (distance < nearest + 12.0f && way < best) {
                best = way;
                p_hit.m_from = from;
                p_hit.m_to = to;
                p_hit.m_point = on;
                p_hit.m_distance = distance;
            }
        }
    }
}

// For the driver of the checks: how the player's boat lies to the point p_metres further on the
// route, in radians (to the right is positive), and what it holds.
EMSCRIPTEN_KEEPALIVE const char* gr_route(float p_metres)
{
    CObjectEntry* player = Race() ? g_objectList.FindPlayer() : NULL;
    if (!player || !player->m_boat || !g_objectList.m_stage || !g_objectList.m_stage->m_graph) {
        return "null";
    }
    CBoatControl* boat = dynamic_cast<CBoatControl*>((MEControl*) player->m_boat);
    MEVector3 at = boat->m_matrix.GetPosition();
    CPathHit hit;
    CWaterArea* way = g_objectList.m_stage->m_waypoints[player->m_race.m_waypoint];
    Leg(g_objectList.m_stage->m_graph, MEVector2(at.m_x, at.m_z), way, hit);
    MEVector2 from = hit.m_point;
    CPathNode* node = hit.m_to;
    MEVector2 aim = from;
    float left = p_metres;
    for (int i = 0; node && i < 200; i++) {
        float x = node->m_position.m_x - from.m_x;
        float y = node->m_position.m_y - from.m_y;
        float length = sqrtf(x * x + y * y);
        if (length >= left) {
            aim = MEVector2(from.m_x + x / length * left, from.m_y + y / length * left);
            break;
        }
        left -= length;
        aim = from = node->m_position;
        node = Next(node);
    }
    MEVector3 back = boat->m_matrix.GetAxisZ();
    // Between the buoys of the way point, once they are near and in front.
    CWaterArea* point = g_objectList.m_stage->m_waypoints[player->m_race.m_waypoint];
    float pointX = point->m_position.m_x - at.m_x;
    float pointY = point->m_position.m_y - at.m_z;
    float pointFar = sqrtf(pointX * pointX + pointY * pointY);
    if (pointFar > 4.0f && pointFar < 22.0f && -(pointX * back.m_x + pointY * back.m_z) > pointFar * 0.7f) {
        aim = point->m_position;
    }
    float toX = aim.m_x - at.m_x;
    float toY = aim.m_y - at.m_z;
    float forward = -(toX * back.m_x + toY * back.m_z);
    float side = -toX * boat->m_matrix.m_values[0] - toY * boat->m_matrix.m_values[8];
    char part[256];
    snprintf(part, sizeof(part), "{\"turn\":%.3f,\"speed\":%.2f,\"off\":%.2f,\"pickup\":%d,\"laps\":%ld,\"of\":%ld,\"water\":%d}",
             atan2f(side, forward), boat->m_velocity.Length(), hit.m_distance, boat->m_pickUp ? boat->m_pickUp->m_type : -1,
             (long) player->m_race.m_laps, (long) g_objectList.m_stage->m_laps, boat->m_inWater);
    g_text = part;
    return g_text.c_str();
}

// For tests: a quick race without the menus. p_autopilot 1 lets the computer steer.
EMSCRIPTEN_KEEPALIVE int gr_race(int p_track, int p_character, int p_screen, int p_autopilot)
{
    PortDefaultPlayer();
    CGameInfo* info = GetGameInfo();
    g_autopilot = p_autopilot != 0;
    int left = p_track;
    std::vector<CChampionshipInfo*> championships = info->GetChampionships();
    championships.push_back(&info->m_sightseeing);
    championships.push_back(&info->m_easterEggs);
    for (int i = 0; i < (int) championships.size(); i++) {
        int count = (int) championships[i]->GetTracks().size();
        if (left < count) {
            theApp.m_championship = championships[i];
            theApp.m_track = championships[i]->GetTracks()[left];
            theApp.m_character = info->GetCharacters()[p_character];
            theApp.ChooseRacers(p_screen != SCREEN_SIGHTSEEING);
            theApp.OpenScreen(p_screen);
            return 1;
        }
        left -= count;
    }
    return 0;
}

// For tests: 0 the laps of this race, 1 a pick-up on board, 2 the speed of the others in percent,
// 3 the points of the player, 4 the points of the first other boat,
// 5 the half pixel of DirectX 7.
EMSCRIPTEN_KEEPALIVE void gr_test(int p_what, int p_value)
{
    if (p_what == 5) {
        g_renderer->m_halfPixel = p_value != 0;
    }
    if (p_what == 0 && g_objectList.m_stage) {
        g_objectList.m_stage->m_laps = p_value;
    }
    bool first = true;
    for (unsigned int i = 0; i < g_objectList.GetEntryCount(); i++) {
        CObjectEntry& entry = g_objectList.GetEntry(i);
        CBoatControl* boat = dynamic_cast<CBoatControl*>((MEControl*) entry.m_boat);
        bool player = &entry == g_objectList.FindPlayer();
        if (p_what == 1 && player && boat) {
            CPickUpControl control(boat->m_matrix, p_value);
            control.Collect(boat);
        }
        if (p_what == 2 && !player && boat) {
            boat->m_topSpeed *= p_value * 0.01f;
        }
        if ((p_what == 3 && player) || (p_what == 4 && !player && first)) {
            entry.m_race.m_points = p_value;
        }
        first = first && player;
    }
}

// The ceremony after the championship of this track, with made-up points. For the developer tools.
EMSCRIPTEN_KEEPALIVE int gr_award(int p_track)
{
    if (!gr_race(p_track, 0, SCREEN_CHAMPIONSHIP_RACE, 0)) {
        return 0;
    }
    int points = 0;
    for (int i = (int) g_objectList.GetEntryCount() - 1; i >= 0; i--) {
        g_objectList.GetEntry(i).m_raceWords[7] = points += 2;
    }
    theApp.OpenScreen(SCREEN_AWARD);
    return 1;
}

// For tools/make-chooser-art.mjs: in a menu of the characters, only the boat and the character of
// this number, in front of one colour. Or with -1 only the picture behind the menus.
EMSCRIPTEN_KEEPALIVE void gr_portrait(int p_character, int p_red, int p_green, int p_blue)
{
    CMenuModule* menu = Menu();
    if (!dynamic_cast<CCharacterMenu*>(menu)) {
        return;
    }
    g_pictures = 1000;
    g_renderer->SetBeside(MEColor(p_red, p_green, p_blue), true);
    for (unsigned int i = 0; i < g_world->m_children.size(); i++) {
        MEControl* child = g_world->m_children[i];
        bool isBack = dynamic_cast<MEBackground*>(child) != NULL;
        child->m_visible = isBack ? p_character < 0 : p_character >= 0 && !dynamic_cast<CTextBoxControl*>(child);
    }
    if (p_character < 0) {
        return;
    }
    // By where they are: the list is sorted again for every picture.
    CCharacterInfo* info = GetGameInfo()->GetCharacters()[p_character];
    MEVector3 boat = info->m_transform.GetPosition();
    MEVector3 character = info->m_characterTransform.GetPosition();
    for (unsigned int i = 0; i < menu->m_container->m_children.size(); i++) {
        MEControl* child = menu->m_container->m_children[i];
        MEVector3 at = child->m_matrix.GetPosition();
        child->m_visible = dynamic_cast<MEModelControl*>(child) &&
            (hypotf(at.m_x - boat.m_x, at.m_z - boat.m_z) < 0.05f || hypotf(at.m_x - character.m_x, at.m_z - character.m_z) < 0.05f);
    }
}

// The names of the tracks in the order of gr_race, for the developer tools.
EMSCRIPTEN_KEEPALIVE const char* gr_tracks()
{
    CGameInfo* info = GetGameInfo();
    std::vector<CChampionshipInfo*> championships = info->GetChampionships();
    championships.push_back(&info->m_sightseeing);
    championships.push_back(&info->m_easterEggs);
    g_text = "[";
    for (int i = 0; i < (int) championships.size(); i++) {
        for (int j = 0; j < (int) championships[i]->GetTracks().size(); j++) {
            g_text += g_text.size() > 1 ? ",[" : "[";
            AddJson(g_text, championships[i]->m_info.m_name);
            g_text += ",";
            AddJson(g_text, championships[i]->GetTracks()[j]->m_name);
            g_text += championships[i] == &info->m_sightseeing ? ",12]" : championships[i] == &info->m_easterEggs ? ",15]" : ",9]";
        }
    }
    g_text += "]";
    return g_text.c_str();
}

EMSCRIPTEN_KEEPALIVE void gr_open(int p_screen)
{
    PortDefaultPlayer();
    theApp.OpenScreen(p_screen);
}
EMSCRIPTEN_KEEPALIVE void gr_autopilot(int p_on)
{
    g_autopilot = p_on != 0;
    CRaceModule* race = dynamic_cast<CRaceModule*>(theApp.m_module);
    if (g_autopilot && race && race->m_state == 2 && g_objectList.FindPlayer()) {
        race->HandToComputer(g_objectList.FindPlayer()->m_boat);
    }
}
EMSCRIPTEN_KEEPALIVE void gr_seed(int p_seed) { srand(p_seed); }

// For tests: runs a whole race in steps of p_step and writes it down in /tmp/race.log.
EMSCRIPTEN_KEEPALIVE int gr_race_log(int p_track, int p_character, int p_step, int p_frames, int p_keys, int p_draws)
{
    RaceLogOptions options = {"/tmp/race.log", p_track, p_character, p_step, p_frames, p_keys != 0, 0.0f};
    g_hostTick = RaceLogTick();
    if (!RaceLogBegin(options) || !theApp.m_module) {
        return 0;
    }
    do {
        RaceLogBeforeFrame();
        g_hostTick = RaceLogTick();
        g_renderer->SetSkipping(!p_draws);
        theApp.m_module->Update();
        if (p_draws) {
            g_renderer->Present();
        }
    } while (RaceLogAfterFrame());
    g_renderer->SetSkipping(false);
    return 1;
}

// The last picture, 4 bytes a pixel from the top left, in memory the page has to free.
EMSCRIPTEN_KEEPALIVE unsigned char* gr_pixels()
{
    unsigned char* pixels = (unsigned char*) malloc(g_hostPicture.m_width * g_hostPicture.m_height * 4);
    g_renderer->ReadPixels(pixels);
    return pixels;
}

} // extern "C"

int main()
{
    return 0;
}
