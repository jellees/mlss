#ifndef BGBM_H
#define BGBM_H

#include "global.h"

#define BITMAP_WIDTH      240
#define BITMAP_HEIGHT     160
#define BITMAP_ROW_SIZE   128                               // 256 pixels, 2 per byte
#define BITMAP_SIZE       (BITMAP_ROW_SIZE * BITMAP_HEIGHT) // Also the size of the tiles
#define BITMAP_PART_SIZE  (BITMAP_SIZE / 4)

// "BGBM": a 4bpp software bitmap that is shown on a background. FieldManager::sub_803E070 draws the
// battle start star with it. The asm labels keep the names used by common.h.
class BGBM {
  public:
    u8* bitmap;        // "BMPB", 256 pixels per row
    u8* tiles;         // Second half of the same block: the bitmap as tiles
    s16* spans;        // "PBUF", (left, right) of each row of a polygon
    u16 tilesOffset;   // In VRAM
    u16 tilemapOffset; // In VRAM
    u8 palette;        // Not used: drawTilemap always uses palette 15
    void (*convertToTiles)(u8* src, u8* dest); // "B2TF", arm_800098C in IWRAM
    void (*resetSpans)(s16* spans); // "PBCF", arm_8000914 in IWRAM: left 0x7FFF, right -0x8000

    BGBM(u16 tilesOffset, u16 tilemapOffset, u8 palette);
    ~BGBM();

    void setPixel(s16 x, s16 y, s16 color) {
        u8* pixels = bitmap + (y * 256 + x) / 2;
        int shift = 4; //! Possible fake match: a variable for the register allocation

        if (x & 1) {
            *pixels &= 0xF;
            *pixels |= color << shift;
        } else {
            *pixels &= 0xF0;
            *pixels |= color;
        }
    }

    bool clipLineY(s16* x0, s16* y0, s16* x1, s16* y1);
    bool clipLine(s16* x0, s16* y0, s16* x1, s16* y1) asm("sub_801BE84");
    void drawLineDoubleStep(s16 x0, s16 y0, s16 x1, s16 y1, u8 color) asm("sub_801C110");
    void drawLine(s16 x0, s16 y0, s16 x1, s16 y1, u8 color) asm("sub_801D344");
    void addEdge(s16 x0, s16 y0, s16 x1, s16 y1) asm("sub_801D680");
    void fillSpans(u8 color) asm("sub_801DA4C");
    void copyTilesToVram() asm("sub_801DB58");
    void clear(int color) asm("sub_801DC00");
    void updateTiles() asm("sub_801DC38");
    void drawQuad(s16 x0, s16 y0, s16 x1, s16 y1, s16 x2, s16 y2, s16 x3, s16 y3, u8 color,
                  bool cull) asm("sub_801DC4C");
    void drawTriangle(s16 x0, s16 y0, s16 x1, s16 y1, s16 x2, s16 y2, u8 color,
                      bool cull) asm("sub_801DD80");
    void drawTilemap() asm("sub_801DE8C");
};

#endif // BGBM_H
