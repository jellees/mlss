#include "global.h"
#include "common.h"
#include "sprite.h"
#include "event/battle_ai_1.h"
#include "event/battle_ai_2.h"

struct BattleStateHandler {
    void* field_0;
    void (*field_4)(struct BattleStateHandler*);
    void* field_8;
    void* field_C;
    s16 field_10;
    s16 field_12;
    s16 field_14;
    s16 field_16;
    s16 field_18;
    u16 field_1A;
    u16 field_1C;
    u16 field_1E;
    s16 field_20;
    s16 field_22;
};

struct BattleMenuHandler {
    void* field_0;
    void (*field_4)(struct BattleMenuHandler*);
    void* field_8;
    u32 field_C;
    s16 field_10;
    s16 field_12;
    s16 field_14;
    s16 field_16;
    u16 field_18;
};

// WIN0V and WIN1V written together
#define REG_WIN01V (*(vu32*)REG_ADDR_WIN0V)

extern "C" {
void sub_810B318(BattleMenuHandler*);
void sub_810B680(BattleStateHandler*);
void sub_810B754(BattleStateHandler*);
void sub_810B7EC(BattleStateHandler*);
void sub_810B884(BattleStateHandler*);
BattleStateHandler* sub_810B908(s32);
void sub_810B99C(BattleStateHandler*);
void sub_810BD88(BattleStateHandler*);
void sub_810BFFC(BattleStateHandler*);
void sub_810C05C(BattleStateHandler*);
void sub_810C0C8(s32);

void sub_810A240(s32, s32, s32, s32, s32);
void sub_810AC60(u32);
void sub_810C9A4(s32);
void sub_810D00C(void);
s32 sub_8083F88(s32);
void sub_8084578(void*, s32, s32, s32, s32, s32, s32);
void sub_80847B0(void*, s32, s32, s32);
void sub_808520C(void*, s32, s32, s32, s32, s32);
void sub_8085260(void*, s32);
Sprite* sub_8084338(s32, s32, s32, s32);
BattleStateHandler* sub_807D2D0(void (*)(BattleStateHandler*), s32, void*);
BattleStateHandler* sub_807FFD8(void*, void (*)(BattleStateHandler*));

void sub_810AB34(BattleStateHandler*);
void sub_810C2B4(BattleSpriteHandler*);
void sub_810C398(BattleSpriteHandler*);
void sub_810CBDC(BattleStateHandler*);
void sub_810CC0C(BattleStateHandler*);
void sub_810CC4C(BattleStateHandler*);
void sub_810CC8C(BattleStateHandler*);
void sub_810CD98(BattleStateHandler*);
void sub_810CEC0();
void sub_810CDFC(BattleStateHandler*);
}

extern u8 byte_8201131[];
extern u8 byte_8201134[];
extern u8 byte_8201137[];
extern u8 byte_820113A[];

// Draws the binary-coded decimal value with 8x16 digits. x is its right edge.
static inline void drawNumber(u32 value, s32 x, s32 y) {
    y &= 0xFF;
    u16* oam = gGameState.oamCursor;
    do {
        s32 tile = (value & 0xF) * 2 + 73;
        x = (x - 8) & 0x1FF;
        oam[0] = OAM_SHAPE(2) | y;
        oam[1] = x;
        oam[2] = OAM_PALETTE(11) | tile;
        oam += 4;
        value >>= 4;
    } while (value != 0);
    gGameState.oamCursor = oam;
}

// Moves the panel at the bottom of the screen by handler->field_14 pixels, with the windows that show it.
static inline void updateBattleScroll(BattleStateHandler* handler) {
    s32 scroll = ((BattleStateHandler*)dword_3000FD8->field_290->field_C)->field_16;
    REG_BG2VOFS = scroll - (handler->field_14 + 6);
    REG_BG3VOFS = BUFFER_REG_BG3VOFS - handler->field_14;
    // Possible fake match: the locals keep the two rows from being folded into the subtractions
    s32 top = 142;
    s32 bottom = 153;
    REG_WIN01V = WIN_RANGE2(BUFFER_REG_BG2VOFS - (handler->field_14 - top),
                            BUFFER_REG_BG2VOFS - (handler->field_14 - bottom))
                 | WIN_RANGE2(BUFFER_REG_BG2VOFS - (handler->field_14 - top),
                              BUFFER_REG_BG2VOFS - (handler->field_14 - bottom)) << 16;
}

void sub_810B318(BattleMenuHandler* handler) {
    s32 menu = handler->field_C & 0xF;
    s8* first = &dword_3000FD8->field_2C2[menu];
    s32 selected;

    switch (menu) {
        case 0:
            selected = dword_3000FD8->field_343 & 0x7F;
            break;
        case 1: {
            selected = dword_3000FD8->field_344 & 0x7F;
            u16* oam = gGameState.oamCursor;
            s32 y = byte_8201134[1] * 8;
            *oam++ = ((dword_3000FD8->field_2C5[1] * 11 + y + 6) & 0xFF) | OAM_SHAPE(1);
            *oam++ = ((byte_8201131[1] * 8 + 104) & 0x1FF) | OAM_OBJ_SIZE(2);
            *oam = 0xD09D;
            oam += 2;
            gGameState.oamCursor = oam;
            break;
        }
        case 2: {
            u16* oam = gGameState.oamCursor;
            s32 count = dword_3000FD8->itemCount;
            if (count > 5) {
                count = 5;
            }
            for (s32 i = 0; i < count; i++) {
                s32 y = i * 11;
                s32 index = *first + i;
                if (index >= dword_3000FD8->itemCount) {
                    index -= dword_3000FD8->itemCount;
                }
                u8 icon = dItems[dword_3000FD8->items[index]].field_2;
                *oam++ = (y + 33) & 0xFF;
                *oam++ = 110;
                *oam = (icon + 168) | OAM_PALETTE((icon == 5 || icon == 7) + 11);
                oam += 2;
            }
            gGameState.oamCursor = oam;
            selected = dword_3000FD8->field_345 & 0x7F;
            break;
        }
    }

    if (handler->field_16 > 5) {
        u16* oam = gGameState.oamCursor;
        s32 x = (byte_8201131[menu] + byte_8201137[menu] / 2) * 8;
        u16 y = byte_8201134[menu] * 8;
        *oam++ = y & 0xFF;
        *oam++ = (x + 8) & 0x1FF;
        *oam = 0xB0A7;
        oam += 2;
        u16 bottom = (y + (byte_820113A[menu] - 1) * 8) & 0xFF;
        *oam++ = bottom;
        *oam++ = ((x + 8) & 0x1FF) | 0x2000;
        *oam = 0xB0A7;
        oam += 2;
        gGameState.oamCursor = oam;

        s8 row = dword_3000FD8->field_2C5[menu];
        if (row == 0) {
            if (*first != handler->field_16 - 1 || selected != 0) {
                if (selected < *first) {
                    *first = selected;
                    sub_810AC60(handler->field_C);
                } else if (*first < selected - 4) {
                    *first = selected;
                    sub_810AC60(handler->field_C);
                }
            }
        } else if (row == 4) {
            if (selected < *first && selected + handler->field_16 - 5 == *first) {
                (*first)++;
                if (*first >= handler->field_16) {
                    *first = 0;
                }
                sub_810AC60(handler->field_C);
            } else if (*first < selected - 4) {
                *first = selected - 4;
                sub_810AC60(handler->field_C);
            }
        }
    }
}

static inline void closeBattleWindow() {
    sub_8085260(dword_3000FD8->field_250, 4);
    sub_8085260(dword_3000FD8->field_250, 5);
    dword_3000FD8->field_290->field_4 = sub_810CD98;
}

void sub_810B680(BattleStateHandler* handler) {
    handler->field_14 += 3;
    if (handler->field_14 > 32) {
        handler->field_14 = 24;
    } else if (handler->field_14 > 24) {
        handler->field_14 = 32;
        if (dword_3000FD8->field_290 != NULL) {
            closeBattleWindow();
        }
        handler->field_C = (void*)sub_810CC8C;
    }
    updateBattleScroll(handler);
}

static inline void drawBattleWindow(s32 x) {
    sub_810D00C();
    sub_8084578(dword_3000FD8->field_250, 0, 0, 13, x, 18, 3);
    sub_80847B0(dword_3000FD8->field_250, 1, 0, 0);
    sub_808520C(dword_3000FD8->field_250, 0, 7, 6, x, 145);
}

void sub_810B754(BattleStateHandler* handler) {
    drawBattleWindow(0);
    BattleStateHandler* first = sub_807D2D0(sub_810CC4C, 0, NULL);
    first->field_14 = 24;
    sub_807D2D0(sub_810CC0C, 2, NULL)->field_8 = first;
    sub_807D2D0(sub_810CBDC, 24, NULL)->field_8 = first;
}

static inline void openBattleWindow() {
    if (dword_3000FD8->field_290 == NULL) {
        dword_3000FD8->field_290 = (BattleStateHandler*)sub_807FF48(sub_810CEC0, NULL);
        dword_3000FD8->field_B_6 = 1;
        BattleStateHandler* callback = sub_807D2D0(sub_810CDFC, 134, (void*)sub_810AB34);
        dword_3000FD8->field_290->field_C = callback;
        callback->field_16 = BUFFER_REG_BG2VOFS;
        BUFFER_REG_WININ = 0x3F3F;
        BUFFER_REG_WINOUT = 0x3F3B;
    }
}

void sub_810B7EC(BattleStateHandler* handler) {
    if (dword_3000FD8->field_290 == NULL) {
        openBattleWindow();
        sub_807D2D0(sub_810B884, 136, NULL)->field_14 = 24;
    }
}

void sub_810B884(BattleStateHandler* handler) {
    handler->field_14 -= 3;
    if (handler->field_14 <= 0) {
        handler->field_4 = NULL;
        return;
    }
    updateBattleScroll(handler);
}

BattleStateHandler* sub_810B908(s32 index) {
    BattleActor* brother = dword_3000FD8->brothers[index];
    if (brother == NULL) {
        return NULL;
    }
    BattleStateHandler* existing = dword_3000FD8->field_27C[index];
    if (existing == NULL) {
        BattleStateHandler* handler = sub_807FFD8(&dword_3000FD8->field_48, sub_810BFFC);
        handler->field_8 = brother;
        if (dword_3000FD8->brothers[1] == NULL) {
            handler->field_12 = 32;
        } else if (brother->field_EC == -1) {
            handler->field_12 = 60;
        } else {
            handler->field_12 = 4;
        }
        handler->field_14 = 160;
        handler->field_16 = 0;
        handler->field_18 = -1;
        dword_3000FD8->field_27C[index] = handler;
        return handler;
    }
    return existing;
}

// Counts the shown HP and BP down (or up) to their new values.
static inline void updateShownPoints(BattleStateHandler* handler, BattleActor* actor) {
    if (handler->field_10 > 0) {
        handler->field_10 -= 6;
        if (handler->field_10 <= 0) {
            actor->field_FA = actor->hp;
            actor->field_100 = actor->field_FC;
            handler->field_10 = 0;
        }
    } else if (actor->field_FA != actor->hp || actor->field_100 != actor->field_FC) {
        handler->field_10 = 58;
    }
}

void sub_810B99C(BattleStateHandler* handler) {
    BattleActor* actor = (BattleActor*)handler->field_8;
    s32 palette = actor->field_EC == -1 ? 11 : 12;
    s32 x = handler->field_12;
    s32 y = handler->field_14;
    if (actor->battler.field_76_1 != 1 && dword_3000FD8->field_B_7) {
        return;
    }

    if (actor->field_FA != actor->hp) {
        sub_810A240(sub_8083F88(actor->field_FA), sub_8083F88(actor->hp), x + 20, y - 6,
                    handler->field_10);
    } else {
        drawNumber(sub_8083F88(actor->hp), x + 20, y - 6);
    }
    if (actor->field_100 != actor->field_FC) {
        s32 middle = x + 40;
        sub_810A240(sub_8083F88(actor->field_100), sub_8083F88(actor->field_FC),
                    actor->field_FC <= 99 ? (actor->field_FC > 9 ? middle : middle - 8) : middle + 8,
                    y + 6, handler->field_10);
    } else {
        s32 middle = x + 40;
        drawNumber(sub_8083F88(actor->field_FC),
                   actor->field_FC <= 99 ? (actor->field_FC > 9 ? middle : middle - 8) : middle + 8,
                   y + 6);
    }
    updateShownPoints(handler, actor);

    if (!dword_3000FD8->field_B_7) {
        u16* oam = gGameState.oamCursor;
        u16 effects = actor->status & 0xFC;
        if (effects != 0) {
            if ((dword_3000FD8->field_2B0 & 0x3F) == 32) {
                do {
                    handler->field_18++;
                    if (handler->field_18 > 5) {
                        handler->field_18 = 0;
                    }
                } while (!(((effects >> 2) >> handler->field_18) & 1));
            }
            s16 effect = handler->field_18;
            if (effect >= 0) {
                *oam++ = ((y - 8
                           + ((dword_3000FD8->field_2B0 & 0x3F) < 32) * ((effect & 1) != 0 ? 2 : -2))
                          & 0xFF)
                         | OAM_SHAPE(2);
                *oam++ = (x + 39) & 0x1FF;
                *oam = OAM_PALETTE(12) | ((effect & 1) * 2 + 149);
                oam += 2;
                *oam++ = (y - 8) & 0xFF;
                *oam++ = ((x + 25) & 0x1FF) | OAM_OBJ_SIZE(1);
                *oam = OAM_PALETTE(effect <= 3 ? 11 : 12) | (effect / 2 * 4 + 137);
                oam += 2;
            }
        } else {
            handler->field_18 = -1;
        }
        *oam++ = (y & 0xFF) | OAM_SHAPE(1);
        *oam++ = (x & 0x1FF) | OAM_OBJ_SIZE(3);
        *oam = OAM_PALETTE(palette) | 0x6F;
        gGameState.oamCursor = oam + 2;
    }
}

void sub_810BD88(BattleStateHandler* handler) {
    BattleActor* actor = (BattleActor*)handler->field_8;
    s32 palette = actor->field_EC == -1 ? 11 : 12;
    s32 x = handler->field_12;
    s32 y = handler->field_14;
    if (actor->battler.field_76_1 != 1 && dword_3000FD8->field_B_7) {
        return;
    }

    s32 value;
    s32 maximum;
    s32 shown;
    if (handler->field_16 == 1) {
        value = actor->field_FC;
        maximum = actor->field_FE;
        shown = actor->field_100;
    } else if (handler->field_16 == 2) {
        value = actor->hp;
        maximum = actor->maxHp;
        shown = actor->field_FA;
    }
    if (shown != value) {
        sub_810A240(sub_8083F88(shown), sub_8083F88(value), x + 21, y + 4, handler->field_10);
    } else {
        drawNumber(sub_8083F88(value), x + 21, y + 4);
    }
    updateShownPoints(handler, actor);
    s32 middle = x + 41;
    drawNumber(sub_8083F88(maximum), maximum <= 99 ? (maximum > 9 ? middle : middle - 8) : middle + 8,
               y + 4);

    if (!dword_3000FD8->field_B_7) {
        u16* oam = gGameState.oamCursor;
        *oam++ = (y & 0xFF) | OAM_SHAPE(1);
        *oam++ = (x & 0x1FF) | OAM_OBJ_SIZE(3);
        *oam = OAM_PALETTE(palette) | 0x6F;
        oam += 2;
        gGameState.oamCursor = oam;
    }
}

void sub_810BFFC(BattleStateHandler* handler) {
    struc_3000FD8* state = dword_3000FD8;
    if (state->field_A_0 > 1) {
        sub_810B99C(handler);
        u16 previous = handler->field_14;
        if (handler->field_14 > 136) {
            handler->field_14 = previous - 4;
            BattleActor* actor = (BattleActor*)handler->field_8;
            if (actor != NULL && actor->battler.field_76_1 != 1) {
                actor->battler.sprite->yPosition = previous + 20;
            }
            if (handler->field_14 > 136) {
                return;
            }
        }
        handler->field_14 = 136;
        handler->field_4 = sub_810B99C;
    }
}

void sub_810C05C(BattleStateHandler* handler) {
    sub_810B99C(handler);
    u16 previous = handler->field_14;
    if (handler->field_14 <= 159) {
        handler->field_14 = previous + 4;
        BattleActor* actor = (BattleActor*)handler->field_8;
        if (actor != NULL && actor->battler.field_76_1 != 1) {
            actor->battler.sprite->yPosition = previous + 28;
        }
        if (handler->field_14 <= 159) {
            return;
        }
    }
    struc_3000FD8* state = dword_3000FD8;
    BattleStateHandler* first = state->field_27C[0];
    if (handler->field_8 == first->field_8) {
        state->field_27C[0] = NULL;
    } else {
        state->field_27C[1] = NULL;
    }
    handler->field_4 = NULL;
}

static inline BattleSpriteHandler* getStatusSpriteHandler(s32 index) {
    BattleActor* brother = dword_3000FD8->brothers[index]; // Possible fake match: unused
    if (dword_3000FD8->field_B_3) {
        return NULL;
    }
    if (dword_3000FD8->field_284[index] != NULL) {
        return dword_3000FD8->field_284[index];
    }
    BattleSpriteHandler* handler = (BattleSpriteHandler*)sub_807FFD8(
        &dword_3000FD8->field_48, (void (*)(BattleStateHandler*))sub_810C398);
    handler->sprite = NULL;
    handler->field_16 = 0;
    dword_3000FD8->field_284[index] = handler;
    return handler;
}

static inline Sprite* getStatusSprite(BattleSpriteHandler* handler) {
    Sprite* sprite;
    if (handler->sprite != NULL) {
        sprite = handler->sprite;
    } else {
        sprite = sub_8084338(0x7001, 0, 2, 1);
        handler->sprite = sprite;
    }
    return sprite;
}

void sub_810C0C8(s32 index) {
    BattleSpriteHandler* handler = getStatusSpriteHandler(index);
    if (handler == NULL) {
        return;
    }
    if (dword_3000FD8->field_2F9 == 0) {
        sub_810C9A4(index);
        return;
    }

    BattleActor* actor = dword_3000FD8->brothers[index];
    s32 mode = dword_3000FD8->field_2F9;
    s32 animation;
    if (mode == 2) {
        animation = (actor->status & 0x2000) != 0 ? 29 : 25;
    } else {
        animation = (actor->status & 0x1000) != 0 ? 27 : 23;
    }
    if (animation > 3) {
        mode |= 32;
    }
    s32 base = animation - 1;
    animation = base - actor->field_EC;
    if (((handler->field_16 >> 1) & 31) == mode) {
        return;
    }

    Sprite* sprite = getStatusSprite(handler);
    sprite_set_animation(sprite, animation, -1, NULL, 0);
    sprite->xPosition = actor->homeX / 256 - 14;
    sprite->yPosition = (actor->homeY - actor->homeZ) / 256 - 52;
    sprite->priority0 = sprite->priority1 = sprite->priority2 = sprite->priority3 = 1;
    if ((actor->status & 0x300) != 0) {
        sprite->field_11_2 = 1;
    }

    if (((handler->field_16 >> 1) & 15) == dword_3000FD8->field_2F9) {
        if (sprite->xScale == 0x100) {
            sub_807BC90(sprite);
            handler->field_4 = sub_810C2B4;
        } else {
            sprite->paused = 1;
            handler->field_4 = sub_810C398;
        }
    } else {
        sprite->yScale = 0x400;
        sprite->xScale = 0x400;
        sprite->paused = 1;
        handler->field_4 = sub_810C398;
    }
    handler->field_16 = mode << 1 | index;
}
