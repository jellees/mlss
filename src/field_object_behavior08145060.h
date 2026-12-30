#ifndef FIELD_OBJECT_BEHAVIOR08145060_H
#define FIELD_OBJECT_BEHAVIOR08145060_H

#include "field_object_behavior0813E974.h"

// Behaviors of field objects (0x08145060-0x081488EF), the continuation of
// field_object_behavior0813E974.h, which declares the functions that it uses.

extern "C" {
HANDLER(sub_8145290);
HANDLER(sub_8145350);
HANDLER(sub_81454A8);
HANDLER(sub_81455DC);
HANDLER(sub_814569C);
void sub_814585C(FieldObject* object, s32 x, s32 y, s32 z, s32 speed, bool relative,
                 FieldObjectBehaviorHandlers* handlers, FieldObjectBehaviorHandler callback);
HANDLER(sub_81458C8);
BEHAVIOR(sub_8145920);
BEHAVIOR(sub_8145B00);
HANDLER(sub_8145B64);
HANDLER(sub_8145B88);
HANDLER(sub_8145C58);
BEHAVIOR(sub_8145DD4);
HANDLER(sub_8145E8C);
HANDLER(sub_8146004);
HANDLER(sub_814608C);
HANDLER(sub_814616C);
HANDLER(sub_8146498);
HANDLER(sub_81465B0);
HANDLER(sub_81466A8);
HANDLER(sub_8146AFC);
HANDLER(sub_8146C78);
void sub_8146DC8(FieldObject* object);
HANDLER(sub_8146E40);
HANDLER(sub_8146E9C);
HANDLER(sub_8146F2C);
HANDLER(sub_8146FAC);
BEHAVIOR(sub_8147010);
HANDLER(sub_814704C);
HANDLER(sub_814706C);
HANDLER(sub_81470B8);
BEHAVIOR(sub_81470F8);
HANDLER(sub_81471A0);
HANDLER(sub_8147440);
BEHAVIOR(sub_8147590);
HANDLER(sub_814765C);
HANDLER(sub_8147728);
HANDLER(sub_8147810);
HANDLER(sub_81478DC);
HANDLER(sub_814796C);
HANDLER(sub_8147AD4);
HANDLER(sub_8147B9C);
HANDLER(sub_8147C8C);
HANDLER(sub_8147DC4);
HANDLER(sub_8147E7C);
HANDLER(sub_8148038);
HANDLER(sub_8148264);
HANDLER(sub_81486F8);

// asm/field_object_behavior.s
void sub_81488F0(FieldObject* object);
u8 sub_81489E0(FieldManager* fieldManager, FieldObject* object);
u8 sub_8148AB0(FieldManager* fieldManager, FieldObject* object, FieldObjectBehaviorHandlers* handlers);
HANDLER(sub_8148B04);
HANDLER(sub_8148B60);
void sub_8148C20(FieldObject* object);
HANDLER(sub_8148C60);
HANDLER(sub_8148CA4);
HANDLER(sub_8148CF8);
HANDLER(sub_8148D40);
}

#endif
