#include "global.h"
#include "common.h"
#include "decompress.h"
#include "event/event.h"
#include "sprite.h"
#include "field/field_block.h"

// Sprite ID and animation per blockType. Only types 0-2 are used.
u16 dBlockSprites[7 * 2] = {
    SPRITE_ID(SPRITE_BANK_OBJECTS, 0), 0, // Yellow
    SPRITE_ID(SPRITE_BANK_OBJECTS, 0), 1, // Red
    SPRITE_ID(SPRITE_BANK_OBJECTS, 0), 2, // Green
    SPRITE_ID(SPRITE_BANK_OBJECTS, 0), 0, // Yellow
    SPRITE_ID(SPRITE_BANK_OBJECTS, 0), 0, // Yellow
    SPRITE_ID(SPRITE_BANK_OBJECTS, 8), 0, // Save block
    SPRITE_ID(SPRITE_BANK_OBJECTS, 0), 3, // Empty
};

// spriteYOffset while the block isn't bouncing, 8 frames each
s8 dBlockIdleOffsets[4] = { 0, -1, -2, -1 };

// spriteYOffset per bounceFrame, ended by 0
s8 dBlockBounceOffsets[18] = { 0,   -2,  -4,  -6,  -8, -9, -10, -11, -11,
                               -12, -12, -12, -10, -8, -6, -4,  -2,  0 };

FieldBlock::FieldBlock(int roomId, int index) : FieldObject(roomId, index) {
    hittable = true;
    blockType = 0;
    field_33C_1 = 0;
    fromBlockTable = false;
    itemType = 0;
    spriteYOffset = 0;
    bounceFrame = -1;
    hitsLeft = 1;
    hitTimer = -1;
    blockTableIndex = -1;
    blockTableEntry = NULL;
    swapSprite = NULL;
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
    startScript = 0;
    // Clears all three field_22C bitfields with a single word store; assigning them one by one gives
    // three read-modify-writes. The original probably had a different type for this word.
    *(u32*)((u8*)this + 0x22C) = 0;
    field_20C_0 = 1;
    field_20C_24 = 0;
    field_214_0 = 1;

    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, (u16)(dataIndex + 0x1360))
        == 0) {
        blockType = data[0] == 0x20 ? 2 : data[0] == 0x40 ? 1 : 0;
        hittable = true;
    } else {
        hittable = false;
    }

    field_33C_1 = 0;
    fromBlockTable = true;
    itemType = 0;
    spriteYOffset = 0;
    bounceFrame = -1;
    hitsLeft = 1;
    hitTimer = -1;
    blockTableIndex = dataIndex;
    blockTableEntry = data;
    swapSprite = NULL;
}

void FieldBlock::createSprite(u16* arg1, u16* arg2, void* arg3) {
    struct Sprite* sprite;
    int id;
    int animation;
    int index;

    if (!fromBlockTable) {
        FieldObject::createSprite(arg1, arg2, arg3);

        if (field_218 == SPRITE_ID(SPRITE_BANK_OBJECTS, 0)) {
            return;
        }

        swapSprite = sprite_create(SPRITE_BANK_FIELD_BROTHERS, SPRITE_ID(SPRITE_BANK_OBJECTS, 0), 0);
        sprite_set_animation(swapSprite, 3);

        if (!hittable) {
            swapSprite->field_E = this->sprite->field_E;
            swapSprite->priority0 = this->sprite->priority0;
            swapSprite->priority1 = this->sprite->priority1;
            swapSprite->priority2 = this->sprite->priority2;
            swapSprite->priority3 = this->sprite->priority3;
            struct Sprite* temp = swapSprite;

            swapSprite = this->sprite;
            this->sprite = temp;
        }
    } else {
        if (hittable) {
            // Assigning index inside the subscript loads the table address before extracting the
            // bitfield, as the original does.
            id = dBlockSprites[(index = blockType) * 2];
            animation = dBlockSprites[index * 2 + 1];
        } else {
            id = SPRITE_ID(SPRITE_BANK_OBJECTS, 0);
            animation = 3;
        }

        sprite = sprite_create(SPRITE_BANK_FIELD_CHARACTERS, id, 0);
        field_214_18 = 0;
        field_214_20 = 0;
        sprite_set_animation(sprite, animation);

        if (sprite->field_48 != 0) {
            int value = getDecompressedSize(sprite->field_48->src) >> 5;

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
    if (!hittable && !fromBlockTable && swapSprite != NULL) {
        savedHFlip = swapSprite->hFlip;
        savedPriority0 = swapSprite->priority0;
        savedPriority1 = swapSprite->priority1;
        savedAnimationEndAction = swapSprite->animationEndAction;
        savedAnimationComplete = swapSprite->animationComplete;
        savedPaused = swapSprite->paused;
        savedAnimation = swapSprite->animation;
        savedFrame = swapSprite->frame;
        savedFrameTicksLeft = swapSprite->frameTicksLeft;
        savedAnimationTicks = swapSprite->animationTicks;
        savedXScale = swapSprite->xScale;
        savedYScale = swapSprite->yScale;
        spriteStateSaved = 1;
    } else {
        FieldObject::saveSpriteState();
    }
}

bool FieldBlock::takeItem(int brother) {
    u16 result = sub_8116A2C(blockTableEntry[7] << 8 | blockTableEntry[6], blockTableEntry[0], brother);
    u32 value = (result >> 5) & 0x7F;

    itemType = result & 0xF;
    if (result & 0x10) {
        if (itemType != 0 && itemType <= 2) {
            if (value > 1) {
                if (hitTimer == -1) {
                    hitTimer = value * 17;
                    hitsLeft = value - 1;
                } else if (--hitsLeft == 0) {
                    hitTimer = 0;
                }
            } else {
                hitsLeft = 0;
                hitTimer = 0;
            }

            itemId = 0;
        } else {
            itemId = value;
            hitsLeft = 0;
            hitTimer = 0;
        }

        CommonEvent::setFlag(CommonEvent::instance->fieldEngineFlags, 0, blockTableIndex + 0x1360, 1);

        return true;
    }

    return false;
}

void FieldBlock::reset() {
    if (hittable) {
        return;
    }

    hittable = true;

    if (swapSprite != NULL) {
        blockType = 0;
        sprite_remove(sprite);
        sprite_restore(swapSprite);
        swapSprite->field_E = sprite->field_E;
        swapSprite->priority0 = sprite->priority0;
        swapSprite->priority1 = sprite->priority1;
        swapSprite->priority2 = sprite->priority2;
        swapSprite->priority3 = sprite->priority3;
        struct Sprite* temp = swapSprite;

        swapSprite = sprite;
        sprite = temp;

        if (!spriteActive) {
            sprite_remove(temp);
        }
    } else {
        sprite_set_animation(sprite, dBlockSprites[blockType * 2 + 1], 1);
        CommonEvent::setFlag(CommonEvent::instance->fieldEngineFlags, 0, blockTableIndex + 0x1360, 0);
        itemType = 0;
        spriteYOffset = 0;
        bounceFrame = -1;
        hitsLeft = 1;
        hitTimer = -1;
    }
}

void FieldBlock::setEmpty() {
    if (hittable) {
        hittable = false;
        spriteYOffset = 0;

        if (swapSprite != NULL) {
            sprite_remove(sprite);
            sprite_restore(swapSprite);
            swapSprite->field_E = sprite->field_E;
            swapSprite->priority0 = sprite->priority0;
            swapSprite->priority1 = sprite->priority1;
            swapSprite->priority2 = sprite->priority2;
            swapSprite->priority3 = sprite->priority3;
            struct Sprite* temp = swapSprite;

            swapSprite = sprite;
            sprite = temp;
        } else {
            sprite_set_animation(sprite, 3, 0);
        }
    }
}

void FieldBlock::update(u32 frames) {
    if (hittable) {
        if (bounceFrame == -1) {
            spriteYOffset = dBlockIdleOffsets[(frames >> 3) & 3];
        } else if (bounceFrame >= 0) {
            bounceFrame++;
            spriteYOffset = dBlockBounceOffsets[bounceFrame];
            if (spriteYOffset == 0) {
                bounceFrame = -1;
                if (fromBlockTable && hitTimer == 0) {
                    setEmpty();
                }
            }
        }

        if (hitTimer > 0) {
            hitTimer--;
        }
    } else if (fromBlockTable) {
        if (!CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0,
                                  blockTableIndex + 0x1360)) {
            sprite_set_animation(sprite, dBlockSprites[blockType * 2 + 1], 0);
        }
    }
}

void FieldBlock::startBounce() {
    if (hitsLeft != 0) {
        spriteYOffset = 0;
        bounceFrame = 0;
    }
}

void FieldBlock::showSprite() {
    spriteActive = 1;
    sprite_restore(sprite);
    shadowType = 7;
}
