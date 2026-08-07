// Web (Emscripten / WebGL2) compatibility shim for <glad/glad.h>.
//
// The native desktop build resolves this include to the real GLAD loader in
// libraries/glad. For the Emscripten build we put this directory on the include
// path instead, mapping the same include onto OpenGL ES 3.0 (WebGL2), which the
// browser provides directly — so no function-pointer loader is needed.
#pragma once

#include <GLES3/gl3.h>

// The shader compiler references GL_GEOMETRY_SHADER inside a branch that is never
// taken at runtime (no geometry shaders are ever loaded). Geometry shaders don't
// exist in WebGL2, so define the token purely so the code compiles.
#ifndef GL_GEOMETRY_SHADER
#define GL_GEOMETRY_SHADER 0x8DD9
#endif
