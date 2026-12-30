#pragma implementation "event/battle_ai_3.h"

#include "global.h"
#include "common.h"
#include "event/battle_ai_3.h"

extern "C" {
void sub_80F2524(void* process, u8 index, void* script);
void sub_80F8984(void* process, void* data, s32* args, u8 index);
void sub_80F746C(void* object);
void sub_807FB64(void* sprite);
void sub_807F6EC(s32 arg0, s32 arg1);
void sub_807F6D0();
void sub_807F708(u8 arg0, u16 arg1, s32 arg2, u16 arg3, u16 arg4);
void sub_807F754(u8 arg0, u16 arg1, s32 arg2);
u8 sub_8082B00();
void sub_8082C58(void* object, s32* x, s32* y, s32* z, s32 arg4);
void sub_8083E84(s32 arg0, s32 arg1);
void sub_80874B4(struct BattleCharacter* character);
void sub_80DF024(s32 arg0, s32 arg1, s32 arg2, s32 arg3, void* arg4);
u8 sub_80E3CF4();
void sub_807AFD4(s32 arg0, u16 arg1, s32 arg2, s32 arg3, s32 arg4, s32 arg5, s32 arg6);
void sub_8081F34(s32 arg0);
void sub_807BC90(s32 arg0);
void sub_807C1C8(s32 arg0, s32 arg1);
void sub_807C298(struct BattleCharacter* character);
}

// File-local views of data that battle_ai_3.h only declares as raw bytes. They follow the layouts of
// battle_ai_1.h (BattleActor, BattleThread, BattleEventInfo), which can't be included together with
// battle_ai_3.h.
struct BattleObject {
    u8 pad_0[0x10];
    s32 field_10;
    u8 pad_14[0x40];
    void* field_54;
    u8 pad_58[0x26];
    u8 field_7E_0 : 1;
    u8 field_7E_1 : 2;
    u8 field_7E_3 : 5;
    u8 pad_7F[0x51];
    u16 field_D0;
    u16 field_D2;
    u8 field_D4_0 : 7;
    u8 field_D4_7 : 1;
    u8 pad_D5[3];
    s32 field_D8;
    s32 field_DC;
    s32 field_E0;
    u8 pad_E4[0x12];
    s16 field_F6;
    s16 field_F8;
    u8 pad_FA[0x16];
    u8 field_110_0 : 5;
    u8 field_110_5 : 1;
    u8 field_110_6 : 1;
    u8 field_110_7 : 1;
};

struct BattleSprite {
    u8 pad_0[0x11];
    u8 field_11_0 : 6;
    u8 field_11_6 : 1;
    u8 field_11_7 : 1;
};

struct BattleScriptThread : public EventThread {
    u8 pad_A8[0x55];
    u8 battler : 4;
    u8 field_FD_4 : 4;
    u16 order : 3;
    u16 field_FE_3 : 13;
};

struct BattleScriptData {
    struct BattleScriptThread mainThread;
    struct BattleScriptThread threads[22];
    u8 pad_1700[0x9D];
    u8 shakeState : 2;
    u8 shakeCount : 5;
    u8 shakeVertical : 1;
};

struct BattleStateFlags {
    u8 field_0 : 2;
    u8 field_2 : 1;
    u8 field_3 : 3;
    u8 field_6 : 2;
};

struct BattleEncounterMonster {
    u16 id;
    u16 field_2;
};

struct BattleEncounterData {
    u8 field_0;
    u8 formation; // Index into dBattleFormations
    u8 pad_2[6];
    struct BattleEncounterMonster monsters[6];
};

struct BattleFormationEntry {
    s32 x : 10;
    s32 y : 10;
    s32 z : 10;
    u32 field_3_6 : 1;
    u32 field_3_7 : 1;
};

struct BattleStateTarget {
    u8 pad_0[8];
    u16 field_8;
    u16 field_A;
};

struct BattleCharacterSlot {
    u8 data[0xD0];
};

struct BattleMonsters {
    u8 pad_0[0x980];
    struct BattleCharacterSlot slots[1]; // Battle characters 8 and up
};

extern struct BattleFormationEntry dBattleFormations[][6];

#define OBJECT(index) ((struct BattleObject*)dword_3000FD8->field_58[index])
// A macro, like BATTLER in battle_ai_1.cpp
#define CHARACTER(index)                                                                           \
    ((index) <= 7 ? (struct BattleCharacter*)((u8*)dword_3000FD8->field_58[index] + 8)             \
                  : (struct BattleCharacter*)(((struct BattleMonsters*)dword_3000FDC)->slots +     \
                                              (index) - 8))
#define THREAD(thread) ((struct BattleScriptThread*)(thread))
#define STATE_FLAGS ((struct BattleStateFlags*)&dword_3000FD8->field_2BF)

// Starts a script in thread 1 + index
static inline void startScript(struct YBAIProcess* process, u8 index, void* script) {
    s32 arguments[2];

    arguments[0] = 1;
    arguments[1] = (s32)script;
    // Possible fake match: threads[index] swaps the registers of the address calculation
    (((struct BattleScriptData*)process->field_2C)->threads + index)->flags = 0;
    sub_80F8984(process, process->field_2C, arguments, index);
}

// Hides a reaction bubble (BattleBubbles::hide in battle_ai_1.h)
static inline void hideBubble(void* bubbles, u8 index) {
    struct BattleCharacterEntry* entry = &(*(struct BattleCharacterEntry**)bubbles)[index];

    sub_807FB64(entry->field_0);
    entry->field_F = 0;
}

void sub_80F7770(struct BattleCharacterInfo* info) {
    u8 flag;

    sub_80F2524(dword_3000FD8->field_244, info->field_F4, info->field_E8);
    flag = dword_3000FD8->field_2BF;
    flag |= 4;
    dword_3000FD8->field_2BF = flag;
}

void sub_80F77AC(struct BattleCharacterInfo* info) {
    startScript((struct YBAIProcess*)dword_3000FD8->field_244, info->field_F4, info->field_E8);
    STATE_FLAGS->field_2 = 1;
}

s32 sub_80F7804(struct YBAIProcess* process, s32 value) {
    s32 best = -1;
    s16 i;

    for (i = 0; i < 6; i++) {
        struct BattleObject* object = OBJECT(i);

        if (object != NULL && object->field_7E_1 == 2) {
            s32 candidate = object->field_F8 - object->field_F6;

            if (candidate > value) {
                value = candidate;
                best = i;
            }
        }
    }
    return best;
}

s32 sub_80F7868(struct YBAIProcess* process, s32 value) {
    s32 best = -1;
    s16 i;

    for (i = 0; i < 6; i++) {
        struct BattleObject* object = OBJECT(i);

        if (object != NULL && object->field_7E_1 == 2) {
            s32 candidate = object->field_F6;

            if (candidate < value) {
                value = candidate;
                best = i;
            }
        }
    }
    return best;
}

s32 sub_80F78C4(struct YBAIProcess* process, s32 value) {
    s32 best = -1;
    s16 i;

    for (i = 0; i < 6; i++) {
        struct BattleObject* object = OBJECT(i);

        if (object != NULL && object->field_7E_1 == 2) {
            s32 candidate = object->field_F6;

            if (candidate > value) {
                value = candidate;
                best = i;
            }
        }
    }
    return best;
}

void sub_80F7920(void* unused, s16 index, s16* out1, s16* out2, s16* out3) {
    struct BattleCharacter* character = CHARACTER(index);

    *out1 = character->field_10 / 256;
    *out2 = character->field_14 / 256;
    *out3 = character->field_18 / 256;
}

void sub_80F7984(void* unused, s16 index, s32 arg2, s32 arg3, s32 arg4) {
    struct BattleCharacter* character = CHARACTER(index);
    struct BattleCharacterHeader* header = character->field_28;

    header->field_D8 = character->field_10 = (arg2 << 8) + character->field_38;
    header->field_DC = character->field_14 = (arg3 << 8) + character->field_3C;
    header->field_E0 = character->field_18 = (arg4 << 8) + character->field_40;
}

void sub_80F79F0(void* unused, s16 index, s32 arg2, s32 arg3, s32 arg4) {
    struct BattleCharacter* character = CHARACTER(index);
    struct BattleCharacterHeader* header = character->field_28;

    header->field_D8 = character->field_10 = (arg2 << 8);
    header->field_DC = character->field_14 = (arg3 << 8);
    header->field_E0 = character->field_18 = (arg4 << 8);
}

void sub_80F7A50(void* unused, s16 index, s8 flag) {
    struct BattleSprite* sprite = (struct BattleSprite*)CHARACTER(index)->field_8;

    if (index <= 7) {
        OBJECT(index)->field_110_6 = flag;
    }
    if (sprite != NULL) {
        s32 flip = flag; // Possible fake match: reproduces the second sign extension

        sprite->field_11_6 = flip;
    }
}

void sub_80F7ADC(void* unused, s16 index, s8 value) {
    CHARACTER(index)->field_C5 = value;
}

void sub_80F7B1C(void* unused, s16 index, s32* outX, s32* outY, s32* outZ) {
    struct BattleCharacter* character = CHARACTER(index);
    s32 localX;
    s32 localY;
    s32 localZ;

    if (outX == NULL) {
        outX = &localX;
    }
    if (outY == NULL) {
        outY = &localY;
    }
    if (outZ == NULL) {
        outZ = &localZ;
    }
    *outX = character->field_38 / 256;
    *outY = character->field_3C / 256;
    *outZ = character->field_40 / 256;
    sub_8082C58(dword_3000FD8->field_24C, outX, outY, outZ, 0);
}

s8 sub_80F7BB4(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    struct BattleCharacterEntry* entry;
    s16 i;

    for (i = 0, entry = *(struct BattleCharacterEntry**)process->field_28; i <= 3; i++, entry++) {
        if (entry->field_F != 0 && (entry->field_C == arguments[0] || arguments[0] == 0x3F)) {
            thread->position = (u8*)thread->commandPosition;
            return 0;
        }
    }
    return 1;
}

s8 sub_80F7BF4(struct YBAIProcess* process, void* unused, s32* arguments) {
    struct BattleCharacterEntry* entry;
    s16 i;

    for (i = 0, entry = *(struct BattleCharacterEntry**)process->field_28; i <= 3; i++, entry++) {
        if (entry->field_F != 0 && entry->field_C == arguments[0]) {
            hideBubble(process->field_28, i);
            break;
        }
    }
    return 1;
}

s8 sub_80F7C3C(void* unused, void* unused2, s32* arguments) {
    switch (arguments[0]) {
    case 0:
        sub_807F6EC(0, -1);
        break;
    case 1:
        sub_807F6EC(1, -1);
        break;
    case 2:
        sub_807F6D0();
        break;
    }
    return 1;
}

s8 sub_80F7C78(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    if (sub_8116620(dword_3000FD8->field_248) != 0 || sub_80E3CF4() != 0 ||
        (dword_3000FD8->field_2BF & 0x20) != 0 || dword_3000FD8->field_2F0 != NULL) {
        thread->position = (u8*)thread->commandPosition;
        return 0;
    }
    return 1;
}

s8 sub_80F7CD0(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    sub_807F708((u8)arguments[0] & 1 ? 4 : 0, arguments[0] > 1 ? 0x7FFF : 0, arguments[1],
                (u16)arguments[2], (u16)arguments[3]);
    return 1;
}

s8 sub_80F7D0C(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    u8 flag = (u8)arguments[0] & 1;

    sub_807F754(flag ? 4 : 0, arguments[0] > 1 ? 0x7FFF : 0, arguments[1]);
    return 1;
}

s8 sub_80F7D3C(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    if (((struct YBAIData*)process->field_2C)->field_179D & 0x7F) {
        thread->position = (u8*)thread->commandPosition;
        return 0;
    }
    return 1;
}

s8 sub_80F7D64(struct YBAIProcess* process) {
    ((struct BattleScriptData*)process->field_2C)->shakeState = 1;
    return 1;
}

s8 sub_80F7D80(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    struct BattleCharacter* character = CHARACTER(arguments[0]);

    sub_80DF024(arguments[1], character->field_38 / 256 + arguments[2],
                character->field_3C / 256 + arguments[3], character->field_40 / 256 + arguments[4],
                character);
    return 1;
}

s8 sub_80F7DFC(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    struct BattleObject* object = OBJECT(arguments[0]);
    struct BattleEncounterData* encounter;
    struct BattleFormationEntry* position;

    sub_80F746C(object);
    encounter = (struct BattleEncounterData*)dword_3000FD8->field_1C;
    position = &dBattleFormations[encounter->formation][arguments[0]];
    sub_807AFD4(arguments[0], encounter->monsters[arguments[0]].id, position->x, position->y,
                position->z, position->field_3_6, 0);
    sub_8081F34(arguments[0]);
    sub_807BC90(object->field_10);
    return 1;
}

s8 sub_80F7E80() {
    return 1;
}

s8 sub_80F7E84(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    if (sub_8082B00() != 0) {
        thread->position = (u8*)thread->commandPosition;
        return 0;
    }
    return 1;
}

s8 sub_80F7EA4(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    s32 first = *arguments++;
    u16 index = (u16)(first - 6);
    s32 second = *arguments++;

    if (second == 0) {
        dword_3000FD8->field_350[index] = (u8)*arguments;
    }
    return 1;
}

s8 sub_80F7ED0(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    s32 type = *arguments++;

    if (type == 0) {
        ((struct BattleStateTarget*)dword_3000FD8->field_2D8)->field_8 = *arguments;
        ((struct BattleStateTarget*)dword_3000FD8->field_2D8)->field_A = 0;
    }
    return 1;
}

s8 sub_80F7EF8(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    switch (*arguments++) {
    case 0:
        // Possible fake match: indexing field_58 changes the address calculation
        sub_80F746C(*(void**)((u8*)dword_3000FD8 + *arguments * 4 + 0x58));
        break;
    case 1:
        THREAD(thread)->order = *arguments;
        thread->flags |= 0x1000;
        return 0;
    }
    return 1;
}

s8 sub_80F7F54(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    if (*arguments++ == 0) {
        s32 shift = (*arguments++ - 7) * 2;
        s32 value; // Possible fake match

        dword_3000FD8->field_318 =
            (dword_3000FD8->field_318 & ~(3 << shift)) | ((*arguments - 1) << shift);
        value = *arguments - 1;
        STATE_FLAGS->field_6 = value;
    }
    return 1;
}

s8 sub_80F7FA4(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    void* object = dword_3000FD8->field_58[arguments[0]];

    sub_8083E84(*(s32*)((u8*)object + 0x10), arguments[1]);
    return 1;
}

u8 sub_80F7FC8(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    struct BattleObject* dest = OBJECT(*arguments++);
    struct BattleObject* source = OBJECT(*arguments++);

    dest->field_D8 = source->field_D8;
    dest->field_DC = source->field_DC;
    dest->field_E0 = source->field_E0;
    return *arguments;
}

s8 sub_80F8008(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    struct BattleObject* object = OBJECT(arguments[1]);

    switch (*arguments++) {
    case 0:
        object->field_D8 = arguments[1] << 8;
        object->field_DC = arguments[2] << 8;
        object->field_E0 = arguments[3] << 8;
        break;
    case 1:
        object->field_D8 += arguments[1] << 8;
        object->field_DC += arguments[3] << 8;
        object->field_E0 += arguments[2] << 8;
        break;
    }
    return 1;
}

s8 sub_80F8074(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    if (arguments[0] > 7) {
        struct BattleCharacter* character =
            (struct BattleCharacter*)(((struct BattleMonsters*)dword_3000FDC)->slots + arguments[0] - 8);

        if ((character->field_76 & 6) == 6) {
            sub_807C298(character);
        }
    }
    return 1;
}

s8 sub_80F80B4(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    sub_807C1C8(arguments[0], arguments[1]);
    return 1;
}

s8 sub_80F80C4(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    OBJECT(arguments[1])->field_110_5 = arguments[0] == 0;
    return 1;
}

s8 sub_80F80FC(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    struct BattleObject* object = OBJECT(*arguments++);

    object->field_D0 = *arguments++;
    object->field_D4_0 = *arguments++;
    object->field_D2 = *arguments;
    object->field_D4_7 = 1;
    return 1;
}

s8 sub_80F8148(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    struct BattleObject* object = OBJECT(THREAD(thread)->battler);

    object->field_D0 = *arguments++;
    object->field_D4_0 = *arguments++;
    object->field_D2 = *arguments;
    object->field_D4_7 = 1;
    return 1;
}

s8 sub_80F8198(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    void* object;

    if (dword_3000FD8->field_7C == NULL) {
        return 1;
    }
    if (arguments[0] < 0) {
        object = dword_3000FD8->field_7C;
    } else {
        object = dword_3000FD8->field_58[arguments[0]];
    }
    if (*(void**)((u8*)object + 0x54) != NULL) {
        sub_80874B4((struct BattleCharacter*)((u8*)object + 8));
    }
    return 1;
}

s8 sub_80F81D4(struct YBAIProcess* process, struct EventThread* thread, s32* arguments) {
    switch (arguments[0]) {
    case 0: {
        struct BattleCharacter* character =
            (struct BattleCharacter*)((u8*)OBJECT(THREAD(thread)->battler) + 8);

        while (character != NULL && character->field_4C == NULL) {
            character = (struct BattleCharacter*)character->field_0;
        }
        if (character == NULL) {
            return 1;
        }
        thread->flags |= 0x200;
        break;
    }
    case 1:
        if (OBJECT(THREAD(thread)->battler)->field_54 == NULL) {
            return 1;
        }
        thread->position = thread->commandPosition;
        break;
    }
    return 0;
}
