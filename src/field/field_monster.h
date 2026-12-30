#ifndef FIELD_MONSTER_H
#define FIELD_MONSTER_H

#include "event/event.h"
#include "field/field_object.h"

#pragma interface

class FieldObjectSubclass4 : public FieldObject {
  public:
    u32 field_33C_0 : 1;
    u32 field_33C_1 : 1;
    u32 field_33C_2 : 3;
    u32 field_33C_5 : 27;
    u8 pad_340[0x4];
    FieldObject* owner;

    FieldObjectSubclass4(int roomId, int index, u8 arg3, FieldObject* owner);
};

class FieldMonster : public FieldObject {
  public:
    u32 field_33C_0 : 1;
    u32 field_33C_1 : 2;
    u32 field_33C_3 : 1;
    u32 field_33C_4 : 3;
    u32 field_33C_7 : 1;
    u32 field_33D_0 : 3;
    u32 field_33D_3 : 1;
    u32 field_33D_4 : 4;
    u32 field_33E_0 : 2;
    u32 field_33E_2 : 1;
    u32 field_33E_3 : 1;
    u32 field_33E_4 : 1;
    u32 field_33E_5 : 3;
    u8 field_33F;
    s8 field_340;
    FieldObjectSubclass4* field_344;

    FieldMonster(int roomId, int index);
    void sub_804FFCC();
    void sub_8050078();
    void defeat();
    void survive();
    void sub_80503CC();

    virtual ~FieldMonster() {
        delete field_344;
    }
    void sub_80507E0() {
        CommonEvent::setFlag(CommonEvent::instance->fieldEngineFlags, 0,
                             (field_22C >> 10 & 0xFFF) + 0x960, 0);
        if (field_33E_4) {
            field_344->field_20C_0 = 1;
            showSprite();
        }
    }
    virtual void createSprite(u16* arg1, u16* arg2, void* arg3) {
        FieldObject::createSprite(arg1, arg2, arg3);
        if (field_344 != NULL) {
            field_344->createSprite(arg1, arg2, arg3);
        }
    }
    virtual void saveSpriteState() {
        FieldObject::saveSpriteState();
        if (field_344 != NULL) {
            field_344->saveSpriteState();
        }
    }
    virtual void method6(int arg) {
        FieldObject::method6(arg);
        if (field_344 != NULL) {
            field_344->method6(arg);
        }
    }
    virtual void method5() {
        FieldObject::method5();
        if (field_344 != NULL) {
            field_344->method5();
        }
    }
    virtual void showSprite() {
        FieldObject::showSprite();
        if (field_344 != NULL && field_344->field_20C_0) {
            field_344->showSprite();
        }
    }
    virtual void method8(s16 cameraX, s16 cameraY, FieldObject** objects) {
        FieldObject::method8(cameraX, cameraY, objects);
        if (field_344 != NULL) {
            field_344->method8(cameraX, cameraY, objects);
        }
    }
    virtual void method9() {
        FieldObject::method9();
        if (field_344 != NULL) {
            field_344->method9();
        }
    }
    virtual void updateFlicker() {
        FieldObject::updateFlicker();
        if (field_344 != NULL) {
            field_344->updateFlicker();
        }
    }
    virtual struct OamNode* method10(struct OamNode* oam, FieldObject** objects) {
        struct OamNode* result = FieldObject::method10(oam, objects);
        if (field_344 != NULL) {
            result = field_344->method10(oam, objects);
        }
        return result;
    }
    virtual void method11() {
        FieldObject::method11();
        if (field_344 != NULL) {
            field_344->method11();
        }
    }
    virtual void method12(FieldObject** others, int count, u8 flag) {
        FieldObject::method12(others, count, flag);
        if (field_344 != NULL) {
            field_344->method12(others, count, flag);
        }
    }
    virtual int method13() {
        int result = FieldObject::method13();
        if (field_344 != NULL) {
            result = field_344->method13();
        }
        return result;
    }
    virtual void method14(FieldObject** objects, u8 arg) {
        FieldObject::method14(objects, arg);
        if (field_344 != NULL) {
            field_344->method14(objects, arg);
        }
    }
};

extern "C" {
void sub_804FE68(FieldObject* object, FieldObject** objects);
}

#endif
