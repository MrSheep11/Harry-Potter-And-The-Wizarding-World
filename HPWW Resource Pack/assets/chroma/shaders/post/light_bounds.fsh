#version 450
#extension GL_ARB_separate_shader_objects : require
#include <chroma:lighting.glsl>
#include <chroma:shadow_config.glsl>
#include <chroma:light_bounds.glsl>
#include <hpww:dust_glow.glsl>
uniform sampler2D MatDecSampler;
uniform sampler2D SceneSampler;
uniform sampler2D SceneDepthSampler;
layout(location = 1) flat in int cameraValid;
layout(location = 2) flat in mat4 cameraInvProj;
layout(location = 6) flat in mat4 cameraProj;
layout(location = 15) flat in vec3 cameraRayOrigin;
layout(location = 0) out vec4 fragColor;

// Unknown particle/overlay depth is not evidence of a solid occluder.
int chromaGlowDepthVisibility(ivec2 pixel, ivec2 size, vec3 direction, float distanceToLight) {
    if (any(lessThan(pixel, ivec2(0))) || any(greaterThanEqual(pixel, size))) return -1;
    float depth = texelFetch(SceneDepthSampler, pixel, 0).r;
    if (isnan(depth) || isinf(depth) || depth >= 0.999999) return -1;
    if (depth <= 0.000001) return 1;
#if !CHROMA_STATIC_WORLD && CHROMA_PARTICLE_DEPTH_MASK
    if (hpwwIsParticleDepthTag(texelFetch(SceneSampler, pixel, 0).a)) return -1;
#endif
    vec2 uv = (vec2(pixel) + 0.5) / vec2(size);
    vec4 eye = cameraInvProj * vec4(uv * 2.0 - 1.0, depth, 1.0);
    float distanceToSurface = dot(eye.xyz / eye.w - cameraRayOrigin, direction);
    return distanceToSurface + 0.002 < distanceToLight ? 0 : 1;
}

float chromaGlowVisibility(vec3 centre) {
#if !CHROMA_GLOW_ENABLED
    return 0.0;
#else
    vec4 clip = cameraProj * vec4(centre, 1.0);
    if (clip.w <= 0.0001) return 0.0;
    vec2 uv = clip.xy / clip.w * 0.5 + 0.5;
    if (any(lessThan(uv, vec2(0.0))) || any(greaterThanEqual(uv, vec2(1.0)))) return 0.0;
    vec3 relativeLight = centre - cameraRayOrigin;
    float distanceToLight = length(relativeLight);
    if (distanceToLight <= 0.0001) return 0.0;
    vec3 direction = relativeLight / distanceToLight;
    ivec2 size = textureSize(SceneDepthSampler, 0);
    ivec2 pixel = ivec2(uv * vec2(size));
    const ivec2 offsets[9] = ivec2[9](
        ivec2(0, 0), ivec2(-2, 0), ivec2(2, 0), ivec2(0, -2), ivec2(0, 2),
        ivec2(-2, -2), ivec2(2, -2), ivec2(-2, 2), ivec2(2, 2));
    float visible = 0.0;
    float known = 0.0;
    for (int i = 0; i < 9; ++i) {
        int sampleVisibility = chromaGlowDepthVisibility(pixel + offsets[i], size, direction, distanceToLight);
        if (sampleVisibility >= 0) {
            visible += float(sampleVisibility);
            known += 1.0;
        }
    }
    // A cloud covering every probe must not extinguish its own light. The shade
    // pass still clips each halo pixel against that pixel's foreground geometry.
    return known > 0.0 ? visible / known : 1.0;
#endif
}

void main() {
    fragColor = vec4(0.0);
    int k = int(gl_FragCoord.x);
    if (cameraValid == 0 || k >= CHROMA_LAMPS || !chromaMdLampOn(MatDecSampler, k)) return;
    float radius = max(chromaMdLampRadiusOf(MatDecSampler, k) * CHROMA_RADIUS_GAIN, 0.001);
#if CHROMA_SHADOW_PIXELATE
    radius += 1.25 / float(max(CHROMA_SHADOW_PIXELS_PER_BLOCK, 1));
#endif
    vec3 centre = chromaMdLampEyeOf(MatDecSampler, k);
    vec2 boundsMin = vec2(1.0e30), boundsMax = vec2(-1.0e30);
    bool full = false;
    for (int corner = 0; corner < 8; ++corner) {
        vec3 side = vec3((corner & 1) != 0 ? 1.0 : -1.0,
                         (corner & 2) != 0 ? 1.0 : -1.0,
                         (corner & 4) != 0 ? 1.0 : -1.0);
        vec4 clip = cameraProj * vec4(centre + side * radius, 1.0);
        if (clip.w <= 0.0001) { full = true; break; }
        vec2 uv = clip.xy / clip.w * 0.5 + 0.5;
        boundsMin = min(boundsMin, uv); boundsMax = max(boundsMax, uv);
    }
    ivec2 first = ivec2(0), last = CHROMA_TILE_DIMS - 1;
    if (!full) {
        vec2 grid = vec2(CHROMA_TILE_DIMS);
        vec2 margin = 2.0 / vec2(textureSize(SceneSampler, 0));
        // Binary searches use exactly the old tile-edge expressions, avoiding
        // ceil/floor rounding differences at touching light boundaries.
        ivec2 low = ivec2(0), high = CHROMA_TILE_DIMS;
        for (int i = 0; i < 8; ++i) {
            ivec2 mid = (low + high) / 2;
            vec2 edge = vec2(mid) / grid - margin + 1.0 / grid + 2.0 * margin;
            bvec2 before = bvec2(low.x < high.x && edge.x < boundsMin.x, low.y < high.y && edge.y < boundsMin.y);
            low = mix(low, mid + 1, before); high = mix(mid, high, before);
        }
        first = low;
        low = ivec2(0); high = CHROMA_TILE_DIMS;
        for (int i = 0; i < 8; ++i) {
            ivec2 mid = (low + high) / 2;
            vec2 edge = vec2(mid) / grid - margin;
            bvec2 inside = bvec2(low.x < high.x && edge.x <= boundsMax.x, low.y < high.y && edge.y <= boundsMax.y);
            low = mix(low, mid + 1, inside); high = mix(mid, high, inside);
        }
        last = min(low - 1, CHROMA_TILE_DIMS - 1);
        if (any(greaterThan(first, last))) return;
    }
    uint packed = uint(first.x) | (uint(first.y) << 7u) |
                  (uint(last.x) << 14u) | (uint(last.y) << 21u) | (1u << 28u);
    // Cache once per source, not once for every pixel covered by its halo.
    packed |= uint(floor(clamp(chromaGlowVisibility(centre), 0.0, 1.0) * 7.0 + 0.5)) << 29u;
    fragColor = chromaBoundsEncode(packed);
}
