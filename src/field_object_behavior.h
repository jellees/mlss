#ifndef FIELD_OBJECT_BEHAVIOR_H
#define FIELD_OBJECT_BEHAVIOR_H

// Behaviors of field objects (FieldObjectEvent::behavior, installed by script commands 133/134 from
// off_83C9FC0) and their helpers.

class FieldObject;
struct FieldManager;
struct FieldObjectBehaviorHandlers;

extern "C" {
void sub_81368AC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8136A84(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8136B30(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8136C3C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8136D00(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8136D80(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_81378CC(FieldObject* object, u8 relative, s32 x, s32 y);
void sub_8136EFC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8136FB4(FieldManager* fieldManager, FieldObject* object);
void sub_81370C4(FieldObject* object, u16 direction);
void sub_813729C(FieldObject* object);
void sub_8137440(FieldObject* object);
void sub_8137550(FieldObject* object, FieldObject* other);
void sub_813774C(FieldObject* object, FieldObject* other);
void sub_8137A4C(FieldObject* object, u8 relative, s32 x, s32 y);
void sub_8137BB0(FieldObject* object, u8 relative, s32 x, s32 y);
void sub_8137CD8(FieldObject* object, u8 relative, s32 x, s32 y);
void sub_8137E50(FieldObject* object);
void sub_8137FA4(FieldObject* object);
void sub_813805C(FieldObject* object);
void sub_8138110(FieldObject* object);
void sub_81381D4(FieldObject* object);
void sub_81382A8(FieldObject* object);
void sub_8138364(FieldObject* object);
void sub_8138494(FieldObject* object);
void sub_81385A8(FieldObject* object);
void sub_8138610(FieldObject* object);
u16 sub_81386C0(FieldManager* fieldManager, FieldObject* object);
FieldObject* sub_8138F64(FieldManager* fieldManager, u16 index);
s32 sub_8138F1C(s32 arg0, s32 arg1, s32 arg2, s32 arg3);
u8 sub_8138C8C(FieldManager* fieldManager, FieldObject* object);
void sub_81390AC(FieldObject* object);
void sub_8139260(FieldManager* fieldManager, FieldObject* object);
void sub_81392CC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8139364(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8139758(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813B1A4(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813B1E8(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
}

#endif
