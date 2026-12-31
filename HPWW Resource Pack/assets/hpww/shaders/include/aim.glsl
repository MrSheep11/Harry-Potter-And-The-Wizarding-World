#ifndef HPWW_AIM
#define HPWW_AIM
const float AIM_SURFACE = 251.0 / 255.0;
const float AIM_PACKET = 250.0 / 255.0;
bool aimTagged(float a, float code) { return abs(a - code) < 0.5 / 255.0; }
bool aimDataPixel(ivec2 p) { return p.x >= 2 && p.x < 6 && p.y >= 2 && p.y < 4; }
#endif
