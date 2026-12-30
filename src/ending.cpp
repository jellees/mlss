#pragma implementation "ending.h"
#include "ending.h"
#include "global.h"
#include "asm_processes.h"
#include "background_task.h"
#include "common.h"
#include "decompress.h"
#include "event/event.h"
#include "heap.h"
#include "main.h"
#include "music_player.h"
#include "random.h"
#include "sprite.h"

// dword_3001034 + 0x7C: the copy routine in IWRAM
#define IWRAM_COPY ((void (*)(void*, void*, int))((u8*)dword_3001034 + (loc_8198154 - loc_81980D8)))
// dword_3001038 + 0x10C: the division routine in IWRAM
#define DIVIDE ((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))

// The register buffer that off_839EC80 points to. Flat, because agbcp pads nested structs to 4 bytes.
struct RegisterBuffer {
    u8 dispcntLow;
    u16 layersOn : 5;
    u16 window0On : 1;
    u16 window1On : 1;
    u16 objWindowOn : 1;
    u8 pad_2[6];
    u16 bg0Priority : 2;
    u16 : 6;
    u8 pad_9;
    u16 bg1Priority : 2;
    u16 : 6;
    u8 pad_B;
    u16 bg2Priority : 2;
    u16 : 6;
    u8 pad_D;
    u16 bg3Priority : 2;
    u16 : 6;
    u8 pad_F[0x31];
    u8 window0Right;
    u8 window0Left;
    u8 window1Right;
    u8 window1Left;
    u8 window0Bottom;
    u8 window0Top;
    u8 window1Bottom;
    u8 window1Top;
    u16 window0Bg0 : 1;
    u16 window0Bg1 : 1;
    u16 window0Bg2 : 1;
    u16 window0Bg3 : 1;
    u16 window0Obj : 1;
    u16 window0Effects : 1;
    u16 : 2;
    u16 window1Bg0 : 1;
    u16 window1Bg1 : 1;
    u16 window1Bg2 : 1;
    u16 window1Bg3 : 1;
    u16 window1Obj : 1;
    u16 window1Effects : 1;
    u16 : 2;
    u16 outsideBg0 : 1;
    u16 outsideBg1 : 1;
    u16 outsideBg2 : 1;
    u16 outsideBg3 : 1;
    u16 outsideObj : 1;
    u16 outsideEffects : 1;
    u16 : 2;
    u8 pad_4B[5];
    u16 target1Bg0 : 1; // BLDCNT
    u16 target1Bg1 : 1;
    u16 target1Bg2 : 1;
    u16 target1Bg3 : 1;
    u16 target1Obj : 1;
    u16 target1Backdrop : 1;
    u16 effect : 2;
    u16 target2Bg0 : 1;
    u16 target2Bg1 : 1;
    u16 target2Bg2 : 1;
    u16 target2Bg3 : 1;
    u16 target2Obj : 1;
    u16 target2Backdrop : 1;
    u16 : 2;
    u16 eva : 5; // BLDALPHA
    u16 : 3;
    u16 evb : 5;
    u16 : 3;
    u16 brightness : 5; // BLDY
};

#define REGISTERS ((RegisterBuffer*)off_839EC80)

enum BlendEffect {
    BLEND_EFFECT_NONE,
    BLEND_EFFECT_ALPHA,
    BLEND_EFFECT_LIGHTEN,
    BLEND_EFFECT_DARKEN
};

// Ending::fadeType
enum EndingFade {
    ENDING_FADE_NONE,
    ENDING_FADE_IN,
    ENDING_FADE_TO_BG2, // BG1 is turned off at the end
    ENDING_FADE_TO_BG1, // BG2 is turned off at the end
    ENDING_FADE_OUT,
    ENDING_FADE_RESET, // Resets the game at the end
    ENDING_FADE_TEXT,  // BG0 is turned off at the end
    ENDING_FADE_SPRITE_IN,
    ENDING_FADE_SPRITE_OUT
};

// Commands of Ending::script
enum EndingCommand {
    ENDING_SHOW_SPRITE,
    ENDING_HIDE_SPRITE,
    ENDING_PLAY_BGM,
    ENDING_STOP_BGM,
    ENDING_FADE_BGM,
    ENDING_START_FADE_IN,
    ENDING_START_FADE_OUT,
    ENDING_START_CROSSFADE,
    ENDING_FADE_PALETTES,
    ENDING_START_TEXT,
    ENDING_STOP_TEXT,
    ENDING_START_BANDS,
    ENDING_TOGGLE_BAND_SPEED,
    ENDING_STOP_BANDS,
    ENDING_START_SCROLL_UP,
    ENDING_STOP_SCROLL_UP,
    ENDING_NEXT_MAP,
    ENDING_LOAD_TILES,
    ENDING_LOAD_TILEMAP,
    ENDING_SHOW_BG,
    ENDING_HIDE_BG,
    ENDING_SHOW_WINDOWS,
    ENDING_HIDE_WINDOWS,
    ENDING_SET_SPRITE_STATE,
    ENDING_FADE_SPRITE_PALETTE,
    ENDING_FADE_BG_PALETTE,
    ENDING_WAIT_FOR_INPUT,
    ENDING_MOVE_WINDOW_X,
    ENDING_MOVE_WINDOW_Y,
    ENDING_SET_BG_PRIORITY,
    ENDING_SET_ANIMATION,
    ENDING_PAUSE_SPRITE,
    ENDING_RESUME_SPRITE,
    ENDING_PLAY_SFX,
    ENDING_STOP_SFX
};

// stru_83C1636 as the update reads it.
//! Possible fake match: a flat array in a struct, for the order in which its offset is computed.
struct EndingSpriteTable {
    u16 values[ENDING_SPRITE_COUNT * 6];
};

extern "C" {
extern RasterScroll* dword_3001008;
extern vu16 word_300100C; // BG0 vertical scroll, 8.8 fixed point
extern u16 word_300100E;  // Nonzero: BG0 doesn't scroll
// Time of the second sound of sprites 35-38 per animation - 1, in units of 16 frames
extern u8 byte_83C0D98[4];
extern u8* off_83C0D9C[];       // Texts; a text that starts with 0xFF, 1 or 0xFF, 2 is a command
extern u16 word_83C160C[19];     // Sprites to load
extern u16 word_83C1632[2];      // Palettes to load
extern EndingSpriteData stru_83C1636[ENDING_SPRITE_COUNT];
extern s16 word_83C18D6[ENDING_SPRITE_COUNT * 2]; // Initial x and y of each sprite
extern u16 word_83C1A6A[];       // Script
extern u16 word_83C2034[];       // Tilemaps
extern u16 word_83C2DB4[];
extern u16 word_83C3DB4[];
extern u16 word_83C6E50[];
extern u8 byte_83C41B4[];        // Compressed tiles
extern u8 byte_83C8345[4];       // Last scanline of each band
extern s16 word_83C19B6[];      // Paths of sprite 1
extern s16 word_83C19FE[];
extern u16 word_83C1A42[];      // ENDING_SHOW_BG: BG, x, y, control
extern u16 word_83C8250[];      // Text palette
extern u16 word_83C8290[];      // Text palette for the Game Boy Player
extern u16* off_83C8310[];
extern u16* off_83C8314[];      // Game Boy Player version of off_83C8310
extern u16 word_83C8318[];      // VRAM offset of each tilemap
extern u8 byte_83C8322[];       // Size of each command in halfwords

extern void** dSpritePalettes[];
extern void** dSpriteGameBoyPlayerPalettes[];

void sub_805DA04(void* map, u16 id);
void sub_805DA1C(void* map, int flags);
void sub_81322D8();
}
void reset_game_80189C4();

// 0x0812F5D8
Ending::Ending(u8 priority, char* label) : Process(priority, label) {
    u16* buffer;
    u16* dest;
    u16 tile;
    int row;
    int column;
    u16 mask;
    EndingSpriteData* data;

    sub_801B75C(path);
    BUFFER_REG_DISPCNT = 0;
    BUFFER_BACKDROP_COLOR = 0;
    gGameState.field_2 |= 1;
    gGameState.field_88A_5 = 1;
    MusicPlayerStopBgm(0);
    sub_8017E34();
    dword_3001034(0, timedObjs, sizeof(timedObjs));

    dword_3001008 = new (0, "ERST", 1) RasterScroll;
    dword_3001008->isScrolling = 1;

    textCode = new (0, "BBWF", 1) u8[sub_819941C - sub_8198784];
    sub_81994EC((int*)textCode, off_851F9E8);
    textPrinter = new (0, "BBWI", 1) struc_15;
    textBuffer = new (0, "BWCW", 1) u8[0xF1F];
    textTiles = (u8*)(((int)textBuffer + 31) & ~31);

    buffer = new (1, "BWSW", 1) u16[0x400];
    dest = buffer;
    tile = 0xF000;
    for (row = 32; row != 0; row--) {
        for (column = 30; column != 0; column--) {
            *dest++ = tile++;
        }
        dest += 2;
    }
    IWRAM_COPY(buffer, (void*)0x600F800, 0x800);
    delete[] buffer;
    dword_3001034(0, (void*)0x6008000, 0x7800);

    sprite_context_init(0, 0, 0, 0x80);
    gBackgroundTask = NULL;

    tilesSize = getDecompressedSize(byte_83C41B4);
    tiles = new (1, "CGDW", 1) u8[tilesSize];
    gDecompress(byte_83C41B4, tiles);

    tilemaps[0] = new (1, "SCDW", 1) u16[0x5000];
    tilemaps[1] = tilemaps[0] + 0x1000;
    tilemaps[2] = tilemaps[1] + 0x1000;
    tilemaps[3] = tilemaps[2] + 0x1000;
    tilemaps[4] = tilemaps[3] + 0x1000;
    IWRAM_COPY(word_83C3DB4, tilemaps[0], 0x400);
    IWRAM_COPY(word_83C2DB4, tilemaps[1], 0x1000);
    IWRAM_COPY(word_83C2034, tilemaps[2], 0xD80);
    dword_3001034(0x10001, tilemaps[3], 0x800);
    IWRAM_COPY(word_83C6E50, tilemaps[4], 0x400);
    for (u32 i = 0; i < 0x200; i++) {
        tilemaps[4][i] &= 0xFFF;
        tilemaps[4][i] |= 0x1000;
    }

    for (u32 i = 0; i < ARRAY_COUNT(word_83C160C); i++) {
        sub_80213A0(SPRITE_BANK_TITLE_AND_ENDING, word_83C160C[i], -1, 1);
    }
    mask = 0;
    for (u32 i = 0; i < ARRAY_COUNT(word_83C1632); i++) {
        sub_8021574(SPRITE_BANK_TITLE_AND_ENDING, word_83C1632[i], 0, 0, 0, &mask, -1);
    }

    // Possible fake match: indexing stru_83C1636 directly, or the positions as pairs, changes the
    // loop's address registers.
    data = stru_83C1636;
    for (u32 i = 0; i < ENDING_SPRITE_COUNT; i++) {
        sprites[i] = sprite_create(SPRITE_BANK_TITLE_AND_ENDING, data[i].id, data[i].useTileMap);
        sprite_set_animation(sprites[i], data[i].animation);
        sprites[i]->priority0 = data[i].priority;
        sprites[i]->field_E = data[i].field_8;
        sprites[i]->xPosition = word_83C18D6[i * 2];
        sprites[i]->yPosition = word_83C18D6[i * 2 + 1];
        spriteX[i] = word_83C18D6[i * 2] << 8;
        spriteY[i] = word_83C18D6[i * 2 + 1] << 8;
        spriteStates[i] = 0;
    }
    gBackgroundTask = runDecompressJobs;

    renderer = new (0, "EDDR", 0) EndingRenderer(8, "EDDR");
    renderer->parentProcess = this;
    panm = new (0, "PANM", 0) PANM(8, "PANM", 8);
    panm->parentProcess = this;
    panm->disable();
    map = new (0, "EDMP", 0) EndingMap(8, "EDMP", 0x207, 0, 0, panm);

    IWRAM_COPY(gGameState.isGameBoyPlayer ? word_83B8F24 + 16 : word_83B8F24,
               (void*)(BUFFER_BG_PLTT + 0x1E0), 0x20);
    gGameState.field_2 |= 0x8000;

    scrollsUp = 0;
    showsText = 0;
    movesWindowX = 0;
    movesWindowY = 0;
    pathFinished = 0;
    paletteAnimationStarted = 0;
    nextTimedObj = 0;
    mapId = 0x207;
    mapCount = 0;
    fadeType = 0;
    fadeTimer = 0;
    word_300100C = 0;
    textIndex = 0;
    textDelay = 0;
    frame = 0;
    script = word_83C1A6A;
    scrollY = 0;
    paletteFadeTimers[0] = paletteFadeTimers[1] = 0;
    paletteFadeDurations[0] = paletteFadeDurations[1] = 0;
    BUFFER_REG_BG0CNT = BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(31);
}

// 0x0812FC4C
void Ending::update() {
    if (fadeType != ENDING_FADE_NONE) {
        u8 level;

        fadeTimer--;
        level = DIVIDE(fadeTimer * 16, fadeDuration);
        switch (fadeType) {
        case ENDING_FADE_IN:
            REGISTERS->brightness = level;
            break;
        case ENDING_FADE_TO_BG2:
            REGISTERS->eva = level;
            REGISTERS->evb = 16 - level;
            break;
        case ENDING_FADE_TO_BG1:
        case ENDING_FADE_SPRITE_IN:
            REGISTERS->eva = 16 - level;
            REGISTERS->evb = level;
            break;
        case ENDING_FADE_OUT:
            REGISTERS->brightness = 16 - level;
            break;
        case ENDING_FADE_RESET:
            REGISTERS->brightness = 16 - level;
            break;
        case ENDING_FADE_TEXT:
            REGISTERS->eva = level;
            REGISTERS->evb = 16 - level;
            // Fallthrough
        case ENDING_FADE_SPRITE_OUT:
            REGISTERS->eva = level;
            REGISTERS->evb = 16 - level;
            break;
        }
        if (fadeTimer == 0) {
            switch (fadeType) {
            case ENDING_FADE_IN:
                break;
            case ENDING_FADE_TO_BG2:
                BUFFER_REG_DISPCNT &= ~DISPCNT_BG1_ON;
                break;
            case ENDING_FADE_TO_BG1:
                BUFFER_REG_DISPCNT &= ~DISPCNT_BG2_ON;
                break;
            case ENDING_FADE_OUT:
                BUFFER_REG_DISPCNT = DISPCNT_OBJ_1D_MAP | DISPCNT_OBJ_ON;
                break;
            case ENDING_FADE_RESET:
                reset_game_80189C4();
                break;
            case ENDING_FADE_TEXT:
                BUFFER_REG_DISPCNT &= ~DISPCNT_BG0_ON;
                break;
            case ENDING_FADE_SPRITE_IN:
                sprites[0]->field_11_2 = 0;
                break;
            }
            fadeType = ENDING_FADE_NONE;
            REGISTERS->effect = BLEND_EFFECT_NONE;
        }
    }

    for (s32 i = 0; i < 2; i++) {
        if (paletteFadeTimers[i] != 0) {
            u32 slot;
            u16* target;
            u16* source;
            s32 timer;
            s32 duration;

            paletteFadeTimers[i]--;
            slot = paletteFadeSlots[i];
            target = paletteFadeTargets[i];
            source = paletteFadeSources[i];
            timer = paletteFadeTimers[i];
            duration = paletteFadeDurations[i];
            for (s32 j = 0; j < 16; j++, target++, source++) {
                s32 fromRed = *source & 0x1F;
                s32 fromGreen = (*source >> 5) & 0x1F;
                s32 fromBlue = (*source >> 10) & 0x1F;
                s32 toRed = *target & 0x1F;
                s32 toGreen = (*target >> 5) & 0x1F;
                s32 toBlue = (*target >> 10) & 0x1F;
                s32 red = toRed - DIVIDE((toRed - fromRed) * timer, duration);
                s32 green = toGreen - DIVIDE((toGreen - fromGreen) * timer, duration);
                s32 blue = toBlue - DIVIDE((toBlue - fromBlue) * timer, duration);

                ((u16*)(BUFFER_PLTT + slot * 32))[j] = red | (green << 5) | (blue << 10);
            }
            if (slot < 16) {
                gGameState.field_2 |= 1 << slot;
            } else {
                gGameState.field_0 |= 1 << (slot - 16);
            }
        }
    }

    switch (state) {
    case 0:
        if (map->field_1C == 0) {
            gGameState.field_884 = 0xFFFFFFFF;
            mapId++;
            sub_805DA04(map, mapId);
            mapCount++;
            REGISTERS->effect = BLEND_EFFECT_NONE;
            REGISTERS->window0On = 1;
            *(s8*)&REGISTERS->window0Right = -16;
            REGISTERS->window0Left = 0;
            REGISTERS->window0Bottom = 80;
            REGISTERS->window0Top = 0;
            REGISTERS->window0Bg0 = 0;
            REGISTERS->window0Bg1 = 0;
            REGISTERS->window0Bg2 = 0;
            REGISTERS->window0Bg3 = 0;
            REGISTERS->window0Obj = 1;
            REGISTERS->window0Effects = 0;
            REGISTERS->window1On = 1;
            *(s8*)&REGISTERS->window1Right = -16;
            REGISTERS->window1Left = 0;
            REGISTERS->window1Bottom = 160;
            REGISTERS->window1Top = 80;
            REGISTERS->window1Bg0 = 0;
            REGISTERS->window1Bg1 = 0;
            REGISTERS->window1Bg2 = 0;
            REGISTERS->window1Bg3 = 0;
            REGISTERS->window1Obj = 1;
            REGISTERS->window1Effects = 0;
            REGISTERS->outsideBg0 = 1;
            REGISTERS->outsideBg1 = 1;
            REGISTERS->outsideBg2 = 1;
            REGISTERS->outsideBg3 = 1;
            REGISTERS->outsideObj = 1;
            REGISTERS->outsideEffects = 1;
            panm->enable();
            BUFFER_REG_DISPCNT |= DISPCNT_OBJ_1D_MAP | DISPCNT_BG0_ON | DISPCNT_BG1_ON | DISPCNT_BG2_ON
                                  | DISPCNT_OBJ_ON;
            state = 1;
        }
        break;
    case 1:
        if (script[0] == 0xFFFF) {
            break;
        }
        while (frame == script[0]) {
            u32 command = script[1];

            switch (command) {
            case ENDING_SHOW_SPRITE: {
                u32 id = script[2];

                if (id == 17) {
                    sprite_set_animation(
                        sprites[17],
                        (1 - CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x297)) * 3, 0);
                }
                sprite_show(sprites[id]);
                sprites[id]->field_14 <<= ((EndingSpriteTable*)stru_83C1636)->values[id * 6 + 5];
                switch (id) {
                case 1:
                    if (!pathFinished) {
                        sub_801B748(path, word_83C19B6, 18, 0x100);
                        sprites[id]->yPosition = word_83C19B6[1];
                        spriteY[id] = word_83C19B6[1] << 8;
                        paletteAnimation = sub_81152FC(panm, 0xA012);
                    } else {
                        sub_801B748(path, word_83C19FE, 15, 0x100);
                        sprites[id]->yPosition = word_83C19FE[1];
                        spriteY[id] = word_83C19FE[1] << 8;
                        sub_8116654(panm, 0);
                    }
                    break;
                case 6:
                    REGISTERS->target2Bg1 = 1;
                    REGISTERS->target2Bg2 = 1;
                    REGISTERS->effect = BLEND_EFFECT_ALPHA;
                    REGISTERS->eva = 6;
                    REGISTERS->evb = 11;
                    sprites[id]->field_11_2 = 1;
                    break;
                case 0:
                    REGISTERS->target1Bg0 = 0;
                    REGISTERS->target1Bg1 = 0;
                    REGISTERS->target1Bg2 = 0;
                    REGISTERS->target1Bg3 = 0;
                    REGISTERS->target1Obj = 0;
                    REGISTERS->target1Backdrop = 0;
                    REGISTERS->effect = BLEND_EFFECT_ALPHA;
                    REGISTERS->target2Bg0 = 1;
                    REGISTERS->target2Bg1 = 1;
                    REGISTERS->target2Bg2 = 1;
                    REGISTERS->target2Bg3 = 1;
                    REGISTERS->target2Obj = 0;
                    REGISTERS->target2Backdrop = 0;
                    REGISTERS->eva = 0;
                    REGISTERS->evb = 16;
                    sprites[id]->field_11_2 = 1;
                    fadeType = ENDING_FADE_SPRITE_IN;
                    fadeTimer = fadeDuration = 60;
                    break;
                case 30:
                case 32:
                case 34:
                    REGISTERS->target2Bg1 = 1;
                    REGISTERS->target2Bg2 = 1;
                    REGISTERS->effect = BLEND_EFFECT_ALPHA;
                    REGISTERS->eva = 12;
                    REGISTERS->evb = 10;
                    sprites[id]->field_11_2 = 1;
                    break;
                }
                break;
            }
            case ENDING_HIDE_SPRITE:
                sprite_hide(sprites[script[2]]);
                break;
            case ENDING_PLAY_BGM:
                MusicPlayerPlayBgm(0, 40, -1);
                break;
            case ENDING_STOP_BGM:
                MusicPlayerStopBgm(0);
                break;
            case ENDING_FADE_BGM:
                MusicPlayerSetBgmVolume(0, 0, script[2]);
                break;
            case ENDING_START_FADE_IN:
                fadeType = ENDING_FADE_IN;
                fadeTimer = fadeDuration = script[2];
                break;
            case ENDING_START_FADE_OUT:
                fadeType = ENDING_FADE_OUT;
                fadeTimer = fadeDuration = script[2];
                REGISTERS->target1Bg0 = 1;
                REGISTERS->target1Bg1 = 1;
                REGISTERS->target1Bg2 = 1;
                REGISTERS->target1Bg3 = 1;
                REGISTERS->target1Obj = 1;
                REGISTERS->target1Backdrop = 1;
                REGISTERS->effect = BLEND_EFFECT_DARKEN;
                REGISTERS->brightness = 0;
                break;
            case ENDING_START_CROSSFADE:
                REGISTERS->target1Bg0 = 0;
                REGISTERS->target1Bg1 = 1;
                REGISTERS->target1Bg2 = 0;
                REGISTERS->target1Bg3 = 0;
                REGISTERS->target1Obj = 0;
                REGISTERS->target1Backdrop = 0;
                REGISTERS->effect = BLEND_EFFECT_ALPHA;
                REGISTERS->target2Bg0 = 0;
                REGISTERS->target2Bg1 = 0;
                REGISTERS->target2Bg2 = 1;
                REGISTERS->target2Bg3 = 0;
                REGISTERS->target2Obj = 0;
                REGISTERS->target2Backdrop = 0;
                if (mapCount & 1) {
                    REGISTERS->eva = 16;
                    REGISTERS->evb = 0;
                    BUFFER_REG_DISPCNT |= DISPCNT_BG2_ON;
                    fadeType = ENDING_FADE_TO_BG2;
                } else {
                    REGISTERS->eva = 0;
                    REGISTERS->evb = 16;
                    BUFFER_REG_DISPCNT |= DISPCNT_BG1_ON;
                    fadeType = ENDING_FADE_TO_BG1;
                }
                fadeTimer = fadeDuration = script[2];
                mapCount++;
                break;
            case ENDING_FADE_PALETTES:
                sub_81151E4(panm, 4, 0, script[2], script[4], script[3], 0, 0);
                break;
            case ENDING_START_TEXT:
                showsText = 1;
                word_300100E = 0;
                break;
            case ENDING_STOP_TEXT:
                showsText = 0;
                break;
            case ENDING_START_BANDS:
                dword_3001008->isScrolling = 1;
                dword_3001008->isFast = 0;
                dword_3001008->affectsBg1 = 1;
                dword_3001008->affectsBg2 = 1;
                runtime_install_interrupt_callback(INTERRUPT_VBLANK, sub_81322D8);
                break;
            case ENDING_TOGGLE_BAND_SPEED:
                dword_3001008->isFast ^= 1;
                break;
            case ENDING_STOP_BANDS:
                dword_3001008->isScrolling = 0;
                break;
            case ENDING_START_SCROLL_UP:
                scrollsUp = 1;
                break;
            case ENDING_STOP_SCROLL_UP:
                scrollsUp = 0;
                break;
            case ENDING_NEXT_MAP:
                mapId++;
                sub_805DA04(map, mapId);
                break;
            case ENDING_LOAD_TILES:
                sub_8018218(tiles, (void*)BG_CHAR_ADDR(2), 0x2000, 32, 0);
                break;
            case ENDING_LOAD_TILEMAP:
                sub_8018218(tilemaps[script[2]], (void*)(VRAM + word_83C8318[script[2]]), 0x1000, 32, 0);
                break;
            case ENDING_SHOW_BG: {
                u32 bg = word_83C1A42[script[2] * 4];

                ((u16*)BUFFER_REG_ADDR_BG0HOFS)[bg * 2] = word_83C1A42[script[2] * 4 + 1];
                ((u16*)BUFFER_REG_ADDR_BG0VOFS)[bg * 2] = word_83C1A42[script[2] * 4 + 2];
                switch (script[2]) {
                case 0:
                    bg3ScrollX = word_83C1A42[1] << 8;
                    break;
                case 3:
                    REGISTERS->window0Bg3 = 1;
                    REGISTERS->window1Bg3 = 1;
                    REGISTERS->outsideBg3 = 0;
                    break;
                case 4:
                    IWRAM_COPY(!gGameState.isGameBoyPlayer ? word_83C8250 : word_83C8290,
                               (void*)(BUFFER_PLTT + 0x20), 0x20);
                    gGameState.field_2 |= 1 << 1;
                    REGISTERS->window0On = 1;
                    REGISTERS->window0Right = 240;
                    REGISTERS->window0Left = 0;
                    REGISTERS->window0Bottom = 160;
                    REGISTERS->window0Top = 104;
                    REGISTERS->window0Bg0 = 0;
                    REGISTERS->window0Bg1 = 0;
                    REGISTERS->window0Bg2 = 0;
                    REGISTERS->window0Bg3 = 0;
                    REGISTERS->window0Obj = 1;
                    REGISTERS->window0Effects = 0;
                    REGISTERS->outsideBg0 = 1;
                    REGISTERS->outsideBg1 = 1;
                    REGISTERS->outsideBg2 = 1;
                    REGISTERS->outsideBg3 = 1;
                    REGISTERS->outsideObj = 1;
                    REGISTERS->outsideEffects = 0;
                    break;
                }
                if (bg == 1) {
                    dword_3001008->affectsBg1 = 0;
                } else if (bg == 2) {
                    dword_3001008->affectsBg2 = 0;
                }
                ((u16*)BUFFER_REG_ADDR_BG0CNT)[bg] = word_83C1A42[script[2] * 4 + 3];
                BUFFER_REG_DISPCNT |= DISPCNT_BG0_ON << bg;
                break;
            }
            case ENDING_HIDE_BG:
                BUFFER_REG_DISPCNT &= ~(DISPCNT_BG0_ON << word_83C1A42[script[2] * 4]);
                break;
            case ENDING_SHOW_WINDOWS:
                REGISTERS->window0On = 1;
                REGISTERS->window1On = 1;
                break;
            case ENDING_HIDE_WINDOWS:
                REGISTERS->window0On = 0;
                REGISTERS->window1On = 0;
                REGISTERS->window0Bottom = 0;
                REGISTERS->window1Top = 160;
                break;
            case ENDING_SET_SPRITE_STATE:
                spriteStates[script[2]] = script[3];
                break;
            case ENDING_FADE_SPRITE_PALETTE:
                for (s32 i = 0; i < 2; i++) {
                    if (paletteFadeTimers[i] == 0) {
                        u32 id = script[2];
                        u16 palette;
                        u8 bank;
                        s32 index;
                        s32 j;

                        for (j = 0; j < 16; j++) {
                            if ((sprites[id]->field_14 >> j) & 1) {
                                paletteFadeSlots[i] = j + 16;
                                break;
                            }
                        }
                        palette = script[3];
                        bank = (palette >> 12) - 1;
                        index = palette & 0xFFF;
                        paletteFadeTargets[i] =
                            (u16*)(gGameState.isGameBoyPlayer == true && dSpritePalettes[bank] != 0
                                       ? dSpriteGameBoyPlayerPalettes[bank][index]
                                       : dSpritePalettes[bank][index]);
                        paletteFadeTimers[i] = paletteFadeDurations[i] = script[4];
                        IWRAM_COPY((void*)(BUFFER_OBJ_PLTT + j * 0x20), paletteFadeSources[i], 0x20);
                        break;
                    }
                }
                break;
            case ENDING_FADE_BG_PALETTE:
                for (s32 i = 0; i < 2; i++) {
                    if (paletteFadeTimers[i] == 0) {
                        paletteFadeSlots[i] = script[2];
                        paletteFadeTargets[i] = gGameState.isGameBoyPlayer == true
                                                    ? off_83C8314[script[3]]
                                                    : off_83C8310[script[3]];
                        paletteFadeTimers[i] = paletteFadeDurations[i] = script[4];
                        IWRAM_COPY((void*)(BUFFER_BG_PLTT + script[2] * 0x20), paletteFadeSources[i], 0x20);
                        break;
                    }
                }
                break;
            case ENDING_WAIT_FOR_INPUT:
                state = 2;
                break;
            case ENDING_MOVE_WINDOW_X:
                movesWindowX = 1;
                break;
            case ENDING_MOVE_WINDOW_Y:
                movesWindowY = 1;
                break;
            case ENDING_SET_BG_PRIORITY:
                switch (script[2]) {
                case 0:
                    REGISTERS->bg0Priority = script[3];
                    break;
                case 1:
                    REGISTERS->bg1Priority = script[3];
                    break;
                case 2:
                    REGISTERS->bg2Priority = script[3];
                    break;
                case 3:
                    REGISTERS->bg3Priority = script[3];
                    break;
                }
                break;
            case ENDING_SET_ANIMATION:
                sprite_set_animation(sprites[script[2]], script[3], 0);
                break;
            case ENDING_PAUSE_SPRITE:
                sprites[script[2]]->paused = 1;
                break;
            case ENDING_RESUME_SPRITE:
                sprites[script[2]]->paused = 0;
                break;
            case ENDING_PLAY_SFX:
                MusicPlayerPlaySfx(script[2], -1);
                break;
            case ENDING_STOP_SFX:
                MusicPlayerStopSfx(script[2]);
                break;
            }
            script += byte_83C8322[command];
        }
        frame++;
        break;
    case 2:
        if (gGameState.rawInput.pressed & (A_BUTTON | B_BUTTON | START_BUTTON)) {
            fadeType = ENDING_FADE_RESET;
            fadeTimer = fadeDuration = 120;
            REGISTERS->target1Bg0 = 1;
            REGISTERS->target1Bg1 = 1;
            REGISTERS->target1Bg2 = 1;
            REGISTERS->target1Bg3 = 1;
            REGISTERS->target1Obj = 1;
            REGISTERS->target1Backdrop = 1;
            REGISTERS->effect = BLEND_EFFECT_LIGHTEN;
            REGISTERS->brightness = 0;
            state = 3;
        }
        break;
    }

    sprites_update();

    {
        bool32 isNewRow = false;

        if ((word_300100C & 0x7FF) == 0) {
            isNewRow = true;
        }
        if (isNewRow) {
            IWRAM_COPY(textTiles + 0x3C0, textTiles, 0x3C0);
            IWRAM_COPY(textTiles + 0x780, textTiles + 0x3C0, 0x3C0);
            IWRAM_COPY(textTiles + 0xB40, textTiles + 0x780, 0x3C0);
            dword_3001034(0, textTiles + 0xB40, 0x3C0);
            IWRAM_COPY(textTiles, (void*)(BG_CHAR_ADDR(2) + (word_300100C >> 11) * 0x3C0), 0x3C0);
        }
    }

    if (showsText && textIndex < 0x21C) {
        if (textDelay == 0) {
            u8* text = off_83C0D9C[textIndex];

            if (text[0] == 0xFF && text[1] != 0) {
                switch (text[1]) {
                case 1:
                    word_300100E = 1;
                    textDelay = text[2] | (text[3] << 8);
                    break;
                case 2:
                    fadeType = ENDING_FADE_TEXT;
                    fadeTimer = fadeDuration =
                        off_83C0D9C[textIndex][2] | (off_83C0D9C[textIndex][3] << 8);
                    REGISTERS->target1Bg0 = 1;
                    REGISTERS->target1Bg1 = 0;
                    REGISTERS->target1Bg2 = 0;
                    REGISTERS->target1Bg3 = 0;
                    REGISTERS->target1Obj = 0;
                    REGISTERS->target1Backdrop = 0;
                    REGISTERS->effect = BLEND_EFFECT_ALPHA;
                    REGISTERS->target2Bg0 = 0;
                    REGISTERS->target2Bg1 = 1;
                    REGISTERS->target2Bg2 = 1;
                    REGISTERS->target2Bg3 = 1;
                    REGISTERS->target2Obj = 1;
                    REGISTERS->target2Backdrop = 0;
                    REGISTERS->eva = 16;
                    REGISTERS->evb = 0;
                    break;
                }
                textIndex++;
            } else {
                u8 y = (word_300100C >> 8) & 7;
                u8 lineCount = 0;

                do {
                    s32 nextY; //! Possible fake match: for the register allocation

                    sub_8199D78(textPrinter, textTiles, 30, 8, 0, 0, 1, 4, 6, 5);
                    sub_8199D5C(textPrinter, 0, y + 7, (int)off_83C0D9C[textIndex]);
                    nextY = y + 7;
                    do {
                        if (textPrinter->field_8[0] == 0xFF && textPrinter->field_8[1] == 11
                            && textPrinter->field_8[2] == 1) {
                            textPrinter->field_8 += 3;
                        }
                    } while (sub_8199624(textPrinter) != 0);
                    textIndex++;
                    lineCount++;
                    y = nextY;
                } while ((y & 7) + 7 < 8);
                textDelay = lineCount * 14;
            }
        }
        textDelay--;
    }

    if (dword_3001008->isScrolling && (BUFFER_REG_DISPCNT & DISPCNT_BG3_ON)) {
        BUFFER_REG_BG3HOFS = bg3ScrollX / 256;
        bg3ScrollX -= 0x80;
    }

    if (scrollsUp) {
        scrollY += 0x100;
        BUFFER_REG_BG0VOFS = scrollY / 256;
        BUFFER_REG_BG1VOFS = scrollY / 256;
        BUFFER_REG_BG2VOFS = scrollY / 256;
        BUFFER_REG_BG3VOFS = scrollY / 256;
        dword_3001008->yOffset = scrollY / 256;
        if (scrollY == 0xA000) {
            REG_DMA0CNT_H = 0;
            runtime_install_interrupt_callback(INTERRUPT_VBLANK, NULL);
        }
    }

    for (s32 i = 0; i < ENDING_SPRITE_COUNT; i++) {
        if (!sprites[i]->hidden) {
            s32 xOffset = 0; //! Possible fake match: never changed, but the ROM adds it
            s32 yOffset = 0;

            switch (i) {
            case 0:
            case 55:
                break;
            case 1:
                if (!paletteAnimationStarted && sprites[i]->field_13_0 == 0) {
                    sub_8114C1C(panm, 0, paletteAnimation, 17, 0xFFFF, 0xFFFF);
                    paletteAnimationStarted = 1;
                }
                if (!sub_801B1C8(path, &spriteX[1], &spriteY[1])) {
                    sub_8116680(panm, 0);
                    sprite_hide(sprites[1]);
                    pathFinished = 1;
                }
                if (movesWindowX && spriteX[1] >= 0) {
                    REGISTERS->window0Left = spriteX[1] >> 8;
                    if (REGISTERS->window0Left >= 230) {
                        REGISTERS->window0Left = 240;
                        movesWindowX = 0;
                    }
                }
                if (movesWindowY) {
                    if (!pathFinished) {
                        if (spriteY[1] <= 0x5C00) {
                            REGISTERS->window0Bottom = spriteY[1] / 256 - 12;
                            if (REGISTERS->window0Bottom <= 16) {
                                REGISTERS->window0Bottom = 16;
                                movesWindowY = 0;
                            }
                            REGISTERS->window1Top = 160 - REGISTERS->window0Bottom;
                        }
                    } else {
                        if (spriteY[1] >= 0xC00) {
                            REGISTERS->window0Bottom = spriteY[1] / 256 - 12;
                            if (REGISTERS->window0Bottom >= 80) {
                                REGISTERS->window0Bottom = 80;
                                movesWindowY = 0;
                            }
                            REGISTERS->window1Top = 160 - REGISTERS->window0Bottom;
                        }
                    }
                }
                if (!sprites[i]->hidden) {
                    s32 j;

                    for (j = 0; j < 2; j++) {
                        s16 x = spriteX[1] / 256 - 12 + sub_81368C4(16);
                        s16 y = spriteY[1] / 256 - 28 + sub_81368C4(16);

                        if (x > -8 && x < 240 && y > -8 && y < 160) {
                            timedObjs[nextTimedObj].x = x;
                            timedObjs[nextTimedObj].y = y;
                            timedObjs[nextTimedObj].timer = 24;
                            if (++nextTimedObj >= 48) {
                                nextTimedObj = 0;
                            }
                        }
                    }
                }
                break;
            case 2:
                switch (spriteStates[i]) {
                case 0:
                    spriteX[i] -= 0x40;
                    break;
                case 1:
                    if (sprites[i]->animation == 3 && sprites[i]->animationComplete) {
                        sprite_set_animation(sprites[i], 0, 0);
                    }
                    break;
                case 2:
                    if (sprites[i]->animation == 0) {
                        sprite_set_animation(sprites[i], 3, 0);
                    }
                    break;
                case 3:
                    spriteX[i] -= 0x40;
                    spriteY[i] += 0x19;
                    break;
                case 4:
                    spriteX[i] += 0x80;
                    spriteY[i] -= 0x33;
                    break;
                case 5:
                    break;
                case 6:
                    switch (sprites[i]->animation) {
                    case 0:
                    case 1:
                    case 2:
                    case 3:
                        sprite_set_animation(sprites[i], 4, 0);
                        sprites[i]->animationEndAction = ANIMATION_END_STOP;
                        break;
                    case 4:
                        if (!dword_3001008->isScrolling) {
                            spriteX[i] -= 0x80;
                        }
                        spriteY[i] += 0x40;
                        if (spriteY[i] >= 0x7800) {
                            sprite_hide(sprites[i]);
                        }
                        break;
                    }
                    break;
                }
                break;
            case 3:
                switch (spriteStates[i]) {
                case 0:
                    spriteX[i] -= 0x40;
                    break;
                case 1:
                    if (sprites[i]->animation == 3 && sprites[i]->animationComplete) {
                        sprite_set_animation(sprites[i], 0, 0);
                    }
                    break;
                case 2:
                    if (sprites[i]->animation == 0) {
                        sprite_set_animation(sprites[i], 3, 0);
                    }
                    break;
                case 3:
                    spriteX[i] -= 0x40;
                    spriteY[i] += 0x19;
                    break;
                case 4:
                    spriteX[i] += 0x80;
                    spriteY[i] -= 0x33;
                    break;
                case 5:
                    switch (sprites[i]->animation) {
                    case 0:
                    case 1:
                    case 2:
                    case 3:
                        sprite_set_animation(sprites[i], 4, 0);
                        spriteX[i] += 0x2F00;
                        break;
                    case 4:
                        if (sprites[i]->animationComplete) {
                            sprite_set_animation(sprites[i], 5, 0);
                        }
                        break;
                    case 5:
                        spriteY[i] += 0x100;
                        if (spriteY[i] >= 0x7800) {
                            sprite_set_animation(sprites[i], 6, 0);
                            sprites[i]->animationEndAction = ANIMATION_END_HIDE;
                        }
                        break;
                    case 6:
                        spriteX[i] += 0x80;
                        if (spriteX[i] >= 0xF800) {
                            sprite_hide(sprites[i]);
                        }
                        break;
                    }
                    break;
                }
                break;
            case 4:
                spriteX[i] += 0x80;
                break;
            case 5:
                spriteX[i] += 0x80;
                break;
            case 6:
                spriteX[i] += 0x80;
                break;
            case 7:
                spriteX[i] += 0x80;
                break;
            case 8:
                if (spriteY[i] < 0x1800) {
                    spriteY[i] += 0x40;
                }
                yOffset = -scrollY;
                break;
            case 9:
            case 10:
                if (spriteX[i] < 0x800) {
                    spriteX[i] += 0x40;
                }
                yOffset = -scrollY;
                break;
            case 11:
            case 12:
                if (spriteX[i] > 0xE800) {
                    spriteX[i] -= 0x40;
                }
                yOffset = -scrollY;
                break;
            case 15:
                spriteX[i] += 0x80;
                if (spriteStates[i] == 1) {
                    spriteX[i] += 0x100;
                }
                break;
            case 16:
                spriteX[i] += 0x80;
                break;
            case 21:
            case 22:
            case 23:
            case 24:
            case 25:
                spriteX[i] += 0x80;
                break;
            case 26:
            case 27:
                spriteX[i] += 0x80;
                break;
            case 28:
                switch (spriteStates[i]) {
                case 0:
                    spriteX[i] += 0x80;
                    break;
                case 1:
                    spriteX[i] += 0x80;
                    if (sprites[i]->animation == 0) {
                        sprite_set_animation(sprites[i], 1, 0);
                    } else if (sprites[i]->animation == 1) {
                        if (sprites[i]->animationComplete) {
                            sprite_set_animation(sprites[i], 2, 0);
                        }
                    } else if (sprites[i]->animation == 2) {
                        spriteX[i] += 0x80;
                    }
                    break;
                case 2:
                    if (sprites[i]->animation == 2) {
                        sprite_set_animation(sprites[i], 3, 0);
                    } else if (sprites[i]->animation == 3 && sprites[i]->animationComplete) {
                        sprite_set_animation(sprites[i], 4, 0);
                        sprites[i]->field_11_2 = 1;
                        REGISTERS->target1Bg0 = 0;
                        REGISTERS->target1Bg1 = 0;
                        REGISTERS->target1Bg2 = 0;
                        REGISTERS->target1Bg3 = 0;
                        REGISTERS->target1Obj = 0;
                        REGISTERS->target1Backdrop = 0;
                        REGISTERS->effect = BLEND_EFFECT_ALPHA;
                        REGISTERS->target2Bg0 = 1;
                        REGISTERS->target2Bg1 = 1;
                        REGISTERS->target2Bg2 = 1;
                        REGISTERS->target2Bg3 = 1;
                        REGISTERS->target2Obj = 0;
                        REGISTERS->target2Backdrop = 0;
                        REGISTERS->eva = 16;
                        REGISTERS->evb = 0;
                        fadeType = ENDING_FADE_SPRITE_OUT;
                        fadeTimer = fadeDuration = 60;
                    }
                    break;
                }
                break;
            case 39:
            case 40:
            case 41:
            case 42:
            case 43:
            case 44:
            case 45:
            case 46:
            case 47:
            case 48:
            case 49:
            case 50:
            case 51:
            case 52:
            case 53:
            case 54:
                yOffset = -scrollY;
                break;
            case 29:
            case 31:
            case 33:
                spriteX[i] += 0x100;
                break;
            case 30:
            case 32:
            case 34:
                spriteX[i] += 0x100;
                break;
            case 35:
            case 36:
            case 37:
            case 38:
                if (sprites[i]->animation != 0) {
                    if (sprites[i]->animationTicks / 16 == 1) {
                        MusicPlayerPlaySfx(198, -1);
                    } else if (sprites[i]->animationTicks / 16
                               == byte_83C0D98[sprites[i]->animation - 1]) {
                        MusicPlayerPlaySfx(199, -1);
                    }
                    if (sprites[i]->animationComplete) {
                        sprite_set_animation(sprites[i], 0, 0);
                    }
                }
                yOffset = -scrollY;
                break;
            case 17:
                spriteX[i] += 0x80;
                if (spriteStates[i] == 1) {
                    if (sprites[i]->animation == 0 || sprites[i]->animation == 3) {
                        sprite_set_animation(sprites[i], sprites[i]->animation + 1, 0);
                    } else if (sprites[i]->animation == 1 || sprites[i]->animation == 4) {
                        if (sprites[i]->animationComplete) {
                            sprite_set_animation(sprites[i], sprites[i]->animation + 1, 0);
                        }
                    }
                }
                break;
            case 18:
            case 19:
            case 20:
                spriteX[i] += 0x80;
                switch (spriteStates[i]) {
                case 0:
                    spriteX[i] -= 0x100;
                    break;
                case 1: {
                    u8 step = sprites[i]->animation % 3;

                    if (step == 0) {
                        sprite_set_animation(sprites[i], sprites[i]->animation + 1, 0);
                    } else if (step == 1) {
                        spriteY[i] += 0x40;
                        if (sprites[i]->animationComplete) {
                            sprite_set_animation(sprites[i], sprites[i]->animation + 1, 0);
                            sprites[i]->field_E = 0;
                        }
                    } else if (step == 2) {
                        spriteX[i] += 0x100;
                    }
                    break;
                }
                }
                break;
            case 13:
                switch (spriteStates[i]) {
                case 0:
                    spriteX[i] -= 0x40;
                    break;
                case 1:
                    break;
                case 2:
                    spriteX[i] += 0x80;
                    if (sprites[i]->animation == 0) {
                        sprite_set_animation(sprites[i], 1, 0);
                    } else if (sprites[i]->animation == 1 && sprites[i]->animationComplete) {
                        sprite_set_animation(sprites[i], 2, 0);
                    }
                    break;
                }
                break;
            case 14:
                switch (spriteStates[i]) {
                case 0:
                    spriteX[i] += 0xC0;
                    break;
                case 1:
                    if (sprites[i]->animation == 0) {
                        sprite_set_animation(sprites[i], 1, 0);
                    }
                    if (sprites[i]->animation == 1 && sprites[i]->animationComplete) {
                        sprite_set_animation(sprites[i], 2, 0);
                    }
                    break;
                case 2:
                    if (sprites[i]->animation == 2) {
                        sprite_set_animation(sprites[i], 3, 0);
                    }
                    if (sprites[i]->animation == 3 && sprites[i]->animationComplete) {
                        sprite_set_animation(sprites[i], 0, 0);
                    }
                    break;
                case 3:
                    spriteX[i] += 0x80;
                    if (sprites[i]->animation == 0) {
                        sprite_set_animation(sprites[i], 4, 0);
                    }
                    break;
                }
                break;
            }
            sprites[i]->xPosition = (spriteX[i] + xOffset) / 256;
            sprites[i]->yPosition = (spriteY[i] + yOffset) / 256;
        }
    }
}

// 0x081321B4
void EndingRenderer::update() {
    Ending* parent = (Ending*)parentProcess;
    SpriteContext* context;
    u16* oam;
    TimedObj* obj;
    OamNode* node;
    s32 i;

    sprites_draw();
    oam = gGameState.oamCursor;
    obj = parent->timedObjs;
    context = &gSpriteContext;
    node = context->field_38;
    for (i = 0; i < 48; i++, obj++) {
        if (obj->timer != 0) {
            obj->timer--;
            node->attr0 = obj->y;
            node->attr1 = obj->x;
            node->attr2 = (0x16 - (u8)(obj->timer / 6)) | OAM_PALETTE(1);
            node->unused = 0;
            node->sortKey = 1;
            node = node->next;
        }
    }
    context->field_38 = node;
    gOamNodesSort(gSpriteContext.oamNodes, gSpriteContext.oamNodes + OAM_NODE_COUNT - 1);
    oam = gOamNodesCopy(gSpriteContext.oamNodes, oam);
    gGameState.oamCursor = oam;
}

// Scrolls BG0, and BG1 and BG2 in four horizontal bands. Sets up DMA 0 to write their offsets at each
// H-blank.
void sub_81322D8() {
    ScanlineScroll* line;
    vu32* dma;
    u8 y;
    s32 i;

    if (word_300100E == 0) {
        word_300100C += 0x80;
        BUFFER_REG_BG0VOFS = (word_300100C >> 8) - 0x90;
    }
    REG_DMA0CNT_H = 0;
    if (dword_3001008->isScrolling) {
        if (!dword_3001008->isFast) {
            dword_3001008->offsets[0] -= 0x40;
            dword_3001008->offsets[1] -= 0x20;
        } else {
            dword_3001008->offsets[0] -= 0x80;
            dword_3001008->offsets[1] -= 0x40;
            dword_3001008->offsets[2] -= 0x80;
            dword_3001008->offsets[3] -= 0x100;
        }
    }

    y = 0;
    line = dword_3001008->lines;
    for (i = 0; i < 4; i++) {
        u16 offset = dword_3001008->offsets[i] / 256;
        u16 bg1Hofs = dword_3001008->affectsBg1 ? offset : BUFFER_REG_BG1HOFS;
        u16 bg2Hofs = dword_3001008->affectsBg2 ? offset : BUFFER_REG_BG2HOFS;
        s16 last = byte_83C8345[i] - dword_3001008->yOffset;

        for (; y <= last; y++, line++) {
            line->bg1Hofs = bg1Hofs;
            line->bg1Vofs = BUFFER_REG_BG1VOFS;
            line->bg2Hofs = bg2Hofs;
            line->bg2Vofs = BUFFER_REG_BG2VOFS;
        }
    }
    for (; y < 160; y++, line++) {
        line->bg1Hofs = BUFFER_REG_BG1HOFS;
        line->bg1Vofs = BUFFER_REG_BG1VOFS;
        line->bg2Hofs = BUFFER_REG_BG2HOFS;
        line->bg2Vofs = BUFFER_REG_BG2VOFS;
    }

    REG_BG1HOFS = dword_3001008->lines[0].bg1Hofs;
    REG_BG1VOFS = dword_3001008->lines[0].bg1Vofs;
    REG_BG2HOFS = dword_3001008->lines[0].bg2Hofs;
    REG_BG2VOFS = dword_3001008->lines[0].bg2Vofs;
    dma = (vu32*)REG_ADDR_DMA0;
    dma[0] = (u32)&dword_3001008->lines[1];
    dma[1] = REG_ADDR_BG1HOFS;
    dma[2] = (DMA_ENABLE | DMA_START_HBLANK | DMA_32BIT | DMA_REPEAT | DMA_DEST_RELOAD) << 16
             | sizeof(ScanlineScroll) / 4;
}

// 0x08132474
Ending::~Ending() {
    sprite_context_release();
    operator delete(textCode);
    operator delete(textPrinter);
    if (textBuffer != NULL) {
        operator delete[](textBuffer);
    }
    operator delete(dword_3001008);
    if (panm != NULL) {
        sub_81166AC(panm, 3);
    }
    if (map != NULL) {
        sub_805DA1C(map, 3);
    }
    if (renderer != NULL) {
        delete renderer;
    }
}
