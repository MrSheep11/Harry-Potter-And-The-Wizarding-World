#version 450
#extension GL_ARB_separate_shader_objects : require
#include <hpww:dust_glow.glsl>

uniform sampler2D InSampler;
uniform sampler2D InDepthSampler;
layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

void main() {
    vec3 emission = vec3(0.0);
#if HPWW_DUST_BLOOM_ENABLED
    ivec2 size = textureSize(InSampler, 0);
    const vec2 bloomSize = vec2(512.0, 288.0);
    ivec2 first = ivec2(floor(floor(gl_FragCoord.xy) * vec2(size) / bloomSize));
    ivec2 last = min(size, max(first + 1,
        ivec2(floor((floor(gl_FragCoord.xy) + 1.0) * vec2(size) / bloomSize))));
    // Visit the complete input footprint so a one-pixel particle cannot flicker
    // between downsample taps. Only tagged dust needs a depth fetch.
    for (int y = first.y; y < last.y; ++y) {
        for (int x = first.x; x < last.x; ++x) {
            ivec2 pixel = ivec2(x, y);
            vec4 source = texelFetch(InSampler, pixel, 0);
            if (!hpwwIsDustGlowTag(source.a)) continue;
            float depth = texelFetch(InDepthSampler, pixel, 0).r;
            if (depth > 0.000001 && depth < 0.999999)
                emission = max(emission, source.rgb);
        }
    }
#endif
    fragColor = vec4(emission, 1.0);
}
