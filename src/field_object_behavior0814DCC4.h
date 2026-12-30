#ifndef FIELD_OBJECT_BEHAVIOR0814DCC4_H
#define FIELD_OBJECT_BEHAVIOR0814DCC4_H

#include "field_object_behavior0814B5F4.h"

// Behaviors of field objects (0x0814DCC4-0x0815085B).

extern "C" {
BEHAVIOR(sub_814DD34);
BEHAVIOR(sub_814DD38);
BEHAVIOR(sub_814DD98);
BEHAVIOR(sub_814DE4C);
BEHAVIOR(sub_814DF7C);
HANDLER(sub_814E060);
HANDLER(sub_814E108);
HANDLER(sub_814E1BC);
void sub_814E378(FieldObject* object);
void sub_814E410(FieldObject* object, FieldObjectBehaviorHandlers* handlers);
void sub_814E4A4(FieldObject* object);
void sub_814E554(FieldObject* object, u8 arg);
u8 sub_814E6D8(FieldManager* fieldManager, FieldObject* object, FieldObject* other);
u8 sub_814E820(FieldObject* object, FieldObject* other);
HANDLER(sub_814E8B0);
HANDLER(sub_814EADC);
HANDLER(sub_814EC48);
HANDLER(sub_814ECE0);
void sub_814EDAC(FieldObject* object);
u8 sub_814EE18(FieldObject* object, FieldObject* other);
HANDLER(sub_814F06C);
HANDLER(sub_814F298);
HANDLER(sub_814F350);
void sub_814FC88(FieldObject* object);
void sub_814FDEC(FieldManager* fieldManager, FieldObject* object, u16 arg2, u8 arg3);
void sub_814FFAC(FieldObject* object, u8 arg);
s16 sub_8150118(s16 value);
s16 sub_8150178(s16 value);
s16 sub_81501E4(s16 value);
s16 sub_8150244(s8 value);
u8 sub_8150270(FieldObject* object, FieldObject* other);
BEHAVIOR(sub_81502A8);
void sub_815033C(FieldObject* object, u8 arg);
u8 sub_8150388(FieldObject* object, s32 arg1, s32 arg2, u8 arg3, u8 arg4, u8 arg5);
void sub_815041C(FieldObject* object, u8 arg);
HANDLER(sub_8150498);
BEHAVIOR(sub_81504F4);
void sub_8150590(FieldObject* object);
HANDLER(sub_81505A8);
HANDLER(sub_8150618);
HANDLER(sub_81506B4);
HANDLER(sub_81506DC);
HANDLER(sub_815071C);
HANDLER(sub_8150728);
HANDLER(sub_8150734);
HANDLER(sub_81507A8);
HANDLER(sub_81507EC);
HANDLER(sub_8150810);

// asm/field_object_behavior.s
HANDLER(sub_8148A38);
HANDLER(sub_8148BBC);
}

#endif
