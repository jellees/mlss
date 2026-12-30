#ifndef SCREEN_FADE_H
#define SCREEN_FADE_H

#include "global.h"

// Fades the whole screen with the brightness registers. Types: 0 from black, 1 to black, 2 from
// white, 3 to white (sBlendControls has the BLDCNT value of each).
class ScreenFade {
  public:
    u16 type;
    u16 frame;
    u16 duration;

    ScreenFade(u16 type, u16 duration);
    ScreenFade();
    virtual ~ScreenFade();
};

extern "C" {
s8 sub_8134AA8(ScreenFade* fade);
s8 sub_8134B24(ScreenFade* fade);
void sub_8134B38(ScreenFade* fade, u16 type, u16 duration);
void sub_8134B64(ScreenFade* fade);

s32 sub_8134BD0(s32 from, s32 to, s32 duration, s32 frame);
s32 sub_8134C14(s32 from, s32 to, s32 duration, s32 frame);
}

#endif // SCREEN_FADE_H
