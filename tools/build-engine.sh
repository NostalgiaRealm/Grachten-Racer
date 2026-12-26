#!/usr/bin/env bash
# Builds the game program for one edition: tools/build-engine.sh [grachtenracer|thamesracer|kameleon]
# The result is build/engine/<edition>/site/grachtenracer.{js,wasm}
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
edition="${1:-grachtenracer}"
if ! command -v emcmake >/dev/null; then
    # shellcheck disable=SC1091
    source "$root/toolchain/emsdk/emsdk_env.sh" >/dev/null 2>&1
fi
out="$root/build/engine/$edition${FAULTY:+-faulty}${MEMORY_CHECK:+-memory}"
emcmake cmake -S "$root/port" -B "$out" -G Ninja -DCMAKE_BUILD_TYPE="${BUILD_TYPE:-Release}" -DEDITION="$edition" -DNAMES="${NAMES:-OFF}" -DFAULTY="${FAULTY:-OFF}" -DMEMORY_CHECK="${MEMORY_CHECK:-OFF}" >"$root/build/cmake-$edition.log" 2>&1 \
    || { tail -30 "$root/build/cmake-$edition.log"; exit 1; }
cmake --build "$out" -j "${JOBS:-8}" -- -k 0 --quiet
