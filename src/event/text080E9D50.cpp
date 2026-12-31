#include "global.h"
#include "common.h"
#include "main.h"
#include "process.h"
#include "game_boy_player.h"
#include "sprite.h"
#include "game_mode.h"
#include "event/event.h"
#include "event/text080E9D50.h"
#include "event/field_event_script.h"
#include "event/message_window.h"
#include "random.h"
#include "music_player.h"
#include "text08199424.h"

s8 EventBase::sub_80E9D50(struc_3000FCC* windows, EventThread* thread, s32* arguments) {
    s32 y = arguments[1];
    u16 flags = ((arguments[3] << 8) & 0x800) | (arguments[3] & 3);
    u16 height = word_83BA4B4[(u8)arguments[2]];
    u16 width = (arguments[2] >> 8) & 0xFF;
    s32 x;

    if (width == 0) {
        width = (windows->sub_80E9310((u8**)arguments[5]) >> 16) & 0xFF;
    }
    x = 0x70 - (width + 2) * 4;
    if (x < 0) {
        x = 10;
    } else if (x > 0xE8 - width * 8) {
        x = 0xE8 - width * 8;
    }
    if (y < 0) {
        y = 10;
    } else if (y > 0x94 - height * 8) {
        y = 0x94 - height * 8;
    }
    windows->sub_80E5BCC(arguments[0], x, y, width, height, 0, flags, arguments[4], arguments[5]);
    return true;
}

s8 EventBase::sub_80E9E10(EventThread* thread, s32* arguments) {
    switch (*arguments) {
        case 0:
            dword_3000D44->field_28_0 = 0;
            if (!(dword_3000D44->field_28_0 | dword_3000D44->field_28_1)) {
                ((Process*)dword_3000D44)->disable();
            }
            break;

        case 1:
            dword_3000D44->field_28_0 = 1;
            sub_801BC40(dword_3000D44, dword_3000D44->field_20, dword_3000D44->field_28_2);
            ((Process*)dword_3000D44)->enable();
            break;

        case 2:
            dword_3000D44->field_28_1 = 0;
            ((Process*)dword_3000D44)->enable();
            break;

        case 3:
            dword_3000D44->field_28_1 = 1;
            if (!(dword_3000D44->field_28_0 | dword_3000D44->field_28_1)) {
                ((Process*)dword_3000D44)->disable();
            }
            break;
    }
    return true;
}

s8 EventBase::sub_80E9EE0(EventThread* thread, s32* arguments) {
    s16 i;
    struc_3000FF4_0* entry;
    s16 value;

    if (!(arguments[0] & 2)) {
        entry = &dword_3000FF4->field_0[arguments[0]];

        arguments++;
        switch (*arguments++) {
            case 0: {
                value = entry->field_E;

                switch (*arguments++) {
                    case 0:
                        value += *arguments;
                        if (value > entry->maxHp) {
                            value = entry->maxHp;
                        }
                        break;

                    case 1:
                        value -= *arguments;
                        if (value <= 0) {
                            value = 1;
                        }
                        break;
                }
                entry->field_E = value;
                break;
            }

            case 1: {
                value = entry->field_14;

                switch (*arguments++) {
                    case 0:
                        value += *arguments;
                        if (value > entry->maxBp) {
                            value = entry->maxBp;
                        }
                        break;

                    case 1:
                        value -= *arguments;
                        if (value < 0) {
                            value = 0;
                        }
                        break;
                }
                entry->field_14 = value;
                break;
            }
        }
    } else {
        entry = dword_3000FF4->field_0;

        arguments++;
        switch (*arguments++) {
            case 0:
                switch (*arguments++) {
                    case 0:
                        for (i = 2; i > 0; i--, entry++) {
                            value = entry->field_E + *arguments;

                            if (value > entry->maxHp) {
                                value = entry->maxHp;
                            }
                            entry->field_E = value;
                        }
                        break;

                    case 1:
                        for (i = 2; i > 0; i--, entry++) {
                            value = entry->field_E - *arguments;

                            if (value <= 0) {
                                value = 1;
                            }
                            entry->field_E = value;
                        }
                        break;
                }
                break;

            case 1:
                switch (*arguments++) {
                    case 0:
                        for (i = 2; i > 0; i--, entry++) {
                            value = entry->field_14 + *arguments;

                            if (value > entry->maxBp) {
                                value = entry->maxBp;
                            }
                            entry->field_14 = value;
                        }
                        break;

                    case 1:
                        for (i = 2; i > 0; i--, entry++) {
                            value = entry->field_14 - *arguments;

                            if (value < 0) {
                                value = 0;
                            }
                            entry->field_14 = value;
                        }
                        break;
                }
                break;
        }
    }
    return true;
}

s8 EventBase::sub_80EA064(EventThread* thread, s32* arguments) {
    if (*arguments++ == 0) {
        struc_3000FF4_0* entry = dword_3000FF4->field_0;
        u16 clear = *arguments++;
        s16 index = *arguments;

        if (index > 8) {
            entry++;
            index -= 9;
        }
        if (index <= 2) {
            if (clear) {
                entry->field_7_2 &= ~(1 << index);
            } else {
                entry->field_7_2 |= 1 << index;
            }
        } else if (index <= 5) {
            index -= 3;
            if (clear) {
                entry->field_8_0 &= ~(1 << index);
            } else {
                entry->field_8_0 |= 1 << index;
            }
        } else {
            index -= 6;
            if (clear) {
                entry->field_8_6 &= ~(1 << index);
            } else {
                entry->field_8_6 |= 1 << index;
            }
        }
    }
    return true;
}

//! \bug An unknown item category uses an unset count pointer, and an unknown operation in mode 1
//! stores an unset value.
//! Possible fake match: the goto from item category 5 into mode 2. The case bodies are laid out in
//! the order 0, 1, 2, so case 0 can't fall through into case 2 (156-165 lines off), and a copy of
//! the bit code in category 5 would still have to skip the count code after the inner switch,
//! which unknown categories run.
s8 EventBase::sub_80EA144(EventThread* thread, s32* arguments, u32* engineRegisters) {
    s32 destination = *arguments++;
    bool result;
    s16 value;
    u8* pointer;

    switch (*arguments++) {
        case 0: {
            s32 id = *arguments++;

            switch (id >> 7) {
                case 1:
                    pointer = &dword_3000FF4->field_BA[id & 0x7F];
                    break;

                case 2:
                    pointer = &dword_3000FF4->field_F2[id & 0x7F];
                    break;

                case 4:
                    pointer = &dword_3000FF4->field_8A[id & 0x7F];
                    break;

                case 3:
                    pointer = &dword_3000FF4->field_AA[id & 0x7F];
                    break;

                case 6:
                    pointer = &dword_3000FF4->field_12A[id & 0x7F];
                    break;

                case 5:
                    arguments--;
                    goto bits;
            }
            value = *pointer == 0xFF ? 0 : *pointer;
            switch (*arguments++) {
                case 0:
                    value += *arguments;
                    sub_8122E30(id >> 7, id & 0x7F, *arguments);
                    result = *pointer == value;
                    break;

                case 1:
                    value -= *arguments;
                    if (value < 0) {
                        *pointer = 0;
                        result = false;
                    } else {
                        *pointer = value;
                        result = true;
                    }
                    break;
            }
            break;
        }

        case 1:
            arguments++;
            switch (*arguments++) {
                case 0:
                    value = dword_3000FF4->field_88 + *arguments;
                    if (value > 9999) {
                        value = 9999;
                        result = false;
                    } else {
                        result = true;
                    }
                    break;

                case 1:
                    value = dword_3000FF4->field_88 - *arguments;
                    if (value < 0) {
                        value = 0;
                        result = false;
                    } else {
                        result = true;
                    }
                    break;
            }
            dword_3000FF4->field_88 = value;
            break;

        case 2:
        bits:
            pointer = &dword_3000FF4->field_B2[(arguments[0] & 0x7F) / 8];
            value = 1 << (arguments[0] % 8);

            switch (arguments[1]) {
                case 0:
                    if (!(*pointer & value)) {
                        *pointer |= value;
                        result = true;
                    } else {
                        result = false;
                    }
                    break;

                case 1:
                    if (*pointer & value) {
                        *pointer &= ~value;
                        result = true;
                    } else {
                        result = false;
                    }
                    break;
            }
            break;
    }
    if (destination >= 0) {
        CommonEvent::setVariable(engineRegisters, thread->registers, 0, 0, destination, result);
    }
    return true;
}

//! \bug An unknown item category stores an unset value.
s8 EventBase::sub_80EA358(EventThread* thread, s32* arguments, u32* engineRegisters) {
    s32 destination = *arguments++;
    u32 value;

    if (*arguments == 0xFF) {
        value = dword_3000FF4->field_88;
    } else {
        switch (*arguments >> 7) {
            case 1:
                value = ((u8*)dword_3000FF4)[(*arguments & 0x7F) + 0xBA];
                break;

            case 2:
                value = ((u8*)dword_3000FF4)[(*arguments & 0x7F) + 0xF2];
                break;

            case 4:
                value = ((u8*)dword_3000FF4)[(*arguments & 0x7F) + 0x8A];
                break;

            case 3:
                value = ((u8*)dword_3000FF4)[(*arguments & 0x7F) + 0xAA];
                break;

            case 6:
                value = ((u8*)dword_3000FF4)[(*arguments & 0x7F) + 0x12A];
                break;

            case 5:
                value =
                    (((u8*)dword_3000FF4)[((*arguments & 0x7F) >> 3) + 0xB2] >> (*arguments % 8)) & 1;
                break;
        }
        if (value == 0xFF) {
            value = 0;
        }
    }

    CommonEvent::setVariable(engineRegisters, thread->registers, 0, 0, destination, value);

    return true;
}

s8 EventBase::sub_80EA478(EventThread* thread, s32* arguments) {
    u8* depth = &thread->field_A6;
    s32* counter = thread->counters + *depth - 1;
    u8 mode = arguments[0] & ~0x18;

    if (mode == 3) {
        (*counter)++;
    } else if (mode == 4) {
        (*counter)--;
    }

    if (testCondition(arguments[1], arguments[2], *counter)) {
        thread->position = (u8*)arguments[3];
        if ((arguments[0] & 0x18) == 0x10) {
            (*depth)--;
            *counter = 0;
            return true;
        }
    } else if ((arguments[0] & 0x18) == 0x18) {
        (*depth)--;
        *counter = 0;
        return true;
    }

    if (mode == 1) {
        (*counter)++;
    } else if (mode == 2) {
        (*counter)--;
    }

    return true;
}

/**
 * Sets the script the thread runs when its current script ends.
 *
 * - position: Start of the script.
 * - end: End of the script (NULL: until it ends itself).
 * - flags: Thread flags to use.
 * - parentIndex: Parent thread (slot 0-3, or field object index + 4; 0xFF: none).
 */
void EventBase::setNextScript(EventThread* thread, u8* position, u8* end, u16 flags, u8 parentIndex) {
    thread->nextPosition = position;
    thread->nextEndPosition = end;
    thread->nextFlags = flags;
    thread->nextParentIndex = parentIndex;
}

/**
 * Sets the script the thread runs and clears its return position.
 *
 * - position: Start of the script.
 * - end: End of the script (NULL: until it ends itself).
 * - flags: Thread flags.
 * - parentIndex: Parent thread (slot 0-3, or field object index + 4; 0xFF: none).
 */
void EventBase::setCurrentScript(EventThread* thread, u8* position, u8* end, u16 flags,
                                 u8 parentIndex) {
    thread->position = position;
    thread->endPosition = end;
    thread->returnPosition = NULL;
    thread->flags = flags;
    thread->parentIndex = parentIndex;
}

//! \bug Its callers pass the new script position as the waiting thread.
void EventBase::clearNextScript(EventThread* thread, EventThread* waiting) {
    if (thread->flags & 8) {
        waiting->flags &= ~4;
    }
    thread->nextEndPosition = NULL;
    thread->nextPosition = NULL;
    thread->nextParentIndex = 0;
    thread->nextFlags = 0;
}

void EventBase::replaceNextScript(EventThread* thread, u8* position, u8* end, u16 flags,
                                  u8 parentIndex) {
    clearNextScript(thread, (EventThread*)position);
    setNextScript(thread, position, end, flags, parentIndex);
}

void EventBase::startScript(EventThread* thread, u8* position, u8* end, u16 flags, u8 parentIndex) {
    clearNextScript(thread, (EventThread*)position);
    setCurrentScript(thread, position, end, flags, parentIndex);
}

u8 EventBase::sub_80EA60C(EventThread* thread, Sprite* sprite, u8 frames, u8 flip) {
    sprite->hFlip ^= flip;
    if (frames) {
        thread->waitFrames = frames;
        thread->flags |= 0x20;
        sprite->animationEndAction = ANIMATION_END_STOP;
    } else {
        sprite->animationEndAction = ANIMATION_END_LOOP;
    }
    return frames == 0;
}

u8 EventBase::sub_80EA670(s32 x, s32 y, s32 targetX, s32 targetY) {
    bool negativeX;
    bool negativeY;

    x = targetX - x;
    y = targetY - y;
    negativeX = false;
    negativeY = false;
    if (x < 0) {
        negativeX = true;
        x = -x;
    }
    if (y < 0) {
        negativeY = true;
        y = -y;
    }
    while ((x | y) & 0xFFFF8000) {
        x >>= 1;
        y >>= 1;
    }
    if (negativeX) {
        x = -x;
    }
    if (negativeY) {
        y = -y;
    }
    return ((sub_8199480(x, y) + 0x50) / 32) & 7;
}

void EventBase::sub_80EA6D4(s32* arguments, s32* x, s32* y, s32* z) {
    *x = *y = *z = 0;

    switch (*arguments++) {
        case 0:
            *y = -arguments[0];
            break;

        case 1:
            *x = arguments[0];
            *y = -arguments[0];
            break;

        case 2:
            *x = arguments[0];
            break;

        case 3:
            *x = arguments[0];
            *y = arguments[0];
            break;

        case 4:
            *y = arguments[0];
            break;

        case 5:
            *x = -arguments[0];
            *y = arguments[0];
            break;

        case 6:
            *x = -arguments[0];
            break;

        case 7:
            *x = -arguments[0];
            *y = -arguments[0];
            break;

        case 8:
            *z = arguments[0];
            break;

        case 9:
            *z = -arguments[0];
            break;
    }
    if (arguments[1]) {
        *x <<= 4;
        *y <<= 4;
        *z <<= 4;
    }
}

void EventBase::sub_80EA778(EventThread* thread) {
    if (--thread->waitFrames == 0) {
        thread->flags &= ~0x10;
    }
}

u8 EventBase::testCondition(u8 operation, s32 left, s32 right) {
    switch (operation) {
        case 0:
            return left == right;
        case 1:
            return left != right;
        case 2:
            return left < right;
        case 3:
            return left > right;
        case 4:
            return left <= right;
        case 5:
            return left >= right;
        case 8:
            return (left | right) != 0;
        case 9:
            return (left & right) != 0;
        case 10:
            return (left ^ right) != 0;
        case 11:
            return !left;
        case 12:
            return ~left != 0;
    }

    return false;
}

//! \bug Any other arguments[1] stores an unset value.
s8 EventBase::sub_80EA854(EventThread* thread, s32* arguments, u32* engineRegisters) {
    u32 value;

    if (arguments[1] == 0) {
        value = gGameState.field_8C0;
    }
    CommonEvent::setVariable(engineRegisters, thread->registers, 0, 0, arguments[0], value);
    return true;
}

s8 EventBase::sub_80EA88C(EventThread* thread, s32* arguments) {
    if (*arguments++ == 0) {
        startTimedRumble(arguments[0], arguments[1], arguments[2]);
    }
    return true;
}

s8 EventBase::sub_80EA8A4(EventThread* thread, s32* arguments) {
    switch (arguments[0]) {
        case 0:
            reset_game_80189C4();
            break;

        case 1:
            startRumble();
            break;

        case 2:
            stopRumble();
            break;

        case 3:
            hardStopRumble();
            break;
    }
    return true;
}

s8 EventBase::commandCompareJump(EventThread* thread, s32* arguments) {
    if (testCondition(arguments[0], arguments[1], thread->compareValue)) {
        thread->position = (u8*)arguments[2];
    }
    return true;
}

s8 EventBase::sub_80EA904(EventThread* thread) {
    u8* depth = &thread->field_A6;

    (*depth)--;
    *(thread->counters + *depth) = 0;
    return true;
}

/**
 * Sets the value used by commandCompareJump to compare.
 */
s8 EventBase::commandSetCompareValue(EventThread* thread, s32* arguments) {
    thread->compareValue = arguments[0];
    return true;
}

s8 EventBase::sub_80EA928(EventThread* thread, s32* arguments) {
    u8* depth = &thread->field_A6;

    *(thread->counters + *depth) = arguments[0];
    (*depth)++;
    return true;
}

s8 EventBase::sub_80EA940(EventThread* thread, s32* arguments) {
    u8* position = (u8*)arguments[sub_81DD77C(arguments[0], genrand_int32()) + 1];

    if (position != NULL) {
        thread->position = position;
    }
    return true;
}

s8 EventBase::sub_80EA968(EventThread* thread, s32* arguments, u32* engineRegisters) {
    CommonEvent::setVariable(engineRegisters, thread->registers, 0, 0, arguments[0],
                             sub_81DD77C(arguments[1], genrand_int32()));
    return true;
}

s8 EventBase::sub_80EA9A8(EventThread* thread, s32* arguments) {
    GameMode::setBuzzerKeys(arguments[0]);
    return true;
}

s8 EventBase::sub_80EA9B8(EventThread* thread, s32* arguments) {
    u16 keys = gGameState.rawInput.repeated;
    u32 expected = arguments[2];
    u32 mask = expected;

    switch (arguments[1] + 11) {
        case 11:
            expected = 0;
            break;

        case 12:
            expected = ~expected;
            mask = expected;
            break;
    }
    if (arguments[0] & 1) {
        if ((mask & keys) != expected) {
            thread->position = (u8*)arguments[3];
        }
    } else {
        if ((mask & keys) == expected) {
            thread->position = (u8*)arguments[3];
        }
    }
    return true;
}

s8 EventBase::sub_80EAA04(EventThread* thread, s32* arguments) {
    u16 keys = gGameState.rawInput.held;
    u32 expected;
    u32 mask;

    if ((arguments[0] >> 1) == 0) {
        keys = gGameState.rawInput.pressed;
    }
    expected = arguments[2];
    mask = expected;
    switch (arguments[1] + 11) {
        case 11:
            expected = 0;
            break;

        case 12:
            expected = ~expected;
            mask = expected;
            break;
    }
    if (arguments[0] & 1) {
        if ((mask & keys) != expected) {
            thread->position = (u8*)arguments[3];
        }
    } else {
        if ((mask & keys) == expected) {
            thread->position = (u8*)arguments[3];
        }
    }
    return true;
}

s8 EventBase::sub_80EAA5C(EventThread* thread, s32* arguments, u32* engineRegisters) {
    CommonEvent::setVariable(engineRegisters, thread->registers, 0, 0, arguments[0],
                             gGameState.rawInput.repeated);
    return true;
}

s8 EventBase::sub_80EAA84(EventThread* thread, s32* arguments, u32* engineRegisters) {
    u16 keys = arguments[1];

    if (keys == 0) {
        keys = gGameState.rawInput.pressed;
    } else if (keys == 1) {
        keys = gGameState.rawInput.held;
    } else {
        keys = 0;
    }
    CommonEvent::setVariable(engineRegisters, thread->registers, 0, 0, arguments[0], keys);
    return true;
}

s8 EventBase::sub_80EAACC(EventThread* thread, s32* arguments) {
    gGameState.enabledKeys = ~arguments[0] & KEYS_MASK;
    sub_8018818();
    return true;
}

s8 EventBase::sub_80EAB00(EventThread* thread, s32* arguments) {
    gGameState.field_78_10 = arguments[0];
    return true;
}

s8 EventBase::sub_80EAB20(EventThread* thread, s32* arguments) {
    switch (*arguments++) {
        case 0:
            gGameState.field_7C |= arguments[0];
            break;

        case 1:
            gGameState.field_7A |= arguments[0];
            break;

        case 2:
            gGameState.field_7A &= ~arguments[0];
            break;
    }
    return true;
}

s8 EventBase::commandConditionalJump(EventThread* thread, s32* arguments) {
    if (testCondition(arguments[0], arguments[1], arguments[2]) == arguments[3]) {
        thread->position = (u8*)arguments[4];
    }
    return true;
}

/**
 * Calculates arguments[2] OP arguments[3] and stores the result in a variable.
 *
 * - arguments[0]: Variable ID for the result.
 * - arguments[1]: Operation.
 *   - 0 = Assign (arguments[2] only).
 *   - 1 = Add.
 *   - 2 = Subtract.
 *   - 3 = Multiply.
 *   - 4 = Divide.
 *   - 5 = Modulo.
 *   - 6 = Shift left.
 *   - 7 = Shift right (arithmetic).
 *   - 8 = Bitwise AND.
 *   - 9 = Bitwise OR.
 *   - 10 = Bitwise XOR.
 *   - 11 = Logical NOT (arguments[2] only).
 *   - 12 = Bitwise NOT (arguments[2] only).
 * - arguments[2]: Left operand.
 * - arguments[3]: Right operand.
 */
s8 EventBase::commandCalculate(EventThread* thread, s32* arguments, u32* engineRegisters,
                               u32* engineFlags, u32* scriptFlags) {
    switch (arguments[1]) {
        case 0:
            break;

        case 1:
            arguments[2] = arguments[2] + arguments[3];
            break;

        case 2:
            arguments[2] = arguments[2] - arguments[3];
            break;

        case 3:
            arguments[2] = arguments[2] * arguments[3];
            break;

        case 4:
            arguments[2] = arguments[2] / arguments[3];
            break;

        case 5:
            arguments[2] = arguments[2] % arguments[3];
            break;

        case 6:
            arguments[2] = arguments[2] << arguments[3];
            break;

        case 7:
            arguments[2] = arguments[2] >> arguments[3];
            break;

        case 8:
            arguments[2] = arguments[2] & arguments[3];
            break;

        case 9:
            arguments[2] = arguments[2] | arguments[3];
            break;

        case 10:
            arguments[2] = arguments[2] ^ arguments[3];
            break;

        case 11:
            arguments[2] = !arguments[2];
            break;

        case 12:
            arguments[2] = ~arguments[2];
            break;
    }

    CommonEvent::setVariable(engineRegisters, thread->registers, engineFlags, scriptFlags, arguments[0],
                             arguments[2]);
    return true;
}

//! \bug Any other arguments[2] stores an unset value.
s8 EventBase::sub_80EAC78(EventThread* thread, s32* arguments, u32* engineRegisters) {
    s32 destination = *arguments++;
    struc_3000FF4_0* entry = &dword_3000FF4->field_0[*arguments++];
    u16 value;

    switch (*arguments) {
        case 0:
            value = entry->field_E;
            break;

        case 1:
            value = entry->maxHp;
            break;

        case 2:
            value = entry->field_14;
            break;

        case 3:
            value = entry->maxBp;
            break;
    }
    CommonEvent::setVariable(engineRegisters, thread->registers, 0, 0, destination, value);
    return true;
}

s8 EventBase::sub_80EACDC(EventThread* thread, s32* arguments, u32* engineRegisters) {
    switch (arguments[1]) {
        case 0:
            CommonEvent::setVariable(engineRegisters, thread->registers, 0, 0, arguments[0],
                                     dword_3000D44->field_22);
            break;

        case 1:
            CommonEvent::setVariable(engineRegisters, thread->registers, 0, 0, arguments[0],
                                     dword_3000D44->field_23);
            break;

        case 2:
            CommonEvent::setVariable(engineRegisters, thread->registers, 0, 0, arguments[0],
                                     dword_3000D44->field_25);
            break;

        case 3:
            CommonEvent::setVariable(engineRegisters, thread->registers, 0, 0, arguments[0],
                                     dword_3000D44->field_24);
            break;
    }
    return true;
}

s8 EventBase::sub_80EAD7C(EventThread* thread, s32* arguments) {
    dword_3000D44->field_26 = *arguments++;
    dword_3000D44->field_27 = *arguments;
    return true;
}

s8 EventBase::sub_80EAD98(EventThread* thread, s32* arguments) {
    if (arguments[0] == 0) {
        dword_3000D44->field_29 = 1;
    } else {
        dword_3000D44->field_29 = -1;
    }
    return true;
}

s8 EventBase::sub_80EADC4(EventThread* thread, s32* arguments) {
    sub_801BBE4(dword_3000D44, arguments[0], arguments[1], arguments[2]);
    return true;
}

s8 EventBase::sub_80EADE8() {
    return true;
}

s8 EventBase::sub_80EADEC(struc_3000FC8* entries, EventThread* thread, s32* arguments) {
    s16 i;
    struc_3000FC8Entry* entry;

    for (i = 0, entry = entries->entries; i <= 3; i++, entry++) {
        if (entry->field_F && (entry->field_C == arguments[0] || arguments[0] == 0x3F)) {
            thread->position = thread->commandPosition;
            return false;
        }
    }
    return true;
}

s8 EventBase::sub_80EAE2C() {
    return true;
}

s8 EventBase::sub_80EAE30(struc_3000FC8* entries, EventThread* thread, s32* arguments) {
    s16 i;
    struc_3000FC8Entry* entry;

    for (i = 0, entry = entries->entries; i <= 3; i++, entry++) {
        if (entry->field_F && entry->field_C == arguments[0]) {
            entries->sub_80E8EE0(i);
            break;
        }
    }
    return true;
}

s8 EventBase::sub_80EAE70(EventThread* thread, s32* arguments, u32* engineRegisters) {
    CommonEvent::setVariable(engineRegisters, thread->registers, 0, 0, arguments[0],
                             dword_3000FB8->field_30);
    return true;
}

s8 EventBase::sub_80EAE9C(EventThread* thread, s32* arguments) {
    if (dword_3000FB8->field_30 == arguments[0]) {
        thread->position = (u8*)arguments[1];
    }
    return true;
}

s8 EventBase::sub_80EAEBC(struc_3000FCC* windows, EventThread* thread, s32* arguments) {
    if ((windows->field_4->field_1B2 >> *arguments++) & 1) {
        thread->position = (u8*)*arguments;
    }
    return true;
}

// Calls MusicPlayerSetSfxVolume(arguments[2], arguments[1]) if arguments[0] is 0.
s8 EventBase::sub_80EAEE0(EventThread* thread, s32* arguments) {
    if (*arguments++ == 0) {
        MusicPlayerSetSfxVolume(arguments[1], arguments[0]);
    }
    return true;
}

/**
 * Plays, stops or waits for a sound effect.
 *
 * - arguments[0]: Action.
 *   - 0 = Play sound effect arguments[1].
 *   - 1 = Stop sound effect arguments[1], or all sound effects if arguments[1] is 0.
 *   - 2 = Wait while sound effect arguments[1] plays (repeats the command until it ends).
 * - arguments[1]: Sound effect ID.
 */
s8 EventBase::commandSoundEffect(EventThread* thread, s32* arguments) {
    switch (*arguments++) {
        case 0:
            MusicPlayerPlaySfx(arguments[0], -1);
            break;

        case 1:
            if (arguments[0]) {
                MusicPlayerStopSfx(arguments[0]);
            } else {
                MusicPlayerStopAllSfx();
            }
            break;

        case 2:
            if (sub_8019588(arguments[0])) {
                thread->position = thread->commandPosition;
                return false;
            }
            break;
    }

    return true;
}

// Music: arguments[0] 0 calls MusicPlayerPlayBgm(arguments[1], arguments[2], arguments[3]), 1
// MusicPlayerResumeBgm(arguments[1], arguments[3], arguments[2]) (arguments[3] 2 becomes -1 for both),
// 2 and 3 MusicPlayerSetBgmVolume and sub_8019460 with (arguments[1], arguments[3], arguments[2]).
s8 EventBase::sub_80EAF4C(EventThread* thread, s32* arguments) {
    switch (*arguments++) {
        case 0:
            if (arguments[2] == 2) {
                arguments[2] = -1;
            }
            MusicPlayerPlayBgm(arguments[0], arguments[1], arguments[2]);
            break;

        case 1:
            if (arguments[2] == 2) {
                arguments[2] = -1;
            }
            MusicPlayerResumeBgm(arguments[0], arguments[2], arguments[1]);
            break;

        case 2:
            MusicPlayerSetBgmVolume(arguments[0], arguments[2], arguments[1]);
            break;

        case 3:
            sub_8019460(arguments[0], arguments[2], arguments[1]);
            break;
    }
    return true;
}

// Music: arguments[0] 0-1 call MusicPlayerPlayBgm(arguments[1], arguments[2], -1 or 0xFF), 2-3
// MusicPlayerSetBgmVolume(arguments[1], 0xFF or 0, arguments[2]), 4 calls
// MusicPlayerStopBgm(arguments[2]) (arguments[1] = 0 or 1) or waits while
// MusicPlayerBgmPlaying(arguments[2]) (2).
s8 EventBase::sub_80EAFB4(EventThread* thread, s32* arguments) {
    switch (*arguments++) {
        case 0:
            MusicPlayerPlayBgm(arguments[0], arguments[1], -1);
            break;

        case 1:
            MusicPlayerPlayBgm(arguments[0], arguments[1], 0xFF);
            break;

        case 2:
            MusicPlayerSetBgmVolume(arguments[0], 0xFF, arguments[1]);
            break;

        case 3:
            MusicPlayerSetBgmVolume(arguments[0], 0, arguments[1]);
            break;

        case 4:
            switch (*arguments++) {
                case 0:
                case 1:
                    MusicPlayerStopBgm(arguments[0]);
                    break;

                case 2:
                    if (MusicPlayerBgmPlaying(arguments[0])) {
                        thread->position = thread->commandPosition;
                        return false;
                    }
                    break;
            }
            break;
    }
    return true;
}

s8 EventBase::sub_80EB048(struc_3000FCC* windows, s32* arguments) {
    dword_3000FB8->field_32 = arguments[0];
    return true;
}

s8 EventBase::sub_80EB05C(struc_3000FCC* windows, EventThread* thread, s32* arguments) {
    switch (*arguments++) {
        case 0:
            windows->sub_80E9330(arguments[0]);
            break;

        case 1:
            if (!windows->field_4->entries[arguments[0]].field_42_2) {
                thread->position = thread->commandPosition;
                return false;
            }
            break;
    }
    return true;
}

s8 EventBase::sub_80EB09C(struc_3000FCC* windows, EventThread* thread, s32* arguments) {
    if (arguments[0] <= 4) {
        windows->sub_80E6FB8(arguments[0]);
        windows->sub_80E7118(1 << arguments[0]);
    } else {
        windows->sub_80E6E68();
        windows->sub_80E7118(windows->field_4->field_1B3);
    }
    dword_3000FB8->field_31 = 0;
    return true;
}

s8 EventBase::commandWaitForUserInput(struc_3000FCC* windows, EventThread* thread, s32* arguments) {
    if ((windows->field_4->field_1B4 >> arguments[0]) & 1) {
        thread->position = thread->commandPosition;
        return false;
    }
    return true;
}

s8 EventBase::sub_80EB11C(struc_3000FCC* windows, EventThread* thread, s32* arguments) {
    s32 size = arguments[3];
    s32 flags = arguments[5];
    u8 width = size >> 8;
    u8 height = word_83BA4B4[size & 0xFF];
    u16 packed = ((flags << 2) & 0x800) | (((flags - 0x80) << 1) & 0x300) | ((flags << 1) & 0xC0)
                 | (flags & 0x1F);

    windows->sub_80E5BCC(arguments[0], arguments[1], arguments[2], width, height, arguments[4], packed,
                         arguments[6], arguments[7]);
    return true;
}

s8 EventBase::sub_80EB1A4(struc_3000FCC* windows, EventThread* thread, s32* arguments) {
    windows->sub_80E5BCC(arguments[0], arguments[1], arguments[2], arguments[3] >> 8, arguments[3],
                         arguments[4], arguments[5], arguments[6], arguments[7]);
    return true;
}

s8 EventBase::commandWaitFrames(EventThread* thread, s32* arguments) {
    thread->waitFrames = arguments[0];

    if (thread->waitFrames == 0) {
        return true;
    }

    thread->flags |= 0x10;

    return false;
}

s8 EventBase::commandCall(EventThread* thread, s32* arguments) {
    if (arguments[0] == 1) {
        thread->returnPosition = thread->position;
    }
    thread->position = (u8*)arguments[1];
    return true;
}

//! Possible fake match: the second test of position (found by the permuter) keeps it live past
//! the if/else, which moves it from r0 to r2; jump optimization removes the test afterwards.
s8 EventBase::commandReturn(EventThread* thread) {
    u8* position = thread->returnPosition;

    if (position == NULL) {
        thread->endPosition = thread->position;
    } else {
        thread->position = position;
        thread->returnPosition = NULL;
    }

    if (position != NULL) {
        return true;
    }

    return true;
}

s8 EventBase::commandEnd(EventThread* thread) {
    thread->endPosition = thread->position;
    thread->returnPosition = NULL;
    return true;
}
