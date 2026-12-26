#ifndef MODULE_H
#define MODULE_H

#include <afx.h>

#include "decomp.h"
#include "engine/mereferencable.h"
#include "editcontrol.h"
#include "shuttercontrol.h"

class CTextBoxControl;

// The Kameleon program has no CD music: CModule lost its three members, so it is 4 bytes
// instead of 0x18 and everything in the classes that come from it sits 0x14 lower. The
// offsets in this file are Kameleon's. The other headers still give the Dutch ones.
// GLOBAL: GRACHTEN 0x0050a298
// ??_R0?AVCModule@@@8
// VTABLE: GRACHTEN 0x004ecc04
class CModule {
public:
    CModule();
    // The derived destructors inline it; the scalar deleting destructor and
    // the unwind code call this copy.
    // FUNCTION: GRACHTEN 0x0041a150
    // CModule::~CModule
    virtual ~CModule() {}               // vtable+0x00
    virtual void OnActivate(bool) {}    // vtable+0x04, the window became active or inactive
    virtual bool CanClose();            // vtable+0x08, whether the window may close
    virtual void Open() = 0;            // vtable+0x0c, builds the world and shows it
    virtual void Close() = 0;           // vtable+0x10, takes it down again
    virtual int Update();               // vtable+0x14, one frame; a ChoiceType (screens.h) when it is done, else 0
    virtual CString GetName();          // vtable+0x18, what the profile and the menus remember it by
    virtual undefined4 GetHelpTextId(); // vtable+0x1c, the string with its help text

    void PlayRandomTrack(); // empty here
    void GetDebugText(CString& p_text); // the frame rate and texture memory line
};

// VTABLE: GRACHTEN 0x004ecc74
class CNewProfileMenu : public CModule {
public:
    CNewProfileMenu();
    // The destructor is the compiler's.
    // FUNCTION: GRACHTEN 0x0041c570
    // CNewProfileMenu::`scalar deleting destructor'

    // FUNCTION: GRACHTEN 0x0041c590
    // CNewProfileMenu::~CNewProfileMenu

    void Open(); // vtable+0x0c, builds the menu's world

    MERefPtr<CTextBoxControl> m_titleBox; // 0x04, the box with the title above the name
    MERefPtr<CEditControl> m_edit;        // 0x08, where the name is typed
    MERefPtr<CShutterControl> m_shutter;  // 0x0c
    bool m_shutterRaised;                 // 0x10
    void Close();                         // vtable+0x10, releases the world
    int Update();                         // vtable+0x14, also runs and draws the world
};

// CStaticCreditsModule is gone: the credits are the moving ones (CCreditsModule).

// SYNTHETIC: GRACHTEN 0x0041a190
// CModule::`scalar deleting destructor'

#endif // MODULE_H
