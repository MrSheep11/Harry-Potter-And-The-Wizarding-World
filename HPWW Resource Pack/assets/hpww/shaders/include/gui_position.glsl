const float HPWW_GUI_COLUMNS = 29.0;
const float HPWW_GUI_ROWS = 15.0;
const float HPWW_GUI_SIZE_STEP = 8.0;
const int HPWW_GUI_DEFAULT_SIZE_CODE = 6;
const float HPWW_GUI_FIXED_SCALE = 3.0;

struct HpwwGuiSlot {
    bool enabled;
    int align;
    int x;
    int y;
    int sizeCode;
};

int hpwwGuiBcdByteToDecimal(int value) {
    int tens = value / 16;
    int ones = value - (tens * 16);
    if (tens > 9 || ones > 9) {
        return -1;
    }
    return tens * 10 + ones;
}

HpwwGuiSlot hpwwGuiDecodeSlot(vec4 color) {
    ivec3 marker = ivec3(floor(color.rgb * 255.0 + vec3(0.5)));
    int sizeCode = marker.r / 16;
    int align = marker.r - (sizeCode * 16);
    int x = hpwwGuiBcdByteToDecimal(marker.g);
    int y = hpwwGuiBcdByteToDecimal(marker.b);
    bool enabled = align >= 0 && align <= 4 && sizeCode >= 0 && sizeCode <= 15 && x >= 1 && x <= 29 && y >= 1 && y <= 15;
    return HpwwGuiSlot(enabled, align, x, y, sizeCode);
}

vec2 hpwwGuiScreenSize() {
    return vec2(
        2.0 / max(abs(ProjMat[0][0]), 0.0001),
        2.0 / max(abs(ProjMat[1][1]), 0.0001)
    );
}

vec2 hpwwGuiFixedScreenSize() {
    return max(ScreenSize / HPWW_GUI_FIXED_SCALE, vec2(1.0));
}

vec2 hpwwGuiGridPoint(int x, int y) {
    vec2 screenSize = hpwwGuiFixedScreenSize();
    vec2 cellSize = screenSize / vec2(HPWW_GUI_COLUMNS, HPWW_GUI_ROWS);
    vec2 centerCell = vec2((HPWW_GUI_COLUMNS + 1.0) * 0.5, (HPWW_GUI_ROWS + 1.0) * 0.5);
    return screenSize * 0.5 + (vec2(float(x), float(y)) - centerCell) * cellSize;
}

float hpwwGuiGlyphSize(HpwwGuiSlot slot) {
    int sizeCode = slot.sizeCode > 0 ? slot.sizeCode : HPWW_GUI_DEFAULT_SIZE_CODE;
    return float(sizeCode) * HPWW_GUI_SIZE_STEP;
}

vec2 hpwwGuiApplyAlignment(vec2 target, int align, float glyphSize) {
    float halfGlyph = glyphSize * 0.5;
    if (align == 1) {
        target.x += halfGlyph;
    } else if (align == 2) {
        target.y += halfGlyph;
    } else if (align == 3) {
        target.x -= halfGlyph;
    } else if (align == 4) {
        target.y -= halfGlyph;
    }
    return target;
}
vec2 hpwwGuiCornerOffset(float glyphSize) {
    float halfGlyph = glyphSize * 0.5;
    int corner = HPWW_VERTEX_INDEX % 4;
    if (corner == 0) {
        return vec2(halfGlyph, halfGlyph);
    } else if (corner == 1) {
        return vec2(halfGlyph, -halfGlyph);
    } else if (corner == 2) {
        return vec2(-halfGlyph, -halfGlyph);
    }
    return vec2(-halfGlyph, halfGlyph);
}


vec4 hpwwGuiPositionForSlot(vec4 viewPosition, HpwwGuiSlot slot, out vec2 localOffset) {
    float glyphSize = hpwwGuiGlyphSize(slot);
    vec2 targetCenter = hpwwGuiApplyAlignment(hpwwGuiGridPoint(slot.x, slot.y), slot.align, glyphSize);
    localOffset = hpwwGuiCornerOffset(glyphSize);
    vec2 fixedPosition = targetCenter + localOffset;
    vec2 currentScreenSize = hpwwGuiScreenSize();
    vec2 fixedScreenSize = hpwwGuiFixedScreenSize();
    viewPosition.xy = fixedPosition * (currentScreenSize / fixedScreenSize);
    return viewPosition;
}
