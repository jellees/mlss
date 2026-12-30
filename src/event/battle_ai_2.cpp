#include "global.h"
#include "common.h"
#include "random.h"
#include "sprite.h"
#include "event/battle_ai_2.h"
#include "event/field_event_script.h"

#define IWRAM_COPY ((void (*)(void*, void*, int))((u8*)dword_3001034 + (loc_8198154 - loc_81980D8)))

// Script arguments that leave a field alone are 0xFFFF0000 or less.
#define NO_VALUE (-0x10000)

// Battlers 0-7 are those of the actors. A function, not the macro BATTLER of battle_ai_1.cpp: these
// functions convert the index to int first.
static inline Battler* getBattler(int index) {
    if (index < BATTLE_ACTOR_COUNT) {
        return &dword_3000FD8->actors[index]->battler;
    } else {
        return dword_3000FDC->battlers + index - BATTLE_ACTOR_COUNT;
    }
}

// Sets property arguments[2] of actor arguments[0] to arguments[1] (31: a property of the battle).
// The counterpart of sub_80F6B44.
s8 YBAI::sub_80F52B4(BattleThread* script, s32* arguments) {
    if (arguments[2] == 31) {
        dword_3000FD8->field_18 = arguments[1];
    } else {
        BattleActor* actor = dword_3000FD8->actors[arguments[0]];

        if (actor->battler.field_76_1 != 3) {
            switch (arguments[2]) {
                case 8:
                    actor->hp = arguments[1];
                    break;
                case 9:
                    if (actor->field_EC < 0) {
                        actor->field_102 = arguments[1];
                    }
                    break;
                case 10:
                    actor->field_106 = arguments[1];
                    break;
                case 11:
                    if (actor->field_EC < 0) {
                        actor->field_FC = arguments[1];
                    }
                    break;
                case 15:
                    actor->field_104 = arguments[1];
                    break;
                case 18:
                    actor->battler.field_9C = arguments[1];
                    break;
                case 19:
                    actor->battler.field_A0 = arguments[1];
                    break;
                case 20:
                    actor->battler.field_A4 = arguments[1];
                    break;
                case 24:
                    actor->field_10E = arguments[1];
                    break;
                case 25:
                    actor->battler.field_76_1 = arguments[1];
                    break;
                case 17:
                    sub_8107D58(actor, arguments[1], 200, 0);
                    break;
            }
        }
    }
    return true;
}

// Actor arguments[0]: 0 starts effect arguments[2] on it, 1 links it to actor arguments[2], 2 sets
// field_124.
s8 YBAI::sub_80F53E0(BattleThread* script, s32* arguments) {
    BattleActor* actor = dword_3000FD8->actors[*arguments++];
    Battler* battler = &actor->battler;

    switch (*arguments++) {
        case 0:
            battler->field_78_3 = battler->field_78_2;
            battler->field_78_2 = true;
            sub_80DF024(arguments[0], battler->field_38 / 256, battler->field_3C / 256,
                        battler->field_40 / 256, battler);
            break;
        case 1:
            sub_807FDE8(actor, dword_3000FD8->actors[arguments[0]]);
            break;
        case 2:
            actor->field_124 = arguments[0];
            break;
    }
    return true;
}

// Replaces status effect arguments[1] of actor arguments[0].
s8 YBAI::sub_80F5478(BattleThread* script, s32* arguments) {
    BattleActor* actor = dword_3000FD8->actors[*arguments++];

    switch (*arguments++) {
        case 0:
            actor->status &= ~0xC;
            sub_810857C(actor, arguments[0], 0x7FFFFFFF);
            break;
        case 1:
            actor->status &= ~0x30;
            sub_81086B4(actor, arguments[0], 0x7FFFFFFF);
            break;
        case 2:
            actor->status &= ~0xC0;
            sub_81087F0(actor, arguments[0], 0x7FFFFFFF);
            break;
    }
    return true;
}

// Script command: the script's actor uses ability arguments[1] on actor arguments[0] (15: a random
// brother, 9-14: a random enemy). Runs again until the actor is ready.
// arguments[2]: 1 sets flag 0x200 of the script, 2 uses sub_8086318, 4 doesn't wait.
s8 YBAI::script_cmd_use_ability(BattleThread* script, s32* arguments) {
    BattleActor* actor = dword_3000FD8->currentActor = dword_3000FD8->actors[script->battler];

    if (!(arguments[2] & 4) && actor->battler.field_4C) {
        script->position = script->commandPosition;
        return false;
    }
    if (arguments[6] && !dword_3000FD8->field_2C0_bits.field_2C0_4 && dword_3000FD8->field_2C0_bits.field_2C0_0
        && !dword_3000FD8->field_C_7
        && !((dword_3000FD8->brothers[0]->status | dword_3000FD8->brothers[1]->status) & 0x300)) {
        if (dword_3000FD8->field_2C0_bits.field_2C0_0 != 3) {
            sub_807FF48(sub_80FD8BC, NULL);
            dword_3000FD8->field_2C0_bits.field_2C0_0 = 3;
        }
        script->position = script->commandPosition;
        return false;
    }
    if (arguments[0] > 8) {
        int type = 2;
        s16 count;
        s16 i;

        if (arguments[0] == 15) {
            type = 1;
        }
        for (i = 0, count = 0; i < BATTLE_ACTOR_COUNT; i++) {
            BattleActor* target = dword_3000FD8->actors[i];

            if (target && target->battler.field_76_1 == type) {
                count++;
                if (sub_81DD77C(count, genrand_int32()) == 0) {
                    arguments[0] = i;
                }
            }
        }
    }
    dword_3000FD8->field_2C0_bits.field_2C0_4 = true;
    if (arguments[2] & 2) {
        sub_8086318(&actor->battler, &dword_3000FD8->actors[arguments[0]]->battler, arguments[1]);
    } else {
        sub_8086150(&actor->battler, &dword_3000FD8->actors[arguments[0]]->battler, arguments[1]);
    }
    if (arguments[2] & 1) {
        script->flags |= 0x200;
    }
    if (arguments[3] > NO_VALUE) {
        actor->battler.field_9C = arguments[3];
    }
    if (arguments[4] > NO_VALUE) {
        actor->battler.field_A0 = arguments[4];
    }
    if (arguments[5] > NO_VALUE) {
        actor->battler.field_A4 = arguments[5];
    }
    if (dword_3000FD8->field_24 != sub_8100E5C) {
        sub_80F8E24(0x200);
        dword_3000FD8->field_30 = 10;
        dword_3000FD8->field_24 = sub_8106DF0;
    }
    return false;
}

// Like script_cmd_use_ability, for actor arguments[0]; the other arguments follow it.
s8 YBAI::sub_80F571C(BattleThread* script, s32* arguments) {
    BattleActor* actor = dword_3000FD8->currentActor = dword_3000FD8->actors[*arguments++];

    if (!(arguments[2] & 4) && actor->battler.field_4C) {
        script->position = script->commandPosition;
        return false;
    }
    if (arguments[6] && !dword_3000FD8->field_2C0_bits.field_2C0_4 && dword_3000FD8->field_2C0_bits.field_2C0_0
        && !dword_3000FD8->field_C_7
        && !((dword_3000FD8->brothers[0]->status | dword_3000FD8->brothers[1]->status) & 0x300)) {
        if (dword_3000FD8->field_2C0_bits.field_2C0_0 != 3) {
            sub_807FF48(sub_80FD8BC, NULL);
            dword_3000FD8->field_2C0_bits.field_2C0_0 = 3;
        }
        script->position = script->commandPosition;
        return false;
    }
    if (arguments[0] > 8) {
        int type = 2;
        s16 count;
        s16 i;

        if (arguments[0] == 15) {
            type = 1;
        }
        for (i = 0, count = 0; i < BATTLE_ACTOR_COUNT; i++) {
            BattleActor* target = dword_3000FD8->actors[i];

            if (target && target->battler.field_76_1 == type) {
                count++;
                if (sub_81DD77C(count, genrand_int32()) == 0) {
                    arguments[0] = i;
                }
            }
        }
    }
    dword_3000FD8->field_2C0_bits.field_2C0_4 = true;
    if (arguments[2] & 2) {
        sub_8086318(&actor->battler, &dword_3000FD8->actors[arguments[0]]->battler, arguments[1]);
    } else {
        sub_8086150(&actor->battler, &dword_3000FD8->actors[arguments[0]]->battler, arguments[1]);
    }
    if (arguments[2] & 1) {
        script->flags |= 0x200;
    }
    if (arguments[3] > NO_VALUE) {
        actor->battler.field_9C = arguments[3];
    }
    if (arguments[4] > NO_VALUE) {
        actor->battler.field_A0 = arguments[4];
    }
    if (arguments[5] > NO_VALUE) {
        actor->battler.field_A4 = arguments[5];
    }
    if (dword_3000FD8->field_24 != sub_8100E5C) {
        sub_80F8E24(0x200);
        dword_3000FD8->field_30 = 10;
        dword_3000FD8->field_24 = sub_8106DF0;
    }
    return false;
}

// Actor arguments[1]: 0 creates it again at its home position, 1 and 5 defeat it (waiting until it is
// ready), 2-4 remove it.
s8 YBAI::sub_80F5924(BattleThread* script, s32* arguments) {
    switch (*arguments++) {
        case 0: {
            BattleActor* actor = dword_3000FD8->actors[arguments[0]];

            sub_807AFD4(arguments[0], actor->field_EC, actor->homeX / 256, actor->homeY / 256,
                        actor->homeZ / 256, actor->field_110_bits.field_110_6, 0);
            sub_8081F34(arguments[0]);
            sub_807BC90(actor->battler.sprite);
            break;
        }
        case 1: {
            BattleActor* actor = dword_3000FD8->actors[arguments[0]];

            if (actor->field_111_1) {
                script->position = script->commandPosition;
                return false;
            }
            sub_8086700(&actor->battler);
            actor->status = 0;
            break;
        }
        case 3:
            sub_808738C(dword_3000FD8->actors[arguments[0]]);
            break;
        case 2: {
            BattleActor* actor = dword_3000FD8->actors[arguments[0]];

            sub_807B7A8(actor);
            sub_807FE40(actor);
            break;
        }
        case 4:
            sub_807B7A8(dword_3000FD8->actors[arguments[0]]);
            break;
        case 5: {
            BattleActor* actor = dword_3000FD8->actors[arguments[0]];

            if (actor->field_111_1) {
                script->position = script->commandPosition;
                return false;
            }
            sub_8087444(&actor->battler);
            actor->status = 0;
            break;
        }
    }
    return true;
}

// Damages (arguments[1] = 0) or heals (1) actor arguments[0] by arguments[2] and shows the number.
s8 YBAI::sub_80F5A9C(BattleThread* script, s32* arguments) {
    BattleActor* actor = dword_3000FD8->actors[*arguments++];
    int amount;
    int type;

    switch (*arguments++) {
        case 0:
            amount = arguments[0];
            type = 0;
            if (actor->hp <= amount) {
                if (actor->field_111_1) {
                    script->position = script->commandPosition;
                    return false;
                }
                sub_8086700(&actor->battler);
                actor->hp = 0;
                actor->status = 0;
            } else {
                actor->hp -= amount;
            }
            break;
        case 1:
            amount = arguments[0];
            type = 3;
            if (actor->hp + amount > actor->maxHp) {
                amount = actor->maxHp - actor->hp;
            }
            actor->hp += amount;
            break;
    }
    sub_807D5E8(&actor->battler, amount, type, 0, 0, 0);
    return true;
}

// Pauses (arguments[0] = 0 or 2) or resumes (1 or 3) the current actor.
s8 YBAI::sub_80F5B5C(BattleThread* script, s32* arguments) {
    BattleActor* actor = dword_3000FD8->currentActor;
    Battler* other = actor->battler.field_30;

    switch (arguments[0]) {
        case 0:
        case 2:
            actor->battler.paused = true;
            if (actor->battler.sprite) {
                actor->battler.sprite->paused = true;
            }
            if (other) {
                other->paused = true;
                if (other->sprite) {
                    other->sprite->paused = true;
                }
            }
            break;
        case 1:
        case 3:
            actor->battler.paused = false;
            if (actor->battler.sprite) {
                actor->battler.sprite->paused = false;
            }
            if (other) {
                other->paused = false;
                if (other->sprite) {
                    other->sprite->paused = false;
                }
            }
            break;
    }
    return true;
}

// Sets flags of actor arguments[0] (0x3F: the script's actor) to bit 0 of arguments[1]; the other bits
// choose the flags.
s8 YBAI::sub_80F5C00(BattleThread* script, s32* arguments) {
    BattleActor* actor;

    if (arguments[0] == 0x3F) {
        arguments[0] = script->battler;
    }
    actor = dword_3000FD8->actors[*arguments++];
    switch (arguments[0] >> 1) {
        case 0: {
            int value = arguments[0] & 1;

            actor->battler.field_77_bitfields.field_77_7 = value;
            actor->battler.field_78_0 = value;
            actor->battler.field_78_1 = value;
            break;
        }
        case 1: {
            actor->battler.field_78_3 = actor->battler.field_78_2 = arguments[0] & 1;
            break;
        }
    }
    return true;
}

// 0: loads the sprite tiles of enemy arguments[2] in slot arguments[1]; 2: replaces actor arguments[2]
// with enemy arguments[1].
s8 YBAI::sub_80F5C90(BattleThread* script, s32* arguments) {
    switch (*arguments++) {
        case 0: {
            u16 id;

            if (arguments[0] == 0) {
                id = dword_3000FD8->field_2EC_0;
            } else if (arguments[0] == 1) {
                id = dword_3000FD8->field_2EC_10;
            } else {
                id = dword_3000FD8->field_2EC_20;
            }
            if (dword_3000FD8->field_2E0[arguments[0]]) {
                sprite_heap_free(dword_3000FD8->field_2E0[arguments[0]]);
            }
            dword_3000FD8->field_2E0[arguments[0]] =
                sub_80213A0(stru_8500A98[arguments[1]].field_8->field_0, id, -1, 1);
            break;
        }
        case 1:
            if (arguments[0] >= 0) {
                nullsub_3(arguments[0]);
            }
            break;
        case 2: {
            BattleActor* actor = dword_3000FD8->actors[arguments[1]];

            sub_807AFD4(arguments[1], arguments[0], actor->homeX / 256, actor->homeY / 256,
                        actor->homeZ / 256, 1, arguments[2] == 0);
            sub_8081F34(arguments[1]);
            break;
        }
    }
    return true;
}

// Script command: 0 loads sprite tiles and palette arguments[1], 1 loads a list of them, 2 swaps the
// sprites of actors arguments[1] and arguments[2], 3 gives actor arguments[1] the sprite of enemy
// arguments[2].
s8 YBAI::script_cmd_load_sprite(BattleThread* script, s32* arguments) {
    switch (*arguments++) {
        case 0:
            sub_8082AAC(arguments[0]);
            sub_8082A6C(arguments[0]);
            break;
        case 1:
            sub_8082898(arguments[0]);
            sub_8082920(arguments[0]);
            break;
        case 2: {
            BattleActor* a = dword_3000FD8->actors[arguments[0]];
            BattleActor* b = dword_3000FD8->actors[arguments[1]];
            BattleActorStats* stats;
            int id;
            int offset;
            BattleEnemy* enemy;
            Sprite* spriteA;
            Sprite* spriteB;
            u32 hiddenA;
            u32 hiddenB;
            s32 value;

            stats = a->stats;
            a->stats = b->stats;
            b->stats = stats;
            id = a->field_EC;
            a->field_EC = b->field_EC;
            b->field_EC = id;
            offset = a->battler.field_C3;
            a->battler.field_C3 = b->battler.field_C3;
            b->battler.field_C3 = offset;
            offset = a->battler.field_C4;
            a->battler.field_C4 = b->battler.field_C4;
            b->battler.field_C4 = offset;
            offset = a->battler.height;
            a->battler.height = b->battler.height;
            b->battler.height = offset;
            enemy = a->enemy;
            a->enemy = b->enemy;
            b->enemy = enemy;
            spriteA = a->battler.sprite;
            spriteB = b->battler.sprite;
            a->battler.sprite = spriteB;
            b->battler.sprite = spriteA;
            hiddenA = spriteA->hidden;
            hiddenB = spriteB->hidden;
            if (hiddenA) {
                if (!hiddenB) {
                    sub_8082E1C(&b->battler, -1, -1, 0);
                }
            } else if (hiddenB) {
                sub_807FB64(spriteA);
            }
            if (hiddenB) {
                if (!hiddenA) {
                    sub_8082E1C(&a->battler, -1, -1, 0);
                }
            } else if (hiddenA) {
                sub_807FB64(spriteB);
            }
            value = a->battler.position.x;
            a->battler.position.x = b->battler.position.x;
            b->battler.position.x = value;
            value = a->battler.position.y;
            a->battler.position.y = b->battler.position.y;
            b->battler.position.y = value;
            value = a->battler.position.z;
            a->battler.position.z = b->battler.position.z;
            b->battler.position.z = value;
            break;
        }
        case 3: {
            BattleActor* actor = dword_3000FD8->actors[arguments[0]];

            actor->stats = stru_8500A98[arguments[1]].field_8;
            actor->battler.field_C3 = actor->stats->field_4;
            actor->battler.field_C4 = actor->stats->field_5;
            actor->battler.height = actor->stats->field_6;
            break;
        }
    }
    return true;
}

// Copies field_B4-field_C0 of the script's actor to actor arguments[0], relative to its position.
s8 YBAI::sub_80F5F2C(BattleThread* script, s32* arguments) {
    u8 index = info->threadIndex < 1 + BATTLE_THREAD_COUNT
                   ? script->battler
                   : info->threadIndex - (1 + BATTLE_THREAD_COUNT);
    Battler* battler = &dword_3000FD8->actors[arguments[0]]->battler;
    Battler* source = &dword_3000FD8->actors[index]->battler;

    battler->field_B4 = source->field_B4;
    battler->field_B8 = source->field_B8;
    battler->field_BA = source->field_BA;
    battler->field_BC = source->field_BC + (battler->field_38 - source->field_38) / 256;
    battler->field_BE = source->field_BE + (battler->field_3C - source->field_3C) / 256;
    battler->field_C0 = source->field_C0 + (battler->field_40 - source->field_40) / 256;
    battler->field_B4 = NULL;
    return true;
}

// Starts a screen shake (YBAI::sub_80F2984). arguments[0]: vertical, arguments[1]: pixels between
// changes of direction, arguments[2]: pixels per frame, arguments[3]: changes of direction (0: no limit).
s8 YBAI::sub_80F5FF8(BattleThread* script, s32* arguments) {
    info->shakeVertical = *arguments++;
    if (arguments[0] < 0) {
        arguments[0] = -arguments[0];
    }
    info->shakeTimer = info->shakePeriod = arguments[0] / arguments[1];
    arguments++;
    info->shakeOffset = *arguments++;
    info->shakeCount = arguments[0];
    info->shakeState = 2;
    return true;
}

// Scrolls the screen arguments[1] pixels in direction arguments[0] (0: up, then clockwise in steps of
// 45 degrees). arguments[2]: speed, arguments[3]: sets flag 0x400 of the script.
s8 YBAI::sub_80F60C4(BattleThread* script, s32* arguments) {
    // Length of the sides of a diagonal: 32 * sqrt(1 / 2) = sqrt(0x200)
    int diagonal = dword_3001038(0x200) * arguments[1] / 32;

    dword_3000FD8->scrollY = 0;
    dword_3000FD8->scrollX = 0;
    switch (arguments[0]) {
        case 0:
            dword_3000FD8->scrollY = -arguments[1];
            break;
        case 1:
            dword_3000FD8->scrollX = diagonal;
            dword_3000FD8->scrollY = -diagonal;
            break;
        case 2:
            dword_3000FD8->scrollX = arguments[1];
            break;
        case 3:
            dword_3000FD8->scrollX = diagonal;
            dword_3000FD8->scrollY = diagonal;
            break;
        case 4:
            dword_3000FD8->scrollY = arguments[1];
            break;
        case 5:
            dword_3000FD8->scrollX = -diagonal;
            dword_3000FD8->scrollY = diagonal;
            break;
        case 6:
            dword_3000FD8->scrollX = -arguments[1];
            break;
        case 7:
            dword_3000FD8->scrollX = -diagonal;
            dword_3000FD8->scrollY = -diagonal;
            break;
    }
    dword_3000FD8->scrollStartX = sub_8082D50(dword_3000FD8->map);
    dword_3000FD8->scrollStartY = sub_8082D40(dword_3000FD8->map);
    dword_3000FD8->scrollSpeed = arguments[2] & 0x40 ? arguments[2] & 0xF : arguments[2] << 4;
    dword_3000FD8->scrollDistance = 0;
    script->flags |= arguments[3] ? 0x500 : 0x100;
    return false;
}

// Scrolls the screen by (arguments[0], arguments[1]). arguments[2]: speed, arguments[3]: see
// sub_80F60C4.
s8 YBAI::sub_80F6250(BattleThread* script, s32* arguments) {
    dword_3000FD8->scrollStartX = sub_8082D50(dword_3000FD8->map);
    dword_3000FD8->scrollStartY = sub_8082D40(dword_3000FD8->map);
    dword_3000FD8->scrollX = *arguments++;
    dword_3000FD8->scrollY = *arguments++;
    dword_3000FD8->scrollSpeed = arguments[0] & 0x40 ? arguments[0] & 0xF : arguments[0] << 4;
    dword_3000FD8->scrollDistance = 0;
    script->flags |= arguments[1] ? 0x500 : 0x100;
    return false;
}

// Ends the battle? With bit 0 of arguments[0], fades the screen to black or white (bit 1).
s8 YBAI::sub_80F62EC(BattleThread* script, s32* arguments) {
    if (arguments[0] & 1) {
        if ((arguments[0] & 4) || dword_3000FD8->field_4) {
            IWRAM_COPY((void*)0x02000080, dword_3000FDC->field_3AF0, 0x400);
            dword_3000FD8->field_2BF_3 = true;
            sub_81151E4(dword_3000FD8->field_248, 4, arguments[0] & 2 ? 0x7FFF : 0, 16, 0xFFFF,
                        0xFFFF, 0, 0);
        } else {
            sub_8106724();
        }
    } else {
        dword_3000FD8->field_2BF_5 = true;
    }
    return true;
}

s8 YBAI::sub_80F63BC(BattleThread* script, s32* arguments) {
    switch (arguments[0]) {
        case 0:
            dword_3000FD8->field_350 = dword_3000FD8->field_351 = 0x80;
            break;
        case 1:
            sub_8109600(dword_3000FD8->field_310);
            sub_810D170();
            sub_810CCC8();
            sub_810CCB0();
            sub_8082E1C(&dword_3000FD8->currentActor->battler, 0, 0, 0);
            dword_3000FD8->field_346 = 0xFF;
            if (dword_3000FD8->brothers[0] && dword_3000FD8->brothers[0]->hp) {
                sub_8086424(&dword_3000FD8->brothers[0]->battler);
            }
            if (dword_3000FD8->brothers[1] && dword_3000FD8->brothers[1]->hp) {
                sub_8086424(&dword_3000FD8->brothers[1]->battler);
            }
            dword_3000FD8->field_24 = sub_8100E5C;
            break;
        case 2:
            dword_3000FD8->field_2B4 = 0;
            dword_3000FD8->field_2C1_3 = false;
            break;
    }
    return true;
}

// Opens a dialogue box for battler arguments[1]; the counterpart of Tmev::sub_80FA2F0, whose arguments
// and placement it shares.
s8 YBAI::sub_80F64AC(struc_3000FCC* windows, BattleThread* script, s32* arguments) {
    int x;
    int y;
    s16 objectHeight;
    s16 tailX;
    u8 height;
    u16 flags;
    u16 width;
    u8 columns;

    sub_80F7B1C(arguments[1], &x, &y, NULL);
    objectHeight = getBattler(arguments[1])->height;
    tailX = x;
    height = word_83BA4B4[(u8)arguments[2]];
    flags = (arguments[3] & 0x1F) | ((arguments[3] << 1) & 0x3C0) | ((arguments[3] << 2) & 0x800);
    if ((flags & 3) == 2) {
        if (height < 4) {
            height = 4;
        } else {
            height = (height + 1) & ~1;
        }
    }
    if (!(flags & 0x300)) {
        u8 position = 2;

        if (y - objectHeight - (s16)(height + 3) * 8 < 0) {
            position = 1;
        }
        flags |= (position << 8) & 0x300;
    } else if (flags & 0x40) {
        s16 offset = flags & 0x80 ? -24 : 24;

        tailX += offset;
    }
    if ((flags & 0x300) == 0x200) {
        y -= (height + 2) * 8 + objectHeight + 13;
    } else {
        y = y - 2;
    }
    if (y < 0) {
        y = 0;
        if (flags & 0x100) {
            y = 16;
            flags |= 0x40;
        }
    } else if (y + height * 8 + 20 > 159) {
        y = 144 - height * 8;
        if (flags & 0x200) {
            y = y - 16;
            flags |= 0x40;
        }
    }
    width = (arguments[2] >> 8) & 0xFF;
    if (width == 0) {
        width = (this->windows->sub_80E9310((u8**)arguments[5]) >> 16) & 0xFF;
    }
    if ((flags & 3) == 2) {
        width = (width + 2) / 3 * 3;
        if (width & 1) {
            x += 4;
        }
    }
    columns = width;
    if (columns == 0) {
        width = 2;
        columns = 2;
    }
    if (x < 0) {
        tailX = 32;
        flags = (flags & 0xFF7F) | 0x40;
    } else if (x > 239) {
        tailX = 208;
        flags |= 0xC0;
    }
    x -= width * 4 + 16;
    if (x + 24 > tailX) {
        x = tailX - 24;
    } else if (x + width * 8 + 8 < tailX) {
        int left = tailX - 8;

        x = left - width * 8;
    }
    if (tailX < 24) {
        if ((flags & 0x40) && (flags & 0x80)) {
            tailX += 48;
        } else {
            tailX = 24;
        }
        x = 0;
        flags = (flags & 0xFF7F) | 0x40;
        if (x < tailX - width * 2 - 24) {
            x = tailX - width * 2 - 24;
        }
    } else if (tailX > 215) {
        if ((flags & 0x40) && !(flags & 0x80)) {
            tailX -= 48;
        } else {
            tailX = 216;
        }
        x = 208 - width * 8;
        flags |= 0xC0;
        if (x > tailX - 24) {
            x = tailX - 24;
        }
    }
    if (x < 0) {
        if ((flags & 3) == 2) {
            x = (s16)(tailX % 8);
        } else {
            x = 0;
        }
    } else if (x + width * 8 + 32 > 240) {
        int left;
        int right = 208 - width * 8;

        if ((flags & 3) == 2) {
            right -= 8;
            left = right + (s16)(tailX % 8);
        } else {
            left = right;
        }
        x = left;
    }
    tailX -= x;
    flags -= 0x100;
    this->windows->sub_80E5BCC(arguments[0], x, y, columns, height, tailX, flags, arguments[4],
                          arguments[5]);
    return true;
}

// Shows reaction bubble arguments[1] with id arguments[0]; the counterpart of Tmev::sub_80FA600.
// arguments[2] != 0: over battler arguments[0].
s8 YBAI::sub_80F67EC(BattleThread* script, s32* arguments) {
    int x;
    int y;
    u8 index;

    y = 0;
    x = 0;
    if (arguments[2]) {
        sub_80F7B1C(arguments[0], &x, &y, NULL);
        y -= getBattler(arguments[0])->height;
    }
    if (arguments[5] == 0xFF) {
        arguments[5] = byte_83B950C[arguments[1]];
    }
    index = bubbles->show(arguments[0], arguments[1], arguments[2], arguments[3], arguments[4],
                        arguments[5]);
    //! \bug sub_80F1F7C returns 0xFF when all bubbles are in use, so this check never fails (see
    //! FieldEventScript::script_cmd_show_reaction_bubble).
    if (index != 0x3F) {
        struc_3000FC8Entry* first = &bubbles->entries[index];
        struc_3000FC8Entry* entry;
        Sprite* sprite;

        first->field_8 = x;
        first->field_A = y;
        entry = &bubbles->entries[index];
        sprite = entry->sprite;
        sprite->xPosition = entry->field_4 + entry->field_8;
        sprite->yPosition = entry->field_6 + entry->field_A;
        sprite->field_E = 0x7FFF - sprite->yPosition;
    }
    return true;
}

// Saves the sprite, animation and direction of a battler. Restored by sub_80F695C.
void YBAI::sub_80F68C4(s16 index) {
    Battler* battler = getBattler(index);

    if (battler->sprite) {
        battler->field_70 = SPRITE_ID(battler->sprite->bank, battler->sprite->id);
        battler->field_72 = battler->sprite->animation;
        if (index < BATTLE_ACTOR_COUNT) {
            battler->field_76_0 = dword_3000FD8->actors[index]->field_110_bits.field_110_6;
        }
    }
}

void YBAI::sub_80F695C(s16 index) {
    Battler* battler = getBattler(index);

    if (index < BATTLE_ACTOR_COUNT) {
        dword_3000FD8->actors[index]->field_110_bits.field_110_6 = battler->field_76_0;
    }
    if (battler->sprite) {
        battler->sprite->hFlip = battler->field_76_0;
        sub_8082E1C(battler, battler->field_72, battler->field_70, 0);
        battler->field_72 = 0;
        battler->field_70 = 0;
    }
}

// Restarts the animation of a battler at a frame, keeping the direction, depth and callback.
void YBAI::sub_80F6A0C(s16 index, s16 frame) {
    Sprite* sprite = getBattler(index)->sprite;

    if (sprite) {
        u32 flip = sprite->hFlip;
        u16 depth = sprite->field_E;
        SpriteCallback callback = sprite->onUpdateCallback;
        int argument = sprite->callbackArgument;
        u32 everyFrame = sprite->callbackEveryFrame;

        sprite_set_animation(sprite, sprite->animation, frame);
        sprite->hFlip = flip;
        sprite->field_E = depth;
        sprite->onUpdateCallback = callback;
        sprite->callbackArgument = argument;
        sprite->callbackEveryFrame = everyFrame;
    }
}

// Sets the speed (isSpeed; 0: the default) or the duration (see sub_80F76B8) of a battler's movement.
void YBAI::sub_80F6AC0(s16 index, int value, u8 isSpeed) {
    Battler* battler = getBattler(index);

    if (isSpeed) {
        if (value & 0x40) {
            battler->field_7C = (value & 0xF) << 4;
        } else if (value) {
            battler->field_7C = value << 8;
        } else {
            battler->field_7C = battler->field_90;
        }
        battler->field_7A = 0;
    } else {
        sub_80F76B8(index, value);
    }
}

// Returns a property of an actor (-1: it has none). Properties 0-7, 21-23 and 27 come from the
// brother's stats or the enemy data. The counterpart of sub_80F52B4.
s32 YBAI::sub_80F6B44(s16 index, int property) {
    int id = dword_3000FD8->actors[index]->field_EC;
    BattleActor* actor = dword_3000FD8->actors[index];

    switch (property) {
        case 8:
            return actor->hp;
        case 9:
            return id < 0 ? actor->field_102 : -1;
        case 10:
            return actor->field_106;
        case 11:
            return id < 0 ? actor->field_FC : -1;
        case 14:
            return -1;
        case 15:
            return actor->field_104;
        case 16:
            return actor->field_108;
        case 17:
            return actor->status;
        case 18:
            return actor->battler.field_9C;
        case 19:
            return actor->battler.field_A0;
        case 20:
            return actor->battler.field_A4;
        case 24:
            return actor->field_10E;
        case 25:
            return actor->battler.field_76_1;
        case 26:
            if (actor->battler.field_76_1 == 1 || actor->battler.field_76_1 == 2) {
                return true;
            }
            return false;
        case 28:
            return actor->field_111_1;
        case 29:
            return actor->field_110_bits.field_110_7;
    }
    if (id < 0) {
        struc_3000FF4_0* stats = dword_3000FF4->field_0 - id - 1;

        switch (property) {
            case 0:
                return stats->baseMaxHp;
            case 1:
                return stats->basePow;
            case 2:
                return stats->field_1E;
            case 3:
                return stats->baseMaxBp;
            case 4:
                return stats->maxHp;
            case 5:
                return stats->pow;
            case 6:
                return stats->field_20;
            case 7:
                return stats->maxBp;
            case 21:
                return stats->level;
            case 22:
                return stats->field_4;
            case 23:
                return dword_3000FF4->field_88;
            case 27: {
                u32 low = dLevelUps[~id][stats->level - 1].field_6;

                return dLevelUps[~id][stats->level - 1].field_8 << 16 | low;
            }
        }
    } else {
        BattleEnemy* enemy = &dword_3000FDC->enemies[index];

        switch (property) {
            case 0:
            case 4:
                return enemy->field_6;
            case 2:
            case 6:
                return enemy->field_1A;
            case 21:
                return enemy->field_4;
            case 22:
                return enemy->field_24;
            case 23:
                return enemy->field_26;
        }
    }
    return -1;
}

// Returns what the brother whose turn it is does (-1: nothing yet). 0x11 and up: a target was chosen.
s32 YBAI::sub_80F6E38() {
    Battler* target;

    if (!dword_3000FD8->field_310 || !dword_3000FD8->field_2FC[dword_3000FD8->field_310->field_10]) {
        goto none;
    }
    target = dword_3000FD8->currentActor->battler.field_2C;
    if (target) {
        if (dword_3000FD8->field_24 != sub_80FFEFC) {
            goto none;
        }
        return target->actor->field_F4 + 0x11;
    }
    if (dword_3000FD8->field_2FC[dword_3000FD8->field_310->field_10]->field_9C == 5) {
        return 0x10;
    }
    if (!(dword_3000FD8->field_343 & 0x80)) {
        return dword_3000FD8->field_343 + 4;
    }
    if (!(dword_3000FD8->field_344 & 0x80)) {
        return dword_3000FD8->field_344 + 7;
    }
    if (!(dword_3000FD8->field_345 & 0x80)) {
        return dword_3000FD8->field_345 + 0x19;
    }
    if (dword_3000FD8->field_342 & 0x80) {
    none:
        return -1;
    }
    return dword_3000FD8->field_342;
}

// Like sub_80F6E38, but only for the choice in field_344: returns field_2BF_6.
s32 YBAI::sub_80F6EF8() {
    Battler* target;

    if (!dword_3000FD8->field_310 || !dword_3000FD8->field_2FC[dword_3000FD8->field_310->field_10]) {
        goto none;
    }
    target = dword_3000FD8->currentActor->battler.field_2C;
    if (target) {
        if (dword_3000FD8->field_24 != sub_80FFEFC) {
            goto none;
        }
        return target->actor->field_F4 + 0x11;
    }
    if (dword_3000FD8->field_2FC[dword_3000FD8->field_310->field_10]->field_9C == 5) {
        return 0x10;
    }
    if (dword_3000FD8->field_344 & 0x80) {
    none:
        return -1;
    }
    return dword_3000FD8->field_2BF_6;
}

// Adds amount (negative: removes) of an item to the inventory. Bits 7 and up of item are the type of
// sub_8122E30. Returns whether the inventory has the resulting number.
bool sub_80F6F74(u16 item, s16 amount) {
    u8* slot;
    s16 count;
    bool result;

    switch (item >> 7) {
        case 1:
            slot = &dword_3000FF4->field_BA[item & 0x7F];
            break;
        case 2:
            slot = &dword_3000FF4->field_F2[item & 0x7F];
            break;
        case 3:
            slot = &dword_3000FF4->field_AA[item & 0x7F];
            break;
        case 6:
            slot = &dword_3000FF4->field_12A[item & 0x7F];
            break;
        case 4:
            return sub_80F7068(item, amount);
        case 5:
            return false;
    }
    count = *slot == 0xFF ? 0 : *slot;
    if (amount > 0) {
        count += amount;
        sub_8122E30(item >> 7, item & 0x7F, amount);
        result = *slot == count;
    } else {
        count += amount;
        if (count < 0) {
            *slot = 0;
            result = false;
        } else {
            *slot = count;
            result = true;
        }
    }
    return result;
}

#define ITEM_BONUS(item, factor)                                                                       \
    (dword_3000FF4->field_8A[item] != 0xFF ? dword_3000FF4->field_8A[item] * (factor) : 0)

static inline void updateItemBonus(BattleActor* actor) {
    if (actor && actor->field_12C == 0x19) {
        actor->field_108 = dword_3000FF4->field_0[~actor->field_EC].field_28
                           + (ITEM_BONUS(0, 51) + ITEM_BONUS(1, 51) + ITEM_BONUS(2, 76)
                              + ITEM_BONUS(3, 102)) / 256;
        if (actor->field_108 > 999) {
            actor->field_108 = 999;
        }
    }
}

// Adds amount (negative: removes) of item dItems[item], also to the battle's sorted list of the items
// held. Returns false if there was none to remove.
bool sub_80F7068(u8 item, s16 amount) {
    u8* entry = dword_3000FD8->items;
    u8* counts = dword_3000FF4->field_8A;
    s16 left;

    for (left = dword_3000FD8->itemCount; left != 0; left--, entry++) {
        if (*entry == item) {
            break;
        }
    }
    if (amount > 0) {
        if (left == 0) {
            //! \bug Starts at the entry after the last one, so it depends on what was there.
            left = dword_3000FD8->itemCount;
            for (entry = &dword_3000FD8->items[left]; left != 0; left--, entry--) {
                if (*entry < item) {
                    break;
                }
                entry[1] = *entry;
            }
            if (left != 0) {
                entry[1] = item;
            } else {
                *entry = item;
            }
            counts[item] = 0;
            dword_3000FD8->itemCount++;
        }
        if (counts[item] + amount > 99) {
            amount = 99 - counts[item];
        }
        sub_8122E30(4, item, amount);
        if (dItems[item].field_2 == 0) {
            updateItemBonus(dword_3000FD8->brothers[0]);
            updateItemBonus(dword_3000FD8->brothers[1]);
        }
        return true;
    }
    if (left != 0) {
        if (counts[item] + amount > 0) {
            counts[item] += amount;
        } else {
            for (; left != 0; left--, entry++) {
                entry[0] = entry[1];
            }
            counts[item] = 0;
            dword_3000FD8->itemCount--;
        }
        if (dItems[item].field_2 == 0) {
            updateItemBonus(dword_3000FD8->brothers[0]);
            updateItemBonus(dword_3000FD8->brothers[1]);
        }
        return true;
    }
    return false;
}

// Counts a defeated enemy: adds its field_24 and field_26 to the totals and counts it by id.
void sub_80F746C(BattleActor* actor) {
    if (actor->enemy) {
        int i;

        dword_3000FD8->field_16 += actor->enemy->field_24;
        dword_3000FD8->field_18 += actor->enemy->field_26;
        for (i = 0; i < dword_3000FD8->field_3A6; i++) {
            if (actor->field_EC == dword_3000FDC->field_8E3E[i]) {
                if (dword_3000FDC->field_8E46[i] < 0xFF) {
                    dword_3000FDC->field_8E46[i]++;
                }
                return;
            }
        }
        if (dword_3000FD8->field_3A6 < 4) {
            dword_3000FDC->field_8E3E[i] = actor->field_EC;
            dword_3000FDC->field_8E46[i] = 1;
            dword_3000FD8->field_3A6++;
        }
    }
}

// Sets event bits (engine register 34) until the end of the frame and reports those waited for.
void sub_80F7538(u32 flags) {
    BattleEventInfo* info = dword_3000FD8->script->info;

    info->engineRegisters[34] |= flags;
    info->field_1798 |= flags;
    if (dword_3000FD8->field_2F4 & flags) {
        dword_3000FD8->field_2F4 ^= flags;
        dword_3000FD8->field_2F8 = true;
    }
}

void sub_80F7590(u32 flags) {
    dword_3000FD8->script->info->engineRegisters[34] &= ~flags;
}

void sub_80F75B4(u32 flags) {
    dword_3000FD8->script->info->engineRegisters[34] |= flags;
}

void sub_80F75D8(u32 flags) {
    BattleEventInfo* info = dword_3000FD8->script->info;

    info->engineRegisters[34] |= flags;
    info->field_1798 |= flags;
}

void sub_80F7608(u8 enable) {
    if (enable) {
        sub_810CA30();
    } else {
        sub_810C950();
    }
    dword_3000FD8->field_2BF_0 = enable;
}

// Starts moving a battler to its target position (sub_80F76FC). setHome: an actor stays there.
void sub_80F7644(s16 index, u8 setHome) {
    Battler* battler = getBattler(index);
    BattleActor* actor;

    sub_8085B38(battler);
    sub_807FE7C(battler);
    actor = battler->actor;
    if (actor && setHome) {
        actor->homeX = battler->field_84;
        actor->homeY = battler->field_88;
        actor->homeZ = battler->field_8C;
    }
}

void sub_80F76B8(s16 index, int value) {
    Battler* battler = getBattler(index);

    battler->field_7A = value;
    battler->field_7C = 0;
}

// Sets the target position of a battler, relative to its position unless absolute.
void sub_80F76FC(s16 index, int x, int y, int z, u8 absolute) {
    Battler* battler = getBattler(index);

    battler->field_84 = x << 8;
    battler->field_88 = y << 8;
    battler->field_8C = z << 8;
    battler->field_79_5 = absolute;
}
