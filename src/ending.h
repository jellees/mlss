#ifndef MLSS_ENDING_H
#define MLSS_ENDING_H

#include "global.h"
#include "asm_processes.h"
#include "process.h"

// The names of the classes and fields are inferred.
#pragma interface

#define ENDING_SPRITE_COUNT 56

class EndingRenderer;
struct Sprite;
struct struc_15;

// 8x8 OBJ that is drawn while its timer runs.
struct TimedObj {
    u8 x;
    u8 y;
    u8 timer; // Frames left (0: unused); also selects the tile
    u8 pad_3;
};

// BG1 and BG2 offsets of a scanline, in the order of the registers.
struct ScanlineScroll {
    u16 bg1Hofs;
    u16 bg1Vofs;
    u16 bg2Hofs;
    u16 bg2Vofs;
};

// "ERST": per-scanline scrolling, copied to the BG registers by DMA 0 in sub_81322D8.
struct RasterScroll {
    u8 isScrolling : 1;
    u8 isFast : 1;
    u8 affectsBg1 : 1;
    u8 affectsBg2 : 2;
    u8 field_0_5 : 3;
    u16 yOffset;    // Moves the bands up
    s32 offsets[4]; // Horizontal offset of each band, 24.8 fixed point
    ScanlineScroll lines[160];
};

// Sprite of the ending (stru_83C1636).
struct EndingSpriteData {
    u16 id;
    u16 useTileMap;
    u16 animation;
    u16 priority;
    u16 field_8; // Sprite::field_E
    u16 paletteShift;
};

// "ENDD": the ending with the staff credits, created by FieldManager::sub_8028EF4. It plays a script
// of timed commands that shows sprites, scrolling backgrounds and scrolling text.
class Ending : public Process {
  public:
    u16 scrollsUp : 1;    // Everything scrolls up by a screen
    u16 showsText : 1;
    u16 pathFinished : 1; // Sprite 1 left the first path
    u16 movesWindowX : 1; // The left side of window 0 follows sprite 1
    u16 movesWindowY : 1; // The border between windows 0 and 1 follows sprite 1
    u16 paletteAnimationStarted : 1;
    u16 nextTimedObj : 6; // Index in timedObjs
    u16 mapId;            // Argument of sub_805DA04
    u8 pad_20[2];
    u8 mapCount;          // Odd: the next map fades in on BG2, even: on BG1
    u8 fadeType;          // enum EndingFade in ending.cpp
    s16 fadeTimer;
    u16 fadeDuration;
    u16 paletteAnimation; // Returned by sub_81152FC
    u16 spriteStates[ENDING_SPRITE_COUNT];
    s32 spriteX[ENDING_SPRITE_COUNT]; // 24.8 fixed point
    s32 spriteY[ENDING_SPRITE_COUNT];
    s32 scrollY;     // 24.8 fixed point
    s32 bg3ScrollX;  // 24.8 fixed point
    u16 textIndex;
    u16 textDelay;   // Frames until the next text
    u16 tilesSize;
    u8* tiles;             // "CGDW"
    u16* tilemaps[5];      // "SCDW": 5 screens in one buffer
    u8* textCode;          // "BBWF"
    u8* textBuffer;        // "BWCW"
    u8* textTiles;         // textBuffer aligned to 32 bytes
    struc_15* textPrinter; // "BBWI"
    // Two palette fades
    u8 paletteFadeSlots[2]; // Palette (0-15: BG, 16-31: OBJ)
    u16 paletteFadeTimers[2];
    u16 paletteFadeDurations[2];
    u16* paletteFadeTargets[2];
    u8 path[0x10];            // Constructor sub_801B75C
    PANM* panm;
    EndingMap* map;           // "EDMP"
    EndingRenderer* renderer; // "EDDR"
    u16 paletteFadeSources[2][16];
    u16 frame;   // Frames since the script started
    u16* script; // Next command: frame, command, arguments
    TimedObj timedObjs[48];
    Sprite* sprites[ENDING_SPRITE_COUNT];

    Ending(u8 priority, char* label);
    ~Ending();
    virtual void update();
};

// Renderer of Ending ("EDDR").
class EndingRenderer : public Process {
  public:
    EndingRenderer(u8 priority, char* label) : Process(priority, label) {
    }
    virtual void update();
};

#endif // MLSS_ENDING_H
