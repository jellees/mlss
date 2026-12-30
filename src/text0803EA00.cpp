#pragma implementation "text0803EA00.h"

#include "global.h"
#include "common.h"
#include "sprite.h"
#include "text080575C8.h"
#include "event/event.h"
#include "event/field_event_script.h"
#include "field/field.h"
#include "field/field_object.h"
#include "field/field_player_character.h"
#include "field/field_monster.h"
#include "field/field_block.h"
#include "music_player.h"
#include "text0803EA00.h"

extern "C" {
// FMDR::update: OAM nodes to skip in a sprite's list, 4 sets of 8 directions
extern u8 byte_83A0508[];
// FMDR::sub_803F92C: (x, y) of a brother's action icon, by !FieldPlayerCharacter::field_352_7
extern s16 word_83A0528[];
// The same positions while the icons move (FieldManager::field_209_1): 2 sets of 8 (x, y, 0) entries
extern s16 word_83A0530[];
extern u16 word_83A0596[]; // (attr0, attr1) of the icon per PlayerActionType
extern s8 byte_83A05CE[];  // (x, y) offset of the icon per PlayerActionType
}

// The unaligned script address in a trigger box (the 11-byte entries of FieldManager::field_D8)
#define TRIGGER_SCRIPT(box) ((box)[10] << 24 | (box)[9] << 16 | (box)[8] << 8 | (box)[7])

//! Possible fake match: testing the bitfield through an int getter gives the original operand order.
static inline int getHitSides(FieldPlayerCharacter* player) {
    return player->field_350_4;
}

// Runs the scripts of the map's trigger boxes, then reacts to the object each brother touches (scripts,
// blocks, encounters, rocks and barrels) and ends the frame by saving the objects' previous state.
void FieldProcess803EA00::update() {
    FieldManager* manager = (FieldManager*)parentProcess;
    FieldObject** objects;
    int i;
    int count;

    if (!manager->battleTransitionActive) {
        FieldPlayerCharacter* leader;
        FieldPlayerCharacter* follower;
        bool pending;

        if (manager->field_FC_3 != 0 && !manager->sub_8027378()) {
            switch (manager->field_FC_3) {
                case 2:
                    gGameState.field_884 &= ~((manager->field_F6 << 16) | manager->field_F4);
                case 1:
                    manager->field_F6 = 0;
                    manager->field_F4 = 0;
                    break;
            }
            manager->field_FC_3 = 0;
        }
        manager->field_F8_5 = 0;

        objects = manager->objects;
        leader = manager->leader;
        follower = manager->follower;
        pending = false;
        if (manager->field_20A_1) {
            pending = manager->field_20A_5 != 0;
            if (leader->field_368->actionMode <= ACTION_MODE_INTERACT) {
                manager->field_20A_1 = 0;
                manager->leader->field_350_14 = 0;
                if (manager->follower != NULL) {
                    manager->follower->field_350_14 = 0;
                }
            }
            if (manager->field_20A_5 != 0 && !manager->field_20A_1) {
                EVTS* evts = manager->evts;
                //! Possible fake match: field_E8 and field_EC (the box each brother is in) are read
                //! through a byte offset for the register allocation.
                int offset = manager->field_20A_5 == 1 ? 0 : sizeof(u8*);
                u8** boxes = (u8**)&manager->field_E8;
                u8* box = *(u8**)((u8*)boxes + offset);

                evts->sub_80F028C(TRIGGER_SCRIPT(box), leader->objectIndex, leader->field_344);
                manager->field_20A_5 = 0;
            }
        }

        if (manager->field_208_1 && !pending && !manager->field_209_0 && leader->field_2B5_0 == 0
            && follower->field_2B5_0 == 0) {
            for (i = 0; i < 2; i++) {
                FieldPlayerCharacter* player;
                PlayerAction* action;
                s32 height;
                u8* box;
                u8** boxes = (u8**)&manager->field_E8;

                player = i == 0 ? manager->leader : manager->follower;
                action = player->field_368;
                if (manager->field_20A_3) {
                    height = player->height;
                    player->height = 0;
                }
                box = player->sub_8049FF4(manager->field_D8);
                if (manager->field_20A_3) {
                    player->height = height;
                }
                if (box == NULL) {
                    box = manager->shotBullets[0]->sub_804E5C4(manager->field_D8);
                }
                if (box != NULL) {
                    u32 mode = box[6] & 3;
                    int always = box[4] >> 7;

                    if ((mode <= 1 || manager->sub_8025D24(i))
                        && (always == 1 || player->field_344 != player->field_345
                            || ((u8*)manager->field_E8 != box && (u8*)manager->field_EC != box))) {
                        if (!manager->field_2B8_4 && !manager->field_209_5
                            && (always == 1 || (!manager->field_20A_3 && !manager->field_20A_4))) {
                            int stops = box[5] >> 7;

                            if (action->actionMode > ACTION_MODE_INTERACT
                                && action->actionMode != ACTION_MODE_MINI_MARIO && stops == 1) {
                                manager->sub_802FAE4(0, 0);
                                manager->field_20A_5 = 1 << i;
                            } else {
                                manager->evts->sub_80F028C(TRIGGER_SCRIPT(box), player->objectIndex,
                                                           player->field_344);
                            }
                        }
                        boxes[i] = box;
                        break;
                    }
                    if (boxes[i] != box) {
                        boxes[i] = NULL;
                    }
                } else {
                    boxes[i] = box;
                }
                if (pending) {
                    break;
                }
            }
        }

        if (manager->fieldMode == FIELD_MODE_FADE_IN || manager->fieldMode == FIELD_MODE_NORMAL) {
            FieldPlayerCharacter* player = leader;
            PlayerAction* action = player->field_368;

            i = 0;
            while (true) {
                if (player->field_33C_0 != -1) {
                    FieldObject* other = objects[player->field_33C_0];

                    switch (other->type) {
                        case FIELD_OBJECT_TYPE_FPC:
                            if (manager->field_208_3) {
                                break;
                            }
                        case FIELD_OBJECT_TYPE_FCHR:
                            if (*(u32*)((u8*)other + 0x22C) != 0 && other->field_20C_24
                                && player->field_352_0
                                && ((other->field_20C_1 == 0
                                     && (player->field_33C_0 != player->field_33D_0
                                         || ((s8)player->field_342 != -1
                                             && (s8)player->field_342 != player->field_343)))
                                    || (other->field_20C_1 == 4
                                        && (player->field_33C_0 != player->field_33D_0
                                            || player->field_344 != player->field_345))
                                    || other->field_20C_1 == 1
                                    || (((other->field_20C_1 == 2
                                          && action->selectedAction == ACTION_TALK)
                                         || (other->field_20C_1 == 3
                                             && action->selectedAction == ACTION_INTERACT))
                                        && manager->sub_8025D24(i)))) {
                                manager->sub_80289BC(player, other);
                                i = 2;
                            }
                            break;
                        case FIELD_OBJECT_TYPE_FBRD:
                            if (*(u32*)((u8*)other + 0x22C) != 0 && other->field_20C_24
                                && player->field_352_1
                                && ((other->field_20C_1 == 0
                                     && (player->field_33C_0 != player->field_33D_0
                                         || ((s8)player->field_342 != -1
                                             && (s8)player->field_342 != player->field_343)))
                                    || (other->field_20C_1 == 4
                                        && (player->field_33C_0 != player->field_33D_0
                                            || player->field_344 != player->field_345))
                                    || other->field_20C_1 == 1
                                    || (((other->field_20C_1 == 2
                                          && action->selectedAction == ACTION_TALK)
                                         || (other->field_20C_1 == 3
                                             && action->selectedAction == ACTION_INTERACT))
                                        && manager->sub_8025D24(i)))) {
                                manager->sub_80289BC(player, other);
                                i = 2;
                            }
                            break;
                        case FIELD_OBJECT_TYPE_FBLK: {
                            FieldBlock* block = (FieldBlock*)other;

                            if (block->hittable && block->bounceFrame == -1 && player->field_352_2) {
                                if (player->field_24_7 & 1) {
                                    block->startBounce();
                                }
                                if (block->fromBlockTable) {
                                    if (block->hitsLeft > 0 && (player->field_24_7 & 1)) {
                                        if (block->spriteActive) {
                                            bool isLast = block->takeItem(player->objectIndex);

                                            manager->showItemPopOutAbove(block, block->itemType, isLast,
                                                                         0, true);
                                            manager->showItemName(0, block->itemType, block->itemId,
                                                                  block->sprite->yPosition < 0x40);
                                        } else {
                                            block->showSprite();
                                            MusicPlayerPlaySfx(0x95, -1);
                                        }
                                    }
                                } else if (player->field_24_7 & 1) {
                                    manager->sub_80289BC(player, block);
                                }
                            }
                            break;
                        }
                        case FIELD_OBJECT_TYPE_FMON:
                            if (manager->fieldMode == FIELD_MODE_NORMAL
                                && (player->field_352_3
                                    || (i == 0 && manager->brothersForm == BROTHERS_FORM_BARREL_LUIGI
                                        && (getHitSides(player) & 2)))
                                //! Possible fake match: the pointer casts keep the compares separate.
                                && (*(s8*)&player->field_342 == -1 || *(s8*)&player->field_342 == 0)) {
                                int firstStrike;

                                if (getHitSides(player) & 2) {
                                    if (i == 0 && player->isBarrel) {
                                        firstStrike = 0;
                                    } else if (((FieldMonster*)other)->field_33D_4 == 1) {
                                        firstStrike =
                                            dword_3000FF4->field_0[player->objectIndex].field_33[2] == 1
                                                ? 5
                                                : 3;
                                    } else {
                                        firstStrike = 1;
                                    }
                                } else if (player->state == 8 || player->state == 9) {
                                    firstStrike = 2;
                                } else if ((manager->brothersTogether
                                            && player->objectIndex != manager->leadingBrother)
                                           || ((FieldMonster*)other)->field_33E_0 == 1) {
                                    firstStrike = 4;
                                } else {
                                    firstStrike = 0;
                                }
                                manager->startEncounter(firstStrike, player, (FieldMonster*)other,
                                                        !manager->brothersTogether
                                                            && player->objectIndex
                                                                   != manager->leadingBrother);
                                manager->leader->velocityX = manager->leader->velocityY = 0;
                                if (manager->follower != NULL) {
                                    manager->follower->velocityX = manager->follower->velocityY = 0;
                                }
                                player->field_33C_0 = -1;
                                return;
                            }
                            break;
                        case FIELD_OBJECT_TYPE_FRCK:
                            if ((s8)player->field_342 == 0
                                && manager->sub_803C544() > (*(u32*)((u8*)other + 0x22C) & 3)) {
                                other->field_214_0 = 1;
                                sprite_set_animation(other->sprite, 1, 0);
                                other->sprite->animationEndAction = ANIMATION_END_HIDE;
                                other->sub_804776C(0);
                                CommonEvent::setFlag(CommonEvent::instance->fieldEngineFlags, 0,
                                                     other->field_22C_10 + 0x1160, 1);
                            }
                            break;
                        case FIELD_OBJECT_TYPE_FBRL:
                            if ((s8)player->field_342 == 0) {
                                other->field_214_0 = 1;
                                sprite_set_animation(other->sprite, 1, 0);
                                other->sprite->animationEndAction = ANIMATION_END_STOP;
                                other->sub_804776C(0);
                            }
                            break;
                    }
                }
                if (++i > 1) {
                    break;
                }
                if (i == 1) {
                    player = manager->follower;
                    action = player->field_368;
                }
            }
        }
    }

    // Stored twice in the original
    manager->field_282 = manager->field_27A;
    manager->field_282 = manager->field_27A;

    objects = manager->objects;
    for (count = manager->objectCount; count != 0; count--, objects++) {
        (*objects)->method5();
    }
    for (i = 0; i < 8; i++) {
        manager->shotBullets[i]->sub_804FB14();
    }
}

// Draws the action icons, the sprites and the objects, then copies the sorted OAM nodes to the shadow
// OAM.
void FMDR::update() {
    FieldManager* manager = (FieldManager*)parentProcess;
    u16* oam;
    FieldPlayerCharacter* player;
    FieldPlayerCharacter* leader;
    FieldPlayerCharacter* follower;
    FieldObject** object;
    struct OamNode* oamNode;
    struct SpriteContext* context;
    int j;
    struct OamNode* node;
    int i;

    manager->evts->sub_80EF70C();
    oam = gGameState.oamCursor;

    if ((s16)manager->field_244 > -0x38) {
        int brother = manager->leadingBrother;
        int count;

        if ((manager->field_2D8_0 == 0x1F && (gGameState.enabledKeys & START_BUTTON))
            || manager->brothersTogether || manager->field_209_0) {
            count = 2;
        } else {
            count = 1;
        }
        for (i = 0; i < count; i++) {
            oam = sub_803F92C(oam, brother,
                              i == 1 && !manager->brothersTogether && !manager->field_209_0
                                  && manager->field_20B_1);
            brother ^= 1;
        }
    }

    if (manager->field_209_1 != 0) {
        manager->field_209_1++;
        if (manager->field_209_1 == 9) {
            manager->field_209_1 = 0;
        }
    }

    sprites_draw();

    player = NULL;
    leader = manager->leader;
    follower = manager->follower;
    if (leader->field_218 == SPRITE_ID(SPRITE_BANK_FIELD_BROTHERS, 37)
        || leader->field_218 == SPRITE_ID(SPRITE_BANK_FIELD_BROTHERS, 41)
        || leader->field_218 == SPRITE_ID(SPRITE_BANK_FIELD_BROTHERS, 63)) {
        player = leader;
    } else if (follower->field_218 == SPRITE_ID(SPRITE_BANK_FIELD_BROTHERS, 37)
               || follower->field_218 == SPRITE_ID(SPRITE_BANK_FIELD_BROTHERS, 63)) {
        player = follower;
    }

    if (player != NULL
        && ((player->state >= 8 && player->state <= 9) || (player->state >= 89 && player->state <= 95)
            || (player->state >= 59 && player->state <= 60)
            || (player->state >= 128 && player->state <= 131)
            || (player->state >= 136 && player->state <= 139))
        && player->direction >= 2 && player->direction <= 6
        && (player->sprite->animation > 4 || player->sprite->frame > 4)) {
        int offset;
        int skip;
        FieldObject* other;

        if (player->state >= 8 && player->state <= 9) {
            other = manager->objects[player->field_33C_0];
        } else {
            other = leader;
        }
        if (player->state == 8) {
            offset = player->field_218 == SPRITE_ID(SPRITE_BANK_FIELD_BROTHERS, 41) ? 24 : 8;
        } else {
            offset = player->field_218 == SPRITE_ID(SPRITE_BANK_FIELD_BROTHERS, 41) ? 16 : 0;
        }
        node = player->sprite->field_34;
        for (skip = byte_83A0508[offset + player->direction]; skip != 0; skip--) {
            node = node->next;
        }
        node->sortKey = other->sprite->field_34->sortKey - 1;
    }

    //! Possible fake match: the literal address of gSpriteContext is needed for the register
    //! allocation.
    context = (struct SpriteContext*)0x0203FFB8;
    oamNode = context->field_38;
    object = manager->objects;
    for (j = 0; j < manager->objectCount; j++, object++) {
        if (*object != NULL) {
            oamNode = (*object)->method10(oamNode, manager->objects);
        }
    }
    context->field_38 = oamNode;

    gOamNodesSort(gSpriteContext.oamNodes, gSpriteContext.oamNodes + OAM_NODE_COUNT - 1);
    oam = gOamNodesCopy(gSpriteContext.oamNodes, oam);
    gGameState.oamCursor = oam;
}

// Draws the action icon of a brother at oam and returns the end of the written entries. squashed: use
// affine matrix 0, set up here to shrink the icon.
u16* FMDR::sub_803F92C(u16* oam, int brother, int squashed) {
    FieldManager* manager = (FieldManager*)parentProcess;
    FieldPlayerCharacter* player = (FieldPlayerCharacter*)manager->objects[brother];
    int slot = player->field_352_7 ^ 1;
    int x;
    int y;
    int iconX;
    int iconY;
    int flags;
    int tile;
    int attr2;

    if (manager->field_209_1 == 0) {
        x = (s16)manager->field_242 + word_83A0528[slot * 2];
        y = (s16)manager->field_244 + word_83A0528[slot * 2 + 1];
    } else {
        x = (s16)manager->field_242 + word_83A0530[slot * 24 + manager->field_209_1 * 3];
        y = (s16)manager->field_244 + word_83A0530[slot * 24 + manager->field_209_1 * 3 + 1];
    }

    if (player->field_368->field_16_7) {
        oam[0] = (y + 11) & 0xFF;
        oam[1] = ((x + 9) & 0x1FF) | 0x4000;
        oam[2] = (brother * 32 + 0x7E) | 0xE000;
        oam += 4;
    }

    iconX = byte_83A05CE[player->field_368->selectedAction * 2] + x;
    iconY = byte_83A05CE[player->field_368->selectedAction * 2 + 1] + y;
    flags = squashed ? 0x100 : 0;
    oam[0] = flags | word_83A0596[player->field_368->selectedAction * 2] | (iconY & 0xFF);
    oam[1] = word_83A0596[player->field_368->selectedAction * 2 + 1] | (iconX & 0x1FF);
    tile = brother * 32 + 0x6E;
    attr2 = player->field_368->selectedAction == ACTION_INTERACT && (gGameState.randomSeed & 8)
                ? (tile + 0x10) | 0xE000
                : tile | 0xE000;
    oam[2] = attr2;
    oam += 4;

    oam[0] = ((y - (squashed * 2 - 16)) & 0xFF) | flags;
    oam[1] = ((x + squashed * 2) & 0x1FF) | 0x4000;
    oam[2] = (slot * 4 + 0x66) | 0xE000;
    oam += 4;

    oam[0] = flags | (y & 0xFF);
    oam[1] = (x & 0x1FF) | 0x8000u;
    oam[2] = (brother * 16 + 0x46) | 0xE000;
    oam += 4;

    if (squashed) {
        // The volatile access reads each value before writing it, as the original does.
        volatile struct GameState* gameState = &gGameState;

        gameState->oamBuffers[gGameState.field_888_3][0].affineParam = 0x180;
        gameState->oamBuffers[gGameState.field_888_3][1].affineParam = 0;
        gameState->oamBuffers[gGameState.field_888_3][2].affineParam = 0;
        gameState->oamBuffers[gGameState.field_888_3][3].affineParam = 0x180;
    }
    return oam;
}

// Finds the collision cell at (x, y) of an S_MP. Writes the height of its floor and, if it has a block
// above the gap, the bottom (ceiling) and top of that block (-1: none). arg6: add the slopes to the
// heights; arg7: solid cells have a wall without top.
struct Coldef* sub_803FBA4(void* map, int x, int y, int* floor, int* ceiling, int* top, bool arg6,
                           bool arg7) {
    struct Coldef* coldef = ((S_MP*)map)->get_coldef_ptr_by_xz(x / 0x1000, y / 0x1000);

    *floor = (coldef->primaryHeight << 11) << coldef->heightScale;
    if (coldef->secondaryHeight != 0 || (coldef->solid & arg7)) {
        int outside = 0; // The block only covers half of the cell (shapes 8-15)
        int cellX = x & 0xFFF;
        int cellY = y & 0xFFF;

        switch (coldef->secondaryShape) {
            case 8:
                if (cellY > 0x7FF) {
                    outside = 1;
                }
                break;
            case 9:
                if (cellY <= 0x7FF) {
                    outside = 1;
                }
                break;
            case 10:
                if (cellX <= 0x7FF) {
                    outside = 1;
                }
                break;
            case 11:
                if (cellX > 0x7FF) {
                    outside = 1;
                }
                break;
            case 12:
                if (cellX < cellY) {
                    outside = 1;
                }
                break;
            case 13:
                if (cellX < 0xF00 - cellY) {
                    outside = 1;
                }
                break;
            case 14:
                if (cellX > 0xF00 - cellY) {
                    outside = 1;
                }
                break;
            case 15:
                if (cellX > cellY) {
                    outside = 1;
                }
                break;
        }
        if (outside) {
            *ceiling = -1;
            *top = -1;
        } else {
            *ceiling = *floor + ((coldef->gap << 11) << coldef->heightScale);
            *top = (coldef->solid & arg7)
                       ? 0x7FFFFFFF
                       : *ceiling + ((coldef->secondaryHeight << 11) << coldef->heightScale);
        }
    } else {
        *ceiling = -1;
        *top = -1;
    }

    if (arg6) {
        switch (coldef->primaryShape) {
            case 4:
                *floor += x & 0xF00;
                break;
            case 5:
                *floor += 0x1000 - (x & 0xF00);
                break;
            case 6:
                *floor += 0x1000 - (y & 0xF00);
                break;
        }
        switch (coldef->secondaryShape) {
            case 4:
                *top += x & 0xF00;
                break;
            case 5:
                *top += 0x1000 - (x & 0xF00);
                break;
            case 6:
                *top += 0x1000 - (y & 0xF00);
                break;
        }
    }
    return coldef;
}

// Gets the animation and horizontal flip of a sprite for an angle: angle counts directions (4
// or 8 per set of animations, by SpriteInfo::field_0_29), and mirrored directions share an animation.
void sub_803FDBC(int bank, int id, int angle, u8* animation, u8* flip) {
    struct SpriteInfo* entry = &dSpriteInfo[bank][id];
    int type = entry->field_0_29;
    int mirrored = entry->field_0_28;

    if (type != 0) {
        int first;
        u8 value;

        if (!mirrored) {
            if (type == 1) {
                first = angle / 4 * 3;
                angle %= 4;
                angle *= 2;
            } else {
                first = angle / 8 * 5;
                angle = angle % 8;
            }
        } else {
            if (type == 1) {
                first = angle / 4 * 4;
                angle %= 4;
                angle *= 2;
            } else {
                first = angle / 8 * 8;
                angle = angle % 8;
            }
        }
        value = byte_83A05EC[type * 16 + mirrored * 8 + angle];
        *animation = first + (value & 0x7F);
        *flip = value >> 7;
    } else {
        *animation = angle;
        *flip = 0;
    }
}
