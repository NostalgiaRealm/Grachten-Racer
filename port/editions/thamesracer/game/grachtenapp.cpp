// Made by port/editions/thamesracer/update.py.
// The port's grachtenapp.cpp with the languages of Thames Racer.

#include "grachtenapp.h"

#include "awardmodule.h"
#include "demomodule.h"
#include "engine/audio/meaudio.h"
#include "engine/me3dapi.h"
#include "engine/meinput.h"
#include "engine/memath.h"
#include "engine/mematerial.h"
#include "engine/memixer.h"
#include "engine/meutil.h"
#include "files.h"
#include "host.h"
#include "input.h"
#include "gameinfo.h"
#include "appfile.h"
#include "menu.h"
#include "moviemodule.h"
#include "objectlist.h"
#include "racemodule.h"
#include "screens.h"
#include "shuttercontrol.h"
#include "sound.h"
#include "unknowns.h"

#include <mbstring.h>

// The port's version of src/game/grachtenapp.cpp: the application object, without
// MFC. host/exports.cpp does what the original does with Windows; which screen follows which
// is the same as there.

extern undefined4 g_skipTextureLevels; // engine/mematerial.cpp
void ShowLoadProgress(float p_progress);
void ClearMenuHistory();               // menumodule.cpp
void ReadHighScores(MEIFFReader& p_reader, MEIFFReadChunk& p_chunk, CHighScores* p_list);
void WriteHighScores(MEIFFOStream* p_writer, CHighScores* p_list);
void ReadProfileEntry(MEIFFReader& p_reader, MEIFFReadChunk& p_chunk, CProfile& p_entry);
bool SaveProfiles(const char* p_path, bool p_binary, std::vector<CProfile>* p_list);

// The app's copy of the IDs in game/meiffid.cpp.
extern MEIffID g_appIdHIGH;
extern MEIffID g_appIdLIST;
extern MEIffID g_appIdPLYR;

undefined4 g_nextScreen = SCREEN_INTRO_MOVIE;

CGrachtenApp::CGrachtenApp()
    : m_screen(0), m_championship(NULL), m_track(NULL), m_character(NULL), m_module(NULL), m_highScores(), m_config(),
      m_active(true), m_freeMemory(0), m_language(LANGUAGE_DUTCH), m_menuMusic(NULL), m_loadTotal(0), m_loadStep(1.0f), m_savedVolume(1.0f),
      m_savedMuted(false), m_semaphore(NULL)
{
}

// Only for the log.
unsigned long CGrachtenApp::GetUsedMemory()
{
    return 0;
}

CGrachtenApp theApp;

static void LoadHighScores(const char* p_path, CHighScores& p_scores)
{
    MEIFFReader reader(p_path);
    if (!reader.m_ok) {
        return;
    }
    MEIFFReadChunk root(reader);
    if (root.m_id.m_id != g_appIdHIGH.m_id) {
        MEDebugPrint("ERROR: %s has no high scores in it.\n", p_path);
        return;
    }
    ReadHighScores(reader, root, &p_scores);
}

static void LoadProfiles(const char* p_path, std::vector<CProfile>& p_entries)
{
    p_entries.clear();
    MEIFFReader reader(p_path);
    if (!reader.m_ok) {
        return;
    }
    MEIFFReadChunk root(reader);
    if (root.m_id.m_id != g_appIdLIST.m_id) {
        MEDebugPrint("ERROR: %s has no profiles in it.\n", p_path);
        return;
    }
    while (root.NextChunk()) {
        MEIFFReadChunk chunk(reader);
        CProfile entry;
        ReadProfileEntry(reader, chunk, entry);
        if (chunk.m_id.m_id != g_appIdPLYR.m_id) {
            MEDebugPrint("ERROR: %s has something else than a profile in it.\n", p_path);
            return;
        }
        p_entries.push_back(entry);
        chunk.Close();
    }
}

// The language that the installer wrote. Without a good file it stays Dutch, which the
// constructor sets. In the original this is a part of InitInstance.
// name guessed
void CGrachtenApp::ReadLanguage()
{
    FILE* file = fopen(GetModulePath() + "\\Language.cfg", "rt");
    if (file == NULL) {
        MEDebugPrint("Unable to open %s\\Language.cfg file, using default language\n", (const char*) GetModulePath());
        return;
    }
    char letters[] = "XX";
    if (fread(letters, 2, 1, file) != 1) {
        MEDebugPrint("Invalid %s\\Language.cfg file, using default language\n", (const char*) GetModulePath());
    }
    else {
        CString language(letters);
        if (language.CompareNoCase("NL") == 0) {
            m_language = LANGUAGE_DUTCH;
        }
        else if (language.CompareNoCase("DE") == 0) {
            m_language = LANGUAGE_GERMAN;
        }
        else if (language.CompareNoCase("UK") == 0) {
            m_language = LANGUAGE_ENGLISH;
        }
        else if (language.CompareNoCase("SP") == 0) {
            m_language = LANGUAGE_SPANISH;
        }
        else if (language.CompareNoCase("IT") == 0) {
            m_language = LANGUAGE_ITALIAN;
        }
        else if (language.CompareNoCase("FR") == 0) {
            m_language = LANGUAGE_FRENCH;
        }
        else {
            MEDebugPrint("Unknown language \"%s\" in %s\\Language.cfg file, using default language\n", letters, (const char*) GetModulePath());
        }
    }
    fclose(file);
}

// The language, and the settings, the high scores and the profiles, in the original's three files.
BOOL CGrachtenApp::InitInstance()
{
    ReadLanguage();
    switch (m_language) {
    case LANGUAGE_DUTCH:
        break;
    case LANGUAGE_GERMAN:
        g_stringTable.Load("\\Media\\Language_german.iff");
        break;
    case LANGUAGE_ENGLISH:
        g_stringTable.Load("\\Media\\Language_english.iff");
        break;
    case LANGUAGE_FRENCH:
        g_stringTable.Load("\\Media\\Language_french.iff");
        break;
    case LANGUAGE_SPANISH:
        g_stringTable.Load("\\Media\\Language_spanish.iff");
        break;
    case LANGUAGE_ITALIAN:
        g_stringTable.Load("\\Media\\Language_italian.iff");
        break;
    default:
        MEDebugPrint("Unknown language setting in registry\n");
        break;
    }
    LoadHighScores("\\highscore.iff", m_highScores);
    LoadProfiles("\\profile.iff", m_entries);
    m_config.SetDefaults();
    m_config.SetTextureDetail(2); // the original starts with 1, for the video cards of 2000
    // Only what the port's menus can change, and whether to skip the videos. The rest is about the computer, and the file
    // may be the original's, with what was best for one of 2000.
    CGameConfig saved;
    if (saved.Load("\\GrachtenRacer.cfg")) {
        m_config.m_profile = saved.m_profile;
        m_config.m_audio.m_musicVolume = saved.m_audio.m_musicVolume;
        m_config.m_audio.m_effectsVolume = saved.m_audio.m_effectsVolume;
        m_config.m_skipVideos = saved.m_skipVideos;
    }
    // The settings were lost and the players were not.
    if (!GetProfile() && !m_entries.empty()) {
        m_config.m_profile = 0;
    }
    return TRUE;
}

// The original does this only at the end. The port also does it when a screen opens and
// when a race is over, because a page can be closed at any time.
void SaveGame()
{
    // First under another name: a crash must not leave half a file.
    const char* temporary = "\\saving.tmp";
    bool ok = theApp.m_config.Save(temporary) && PortReplaceFile(temporary, "\\GrachtenRacer.cfg");
    if (!theApp.m_highScores.m_items.empty()) {
        theApp.m_highScores.Sort();
        bool written;
        {
            MEIFFOStream writer(temporary, false);
            WriteHighScores(&writer, &theApp.m_highScores);
            writer.flush();
            written = writer.good();
        }
        ok = written && PortReplaceFile(temporary, "\\highscore.iff") && ok;
    }
    if (!theApp.m_entries.empty()) {
        ok = SaveProfiles(temporary, false, &theApp.m_entries) && PortReplaceFile(temporary, "\\profile.iff") && ok;
    }
    if (!ok) {
        MEDebugPrint("ERROR: the settings, profiles or high scores could not be saved.\n");
    }
    HostSaved();
}

// The original takes the name that its installer asked for, or this one without it. The port has no
// installer: OpenScreen asks a new player instead. This is for the tests and the developer tools.
void PortDefaultPlayer()
{
    if (!theApp.GetProfile()) {
        theApp.SelectProfile(g_stringTable.GetString(10148));
    }
}

static bool g_asksFirstName = false; // the first player of all has no menu to go back to

// Whether a key does nothing in the field for a name: Enter without a name, or Esc without a player.
bool PortNameRefuses(unsigned int p_key, const char* p_text)
{
    if (p_key == VK_RETURN) {
        return p_text[strspn(p_text, " ")] == 0;
    }
    return p_key == VK_ESCAPE && !theApp.GetProfile();
}

// The menu music, what is chosen in the menus at first, and the first screen. The
// renderer and the sound are there already.
bool CGrachtenApp::Start()
{
    g_skipTextureLevels = 2 - m_config.GetTextureDetail();
    g_audioManager->SetVolume(m_config.m_audio.m_effectsVolume);
    MESetVolume(2, m_config.m_audio.m_musicVolume);
    m_menuMusic = g_audioManager->GetStereoSource("Media\\Menu\\MenuMusicLoop.wav", NULL, true);
    CGameInfo* info = GetGameInfo();
    m_championship = info->GetFirstChampionship();
    m_track = info->GetFirstTrack();
    m_character = info->GetFirstCharacter();
    OpenScreen(g_nextScreen);
    g_nextScreen = SCREEN_MAIN_MENU;
    return true;
}

int CGrachtenApp::ExitInstance()
{
    OpenScreen(SCREEN_NONE);
    g_objectList.Reset();
    delete m_menuMusic;
    m_menuMusic = NULL;
    SaveGame();
    ClearMenuHistory();
    return 0;
}

void CGrachtenApp::SetActive(bool p_active)
{
    if (m_module) {
        m_module->OnActivate(p_active);
    }
    m_active = p_active;
}

bool CGrachtenApp::TryClose()
{
    if (m_module && !m_module->CanClose()) {
        return false;
    }
    OpenScreen(SCREEN_NONE);
    return true;
}

CProfile* CGrachtenApp::GetProfile()
{
    if (m_config.m_profile >= 0 && m_config.m_profile < m_entries.size()) {
        return &m_entries[m_config.m_profile];
    }
    return NULL;
}

void CGrachtenApp::SelectProfile(const char* p_name)
{
    CString name = CString(p_name).Left(15);
    for (int i = 0; i < m_entries.size(); i++) {
        if (_stricmp(m_entries[i].m_name, name) == 0) {
            m_config.m_profile = i;
            return;
        }
    }

    m_entries.push_back(CProfile(name));
    m_config.m_profile = m_entries.size() - 1;
}

bool CGrachtenApp::IsChampionshipUnlocked(CChampionshipInfo* p_championship)
{
    CProfile* pEntry;
    if (m_config.m_profile >= 0 && m_config.m_profile < m_entries.size()) {
        pEntry = &m_entries[m_config.m_profile];
    }
    else {
        pEntry = NULL;
    }

    CGameInfo* pGameInfo = GetGameInfo();
    if (pEntry == NULL || pGameInfo == NULL) {
        return false;
    }

    int nIndex = pGameInfo->FindChampionshipByName(pEntry->m_championship);
    int nFound = pGameInfo->FindChampionship(p_championship);
    return nFound == 0 || nFound <= nIndex + 1;
}

bool CGrachtenApp::IsCharacterUnlocked(CCharacterInfo* p_character)
{
    CProfile* pEntry;
    if (m_config.m_profile >= 0 && m_config.m_profile < m_entries.size()) {
        pEntry = &m_entries[m_config.m_profile];
    }
    else {
        pEntry = NULL;
    }

    CGameInfo* pGameInfo = GetGameInfo();
    if (pEntry == NULL || pGameInfo == NULL) {
        return false;
    }

    std::vector<CChampionshipInfo*>& rBlocks =
        pGameInfo->GetChampionships();
    int nIndex = pGameInfo->FindChampionshipByName(pEntry->m_championship);
    // Every championship up to the last one won counts. The original only looks at the last: in the
    // Dutch, English and Italian data of Thames Racer the two of London lack the boat of the second
    // championship, so that one went away again.
    for (int i = 0; i <= nIndex && i < (int) rBlocks.size(); i++) {
        if (rBlocks[i]->IsCharacterUnlocked(p_character)) {
            return true;
        }
    }

    return pGameInfo->IsCharacterUnlocked(p_character);
}

// Whether winning this championship now gives a boat that the player does not have yet.
static bool GivesNewBoat(CChampionshipInfo* p_championship)
{
    CGameInfo* info = GetGameInfo();
    if (info == NULL || p_championship == NULL) {
        return false;
    }
    std::vector<CCharacterInfo*>& characters = info->GetCharacters();
    for (unsigned int i = 0; i < characters.size(); i++) {
        if (p_championship->IsCharacterUnlocked(characters[i]) && !theApp.IsCharacterUnlocked(characters[i])) {
            return true;
        }
    }
    return false;
}

// A line of the ceremony. The original promises a new boat to every winner; without one the text
// stops after "Je kunt verder met het volgende kampioenschap.", as the Kameleon program has it.
CString PortAwardLine(int p_text, int p_row)
{
    std::string line = (const char*) g_stringTable.GetString(p_text + p_row);
    bool last = p_text == 0x278e; // the last championship
    if ((p_text != 0x2778 && !last) || p_row == 0 || GivesNewBoat(theApp.m_championship)) {
        return line.c_str();
    }
    if (last || p_row == 3) {
        return "";
    }
    if (p_row == 2) {
        size_t end = line.find('.');
        if (end == std::string::npos) {
            end = line.find("  "); // the Spanish text lacks the full stop here
        }
        if (end != std::string::npos) {
            line = line.substr(0, end) + ".";
        }
    }
    return line.c_str();
}

void CGrachtenApp::ChooseRacers(bool p_opponents)
{
    g_objectList.DropEntries();
    if (m_character != NULL) {
        g_objectList.AddEntry(1, m_character);
    }

    if (p_opponents) {
        CObjectEntry* pFirst = g_objectList.m_block.m_first;
        for (unsigned long i = 0; i < m_championship->GetCharacters().size(); i++) {
            if (pFirst != NULL
                    && (unsigned long) (g_objectList.m_block.m_last - pFirst) >= 6) {
                break;
            }
            if (m_character == NULL
                    || m_championship->GetCharacters()[i] != pFirst->m_character) {
                g_objectList.AddEntry(2, m_championship->GetCharacters()[i]);
                pFirst = g_objectList.m_block.m_first;
            }
        }
    }
}

// The picture that is there while a track loads, with its name.
void CGrachtenApp::MakeLoadShutter(bool p_showTexts, bool p_secretLevel)
{
    CShutterControl* shutter = new CShutterControl();
    m_loadShutter = shutter;
    shutter->ShowTexts(p_showTexts);
    shutter->ShowSecretLevel(p_secretLevel);
    shutter->m_showsBoat = true;
    shutter->m_progress = 0.0f;
    m_loadTotal = 0.0f;
    m_loadStep = 1.0f;
    CString text = m_championship ? m_championship->m_info.m_name : CString("");
    if (m_track) {
        text += CString(", ") + g_stringTable.GetString(10008) + ": " + m_track->m_name;
    }
    shutter->SetText(text);
}

// Inline in the original's file too.
inline COptionsMenu::COptionsMenu() {}
inline CProfileMenu::CProfileMenu() {}
inline CDifficultyMenu::CDifficultyMenu() {}
inline CControlsMenu::CControlsMenu() {}
inline CSoundVolumeMenu::CSoundVolumeMenu(bool p_cdMusic) : m_cdMusic(p_cdMusic) {}

// The level editor isn't in the port; no menu of the game opens it.
static CModule* MakeModule(int p_screen)
{
    switch (p_screen) {
    case SCREEN_MAIN_MENU:
        return new CMainMenu;
    case SCREEN_CHAMPIONSHIP_MENU:
    case SCREEN_QUICK_RACE_CHAMPIONSHIP_MENU:
        return new CChampionshipMenu;
    case SCREEN_QUICK_RACE_TRACK_MENU:
    case SCREEN_SIGHTSEEING_TRACK_MENU:
    case SCREEN_EASTER_EGG_TRACK_MENU:
        return new CTrackMenu;
    case SCREEN_CHAMPIONSHIP_CHARACTER_MENU:
    case SCREEN_QUICK_RACE_CHARACTER_MENU:
    case SCREEN_SIGHTSEEING_CHARACTER_MENU:
    case SCREEN_EASTER_EGG_CHARACTER_MENU:
        return new CCharacterMenu;
    case SCREEN_CHAMPIONSHIP_RACE:
        return new CChampionshipRaceModule;
    case SCREEN_QUICK_RACE:
    case SCREEN_EASTER_EGG_RACE:
        return new CRaceModule;
    case SCREEN_SIGHTSEEING:
        return new CGameModule;
    case SCREEN_AWARD:
        return new CAwardModule;
    case SCREEN_STATIC_CREDITS:
        return new CStaticCreditsModule;
    case SCREEN_CREDITS:
        return new CCreditsModule;
    case SCREEN_HIGH_SCORES:
        return new CHighScoreModule;
    case SCREEN_DEMO: {
        CDemoModule* demo = new CDemoModule;
        demo->m_duration = 300000; // five minutes, then the next one
        return demo;
    }
    case SCREEN_INTRO_MOVIE: {
        CString language; // name guessed
        switch (theApp.m_language) {
        case LANGUAGE_DUTCH:
            language = "NL";
            break;
        case LANGUAGE_GERMAN:
            language = "DE";
            break;
        case LANGUAGE_ENGLISH:
            language = "UK"; // EN in the original, where the disc has UK
            break;
        case LANGUAGE_FRENCH:
            language = "FR";
            break;
        case LANGUAGE_SPANISH:
            language = "SP";
            break;
        case LANGUAGE_ITALIAN:
            language = "IT";
            break;
        }
        return new CMovieModule(CString("Media/Movies/") + language + CString("/Intro.mpg"));
    }
    case SCREEN_WINNER_MOVIE:
        return new CMovieModule("Media/Movies/Winner.mpg");
    case SCREEN_OPTIONS_MENU:
        return new COptionsMenu;
    case SCREEN_PROFILE_MENU:
        return new CProfileMenu;
    case SCREEN_NEW_PROFILE_MENU:
        return new CNewProfileMenu;
    case SCREEN_DIFFICULTY_MENU:
        return new CDifficultyMenu;
    case SCREEN_CONTROLS_MENU:
        return new CControlsMenu;
    case SCREEN_MUSIC_VOLUME_MENU:
        return new CSoundVolumeMenu(true);
    case SCREEN_EFFECTS_VOLUME_MENU:
        return new CSoundVolumeMenu(false);
    }
    return NULL;
}

static void StopMenuMusic()
{
    if (theApp.m_menuMusic) {
        theApp.m_menuMusic->Stop();
        theApp.m_menuMusic->Rewind();
    }
}

// What the next screen needs may not be there yet. OpenScreen closes the old screen, and
// ContinueOpenScreen opens the new one when the page has its files: at once if it can. While
// a track loads there is the original's picture for that.
enum PendingTrack { TRACK_NONE, TRACK_NAMED, TRACK_HIDDEN, TRACK_SECRET };
static bool g_opens;
static PendingTrack g_pendingTrack;
static bool g_pendingMusic;

static void ShowPending(float p_progress)
{
    if (theApp.m_loadShutter.m_ptr) {
        // The files are the first half of the way, and reading them the other.
        theApp.m_loadTotal = 0.0f;
        theApp.m_loadStep = 0.5f;
        ShowLoadProgress(p_progress);
    }
}

bool ContinueOpenScreen()
{
    if (!g_opens) {
        return true;
    }
    int screen = theApp.m_screen;
    const char* scenery = g_pendingTrack != TRACK_NONE && theApp.m_track ? (const char*) theApp.m_track->m_sceneryFile : "";
    const char* stage = g_pendingTrack != TRACK_NONE && theApp.m_track ? (const char*) theApp.m_track->m_stageFile : "";
    float progress = HostPrepareScreen(screen, scenery, stage);
    if (progress < 1.0f) {
        ShowPending(progress);
        return false;
    }
    g_opens = false;
    if (g_pendingTrack != TRACK_NONE) {
        theApp.m_loadTotal = 0.5f;
        theApp.m_loadStep = 0.5f;
        g_objectList.SetSources(theApp.m_track);
        theApp.m_loadShutter = NULL;
    }
    theApp.m_module = MakeModule(screen);
    if (g_pendingMusic && theApp.m_module && theApp.m_menuMusic) {
        theApp.m_menuMusic->Play(true);
    }
    MEClearInput();
    if (theApp.m_module) {
        theApp.m_module->Open();
    }
    return true;
}

void CGrachtenApp::OpenScreen(int p_screen)
{
    // A new player gives a name after the film, before anything else.
    if (!GetProfile() && p_screen != SCREEN_NONE && p_screen != SCREEN_INTRO_MOVIE) {
        p_screen = SCREEN_NEW_PROFILE_MENU;
    }
    g_asksFirstName = !GetProfile();
    if (m_module) {
        m_module->Close();
    }
    delete m_module;
    m_module = NULL;
    MEReleaseUnusedModels();
    MEReleaseUnusedMaterials();
    m_screen = p_screen;

    // The menus have music; what has a track of its own stops it and loads the track.
    g_pendingMusic = true;
    g_pendingTrack = TRACK_NONE;
    switch (p_screen) {
    case SCREEN_NONE:
    case SCREEN_WINNER_MOVIE:
        StopMenuMusic();
        // fall through
    case SCREEN_INTRO_MOVIE:
        g_pendingMusic = false;
        break;
    case SCREEN_CHAMPIONSHIP_RACE:
    case SCREEN_QUICK_RACE:
    case SCREEN_SIGHTSEEING:
        g_pendingTrack = TRACK_NAMED;
        break;
    case SCREEN_EASTER_EGG_RACE:
        g_pendingTrack = TRACK_SECRET;
        break;
    case SCREEN_CREDITS:
    case SCREEN_HIGH_SCORES:
    case SCREEN_DEMO:
        g_pendingTrack = TRACK_HIDDEN;
        break;
    case SCREEN_SIGHTSEEING_TRACK_MENU:
        m_championship = &GetGameInfo()->m_sightseeing;
        break;
    case SCREEN_EASTER_EGG_TRACK_MENU:
        m_championship = &GetGameInfo()->m_easterEggs;
        break;
    }
    if (g_pendingTrack != TRACK_NONE) {
        StopMenuMusic();
        g_pendingMusic = false;
        MakeLoadShutter(g_pendingTrack == TRACK_NAMED, g_pendingTrack == TRACK_SECRET);
    }
    if (p_screen == SCREEN_NONE) {
        g_opens = false;
        return;
    }
    SaveGame();
    g_opens = true;
    ContinueOpenScreen();
}

// What a screen returned decides the next one.
void CGrachtenApp::HandleChoice(int p_choice)
{
    if (!p_choice) {
        return;
    }

    switch (m_screen) {
    case SCREEN_MAIN_MENU:
        HandleMainMenuChoice(p_choice);
        break;
    case SCREEN_CHAMPIONSHIP_MENU:
    case SCREEN_CHAMPIONSHIP_CHARACTER_MENU:
    case SCREEN_CHAMPIONSHIP_RACE:
    case SCREEN_AWARD:
        HandleChampionshipChoice(p_choice);
        break;
    case SCREEN_QUICK_RACE_CHAMPIONSHIP_MENU:
    case SCREEN_QUICK_RACE_TRACK_MENU:
    case SCREEN_QUICK_RACE_CHARACTER_MENU:
    case SCREEN_QUICK_RACE:
        HandleQuickRaceChoice(p_choice);
        break;
    case SCREEN_SIGHTSEEING_TRACK_MENU:
    case SCREEN_SIGHTSEEING_CHARACTER_MENU:
    case SCREEN_SIGHTSEEING:
        HandleSightseeingChoice(p_choice);
        break;
    case SCREEN_EASTER_EGG_TRACK_MENU:
    case SCREEN_EASTER_EGG_CHARACTER_MENU:
    case SCREEN_EASTER_EGG_RACE:
        HandleEasterEggChoice(p_choice);
        break;
    case SCREEN_STATIC_CREDITS:
        switch (p_choice) {
        case CHOICE_MOVING_CREDITS:
            OpenScreen(SCREEN_CREDITS);
            break;
        case CHOICE_CREDITS_DONE:
            OpenScreen(SCREEN_MAIN_MENU);
            break;
        }
        break;
    case SCREEN_CREDITS:
        switch (p_choice) {
        case CHOICE_QUIT:
            OpenScreen(SCREEN_MAIN_MENU);
            break;
        case CHOICE_EASTER_EGGS:
            OpenScreen(SCREEN_EASTER_EGG_TRACK_MENU);
            break;
        }
        break;
    case SCREEN_LEVEL_EDITOR:
        OpenScreen(SCREEN_MAIN_MENU);
        break;
    case SCREEN_HIGH_SCORES:
        OpenScreen(SCREEN_MAIN_MENU);
        break;
    case SCREEN_DEMO:
        switch (p_choice) {
        case CHOICE_QUIT:
            OpenScreen(SCREEN_MAIN_MENU);
            break;
        case CHOICE_NEXT_DEMO: {
            CChampionshipInfo* championship = GetGameInfo()->GetRandomChampionship();
            m_championship = championship;
            m_track = championship->GetRandomTrack();
            OpenScreen(SCREEN_DEMO);
            break;
        }
        }
        break;
    case SCREEN_INTRO_MOVIE:
        OpenScreen(SCREEN_MAIN_MENU);
        break;
    case SCREEN_WINNER_MOVIE:
        OpenScreen(SCREEN_MAIN_MENU);
        break;
    case SCREEN_OPTIONS_MENU:
        HandleOptionsChoice(p_choice);
        break;
    case SCREEN_PROFILE_MENU:
        if (p_choice >= CHOICE_FIRST_PROFILE && p_choice < CHOICE_FIRST_PROFILE + 100) {
            SelectProfile(m_entries[p_choice - CHOICE_FIRST_PROFILE].m_name);
            OpenScreen(SCREEN_OPTIONS_MENU);
        }
        else {
            switch (p_choice) {
            case CHOICE_NEW_PROFILE:
                OpenScreen(SCREEN_NEW_PROFILE_MENU);
                break;
            case CHOICE_PROFILE_BACK:
                OpenScreen(SCREEN_OPTIONS_MENU);
                break;
            }
        }
        break;
    case SCREEN_NEW_PROFILE_MENU:
        switch (p_choice) {
        case CHOICE_NEW_PROFILE_BACK:
            OpenScreen(SCREEN_PROFILE_MENU);
            break;
        case CHOICE_NEW_PROFILE_DONE:
            OpenScreen(g_asksFirstName ? SCREEN_MAIN_MENU : SCREEN_OPTIONS_MENU);
            break;
        }
        break;
    case SCREEN_DIFFICULTY_MENU:
        switch (p_choice) {
        case CHOICE_EASY:
            if (GetProfile()) {
                GetProfile()->m_difficulty = 0;
            }
            OpenScreen(SCREEN_OPTIONS_MENU);
            break;
        case CHOICE_MEDIUM:
            if (GetProfile()) {
                GetProfile()->m_difficulty = 1;
            }
            goto options;
        case CHOICE_HARD:
            if (GetProfile()) {
                GetProfile()->m_difficulty = 2;
            }
            goto options;
        case CHOICE_DIFFICULTY_BACK:
            goto options;
        }
        break;
    case SCREEN_CONTROLS_MENU:
        switch (p_choice) {
        case CHOICE_CONTROLS_BACK:
            break;
        case CHOICE_KEYBOARD:
            if (GetProfile()) {
                GetProfile()->m_useJoystick = false;
            }
            break;
        case CHOICE_JOYSTICK:
            if (GetProfile()) {
                GetProfile()->m_useJoystick = true;
            }
            OpenScreen(SCREEN_OPTIONS_MENU);
            return;
        default:
            return;
        }
    options: // The difficulty and controls menus share this return to the options.
        OpenScreen(SCREEN_OPTIONS_MENU);
        break;
    case SCREEN_MUSIC_VOLUME_MENU:
        HandleMusicVolumeChoice(p_choice);
        break;
    case SCREEN_EFFECTS_VOLUME_MENU:
        HandleEffectsVolumeChoice(p_choice);
        break;
    }
}

void CGrachtenApp::HandleMainMenuChoice(int p_choice)
{
    switch (p_choice) {
    case CHOICE_CHAMPIONSHIP:
        OpenScreen(SCREEN_CHAMPIONSHIP_MENU);
        break;
    case CHOICE_QUICK_RACE:
        OpenScreen(SCREEN_QUICK_RACE_CHAMPIONSHIP_MENU);
        break;
    case CHOICE_SIGHTSEEING:
        OpenScreen(SCREEN_SIGHTSEEING_TRACK_MENU);
        break;
    case CHOICE_OPTIONS:
        OpenScreen(SCREEN_OPTIONS_MENU);
        break;
    case CHOICE_HIGH_SCORES:
        ChooseDemoTrack();
        m_character = 0;
        ChooseRacers(true);
        OpenScreen(SCREEN_HIGH_SCORES);
        break;
    case CHOICE_CREDITS:
        ChooseDemoTrack();
        m_character = 0;
        ChooseRacers(true);
        OpenScreen(SCREEN_STATIC_CREDITS);
        break;
    case CHOICE_DEMO:
        ChooseDemoTrack();
        m_character = 0;
        ChooseRacers(true);
        OpenScreen(SCREEN_DEMO);
        break;
    case CHOICE_EXIT:
        OpenScreen(SCREEN_MAIN_MENU); // for a page that stays
        HostQuit();
        break;
    }
}

void CGrachtenApp::HandleChampionshipChoice(int p_choice)
{
    switch (p_choice) {
    case CHOICE_CHAMPIONSHIP_CHOSEN:
        m_championship = dynamic_cast<CChampionshipMenu*>(m_module)->GetSelected();
        m_track = m_championship->GetTracks()[0];
        OpenScreen(SCREEN_CHAMPIONSHIP_CHARACTER_MENU);
        break;
    case CHOICE_CHARACTER_CHOSEN: {
        m_character = dynamic_cast<CCharacterMenu*>(m_module)->GetSelectedEntry();
        ChooseRacers(true);
        // The original clears the first entry's score every time round.
        for (unsigned int i = 0; i < g_objectList.GetEntryCount(); i++) {
            g_objectList.GetEntry(0).m_raceWords[7] = 0;
        }
        OpenScreen(SCREEN_CHAMPIONSHIP_RACE);
        break;
    }
    case CHOICE_CHARACTER_BACK:
        OpenScreen(SCREEN_CHAMPIONSHIP_MENU);
        break;
    case CHOICE_RACE_DONE: {
        if (m_championship->GetTracks()[m_championship->GetTracks().size() - 1] != m_track) {
            // On to the track that follows this one in the championship.
            for (unsigned int j = 0; j < m_championship->GetTracks().size() - 1; j++) {
                if (m_championship->GetTracks()[j] == m_track) {
                    m_track = m_championship->GetTracks()[j + 1];
                    OpenScreen(SCREEN_CHAMPIONSHIP_RACE);
                    return;
                }
            }
            OpenScreen(SCREEN_CHAMPIONSHIP_RACE);
        }
        else {
            OpenScreen(SCREEN_AWARD);
        }
        break;
    }
    case CHOICE_AWARD_DONE: {
        CObjectEntry* pActive = g_objectList.FindPlayer();
        if (pActive == NULL) {
            OpenScreen(SCREEN_MAIN_MENU);
            break;
        }
        int score = (int) pActive->m_raceWords[7];
        bool bWon = true;
        for (unsigned int k = 0; k < g_objectList.GetEntryCount(); k++) {
            if ((int) g_objectList.GetEntry(k).m_raceWords[7] > score) {
                bWon = false;
            }
        }
        if (!bWon) {
            OpenScreen(SCREEN_MAIN_MENU);
            break;
        }
        CGameInfo* pInfo = GetGameInfo();
        int reached = pInfo->FindChampionshipByName(GetProfile()->m_championship);
        CChampionshipInfo* list = m_championship;
        int index = pInfo->FindChampionship(list);
        if (index > reached) {
            CChampionshipInfo* championship = m_championship;
            GetProfile()->m_championship = championship->m_info.m_name;
        }
        if (index == pInfo->GetChampionships().size() - 1) {
            OpenScreen(SCREEN_WINNER_MOVIE);
            break;
        }
        OpenScreen(SCREEN_MAIN_MENU);
        break;
    }
    case CHOICE_CHAMPIONSHIP_BACK:
    case CHOICE_QUIT:
        OpenScreen(SCREEN_MAIN_MENU);
        break;
    }
}

void CGrachtenApp::HandleSightseeingChoice(int p_choice)
{
    switch (p_choice) {
    case CHOICE_TRACK_CHOSEN:
        m_track = dynamic_cast<CTrackMenu*>(m_module)->GetSelected();
        OpenScreen(SCREEN_SIGHTSEEING_CHARACTER_MENU);
        break;
    case CHOICE_CHARACTER_CHOSEN:
        m_character = dynamic_cast<CCharacterMenu*>(m_module)->GetSelectedEntry();
        ChooseRacers(false);
        OpenScreen(SCREEN_SIGHTSEEING);
        break;
    case CHOICE_CHARACTER_BACK:
        OpenScreen(SCREEN_SIGHTSEEING_TRACK_MENU);
        break;
    case CHOICE_TRACK_BACK:
    case CHOICE_QUIT:
        OpenScreen(SCREEN_MAIN_MENU);
        break;
    }
}

void CGrachtenApp::HandleEasterEggChoice(int p_choice)
{
    switch (p_choice) {
    case CHOICE_TRACK_CHOSEN:
        m_track = dynamic_cast<CTrackMenu*>(m_module)->GetSelected();
        OpenScreen(SCREEN_EASTER_EGG_CHARACTER_MENU);
        break;
    case CHOICE_TRACK_BACK:
        OpenScreen(SCREEN_MAIN_MENU);
        break;
    case CHOICE_CHARACTER_CHOSEN:
        m_character = dynamic_cast<CCharacterMenu*>(m_module)->GetSelectedEntry();
        ChooseRacers(true);
        OpenScreen(SCREEN_EASTER_EGG_RACE);
        break;
    case CHOICE_CHARACTER_BACK:
    case CHOICE_RACE_DONE:
    case CHOICE_QUIT:
        OpenScreen(SCREEN_EASTER_EGG_TRACK_MENU);
        break;
    }
}

void CGrachtenApp::HandleQuickRaceChoice(int p_choice)
{
    switch (p_choice) {
    case CHOICE_CHAMPIONSHIP_CHOSEN:
        m_championship = dynamic_cast<CChampionshipMenu*>(m_module)->GetSelected();
        OpenScreen(SCREEN_QUICK_RACE_TRACK_MENU);
        break;
    case CHOICE_TRACK_CHOSEN:
        m_track = dynamic_cast<CTrackMenu*>(m_module)->GetSelected();
        OpenScreen(SCREEN_QUICK_RACE_CHARACTER_MENU);
        break;
    case CHOICE_TRACK_BACK:
        OpenScreen(SCREEN_QUICK_RACE_CHAMPIONSHIP_MENU);
        break;
    case CHOICE_CHARACTER_CHOSEN:
        m_character = dynamic_cast<CCharacterMenu*>(m_module)->GetSelectedEntry();
        ChooseRacers(true);
        OpenScreen(SCREEN_QUICK_RACE);
        break;
    case CHOICE_CHARACTER_BACK:
    case CHOICE_RACE_DONE:
        OpenScreen(SCREEN_QUICK_RACE_TRACK_MENU);
        break;
    case CHOICE_CHAMPIONSHIP_BACK:
    case CHOICE_QUIT:
        OpenScreen(SCREEN_MAIN_MENU);
        break;
    }
}

// The original saves the settings and the profiles here first, which the port does in the
// main menu, and opens the MFC dialogs for CHOICE_ADVANCED; here that is the page's settings.
void CGrachtenApp::HandleOptionsChoice(int p_choice)
{
    switch (p_choice) {
    case CHOICE_OPTIONS_BACK:
        OpenScreen(SCREEN_MAIN_MENU);
        break;
    case CHOICE_PROFILE:
        OpenScreen(SCREEN_PROFILE_MENU);
        break;
    case CHOICE_DIFFICULTY:
        OpenScreen(SCREEN_DIFFICULTY_MENU);
        break;
    case CHOICE_CONTROLS:
        OpenScreen(SCREEN_CONTROLS_MENU);
        break;
    case CHOICE_ROTATE_MAP:
        GetProfile()->m_rotateMap = !GetProfile()->m_rotateMap;
        OpenScreen(SCREEN_OPTIONS_MENU);
        break;
    case CHOICE_EXTRA_HELP:
        GetProfile()->m_extraHelp = !GetProfile()->m_extraHelp;
        OpenScreen(SCREEN_OPTIONS_MENU);
        break;
    case CHOICE_MUSIC_VOLUME:
        OpenScreen(SCREEN_MUSIC_VOLUME_MENU);
        break;
    case CHOICE_EFFECTS_VOLUME:
        OpenScreen(SCREEN_EFFECTS_VOLUME_MENU);
        break;
    case CHOICE_ADVANCED:
        OpenScreen(SCREEN_OPTIONS_MENU); // the page's settings are over it
        HostOpenSettings();
        break;
    }
}

void CGrachtenApp::HandleMusicVolumeChoice(int p_choice)
{
    switch (p_choice) {
    case CHOICE_VOLUME_20:
        m_config.m_audio.m_musicVolume = 0.2f;
        break;
    case CHOICE_VOLUME_40:
        m_config.m_audio.m_musicVolume = 0.4f;
        break;
    case CHOICE_VOLUME_60:
        m_config.m_audio.m_musicVolume = 0.6f;
        break;
    case CHOICE_VOLUME_80:
        m_config.m_audio.m_musicVolume = 0.8f;
        break;
    case CHOICE_VOLUME_100:
        m_config.m_audio.m_musicVolume = 1.0f;
        break;
    case CHOICE_VOLUME_BACK:
        break;
    default:
        return;
    }
    OpenScreen(SCREEN_OPTIONS_MENU);
    MESetVolume(2, m_config.m_audio.m_musicVolume);
}

void CGrachtenApp::HandleEffectsVolumeChoice(int p_choice)
{
    switch (p_choice) {
    case CHOICE_VOLUME_20:
        m_config.m_audio.m_effectsVolume = 0.2f;
        break;
    case CHOICE_VOLUME_40:
        m_config.m_audio.m_effectsVolume = 0.4f;
        break;
    case CHOICE_VOLUME_60:
        m_config.m_audio.m_effectsVolume = 0.6f;
        break;
    case CHOICE_VOLUME_80:
        m_config.m_audio.m_effectsVolume = 0.8f;
        break;
    case CHOICE_VOLUME_100:
        m_config.m_audio.m_effectsVolume = 1.0f;
        break;
    case CHOICE_VOLUME_BACK:
        break;
    default:
        goto apply_volume;
    }
    OpenScreen(SCREEN_OPTIONS_MENU);
apply_volume:
    if (g_audioManager != NULL) {
        g_audioManager->SetVolume(m_config.m_audio.m_effectsVolume);
    }
}

// A random track with the scenery that is loaded, so that a demo starts sooner; else
// any track.
void CGrachtenApp::ChooseDemoTrack()
{
    if (g_objectList.m_scenery != NULL) {
        std::vector<CTrackInfo*> tracks;
        std::vector<CChampionshipInfo*> championships;
        unsigned long i;
        unsigned long j;

        for (i = 0; i < GetGameInfo()->GetChampionships().size(); i++) {
            for (j = 0;
                    j < GetGameInfo()->GetChampionships()[i]->GetTracks().size();
                    j++) {
                CTrackInfo* track =
                    GetGameInfo()->GetChampionships()[i]->GetTracks()[j];
                if (track != NULL && _mbscmp((const unsigned char*) (LPCTSTR) track->m_sceneryFile,
                        (const unsigned char*) (LPCTSTR) g_objectList.m_scenery->m_name) == 0) {
                    tracks.push_back(track);
                    championships.push_back(GetGameInfo()->GetChampionships()[i]);
                }
            }
        }

        if (tracks.size() != 0) {
            unsigned long pick = MERandom((int) tracks.size());
            m_track = tracks[pick];
            m_championship = championships[pick];
            return;
        }
    }

    CChampionshipInfo* championship = GetGameInfo()->GetRandomChampionship();
    m_championship = championship;
    m_track = championship->GetRandomTrack();
}

void ShowLoadProgress(float p_progress)
{
    if (theApp.m_loadShutter.m_ptr) {
        ((CShutterControl*) theApp.m_loadShutter.m_ptr)->m_progress = theApp.m_loadStep * p_progress + theApp.m_loadTotal;
        ((CShutterControl*) theApp.m_loadShutter.m_ptr)->Update();
        g_3dAPI->BeginScene();
        ((CShutterControl*) theApp.m_loadShutter.m_ptr)->Draw();
        g_3dAPI->EndScene();
        g_3dAPI->Flip();
    }
}

bool CGrachtenApp::HasJoystick()
{
    return g_joystick && g_joystick->m_available;
}

// The original asks the profile, where the player has to choose the joystick first. Here a
// controller steers when it is what the player used last.
bool CGrachtenApp::UsesJoystick()
{
    return HasJoystick() && static_cast<MEHostJoystick*>(g_joystick)->m_used;
}
