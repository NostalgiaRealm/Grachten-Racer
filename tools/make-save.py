#!/usr/bin/env python3
"""Write Grachten Racer save files (profile.iff, highscore.iff, GrachtenRacer.cfg).

  python3 -I tools/make-save.py PRESET OUTPUT_FOLDER [--name NAME] [--won N]
        [--difficulty 0|1|2] [--no-rotate] [--no-help] [--joystick] [--seen]

Presets
  new       the values the game itself writes for a first start (SpeedyHenk, nothing won)
  complete  one player who won all four championships, ten times on every list
  full      complete, with 16 players and 15-character names (the longest the game accepts)
  cfg       only the settings file
--won N opens the save of a player who won the first N championships (0 to 4).
--seen marks every help text as shown, so nothing pops up in the menus and races.

The game also reads the binary IFF variant. It writes this text variant itself:
  SaveProfiles 0x00409fa0, WriteProfileEntry 0x0040d920, WriteHighScores 0x0040c3e0,
  WriteTrackHighScores 0x0040c8e0, CGameConfig::Save 0x00462020.
Text is Windows-1252. Put the files next to GrachtenRacer.exe. File names ignore case.
"""
import argparse
import os

CHAMPIONSHIPS = ["Amsterdam", "Mokum", "Veneti\xeb", "Veneti\xeb Finale"]
TRACKS = ["Amstel", "Centraal Station", "Gouden Bocht", "Waterlooplein",
          "Rijksmuseum", "Jordaan", "Brouwersgracht", "Wallen",
          "Fondaco dei Turchi", "San Polo", "Ponte di Rialto", "Ca' d'Oro",
          "Ponte dell'Accademia", "San Stefano", "Santa Maria", "San Marco"]
HIDDEN = ["Press to detonate", "Through your thick skull"]
# Names under which the modules note that their help text was shown.
HELP = ["MainMenu", "PickUp"]
LONGEST = 15   # CGrachtenApp::SelectProfile cuts names to 15 characters
PROFILES = 16  # CProfileMenu shows at most 16


def quoted(text):
    return '"%s" ' % text


def leaf(tag, values, depth):
    pad = "\t" * depth
    lines = "".join("%s\t%s\r\n" % (pad, value) for value in values)
    return "%s%s {\r\n%s%s}\r\n" % (pad, tag, lines, pad)


def group(tag, body, depth):
    pad = "\t" * depth
    return "%sFORM %s {\r\n%s\r\n%s}\r\n" % (pad, tag, body, pad)


def profile(name, won=0, difficulty=1, joystick=0, rotate=1, extra_help=1, seen=("MainMenu",)):
    body = leaf("NAME", [quoted(name[:LONGEST])], 2)
    body += leaf("CHAM", [quoted(CHAMPIONSHIPS[won - 1] if won else "")], 2)
    body += leaf("DIFF", ["%d " % difficulty], 2) + leaf("UJOY", ["%d " % joystick], 2)
    body += leaf("MAPR", ["%d " % rotate], 2) + leaf("EHLP", ["%d " % extra_help], 2)
    body += leaf("HELP", [quoted(s) for s in seen], 2)
    return group("PLYR", body, 1)


def high_scores(names, tracks, count=10):
    """Lap times from 0:41.07 up and race times from 2:08.19 up, one player per row."""
    body = ""
    for number, track in enumerate(tracks):
        lists = ""
        for tag, start, step in (("LABE", 41.07, 1.13), ("TOBE", 128.19, 3.37)):
            rows = "".join(leaf("BTIM", [quoted(names[row % len(names)]),
                                         "%.6g " % (start + number * 2 + row * step)], 3)
                           for row in range(count))
            lists += group(tag, rows, 2)
        body += group("TRHI", leaf("NAME", [quoted(track)], 2) + lists, 1)
    return group("HIGH", body, 0)


def config(selected=0, music=1.0, effects=1.0, api=0, detail=(2, 2, 2, 2, 1), skip_videos=0):
    text = '3DST {\r\n\t%d 640 480 16 0 "00000000-0000-0000-0000-000000000000" "opengl32.dll" 0 0 \r\n}\r\n' % api
    text += "AUST {\r\n\t1 12 %g %g \r\n}\r\n" % (music, effects)
    return text + "PROP {\r\n\t%d %d %d %d %d %d %d 0 \r\n}\r\n" % ((selected,) + tuple(detail) + (skip_videos,))


def build(preset, name=None, won=None, **options):
    files = {"GrachtenRacer.cfg": config()}
    if preset == "cfg":
        return {k: v.encode("cp1252") for k, v in files.items()}
    player = name or ("SpeedyHenk" if preset != "full" else "WWWWWWWWWWWWWWW")
    if won is None:
        won = 0 if preset == "new" else 4
    entries = [profile(player, won, **options)]
    if preset == "full":
        for n in range(2, PROFILES + 1):
            entries.append(profile(("Speler %02d Mmmmmm" % n)[:LONGEST], n % 5, **options))
    files["profile.iff"] = group("LIST", "".join(entries), 0)
    if preset in ("complete", "full"):
        names = [player] if preset == "complete" else ["WWWWWWWWWWWWWWW", "Mmmmmmmmmmmmmmm"]
        files["highscore.iff"] = high_scores(names, TRACKS + HIDDEN)
    return {k: v.encode("cp1252") for k, v in files.items()}


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("preset", choices=["new", "complete", "full", "cfg"])
    parser.add_argument("folder")
    parser.add_argument("--name")
    parser.add_argument("--won", type=int, choices=range(5))
    parser.add_argument("--difficulty", type=int, choices=range(3), default=1)
    parser.add_argument("--no-rotate", action="store_true")
    parser.add_argument("--no-help", action="store_true")
    parser.add_argument("--joystick", action="store_true")
    parser.add_argument("--seen", action="store_true")
    a = parser.parse_args()
    os.makedirs(a.folder, exist_ok=True)
    options = dict(difficulty=a.difficulty, rotate=int(not a.no_rotate), extra_help=int(not a.no_help),
                   joystick=int(a.joystick), seen=HELP if a.seen else ("MainMenu",))
    for name, data in build(a.preset, a.name, a.won, **options).items():
        with open(os.path.join(a.folder, name), "wb") as out:
            out.write(data)
        print(os.path.join(a.folder, name), len(data))


if __name__ == "__main__":
    main()
