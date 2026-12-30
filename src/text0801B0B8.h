#ifndef TEXT0801B0B8_H
#define TEXT0801B0B8_H

#include "process.h"

#pragma interface

// The asm labels keep the names used by common.h and the asm callers.

// "CGDW": an 8x8 triangle sprite that moves right by 1 pixel per frame.
class TriangleSprite : public Process {
  public:
    u8 x;
    u8 y;
    u16 tile;
    u8 palette;
    u8 oamPriority;

    TriangleSprite(u8 priority, char* label, u16 y, u16 tileOffset, u8 color, u8 oamPriority);

    ~TriangleSprite();

    virtual void update();
};

enum BrightnessFadeMode {
    FADE_FROM_BLACK,
    FADE_TO_BLACK,
    FADE_FROM_WHITE,
    FADE_TO_WHITE
};

// Fades the brightness of the whole screen, then deletes itself.
class BrightnessFade : public Process {
  public:
    u16 duration;
    u16 frame;
    u8 mode; // BrightnessFadeMode

    BrightnessFade(u8 priority, char* label, int mode, u16 duration) asm("sub_801B870");

    ~BrightnessFade();

    virtual void update();

    void apply(int mode, int frame, int duration);
};

// "BSPL": moves a point along a uniform cubic B-spline.
struct BSpline {
    s16 (*points)[2]; // NULL when the end was reached
    u16 count;
    s32 speed;    // The position advances by count * speed per step
    s32 position; // 16.16, from -1.0 to count

    BSpline() asm("sub_801B75C");

    void start(s16 (*points)[2], int count, s16 speed) asm("sub_801B748");

    u8 step(int* x, int* y) asm("sub_801B1C8");
};

struct Vector3 {
    s32 x;
    s32 y;
    s32 z;

    void normalize();
};

// 24.8 fixed point.
struct Quaternion {
    s32 x;
    s32 y;
    s32 z;
    s32 w;

    Quaternion();

    Quaternion(s32 x, s32 y, s32 z, s32 w);

    void normalize();
    void multiply(s32 vx, s32 vy, s32 vz);
    void multiply(Quaternion* other);
};

// Rotates an offset around an axis (FieldObject::field_1EC).
struct Orbit {
    Vector3 offset;
    Vector3 axis;
    u16 scaleX; // 0x100 is 1.0
    u16 scaleY;
    u16 scaleZ;

    void getPosition(u8 angle, int* x, int* y, int* z) asm("sub_801B390");
    void init(int x, int y, int z, int axisX, int axisY, int axisZ, u16 scaleX, u16 scaleY,
              u16 scaleZ) asm("sub_801B5A0");
};

enum TimerDirection { TIMER_DOWN = -1, TIMER_STOPPED = 0, TIMER_UP = 1 };

#define TIMER_NO_TILES 0xFFFF

// "TIME": a timer that is shown as MM:SS:hh with sprites. dword_3000D44 (struc_3000D44 in common.h)
// points to the only one.
class TimeDisplay : public Process {
  public:
    u8* tiles;      // "TIME", the decompressed digits
    u16 tileOffset; // In OBJ VRAM, or TIMER_NO_TILES
    s8 minutes;
    s8 seconds;
    s8 frames;
    s8 hundredths; // Made from frames when it is drawn
    u8 x;
    u8 y;
    u8 visible : 1;
    u8 paused : 1;
    u8 palette : 4;
    s8 direction; // TimerDirection

    TimeDisplay(u8 priority, char* label);
    ~TimeDisplay();
    virtual void update();
    void show(u8 position);
    void setTime(s8 minutes, s8 seconds, s8 frames) asm("sub_801BBE4");
    void loadTiles(u16 tileOffset, u8 palette) asm("sub_801BC40");
};

#endif
