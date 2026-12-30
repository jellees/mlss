#include "global.h"
#include "common.h"
#include "sprite.h"
#include "vector_3d.h"
#include "battle_sprite.h"

struct ShadowAnimation {
    s32 yOffset; // Used while BattleSpriteState::field_34 is below this (negative is up)
    s32 animation;
};

// Bit 7: horizontal flip
static const u8 sDirectionAnimations[8] = {0x00, 0x01, 0x02, 0x03, 0x04, 0x83, 0x82, 0x81};
static const u8 sStateAnimations[4] = {0, 0, 5, 10};
static const ShadowAnimation sShadowAnimations[3] = {{-0x1400, 2}, {-0xA00, 1}, {0, 0}};

void sub_81344D4(BattleSpriteState* state, s32 bank, s32 id, s32 useTileMap, s32 animation,
                 s32 priority) {
    sub_8134940(state);
    state->field_1C = animation;
    state->field_8 = sprite_create(bank, id, useTileMap);
    sprite_set_animation(state->field_8, animation);
    sprite_show(state->field_8);
    state->field_8->priority0 = state->field_8->priority1 = state->field_8->priority2 =
        state->field_8->priority3 = priority;
    state->field_8->field_E = 0;
}

void sub_8134560(BattleSpriteState* state) {
    if (state->field_14 != NULL && state->field_10 != NULL
        && (state->field_1C != state->field_1D
            || state->field_1E >> 8 != state->field_20 >> 8)) {
        switch (state->field_1C) {
            case 0:
            case 1:
            case 2:
            case 3: {
                // Possible fake match: one shared temporary changes the register allocation.
                u8 animation = state->field_10[state->field_1E >> 8] & 0x7F;
                u8 flip = state->field_10[state->field_1E >> 8] >> 7;

                sprite_set_animation(state->field_8, animation + state->field_14[state->field_1C],
                                     0, state->field_38, state->field_3C);
                state->field_8->hFlip = flip;
                if (state->field_1C == 0) {
                    state->field_23 = 1;
                }
                break;
            }
        }
        state->field_1D = state->field_1C;
        state->field_20 = state->field_1E;
    }
}

void sub_81345E8(BattleSpriteState* state, s32 x, s32 y) {
    s32 worldY;
    s32 height;

    state->field_8->xPosition = state->field_28 / 256 - x;
    worldY = state->field_2C;
    height = state->field_30;
    state->field_8->yPosition = (worldY + height) / 256 - y;
    if (state->field_C != NULL) {
        state->field_C->xPosition = state->field_8->xPosition;
        state->field_C->yPosition = state->field_8->yPosition;
    }
    state->field_8->yPosition += state->field_34 / 256;
    state->field_8->field_E = state->field_24 - (state->field_30 / 256 - 0x400);
}

void sub_8134660(BattleSpriteList* list) {
    BattleSpriteState* state;

    for (state = list->field_0; state != NULL; state = state->field_4) {
        state->update();
    }
    sprites_update();
    sprites_draw();
    gOamNodesSort(gSpriteContext.oamNodes, gSpriteContext.oamNodes + OAM_NODE_COUNT - 1);
    gGameState.oamCursor = gOamNodesCopy(gSpriteContext.oamNodes, gGameState.oamCursor);
}

s32 sub_81346C4(BattleSpriteList* list) {
    return list->field_8;
}

BattleSpriteState* sub_81346C8(BattleSpriteList* list) {
    return list->field_4;
}

BattleSpriteState* sub_81346CC(BattleSpriteList* list) {
    return list->field_0;
}

s32 sub_81346D0(BattleSpriteList* list, BattleSpriteState* target) {
    BattleSpriteState* state = list->field_0;

    while (state != NULL) {
        if (state == target) {
            return 1;
        }
        state = state->field_4;
    }
    return 0;
}

static inline void removeSprite(BattleSpriteList* list, BattleSpriteState* state) {
    if (sub_81346D0(list, state)) {
        if (state->field_0 != NULL) {
            if (state->field_4 != NULL) {
                state->field_0->field_4 = state->field_4;
                state->field_4->field_0 = state->field_0;
            } else {
                state->field_0->field_4 = NULL;
                list->field_4 = state->field_0;
            }
        } else {
            if (state->field_4 != NULL) {
                state->field_4->field_0 = NULL;
                list->field_0 = state->field_4;
            } else {
                list->field_4 = NULL;
                list->field_0 = NULL;
            }
        }
        list->field_8--;
    }
}

// Empties the list.
void sub_81346EC(BattleSpriteList* list) {
    while (list->field_0 != NULL) {
        removeSprite(list, list->field_0);
    }
}

void sub_8134740(BattleSpriteList* list, BattleSpriteState* state) {
    removeSprite(list, state);
}

// Appends state if it isn't in the list yet.
void sub_8134788(BattleSpriteList* list, BattleSpriteState* state) {
    if (!sub_81346D0(list, state)) {
        if (list->field_0 == NULL) {
            state->field_4 = NULL;
            state->field_0 = NULL;
            list->field_4 = state;
            list->field_0 = state;
        } else {
            list->field_4->field_4 = state;
            state->field_0 = list->field_4;
            state->field_4 = NULL;
            list->field_4 = state;
        }
        list->field_8++;
    }
}

// sub_81347C0
BattleSpriteList::~BattleSpriteList() {
    sub_81346EC(this);
}

// 0x081347E8
BattleSpriteList::BattleSpriteList() {
    field_4 = NULL;
    field_0 = NULL;
    field_8 = 0;
}

s32 sub_81347FC(BattleSpriteState* state) {
    if (state->field_18 != 0 && state->field_22 != 0) {
        return 0;
    }
    return 1;
}

// Picks the shadow's animation from how far the sprite is raised. Hides the shadow if it isn't.
void sub_813481C(BattleSpriteState* state) {
    s32 i;

    if (state->field_C != NULL) {
        for (i = 0; i < 3; i++) {
            if (state->field_34 < sShadowAnimations[i].yOffset) {
                if (state->field_C->animation != sShadowAnimations[i].animation) {
                    sprite_set_animation(state->field_C, sShadowAnimations[i].animation);
                }
                sprite_show(state->field_C);
                break;
            }
        }
        if (i >= 3) {
            sprite_hide(state->field_C);
        }
    }
}

s32 sub_813489C(BattleSpriteState* state) {
    sub_8134560(state);
    sub_813481C(state);
    sub_81345E8(state, 0, 0);
    return 0;
}

// sub_81348BC
s32 BattleSpriteState::update() {
    return sub_813489C(this);
}

u8 sub_81348C8(BattleSpriteState* state) {
    return state->field_1C;
}

void sub_81348CC(BattleSpriteState* state, SpriteCallback callback, s32 argument) {
    state->field_38 = callback;
    state->field_3C = argument;
}

void sub_81348D4(BattleSpriteState* state, s8 value) {
    state->field_1C = value;
}

s32 sub_81348D8(BattleSpriteState* state) {
    return state->field_2C + state->field_30;
}

s32 sub_81348E4(BattleSpriteState* state) {
    return state->field_30;
}

s32 sub_81348E8(BattleSpriteState* state) {
    return state->field_2C;
}

s32 sub_81348EC(BattleSpriteState* state) {
    return state->field_28;
}

void sub_81348F0(BattleSpriteState* state, Vector3D* position) {
    position->x = state->field_28;
    position->y = state->field_2C;
    position->z = state->field_30;
}

void sub_8134900(BattleSpriteState* state, s32 x, s32 y, s32 z) {
    state->field_28 = x;
    state->field_2C = y;
    state->field_30 = z;
}

u16 sub_8134908(BattleSpriteState* state) {
    return state->field_1E;
}

s32 sub_813490C(BattleSpriteState* state) {
    return state->field_1E >> 8;
}

void sub_8134914(BattleSpriteState* state, u16 direction) {
    state->field_1E = direction;
}

void sub_8134918(BattleSpriteState* state, s32 direction) {
    state->field_1E = direction << 8;
}

void sub_8134920(BattleSpriteState* state, const u8* animations) {
    state->field_10 = animations;
}

void sub_8134924(BattleSpriteState* state, const u8* animations) {
    state->field_14 = animations;
}

void sub_8134928(BattleSpriteState* state) {
    if (state->field_C != NULL) {
        sprite_destroy(state->field_C);
        state->field_C = NULL;
    }
}

void sub_8134940(BattleSpriteState* state) {
    if (state->field_8 != NULL) {
        sprite_destroy(state->field_8);
        state->field_8 = NULL;
    }
}

// Creates the shadow; sub_81344D4 does the same for the main sprite.
void sub_8134958(BattleSpriteState* state, s32 bank, s32 id, s32 useTileMap, s32 animation,
                 s32 priority) {
    sub_8134928(state);
    state->field_C = sprite_create(bank, id, useTileMap);
    sprite_set_animation(state->field_C, animation);
    sprite_show(state->field_C);
    state->field_C->priority0 = priority;
    state->field_C->field_E = 0xFFFF;
}

void sub_81349CC(BattleSpriteState* state) {
    state->field_0 = NULL;
    state->field_4 = NULL;
    state->field_8 = NULL;
    state->field_C = NULL;
    state->field_10 = sDirectionAnimations;
    state->field_14 = sStateAnimations;
    state->field_18 = 0;
    state->field_1E = state->field_20 = 0;
    state->field_1D = 0xFF;
    state->field_1C = -1;
    state->field_24 = 0;
    state->field_28 = 0;
    state->field_2C = 0;
    state->field_30 = 0;
    state->field_34 = 0;
    state->field_22 = 0;
    state->field_23 = 0;
}

// sub_8134A14
BattleSpriteState::~BattleSpriteState() {
    sub_8134940(this);
    sub_8134928(this);
}

// 0x08134A44
BattleSpriteState::BattleSpriteState(s32 bank, s32 id, s32 useTileMap, s32 animation,
                                     s32 priority) {
    sub_81349CC(this);
    sub_81344D4(this, bank, id, useTileMap, animation, priority);
}

// 0x08134A8C
BattleSpriteState::BattleSpriteState() {
    sub_81349CC(this);
}
