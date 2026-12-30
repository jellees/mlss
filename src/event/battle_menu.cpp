#include "global.h"
#include "common.h"
#include "sprite.h"
#include "music_player.h"
#include "event/battle_ai_1.h"

#define DIVIDE                                                             \
    ((int (*)(int, int))((u8*)dword_3001038                              \
                         + ((u8*)&loc_819832C - (u8*)&loc_8198220)))

struct BattleStateHandler {
    void* field_0;
    void (*field_4)(BattleStateHandler*); // Called every frame. NULL: remove the handler
    Battler* field_8;
    void* field_C;
    s16 field_10;
    s16 field_12;
    s16 field_14;
};

extern u8 byte_820112C[];

extern "C" {
void sub_8108F14(s32 index);
void sub_8108FE4(BattleStateHandler* handler);
void sub_810907C(BattleStateHandler* handler);
void sub_8109128(BattleStateHandler* handler);
void sub_81091B8(BattleStateHandler* handler);
void sub_8109240(BattleStateHandler* handler);
void sub_81092B8(struc_3000FD8_310* handler);
void sub_810958C(struc_3000FD8_310* handler);
void sub_8109600(struc_3000FD8_310* handler);
void sub_810971C(struc_3000FD8_310* handler);
void sub_8109C08();
BattleStateHandler* sub_8109CF4(Battler* battler, s32 x, s32 y, s32 z, s32 height);
void sub_8109DC4(BattleStateHandler* handler);
s32 sub_8109E8C(s32 selection, s32 count);
s32 sub_8109F4C(s32 selection);
void sub_8109FEC(u32 first, u32 second, s32 x, s32 y, s32 angle);
void sub_810A240(u32 first, u32 second, s32 x, s32 y, s32 angle);
void sub_810A4C8(u32 value, s32 x, s32 y, s32 scale, s32 centered);

Battler* sub_807BF34(void*, u16, s32, s32, s32, u8, u8);
void sub_807C298(Battler* battler);
BattleStateHandler* sub_807FF48(void (*callback)(BattleStateHandler*), void* argument);
s32 sub_8083E78(BattleActor* actor);
s32 sub_80877FC(s32 arg0, s32 arg1, s32 arg2, s32 arg3);
s32 sub_8087878(s32* out0, s32* out1, s32 arg2, s32 arg3, s32 arg5);
s32 sub_810D260(s32 value, s32 base);
void sub_810D4E0(struc_3000FD8_310* handler);
}

void sub_8108F14(s32 index) {
    BattleActor* actor = dword_3000FD8->brothers[index];
    if (actor == NULL) {
        if (!dword_3000FD8->field_2C1_3) {
            MusicPlayerPlaySfx(0x15F, -1);
        }
        return;
    }
    if (actor->battler.field_76_1 != 1) {
        if (!dword_3000FD8->field_2C1_3) {
            MusicPlayerPlaySfx(0x15F, -1);
        }
        return;
    }
    Sprite* sprite = actor->battler.sprite;
    u8 animation = sprite->animation;
    if (animation != 0 && animation != 14 && animation != 1) {
        return;
    }
    s32 enemy = actor->field_EC;
    if (enemy == -1) {
        u32 id = sprite->id | ((sprite->bank << 12) + 0x1000);
        if (id != 0x2000) {
            return;
        }
    }
    if (enemy == -2) {
        u32 id = sprite->id | ((sprite->bank << 12) + 0x1000);
        if (id != 0x204D) {
            return;
        }
    }
    dword_3000FD8->field_B_2 = 1;
    sub_807FF48(sub_8108FE4, &actor->battler);
}

void sub_8108FE4(BattleStateHandler* handler) {
    Battler* battler = handler->field_8;

    dword_3000FD8->field_B_2 = 1;

    Sprite* sprite = battler->sprite;
    if ((sprite->animation != 0 && sprite->animation != 14 && sprite->animation != 1)
        || (battler->actor->field_EC == -1
            && (sprite->id | ((sprite->bank << 12) + 0x1000)) != 0x2000)
        || (battler->actor->field_EC == -2
            && (sprite->id | ((sprite->bank << 12) + 0x1000)) != 0x204D)) {
        handler->field_4 = NULL;
        dword_3000FD8->field_B_2 = 0;
    } else {
        handler->field_4 = sub_810907C;
        handler->field_4(handler);
    }
}

void sub_810907C(BattleStateHandler* handler) {
    Battler* battler = handler->field_8;
    dword_3000FD8->field_B_2 = 1;
    if (battler->field_4C != 0) {
        dword_3000FD8->field_B_2 = 0;
        handler->field_4 = NULL;
        return;
    }
    MusicPlayerPlaySfx(43, -1);
    int (*sqrt)(int) = (int (*)(int))dword_3001038;
    battler->field_B2 = (sqrt(0xB37D29) - 179) / 2;
    if (battler == &dword_3000FD8->currentActor->battler) {
        s32 animation = dword_3000FD8->currentActor->battler.field_77_bits.field_77_3 ? 5 : 10;
        sub_8082E1C(battler, animation, 0, NULL);
    } else {
        sub_8082E1C(battler, 5, 0, NULL);
    }
    battler->sprite->animationEndAction = 1;
    handler->field_4 = sub_8109128;
}

void sub_8109128(BattleStateHandler* handler) {
    Battler* battler = handler->field_8;
    dword_3000FD8->field_B_2 = 1;
    if (battler->field_4C != 0) {
        dword_3000FD8->field_B_2 = 0;
        handler->field_4 = NULL;
        return;
    }
    battler->field_B2 -= 179;
    battler->position.z = battler->field_40 + battler->field_B2;
    if (battler->field_B2 <= 0) {
        if (battler != &dword_3000FD8->currentActor->battler) {
            sub_8082E1C(battler, 6, 0, NULL);
        }
        battler->sprite->animationEndAction = 1;
        battler->field_77_bits.field_77_0 = 1;
        handler->field_4 = sub_81091B8;
    }
}

void sub_81091B8(BattleStateHandler* handler) {
    Battler* battler = handler->field_8;
    dword_3000FD8->field_B_2 = 1;
    if (battler->field_4C != 0) {
        dword_3000FD8->field_B_2 = 0;
        handler->field_4 = NULL;
        return;
    }
    battler->field_B2 -= 179;
    battler->position.z = battler->field_40 + battler->field_B2;
    if (battler->position.z <= battler->actor->homeZ) {
        battler->field_58 = 0;
        battler->field_77_bits.field_77_0 = 0;
        battler->position.z = battler->actor->homeZ;
        if (battler != &dword_3000FD8->currentActor->battler) {
            sub_8082E1C(battler, 8, 0, NULL);
        }
        handler->field_4 = sub_8109240;
    }
}

void sub_8109240(BattleStateHandler* handler) {
    Battler* battler = handler->field_8;
    dword_3000FD8->field_B_2 = 1;
    if (battler->field_4C != 0) {
        dword_3000FD8->field_B_2 = 0;
        handler->field_4 = NULL;
        return;
    }
    if (battler == &dword_3000FD8->currentActor->battler) {
        s32 shift = battler->field_77_byte >> 3;
        sub_8082E1C(battler, 1 & (shift ^ 1), 0, NULL);
    } else {
        if (battler->sprite->animationComplete == 0) {
            return;
        }
        sub_8082E1C(battler, 0, 0, NULL);
    }
    dword_3000FD8->field_B_2 = 0;
    handler->field_4 = NULL;
}

// The item shown at index: values[index] + offset, or 4 for the end mark.
static inline s32 getItemValue(u8* values, s32 index, s32 offset) {
    s32 value = values != NULL ? values[index] : 5;

    if (value == 127) {
        value = 4;
    } else if (values != NULL) {
        value += offset;
    }
    return value;
}

void sub_81092B8(struc_3000FD8_310* handler) {
    s32 count = handler->field_12;
    s32 offset = handler->field_14;
    u8* values = (u8*)handler->field_C;
    s32 i;

    if (dword_3000FD8->field_7_5 != 0) {
        Battler* selected = dword_3000FD8->field_30C[dword_3000FD8->field_7_5 - 5];

        for (i = 0; getItemValue(values, i, offset) != selected->field_9C; i++) {
        }
        if (dword_3000FD8->field_2FC[i] != NULL) {
            sub_807C298(dword_3000FD8->field_2FC[i]);
        }
        dword_3000FD8->field_2FC[i] = selected;
        dword_3000FD8->field_30C[dword_3000FD8->field_7_5 - 5] = NULL;
        dword_3000FD8->field_7_5 = i + 1;
    }

    for (i = 0; i < count; i++) {
        Battler* battler = dword_3000FD8->field_2FC[i];

        if (battler == NULL) {
            battler = sub_807BF34(NULL, 0x7001, dword_3000FD8->currentActor->battler.field_38 / 256,
                                  dword_3000FD8->currentActor->battler.field_3C / 256, 48, 0, 1);
            battler->field_74 = -1;
            battler->field_78_5 = 1;
            dword_3000FD8->field_2FC[i] = battler;
        }
        battler->field_9C = getItemValue(values, i, offset);
        battler->field_A0 = 0;
    }
    for (i = count; i < 4; i++) {
        if (dword_3000FD8->field_2FC[i] != NULL) {
            sub_807C298(dword_3000FD8->field_2FC[i]);
        }
        dword_3000FD8->field_2FC[i] = NULL;
    }
    handler->field_16 = count;
    dword_3000FD8->field_314 = 0;
    dword_3000FD8->field_316 = DIVIDE(dword_3000FD8->field_310->field_10 << 8, count);
    handler->field_4 = sub_810958C;
}

void sub_810958C(struc_3000FD8_310* handler) {
    sub_810971C(handler);
    dword_3000FD8->field_314 += 0x400;
    if (dword_3000FD8->field_314 >= 0x2000) {
        dword_3000FD8->field_314 = 0x2000;
        if (dword_3000FD8->field_2FC[dword_3000FD8->field_310->field_10]->field_4C != 0) {
            handler->field_4 = sub_810D4E0;
        } else {
            dword_3000FD8->field_7_5 = 0;
            handler->field_4 = sub_810971C;
        }
    }
}

void sub_8109600(struc_3000FD8_310* handler) {
    // Hangs if there is no handler (an assertion?)
    while (handler == NULL) {
    }
    sub_810971C(handler);
    handler->field_4 = sub_8109600;
    dword_3000FD8->field_314 -= 0x400;
    if (dword_3000FD8->field_314 <= 0) {
        for (s32 i = 0; i < 5; i++) {
            Battler* battler = dword_3000FD8->field_2FC[i];

            if (battler != NULL) {
                ((BattleStateHandler*)battler->field_4C)->field_4 = NULL;
                sub_807C298(battler);
                dword_3000FD8->field_2FC[i] = NULL;
            }
        }
        if (dword_3000FD8->field_310 != NULL) {
            handler->field_4 = NULL;
            dword_3000FD8->field_310 = NULL;
        }
        gGameState.input.repeatInterval = 4;
    }
}

// Turns the ring of item sprites towards the selected one and moves the sprites with it.
void sub_810971C(struc_3000FD8_310* handler) {
    BattleActor* actor = dword_3000FD8->currentActor;
    s32 x = actor->battler.position.x;
    s32 y = actor->battler.position.y;
    s32 count = handler->field_16;
    s32 radius = dword_3000FD8->field_314;
    s32 selected = dword_3000FD8->field_310->field_10;
    s32 angle = dword_3000FD8->field_316;
    s32 target = DIVIDE(selected << 8, count);
    s32 difference = (target - angle) & 0xFF;
    s32 step = DIVIDE(count / 2 + 32, count);
    s32 i;

    if (difference < 128) {
        if (difference < step) {
            angle = target;
        } else {
            angle += step;
        }
    } else {
        difference -= 256;
        if (difference > -step) {
            angle = target;
        } else {
            angle -= step;
        }
    }
    angle &= 0xFF;
    dword_3000FD8->field_316 = angle;
    if (count > 1) {
        gGameState.input.repeatInterval = 8;
    } else {
        gGameState.input.repeatInterval = 4;
    }

    for (i = 0; i < 4; i++) {
        Battler* battler = dword_3000FD8->field_2FC[i];
        if (battler == NULL) {
            continue;
        }

        s32 state = 0;
        switch (battler->field_9C) {
            case 0:
                break;
            case 1:
                if (dword_3000FD8->brothers[0]->battler.field_76_1 != 1
                    || dword_3000FD8->brothers[1]->battler.field_76_1 != 1
                    || dword_3000FD8->field_340 == 0
                    || (dword_3000FD8->brothers[0]->status & 0x300)
                    || (dword_3000FD8->brothers[1]->status & 0x300)) {
                    state = 1;
                }
                break;
            case 2:
                if (dword_3000FD8->itemCount == 0 || (actor->status & 0x8000)) {
                    state = 1;
                }
                break;
            case 3:
                if ((dword_3000FD8->encounter->field_0 & 0x80)
                    || (dword_3000FD8->brothers[0]->battler.field_76_1 == 1
                        && (dword_3000FD8->brothers[0]->status & 0x300))
                    || (dword_3000FD8->brothers[1]->battler.field_76_1 == 1
                        && (dword_3000FD8->brothers[1]->status & 0x300))) {
                    state = 1;
                }
                break;
            case 4:
                break;
            case 5:
                dword_3000FD8->field_310->field_10 = 0;
                selected = 0;
                if (actor->battler.field_2C != NULL) {
                    state = 2;
                }
                break;
        }
        battler->field_A0 = state;
        if (i == dword_3000FD8->field_7_5 - 1) {
            continue;
        }

        s32 animation = battler->field_9C;
        if (animation == 5) {
            animation = 4;
        }
        if (state == 1) {
            animation += 5;
        }
        if (battler->sprite->animation != animation) {
            sub_8082E1C(battler, animation, 0, NULL);
        }

        s32 scale;
        if (count > 1) {
            s32 itemAngle = DIVIDE(i << 8, count) - angle;
            s32 offsetX = word_8198504[itemAngle & 0xFF] / 64 * radius / 256;
            s32 offsetY = word_8198584[itemAngle & 0xFF] / 64 * radius / 256 - 0x2000;

            scale = DIVIDE(0xC80000, 0xC80 - offsetY / 16);
            battler->position.x = x + offsetX * scale / 4096;
            battler->position.y = y + scale * 0x6400 / 4096 - 0x6400;
            battler->field_84 = x + offsetX;
            battler->field_88 = x + offsetY;
        } else {
            scale = DIVIDE(0xC80000, 0xC80 - (radius - 0x2000) / 16);
            battler->position.x = x;
            battler->position.y = y + scale * 0x6400 / 4096 - 0x6400;
        }

        if (i == selected && state == 0) {
            if (handler->field_18 != 0) {
                battler->position.z += handler->field_18;
                handler->field_18 -= 0x80;
                if (word_8198504[1] / 64 * 2 + 0x3000 >= battler->position.z) {
                    battler->field_AC = 0;
                    handler->field_18 = 0;
                }
            } else {
                battler->position.z =
                    word_8198504[(battler->field_AC++ * 4 + 1) & 0xFF] / 64 * 2 + 0x3000;
            }
        } else {
            battler->position.z = 0x3000;
        }

        if (state == 2) {
            battler->sprite->field_11_2 = 1;
            battler->sprite->xScale = 128;
            battler->sprite->yScale = 128;
        } else {
            battler->sprite->field_11_2 = 0;
            battler->sprite->xScale = scale / 16;
            battler->sprite->yScale = scale / 16;
        }
        if (i != selected) {
            battler->sprite->field_11_2 = 1;
        }
    }
}

// Draws a symbol over each item sprite.
void sub_8109C08(void) {
    OamNode* node = dword_3000D74->field_38;

    for (s32 i = 0; i < 5; i++) {
        Battler* battler = dword_3000FD8->field_2FC[i];

        if (battler != NULL) {
            s32 animation = battler->sprite->animation;
            if (animation == 5) {
                animation = 4;
            }
            if (animation > 4) {
                animation -= 5;
            }

            s32 x = battler->sprite->xPosition;
            s32 y = battler->sprite->yPosition;
            s32 tile = byte_820112C[animation] + 93;
            if (animation == 3) {
                x = (x - 8) & 0x1FF;
                node->attr0 = ((y - 4) & 0xFF) | 0x4000;
                node->attr1 = x;
            } else {
                x = (x - 16) & 0x1FF;
                node->attr0 = ((y - 4) & 0xFF) | 0x4000;
                node->attr1 = x | 0x4000;
            }
            node->attr2 = tile | 0xD800;

            OamNode* nextFree = node->next;
            OamNode* previousFree = node->previous;
            OamNode* next = battler->sprite->field_34;
            OamNode* previous = next->previous;
            node->unused = 0;
            node->sortKey = previous->sortKey;
            nextFree->previous = previousFree;
            previousFree->next = nextFree;
            node->previous = previous;
            node->next = next;
            previous->next = node;
            next->previous = node;
            dword_3000D74->field_2++;
            node = nextFree;
        }
    }
    dword_3000D74->field_38 = node;
}

// Makes a battler jump to a position (24.8) and scales it to its normal size.
BattleStateHandler* sub_8109CF4(Battler* battler, s32 x, s32 y, s32 z, s32 height) {
    BattleStateHandler* handler = (BattleStateHandler*)battler->field_4C;
    s32 duration;
    s32 speed;

    if (handler == NULL) {
        handler = sub_807FF48(sub_8109DC4, battler);
        battler->field_4C = (u32)handler;
    }
    sub_8087878(&duration, &speed, battler->position.z, z, height);
    battler->field_A4 = duration;
    battler->field_A8 = speed;
    battler->field_7C = DIVIDE(0x2CC000, duration * (duration / 32) / 64);
    battler->field_84 = x;
    battler->field_88 = y;
    battler->field_8C = z;
    battler->field_98 = height;
    battler->field_94 = battler->sprite->xScale;
    handler->field_12 = battler->field_38 / 256;
    handler->field_14 = battler->field_3C / 256;
    handler->field_10 = 0;
    return handler;
}

void sub_8109DC4(BattleStateHandler* handler) {
    Battler* battler = handler->field_8;

    handler->field_10 += battler->field_7C;
    if (handler->field_10 > 0x4000) {
        battler->position.x = battler->field_84;
        battler->position.y = battler->field_88;
        battler->position.z = battler->field_8C;
        battler->sprite->xScale = 0x100;
        battler->sprite->yScale = 0x100;
        handler->field_4 = NULL;
        battler->field_4C = 0;
    } else {
        s32 time = handler->field_10;
        s32 startX = handler->field_12 << 8;
        s32 startY = handler->field_14 << 8;
        s32 targetX = battler->field_84;
        s32 targetY = battler->field_88;
        s32 progress = time / 64;

        battler->position.x = startX + (targetX - startX) * progress / 256;
        battler->position.y = startY + (targetY - startY) * progress / 256;
        battler->position.z =
            sub_80877FC(time, battler->field_A4, battler->field_A8, battler->field_98);

        s32 startScale = battler->field_94;
        battler->sprite->yScale = battler->sprite->xScale =
            startScale + (0x100 - startScale) * progress / 256;
    }
}

s32 sub_8109E8C(s32 selection, s32 count) {
    selection &= 0x7F;
    if (dword_3000FD8->field_7_5 == 0) {
        Battler* battler = dword_3000FD8->field_2FC[selection];
        if ((battler == NULL || battler->field_4C == 0)
            && dword_3000FD8->currentActor->battler.field_40 == 0) {
            if ((gGameState.input.repeated & 0x20) != 0 && count != 1) {
                selection = selection > 0 ? selection - 1 : count - 1;
                dword_3000FD8->field_316--;
                MusicPlayerPlaySfx(0x78, -1);
            }
            if ((gGameState.input.repeated & 0x10) != 0 && count != 1) {
                selection = selection < count - 1 ? selection + 1 : 0;
                dword_3000FD8->field_316++;
                MusicPlayerPlaySfx(0x78, -1);
            }
        }
    }
    dword_3000FD8->field_310->field_10 = selection;
    return selection;
}

s32 sub_8109F4C(s32 selection) {
    Battler* battler = dword_3000FD8->field_2FC[selection];
    if (dword_3000FD8->field_7_5 != 0 || battler == NULL
        || battler->field_4C != 0) {
        return 0;
    }
    s32* result = &battler->field_A0;
    if (*result == 2) {
        return 0;
    }
    Battler* currentBattler = &dword_3000FD8->currentActor->battler;
    s16* valuePointer = (s16*)&currentBattler->field_B2;
    s16 value = *valuePointer;
    if (value < 0) {
        return 0;
    }
    s32 limit = 0x3000 - (sub_8083E78(currentBattler->actor) << 8);
    if (currentBattler->position.z < limit) {
        return 0;
    }
    currentBattler->position.z = limit;
    *valuePointer = -*valuePointer / 2;
    if (*result == 1) {
        return 0;
    }
    if (battler->field_9C == 4) {
        return -1;
    }
    if (battler->field_9C > 4) {
        if (battler->field_9C == 5) {
            return -1;
        }
    }
    MusicPlayerPlaySfx(0x77, -1);
    return 1;
}

// Sets an affine matrix that scales vertically, in the shadow OAM being filled.
static inline void setVerticalScale(s32 matrix, s32 scale) {
    volatile OamData* affine = &gGameState.oamBuffers[gGameState.field_888_3][matrix * 4];
    affine[0].affineParam = 0x100;
    affine[1].affineParam = 0;
    affine[2].affineParam = 0;
    affine[3].affineParam = DIVIDE(0x10000, scale);
}

// Draws a decimal number (BCD) with its right edge at x.
static inline void drawDigits(u32 value, s32 x, s32 y, s32 tile) {
    y &= 0xFF;
    u16* oam = gGameState.oamCursor;
    do {
        s32 digitTile = (value & 0xF) * 2 + tile;

        x = (x - 8) & 0x1FF;
        oam[0] = y | 0x8000;
        oam[1] = x;
        oam[2] = digitTile | 0xB000;
        oam += 4;
        value >>= 4;
    } while (value != 0);
    gGameState.oamCursor = oam;
}

// Draws two numbers on two sides of a turning box.
void sub_8109FEC(u32 first, u32 second, s32 x, s32 y, s32 angle) {
    if (angle == 0) {
        drawDigits(first, x, y, 192);
    } else {
        u16* oam = gGameState.oamCursor;
        s32 startX = x;
        s32 middleY = y;
        s32 sine = word_8198504[angle & 0xFF] / 64;
        s32 cosine = word_8198584[angle & 0xFF] / 64;
        s32 matrix = dword_3000FD8->field_7_0;

        setVerticalScale(matrix, sine);
        y = (middleY - cosine * 5 / 256) & 0xFF;
        do {
            s32 tile = (first & 0xF) * 2 + 192;

            x = (x - 8) & 0x1FF;
            oam[0] = y | 0x8100;
            oam[1] = x | (matrix << 9);
            oam[2] = tile | 0xB000;
            oam += 4;
            first >>= 4;
        } while (first != 0);

        matrix--;
        setVerticalScale(matrix, cosine);
        y = (middleY + sine * 5 / 256) & 0xFF;
        x = startX;
        do {
            s32 tile = (second & 0xF) * 2 + 192;

            x = (x - 8) & 0x1FF;
            oam[0] = y | 0x8100;
            oam[1] = x | (matrix << 9);
            oam[2] = tile | 0xB000;
            oam += 4;
            second >>= 4;
        } while (second != 0);
        dword_3000FD8->field_7_0 = matrix - 1;
        gGameState.oamCursor = oam;
    }
}

// Like sub_8109FEC, but only turns the digits that differ.
void sub_810A240(u32 first, u32 second, s32 x, s32 y, s32 angle) {
    angle &= 0x3F;
    if (angle == 0) {
        drawDigits(first, x, y, 73);
    } else {
        u16* oam = gGameState.oamCursor;
        s32 startX = x;
        s32 middleY = y;
        s32 sine = word_8198504[angle & 0xFF] / 64;
        s32 cosine = word_8198584[angle & 0xFF] / 64;
        s32 matrix = dword_3000FD8->field_7_0;

        setVerticalScale(matrix, sine);
        y = (middleY - cosine * 7 / 256) & 0xFF;
        s32 from = first;
        s32 to = second;
        do {
            s32 digit = from & 0xF;

            if (digit != (to & 0xF)) {
                s32 tile = digit * 2 + 73;

                x = (x - 8) & 0x1FF;
                oam[0] = y | 0x8100;
                oam[1] = x | (matrix << 9);
                oam[2] = tile | 0xB000;
                oam += 4;
            }
            from >>= 4;
            to >>= 4;
        } while (from != 0);

        matrix--;
        setVerticalScale(matrix, cosine);
        y = (middleY + sine * 7 / 256) & 0xFF;
        x = startX;
        do {
            u32 digit = second & 0xF;
            s32 tile = digit * 2 + 73;

            x = (x - 8) & 0x1FF;
            if ((first & 0xF) != digit) {
                oam[0] = y | 0x8100;
                oam[1] = (matrix << 9) | x;
            } else {
                oam[0] = middleY | 0x8000;
                oam[1] = x;
            }
            oam[2] = tile | 0xB000;
            oam += 4;
            first >>= 4;
            second >>= 4;
        } while (second != 0);
        dword_3000FD8->field_7_0 = matrix - 1;
        gGameState.oamCursor = oam;
    }
}

// Draws a number scaled vertically. centered: x is its center.
void sub_810A4C8(u32 value, s32 x, s32 y, s32 scale, s32 centered) {
    if (scale <= 0) {
        return;
    }
    if (scale > 0xFF) {
        drawDigits(value, x, y, 73);
    } else {
        u16* oam = gGameState.oamCursor;
        s32 matrix = dword_3000FD8->field_7_0--;

        s32 inverse = DIVIDE(0x10000, scale);
        volatile OamData* affine = &gGameState.oamBuffers[gGameState.field_888_3][matrix * 4];
        affine[0].affineParam = inverse;
        affine[1].affineParam = 0;
        affine[2].affineParam = 0;
        affine[3].affineParam = scale;
        y = (y - 8) & 0xFF;
        x -= 4;
        if (centered) {
            x = sub_810D260(value, x);
        }
        do {
            s32 tile = (value & 0xF) * 2 + 73;

            x = (x - 8) & 0x1FF;
            oam[0] = y | 0x8300;
            oam[1] = x | (matrix << 9);
            oam[2] = tile | 0xB000;
            oam += 4;
            value >>= 4;
        } while (value != 0);
        gGameState.oamCursor = oam;
    }
}
