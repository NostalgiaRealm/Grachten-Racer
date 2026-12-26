#!/usr/bin/env python3
"""Makes the port's own files of the Kameleon edition again, from the port's files for the
Dutch program and from original-game-decompiled/kameleon/src/. Run it after a change to
one of those: python3 port/editions/kameleon/update.py. Every text it looks for has to be
there once, so it stops when a change needs a look. Don't edit the results."""
from pathlib import Path

HERE = Path(__file__).resolve().parent
PORT = HERE.parent.parent / "src"
KAMELEON = HERE.parent.parent.parent / "original-game-decompiled/kameleon/src"


def make(base, file, note, edits):
    text = (base / file).read_text(encoding="latin1")
    for old, new, count in edits:
        if text.count(old) != count:
            raise SystemExit(f"{file}: {text.count(old)} times instead of {count}: {old!r}")
        text = text.replace(old, new)
    text = "".join(f"// {line}\n" for line in ["Made by port/editions/kameleon/update.py.", *note]) + "\n" + text
    target = HERE / file
    target.parent.mkdir(parents=True, exist_ok=True)
    if not target.exists() or target.read_text(encoding="latin1") != text:
        target.write_text(text, encoding="latin1")
        print("changed", target)


make(PORT, "game/grachtenapp.cpp", ["The port's grachtenapp.cpp with what CGrachtenApp does in the Kameleon program."], [
    ("\\\\GrachtenRacer.cfg", "\\\\DeSchippersVanDeKameleon.cfg", 2),
    # The program has no ChooseFirstProfile: its InitInstance does the same as the port's.
    ("    ChooseFirstProfile();\n    return TRUE;", "    if (!GetProfile()) {\n        SelectProfile(g_stringTable.GetString(10148));\n    }\n    return TRUE;", 1),
    ("""// The original takes the name that the installer asked for.
void CGrachtenApp::ChooseFirstProfile()
{
    if (!GetProfile()) {
        SelectProfile(g_stringTable.GetString(10148));
    }
}

""", "", 1),
    # Both credits are the moving ones, with a track behind them.
    ("    case SCREEN_STATIC_CREDITS:\n        return new CStaticCreditsModule;\n    case SCREEN_CREDITS:\n        return",
     "    case SCREEN_STATIC_CREDITS:\n    case SCREEN_CREDITS:\n        return", 1),
    ("    case SCREEN_CREDITS:\n    case SCREEN_HIGH_SCORES:\n    case SCREEN_DEMO:\n        g_pendingTrack",
     "    case SCREEN_STATIC_CREDITS:\n    case SCREEN_CREDITS:\n    case SCREEN_HIGH_SCORES:\n    case SCREEN_DEMO:\n        g_pendingTrack", 1),
    # Escape gives CHOICE_CREDITS_DONE. CHOICE_QUIT comes only when the renderer stops, and
    # the program does nothing with it there.
    ("        case CHOICE_CREDITS_DONE:\n            OpenScreen(SCREEN_MAIN_MENU);",
     "        case CHOICE_CREDITS_DONE:\n        case CHOICE_QUIT: // not in the original\n            OpenScreen(SCREEN_MAIN_MENU);", 1),
    ("Media/Movies/Intro.mpg", "Media/Movies/NL/Intro.mpg", 1),
    ("        theApp.m_menuMusic->Play(true);\n",
     "        theApp.m_menuMusic->Play(true);\n        theApp.m_menuMusic->SetVolume(theApp.m_config.m_audio.m_musicVolume);\n", 1),
])

make(KAMELEON, "game/shuttercontrol.cpp", ["The Kameleon program's shuttercontrol.cpp, with black sides on a wide screen and without the smallest step (see Update)."], [
    ("        MEDrawRectangle(corner, corner, half + half, half + half, &m_panel, &g_colorWhite);\n",
     "        MEDrawRectangle(corner, corner, half + half, half + half, &m_panel, &g_colorWhite);\n"
     "        if (PortSideSpace() > 0.0f) {\n"
     "            // They shrink to the middle together with the panel.\n"
     "            float side = PortSideSpace() * (half + half); // name guessed\n"
     "            MEDrawRectangle(corner - side, corner, side, half + half, &m_panel, &g_colorBlack);\n"
     "            MEDrawRectangle(0.5f + half, corner, side, half + half, &m_panel, &g_colorBlack);\n"
     "        }\n"
     "        if (PortTopSpace() + PortBottomSpace() > 0.0f) {\n"
     "            float top = PortTopSpace() * (half + half);       // name guessed\n"
     "            float bottom = PortBottomSpace() * (half + half); // name guessed\n"
     "            MEDrawRectangle(corner, corner - top, half + half, top, &m_panel, &g_colorBlack);\n"
     "            MEDrawRectangle(corner, 0.5f + half, half + half, bottom, &m_panel, &g_colorBlack);\n"
     "        }\n", 1),
    # The original's smallest step makes the panel faster above 285 pictures a second.
    ("    if (step < 0.005) {\n        step = 0.005f;\n    }\n", "", 1),
])

make(KAMELEON, "engine/mecontainercontrol.cpp", ["The Kameleon program's mecontainercontrol.cpp, with AttachChildren repaired: all lights of all children."], [
    ("""        unsigned int light; // name guessed
        for (light = 0; light < m_children[light]->GetOwnLights().size(); light++) {
            m_children[light]->GetOwnLights()[light]->Attach();
        }
        MEContainerControl* container = dynamic_cast<MEContainerControl*>((MEControl*) m_children[light]); // name guessed
""", """        for (unsigned int light = 0; light < m_children[i]->GetOwnLights().size(); light++) {
            m_children[i]->GetOwnLights()[light]->Attach();
        }
        MEContainerControl* container = dynamic_cast<MEContainerControl*>((MEControl*) m_children[i]); // name guessed
""", 1),
])

# The CD has no films, and the program wouldn't play one: that is no error here.
make(PORT, "game/moviemodule.cpp", ["The port's moviemodule.cpp, for a game without films."], [
    ("ERROR: movie: there is no", "movie: there is no", 1),
])
