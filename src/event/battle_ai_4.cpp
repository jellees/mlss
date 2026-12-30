// The vtable of YBAI and the out-of-line copies of the inline methods of YBAI and BattleBubbles are emitted
// here.
#pragma implementation "battle_ai_1.h"

#include "global.h"
#include "common.h"
#include "heap.h"
#include "sprite.h"
#include "event/battle_ai_4.h"

// Macros, like those of battle_ai_1.cpp: the original compares u8 indices unsigned and s32 indices
// signed.
#define BATTLER(index)                                                                             \
    ((index) <= 7 ? &dword_3000FD8->actors[index]->battler : dword_3000FDC->battlers + (index) - 8)

#define SCRIPT_BATTLER (info->threadIndex - (info->threadIndex <= 6 ? 1 : 7))

s8 YBAI::sub_80F8254(BattleThread* script, s32* arguments) {
    dword_3000FD8->field_2B4 = arguments[0];
    dword_3000FD8->field_2C1_3 = 1;
    return true;
}

// Disables the keys arguments[0] and enables all others.
s8 YBAI::sub_80F827C(BattleThread* script, s32* arguments) {
    gGameState.enabledKeys = 0x3FF & ~arguments[0];
    return true;
}

// Swaps actors arguments[0] and arguments[1].
s8 YBAI::sub_80F82A8(BattleThread* script, s32* arguments) {
    BattleActor* actor = dword_3000FD8->actors[arguments[0]];

    dword_3000FD8->actors[arguments[0]] = dword_3000FD8->actors[arguments[1]];
    dword_3000FD8->actors[arguments[1]] = actor;
    dword_3000FD8->actors[arguments[0]]->field_F4 = arguments[0];
    dword_3000FD8->actors[arguments[1]]->field_F4 = arguments[1];
    return true;
}

// Turns part arguments[0] of the battle's display on or off (arguments[1]).
s8 YBAI::sub_80F82E8(BattleThread* script, s32* arguments) {
    switch (*arguments++) {
        case 0:
            if (arguments[0]) {
                sub_810CBC8();
            } else {
                sub_810CAD0();
            }
            break;
        case 1:
            sub_80F7608(arguments[0]);
            break;
        case 2:
            dword_3000FD8->field_B_3 = arguments[0] == 0;
            if (arguments[0]) {
                sub_810CA30();
            } else {
                sub_810C950();
            }
            break;
        case 3:
            if (arguments[0]) {
                sub_810CF04();
            } else {
                sub_810CDB4();
            }
            break;
        case 4:
            dword_3000FD8->field_2BF_4 = arguments[0];
            break;
    }
    return true;
}

s8 YBAI::sub_80F83A0(BattleThread* script, s32* arguments) {
    dword_3000FD8->field_2D8->field_5_0 = !(arguments[0] & 1) ? (arguments[0] & 2 ? 1 : 2) : 0;
    dword_3000FD8->field_24 = sub_81054D4;
    return true;
}

// Like EventBase::sub_80EA144, but adds items (sub_80F7068) for types 0x200-0x27F.
u8 YBAI::sub_80F83F0(BattleThread* script, s32* arguments, u32* engineRegisters) {
    if (arguments[1] == 0 && arguments[2] >> 7 == 4) {
        arguments[2] &= 0x7F;
        if (arguments[3]) {
            arguments[4] = -arguments[4];
        }
        sub_80F7068(arguments[2], arguments[4]);
        return true;
    }
    return sub_80EA144(script, arguments, engineRegisters);
}

// Sets variable arguments[0] to the enemy that sub_80F78C4, sub_80F7868 or sub_80F7804 finds.
s8 YBAI::sub_80F8438(BattleThread* script, s32* arguments, u32* engineRegisters) {
    s32 value;

    switch (arguments[1]) {
        case 0:
            value = sub_80F78C4(this, arguments[2]);
            break;
        case 1:
            value = sub_80F7868(this, arguments[2]);
            break;
        case 2:
            value = sub_80F7804(this, arguments[2]);
            break;
    }
    CommonEvent::setVariable(engineRegisters, script->registers, &info->engineFlags,
                             &script->scriptFlags, arguments[0], value);
    return true;
}

// Sets variable arguments[0] to property arguments[2] of battler arguments[1].
s8 YBAI::sub_80F84AC(BattleThread* script, s32* arguments, u32* engineRegisters) {
    s32 value = sub_80F6B44(arguments[1], arguments[2]);

    CommonEvent::setVariable(engineRegisters, script->registers, &info->engineFlags,
                             &script->scriptFlags, arguments[0], value);
    return true;
}

// Event bits: 0 sets the ones that the battle waits for (sub_80F7538), 1 waits for one of them.
s8 YBAI::sub_80F84F8(BattleThread* script, s32* arguments) {
    switch (*arguments++) {
        case 0:
            if (!dword_3000FD8->field_2F8) {
                dword_3000FD8->field_2F4 |= arguments[0];
            }
            break;
        case 1:
            if (!(info->engineRegisters[34] & arguments[0])) {
                script->position = script->commandPosition;
                return false;
            }
            break;
        case 2:
            sub_8105790(arguments[0]);
            if (dword_3000FD8->field_290 != NULL) {
                sub_810CE88(dword_3000FD8->field_290);
            } else {
                sub_810CF04();
            }
            break;
    }
    return true;
}

s8 YBAI::sub_80F857C(BattleThread* script, s32* arguments) {
    switch (arguments[0]) {
        case 0:
            dword_3000FD8->field_2F8 = 1;
            break;
        case 1:
            dword_3000FD8->field_2F8 = 0;
            break;
    }
    return true;
}

// Shows frame arguments[1] of battler arguments[0], flipped if arguments[2] is set, and pauses its
// animation.
s8 YBAI::sub_80F85B4(BattleThread* script, s32* arguments) {
    sub_80F68C4(arguments[0]);
    sub_80F6A0C(arguments[0], arguments[1]);
    sub_80F7A50(arguments[0], arguments[2]);
    BATTLER(arguments[0])->sprite->paused = true;
    return true;
}

// Puts the script's battler at battler arguments[0], plus the offset in arguments[1]-arguments[3].
s8 YBAI::sub_80F8624(BattleThread* script, s32* arguments) {
    u8 index = SCRIPT_BATTLER;
    s16 x;
    s16 y;
    s16 z;

    sub_80F7920(arguments[0], &x, &y, &z);
    sub_80F79F0(index, arguments[1] + x, arguments[2] + y, arguments[3] + z);
    return false;
}

// Puts the script's battler at battler arguments[0].
s8 YBAI::sub_80F8694(BattleThread* script, s32* arguments) {
    u8 index = SCRIPT_BATTLER;
    s16 x;
    s16 y;
    s16 z;

    sub_80F7920(arguments[0], &x, &y, &z);
    sub_80F79F0(index, x, y, z);
    return false;
}

// Jumps to arguments[2] unless arguments[1] tells whether field_94 of battler arguments[0] is 0.
s8 YBAI::sub_80F86F0(BattleThread* script, s32* arguments) {
    int value = false;

    if (BATTLER(arguments[0])->field_94 == 0) {
        value = true;
    }
    if (value != arguments[1]) {
        script->position = (u8*)arguments[2];
    }
    return true;
}

// Moves the script's battler to the position in arguments[0]-arguments[2] and waits until it is there.
s8 YBAI::sub_80F8740(BattleThread* script, s32* arguments) {
    u8 index = SCRIPT_BATTLER;
    s32 x;
    s32 y;
    s32 z;

    sub_80EA6D4(arguments, &x, &y, &z);
    sub_80F6AC0(index, arguments[4], (arguments[3] & 3) == 1);
    sub_80F76FC(index, x, y, z, 0);
    sub_80F7644(index, 1);
    script->flags |= 2;
    return false;
}

s8 YBAI::sub_80F87C0(BattleThread* script, s32* arguments) {
    u32 waiting;

    switch (arguments[0]) {
        case 0:
            waiting = dword_3000FD8->field_40;
            break;
        case 1:
            waiting = dword_3000FD8->field_B_1;
            dword_3000FD8->field_B_1 = 0;
            break;
        case 2:
            waiting = dword_3000FD8->field_B_0;
            break;
    }
    if (waiting) {
        script->position = script->commandPosition;
        return false;
    }
    return true;
}

// Jumps to arguments[3] if arguments[2] tells whether thread 1 + arguments[0] is in use.
s8 YBAI::sub_80F8824(BattleThread* script, s32* arguments) {
    int value;
    u8 index = *arguments++ + 1;

    switch (*arguments++) {
        case 0:
            value = (info->threads[index].flags & 0xFF7) != 0;
            break;
    }
    if (value == arguments[0]) {
        script->position = (u8*)arguments[1];
    }
    return true;
}

u8 YBAI::script_cmd_btl_return(BattleThread* script, s32* arguments) {
    if (arguments[0]) {
        dword_3000FD8->field_2BF_1 = 1;
    }
    return commandReturn(script);
}

// Sets variable arguments[0] to whether the main script (arguments[1] = 0) or that of thread
// 1 + arguments[2] (1) is running.
s8 YBAI::sub_80F889C(BattleThread* script, s32* arguments, u32* engineRegisters) {
    BattleThread* target;

    switch (arguments[1]) {
        case 0:
            target = info->threads;
            break;
        case 1:
            target = &info->threads[arguments[2] + 1];
            break;
    }
    CommonEvent::setVariable(engineRegisters, script->registers, &info->engineFlags,
                             &script->scriptFlags, arguments[0], target->flags & 1);
    return true;
}

// Jumps to arguments[1] if the main script (arguments[0] = 0) or that of thread 1 + arguments[2] (1)
// is running.
s8 YBAI::sub_80F8900(BattleThread* script, s32* arguments) {
    BattleThread* target;

    switch (*arguments++) {
        case 0:
            target = info->threads;
            break;
        case 1:
            target = &info->threads[arguments[1] + 1];
            break;
    }
    if (target->flags & 1) {
        script->position = (u8*)arguments[0];
    }
    return true;
}

// Ends the main script (arguments[0] = 0) or that of thread 1 + arguments[1] (1).
s8 YBAI::sub_80F8940(BattleThread* script, s32* arguments) {
    BattleThread* target;
    s16 i;

    switch (*arguments++) {
        case 0:
            target = info->threads;
            break;
        case 1:
            target = &info->threads[(u8)(arguments[0] + 1)];
            break;
    }
    target->endPosition = target->position;
    target->flags = 1;
    for (i = 1 + BATTLE_THREAD_COUNT + BATTLE_BATTLER_THREAD_COUNT; i > 0; i--) {
    }
    return true;
}

// Starts script arguments[1] as the main script (arguments[0] = 0) or in thread 1 + index, unless that
// is running (1).
s8 YBAI::sub_80F8984(BattleThread* script, s32* arguments, u8 index) {
    BattleThread* target;

    switch (*arguments++) {
        case 0:
            target = info->threads;
            startScript(target, (u8*)arguments[0], NULL, 1, 0xFF);
            break;
        case 1:
            if (index < BATTLE_THREAD_COUNT) {
                target = &info->threads[index + 1];
                if (!(target->flags & 1)) {
                    startScript(target, (u8*)arguments[0], NULL, 1, 0xFF);
                    target->battler = index;
                }
            }
            break;
    }
    return true;
}

// Stops the script of battler arguments[0].
s8 YBAI::sub_80F8A08(BattleThread* script, s32* arguments) {
    BattleThread* target = info->threads + arguments[0] + 1 + BATTLE_THREAD_COUNT;

    target->flags = 0;
    target->position = target->endPosition;
    return true;
}

// Waits for the script of battler arguments[1] (arguments[0] = 0) or those of all battlers, if thread
// index started them.
s8 YBAI::sub_80F8A28(BattleThread* script, s32* arguments, u8 index) {
    BattleThread* child = &info->threads[1 + BATTLE_THREAD_COUNT];
    s16 count = BATTLE_BATTLER_THREAD_COUNT;
    s16 i;

    if (arguments[0] == 0) {
        child += arguments[1];
        count = 1;
    }
    for (i = count; i > 0; i--, child++) {
        if ((child->flags & 1) && child->parentIndex == index) {
            script->position = script->commandPosition;
            return false;
        }
    }
    return true;
}

// Pauses (arguments[0] = 0) or resumes (1) the script of battler arguments[1].
s8 YBAI::sub_80F8A90(BattleThread* script, s32* arguments) {
    BattleThread* target = info->threads + arguments[1] + 1 + BATTLE_THREAD_COUNT;

    switch (arguments[0]) {
        case 0:
            target->flags |= 4;
            break;
        case 1:
            target->flags &= ~4;
            break;
    }
    return true;
}

// Runs a script (if it is active) until sub_80F2AD8 or a command stops it, like Tmev::sub_80FAD6C.
u8 YBAI::ybai_script_update_80F8ACC(BattleThread* script) {
    s32 arguments[13];

    if (!(script->flags & 1)) {
        return false;
    }
    while (!sub_80F2AD8(script)) {
        CommonEvent::readCommand(script, arguments, CommonEvent::instance, info->engineRegisters,
                                 &info->engineFlags, &script->scriptFlags);
        if (!executeNextCommand(script, arguments)) {
            break;
        }
    }
    return true;
}

// Lets the script continue (flag 2) once battler index has stopped moving.
void YBAI::sub_80F8B34(BattleThread* script, u8 index) {
    if (BATTLER(index)->field_80 == 0) {
        script->flags &= ~2;
    }
}

// Lets the script continue (flag 0x1000) when it is its turn: no other of threads 1-6 is running or goes
// before it (by BattleThread::order, then by index).
void YBAI::sub_80F8B84(BattleThread* script, u8 index) {
    BattleThread* other;
    int i;
    bool ready = true; // Possible fake match: never false, but the original tests it

    for (other = &info->threads[1], i = 0; i < BATTLE_THREAD_COUNT; i++, other++) {
        if (other != script) {
            if (other->flags & 0x1000) {
                int order = script->order;
                int otherOrder = other->order;

                if (index > i) {
                    if (otherOrder < order + 1) {
                        return;
                    }
                } else {
                    // Possible fake match: the opposite test changes the branches
                    if (otherOrder >= order) {
                        continue;
                    }
                    return;
                }
            } else if (other->flags & 0xFF7) {
                return;
            }
        }
    }
    if (ready) {
        script->flags &= ~0x1000;
    }
}

// Lets the script continue (flag 0x200) after event bit 0x4000.
void YBAI::sub_80F8C60(BattleThread* script) {
    if (info->engineRegisters[34] & 0x4000) {
        script->flags &= ~0x200;
    }
}

// Lets the script continue (flag 0x800) when the script of battler waitedBattler doesn't wait for an
// animation (flag 0x20).
void YBAI::sub_80F8C8C(BattleThread* script) {
    u8 battler = script->waitedBattler;

    // Possible fake match: threads[battler + ...] changes the address calculation
    if (!((info->threads + battler)[1 + BATTLE_THREAD_COUNT].flags & 0x20)) {
        script->flags &= ~0x800;
    }
}

// Creates the text windows ("ABMW", with size bytes of tiles at tiles) of set index. Returns their tile
// allocator.
inline struct struc_80E94AC* YBAI::sub_80F8D6C(u8 index, void* tiles, int size, int count) {
    windowSets[index] = new (0, "ABMW", 0) struc_3000FCC(tiles, size, count);
    return windowSets[index]->sub_80E92A8();
}

// Selects window set index and creates the reaction bubbles ("ABBW"), like Tmev::sub_80F92DC. arg6 and
// arg7 go to the time display (dword_3000D44).
void YBAI::sub_80F8CC0(u8 index, u8 bg, u8 palette, void* tilemap, u16 arg5, u16 arg6, u8 arg7) {
    BattleEventInfo* data = info;

    dword_3000D44->field_20 = arg6;
    dword_3000D44->field_28_2 = arg7;
    windows = windowSets[index];
    windows->sub_80E5AA0(bg, palette, (u16*)tilemap, 2, arg5, &data->engineRegisters[36], NULL, NULL);
    bubbles = new (0, "ABBW", 0) BattleBubbles;
}
