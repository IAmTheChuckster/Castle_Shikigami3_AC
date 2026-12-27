#!/bin/sh
# Build the proxy d3d8.dll (32-bit) with MinGW-w64. Run from WSL or any Linux with
# i686-w64-mingw32-gcc installed:  sh shim_src/build.sh
# Output: work/build/d3d8.dll (git-ignored) -> copy next to game.exe
set -e
here=$(cd "$(dirname "$0")" && pwd)
out="$here/../work/build"
mkdir -p "$out"
i686-w64-mingw32-gcc -O2 -Wall -Wextra -shared -static-libgcc \
    -o "$out/d3d8.dll" "$here/shim.c" "$here/d3d8.def" \
    -Wl,--enable-stdcall-fixup -lwinmm -lole32 -ldxguid -lgdi32
echo "built $out/d3d8.dll"
