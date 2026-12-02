#ifndef FIELD_BLOCK_H
#define FIELD_BLOCK_H

#include "field/field_object.h"

// "FBLK" (from the room's object list) and "SBLK" (created by sub_8026C78 through the second ctor),
// both store vtable 0x08CDC068. Implemented in src/field_block.cpp (0x080508A8-0x0805139C), which
// ends with its override of slot 4 (0x08051368, probably inline in the original). Interface-only, so
// that no file emits its vtable or inline members: its destructor is the out-of-line copy at
// 0x081DD5F8 (asm/text081DD5F8.s).
#pragma interface

class FieldBlock : public FieldObject {
  public:
    u32 hittable : 1;       // Still has items to give (stays set across the hits of a multi-coin block)
    u32 field_33C_1 : 1;    // Unused, always 0
    u32 fromBlockTable : 1; // SBLK (created from the block table at 0x0851FA00), 0 = FBLK
    u32 blockType : 3;      // 0 = yellow, 1 = red, 2 = green (index into dBlockSprites)
    u32 itemType : 4;       // Item that popped out of the block last (showItemPopOut type, 1-15)
    u32 itemId : 7;      // Item (itemType 4-11) or bean (12-15) that popped out last, for showItemName
    s32 bounceFrame : 8; // Frame of the hit bounce (index into dBlockBounceOffsets), -1 = not bouncing
    s16 hitsLeft;        // 0 = can't bounce any more
    s16 hitTimer; // Frames left to hit a multi-coin block, -1 = not started, 0 = spent after the bounce
    s16 blockTableIndex; // SBLK: index in the block table (event flag 0x1360 + it), FBLK: -1
    u8 pad_346[0x2];
    u8* blockTableEntry;       // SBLK: the 8-byte entry it was created from, FBLK: NULL
    struct Sprite* swapSprite; // FBLK: look for the other state (spent or not), swapped with sprite

    FieldBlock(int roomId, int index);
    FieldBlock(u8* data, u16 dataIndex, int roomId, int index);
    virtual void createSprite(u16* arg1, u16* arg2, void* arg3); // 0x08050BC0
    virtual void saveSpriteState();                              // 0x08050DB0
    virtual void showSprite();                                   // 0x08051368

    bool takeItem(int brother);
    void reset();
    void setSpent();
    void update(u32 frames);
    void startBounce();
};

#endif
