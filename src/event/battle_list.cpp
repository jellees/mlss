#include "global.h"
#include "common.h"
#include "main.h"
#include "sprite.h"
#include "music_player.h"
#include "random.h"
#include "event/battle_ai_1.h"
#include "event/battle_ai_2.h"

struct BattleStateHandler {
    void* field_0;
    void (*field_4)(BattleStateHandler*);
    u8* field_8;
    s32 field_C;
    s16 field_10;
    s16 field_12;
    s16 field_14;
    s16 field_16;
    s16 field_18;
    s16 field_1A;
    s16 field_1C;
    s16 field_1E;
    s16 field_20;
    s16 field_22;
};

struct BattleMoveEntry {
    void* field_0;
    void* field_4;
    void* field_8;
    void** field_C;
    u8 field_10;
    u8 field_11;
    u8 pad_12[6];
};

struct BattleTextTiles {
    u8 field_0[0x20];
    u8 field_20[0x1E0];
    void* field_200[8];
    u8 pad_220[0x200];
    void* field_420[8];
};

extern u8 byte_8201131[];
extern u8 byte_8201134[];
extern u8 byte_8201137[];
extern u8 byte_820113A[];
extern void** dword_83BA63C[];

#define IWRAM_COPY ((void (*)(void*, void*, int))((u8*)dword_3001034 + (loc_8198154 - loc_81980D8)))

extern "C" {
void sub_810A648(s32, s32, s32, s32, s32);
void sub_810A78C(BattleActor*, s32);
void sub_810A84C(s32, s32, s32, s32);
void sub_810A984(u16);
void sub_810AA24(BattleStateHandler*);
void sub_810AB34(BattleStateHandler*);
void sub_810AC60(s32);
void sub_810ACF8(void);
void sub_810AD9C(BattleStateHandler*);

void sub_810B318(BattleStateHandler*);
void sub_810CD30(BattleStateHandler*);
void sub_810CEC0(BattleStateHandler*);
void sub_810D1A4(Battler*);

Battler* sub_807BF34(void*, u16, s32, s32, s32, u8, u8);
BattleStateHandler* sub_807FF70(void (*)(BattleStateHandler*), void*);
s32 sub_8083E78(BattleActor*);
s32 sub_8083F20(s32, u8*, s32);
void sub_8084578(void*, s32, s32, s32, s32, s32, s32);
void sub_80847B0(void*, s32, s32, s32);
void* sub_8084E84(void*, s32);
void sub_8085170(void*, s32, s32);
u8* sub_8105858(void);
u8 sub_8199470(u8*);
}

extern "C" {

// Not matching yet. The register allocation and the order in which the target is set up differ.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_810A648.s\"");
#else
void sub_810A648(s32 x, s32 y, s32 z, s32 animation, s32 flags) {
    s32 targetX, targetY, targetZ;
    Battler* battler = dword_3000FD8->field_278;
    if (dword_3000FD8->currentActor == dword_3000FD8->actors[7]) {
        animation++;
    }
    if (battler == NULL) {
        battler = sub_807BF34(NULL, (u16)flags, x, y, z, 0, 1);
        battler->field_79_0 = 1;
        sub_8082E1C(battler, animation, 0, NULL);
        battler->field_74 = -128;
        dword_3000FD8->field_278 = battler;
    } else {
        Sprite* sprite = battler->sprite;
        if (sprite->hidden) {
            sub_807BC90(sprite);
        }
        sprite = battler->sprite;
        sprite->priority3 = 2;
        sprite->priority2 = 2;
        sprite->priority1 = 2;
        sprite->priority0 = 2;
        if (battler->sprite->animation != animation) {
            sub_8082E1C(battler, animation, 0, NULL);
        }
    }
    targetZ = z * 256;
    targetX = x * 256;
    targetY = y * 256;
    if (battler->field_84 == targetX && battler->field_88 == targetY
        && battler->field_8C == targetZ) {
        return;
    }
    battler->field_84 = targetX;
    battler->field_88 = targetY;
    battler->field_8C = targetZ;
    battler->field_79_5 = 1;
    battler->field_7C = 0x1000;
    s32 moving = battler->field_80;
    sub_8085B38(battler);
    if (moving == 0) {
        sub_807FF48((void (*)())sub_810D1A4, battler);
    }
}
#endif

void sub_810A78C(BattleActor* actor, s32 argument) {
    s32 x;
    s32 y;
    s32 z;
    if (argument > 16) {
        x = actor->battler.field_38 / 256 + 32;
        y = actor->battler.field_3C / 256;
        z = 4;
    } else if (actor->battler.field_76_1 == 3) {
        x = actor->battler.field_38 / 256 + actor->stats->field_4;
        y = actor->battler.field_3C / 256 + actor->stats->field_5;
        z = actor->battler.field_40 / 256 + 16;
    } else {
        x = actor->battler.field_38 / 256 + actor->stats->field_4;
        y = actor->battler.field_3C / 256 + actor->stats->field_5;
        z = actor->battler.field_40 / 256 + sub_8083E78(actor);
    }
    sub_810A648(x, y, z, argument, 0x7001);
}

void sub_810A84C(s32 value, s32 index, s32 flag, s32 other) {
    s16 count;
    switch (index) {
        case 0:
            count = dword_3000FD8->field_33F;
            break;
        case 1:
            count = dword_3000FD8->field_340;
            break;
        case 2:
            count = dword_3000FD8->itemCount;
            break;
    }
    if (count > 5) {
        s32 otherCount = dword_3000FD8->field_2C5[index];
        value -= dword_3000FD8->field_2C2[index];
        if (value < 0) {
            value += count;
        }
        if (value - 1 > otherCount) {
            value = otherCount - 1;
        }
        if ((u32)value > 4) {
            value = otherCount;
        }
    }
    dword_3000FD8->field_2C5[index] = value;
    s16 spacing;
    if (flag != 0) {
        spacing = other + 9;
    } else {
        spacing = 11;
    }
    s32 x = byte_8201131[index] * 8 + 4 + sub_8082D50(dword_3000FD8->map);
    u16 mapY = sub_8082D40(dword_3000FD8->map);
    s32 offset = value * 11 + byte_8201134[index] * 8;
    s32 y = (s16)mapY - offset - 24;
    sub_810A648(x, 0, y, spacing, 0x7001);
}

void sub_810A984(u16 index) {
    s32 timer = dword_3000FD8->field_2BC;
    if (timer == 0) {
        u8* data = dword_3000FDC->field_4E70 + ((u32)index << 9);
        sub_8018218(data, (void*)0x60113A0, 0x100, 32, timer);
        dword_3000FD8->field_2BC = 38;
    } else if (timer == 19) {
        u8* data = dword_3000FDC->field_4E70
            + ((((u32)index << 4) + 8) << 5);
        sub_8018218(data, (void*)0x60113A0, 0x100, 32, 0);
    }
    dword_3000FD8->field_2BC--;
}

void sub_810AA24(BattleStateHandler* handler) {
    handler->field_12 = 64;
    handler->field_16 = 0;
    sub_8084578(dword_3000FD8->field_250, 4, 0, 15, 17, 17, 2);
    sub_80847B0(dword_3000FD8->field_250, 5, 4, 4);
    sub_8085170(dword_3000FD8->field_250, 4, 144);
    void* textTiles = sub_8084E84(dword_3000FD8->field_250, 4);
    struc_15* printer = &dword_3000FD8->field_29C;
    sub_8199D78(printer, textTiles, 17, 0, 0, 0, 1, 2, 1, 3);
    u8* text = sub_8105858();
    s32 textWidth = sub_8083F20(3, text, 0);
    handler->field_18 = textWidth <= 103;
    dword_3001034(0, textTiles, 0x440);
    printer->field_8 = text;
    printer->field_C = 0;
    printer->field_D = 13;
    printer->field_12_5 = 1;
    while ((s8)printer->field_C >= 0) {
        if (sub_8199624(printer) == 0) {
            break;
        }
    }
    dword_3000FD8->field_B_6 = 0;
    handler->field_4 = sub_810CEC0;
    handler->field_16 = 90;
}

void sub_810AB34(BattleStateHandler* handler) {
    BattleStateHandler* scroll = dword_3000FD8->field_290;
    u16 value = scroll->field_12;
    if ((s16)value <= 0x7FF) {
        return;
    }
    scroll->field_12 = value - 0x800;
    BattleTextTiles* buffer =
        (BattleTextTiles*)sub_8084E84(dword_3000FD8->field_250, 4);
    IWRAM_COPY(buffer->field_20, buffer, 0x420);
    buffer->field_200[0] = NULL;
    buffer->field_200[1] = NULL;
    buffer->field_200[2] = NULL;
    buffer->field_200[3] = NULL;
    buffer->field_200[4] = NULL;
    buffer->field_200[5] = NULL;
    buffer->field_200[6] = NULL;
    buffer->field_200[7] = NULL;
    buffer->field_420[0] = NULL;
    buffer->field_420[1] = NULL;
    buffer->field_420[2] = NULL;
    buffer->field_420[3] = NULL;
    buffer->field_420[4] = NULL;
    buffer->field_420[5] = NULL;
    buffer->field_420[6] = NULL;
    buffer->field_420[7] = NULL;
    struc_15* printer = &dword_3000FD8->field_29C;
    if (printer->field_8[0] != 0) {
        printer->field_C -= 8;
        while ((s8)printer->field_C >= 0) {
            if (sub_8199624(printer) == 0) {
                break;
            }
        }
        handler->field_12 = 0;
    } else {
        handler->field_12++;
        if (handler->field_12 > 10) {
            printer->field_8 = sub_8105858();
        }
    }
}

void sub_810AC60(s32 mode) {
    BattleStateHandler* handler =
        dword_3000FD8->field_28C;
    if (handler != NULL) {
        handler->field_4 = sub_810AD9C;
    } else {
        handler = sub_807FF70(sub_810AD9C, NULL);
        handler->field_C = -1;
    }
    dword_3000FD8->field_28C = handler;
    handler->field_14 = 0;
    handler->field_10 = 0;
    if ((handler->field_C & 15) == (mode & 15)) {
        return;
    }
    switch (mode) {
        case 0:
            handler->field_8 = dword_3000FD8->field_320;
            break;
        case 1:
            handler->field_8 = dword_3000FD8->field_323;
            break;
        case 2:
            handler->field_8 = dword_3000FD8->items;
            break;
    }
    handler->field_C = 0x80000000 | mode;
}

void sub_810ACF8(void) {
    BattleStateHandler* handler = dword_3000FD8->field_28C;
    u32 mode = handler->field_C & 15;
    s32 row;
    if (handler->field_14 <= 63) {
        row = 8;
    } else {
        row = handler->field_14 / 256;
    }
    REG_BG2HOFS = 0;
    REG_BG2VOFS = row - 3;
    REG_WININ = 0x3F3F;
    REG_WINOUT = 0x3F3B;
    REG_WIN1H = ((byte_8201131[mode] + byte_8201137[mode] - 1) << 3)
        | ((byte_8201131[mode] + 1) << 11);
    REG_WIN1V = ((byte_8201134[mode] + byte_820113A[mode] - 1) << 3)
        | ((byte_8201134[mode] + 1) << 11);
}

// Not matching yet. The register allocation and branch order differ, and the draft is 40 bytes short.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_810AD9C.s\"");
#else
void sub_810AD9C(BattleStateHandler* handler) {
    u32 mode = handler->field_C & 15;
    void* textBuffer = dword_3000FD8->field_1F0;
    s32 cursor = handler->field_10;
    u8 count;
    u8* choices = handler->field_8;
    switch ((s32)mode) {
        case 0:
            count = dword_3000FD8->field_33F;
            handler->field_16 = count;
            break;
        case 1:
            count = dword_3000FD8->field_340;
            handler->field_16 = count;
            break;
        case 2:
            count = dword_3000FD8->itemCount;
            handler->field_16 = count;
            break;
    }
    if (cursor == 0) {
        dword_3001034(0, textBuffer, 0x10E0);
    }
    u16 selection = (u16)dword_3000FD8->field_2C2[mode];
    for (;;) {
        s32 index = (s16)selection + cursor;
        if (index >= count) {
            index -= count;
        }
        u8 item = choices[index];
        switch ((s32)mode) {
            case 0: {
                BattleActor* current = dword_3000FD8->currentActor;
                u32 effect = 1;
                if (cursor == 0) {
                    if (current->status & 0x1000) {
                        effect = 3;
                    }
                } else if (cursor == 1) {
                    if (current->status & 0x2000) {
                        effect = 3;
                    }
                } else if (cursor == 2) {
                    if (current->status & 0x4000) {
                        effect = 3;
                    }
                }
                s32 textIndex = (u16)(cursor * 11 + 1);
                void* text = dword_83BA63C[gGameState.field_8C0][item];
                sub_8083860(textBuffer, 9, 0, textIndex, (char*)text, effect);
                break;
            }
            case 1: {
                BattleMoveEntry* entry = &((BattleMoveEntry*)dword_3000FD8->field_1B8)[item];
                u8 value = (dword_3000FD8->field_318 >> (item * 2) & 2)
                    ? entry->field_11 : entry->field_10;
                BattleActor* current = dword_3000FD8->currentActor;
                u32 effect;
                if (value > current->field_FC) {
                    effect = 3;
                } else {
                    u32 mask = item > 2 ? (item > 5 ? 4 : 2) : 1;
                    effect = (current->status >> 12) & mask ? 3 : 1;
                }
                s32 textIndex = (u16)(cursor * 11 + 1);
                void* text = *(void**)entry->field_C[gGameState.field_8C0];
                sub_8083860(textBuffer, 12, 0, textIndex, (char*)text, effect);
                sub_8083934(textBuffer, 12, 96, textIndex, value, effect, 1, 0);
                break;
            }
            case 2: {
                u8 special = dword_3000FF4->field_8A[item];
                u32 effect = special == 0 ? 3 : 1;
                s32 found = 0;
                for (s32 brother = 0; brother < 2; brother++) {
                    BattleActor* actor = dword_3000FD8->brothers[brother];
                    if (actor == NULL) {
                        continue;
                    }
                    switch (dItems[item].field_0) {
                        case 1:
                            if (actor->battler.field_76_1 == 1 && actor->hp < actor->maxHp) {
                                found = 1;
                            }
                            break;
                        case 2: {
                            if (actor->battler.field_76_1 == 1) {
                                u8 kind = actor->field_12C;
                                u16 status = actor->status;
                                if (kind == 19) {
                                    if ((status & 0x800) == 0) {
                                        found = 1;
                                    }
                                } else if (kind == 20) {
                                    if ((status & 0x400) == 0) {
                                        found = 1;
                                    }
                                } else if (status & 0xC00) {
                                    if (actor->field_120 & 0x38000) {
                                        found = 1;
                                    }
                                }
                                if (status & 0xF1AB) {
                                    found = 1;
                                }
                            }
                            break;
                        }
                        case 3:
                            if (actor->battler.field_76_1 == 3) {
                                found = 1;
                            }
                            break;
                        case 11:
                            if (actor->battler.field_76_1 == 1
                                && actor->field_FC < actor->field_FE) {
                                found = 1;
                            }
                            break;
                        case 12:
                            if (actor->battler.field_76_1 == 1) {
                                if (actor->hp < actor->maxHp) {
                                    found = 1;
                                } else if (actor->field_FC < actor->field_FE) {
                                    found = 1;
                                }
                            }
                            break;
                        case 13:
                        case 14:
                            found = 1;
                            break;
                    }
                }
                if (!found) {
                    effect = 3;
                }
                s32 textIndex = (u16)(cursor * 11 + 1);
                void* text = *(void**)dItems[item].texts[gGameState.field_8C0];
                sub_8083860(textBuffer, 15, 8, textIndex, (char*)text, effect);
                sub_8083934(textBuffer, 15, 120, textIndex, special, effect, 1, 0);
                break;
            }
            default:
                break;
        }
        cursor++;
        if (count <= cursor || cursor > 4) {
            if (handler->field_C < 0) {
                handler->field_C &= 0x7FFFFFFF;
                handler->field_10 = 0;
                u32 row;
                switch ((s32)mode) {
                    case 0:
                        row = dword_3000FD8->field_33F;
                        break;
                    case 1:
                        row = dword_3000FD8->field_340;
                        break;
                    case 2:
                        row = dword_3000FD8->itemCount;
                        break;
                }
                row = (row * 11 + 8) >> 3;
                void* window = dword_3000FD8->field_250;
                s32 arg3 = byte_8201131[mode] + 1;
                s32 arg5 = byte_8201134[mode] + 1;
                s32 arg6 = byte_8201137[mode];
                s32 arg7;
                if ((s32)byte_820113A[mode] - 2 >= (s32)row) {
                    arg7 = row + 2;
                } else {
                    arg7 = 9;
                }
                sub_8084578(window, 2, 0, arg3, arg5, arg6, arg7);
                sub_80847B0(window, 3, 2, 2);
                sub_8085170(window, 2, 144);
                handler->field_4 = sub_810CD30;
            } else {
                sub_810CD30(handler);
            }
            sub_810B318(handler);
            return;
        }
        u8 flag;
        if (sub_8199470(&flag) > 70) {
            handler->field_10 = cursor;
            sub_810B318(handler);
            return;
        }
    }
}
#endif

}
