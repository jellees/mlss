#ifndef BATTLE_AI_1_H
#define BATTLE_AI_1_H

#include "process.h"
#include "heap.h"
#include "sprite.h"
#include "event/event.h"
#include "event/message_window.h"
#include "event/text080E9D50.h"

struct Sprite;

// The battle script engine (0x080F1EE8-0x080F8F77). battle_ai_1.cpp has 0x080F1EE8-0x080F52B3 and
// battle_ai_2.cpp 0x080F52B4-0x080F776F. battle_ai_4.cpp has 0x080F8254-0x080F8F77 and
// the vtable of YBAI. Some callers of the methods are still assembly, so the methods are bound to the names
// used there.
#pragma interface

#define BATTLE_ACTOR_COUNT  8
#define BATTLE_THREAD_COUNT 6
#define BATTLE_BATTLER_THREAD_COUNT 16

struct BattleActor;
struct BattleStateHandler; // Defined by the files that use its fields
struct DecompressJob;
class YBAI;

// Position and more, copied as a whole by YBAI::sub_80F4DE4.
struct BattlePosition {
    s32 field_0;
    s32 x; // 24.8
    s32 y;
    s32 z;
    s32 field_10;
    s32 field_14;
    s32 field_18;
};

// Something with a sprite in battle (0xD0 bytes): part of a BattleActor, or an entry of struc_3000FDC.
struct Battler {
    u8 pad_0[4];
    s16 field_4;
    u8 pad_6[2];
    struct Sprite* sprite;
    struct BattlePosition position;
    struct BattleActor* actor;
    struct Battler* field_2C;
    struct Battler* field_30; // Paused together with the battler (YBAI::sub_80F5B5C)
    u8 pad_34[0x4];
    s32 field_38; // Position that sub_80F7B1C converts to the screen
    s32 field_3C;
    s32 field_40;
    u8 pad_44[0x8];
    u32 field_4C;
    u8 pad_50[0x4];
    s32 field_54;
    s32 field_58;
    u8 pad_5C[0xC];
    void (*field_68)(struct Battler*); // Called with the battler by sub_80FCC78
    s32 field_6C;
    u16 field_70; // Sprite id and animation saved by sub_80F68C4, restored by sub_80F695C
    u16 field_72;
    s8 field_74;
    u8 field_75;
    u8 field_76_0 : 1; // Saved horizontal flip
    u8 field_76_1 : 2; // 1: brother, 2: enemy (inferred from the random targets of script command 113)
    u8 field_76_3 : 3;
    u8 field_76_6 : 1;
    u8 field_76_7 : 1;
    union __attribute__((packed)) {
        struct __attribute__((packed)) {
            u8 field_77_0 : 7;
            u8 field_77_7 : 1;
        } field_77_bitfields;
        struct __attribute__((packed)) {
            u8 field_77_0 : 3;
            u8 field_77_3 : 1;
            u8 field_77_4 : 3;
            u8 field_77_7 : 1;
        } field_77_bits;
        u8 field_77_byte;
    };
    u8 field_78_0 : 1;
    u8 field_78_1 : 1;
    u8 field_78_2 : 1;
    u8 field_78_3 : 1;
    u8 paused : 1;
    u8 field_78_5 : 3;
    u8 field_79_0 : 1;
    u8 field_79_1 : 3;
    u8 field_79_4 : 1; // sub_80FE4A4 waits until it is clear; cleared by sub_810D1A4
    u8 field_79_5 : 1; // The movement target is absolute
    u8 field_79_6 : 2;
    u16 field_7A; // Movement duration (sub_80F76B8)
    u16 field_7C; // Movement speed (sub_80F6AC0)
    u8 field_7E;
    u8 pad_7F;
    u32 field_80;   // Not 0 while moving (sub_80F8B34)
    s32 field_84;   // Movement target (sub_80F76FC)
    s32 field_88;
    s32 field_8C;
    u16 field_90; // Default movement speed
    s16 field_92; // Set with field_94 by YBAI::sub_80F3FE8
    s32 field_94;
    s32 field_98;
    s32 field_9C; // field_9C-field_A4: properties 18-20 (YBAI::sub_80F6B44)
    s32 field_A0;
    s32 field_A4;
    u32 field_A8;
    s16 field_AC; // Animation time (sub_810971C)
    u16 field_AE; // Cleared by sub_80FCC78
    u16 field_B0;
    s16 field_B2;
    void* field_B4;
    u16 field_B8;
    u16 field_BA;
    s16 field_BC;
    s16 field_BE;
    s16 field_C0;
    u8 pad_C2;
    s8 field_C3; // field_C3-height: copied from BattleActorStats::field_4-field_6
    s8 field_C4;
    s8 height; // Reaction bubbles are shown this far above the battler
    u8 pad_C6[0xA];
};

struct BattleActorStats {
    u16 field_0; // Sprite bank
    u16 field_2;
    s8 field_4; // field_4-field_6: added to the actor's start position (YBAI::sub_80F5048)
    s8 field_5;
    s8 field_6;
    u8 pad_7[0x4];
    s8 field_B; // Position of the sprites of sub_810787C
    s8 field_C;
};

// Enemy data (0x08500A98). The battle keeps copies in struc_3000FDC::enemies.
struct BattleEnemy {
    void** field_0; // Text table pointer, indexed by language (sub_80FF410)
    u8 field_4;
    u8 pad_5;
    u16 field_6;
    struct BattleActorStats* field_8;
    u8 pad_C[0xE];
    u16 field_1A;
    u8 field_1C;
    u8 pad_1D[0x7];
    u16 field_24; // Added to struc_3000FD8::field_16 and field_18 by sub_80F746C
    u16 field_26;
    u8 pad_28[0x4];
};

// A brother or monster of the battle.
struct BattleActor {
    void* field_0; // Next actor (struc_3000FD8::currentActor chain)
    void* field_4;
    struct Battler battler;
    s32 homeX; // homeX-homeZ: set to the movement target by sub_80F7644
    s32 homeY;
    s32 homeZ;
    struct BattleActorStats* stats;
    u32 field_E8;
    s16 field_EC; // Enemy id. Negative: ~field_EC is the brother; YBAI::sub_80F4EE8 returns 5 - field_EC
    u8 pad_EE[0x2];
    struct BattleEnemy* enemy;
    u8 field_F4; // Index in struc_3000FD8::actors (inferred from sub_80F6E38)
    s8 field_F5;
    s16 hp;
    s16 maxHp;
    s16 field_FA; // hp as shown on the battle panel (sub_810B99C)
    s16 field_FC;
    s16 field_FE;
    s16 field_100; // field_FC as shown on the battle panel
    s16 field_102;
    s16 field_104;
    s16 field_106;
    s16 field_108;
    u16 field_10A;
    u16 field_10C;
    u16 field_10E;
    union __attribute__((packed)) {
        u8 field_110;
        struct __attribute__((packed)) {
            u8 field_110_0 : 5;
            u8 field_110_5 : 1;
            u8 field_110_6 : 1; // Sprite is flipped
            u8 field_110_7 : 1;
        } field_110_bits;
    };
    u8 field_111_0 : 1;
    u8 field_111_1 : 1; // Commands that defeat the actor wait until it is clear
    u8 field_111_2 : 6;
    u8 pad_112;
    u8 field_113;
    u8 pad_114[4];
    struct Sprite* field_118; // Its OAM nodes come after those of the status effects (sub_81074EC)
    u16 field_11C;
    u16 status; // Two bits per status effect (YBAI::sub_80F5478)
    union {
        u32 field_120;
        u16 field_120_half;
        struct {
            u32 field_120_0 : 3;
            u32 field_120_3 : 3;
            u32 field_120_6 : 3;
            u32 field_120_9 : 3;
            u32 field_120_12 : 3;
            u32 field_120_15 : 3;
            u32 field_120_18 : 3;
            u32 field_120_21 : 1;
            u32 field_120_22 : 1;
            u32 field_120_23 : 1;
            u32 field_120_24 : 8;
        } field_120_3bit;
        struct __attribute__((packed)) {
            u8 pad_120;
            u8 field_121_0 : 1;
            u8 field_121_1_3 : 3;
            u8 field_121_4 : 3; // Decremented by sub_80FD09C
            u8 field_121_7 : 1;
            u8 field_122_0_1 : 2;
            u8 field_122_2_4 : 3;
            u8 field_122_5 : 1; // Cleared by sub_80FD09C
            u8 field_122_6 : 1;
            u8 field_122_7 : 1;
            u8 pad_123;
        } field_120_bits;
        struct {
            u8 field_120_byte;
            u8 field_121;
            u8 field_122;
            u8 field_123;
        } field_120_bytes;
        struct {
            u8 field_120_byte;
            u8 field_121;
            u8 field_122_0_1 : 2;
            u8 field_122_2_4 : 3;
            u8 field_122_5 : 1;
            u8 field_122_6 : 1;
            u8 field_122_7 : 1;
            u8 field_123;
        } field_120_flags;
        struct __attribute__((packed)) {
            u8 field_120_byte;
            u8 field_121;
            u8 field_122_0_6 : 7;
            u16 field_122_7_8 : 2;
            u8 field_123_1_7 : 7;
        } field_120_cross;
    };
    u16 field_124;
    u16 field_126;
    s8 field_128;
    s8 field_129; // Shown bit of status, minus 2 (sub_810787C)
    u8 field_12A;
    u8 field_12B;
    u8 field_12C; // 0x19: the number of Beans held raises field_108 (sub_80F7068)
    u8 field_12D;
};

// The entry of the encounter table at 0x0850300C (0x20 bytes) of the battle.
struct BattleEncounter {
    u8 field_0;
    u8 formation; // Index into dBattleFormations
};

struct BattleFormationPosition {
    s32 x : 10;
    s32 y : 10;
    s32 z : 10;
};

struct struc_3000FD8_2D8 {
    u16 field_0;
    u8 field_2;
    s8 field_3;
    u8 field_4;
    u8 field_5_0 : 2; // Set by YBAI::sub_80F83A0
    u8 field_5_2 : 2;
    u8 field_5_4 : 1;
    u8 field_5_5 : 3;
    u16 field_6;
    u16 field_8;
    u16 field_A;
};

struct struc_3000FD8_310 {
    void* field_0;
    void (*field_4)(struct struc_3000FD8_310*);
    u8 pad_8[4];
    void* field_C;
    s16 field_10; // Index in struc_3000FD8::field_2FC
    s16 field_12;
    s16 field_14;
    s16 field_16;
    s16 field_18;
};

// Process node that shows one sprite (made by sub_807FFD8).
struct BattleSpriteHandler {
    void* field_0;
    void (*field_4)(struct BattleSpriteHandler*);
    struct Sprite* sprite;
    void* field_C;
    s16 field_10;
    s16 field_12;
    s16 field_14;
    s16 field_16;
    s16 field_18;
};

// Linked list node built by sub_807FABC and walked by sub_80FFB70 (28 bytes).
struct BattleItemEntry {
    struct BattleItemEntry* field_0; // Next entry
    s32 field_4;
    s32 field_8;
    s32 field_C;
    u8 pad_10[0xB];
    u8 field_1B_0 : 6;
    u8 field_1B_6 : 1;
    u8 field_1B_7 : 1;
};

// Returned by sub_807FA50 and stored in struc_3000FD8::field_364.
struct BattleItemState {
    u8 pad_0[0x4];
    struct Sprite* field_4;
    struct BattleItemEntry* field_8; // Head of the BattleItemEntry list
};

// Main battle state ("yBtl", 0x3A8 bytes, allocated at 0x080FC438). Only the parts used by the battle
// scripts are known.
struct struc_3000FD8 {
    void* field_0;
    u8 field_4;
    u8 field_5; // Tested by sub_80FCC78
    u8 pad_6[0x1];
    u8 field_7_0 : 5; // Next OAM affine matrix for the battle numbers, counted down
    u8 field_7_5 : 3;
    u8 field_8;
    u8 field_9;
    u8 field_A_0 : 2; // Set by sub_80FCB9C
    u8 field_A_2 : 6;
    u8 field_B_0 : 1; // field_B_0 and field_B_1: waited for by YBAI::sub_80F87C0
    u8 field_B_1 : 1;
    u8 field_B_2 : 1;
    u8 field_B_3 : 1;
    u8 field_B_4 : 1;
    u8 field_B_5 : 1;
    u8 field_B_6 : 1;
    u8 field_B_7 : 1;
    u8 field_C_0 : 7;
    u8 field_C_7 : 1;
    u8 pad_D[0x3];
    u8 field_10;
    u8 pad_11[0x5];
    u16 field_16; // Totals of BattleEnemy::field_24 and field_26 of the defeated enemies
    u16 field_18;
    u8 pad_1A[0x2];
    struct BattleEncounter* encounter;
    void* field_20;     // Its address is passed to field_24
    void (*field_24)(); // Current state
    u8 pad_28[0x8];
    u16 field_30;
    u8 pad_32[0xE];
    u32 field_40; // YBAI::sub_80F87C0 waits until it is 0
    void* field_44;
    void* field_48;
    void* field_4C;
    u8 pad_50[0x8];
    struct BattleActor* actors[BATTLE_ACTOR_COUNT];
    void* field_78;
    struct BattleActor* currentActor;
    struct BattleActor* brothers[2];
    u8 pad_88[0x48];
    u8 field_D0;
    u8 pad_D1[0xE7];
    void* field_1B8;
    void* field_1BC;
    u8 pad_1C0[0x30];
    void* field_1F0;
    u8 pad_1F4[0x50];
    class YBAI* script;
    void* field_248; // Palette fade (sub_81151E4)
    void* map; // Its scroll offset is set by sub_8082D24 and changed by sub_8082D00
    void* field_250; // Passed to sub_80844C4 by sub_80FCB9C
    u8 pad_254[0x8];
    void* field_25C;
    u8 pad_260[0x18];
    struct Battler* field_278;
    struct BattleStateHandler* field_27C[2]; // One per brother
    struct BattleSpriteHandler* field_284[2]; // Status animations of the brothers (sub_810C0C8)
    struct BattleStateHandler* field_28C;
    struct BattleStateHandler* field_290; // Passed to sub_810CE88
    u8 pad_294[0x8];
    struct struc_15 field_29C; // Text printer of the message window (sub_810AA24)
    u32 field_2B0;
    u16 field_2B4;
    u16 encounterIndex;
    u8 field_2B8;
    u8 field_2B9;
    u8 field_2BA;
    u8 field_2BB;
    u8 field_2BC;
    u8 field_2BD; // Bit 7 set by sub_80FFB70; low 7 bits the brother type it serves
    u8 field_2BE_0 : 1;
    u8 field_2BE_1 : 1;
    u8 field_2BE_2 : 1;
    u8 field_2BE_3_5 : 3;
    u8 field_2BE_6 : 1;
    u8 field_2BE_7 : 1;
    u8 field_2BF_0 : 1;
    u8 field_2BF_1 : 1;
    u8 field_2BF_2 : 1;
    u8 field_2BF_3 : 1;
    u8 field_2BF_4 : 1;
    u8 field_2BF_5 : 1;
    u8 field_2BF_6 : 2;
    union __attribute__((packed)) {
        u8 field_2C0;
        struct __attribute__((packed)) {
            u8 field_2C0_0 : 2;
            u8 field_2C0_2 : 1;
            u8 field_2C0_3 : 1;
            u8 field_2C0_4 : 1;
            u8 field_2C0_5 : 1;
            u8 field_2C0_6 : 1;
            u8 field_2C0_7 : 1;
        } field_2C0_bits;
    };
    u8 field_2C1_0 : 1;
    u8 field_2C1_1 : 1;
    u8 field_2C1_2 : 1;
    u8 field_2C1_3 : 1;
    u8 field_2C1_4 : 4;
    s8 field_2C2[3]; // First visible entry of each battle menu (sub_810B318)
    s8 field_2C5[3]; // Row of the cursor in each battle menu
    u8 pad_2C8[0xE];
    s16 field_2D6;
    struct struc_3000FD8_2D8* field_2D8;
    struct Item* field_2DC; // dItems entry of the selected item (sub_80FF410)
    struct DecompressJob* field_2E0[3]; // Sprite tiles loaded by YBAI::sub_80F5C90
    u32 field_2EC_0 : 10;               // Their sprite ids
    u32 field_2EC_10 : 10;
    u32 field_2EC_20 : 10;
    u32 field_2EC_30 : 2;
    void* field_2F0;
    u32 field_2F4; // Event bits being waited for (sub_80F7538)
    u8 field_2F8;  // Set when one of them was set
    u8 field_2F9;
    u8 pad_2FA[0x2];
    struct Battler* field_2FC[4]; // Sprites of a menu's items (sub_81092B8)
    struct Battler* field_30C[1]; // More of them; count unknown
    struct struc_3000FD8_310* field_310;
    s16 field_314;
    s16 field_316;
    u32 field_318;
    u8 field_31C[4];
    u8 field_320[3];
    u8 field_323[9];
    u8 items[0x12]; // Indices in dItems of the items held, sorted
    u8 field_33E;   // Count of field_31C
    u8 field_33F;   // Count of field_320
    u8 field_340;   // Count of field_323
    u8 itemCount;
    u8 field_342; // field_342-field_346: menu selections? 0x80 is set when there is none
    u8 field_343;
    u8 field_344;
    u8 field_345;
    u8 field_346;
    u8 field_347;
    u8 field_348;
    u8 field_349; // Selected item id (sub_80FF410)
    u8 field_34A[0x6]; // Set by sub_80FCB9C
    u8 field_350;
    u8 field_351;
    s8 field_352;
    u8 pad_353;
    s16 scrollStartX; // scrollStartX-scrollDistance: map scrolling (YBAI::sub_80F2844)
    s16 scrollStartY;
    s16 scrollX;
    s16 scrollY;
    u16 scrollSpeed;    // Pixels per frame * 16
    s16 scrollDistance; // Pixels * 16
    u8 pad_360[0x4];
    struct BattleItemState* field_364; // Set by sub_80FFD20
    struct Sprite* field_368;
    void* field_36C;
    void* field_370;
    void* field_374;
    void* field_378;
    void* field_37C;
    void* field_380;
    void* field_384;
    void* field_388;
    void* field_38C;
    void* field_390;
    void* field_394;
    void* field_398[3];
    u8 field_3A4;
    u8 field_3A5;
    u8 field_3A6; // Used entries of struc_3000FDC::field_8E3E
};

// Buffers of the battle.
struct struc_3000FDC {
    u8 pad_0[0x980];
    struct Battler battlers[1]; // Count unknown. Battler indices 8 and up
    u8 pad_A50[0x2990];
    struct BattleEnemy enemies[1]; // Count unknown. Copies for the actors, by actor index
    u8 pad_340C[0x6E4];
    u8 field_3AF0[0x1380]; // Its first 0x400 bytes are the palettes
    u8 field_4E70[0x3FA0];
    u16 field_8E10;
    u16 field_8E12;
    u16 field_8E14;
    u16 field_8E16;
    u16 field_8E18;
    u16 field_8E1A;
    u16 field_8E1C;
    u16 field_8E1E;
    u16 field_8E20;
    u16 field_8E22;
    u16 field_8E24;
    u16 field_8E26;
    u16 field_8E28;
    u16 field_8E2A;
    u16 field_8E2C;
    u16 field_8E2E;
    u16 field_8E30;
    u16 field_8E32;
    u8 field_8E34[0xA];
    u16 field_8E3E[4];     // Defeated enemies: ids and counts
    u8 field_8E46[4];
    u8 field_8E4A[4];
    u16 field_8E4E[4];
    u8 pad_8E56[2];
    void* field_8E58; // Saved next function of the battle process (sub_80FD09C); or saved state handler
};

// A script of the battle (0x100 bytes): the thread, its flags and what is saved of a running script
// while another one interrupts it (YBAI::sub_80F2524).
struct BattleThread : public EventThread {
    u32 scriptFlags;
    u8* savedReturnPosition;
    u8* savedCommandPosition;
    s32 savedCounters[0x10];
    s32 savedCompareValue;
    s32 savedWaitFrames;
    u8 savedCounterDepth;
    u8 battler : 4;       // Copied to the engine registers 31 and 35
    u8 waitedBattler : 4; // sub_80F8C8C waits for this battler's animation
    u8 order : 3;         // sub_80F8B84
    u8 field_FE_3 : 5;
    u8 pad_FF;
};

// Script state of the battle ("MAII", 0x17A0 bytes), the battle's counterpart of MapEventInfo.
struct BattleEventInfo {
    // [0] is the main script, [1]-[6] are started by sub_80F2524 and [7]-[22] by YBAI::sub_80F36F0, one
    // per battler
    struct BattleThread threads[1 + BATTLE_THREAD_COUNT + BATTLE_BATTLER_THREAD_COUNT];
    // Script registers 16-52 (see CommonEvent::getRegister). [31], [35] = BattleThread::battler of the
    // running script, [34] = event bits (sub_80F8C60), [36] is passed to struc_3000FCC::sub_80E5AA0
    u32 engineRegisters[ENGINE_REGISTER_COUNT];
    u32 engineFlags;
    u32 field_1798; // Bits of engineRegisters[34] that are cleared at the end of the frame
    u8 threadIndex; // Index in threads of the running script
    u8 shakeState : 2; // Screen shake (YBAI::sub_80F2984). 1: ends at the next change of direction
    u8 shakeCount : 5; // Changes of direction left (0: no limit)
    u8 shakeVertical : 1;
    s16 shakeOffset : 5; // Pixels per frame
    u16 shakeTimer : 5;  // Frames until the next change of direction
    u16 shakePeriod : 5;
    u16 field_179E_15 : 1;
};

extern struct struc_3000FD8* dword_3000FD8;
extern struct struc_3000FDC* dword_3000FDC;
extern struct BattleEnemy stru_8500A98[];
extern struct BattleFormationPosition dBattleFormations[][6]; // Per BattleEncounter::formation
extern u16 word_84FB4FC[]; // Palette file in dword_89F2CE0; the entry after it is used on the Game Boy Player
extern u32 dword_89F2CE0[]; // Archive of palettes: offsets from its start

void sub_807BC90(struct Sprite* sprite) asm("sub_807BC90");              // Shows a battle sprite
void sub_807FB64(struct Sprite* sprite) asm("sub_807FB64");              // Hides a battle sprite
void sub_807FB78(struct Sprite* sprite, int id) asm("sub_807FB78");      // Changes a sprite's id
void sub_807FE7C(struct Battler* battler) asm("sub_807FE7C");
void sub_8082A6C(int id) asm("sub_8082A6C");
void sub_8082AAC(int id) asm("sub_8082AAC");
void sub_8082D00(void* map, s16 x, s16 y) asm("sub_8082D00");
void sub_8082D24(void* map, int x, int y) asm("sub_8082D24");
void sub_8082E1C(struct Battler* battler, int animation, int id, void* callback) asm("sub_8082E1C");
void sub_80835E0(struct Battler* battler) asm("sub_80835E0");
void sub_80DF024(int arg0, int arg1, int arg2, int arg3, void* arg4) asm("sub_80DF024");

void sub_80F7644(s16 index, u8 setHome) asm("sub_80F7644");
void sub_80F76FC(s16 index, int x, int y, int z, u8 absolute) asm("sub_80F76FC");

// The battle's reaction bubbles, like struc_3000FC8 but with the sprite functions of the battle. The
// out-of-line copies of the inline methods are at 0x080F8ED4-0x080F8F77.
struct BattleBubbles {
    struct struc_3000FC8Entry* entries;

    BattleBubbles() asm("sub_80F1EE8");

    ~BattleBubbles() {
        heap_free(entries);
    }

    u8 show(u8 id, u8 animation, u8 follow, s16 x, s16 y, u8 duration) asm("sub_80F1F7C");

    void hide(u8 index) {
        struct struc_3000FC8Entry* entry = &entries[index];

        sub_807FB64(entry->sprite);
        entry->field_F = 0;
    }

    u8 updateDuration(u8 index) {
        struct struc_3000FC8Entry* entry = &entries[index];

        if (entry->field_F == 0) {
            return 0;
        }
        if (entry->field_D != 0 && --entry->field_D == 0) {
            hide(index);
            return 0;
        }
        return 1;
    }

    void updatePosition(u8 index) {
        struct struc_3000FC8Entry* entry = &entries[index];
        Sprite* sprite = entry->sprite;

        sprite->xPosition = entry->field_4 + entry->field_8;
        sprite->yPosition = entry->field_6 + entry->field_A;
        sprite->field_E = 0x7FFF - sprite->yPosition;
    }
};

// "yBAI": runs the scripts of the battle and owns its text windows. The command handlers are the
// counterparts of FieldEventScript's and Tmev's.
class YBAI : public Process, public EventBase {
  public:
    struct struc_3000FCC* windowSets[2]; // Made by sub_80F8D6C
    struct BattleBubbles* bubbles;
    struct BattleEventInfo* info;
    struct struc_3000FCC* windows; // The one of windowSets in use (sub_80F8CC0)

    YBAI(u8 priority, char* label) asm("init_ybai_process_80F2070");
    ~YBAI();
    virtual void update();
    void sub_80F2524(u8 index, u8* position) asm("sub_80F2524");
    void sub_80F2618() asm("sub_80F2618");
    void sub_80F27B4(BattleThread* script, u8 index) asm("sub_80F27B4");
    void sub_80F2844(BattleThread* script) asm("sub_80F2844");
    void sub_80F2984() asm("sub_80F2984");
    bool sub_80F2AD8(BattleThread* script) asm("sub_80F2AD8");
    s8 executeNextCommand(BattleThread* script, s32* arguments) asm("btl_script_execute_next_command");

    s8 sub_80F36F0(BattleThread* script, s32* arguments, u8 index) asm("sub_80F36F0");
    s8 sub_80F3808(BattleThread* script, s32* arguments) asm("sub_80F3808");
    s8 sub_80F3884(BattleThread* script, s32* arguments) asm("sub_80F3884");
    s8 sub_80F39C8(BattleThread* script, s32* arguments) asm("sub_80F39C8");
    s8 sub_80F3BEC(BattleThread* script, s32* arguments) asm("sub_80F3BEC");
    s8 sub_80F3D18(BattleThread* script, s32* arguments) asm("sub_80F3D18");
    s8 sub_80F3ECC(BattleThread* script, s32* arguments) asm("sub_80F3ECC");
    s8 sub_80F3F58(BattleThread* script, s32* arguments) asm("sub_80F3F58");
    s8 sub_80F3FE8(BattleThread* script, s32* arguments) asm("sub_80F3FE8");
    s8 sub_80F40CC(BattleThread* script, s32* arguments) asm("sub_80F40CC");
    s8 sub_80F4180(BattleThread* script, s32* arguments) asm("sub_80F4180");
    u8 sub_80F423C(BattleThread* script, s32* arguments) asm("sub_80F423C");
    s8 sub_80F4360(BattleThread* script, s32* arguments) asm("sub_80F4360");
    u8 sub_80F4468(BattleThread* script, s32* arguments) asm("sub_80F4468");
    s8 sub_80F4530(BattleThread* script, s32* arguments) asm("sub_80F4530");
    u8 sub_80F4608(BattleThread* script, s32* arguments) asm("sub_80F4608");
    s8 sub_80F4750(BattleThread* script, s32* arguments) asm("sub_80F4750");
    u8 sub_80F4844(BattleThread* script, s32* arguments) asm("sub_80F4844");
    s8 sub_80F492C(BattleThread* script, s32* arguments) asm("sub_80F492C");
    s8 sub_80F49D4(BattleThread* script, s32* arguments) asm("sub_80F49D4");
    s8 sub_80F4B64(BattleThread* script, s32* arguments) asm("sub_80F4B64");
    s8 sub_80F4CE8(BattleThread* script, s32* arguments) asm("sub_80F4CE8");
    s8 sub_80F4DE4(BattleThread* script, s32* arguments, u32* engineRegisters) asm("sub_80F4DE4");
    s8 sub_80F4EE8(BattleThread* script, s32* arguments, u32* engineRegisters) asm("sub_80F4EE8");
    s8 sub_80F5048(BattleThread* script, s32* arguments, u32* engineRegisters) asm("sub_80F5048");

    // battle_ai_2.cpp
    s8 sub_80F52B4(BattleThread* script, s32* arguments) asm("sub_80F52B4");
    s8 sub_80F53E0(BattleThread* script, s32* arguments) asm("sub_80F53E0");
    s8 sub_80F5478(BattleThread* script, s32* arguments) asm("sub_80F5478");
    s8 script_cmd_use_ability(BattleThread* script, s32* arguments) asm("script_cmd_use_ability");
    s8 sub_80F571C(BattleThread* script, s32* arguments) asm("sub_80F571C");
    s8 sub_80F5924(BattleThread* script, s32* arguments) asm("sub_80F5924");
    s8 sub_80F5A9C(BattleThread* script, s32* arguments) asm("sub_80F5A9C");
    s8 sub_80F5B5C(BattleThread* script, s32* arguments) asm("sub_80F5B5C");
    s8 sub_80F5C00(BattleThread* script, s32* arguments) asm("sub_80F5C00");
    s8 sub_80F5C90(BattleThread* script, s32* arguments) asm("sub_80F5C90");
    s8 script_cmd_load_sprite(BattleThread* script, s32* arguments) asm("script_cmd_load_sprite");
    s8 sub_80F5F2C(BattleThread* script, s32* arguments) asm("sub_80F5F2C");
    s8 sub_80F5FF8(BattleThread* script, s32* arguments) asm("sub_80F5FF8");
    s8 sub_80F60C4(BattleThread* script, s32* arguments) asm("sub_80F60C4");
    s8 sub_80F6250(BattleThread* script, s32* arguments) asm("sub_80F6250");
    s8 sub_80F62EC(BattleThread* script, s32* arguments) asm("sub_80F62EC");
    s8 sub_80F63BC(BattleThread* script, s32* arguments) asm("sub_80F63BC");
    s8 sub_80F64AC(struc_3000FCC* windows, BattleThread* script, s32* arguments) asm("sub_80F64AC");
    s8 sub_80F67EC(BattleThread* script, s32* arguments) asm("sub_80F67EC");
    void sub_80F68C4(s16 index) asm("sub_80F68C4");
    void sub_80F695C(s16 index) asm("sub_80F695C");
    void sub_80F6A0C(s16 index, s16 frame) asm("sub_80F6A0C");
    void sub_80F6AC0(s16 index, int value, u8 isSpeed) asm("sub_80F6AC0");
    s32 sub_80F6B44(s16 index, int property) asm("sub_80F6B44");
    s32 sub_80F6E38() asm("sub_80F6E38");
    s32 sub_80F6EF8() asm("sub_80F6EF8");

    // Defined after battle_ai_2.cpp's part
    void sub_80F7920(s16 index, s16* x, s16* y, s16* z) asm("sub_80F7920");
    void sub_80F7984(s16 index, int x, int y, int z) asm("sub_80F7984");
    void sub_80F79F0(s16 index, int x, int y, int z) asm("sub_80F79F0");
    void sub_80F7A50(s16 index, s8 hFlip) asm("sub_80F7A50");
    void sub_80F7ADC(s16 index, s8 height) asm("sub_80F7ADC");
    void sub_80F7B1C(s16 index, int* x, int* y, int* z) asm("sub_80F7B1C");
    s8 sub_80F7BB4(BattleThread* script, s32* arguments) asm("sub_80F7BB4");
    s8 sub_80F7BF4(BattleThread* script, s32* arguments) asm("sub_80F7BF4");
    s8 sub_80F7C3C(BattleThread* script, s32* arguments) asm("sub_80F7C3C");
    s8 sub_80F7C78(BattleThread* script) asm("sub_80F7C78");
    s8 sub_80F7CD0(BattleThread* script, s32* arguments) asm("sub_80F7CD0");
    s8 sub_80F7D0C(BattleThread* script, s32* arguments) asm("sub_80F7D0C");
    s8 sub_80F7D3C(BattleThread* script) asm("sub_80F7D3C");
    s8 sub_80F7D64(BattleThread* script) asm("sub_80F7D64");
    s8 sub_80F7D80(BattleThread* script, s32* arguments) asm("sub_80F7D80");
    s8 sub_80F7DFC(BattleThread* script, s32* arguments) asm("sub_80F7DFC");
    s8 sub_80F7E80(BattleThread* script, s32* arguments) asm("sub_80F7E80");
    s8 sub_80F7E84(BattleThread* script) asm("sub_80F7E84");
    s8 sub_80F7EA4(BattleThread* script, s32* arguments) asm("sub_80F7EA4");
    s8 sub_80F7ED0(BattleThread* script, s32* arguments) asm("sub_80F7ED0");
    s8 sub_80F7EF8(BattleThread* script, s32* arguments) asm("sub_80F7EF8");
    s8 sub_80F7F54(BattleThread* script, s32* arguments) asm("sub_80F7F54");
    s8 sub_80F7FA4(BattleThread* script, s32* arguments) asm("sub_80F7FA4");
    s8 sub_80F7FC8(BattleThread* script, s32* arguments) asm("sub_80F7FC8");
    s8 sub_80F8008(BattleThread* script, s32* arguments) asm("sub_80F8008");
    s8 sub_80F8074(BattleThread* script, s32* arguments) asm("sub_80F8074");
    s8 sub_80F80B4(BattleThread* script, s32* arguments) asm("sub_80F80B4");
    s8 sub_80F80C4(BattleThread* script, s32* arguments) asm("sub_80F80C4");
    s8 sub_80F80FC(BattleThread* script, s32* arguments) asm("sub_80F80FC");
    s8 sub_80F8148(BattleThread* script, s32* arguments) asm("sub_80F8148");
    s8 sub_80F8198(BattleThread* script, s32* arguments) asm("sub_80F8198");
    s8 sub_80F81D4(BattleThread* script, s32* arguments) asm("sub_80F81D4");
    s8 sub_80F8254(BattleThread* script, s32* arguments) asm("sub_80F8254");
    s8 sub_80F827C(BattleThread* script, s32* arguments) asm("sub_80F827C");
    s8 sub_80F82A8(BattleThread* script, s32* arguments) asm("sub_80F82A8");
    s8 sub_80F82E8(BattleThread* script, s32* arguments) asm("sub_80F82E8");
    s8 sub_80F83A0(BattleThread* script, s32* arguments) asm("sub_80F83A0");
    u8 sub_80F83F0(BattleThread* script, s32* arguments, u32* engineRegisters) asm("sub_80F83F0");
    s8 sub_80F8438(BattleThread* script, s32* arguments, u32* engineRegisters) asm("sub_80F8438");
    s8 sub_80F84AC(BattleThread* script, s32* arguments, u32* engineRegisters) asm("sub_80F84AC");
    s8 sub_80F84F8(BattleThread* script, s32* arguments) asm("sub_80F84F8");
    s8 sub_80F857C(BattleThread* script, s32* arguments) asm("sub_80F857C");
    s8 sub_80F85B4(BattleThread* script, s32* arguments) asm("sub_80F85B4");
    s8 sub_80F8624(BattleThread* script, s32* arguments) asm("sub_80F8624");
    s8 sub_80F8694(BattleThread* script, s32* arguments) asm("sub_80F8694");
    s8 sub_80F86F0(BattleThread* script, s32* arguments) asm("sub_80F86F0");
    s8 sub_80F8740(BattleThread* script, s32* arguments) asm("sub_80F8740");
    s8 sub_80F87C0(BattleThread* script, s32* arguments) asm("sub_80F87C0");
    s8 sub_80F8824(BattleThread* script, s32* arguments) asm("sub_80F8824");
    s8 sub_80F889C(BattleThread* script, s32* arguments, u32* engineRegisters) asm("sub_80F889C");
    s8 sub_80F8900(BattleThread* script, s32* arguments) asm("sub_80F8900");
    s8 sub_80F8940(BattleThread* script, s32* arguments) asm("sub_80F8940");
    s8 sub_80F8984(BattleThread* script, s32* arguments, u8 index) asm("sub_80F8984");
    s8 sub_80F8A08(BattleThread* script, s32* arguments) asm("sub_80F8A08");
    s8 sub_80F8A28(BattleThread* script, s32* arguments, u8 index) asm("sub_80F8A28");
    s8 sub_80F8A90(BattleThread* script, s32* arguments) asm("sub_80F8A90");
    void sub_80F8B34(BattleThread* script, u8 index) asm("sub_80F8B34");
    void sub_80F8B84(BattleThread* script, u8 index) asm("sub_80F8B84");
    void sub_80F8C60(BattleThread* script) asm("sub_80F8C60");
    void sub_80F8C8C(BattleThread* script) asm("sub_80F8C8C");
    u8 script_cmd_btl_return(BattleThread* script, s32* arguments) asm("script_cmd_btl_return");
    u8 ybai_script_update_80F8ACC(BattleThread* script) asm("ybai_script_update_80F8ACC");
    void sub_80F8CC0(u8 index, u8 bg, u8 palette, void* tilemap, u16 arg5, u16 arg6, u8 arg7)
        asm("sub_80F8CC0");
    struct struc_80E94AC* sub_80F8D6C(u8 index, void* tiles, int size, int count) asm("sub_80F8D6C");
    u16 sub_80F8DA4(u8 index) asm("sub_80F8DA4");
    void sub_80F8DB8(u8 value) asm("sub_80F8DB8");
    void sub_80F8DCC(u8 value) asm("sub_80F8DCC");
    void sub_80F8DE0(u8 value) asm("sub_80F8DE0");
    void sub_80F8DF0(u32 bits) asm("sub_80F8DF0");
    void sub_80F8E10(u32 bits) asm("sub_80F8E10");
    void sub_80F8E24(u32 bits) asm("sub_80F8E24");
    void sub_80F8E38(u8 index) asm("sub_80F8E38");
    void sub_80F8E80(u8 index, u8* position) asm("sub_80F8E80");
    void sub_80F8EB0(u8* position) asm("sub_80F8EB0");
};

// Inline methods (inferred from the reversed order and the register allocation of their callers in
// battle_ai_2.cpp). Their out-of-line copies are at 0x080F8DA4-0x080F8ED3.

// Starts the script at position as the main script.
inline void YBAI::sub_80F8EB0(u8* position) {
    startScript(&info->threads[0], position, NULL, 1, 0xFF);
}

// Stops the script of thread 1 + index and starts the one at position there.
inline void YBAI::sub_80F8E80(u8 index, u8* position) {
    s32 arguments[2];

    arguments[0] = 1;
    arguments[1] = (s32)position;
    // Possible fake match: threads[index + 1] changes the address calculation
    (info->threads + index)[1].flags = 0;
    sub_80F8984(info->threads, arguments, index);
}

// Clears the scripts of actor index.
inline void YBAI::sub_80F8E38(u8 index) {
    BattleThread* thread = &info->threads[index + 1];

    dword_3001034(0, thread, sizeof(BattleThread));
    thread = &info->threads[index + 1 + BATTLE_THREAD_COUNT];
    dword_3001034(0, thread, sizeof(BattleThread));
}

inline void YBAI::sub_80F8E24(u32 bits) {
    info->engineRegisters[34] |= bits;
}

inline void YBAI::sub_80F8E10(u32 bits) {
    info->engineRegisters[34] &= ~bits;
}

// Sets event bits until the end of the frame.
inline void YBAI::sub_80F8DF0(u32 bits) {
    info->engineRegisters[34] |= bits;
    info->field_1798 |= bits;
}

inline void YBAI::sub_80F8DE0(u8 value) {
    info->engineRegisters[32] = value;
}

inline void YBAI::sub_80F8DCC(u8 value) {
    info->engineRegisters[31] = value;
}

inline void YBAI::sub_80F8DB8(u8 value) {
    info->engineRegisters[33] = value;
}

// The flags of thread 1 + index.
inline u16 YBAI::sub_80F8DA4(u8 index) {
    // Possible fake match: without the variable the registers are swapped
    BattleThread* thread = info->threads + index + 1;

    return thread->flags;
}

#endif
