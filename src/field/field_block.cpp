#include "global.h"
#include "common.h"
#include "event/event.h"
#include "sprite.h"
#include "field/field_block.h"

FieldBlock::FieldBlock(int roomId, int index) : FieldObject(roomId, index) {
    field_33C_0 = 1;
    field_33C_3 = 0;
    field_33C_1 = 0;
    field_33C_2 = 0;
    itemType = 0;
    field_23B = 0;
    field_33E_1 = -1;
    field_340 = 1;
    field_342 = -1;
    field_344 = -1;
    field_348 = 0;
    field_34C = 0;
}

FieldBlock::FieldBlock(u8* data, u16 dataIndex, int roomId, int index) : FieldObject(roomId, index) {
    int x = ((data[1] << 4) + ((data[3] >> 7) | ((data[4] << 1) & 0x1E) | ((data[4] & 8) ? ~0x1F : 0)))
            << 8;
    int y = ((data[2] << 4) + ((data[4] >> 4) | ((data[5] << 4) & 0x10) | ((data[5] & 1) ? ~0x1F : 0)))
            << 8;
    int z = (((data[3] & 0x7F) << 3) + ((data[5] >> 1) | ((data[5] & 0x20) ? ~0x1F : 0))) << 8;

    sub_8047F60(x, y, z, 0, 0);
    spriteActive = 1;
    field_20C_26 = 1;
    field_20C_1 = 0;
    field_20C_4 = 0;
    blocksBrothers = 1;
    collidesWithBrothers = 1;
    field_20C_7 = 1;
    collidesWithObjects = 0;
    blocksObjects = 0;
    field_20C_11 = 0;
    field_20C_12 = 1;
    field_20C_13 = 0;
    field_20C_14 = 0;
    field_20C_15 = 3;
    field_20C_18 = 1;
    type = FIELD_OBJECT_TYPE_FBLK;
    field_20C_23 = 0;
    field_222 = 0;
    field_223 = 0;
    field_214_17 = 0;
    initialDirection = 0;
    field_228 = 0;
    // Clears all three field_22C bitfields with a single word store; assigning them one by one gives
    // three read-modify-writes. The original probably had a different type for this word.
    *(u32*)((u8*)this + 0x22C) = 0;
    field_20C_0 = 1;
    field_20C_24 = 0;
    field_214_0 = 1;
    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, (u16)(dataIndex + 0x1360))
        == 0) {
        field_33C_3 = data[0] == 0x20 ? 2 : data[0] == 0x40 ? 1 : 0;
        field_33C_0 = 1;
    } else {
        field_33C_0 = 0;
    }
    field_33C_1 = 0;
    field_33C_2 = 1;
    itemType = 0;
    field_23B = 0;
    field_33E_1 = -1;
    field_340 = 1;
    field_342 = -1;
    field_344 = dataIndex;
    field_348 = data;
    field_34C = 0;
}

void FieldBlock::createSprite(u16* arg1, u16* arg2, void* arg3) {
    struct Sprite* sprite;
    int id;
    int animation;
    int index;

    if (!field_33C_2) {
        FieldObject::createSprite(arg1, arg2, arg3);
        if (field_218 == SPRITE_ID(7, 0)) {
            return;
        }
        field_34C = sprite_create(0, SPRITE_ID(7, 0), 0);
        sprite_set_animation(field_34C, 3);
        if (!field_33C_0) {
            field_34C->field_E = this->sprite->field_E;
            field_34C->priority0 = this->sprite->priority0;
            field_34C->priority1 = this->sprite->priority1;
            field_34C->priority2 = this->sprite->priority2;
            field_34C->priority3 = this->sprite->priority3;
            struct Sprite* temp = field_34C;

            field_34C = this->sprite;
            this->sprite = temp;
        }
    } else {
        if (field_33C_0) {
            // Assigning index inside the subscript loads the table address before extracting the
            // bitfield, as the original does.
            id = word_83A0CF8[(index = field_33C_3) * 2];
            animation = word_83A0CF8[index * 2 + 1];
        } else {
            id = SPRITE_ID(7, 0);
            animation = 3;
        }
        sprite = sprite_create(2, id, 0);
        field_214_18 = 0;
        field_214_20 = 0;
        sprite_set_animation(sprite, animation);
        if (sprite->field_48 != 0) {
            int value = sub_80198B0(sprite->field_48->src) >> 5;

            if (value > sprite->field_28_0) {
                sprite->field_28_0 = value;
            }
        }
        if (spriteStateSaved) {
            sprite->priority0 = savedPriority0;
            sprite->priority1 = savedPriority1;
        } else {
            sprite->priority1 = 1;
            sprite->priority0 = 1;
        }
        this->sprite = sprite;
        spriteStateSaved = 0;
        sub_80415A0();
    }
}

void FieldBlock::saveSpriteState() {
    if (!field_33C_0 && !field_33C_2 && field_34C != NULL) {
        savedHFlip = field_34C->hFlip;
        savedPriority0 = field_34C->priority0;
        savedPriority1 = field_34C->priority1;
        savedAnimationEndAction = field_34C->animationEndAction;
        savedAnimationComplete = field_34C->animationComplete;
        savedPaused = field_34C->paused;
        savedAnimation = field_34C->animation;
        savedFrame = field_34C->frame;
        savedFrameTicksLeft = field_34C->frameTicksLeft;
        savedAnimationTicks = field_34C->animationTicks;
        savedXScale = field_34C->xScale;
        savedYScale = field_34C->yScale;
        spriteStateSaved = 1;
    } else {
        FieldObject::saveSpriteState();
    }
}

bool FieldBlock::sub_8050EAC(int arg) {
    u16 result = sub_8116A2C(field_348[7] << 8 | field_348[6], field_348[0], arg);
    u32 value = (result >> 5) & 0x7F;

    itemType = result & 0xF;
    if (result & 0x10) {
        if (itemType != 0 && itemType <= 2) {
            if (value > 1) {
                if (field_342 == -1) {
                    field_342 = value * 17;
                    field_340 = value - 1;
                } else if (--field_340 == 0) {
                    field_342 = 0;
                }
            } else {
                field_340 = 0;
                field_342 = 0;
            }
            field_33C_10 = 0;
        } else {
            field_33C_10 = value;
            field_340 = 0;
            field_342 = 0;
        }
        CommonEvent::setFlag(CommonEvent::instance->fieldEngineFlags, 0, field_344 + 0x1360, 1);
        return true;
    }
    return false;
}

void FieldBlock::sub_8050FD0() {
    if (field_33C_0) {
        return;
    }
    field_33C_0 = 1;
    if (field_34C != NULL) {
        field_33C_3 = 0;
        sprite_remove(sprite);
        sprite_restore(field_34C);
        field_34C->field_E = sprite->field_E;
        field_34C->priority0 = sprite->priority0;
        field_34C->priority1 = sprite->priority1;
        field_34C->priority2 = sprite->priority2;
        field_34C->priority3 = sprite->priority3;
        struct Sprite* temp = field_34C;

        field_34C = sprite;
        sprite = temp;
        if (!spriteActive) {
            sprite_remove(temp);
        }
    } else {
        sprite_set_animation(sprite, word_83A0CF8[field_33C_3 * 2 + 1], 1);
        CommonEvent::setFlag(CommonEvent::instance->fieldEngineFlags, 0, field_344 + 0x1360, 0);
        itemType = 0;
        field_23B = 0;
        field_33E_1 = -1;
        field_340 = 1;
        field_342 = -1;
    }
}

void FieldBlock::sub_805113C() {
    if (field_33C_0) {
        field_33C_0 = 0;
        field_23B = 0;
        if (field_34C != NULL) {
            sprite_remove(sprite);
            sprite_restore(field_34C);
            field_34C->field_E = sprite->field_E;
            field_34C->priority0 = sprite->priority0;
            field_34C->priority1 = sprite->priority1;
            field_34C->priority2 = sprite->priority2;
            field_34C->priority3 = sprite->priority3;
            struct Sprite* temp = field_34C;

            field_34C = sprite;
            sprite = temp;
        } else {
            sprite_set_animation(sprite, 3, 0);
        }
    }
}

void FieldBlock::sub_8051208(u32 frames) {
    if (field_33C_0) {
        if (field_33E_1 == -1) {
            field_23B = byte_83A0D14[(frames >> 3) & 3];
        } else if (field_33E_1 >= 0) {
            field_33E_1++;
            field_23B = byte_83A0D18[field_33E_1];
            if (field_23B == 0) {
                field_33E_1 = -1;
                if (field_33C_2 && field_342 == 0) {
                    sub_805113C();
                }
            }
        }
        if (field_342 > 0) {
            field_342--;
        }
    } else if (field_33C_2) {
        if (!CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, field_344 + 0x1360)) {
            sprite_set_animation(sprite, word_83A0CF8[field_33C_3 * 2 + 1], 0);
        }
    }
}

void FieldBlock::sub_8051330() {
    if (field_340 != 0) {
        field_23B = 0;
        field_33E_1 = 0;
    }
}

void FieldBlock::method4() {
    spriteActive = 1;
    sprite_restore(sprite);
    field_23D = 7;
}
