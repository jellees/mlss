#ifndef FIELD_OBJECT_MOVEMENT_H
#define FIELD_OBJECT_MOVEMENT_H

#include "field_object_behavior.h"

// Movement helpers, vector helpers and behaviors of field objects (0x08139FB0-0x0813E974), the
// continuation of field_object_behavior.h.

struct Vector2 {
    s32 x;
    s32 y;
};

struct Vector3 {
    s32 x;
    s32 y;
    s32 z;
};

// Starts a random move of an object (sub_813A5C8, sub_813A818); returns the direction or -1.
typedef s8 (*FieldObjectMoveStarter)(FieldObject* object, u16 distance, s32 speed);

#define BEHAVIOR(name) void name(FieldManager* fieldManager, FieldObject* object)
#define HANDLER(name)                                           \
    void name(FieldManager* fieldManager, FieldObject* object, \
              FieldObjectBehaviorHandlers* handlers)

extern "C" {
// asm/text080FB128.s
u8 sub_80FBC14(s16* bounds, FieldObject* object, FieldObject* other, s16 arg3, s16 arg4);

u8 sub_8139FB0(FieldManager* fieldManager, FieldObject* object, u16 flags, u16 offset, u16 mode);
u8 sub_813A068(FieldManager* fieldManager, FieldObject* object, s32 x, s32 y, s32 z, u8 arg5,
               u16* flags);
u8 sub_813A1A4(FieldObject* object, FieldObject* other);
void sub_813A284(FieldObject* object, s32 x, s32 y, s32 speed, bool relative);
void sub_813A394(FieldObject* object, s32 z, s32 speed, bool relative);
void sub_813A44C(FieldObject* object, s32 x, s32 y, s32 z, s32 speed, bool relative);
s8 sub_813A818(FieldObject* object, u16 distance, s32 speed);
s8 sub_813AA5C(FieldManager* fieldManager, FieldObject* object, FieldObject* other, u16 distance,
               u16 speed, s8 chanceX, s8 chanceY, u16 flags, u16 offset);
s8 sub_813AC5C(FieldManager* fieldManager, FieldObject* object, FieldObject* other, u16 distance,
               u16 speed, s8 chanceX, s8 chanceY, u16 flags, u16 offset);
u8 sub_813ADF0(FieldObject* object);
u8 sub_813AEAC(FieldObject* object, FieldObject* other, u16 distance, s8 chanceX, s8 chanceY,
               u16 flags, u16 offset);
void sub_813AF94(FieldObject* object, FieldObjectMoveStarter start);
u8 sub_813B040(s16* bounds, FieldObject* object, FieldObject* other);
s32 sub_813B138(FieldObject* object, FieldObject* other);
s32 sub_813B178(FieldObject* object, FieldObject* other);
HANDLER(sub_813B224);
HANDLER(sub_813B2C0);
HANDLER(sub_813B2E0);
HANDLER(sub_813B300);
HANDLER(sub_813B320);
HANDLER(sub_813B340);
HANDLER(sub_813B360);
void sub_813B394(FieldObject* object, s32 z, u16 velocity, bool relative, s32 endHeight);
u8 sub_813B428(FieldObject* object);
void sub_813B458(FieldObject* object, s32 velocityZ, s32 gravity);
u8 sub_813B474(FieldObject* object);
u8 sub_813B4C4(FieldObject* object);
u8 sub_813B514(FieldObject* object);
u8 sub_813B5B4(FieldObject* object);
u8 sub_813B614(FieldObject* object);
u8 sub_813B650(FieldObject* object);
u8 sub_813B6A0(FieldObject* object);
void sub_813B6DC(FieldObject* object, s32 z, u16 frames, bool relative);
u8 sub_813B748(FieldObject* object);
void sub_813B798(FieldObject* object, s32 x, s32 y, u16 frames, bool relative);
u8 sub_813B844(FieldObject* object, FieldObject* other);
u8 sub_813B878(FieldObject* object, FieldObject* other);
u8 sub_813B8A8(FieldObject* object, FieldObject* other);
u8 sub_813B920(FieldManager* fieldManager, s32 x, s32 y, s32 z, s32 height, u8 arg5, u16* flags);
HANDLER(sub_813B9B4);
HANDLER(sub_813BA0C);
HANDLER(sub_813BA80);
HANDLER(sub_813BAF0);
HANDLER(sub_813BB60);
void sub_813BBB8(Vector3* vector, Vector3* result);
void sub_813BC14(Vector2* vector, Vector2* result);
void sub_813BC58(Vector3* vector, Vector3* result);
void sub_813BC6C(Vector2* vector, Vector2* result);
void sub_813BC7C(Vector3* vector, Vector3* result);
void sub_813BCE4(Vector2* vector, Vector2* result);
void sub_813BD38(Vector3* vector, Vector3* result);
void sub_813BDC4(Vector2* vector, Vector2* result);
s32 sub_813BE2C(Vector3* vector);
s32 sub_813BE60(Vector2* vector);
void sub_813BE88(Vector3* a, Vector3* b, Vector3* result);
s32 sub_813BEBC(Vector3* a, Vector3* b);
s32 sub_813BEDC(Vector2* a, Vector2* b);
void sub_813BEF0(Vector3* vector, s32 factor, Vector3* result);
void sub_813BF04(Vector2* vector, s32 factor, Vector2* result);
void sub_813BF14(Vector3* a, Vector3* b, Vector3* result);
void sub_813BF34(Vector2* a, Vector2* b, Vector2* result);
void sub_813BF4C(Vector3* a, Vector3* b, Vector3* result);
void sub_813BF6C(Vector2* a, Vector2* b, Vector2* result);
void sub_813BF84(s32 x, s32 y, s32 z, Vector3* result);
void sub_813BF8C(s32 x, s32 y, Vector2* result);
HANDLER(sub_813BF94);
HANDLER(sub_813C034);
void sub_813C1C0(FieldObject* object, FieldObject* target, u8 absolute, Vector2* result);
BEHAVIOR(sub_813C368);
BEHAVIOR(sub_813C390);
BEHAVIOR(sub_813C394);
BEHAVIOR(sub_813C3C8);
BEHAVIOR(sub_813C420);
BEHAVIOR(sub_813C480);
BEHAVIOR(sub_813C484);
BEHAVIOR(sub_813C498);
HANDLER(sub_813C4AC);
BEHAVIOR(sub_813C57C);
BEHAVIOR(sub_813C5FC);
BEHAVIOR(sub_813C69C);
BEHAVIOR(sub_813C6E4);
BEHAVIOR(sub_813C72C);
HANDLER(sub_813C758);
BEHAVIOR(sub_813C7D8);
HANDLER(sub_813C810);
BEHAVIOR(sub_813C88C);
BEHAVIOR(sub_813C8D4);
BEHAVIOR(sub_813C988);
BEHAVIOR(sub_813CAEC);
BEHAVIOR(sub_813CBEC);
BEHAVIOR(sub_813CDB8);
HANDLER(sub_813CE8C);
BEHAVIOR(sub_813D048);
HANDLER(sub_813D0F0);
HANDLER(sub_813D204);
BEHAVIOR(sub_813D284);
BEHAVIOR(sub_813D3A0);
BEHAVIOR(sub_813D514);
BEHAVIOR(sub_813D570);
HANDLER(sub_813D5B8);
BEHAVIOR(sub_813D64C);
BEHAVIOR(sub_813D6A8);
BEHAVIOR(sub_813D6FC);
BEHAVIOR(sub_813D74C);
BEHAVIOR(sub_813D778);
BEHAVIOR(sub_813D7F8);
BEHAVIOR(sub_813D850);
BEHAVIOR(sub_813D8A0);
BEHAVIOR(sub_813D8CC);
HANDLER(sub_813D91C);
HANDLER(sub_813D9D4);
HANDLER(sub_813DA64);
HANDLER(sub_813DC54);
HANDLER(sub_813DD30);
HANDLER(sub_813DE14);
BEHAVIOR(sub_813DEE4);
HANDLER(sub_813DF58);
BEHAVIOR(sub_813DF88);
BEHAVIOR(sub_813DFA4);
HANDLER(sub_813DFF0);
BEHAVIOR(sub_813DFF8);
HANDLER(sub_813E05C);
HANDLER(sub_813E140);
HANDLER(sub_813E20C);
HANDLER(sub_813E2A4);
HANDLER(sub_813E338);
BEHAVIOR(sub_813E468);
BEHAVIOR(sub_813E504);
HANDLER(sub_813E618);
HANDLER(sub_813E738);
HANDLER(sub_813E7CC);

// field_object_behavior0813E974.cpp
HANDLER(sub_813E974);
HANDLER(sub_813EBA8);
HANDLER(sub_813F6CC);
HANDLER(sub_813F790);
u8 sub_813F954(FieldManager* fieldManager, FieldObject* object);
HANDLER(sub_8142B88);
HANDLER(sub_8142C18);
HANDLER(sub_8142C88);
HANDLER(sub_8142CF0);
u8 sub_8142D10(FieldManager* fieldManager, FieldObject* object, FieldObject** target);
HANDLER(sub_8142D6C);
HANDLER(sub_8142DB0);
HANDLER(sub_8142E28);
}

#endif
