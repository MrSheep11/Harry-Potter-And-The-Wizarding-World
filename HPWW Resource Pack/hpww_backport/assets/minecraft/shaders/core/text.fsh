#version 330

#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
#moj_import <minecraft:fog.glsl>
#endif

#moj_import <minecraft:dynamictransforms.glsl>

uniform sampler2D Sampler0;

#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
in float sphericalVertexDistance;
in float cylindricalVertexDistance;
#endif

in vec4 vertexColor;
in vec2 texCoord0;

out vec4 fragColor;

flat in float hpwwGuiMarker;
in vec2 hpwwGuiLocalOffset;
#moj_import <hpww:gui_uv.glsl>

void main() {
#ifdef IS_GRAYSCALE
    vec4 texColor = texture(Sampler0, hpwwGuiMarker > 0.5 ? hpwwGuiFlipTexCoord(texCoord0) : texCoord0).rrrr;
#else
    vec4 texColor = texture(Sampler0, hpwwGuiMarker > 0.5 ? hpwwGuiFlipTexCoord(texCoord0) : texCoord0);
#endif

#ifdef IS_SEE_THROUGH
    vec4 color = texColor * (hpwwGuiMarker > 0.5 ? vec4(1.0) : vertexColor);
#else
    vec4 color = texColor * (hpwwGuiMarker > 0.5 ? vec4(1.0) : vertexColor) * ColorModulator;
#endif
    if (color.a < 0.1) {
        discard;
    }

#ifdef IS_SEE_THROUGH
    fragColor = color * ColorModulator;
#elif defined(IS_GUI)
    fragColor = color;
#else
    fragColor = apply_fog(color, sphericalVertexDistance, cylindricalVertexDistance, FogEnvironmentalStart, FogEnvironmentalEnd, FogRenderDistanceStart, FogRenderDistanceEnd, FogColor);
#endif
}
