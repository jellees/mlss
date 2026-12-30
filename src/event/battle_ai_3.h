#ifndef BATTLE_AI_3_H
#define BATTLE_AI_3_H

#include "global.h"

#pragma interface

// Battle script (YBAI) helpers in asm/event/battle_ai_3.s (0x080F7770-0x080F8254).
// The functions are plain (unmangled) functions taking the YBAI process, an
// EventThread and the decoded script arguments, like the other battle_ai chunks.
// The first 8 battle characters are the entries of BattleState::field_58, whose
// BattleCharacter is at +8; characters above 7 are 0xD0-byte entries at
// dword_3000FDC + index * 0xD0 + 0x300, which is the BattleCharacter itself.

struct EventThread;
struct YBAIProcess;
struct BattleState;
struct BattleCharacter;
struct BattleCharacterHeader;
struct BattleCharacterEntry;
struct BattleCharacterInfo;

extern struct BattleState* dword_3000FD8;
extern u8* dword_3000FDC; // Monster characters at +0x300, stride 0xD0

struct BattleCharacterHeader {
    struct BattleCharacterEntry* field_0; // Array of 0x10-byte entries
    u8 pad_4[0xD4];
    s32 field_D8;
    s32 field_DC;
    s32 field_E0;
};

struct BattleCharacterEntry {
    void* field_0; // Sprite
    u8 pad_4[0x8];
    u8 field_C;
    u8 pad_D[2];
    u8 field_F;
};

struct BattleCharacter {
    void* field_0;
    u8 pad_4[4];
    void* field_8;
    u8 pad_C[4];
    s32 field_10;
    s32 field_14;
    s32 field_18;
    u8 pad_1C[0xC];
    struct BattleCharacterHeader* field_28;
    u8 pad_2C[0xC];
    s32 field_38;
    s32 field_3C;
    s32 field_40;
    u8 pad_44[8];
    void* field_4C;
    u8 pad_50[0x26];
    u8 field_76;
    u8 pad_77[2];
    u8 field_79;
    u16 field_7A;
    u16 field_7C;
    u8 field_7E;
    u8 pad_7F[5];
    s32 field_84;
    s32 field_88;
    s32 field_8C;
    u8 pad_90[0x10];
    u16 field_A0;
    u8 pad_A2[0x23];
    u8 field_C5;
    u8 pad_C6[2];
    u16 field_C8;
    u16 field_CA;
    u8 field_CC;
    u8 pad_CD[0xB];
    s32 field_D8;
    s32 field_DC;
    s32 field_E0;
    u8 pad_E4[0xA];
    s16 field_EE;
    s16 field_F0;
    u8 pad_F2[0xE];
    u8 field_108;
};

struct BattleState {
    u8 pad_0[0x1C];
    void* field_1C;
    u8 pad_20[0x38];
    void* field_58[8]; // Battle objects; BattleCharacter at +8
    u8 pad_78[4];
    void* field_7C;
    u8 pad_80[0x1C4];
    void* field_244; // YBAI process
    void* field_248;
    void* field_24C; // Map
    u8 pad_250[0x18];
    u8 pad_268[0x57];
    u8 field_2BF;
    u8 pad_2C0[0x18];
    void* field_2D8;
    u8 pad_2DC[0x14];
    void* field_2F0;
    u8 pad_2F4[0x24];
    u32 field_318;
    u8 pad_31C[0x34];
    u8 field_350[0x10];
};

struct YBAIProcess {
    u8 pad_0[0x28];
    void* field_28; // sub_80F1EE8 object
    void* field_2C; // YBAI data, 0x17A0 bytes
    u32 field_30;
};

struct YBAIData {
    u8 pad_0[0x179D];
    u8 field_179D;
};

struct BattleCharacterInfo {
    u8 pad_0[0xE8];
    u8* field_E8; // Script
    u8 pad_EC[8];
    u8 field_F4; // YBAI sub-thread index
};

#ifdef __cplusplus
extern "C" {
#endif
void sub_80F7770(struct BattleCharacterInfo* info);
void sub_80F77AC(struct BattleCharacterInfo* info);
s32 sub_80F7804(struct YBAIProcess* process, s32 value);
s32 sub_80F7868(struct YBAIProcess* process, s32 value);
s32 sub_80F78C4(struct YBAIProcess* process, s32 value);
void sub_80F7920(void* unused, s16 index, s16* out1, s16* out2, s16* out3);
void sub_80F7984(void* unused, s16 index, s32 arg2, s32 arg3, s32 arg4);
void sub_80F79F0(void* unused, s16 index, s32 arg2, s32 arg3, s32 arg4);
void sub_80F7A50(void* unused, s16 index, s8 flag);
void sub_80F7ADC(void* unused, s16 index, s8 value);
void sub_80F7B1C(void* unused, s16 index, s32* outX, s32* outY, s32* outZ);
s8 sub_80F7BB4(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F7BF4(struct YBAIProcess* process, void* unused, s32* arguments);
s8 sub_80F7C3C(void* unused, void* unused2, s32* arguments);
s8 sub_80F7C78(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F7CD0(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F7D0C(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F7D3C(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F7D64(struct YBAIProcess* process);
s8 sub_80F7D80(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F7DFC(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F7E80();
s8 sub_80F7E84(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F7EA4(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F7ED0(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F7EF8(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F7F54(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F7FA4(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
u8 sub_80F7FC8(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F8008(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F8074(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F80B4(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F80C4(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F80FC(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F8148(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F8198(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
s8 sub_80F81D4(struct YBAIProcess* process, struct EventThread* thread, s32* arguments);
#ifdef __cplusplus
}
#endif

#endif
