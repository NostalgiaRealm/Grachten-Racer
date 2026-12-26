#include "menu.h"
#include "game.h"
#include "grachtenapp.h" // theApp.m_config
#include "gameconfig.h"
#include "sound.h"
#include "screens.h"
#include "engine/methreedwords.h"
#include "engine/mevector3.h"
#include "library/queue.h"

extern undefined4 g_skipTextureLevels; // engine/mematerial.cpp

// Where the champagne leaves the bottle, from the high-score model.

// GLOBAL: GRACHTEN 0x005208b0
static MEVector3 g_champagneOffset = MEVector3(-0.4f, 0.24f, -2.34f);

// Parentheses on the first square make VC6 store z and square y first. Name guessed.
static inline MEVector3 Unit(const MEVector3& p_vector)
{
    float length = sqrt((p_vector.m_y * p_vector.m_y) + p_vector.m_z * p_vector.m_z + p_vector.m_x * p_vector.m_x); // name guessed
    return p_vector * (1.0f / length);
}

// The direction from a point to g_champagneOffset.
// GLOBAL: GRACHTEN 0x005208a0
static MEVector3 g_champagneDirection = Unit(g_champagneOffset - MEVector3(0.04f, -2.14f, -1.72f));

// The starting values, also put back by Animate.
// GLOBAL: GRACHTEN 0x004ecae4
static const float g_creditsTime = 3.5f;

// GLOBAL: GRACHTEN 0x004ecae8
static const float g_creditsDelay = 0.5f;

// GLOBAL: GRACHTEN 0x004ecaec
static const float g_creditsAngle = 0.628318548f;

// GLOBAL: GRACHTEN 0x004ecaf0
static const float g_creditsAcceleration = -7.5f; // name guessed

// GLOBAL: GRACHTEN 0x004ecb88
static const double g_menuPeriod = 3600.0; // name guessed: seconds before the animation clock wraps

DECOMP_SIZE_ASSERT(MEVector3, 0x0c)
DECOMP_SIZE_ASSERT(CMainMenu, 0x90)

extern CMainMenuItem g_mainMenuItems[7]; // name guessed, defined in menuitems.cpp

// FUNCTION: GRACHTEN 0x00417d80
CMainMenu::CMainMenu() :
    m_creditsTime(g_creditsTime), m_creditsDelay(g_creditsDelay), m_creditsSpeed(0.0f), m_creditsAngle(g_creditsAngle), m_champagne(0),
    m_idleTime(0.0f)
{
}

// FUNCTION: GRACHTEN 0x00417dd0
CString CMainMenu::GetName()
{
    return "MainMenu";
}

// FUNCTION: GRACHTEN 0x00417e00
undefined4 CMainMenu::GetHelpTextId()
{
    return 0x272b;
}

// FUNCTION: GRACHTEN 0x00417e10
int CMainMenu::GetBackChoice()
{
    return CHOICE_EXIT;
}

// FUNCTION: GRACHTEN 0x00417e30
int CMainMenu::GetChoice()
{
    CMenuModule::GetChoice();
    if (m_idleTime > 120.0f) {
        SetState(5);
        return CHOICE_DEMO;
    }
    if (m_menu && m_menu->m_selectedItem) {
        switch (m_menu->m_selectedItem->m_index) {
        case 101:
            SetState(6);
            return CHOICE_CHAMPIONSHIP;
        case 102:
            SetState(6);
            return CHOICE_QUICK_RACE;
        case 201:
            SetState(6);
            return CHOICE_SIGHTSEEING;
        case 401:
            SetState(6);
            return CHOICE_HIGH_SCORES;
        case 501:
            SetState(6);
            return CHOICE_OPTIONS;
        case 801:
            SetState(6);
            return CHOICE_CREDITS;
        case 701:
            SetState(5);
            return CHOICE_EXIT;
        case 702:
            m_menu->GoBack();
            break;
        }
    }
    return 0;
}

// Kameleon: the models of the main menu stand still. m_idleTime stays 0 too, so the demo
// that the Dutch program starts after two minutes (GetChoice above) never comes.
// FUNCTION: GRACHTEN 0x00417f20
// FUNCTION: KAMELEON 0x00418930
void CMainMenu::Animate()
{
    CMenuModule::Animate();
}

// name guessed
static inline MEPivotFocusCam* MenuCameraOf(const CMenuControlHolder& p_holder)
{
    return p_holder.m_ptr;
}

// name guessed
static inline const CString& PageTitle(const C3DMenuControl::Page* p_page)
{
    return p_page->m_title;
}

// Builds the main menu's world: the model of every item, the champagne at the
// high scores when there is a 3D API, the camera and the menu from main.mnu.
// Then it walks the menu's pages and gives every page and item whose name
// GetItemId knows the text of that string. names guessed
// FUNCTION: GRACHTEN 0x004189b0
void CMainMenu::Open()
{
    CMenuModule::Open();
    m_fieldOfView = 0.7853982f; // pi / 4
    undefined4 saved = g_skipTextureLevels; // name guessed
    g_skipTextureLevels = 0;
    for (int n = 0; n < sizeof(g_mainMenuItems) / sizeof(g_mainMenuItems[0]); n++) {
        CMainMenuItem& item = g_mainMenuItems[n]; // name guessed
        m_container->AddChild(new MEModelControl(METransform(item.m_rotation, item.m_position), item.m_file));
    }
    if (!theApp.m_config.m_display.IsSoftwareMode()) {
        m_champagne = MECreateEffect(
            METransform(g_mainMenuItems[3].m_rotation, g_mainMenuItems[3].m_position), (const CThreeDwords&) g_champagneDirection,
            "Media\\Menu\\Main\\Champagne.iff"
        );
        m_container->AddChild(m_champagne);
    }
    g_skipTextureLevels = saved;

    if (m_camera.m_ptr) {
        m_camera.m_ptr->SetSpeed(0.003f);
        MEPivotFocusCam* p_control = (MEPivotFocusCam*) m_camera.Get();
        p_control->SetFocus(CThreeDwords(0.0f, 0.0f, 0.0f), 1);
        p_control = (MEPivotFocusCam*) m_camera.Get();
        p_control->SetPivot(CThreeDwords(), 1);
        m_camera.m_ptr->SetDistance(0.0f, true);
    }
    m_menu = new C3DMenuControl((undefined4) m_container, MenuCameraOf(m_camera), "Media\\Menu\\Main\\main.mnu");
    if (m_menu) {
        RestoreItem();
        m_menu->SetFocusOffset(MEVector3(0.0f, 0.0f, 0.0f));
        std::queue<C3DMenuControl::Page*> pages; // name guessed: the pages still to visit
        if (m_menu->GetFirstPage()) {
            pages.push(m_menu->GetFirstPage());
            while (!pages.empty()) {
                int id = GetItemId(PageTitle(pages.front())); // name guessed
                if (id != 1) {
                    pages.front()->SetTitle(g_stringTable.GetString(id));
                }
                for (int i = 0; i < pages.front()->Count(); i++) {
                    id = GetItemId(pages.front()->Get(i)->m_label);
                    if (id != 1) {
                        pages.front()->Get(i)->m_label = g_stringTable.GetString(id);
                    }
                    if (pages.front()->Get(i)->m_subPage) {
                        pages.push(pages.front()->Get(i)->m_subPage);
                    }
                }
                pages.pop();
            }
        }
    }
}

// The text or item number of an object of the menu's scene, by its name.
// names guessed
// FUNCTION: GRACHTEN 0x00418ee0
int CMainMenu::GetItemId(const CString& p_name)
{
    if (p_name == "maintitle") {
        return 10056;
    }
    if (p_name == "championship") {
        return 10057;
    }
    if (p_name == "singlerace") {
        return 10058;
    }
    if (p_name == "practice") {
        return 10059;
    }
    if (p_name == "highscore") {
        return 10060;
    }
    if (p_name == "credits") {
        return 10061;
    }
    if (p_name == "options") {
        return 10062;
    }
    if (p_name == "exit") {
        return 10063;
    }
    if (p_name == "exittitle") {
        return 10064;
    }
    if (p_name == "exityes") {
        return 2;
    }
    if (p_name == "exitno") {
        return 3;
    }
    return 1;
}

// The original slot jumps to CMenuModule::HandleKeys (0x0041ac00); the
// linker folded the CMainMenu copy into the base function, leaving a jump.
// Calling the base the same way makes VC6 jump there too.
// FUNCTION: GRACHTEN 0x00419030
int CMainMenu::HandleKeys()
{
    return CMenuModule::HandleKeys();
}

// The same code as CTrackMenu::Close (0x0041e350); the linker kept that copy.
void CMainMenu::Close()
{
    RememberItem();
    CMenuModule::Close();
}
