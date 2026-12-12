#include <hpww:dust_glow.glsl>
uniform sampler2D InSampler;
uniform sampler2D SceneSampler;
layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

void main() {
    vec3 glow = texture(InSampler, texCoord).rgb;
#if HPWW_DUST_BLOOM_ENABLED
    vec2 frame = vec2(textureSize(SceneSampler, 0));
    vec2 stepUV = HPWW_DUST_BLUR_AXIS * vec2(frame.y / frame.x, 1.0)
        * HPWW_DUST_BLOOM_RADIUS / float(textureSize(InSampler, 0).y);
    glow *= 0.2270270270;
    glow += (texture(InSampler, texCoord + stepUV * 1.3846153846).rgb
           + texture(InSampler, texCoord - stepUV * 1.3846153846).rgb) * 0.3162162162;
    glow += (texture(InSampler, texCoord + stepUV * 3.2307692308).rgb
           + texture(InSampler, texCoord - stepUV * 3.2307692308).rgb) * 0.0702702703;
#endif
    fragColor = vec4(glow, 1.0);
}
