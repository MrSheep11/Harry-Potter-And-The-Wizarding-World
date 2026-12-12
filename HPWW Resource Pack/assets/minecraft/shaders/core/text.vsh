#version 330
#extension GL_ARB_separate_shader_objects : require

#ifdef AFFECTED_BY_FOG_AND_LIGHT
#include <minecraft:fog.glsl>
#include <minecraft:sample_lightmap.glsl>
#endif

#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>

layout(location = 0) in vec3 Position;
layout(location = 1) in vec4 Color;
layout(location = 2) in vec2 UV0;
#ifdef AFFECTED_BY_FOG_AND_LIGHT
layout(location = 3) in ivec2 UV2;
#endif

#ifdef AFFECTED_BY_FOG_AND_LIGHT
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
#ifndef AFFECTED_BY_FOG_AND_LIGHT
    HpwwGuiSlot hpwwSlot = hpwwGuiDecodeSlot(Color);
    if (abs(ProjMat[3][3] - 1.0) < 0.001 && hpwwSlot.enabled) {
        hpwwViewPosition = hpwwGuiPositionForSlot(hpwwViewPosition, hpwwSlot, hpwwGuiLocalOffset);
        hpwwGuiMarker = 1.0;
    }
#endif
    gl_Position = ProjMat * hpwwViewPosition;

#ifdef AFFECTED_BY_FOG_AND_LIGHT
    sphericalVertexDistance = fog_spherical_distance(Position);
    cylindricalVertexDistance = fog_cylindrical_distance(Position);
    vertexColor = Color * sample_lightmap(Sampler2, UV2);
#else
    vertexColor = Color;
#endif
    texCoord0 = UV0;
}
