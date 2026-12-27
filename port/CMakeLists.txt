# The port of Grachten Racer to modern systems. README.md says how to build it.
cmake_minimum_required(VERSION 3.24)
project(grachtenracer_port CXX C)

# The original code counts on 4-byte pointers and longs: it checks its class
# sizes when it compiles.
if(NOT CMAKE_SIZEOF_VOID_P EQUAL 4)
    message(FATAL_ERROR "Build this with Emscripten: tools/build-engine.sh")
endif()

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE RelWithDebInfo)
endif()

# The game throws one when a file isn't there.
if(EMSCRIPTEN)
    add_compile_options(-fwasm-exceptions)
    add_link_options(-fwasm-exceptions)
endif()

option(MEMORY_CHECK "Stop at every access outside an object (AddressSanitizer), for tools/check-tracks.mjs" OFF)
if(MEMORY_CHECK)
    add_compile_options(-fsanitize=address -g1)
    add_link_options(-fsanitize=address)
endif()

include(cmake/sources.cmake)

# In GCC the vector would be gone before its first use: only VC6 keeps it to the
# end of the function, and naming it there changes the machine code.
patch_source(game/usepowerupbehaviour.cpp
    "const MESize2& direction = (const MESize2&) (const MEVector2&) theirs.Difference(mine).Normalized()"
    "MESize2 direction = (const MESize2&) (const MEVector2&) theirs.Difference(mine).Normalized()")

# These are inline in their file and used in others. VC6 keeps a copy for them,
# today's compilers don't.
patch_source(game/unknowns.cpp
    "inline unsigned int CEntryBuffer::GetCount() const" "unsigned int CEntryBuffer::GetCount() const")
patch_source(game/missilecontrol.cpp
    "MEVector2 GetGroundPosition(const MEVector3& p_position);" "#include \"pathvectors.h\"")

# The original never sets this flag at first, so whether a new text is laid out
# once more depends on what was in memory. That is nearly always "yes".
patch_source(engine/metextcontrol.cpp
    "m_width(0.0f), m_height(0)" "m_changed(true), m_width(0.0f), m_height(0)")

# The same: whether the part of a model has had its light. Without it some parts
# would stay unlit, depending on what was in memory.
patch_source(engine/memodelpart.cpp
    "m_name(\"?\")\n{" "m_name(\"?\")\n{\n    m_lit = false;")

# The same: how fast the camera of the menus turns. The menu reads it before the camera has
# moved once, and with the wrong thing in memory the camera is nowhere for good.
patch_source(engine/mepivotfocuscam.cpp
    "m_speed(0.001f), m_turnSound(NULL)" "m_turnSpeed(0.0f), m_speed(0.001f), m_turnSound(NULL)")

# Other files use these two as well, so a compiler has to make them.
patch_source(engine/meface.cpp "inline MEFace::MEFace()" "MEFace::MEFace()")
patch_source(engine/melightcontrol.cpp "inline MELightControl::~MELightControl()" "MELightControl::~MELightControl()")

# Faults of the original, corrected (docs/functional-parity.md).
# The hundredths of a second were the rest of a division by 0.99.
patch_source(game/uprighttransform.cpp
    "MERound(fmod(p_time, 0.99) * 100.0)" "(int) (fmod(p_time, 1.0) * 100.0)")
patch_source(game/ingameinfocontrol.cpp
    "MERound(fmod(p_seconds, 0.99) * 100.0)" "(int) (fmod(p_seconds, 1.0) * 100.0)")
# The menu of the hidden tracks asked for a city.
patch_source(game/trackmenu.cpp
    "SCREEN_QUICK_RACE) ? 10075 : 10067)" "SCREEN_QUICK_RACE) || theApp.m_screen == SCREEN_EASTER_EGG_TRACK_MENU ? 10075 : 10067)")
patch_source(game/trackmenu.cpp
    "SCREEN_QUICK_RACE) ? 0x272d : 0x272f" "SCREEN_QUICK_RACE) || theApp.m_screen == SCREEN_EASTER_EGG_TRACK_MENU ? 0x272d : 0x272f")
# On the podium a long name ran into its points.
patch_source(game/awardmodule.cpp
    "m_resultsBox->AddColumn(0.18f, 0, false);" "m_resultsBox->AddColumn(0.27f, 0, false);")
patch_source(game/awardmodule.cpp
    "m_resultsBox->AddColumn(0.57f, 2, false);" "m_resultsBox->AddColumn(0.48f, 2, false);")
# The first player has to give a name, and no player can be without one.
patch_source(game/editcontrol.cpp
    "    if (m_accepted || m_cancelled) {\n        return;" "    if (m_accepted || m_cancelled || PortNameRefuses(p_key, m_editText)) {\n        return;")
patch_source(game/editcontrol.cpp
    "#include \"editcontrol.h\"" "#include \"editcontrol.h\"\nbool PortNameRefuses(unsigned int p_key, const char* p_text); // grachtenapp.cpp")
# It promised a new boat to every winner, also when there was none.
patch_source(game/awardmodule.cpp
    "std::string(g_stringTable.GetString(text + row))" "std::string(PortAwardLine(text, row))")
patch_source(game/awardmodule.cpp
    "#include \"screens.h\"" "#include \"screens.h\"\nCString PortAwardLine(int p_text, int p_row); // grachtenapp.cpp")
# The other credits spell this name with an n.
if(NOT EDITION STREQUAL "kameleon")
    patch_source(game/gamestrings.cpp "Loek Wermerbol" "Loek Wermenbol")
endif()
# Without time between two pictures the camera had no speed at all, not even 0.
patch_source(game/boatcamera.cpp "(1.0f / time) *" "(time > 0.0f ? 1.0f / time : 0.0f) *")

# On a wide screen (platform/widescreen.h) a race goes on beside the 4 by 3 screen of the
# original: the instruments and the map are at the edges of the picture (or where the page has
# room for them), the numbers of the countdown
# come from there, the sun is still seen there, and so are the houses.
patch_source(game/ingameinfocontrol_draw.cpp
    "MESize2(-0.01f, ScreenAspect()" "MESize2(-0.01f + PortHudLeft(), PortHudBottom() + ScreenAspect()")
patch_source(game/ingameinfocontrol_draw.cpp
    "m_viewSize = MESize2(0.17f, 0.17f);"
    "m_viewSize = MESize2(0.17f, 0.17f) * PortHudScale();
        m_mapSize = m_mapSize * PortHudScale();
        m_mapPosition = MESize2(0.0f, m_mapSize.m_y - 0.01f) * (1.0 - sin(m_slide * 1.5707964f));
        OffsetPoint(m_mapPosition, MESize2(-0.01f + PortHudLeft(), PortHudBottom() + ScreenAspect() - m_mapSize.m_y + 0.01f));")
patch_source(game/ingameinfocontrol_draw.cpp
    "- m_frameSize.m_x * 0.5f - 0.01f, m_frame" "- m_frameSize.m_x * 0.5f - 0.01f + PortHudRight(), PortHudTop() + m_frame")
patch_source(game/ingameinfocontrol.cpp
    "/ g_countdownIn * (width + 0.5f)" "/ g_countdownIn * (width + 0.5f + PortSideSpace())")
patch_source(game/ingameinfocontrol.cpp
    "- g_countdownOut) * (width + 0.5f) - width;" "- g_countdownOut) * (width + 0.5f + PortSideSpace()) - width - PortSideSpace();")
patch_source(game/ingameinfocontrol.cpp
    "        x = -width;" "        x = -width - PortSideSpace();")
patch_source(engine/melensflarecontrol.cpp
    "light.m_z <= 0.0f || screen.m_x <= 0.0f)" "light.m_z <= 0.0f)")
patch_source(engine/melensflarecontrol.cpp
    "screen.m_x >= width ||" "screen.m_x <= -width * PortSideSpace() || screen.m_x >= width * (1.0f + PortSideSpace()) ||")
patch_source(game/sector.cpp
    "float fov = g_3dAPI->m_fovX;" "float fov = PortWideAngle(g_3dAPI->m_fovX);")
# In the enhanced game (platform/settings.h) a race can be seen farther, with less fog. Each
# frame asks, because the player can switch it during the race.
patch_source(game/gamemodule.cpp
    "g_3dAPI->SetPerspective(0.1f, m_viewDistance, m_camera->GetFieldOfView());"
    "MEFog fog = !g_objectList.m_stage ? MEFog(0) : g_objectList.m_stage->m_fog;
    if (!PortFogRange(&fog.m_start, &fog.m_end)) {
        fog.m_mode = 0;
    }
    g_world->SetFog(fog);
    g_3dAPI->SetPerspective(0.1f, PortViewDistance(m_viewDistance), m_camera->GetFieldOfView());")
patch_source(game/level.cpp
    "MarkVisible(m_cameraSector, p_view, 10);" "MarkVisible(m_cameraSector, p_view, PortSectorDepth(10));")
# That view has hundreds of blocks of water, and the time of the original's bubble sort goes up
# with the square of them. This one gives the same order: both keep equal ones as they were.
patch_source(game/watercontrol.cpp
    "SortNearestFirst(m_visibleNodes.begin(), m_visibleNodes.end());"
    "std::stable_sort(m_visibleNodes.begin(), m_visibleNodes.end(), IsNearer);")
# The enhanced game has waves on all of the water.
patch_source(game/watercontrol.cpp
    "    int vertices = 0; // name guessed
    int indices = 0;  // name guessed
"
    "    if (PortGetWater() == PORT_WATER_FINE) {
        PortDrawFineWater(this, view, steps, phase);
        return;
    }
    int vertices = 0; // name guessed
    int indices = 0;  // name guessed
")
patch_source(game/watercontrol.cpp
    "#include \"watercontrol.h\"
"
    "#include \"watercontrol.h\"
#include \"finewater.h\"
")

# The shutter has a picture of 4 by 3, so it gets black sides, and on a tall screen black above
# and below, and a longer way to go.
patch_source(game/shuttercontrol.cpp
    "void CShutterControl::Draw()
{"
    "static float OnTallScreen(float p_y) { return p_y * (1.0f + PortTopSpace() + PortBottomSpace()); }

void CShutterControl::Draw()
{")
patch_source(game/shuttercontrol.cpp
    "MEDrawRectangle(0.0f, position.m_y, 1.0f, 1.0f, &m_panel, &g_colorWhite);"
    "position.m_y = OnTallScreen(position.m_y);
        MEDrawRectangle(0.0f, position.m_y, 1.0f, 1.0f, &m_panel, &g_colorWhite);
        if (PortSideSpace() > 0.0f) {
            MEDrawRectangle(-PortSideSpace(), position.m_y, PortSideSpace(), 1.0f, &m_panel, &g_colorBlack);
            MEDrawRectangle(1.0f, position.m_y, PortSideSpace(), 1.0f, &m_panel, &g_colorBlack);
        }
        if (PortTopSpace() + PortBottomSpace() > 0.0f) {
            MEDrawRectangle(0.0f, position.m_y - PortTopSpace(), 1.0f, PortTopSpace(), &m_panel, &g_colorBlack);
            MEDrawRectangle(0.0f, position.m_y + 1.0f, 1.0f, PortBottomSpace(), &m_panel, &g_colorBlack);
        }")
patch_source(game/shuttercontrol.cpp "position.m_y + 0.72265625f" "OnTallScreen(position.m_y) + 0.72265625f")
patch_source(game/shuttercontrol.cpp "MEVector3 offset(0.0f, position.m_y, 0.0f);" "MEVector3 offset(0.0f, OnTallScreen(position.m_y), 0.0f);")
patch_source(game/shuttercontrol.cpp "MEVector3(0.0f, m_matrix.GetPosition().m_y, 0.0f)" "MEVector3(0.0f, OnTallScreen(m_matrix.GetPosition().m_y), 0.0f)")

# The drops of spray get random numbers of their own, see compare/racelog.h.
patch_source(engine/meparticlesystem.cpp
    "#include \"engine/memath.h\""
    "#include \"engine/memath.h\"
float RaceLogSpray(float p_max);
#define MERandomFloat RaceLogSpray")

# A damaged file must not keep the game from starting. The original closes one that is
# too small twice, and never gets to the end of one that was cut off.
patch_source(game/gameinfoparamsopen.cpp
    "fclose(m_file);
            MEDebugPrint" "fclose(m_file);
            m_file = NULL;
            MEDebugPrint")
patch_source(game/gameinfoparams.cpp
    "return GetReader()->m_depth > m_outerDepth;"
    "return GetReader()->m_depth > m_outerDepth && CanRead(*GetReader());")

# Typed text comes from the page, already in letters: gr_text adds it.
patch_source(game/editcontrol.cpp
    "ToAscii(p_key, 0, keys, (LPWORD) ch, 0) > 0" "false")

# The original asks for GetBackChoice by its place in VC6's table of virtual
# functions. Other compilers have something else there.
patch_source(game/menumodule.cpp
    "void** vtable = *(void***) this; // name guessed
                    return ((int (__fastcall *)(CMenuModule*)) vtable[9])(this);"
    "return GetBackChoice();")

# The physics go in steps of 20 milliseconds: platform/smooth.h.
patch_source(engine/iffids/ids_00492d70.cpp "#pragma hdrstop" "#include \"smooth.h\"
#pragma hdrstop")
patch_source(engine/iffids/ids_00492d70.cpp
    "void MEPhysicsNavigator::Update()
{
"
    "void MEPhysicsNavigator::Update()
{
    PortSmoothMove smooth(this, ControlOf(this)->m_matrix, m_stepTime, g_physicsStep);
")
patch_source(engine/iffids/ids_00492d70.cpp
    "            m_stepTime -= g_physicsStep;
"
    "            m_stepTime -= g_physicsStep;
            smooth.BeforeStep();
")
patch_source(engine/menavigator.cpp
    "MENavigator::~MENavigator()
{
"
    "class MEPhysicsNavigator;
void PortForgetMove(MEPhysicsNavigator* p_navigator);
MENavigator::~MENavigator()
{
    PortForgetMove((MEPhysicsNavigator*) this);
")
# A sound can still play when its boat is gone.
patch_source(engine/mecontrol.cpp
    "MEControl::~MEControl()
{
"
    "void PortForgetSounds(const void* p_object);
MEControl::~MEControl()
{
    PortForgetSounds(this);
")
# What depended on the number of pictures a second. Waves come as often as with 60 of them.
patch_source(game/boatcontrol.cpp "#include \"boatcontrol.h\"" "#include \"boatcontrol.h\"
#include \"smooth.h\"")
patch_source(game/boatcontrol.cpp
    "    if (running && m_racing && m_inWater) {
        MEVector3 motor" "    bool splashes = PortIsPictureTime();
    if (splashes && running && m_racing && m_inWater) {
        MEVector3 motor")
patch_source(game/boatcontrol.cpp "    if (Height(bow) < bowWater" "    if (splashes && Height(bow) < bowWater")
patch_source(game/boatcontrol.cpp "    if (Height(stern) < sternWater" "    if (splashes && Height(stern) < sternWater")
# A controller is asked every 3 or 6 steps of the physics, but its timers counted only the time
# of the last picture. The computer's go on as with 60 pictures a second, which is how the
# opponents played then. The player's was to bring a boat that lies on land back after 5 seconds
# and took up to 18: that one is right now.
patch_source(game/racerai.cpp "#include \"aicontroller.h\"" "#include \"aicontroller.h\"
#include \"smooth.h\"")
patch_source(game/racerai.cpp "m_offPathTime += g_game->m_frameTime;" "m_offPathTime += PORT_PICTURE_TIME;")
patch_source(game/racerai.cpp "m_legTime += g_game->m_frameTime;" "m_legTime += PORT_PICTURE_TIME;")
patch_source(game/usepowerupbehaviour.cpp "int frameTime = g_game->m_frameTime;" "int frameTime = 17; // PORT_PICTURE_TIME")
patch_source(game/usercontroller.cpp "m_airTime += g_game->m_frameTime;
        m_airFrames++;" "m_airTime += 60; // 3 steps of the physics
        m_airFrames++;")
patch_source(game/usercontroller.cpp "m_airTime > 5000 && m_airFrames > 125" "m_airTime > 5000")

# The original steps past the end of the list when its last particle dies, and lowers the count
# twice for a new one, so that slow computers got less spray.
patch_source(engine/meparticlesystem.cpp
    "it != m_particles.end(); it++) {
        if (!it->Update(time, m_gravity)) {
            m_particles.erase(it++);
        }"
    "it != m_particles.end();) {
        if (!it->Update(time, m_gravity)) {
            it = m_particles.erase(it);
        }
        else {
            it++;
        }")

# The original sorts the best laps by where they are in memory, so that the best one can be
# thrown away, and leaves out a time that is better by less than a second.
patch_source(game/highscoretable.cpp "SortByAddress(p_track->m_lapTimes" "SortByTime(p_track->m_lapTimes")
patch_source(game/highscoretable.cpp "(int) p->m_lapTimes.back()" "p->m_lapTimes.back()")
patch_source(game/highscoretable.cpp "(int) p->m_raceTimes.back()" "p->m_raceTimes.back()")
patch_source(game/highscoretable.cpp "(int) p_entry->m_time < p_time" "p_entry->m_time < p_time")

# The page has each texture as a file of its own.
patch_source(engine/metextureinfo.cpp
    "    FILE* file = fopen(m_dataPath, \"rb\"); // name guessed
    if (!file) {
        MEDebugPrint(\"TexDB: Unable to open database.\\n\");
        return false;
    }
    if (fseek(file, p_info->m_offset, SEEK_SET) != 0) {
        fclose(file);
        MEDebugPrint(\"TexDB: Unable to seek to %s.\\n\", (const char*) p_info->m_name);
        return false;
    }"
    "    FILE* file = PortOpenTexture(p_info->m_offset);
    if (!file) {
        MEDebugPrint(\"ERROR: TexDB: there is no %s.\\n\", (const char*) p_info->m_name);
        return false;
    }")

# A slow picture is more than one step of a race, and only the last one is drawn.
patch_source(game/gamemodule.cpp
    "    if (!g_3dAPI->BeginScene()) {
        return CHOICE_QUIT;
    }
"
    "    if (static_cast<MEFrameAPI*>(g_3dAPI)->IsSkipping()) {
        g_game->SetPaused(m_paused);
        return m_choice;
    }
    if (!g_3dAPI->BeginScene()) {
        return CHOICE_QUIT;
    }
")
patch_source(game/gamemodule.cpp "#include \"racemodule.h\"" "#include \"racemodule.h\"
#include \"meframe.h\"")

# Files of src/ that build as they are, or that port/src/ has its own version of.
game_sources(GAME_SOURCES
    engine/assets/meiffid.cpp
    engine/audio/meaudio.cpp
    engine/audio/meaudioconfig.cpp
    engine/audio/menullaudio.cpp
    engine/currentworld.cpp
    engine/genesis.cpp
    engine/iffids/ids_00464ef0.cpp
    engine/iffids/ids_0046b210.cpp
    engine/iffids/ids_0046e5c0.cpp
    engine/iffids/ids_00473420.cpp
    engine/iffids/ids_00474ba0.cpp
    engine/iffids/ids_00477f10.cpp
    engine/iffids/ids_0047c510.cpp
    engine/iffids/ids_0047ec40.cpp
    engine/iffids/ids_004816c0.cpp
    engine/iffids/ids_00482d40.cpp
    engine/iffids/ids_00484a90.cpp
    engine/iffids/ids_00488990.cpp
    engine/iffids/ids_0048e740.cpp
    engine/iffids/ids_00492d70.cpp
    engine/iffids/ids_00495200.cpp
    engine/iffids/ids_00497170.cpp
    engine/iffids/ids_004a8be0.cpp
    engine/iffids/ids_004acbe0.cpp
    engine/me3dapi.cpp
    engine/me3dstack.cpp
    engine/me3dswapi.cpp
    engine/meambientlightcontrol.cpp
    engine/mebackground.cpp
    engine/meboundingbox.cpp
    engine/mecameracontrol.cpp
    engine/mecameratarget.cpp
    engine/mecolor.cpp
    engine/mecontainercontrol.cpp
    engine/mecontrol.cpp
    engine/mecpu.cpp
    engine/med3denum.cpp
    engine/medefvertexbuffer.cpp
    engine/medirectionallight.cpp
    engine/medisplayconfig.cpp
    engine/meface.cpp
    engine/mefacebuilder.cpp
    engine/mefile.cpp
    engine/megravityactuator.cpp
    engine/meimage.cpp
    engine/meinputdevice.cpp
    engine/meinputsystem.cpp
    engine/mejoystick.cpp
    engine/mekeyboard.cpp
    engine/melensflarecontrol.cpp
    engine/melight.cpp
    engine/melightcontrol.cpp
    engine/meline.cpp
    engine/melines.cpp
    engine/mematerial.cpp
    engine/memath.cpp
    engine/memodel.cpp
    engine/memodelcontrol.cpp
    engine/memodelfile.cpp
    engine/memodellist.cpp
    engine/memodelloader.cpp
    engine/memodelpart.cpp
    engine/memouse.cpp
    engine/memtransform.cpp
    engine/menavigator.cpp
    engine/meparticlesystem.cpp
    engine/mephysicscollision.cpp
    engine/mephysicsnavigator.cpp
    engine/mepivotfocuscam.cpp
    engine/meplane.cpp
    engine/meplanelist.cpp
    engine/mepointlightcontrol.cpp
    engine/mepolygon.cpp
    engine/mequaternion.cpp
    engine/mereferencable.cpp
    engine/mescriptreader.cpp
    engine/meskyboxcontrol.cpp
    engine/mesphere.cpp
    engine/mesplinenavigator.cpp
    engine/mespringactuator.cpp
    engine/mesprites.cpp
    engine/mestrafingcamera.cpp
    engine/metextcontrol.cpp
    engine/metexture.cpp
    engine/metextureinfo.cpp
    engine/metexturelist.cpp
    engine/metransformaxes.cpp
    engine/meutil.cpp
    engine/mevector2.cpp
    engine/mevector3.cpp
    engine/mevertexindexbuffer.cpp
    engine/meworld.cpp
    engine/unknown_004a89e0.cpp
    game/3dmenucontrol.cpp
    game/aipathids.cpp
    game/ambientsoundcontrol.cpp
    game/antibackflipbehaviour.cpp
    game/appentry.cpp
    game/avoidboatsbehaviour.cpp
    game/awardmodule.cpp
    game/behaviour.cpp
    game/behaviourset.cpp
    game/boatcamera.cpp
    game/boatcontrol.cpp
    game/bridgebounds.cpp
    game/canalbounds.cpp
    game/championshipmenu.cpp
    game/championshipracemodule.cpp
    game/charactermenu.cpp
    game/chasecamera.cpp
    game/collisionavoidancebehaviour.cpp
    game/controller.cpp
    game/controlsmenu.cpp
    game/creditsmodule.cpp
    game/demomodule.cpp
    game/difficultymenu.cpp
    game/directorcamera.cpp
    game/editcontrol.cpp
    game/finewater.cpp
    game/fixedcamera.cpp
    game/floatingcontrol.cpp
    game/game.cpp
    game/gameconfig.cpp
    game/gameinfo.cpp
    game/gameinfoparams.cpp
    game/gameinfoparamsopen.cpp
    game/gamemodule.cpp
    game/gamestrings.cpp
    game/grachtenapp.cpp
    game/helicamera.cpp
    game/helptextcontrol.cpp
    game/highscoremodule.cpp
    game/highscoretable.cpp
    game/iffids.cpp
    game/iffids/ids_0040ccd0.cpp
    game/iffids/ids_0040db40.cpp
    game/iffids/ids_00413480.cpp
    game/iffids/ids_00423250.cpp
    game/iffids/ids_004302d0.cpp
    game/iffids/ids_0043adc0.cpp
    game/iffids/ids_0043fbc0.cpp
    game/iffids/ids_00441490.cpp
    game/iffids/ids_00449150.cpp
    game/iffids/ids_0044d8b0.cpp
    game/iffids/ids_00452f30.cpp
    game/iffids/ids_00458120.cpp
    game/iffids/ids_0045f8d0.cpp
    game/iffids4.cpp
    game/ingameinfocontrol.cpp
    game/ingameinfocontrol_draw.cpp
    game/ingameinfocontrol_setupinfo3.cpp
    game/itemlistsource.cpp
    game/itemsource.cpp
    game/jumppickup.cpp
    game/keydef.cpp
    game/level.cpp
    game/loadbridgebounds.cpp
    game/machobehaviour.cpp
    game/mainmenu.cpp
    game/meiffid.cpp
    game/menuitems.cpp
    game/menumodule.cpp
    game/minecontrol.cpp
    game/minepickup.cpp
    game/missilecontrol.cpp
    game/missilepickup.cpp
    game/missiletrail.cpp
    game/module.cpp
    game/moviemodule.cpp
    game/modulemusic.cpp
    game/music.cpp
    game/newprofilemenu.cpp
    game/objectlist.cpp
    game/optionsmenu.cpp
    game/path.cpp
    game/pathfollowingbehaviour.cpp
    game/pedaltothemetalbehaviour.cpp
    game/pickup.cpp
    game/pickupbase.cpp
    game/pickupcontrol.cpp
    game/profilemenu.cpp
    game/raceinput.cpp
    game/racemodule.cpp
    game/racerai.cpp
    game/ripplingtextcontrol.cpp
    game/sector.cpp
    game/shuttercontrol.cpp
    game/simplemenu.cpp
    game/sound.cpp
    game/soundvolumemenu.cpp
    game/speedlimitbehaviour.cpp
    game/staticcreditsmodule.cpp
    game/stayonpathbehaviour.cpp
    game/sweptcollision.cpp
    game/textboxcontrol.cpp
    game/torpedocontrol.cpp
    game/torpedopickup.cpp
    game/trackmenu.cpp
    game/unknown_00464eb0.cpp
    game/unknowns.cpp
    game/uprighttransform.cpp
    game/usepowerupbehaviour.cpp
    game/usercontroller.cpp
    game/waterarea.cpp
    game/watercontrol.cpp
    game/waterphysics.cpp
    stubs/winmain.cpp
)

# These have no game code in them, so they are built without compat/vc6.h, which the standard
# headers can't be read after.
add_library(files STATIC platform/files.cpp platform/host.cpp)
target_include_directories(files PUBLIC platform)
# And the videos, with the decoder.
add_library(movie STATIC platform/movie.cpp third_party/pl_mpeg/pl_mpeg.c)
target_include_directories(movie PUBLIC platform PRIVATE third_party/pl_mpeg)

add_library(game STATIC ${GAME_SOURCES}
    compare/racelog.cpp
    compat/cfile.cpp
    compat/cstring.cpp
    compat/linux/windows.cpp
    host/input.cpp
    platform/clock.cpp
    platform/meframe.cpp
    platform/mewebgl.cpp
    platform/settings.cpp
    platform/webaudio.cpp
    platform/smooth.cpp
    platform/widescreen.cpp
)
set(SPECIALIZE "-include;${CMAKE_CURRENT_SOURCE_DIR}/compat/specialize.h")
set_source_files_properties(
    ${GAME_TREE}/game/textboxcontrol.cpp
    ${GAME_TREE}/game/loadbridgebounds.cpp
    ${GAME_TREE}/game/iffids/ids_0043adc0.cpp
    PROPERTIES COMPILE_OPTIONS "${SPECIALIZE}")
target_include_directories(game PUBLIC ${GAME_TREE} ${CMAKE_CURRENT_SOURCE_DIR} compat compat/linux platform host)
# The original reads one type as another in many places, and now and then
# asks whether "this" is NULL.
target_compile_options(game PUBLIC -fno-strict-aliasing -fno-delete-null-pointer-checks
    "$<$<COMPILE_LANGUAGE:CXX>:SHELL:-include \"${CMAKE_CURRENT_SOURCE_DIR}/compat/vc6.h\">"
    -Wno-unknown-pragmas -Wno-unused-result)
target_link_libraries(game PUBLIC files movie)

# The page starts it, once the files are there: source/engine/engine.js.
add_executable(grachtenracer host/exports.cpp)
target_link_libraries(grachtenracer PRIVATE game)
target_link_options(grachtenracer PRIVATE -sMIN_WEBGL_VERSION=2 -sMAX_WEBGL_VERSION=2 -sALLOW_MEMORY_GROWTH
    -sINITIAL_MEMORY=64MB -sSTACK_SIZE=1MB -sEXIT_RUNTIME=0 -sFORCE_FILESYSTEM -sMODULARIZE -sEXPORT_ES6
    -sEXPORT_NAME=createEngine -sENVIRONMENT=web
    "-sEXPORTED_FUNCTIONS=_main,_malloc,_free"
    "-sEXPORTED_RUNTIME_METHODS=FS,UTF8ToString,HEAPU8,HEAPF32")
option(FAULTY "Match boats wrongly, to prove tools/check-flicker.mjs" OFF)
if(FAULTY)
    add_compile_definitions(PORT_FAULTY_MATCH)
    set_source_files_properties(platform/smooth.cpp PROPERTIES COMPILE_DEFINITIONS PORT_FAULTY_MATCH)
endif()
option(NAMES "Keep the names of the functions, for errors" OFF)
if(NAMES)
    target_link_options(grachtenracer PRIVATE --profiling-funcs)
endif()
set_target_properties(grachtenracer PROPERTIES RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/site)
