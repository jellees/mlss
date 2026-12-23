#pragma implementation "system_screens.h"

#include "global.h"
#include "common.h"
#include "main.h"
#include "decompress.h"
#include "sprite.h"
#include "heap.h"
#include "process.h"
#include "game_boy_player.h"
#include "title_screen.h"
#include "system_screens.h"
#include "system_screen_popups.h"
#include "options_menu.h"
#include "dialogue083D7C58.h"
#include "music_player.h"
#include "menu/text081233B4.h"

u8 dSystemScreenBackgroundTiles[] ALIGNED(4) = {
#include "assets/system_screens/background.4bpp.mlz.inc"
};

u8 dOptionsMenuTilemap[] ALIGNED(4) = {
#include "assets/system_screens/options_menu_tilemap.bin.inc"
};

u16 dSystemScreenPalette[] ALIGNED(4) = {
#include "assets/system_screens/background.gbapal.inc"
};

u16 dSystemScreenPaletteGameBoyPlayer[] ALIGNED(4) = {
#include "assets/system_screens/background_gbp.gbapal.inc"
};

u8 dOptionsMenuSpriteTiles[] ALIGNED(4) = {
#include "assets/system_screens/options_menu_sprites.4bpp.mlz.inc"
};

u16 dOptionsMenuSpritePalette[] ALIGNED(4) = {
#include "assets/system_screens/options_menu_sprites.gbapal.inc"
};

u16 dOptionsMenuSpritePaletteGameBoyPlayer[] ALIGNED(4) = {
#include "assets/system_screens/options_menu_sprites_gbp.gbapal.inc"
};

// Width and height of the info popups (Easy Sleep, Rumble Feature, Auto Sleep).
u16 dOptionsInfoPopupSizes[] = { 20, 10, 18, 13, 20, 10 };

// Text y of the two texts of each info popup.
u16 dOptionsInfoTextY[] = { 11, 30, 13, 44, 11, 30 };

u16 dOptionsSaveErrorPopupSize[] = { 16, 4 };

u16 dOptionsSaveErrorTextPosition[] = { 14, 73 };

char** dOptionsLabelTexts[] = {
    dFieldDialogue0TextPointers[11], // Easy Sleep
    dFieldDialogue0TextPointers[12], // Rumble Feature
    dFieldDialogue0TextPointers[13], // Auto Sleep
};

// Pairs of texts of each info popup.
char** dOptionsInfoTexts[] = {
    dFieldDialogue0TextPointers[14], // Sleep Mode
    dFieldDialogue0TextPointers[15], // Press SELECT + L + R to exit Easy Sleep.
    dFieldDialogue0TextPointers[16], // Info about the Rumble Feature:
    dFieldDialogue0TextPointers[17], // The Rumble Feature functions only with Controller Socket 1.
    dFieldDialogue0TextPointers[18], // Auto Sleep (1 min.)
    dFieldDialogue0TextPointers[19], // Press SELECT + L + R to exit Auto Sleep.
};

u16 dSaveClearPopupSizes[] = { 16, 5, 16, 8, 26, 6, 26, 6, 26, 6 };

u16 dSaveClearTextY[] = { 72, 54, 68, 68, 68 };

char** dSaveClearTexts[] = {
    dFieldDialogue0TextPointers[8],  // Format save files?
    dFieldDialogue0TextPointers[9],  // Erase Mario & Luigi and Mario Bros. save data?
    dFieldDialogue0TextPointers[29], // Formatting save files...
    dFieldDialogue0TextPointers[30], // Files have been formatted.
    dFieldDialogue0TextPointers[33], // Formatting Error
};

u16 dMarioBrosSaveErrorPopupSize[] = { 18, 5 };

// Sprite renderer of the save clear screen. Its inline update is only emitted for the vtable, as
// weak code (linked right after this file's .text).
class SaveClearRenderer : public Process {
  public:
    SaveClearRenderer(u8 priority, char* label) : Process(priority, label) {
    }
    virtual void update() {
        u16* oam = gGameState.oamCursor;
        sprites_draw();
        gOamNodesSort(gSpriteContext.oamNodes, gSpriteContext.oamNodes + OAM_NODE_COUNT - 1);
        oam = gOamNodesCopy(gSpriteContext.oamNodes, oam);
        gGameState.oamCursor = oam;
    }
};

inline MarioBrosSaveError::~MarioBrosSaveError() {
    if (this->winw) {
        operator delete[](this->winw);
    }

    if (this->bwcw) {
        operator delete[](this->bwcw);
    }

    if (this->bwsw) {
        operator delete[](this->bwsw);
    }

    if (this->bbwf) {
        operator delete[](this->bbwf);
    }

    operator delete(this->bbwi);

    BUFFER_REG_DISPCNT = 0;
    BUFFER_REG_BLDCNT = 0;
}

inline OptionsMenu::~OptionsMenu() {
    sprite_context_release();

    if (this->odtr) {
        delete this->odtr;
    }

    if (this->winw) {
        operator delete[](this->winw);
    }

    if (this->bwcw) {
        operator delete[](this->bwcw);
    }

    if (this->bwsw) {
        operator delete[](this->bwsw);
    }

    if (this->bbwf) {
        operator delete[](this->bbwf);
    }

    operator delete((void*)this->bbwi);

    stopGameBoyPlayerSerial();
    gGameState.rawInput.repeatInterval = 2;
    BUFFER_REG_DISPCNT = 0;
    BUFFER_REG_BLDCNT = BLDCNT_TGT1_OBJ | BLDCNT_EFFECT_NONE;
}

void popup_draw(struct Popup* popup, u16* map, u8 x, u8 y, u8 width, u8 height, u16 vramOffset) {
    int row;
    int column;
    int i;
    int j;
    u16* top;
    u16* bottom;
    u16* left;
    u16* right;
    int innerHeight;

    dword_3001034(0, (void*)map, 0x800);

    map[y * 32 + x] = 0x68;
    map[y * 32 + x + width - 1] = 0x468;
    map[(y + height - 1) * 32 + x] = 0x868;
    map[(y + height - 1) * 32 + x + width - 1] = 0xC68;

    top = &map[y * 32 + x + 1];
    bottom = &map[(y + height - 1) * 32 + x + 1];
    for (i = 0; i < width - 2; i++) {
        *top++ = 0x69;
        *bottom++ = 0x869;
    }

    left = &map[(y + 1) * 32 + x];
    right = &map[(y + 1) * 32 + x + width - 1];
    innerHeight = height - 2;
    for (j = 0; j < innerHeight; j++) {
        *left = 0x6A;
        *right = 0x46A;
        left += 32;
        right += 32;
    }

    for (row = 0; row < innerHeight; row++) {
        u16* tile = &map[(y + row + 1) * 32 + x + 1];

        for (column = 0; column < width - 2; column++) {
            *tile++ = 0x6B;
        }
    }

    sub_8018218(map, (void*)(0x6000000 + vramOffset), 0x800, 32, 0);

    popup->isClosing = 0;
    popup->zoomFrame = 1;
    popup->x = x * 8;
    popup->y = y * 8;
    popup->width = width * 8;
    popup->height = height * 8;

    off_839EC80[REG_OFFSET_DISPCNT + 1] |= 0x20;
    {
        u8* ptr = off_839EC80;
        u8 value = x + (width >> 1);
        ptr += 0x40;
        *ptr = value;
    }
    {
        u8* ptr = off_839EC80;
        ptr += 0x41;
        *ptr = x + (width >> 1);
    }
    {
        u8* ptr = off_839EC80;
        u8 value = y + (height >> 1);
        ptr += 0x44;
        *ptr = value;
    }
    {
        u8* ptr = off_839EC80;
        ptr += 0x45;
        *ptr = y + (height >> 1);
    }

    off_839EC80[0x48] |= 1;
    off_839EC80[0x48] |= 2;
    off_839EC80[0x48] |= 4;
    off_839EC80[0x48] |= 8;
    off_839EC80[0x48] |= 0x10;
    ((s8*)off_839EC80)[0x48] &= ~0x20;

    ((s8*)off_839EC80)[0x4A] &= ~1;
    ((s8*)off_839EC80)[0x4A] &= ~2;
    off_839EC80[0x4A] |= 4;
    off_839EC80[0x4A] |= 8;
    off_839EC80[0x4A] |= 0x10;
    ((s8*)off_839EC80)[0x4A] &= ~0x20;

    BUFFER_REG_DISPCNT |= 0x200;
}

void popup_animate(struct Popup* popup) {
    u8 xOff, yOff;
    s32 xSize;
    s32 ySize;
    s32 xySize;

    if (popup->zoomFrame == 0)
        return;

    xSize = popup->width * popup->zoomFrame;
    if (xSize < 0)
        xSize += 0xF;
    xOff = xSize >> 4;

    ySize = popup->height * popup->zoomFrame;
    if (ySize < 0)
        ySize += 0xF;
    yOff = ySize >> 4;

    {
        u8* ptr = *(u8**)0x0839EC80;
        ySize = (popup->width >> 1) + popup->x;
        xySize = xOff + ySize;
        ptr += 0x40;
        *ptr = xySize;
    }

    {
        u8* ptr = *(u8**)0x0839EC80;
        xSize = (popup->width >> 1) + popup->x;
        xSize = xSize - xOff;
        ptr += 0x41;
        *ptr = xSize;
    }

    {
        u8* ptr = *(u8**)0x0839EC80;
        xSize = (popup->height >> 1) + popup->y;
        ySize = yOff + xSize;
        ptr += 0x44;
        *ptr = ySize;
    }

    {
        u8* ptr = *(u8**)0x0839EC80;
        xSize = (popup->height >> 1) + popup->y;
        xSize = xSize - yOff;
        ptr += 0x45;
        *ptr = xSize;
    }

    if (!popup->isClosing) {
        if (popup->zoomFrame == 8) {
            (*(s8**)0x0839EC80)[1] &= 0xDF;
            popup->zoomFrame = 0;
        } else {
            popup->zoomFrame++;
        }
    } else {
        if (--popup->zoomFrame == 0) {
            (*(s8**)0x0839EC80)[1] &= 0xDF;
            BUFFER_REG_DISPCNT &= 0xFDFF;
        }
    }
}

OptionsMenu::OptionsMenu(u8 priority, char* label, int a4) : Process(priority, label) {
    Process* odtr;
    u16* cgdw;
    u16* v10;
    int v11;

    u16* v21;
    int v22;

    volatile int v31;
    int i;

    BUFFER_REG_BLDCNT = 191;
    BUFFER_REG_BLDY = 16;
    BUFFER_REG_DISPCNT = 0;

    sub_8017E34();

    gGameState.rawInput.repeatInterval = 8;
    this->options_0 = a4;

    startGameBoyPlayerSerial();

    odtr = new (0, "OTDR", 0) OptionsRenderer(8, "OTDR");
    this->odtr = odtr;
    odtr->parentProcess = this;

    this->selection = 0;
    this->brightness = 16;
    this->winw = (int*)operator new[](2048, 1, "WINW", 0);
    this->options_4 =
        gGameState.field_88A_4 | gGameState.rumbleEnabled << 1 | dword_3000FFC->field_8_5 << 2;
    this->field_1D = 0;

    dword_3001034(0, (void*)&this->popup, 8);
    cgdw = (u16*)operator new[](0x8000, 1, "CGDW", 0);
    gDecompress(dSystemScreenBackgroundTiles, cgdw);
    CpuFastSet(cgdw, (void*)0x6000000,
               (getDecompressedSize(dSystemScreenBackgroundTiles) >> 2) & 0x1FFFFF);
    gDecompress(dOptionsMenuSpriteTiles, cgdw);
    CpuFastSet(cgdw, (void*)0x6010000, (getDecompressedSize(dOptionsMenuSpriteTiles) >> 2) & 0x1FFFFF);

    // Set background map.
    CpuFastSet(dOptionsMenuTilemap, cgdw, 512);
    v10 = &cgdw[192];
    v11 = 3;
    while (v11 != 0) {
        u16* v13;
        u16* v14;
        int i;

        // Corners.
        v10[4] = 1;
        v10[36] = 3;
        v10[25] = 1025;
        v10[57] = 1027;

        // Top and bottom row.
        v13 = &v10[37];
        v14 = &v10[5];
        for (i = 0; i < 20; i++) {
            v14[i] = 2;  // Top
            v13[i] = 17; // Bottom
        }

        // Skip to next row.
        v11--;
        v10 = &v10[96];
    }
    CpuFastSet(cgdw, (void*)0x600D800, 512);
    if (cgdw) {
        operator delete[](cgdw);
    }

    sprite_context_init(0x3000, 8, 0, 0x80u);

    this->sprite = sprite_create(SPRITE_BANK_MENU, SPRITE_ID(SPRITE_BANK_MENU, 5));
    sprite_set_animation(this->sprite, 0);
    sprite_show(this->sprite);
    this->sprite->xPosition = 40;
    this->sprite->yPosition = 55;

    if (gGameState.isGameBoyPlayer == false) {
        CpuFastSet(dOptionsMenuSpritePalette, (void*)0x2000280, 16);
        CpuFastSet(dSystemScreenPalette, (void*)0x2000080, 120);
    } else {
        CpuFastSet(dOptionsMenuSpritePaletteGameBoyPlayer, (void*)0x2000280, 16);
        CpuFastSet(dSystemScreenPaletteGameBoyPlayer, (void*)0x2000080, 120);
    }

    gGameState.field_0 = 0xFFFF;
    gGameState.field_2 = 0xFFFF;

    this->bbwf = (int*)operator new[](sub_819941C - sub_8198784, 0, "BBWF", 1);
    sub_81994EC(this->bbwf, off_851F9E8);
    this->bbwi = (struct struc_15*)operator new(20, 0, "BBWI", 1);
    this->bwcw = (u8*)operator new[](115231, 1, "BWCW", 1);
    this->field_28 = (u8*)((int)&this->bwcw[31] & 0xFFFFFFE0);
    this->field_2C = &this->field_28[57600];

    this->bwsw = (u16*)operator new[](3840, 1, "BWSW", 1);
    v21 = &this->bwsw[192];
    v22 = 0;
    while (v22 < 3) {
        u16 v23;
        u16* v26;
        u16* v27;
        int j;

        v23 = ((v22 << 6) + 128) | 0xE000;
        v26 = &v21[36];
        v27 = &v21[4];

        for (j = 0; j < 22; j++, v23++) {
            v27[j] = v23;
            v26[j] = v23 + 32;
        }
        v22++;
        v21 = &v21[96];
    }
    CpuFastSet(this->bwsw, (void*)0x600D000, 512);

    v31 = 0;
    CpuFastSet((void*)&v31, (void*)0x6004000, 0x1000008);
    drawLabels(0);
    dword_3001034(0, (void*)this->field_2C, 57600);

    for (i = 1; i < 8; i++) {
        drawInfoMessages(i);
        sub_8017E34();
    }
    startGameBoyPlayerSerial();

    BUFFER_REG_BG0CNT = 0x1805;
    BUFFER_REG_BG1CNT = 0x1901;
    BUFFER_REG_BG2CNT = 0x1A03;
    BUFFER_REG_BG3CNT = 0x1B03;
    BUFFER_REG_BG0HOFS = 0;
    BUFFER_REG_BG0VOFS = 0;
    BUFFER_REG_BG1HOFS = 0;
    BUFFER_REG_BG1VOFS = 0;
    BUFFER_REG_BG2HOFS = 0;
    BUFFER_REG_BG2VOFS = 0;
    BUFFER_REG_BG3HOFS = 0;
    BUFFER_REG_BG3VOFS = 0;
    BUFFER_REG_DISPCNT = 0x1C40;

    MusicPlayerPlayBgm(0, 30, -1);
    MusicPlayerSetBgmVolume(0, 0xFFu, 0x10u);
}

void OptionsMenu::update() {
    switch (this->state) {
        case OPTS_STATE_FADE_IN:
            this->brightness--;
            BUFFER_REG_BLDY = this->brightness;
            if (this->brightness == 0) {
                this->state = OPTS_STATE_SELECT_OPTION;
            }
            break;

        case OPTS_STATE_SELECT_OPTION:
            if (this->field_1D > 0) {
                this->field_1D--;
            }
            if (this->popup.zoomFrame > 0) {
                popup_animate(&this->popup);
                break;
            }
            if (this->field_1D != 0 || gGameState.rawInput.pressed & A_BUTTON) {
                break;
            }
            if (gGameState.rawInput.pressed & B_BUTTON) {
                if ((bool8)save()) {
                    this->brightness = 16;
                    MusicPlayerSetBgmVolume(0, 0, 16);
                    this->state = OPTS_STATE_LEAVE;
                } else {
                    this->state = OPTS_STATE_SAVE_ERROR;
                }
                break;
            }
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
            this->sprite->yPosition = 24 * this->selection + 55;
            switch (this->selection) {
                case 0:
                    if ((this->options_4 ^ OPTION_FLAGS_EASY_SLEEP) & OPTION_FLAGS_EASY_SLEEP) {
                        if (gGameState.rawInput.pressed & DPAD_LEFT) {
                            this->options_4 |= OPTION_FLAGS_EASY_SLEEP;
                            showInfoPopup(dOptionsInfoPopupSizes[0], dOptionsInfoPopupSizes[1]);
                            MusicPlayerPlaySfx(95, -1);
                            this->state = OPTS_STATE_EASY_SLEEP_CONFIRMATION;
                        }
                    } else {
                        if (gGameState.rawInput.pressed & DPAD_RIGHT) {
                            this->options_4 &= ~OPTION_FLAGS_EASY_SLEEP;
                            MusicPlayerPlaySfx(95, -1);
                        }
                    }
                    break;

                case 1:
                    if (gGameState.isGameBoyPlayer == true) {
                        if (!(this->options_4 & OPTION_FLAGS_RUMBLE_FEATURE)) {
                            if (gGameState.rawInput.pressed & DPAD_LEFT) {
                                this->options_4 |= OPTION_FLAGS_RUMBLE_FEATURE;
                                showInfoPopup(dOptionsInfoPopupSizes[2], dOptionsInfoPopupSizes[3]);
                                MusicPlayerPlaySfx(95, -1);
                                this->state = OPTS_STATE_RUMBLE_FEATURE_CONFIRMATION;
                            }
                        } else {
                            if (gGameState.rawInput.pressed & DPAD_RIGHT) {
                                this->options_4 &= ~OPTION_FLAGS_RUMBLE_FEATURE;
                                gGameState.rumbleEnabled = 0;
                                MusicPlayerPlaySfx(95, -1);
                            }
                        }
                    }
                    break;

                case 2:
                    if (!(this->options_4 & OPTION_FLAGS_AUTO_FEATURE)) {
                        if (gGameState.rawInput.pressed & DPAD_LEFT) {
                            this->options_4 |= OPTION_FLAGS_AUTO_FEATURE;
                            showInfoPopup(dOptionsInfoPopupSizes[4], dOptionsInfoPopupSizes[5]);
                            MusicPlayerPlaySfx(95, -1);
                            this->state = OPTS_STATE_AUTO_SLEEP_CONFIRMATION;
                        }
                    } else {
                        if (gGameState.rawInput.pressed & DPAD_RIGHT) {
                            this->options_4 &= ~OPTION_FLAGS_AUTO_FEATURE;
                            MusicPlayerPlaySfx(95, -1);
                        }
                    }
                    break;
            }
            break;

        case OPTS_STATE_EASY_SLEEP_CONFIRMATION:
            if (this->popup.zoomFrame == 0) {
                if (gGameState.rawInput.pressed & A_BUTTON) {
                    this->sprite->xPosition = 40;
                    this->sprite->yPosition = 24 * this->selection + 55;
                    off_839EC80[REG_OFFSET_DISPCNT + 1] |= DISPCNT_HBLANK_INTERVAL;
                    this->popup.isClosing = 1;
                    this->popup.zoomFrame = 7;
                    BUFFER_REG_DISPCNT &= ~DISPCNT_BG0_ON;
                    MusicPlayerPlaySfx(96, -1);
                    this->state = OPTS_STATE_SELECT_OPTION;
                }
            } else {
                popup_animate(&this->popup);

                if (this->popup.zoomFrame == 6) {
                    sub_8018218(this->field_2C, (void*)0x6004020, 0x4B00, 32, 0);
                } else if (this->popup.zoomFrame == 7) {
                    sub_8018218(this->bwsw, (void*)0x600C000, 0x500, 32, 0);
                } else if (this->popup.zoomFrame == 0) {
                    this->sprite->xPosition = this->okButtonPosX + 6;
                    this->sprite->yPosition = this->okButtonPosY + 7;
                    BUFFER_REG_DISPCNT |= DISPCNT_BG0_ON;
                }
            }
            break;

        case OPTS_STATE_RUMBLE_FEATURE_CONFIRMATION:
            if (this->popup.zoomFrame == 0) {
                if (gGameState.rawInput.pressed & A_BUTTON) {
                    this->sprite->xPosition = 40;
                    this->sprite->yPosition = 24 * this->selection + 55;
                    off_839EC80[REG_OFFSET_DISPCNT + 1] |= DISPCNT_HBLANK_INTERVAL;
                    this->popup.isClosing = 1;
                    this->popup.zoomFrame = 7;
                    BUFFER_REG_DISPCNT &= ~DISPCNT_BG0_ON;
                    gGameState.rumbleEnabled = 1;
                    this->field_1D = 16;
                    startTimedRumble(0, 16, 0);
                    MusicPlayerPlaySfx(96, -1);
                    this->state = OPTS_STATE_SELECT_OPTION;
                }
            } else {
                popup_animate(&this->popup);
                if (this->popup.zoomFrame == 6) {
                    sub_8018218(this->field_2C + 0x4B00, (void*)0x6004020, 0x4B00, 32, 0);
                } else if (this->popup.zoomFrame == 7) {
                    sub_8018218(this->bwsw + 0x280, (void*)0x600C000, 0x500, 32, 0);
                } else if (this->popup.zoomFrame == 0) {
                    this->sprite->xPosition = this->okButtonPosX + 6;
                    this->sprite->yPosition = this->okButtonPosY + 7;
                    BUFFER_REG_DISPCNT |= DISPCNT_BG0_ON;
                }
            }
            break;

        case OPTS_STATE_AUTO_SLEEP_CONFIRMATION:
            if (this->popup.zoomFrame == 0) {
                if (gGameState.rawInput.pressed & A_BUTTON) {
                    this->sprite->xPosition = 40;
                    this->sprite->yPosition = 24 * this->selection + 55;
                    off_839EC80[REG_OFFSET_DISPCNT + 1] |= DISPCNT_HBLANK_INTERVAL;
                    this->popup.isClosing = 1;
                    this->popup.zoomFrame = 7;
                    BUFFER_REG_DISPCNT &= ~DISPCNT_BG0_ON;
                    MusicPlayerPlaySfx(96, -1);
                    this->state = OPTS_STATE_SELECT_OPTION;
                }
            } else {
                popup_animate(&this->popup);
                if (this->popup.zoomFrame == 6) {
                    sub_8018218(this->field_2C + 0x9600, (void*)0x6004020, 0x4B00, 32, 0);
                } else if (this->popup.zoomFrame == 7) {
                    sub_8018218(this->bwsw + 0x500, (void*)0x600C000, 0x500, 32, 0);
                } else if (this->popup.zoomFrame == 0) {
                    this->sprite->xPosition = this->okButtonPosX + 6;
                    this->sprite->yPosition = this->okButtonPosY + 7;
                    BUFFER_REG_DISPCNT |= DISPCNT_BG0_ON;
                }
            }
            break;

        case OPTS_STATE_SAVE_ERROR:
            drawSaveError();
            showSaveErrorPopup();
            this->brightness = 240;
            this->state = OPTS_STATE_SAVE_ERROR_CONFIRMATION;
            break;

        case OPTS_STATE_SAVE_ERROR_CONFIRMATION:
            if (this->popup.zoomFrame == 0) {
                this->brightness--;
                if (this->brightness == 0
                    || gGameState.rawInput.pressed & (A_BUTTON | B_BUTTON | START_BUTTON)) {
                    this->brightness = 16;
                    MusicPlayerSetBgmVolume(0, 0, 16);
                    this->state = OPTS_STATE_LEAVE;
                }
            } else {
                popup_animate(&this->popup);
                if (this->popup.zoomFrame == 6) {
                    sub_8018218(this->field_2C, (void*)0x6004020, 0x4B00, 32, 0);
                } else if (this->popup.zoomFrame == 7) {
                    sub_8018218(this->bwsw, (void*)0x600C000, 0x500, 32, 0);
                } else if (this->popup.zoomFrame == 0) {
                    BUFFER_REG_DISPCNT |= DISPCNT_BG0_ON;
                }
            }
            break;

        case OPTS_STATE_LEAVE:
            this->brightness--;
            BUFFER_REG_BLDY = 16 - this->brightness;
            if (this->brightness == 0) {
                delete this;

                new (0, "OPEN", 0) TitleScreen(8, "OPEN", 3);
                return;
            }
            break;
    }

    sprites_update();
}

int OptionsMenu::save() {
    gGameState.field_88A_4 = ((this->options_4 >> OPTION_FLAGS_SHIFT_EASY_SLEEP) & 1) != 0;
    gGameState.rumbleEnabled = ((this->options_4 >> OPTION_FLAGS_SHIFT_RUMBLE_FEATURE) & 1) != 0;
    dword_3000FFC->field_8_3 = ((this->options_4 >> OPTION_FLAGS_SHIFT_EASY_SLEEP) & 1) != 0;
    dword_3000FFC->field_8_4 = ((this->options_4 >> OPTION_FLAGS_SHIFT_RUMBLE_FEATURE) & 1) != 0;
    dword_3000FFC->field_8_5 = ((this->options_4 >> OPTION_FLAGS_SHIFT_AUTO_FEATURE) & 1) != 0;

    return Class_81233B4::sub_812454C();
}

void OptionsMenu::drawLabels(int a2) {
    int i;

    dword_3001034(0, (void*)this->field_28, 6144);

    for (i = 0; i < 3; i++) {
        if (gGameState.isGameBoyPlayer != true && i == 1) {
            sub_8199D78(this->bbwi, this->field_28, 32, 4, 0, 0, 1, 2, 7, 0);
        } else {
            sub_8199D78(this->bbwi, this->field_28, 32, 4, 0, 0, 1, 2, 5, 0);
        }
        sub_8199D5C(this->bbwi, 0, 16 * i + 2, (int)*dOptionsLabelTexts[i] + 2);
        do {
            u8* v5 = this->bbwi->field_8;
            if (v5[0] == 255 && v5[1] == 11 && v5[2] == 1) {
                this->bbwi->field_8 += 3;
            }
        } while (sub_8199624(this->bbwi) != 0);
    }

    if (a2) {
        sub_8018218((void*)this->field_28, (void*)0x6001000, 6144, 32, 0);
    } else {
        CpuFastSet((void*)this->field_28, (void*)0x6001000, 0x600);
    }
}

void OptionsMenu::drawInfoMessages(int a1) {
    int i;

    if (a1 <= 1) {
        dword_3001034(0, (void*)this->field_2C, 0xE100);
        dword_3001034(0, (void*)this->bwsw, 0xF00);
        if (a1 == 1) {
            return;
        }
    }

    i = 0;
    if (a1 != 0) {
        i = a1 - 2;
    }
    for (; a1 != 0 ? i <= a1 - 2 : i <= 5; i++) {
        int j;
        int text0;
        int text1;
        u16 yOff;
        u16 y1;
        u16 y0;
        u16 width;
        int odd;
        int zero;
        int even;
        u16* hp;
        int k;

        j = i / 2;
        zero = 0;
        text0 = (int)*dOptionsInfoTexts[j * 2];
        k = j * 2 + 1;
        text1 = (int)*dOptionsInfoTexts[k];
        width = dOptionsInfoPopupSizes[j * 2] - 4;
        hp = &dOptionsInfoPopupSizes[k];
        y0 = dOptionsInfoTextY[j * 2];
        y1 = dOptionsInfoTextY[k];
        yOff = 80 - (s16)*hp * 4;
        odd = ((s16)width & 1) ? 4 : 0;
        even = (u16)(i ^ 1) & 1;

        if (even) {
            u16* dst;
            u16 tile;
            int y;

            sub_8199D78(this->bbwi, this->field_2C + j * 5 * 0xF00, (s16)width, (u8)odd, zero, zero, 1,
                        2, 5, zero);
            sub_8199D5C(this->bbwi, 0, y0 + yOff, text0 + 2);
            do {
                u8* v5 = this->bbwi->field_8;
                if (v5[0] == 255 && v5[1] == 11 && v5[2] == 1) {
                    this->bbwi->field_8 += 3;
                }
            } while (sub_8199624(this->bbwi) != 0);

            dst = &this->bwsw[j * 5 * 128];
            tile = 0xE001;
            for (y = 0; y < 16; y++) {
                int x;

                dst += (30 - (s16)width) / 2;
                for (x = 0; x < (s16)width; x++) {
                    *dst++ = tile++;
                }
                dst += (30 - (s16)width) / 2 + 2;
            }
        } else {
            sub_8199D78(this->bbwi, this->field_2C + j * 5 * 0xF00, (s16)width, (u8)odd, 0, 0, 1, 2, 5,
                        0);
            sub_8199D5C(this->bbwi, 0, y1 + yOff, text1 + 2);
            do {
                u8* v5 = this->bbwi->field_8;
                if (v5[0] == 255 && v5[1] == 11 && v5[2] == 1) {
                    this->bbwi->field_8 += 3;
                }
            } while (sub_8199624(this->bbwi) != 0);
        }
    }
}

void OptionsMenu::drawSaveError() {
    u16* dst;
    u16 tile;
    int y;
    int x;
    u16 width;
    u16 yPos;
    int text;
    int zero;

    dword_3001034(0, (void*)this->field_2C, 0x4B00);
    dword_3001034(0, (void*)this->bwsw, 0x500);

    zero = 0;
    width = dOptionsSaveErrorPopupSize[0];
    yPos = dOptionsSaveErrorTextPosition[1];
    text = (int)*dFieldDialogue0TextPointers[32];
    sub_8199D78(this->bbwi, this->field_2C, (s16)width, (u8)dOptionsSaveErrorTextPosition[0], zero,
                zero, 1, 2, 5, 3);
    sub_8199D5C(this->bbwi, 0, yPos + 1, text + 2);
    do {
        u8* v5 = this->bbwi->field_8;
        if (v5[0] == 255 && v5[1] == 11 && v5[2] == 1) {
            this->bbwi->field_8 += 3;
        }
    } while (sub_8199624(this->bbwi) != 0);

    dst = this->bwsw;
    tile = 0xE001;
    for (y = 0; y < 16; y++) {
        dst += (30 - (s16)width) / 2;
        for (x = 0; x < (s16)width; x++) {
            *dst++ = tile++;
        }
        dst += (30 - (s16)width) / 2 + 2;
    }
}

void OptionsRenderer::update() {
    OptionsMenu* optn;
    u16* oam;
    u8 y;
    int i;
    int leftPalette;
    int rightPalette;

    optn = (OptionsMenu*)parentProcess;
    oam = gGameState.oamCursor;
    y = 48;

    if (optn->popup.zoomFrame == 0) {
        switch (optn->state) {
            case 2:
            case 3:
            case 4:
                oam[0] = OAM_SHAPE(ST_OAM_H_RECTANGLE) | optn->okButtonPosY;
                oam[1] = OAM_OBJ_SIZE(ST_OAM_SIZE_2) | optn->okButtonPosX;
                oam[2] = 120;
                oam += 4;
                break;
        }
    }

    sprites_draw();
    gOamNodesSort(gSpriteContext.oamNodes, gSpriteContext.oamNodes + OAM_NODE_COUNT - 1);
    oam = gOamNodesCopy(gSpriteContext.oamNodes, oam);

    for (i = 0; i <= 2; i++, y += 24) {
        if (gGameState.isGameBoyPlayer != true && i == 1) {
            leftPalette = 1;
        } else {
            leftPalette = (u16)((optn->options_4 >> i) ^ 1) & 1;
        }
        oam[0] = OAM_SHAPE(ST_OAM_H_RECTANGLE) | y;
        oam[1] = OAM_OBJ_SIZE(ST_OAM_SIZE_2) | 152;
        oam[2] = OAM_PALETTE(leftPalette) | OAM_PRIORITY(3);
        oam += 4;

        rightPalette = leftPalette;
        if (gGameState.isGameBoyPlayer == true || i != 1) {
            rightPalette ^= 1;
        }
        oam[0] = OAM_SHAPE(ST_OAM_H_RECTANGLE) | y;
        oam[1] = OAM_OBJ_SIZE(ST_OAM_SIZE_2) | 176;
        oam[2] = OAM_PALETTE(rightPalette) | OAM_PRIORITY(3) | 8;
        oam += 4;
    }

    oam[0] = OAM_SHAPE(ST_OAM_H_RECTANGLE) | 66;
    oam[1] = OAM_OBJ_SIZE(ST_OAM_SIZE_1) | 32;
    oam[2] = OAM_PRIORITY(3) | 32;
    oam += 4;
    oam[0] = OAM_SHAPE(ST_OAM_H_RECTANGLE) | 66;
    oam[1] = OAM_OBJ_SIZE(ST_OAM_SIZE_1) | 64;
    oam[2] = OAM_PRIORITY(3) | 36;
    oam += 4;
    oam[0] = OAM_SHAPE(ST_OAM_H_RECTANGLE) | 90;
    oam[1] = OAM_OBJ_SIZE(ST_OAM_SIZE_1) | 32;
    oam[2] = OAM_PRIORITY(3) | 192;
    oam += 4;
    oam[0] = OAM_SHAPE(ST_OAM_H_RECTANGLE) | 90;
    oam[1] = OAM_OBJ_SIZE(ST_OAM_SIZE_1) | 64;
    oam[2] = OAM_PRIORITY(3) | 196;
    oam += 4;
    oam[0] = OAM_SHAPE(ST_OAM_H_RECTANGLE) | 0;
    oam[1] = OAM_OBJ_SIZE(ST_OAM_SIZE_2) | 16;
    oam[2] = OAM_PALETTE(1) | OAM_PRIORITY(3) | 128;
    oam += 4;
    oam[0] = OAM_SHAPE(ST_OAM_H_RECTANGLE) | 0;
    oam[1] = OAM_OBJ_SIZE(ST_OAM_SIZE_2) | 48;
    oam[2] = OAM_PALETTE(1) | OAM_PRIORITY(3) | 136;
    oam += 4;

    gGameState.oamCursor = oam;
}

SaveClearScreen::SaveClearScreen(u8 priority, char* label) : Process(priority, label) {
    Process* bidr;
    u16* cgdw;
    u16* scdw;
    u8* strw;
    int i;
    int k;
    volatile int zero;
    int tileNum;

    BUFFER_REG_BLDCNT = 191;
    BUFFER_REG_BLDY = 16;
    BUFFER_REG_DISPCNT = 0;
    sub_8017E34();

    gGameState.rawInput.repeatInterval = 2;
    gGameState.field_888_5 = 1;
    gGameState.field_888_6 = 1;

    bidr = new (0, "BIDR", 0) SaveClearRenderer(8, "BIDR");
    this->bidr = bidr;
    bidr->parentProcess = this;

    this->field_1C_0 = 1;
    this->field_3C = 0;
    this->brightness = 16;
    this->winw = (int*)operator new[](0x800, 1, "WINW", 0);

    cgdw = (u16*)operator new[](0x8000, 1, "CGDW", 0);
    gDecompress(dSystemScreenBackgroundTiles, cgdw);
    CpuFastSet(cgdw, (void*)0x6000000,
               (getDecompressedSize(dSystemScreenBackgroundTiles) >> 2) & 0x1FFFFF);
    if (cgdw) {
        operator delete[](cgdw);
    }

    scdw = (u16*)operator new[](0x800, 1, "SCDW", 1);
    for (i = 15, tileNum = 0x107B; i >= 0; i--) {
        scdw[0x167 + i] = tileNum;
        tileNum--;
    }
    CpuFastSet(scdw, (void*)0x600E800, 0x200);
    if (scdw) {
        operator delete[](scdw);
    }

    sprite_context_init(0x2000, 8, 0, 0);

    this->sprite = sprite_create(SPRITE_BANK_MENU, SPRITE_ID(SPRITE_BANK_MENU, 5));
    sprite_set_animation(this->sprite, 0);
    sprite_show(this->sprite);
    this->sprite->xPosition = 140;
    this->sprite->yPosition = 90;

    if (gGameState.isGameBoyPlayer == false) {
        CpuFastSet(dSystemScreenPalette, (void*)0x2000080, 120);
    } else {
        CpuFastSet(dSystemScreenPaletteGameBoyPlayer, (void*)0x2000080, 120);
    }
    BUFFER_REG_SOUNDCNT_L = 0x7FFF;
    gGameState.field_2 = 0xFFFF;

    this->bbwf = (int*)operator new[](sub_819941C - sub_8198784, 0, "BBWF", 1);
    sub_81994EC(this->bbwf, off_851F9E8);
    this->bbwi = (struct struc_15*)operator new(20, 0, "BBWI", 1);
    this->bwcw = (u8*)operator new[](0x12C1F, 1, "BWCW", 1);
    this->field_24 = (u8*)((int)&this->bwcw[31] & 0xFFFFFFE0);
    this->bwsw = (u16*)operator new[](0x2800, 1, "BWSW", 1);

    zero = 0;
    CpuFastSet((void*)&zero, (void*)0x6004000, 0x1000008);

    strw = (u8*)operator new[](0x100, 0, "STRW", 0);
    for (k = 0; k < 5; k++) {
        u16 textY;
        u16 width;
        int text;
        u16* dst;
        u16 tile;
        int row;
        int column;

        textY = dSaveClearTextY[k];
        width = dSaveClearPopupSizes[k * 2];
        text = (int)*dSaveClearTexts[k];
        strw[0] = 0xFF;
        strw[1] = 0x35;
        CpuSet((void*)(text + 2), strw + 2, 0x7F);

        sub_8199D78(this->bbwi, this->field_24 + k * 0x3C00, (s16)width, 0, 0, 0, 1, 2, 5, 3);
        sub_8199D5C(this->bbwi, 0, textY, (int)strw);
        do {
            u8* v5 = this->bbwi->field_8;
            if (v5[0] == 255 && v5[1] == 11 && v5[2] == 1) {
                this->bbwi->field_8 += 3;
            }
        } while (sub_8199624(this->bbwi) != 0);

        dst = &this->bwsw[k * 1024];
        tile = 0xE001;
        for (row = 0; row < 16; row++) {
            dst += (30 - (s16)width) / 2;
            for (column = 0; column < (s16)width; column++) {
                *dst++ = tile++;
            }
            dst += (30 - (s16)width) / 2 + 2;
        }
    }
    operator delete[](strw);

    CpuFastSet(this->field_24, (void*)0x6004020, 0xF00);
    CpuFastSet(this->bwsw, (void*)0x6002000, 0x200);

    BUFFER_REG_BG0CNT = 0x406;
    BUFFER_REG_BG1CNT = 0x1C02;
    BUFFER_REG_BG2CNT = 0x1D01;
    BUFFER_REG_BG0HOFS = 0;
    BUFFER_REG_BG0VOFS = 0;
    BUFFER_REG_BG1HOFS = 0;
    BUFFER_REG_BG1VOFS = 0;
    BUFFER_REG_BG2HOFS = 0;
    BUFFER_REG_BG2VOFS = 0;

    showPopup(dSaveClearPopupSizes[0], dSaveClearPopupSizes[1]);

    BUFFER_REG_BLDCNT = 191;
    BUFFER_REG_BLDY = 0;
    BUFFER_REG_DISPCNT = 0x3340;
}

SaveClearScreen::~SaveClearScreen() {
    if (this->bidr) {
        delete this->bidr;
    }
    if (this->winw) {
        operator delete[](this->winw);
    }
    if (this->bwcw) {
        operator delete[](this->bwcw);
    }
    if (this->bwsw) {
        operator delete[](this->bwsw);
    }
    if (this->bbwf) {
        operator delete[](this->bbwf);
    }
    operator delete(this->bbwi);
    sprite_context_release();

    gGameState.field_888_5 = 0;
    gGameState.field_888_6 = 0;
    gGameState.field_888_3 = 0;
    gGameState.rawInput.repeatInterval = 2;
    BUFFER_REG_DISPCNT = 0;
    BUFFER_REG_BLDCNT = 0;
}

void SaveClearScreen::update() {
    u16 progress;

    switch (this->state) {
        case 0:
            if (this->popup.zoomFrame > 0) {
                popup_animate(&this->popup);
                if (this->popup.zoomFrame == 0) {
                    if (this->popup.isClosing) {
                        sub_8018218(this->field_24 + 0x3C00, (void*)0x6004020, 0x3C00, 0, 32);
                        sub_8018218(this->bwsw + 0x400, (void*)0x6002000, 0x800, 0, 32);
                        this->field_1C_0 = 1;
                        showPopup(dSaveClearPopupSizes[2], dSaveClearPopupSizes[3]);
                        this->sprite->yPosition = 98;
                        this->state = 1;
                    }
                }
            } else if (gGameState.rawInput.pressed & A_BUTTON) {
                off_839EC80[REG_OFFSET_DISPCNT + 1] |= 0x20;
                this->popup.isClosing = 1;
                this->popup.zoomFrame = 7;
                MusicPlayerPlaySfx(96, -1);
                if (this->field_1C_0) {
                    this->state = 5;
                }
            } else if (gGameState.rawInput.pressed & (DPAD_RIGHT | DPAD_LEFT)) {
                this->field_1C_0 ^= 1;
                MusicPlayerPlaySfx(95, -1);
            }
            this->sprite->xPosition = !this->field_1C_0 ? 100 : 140;
            break;

        case 1:
            if (this->popup.zoomFrame > 0) {
                popup_animate(&this->popup);
                if (this->popup.zoomFrame == 1) {
                    if (this->popup.isClosing) {
                        sub_8018218(this->field_24 + 0x7800, (void*)0x6004020, 0x3C00, 0, 32);
                        sub_8018218(this->bwsw + 0x800, (void*)0x6002000, 0x800, 0, 32);
                    }
                }
                if (this->popup.zoomFrame == 0) {
                    if (this->popup.isClosing) {
                        showPopup(dSaveClearPopupSizes[4], dSaveClearPopupSizes[5]);
                        off_839EC80[0x4A] |= 0x10;
                        sprite_hide(this->sprite);
                        this->state = 2;
                    }
                }
            } else if (gGameState.rawInput.pressed & A_BUTTON) {
                off_839EC80[REG_OFFSET_DISPCNT + 1] |= 0x20;
                this->popup.isClosing = 1;
                this->popup.zoomFrame = 7;
                MusicPlayerPlaySfx(96, -1);
                if (this->field_1C_0) {
                    this->state = 5;
                }
            } else if (gGameState.rawInput.pressed & (DPAD_RIGHT | DPAD_LEFT)) {
                this->field_1C_0 ^= 1;
                MusicPlayerPlaySfx(95, -1);
            }
            this->sprite->xPosition = !this->field_1C_0 ? 100 : 140;
            break;

        case 2:
            if (this->popup.zoomFrame > 0) {
                popup_animate(&this->popup);
                if (this->popup.zoomFrame != 0) {
                    break;
                }
                Class_81233B4::sub_812418C();
                off_839EC80[REG_OFFSET_DISPCNT + 1] |= 0x40;
                off_839EC80[0x42] = 56;
                off_839EC80[0x43] = 56;
                off_839EC80[0x46] = 160;
                off_839EC80[0x47] = 0;
                off_839EC80[0x49] |= 1;
                off_839EC80[0x49] |= 2;
                off_839EC80[0x49] |= 4;
                off_839EC80[0x49] |= 8;
                off_839EC80[0x49] |= 0x10;
                ((s8*)off_839EC80)[0x49] &= ~0x20;
                off_839EC80[0x4A] |= 1;
                off_839EC80[0x4A] |= 2;
                ((s8*)off_839EC80)[0x4A] &= ~4;
                off_839EC80[0x4A] |= 8;
                off_839EC80[0x4A] |= 0x10;
                ((s8*)off_839EC80)[0x4A] &= ~0x20;
                BUFFER_REG_DISPCNT |= 0x400;
                gGameState.field_88A_3 = 0;
                gGameState.soundEnabled = 0;
            } else {
                progress = Class_81233B4::sub_8124270(this->field_3C, 8);
                if (progress == 0xFFFF) {
                    gGameState.soundEnabled = 1;
                    gGameState.field_8C0 = 0;
                    gGameState.field_88A_4 = 0;
                    gGameState.rumbleEnabled = 0;
                    gGameState.field_88A_3 = 1;
                    sub_8018218(this->field_24 + 0xF000, (void*)0x6004020, 0x3C00, 0, 32);
                    sub_8018218(this->bwsw + 0x1000, (void*)0x6002000, 0x800, 0, 32);
                    this->brightness = 240;
                    BUFFER_REG_DISPCNT &= 0xFBFF;
                    this->state = 4;
                } else {
                    this->field_3C = progress;
                    {
                        u8* ptr = off_839EC80;
                        //! Possible fake match: the target re-reads field_3C after storing it.
                        u8 value = (*(vu16*)&this->field_3C >> 3) + 56;
                        ptr += 0x42;
                        *ptr = value;
                    }
                    if (this->field_3C == 0x400) {
                        gGameState.soundEnabled = 1;
                        gGameState.field_8C0 = 0;
                        gGameState.field_88A_4 = 0;
                        gGameState.rumbleEnabled = 0;
                        gGameState.field_88A_3 = 1;
                        ((s8*)off_839EC80)[REG_OFFSET_DISPCNT + 1] &= ~0x40;
                        sub_8018218(this->field_24 + 0xB400, (void*)0x6004020, 0x3C00, 0, 32);
                        sub_8018218(this->bwsw + 0xC00, (void*)0x6002000, 0x800, 0, 32);
                        this->brightness = 240;
                        this->state = 3;
                    }
                }
            }
            break;

        case 3:
        case 4:
            if (--this->brightness == 0
                || gGameState.rawInput.pressed & (A_BUTTON | B_BUTTON | START_BUTTON)) {
                off_839EC80[REG_OFFSET_DISPCNT + 1] |= 0x20;
                ((s8*)off_839EC80)[0x4A] &= ~1;
                ((s8*)off_839EC80)[0x4A] &= ~2;
                ((s8*)off_839EC80)[0x4A] &= ~4;
                this->popup.isClosing = 1;
                this->popup.zoomFrame = 7;
                this->state = 5;
            }
            break;

        case 5:
            popup_animate(&this->popup);
            if (this->popup.zoomFrame == 0) {
                delete this;
                new (0, "OPEN", 0) CompanyIntro(8, "COMP");
                return;
            }
            break;
    }

    sprites_update();
}

MarioBrosSaveError::MarioBrosSaveError(u8 priority, char* label) : Process(priority, label) {
    u16* cgdw;
    volatile int zero;
    int text;
    u16 width;
    u16* dst;
    u16 tile;
    int row;
    int column;

    BUFFER_REG_BLDCNT = 191;
    BUFFER_REG_BLDY = 16;
    BUFFER_REG_DISPCNT = 0;
    sub_8017E34();

    this->brightness = 240;
    this->winw = (int*)operator new[](0x800, 1, "WINW", 0);

    cgdw = (u16*)operator new[](0x8000, 1, "CGDW", 0);
    gDecompress(dSystemScreenBackgroundTiles, cgdw);
    CpuFastSet(cgdw, (void*)0x6000000,
               (getDecompressedSize(dSystemScreenBackgroundTiles) >> 2) & 0x1FFFFF);
    if (cgdw) {
        operator delete[](cgdw);
    }

    if (gGameState.isGameBoyPlayer == false) {
        CpuFastSet(dSystemScreenPalette, (void*)0x2000080, 120);
    } else {
        CpuFastSet(dSystemScreenPaletteGameBoyPlayer, (void*)0x2000080, 120);
    }

    BUFFER_REG_SOUNDCNT_L = 0x7FFF;
    gGameState.field_2 = 0xFFFF;

    this->bbwf = (int*)operator new[](sub_819941C - sub_8198784, 0, "BBWF", 1);
    sub_81994EC(this->bbwf, off_851F9E8);
    this->bbwi = (struct struc_15*)operator new(20, 0, "BBWI", 1);
    this->bwcw = (u8*)operator new[](0x1001F, 1, "BWCW", 1);
    this->field_24 = (u8*)((int)&this->bwcw[31] & 0xFFFFFFE0);
    this->bwsw = (u16*)operator new[](0x2000, 1, "BWSW", 1);

    zero = 0;
    CpuFastSet((void*)&zero, (void*)0x6004000, 0x1000008);

    text = (int)*dFieldDialogue0TextPointers[20];
    width = dMarioBrosSaveErrorPopupSize[0];
    sub_8199D78(this->bbwi, this->field_24, width, 0, 0, 0, 1, 2, 5, 0);
    sub_8199D5C(this->bbwi, 0, 72, text + 2);
    do {
        u8* v5 = this->bbwi->field_8;
        if (v5[0] == 255 && v5[1] == 11 && v5[2] == 1) {
            this->bbwi->field_8 += 3;
        }
    } while (sub_8199624(this->bbwi) != 0);

    dst = this->bwsw;
    tile = 0xE001;
    for (row = 0; row < 16; row++) {
        dst += (30 - width) / 2;
        for (column = 0; column < width; column++) {
            *dst++ = tile++;
        }
        dst += (30 - width) / 2 + 2;
    }

    CpuFastSet(this->field_24, (void*)0x6004020, 0x1000);
    CpuFastSet(this->bwsw, (void*)0x6002000, 0x200);

    BUFFER_REG_BG0CNT = 0x406;
    BUFFER_REG_BG1CNT = 0x1C02;
    BUFFER_REG_BG0HOFS = 0;
    BUFFER_REG_BG0VOFS = 0;
    BUFFER_REG_BG1HOFS = 0;
    BUFFER_REG_BG1VOFS = 0;
    showPopup();

    BUFFER_REG_BLDCNT = 191;
    BUFFER_REG_BLDY = 0;
    BUFFER_REG_DISPCNT = 0x3340;
}

void MarioBrosSaveError::update() {
    switch (this->state) {
        case 0:
            if (this->popup.zoomFrame > 0) {
                popup_animate(&this->popup);
            } else if (--this->brightness == 0
                       || gGameState.rawInput.pressed & (A_BUTTON | B_BUTTON | START_BUTTON)) {
                off_839EC80[REG_OFFSET_DISPCNT + 1] |= 0x20;
                this->popup.isClosing = 1;
                this->popup.zoomFrame = 7;
                this->state = 1;
            }
            break;

        case 1:
            popup_animate(&this->popup);
            if (this->popup.zoomFrame == 0) {
                delete this;
                new (0, "OPEN", 0) TitleScreen(8, "OPEN", 2);
            }
            break;
    }
}

void MarioBrosSaveError::showPopup() {
    u8 width = dMarioBrosSaveErrorPopupSize[0];
    u8 height = dMarioBrosSaveErrorPopupSize[1];
    u8 left = 15 - width / 2;
    u8 top = 10 - height / 2;

    popup_draw(&this->popup, (u16*)this->winw, left, top, width, height, 0xE000);
    off_839EC80[0x4A] |= 0x10;
}
