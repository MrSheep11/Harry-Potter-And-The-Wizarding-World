#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:oit.glsl>
#include <chroma:shadow_config.glsl>
#include <hpww:dust_glow.glsl>

uniform sampler2D Sampler0;

layout(location = 0) in float sphericalVertexDistance;
layout(location = 1) in float cylindricalVertexDistance;
layout(location = 2) in vec2 texCoord0;
layout(location = 3) in vec4 vertexColor;
layout(location = 4) in vec4 hpwwParticleColor;

#ifndef OIT_ALPHA_ONLY
layout(location = 0) out vec4 fragColor;
#endif

vec4 calculateFinalColor(vec4 color) {
    color = apply_fog(color, sphericalVertexDistance, cylindricalVertexDistance, FogEnvironmentalStart, FogEnvironmentalEnd, FogRenderDistanceStart, FogRenderDistanceEnd, FogColor);

    #ifdef OIT_ACCUMULATE
    color = sampleColorForAccumulation(color);
    #endif

    return color;
}

#include <minecraft:projection.glsl>
#include <hpww:aim.glsl>
layout(location = 5) in vec3 aimEye;
layout(location = 6) flat in float aimKind;

vec3 aimEncode(float value) {
    float v = clamp(value, 0.0, 1.0) * 255.0;
    return vec3(floor(v) / 255.0, fract(v), 0.0);
}

void main() {
#ifndef OIT
    if (aimKind > 0.0) {
        vec3 eye = aimEye + dFdx(aimEye) * (4.0 - gl_FragCoord.x) / dFdx(gl_FragCoord.x)
                          + dFdy(aimEye) * (3.0 - gl_FragCoord.y) / dFdy(gl_FragCoord.y);
        ivec2 q = ivec2(gl_FragCoord.xy) - ivec2(2);
        int i = q.x + 4 * q.y;
        vec3 payload = vec3(0.0);
        if (i == 0) payload = vec3(0.25, 0.75, aimKind / 3.0);
        else if (i <= 3) payload = aimEncode(eye[i-1] / 64.0 + 0.5);
        else if (i == 4) payload = aimEncode(0.0625 / ProjMat[0][0] + 0.5);
        else if (i == 5) payload = aimEncode(0.125 / ProjMat[1][1] + 0.5);
        else if (i == 6) payload = normalize(ModelViewMat[1].xyz) * 0.5 + 0.5;
        else payload = vec3(0.75, 0.25, 0.5);
        fragColor = vec4(payload, AIM_PACKET);
        return;
    }
#endif
    vec4 sprite = texture(Sampler0, texCoord0);
    bool dust = hpwwIsDustSprite(sprite.rgb);
    vec4 tint = vertexColor;
    if (dust) {
        sprite.rgb = vec3(1.0);
#if HPWW_DUST_FULLBRIGHT
        tint = vec4(hpwwParticleColor.rgb * HPWW_DUST_EMISSION_GAIN, hpwwParticleColor.a);
#endif
    }
    vec4 color = sprite * tint * ColorModulator;
    if (color.a < 0.1) {
        discard;
    }
    #ifdef OIT_ALPHA_ONLY
    executeAlphaOnlyPhase(gl_FragCoord.z, color.a);

    #if !CHROMA_STATIC_WORLD && CHROMA_PARTICLE_DEPTH_MASK && defined(OIT_DEPTH_BOUNDS)
    // Only the final OIT composite consumes this device-depth channel. Keep
    // linear range, opaque cutoff, visibility tests and color accumulation native.
    // Covered particle pixels become unknown to Dynamic after world rendering.
    fragColor.b = 1.0;
    #endif
    #else
    fragColor = calculateFinalColor(color);

    #ifndef OIT
    // Only HPWW's opaque dust uses alpha as metadata. Classic cloud and smoke
    // share this shader and still need their real alpha for blending.
    if (dust) fragColor.a = HPWW_DUST_GLOW_TAG;
    #endif
    #endif
}
