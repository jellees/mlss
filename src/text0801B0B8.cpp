#pragma implementation "text0801B0B8.h"
#include "global.h"
#include "common.h"
#include "main.h"
#include "heap.h"
#include "decompress.h"
#include "bgbm.h"
#include "text0801B0B8.h"

// extern: const alone would make them static, which changes the order of the data
extern const u8 dTriangleTile[];
extern const char dTimerLabel[];
extern const u8 dTimerTiles[]; // Compressed: 0-9, A-F and a colon, 8x16 pixels each

// 1bpp
const u8 dTriangleTile[8] = { 0x01, 0x03, 0x07, 0x0F, 0x1F, 0x3F, 0x7F, 0xFF };

TriangleSprite::TriangleSprite(u8 priority, char* label, u16 y, u16 tileOffset, u8 color,
                               u8 oamPriority)
    : Process(priority, label) {
    u8* tile;
    u8* dest;
    u8* src;
    u32 row;

    this->y = y;
    this->tile = tileOffset / 32;
    palette = color >> 4;
    this->oamPriority = oamPriority;
    color &= 0xF;
    tile = new (0, "CGDW", 0) u8[32];
    dest = tile;
    src = (u8*)dTriangleTile;
    for (row = 0; row < 8; row++, src++) {
        u8 mask = 0x80;
        int i;

        for (i = 0; i < 4; i++, dest++) {
            if (*src & mask) {
                *dest = color;
            } else {
                *dest = 0;
            }
            mask >>= 1;
            if (*src & mask) {
                *dest |= color << 4;
            }
            mask >>= 1;
        }
    }
    CpuFastSet(tile, (void*)(OBJ_VRAM0 + tileOffset), 8);
    delete[] tile;
}

u8 BSpline::step(int* x, int* y) {
    if (points != NULL) {
        int sumX = 0;
        int sumY = 0;
        int i;

        for (i = -2; i <= count + 1; i++) {
            int index = i;
            int weight;

            if (index < 0) {
                index = 0;
            }
            if (i > count - 1) {
                index = count - 1;
            }
            weight = position - (i << 16);
            if (weight < 0) {
                weight = -weight;
            }
            if (weight <= 0xFFFF) {
                weight >>= 8;
                weight = ((weight * 3 * weight * weight >> 8) - weight * 3 * 2 * weight + 0x40000) / 6;
            } else if (weight <= 0x1FFFF) {
                int t = (weight - 0x20000) >> 8;

                weight = t * (-t * t) / 6 >> 8;
            } else {
                weight = 0;
            }
            sumX += points[index][0] * weight;
            sumY += points[index][1] * weight;
        }
        *x = sumX / 256;
        *y = sumY / 256;
        position += count * speed;
        if (position >= count << 16) {
            position = count << 16;
            *x = points[count - 1][0] << 8;
            *y = points[count - 1][1] << 8;
            points = NULL;
            return 0;
        }
        return 1;
    }
    return 0;
}

void Quaternion::normalize() {
    int length = dword_3001038(x * x + y * y + z * z + w * w);

    if (length != 0) {
        x = (x << 16) / length / 256;
        y = (y << 16) / length / 256;
        z = (z << 16) / length / 256;
        w = (w << 16) / length / 256;
    }
}

void Orbit::getPosition(u8 angle, int* x, int* y, int* z) {
    s16 sine = word_8198504[angle / 2];
    int qx = axis.x * (sine / 64) / 256;
    int qy = axis.y * (sine / 64) / 256;
    int qz = axis.z * (sine / 64) / 256;
    int cosine = word_8198584[angle / 2];
    int qw = cosine / 64;
    int cx = -qx;
    int cy = -qy;
    int cz = -qz;
    int tx = qw * offset.x + cy * offset.z - cz * offset.y;
    int ty = qw * offset.y - cx * offset.z + cz * offset.x;
    int tz = qw * offset.z + cx * offset.y - cy * offset.x;
    int tw = -cx * offset.x - cy * offset.y - cz * offset.z;
    cx = (tw * qx + tx * qw + ty * qz - tz * qy) / 256;
    cy = (tw * qy - tx * qz + ty * qw + tz * qx) / 256;
    cz = (tw * qz + tx * qy - ty * qx + tz * qw) / 256;

    *x = cx * scaleX / 65536;
    *y = cy * scaleY / 65536;
    *z = cz * scaleZ / 65536;
}

void Vector3::normalize() {
    int length = dword_3001038(x * x + y * y + z * z);

    if (length != 0) {
        x = (x << 16) / length / 256;
        y = (y << 16) / length / 256;
        z = (z << 16) / length / 256;
    }
}

void Orbit::init(int x, int y, int z, int axisX, int axisY, int axisZ, u16 scaleX, u16 scaleY,
                 u16 scaleZ) {
    offset.x = x;
    offset.y = y;
    offset.z = z;
    axis.x = axisX;
    axis.y = axisY;
    axis.z = axisZ;
    this->scaleX = scaleX;
    this->scaleY = scaleY;
    this->scaleZ = scaleZ;
}

void Quaternion::multiply(s32 vx, s32 vy, s32 vz) {
    s32 qx = x;
    s32 qy = y;
    s32 qz = z;
    s32 qw = w;

    x = (qw * vx + qy * vz - qz * vy) / 256;
    y = (qw * vy - qx * vz + qz * vx) / 256;
    z = (qw * vz + qx * vy - qy * vx) / 256;
    w = (-qx * vx - qy * vy - qz * vz) / 256;
}

void Quaternion::multiply(Quaternion* other) {
    s32 qx = x;
    s32 qy = y;
    s32 qz = z;
    s32 qw = w;

    x = (qw * other->x + qx * other->w + qy * other->z - qz * other->y) / 256;
    y = (qw * other->y - qx * other->z + qy * other->w + qz * other->x) / 256;
    z = (qw * other->z + qx * other->y - qy * other->x + qz * other->w) / 256;
    w = (qw * other->w - qx * other->x - qy * other->y - qz * other->z) / 256;
}

Quaternion::Quaternion(s32 x, s32 y, s32 z, s32 w) {
    this->x = x;
    this->y = y;
    this->z = z;
    this->w = w;
}

Quaternion::Quaternion() {
    x = 0;
    y = 0;
    z = 0;
    w = 0;
}

void BSpline::start(s16 (*points)[2], int count, s16 speed) {
    this->points = points;
    this->count = count;
    this->speed = speed;
    position = -0x10000;
}

BSpline::BSpline() {
    points = NULL;
    count = 0;
    speed = 0;
    position = 0;
}

void TriangleSprite::update() {
    u16* oam;

    x++;
    oam = gGameState.oamCursor;
    *oam++ = y;
    *oam++ = x;
    *oam = OAM_PALETTE(palette) | OAM_PRIORITY(oamPriority) | tile;
    oam += 2;
    gGameState.oamCursor = oam;
}

void BrightnessFade::apply(int mode, int frame, int duration) {
    switch (mode) {
        case FADE_FROM_BLACK:
            BUFFER_REG_BLDCNT = BLDCNT_TGT1_ALL | BLDCNT_EFFECT_DARKEN;
            BUFFER_REG_BLDY = 16 - frame * 16 / duration;
            break;
        case FADE_TO_BLACK:
            BUFFER_REG_BLDCNT = BLDCNT_TGT1_ALL | BLDCNT_EFFECT_DARKEN;
            BUFFER_REG_BLDY = frame * 16 / duration;
            break;
        case FADE_FROM_WHITE:
            BUFFER_REG_BLDCNT = BLDCNT_TGT1_ALL | BLDCNT_EFFECT_LIGHTEN;
            BUFFER_REG_BLDY = 16 - frame * 16 / duration;
            break;
        case FADE_TO_WHITE:
            BUFFER_REG_BLDCNT = BLDCNT_TGT1_ALL | BLDCNT_EFFECT_LIGHTEN;
            BUFFER_REG_BLDY = frame * 16 / duration;
            break;
    }
}

extern "C" {
extern u8 sBrightnessFadeVtable[] asm("_vt.14BrightnessFade");
void processDestroy(Process* process, int flags) asm("_._7Process");
}

//! Possible fake match: this is "delete fade" with BrightnessFade's destructor inlined. The original
//! probably had an inline destructor, but agbcp emits those at the end of the file, after BGBM's
//! functions.
static inline void fadeDelete(BrightnessFade* fade) {
    if (fade != NULL) {
        *(u8**)((u8*)fade + sizeof(Process) - sizeof(u8*)) = sBrightnessFadeVtable;
        processDestroy(fade, PROCESS_REMOVE_FLAGS_FREE | PROCESS_REMOVE_FLAGS_UNKNOWN);
    }
}

void BrightnessFade::update() {
    frame++;
    apply(mode, frame, duration);
    if (frame >= duration) {
        fadeDelete(this);
    }
}

BrightnessFade::~BrightnessFade() {
}

BrightnessFade::BrightnessFade(u8 priority, char* label, int mode, u16 duration)
    : Process(priority, label) {
    if (duration == 0) {
        apply(mode, 1, 1);
        sub_80187A8();
        delete this;
    } else {
        this->duration = duration;
        this->mode = mode;
        frame = 0;
    }
}

TriangleSprite::~TriangleSprite() {
}

// The tiles follow the label without padding, so the label is an array. With a string as its
// initializer, agbcp would replace the uses of the array with a second copy of the string.
const char dTimerLabel[] = { 'T', 'I', 'M', 'E', '\0' };

const u8 dTimerTiles[] = {
#include "assets/time_display/digits.4bpp.mlz.inc"
};

// dword_3001038 + 0x10C: the division routine in IWRAM
#define DIVIDE ((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))

void TimeDisplay::update() {
    if (!paused) {
        if (direction > 0) {
            if (++frames == 60) {
                frames = 0;
                if (++seconds == 60) {
                    seconds = 0;
                    if (++minutes == 100) {
                        minutes = 0;
                        frames = 59;
                        seconds = 59;
                        minutes = 99;
                        hundredths = 99;
                        direction = 0;
                    }
                }
            }
        } else if (direction < 0) {
            if (--frames < 0) {
                frames = 59;
                if (--seconds < 0) {
                    seconds = 59;
                    if (--minutes < 0) {
                        direction = 0;
                        hundredths = 0;
                        minutes = 0;
                        seconds = 0;
                        frames = 0;
                    }
                }
            }
            if (frames + seconds + minutes == 0) {
                hundredths = 0;
                direction = 0;
            }
        }
    }
    if (tileOffset != TIMER_NO_TILES && visible) {
        u8 digits[8];
        u16* oam;
        u16 spriteX;
        u8 value;
        u8 tile;
        int i;

        digits[2] = digits[5] = 32;
        tile = 0;
        for (value = minutes; value >= 10; value -= 10) {
            tile += 2;
        }
        digits[0] = tile;
        tile = 0;
        for (; value != 0; value--) {
            tile += 2;
        }
        digits[1] = tile;
        tile = 0;
        for (value = seconds; value >= 10; value -= 10) {
            tile += 2;
        }
        digits[3] = tile;
        tile = 0;
        for (; value != 0; value--) {
            tile += 2;
        }
        digits[4] = tile;
        value = DIVIDE(frames * 100, 60);
        hundredths = value;
        tile = 0;
        for (; value >= 10; value -= 10) {
            tile += 2;
        }
        digits[6] = tile;
        tile = 0;
        for (; value != 0; value--) {
            tile += 2;
        }
        digits[7] = tile;

        oam = gGameState.oamCursor;
        spriteX = x;
        for (i = 0; i < 8; i++, spriteX += 8) {
            int offsetY;

            if (i == 2 || i == 5) {
                offsetY = 0xFFFF;
            } else {
                offsetY = 0;
            }
            oam[0] = ((y + offsetY) & 0xFF) | OAM_SHAPE(2);
            oam[1] = spriteX & 0x1FF;
            oam[2] = OAM_PALETTE(palette) | (tileOffset / 32 + digits[i]);
            oam += 4;
        }
        gGameState.oamCursor = oam;
    }
}

void TimeDisplay::show(u8 position) {
    x = position;
    y = position;
    visible = 1;
}

void TimeDisplay::setTime(s8 minutes, s8 seconds, s8 frames) {
    this->minutes = minutes;
    this->seconds = seconds;
    this->frames = frames;
    hundredths = DIVIDE(frames * 100, 60);
    direction = 0;
    paused = 0;
}

void TimeDisplay::loadTiles(u16 tileOffset, u8 palette) {
    this->tileOffset = tileOffset;
    if (tileOffset != TIMER_NO_TILES) {
        sub_8018218(tiles, (void*)(OBJ_VRAM0 + tileOffset), getDecompressedSize((void*)dTimerTiles), 32,
                    0);
    }
    this->palette = palette;
}

TimeDisplay::~TimeDisplay() {
    delete[] tiles;
}

TimeDisplay::TimeDisplay(u8 priority, char* label) : Process(priority, label) {
    tiles = new (1, (char*)dTimerLabel, 0) u8[getDecompressedSize((void*)dTimerTiles)];
    gDecompress((void*)dTimerTiles, tiles);
    tileOffset = 0;
    minutes = 0;
    seconds = 0;
    frames = 0;
    hundredths = 0;
    visible = 0;
}

extern "C" void sub_801BD30() {
    if (dword_3000D44 != NULL) {
        delete (TimeDisplay*)dword_3000D44;
        dword_3000D44 = NULL;
    }
}

extern "C" void sub_801BD50(int priority) {
    if (dword_3000D44 == NULL) {
        dword_3000D44 = (struct struc_3000D44*)new (0, (char*)dTimerLabel, 0)
            TimeDisplay(priority, (char*)dTimerLabel);
        ((Process*)dword_3000D44)->disable();
    }
}

// Sides of the screen a point is outside of
#define CLIP_LEFT   1
#define CLIP_RIGHT  2
#define CLIP_TOP    4
#define CLIP_BOTTOM 8

BGBM::BGBM(u16 tilesOffset, u16 tilemapOffset, u8 palette) {
    bitmap = new (1, "BMPB", 1) u8[BITMAP_SIZE * 2];
    tiles = bitmap + BITMAP_SIZE;
    spans = new (0, "PBUF", 1) s16[BITMAP_HEIGHT * 2];
    convertToTiles = (void (*)(u8*, u8*)) new (0, "B2TF", 0) u8[(u32)(arm_800098C_end - arm_800098C)];
    CpuCopy32(arm_800098C, (void*)convertToTiles, (u32)(arm_800098C_end - arm_800098C));
    resetSpans = (void (*)(s16*)) new (0, "PBCF", 0) u8[(u32)(arm_8000914_end - arm_8000914)];
    CpuCopy32(arm_8000914, (void*)resetSpans, (u32)(arm_8000914_end - arm_8000914));
    this->tilesOffset = tilesOffset;
    this->tilemapOffset = tilemapOffset;
    this->palette = palette;
    sub_8018218(tiles, (void*)(VRAM + tilesOffset), BITMAP_SIZE, 32, 0);
}

// Clips a line to the screen. Returns false if no part of it is visible.
bool BGBM::clipLine(s16* x0, s16* y0, s16* x1, s16* y1) {
    u8 sides0 = 0;
    u8 sides1 = 0;

    if (*x0 < 0) {
        sides0 = CLIP_LEFT;
    } else if (*x0 > BITMAP_WIDTH - 1) {
        sides0 = CLIP_RIGHT;
    }
    if (*y0 < 0) {
        sides0 |= CLIP_TOP;
    } else if (*y0 > BITMAP_HEIGHT - 1) {
        sides0 |= CLIP_BOTTOM;
    }
    if (*x1 < 0) {
        sides1 = CLIP_LEFT;
    } else if (*x1 > BITMAP_WIDTH - 1) {
        sides1 = CLIP_RIGHT;
    }
    if (*y1 < 0) {
        sides1 |= CLIP_TOP;
    } else if (*y1 > BITMAP_HEIGHT - 1) {
        sides1 |= CLIP_BOTTOM;
    }
    if (sides0 || sides1) {
        if (sides0 & sides1) {
            return false;
        }
        if (sides0) {
            if (sides0 & CLIP_LEFT) {
                int value = (*y1 - *y0) * (0 - *x0) / (*x1 - *x0) + *y0;
                if (value >= 0 && value <= BITMAP_HEIGHT - 1) {
                    *x0 = 0;
                    *y0 = value;
                    goto clipEnd;
                }
            } else if (sides0 & CLIP_RIGHT) {
                int value = (*y1 - *y0) * (BITMAP_WIDTH - 1 - *x0) / (*x1 - *x0) + *y0;
                if (value >= 0 && value <= BITMAP_HEIGHT - 1) {
                    *x0 = BITMAP_WIDTH - 1;
                    *y0 = value;
                    goto clipEnd;
                }
            }
            if (sides0 & CLIP_TOP) {
                int value = (*x1 - *x0) * (0 - *y0) / (*y1 - *y0) + *x0;
                if (value >= 0 && value <= BITMAP_WIDTH - 1) {
                    *x0 = value;
                    *y0 = 0;
                } else {
                    return false;
                }
            } else if (sides0 & CLIP_BOTTOM) {
                int value = (*x1 - *x0) * (BITMAP_HEIGHT - 1 - *y0) / (*y1 - *y0) + *x0;
                if (value >= 0 && value <= BITMAP_WIDTH - 1) {
                    *x0 = value;
                    *y0 = BITMAP_HEIGHT - 1;
                } else {
                    return false;
                }
            } else {
                return false;
            }
        }
    clipEnd:
        if (sides1) {
            if (sides1 & CLIP_LEFT) {
                int value = (*y1 - *y0) * (0 - *x0) / (*x1 - *x0) + *y0;
                if (value >= 0 && value <= BITMAP_HEIGHT - 1) {
                    *x1 = 0;
                    *y1 = value;
                    return true;
                }
            } else if (sides1 & CLIP_RIGHT) {
                int value = (*y1 - *y0) * (BITMAP_WIDTH - 1 - *x0) / (*x1 - *x0) + *y0;
                if (value >= 0 && value <= BITMAP_HEIGHT - 1) {
                    *x1 = BITMAP_WIDTH - 1;
                    *y1 = value;
                    return true;
                }
            }
            if (sides1 & CLIP_TOP) {
                int value = (*x1 - *x0) * (0 - *y0) / (*y1 - *y0) + *x0;
                if (value >= 0 && value <= BITMAP_WIDTH - 1) {
                    *x1 = value;
                    *y1 = 0;
                } else {
                    return false;
                }
            } else if (sides1 & CLIP_BOTTOM) {
                int value = (*x1 - *x0) * (BITMAP_HEIGHT - 1 - *y0) / (*y1 - *y0) + *x0;
                if (value >= 0 && value <= BITMAP_WIDTH - 1) {
                    *x1 = value;
                    *y1 = BITMAP_HEIGHT - 1;
                } else {
                    return false;
                }
            } else {
                return false;
            }
        }
    }
    return true;
}

// Draws a line from both ends at once, 2 pixels per step (Wu's symmetric double-step algorithm).
// Uncalled. Both cases for steep lines (dy > dx) have one term with dx and dy swapped (marked "Bug").
void BGBM::drawLineDoubleStep(s16 x0, s16 y0, s16 x1, s16 y1, u8 color) {
    s16 dx;
    s16 dy;
    s16 stepX;
    s16 stepY;
    s16 error;

    if (!clipLine(&x0, &y0, &x1, &y1)) {
        return;
    }
    dx = x1 - x0;
    dy = y1 - y0;
    if (dx >= 0) {
        stepX = 1;
    } else {
        stepX = -1;
        dx = -dx;
    }
    if (dy >= 0) {
        stepY = 1;
    } else {
        stepY = -1;
        dy = -dy;
    }
    if (dx >= dy) {
        error = -dx;
        if (dx >= dy * 2) {
            for (int i = 0; i < (dx + 1) / 4; i++) {
                error += dy * 4;
                if (error < 0) {
                    setPixel(x0, y0, color);
                    setPixel(x1, y1, color);
                    setPixel(x0 + stepX, y0, color);
                    setPixel(x1 - stepX, y1, color);
                    x0 += stepX * 2;
                    x1 -= stepX * 2;
                } else if (error < dy * 2) {
                    setPixel(x0, y0, color);
                    setPixel(x1, y1, color);
                    setPixel(x0 + stepX, y0, color);
                    setPixel(x1 - stepX, y1, color);
                    x0 += stepX * 2;
                    x1 -= stepX * 2;
                    y0 += stepY;
                    y1 -= stepY;
                    error -= dx * 2;
                } else {
                    setPixel(x0, y0, color);
                    setPixel(x1, y1, color);
                    y0 += stepY;
                    y1 -= stepY;
                    setPixel(x0 + stepX, y0, color);
                    setPixel(x1 - stepX, y1, color);
                    x0 += stepX * 2;
                    x1 -= stepX * 2;
                    error -= dx * 2;
                }
            }
        } else {
            for (int i = 0; i < (dx + 1) / 4; i++) {
                error += dy * 4 - dx * 2;
                if (error >= 0) {
                    setPixel(x0, y0, color);
                    setPixel(x1, y1, color);
                    setPixel(x0 + stepX, y0 + stepY, color);
                    setPixel(x1 - stepX, y1 - stepY, color);
                    x0 += stepX * 2;
                    x1 -= stepX * 2;
                    y0 += stepY * 2;
                    y1 -= stepY * 2;
                    error -= dx * 2;
                } else if (error < (dy - dx) * 2) {
                    setPixel(x0, y0, color);
                    setPixel(x1, y1, color);
                    setPixel(x0 + stepX, y0, color);
                    setPixel(x1 - stepX, y1, color);
                    x0 += stepX * 2;
                    x1 -= stepX * 2;
                    y0 += stepY;
                    y1 -= stepY;
                } else {
                    setPixel(x0, y0, color);
                    setPixel(x1, y1, color);
                    y0 += stepY;
                    y1 -= stepY;
                    setPixel(x0 + stepX, y0, color);
                    setPixel(x1 - stepX, y1, color);
                    x0 += stepX * 2;
                    x1 -= stepX * 2;
                }
            }
        }
        for (int i = 1; i < (dx + 1) % 4; i++) {
            setPixel(x0, y0, color);
            x0 += stepX;
            error += dy * 2;
            if (error >= 0) {
                y0 += stepY;
                error -= dx * 2;
            }
        }
    } else {
        error = -dy;
        if (dy >= dx * 2) {
            for (int i = 0; i < (dy + 1) / 4; i++) {
                error += dy * 4; // Bug: should be dx * 4
                if (error < 0) {
                    setPixel(x0, y0, color);
                    setPixel(x1, y1, color);
                    setPixel(x0, y0 + stepY, color);
                    setPixel(x1, y1 - stepY, color);
                    y0 += stepY * 2;
                    y1 -= stepY * 2;
                } else if (error < dx * 2) {
                    setPixel(x0, y0, color);
                    setPixel(x1, y1, color);
                    setPixel(x0, y0 + stepY, color);
                    setPixel(x1, y1 - stepY, color);
                    y0 += stepY * 2;
                    y1 -= stepY * 2;
                    x0 += stepX;
                    x1 -= stepX;
                    error -= dy * 2;
                } else {
                    setPixel(x0, y0, color);
                    setPixel(x1, y1, color);
                    x0 += stepX;
                    x1 -= stepX;
                    setPixel(x0, y0 + stepY, color);
                    setPixel(x1, y1 - stepY, color);
                    y0 += stepY * 2;
                    y1 -= stepY * 2;
                    error -= dy * 2;
                }
            }
        } else {
            for (int i = 0; i < (dy + 1) / 4; i++) {
                error += dx * 4 - dy * 2;
                if (error >= 0) {
                    setPixel(x0, y0, color);
                    setPixel(x1, y1, color);
                    setPixel(x0 + stepX, y0 + stepY, color);
                    setPixel(x1 - stepX, y1 - stepY, color);
                    x0 += stepX * 2;
                    x1 -= stepX * 2;
                    y0 += stepY * 2;
                    y1 -= stepY * 2;
                    error -= dy * 2;
                } else if (error < (dy - dx) * 2) { // Bug: should be (dx - dy) * 2
                    setPixel(x0, y0, color);
                    setPixel(x1, y1, color);
                    setPixel(x0, y0 + stepY, color);
                    setPixel(x1, y1 - stepY, color);
                    y0 += stepY * 2;
                    y1 -= stepY * 2;
                    x0 += stepX;
                    x1 -= stepX;
                } else {
                    setPixel(x0, y0, color);
                    setPixel(x1, y1, color);
                    x0 += stepX;
                    x1 -= stepX;
                    setPixel(x0, y0 + stepY, color);
                    setPixel(x1, y1 - stepY, color);
                    y0 += stepY * 2;
                    y1 -= stepY * 2;
                }
            }
        }
        for (int i = 1; i < (dy + 1) % 4; i++) {
            setPixel(x0, y0, color);
            y0 += stepY;
            error += dx * 2;
            if (error >= 0) {
                x0 += stepX;
                error -= dy * 2;
            }
        }
    }
}

// Draws a line from both ends at once (Bresenham's algorithm). Uncalled.
void BGBM::drawLine(s16 x0, s16 y0, s16 x1, s16 y1, u8 color) {
    s16 dx;
    s16 dy;
    s16 stepX;
    s16 stepY;

    //! Possible fake match: do {} while (0) for the register allocation
    do {
        if (!clipLine(&x0, &y0, &x1, &y1)) {
            return;
        }
    } while (0);
    dx = x1 - x0;
    dy = y1 - y0;
    if (dx == 0 && dy == 0) {
        return;
    }
    if (dx >= 0) {
        stepX = 1;
    } else {
        stepX = -1;
        dx = -dx;
    }
    if (dy >= 0) {
        stepY = 1;
    } else {
        stepY = -1;
        dy = -dy;
    }
    if (dx >= dy) {
        s16 error = -dx;
        for (int i = 0; i < (dx + 1) / 2; i++) {
            setPixel(x0, y0, color);
            setPixel(x1, y1, color);
            x0 += stepX;
            x1 -= stepX;
            error += dy * 2;
            if (error >= 0) {
                y0 += stepY;
                y1 -= stepY;
                error -= dx * 2;
            }
        }
        if (!(dx & 1)) {
            setPixel(x0, y0, color);
        }
    } else {
        s16 error = -dy;
        for (int i = 0; i < (dy + 1) / 2; i++) {
            setPixel(x0, y0, color);
            setPixel(x1, y1, color);
            y0 += stepY;
            y1 -= stepY;
            error += dx * 2;
            if (error >= 0) {
                x0 += stepX;
                x1 -= stepX;
                error -= dy * 2;
            }
        }
        if (!(dy & 1)) {
            setPixel(x0, y0, color);
        }
    }
}

// Clips a line to the top and bottom of the screen. Returns false if no part of it is between them.
inline bool BGBM::clipLineY(s16* x0, s16* y0, s16* x1, s16* y1) {
    u8 sides0 = 0;
    u8 sides1 = 0;

    if (*y0 < 0) {
        sides0 |= CLIP_TOP;
    } else if (*y0 > BITMAP_HEIGHT - 1) {
        sides0 |= CLIP_BOTTOM;
    }
    if (*y1 < 0) {
        sides1 |= CLIP_TOP;
    } else if (*y1 > BITMAP_HEIGHT - 1) {
        sides1 |= CLIP_BOTTOM;
    }
    if (sides0 || sides1) {
        if (sides0 & sides1) {
            return false;
        }
        if (sides0) {
            if (sides0 & CLIP_TOP) {
                *x0 += (*x1 - *x0) * (0 - *y0) / (*y1 - *y0);
                *y0 = 0;
            } else if (sides0 & CLIP_BOTTOM) {
                *x0 += (*x1 - *x0) * (BITMAP_HEIGHT - 1 - *y0) / (*y1 - *y0);
                *y0 = BITMAP_HEIGHT - 1;
            }
        }
        if (sides1) {
            if (sides1 & CLIP_TOP) {
                *x1 = *x0 + (*x1 - *x0) * (0 - *y0) / (*y1 - *y0);
                *y1 = 0;
            } else if (sides1 & CLIP_BOTTOM) {
                *x1 = *x0 + (*x1 - *x0) * (BITMAP_HEIGHT - 1 - *y0) / (*y1 - *y0);
                *y1 = BITMAP_HEIGHT - 1;
            }
        }
    }
    return true;
}

// Extends the spans of the rows a polygon's edge crosses.
void BGBM::addEdge(s16 x0, s16 y0, s16 x1, s16 y1) {
    s16 dx;
    s16 dy;
    s16 stepX;
    s16 stepSpan;

    if (!clipLineY(&x0, &y0, &x1, &y1)) {
        return;
    }
    dx = x1 - x0;
    dy = y1 - y0;
    if (dx == 0 && dy == 0) {
        return;
    }
    if (dx >= 0) {
        stepX = 1;
    } else {
        stepX = -1;
        dx = -dx;
    }
    if (dy >= 0) {
        stepSpan = 2;
    } else {
        stepSpan = -2;
        dy = -dy;
    }
    if (dx >= dy) {
        s16 error = -dx;
        s16* span0 = &spans[y0 * 2];
        s16* span1 = &spans[y1 * 2];

        for (int i = 0; i < (dx + 1) / 2; i++) {
            if (span0[0] > x0) {
                span0[0] = x0;
            }
            if (span0[1] < x0) {
                span0[1] = x0;
            }
            if (span1[0] > x1) {
                span1[0] = x1;
            }
            if (span1[1] < x1) {
                span1[1] = x1;
            }
            x0 += stepX;
            x1 -= stepX;
            error += dy * 2;
            if (error >= 0) {
                span0 += stepSpan;
                span1 -= stepSpan;
                error -= dx * 2;
            }
        }
        if (!(dx & 1)) {
            if (span0[0] > x0) {
                span0[0] = x0;
            }
            if (span0[1] < x0) {
                span0[1] = x0;
            }
        }
    } else {
        s16 error = -dy;
        s16* span0 = &spans[y0 * 2];
        s16* span1 = &spans[y1 * 2];

        for (int i = 0; i < (dy + 1) / 2; i++) {
            if (span0[0] > x0) {
                span0[0] = x0;
            }
            if (span0[1] < x0) {
                span0[1] = x0;
            }
            if (span1[0] > x1) {
                span1[0] = x1;
            }
            if (span1[1] < x1) {
                span1[1] = x1;
            }
            span0 += stepSpan;
            span1 -= stepSpan;
            error += dx * 2;
            if (error >= 0) {
                x0 += stepX;
                x1 -= stepX;
                error -= dy * 2;
            }
        }
        if (!(dy & 1)) {
            if (span0[0] > x0) {
                span0[0] = x0;
            }
            if (span0[1] < x0) {
                span0[1] = x0;
            }
        }
    }
}

// Fills the polygon whose edges were added to the spans.
void BGBM::fillSpans(u8 color) {
    s16* span = spans;
    u8* row = bitmap;
    int y;

    for (y = 0; y < BITMAP_HEIGHT; y++, span += 2, row += BITMAP_ROW_SIZE) {
        s16 left = span[0];
        s16 right = span[1];

        if (left <= right) {
            u8* pixels;
            s16 count;

            if (left < 0) {
                left = 0;
            }
            if (right > BITMAP_WIDTH - 1) {
                right = BITMAP_WIDTH - 1;
            }
            pixels = row + left / 2;
            count = right - left + 1;
            if (left & 1) {
                *pixels = (*pixels & 0xF) | (color << 4);
                pixels++;
                count--;
            }
            if (count > 1) {
                u8 pair = color | (color << 4);
                int i;

                for (i = count / 2; i != 0; i--) {
                    *pixels++ = pair;
                }
            }
            if (count & 1) {
                *pixels = (*pixels & 0xF0) | color;
            }
        }
    }
}

// Queues the copy of the tiles to VRAM, in 4 parts.
void BGBM::copyTilesToVram() {
    REG_IME = 0;
    sub_8018218(tiles, (void*)(VRAM + tilesOffset), BITMAP_PART_SIZE, 32, 0);
    REG_IME = 1;
    REG_IME = 0;
    sub_8018218(tiles + BITMAP_PART_SIZE, (void*)(VRAM + BITMAP_PART_SIZE + tilesOffset),
                BITMAP_PART_SIZE, 32, 0);
    REG_IME = 1;
    REG_IME = 0;
    sub_8018218(tiles + BITMAP_PART_SIZE * 2, (void*)(VRAM + BITMAP_PART_SIZE * 2 + tilesOffset),
                BITMAP_PART_SIZE, 32, 0);
    REG_IME = 1;
    REG_IME = 0;
    sub_8018218(tiles + BITMAP_PART_SIZE * 3, (void*)(VRAM + BITMAP_PART_SIZE * 3 + tilesOffset),
                BITMAP_PART_SIZE, 32, 0);
    REG_IME = 1;
}

void BGBM::clear(int color) {
    color = color | color << 4 | color << 8 | color << 12 | color << 16 | color << 20 | color << 24
            | color << 28;
    CpuFastFill(color, bitmap, BITMAP_SIZE);
}

void BGBM::updateTiles() {
    convertToTiles(bitmap, tiles);
}

// With cull, a quad whose first corner turns the wrong way is not drawn.
void BGBM::drawQuad(s16 x0, s16 y0, s16 x1, s16 y1, s16 x2, s16 y2, s16 x3, s16 y3, u8 color,
                    bool cull) {
    if (cull) {
        s16 ax = x1 - x0;
        s16 bx = x2 - x1;
        s16 ay = y1 - y0;
        s16 by = y2 - y1;

        if (ax * by - ay * bx < 0) {
            return;
        }
    }
    resetSpans(spans);
    addEdge(x0, y0, x1, y1);
    addEdge(x1, y1, x3, y3);
    addEdge(x3, y3, x2, y2);
    addEdge(x2, y2, x0, y0);
    fillSpans(color);
}

void BGBM::drawTriangle(s16 x0, s16 y0, s16 x1, s16 y1, s16 x2, s16 y2, u8 color, bool cull) {
    if (cull) {
        s16 ax = x1 - x0;
        s16 bx = x2 - x1;
        s16 ay = y1 - y0;
        s16 by = y2 - y1;

        if (ax * by - ay * bx < 0) {
            return;
        }
    }
    resetSpans(spans);
    addEdge(x0, y0, x1, y1);
    addEdge(x1, y1, x2, y2);
    addEdge(x2, y2, x0, y0);
    fillSpans(color);
}

// Makes the tilemap that shows the tiles. The tiles buffer is used as its temporary buffer.
void BGBM::drawTilemap() {
    u16* tilemap = (u16*)tiles;
    int i;

    for (i = 0; i < 32 * 20; i++) {
        *tilemap++ = 0xF000 | ((tilesOffset & 0x7FFF) / 32 + i);
    }
    sub_8018218(tiles, (void*)(VRAM + tilemapOffset), 32 * 20 * 2, 32, 0);
}

// Cancels the copies to VRAM that are still queued.
BGBM::~BGBM() {
    REG_IME = 0;
    sub_80184F4((void*)(VRAM + tilesOffset));
    REG_IME = 1;
    REG_IME = 0;
    sub_80184F4((void*)(VRAM + BITMAP_PART_SIZE + tilesOffset));
    REG_IME = 1;
    REG_IME = 0;
    sub_80184F4((void*)(VRAM + BITMAP_PART_SIZE * 2 + tilesOffset));
    REG_IME = 1;
    REG_IME = 0;
    sub_80184F4((void*)(VRAM + BITMAP_PART_SIZE * 3 + tilesOffset));
    REG_IME = 1;
    delete[] (u8*)resetSpans;
    delete[] (u8*)convertToTiles;
    delete[] spans;
    delete[] bitmap;
}
