#include "global.h"
#include "common.h"
#include "random.h"
#include "sprite.h"
#include "music_player.h"
#include "event/battle_ai_2.h"

extern s8 byte_82010EC[];
extern s8 byte_82010F1[];
extern s8 byte_8201100[];
extern s8 byte_82010FB[];
extern s8 byte_82010F6[];
extern s8 byte_820110F[];
extern s8 byte_8201119[];
extern s8 byte_8201105[];
extern s8 byte_8201123[];
extern s8 byte_8201127[];
extern s8 byte_83BA960[];

struct BattleStatusHandler {
    void* field_0;
    void (*field_4)(BattleStatusHandler*); // Called every frame. NULL: remove the handler
    BattleActor* field_8;
    void* field_C;
    s16 field_10; // Delay
};

extern "C" {
bool sub_8107F84(BattleActor* actor, int chance);
bool sub_8108084(BattleActor* actor, int chance);
bool sub_8108180(BattleActor* actor, int chance);
bool sub_810835C(BattleActor* actor, int chance);
bool sub_81083EC(BattleActor* actor, int chance);
bool sub_81084B4(BattleActor* actor, int chance);
bool sub_8108D2C(BattleActor* actor, int chance);
bool sub_8108D8C(BattleActor* actor, int chance);
bool sub_8108DE4(BattleActor* actor, int chance);
bool sub_8108E3C(BattleActor* actor, int chance);
void sub_8107BA4(BattleActor* actor);
void sub_8107E6C(BattleActor* source, BattleActor* destination);
void sub_8108928(BattleActor* actor);
void sub_81089A4(BattleActor* actor);
void sub_8108A44(BattleStatusHandler* handler);
void sub_8108A9C(BattleStatusHandler* handler);
void sub_8108B10(BattleStatusHandler* handler);
void sub_8108B50(BattleStatusHandler* handler);
void sub_8108B84(BattleStatusHandler* handler);
void sub_8108BE0(BattleStatusHandler* handler);
void sub_8108C38(BattleActor* actor);
void sub_8108C64(BattleActor* actor);
void sub_8108C90(BattleActor* actor);
void sub_8108CBC(BattleActor* actor);
void sub_8108CD0(BattleActor* actor);
void sub_8108E94(BattleActor* actor);
void sub_8108EC8(BattleActor* actor, s32 flags);

BattleStatusHandler* sub_807FFB8(void (*callback)(BattleStatusHandler*));
u8 sub_8082B00();
Sprite* sub_8086E8C(Battler* battler);
}

// Prepares the sprite that the status effects are drawn with.
static inline void prepareEffectSprite(BattleActor* actor) {
    if (actor->field_120_bits.field_122_6 == 0) {
        actor->field_118 = sub_8086E8C(&actor->battler);
        actor->field_120_bits.field_122_6 = 1;
    }
}

// Draws up to five particles of a status effect.
void sub_8107BA4(BattleActor* actor) {
    if (--actor->field_126 == 0) {
        actor->field_126 = 5;
        if (++actor->field_128 > 25) {
            actor->field_128 = 0;
        }
    }

    Sprite* sprite = actor->battler.sprite;
    if (sprite->field_34 != NULL && !sprite->field_34->unused && !sprite->hidden) {
        s16 palette;
        for (palette = 0; palette < 16; palette++) {
            if ((sprite->field_14 >> palette) & 1) {
                break;
            }
        }

        OamNode* node = dword_3000D74->field_38;
        OamNode* first = node;
        s32 x = sprite->xPosition;
        s32 y = sprite->yPosition;
        for (s32 i = 0; i < 5; i++) {
            s32 time = actor->field_128;
            if (time >= byte_82010EC[i] && time <= byte_82010F1[i]) {
                time -= byte_82010EC[i];
                s32 frame = (time + byte_8201100[i]) % 10;
                node->attr0 = (byte_82010FB[i] + y - time) & 0xFF;
                node->attr1 =
                    ((byte_82010F6[i] + x + byte_820110F[frame]) & 0x1FF) | (byte_8201119[frame] << 12);
                node->attr2 = (palette << 12) | 0x800 | (byte_8201105[frame] + 184);
                dword_3000D74->field_2++;
                node->unused = 0;
                node = node->next;
            }
        }
        dword_3000D74->field_38 = node;
        node = node->previous;
        first->previous->next = node->next;
        node->next->previous = first->previous;
        node->next = sprite->field_34;
        first->previous = node->next->previous;
        first->previous->next = first;
        node->next->previous = node;
    }
}

bool sub_8107D58(BattleActor* actor, int flags, int value, int argument) {
    if (flags & 1) {
        return sub_8107F84(actor, value);
    }
    if (flags & 2) {
        return sub_8108084(actor, value);
    }
    if (flags & 12) {
        return sub_810857C(actor, (u16)value, argument);
    }
    if (flags & 0xC0) {
        return sub_81087F0(actor, (u16)value, argument);
    }
    if (flags & 0x30) {
        return sub_81086B4(actor, (u16)value, argument);
    }
    if (flags & 0x100) {
        return sub_8108180(actor, value);
    }
    if (flags & 0x200) {
        return sub_810835C(actor, value);
    }
    if (flags & 0x400) {
        return sub_81083EC(actor, value);
    }
    if (flags & 0x800) {
        return sub_81084B4(actor, value);
    }
    if (flags & 0x1000) {
        return sub_8108E3C(actor, value);
    }
    if (flags & 0x2000) {
        return sub_8108DE4(actor, value);
    }
    if (flags & 0x4000) {
        return sub_8108D8C(actor, value);
    }
    if (flags & 0x8000) {
        return sub_8108D2C(actor, value);
    }
    return 0;
}

void sub_8107E6C(BattleActor* source, BattleActor* destination) {
    destination->field_10A = source->field_10A;
    destination->field_10C = source->field_10C;
    destination->status = source->status;

    destination->field_120_3bit.field_120_0 = source->field_120_3bit.field_120_0;
    destination->field_120_3bit.field_120_3 = source->field_120_3bit.field_120_3;
    u32 sourceMasked = source->field_120_half & 0x1C0;
    u32 half = destination->field_120_half;
    half = (half & 0xFFFFFE3F) | sourceMasked;
    destination->field_120_half = half;

    destination->field_120_bits.field_121_1_3 = source->field_120_bits.field_121_1_3;
    destination->field_120_bits.field_121_4 = source->field_120_bits.field_121_4;

    destination->field_120_3bit.field_120_15 = source->field_120_3bit.field_120_15;

    destination->field_120_flags.field_122_2_4 = source->field_120_flags.field_122_2_4;
    destination->field_120_flags.field_122_5 = source->field_120_flags.field_122_5;

    destination->field_126 = source->field_126;
    destination->field_128 = source->field_128;
    destination->field_129 = source->field_129;
    destination->field_12A = source->field_12A;
}

bool sub_8107F84(BattleActor* actor, int chance) {
    if (actor->status & 1) {
        return 0;
    }
    if (actor->field_EC < 0) {
        u8 type = dword_3000FF4->field_0[~actor->field_EC].field_37;
        chance -= type == 15 ? 30 : type == 17 ? 60 : 0;
        if (chance < (s32)sub_81DD77C(100, genrand_int32())) {
            return 0;
        }
    } else {
        s32 value = 100 - byte_8201123[(actor->enemy->field_1C >> 2) & 3];
        if (value == 100) {
            return 0;
        }
        if (value != 0) {
            s32 adjusted = chance - value / 3;
            s32 random = (s32)sub_81DD77C(100, genrand_int32());
            s32 result = 1;
            if (adjusted < random) {
                result = 0;
            }
            if (result == 0) {
                return 0;
            }
        }
        if ((actor->status & 0x300) == 0) {
            actor->field_128 = 255;
            actor->field_126 = 1;
        }
    }
    actor->status = (actor->status & ~3) | 1;
    actor->field_120_3bit.field_120_0 = 4;
    return 1;
}

bool sub_8108084(BattleActor* actor, int chance) {
    if (actor->status & 2) {
        return 0;
    }
    if (actor->field_EC < 0) {
        u8 type = dword_3000FF4->field_0[~actor->field_EC].field_37;
        chance -= type == 15 ? 30 : type == 17 ? 60 : 0;
        if (chance < (s32)sub_81DD77C(100, genrand_int32())) {
            return 0;
        }
    } else {
        s32 value = 100 - byte_8201123[(actor->enemy->field_1C >> 2) & 3];
        if (value == 100) {
            return 0;
        }
        if (value != 0) {
            s32 adjusted = chance - value / 3;
            s32 random = (s32)sub_81DD77C(100, genrand_int32());
            s32 result = 1;
            if (adjusted < random) {
                result = 0;
            }
            if (result == 0) {
                return 0;
            }
        }
        if ((actor->status & 0x300) == 0) {
            actor->field_128 = 255;
            actor->field_126 = 1;
        }
    }
    actor->status = (actor->status & ~3) | 2;
    actor->field_120_3bit.field_120_0 = 0;
    return 1;
}

// Possible fake match: an inferred inline function. field_108 of the actor divided by speed (24.8).
static inline s32 getSpeedRatio(BattleActor* actor, s32 speed) {
    return (actor->field_108 << 8) / speed;
}

bool sub_8108180(BattleActor* actor, int chance) {
    if (actor->status & 0x100) {
        return 0;
    }
    if (actor->field_EC < 0) {
        u8 type = dword_3000FF4->field_0[~actor->field_EC].field_37;
        struc_3000FD8* state = dword_3000FD8;
        s32 protection = type == 16 ? 30 : type == 18 ? 60 : 0;
        s32 ratio = getSpeedRatio(actor, state->currentActor->field_108);
        s32 value = 100 - chance;
        value = ratio * value / 256;
        s32 result;

        if (value > (s32)sub_81DD77C(100 - protection / 3, genrand_int32())) {
            result = 0;
        } else {
            result = value > (s32)sub_81DD77C(100 - protection, genrand_int32()) ? 1 : 2;
        }
        actor->field_120_bits.field_121_4 = result;
        if (actor->field_120_bits.field_121_4 == 0) {
            return 0;
        }
    } else {
        s32 resistance = 100 - byte_83BA960[(actor->enemy->field_1C >> 4) & 3];
        s32 result;

        if (resistance == 100) {
            result = 0;
        } else if (resistance == 0) {
            result = 2;
        } else {
            s32 value = chance - resistance / 3;

            if (value < (s32)sub_81DD77C(100, genrand_int32())) {
                result = 0;
            } else {
                value = chance - resistance;
                result = value < (s32)sub_81DD77C(100, genrand_int32()) ? 1 : 2;
            }
        }
        actor->field_120_bits.field_121_4 = result;
        if (actor->field_120_bits.field_121_4 == 0) {
            return 0;
        }
        actor->field_128 = 255;
        actor->field_126 = 1;
        if (actor->field_120_bits.field_122_6 == 0) {
            prepareEffectSprite(actor);
        }
    }
    actor->status = (actor->status & ~0x300) | 0x100;
    return 1;
}

bool sub_810835C(BattleActor* actor, int chance) {
    if (actor->status & 0x300) {
        return 0;
    }
    u8 type = dword_3000FF4->field_0[~actor->field_EC].field_37;
    chance -= type == 16 ? 30 : type == 18 ? 60 : 0;
    if (chance / 2 < (s32)sub_81DD77C(100, genrand_int32())) {
        return 0;
    }
    actor->status |= 0x200;
    actor->field_120_bits.field_121_4 = 1;
    return 1;
}

bool sub_81083EC(BattleActor* actor, int chance) {
    if (actor->status & 0x400) {
        return 0;
    }
    if (chance < (s32)sub_81DD77C(100, genrand_int32())) {
        return 0;
    }
    u16 status = actor->status;
    actor->status = status & 0xF3FF;
    if ((status & 0x800) == 0) {
        if (actor->field_120_bits.field_122_6 == 0) {
            actor->field_118 = sub_8086E8C(&actor->battler);
            actor->field_120_bits.field_122_6 = 1;
        }
        actor->field_128 = 255;
        actor->field_126 = 1;
        actor->field_12A = 1;
        actor->status |= 0x400;
    } else if ((u8)(actor->field_12C - 19) > 1) {
        return 1;
    }
    actor->field_120 &= ~0x38000;
    actor->field_120 |= 0x20000;
    return 1;
}

bool sub_81084B4(BattleActor* actor, int chance) {
    if (actor->status & 0x800) {
        return 0;
    }
    if (chance < (s32)sub_81DD77C(100, genrand_int32())) {
        return 0;
    }
    u16 status = actor->status;
    actor->status = status & 0xF3FF;
    if ((status & 0x400) == 0) {
        if (actor->field_120_bits.field_122_6 == 0) {
            actor->field_118 = sub_8086E8C(&actor->battler);
            actor->field_120_bits.field_122_6 = 1;
        }
        actor->field_128 = 255;
        actor->field_126 = 1;
        actor->field_12A = 1;
        actor->status |= 0x800;
    } else if ((u8)(actor->field_12C - 19) > 1) {
        return 1;
    }
    actor->field_120 &= ~0x38000;
    actor->field_120 |= 0x20000;
    return 1;
}

bool sub_810857C(BattleActor* actor, u16 turns, int chance) {
    u16 flag;
    u16 status;
    u16* statusPtr;
    if (turns <= 255) {
        if (actor->field_EC < 0) {
            if (chance < (s32)sub_81DD77C(100, genrand_int32())) {
                return 0;
            }
        } else {
            s32 value = 100 - byte_8201127[actor->enemy->field_1C & 3];
            if (value == 100) {
                return 0;
            }
            if (value != 0) {
                s32 adjusted = chance - value / 3;
                s32 random = (s32)sub_81DD77C(100, genrand_int32());
                s32 result = 1;
                if (adjusted < random) {
                    result = 0;
                }
                if (result == 0) {
                    return 0;
                }
            }
            if (actor->field_120_bits.field_122_6 == 0) {
                actor->field_118 = sub_8086E8C(&actor->battler);
                actor->field_120_bits.field_122_6 = 1;
            }
            actor->field_129 = 255;
        }
        statusPtr = &actor->status;
        status = *statusPtr & 0xFFF3;
        flag = 8;
    } else {
        if (actor->field_EC >= 0) {
            if (actor->field_120_bits.field_122_6 == 0) {
                actor->field_118 = sub_8086E8C(&actor->battler);
                actor->field_120_bits.field_122_6 = 1;
            }
            actor->field_129 = 255;
        }
        statusPtr = &actor->status;
        status = *statusPtr & 0xFFF3;
        flag = 4;
    }
    *statusPtr = status | flag;
    actor->field_10A = turns;
    actor->field_120_3bit.field_120_3 = 5;
    return 1;
}

bool sub_81086B4(BattleActor* actor, u16 turns, int chance) {
    u16 flag;
    u16 status;
    u16* statusPtr;
    if (turns <= 255) {
        if (actor->field_EC < 0) {
            if (chance < (s32)sub_81DD77C(100, genrand_int32())) {
                return 0;
            }
        } else {
            s32 value = 100 - byte_8201127[actor->enemy->field_1C & 3];
            if (value == 100) {
                return 0;
            }
            if (value != 0) {
                s32 adjusted = chance - value / 3;
                s32 random = (s32)sub_81DD77C(100, genrand_int32());
                s32 result = 1;
                if (adjusted < random) {
                    result = 0;
                }
                if (result == 0) {
                    return 0;
                }
            }
            if (actor->field_120_bits.field_122_6 == 0) {
                actor->field_118 = sub_8086E8C(&actor->battler);
                actor->field_120_bits.field_122_6 = 1;
            }
            actor->field_129 = 255;
        }
        statusPtr = &actor->status;
        status = *statusPtr & 0xFFCF;
        flag = 32;
    } else {
        if (actor->field_EC >= 0) {
            if (actor->field_120_bits.field_122_6 == 0) {
                actor->field_118 = sub_8086E8C(&actor->battler);
                actor->field_120_bits.field_122_6 = 1;
            }
            actor->field_129 = 255;
        }
        statusPtr = &actor->status;
        status = *statusPtr & 0xFFCF;
        flag = 16;
    }
    *statusPtr = status | flag;
    actor->field_10C = turns;
    actor->field_120_3bit.field_120_6 = 5;
    return 1;
}

bool sub_81087F0(BattleActor* actor, u16 turns, int chance) {
    u16 flag;
    u16 status;
    u16* statusPtr;
    if (turns <= 255) {
        if (actor->field_EC < 0) {
            if (chance < (s32)sub_81DD77C(100, genrand_int32())) {
                return 0;
            }
        } else {
            s32 value = 100 - byte_8201127[actor->enemy->field_1C & 3];
            if (value == 100) {
                return 0;
            }
            if (value != 0) {
                s32 adjusted = chance - value / 3;
                s32 random = (s32)sub_81DD77C(100, genrand_int32());
                s32 result = 1;
                if (adjusted < random) {
                    result = 0;
                }
                if (result == 0) {
                    return 0;
                }
            }
            if (actor->field_120_bits.field_122_6 == 0) {
                actor->field_118 = sub_8086E8C(&actor->battler);
                actor->field_120_bits.field_122_6 = 1;
            }
            actor->field_129 = 255;
        }
        statusPtr = &actor->status;
        status = *statusPtr & 0xFF3F;
        flag = 128;
    } else {
        if (actor->field_EC >= 0) {
            if (actor->field_120_bits.field_122_6 == 0) {
                actor->field_118 = sub_8086E8C(&actor->battler);
                actor->field_120_bits.field_122_6 = 1;
            }
            actor->field_129 = 255;
        }
        statusPtr = &actor->status;
        status = *statusPtr & 0xFF3F;
        flag = 64;
    }
    *statusPtr = status | flag;
    actor->field_11C = turns;
    actor->field_120_bits.field_121_1_3 = 5;
    return 1;
}

void sub_8108928(BattleActor* actor) {
    if (actor->status & 0x100) {
        actor->status &= ~0x100;
        actor->field_120_bits.field_121_4 = 0;
        if (actor->field_EC < 0) {
            if (actor->field_120_bits.field_122_5 == 0) {
                BattleStatusHandler* handler = sub_807FFB8(sub_8108A9C);
                handler->field_8 = actor;
                actor->field_120_bits.field_122_5 = 1;
            }
        } else {
            sub_8082E1C(&actor->battler, -1, -1, NULL);
        }
    }
}

void sub_81089A4(BattleActor* actor) {
    if ((actor->field_120 & 0x38000) == 0) {
        return;
    }
    actor->status = actor->status & 0xF3FF;
    if (actor->field_EC < 0) {
        u8 type = actor->field_12C;
        actor->status |= type == 19 ? 0x800 : type == 20 ? 0x400 : 0;
        actor->field_128 = 255;
        actor->field_126 = 1;
        actor->field_12A = 1;
        actor->field_120_bits.field_122_6 = 1;
    }
    actor->field_120 &= ~0x38000;
}

void sub_8108A44(BattleStatusHandler* handler) {
    BattleActor* other = handler->field_8;
    Battler* battler = &other->battler;
    if (battler->sprite->animationComplete) {
        sub_8082E1C(battler, -1, -1, NULL);
        other->field_120_bits.field_122_5 = 0;
        handler->field_4 = NULL;
        MusicPlayerStopSfx(other->field_EC == -1 ? 327 : 245);
    }
}

void sub_8108A9C(BattleStatusHandler* handler) {
    BattleActor* other = handler->field_8;
    if (other->battler.field_76_1 == 1) {
        Battler* battler = &other->battler;
        s16* enemyId = &other->field_EC;
        sub_8082E1C(battler, 2, *enemyId == -1 ? 0x2028 : 0x2057, NULL);
        handler->field_4 = sub_8108A44;
        MusicPlayerPlaySfx(*enemyId == -1 ? 327 : 245, -1);
    } else {
        other->field_120_bits.field_122_5 = 0;
        handler->field_4 = NULL;
    }
}

void sub_8108B10(BattleStatusHandler* handler) {
    BattleActor* other = handler->field_8;
    Battler* battler = &other->battler;
    if (battler->sprite->animationComplete) {
        sub_8082E1C(battler, -1, -1, NULL);
        other->field_120_bits.field_122_5 = 0;
        handler->field_4 = NULL;
    }
}

void sub_8108B50(BattleStatusHandler* handler) {
    if (handler->field_10 == 0 || --handler->field_10 == 0) {
        MusicPlayerPlaySfx(0x151, -1);
        handler->field_4 = sub_8108B10;
    }
}

void sub_8108B84(BattleStatusHandler* handler) {
    if (sub_8082B00() != 0) {
        return;
    }
    BattleActor* actor = handler->field_8;
    Battler* battler = &actor->battler;
    s32 id = actor->field_EC == -1 ? 0x202B : 0x205A;
    sub_8082E1C(battler, 0, id, NULL);
    MusicPlayerPlaySfx(actor->field_EC == -1 ? 0xF0 : 0xFE, -1);
    handler->field_10 = 16;
    handler->field_4 = sub_8108B50;
}

void sub_8108BE0(BattleStatusHandler* handler) {
    BattleActor* actor = handler->field_8;
    if (actor->battler.field_76_1 == 1) {
        sub_8082AAC(actor->field_EC == -1 ? 0x202B : 0x205A);
        handler->field_4 = sub_8108B84;
    } else {
        actor->field_120_flags.field_122_5 = 0;
        handler->field_4 = NULL;
    }
}

void sub_8108C38(BattleActor* actor) {
    if ((actor->status & 0x80) != 0) {
        actor->status &= 0xFF7F;
        actor->field_11C = 0x100;
    }
}

void sub_8108C64(BattleActor* actor) {
    if ((actor->status & 0x20) != 0) {
        actor->status &= 0xFFDF;
        actor->field_10C = 0x100;
    }
}

void sub_8108C90(BattleActor* actor) {
    if ((actor->status & 8) != 0) {
        actor->status &= 0xFFF7;
        actor->field_10A = 0x100;
    }
}

void sub_8108CBC(BattleActor* actor) {
    actor->status &= 0xFFF;
}

void sub_8108CD0(BattleActor* actor) {
    if ((actor->status & 3) == 0) {
        return;
    }
    if (actor->field_EC < 0 && actor->field_120_flags.field_122_5 == 0) {
        BattleStatusHandler* handler = sub_807FFB8(sub_8108BE0);
        handler->field_8 = actor;
        actor->field_120_flags.field_122_5 = 1;
    }
    actor->status &= 0xFFFC;
}

bool sub_8108D2C(BattleActor* actor, int chance) {
    if ((actor->status & 0x8000) == 0) {
        s32 random = sub_81DD77C(100, genrand_int32());
        if (chance >= random) {
            // Possible fake match: the cast changes how 0x8000 is loaded
            actor->status = (s16)(actor->status & 0xFFF) | 0x8000;
            actor->field_120_3bit.field_120_18 = 3;
            return 1;
        }
    }
    return 0;
}

bool sub_8108D8C(BattleActor* actor, int chance) {
    if ((actor->status & 0x4000) == 0) {
        s32 random = sub_81DD77C(100, genrand_int32());
        if (chance >= random) {
            actor->status = (actor->status & 0xFFF) | 0x4000;
            actor->field_120_3bit.field_120_18 = 3;
            return 1;
        }
    }
    return 0;
}

bool sub_8108DE4(BattleActor* actor, int chance) {
    if ((actor->status & 0x2000) == 0) {
        s32 random = sub_81DD77C(100, genrand_int32());
        if (chance >= random) {
            actor->status = (actor->status & 0xFFF) | 0x2000;
            actor->field_120_3bit.field_120_18 = 3;
            return 1;
        }
    }
    return 0;
}

bool sub_8108E3C(BattleActor* actor, int chance) {
    if ((actor->status & 0x1000) == 0) {
        s32 random = sub_81DD77C(100, genrand_int32());
        if (chance >= random) {
            actor->status = (actor->status & 0xFFF) | 0x1000;
            actor->field_120_3bit.field_120_18 = 3;
            return 1;
        }
    }
    return 0;
}

void sub_8108E94(BattleActor* actor) {
    if (actor->field_120_flags.field_122_6 == 0) {
        actor->field_118 = sub_8086E8C(&actor->battler);
        actor->field_120_flags.field_122_6 = 1;
    }
}

void sub_8108EC8(BattleActor* actor, s32 flags) {
    if ((flags & 0xC) != 0) {
        actor->field_10A = 0x100;
    }
    if ((flags & 0x30) != 0) {
        actor->field_10C = 0x100;
    }
    if ((flags & 0xC0) != 0) {
        actor->field_11C = 0x100;
    }
    actor->status &= ~flags;
}
