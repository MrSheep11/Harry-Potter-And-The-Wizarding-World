#version 330
#extension GL_ARB_separate_shader_objects : require
#include <hpww:aim.glsl>
uniform sampler2D InSampler;
uniform sampler2D InDepthSampler;
uniform sampler2D TrackSampler;
layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

float decode(int i) {
    vec2 v = texelFetch(TrackSampler, ivec2(i % 4, i / 4), 0).rg;
    return v.x + v.y / 255.0 - 0.5;
}
void main() {
    ivec2 size = textureSize(InSampler, 0);
    ivec2 p = clamp(ivec2(texCoord * vec2(size)), ivec2(0), size - 1);
    vec4 scene = texelFetch(InSampler, p, 0);
    // Red is the selected silhouette. Green protects every entity surface from paint.
    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    if (!aimTagged(scene.a, AIM_SURFACE)) return;
    fragColor.g = 1.0;
    vec4 head = texelFetch(TrackSampler, ivec2(0), 0);
    if (head.a <= 0.0 || distance(head.rg, vec2(0.25,0.75)) > 0.015) return;
    float d = texelFetch(InDepthSampler, p, 0).r;
    if (d <= 0.00001 || d >= 0.999999) return;
    float z = 0.05 / d;
    vec3 target = vec3(decode(1), decode(2), decode(3)) * 64.0;
    vec2 invFocal = vec2(decode(4)*16.0, decode(5)*8.0);
    vec3 eye = vec3((texCoord * 2.0 - 1.0) * invFocal * z, -z);
    vec3 up = normalize(texelFetch(TrackSampler, ivec2(2,1), 0).rgb * 2.0 - 1.0);
    vec3 delta = eye - target;
    bool display = head.b > 0.5 && head.b < 0.85;
    bool large = head.b > 0.85;
    float h = dot(delta, up);
    float radius = length(delta - h * up);
    float extent = large ? 1.95 : (display ? 1.15 : 1.0);
    float low = display ? -1.2 : -0.35;
    float high = display ? 1.2 : (large ? 3.1 : 2.65);
    float margin = min(extent - radius, min(h - low, high - h));
    fragColor.r = smoothstep(-0.18, 0.02, margin) * smoothstep(0.0, 0.55, head.a);
}
