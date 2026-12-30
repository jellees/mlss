#pragma implementation "text080542C4.h"

#include "global.h"
#include "common.h"
#include "main.h"
#include "background_task.h"
#include "decompress.h"
#include "sprite.h"
#include "heap.h"
#include "game_mode.h"
#include "event/event.h"
#include "field/field.h"
#include "dialogue083D7C58.h"
#include "menu/save.h"
#include "menu/text08121B5C.h"
#include "menu/text08127BC8.h"
#include "music_player.h"
#include "text080542C4.h"

#define IWRAM_DIV(a, b)                                                                                \
    (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))(a, b))
#define IWRAM_MOD(a, b)                                                                                \
    (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_8198350 - (u8*)&loc_8198220)))(a, b))

// The blend registers in the buffer at off_839EC80.
struct BlendRegisters {
    u8 pad_0[REG_OFFSET_BLDCNT];
    u16 targets1 : 6;
    u16 effect : 2;
    u16 targets2 : 6;
    u16 bldalpha;
    u16 brightness : 5;
};

#define BLEND_REGISTERS ((struct BlendRegisters*)off_839EC80)

extern "C" {
extern struct GameOverWarp* dGameOverWarps[]; // Indexed by global variable 0x1BE5
extern u8 dGameOverSpriteTiles[];
extern u16 dGameOverSpritePalette[16];
extern u16 dGameOverSpritePaletteGameBoyPlayer[16];
extern s16 dGameOverArrowPositions[4][2];
}

GameOverMenu::GameOverMenu(u8 priority, char* label, u8 warpListIndex) : Process(priority, label) {
    struct GameOverWarp* warps;
    Process* renderer;
    u8* buffer;
    void* src;
    u16 mask;
    int size;
    int i;
    u8 y;
    u16* map;
    u16 tile;

    BUFFER_REG_BLDCNT = 0xFF;
    BUFFER_REG_BLDY = 16;
    BUFFER_REG_DISPCNT = 0;
    sub_8017E34();

    warps = dGameOverWarps[warpListIndex];
    gGameState.field_889_0 = 0;
    this->hasSave = Save::sub_81251F0();
    this->save = this->hasSave ? &gSaveData->slots[stru_3000D40.slot].data : NULL;
    this->warpListIndex = warpListIndex;
    this->firstSelection = !this->hasSave;
    this->lastSelection = 1;
    while (!warps[this->lastSelection - 1].warp.last) {
        this->lastSelection++;
    }
    this->selection = this->firstSelection;
    this->timer = 16;
    this->showCurrentData = this->hasSave ^ 1;

    renderer = new (0, "GODR", 0) GameOverRenderer(8, "GODR");
    this->renderer = renderer;
    renderer->parentProcess = this;

    buffer = new (1, "DSTW", 0) u8[0x8000];
    mask = 0;

    src = sub_8127ECC(0x25, 0);
    gDecompress(src, buffer);
    CpuFastCopy(buffer, (void*)0x6004000, getDecompressedSize(src));
    src = sub_8127ECC(0x2D, 0);
    gDecompress(src, buffer);
    CpuFastCopy(buffer, (void*)0x600C800, getDecompressedSize(src));
    src = sub_8127ECC(gGameState.isGameBoyPlayer == false ? 0x2B : 0x2C, &size);
    CpuFastCopy(src, (void*)BUFFER_BG_PLTT, size);
    gGameState.field_2 = 0xFFFF;

    gDecompress(dGameOverSpriteTiles, buffer);
    CpuFastCopy(buffer, (void*)0x6010000, getDecompressedSize(dGameOverSpriteTiles));
    src = sub_8127ECC(6, 0);
    gDecompress(src, buffer);
    MenuGraphics::loadLanguageTiles(buffer);
    CpuFastCopy(buffer, (void*)0x6010400, getDecompressedSize(src));
    gBackgroundTask = NULL;
    delete[] buffer;

    sprite_context_init(0x4000, 0, 0, 0);
    sub_8021574(SPRITE_BANK_MENU, PALETTE_ID(SPRITE_BANK_MENU, 3), 0, 0, 0, &mask, -1);
    sub_8021574(SPRITE_BANK_MENU, PALETTE_ID(SPRITE_BANK_MENU, 2), 0, 0, 0, &mask, -1);

    this->cursor = sprite_create(SPRITE_BANK_MENU, SPRITE_ID(SPRITE_BANK_MENU, 5));
    sprite_set_animation(this->cursor, 0);
    sprite_show(this->cursor);
    this->cursor->xPosition = 32;
    this->cursor->yPosition = this->selection * 28 + 49;

    for (i = this->hasSave ? 0 : 2; i < 4; i++) {
        struct struc_3000FF4* data = i < 2 ? &this->save->field_1C : dword_3000FF4;
        int absent = 0;
        int id;

        if (i < 2) {
            if (!this->save->brothersTogether && !this->save->field_0_18) {
                absent = this->save->leadingBrother != i;
            }
        } else {
            FieldManager* field = (FieldManager*)this->parentProcess;
            if (!field->brothersTogether && !field->field_208_6 && field->leadingBrother != (i & 1)) {
                absent = 1;
            }
        }

        if (!absent) {
            id = data->field_78[i & 1].id;
            if (id == 0) {
                id = (i & 1) == 0 ? SPRITE_ID(SPRITE_BANK_FIELD_BROTHERS, 1)
                                  : SPRITE_ID(SPRITE_BANK_FIELD_BROTHERS, 2);
            }
        } else {
            id = SPRITE_ID(SPRITE_BANK_MENU, 6);
        }
        this->sprites[i] = sprite_create(SPRITE_BANK_FIELD_BROTHERS, id);
        sprite_set_animation(this->sprites[i], !absent ? data->field_78[i & 1].field_2 : i & 1);
        sprite_set_animation(this->sprites[i], this->sprites[i]->animation,
                             !absent ? data->field_78[i & 1].field_3 : 0);
        this->sprites[i]->hFlip = data->field_78[i & 1].field_5_0;
        this->sprites[i]->vFlip = data->field_78[i & 1].field_5_1;
        this->sprites[i]->xPosition = i & 1 ? 148 : 188;
        this->sprites[i]->yPosition = 104;
        this->sprites[i]->paused = true;
        this->sprites[i]->priority0 = this->sprites[i]->priority1 = this->sprites[i]->priority2 =
            this->sprites[i]->priority3 = 3;
        this->portraits[i] = data->field_78[i & 1].field_4;
    }
    sprite_show(this->sprites[this->showCurrentData * 2]);
    sprite_show(this->sprites[this->showCurrentData * 2 + 1]);

    for (int i = 0; i < 4; i++) {
        this->arrows[i] = sprite_create(SPRITE_BANK_MENU, SPRITE_ID(SPRITE_BANK_MENU, 5));
        sprite_set_animation(this->arrows[i], i + 3);
        sprite_show(this->arrows[i]);
        this->arrows[i]->xPosition = dGameOverArrowPositions[i][0];
        this->arrows[i]->yPosition = dGameOverArrowPositions[i][1];
        this->arrows[i]->paused = true;
    }

    this->bbwf = (int*)operator new[](sub_819941C - sub_8198784, 0, "BBWF", 1);
    sub_81994EC(this->bbwf, off_851F9E8);
    this->bbwi = (struct struc_15*)operator new(20, 0, "BBWI", 1);
    this->tilemapBuffer = (u16*)operator new[](0x201F, 1, "BBWW", 1);
    this->textTiles = (u8*)(((int)this->tilemapBuffer + 31) & ~31);

    sub_8199D78(this->bbwi, this->textTiles, 16, 32, 0, 0, 1, 2, 5, 0);
    if (this->hasSave) {
        sub_8199D5C(this->bbwi, 0, 43, (int)*dFieldDialogue0TextPointers[21] + 2);
        do {
            u8* text = this->bbwi->field_8;
            if (text[0] == 0xFF && text[1] == 11 && text[2] == 1) {
                this->bbwi->field_8 += 3;
            }
        } while (sub_8199624(this->bbwi) != 0);
    }
    y = 69;
    warps = dGameOverWarps[warpListIndex];
    while (1) {
        sub_8199D5C(this->bbwi, 0, y, (int)*warps->texts + 2);
        do {
            u8* text = this->bbwi->field_8;
            if (text[0] == 0xFF && text[1] == 11 && text[2] == 1) {
                this->bbwi->field_8 += 3;
            }
        } while (sub_8199624(this->bbwi) != 0);
        if (warps->warp.last) {
            break;
        }
        warps++;
        y += 26;
    }
    CpuFastCopy(this->textTiles, (void*)0x6000000, 0x2000);

    dword_3001034(0, this->textTiles, 0x1800);
    sub_8199D78(this->bbwi, this->textTiles, 32, 32, 0, 0, 1, 2, 11, 3);
    if (this->hasSave) {
        char* name = getRoomLocationName(this->save->field_4[this->save->leadingBrother].roomId);

        sub_8199D5C(this->bbwi, 0, 0, (int)name);
        do {
            u8* text = this->bbwi->field_8;
            if (text[0] == 0xFF) {
                if (text[1] == 0) {
                    this->bbwi->field_8 += 2;
                } else if (text[1] == 11 && text[2] == 1) {
                    this->bbwi->field_8 += 3;
                }
            }
        } while (sub_8199624(this->bbwi) != 0);
    }
    for (int i = 0; i < this->lastSelection; i++) {
        char* name = getRoomLocationName(dGameOverWarps[this->warpListIndex][i].warp.roomId);

        sub_8199D5C(this->bbwi, 0, (i + 1) * 16, (int)name);
        do {
            u8* text = this->bbwi->field_8;
            if (text[0] == 0xFF) {
                if (text[1] == 0) {
                    this->bbwi->field_8 += 2;
                } else if (text[1] == 11 && text[2] == 1) {
                    this->bbwi->field_8 += 3;
                }
            }
        } while (sub_8199624(this->bbwi) != 0);
    }
    CpuFastCopy(this->textTiles, (void*)0x6002000, 0x1800);

    map = this->tilemapBuffer;
    tile = 0xE000;
    dword_3001034(0, map, 0x400);
    for (int row = 0; row < 16; row++) {
        for (int column = 0; column < 16; column++) {
            *map++ = tile++;
        }
        map += 16;
    }
    CpuFastCopy(this->tilemapBuffer, (void*)0x600C000, 0x400);

    map = this->tilemapBuffer;
    tile = 0xE100;
    dword_3001034(0, map, 0x180);
    for (int row = 0; row < 6; row++) {
        for (int column = 0; column < 32; column++) {
            *map++ = tile++;
        }
    }
    CpuFastCopy(this->tilemapBuffer + this->selection * 64, (void*)0x600C400, 0x80);

    gBackgroundTask = runDecompressJobs;
    CpuFastCopy(gGameState.isGameBoyPlayer == false ? dGameOverSpritePalette
                                                    : dGameOverSpritePaletteGameBoyPlayer,
                (void*)(BUFFER_OBJ_PLTT + 0x180), 0x20);
    gGameState.field_0 = 0xFFFF;
    BUFFER_BACKDROP_COLOR = 0;
    gGameState.field_2 |= 1;

    BUFFER_REG_BLDCNT = 0xFF;
    BUFFER_REG_BLDY = 16;
    BUFFER_REG_BG2CNT = BGCNT_PRIORITY(2) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(24);
    BUFFER_REG_BG3CNT = BGCNT_PRIORITY(2) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(25);
    BUFFER_REG_BG2VOFS = BUFFER_REG_BG2HOFS = 0;
    BUFFER_REG_BG3VOFS = BUFFER_REG_BG3HOFS = 0;
    MusicPlayerPlayBgm(1, 30, -1);
    BUFFER_REG_DISPCNT = DISPCNT_MODE_0 | DISPCNT_OBJ_1D_MAP | DISPCNT_BG2_ON | DISPCNT_BG3_ON
                         | DISPCNT_OBJ_ON;
}

inline GameOverMenu::~GameOverMenu() {
    if (this->renderer) {
        delete this->renderer;
    }
    if (this->tilemapBuffer) {
        operator delete[](this->tilemapBuffer);
    }
    if (this->bbwf) {
        operator delete[](this->bbwf);
    }
    operator delete(this->bbwi);
    sprite_context_release();
}

void GameOverMenu::update() {
    switch (this->state) {
        case GAME_OVER_STATE_INIT:
            this->state = GAME_OVER_STATE_FADE_IN;
            break;

        case GAME_OVER_STATE_FADE_IN:
            this->timer--;
            BLEND_REGISTERS->brightness = this->timer;
            if (BLEND_REGISTERS->brightness == 0) {
                this->timer = 60;
                this->state++;
            }
            break;

        case GAME_OVER_STATE_SELECT:
            if (gGameState.rawInput.pressed & A_BUTTON) {
                this->timer = 16;
                MusicPlayerSetBgmVolume(1, 0, 32);
                MusicPlayerPlaySfx(10, -1);
                this->state = this->selection == 0 ? GAME_OVER_STATE_LOAD_SAVE : GAME_OVER_STATE_RETRY;
            } else {
                int previousSelection = this->selection;
                bool previousData;

                if (gGameState.rawInput.repeated & DPAD_UP) {
                    if (--this->selection < this->firstSelection) {
                        this->selection = this->lastSelection;
                    }
                    MusicPlayerPlaySfx(95, -1);
                } else if (gGameState.rawInput.repeated & DPAD_DOWN) {
                    if (++this->selection > this->lastSelection) {
                        this->selection = this->firstSelection;
                    }
                    MusicPlayerPlaySfx(95, -1);
                }

                previousData = this->showCurrentData;
                this->showCurrentData = this->selection != 0;
                if (this->showCurrentData != previousData) {
                    sprite_show(this->sprites[this->showCurrentData * 2]);
                    sprite_show(this->sprites[this->showCurrentData * 2 + 1]);
                    sprite_hide(this->sprites[previousData * 2]);
                    sprite_hide(this->sprites[previousData * 2 + 1]);
                }
                if (previousSelection != this->selection) {
                    sub_8018218(this->tilemapBuffer + this->selection * 64, (void*)0x600C400, 0x80, 32,
                                0);
                }
                this->cursor->yPosition = this->selection * 26 + 49;
            }
            break;

        case GAME_OVER_STATE_LOAD_SAVE:
            this->timer--;
            if (this->timer == 0) {
                MusicPlayerStopBgm(1);
                delete this;
                //! The original reads parentProcess after freeing this.
                delete (FieldManager*)this->parentProcess;
                sub_8123340();
                BLEND_REGISTERS->effect = 0;
                stru_3000D40.field_0_1 = 1;
                dword_3001034(0, CommonEvent::instance, 0x570);
                sub_80FC198();
                sub_812335C();
                sub_8018A4C(gSaveData->slots[stru_3000D40.slot].data.field_6EC);
                GameMode::make_fldm_801AF5C(1);
                return;
            }
            BLEND_REGISTERS->brightness = 16 - this->timer;
            break;

        case GAME_OVER_STATE_RETRY:
            this->timer--;
            if (this->timer == 0) {
                struct Warp* warp = &dGameOverWarps[this->warpListIndex][this->selection - 1].warp;
                FieldManager* field = (FieldManager*)this->parentProcess;

                MusicPlayerStopBgm(1);
                delete this;
                field->enable();
                field->currentWarp = warp;
                field->field_128 = 0;
                field->inBattle = 0;
                field->field_F9_7 = 0;
                if (field->field_20->field_0_0) {
                    field->sub_8025584();
                }
                if (field->field_208_7 && !field->brothersTogether) {
                    field->sub_802E4C8(1);
                }
                field->changeBrotherForm(0, 0);
                field->sub_8027D64();
                field->field_F8_2 = 1;
                gGameState.field_889_0 = 1;
                dword_3000FF4->field_0[0].field_E = dword_3000FF4->field_0[0].maxHp;
                dword_3000FF4->field_0[0].field_14 = dword_3000FF4->field_0[0].maxBp;
                dword_3000FF4->field_0[1].field_E = dword_3000FF4->field_0[1].maxHp;
                dword_3000FF4->field_0[1].field_14 = dword_3000FF4->field_0[1].maxBp;
                return;
            }
            BLEND_REGISTERS->brightness = 16 - this->timer;
            break;
    }

    sprites_update();
}

void GameOverRenderer::update() {
    GameOverMenu* menu = (GameOverMenu*)this->parentProcess;
    u16* oam = gGameState.oamCursor;
    struct struc_3000FF4* data;
    u32 playTime;
    u8* portraits;
    u32 totalMinutes;
    u8 hours;
    u8 minutes;

    oam[0] = OAM_SHAPE(1);
    oam[1] = 128 | OAM_OBJ_SIZE(2);
    oam[2] = OAM_PALETTE(12);
    oam += 4;
    oam[0] = OAM_SHAPE(1);
    oam[1] = 160 | OAM_OBJ_SIZE(2);
    oam[2] = 8 | OAM_PALETTE(12);
    oam += 4;

    data = !menu->showCurrentData ? &menu->save->field_1C : dword_3000FF4;
    playTime = !menu->showCurrentData ? menu->save->field_6EC : gGameState.playTime;
    portraits = menu->portraits;
    if (menu->showCurrentData) {
        portraits = &menu->portraits[2];
    }

    oam = MenuGraphics::drawLevels(oam, data->field_0[0].level, data->field_0[1].level, 0);
    totalMinutes = IWRAM_DIV(playTime, 3600);
    hours = IWRAM_DIV(totalMinutes, 60);
    minutes = IWRAM_MOD(totalMinutes, 60);
    oam = MenuGraphics::drawCoinsAndPlayTime(oam, hours, minutes, data->field_88);

    sprites_draw();
    gOamNodesSort(gSpriteContext.oamNodes, gSpriteContext.oamNodes + OAM_NODE_COUNT - 1);
    oam = gOamNodesCopy(gSpriteContext.oamNodes, oam);
    oam = MenuGraphics::drawPortraitBackgrounds(oam, portraits[0], portraits[1]);

    gGameState.oamCursor = oam;
}
