#version 330
#extension GL_ARB_separate_shader_objects : require
#include <hpww:aim.glsl>
uniform sampler2D InSampler;
uniform sampler2D MaskSampler;
layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

vec2 maskAt(ivec2 p, ivec2 size) {
    return texelFetch(MaskSampler, clamp(p, ivec2(0), size - 1), 0).rg;
}
void main() {
    ivec2 size = textureSize(InSampler, 0);
    ivec2 p = clamp(ivec2(texCoord * vec2(size)), ivec2(0), size - 1);
    fragColor = texelFetch(InSampler, p, 0);
    if (aimDataPixel(p) && aimTagged(fragColor.a, AIM_PACKET)) {
        fragColor = texelFetch(InSampler, ivec2(p.x, 4), 0);
        return;
    }
    // Expand only into background. Depth changes inside the body never generate edges.
    if (maskAt(p, size).g > 0.5) return;
    int width = clamp(int(round(float(size.y) / 540.0)), 1, 5);
    int diagonal = max(1, int(round(float(width) * 0.7071)));
    ivec2 x = ivec2(width, 0), y = ivec2(0, width);
    ivec2 a = ivec2(diagonal, diagonal), b = ivec2(diagonal, -diagonal);
    vec4 front = vec4(maskAt(p+x,size).r, maskAt(p+y,size).r,
                      maskAt(p+a,size).r, maskAt(p+b,size).r);
    vec4 back = vec4(maskAt(p-x,size).r, maskAt(p-y,size).r,
                     maskAt(p-a,size).r, maskAt(p-b,size).r);
    vec4 coverage = max(front, back);
    float edge = max(max(coverage.x, coverage.y), max(coverage.z, coverage.w));
    if (edge <= 0.0) return;
    // Suppress tiny gaps surrounded on both sides by the same silhouette.
    float enclosed = dot(min(front, back), vec4(1.0));
    float opacity = edge * (1.0 - smoothstep(1.0, 3.0, enclosed));
    fragColor.rgb = mix(fragColor.rgb, vec3(1.0), opacity);
}
