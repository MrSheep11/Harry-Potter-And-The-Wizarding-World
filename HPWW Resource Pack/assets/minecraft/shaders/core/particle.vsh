#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:fog.glsl>
#include <minecraft:globals.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>
#include <minecraft:sample_lightmap.glsl>

layout(location = 0) in vec3 Position;
layout(location = 1) in vec2 UV0;
layout(location = 2) in vec4 Color;
layout(location = 3) in ivec2 UV2;

#ifndef OIT_ALPHA_ONLY
uniform sampler2D Sampler2;
#endif

layout(location = 0) out float sphericalVertexDistance;
layout(location = 1) out float cylindricalVertexDistance;
layout(location = 2) out vec2 texCoord0;
layout(location = 3) out vec4 vertexColor;
layout(location = 4) out vec4 hpwwParticleColor;

layout(location = 5) out vec3 aimEye;
layout(location = 6) flat out float aimKind;
void main() {
    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);

    sphericalVertexDistance = fog_spherical_distance(Position);
    cylindricalVertexDistance = fog_cylindrical_distance(Position);
    texCoord0 = UV0;
    hpwwParticleColor = Color;
#ifndef OIT_ALPHA_ONLY
    vertexColor = Color * sample_lightmap(Sampler2, UV2);
#else
    vertexColor = Color;
#endif

    aimEye = vec3(0.0);
    aimKind = 0.0;
#ifndef OIT
    // Trail colours receive independent 0.875..1.125 multipliers on the client.
    vec3 c = floor(Color.rgb * 255.0 + 0.5);
    if (UV2.x == 240 && UV2.y == 240 && ProjMat[2][3] != 0.0) {
        if (all(greaterThanEqual(c, vec3(11,35,203))) && all(lessThanEqual(c, vec3(15,47,255)))) aimKind = 1.0;
        if (all(greaterThanEqual(c, vec3(196,97,11))) && all(lessThanEqual(c, vec3(254,127,15)))) aimKind = 2.0;
        if (all(greaterThanEqual(c, vec3(35,203,11))) && all(lessThanEqual(c, vec3(47,255,15)))) aimKind = 3.0;
    }
    if (aimKind > 0.0) {
        aimEye = (ModelViewMat * vec4(Position, 1.0)).xyz;
        int corner = gl_VertexIndex & 3;
        vec2 pixel = vec2(corner < 2 ? 6.0 : 2.0, corner == 1 || corner == 2 ? 4.0 : 2.0);
        gl_Position = vec4(pixel / ScreenSize * 2.0 - 1.0, 1.0, 1.0);
    }
#endif
}
