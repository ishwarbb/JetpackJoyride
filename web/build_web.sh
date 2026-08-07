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

# WebGL2 speaks OpenGL ES 3.0 / GLSL ES 3.00, but these shaders are authored for
# desktop GLSL 3.30. Transform throwaway copies (the committed shaders stay as-is
# for the native build): swap the #version directive and add the float-precision
# qualifier that ES fragment shaders require. The rest is already ES-compatible.
TMP_SHADERS="build_web_tmp/shaders"
rm -rf "build_web_tmp"
mkdir -p "$TMP_SHADERS"
for shader in shaders/*; do
  sed 's/^#version 330 core$/#version 300 es\nprecision highp float;\nprecision highp int;/' \
    "$shader" > "$TMP_SHADERS/$(basename "$shader")"
done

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
  --preload-file "$TMP_SHADERS"@/shaders \
  --preload-file textures \
  --preload-file fonts \
  --preload-file levels \
  --shell-file web/shell.html \
  -o "$OUT_DIR/index.html"

echo "Built $OUT_DIR/index.html"
