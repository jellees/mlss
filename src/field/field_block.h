#ifndef FIELD_BLOCK_H
#define FIELD_BLOCK_H

#include "field/field_object.h"

#pragma interface

class FieldBlock : public FieldObject {
  public:
    u32 hittable : 1;
    u32 field_33C_1 : 1;
    u32 fromBlockTable : 1;
    u32 blockType : 3;
    u32 itemType : 4;
    u32 itemId : 7;
    s32 bounceFrame : 8;
    s16 hitsLeft;
    s16 hitTimer;
    s16 blockTableIndex;
    u8 pad_346[0x2];
    u8* blockTableEntry;
    struct Sprite* swapSprite;

    FieldBlock(int roomId, int index);
    FieldBlock(u8* data, u16 dataIndex, int roomId, int index);
    virtual void createSprite(u16* arg1, u16* arg2, void* arg3);
    virtual void saveSpriteState();
    virtual void showSprite();

    bool takeItem(int brother);
    void reset();
    void setEmpty();
    void update(u32 frames);
    void startBounce();
};

#endif
