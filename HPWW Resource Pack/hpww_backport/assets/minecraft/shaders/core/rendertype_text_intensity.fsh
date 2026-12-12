#version 330

#moj_import <minecraft:fog.glsl>
#moj_import <minecraft:dynamictransforms.glsl>

uniform sampler2D Sampler0;

in float sphericalVertexDistance;
in float cylindricalVertexDistance;
in vec4 vertexColor;
in vec2 texCoord0;

out vec4 fragColor;

flat in float hpwwGuiMarker;
in vec2 hpwwGuiLocalOffset;
#moj_import <hpww:gui_uv.glsl>

void main() {
    vec4 color = texture(Sampler0, hpwwGuiMarker > 0.5 ? hpwwGuiFlipTexCoord(texCoord0) : texCoord0).rrrr * (hpwwGuiMarker > 0.5 ? vec4(1.0) : vertexColor) * ColorModulator;
    if (color.a < 0.1) {
        discard;
    }
    fragColor = apply_fog(color, sphericalVertexDistance, cylindricalVertexDistance, FogEnvironmentalStart, FogEnvironmentalEnd, FogRenderDistanceStart, FogRenderDistanceEnd, FogColor);
}
