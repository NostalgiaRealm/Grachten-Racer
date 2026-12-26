#!/usr/bin/env python3
"""Makes the port's own file of the Thames Racer edition again, from the port's file for the
Dutch program: python3 port/editions/thamesracer/update.py. Every text it looks for has to be
there once, so it stops when a change needs a look. Don't edit the result."""
from pathlib import Path

HERE = Path(__file__).resolve().parent
PORT = HERE.parent.parent / "src"
THAMES = HERE.parent.parent.parent / "original-game-decompiled/thamesracer/src"
FILE = "game/grachtenapp.cpp"


def part(text, start, end):
    first = text.index(start)
    return text[first:text.index(end, first) + len(end)]


original = (THAMES / FILE).read_text(encoding="latin1")
read_language = part(original, "// The language that the installer wrote.", "\n}\n")
texts = part(original, "    switch (m_language) {\n    case LANGUAGE_DUTCH:\n        break;", "\n    }\n")
film = part(original, "            CString language; // name guessed\n", 'CString("/Intro.mpg"));\n')
film = "\n".join(line[4:] if line.startswith("    ") else line for line in film.split("\n"))
# The disc has the English film in a folder of another name, so the original never shows it.
film = film.replace('language = "EN";', 'language = "UK"; // EN in the original, where the disc has UK')
film = film.replace("switch (m_language)", "switch (theApp.m_language)")
film = film.replace("CModule* module = new CMovieModule(", "return new CMovieModule(")
film = "{\n" + film + "    }\n"

edits = [
    ("// The settings, the high scores and the profiles, in the original's three files.\n",
     read_language + "\n// The language, and the settings, the high scores and the profiles, in the original's three files.\n"),
    ("BOOL CGrachtenApp::InitInstance()\n{\n", "BOOL CGrachtenApp::InitInstance()\n{\n    ReadLanguage();\n" + texts),
    ("m_active(true), m_freeMemory(0), m_menuMusic(NULL)", "m_active(true), m_freeMemory(0), m_language(LANGUAGE_DUTCH), m_menuMusic(NULL)"),
    ("    case SCREEN_INTRO_MOVIE:\n        return new CMovieModule(\"Media/Movies/Intro.mpg\");\n",
     "    case SCREEN_INTRO_MOVIE: " + film),
]
text = (PORT / FILE).read_text(encoding="latin1")
for old, new in edits:
    if text.count(old) != 1:
        raise SystemExit(f"{FILE}: {text.count(old)} times: {old!r}")
    text = text.replace(old, new)
text = "// Made by port/editions/thamesracer/update.py.\n// The port's grachtenapp.cpp with the languages of Thames Racer.\n\n" + text
target = HERE / FILE
target.parent.mkdir(parents=True, exist_ok=True)
if not target.exists() or target.read_text(encoding="latin1") != text:
    target.write_text(text, encoding="latin1")
    print("changed", target)
