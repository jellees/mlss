#ifndef FIELD_SPRITE_LAYOUT_H
#define FIELD_SPRITE_LAYOUT_H

#include "field/field_object.h"

#pragma interface

class FieldSpriteLayout : public FieldObject {
  public:
    FieldSpriteLayout(int roomId, int index);
    virtual void createSprite(u16* arg1, u16* arg2, void* arg3);           // 0x08051484
    virtual void method5();                                                // 0x080514C0
    virtual void method8(s16 cameraX, s16 cameraY, FieldObject** objects); // 0x08051434
    virtual void method11();                                               // 0x080514B8
    virtual int method13();                                                // 0x080514B0

    // Empty and uncalled, emitted between the empty overrides
    void sub_80514AC();
    void sub_80514B4();
    void sub_80514BC();
};

void sub_80514C4(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_805155C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_80515DC(FieldManager* fieldManager, FieldObject* object);
void sub_8051608(FieldManager* fieldManager, FieldObject* object);
void sub_8051614(FieldManager* fieldManager, FieldObject* object);

#endif
