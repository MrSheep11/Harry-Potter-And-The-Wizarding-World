#version 330

#moj_import <minecraft:dynamictransforms.glsl>
#moj_import <minecraft:projection.glsl>

in vec3 Position;
in vec4 Color;
in vec2 UV0;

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
    HpwwGuiSlot hpwwSlot = hpwwGuiDecodeSlot(Color);
    if (abs(ProjMat[3][3] - 1.0) < 0.001 && hpwwSlot.enabled) {
        hpwwViewPosition = hpwwGuiPositionForSlot(hpwwViewPosition, hpwwSlot, hpwwGuiLocalOffset);
        hpwwGuiMarker = 1.0;
    }
    gl_Position = ProjMat * hpwwViewPosition;

    vertexColor = Color;
    texCoord0 = UV0;
}
