#version 330

#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
#moj_import <minecraft:fog.glsl>
#endif

#moj_import <minecraft:dynamictransforms.glsl>
#moj_import <minecraft:projection.glsl>

in vec3 Position;
in vec4 Color;
in vec2 UV0;
#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
in ivec2 UV2;
#endif

#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
uniform sampler2D Sampler2;
out float sphericalVertexDistance;
out float cylindricalVertexDistance;
#endif

out vec4 vertexColor;
out vec2 texCoord0;

#moj_import <minecraft:globals.glsl>
#define HPWW_VERTEX_INDEX gl_VertexID
#moj_import <hpww:gui_position.glsl>

flat out float hpwwGuiMarker;
out vec2 hpwwGuiLocalOffset;

void main() {
    vec4 hpwwViewPosition = ModelViewMat * vec4(Position, 1.0);
    hpwwGuiMarker = 0.0;
    hpwwGuiLocalOffset = vec2(0.0);
#ifdef IS_GUI
    HpwwGuiSlot hpwwSlot = hpwwGuiDecodeSlot(Color);
    if (hpwwSlot.enabled) {
        hpwwViewPosition = hpwwGuiPositionForSlot(hpwwViewPosition, hpwwSlot, hpwwGuiLocalOffset);
        hpwwGuiMarker = 1.0;
    }
#endif
    gl_Position = ProjMat * hpwwViewPosition;

#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
    sphericalVertexDistance = fog_spherical_distance(Position);
    cylindricalVertexDistance = fog_cylindrical_distance(Position);
    // 1.21.11 also scans this 26.2 shader, but lacks the lightmap include.
    vec2 lightmapCoord = clamp(UV2 / 256.0 + 0.5 / 16.0, vec2(0.5 / 16.0), vec2(15.5 / 16.0));
    vertexColor = Color * texture(Sampler2, lightmapCoord);
#else
    vertexColor = Color;
#endif
    texCoord0 = UV0;
}
