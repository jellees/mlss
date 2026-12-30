#include "global.h"
#include "common.h"
#include "vector_3d.h"
#include "screen_fade.h"

static const u16 sBlendControls[4] = {0xFF, 0xFF, 0xBF, 0xBF};

// Advances the fade by one frame. Returns 1 when it is over.
s8 sub_8134AA8(ScreenFade* fade) {
    u16 brightness = 16;

    if (sub_8134B24(fade)) {
        return 1;
    }
    fade->frame++;
    switch (fade->type) {
        case 0:
        case 2:
            brightness = sub_8134BD0(16, 0, fade->duration, fade->frame);
            break;
        case 1:
        case 3:
            brightness = sub_8134BD0(0, 16, fade->duration, fade->frame);
            break;
    }
    REG_BLDCNT = sBlendControls[fade->type];
    REG_BLDY = brightness;
    return sub_8134B24(fade);
}

s8 sub_8134B24(ScreenFade* fade) {
    if (fade->frame >= fade->duration) {
        return 1;
    }
    return 0;
}

// Starts a fade.
void sub_8134B38(ScreenFade* fade, u16 type, u16 duration) {
    if (type > 3) {
        type = 3;
    }
    fade->type = type;
    fade->frame = 0;
    fade->duration = duration;
    if (duration == 0) {
        fade->duration = 1;
        sub_8134AA8(fade);
    }
}

void sub_8134B64(ScreenFade* fade) {
    fade->type = 0;
    fade->frame = 0;
    fade->duration = 16;
}

// sub_8134B70
ScreenFade::~ScreenFade() {
}

// 0x08134B90
ScreenFade::ScreenFade(u16 type, u16 duration) {
    sub_8134B38(this, type, duration);
}

// 0x08134BB4
ScreenFade::ScreenFade() {
    sub_8134B64(this);
}

// Linear interpolation.
s32 sub_8134BD0(s32 from, s32 to, s32 duration, s32 frame) {
    if (duration <= 0) {
        duration = 1;
    }
    if (frame < 0) {
        frame = 0;
    }
    if (frame >= duration) {
        frame = duration;
    }
    return from + DIVIDE((to - from) * frame, duration);
}

// Smooth interpolation: from + (to - from) * (3t^2 - 2t^3), where t = frame / duration.
s32 sub_8134C14(s32 from, s32 to, s32 duration, s32 frame) {
    if (duration <= 0) {
        duration = 1;
    }
    if (frame < 0) {
        frame = 0;
    }
    if (frame >= duration) {
        frame = duration;
    }
    return from
           + DIVIDE(DIVIDE((from * -3 + to * 3) * frame, duration) * frame, duration)
           + DIVIDE(DIVIDE(DIVIDE((from * 2 - to * 2) * frame, duration) * frame, duration) * frame,
                    duration);
}
