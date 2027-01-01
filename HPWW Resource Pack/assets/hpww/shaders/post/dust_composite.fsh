#version 450
#extension GL_ARB_separate_shader_objects : require
#include <hpww:dust_glow.glsl>

uniform sampler2D InSampler;
uniform sampler2D BloomSampler;
uniform sampler2D InDepthSampler;
layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

void main() {
    vec4 scene = texture(InSampler, texCoord);
if (ivec2(gl_FragCoord.xy).x < 6 && ivec2(gl_FragCoord.xy).y < 4 && abs(scene.a - 250.0 / 255.0) < 0.002) {
        fragColor = scene;
        return;
    }
#if HPWW_DUST_BLOOM_ENABLED
    // Leave the first-person HUD and HPWW's spell-wheel glyphs untouched.
    float depth = texture(InDepthSampler, texCoord).r;
    if (depth < 0.999999)
        scene.rgb += texture(BloomSampler, texCoord).rgb * HPWW_DUST_BLOOM_STRENGTH;
#endif
    fragColor = scene;
}
