#version 330
#extension GL_ARB_separate_shader_objects : require

#include <hpww:text_pipeline.glsl>

#ifdef HPWW_TEXT_LIT
#include <minecraft:fog.glsl>
#endif

#include <minecraft:dynamictransforms.glsl>
#include <minecraft:oit.glsl>

uniform sampler2D Sampler0;

#ifdef HPWW_TEXT_LIT
layout(location = 0) in float sphericalVertexDistance;
layout(location = 1) in float cylindricalVertexDistance;
#endif

layout(location = 2) in vec4 vertexColor;
layout(location = 3) in vec2 texCoord0;

#ifndef OIT_ALPHA_ONLY
layout(location = 0) out vec4 fragColor;
#endif

vec4 calculateFinalColor(vec4 color) {
    // The old OIT pass expects premultiplied fog; the new pass accumulates after fog.
    #if HPWW_TEXT_LEGACY_PIPELINE && defined(OIT_ACCUMULATE)
    color = sampleColorForAccumulation(color);
    #endif

    #ifdef HPWW_TEXT_LIT
        #if HPWW_TEXT_LEGACY_PIPELINE && defined(OIT_ACCUMULATE)
        vec4 fogColor = vec4(FogColor.rgb * color.a, FogColor.a);
        #else
        vec4 fogColor = FogColor;
        #endif
    color = apply_fog(color, sphericalVertexDistance, cylindricalVertexDistance, FogEnvironmentalStart, FogEnvironmentalEnd, FogRenderDistanceStart, FogRenderDistanceEnd, fogColor);
    #endif

    #if !HPWW_TEXT_LEGACY_PIPELINE && defined(OIT_ACCUMULATE)
    color = sampleColorForAccumulation(color);
    #endif

    return color;
}

layout(location = 4) flat in float hpwwGuiMarker;
layout(location = 5) in vec2 hpwwGuiLocalOffset;
#include <hpww:gui_uv.glsl>

#include <hpww:aim.glsl>
void main() {
    #ifdef IS_GRAYSCALE
    vec4 texColor = texture(Sampler0, hpwwGuiMarker > 0.5 ? hpwwGuiFlipTexCoord(texCoord0) : texCoord0).rrrr;
    #else
    vec4 texColor = texture(Sampler0, hpwwGuiMarker > 0.5 ? hpwwGuiFlipTexCoord(texCoord0) : texCoord0);
    #endif

    vec4 color = texColor * (hpwwGuiMarker > 0.5 ? vec4(1.0) : vertexColor) * ColorModulator;

    if (color.a < 0.1) {
        discard;
    }

    #ifdef OIT_ALPHA_ONLY
    executeAlphaOnlyPhase(gl_FragCoord.z, color.a);
    #else
    fragColor = calculateFinalColor(color);
    #ifndef OIT
    if (fragColor.a >= 0.999 && hpwwGuiMarker < 0.5) fragColor.a = AIM_SURFACE;
    #endif
    #endif
}
