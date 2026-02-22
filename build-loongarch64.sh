#!/usr/bin/env bash

cd "$(dirname "${BASH_SOURCE[0]}")"

# sudo apt install awscli cmake ninja-build libxrandr-dev libxinerama-dev libxcursor-dev libxi-dev libxext-dev libxkbcommon-dev libwayland-dev

cmake -B build \
    -G Ninja \
    -DGLFW_BUILD_WAYLAND=ON \
    -DCMAKE_C_FLAGS:STRING="-U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0" \
    -DGLFW_LIBRARY_TYPE=SHARED -DGLFW_BUILD_EXAMPLES=OFF -DGLFW_BUILD_TESTS=OFF -DGLFW_BUILD_DOCS=OFF -DCMAKE_BUILD_TYPE=Release

cmake --build build --parallel
strip ./build/src/libglfw.so

# Copy result to output directory
LWJGL_OUTPUT_DIR="${LWJGL_OUTPUT_DIR:-/tmp/lwjgl3-build/output}"

mkdir -p "$LWJGL_OUTPUT_DIR"
cp ./build/src/libglfw.so "$LWJGL_OUTPUT_DIR/libglfw.so"
