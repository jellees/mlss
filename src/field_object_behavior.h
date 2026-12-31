#ifndef FIELD_OBJECT_BEHAVIOR_H
#define FIELD_OBJECT_BEHAVIOR_H

class FieldObject;
class FieldMonster;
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
void sub_81387C8(FieldObject* object, s16 index);
void sub_8138944(FieldObject* object, s16 index);
void sub_8138A78(FieldObject* object, s16 index);
void sub_8138B84(FieldObject* object, s16 index);
void sub_8138C20(FieldObject* object, s16 index);
FieldObject* sub_8138F64(FieldManager* fieldManager, u16 index);
void sub_8138FA4(FieldObject* object, s16 index);
void sub_8138FD4(FieldObject* object, s16 index);
void sub_8138FF0(FieldObject* object, s16 index);
void sub_8139030(FieldObject* object, s16 index);
void sub_8139070(FieldObject* object, s16 index);
s32 sub_8138F1C(s32 x, s32 width, s32 height, s32 speed);
u8 sub_8138C8C(FieldManager* fieldManager, FieldObject* object);
u8 sub_8138E28(FieldManager* fieldManager, FieldObject* object, s32 x, s32 y, s32 z);
void sub_81390AC(FieldObject* object);
void sub_81390FC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8139100(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8139104(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813915C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_81391A0(FieldObject* object);
void sub_8139200(FieldObject* object);
void sub_813925C(void);
void sub_8139260(FieldManager* fieldManager, FieldObject* object);
void sub_81392B0(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_81392CC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_81392F4(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8139364(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813939C(FieldManager* fieldManager, FieldObject* object);
void sub_81393D8(FieldManager* fieldManager, FieldObject* object);
void sub_8139420(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813946C(FieldManager* fieldManager, FieldObject* object);
void sub_81394CC(FieldManager* fieldManager, FieldObject* object);
void sub_81394EC(FieldManager* fieldManager, FieldObject* object);
void sub_8139508(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813955C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_81395AC(FieldManager* fieldManager, FieldObject* object);
void sub_8139614(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813967C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_81396A8(FieldManager* fieldManager, FieldObject* object);
void sub_81396D8(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8139708(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8139758(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_81397CC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813980C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8139880(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_81398C4(FieldManager* fieldManager, FieldObject* object);
void sub_81398F0(FieldManager* fieldManager, FieldObject* object);
void sub_81398FC(FieldManager* fieldManager, FieldObject* object);
void sub_813993C(FieldManager* fieldManager, FieldObject* object);
void sub_8139970(FieldManager* fieldManager, FieldObject* object);
void sub_8139988(FieldManager* fieldManager, FieldObject* object);
void sub_81399C4(FieldManager* fieldManager, FieldObject* object);
void sub_8139A04(FieldManager* fieldManager, FieldObject* object);
void sub_8139A38(FieldManager* fieldManager, FieldObject* object);
void sub_8139A6C(FieldManager* fieldManager, FieldObject* object);
void sub_8139AA0(FieldMonster* monster);
void sub_8139BB0(s16* values, FieldObject* object, u16 flags, u16 offset);
void sub_8139CAC(s16* values, FieldObject* object, u16 flags, u16 offset);
void sub_8139D44(s16* values, FieldObject* object, u16 flags, u16 offset);
s8 sub_8139E88(FieldManager* fieldManager, FieldObject* object, int margin);
s8 sub_8139F08(FieldManager* fieldManager, FieldObject* object, int margin);
u8 sub_8139FB0(FieldManager* fieldManager, FieldObject* object, u16 flags, u16 offset, u16 mode);
u8 sub_813A068(FieldManager* fieldManager, FieldObject* object, s32 x, s32 y, s32 z, u8 arg5,
               u16* arg6);
u8 sub_813A1A4(FieldObject* object, FieldObject* other);
void sub_813A284(FieldObject* object, s32 x, s32 y, s32 speed, bool relative);
void sub_813A394(FieldObject* object, s32 z, s32 speed, bool relative);
void sub_813A44C(FieldObject* object, s32 x, s32 y, s32 z, s32 speed, bool relative);
s8 sub_813A5C8(FieldObject* object, u16 distance, s32 speed);
s8 sub_813A818(FieldObject* object, u16 distance, s32 speed);
s8 sub_813AA5C(FieldManager* fieldManager, FieldObject* object, FieldObject* other, u16 distance,
               u16 speed, s8 arg5, s8 arg6, u16 flags, u16 offset);
s8 sub_813AC5C(FieldManager* fieldManager, FieldObject* object, FieldObject* other, u16 distance,
               u16 speed, s8 arg5, s8 arg6, u16 flags, u16 offset);
bool8 sub_813ADF0(FieldObject* object);
u8 sub_813AEAC(FieldObject* object, FieldObject* other, u16 distance, s8 arg3, s8 arg4, u16 flags,
               u16 offset);
void sub_813AF94(FieldObject* object, s8 (*move)(FieldObject* object, u16 distance, s32 speed));
bool8 sub_813B040(s16* bounds, FieldObject* object, FieldObject* other);
s32 sub_813B138(FieldObject* object, FieldObject* other);
s32 sub_813B178(FieldObject* object, FieldObject* other);
void sub_813B1A4(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813B1E8(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813B224(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813B2C0(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813B2E0(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813B300(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813B320(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813B340(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813B360(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813B380(FieldManager* fieldManager, FieldObject* object);
void sub_813B394(FieldObject* object, s32 z, u16 speed, bool relative, s32 height);
bool8 sub_813B428(FieldObject* object);
void sub_813B458(FieldObject* object, s32 velocityZ, s32 gravity);
bool8 sub_813B474(FieldObject* object);
bool8 sub_813B4C4(FieldObject* object);
bool8 sub_813B514(FieldObject* object);
bool8 sub_813B564(FieldObject* object);
bool8 sub_813B5B4(FieldObject* object);
bool8 sub_813B614(FieldObject* object);
bool8 sub_813B650(FieldObject* object);
bool8 sub_813B6A0(FieldObject* object);
void sub_813B6DC(FieldObject* object, s32 z, u16 time, bool relative);
bool8 sub_813B748(FieldObject* object);
void sub_813B798(FieldObject* object, s32 x, s32 y, u16 time, bool relative);
bool8 sub_813B844(FieldObject* object, FieldObject* other);
bool8 sub_813B878(FieldObject* object, FieldObject* other);
bool8 sub_813B8A8(FieldObject* object, FieldObject* other);
void sub_813B9B4(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813BA0C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813BA80(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813BAF0(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813BB60(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
u8 sub_813B920(FieldManager* fieldManager, s32 x, s32 y, s32 z, s32 height, u8 arg5, u16* arg6);
void sub_813BBB8(s32* vector, s32* result);
void sub_813BC14(s32* vector, s32* result);
void sub_813BC58(s32* vector, s32* result);
void sub_813BC6C(s32* vector, s32* result);
void sub_813BC7C(s32* vector, s32* result);
void sub_813BCE4(s32* vector, s32* result);
void sub_813BD38(s32* vector, s32* result);
void sub_813BDC4(s32* vector, s32* result);
s32 sub_813BE2C(s32* vector);
s32 sub_813BE60(s32* vector);
void sub_813BE88(s32* vector, s32* other, s32* result);
s32 sub_813BEBC(s32* vector, s32* other);
s32 sub_813BEDC(s32* vector, s32* other);
void sub_813BEF0(s32* vector, s32 factor, s32* result);
void sub_813BF04(s32* vector, s32 factor, s32* result);
void sub_813BF14(s32* vector, s32* other, s32* result);
void sub_813BF34(s32* vector, s32* other, s32* result);
void sub_813BF4C(s32* vector, s32* other, s32* result);
void sub_813BF6C(s32* vector, s32* other, s32* result);
void sub_813BF84(s32 x, s32 y, s32 z, s32* result);
void sub_813BF8C(s32 x, s32 y, s32* result);
void sub_813BF94(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813C034(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813C1C0(FieldObject* object, FieldObject* other, u8 absolute, s32* result);
void sub_813C368(FieldManager* fieldManager, FieldObject* object);
void sub_813C390(FieldManager* fieldManager, FieldObject* object);
void sub_813C394(FieldManager* fieldManager, FieldObject* object);
void sub_813C3C8(FieldManager* fieldManager, FieldObject* object);
void sub_813C420(FieldManager* fieldManager, FieldObject* object);
void sub_813C480(FieldManager* fieldManager, FieldObject* object);
void sub_813C484(FieldManager* fieldManager, FieldObject* object);
void sub_813C498(FieldManager* fieldManager, FieldObject* object);
void sub_813C4AC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813C57C(FieldManager* fieldManager, FieldObject* object);
void sub_813C5FC(FieldManager* fieldManager, FieldObject* object);
void sub_813C69C(FieldManager* fieldManager, FieldObject* object);
void sub_813C6E4(FieldManager* fieldManager, FieldObject* object);
void sub_813C72C(FieldManager* fieldManager, FieldObject* object);
void sub_813C758(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813C810(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813C7D8(FieldManager* fieldManager, FieldObject* object);
void sub_813C88C(FieldManager* fieldManager, FieldObject* object);
void sub_813C8D4(FieldManager* fieldManager, FieldObject* object);
void sub_813C988(FieldManager* fieldManager, FieldObject* object);
void sub_813CAEC(FieldManager* fieldManager, FieldObject* object);
void sub_813CBEC(FieldManager* fieldManager, FieldObject* object);
void sub_813CDB8(FieldManager* fieldManager, FieldObject* object);
void sub_813CE8C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813D048(FieldManager* fieldManager, FieldObject* object);
void sub_813D0F0(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813D204(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813D284(FieldManager* fieldManager, FieldObject* object);
void sub_813D3A0(FieldManager* fieldManager, FieldObject* object);
void sub_813D514(FieldManager* fieldManager, FieldObject* object);
void sub_813D570(FieldManager* fieldManager, FieldObject* object);
void sub_813D5B8(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813D64C(FieldManager* fieldManager, FieldObject* object);
void sub_813D6A8(FieldManager* fieldManager, FieldObject* object);
void sub_813D6FC(FieldManager* fieldManager, FieldObject* object);
void sub_813D74C(FieldManager* fieldManager, FieldObject* object);
void sub_813D778(FieldManager* fieldManager, FieldObject* object);
void sub_813D7F8(FieldManager* fieldManager, FieldObject* object);
void sub_813D850(FieldManager* fieldManager, FieldObject* object);
void sub_813D8A0(FieldManager* fieldManager, FieldObject* object);
void sub_813D8CC(FieldManager* fieldManager, FieldObject* object);
void sub_813D91C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813D9D4(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813DA64(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813DC54(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813DD30(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813DE14(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813DEE4(FieldManager* fieldManager, FieldObject* object);
void sub_813DF58(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813DF88(FieldManager* fieldManager, FieldObject* object);
void sub_813DFA4(FieldManager* fieldManager, FieldObject* object);
void sub_813DFF0(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813DFF8(FieldManager* fieldManager, FieldObject* object);
void sub_813E05C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813E140(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813E20C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813E2A4(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813E338(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813E468(FieldManager* fieldManager, FieldObject* object);
void sub_813E504(FieldManager* fieldManager, FieldObject* object);
void sub_813E618(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813E738(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813E7CC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813E974(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813EBA8(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813F6CC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813F790(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813F85C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
u8 sub_813F954(FieldManager* fieldManager, FieldObject* object);
u8 sub_813F9DC(FieldManager* fieldManager, FieldObject* object, s32 floor, s32 ceiling, s32 top);
void sub_813FA68(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813FB44(FieldManager* fieldManager, FieldObject* object);
void sub_813FBE8(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813FDF4(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_813FEF4(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8140108(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8140200(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_81403BC(FieldManager* fieldManager, FieldObject* object);
void sub_81404F0(FieldManager* fieldManager, FieldObject* object);
void sub_81407A0(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8140840(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8140E58(FieldManager* fieldManager, FieldObject* object);
void sub_8140FAC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_81410D0(FieldManager* fieldManager, FieldObject* object);
void sub_81411BC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8141250(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8141370(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_814281C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8142880(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_81428FC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_81429BC(FieldObject* object);
u8 sub_8142A10(FieldObject* object, FieldObject* other);
void nullsub_8(FieldManager* fieldManager, FieldObject* object);
void sub_8142A70(FieldManager* fieldManager, FieldObject* object);
void sub_8142B4C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8142B88(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8142BCC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8142C18(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8142C88(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8142CF0(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
u8 sub_8142D10(FieldManager* fieldManager, FieldObject* object, FieldObject** target);
void sub_8142D6C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8142DB0(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
void sub_8142E28(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers);
}

#endif
