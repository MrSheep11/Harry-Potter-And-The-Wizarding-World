vec2 hpwwGuiFlipTexCoord(vec2 uv) {
    float localDx = dFdx(hpwwGuiLocalOffset.x);
    if (abs(localDx) >= 0.00001) {
        float uPerLocalX = dFdx(uv.x) / localDx;
        uv.x -= 2.0 * hpwwGuiLocalOffset.x * uPerLocalX;
    }

    float localDy = dFdy(hpwwGuiLocalOffset.y);
    if (abs(localDy) < 0.00001) {
        return uv;
    }

    float vPerLocalY = dFdy(uv.y) / localDy;
    uv.y -= 2.0 * hpwwGuiLocalOffset.y * vPerLocalY;
    return uv;
}
