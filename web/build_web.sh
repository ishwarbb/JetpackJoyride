#!/usr/bin/env bash
#
# Build the WebAssembly / WebGL2 version of Jetpack Joyride with Emscripten.
#
# Requires the emsdk toolchain to be installed and activated (emcc on PATH).
# Run from the repository root:
#
#     bash web/build_web.sh
#
# Output: build_web/index.{html,js,wasm,data} — a self-contained static bundle
# ready to serve over HTTP (e.g. `python -m http.server -d build_web`) or to
# publish with GitHub Pages. The native CMake build is not touched.

set -euo pipefail

OUT_DIR="build_web"
mkdir -p "$OUT_DIR"

emcc \
  src/*.cpp \
  -std=c++11 \
  -O2 \
  -I include \
  -I web/include \
  -I libraries/glm \
  -sUSE_GLFW=3 \
  -sUSE_FREETYPE=1 \
  -sMIN_WEBGL_VERSION=2 \
  -sMAX_WEBGL_VERSION=2 \
  -sFULL_ES3=1 \
  -sALLOW_MEMORY_GROWTH=1 \
  --preload-file shaders \
  --preload-file textures \
  --preload-file fonts \
  --preload-file levels \
  --shell-file web/shell.html \
  -o "$OUT_DIR/index.html"

echo "Built $OUT_DIR/index.html"
