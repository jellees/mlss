#include "global.h"
#include "common.h"
#include "sprite.h"
#include "field/field_monster.h"
#include "field/field_sprite_layout.h"
#include "field_object_behavior.h"
#include "random.h"

FieldSpriteLayout::FieldSpriteLayout(int roomId, int index) : FieldObject(roomId, index) {
    blocksBrothers = 0;
    collidesWithBrothers = 0;
    field_20C_7 = 0;
    collidesWithObjects = 0;
    blocksObjects = 0;
    field_20C_11 = 0;
    field_20C_12 = 0;
    field_20C_14 = 0;
    field_20C_15 = 0;
    field_20C_18 = 1;
    field_20C_24 = 0;
    field_214_13 = 0;
}

void FieldSpriteLayout::method8(s16 cameraX, s16 cameraY, FieldObject** objects) {
    if (spriteActive) {
        sprite->xPosition = x / 256;
        sprite->yPosition = y / 256;
        sprite->field_E = field_214_13 << 12;
    }
}

void FieldSpriteLayout::createSprite(u16* arg1, u16* arg2, void* arg3) {
    Sprite* sprite;

    FieldObject::createSprite(arg1, arg2, arg3);
    sprite = this->sprite;
    sprite->priority1 = 0;
    sprite->priority0 = 0;
}

void FieldSpriteLayout::sub_80514AC() {
}

int FieldSpriteLayout::method13() {
}

void FieldSpriteLayout::sub_80514B4() {
}

void FieldSpriteLayout::method11() {
}

void FieldSpriteLayout::sub_80514BC() {
}

void FieldSpriteLayout::method5() {
}

void sub_80514C4(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    s16* speeds = object->script.field_A8.parameters.field_0;
    s16 distance = object->script.field_A8.values_81370C4.field_30[sub_81368C4(2)];
    s16* speed = &speeds[sub_81368C4(4)];

    sub_813A5C8(object, distance, *speed);
    if (object->velocityX | object->velocityY) {
        object->angle = (sub_80E9594(object->velocityX, object->velocityY) + 0x10u) >> 8;
    } else {
        object->angle = 0xFF;
    }
    object->field_214_0 = 3;
    handlers->functions[0] = sub_805155C;
}

void sub_805155C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    u8 result = sub_813B564(object);

    if (sub_8139F08(fieldManager, object, 0)) {
        object->field_214_0 = 4;
    } else if (result == 0) {
        object->script.field_17A = object->script.field_A8.parameters.field_28[sub_81368C4(4)];
        object->velocityY = 0;
        object->velocityX = 0;
        handlers->functions[0] = sub_813B1E8;
        handlers->functions[3] = sub_80514C4;
    }
}

void sub_80515DC(FieldManager* fieldManager, FieldObject* object) {
    sub_8139AA0((FieldMonster*)object);
    object->script.behavior = sub_8051614;
    object->script.handlers.functions[0] = sub_80514C4;
}

void sub_8051608(FieldManager* fieldManager, FieldObject* object) {
    sub_80515DC(fieldManager, object);
}

void sub_8051614(FieldManager* fieldManager, FieldObject* object) {
    object->script.handlers.functions[0](fieldManager, object, &object->script.handlers);
}
