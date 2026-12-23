#pragma implementation "title_screen.h"

#include "global.h"
#include "common.h"
#include "main.h"
#include "background_task.h"
#include "decompress.h"
#include "sprite.h"
#include "heap.h"
#include "game_mode.h"
#include "menu/load_menu.h"
#include "multiplayer_serial.h"
#include "title_screen.h"
#include "options_menu.h"
#include "music_player.h"
#include "menu/text081233B4.h"

// Number of horizontal bands the sky (BG1) scrolls in.
#define SKY_BAND_COUNT 5

// Horizontal scroll of the title screen sky (BG1), which moves in SKY_BAND_COUNT bands at different
// speeds. Heap label "ORST".
struct TitleScreenSkyScroll {
    s32 bandScroll[SKY_BAND_COUNT]; // BG1HOFS of each band, with 8 fractional bits
    u16 lineScroll[DISPLAY_HEIGHT]; // BG1HOFS of each scanline, for the HBlank DMA
};

u8 dNintendoLogoTiles[] ALIGNED(4) = {
#include "assets/title_screen/nintendo_logo.4bpp.mlz.inc"
};

u8 dNintendoLogoTilemap[] ALIGNED(4) = {
#include "assets/title_screen/nintendo_logo_tilemap.bin.inc"
};

u16 dNintendoLogoPalette[] ALIGNED(4) = {
#include "assets/title_screen/nintendo_logo.gbapal.inc"
};

u8 dAlphaDreamLogoTiles[] ALIGNED(4) = {
#include "assets/title_screen/alphadream_logo.4bpp.mlz.inc"
};

u8 dAlphaDreamLogoTilemap[] ALIGNED(4) = {
#include "assets/title_screen/alphadream_logo_tilemap.bin.inc"
};

u16 dAlphaDreamLogoPalette[] ALIGNED(4) = {
#include "assets/title_screen/alphadream_logo.gbapal.inc"
};

u8 dTitleScreenBackgroundTiles[] ALIGNED(4) = {
#include "assets/title_screen/background.4bpp.mlz.inc"
};

u8 dMarioAndLuigiLogoTiles[] ALIGNED(4) = {
#include "assets/title_screen/mario_and_luigi_logo.8bpp.mlz.inc"
};

u8 dTitleScreenCopyrightTilemap[] ALIGNED(4) = {
#include "assets/title_screen/copyright_tilemap.bin.inc"
};

u8 dTitleScreenSkyTilemap[] ALIGNED(4) = {
#include "assets/title_screen/sky_tilemap.bin.inc"
};

// The file the developers' tool saved the affine tile map as ("IS-ASC03"): the 32x32 map, followed
// by tagged chunks (CLRF, LINK to "BG_op12.acg", CMNT, CLRC, MODE, VER, END). The game copies
// the whole file into VRAM.
u8 dMarioAndLuigiLogoTilemap[] ALIGNED(4) = {
#include "assets/title_screen/mario_and_luigi_logo_tilemap.bin.inc"
};

u16 dTitleScreenPalette[] ALIGNED(4) = {
#include "assets/title_screen/palette.gbapal.inc"
};

u16 dTitleScreenPaletteGameBoyPlayer[] ALIGNED(4) = {
#include "assets/title_screen/palette_gbp.gbapal.inc"
};

// Sprite id and useTileMap of each TitleScreenSprites sprite.
u16 dTitleScreenSprites[] = {
    SPRITE_ID(SPRITE_BANK_TITLE_AND_ENDING, 5),  1, // TS_SPRITE_PRESS_START_TEXT
    SPRITE_ID(SPRITE_BANK_TITLE_AND_ENDING, 1),  0, // TS_SPRITE_BEAN_POINTER
    SPRITE_ID(SPRITE_BANK_TITLE_AND_ENDING, 11), 0, // TS_SPRITE_ML_GAME_TEXT
    SPRITE_ID(SPRITE_BANK_TITLE_AND_ENDING, 11), 0, // TS_SPRITE_MB_GAME_TEXT
    SPRITE_ID(SPRITE_BANK_TITLE_AND_ENDING, 11), 0, // TS_SPRITE_OPTIONS_TEXT
    SPRITE_ID(SPRITE_BANK_TITLE_AND_ENDING, 0),  1, // TS_SPRITE_SUITCASE
    SPRITE_ID(SPRITE_BANK_TITLE_AND_ENDING, 1),  0, // TS_SPRITE_LICENSE_TEXT
    SPRITE_ID(SPRITE_BANK_TITLE_AND_ENDING, 2),  1, // TS_SPRITE_SUITCASE_VISUAL
    SPRITE_ID(SPRITE_BANK_TITLE_AND_ENDING, 10), 0, // TS_SPRITE_SS_TEXT
};

// Last scanline of each sky band.
u8 dSkyScrollBandEnds[SKY_BAND_COUNT] = { 15, 63, 95, 111, 158 };

// State the title screen enters after fading in, per entryStateIdx.
u8 dTitleScreenEntryStates[] = { TS_STATE_TITLE_ANIMATION, TS_STATE_PRESS_START_SHOW,
                                 TS_STATE_GAME_SELECT };

// Scale x and y per step of mlTextProgression.
s16 dMarioAndLuigiTextScales[] = {
    256, 256, 261, 250, 266, 245, 271, 240, 276, 235, 281, 230, 284, 227, 286, 225, 289,
    222, 286, 225, 284, 227, 281, 230, 276, 235, 271, 240, 266, 245, 261, 250, 256, 256,
};

// Scale x and y per step of ssTextProgression.
s16 dSuperstarSagaTextScales[] = {
    256, 256, 261, 250, 266, 245, 271, 240, 276, 235, 281, 230, 284, 227, 286, 225, 289,
    222, 286, 225, 284, 227, 281, 230, 276, 235, 271, 240, 266, 245, 261, 250, 256, 256,
};

// Scale x and y per step of nTextProgression.
s16 dLicenseTextScales[] = {
    256, 256, 261, 250, 266, 245, 271, 240, 276, 235, 281, 230, 284, 227, 286, 225, 289,
    222, 286, 225, 284, 227, 281, 230, 276, 235, 271, 240, 266, 245, 261, 250, 256, 256,
};

// Y positions of the Mario Bros. top score and score digits, which follow the suitcase contents,
// indexed by its sprite's field_22 - 10.
s16 dMarioBrosTopScoreY[] = { 175, 168, 162, 153, 148, 140, 138, 139 };
s16 dMarioBrosScoreY[] = { 175, 168, 162, 153, 148, 140, 139, 140 };

struct TitleScreenSkyScroll* gTitleScreenSkyScroll;

CompanyIntro::CompanyIntro(u8 priority, char* label) : Process(priority, label) {
    Process* renderer;
    void* cgdw;
    struct struc_203FFF8* v11;

    BUFFER_BACKDROP_COLOR = RGB_WHITE;
    gGameState.field_2 = 1;
    BUFFER_REG_DISPCNT = 0;
    sub_8017E34();

    renderer = new (0, "OPDR", 0) CompanyIntroRenderer(8, "OPDR");
    opdr = renderer;
    renderer->parentProcess = this;

    gBackgroundTask = NULL;
    sprite_context_init(0, 0, 0, 0x80);
    gSpriteContext.field_0_2 = 1;

    mario = sprite_create(SPRITE_BANK_FIELD_CHARACTERS, SPRITE_ID(SPRITE_BANK_FIELD_BROTHERS, 1));
    sprite_set_animation(mario, 12);
    mario->xPosition = 80;
    mario->yPosition = -35;
    mario->hFlip = true;

    luigi = sprite_create(SPRITE_BANK_FIELD_CHARACTERS, SPRITE_ID(SPRITE_BANK_FIELD_BROTHERS, 2));
    sprite_set_animation(luigi, 12);
    luigi->xPosition = 160;
    luigi->yPosition = -35;

    alphaDreamLogo = sprite_create(SPRITE_BANK_OBJECTS, SPRITE_ID(SPRITE_BANK_OBJECTS, 335));
    sprite_set_animation(alphaDreamLogo, 0);
    alphaDreamLogo->xPosition = 120;
    alphaDreamLogo->yPosition = 74;

    sub_80213A0(SPRITE_BANK_FIELD_BROTHERS, SPRITE_ID(SPRITE_BANK_FIELD_BROTHERS, 13), -1, 1);
    sub_80213A0(SPRITE_BANK_FIELD_BROTHERS, SPRITE_ID(SPRITE_BANK_FIELD_BROTHERS, 14), -1, 1);
    xPosMario = 20480;
    yPosMario = -8960;
    xPosLuigi = 40960;
    yPosLuigi = -8960;

    cgdw = new (1, "CGDW", 0) u8[0x8000];
    gDecompress(dNintendoLogoTiles, cgdw);
    CpuFastCopy(cgdw, (void*)BG_CHAR_ADDR(2), getDecompressedSize(dNintendoLogoTiles));
    CpuFastCopy(dNintendoLogoTilemap, (void*)BG_SCREEN_ADDR(28), sizeof(dNintendoLogoTilemap));
    CpuFastFill(0, (void*)(BG_SCREEN_ADDR(28) + sizeof(dNintendoLogoTilemap)),
                BG_SCREEN_SIZE - sizeof(dNintendoLogoTilemap));
    gDecompress(dAlphaDreamLogoTiles, cgdw);
    CpuFastCopy(cgdw, (void*)BG_CHAR_ADDR(3), getDecompressedSize(dAlphaDreamLogoTiles));
    CpuFastCopy(dAlphaDreamLogoTilemap, (void*)BG_SCREEN_ADDR(29), sizeof(dAlphaDreamLogoTilemap));
    operator delete(cgdw);

    gBackgroundTask = runDecompressJobs;

    v11 = Class_81233B4::sub_81251DC();
    stru_203FFF8.field_0 = v11->field_0;
    stru_203FFF8.field_4 = v11->field_4;
    stru_203FFF8.field_7_0 = 0;
    stru_203FFF8.field_7_2 = dword_3000FFC->field_8_3;
    stru_203FFF8.field_7_3 = dword_3000FFC->field_8_5;
    stru_203FFF8.field_7_4 = dword_3000FFC->field_8_0;
    stru_203FFF8.field_7_7 = gGameState.isGameBoyPlayer;

    BUFFER_REG_BG0CNT = BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(28);
    BUFFER_REG_BG0HOFS = 0;
    BUFFER_REG_BG0VOFS = 99;

    verticalOffset = 25344;
    CpuFastCopy(dNintendoLogoPalette, (void*)BUFFER_BG_PLTT, sizeof(dNintendoLogoPalette));
    BUFFER_BACKDROP_COLOR = RGB_WHITE;
    gGameState.field_2 = 0xFFFF;

    sprite_show(mario);
    sprite_show(luigi);

    velocity = 0;
    acceleration = 117;
    flags = 1;
    state = 0;

    BUFFER_REG_DISPCNT = DISPCNT_MODE_0 | DISPCNT_OBJ_1D_MAP | DISPCNT_BG0_ON | DISPCNT_OBJ_ON;
}

inline CompanyIntro::~CompanyIntro() {
    sprite_context_release();

    if (opdr) {
        delete opdr;
    }
}

void CompanyIntro::update() {
    switch (state) {
        case 0:
            yPosMario += velocity;
            yPosLuigi += velocity;
            verticalOffset -= velocity;
            velocity = velocity + acceleration;
            if (verticalOffset <= 0) {
                brightness = 16;
                verticalOffset = 0;
                velocity = -1324;
                MusicPlayerPlaySfx(134, -1);
                state = 1;
            }
            break;

        case 1:
            if (brightness > 10) {
                verticalOffset ^= 512;
            } else {
                verticalOffset ^= 256;
            }
            brightness--;
            if (brightness == 0) {
                brightness = 100;
                BUFFER_REG_BG0VOFS = 0;
                state = 2;
            }
            break;

        case 2:
            if (brightness == 80) {
                MusicPlayerPlaySfx(221, -1);
            }
            brightness--;
            if (brightness == 0) {
                brightness = 16;
                BUFFER_REG_BLDCNT = BLDCNT_TGT1_ALL | BLDCNT_EFFECT_LIGHTEN;
                BUFFER_REG_BLDY = 0;
                state = 3;
            }
            break;

        case 3:
            brightness--;
            BUFFER_REG_BLDY = 16 - brightness;
            if (brightness == 0) {
                sprite_hide(mario);
                sprite_hide(luigi);
                CpuFastCopy(dAlphaDreamLogoPalette, (void*)BUFFER_BG_PLTT,
                            sizeof(dAlphaDreamLogoPalette));
                gGameState.field_2 = 0xFFFF;
                BUFFER_REG_BG0CNT = BGCNT_CHARBASE(3) | BGCNT_SCREENBASE(29);
                sprite_show(alphaDreamLogo);
                alphaDreamLogo->paused = true;
                brightness = 16;
                state = 4;
            }
            break;

        case 4:
            brightness--;
            BUFFER_REG_BLDY = brightness;
            if (gGameState.rawInput.pressed & (A_BUTTON | B_BUTTON | START_BUTTON)) {
                brightness = 16 - brightness;
                state = 6;
            } else if (brightness == 0) {
                brightness = 120;
                alphaDreamLogo->paused = false;
                alphaDreamLogo->animationEndAction = ANIMATION_END_STOP;
                state = 5;
            }
            break;

        case 5:
            if ((gGameState.rawInput.pressed & (A_BUTTON | B_BUTTON | START_BUTTON)) == 0) {
                brightness--;
                if (brightness != 0) {
                    break;
                }
            }
            brightness = 16;
            state = 6;
            break;

        case 6:
            brightness--;
            BUFFER_REG_BLDY = 16 - brightness;
            if (brightness == 0) {
                delete this;
                new (0, "OPEN", 0) TitleScreen(8, "OPEN", 0);
                return;
            }
            break;
    }

    if (state < 3) {
        if (state != 0 && flags) {
            xPosMario -= 384;
            xPosLuigi += 384;
            yPosMario += velocity;
            yPosLuigi += velocity;
            velocity += acceleration;
            if (yPosMario >= 24064) {
                bool32 temp;
                yPosMario = 24064;
                yPosLuigi = 24064;
                sprite_change(mario, 2, SPRITE_ID(SPRITE_BANK_FIELD_BROTHERS, 13));
                sprite_set_animation(mario, 0);
                sprite_show(mario);
                temp = mario->hFlip;
                temp ^= 1;
                mario->hFlip = temp;
                mario->animationEndAction = ANIMATION_END_STOP;

                sprite_change(luigi, 2, SPRITE_ID(SPRITE_BANK_FIELD_BROTHERS, 14));
                sprite_set_animation(luigi, 0);
                sprite_show(luigi);
                luigi->animationEndAction = ANIMATION_END_STOP;
                flags = 0;
            }
        }
        BUFFER_REG_BG0VOFS = verticalOffset / 256;
        mario->xPosition = xPosMario / 256;
        mario->yPosition = yPosMario / 256;
        luigi->xPosition = xPosLuigi / 256;
        luigi->yPosition = yPosLuigi / 256;
    }

    sprites_update();
}

inline void CompanyIntroRenderer::update() {
    u16* oam = gGameState.oamCursor;

    sprites_draw();

    gOamNodesSort(gSpriteContext.oamNodes, gSpriteContext.oamNodes + OAM_NODE_COUNT - 1);
    oam = gOamNodesCopy(gSpriteContext.oamNodes, oam);

    gGameState.oamCursor = oam;
}

TitleScreen::TitleScreen(u8 priority, char* label, int selection) : Process(priority, label) {
    struct struc_203FFF8* v5;
    void* cgdw;
    u32 i;

    BUFFER_BACKDROP_COLOR = RGB_WHITE;
    gGameState.field_2 = 1;
    BUFFER_REG_DISPCNT = 0;
    sub_8017E34();
    gGameState.rawInput.repeatInterval = 8;

    v5 = Class_81233B4::sub_81251DC();
    stru_203FFF8.field_0 = v5->field_0;
    stru_203FFF8.field_4 = v5->field_4;
    stru_203FFF8.field_7_0 = 0;
    stru_203FFF8.field_7_2 = dword_3000FFC->field_8_3;
    stru_203FFF8.field_7_3 = dword_3000FFC->field_8_5;
    stru_203FFF8.field_7_4 = dword_3000FFC->field_8_0;
    stru_203FFF8.field_7_7 = gGameState.isGameBoyPlayer;

    gTitleScreenSkyScroll = new (0, "ORST", 1) TitleScreenSkyScroll;
    mbsv =
        new (0, "OPDR", 0) MarioBrosScoreVisual(8, "OPDR", stru_203FFF8.field_0, stru_203FFF8.field_4);
    mbsv->parentProcess = this;

    this->selection = selection != 0 ? selection - 1 : 0;
    suitcaseVisualState = TS_SV_STATE_APPEAR;
    brightness = 16;
    isSkippingSuitcaseAnim = 0;
    skipSuitcaseAnim = 1;
    states[TS_ITEM_SUITCASE] = TS_ITEM_SC_STATE_FALLING;
    for (i = TS_ITEM_ML_LOGO; i < TS_ITEM_COUNT; i++) {
        states[i] = -1;
    }

    gBackgroundTask = NULL;

    cgdw = new (1, "CGDW", 0) u8[0x8000];
    gDecompress(dTitleScreenBackgroundTiles, cgdw);
    CpuFastCopy(cgdw, (void*)BG_CHAR_ADDR(0), getDecompressedSize(dTitleScreenBackgroundTiles));
    gDecompress(dMarioAndLuigiLogoTiles, cgdw);
    CpuFastCopy(cgdw, (void*)BG_CHAR_ADDR(1), getDecompressedSize(dMarioAndLuigiLogoTiles));
    CpuFastCopy(dTitleScreenCopyrightTilemap, (void*)BG_SCREEN_ADDR(24),
                sizeof(dTitleScreenCopyrightTilemap));
    CpuFastCopy(dTitleScreenSkyTilemap, (void*)BG_SCREEN_ADDR(26), sizeof(dTitleScreenSkyTilemap));
    CpuFastCopy(dMarioAndLuigiLogoTilemap, (void*)BG_SCREEN_ADDR(25),
                sizeof(dMarioAndLuigiLogoTilemap));
    operator delete(cgdw);
    sprite_context_init(0, 0, 0, 0);

    for (i = 0; i < 9; i++) {
        sprites[i] = sprite_create(SPRITE_BANK_FIELD_BROTHERS, dTitleScreenSprites[i * 2],
                                   dTitleScreenSprites[i * 2 + 1]);
        sprite_set_animation(sprites[i], 0);
    }

    if (selection == 0) {
        xPosSuitcase = 30720;
        yPosSuitcase = 0;
        yVelocitySuitcase = 512;
        sprite_set_animation(sprites[TS_SPRITE_SUITCASE], 0, 0);
        sprites[TS_SPRITE_SUITCASE]->xPosition = 120;
        sprites[TS_SPRITE_SUITCASE]->yPosition = 0;
        sprites[TS_SPRITE_SUITCASE]->priority0 = 0;
        sprites[TS_SPRITE_SUITCASE]->priority1 = 1;
        sprites[TS_SPRITE_SUITCASE]->field_E = 2;
        sprite_show(sprites[TS_SPRITE_SUITCASE]);
    } else {
        prepareGameSelect(selection);
    }

    gBackgroundTask = runDecompressJobs;

    BUFFER_REG_BLDCNT = BLDCNT_TGT1_ALL | BLDCNT_EFFECT_LIGHTEN;
    BUFFER_REG_BLDY = 16;
    BUFFER_REG_BG0CNT = BGCNT_PRIORITY(2) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(24);
    BUFFER_REG_BG1CNT = BGCNT_PRIORITY(3) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(26) | BGCNT_TXT512x256;
    BUFFER_REG_BG2CNT = BGCNT_PRIORITY(0) | BGCNT_CHARBASE(1) | BGCNT_256COLOR | BGCNT_SCREENBASE(25)
                        | BGCNT_AFF256x256;
    BUFFER_REG_BG0HOFS = 0;
    BUFFER_REG_BG0VOFS = 0;
    BUFFER_REG_BG1HOFS = 0;
    BUFFER_REG_BG1VOFS = 0;

    CpuFastCopy(gGameState.isGameBoyPlayer == false ? dTitleScreenPalette
                                                    : dTitleScreenPaletteGameBoyPlayer,
                (void*)BUFFER_BG_PLTT, sizeof(dTitleScreenPalette));

    BUFFER_BACKDROP_COLOR = RGB_WHITE;
    gGameState.field_2 = 0xFFFF;
    gGameState.field_0 = 0xFFFF;
    runtime_install_interrupt_callback(2, title_screen_scroll_sky_vblank);
    MusicPlayerPlayBgm(0, 41, -1);

    if (selection == 0) {
        entryStateIdx = 0;
        BUFFER_REG_DISPCNT |= DISPCNT_MODE_1 | DISPCNT_OBJ_1D_MAP | DISPCNT_BG1_ON | DISPCNT_OBJ_ON;
    } else {
        entryStateIdx = 2;
        BUFFER_REG_DISPCNT |= DISPCNT_MODE_1 | DISPCNT_OBJ_1D_MAP | DISPCNT_BG0_ON | DISPCNT_BG1_ON
                              | DISPCNT_BG2_ON | DISPCNT_OBJ_ON;
    }
}

inline TitleScreen::~TitleScreen() {
    DmaStop(0);
    runtime_install_interrupt_callback(2, 0);

    if (mbsv) {
        delete mbsv;
    }

    delete gTitleScreenSkyScroll;

    sprite_context_release();

    BUFFER_BACKDROP_COLOR = RGB_WHITE;
    gGameState.field_2 |= 1;
    BUFFER_REG_DISPCNT = 0;
    gGameState.rawInput.repeatInterval = 2;

    sub_8017E34();
}

void TitleScreen::preparePressStart() {
    sprite_hide(sprites[TS_SPRITE_LICENSE_TEXT]);

    sprite_set_animation(sprites[TS_SPRITE_SS_TEXT], 0, 0);
    sprites[TS_SPRITE_SS_TEXT]->xPosition = 121;
    sprites[TS_SPRITE_SS_TEXT]->yPosition = 80;
    sprites[TS_SPRITE_SS_TEXT]->xScale = 256;
    sprites[TS_SPRITE_SS_TEXT]->yScale = 256;
    sprites[TS_SPRITE_SS_TEXT]->priority0 = 0;
    sprites[TS_SPRITE_SS_TEXT]->priority1 = 0;
    sprites[TS_SPRITE_SS_TEXT]->field_E = 2;
    sprite_show(sprites[TS_SPRITE_SS_TEXT]);

    sprite_set_animation(sprites[TS_SPRITE_SUITCASE], 2, 0);
    sprites[TS_SPRITE_SUITCASE]->xPosition = 120;
    sprites[TS_SPRITE_SUITCASE]->yPosition = 140;
    sprites[TS_SPRITE_SUITCASE]->priority0 = 0;
    sprites[TS_SPRITE_SUITCASE]->priority1 = 1;
    sprites[TS_SPRITE_SUITCASE]->field_E = 2;
    sprites[TS_SPRITE_SUITCASE]->paused = true;
    sprite_show(sprites[TS_SPRITE_SUITCASE]);

    xPosSuitcase = 30720;
    yPosSuitcase = 35840;
    skipSuitcaseAnim = false;

    BUFFER_REG_BG2HOFS = 0;
    BUFFER_REG_BG2VOFS = 0;
    BUFFER_REG_BG2PA = 256;
    BUFFER_REG_BG2PB = 0;
    BUFFER_REG_BG2PC = 0;
    BUFFER_REG_BG2PD = 256;
    BUFFER_REG_BG2X = 0;
    BUFFER_REG_BG2Y = 0;
    BUFFER_REG_BG0CNT = BGCNT_PRIORITY(2) | BGCNT_SCREENBASE(24);
    BUFFER_REG_BG0HOFS = 0;
    BUFFER_REG_BG0VOFS = 0;
    BUFFER_REG_DISPCNT |= DISPCNT_BG0_ON;

    mlTextPosY = 0;
    mlTextScaleX = 256;
    mlTextScaleY = 256;
    states[TS_ITEM_SUITCASE] = -1;
}

void TitleScreen::prepareGameSelect(int selection) {
    int i;

    sprite_hide(sprites[TS_SPRITE_LICENSE_TEXT]);
    sprite_hide(sprites[TS_SPRITE_PRESS_START_TEXT]);

    for (i = 0; i < 3; i++) {
        sprite_set_animation(sprites[TS_SPRITE_ML_GAME_TEXT + i], 3 + i, 0);
        sprites[TS_SPRITE_ML_GAME_TEXT + i]->xPosition = 180;
        sprites[TS_SPRITE_ML_GAME_TEXT + i]->yPosition = 100 + i * 20;
        sprite_show(sprites[TS_SPRITE_ML_GAME_TEXT + i]);
    }

    sprite_set_animation(sprites[TS_SPRITE_BEAN_POINTER], 13, 0);
    sprites[TS_SPRITE_BEAN_POINTER]->xPosition = 112;
    sprites[TS_SPRITE_BEAN_POINTER]->yPosition = 92 + 20 * this->selection;
    sprite_show(sprites[TS_SPRITE_BEAN_POINTER]);

    sprite_set_animation(sprites[TS_SPRITE_SS_TEXT], 0, 0);
    sprites[TS_SPRITE_SS_TEXT]->xPosition = 121;
    sprites[TS_SPRITE_SS_TEXT]->yPosition = 80;
    sprites[TS_SPRITE_SS_TEXT]->xScale = 256;
    sprites[TS_SPRITE_SS_TEXT]->yScale = 256;
    sprites[TS_SPRITE_SS_TEXT]->priority0 = 0;
    sprites[TS_SPRITE_SS_TEXT]->priority1 = 0;
    sprites[TS_SPRITE_SS_TEXT]->field_E = 2;
    sprite_show(sprites[TS_SPRITE_SS_TEXT]);

    sprite_set_animation(sprites[TS_SPRITE_SUITCASE], 4, 0);
    sprites[TS_SPRITE_SUITCASE]->xPosition = 64;
    sprites[TS_SPRITE_SUITCASE]->yPosition = 140;
    sprites[TS_SPRITE_SUITCASE]->priority0 = 0;
    sprites[TS_SPRITE_SUITCASE]->priority1 = 1;
    sprites[TS_SPRITE_SUITCASE]->field_E = 2;
    sprite_show(sprites[TS_SPRITE_SUITCASE]);

    sprite_set_animation(sprites[TS_SPRITE_SUITCASE_VISUAL], 3 * (selection - 1) + 1, 0);
    sprites[TS_SPRITE_SUITCASE_VISUAL]->xPosition = 64;
    sprites[TS_SPRITE_SUITCASE_VISUAL]->yPosition = 140;
    sprites[TS_SPRITE_SUITCASE_VISUAL]->priority0 = 1;
    sprites[TS_SPRITE_SUITCASE_VISUAL]->field_E = 1;
    sprite_show(sprites[TS_SPRITE_SUITCASE_VISUAL]);

    suitcaseVisualState = TS_SV_STATE_IDLE;

    off_839EC80[0x01] |= 0x20;
    off_839EC80[0x40] = 0xF0;
    off_839EC80[0x41] = 0x00;
    off_839EC80[0x44] = 0xA0;
    off_839EC80[0x45] = 0x90;

    off_839EC80[0x48] |= 1;
    off_839EC80[0x48] |= 2;
    off_839EC80[0x48] |= 4;
    off_839EC80[0x48] |= 8;
    *(s8*)&off_839EC80[0x48] &= 0xEF;
    off_839EC80[0x48] |= 0x20;

    off_839EC80[0x4A] |= 1;
    off_839EC80[0x4A] |= 2;
    off_839EC80[0x4A] |= 4;
    off_839EC80[0x4A] |= 8;
    off_839EC80[0x4A] |= 0x10;
    off_839EC80[0x4A] |= 0x20;

    BUFFER_REG_BG2HOFS = 0;
    BUFFER_REG_BG2VOFS = 0;
    BUFFER_REG_BG2PA = 256;
    BUFFER_REG_BG2PB = 0;
    BUFFER_REG_BG2PC = 0;
    BUFFER_REG_BG2PD = 256;
    BUFFER_REG_BG2X = 0;
    BUFFER_REG_BG2Y = 0;

    mlTextPosY = 0;
    mlTextScaleX = 256;
    mlTextScaleY = 256;

    multiplayer_serial_enable();
}

/**
 * VBlank callback of the title screen: moves the sky bands and sets up an HBlank DMA that gives
 * every scanline of BG1 the scroll of its band.
 */
void title_screen_scroll_sky_vblank(void) {
    u16* lineScroll;
    s32 band;
    u8 line;
    u16 scroll;
    u8 lastLine;
    vu16* bg1hofs;
    struct TitleScreenSkyScroll* sky;
    vu32* dma;

    // Move the sky bands to the left, each at its own speed. The bottom band stays in place.
    gTitleScreenSkyScroll->bandScroll[0] -= 0x40;
    gTitleScreenSkyScroll->bandScroll[1] -= 0x80;
    gTitleScreenSkyScroll->bandScroll[2] -= 0x40;
    gTitleScreenSkyScroll->bandScroll[3] -= 0x20;

    // Give every scanline the scroll of the band it is in.
    line = 0;
    lineScroll = gTitleScreenSkyScroll->lineScroll;
    band = 0;
    do {
        scroll = gTitleScreenSkyScroll->bandScroll[band] / 256;
        lastLine = dSkyScrollBandEnds[band];
        while (line <= lastLine) {
            *lineScroll = scroll;
            line++;
            lineScroll++;
        }
        band++;
    } while (band < SKY_BAND_COUNT);

    // Scroll line 0 now, and let an HBlank DMA scroll each following line.
    bg1hofs = (vu16*)REG_ADDR_BG1HOFS;
    sky = gTitleScreenSkyScroll;
    *bg1hofs = sky->lineScroll[0];
    dma = (vu32*)REG_ADDR_DMA0;
    REG_DMA0CNT_H = 0;
    dma[0] = (u32)&sky->lineScroll[1];
    dma[1] = (u32)bg1hofs;
    dma[2] = ((DMA_ENABLE | DMA_START_HBLANK | DMA_REPEAT | DMA_DEST_FIXED | DMA_16BIT) << 16) | 1;
}

void TitleScreen::update() {
    int i, j;

    sprites_update();

    switch (state) {
        case TS_STATE_FADE_IN:
            brightness--;
            BUFFER_REG_BLDY = brightness;
            if (brightness == 0) {
                state = dTitleScreenEntryStates[entryStateIdx];
                if (state == TS_STATE_PRESS_START_SHOW) {
                    brightness = 60;
                }
            }
            break;

        case TS_STATE_TITLE_ANIMATION:
            for (i = 0; i < TS_ITEM_COUNT; i++) {
                if (states[i] < 0) {
                    continue;
                }

                switch (i) {
                    case TS_ITEM_SUITCASE:
                        switch (states[TS_ITEM_SUITCASE]) {
                            case TS_ITEM_SC_STATE_FALLING:
                                yPosSuitcase += yVelocitySuitcase;
                                yVelocitySuitcase += 32;
                                if (yPosSuitcase > 35839) {
                                    yPosSuitcase = 35840;
                                    sprite_set_animation(sprites[TS_SPRITE_SUITCASE], 1, 0);
                                    sprites[TS_SPRITE_SUITCASE]->animationEndAction =
                                        ANIMATION_END_STOP;
                                    states[TS_ITEM_SUITCASE] = TS_ITEM_SC_STATE_HIT_GROUND;
                                }
                                break;

                            case TS_ITEM_SC_STATE_HIT_GROUND:
                                if (sprites[TS_SPRITE_SUITCASE]->animationComplete) {
                                    sprite_set_animation(sprites[TS_SPRITE_SUITCASE], 2, 0);
                                    sprites[TS_SPRITE_SUITCASE]->animationEndAction =
                                        ANIMATION_END_STOP;
                                    states[TS_ITEM_SUITCASE] = TS_ITEM_SC_STATE_FALL_OVER;
                                }
                                break;

                            case TS_ITEM_SC_STATE_FALL_OVER:
                                if (sprites[TS_SPRITE_SUITCASE]->animationComplete) {
                                    sprite_set_animation(sprites[TS_SPRITE_SUITCASE], 3, 0);
                                    sprites[TS_SPRITE_SUITCASE]->animationEndAction =
                                        ANIMATION_END_STOP;
                                    states[TS_ITEM_SUITCASE] = TS_ITEM_SC_STATE_OPEN;
                                }
                                break;

                            case TS_ITEM_SC_STATE_OPEN:
                                if (sprites[TS_SPRITE_SUITCASE]->animationComplete) {
                                    sprite_set_animation(sprites[TS_SPRITE_SUITCASE], 4, 0);
                                    BUFFER_REG_DISPCNT |= DISPCNT_BG2_ON;
                                    mlTextProgression = 2560;
                                    mlTextPosY = 37120;
                                    mlTextScaleX = 51;
                                    mlTextScaleY = 51;
                                    mlTextAffineSrc.texX = 30720;
                                    mlTextAffineSrc.texY = 0x4000;
                                    mlTextAffineSrc.scrX = 120;
                                    mlTextAffineSrc.scrY = 64;
                                    mlTextAffineSrc.sx = 256;
                                    mlTextAffineSrc.sy = 256;
                                    mlTextAffineSrc.alpha = 0;
                                    states[TS_ITEM_SUITCASE] = TS_ITEM_SC_STATE_OPEN_WAIT;
                                    states[TS_ITEM_ML_LOGO] = 0;
                                    timer = 0;
                                }
                                break;

                            case TS_ITEM_SC_STATE_OPEN_WAIT:
                                if (timer < 0xFFFF) {
                                    switch (timer) {
                                        case 32:
                                            ssTextProgression = 2470;
                                            ssTextPosY = 37376;
                                            ssTextScaleX = 51;
                                            ssTextScaleY = 51;
                                            sprite_set_animation(sprites[TS_SPRITE_SS_TEXT], 0, 0);
                                            sprites[TS_SPRITE_SS_TEXT]->xPosition = 121;
                                            sprites[TS_SPRITE_SS_TEXT]->yPosition = 146;
                                            sprites[TS_SPRITE_SS_TEXT]->xScale = 51;
                                            sprites[TS_SPRITE_SS_TEXT]->yScale = 51;
                                            sprites[TS_SPRITE_SS_TEXT]->priority0 = 1;
                                            sprites[TS_SPRITE_SS_TEXT]->priority1 = 1;
                                            sprites[TS_SPRITE_SS_TEXT]->field_E = 0;
                                            sprite_show(sprites[TS_SPRITE_SS_TEXT]);
                                            states[TS_ITEM_SS_TEXT] = 0;
                                            break;

                                        case 64:
                                            nTextProgression = 1945;
                                            nTextPosY = 36608;
                                            nTextScaleX = 51;
                                            nTextScaleY = 51;
                                            sprite_set_animation(sprites[TS_SPRITE_LICENSE_TEXT], 0, 0);
                                            sprites[TS_SPRITE_LICENSE_TEXT]->xPosition = 118;
                                            sprites[TS_SPRITE_LICENSE_TEXT]->yPosition = 143;
                                            sprites[TS_SPRITE_LICENSE_TEXT]->xScale = 51;
                                            sprites[TS_SPRITE_LICENSE_TEXT]->yScale = 51;
                                            sprites[TS_SPRITE_LICENSE_TEXT]->priority0 = 1;
                                            sprites[TS_SPRITE_LICENSE_TEXT]->priority1 = 1;
                                            sprites[TS_SPRITE_LICENSE_TEXT]->field_E = 0;
                                            sprite_show(sprites[TS_SPRITE_LICENSE_TEXT]);
                                            states[TS_ITEM_LICENSE_TEXT] = 0;
                                            break;
                                    }
                                    timer++;
                                }
                                break;

                            case TS_ITEM_SC_STATE_CLOSE:
                                if (sprites[TS_SPRITE_SUITCASE]->animationComplete) {
                                    sprite_set_animation(sprites[TS_SPRITE_SUITCASE], 2, 0);
                                    sprites[TS_SPRITE_SUITCASE]->paused = true;
                                    sprite_hide(sprites[TS_SPRITE_LICENSE_TEXT]);
                                    states[TS_ITEM_SUITCASE] = -1;
                                    BUFFER_REG_BG0CNT = BGCNT_PRIORITY(2) | BGCNT_SCREENBASE(24);
                                    BUFFER_REG_BG0HOFS = 0;
                                    BUFFER_REG_BG0VOFS = 0;
                                    BUFFER_REG_DISPCNT |= DISPCNT_BG0_ON;
                                    if (!isSkippingSuitcaseAnim) {
                                        brightness = 60;
                                        state = TS_STATE_PRESS_START_SHOW;
                                    }
                                }
                                break;
                        }
                        sprites[TS_SPRITE_SUITCASE]->xPosition = xPosSuitcase / 256;
                        sprites[TS_SPRITE_SUITCASE]->yPosition = yPosSuitcase / 256;
                        break;

                    case TS_ITEM_ML_LOGO:
                        switch (states[TS_ITEM_ML_LOGO]) {
                            case 0:
                                mlTextProgression -= 98;
                                mlTextPosY -= mlTextProgression;
                                mlTextScaleX += 5;
                                mlTextScaleY = mlTextScaleX;
                                if (mlTextScaleX > 255) {
                                    BUFFER_REG_BG2CNT = BGCNT_PRIORITY(1) | BGCNT_CHARBASE(1)
                                                        | BGCNT_256COLOR | BGCNT_SCREENBASE(25)
                                                        | BGCNT_AFF256x256;
                                    mlTextScaleX = 256;
                                    states[TS_ITEM_ML_LOGO] = 1;
                                    mlTextProgression = 0;
                                }
                                break;

                            case 1:
                                mlTextScaleX = dMarioAndLuigiTextScales[2 * mlTextProgression];
                                mlTextScaleY = dMarioAndLuigiTextScales[2 * mlTextProgression + 1];
                                mlTextProgression++;
                                // Is the cast really necessary here?
                                if ((u16)mlTextProgression == 17) {
                                    states[TS_ITEM_ML_LOGO] = -1;
                                }
                                break;
                        }
                        mlTextAffineSrc.sx = ((int (*)(int, int))(
                            (u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))(
                            0x10000, mlTextScaleX);
                        mlTextAffineSrc.sy = ((int (*)(int, int))(
                            (u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))(
                            0x10000, mlTextScaleY);
                        mlTextAffineSrc.scrY = mlTextPosY / 256;
                        BgAffineSet(&mlTextAffineSrc, &mlTextAffineDst, 1);
                        BUFFER_REG_BG2PA = mlTextAffineDst.pa;
                        BUFFER_REG_BG2PB = mlTextAffineDst.pb;
                        BUFFER_REG_BG2PC = mlTextAffineDst.pc;
                        BUFFER_REG_BG2PD = mlTextAffineDst.pd;
                        BUFFER_REG_BG2X = mlTextAffineDst.dx;
                        BUFFER_REG_BG2Y = mlTextAffineDst.dy;
                        break;

                    case TS_ITEM_SS_TEXT:
                        switch (states[TS_ITEM_SS_TEXT]) {
                            case 0:
                                ssTextProgression -= 98;
                                ssTextPosY -= ssTextProgression;
                                ssTextScaleX += 5;
                                ssTextScaleY = ssTextScaleX;
                                if (ssTextScaleX > 255) {
                                    ssTextScaleX = 256;
                                    states[TS_ITEM_SS_TEXT] = 1;
                                    ssTextProgression = 0;
                                }
                                break;

                            case 1:
                                ssTextScaleX = dSuperstarSagaTextScales[2 * ssTextProgression];
                                ssTextScaleY = dSuperstarSagaTextScales[2 * ssTextProgression + 1];
                                ssTextProgression++;
                                if ((u16)ssTextProgression == 17) {
                                    states[TS_ITEM_SS_TEXT] = -1;
                                }
                                break;
                        }
                        sprites[TS_SPRITE_SS_TEXT]->yPosition = ssTextPosY / 256;
                        sprites[TS_SPRITE_SS_TEXT]->xScale = ssTextScaleX;
                        sprites[TS_SPRITE_SS_TEXT]->yScale = ssTextScaleY;
                        break;

                    case TS_ITEM_LICENSE_TEXT:
                        switch (states[TS_ITEM_LICENSE_TEXT]) {
                            case 0:
                                nTextProgression -= 98;
                                if (nTextProgression < 0) {
                                    sprites[TS_SPRITE_LICENSE_TEXT]->priority0 =
                                        sprites[TS_SPRITE_LICENSE_TEXT]->priority1 = 0;
                                }
                                nTextPosY -= nTextProgression;
                                nTextScaleX += 5;
                                nTextScaleY = nTextScaleX;
                                if (nTextScaleX > 255) {
                                    nTextScaleX = 256;
                                    states[TS_ITEM_LICENSE_TEXT] = 1;
                                    nTextProgression = 0;
                                }
                                break;

                            case 1:
                                nTextScaleX = dLicenseTextScales[2 * nTextProgression];
                                nTextScaleY = dLicenseTextScales[2 * nTextProgression + 1];
                                nTextProgression++;
                                if ((u16)nTextProgression == 17) {
                                    sprite_set_animation(sprites[TS_SPRITE_SUITCASE], 5, 0);
                                    states[TS_ITEM_SUITCASE] = TS_ITEM_SC_STATE_CLOSE;
                                    skipSuitcaseAnim = false;
                                    states[TS_ITEM_LICENSE_TEXT] = -1;
                                }
                                break;
                        }
                        sprites[TS_SPRITE_LICENSE_TEXT]->yPosition = nTextPosY / 256;
                        sprites[TS_SPRITE_LICENSE_TEXT]->xScale = nTextScaleX;
                        sprites[TS_SPRITE_LICENSE_TEXT]->yScale = nTextScaleY;
                        break;
                }
            }

            if (!isSkippingSuitcaseAnim) {
                if (skipSuitcaseAnim
                    && gGameState.rawInput.pressed
                           & (A_BUTTON | B_BUTTON | SELECT_BUTTON | START_BUTTON)) {
                    isSkippingSuitcaseAnim = true;
                    brightness = 16;
                }
            } else {
                brightness--;
                BUFFER_REG_BLDY = 16 - brightness;
                if (brightness == 0) {
                    state = TS_STATE_FADE_IN;
                    entryStateIdx = 1;
                    brightness = 16;
                    preparePressStart();
                    BUFFER_REG_DISPCNT |= DISPCNT_MODE_1 | DISPCNT_OBJ_1D_MAP | DISPCNT_BG0_ON
                                          | DISPCNT_BG1_ON | DISPCNT_BG2_ON | DISPCNT_OBJ_ON;
                }
            }
            break;

        case TS_STATE_PRESS_START_SHOW:
            brightness--;
            if (brightness == 0) {
                psTextPosY = 30720;
                sprite_set_animation(sprites[TS_SPRITE_PRESS_START_TEXT], 0, 0);
                sprites[TS_SPRITE_PRESS_START_TEXT]->xPosition = 120;
                sprites[TS_SPRITE_PRESS_START_TEXT]->yPosition = 120;
                sprites[TS_SPRITE_PRESS_START_TEXT]->priority0 = 0;
                sprites[TS_SPRITE_PRESS_START_TEXT]->priority1 = 0;
                sprites[TS_SPRITE_PRESS_START_TEXT]->field_E = 0;
                sprite_show(sprites[TS_SPRITE_PRESS_START_TEXT]);
                state = TS_STATE_PRESS_START_WAIT;
            }
            break;

        case TS_STATE_PRESS_START_WAIT:
            if (gGameState.rawInput.pressed & (A_BUTTON | START_BUTTON)) {
                psTextVelocity = 0;
                states[TS_ITEM_PRESS_START_TEXT] = 2;
                xVelocitySuitcase = 0;
                states[TS_ITEM_SUITCASE] = TS_ITEM_SC_STATE_MOVE_LEFT;
                MusicPlayerPlaySfx(96, -1);
                state = TS_STATE_SUITCASE_OPENS;
            }
            break;

        case TS_STATE_SUITCASE_OPENS:
            for (j = 0; j < TS_ITEM_COUNT; j++) {
                if (states[j] < 0) {
                    continue;
                }

                switch (j) {
                    case TS_ITEM_SUITCASE:
                        switch (states[TS_ITEM_SUITCASE]) {
                            case TS_ITEM_SC_STATE_MOVE_LEFT:
                                xVelocitySuitcase -= 102;
                                xPosSuitcase += xVelocitySuitcase;
                                if (xPosSuitcase <= 0x2000) {
                                    xPosSuitcase = 0x4000;
                                    sprite_set_animation(sprites[TS_SPRITE_SUITCASE], 6, 0);
                                    timer = 0;
                                    states[TS_ITEM_SUITCASE] = TS_ITEM_SC_STATE_BUMP_OPEN;
                                }
                                break;

                            case TS_ITEM_SC_STATE_BUMP_OPEN:
                                if (sprites[TS_SPRITE_SUITCASE]->animationComplete) {
                                    sprite_set_animation(sprites[TS_SPRITE_SUITCASE], 4, 0);
                                    states[TS_ITEM_SUITCASE] = -1;
                                }

                                if (timer < 0xFFFF) {
                                    if (timer == 15) {
                                        beanPosX = 0x4000;
                                        beanPosY = 33280;
                                        beanVelocityX = 384;
                                        beanVelocityY = 1536;
                                        sprite_set_animation(sprites[TS_SPRITE_BEAN_POINTER], 11, 0);
                                        sprites[TS_SPRITE_BEAN_POINTER]->xPosition = 64;
                                        sprites[TS_SPRITE_BEAN_POINTER]->yPosition = 130;
                                        sprites[TS_SPRITE_BEAN_POINTER]->priority0 = 0;
                                        sprites[TS_SPRITE_BEAN_POINTER]->priority1 = 0;
                                        sprites[TS_SPRITE_BEAN_POINTER]->field_E = 0;
                                        sprite_show(sprites[TS_SPRITE_BEAN_POINTER]);
                                        states[TS_ITEM_POINTER] = 0;
                                    }
                                    timer++;
                                }
                                break;
                        }
                        sprites[TS_SPRITE_SUITCASE]->xPosition = xPosSuitcase / 256;
                        sprites[TS_SPRITE_SUITCASE]->yPosition = yPosSuitcase / 256;
                        break;

                    case TS_ITEM_PRESS_START_TEXT:
                        if (states[TS_ITEM_PRESS_START_TEXT] == 2) {
                            psTextVelocity -= 98;
                            psTextPosY -= psTextVelocity;
                            if (psTextPosY > 45055) {
                                sprite_hide(sprites[TS_SPRITE_PRESS_START_TEXT]);
                                states[TS_ITEM_PRESS_START_TEXT] = -1;
                            }
                        }
                        sprites[TS_SPRITE_PRESS_START_TEXT]->yPosition = psTextPosY / 256;
                        break;

                    case TS_ITEM_POINTER:
                        switch (states[TS_ITEM_POINTER]) {
                            case 0:
                                beanVelocityY -= 98;
                                beanPosY -= beanVelocityY;
                                beanPosX += beanVelocityX;
                                if (beanVelocityY < 0 && beanPosY > 35839) {
                                    beanPosY = 35840;
                                    spriteIdx = 2;
                                    states[TS_ITEM_POINTER] = 1;
                                }
                                break;

                            case 1:
                                if (beanPosY / 256 <= 20 * spriteIdx + 92) {
                                    sprite_set_animation(sprites[spriteIdx + 2], spriteIdx + 3, 0);
                                    sprites[spriteIdx + 2]->xPosition = 180;
                                    sprites[spriteIdx + 2]->yPosition = 20 * spriteIdx + 100;
                                    sprite_show(sprites[spriteIdx + 2]);

                                    if (spriteIdx == 0) {
                                        sprite_set_animation(sprites[TS_SPRITE_BEAN_POINTER], 12, 0);
                                        states[TS_ITEM_POINTER] = 2;
                                    } else {
                                        spriteIdx--;
                                    }
                                }

                                if (states[TS_ITEM_POINTER] == 1) {
                                    beanPosY -= 1536;
                                }
                                break;

                            case 2:
                                if (sprites[TS_SPRITE_BEAN_POINTER]->animationComplete) {
                                    sprite_set_animation(sprites[TS_SPRITE_BEAN_POINTER], 13, 0);
                                    sprite_set_animation(sprites[TS_SPRITE_SUITCASE_VISUAL], 0, 0);
                                    sprites[TS_SPRITE_SUITCASE_VISUAL]->xPosition = 64;
                                    sprites[TS_SPRITE_SUITCASE_VISUAL]->yPosition = 140;
                                    sprites[TS_SPRITE_SUITCASE_VISUAL]->priority0 = 1;
                                    sprites[TS_SPRITE_SUITCASE_VISUAL]->field_E = 1;
                                    sprite_show(sprites[TS_SPRITE_SUITCASE_VISUAL]);
                                    suitcaseVisualState = TS_SV_STATE_APPEAR;

                                    off_839EC80[REG_OFFSET_DISPCNT + 1] |= DISPCNT_WIN0_ON >> 8;
                                    off_839EC80[REG_OFFSET_WIN0H] = 240;
                                    off_839EC80[REG_OFFSET_WIN0H + 1] = 0;
                                    off_839EC80[REG_OFFSET_WIN0V] = 160;
                                    off_839EC80[REG_OFFSET_WIN0V + 1] = 144;
                                    off_839EC80[REG_OFFSET_WININ] |= WININ_WIN0_BG0;
                                    off_839EC80[REG_OFFSET_WININ] |= WININ_WIN0_BG1;
                                    off_839EC80[REG_OFFSET_WININ] |= WININ_WIN0_BG2;
                                    off_839EC80[REG_OFFSET_WININ] |= WININ_WIN0_BG3;
                                    *(s8*)&off_839EC80[REG_OFFSET_WININ] &= ~WININ_WIN0_OBJ;
                                    off_839EC80[REG_OFFSET_WININ] |= WININ_WIN0_CLR;
                                    off_839EC80[REG_OFFSET_WINOUT] |= WINOUT_WIN01_BG0;
                                    off_839EC80[REG_OFFSET_WINOUT] |= WINOUT_WIN01_BG1;
                                    off_839EC80[REG_OFFSET_WINOUT] |= WINOUT_WIN01_BG2;
                                    off_839EC80[REG_OFFSET_WINOUT] |= WINOUT_WIN01_BG3;
                                    off_839EC80[REG_OFFSET_WINOUT] |= WINOUT_WIN01_OBJ;
                                    off_839EC80[REG_OFFSET_WINOUT] |= WINOUT_WIN01_CLR;

                                    multiplayer_serial_enable();
                                    state = TS_STATE_GAME_SELECT;
                                }
                                break;
                        }
                        sprites[TS_SPRITE_BEAN_POINTER]->xPosition = beanPosX / 256;
                        sprites[TS_SPRITE_BEAN_POINTER]->yPosition = beanPosY / 256;
                        break;
                }
            }
            break;

        case TS_STATE_GAME_SELECT:
            if (gGameState.rawInput.pressed & (A_BUTTON | START_BUTTON)) {
                BUFFER_REG_BLDCNT = BLDCNT_TGT1_ALL | BLDCNT_EFFECT_LIGHTEN;
                BUFFER_REG_BLDY = 0;
                brightness = 16;
                MusicPlayerPlaySfx(96, -1);
                MusicPlayerSetBgmVolume(0, 0, 16);
                state = TS_STATE_FADE_OUT;
            } else {
                s8 selection = this->selection;
                if (gGameState.rawInput.repeated & DPAD_UP) {
                    this->selection--;
                    if (this->selection < 0) {
                        this->selection = 2;
                    }
                    MusicPlayerPlaySfx(95, -1);
                } else if (gGameState.rawInput.repeated & DPAD_DOWN) {
                    this->selection++;
                    if (this->selection > 2) {
                        this->selection = 0;
                    }
                    MusicPlayerPlaySfx(95, -1);
                }

                if (this->selection != selection) {
                    if (suitcaseVisualState != TS_SV_STATE_DISAPPEAR) {
                        sprite_set_animation(sprites[TS_SPRITE_SUITCASE_VISUAL], 3 * selection + 2, 0);
                    }
                    suitcaseVisualState = TS_SV_STATE_DISAPPEAR;
                    sprites[TS_SPRITE_BEAN_POINTER]->yPosition = 20 * this->selection + 92;
                }
            }
            break;

        case TS_STATE_FADE_OUT:
            brightness--;
            BUFFER_REG_BLDY = 16 - brightness;
            if (brightness != 0) {
                break;
            }

            delete this;

            switch (this->selection) {
                case 0:
                    multiplayer_serial_disable();
                    GameMode::sub_801AFE4(0);
                    BUFFER_REG_BLDCNT = 0;
                    new (0, "LOAD", 0) LoadMenu(8, "LOAD", 0xFFFF);
                    return;

                case 1:
                    stru_203FFF8.field_7_0 = 1;
                    BUFFER_REG_BLDCNT = 0;
                    SoftResetRom(64);
                    return;

                case 2:
                    multiplayer_serial_disable();
                    new (0, "OPTN", 0) OptionsMenu(8, "OPTN", 0);
                    return;

                default:
                    return;
            }
            break;
    }

    switch (suitcaseVisualState) {
        case TS_SV_STATE_APPEAR:
            if (sprites[TS_SPRITE_SUITCASE_VISUAL]->animationComplete) {
                sprite_set_animation(sprites[TS_SPRITE_SUITCASE_VISUAL], 3 * this->selection + 1, 0);
                suitcaseVisualState = TS_SV_STATE_IDLE;
            }
            break;

        case TS_SV_STATE_DISAPPEAR:
            if (sprites[TS_SPRITE_SUITCASE_VISUAL]->animationComplete) {
                sprite_set_animation(sprites[TS_SPRITE_SUITCASE_VISUAL], 3 * this->selection, 0);
                suitcaseVisualState = TS_SV_STATE_APPEAR;
            }
            break;
    }
}

void MarioBrosScoreVisual::update() {
    TitleScreen* titleScreen = (TitleScreen*)parentProcess;
    u16* oam;

    sprites_draw();
    oam = gGameState.oamCursor;

    if (titleScreen->sprites[TS_SPRITE_SUITCASE_VISUAL]->animation == 3
        || titleScreen->sprites[TS_SPRITE_SUITCASE_VISUAL]->animation == 4
        || titleScreen->sprites[TS_SPRITE_SUITCASE_VISUAL]->animation == 5) {
        struct SpriteContext* context = &gSpriteContext;
        struct OamNode* node = context->field_38;
        s16 topScoreY =
            dMarioBrosTopScoreY[titleScreen->sprites[TS_SPRITE_SUITCASE_VISUAL]->field_22 - 10];
        int scoreY;
        int i;
        int j;

        for (i = 0; i < 6; i++) {
            node->attr0 = topScoreY - 34;
            node->attr1 = 43 + i * 7;
            node->attr2 = (topScore[i] + 44) | OAM_PALETTE(2) | OAM_PRIORITY(1);
            node->unused = false;
            node->sortKey = 0x40000000;
            node = node->next;
        }

        scoreY = dMarioBrosScoreY[titleScreen->sprites[TS_SPRITE_SUITCASE_VISUAL]->field_22 - 10] - 21;
        for (j = 0; j < 2; j++) {
            node->attr0 = scoreY;
            node->attr1 = 64 + j * 7;
            node->attr2 = (pScore[j] + 44) | OAM_PALETTE(2) | OAM_PRIORITY(1);
            node->unused = false;
            node->sortKey = 0x40000000;
            node = node->next;
        }

        context->field_38 = node;
    }

    gOamNodesSort(gSpriteContext.oamNodes, gSpriteContext.oamNodes + OAM_NODE_COUNT - 1);
    oam = gOamNodesCopy(gSpriteContext.oamNodes, oam);

    gGameState.oamCursor = oam;
}

/**
 * Initialises the process for the Mario Bros Score visual on the title screen.
 */
MarioBrosScoreVisual::MarioBrosScoreVisual(u8 priority, char* label, u32 topScore, u8 pScore)
    : Process(priority, label) {
    int i;

    for (i = 5; i >= 0; i--) {
        this->topScore[i] = topScore % 10;
        topScore /= 10;
    }

    for (i = 1; i >= 0; i--) {
        this->pScore[i] = pScore % 10;
        pScore /= 10;
    }
}
