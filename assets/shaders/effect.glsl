// Shader source from https://docs.flutter.dev/ui/design/graphics/fragment-shaders

#version 460 core
#include <flutter/runtime_effect.glsl>

out vec4 fragColor;

// These uniforms are automatically set by the engine.
uniform vec2 u_size;
uniform sampler2D u_texture;

void main() {
    vec2 uv = FlutterFragCoord().xy / u_size;
    #ifdef IMPELLER_TARGET_OPENGLES
  // When sampling from u_texture on OpenGLES the y-coordinates will be flipped.
    uv.y = 1.0 - uv.y;
    #endif
  vec4 color = texture(u_texture, uv);
    float gray = dot(color.rgb, vec3(0.299, 0.587, 0.114));
    fragColor = vec4(vec3(gray), color.a);
}