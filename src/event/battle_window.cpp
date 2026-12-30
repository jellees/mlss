#include "global.h"
#include "common.h"
#include "sprite.h"
#include "main.h"
#include "event/battle_ai_1.h"

#define DIVIDE                                                             \
    ((int (*)(int, int))((u8*)dword_3001038                              \
                         + ((u8*)&loc_819832C - (u8*)&loc_8198220)))
#define SQRT ((int (*)(int))dword_3001038)

struct BattleStateHandler {
    void* field_0;
    void (*field_4)(BattleStateHandler*); // Called every frame. NULL: remove the handler
    void* field_8;
    void* field_C;
    s16 field_10;
    s16 field_12;
    s16 field_14;
    s16 field_16;
    s16 field_18;
};

extern u32 dword_89F808C[];
extern u16 word_84FB588[];
extern u8 byte_8201137[];

extern "C" {
void sub_807C298(Battler*);
BattleStateHandler* sub_807D2D0(void (*)(BattleStateHandler*), s32, void*);
void sub_807FB34(Sprite*);
BattleStateHandler* sub_807FF48(void (*)(BattleStateHandler*), void*);
BattleStateHandler* sub_807FFD8(void*, void (*)(BattleStateHandler*));
void sub_80827F0(s32, void*, void*, s32, s32, s32);
s32 sub_8083F20(s32, void*, s32);
void sub_8084578(void*, s32, s32, s32, s32, s32, s32);
void sub_80847B0(void*, s32, s32, s32);
void sub_80850F8(void*, u8, void*, s32, s32);
void sub_808520C(void*, s32, s32, s32, void*, s32);
void sub_8085260(void*, s32);
u8 sub_8085A6C(Battler*);
BattleActor* sub_808761C(BattleActor*);
void sub_810A648(s32, s32, s32, s32, s32);
void sub_810AA24(BattleStateHandler*);
void sub_810AB34(BattleStateHandler*);
void sub_810B318(BattleStateHandler*);
void sub_810B680(BattleStateHandler*);
void sub_810B908(s32);
void sub_810B99C(BattleStateHandler*);
void sub_810BD88(BattleStateHandler*);
void sub_810C05C(BattleStateHandler*);
void sub_810C0C8(s32);
void sub_810D5F4(BattleStateHandler*);
void sub_810D624(BattleStateHandler*);
void sub_810D694(BattleStateHandler*);

void sub_810C2B4(BattleStateHandler*);
void sub_810C398(BattleStateHandler*);
u8 sub_810C414(BattleActor*, s32);
void sub_810C950(void);
void sub_810C9A4(s32);
BattleStateHandler* sub_810C9DC(s32);
void sub_810CA30(void);
void sub_810CA8C(u8);
void sub_810CAA8(s32);
void sub_810CAD0(void);
void sub_810CB04(s32, s32);
void sub_810CB84(void);
void sub_810CBC8(void);
void sub_810CBDC(BattleStateHandler*);
void sub_810CC0C(BattleStateHandler*);
void sub_810CC4C(BattleStateHandler*);
void sub_810CC8C(BattleStateHandler*);
void sub_810CCB0(void);
void sub_810CCC8(void);
void sub_810CCF4(void);
void sub_810CD30(BattleStateHandler*);
void sub_810CD98(BattleStateHandler*);
void sub_810CDB4(void);
void sub_810CDFC(BattleStateHandler*);
void sub_810CE88(BattleStateHandler*);
void sub_810CEC0(BattleStateHandler*);
void sub_810CF04(void);
void sub_810CF84(void*);
void sub_810D00C(void);
void sub_810D038(void*);
void sub_810D098(u16);
void sub_810D11C(void);
void sub_810D170(void);
void sub_810D1A4(BattleStateHandler*);
void sub_810D1D8(s32);
void sub_810D228(s32, s32, s32);
s32 sub_810D260(s32, s32);
}

// Removes the handler of a brother and hides its sprite.
static inline void removeBrotherHandler(s32 index) {
    BattleStateHandler* handler = (BattleStateHandler*)dword_3000FD8->field_284[index];

    if (handler != NULL) {
        sub_807FB34((Sprite*)handler->field_8);
        dword_3000FD8->field_284[index] = NULL;
        handler->field_4 = NULL;
    }
}

// Compares an enemy with the best targets found so far. along is its distance in the direction pressed and
// across the distance to the side.
static inline void considerTarget(BattleActor* actor, s32 along, s32 across, BattleActor** nearestActor,
                                  s32* nearest, BattleActor** farthestActor, s32* farthest) {
    if (!actor->field_110_bits.field_110_5 && actor->battler.field_76_1 == 2) {
        s32 alongSquared = along * along;
        s32 squared = alongSquared + across * across;

        if (along > 0) {
            s32 distance = DIVIDE(squared, along);
            if (*nearest > distance) {
                *nearest = distance;
                *nearestActor = actor;
            }
        } else {
            s32 distance = DIVIDE(alongSquared, SQRT(squared));
            if (distance > *farthest) {
                *farthest = distance;
                *farthestActor = actor;
            }
        }
    }
}

extern "C" {

static inline void hideMessageWindow() {
    sub_8085260(dword_3000FD8->field_250, 0);
    sub_8085260(dword_3000FD8->field_250, 1);
}

void sub_810C2B4(BattleStateHandler* handler) {
    s16 index = handler->field_16 & 1;

    if (dword_3000FD8->field_B_7) {
        removeBrotherHandler(index);
    } else if (dword_3000FD8->field_284[index] != NULL) {
        BattleActor* brother = dword_3000FD8->brothers[index];
        Sprite* sprite = (Sprite*)handler->field_8;

        sprite->field_11_2 = !dword_3000FD8->field_2BF_0 || (brother->status & 0x300) ? 1 : 0;
        if (brother->battler.field_76_1 != 1) {
            removeBrotherHandler(index);
        }
    }
}

void sub_810C398(BattleStateHandler* handler) {
    if (dword_3000FD8->field_B_7) {
        removeBrotherHandler(handler->field_16 & 1);
    } else {
        Sprite* sprite = (Sprite*)handler->field_8;

        sprite->xScale = sprite->yScale -= 64;
        if (sprite->yScale <= 0x100) {
            sprite->xScale = sprite->yScale = 0x100;
            sprite->paused = 0;
            handler->field_4 = sub_810C2B4;
        }
        sub_807BC90(sprite);
    }
}

// Moves the target of an actor's action with the D-pad.
u8 sub_810C414(BattleActor* actor, s32 mode) {
    Battler* target = actor->battler.field_2C;
    BattleActor* other;
    s32 i;

    BattleActor* farthestActor;
    BattleActor* nearestActor;
    // The result is never used: every path below sets nearestActor again before reading it
    for (s32 j = 0; j < BATTLE_ACTOR_COUNT; j++) {
        other = dword_3000FD8->actors[j];
        if (other->battler.field_76_1 == 2) {
            nearestActor = other;
        }
    }

    if (mode == 3) {
        if (target == NULL) {
            if (gGameState.input.repeated & DPAD_DOWN) {
                target = &sub_808761C(actor)->battler;
            }
        } else if (gGameState.input.repeated & DPAD_UP) {
            target = NULL;
        }
    } else if (mode == 1) {
        if (target == &actor->battler && (gGameState.input.repeated & DPAD_UP)) {
            target = NULL;
        } else if (target == NULL) {
            if (gGameState.input.repeated & DPAD_DOWN) {
                target = &actor->battler;
            }
        } else if (gGameState.input.repeated & DPAD_ANY) {
            if (dword_3000FD8->brothers[1] != NULL && target == &dword_3000FD8->brothers[0]->battler) {
                if (dword_3000FD8->brothers[1]->battler.field_76_1 == 1) {
                    target = &dword_3000FD8->brothers[1]->battler;
                }
            } else if (dword_3000FD8->brothers[0]->battler.field_76_1 == 1) {
                target = &dword_3000FD8->brothers[0]->battler;
            }
        }
    } else if (mode == 0x81) {
        if (gGameState.input.repeated & DPAD_UP) {
            target = NULL;
        } else if (gGameState.input.repeated & DPAD_DOWN) {
            target = &actor->battler;
        }
    } else if (target == NULL) {
        if (gGameState.input.repeated & DPAD_RIGHT) {
            target = (Battler*)dword_3000FD8->field_1BC;
        }
    } else {
        s32 targetX = target->field_38 / 256 + target->actor->stats->field_4;
        s32 targetY = target->field_3C / 256 + target->actor->stats->field_5;
        s32 farthest = 0;
        s32 nearest = 0x7FFFFFFF;
        farthestActor = NULL;
        nearestActor = NULL;

        if (gGameState.input.repeated & DPAD_UP) {
            for (i = 0; i < BATTLE_ACTOR_COUNT; i++) {
                other = dword_3000FD8->actors[i];
                if (other->battler.field_76_1 != 3) {
                    s32 along = targetY - other->battler.field_3C / 256 - other->stats->field_5;
                    s32 across = other->battler.field_38 / 256 + other->stats->field_4 - targetX;
                    considerTarget(other, along, across, &nearestActor, &nearest, &farthestActor, &farthest);
                }
            }
        } else if (gGameState.input.repeated & DPAD_DOWN) {
            for (i = 0; i < BATTLE_ACTOR_COUNT; i++) {
                other = dword_3000FD8->actors[i];
                if (other->battler.field_76_1 != 3) {
                    s32 along = other->battler.field_3C / 256 + other->stats->field_5 - targetY;
                    s32 across = other->battler.field_38 / 256 + other->stats->field_4 - targetX;
                    considerTarget(other, along, across, &nearestActor, &nearest, &farthestActor, &farthest);
                }
            }
        } else if (gGameState.input.repeated & DPAD_LEFT) {
            if (target == dword_3000FD8->field_1BC) {
                target = NULL;
            } else {
                for (i = 0; i < BATTLE_ACTOR_COUNT; i++) {
                    other = dword_3000FD8->actors[i];
                    if (other->battler.field_76_1 != 3) {
                        s32 along = targetX - other->battler.field_38 / 256 - other->stats->field_4;
                        s32 across = other->battler.field_3C / 256 + other->stats->field_5 - targetY;
                        considerTarget(other, along, across, &nearestActor, &nearest, &farthestActor,
                                       &farthest);
                    }
                }
            }
        } else if (gGameState.input.repeated & DPAD_RIGHT) {
            for (i = 0; i < BATTLE_ACTOR_COUNT; i++) {
                other = dword_3000FD8->actors[i];
                if (other->battler.field_76_1 != 3) {
                    s32 along = other->battler.field_38 / 256 + other->stats->field_4 - targetX;
                    s32 across = other->battler.field_3C / 256 + other->stats->field_5 - targetY;
                    considerTarget(other, along, across, &nearestActor, &nearest, &farthestActor, &farthest);
                }
            }
        }
        if (nearestActor != NULL) {
            target = &nearestActor->battler;
        } else if (farthestActor != NULL) {
            target = &farthestActor->battler;
        }
    }
    actor->battler.field_2C = target;
    return 1;
}

void sub_810C950(void) {
    removeBrotherHandler(0);
    removeBrotherHandler(1);
}

void sub_810C9A4(s32 index) {
    removeBrotherHandler(index);
}

BattleStateHandler* sub_810C9DC(s32 index) {
    if (dword_3000FD8->field_B_3) {
        return NULL;
    }

    BattleStateHandler* handler = (BattleStateHandler*)dword_3000FD8->field_284[index];
    if (handler != NULL) {
        return handler;
    }

    BattleStateHandler* newHandler = sub_807FFD8(&dword_3000FD8->field_48, sub_810C398);
    // Possible fake match: handler is NULL here
    newHandler->field_8 = handler;
    newHandler->field_16 = 0;
    dword_3000FD8->field_284[index] = (BattleSpriteHandler*)newHandler;
    return newHandler;
}

void sub_810CA30(void) {
    if (dword_3000FD8->brothers[0]->battler.field_76_1 == 1) {
        sub_810C0C8(0);
    } else {
        sub_810C9A4(0);
    }
    if (dword_3000FD8->brothers[1] != NULL) {
        if (dword_3000FD8->brothers[1]->battler.field_76_1 == 1) {
            sub_810C0C8(1);
        } else {
            sub_810C9A4(1);
        }
    }
}

void sub_810CA8C(u8 value) {
    dword_3000FD8->field_2F9 = value;
    sub_810CA30();
}

void sub_810CAA8(s32 index) {
    BattleStateHandler* handler = dword_3000FD8->field_27C[index];

    if (handler != NULL) {
        handler->field_4 = sub_810C05C;
    }
}

void sub_810CAD0(void) {
    BattleStateHandler* handler = dword_3000FD8->field_27C[0];
    if (handler != NULL) {
        handler->field_4 = sub_810C05C;
    }
    handler = dword_3000FD8->field_27C[1];
    if (handler != NULL) {
        handler->field_4 = sub_810C05C;
    }
}

void sub_810CB04(s32 index, s32 selection) {
    BattleStateHandler* handler = dword_3000FD8->field_27C[index];

    if (handler != NULL && handler->field_16 != selection) {
        handler->field_16 = selection;
        sub_8018218((u8*)dword_3000FD8->field_1F0 + (selection * 0x300 + 0x1880), (void*)0x6010DE0, 0x300,
                    32, 0);
        switch (selection) {
            case 0:
                handler->field_4 = sub_810B99C;
                break;
            case 1:
                handler->field_4 = sub_810BD88;
                break;
            case 2:
                handler->field_4 = sub_810BD88;
                break;
        }
    }
}

void sub_810CB84(void) {
    sub_80827F0(0, (u8*)dword_89F808C + *(dword_89F808C + word_84FB588[7]),
                (u8*)dword_3000FD8->field_1F0 + 0x1880, 0x900, 0, 0);
}

void sub_810CBC8(void) {
    sub_810B908(0);
    sub_810B908(1);
}

void sub_810CBDC(BattleStateHandler* handler) {
    BattleStateHandler* other = (BattleStateHandler*)handler->field_8;

    if (other->field_4 == NULL) {
        handler->field_4 = NULL;
    } else {
        REG_BG2VOFS = BUFFER_REG_BG2VOFS;
        REG_BG3VOFS = BUFFER_REG_BG3VOFS;
    }
}

void sub_810CC0C(BattleStateHandler* handler) {
    BattleStateHandler* other = (BattleStateHandler*)handler->field_8;

    handler->field_10 = 25 - other->field_14;
    if (handler->field_10 > 23) {
        handler->field_4 = NULL;
    } else {
        REG_BG2VOFS = BUFFER_REG_BG2VOFS - 24;
        REG_BG3VOFS = BUFFER_REG_BG3VOFS - 24;
    }
}

void sub_810CC4C(BattleStateHandler* handler) {
    handler->field_14 -= 3;
    if (handler->field_14 <= 0) {
        handler->field_4 = NULL;
    } else {
        REG_BG2VOFS = BUFFER_REG_BG2VOFS + handler->field_14;
        REG_BG3VOFS = BUFFER_REG_BG3VOFS + handler->field_14;
    }
}

void sub_810CC8C(BattleStateHandler* handler) {
    *(vs16*)REG_ADDR_BG2VOFS = -26;
    REG_BG3VOFS = BUFFER_REG_BG3VOFS - 32;
    handler->field_4 = NULL;
}

void sub_810CCB0(void) {
    BattleStateHandler* handler = sub_807D2D0(sub_810B680, 134, NULL);

    handler->field_14 = 0;
}

void sub_810CCC8(void) {
    BattleStateHandler* first = sub_807D2D0(sub_810D624, 0, NULL);
    first->field_14 = 0;

    BattleStateHandler* second = sub_807D2D0(sub_810D5F4, 24, NULL);
    second->field_8 = first;
}

void sub_810CCF4(void) {
    BattleStateHandler* handler = dword_3000FD8->field_28C;

    if (handler != NULL) {
        dword_3000FD8->field_28C = NULL;
        handler->field_4 = NULL;
        sub_8085260(dword_3000FD8->field_250, 2);
        sub_8085260(dword_3000FD8->field_250, 3);
    }
}

void sub_810CD30(BattleStateHandler* handler) {
    void* buffer = dword_3000FD8->field_1F0;
    s32 row = handler->field_16;
    if (row > 5) {
        row = 5;
    }

    sub_80850F8(dword_3000FD8->field_250, 2, buffer, 0,
                (row * 11 + 8) / 8 * byte_8201137[(u32)handler->field_C & 0xF]);
    handler->field_4 = sub_810B318;
}

void sub_810CD98(BattleStateHandler* handler) {
    BattleStateHandler* other = (BattleStateHandler*)handler->field_C;

    other->field_4 = NULL;
    handler->field_4 = NULL;
    dword_3000FD8->field_290 = NULL;
}

void sub_810CDB4(void) {
    if (dword_3000FD8->field_290 != NULL) {
        sub_8085260(dword_3000FD8->field_250, 4);
        sub_8085260(dword_3000FD8->field_250, 5);
        dword_3000FD8->field_290->field_4 = sub_810CD98;
    }
}

// The vertical range of the message window, for one of the windows of REG_WIN0V and REG_WIN1V
#define MESSAGE_WINDOW_RANGE ((BUFFER_REG_BG2VOFS + 153) | ((BUFFER_REG_BG2VOFS + 142) << 8))

void sub_810CDFC(BattleStateHandler* handler) {
    BattleStateHandler* scroll = dword_3000FD8->field_290;
    s32 row;
    if (scroll->field_12 <= 63) {
        row = 8;
    } else {
        row = scroll->field_12 / 256;
    }

    // Both offsets of the BG and both windows are set at once
    *(vu32*)REG_ADDR_BG2HOFS = (u16)(row - 7) | ((handler->field_16 - 6) << 16);
    *(vu32*)REG_ADDR_WININ = 0x3F3B3F3F;
    *(vu32*)REG_ADDR_WIN0H = 0x7FF07FF0;
    *(vu32*)REG_ADDR_WIN0V = MESSAGE_WINDOW_RANGE | (MESSAGE_WINDOW_RANGE << 16);
}

void sub_810CE88(BattleStateHandler* handler) {
    BattleStateHandler* other = (BattleStateHandler*)handler->field_C;

    other->field_16 -= 3;
    if (BUFFER_REG_BG2VOFS - 15 > other->field_16) {
        other->field_16 = BUFFER_REG_BG2VOFS - 15;
        sub_810AA24(handler);
        handler->field_4 = sub_810D694;
    }
}

void sub_810CEC0(BattleStateHandler* handler) {
    if (dword_3000FD8->field_B_6) {
        sub_810CE88(handler);
    } else if (handler->field_16 > 0) {
        handler->field_16--;
    } else if (handler->field_18 == 0) {
        handler->field_12 += 64;
    }
}

void sub_810CF04(void) {
    if (dword_3000FD8->field_290 == NULL) {
        dword_3000FD8->field_290 = sub_807FF48(sub_810CEC0, NULL);
        dword_3000FD8->field_B_6 = 1;

        BattleStateHandler* handler = sub_807D2D0(sub_810CDFC, 134, (void*)sub_810AB34);
        dword_3000FD8->field_290->field_C = handler;
        handler->field_16 = BUFFER_REG_BG2VOFS;
        BUFFER_REG_WININ = 0x3F3F;
        BUFFER_REG_WINOUT = 0x3F3B;
    }
}

void sub_810CF84(void* text) {
    hideMessageWindow();
    sub_8084578(dword_3000FD8->field_250, 0, 0, 0, 0, 14, 3);
    sub_80847B0(dword_3000FD8->field_250, 1, 0, 1);
    s32 width = sub_8083F20(3, text, 0);
    sub_808520C(dword_3000FD8->field_250, 0, 96 - width, 6, text, 145);
}

void sub_810D00C(void) {
    sub_8085260(dword_3000FD8->field_250, 0);
    sub_8085260(dword_3000FD8->field_250, 1);
}

void sub_810D038(void* text) {
    sub_810D00C();
    sub_8084578(dword_3000FD8->field_250, 0, 0, 13, 0, 18, 3);
    sub_80847B0(dword_3000FD8->field_250, 1, 0, 0);
    sub_808520C(dword_3000FD8->field_250, 0, 7, 6, text, 145);
}

void sub_810D098(u16 index) {
    if (dword_3000FD8->field_2BC > 19) {
        sub_8018218(&dword_3000FDC->field_4E70[index * 0x200], (void*)0x60113A0, 0x100, 32, 0);
    } else if ((u8)(dword_3000FD8->field_2BC - 1) <= 17) {
        sub_8018218(&dword_3000FDC->field_4E70[(index * 16 + 8) * 32], (void*)0x60113A0, 0x100, 32, 0);
    }
}

void sub_810D11C(void) {
    sub_80827F0(0, (u8*)dword_89F808C + *(dword_89F808C + word_84FB588[8]), dword_3000FDC->field_4E70, -1, 0,
                0);
    dword_3000FD8->field_2BC = 0;
}

void sub_810D170(void) {
    Battler* battler = dword_3000FD8->field_278;

    if (battler != NULL) {
        battler->field_80 = 0;
        sub_807C298(battler);
        dword_3000FD8->field_278 = NULL;
    }
}

void sub_810D1A4(BattleStateHandler* handler) {
    Battler* battler = (Battler*)handler->field_8;

    battler->field_79_4 = 0;
    if (battler->field_80 == 0 || sub_8085A6C(battler)) {
        handler->field_4 = NULL;
    }
}

void sub_810D1D8(s32 value) {
    BattleActor* actor = dword_3000FD8->currentActor;
    s32 x = actor->battler.field_38 / 256 - 4;
    s32 y = actor->battler.field_3C / 256;
    s32 z = actor->homeZ / 256 + 24;

    sub_810A648(x, y, z, value, 0x7001);
}

void sub_810D228(s32 x, s32 y, s32 z) {
    Battler* battler = dword_3000FD8->field_278;

    battler->position.x = battler->field_84 = x << 8;
    battler->position.y = battler->field_88 = y << 8;
    battler->position.z = battler->field_8C = z << 8;
}

s32 sub_810D260(s32 value, s32 base) {
    u32 remaining = value;
    s32 width = 0;

    do {
        remaining >>= 4;
        width += 4;
    } while (remaining != 0);
    return base + width;
}

}
