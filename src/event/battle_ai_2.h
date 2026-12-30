#ifndef BATTLE_AI_2_H
#define BATTLE_AI_2_H

#include "event/battle_ai_1.h"

// Functions of battle_ai_2.cpp that aren't methods of YBAI, and the battle code that it calls. The
// structs are in battle_ai_1.h.

extern "C" {
bool sub_80F6F74(u16 item, s16 amount);
bool sub_80F7068(u8 item, s16 amount);
void sub_80F746C(struct BattleActor* actor);
void sub_80F7538(u32 flags);
void sub_80F7590(u32 flags);
void sub_80F75B4(u32 flags);
void sub_80F75D8(u32 flags);
void sub_80F7608(u8 enable);
void sub_80F76B8(s16 index, int value);

// Battle code that is still assembly
void sub_807AFD4(int actor, int enemy, int x, int y, int z, int flip, int arg6);
void sub_807B7A8(struct BattleActor* actor);
void sub_807D5E8(struct Battler* battler, int amount, int type, int x, int y, int z);
void sub_807FDE8(struct BattleActor* actor, struct BattleActor* other);
void sub_807FE40(struct BattleActor* actor);
void* sub_807FF48(void (*callback)(), void* argument);
void sub_8106290_callback() asm("sub_8106290");
void nullsub_3(int);
void sub_8081F34(int actor);
void sub_8082898(u16 id);
void sub_8082920(u16 id);
s16 sub_8082D40(void* map);
s16 sub_8082D50(void* map);
void sub_8085B38(struct Battler* battler);
void sub_8086150(struct Battler* battler, struct Battler* target, int ability);
void sub_8086318(struct Battler* battler, struct Battler* target, int ability);
void sub_8086424(struct Battler* battler);
void sub_8086700(struct Battler* battler);
void sub_808738C(struct BattleActor* actor);
void sub_8087444(struct Battler* battler);
void sub_80FD8BC();
void sub_80FFEFC();
void sub_8100E5C();
void sub_8106724(void);
void sub_8106DF0();
bool sub_8107D58(struct BattleActor* actor, int flags, int chance, int arg3);
bool sub_810857C(struct BattleActor* actor, u16 turns, int chance);
bool sub_81086B4(struct BattleActor* actor, u16 turns, int chance);
bool sub_81087F0(struct BattleActor* actor, u16 turns, int chance);
void sub_8109600(struct struc_3000FD8_310*);
void sub_810C950(void);
void sub_810CA30(void);
void sub_810CCB0(void);
void sub_810CCC8(void);
void sub_810D170(void);
}

#endif
