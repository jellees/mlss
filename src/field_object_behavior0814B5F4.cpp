#include "global.h"
#include "common.h"
#include "event/event.h"
#include "sprite.h"
#include "field/field.h"
#include "field/field_object.h"
#include "field/field_monster.h"
#include "field/field_player_character.h"
#include "field_object_behavior0814B5F4.h"
#include "random.h"

// dword_3001038 points to the IWRAM copy of the routines at loc_8198220: the square root, followed
// by the signed division (loc_819832C).
#define DIVIDE                                                     \
    ((int (*)(int, int))((u8*)dword_3001038                        \
                         + ((u8*)&loc_819832C - (u8*)&loc_8198220)))

#define DIRECTION_ANIMATION(object) \
    byte_83A05EC[(object)->field_214_18 * 16 + (object)->direction + 8]

BEHAVIOR(sub_814B5F4) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    sub_8139AA0((FieldMonster*)object);
    object->field_20C_10 = 0;
    object->script.field_184 = object->x;
    object->script.field_188 = object->y;
    object->script.field_18C = object->z;
    object->script.field_190 = object->height;
    sub_814B4C8(fieldManager, object, 0);
    object->script.behavior = sub_813B380;
    object->script.field_178 = sub_81DD77C(4, genrand_int32());
}

HANDLER(sub_814B67C) {
    u8* data = (u8*)object->script.field_158[0];
    u16 index = object->script.field_178;
    object->script.field_17A = data[index + 80];
    object->setSpriteActive(0);
    object->field_20C_18 = 0;
    handlers->field_0 = sub_813B1E8;
    handlers->field_C = handlers->field_4;
}

HANDLER(sub_814B6CC) {
    u16* data = (u16*)object->script.field_158[0];

    object->field_2C4 = object->z + object->height;
    object->field_2D4 = object->script.field_18C + object->script.field_190;
    object->field_2DC = data[object->script.field_178 + 34];
    object->script.field_17C = 1;
    handlers->field_0 = sub_814A428;
}

HANDLER(sub_814B730) {
    u16* data = (u16*)object->script.field_158[0];

    object->field_2C4 = object->z + object->height;
    object->field_2D4 = object->z + object->height - 0x3000;
    object->field_2DC = data[object->script.field_178 + 34];
        object->field_214_0 = 4;
    handlers->field_0 = sub_814B7A4;
    handlers->field_4 = sub_814A184;
}

HANDLER(sub_814B7A4) {
    if (object->sprite->animationComplete)     if (object->sprite->animationComplete) object->field_214_0 = 0;
    s32 newHeight = object->height - object->field_2DC;
    object->height = newHeight;
    if (object->field_24_15 || object->z + newHeight <= object->field_2D4) {
        handlers->field_0 = handlers->field_4;
    }
}

HANDLER(sub_814B804) {
    if (object->sprite->frame == 2) {
                object->field_214_0 = 5;
    }
    if (!sub_813B5B4(object)) {
        handlers->field_0 = sub_814A0A4;
    }
}

HANDLER(sub_814B848) {
    object->field_20C_18 = 1;
    handlers->field_0 = sub_8149EF4;
    handlers->field_0(fieldManager, object, handlers);
}

HANDLER(sub_814B86C) {
        object->field_214_0 = 0;
    object->setSpriteActive(0);
    object->sub_8047F60(object->script.field_184, object->script.field_188,
                        object->script.field_18C + object->script.field_190, 0, 0);
    handlers->field_0 = sub_814BD08;
}

BEHAVIOR(sub_814B8C8) {
    ((FieldMonster*)object)->field_33E_4 = 0;
    object->script.field_184 = object->x;
    object->script.field_188 = object->y;
    object->script.field_18C = object->z;
    object->script.field_190 = object->height;
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_814B86C;
    object->script.handlers.field_4 = NULL;
}

HANDLER(sub_814B92C) {
    if (object->sprite->frame == 2) {
                object->field_214_0 = 5;
    }
    sub_813B748(object);
    if (!sub_813B6A0(object)) {
                            object->script.field_180_2 = 0;
        handlers->field_0 = sub_814BD90;
    }
}

HANDLER(sub_814B988) {
    s16 bounds[8];

    if (object->sprite->animationComplete) {
                object->field_214_0 = 0;
    }
    s32 newHeight = object->height - object->field_2DC;
    object->height = newHeight;
    if (object->field_24_15) {
        if (sub_8149AC8(fieldManager, object)) {
            handlers->field_0 = sub_814998C;
        } else {
            handlers->field_0 = sub_814BA70;
        }
    } else if (object->z + newHeight <= object->field_2D4) {
        handlers->field_0 = sub_814BDFC;
    }
}

HANDLER(sub_814BA10) {
    if (object->sprite->frame == 2 && object->sprite->frameTicksLeft <= object->sprite->speed) {
                object->field_214_0 = 5;
    }
    sub_813B564(object);
    if (!sub_813B6A0(object)) {
        handlers->field_0 = sub_81498DC;
    }
}

HANDLER(sub_814BA70) {
    sub_813A5C8(object, 64, 0x200);
    sub_813B6DC(object, 0x6C00, 0, 1);
        object->field_214_0 = 4;
    object->script.field_17E_0 = 0;
    object->script.field_17E_1 = 1;
    handlers->field_0 = sub_814BA10;
}

BEHAVIOR(sub_814BAC8) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    sub_81387C8(object, 0);
    sub_8139030(object, 0);
    object->sprite->frame = 0;
    object->sprite->speed = 32;
    object->script.behavior = sub_814979C;
    object->script.handlers.field_0 = sub_814BA70;
}

HANDLER(sub_814BB24) {
    if (object->sprite->frame == 2) {
                object->field_214_0 = 5;
    }
    sub_813B748(object);
    if (!sub_813B6A0(object)) {
                            object->script.field_180_2 = 0;
        handlers->field_0 = sub_814BE1C;
    }
}

HANDLER(sub_814BB80) {
    s16 bounds[8];
    u8 brother;

    if (object->sprite->animationComplete) {
        object->field_214_0 = 0;
    }
    object->height -= (s16)object->field_2DC;
    if (object->field_24_15 != 0) {
        if (object->script.field_180_0 && object->script.field_180_1 && sub_80FBD44(fieldManager, &brother)) {
            handlers->field_0 = sub_8149660;
        } else {
            handlers->field_0 = sub_814BC68;
        }
    } else if (object->z + object->height > object->field_2D4) {
        return;
    } else {
        handlers->field_0 = sub_814BE88;
    }
}
HANDLER(sub_814BC1C) {
    if (object->sprite->frame == 2) {
                object->field_214_0 = 5;
    }
    sub_813B564(object);
    if (!sub_813B6A0(object)) {
        handlers->field_0 = sub_81494F4;
    }
}

HANDLER(sub_814BC68) {
    sub_813A5C8(object, 64, 0x200);
    sub_813B6DC(object, 0x6C00, 0, 1);
        object->field_214_0 = 4;
    object->script.field_17E_0 = 0;
    object->script.field_17E_1 = 1;
    handlers->field_0 = sub_814BC1C;
}

BEHAVIOR(sub_814BCC0) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    sub_8139AA0((FieldMonster*)object);
    object->script.field_17C = 0;
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_8148E98;
}

HANDLER(sub_814BD08) {
    s16 bounds[8];
    u8 brother;

    if (!sub_80FBD44(fieldManager, &brother)) {
        return;
    }
    FieldObject* target = *(FieldObject**)((brother << 2) + 40 + (u8*)fieldManager);
    sub_8139BB0(bounds, object, 34, 0);
    s32 height = DIVIDE(object->z + object->height, 256) << 16;
    if (!sub_80FBDE0(bounds, target, (height + 0x200000) >> 16, (height + 0xFFE00000) >> 16)) {
        return;
    }
    handlers->field_0 = sub_8149B80;
}

HANDLER(sub_814BD90) {
    object->field_2C4 = object->z + object->height;
    object->field_2D4 = fieldManager->leader->z + fieldManager->leader->height;
    object->field_2DC = 0x300;
        object->field_214_0 = 4;
    object->script.field_17E_0 = 0;
    object->script.field_17E_1 = 1;
    handlers->field_0 = sub_814BEA8;
}

HANDLER(sub_814BDFC) {
    object->script.field_17E_0 = 0;
    object->script.field_17E_1 = 1;
    handlers->field_0 = sub_814BF28;
}

HANDLER(sub_814BE1C) {
    object->field_2C4 = object->z + object->height;
    object->field_2D4 = fieldManager->leader->z + fieldManager->leader->height;
    object->field_2DC = 0x300;
        object->field_214_0 = 4;
    object->script.field_17E_0 = 0;
    object->script.field_17E_1 = 1;
    handlers->field_0 = sub_814BFCC;
}

HANDLER(sub_814BE88) {
    object->script.field_17E_0 = 0;
    object->script.field_17E_1 = 1;
    handlers->field_0 = sub_81495A4;
}

HANDLER(sub_814BEA8) {
    if (object->sprite->animationComplete) {
        object->field_214_0 = 0;
    }
    object->height -= (s16)object->field_2DC;
    if (object->field_24_15 == 0 && object->z + object->height > object->field_2D4) {
        return;
    }
    if (object->script.field_180_0) {
        if (object->script.field_180_1) {
            handlers->field_0 = sub_814998C;
        } else {
            handlers->field_0 = sub_814BA70;
        }
    } else {
        handlers->field_0 = sub_814BA70;
    }
}

HANDLER(sub_814BF28) {
    object->height -= (s16)object->field_2DC;
    if (object->field_24_15 != 0) {
        if (sub_8149AC8(fieldManager, object)) {
            handlers->field_0 = sub_814998C;
        } else {
            handlers->field_0 = sub_814BA70;
        }
        return;
    }
    u8 brother[4];
    if (!sub_80FBD44(fieldManager, brother)) {
        object->script.field_180_0 = 0;
        return;
    }
    FieldObject* target = *(fieldManager->objects + brother[0]);
    if (object->z + object->height > target->z + target->height + 0x2D00) {
        return;
    }
    if (sub_8149AC8(fieldManager, object)) {
        handlers->field_0 = sub_814998C;
    } else {
        handlers->field_0 = sub_814BA70;
    }
}

HANDLER(sub_814BFCC) {
    if (object->sprite->animationComplete) {
        object->field_214_0 = 0;
    }
    object->height -= (s16)object->field_2DC;
    if (object->field_24_15 == 0 && object->z + object->height > object->field_2D4) {
        return;
    }
    if (object->script.field_180_0) {
        if (object->script.field_180_1) {
            handlers->field_0 = sub_8149660;
        } else {
            handlers->field_0 = sub_814BC68;
        }
    } else {
        handlers->field_0 = sub_814BC68;
    }
}

// Not matching yet. The writes to the field_20C bits differ, and the draft is 8 bytes too long.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_814C04C.s\"");
#else
void sub_814C04C(FieldObject* object) {
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;

    child->sub_8047F60(object->x, object->y, object->z, 0, 0);
    child->field_20C_18 = 0;
    child->field_20C_11 = 1;
    child->field_20C_10 = 0;
    child->collidesWithObjects = 0;
    child->field_20C_13 = 0;
    child->field_20C_14 = 0;
    child->field_20C_15 |= 1;
    child->field_20C_26 = 1;
}
#endif

HANDLER(sub_814C0CC) {
    s16* work = object->script.field_A8.work;
    s16 distance = work[sub_81DD77C(2, genrand_int32()) + 24];
    s16 speed = work[sub_81DD77C(4, genrand_int32())];
    sub_813A5C8(object, distance, speed);
    object->sprite->speed = work[sub_81DD77C(4, genrand_int32()) + 4];
    object->sub_8047154(DIRECTION_ANIMATION(object), 0);
    object->field_214_0 = 3;
    if (object->velocityX | object->velocityY) {
        object->angle = (u32)(sub_80E9594((s16)object->velocityX, (s16)object->velocityY) + 16) >> 8;
    } else {
        object->angle = 0xFF;
    }
    handlers->field_0 = sub_814C1AC;
}

HANDLER(sub_814C1AC) {
    s16 bounds[8];
    u8 brother[4];
    FieldObject* target;
    FieldObjectEvent* script = &object->script;
    s32* field158 = script->field_158;
    if (sub_80FBD44(fieldManager, brother)) {
        target = *(fieldManager->objects + brother[0]);
        u8* data = (u8*)field158[0];
        u8* data40 = data + 40;
        bounds[0] = (s8)data40[0] << 4;
        bounds[2] = (s8)data[41] << 4;
        bounds[4] = (s8)data[42] << 4;
        bounds[1] = (s8)data[43] << 4;
        bounds[3] = (s8)data[44] << 4;
        bounds[5] = (s8)data[45] << 4;
        if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
            handlers->field_0 = sub_814C5C4;
            return;
        }
    }
    if (sub_813B564(object)) {
        return;
    }
    if (sub_8139E88(fieldManager, object, 0) != -1) {
        handlers->field_0 = sub_814C298;
    } else {
        handlers->field_0 = sub_814C0CC;
    }
}

HANDLER(sub_814C298) {
    s32 dx;
    s32 dy;
    u8 brother;
    FieldObject* target;
    FieldObjectEvent* script = &object->script;
    s16* work = object->script.field_A8.work;
    brother = sub_80FBD44(fieldManager, &brother) ? brother : fieldManager->field_208_1;
    target = *(fieldManager->objects + brother);
    if (script->field_17E_2 || script->field_17E_3) {
        u32 random = genrand_int32();
        if (sub_81DD77C(10000, random) & 1) {
            dx = object->x;
            dy = target->y;
        } else {
            dx = target->x;
            dy = object->y;
        }
        dx -= object->x;
        dy -= object->y;
    } else {
        s32 absDx = target->x - object->x;
        if (absDx < 0) {
            absDx = -absDx;
        }
        s32 absDy = target->y - object->y;
        if (absDy < 0) {
            absDy = -absDy;
        }
        if (absDx >= absDy) {
            dx = target->x;
            dy = object->y;
        } else {
            dx = object->x;
            dy = target->y;
        }
        dx = DIVIDE(dx - object->x, 2);
        dy = DIVIDE(dy - object->y, 2);
    }
    script->field_17E_2 = 0;
    script->field_17E_3 = 0;
    {
        u16 speed = ((u16*)(script->field_158[0]))[sub_81DD77C(2, genrand_int32()) + 17];
        sub_813A284(object, dx, dy, speed, true);
        object->sprite->speed = work[sub_81DD77C(4, genrand_int32()) + 4];
        object->sub_8047154(DIRECTION_ANIMATION(object), 0);
        object->field_214_0 = 3;
        u32 angle;
        if (object->velocityX | object->velocityY) {
            angle = (u32)(sub_80E9594((s16)object->velocityX, (s16)object->velocityY) + 16) >> 8;
        } else {
            angle = 0xFF;
        }
        object->angle = (u8)angle;
    }
    handlers->field_0 = sub_814C47C;
}

HANDLER(sub_814C47C) {
    s16 bounds[8];
    u8 brother[4];
    FieldObject* target;
    FieldObjectEvent* script = &object->script;
    if (sub_80FBD44(fieldManager, brother)) {
        target = *(fieldManager->objects + brother[0]);
        u8* data = (u8*)script->field_158[0];
        u8* data40 = data + 40;
        bounds[0] = (s8)data40[0] << 4;
        bounds[2] = (s8)data[41] << 4;
        bounds[4] = (s8)data[42] << 4;
        bounds[1] = (s8)data[43] << 4;
        bounds[3] = (s8)data[44] << 4;
        bounds[5] = (s8)data[45] << 4;
        if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
            object->field_20C_10 = 0;
            handlers->field_0 = sub_814C5C4;
            return;
        }
    }
    if (object->field_4C_11 & 0xA) {
        script->field_17E_2 = 1;
    }
    if (object->field_4C_11 & 0x5) {
        script->field_17E_3 = 1;
    }
    if (script->field_17E_2 || script->field_17E_3) {
        handlers->field_0 = sub_814C0CC;
    } else if (sub_813B650(object) == 0) {
        if (sub_8139E88(fieldManager, object, 0) != -1) {
            handlers->field_0 = sub_814C298;
        } else {
            handlers->field_0 = sub_814C0CC;
        }
    }
}

// Not matching yet. Two instructions differ, and the draft is 4 bytes too long.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_814C5C4.s\"");
#else
HANDLER(sub_814C5C4) {
    FieldObjectEvent* script = &object->script;
    u8 brother;
    FieldObject* other;
    FieldManager* manager = fieldManager;
    brother = sub_80FBD44(manager, &brother) ? brother : manager->field_208_1;
    other = *(manager->objects + brother);
    object->sub_804790C(40);
    s32 dx = other->x - object->x;
    s32 dy = other->y - object->y;
    s32 absDx = dx < 0 ? -dx : dx;
    s32 absDy = dy < 0 ? -dy : dy;
    if (absDx > absDy) {
        object->direction = dx < 0 ? 6 : 2;
    } else {
        object->direction = dy < 0 ? 0 : 4;
    }
    object->sub_8047154(DIVIDE(object->direction, 2) + 4, 0);
    object->field_214_0 = 1;
    dx = other->x - object->x;
    dy = other->y - object->y;
    if (dx | dy) {
        object->angle = (u32)(sub_80E9594(dx, dy) + 16) >> 8;
    } else {
        object->angle = 0xFF;
    }
    script->field_17A = 6;
    script->field_17C = 4;
    handlers->field_0 = sub_814C6F8;
}
#endif

// Not matching yet. The register allocation and the order of the last blocks differ.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_814C6F8.s\"");
#else
HANDLER(sub_814C6F8) {
    u8 brother;
    FieldObject* other;
    FieldObjectEvent* script = &object->script;
    brother = sub_80FBD44(fieldManager, &brother) ? brother : fieldManager->field_208_1;
    other = *(fieldManager->objects + brother);
    if (script->field_17C != 12) {
        s32 dx = other->x - object->x;
        s32 dy = other->y - object->y;
        s32 absDx = dx < 0 ? -dx : dx;
        s32 absDy = dy < 0 ? -dy : dy;
        if (absDx > absDy) {
            object->direction = dx < 0 ? 6 : 2;
        } else {
            object->direction = dy < 0 ? 0 : 4;
        }
        object->previousDirection = object->direction;
    }
    if (script->field_17C == 4 && object->sprite->frame == 1
        && object->sprite->frameTicksLeft <= (s8)object->sprite->speed) {
        s32 random = sub_81DD77C(100, genrand_int32());
        u8* data = (u8*)script->field_158[0];
        s32 value;
        if (random < (u32)(s8)data[52]) {
            value = (s8)data[55];
            script->field_17A = value;
        } else {
            value = (s8)data[54];
            script->field_17A = value;
        }
        script->field_178 = value;
        object->sub_8047154(DIVIDE(object->direction, 2) + 8, 0);
        object->sprite->speed = data[sub_81DD77C(2, genrand_int32()) + 46];
        script->field_17C = 8;
        return;
    }
    if (object->sprite->animationComplete && script->field_17C == 8) {
        script->field_17A--;
        if (script->field_17A == 0) {
            if (script->field_178 == (s8)((u8*)script->field_158[0])[55]) {
                object->sprite->animation = 12;
                sprite_set_animation(object->sprite, object->sprite->animation, -1, NULL, 0);
                script->field_17C = 12;
                return;
            }
            object->sub_8047154(DIVIDE(object->direction, 2) + 12, 0);
            script->field_17C = 12;
            return;
        }
        return;
    }
    if (object->sprite->animation == 12) {
        if (script->field_17C == 12 && object->sprite->frame == 2
            && object->sprite->frameTicksLeft <= (s8)object->sprite->speed) {
            handlers->field_0 = sub_814CC84;
        }
    }
    if (script->field_17C == 12 && object->sprite->frame == 1
        && object->sprite->frameTicksLeft <= (s8)object->sprite->speed) {
        object->sprite->field_12_0 = 0;
        object->sprite->animationEndAction = 1;
        handlers->field_0 = sub_814C9E8;
        return;
    }
    if (object->sprite->animation == 12 && script->field_17C == 12
        && object->sprite->frame == 2
        && object->sprite->frameTicksLeft <= (s8)object->sprite->speed) {
        handlers->field_0 = sub_814CC84;
    }
}
#endif

HANDLER(sub_814C9E8) {
    // Possible fake match: bounds[8] is unused; it reserves the ROM's 24-byte stack frame.
    s16 bounds[8];
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    u8 directionByte = DIRECTION_ANIMATION(object);
    u16 picked = ((u16*)object->script.field_158[0])[sub_81DD77C(2, genrand_int32()) + 24];
    object->field_20C_10 = 0;
    switch (directionByte) {
    case 0:
        child->velocityX = 0;
        child->velocityY = -picked;
        break;
    case 1:
        child->velocityX = picked;
        child->velocityY = 0;
        break;
    case 2:
        child->velocityX = 0;
        child->velocityY = picked;
        break;
    case 3:
        child->velocityX = -picked;
        child->velocityY = 0;
        break;
    default:
        return;
    }
    child->sub_804776C(1);
    child->setSpriteActive(1);
    s32 newX = object->x;
    s32 newY = object->y;
    switch (directionByte) {
    case 0:
        newY -= 0x100;
        break;
    case 1:
        newX += 0x1500;
        break;
    case 2:
        newY += 0x800;
        break;
    case 3:
        newX -= 0x1500;
        break;
    default:
        break;
    }
    s32 newHeight = object->z + 0x600;
    newHeight += object->height;
    child->sub_8047F60(newX, newY, newHeight, 1, 0);
    child->field_278 = 0x800;
    child->field_272 = 0x800;
    child->field_27A = 0x800;
    child->field_274 = 0x800;
    child->field_27C = 0x800;
    child->field_276 = 0x800;
    sprite_set_animation(child->sprite, 13, -1, NULL, 0);
    object->sprite->animationEndAction = 1;
    handlers->field_0 = sub_814CB90;
}

HANDLER(sub_814CB90) {
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    DIVIDE(object->field_282, 2);
    if (object->sprite->animationComplete) {
        object->field_214_0 = 0;
    }
    child->x += (s16)child->velocityX;
    child->y += (s16)child->velocityY;
    if (child->field_214_21 || (u8)child->method13() || child->field_24_15 != 0
        || !(child->field_20C_0 && child->spriteActive)) {
        object->field_20C_10 = 1;
        child->sub_804776C(0);
        child->setSpriteActive(0);
        handlers->field_0 = handlers->field_4;
    }
}

HANDLER(sub_814CC84) {
    FieldObjectEvent* script = &object->script;
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    object->field_20C_10 = 0;
    child->sub_804776C(1);
    child->setSpriteActive(1);
    s32 newX;
    if (object->sprite->hFlip) {
        newX = object->x - 0x300;
    } else {
        newX = object->x + 0x300;
    }
    s32 newY = object->y;
    s32 newHeight = object->z + 0x1900;
    newHeight += object->height;
    child->sub_8047F60(newX, newY, newHeight, 1, 0);
    child->field_278 = 0x1000;
    child->field_272 = 0x1000;
    child->field_27A = 0xA00;
    child->field_274 = 0xA00;
    child->field_27C = 0x800;
    child->field_276 = 0x800;
    child->field_2DC = ((u16*)script->field_158[0])[sub_81DD77C(2, genrand_int32()) + 28];
    object->sprite->animationEndAction = 1;
    sprite_set_animation(child->sprite, 14, -1, NULL, 0);
    object->field_20C_18 = 1;
    handlers->field_0 = sub_814CDAC;
}

HANDLER(sub_814CDAC) {
    FieldObjectEvent* script = &object->script;
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    s32 leaderSum = fieldManager->leader->z + fieldManager->leader->height;
    s32 followerSum = fieldManager->follower->z + fieldManager->follower->height;
    FieldPlayerCharacter* target = fieldManager->follower;
    if (leaderSum >= followerSum) {
        target = fieldManager->leader;
    }
    child->height += (s16)child->field_2DC;
    if (object->sprite->frame > 4
        && object->sprite->frameTicksLeft - object->sprite->speed <= 0) {
        object->sprite->frame = 6;
        object->field_214_0 = 0;
    }
    if (child->field_214_21 || child->field_24_11
        || !(child->field_20C_0 && child->spriteActive)
        || child->z + child->height >= target->z + target->height + 0xF000
        || child->field_52 < 0 || child->field_52 > 0x9F) {
        child->setSpriteActive(0);
        script->field_17A = ((u8*)script->field_158[0])[sub_81DD77C(2, genrand_int32()) + 60];
        object->field_214_0 = 0;
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_814CEE8;
    }
}

HANDLER(sub_814CEE8) {
    FieldObjectEvent* script = &object->script;
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    u8 brother[4];
    s32 newHeight;
    if (sub_80FBD44(fieldManager, brother)) {
        FieldObject* target = *(fieldManager->objects + brother[0]);
        s32 cellX = (target->x + (s16)target->velocityX * 24) / 0x1000;
        s32 cellY = (target->y + (s16)target->velocityY * 24) / 0x1000;
        s32 floor, ceiling, top;
        object->sub_80457E8(cellX, cellY, &floor, &ceiling, &top);
        if (floor == 0x7FFFFFFF || (ceiling != 0x7FFFFFFF && top == 0x7FFFFFFF)) {
            child->x = target->x - (s16)target->velocityX * 24;
            child->y = target->y - (s16)target->velocityY * 24;
        } else {
            child->x = target->x + (s16)target->velocityX * 24;
            child->y = target->y + (s16)target->velocityY * 24;
        }
        child->z = target->z;
        newHeight = 0xF000;
    } else {
        child->x = object->x + 0x2000;
        child->y = object->y;
        child->z = object->z;
        newHeight = object->height + 0xF000;
    }
    child->height = newHeight;
    child->setSpriteActive(1);
    child->gravity = ((u16*)script->field_158[0])[sub_81DD77C(2, genrand_int32()) + 31];
    child->field_2DC = ((u8*)script->field_158[0])[sub_81DD77C(2, genrand_int32()) + 66];
    handlers->field_0 = sub_814D068;
}

HANDLER(sub_814D068) {
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    if (child->field_20C_0) {
        child->height -= child->gravity;
        child->gravity += (s16)child->field_2DC;
        if (child->height <= 0) {
            child->height = 0;
            child->sub_804776C(0);
            child->startFlicker(FIELD_OBJECT_FLICKER_OUT);
        }
    } else if (child->flickerMode == FIELD_OBJECT_FLICKER_NONE) {
        object->field_20C_10 = 1;
        child->x = object->x;
        child->y = object->y;
        child->z = object->z;
        child->height = object->height;
        child->flickerMode = FIELD_OBJECT_FLICKER_NONE;
        object->field_2DC = 0;
        object->field_20C_18 = 0;
        child->setSpriteActive(0);
        handlers->field_0 = handlers->field_8;
    }
}

HANDLER(sub_814D13C) {
    ((FieldMonster*)object)->field_33E_4 = 0;
    sub_814D968(object);
    sprite_set_animation(object->sprite, 9, -1, NULL, 0);
    object->sub_8046A90(2, 0, 16, 1);
    object->sub_8046B30(2, 0, 16, 1);
    object->sub_8046D18();
    object->sub_80479A8();
    object->sub_8047994();
    object->setSpriteActive(0);
    object->field_20C_7 = 0;
    object->collidesWithBrothers = 0;
    object->blocksBrothers = 0;
    object->field_20C_10 = 0;
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_814D1F8;
}

// Not matching yet. Only the place where the constant 256 is loaded differs.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_814D1F8.s\"");
#else
HANDLER(sub_814D1F8) {
    u16 speed;
    s16 bounds[8];
    u8 brother;
    if (!sub_80FBD44(fieldManager, &brother)) {
        return;
    }
    FieldObject* target = *(fieldManager->objects + brother);
    sub_8139BB0(bounds, object, 34, 16);
    if (!sub_80FBDE0(bounds, target, 0x7fff, 0)) {
        return;
    }
    object->setSpriteActive(1);
    speed = ((s8*)object->script.field_158[0])[sub_81DD77C(4, genrand_int32()) + 32];
    u16 targetSpeed = 256;
    object->sub_8046A90(2, 0, targetSpeed, speed);
    object->sub_8046B30(2, 0, targetSpeed, speed);
    object->sub_8046D18();
    handlers->field_0 = sub_814D298;
}
#endif

HANDLER(sub_814D298) {
    FieldObjectEvent* script = &object->script;
    if (!object->sub_8047A3C()) {
        object->sub_80479A8();
        script->field_17E_2 = 1;
    }
    if (!object->sub_8047A1C()) {
        object->sub_8047994();
        script->field_17E_3 = 1;
    }
    u8 a = script->field_17E_2;
    u8 b = script->field_17E_3;
    if (b & a) {
        object->blocksBrothers = 1;
        object->collidesWithBrothers = 1;
        object->field_20C_7 = 1;
        object->field_20C_10 = 1;
        script->field_17E_3 = 0;
        script->field_17E_2 = 0;
        object->field_272 = 0xE00;
        object->field_274 = 0x100;
        object->field_276 = 0x800;
        handlers->field_0 = sub_814D35C;
    }
}

// Not matching yet. Only the register allocation differs.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_814D35C.s\"");
#else
HANDLER(sub_814D35C) {
    s16* work = object->script.field_A8.work;
    FieldObjectEvent* script = &object->script;
    s16 bounds[8];
    FieldObject* target;
    if (!fieldManager->objects[0]->field_20C_0 || !fieldManager->objects[1]->field_20C_0) {
        object->sub_804173C(0, 14, 2, 8);
        handlers->field_0 = sub_814DC6C;
        return;
    }
    switch (sub_8139E88(fieldManager, object, 0)) {
    case -1:
        target = fieldManager->leader;
        sub_8139BB0(bounds, object, 40, 8);
        bounds[0] = -bounds[0];
        bounds[3] = -bounds[3];
        if (!sub_80FBB50(bounds, object, target, 0x7fff, 0)) {
            return;
        }
        break;
    case 0:
    case 2:
        target = fieldManager->objects[0];
        break;
    case 1:
        target = fieldManager->objects[1];
        break;
    }
    u8 chance = ((u8*)script->field_158[0])[sub_81DD77C(2, genrand_int32()) + 36];
    if (sub_81DD77C(0x3e9, genrand_int32()) <= chance * 10) {
        s16 speed = work[sub_81DD77C(4, genrand_int32())];
        sub_813A284(object, target->x, target->y, speed, false);
    } else {
        s32 dx = target->x - object->x;
        if (dx < 0) {
            dx = -dx;
        }
        s32 dy = target->y - object->y;
        if (dy < 0) {
            dy = -dy;
        }
        if (dx < dy) {
            s16 speed = work[sub_81DD77C(4, genrand_int32())];
            sub_813A284(object, object->x, target->y, speed, false);
        } else {
            s16 speed = work[sub_81DD77C(4, genrand_int32())];
            sub_813A284(object, target->x, object->y, speed, false);
        }
    }
    object->script.field_184 = object->x;
    object->script.field_188 = object->y;
    sub_814DB8C(object, 1);
    handlers->field_0 = sub_814D514;
}
#endif

HANDLER(sub_814D514) {
    // Possible fake match: bounds[8] is unused; it reserves the ROM's 28-byte stack frame.
    s16 bounds[8];
    FieldObjectEvent* script = &object->script;
    s16* work = object->script.field_A8.work;
    u16 saved272 = object->field_272;
    u16 saved274 = object->field_274;
    u16 saved276 = object->field_276;
    object->field_272 = 0x800;
    object->field_274 = 0x400;
    object->field_276 = 0x600;
    if ((sub_813B8A8(object, fieldManager->leader) && sub_813B878(object, fieldManager->leader))
        || (sub_813B8A8(object, fieldManager->follower) && sub_813B878(object, fieldManager->follower))) {
        object->field_272 = saved272;
        object->field_274 = saved274;
        object->field_276 = saved276;
        handlers->field_0 = sub_814D670;
        return;
    }
    object->field_272 = saved272;
    object->field_274 = saved274;
    object->field_276 = saved276;
    if (sub_813B650(object)) {
        return;
    }
    if (!sub_814DCC4(object)) {
        s32 speed = work[sub_81DD77C(4, genrand_int32()) + 4];
        sub_813A284(object, script->field_184, script->field_188, speed, false);
        sub_814DB8C(object, 2);
        handlers->field_0 = sub_814DD14;
    } else {
        sub_814DB8C(object, 0);
        handlers->field_0 = sub_814D35C;
    }
}

HANDLER(sub_814D670) {
    sub_814DA18(fieldManager, object);
    s16* work = object->script.field_A8.work;
    u8 brother;
    u8* brotherPtr = &brother;
    brother = sub_80FBD44(fieldManager, brotherPtr) ? brother : fieldManager->field_208_1;
    FieldObject* target = *(fieldManager->objects + brother);
    s32 dx = target->x - object->x;
    s32 dy = target->y - object->y;
    s32 direction;
    if (dx | dy) {
        direction = (sub_80E9594(dx, dy) + 0x1000) >> 13 & 7;
    } else {
        direction = -1;
    }
    object->direction = direction;
    object->sub_8047154(DIVIDE(object->direction, 2), 0);
    object->field_214_0 = 1;
    object->sprite->animationEndAction = 1;
    object->sprite->speed = work[sub_81DD77C(4, genrand_int32()) + 20];
    dx = target->x - object->x;
    dy = target->y - object->y;
    u16 angle;
    if (dx | dy) {
        angle = (u32)(sub_80E9594(dx, dy) + 16) >> 8;
    } else {
        angle = 0xFF;
    }
    object->angle = angle;
    handlers->field_0 = sub_814D7A8;
}

HANDLER(sub_814D7A8) {
    if (object->sprite->frame > 1) {
        object->field_272 = 0xC00;
        object->field_274 = 0xC00;
        object->field_276 = 0x800;
    } else if (object->sprite->frame != 0) {
        object->field_272 = 0xC00;
        object->field_274 = 0x800;
        object->field_276 = 0x800;
    }
    if (object->sprite->animationComplete) {
        object->field_214_0 = 0;
        handlers->field_0 = sub_814DCFC;
    }
}

HANDLER(sub_814D838) {
    FieldObjectEvent* script = &object->script;
    s16* work = object->script.field_A8.work;
    if (object->sprite->frame == 0) {
        object->field_272 = 0xC00;
        object->field_274 = 0x600;
        object->field_276 = 0x800;
    } else if (object->sprite->frame <= 1) {
        object->field_272 = 0xC00;
        object->field_274 = 0x800;
        object->field_276 = 0x800;
    }
    if (object->sprite->frame > 1) {
        return;
    }
    if (object->sprite->frameTicksLeft > (object->sprite->speed < 0 ? -object->sprite->speed
                                                                  : object->sprite->speed)) {
        return;
    }
    object->field_214_0 = 0;
    sprite_set_animation(object->sprite, 9, -1, NULL, 0);
    object->field_272 = 0xE00;
    object->field_274 = 0x100;
    object->field_276 = 0x800;
    if (!sub_814DCC4(object)) {
        s32 speed = work[sub_81DD77C(4, genrand_int32()) + 4];
        sub_813A284(object, script->field_184, script->field_188, speed, false);
        handlers->field_0 = sub_814DD14;
    } else {
        handlers->field_0 = sub_814D35C;
    }
}

void sub_814D968(FieldObject* object) {
    s16* work = object->script.field_A8.work;
    u8* data = (u8*)object->script.field_158[0];
    CpuSet(data, work, 4);
    data += 8;
    CpuSet(data, (u8*)work + 8, 4);
    data += 8;
    work[8] = (s8)data[0];
    work[9] = (s8)data[1];
    data += 2;
    work[10] = (s8)*data++;
    work[11] = (s8)*data++;
    work[12] = (s8)*data++;
    work[13] = (s8)*data++;
    work[14] = (s8)*data++;
    work[15] = (s8)*data++;
    work[16] = (s8)*data++;
    work[17] = (s8)*data++;
    work[18] = (s8)*data++;
    work[19] = (s8)*data++;
    work[20] = (s8)*data++;
    work[21] = (s8)*data++;
    work[22] = (s8)*data++;
    work[23] = (s8)*data++;
}

void sub_814DA18(FieldManager* fieldManager, FieldObject* object) {
    s16* work = object->script.field_A8.work;
    u8 brother;
    u8* brotherPtr = &brother;
    brother = sub_80FBD44(fieldManager, brotherPtr) ? brother : fieldManager->field_208_1;
    FieldObject* target = *(fieldManager->objects + brother);
    object->field_214_0 = 1;
    s32 direction;
    if (object->velocityX | object->velocityY) {
        direction = (sub_80E9594(object->velocityX, object->velocityY) + 0x1000) >> 13 & 7;
    } else {
        direction = -1;
    }
    object->direction = direction;
    object->sub_8047154(DIVIDE(object->direction, 2), 0);
    object->sprite->speed = work[sub_81DD77C(4, genrand_int32()) + 20];
    s32 dx = target->x - object->x;
    s32 dy = target->y - object->y;
    u16 angle;
    if (dx | dy) {
        angle = (u32)(sub_80E9594(dx, dy) + 16) >> 8;
    } else {
        angle = 0xFF;
    }
    object->angle = angle;
}

void sub_814DB34(FieldManager* fieldManager, FieldObject* object) {
    Sprite** spritePtr = &object->sprite;
    int callbackArgument = 0;
    Sprite* sprite = *spritePtr;
    sprite_set_animation(sprite, sprite->animation, 5, NULL, callbackArgument);
    object->field_214_0 = 1;
    object->sprite->animationEndAction = 1;
    object->sprite->speed = -object->sprite->speed;
}

void sub_814DB8C(FieldObject* object, u8 arg) {
    s16* work = object->script.field_A8.work;
    sprite_set_animation(object->sprite, 9, -1, NULL, 0);
    sprite_update(object->sprite);
    object->field_214_0 = 4;
    object->sprite->animationEndAction = 0;
    switch (arg) {
    case 0:
        object->sprite->speed = work[sub_81DD77C(4, genrand_int32()) + 8];
        break;
    case 1:
        object->sprite->speed = work[sub_81DD77C(2, genrand_int32()) + 12];
        break;
    case 2:
        sprite_set_animation(object->sprite, 9, -1, NULL, 0);
        sprite_update(object->sprite);
        object->sprite->speed = work[sub_81DD77C(2, genrand_int32()) + 18];
        break;
    }
}

HANDLER(sub_814DC6C) {
    if (sub_81DD77C(100, genrand_int32()) & 1) {
        sub_813A5C8(object, 16, 0x100);
    } else {
        sub_813A818(object, 16, 0x100);
    }
    object->field_214_0 = 1;
    handlers->field_0 = sub_814DDF8;
}
