#version 330
#extension GL_ARB_separate_shader_objects : require
#include <hpww:aim.glsl>
uniform sampler2D InSampler;
uniform sampler2D HistorySampler;
layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

// Retain the last complete 4x2 position packet across brief gaps in particle rendering.
// Store confidence separately from the RGB payload. A lost target removes this effect.
void main() {
    ivec2 p = ivec2(gl_FragCoord.xy);
    vec3 head = texelFetch(InSampler, ivec2(2,2), 0).rgb;
    vec3 tail = texelFetch(InSampler, ivec2(5,3), 0).rgb;
    bool valid = distance(head.rg, vec2(0.25,0.75)) < 0.015 &&
                 distance(tail, vec3(0.75,0.25,0.5)) < 0.015;
    if (valid) {
        fragColor = vec4(texelFetch(InSampler, p + ivec2(2), 0).rgb, 1.0);
    } else {
        vec4 previous = texelFetch(HistorySampler, p, 0);
        fragColor = vec4(previous.rgb, max(0.0, previous.a - 0.125));
    }
}
