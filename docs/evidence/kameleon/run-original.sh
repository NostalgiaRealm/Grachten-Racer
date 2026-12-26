#!/bin/bash
# Runs the original De Schippers van de Kameleon silently in Wine on its own 640x480 display.
# Usage on the Fedora host, or through distrobox-host-exec:
#   /home/rick/Documents/Work/Ports/references/quiet-audio/quiet-audio bash run-original.sh INSTALLED_GAME DISC_FOLDER NEW_WORK_FOLDER [DISPLAY] [SECONDS]
# DISC_FOLDER is the content of the CD. The game does not ask for it; it is there as drive R: all the same.
# INSTALLED_GAME is the installed folder with DeSchippersVanDeKameleon.exe. NEW_WORK_FOLDER must not exist.
# Control and photograph it from another shell: DISPLAY=:97 xdotool ... and DISPLAY=:97 import -window root shot.png
set -eu
game=$(realpath "$1"); disc=$(realpath "$2"); work=$3; screen=${4:-97}; seconds=${5:-300}
[ -e "$work" ] && { echo "Choose a new work folder"; exit 1; }
mkdir -p "$work"; work=$(realpath "$work")
export WINEPREFIX="$work/prefix" WINEDEBUG=-all WINEDLLOVERRIDES="mscoree,mshtml=;winemenubuilder.exe=d"
Xvfb ":$screen" -screen 0 640x480x24 >/dev/null 2>&1 & xvfb=$!
trap 'wineserver -k || true; kill $xvfb || true' EXIT
export DISPLAY=":$screen"; unset WAYLAND_DISPLAY; sleep 1
wineboot -i >/dev/null 2>&1
wine reg add "HKLM\\Software\\Wine\\Drives" /v r: /d cdrom /f >/dev/null 2>&1; wineserver -w
ln -s "$disc" "$WINEPREFIX/dosdevices/r:"
cp -r "$game" "$WINEPREFIX/drive_c/GR"; chmod -R u+w "$WINEPREFIX/drive_c/GR"
cd "$WINEPREFIX/drive_c/GR"; wine DeSchippersVanDeKameleon.exe >"$work/wine.log" 2>&1 &
sleep "$seconds"
