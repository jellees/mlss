#include "global.h"
#include "common.h"
#include "heap.h"
#include "sprite.h"
#include "event/battle_ai_1.h"
#include "event/field_event_script.h"

#define SQRT(x) (((int (*)(int))dword_3001038)(x))
#define DIVIDE(a, b)                                                                               \
    (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))(a, b))
#define IWRAM_COPY ((void (*)(void*, void*, int))((u8*)dword_3001034 + (loc_8198154 - loc_81980D8)))

// Battler indices: 0-7 are the actors, 8 and up the entries of struc_3000FDC. Macros, because the
// original compares u8 indices unsigned and s32 indices signed.
#define BATTLER(index)                                                                             \
    ((index) <= 7 ? &dword_3000FD8->actors[index]->battler : dword_3000FDC->battlers + (index) - 8)

// Sprite indices: the battlers' indices, then 16-19 for other sprites of the battle.
#define BATTLE_SPRITE(index)                                                                       \
    ((index) <= 15   ? BATTLER(index)->sprite                                                      \
     : (index) == 16 ? dword_3000FD8->field_278->sprite                                            \
     : (index) <= 18 ? dword_3000FD8->field_284[(index) - 17]->sprite                              \
     : (index) == 19 ? dword_3000FD8->field_368                                                    \
                     : NULL)

#define SCRIPT_BATTLER (info->threadIndex - (info->threadIndex <= 6 ? 1 : 7))

// Allocates the 4 reaction bubble entries, loads their palette and creates their sprites (compare
// struc_3000FC8::struc_3000FC8).
BattleBubbles::BattleBubbles() {
    struc_3000FC8Entry* entry;
    s16 i;
    u32 mask;

    entry = entries = (struc_3000FC8Entry*)heap_alloc(1, 4 * sizeof(struc_3000FC8Entry), "ABPW");
    dword_3001034(0, entry, 4 * sizeof(struc_3000FC8Entry));
    sub_8021574(SPRITE_BANK_OBJECTS, PALETTE_ID(SPRITE_BANK_OBJECTS, 1), 1, 0, 0, &mask, 15);
    sub_8082AAC(SPRITE_ID(SPRITE_BANK_OBJECTS, 4));
    sub_8082A6C(SPRITE_ID(SPRITE_BANK_OBJECTS, 4));
    for (i = 4; i > 0; i--, entry++) {
        entry->field_C = 0xFF;
        entry->sprite = sprite_create(0, -1);
    }
}

// Shows a reaction bubble with animation over battler id (follow: keep it there, YBAI::update) at
// offset (x, y) in the first free entry. Returns the entry index, or 0xFF when all 4 are in use.
u8 BattleBubbles::show(u8 id, u8 animation, u8 follow, s16 x, s16 y, u8 duration) {
    struc_3000FC8Entry* entry;
    s16 i;

    for (i = 0, entry = entries; i < 4; i++, entry++) {
        if (entry->field_F == 0) {
            Sprite* sprite = entry->sprite;

            if ((sprite->id | ((sprite->bank + 1) << 12)) != SPRITE_ID(SPRITE_BANK_OBJECTS, 4)) {
                sub_807FB78(sprite, SPRITE_ID(SPRITE_BANK_OBJECTS, 4));
            }
            sprite_set_animation(sprite, animation);
            entry->field_C = id;
            entry->field_E = follow;
            entry->field_4 = x;
            entry->field_6 = y;
            entry->field_8 = 0;
            entry->field_A = 0;
            entry->field_D = duration;
            entry->field_F = 1;
            sprite->priority3 = 1;
            sprite->priority2 = 1;
            sprite->priority1 = 1;
            sprite->priority0 = 1;
            sprite->field_E = 0;
            sub_807BC90(sprite);
            return i;
        }
    }
    return 0xFF;
}

// Allocates BattleEventInfo and installs the battle script command tables (index 1).
YBAI::YBAI(u8 priority, char* label) : Process(priority, label) {
    s16 i;
    struc_3000FCC** set;

    info = (BattleEventInfo*)heap_alloc(1, sizeof(BattleEventInfo), "MAII");
    dword_3001034(0, info, sizeof(BattleEventInfo));
    CommonEvent::instance->hasResultVariable = off_83B9704[1];
    CommonEvent::instance->argumentCount = off_83B98C4[1];
    CommonEvent::instance->argumentSizes = off_83B9D00[1];
    CommonEvent::instance->argumentSigns = off_83BA13C[1];
    CommonEvent::instance->argumentPropertyIndex = off_83BA4A8[1];
    for (i = 2, set = windowSets; i > 0; i--, set++) {
        *set = NULL;
    }
    windows = NULL;
    bubbles = NULL;
}

// Frees everything and restores the field script command tables (index 0).
YBAI::~YBAI() {
    s16 i;
    struc_3000FCC** set;

    for (i = 2, set = windowSets; i > 0; i--, set++) {
        if (*set != NULL) {
            delete *set;
        }
        *set = NULL;
    }
    if (bubbles != NULL) {
        delete bubbles;
        bubbles = NULL;
    }
    if (info != NULL) {
        heap_free(info);
        info = NULL;
    }
    windows = NULL;
    CommonEvent::instance->hasResultVariable = off_83B9704[0];
    CommonEvent::instance->argumentCount = off_83B98C4[0];
    CommonEvent::instance->argumentSizes = off_83B9D00[0];
    CommonEvent::instance->argumentSigns = off_83BA13C[0];
    CommonEvent::instance->argumentPropertyIndex = off_83BA4A8[0];
}

// Runs all scripts that aren't waiting, then updates the screen shake, the windows and the reaction
// bubbles (like Tmev::update).
void YBAI::update() {
    BattleThread* script = info->threads;
    u8* threadIndex = &info->threadIndex;
    BattleThread* end;
    s16 i;
    struc_3000FC8Entry* entry;

    sub_80F2618();
    *threadIndex = 0;
    if (!(script->flags & 0xC14)) {
        ybai_script_update_80F8ACC(script);
    }
    (*threadIndex)++;
    script++;
    for (end = &info->threads[1 + BATTLE_THREAD_COUNT]; script != end; script++, (*threadIndex)++) {
        if (!(script->flags & 0x1E34)) {
            info->engineRegisters[31] = script->battler;
            ybai_script_update_80F8ACC(script);
        }
    }
    for (end = &info->threads[1 + BATTLE_THREAD_COUNT + BATTLE_BATTLER_THREAD_COUNT]; script != end;
         script++, (*threadIndex)++) {
        if (!(script->flags & 0x436)) {
            info->engineRegisters[35] = script->battler;
            ybai_script_update_80F8ACC(script);
        }
    }
    sub_80F2984();
    if (windows->field_4->field_1B2) {
        windows->field_4->field_1B2 = windows->sub_80E635C();
    }
    for (i = 0, entry = bubbles->entries; i < 4; i++, entry++) {
        if (bubbles->updateDuration(i)) {
            if (entry->field_E) {
                int x;
                int y;

                sub_80F7B1C(entry->field_C, &x, &y, NULL);
                y -= BATTLER(entry->field_C)->height;
                entry->field_8 = x;
                entry->field_A = y;
            }
            bubbles->updatePosition(i);
        }
    }
    info->engineRegisters[34] &= ~info->field_1798;
    info->field_1798 = 0;
}

// Makes the script at position run in threads[index]. A script that is already running there (or the
// one it interrupted) is saved in the thread and continues afterwards (sub_80F2AD8).
void YBAI::sub_80F2524(u8 index, u8* position) {
    BattleThread* thread = info->threads + index + 1;
    s32 arguments[2];
    u16 flags;

    arguments[0] = 1;
    arguments[1] = (s32)position;
    flags = thread->flags;
    if (flags) {
        u8* oldPosition;
        u8* oldEndPosition;
        u8 oldParentIndex;

        if (thread->nextPosition == NULL) {
            oldPosition = thread->position;
            oldEndPosition = thread->endPosition;
            oldParentIndex = thread->parentIndex;
            thread->savedReturnPosition = thread->returnPosition;
            thread->savedCommandPosition = thread->commandPosition;
            thread->savedCompareValue = thread->compareValue;
            thread->savedWaitFrames = thread->waitFrames;
            thread->savedCounterDepth = thread->field_A6;
            CpuCopy16(thread->counters, thread->savedCounters, sizeof(thread->counters));
        } else {
            oldPosition = thread->nextPosition;
            oldEndPosition = thread->nextEndPosition;
            oldParentIndex = thread->nextParentIndex;
            flags = thread->nextFlags;
        }
        thread->flags = 0;
        sub_80F8984(info->threads, arguments, index);
        thread->nextPosition = oldPosition;
        thread->nextEndPosition = oldEndPosition;
        thread->nextFlags = flags;
        thread->nextParentIndex = oldParentIndex;
    } else {
        sub_80F8984(info->threads, arguments, index);
    }
}

// Updates what the scripts are waiting for (the counterpart of Tmev::sub_80F940C): flag 0x10 frames,
// 2 movements, 0x20 animations, 0x100 map scrolling, 0x200 events, 0x800 another battler's animation,
// 0x1000 the order of the threads.
void YBAI::sub_80F2618() {
    s16 i;
    BattleThread* script;

    for (i = 1, script = info->threads; i > 0; i--, script++) {
        if (script->flags & 0x800) {
            sub_80F8C8C(script);
        }
        if (script->flags & 0x200) {
            sub_80F8C60(script);
        }
        if (script->flags & 0x100) {
            sub_80F2844(script);
        }
        if (script->flags & 0x10) {
            sub_80EA778(script);
        }
    }
    for (i = 0; i < BATTLE_THREAD_COUNT; i++, script++) {
        if (script->flags & 0x200) {
            sub_80F8C60(script);
        }
        if (script->flags & 0x1000) {
            sub_80F8B84(script, i);
        }
        if (script->flags & 0x20) {
            sub_80F27B4(script, i);
        }
        if (script->flags & 0x800) {
            sub_80F8C8C(script);
        }
        if (script->flags & 0x100) {
            sub_80F2844(script);
        }
        if (script->flags & 0x10) {
            sub_80EA778(script);
        }
    }
    for (i = 0; i < BATTLE_BATTLER_THREAD_COUNT; i++, script++) {
        if (!(script->flags & 0x84)) {
            if (script->flags & 2) {
                sub_80F8B34(script, i);
            }
            if (script->flags & 0x20) {
                sub_80F27B4(script, i);
            }
            if (script->flags & 0x100) {
                sub_80F2844(script);
            }
            if (script->flags & 0x10) {
                sub_80EA778(script);
            }
        }
    }
}

// Counts the passes of the animation that the script waits for (flag 0x20), and restores the battler's
// previous animation after the last one; the counterpart of FieldEventScript::sub_80EB490.
void YBAI::sub_80F27B4(BattleThread* script, u8 index) {
    Sprite* sprite = BATTLER(index)->sprite;

    if (sprite != NULL) {
        if (sprite->animationEndAction != ANIMATION_END_STOP) {
            sprite->animationEndAction = ANIMATION_END_STOP;
        }
        if (sprite->animationComplete) {
            if (--script->waitFrames == 0) {
                sub_80F695C(index);
                script->flags ^= 0x20;
            }
            sprite->animationEndAction = ANIMATION_END_LOOP;
        }
    }
}

// Scrolls the map one step towards its target, and lets the script continue (flags 0x100 and 0x400)
// once it has arrived.
void YBAI::sub_80F2844(BattleThread* script) {
    int x = dword_3000FD8->scrollX;
    int y = dword_3000FD8->scrollY;
    int distance;
    int length;

    dword_3000FD8->scrollDistance += dword_3000FD8->scrollSpeed;
    distance = dword_3000FD8->scrollDistance / 16;
    length = SQRT(x * x + y * y);
    if (distance < length) {
        sub_8082D24(dword_3000FD8->map, dword_3000FD8->scrollStartX + DIVIDE(x * distance, length),
                    dword_3000FD8->scrollStartY - DIVIDE(y * distance, length));
    } else {
        sub_8082D24(dword_3000FD8->map, dword_3000FD8->scrollStartX + x,
                    dword_3000FD8->scrollStartY - y);
        dword_3000FD8->scrollDistance = 0;
        dword_3000FD8->scrollSpeed = 0;
        script->flags &= ~0x500;
    }
}

// Shakes the screen.
void YBAI::sub_80F2984() {
    if (info->shakeState || info->shakeCount) {
        s16 x;
        s16 y;

        if (info->shakeVertical) {
            x = 0;
            y = info->shakeOffset;
        } else {
            y = 0;
            x = info->shakeOffset;
        }
        sub_8082D00(dword_3000FD8->map, x, y);
        if (--info->shakeTimer == 0) {
            if (info->shakeCount) {
                if (--info->shakeCount == 0) {
                    info->shakeState = 1;
                }
            }
            info->shakeTimer = info->shakePeriod;
            info->shakeOffset = -info->shakeOffset;
        }
        if (info->shakeState == 1 && info->shakeTimer == info->shakePeriod) {
            sub_8082D24(dword_3000FD8->map, 0, 0);
            info->shakeState = 0;
        }
    }
}

// Checked before each command of a script, like FieldEventScript::sub_80EB838: returns false while the
// script hasn't reached endPosition, or after going back to the script that it interrupted
// (sub_80F2524), unless that one is waiting.
bool YBAI::sub_80F2AD8(BattleThread* script) {
    if (script->position != script->endPosition) {
        return false;
    }

    if (script->flags & 8) {
        BattleThread* parent = &info->threads[script->parentIndex];

        parent->flags &= ~4;
        script->flags &= ~8;
    }

    if (!(script->flags & ~1)) {
        if (script->nextPosition != NULL) {
            script->position = script->nextPosition;
            script->endPosition = script->nextEndPosition;
            script->flags = script->nextFlags;
            script->parentIndex = script->nextParentIndex;
            script->returnPosition = script->savedReturnPosition;
            script->commandPosition = script->savedCommandPosition;
            script->compareValue = script->savedCompareValue;
            script->waitFrames = script->savedWaitFrames;
            script->field_A6 = script->savedCounterDepth;
            CpuCopy16(script->savedCounters, script->counters, sizeof(script->counters));
            if (info->threadIndex >= 1 && info->threadIndex <= 12) {
                Battler* battler = BATTLER(info->threadIndex - 1);
                int flags = script->flags;

                if (battler->field_4C == 0 || battler->field_76_1 != 2) {
                    flags &= ~0x200;
                }
                script->flags = flags;
            }
            script->savedCommandPosition = NULL;
            script->savedReturnPosition = NULL;
            script->nextEndPosition = NULL;
            script->nextPosition = NULL;
            script->savedWaitFrames = 0;
            script->savedCompareValue = 0;
            script->nextFlags = 0;
            script->savedCounterDepth = 0;
            script->nextParentIndex = 0;
            if (script->flags & 0xE34) {
                return true;
            }
            return false;
        }
        script->flags = 0;
    }

    if (info->threadIndex >= 1 && info->threadIndex <= 6) {
        s16 i;

        for (script = &info->threads[1], i = BATTLE_THREAD_COUNT; i > 0; script++, i--) {
            if (script->flags & 1) {
                return true;
            }
        }
        dword_3000FD8->field_2BF_2 = 0;
    }
    return true;
}

// Executes the command that readCommand read, like FieldEventScript::executeNextCommand. Commands
// 0-74 are mostly shared with the field scripts; 77-148 are the battle's own.
s8 YBAI::executeNextCommand(BattleThread* script, s32* arguments) {
    switch (script->currentOpcode) {
        case 0:
            return commandEnd(script);
        case 1:
            return commandReturn(script);
        case 2:
            return commandCall(script, arguments);
        case 3:
            return commandWaitFrames(script, arguments);
        case 4:
            return sub_80F36F0(script, arguments, info->threadIndex);
        case 5:
            return sub_80F8A90(script, arguments);
        case 6:
            return sub_80F8A28(script, arguments, info->threadIndex);
        case 7:
            return sub_80F8A08(script, arguments);
        case 9:
            return sub_80F8984(script, arguments, 0xFF);
        case 10:
            return sub_80F8940(script, arguments);
        case 11:
            return sub_80F8900(script, arguments);
        case 12:
            return sub_80F889C(script, arguments, info->engineRegisters);
        case 13:
            return sub_80F8740(script, arguments);
        case 14:
            return sub_80F4180(script, arguments);
        case 15:
            return sub_80F8694(script, arguments);
        case 16:
            return sub_80F4468(script, arguments);
        case 17:
            return sub_80F4530(script, arguments);
        case 18:
            return sub_80F4844(script, arguments);
        case 19:
            return sub_80F492C(script, arguments);
        case 20:
            return sub_80F85B4(script, arguments);
        case 21:
            return sub_80EB11C(windows, script, arguments);
        case 23:
            return sub_80F64AC(windows, script, arguments);
        case 22:
            return sub_80E9D50(windows, script, arguments);
        case 24:
            return commandWaitForUserInput(windows, script, arguments);
        case 25:
            return sub_80EB09C(windows, script, arguments);
        case 26:
            return sub_80EB05C(windows, script, arguments);
        case 31:
            return sub_80EB048(windows, arguments);
        case 35:
            return sub_80EAFB4(script, arguments);
        case 36:
            return sub_80EAF4C(script, arguments);
        case 37:
            return commandSoundEffect(script, arguments);
        case 38:
            return sub_80EAEE0(script, arguments);
        case 28:
            return sub_80EAEBC(windows, script, arguments);
        case 29:
            return sub_80EAE9C(script, arguments);
        case 30:
            return sub_80EAE70(script, arguments, info->engineRegisters);
        case 32:
            return sub_80F7BF4(script, arguments);
        case 33:
            return sub_80F67EC(script, arguments);
        case 34:
            return sub_80F7BB4(script, arguments);
        case 39:
            return sub_80EADC4(script, arguments);
        case 40:
            return sub_80EAD98(script, arguments);
        case 41:
            return sub_80EAD7C(script, arguments);
        case 42:
            return sub_80E9E10(script, arguments);
        case 43:
            return sub_80EACDC(script, arguments, info->engineRegisters);
        case 44:
            return sub_80F7D0C(script, arguments);
        case 45:
            return sub_80F7CD0(script, arguments);
        case 47:
            return sub_80F7C78(script);
        case 48:
            return sub_80F7C3C(script, arguments);
        case 49:
            return sub_80E9EE0(script, arguments);
        case 50:
            return sub_80EA064(script, arguments);
        case 51:
            return sub_80EAC78(script, arguments, info->engineRegisters);
        case 52:
            return sub_80F83F0(script, arguments, info->engineRegisters);
        case 53:
            return sub_80EA358(script, arguments, info->engineRegisters);
        case 54:
            return commandCalculate(script, arguments, info->engineRegisters,
                                    &info->engineFlags, &script->scriptFlags);
        case 55:
            return sub_80EAB20(script, arguments);
        case 56:
            return sub_80EAB00(script, arguments);
        case 57:
            return sub_80EAA84(script, arguments, info->engineRegisters);
        case 58:
            return sub_80EAA5C(script, arguments, info->engineRegisters);
        case 59:
            return sub_80EAA04(script, arguments);
        case 60:
            return sub_80EA9B8(script, arguments);
        case 61:
            return sub_80F8254(script, arguments);
        case 63:
            return commandConditionalJump(script, arguments);
        case 65:
            return sub_80EA968(script, arguments, info->engineRegisters);
        case 66:
            return sub_80EA940(script, arguments);
        case 67:
            return sub_80EA928(script, arguments);
        case 70:
            return commandSetCompareValue(script, arguments);
        case 68:
            return sub_80EA904(script);
        case 69:
            return sub_80EA478(script, arguments);
        case 71:
            return commandCompareJump(script, arguments);
        case 72:
            return sub_80EA8A4(script, arguments);
        case 73:
            return sub_80EA88C(script, arguments);
        case 74:
            return sub_80EA854(script, arguments, info->engineRegisters);
        case 77:
            return script_cmd_btl_return(script, arguments);
        case 78:
            return sub_80F3808(script, arguments);
        case 79:
            return sub_80F8824(script, arguments);
        case 80:
            return sub_80F87C0(script, arguments);
        case 81:
            return sub_80F3884(script, arguments);
        case 82:
            return sub_80F39C8(script, arguments);
        case 83:
            return sub_80F3BEC(script, arguments);
        case 84:
            return sub_80F3D18(script, arguments);
        case 86:
            return sub_80F3ECC(script, arguments);
        case 87:
            return sub_80F3F58(script, arguments);
        case 89:
            return sub_80F3FE8(script, arguments);
        case 90:
            return sub_80F40CC(script, arguments);
        case 91:
            return sub_80F86F0(script, arguments);
        case 88:
            return sub_80F8624(script, arguments);
        case 92:
            return sub_80F423C(script, arguments);
        case 93:
            return sub_80F4360(script, arguments);
        case 94:
            return sub_80F4608(script, arguments);
        case 95:
            return sub_80F4750(script, arguments);
        case 96:
            return sub_80F49D4(script, arguments);
        case 97:
            return sub_80F4B64(script, arguments);
        case 85:
            return sub_80F4CE8(script, arguments);
        case 98:
            return sub_80F857C(script, arguments);
        case 99:
            return sub_80F84F8(script, arguments);
        case 100:
            return sub_80F84AC(script, arguments, info->engineRegisters);
        case 101:
            return sub_80F4DE4(script, arguments, info->engineRegisters);
        case 102:
            return sub_80F4EE8(script, arguments, info->engineRegisters);
        case 103:
            return sub_80F8438(script, arguments, info->engineRegisters);
        case 104:
            return sub_80F5048(script, arguments, info->engineRegisters);
        case 105:
            return sub_80F52B4(script, arguments);
        case 106:
            return sub_80F53E0(script, arguments);
        case 107:
            return sub_80F5478(script, arguments);
        case 108:
            return sub_80F83A0(script, arguments);
        case 109:
            return sub_80F82E8(script, arguments);
        case 110:
            return sub_80F82A8(script, arguments);
        case 111:
            return sub_80F827C(script, arguments);
        case 113:
            return script_cmd_use_ability(script, arguments);
        case 114:
            return sub_80F571C(script, arguments);
        case 115:
            return sub_80F81D4(script, arguments);
        case 116:
            return sub_80F8198(script, arguments);
        case 117:
            return sub_80F8148(script, arguments);
        case 118:
            return sub_80F80FC(script, arguments);
        case 119:
            return sub_80F5924(script, arguments);
        case 120:
            return sub_80F5A9C(script, arguments);
        case 121:
            return sub_80F80C4(script, arguments);
        case 122:
            return sub_80F5B5C(script, arguments);
        case 123:
            return sub_80F80B4(script, arguments);
        case 124:
            return sub_80F8074(script, arguments);
        case 125:
            return sub_80F8008(script, arguments);
        case 126:
            return sub_80F7FC8(script, arguments);
        case 127:
            return sub_80F7FA4(script, arguments);
        case 128:
            return sub_80F5C00(script, arguments);
        case 129:
            return sub_80F7F54(script, arguments);
        case 130:
            return sub_80F7EF8(script, arguments);
        case 131:
            return sub_80F7ED0(script, arguments);
        case 132:
            return sub_80F7EA4(script, arguments);
        case 133:
            return sub_80F5C90(script, arguments);
        case 134:
            return script_cmd_load_sprite(script, arguments);
        case 135:
            return sub_80F7E84(script);
        case 136:
            return sub_80F7E80(script, arguments);
        case 137:
            return sub_80F7DFC(script, arguments);
        case 138:
            sub_80DF024(arguments[0], arguments[1], arguments[2], arguments[3], NULL);
            break;
        case 139:
            return sub_80F7D80(script, arguments);
        case 140:
            return sub_80F5F2C(script, arguments);
        case 141:
            dword_3000FD8->field_2D8->field_6 = arguments[0];
            break;
        case 142:
            return sub_80F5FF8(script, arguments);
        case 143:
            return sub_80F7D64(script);
        case 144:
            return sub_80F7D3C(script);
        case 145:
            return sub_80F60C4(script, arguments);
        case 146:
            return sub_80F6250(script, arguments);
        case 147:
            return sub_80F62EC(script, arguments);
        case 148:
            return sub_80F63BC(script, arguments);
    }

    return true;
}

// Script command 4: starts the script at arguments[2] on battler arguments[1], with the modes of
// FieldEventScript::sub_80EC970 (arguments[0]). index is the running script's threadIndex.
s8 YBAI::sub_80F36F0(BattleThread* script, s32* arguments, u8 index) {
    BattleThread* target = info->threads + arguments[1] + 1 + BATTLE_THREAD_COUNT;
    u16 flags = 1;

    target->battler = arguments[1];
    if (arguments[0] & flags) {
        script->flags |= 4;
        flags = 9;
    }

    switch (arguments[0]) {
        case 0:
        case 1:
            startScript(target, script->position, (u8*)arguments[2], flags, index);
            script->position = (u8*)arguments[2];
            break;
        case 2:
        case 3:
            startScript(target, (u8*)arguments[2], NULL, flags, index);
            break;
        case 4:
        case 5:
            if (!(target->flags & 1)) {
                startScript(target, script->position, (u8*)arguments[2], flags, index);
            } else {
                replaceNextScript(target, script->position, (u8*)arguments[2], flags, index);
            }
            script->position = (u8*)arguments[2];
            break;
        case 6:
        case 7:
            if (!(target->flags & 1)) {
                startScript(target, (u8*)arguments[2], NULL, flags, index);
            } else {
                replaceNextScript(target, (u8*)arguments[2], NULL, flags, index);
            }
            break;
    }
    return !(script->flags & 4);
}

// Inferred helper: keeps the result in its own register, as in the original. The name is a guess.
static inline bool isActorBusy(BattleActor* actor) {
    Battler* battler = &actor->battler;
    bool busy = false;

    if ((battler->field_BE != 0 || (battler->field_77_bitfields.field_77_7 & battler->field_78_0))
        && battler->sprite->animation != 0) {
        busy = true;
    }
    return busy;
}

// Script command 78: jumps to arguments[2] if the state of the script's own actor chosen by
// arguments[0] (only 0 exists) is arguments[1].
s8 YBAI::sub_80F3808(BattleThread* script, s32* arguments) {
    u8 index = SCRIPT_BATTLER;
    s32 value; //! \bug Not set unless arguments[0] is 0.

    switch (*arguments++) {
        case 0:
            value = isActorBusy(dword_3000FD8->actors[index]);
            break;
    }
    if (value == arguments[0]) {
        script->position = (u8*)arguments[1];
    }
    return true;
}

// Script command 81, for the script's own battler: arguments[0] 0-1 hides or shows it, 2-3 set or
// clear field_79_0, 4-5 clear or set BattleActor::field_110_7.
s8 YBAI::sub_80F3884(BattleThread* script, s32* arguments) {
    u8 index = SCRIPT_BATTLER;

    switch (arguments[0] >> 1) {
        case 0:
            if (arguments[0] & 1) {
                Battler* battler = BATTLER(index);
                u8 paused = battler->sprite->paused;

                sub_8082E1C(battler, battler->sprite->animation, 0, NULL);
                battler->sprite->paused = paused;
            } else {
                sub_807FB64(BATTLER(index)->sprite);
            }
            break;
        case 1:
            BATTLER(index)->field_79_0 = (arguments[0] & 1) ^ 1;
            break;
        case 2:
            dword_3000FD8->actors[index]->field_110_bits.field_110_7 = arguments[0] & 1;
            break;
    }
    return true;
}

// Script command 82: sets a property of the script's own battler to arguments[1], chosen by
// arguments[0]: 0 movement speed, 1 animation speed (both with bit 0x40 set: the low 4 bits, in 1/16),
// 2 OBJ priority, 3 height, 4 field_74.
s8 YBAI::sub_80F39C8(BattleThread* script, s32* arguments) {
    u8 index = SCRIPT_BATTLER;

    switch (*arguments++) {
        case 1: {
            Sprite* sprite = BATTLER(index)->sprite;

            if (sprite != NULL) {
                s32 speed = *arguments;

                if (speed & 0x40) {
                    speed &= 0xF;
                } else {
                    speed <<= 4;
                }
                sprite->speed = speed;
            }
            break;
        }
        case 0:
            if (*arguments & 0x40) {
                BATTLER(index)->field_90 = (*arguments & 0xF) << 4;
            } else {
                BATTLER(index)->field_90 = *arguments << 8;
            }
            break;
        case 2: {
            Sprite* sprite = BATTLE_SPRITE(index);

            if (sprite != NULL) {
                sprite->priority0 = sprite->priority1 = sprite->priority2 = *arguments;
            }
            break;
        }
        case 3:
            sub_80F7ADC(index, *arguments);
            break;
        case 4:
            BATTLER(index)->field_74 = *arguments > 1 ? 1 : *arguments == 1 ? 0 : -1;
            break;
    }
    return true;
}

// Script command 83: command 81 for battler arguments[1].
s8 YBAI::sub_80F3BEC(BattleThread* script, s32* arguments) {
    switch (arguments[0] >> 1) {
        case 0:
            if (arguments[0] & 1) {
                Battler* battler = BATTLER(arguments[1]);
                u8 paused = battler->sprite->paused;

                sub_8082E1C(battler, battler->sprite->animation, 0, NULL);
                battler->sprite->paused = paused;
            } else {
                sub_807FB64(BATTLER(arguments[1])->sprite);
            }
            break;
        case 1:
            BATTLER(arguments[1])->field_79_0 = (arguments[0] & 1) ^ 1;
            break;
        case 2:
            dword_3000FD8->actors[arguments[1]]->field_110_bits.field_110_7 = arguments[0] & 1;
            break;
    }
    return true;
}

// Script command 84: command 82 (types 0-3) for battler arguments[0].
s8 YBAI::sub_80F3D18(BattleThread* script, s32* arguments) {
    u8 index = *arguments++;

    switch (*arguments++) {
        case 1: {
            Sprite* sprite = BATTLER(index)->sprite;

            if (sprite != NULL) {
                s32 speed = *arguments;

                if (speed & 0x40) {
                    speed &= 0xF;
                } else {
                    speed <<= 4;
                }
                sprite->speed = speed;
            }
            break;
        }
        case 0:
            if (*arguments & 0x40) {
                BATTLER(index)->field_90 = (*arguments & 0xF) << 4;
            } else {
                BATTLER(index)->field_90 = *arguments << 8;
            }
            break;
        case 2: {
            Sprite* sprite = BATTLE_SPRITE(index);

            if (sprite != NULL) {
                sprite->priority0 = sprite->priority1 = sprite->priority2 = *arguments;
            }
            break;
        }
        case 3:
            sub_80F7ADC(index, *arguments);
            break;
    }
    return true;
}

// Script command 86: moves the script's own battler to arguments[2-4] and waits until it arrives.
// arguments[0] != 0: they are in 16-pixel tiles; arguments[1] bit 0: they are relative, bits 1-2: mode
// (1: arguments[5] is a speed; else a frame count).
s8 YBAI::sub_80F3ECC(BattleThread* script, s32* arguments) {
    u8 index = SCRIPT_BATTLER;

    if (arguments[0]) {
        arguments[2] <<= 4;
        arguments[3] <<= 4;
        arguments[4] <<= 4;
    }
    sub_80F6AC0(index, arguments[5], ((arguments[1] >> 1) & 3) == 1);
    sub_80F76FC(index, arguments[2], arguments[3], arguments[4], !(arguments[1] & 1));
    sub_80F7644(index, 1);
    script->flags |= 2;
    return false;
}

// Script command 87: puts the script's own battler at arguments[1-3]. arguments[0] bit 0: relative
// (sub_80F7984), bit 1: in 16-pixel tiles (the tile's center unless relative).
s8 YBAI::sub_80F3F58(BattleThread* script, s32* arguments) {
    u8 index = SCRIPT_BATTLER;

    if (arguments[0] & 2) {
        arguments[1] <<= 4;
        arguments[2] <<= 4;
        arguments[3] <<= 4;
        if (!(arguments[0] & 1)) {
            arguments[1] += 8;
            arguments[2] += 8;
        }
    }
    if (arguments[0] & 1) {
        sub_80F7984(index, arguments[1], arguments[2], arguments[3]);
    } else {
        sub_80F79F0(index, arguments[1], arguments[2], arguments[3]);
    }
    return false;
}

// Script command 89: sets field_92 and field_94 of the script's own battler from arguments[0] (in
// 1/16) and arguments[1]. Probably a jump: a start speed and the acceleration.
s8 YBAI::sub_80F3FE8(BattleThread* script, s32* arguments) {
    Battler* battler = BATTLER(SCRIPT_BATTLER);
    s32 duration;
    s32 speed;
    s32 divisor;

    battler->field_92 = arguments[0] <<= 4;
    duration = arguments[1];
    speed = arguments[0];
    divisor = speed + (duration << 9);
    battler->field_94 = DIVIDE(-speed * speed + divisor / 2, divisor);
    sub_807FE7C(battler);
    return true;
}

// Script command 90: jumps to arguments[1] unless "field_94 of the script's own battler is 0" is
// arguments[0].
s8 YBAI::sub_80F40CC(BattleThread* script, s32* arguments) {
    s32 value = 0;

    if (BATTLER(SCRIPT_BATTLER)->field_94 == 0) {
        value = 1;
    }
    if (value != *arguments++) {
        script->position = (u8*)*arguments;
    }
    return true;
}

// Script command 14: moves the script's own battler to battler arguments[0] and waits until it
// arrives.
s8 YBAI::sub_80F4180(BattleThread* script, s32* arguments) {
    u8 index = SCRIPT_BATTLER;
    Battler* battler = BATTLER(index);
    s16 x;
    s16 y;
    s16 z;

    battler->field_7C = battler->field_90;
    battler->field_7A = 0;
    sub_80F7920(arguments[0], &x, &y, &z);
    sub_80F76FC(index, x, y, z, 1);
    sub_80F7644(index, 1);
    script->flags |= 2;
    return false;
}

// Script command 92: gives the script's own battler the sprite arguments[0], playing animation
// arguments[1] (flipped if arguments[2]), and waits for it arguments[3] times (sub_80EA60C).
u8 YBAI::sub_80F423C(BattleThread* script, s32* arguments) {
    u8 index = SCRIPT_BATTLER;
    Sprite* sprite;
    s16 speed;

    sub_80F68C4(index);
    sprite = BATTLER(index)->sprite;
    if (sprite != NULL) {
        speed = sprite->speed;
    } else {
        speed = 16;
    }
    sub_8082E1C(BATTLER(index), arguments[1], arguments[0], NULL);
    sub_80F7A50(index, arguments[2]);
    sprite = BATTLER(index)->sprite;
    sprite->speed = speed;
    sprite->paused = false;
    return sub_80EA60C(script, sprite, arguments[3], 0);
}

// Script command 93: gives the script's own battler the sprite arguments[0], showing frame arguments[2]
// of animation arguments[1], paused and flipped if arguments[3].
s8 YBAI::sub_80F4360(BattleThread* script, s32* arguments) {
    u8 index = SCRIPT_BATTLER;
    Sprite* sprite;
    s16 speed;

    sub_80F68C4(index);
    sprite = BATTLER(index)->sprite;
    if (sprite != NULL) {
        speed = sprite->speed;
    } else {
        speed = 16;
    }
    sub_8082E1C(BATTLER(index), arguments[1], arguments[0], NULL);
    sub_80F6A0C(index, arguments[2]);
    sub_80F7A50(index, arguments[3]);
    sprite = BATTLER(index)->sprite;
    sprite->speed = speed;
    sprite->paused = true;
    return true;
}

// Script command 16: plays animation arguments[0] of the script's own battler, flipped if
// arguments[1], and waits for it arguments[2] times.
u8 YBAI::sub_80F4468(BattleThread* script, s32* arguments) {
    u8 index = SCRIPT_BATTLER;
    Sprite* sprite;

    sub_80F68C4(index);
    sub_8082E1C(BATTLER(index), arguments[0], 0, NULL);
    sub_80F7A50(index, arguments[1]);
    sprite = BATTLER(index)->sprite;
    sprite->paused = false;
    return sub_80EA60C(script, sprite, arguments[2], 0);
}

// Script command 17: shows frame arguments[1] of animation arguments[0] (0xFF: the current one) of the
// script's own battler, paused and flipped if arguments[2].
s8 YBAI::sub_80F4530(BattleThread* script, s32* arguments) {
    u8 index = SCRIPT_BATTLER;
    Sprite* sprite = BATTLER(index)->sprite;

    sub_80F68C4(index);
    if (arguments[0] == 0xFF) {
        if (sprite != NULL) {
            arguments[0] = sprite->animation;
        } else {
            arguments[0] = 0;
        }
    }
    sub_8082E1C(BATTLER(index), arguments[0], 0, NULL);
    sub_80F6A0C(index, arguments[1]);
    sub_80F7A50(index, arguments[2]);
    if (sprite != NULL) {
        sprite->paused = true;
    }
    return true;
}

// Script command 94: command 92 for battler arguments[0].
u8 YBAI::sub_80F4608(BattleThread* script, s32* arguments) {
    Sprite* sprite;
    s16 speed;

    if (arguments[4]) {
        script->flags |= 0x800;
        script->waitedBattler = arguments[0];
    }
    script = &info->threads[arguments[0] + 1 + BATTLE_THREAD_COUNT];
    sub_80F68C4(arguments[0]);
    sprite = BATTLER(arguments[0])->sprite;
    if (sprite != NULL) {
        speed = sprite->speed;
    } else {
        speed = 16;
    }
    sub_8082E1C(BATTLER(arguments[0]), arguments[2], arguments[1], NULL);
    sub_80F7A50(arguments[0], arguments[3]);
    sprite = BATTLER(arguments[0])->sprite;
    sprite->speed = speed;
    sprite->paused = false;
    return sub_80EA60C(script, sprite, arguments[4], 0);
}

// Script command 95: command 93 for battler arguments[0].
s8 YBAI::sub_80F4750(BattleThread* script, s32* arguments) {
    Sprite* sprite;
    s16 speed;

    sub_80F68C4(arguments[0]);
    sprite = BATTLER(arguments[0])->sprite;
    if (sprite != NULL) {
        speed = sprite->speed;
    } else {
        speed = 16;
    }
    sub_8082E1C(BATTLER(arguments[0]), arguments[2], arguments[1], NULL);
    sub_80F6A0C(arguments[0], arguments[3]);
    sub_80F7A50(arguments[0], arguments[4]);
    sprite = BATTLER(arguments[0])->sprite;
    sprite->speed = speed;
    sprite->paused = true;
    return true;
}

// Script command 18: command 16 for battler arguments[0].
u8 YBAI::sub_80F4844(BattleThread* script, s32* arguments) {
    Sprite* sprite;

    if (arguments[3]) {
        script->flags |= 0x800;
        script->waitedBattler = arguments[0];
    }
    script = &info->threads[arguments[0] + 1 + BATTLE_THREAD_COUNT];
    sub_80F68C4(arguments[0]);
    sub_8082E1C(BATTLER(arguments[0]), arguments[1], 0, NULL);
    sub_80F7A50(arguments[0], arguments[2]);
    sprite = BATTLER(arguments[0])->sprite;
    sprite->paused = false;
    return sub_80EA60C(script, sprite, arguments[3], 0);
}

// Script command 19: command 17 for battler arguments[0] (without the 0xFF animation).
s8 YBAI::sub_80F492C(BattleThread* script, s32* arguments) {
    sub_80F68C4(arguments[0]);
    sub_8082E1C(BATTLER(arguments[0]), arguments[1], 0, NULL);
    sub_80F6A0C(arguments[0], arguments[2]);
    sub_80F7A50(arguments[0], arguments[3]);
    BATTLER(arguments[0])->sprite->paused = true;
    return true;
}

// Script command 96, for the script's own battler: arguments[0] 0-1 pauses or resumes its animation, 2
// calls sub_80835E0.
s8 YBAI::sub_80F49D4(BattleThread* script, s32* arguments) {
    u8 index = info->threadIndex - 7;

    switch (arguments[0]) {
        case 0: {
            Sprite* sprite = BATTLE_SPRITE(index);

            if (sprite != NULL) {
                sprite->paused = true;
            }
            break;
        }
        case 1: {
            Sprite* sprite = BATTLE_SPRITE(index);

            if (sprite != NULL) {
                sprite->paused = false;
            }
            break;
        }
        case 2:
            sub_80835E0(BATTLER(index));
            break;
    }
    return true;
}

// Script command 97: command 96 for battler (or sprite) arguments[1].
s8 YBAI::sub_80F4B64(BattleThread* script, s32* arguments) {
    switch (*arguments++) {
        case 0: {
            Sprite* sprite = BATTLE_SPRITE(*arguments);

            if (sprite != NULL) {
                sprite->paused = true;
            }
            break;
        }
        case 1: {
            Sprite* sprite = BATTLE_SPRITE(*arguments);

            if (sprite != NULL) {
                sprite->paused = false;
            }
            break;
        }
        case 2:
            sub_80835E0(BATTLER(*arguments));
            break;
    }
    return true;
}

// Script command 85: loads palette arguments[1] (of word_84FB4FC) over a palette of battler
// arguments[0] (0x3F: the script's own).
s8 YBAI::sub_80F4CE8(BattleThread* script, s32* arguments) {
    int palettes;
    int slot;
    int index;

    if (arguments[0] == 0x3F) {
        arguments[0] = script->battler;
    }
    index = arguments[0];
    palettes = BATTLER(index)->sprite->field_14;
    for (slot = 0; ((palettes >> slot) & 1) == 0; slot++) {
    }
    //! \bug Probably meant to add an offset within the sprite's palettes, not the battler's index.
    slot += index;
    arguments++;
    // Pointer arithmetic, not dword_89F2CE0[...]: the array form loads the table address earlier.
    IWRAM_COPY((u8*)dword_89F2CE0
                   + *(dword_89F2CE0 + word_84FB4FC[*arguments + (gGameState.isGameBoyPlayer ? 1 : 0)]),
               (void*)(0x02000280 + slot * 32), 32);
    gGameState.field_0 |= 1 << slot;
    return true;
}

// Script command 101: stores a value computed from the actors arguments[2] and arguments[3] in variable
// arguments[0]. arguments[1] chooses it: 0 (the only one) is their distance.
s8 YBAI::sub_80F4DE4(BattleThread* script, s32* arguments, u32* engineRegisters) {
    s32 value; //! \bug Not set unless arguments[1] is 0.

    switch (arguments[1]) {
        case 0: {
            BattlePosition from = dword_3000FD8->actors[arguments[2]]->battler.position;
            BattlePosition to = dword_3000FD8->actors[arguments[3]]->battler.position;

            from.x /= 16;
            from.y /= 16;
            from.z /= 16;
            to.x /= 16;
            to.y /= 16;
            to.z /= 16;
            value = SQRT((to.x - from.x) * (to.x - from.x) + (to.y - from.y) * (to.y - from.y)
                         + (to.z - from.z) * (to.z - from.z))
                    / 16;
            break;
        }
    }
    CommonEvent::setVariable(engineRegisters, script->registers, &info->engineFlags,
                             &script->scriptFlags, arguments[0], value);
    return true;
}

// Script command 102: stores the battle property arguments[1] in variable arguments[0].
s8 YBAI::sub_80F4EE8(BattleThread* script, s32* arguments, u32* engineRegisters) {
    s32 value;

    switch (arguments[1]) {
        case 0:
            value = dword_3000FD8->field_2BB;
            break;
        case 1:
            value = dword_3000FD8->currentActor->field_EC >= 0 ? dword_3000FD8->currentActor->field_EC
                                                               : 5 - dword_3000FD8->currentActor->field_EC;
            break;
        case 2:
            value = dword_3000FD8->currentActor->field_EC >= 0
                        ? -1
                        : dword_3000FD8->currentActor->field_110_bits.field_110_0;
            break;
        case 3:
            value = dword_3000FD8->currentActor->battler.field_2C != NULL
                        ? dword_3000FD8->currentActor->battler.field_2C->actor->field_F4
                        : -1;
            break;
        case 4:
            value = dword_3000FD8->currentActor->field_F4;
            break;
        case 5:
            value = dword_3000FD8->encounterIndex;
            break;
        case 6:
            value = sub_80F6E38();
            break;
        case 7:
            value = sub_80F6EF8();
            break;
        case 8:
            value = dword_3000FD8->currentActor->field_113;
            break;
        case 9:
            value = dword_3000FD8->field_2C1_1;
            break;
    }
    CommonEvent::setVariable(engineRegisters, script->registers, &info->engineFlags,
                             &script->scriptFlags, arguments[0], value);
    return true;
}

#define FORMATION_POSITION(index) dBattleFormations[dword_3000FD8->encounter->formation][index]

// Script command 104: stores a property of battler arguments[2] in variable arguments[0], chosen by
// arguments[1]: 0-2 position, 3 field_EC, 4-6 position in the formation, 7-9 start position (with the
// monster's own offset).
s8 YBAI::sub_80F5048(BattleThread* script, s32* arguments, u32* engineRegisters) {
    s16 value;

    switch (arguments[1]) {
        case 0:
            value = BATTLER(arguments[2])->position.x / 256;
            break;
        case 1:
            value = BATTLER(arguments[2])->position.y / 256;
            break;
        case 2:
            value = BATTLER(arguments[2])->position.z / 256;
            break;
        case 3:
            value = dword_3000FD8->actors[arguments[2]]->field_EC;
            break;
        case 4:
            value = FORMATION_POSITION(arguments[2]).x;
            break;
        case 5:
            value = FORMATION_POSITION(arguments[2]).y;
            break;
        case 6:
            value = FORMATION_POSITION(arguments[2]).z;
            break;
        case 7:
            value = FORMATION_POSITION(arguments[2]).x
                    + dword_3000FD8->actors[arguments[2]]->stats->field_4;
            break;
        case 8:
            value = FORMATION_POSITION(arguments[2]).y
                    + dword_3000FD8->actors[arguments[2]]->stats->field_5;
            break;
        case 9:
            value = FORMATION_POSITION(arguments[2]).z
                    + dword_3000FD8->actors[arguments[2]]->stats->field_6;
            break;
    }
    CommonEvent::setVariable(engineRegisters, script->registers, &info->engineFlags,
                             &script->scriptFlags, arguments[0], value);
    return true;
}
