#version 330
#extension GL_ARB_separate_shader_objects : require

#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
#include <minecraft:fog.glsl>
#include <minecraft:sample_lightmap.glsl>
#endif

#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>

layout(location = 0) in vec3 Position;
layout(location = 1) in vec4 Color;
layout(location = 2) in vec2 UV0;
#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
layout(location = 3) in ivec2 UV2;
#endif

#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
uniform sampler2D Sampler2;
layout(location = 0) out float sphericalVertexDistance;
layout(location = 1) out float cylindricalVertexDistance;
#endif

layout(location = 2) out vec4 vertexColor;
layout(location = 3) out vec2 texCoord0;

#include <minecraft:globals.glsl>
#define HPWW_VERTEX_INDEX gl_VertexIndex
#include <hpww:gui_position.glsl>

layout(location = 4) flat out float hpwwGuiMarker;
layout(location = 5) out vec2 hpwwGuiLocalOffset;

void main() {
    vec4 hpwwViewPosition = ModelViewMat * vec4(Position, 1.0);
    hpwwGuiMarker = 0.0;
    hpwwGuiLocalOffset = vec2(0.0);
#ifdef IS_GUI
    HpwwGuiSlot hpwwSlot = hpwwGuiDecodeSlot(Color);
    if (hpwwSlot.enabled) {
        hpwwViewPosition = hpwwGuiPositionForSlot(hpwwViewPosition, hpwwSlot, hpwwGuiLocalOffset);
        hpwwGuiMarker = 1.0;
    }
#endif
    gl_Position = ProjMat * hpwwViewPosition;

#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
    sphericalVertexDistance = fog_spherical_distance(Position);
    cylindricalVertexDistance = fog_cylindrical_distance(Position);
    vertexColor = Color * sample_lightmap(Sampler2, UV2);
#else
    vertexColor = Color;
#endif
    texCoord0 = UV0;
}
