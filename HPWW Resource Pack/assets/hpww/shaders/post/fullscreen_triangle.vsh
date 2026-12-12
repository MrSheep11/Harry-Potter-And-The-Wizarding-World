#version 330
#extension GL_ARB_separate_shader_objects : require

#include <hpww:text_pipeline_version.glsl>

layout(location = 0) out vec2 texCoord;

void main() {
    vec2 uv = vec2((gl_VertexIndex << 1) & 2, gl_VertexIndex & 2);
    #if HPWW_TEXT_LEGACY_PIPELINE || defined(RENDERPEARL_DEPTH_IS_ZERO_TO_ONE)
    const float depth = 0.0;
    #else
    const float depth = -1.0;
    #endif
    gl_Position = vec4(uv * 2.0 - 1.0, depth, 1.0);
    texCoord = uv;
}
