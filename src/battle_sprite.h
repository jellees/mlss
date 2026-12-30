#ifndef BATTLE_SPRITE_H
#define BATTLE_SPRITE_H

#include "global.h"
#include "sprite.h"

class Vector3D;

// A sprite placed in the battle's 24.8 fixed-point coordinates, with an optional shadow sprite.
class BattleSpriteState {
  public:
    BattleSpriteState* field_0; // Previous in BattleSpriteList
    BattleSpriteState* field_4; // Next in BattleSpriteList
    Sprite* field_8;
    Sprite* field_C; // Shadow
    const u8* field_10; // Animation of each direction (bit 7: horizontal flip)
    const u8* field_14; // First animation of each state (field_1C)
    s32 field_18;
    s8 field_1C;
    s8 field_1D; // Previous field_1C
    u16 field_1E; // Direction, 8.8 fixed point
    u16 field_20; // Previous field_1E
    u8 field_22;
    u8 field_23;
    u8 field_24;
    u8 field_25;
    u8 pad_26[2];
    s32 field_28; // X
    s32 field_2C; // Y
    s32 field_30; // Z
    s32 field_34; // Y offset of field_8 but not of the shadow (negative is up)
    SpriteCallback field_38;
    s32 field_3C; // Argument of field_38

    BattleSpriteState(s32 bank, s32 id, s32 useTileMap, s32 animation, s32 priority);
    BattleSpriteState();
    virtual ~BattleSpriteState();
    virtual s32 update() asm("sub_81348BC");
};

// Doubly linked list of battle sprites.
class BattleSpriteList {
  public:
    BattleSpriteState* field_0; // First
    BattleSpriteState* field_4; // Last
    s32 field_8;                // Count

    BattleSpriteList();
    virtual ~BattleSpriteList();
};

extern "C" {
void sub_81344D4(BattleSpriteState* state, s32 bank, s32 id, s32 useTileMap, s32 animation,
                 s32 priority);
void sub_8134560(BattleSpriteState* state);
void sub_81345E8(BattleSpriteState* state, s32 x, s32 y);
void sub_8134660(BattleSpriteList* list);
s32 sub_81346C4(BattleSpriteList* list);
BattleSpriteState* sub_81346C8(BattleSpriteList* list);
BattleSpriteState* sub_81346CC(BattleSpriteList* list);
s32 sub_81346D0(BattleSpriteList* list, BattleSpriteState* target);
void sub_81346EC(BattleSpriteList* list);
void sub_8134740(BattleSpriteList* list, BattleSpriteState* state);
void sub_8134788(BattleSpriteList* list, BattleSpriteState* state);
s32 sub_81347FC(BattleSpriteState* state);
void sub_813481C(BattleSpriteState* state);
s32 sub_813489C(BattleSpriteState* state);
u8 sub_81348C8(BattleSpriteState* state);
void sub_81348CC(BattleSpriteState* state, SpriteCallback callback, s32 argument);
void sub_81348D4(BattleSpriteState* state, s8 value);
s32 sub_81348D8(BattleSpriteState* state);
s32 sub_81348E4(BattleSpriteState* state);
s32 sub_81348E8(BattleSpriteState* state);
s32 sub_81348EC(BattleSpriteState* state);
void sub_81348F0(BattleSpriteState* state, Vector3D* position);
void sub_8134900(BattleSpriteState* state, s32 x, s32 y, s32 z);
u16 sub_8134908(BattleSpriteState* state);
s32 sub_813490C(BattleSpriteState* state);
void sub_8134914(BattleSpriteState* state, u16 direction);
void sub_8134918(BattleSpriteState* state, s32 direction);
void sub_8134920(BattleSpriteState* state, const u8* animations);
void sub_8134924(BattleSpriteState* state, const u8* animations);
void sub_8134928(BattleSpriteState* state);
void sub_8134940(BattleSpriteState* state);
void sub_8134958(BattleSpriteState* state, s32 bank, s32 id, s32 useTileMap, s32 animation,
                 s32 priority);
void sub_81349CC(BattleSpriteState* state);
}

#endif // BATTLE_SPRITE_H
