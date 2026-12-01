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
    u32 field_33C_0 : 1;
    u32 field_33C_1 : 1;
    u32 field_33C_2 : 1;
    u32 field_33C_3 : 3;
    u32 itemType : 4; // Item that popped out of the block last (showItemPopOut type, 1-15)
    u32 field_33C_10 : 7;
    s32 field_33E_1 : 8; // Index into byte_83A0D18, -1 = not bouncing
    u32 field_33E_9 : 7;
    s16 field_340;
    s16 field_342;
    s16 field_344;
    u8 pad_346[0x2];
    u8* field_348; // SBLK: the 8-byte entry it was created from
    struct Sprite* field_34C;

    FieldBlock(int roomId, int index);
    FieldBlock(u8* data, u16 dataIndex, int roomId, int index);
    virtual void createSprite(u16* arg1, u16* arg2, void* arg3); // 0x08050BC0
    virtual void saveSpriteState();                              // 0x08050DB0
    virtual void method4();                                      // 0x08051368

    bool sub_8050EAC(int arg);
    void sub_8050FD0();
    void sub_805113C();
    void sub_8051208(u32 frames);
    void sub_8051330();
};

#endif
