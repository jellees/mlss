#include "global.h"
#include "common.h"
#include "event/event.h"
#include "sprite.h"
#include "field/field.h"
#include "field/field_object.h"
#include "field/field_monster.h"
#include "field/field_player_character.h"
#include "field_object_behavior08145060.h"
#include "random.h"

// dword_3001038 points to the IWRAM copy of the square root and signed division routines.
#define SQRT ((int (*)(int))dword_3001038)
#define DIVIDE                                                     \
    ((int (*)(int, int))((u8*)dword_3001038                        \
                         + ((u8*)&loc_819832C - (u8*)&loc_8198220)))

// Facing angle of a vector, 0xFF if it is zero.
#define ANGLE(dx, dy) (((dx) | (dy)) ? (sub_80E9594(dx, dy) + 0x10u) >> 8 : 0xFF)

// Facing direction of a vector, none if it is zero.
#define DIRECTION(dx, dy, none) (((dx) | (dy)) ? ((sub_80E9594(dx, dy) + 0x1000) >> 13 & 7) : (none))

// Sets target to the brother found by sub_80FBD44, else to the one in field_208_1. Uses the local
// variable brother.
#define PICK_TARGET(target)                                               \
    if (sub_80FBD44(fieldManager, &brother)) {                            \
        target = *(fieldManager->objects + brother);                      \
    } else {                                                              \
        target = *(fieldManager->objects + fieldManager->field_208_1);     \
    }

// Not matching yet. The register allocation differs, and the draft is 56 bytes short.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_8145060.s\"");
#else
HANDLER(sub_8145060) {
    u8 brother;
    FieldObject* target;
    s32 dy;
    s32 dx;
    s32 length;
    s32 speed;
    u8 animation;

    if (sub_81457C4(fieldManager, object)) {
        if (object->script.field_17A != 0) {
            object->script.field_17A--;
            if (sub_80FBD44(fieldManager, &brother)) {
                target = *(fieldManager->objects + brother);
                dx = DIVIDE(target->x - object->x, 16);
                dy = DIVIDE(target->y - object->y, 16);
                length = SQRT(dy * dy + dx * dx);
                speed = DIVIDE(length, 16);
                object->velocityX = DIVIDE(dx << 4, speed) / 2;
                object->velocityY = DIVIDE(dy << 4, speed) / 2;
                object->x += object->velocityX;
                object->y += object->velocityY;
                object->direction = DIRECTION(target->x - object->x, target->y - object->y, -1);
                animation = object->sprite->animation;
                object->sprite->hFlip = 0;
                switch (DIVIDE(object->direction, 2)) {
                    case 0:
                        object->sprite->animation = 4;
                        break;
                    case 3:
                        object->sprite->hFlip = 1;
                    case 1:
                        object->sprite->animation = 7;
                        break;
                    case 2:
                        object->sprite->animation = 10;
                        break;
                }
                if (animation != object->sprite->animation) {
                    object->sub_8047928();
                }
            } else {
                handlers->field_0 = sub_8144CD4;
            }
        } else {
            handlers->field_0 = sub_8145290;
        }
    } else {
        handlers->field_0 = sub_8144CD4;
    }
}
#endif

HANDLER(sub_8145290) {
    object->field_214_0 = 4;
    switch (DIVIDE(object->direction, 2)) {
        case 0:
            object->sprite->animation = 4;
            break;
        case 3:
            object->sprite->hFlip = 1;
        case 1:
            object->sprite->animation = 7;
            break;
        case 2:
            object->sprite->animation = 10;
            break;
    }
    object->sprite->animationEndAction = ANIMATION_END_STOP;
    object->sub_8047928();
    handlers->field_0 = sub_8145350;
}

HANDLER(sub_8145350) {
    u8 brother;
    FieldObject* target;

    if (!sub_81457C4(fieldManager, object)) {
        handlers->field_0 = sub_8144CD4;
        return;
    }
    if (!sub_80FBD44(fieldManager, &brother)) {
        handlers->field_0 = sub_8144CD4;
        return;
    }
    if (!object->sprite->animationComplete) {
        return;
    }
    if (object->sprite->animation == 5 || object->sprite->animation == 8 ||
        object->sprite->animation == 11) {
        handlers->field_0 = sub_81454A8;
        object->field_214_0 = 0;
        return;
    }
    target = *(fieldManager->objects + brother);
    object->direction = DIRECTION(target->x - object->x, target->y - object->y, -1);
    object->sprite->hFlip = 0;
    switch (DIVIDE(object->direction, 2)) {
        case 0:
            object->sprite->animation = 5;
            break;
        case 3:
            object->sprite->hFlip = 1;
        case 1:
            object->sprite->animation = 8;
            break;
        case 2:
            object->sprite->animation = 11;
            break;
    }
    object->sub_8047928();
    object->sprite->animationEndAction = ANIMATION_END_STOP;
}

// Not matching yet. Only the register allocation differs, and the draft is 4 bytes short.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_81454A8.s\"");
#else
HANDLER(sub_81454A8) {
    FieldObjectEvent* script = &object->script;
    u8 brother;
    FieldObject* target;
    u16* data = (u16*)script->field_158[0];
    u8* bytes = (u8*)script->field_158[0];
    u16 speed;
    s32 x;
    s32 y;
    s32 z;

    if (sub_80FBD44(fieldManager, &brother)) {
        target = *(fieldManager->objects + brother);
    } else {
        target = *(fieldManager->objects + fieldManager->field_208_1);
    }
    speed = data[script->field_178 + 22];
    x = target->x + target->velocityX * 6;
    y = target->y + target->velocityY * 6;
    sub_813A284(object, x, y, speed, 0);
    {
        u8 heightByte = bytes[script->field_178 + 40];
        z = object->z + object->height + (heightByte << 8);
    }
    sub_813B394(object, z, speed, 0, 0);
    object->field_214_0 = 0;
    object->angle = ANGLE(object->velocityX, object->velocityY);
    script->field_184 = object->x;
    script->field_188 = object->y;
    object->field_20C_26 = 1;
    handlers->field_0 = sub_81458C8;
}
#endif

HANDLER(sub_81455DC) {
    FieldObjectEvent* script = &object->script;

    object->sprite->hFlip = 0;
    switch (DIVIDE(object->direction, 2)) {
        case 0:
            object->sprite->animation = 3;
            break;
        case 3:
            object->sprite->hFlip = 1;
        case 1:
            object->sprite->animation = 6;
            break;
        case 2:
            object->sprite->animation = 9;
            break;
    }
    sprite_set_animation(object->sprite, object->sprite->animation);
    sprite_update(object->sprite);
    script->field_17A = 20;
    handlers->field_0 = sub_814569C;
}

HANDLER(sub_814569C) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)script->field_158[0];
    u16 speed;
    s16 bounds[8];

    script->field_17A--;
    if (script->field_17A != 0) {
        return;
    }
    object->field_214_0 = 4;
    object->sub_8047154(DIVIDE(object->direction, 2), 0);
    sub_8139BB0(bounds, object, 34, 0);
    script->field_17A = data[script->field_178 + 64];
    if (sub_80FBDE0(bounds, object, 0x7FFF, 0)) {
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_8144CD4;
    } else {
        speed = ((u16*)data)[script->field_178 + 28];
        object->sprite->speed = data[script->field_178 + 52];
        object->field_214_0 = 3;
        sub_814585C(object, script->field_184, script->field_188, object->z, speed, 0, handlers,
                    sub_813B1E8);
        handlers->field_C = sub_8144CD4;
    }
}

u8 sub_81457C4(FieldManager* fieldManager, FieldObject* object) {
    u8 brother;
    FieldObject* target;
    u8* data = (u8*)object->script.field_158[1];
    u8 flags;

    if (data[8] != 0) {
        if (sub_80FBD44(fieldManager, &brother)) {
            target = *(fieldManager->objects + brother);
        } else {
            target = *(fieldManager->objects + fieldManager->field_208_1);
        }
        flags = data[9];
        if (((flags ^ 1) & 1) && target->y - object->y <= 0) {
            return 0;
        }
        if (!(flags & 2) && target->x - object->x >= 0) {
            return 0;
        }
        if (!(flags & 4) && target->y - object->y >= 0) {
            return 0;
        }
        if (!(flags & 8) && target->x - object->x <= 0) {
            return 0;
        }
    }
    return 1;
}

void sub_814585C(FieldObject* object, s32 x, s32 y, s32 z, s32 speed, bool relative,
                 FieldObjectBehaviorHandlers* handlers, FieldObjectBehaviorHandler callback) {
    FieldObjectEvent* script = &object->script;

    sub_813A44C(object, x, y, z, speed, relative);
    object->angle = ANGLE(object->velocityX, object->velocityY);
    handlers->field_0 = sub_8145B64;
    script->handlers.field_4 = callback;
}

HANDLER(sub_81458C8) {
    // Possible fake match: bounds is not used, but the original has its stack space.
    s16 bounds[8];

    object->x += object->velocityX;
    object->y += object->velocityY;
    if (!sub_813ADF0(object)) {
        object->field_20C_26 = 0;
        handlers->field_0 = sub_81455DC;
    }
}

BEHAVIOR(sub_8145920) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    sub_8139AA0((FieldMonster*)object);
    object->script.field_17C = 0;
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_8144CD4;
}

HANDLER(sub_8145968) {
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;

    if (!child->field_20C_0) {
        handlers->field_0 = NULL;
        return;
    }
    if (child->sprite->paused) {
        child->field_214_0 = 0;
    }
    if (child->field_214_21 | child->field_24_11) {
        object->field_20C_10 = 1;
        child->setSpriteActive(0);
        child->sub_804776C(0);
        handlers->field_0 = NULL;
    } else {
        sub_8138494(child);
    }
}

BEHAVIOR(sub_81459FC) {
    if (((FieldMonster*)object)->field_344->script.handlers.field_0) {
        ((FieldMonster*)object)->field_344->script.handlers.field_0(
            fieldManager, object, &((FieldMonster*)object)->field_344->script.handlers);
    }
    if (object->sprite->animationComplete) {
        object->field_214_0 = 3;
        object->script.behavior = sub_8145AB0;
    }
}

BEHAVIOR(sub_8145A58) {
    sub_81387C8(object, 15);
    object->script.behavior = sub_8144560;
    object->script.handlers.field_0 = sub_8136D00;
    object->script.handlers.field_4 = sub_8136D00;
    object->field_214_0 = 1;
    object->script.behavior(fieldManager, object);
}

BEHAVIOR(sub_8145AB0) {
    sub_8138944(object, 0);
    sub_8139030(object, 0);
    sub_8138FD4(object, 11);
    object->script.behavior = sub_814448C;
    object->script.handlers.field_0 = sub_8139420;
    object->script.handlers.field_4 = sub_8139420;
    sub_814448C(fieldManager, object);
}

BEHAVIOR(sub_8145B00) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    ((FieldMonster*)object)->field_344->field_20C_10 = 0;
    object->field_2B6_6 = 1;
    ((FieldMonster*)object)->field_344->script.handlers.field_0 = NULL;
    ((FieldMonster*)object)->field_33D_3 = 1;
    sub_8145AB0(fieldManager, object);
}

HANDLER(sub_8145B64) {
    if (!sub_813B5B4(object)) {
        handlers->field_0 = object->script.handlers.field_4;
    }
}

// Not matching yet. Only the register allocation differs.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_8145B88.s\"");
#else
HANDLER(sub_8145B88) {
    FieldObjectEvent* script = &object->script;
    s16 bounds[8];
    u8 brother;
    FieldObject* target;

    if (((u16*)script->field_158[1])[4] != 0) {
        PICK_TARGET(target);
        sub_8139BB0(bounds, object, 0x22, 10);
        if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            handlers->field_0 = sub_8146F2C;
            return;
        }
    } else if (sub_8139FB0(fieldManager, object, 0x11, 0x18, 3)) {
        handlers->field_0 = sub_8146F2C;
        return;
    }
    if (!sub_813B564(object)) {
        script->field_17A = script->field_A8.work[20 + sub_81DD77C(4, genrand_int32())];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_8146FAC;
    }
}
#endif

HANDLER(sub_8145C58) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)script->field_158[0];
    FieldObject* target;
    u8 brother;

    if (script->field_17E_4) {
        if (script->field_17C != 0) {
            PICK_TARGET(target);
            brother = DIVIDE(DIRECTION(target->x - object->x, target->y - object->y, -1), 2);
            if (DIVIDE(object->direction, 2) != brother) {
                object->sub_8047154(brother, 0);
            }
            {
                u8 dataByte = data[sub_81DD77C(4, genrand_int32()) + 34];
                u16 dataWord = ((u16*)data)[sub_81DD77C(4, genrand_int32()) + 19];
                sub_813B394(object, (s32)dataByte << 8, dataWord, false, 0);
            }
            script->field_17C--;
            script->field_17E_4 = 0;
        } else {
            object->field_20C_26 = 0;
            handlers->field_0 = sub_8146E9C;
        }
    } else if (!sub_813ADF0(object)) {
        script->field_17E_4 = 1;
    }
}

BEHAVIOR(sub_8145DD4) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    object->script.field_184 = object->x;
    object->script.field_188 = object->y;
    object->script.field_18C = object->z;
    object->script.field_190 = object->height;
    ((FieldMonster*)object)->field_33D_3 = 1;
    object->script.field_178 = sub_81DD77C(4, genrand_int32());
    object->field_214_0 = 1;
    object->sprite->speed = ((u8*)object->script.field_158[0])[object->script.field_178 + 6];
    object->script.field_17A = 0;
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_8145E8C;
}

HANDLER(sub_8145E8C) {
    FieldObjectEvent* script = &object->script;
    u8 brother;
    FieldObject* target;

    if (script->field_17E_2) {
        script->field_17E_2 = 0;
        handlers->field_0 = sub_8146004;
        handlers->field_8 = sub_814616C;
        return;
    }
    if (script->field_17A != 0) {
        script->field_17A--;
    } else {
        object->direction = sub_81DD77C(8, genrand_int32());
        object->sub_8047154(DIVIDE(object->direction, 2), 0);
        script->field_17A = 30;
    }
    if (!sub_8139FB0(fieldManager, object, 0x11, 0, 3)) {
        return;
    }
    PICK_TARGET(target);
    {
        u8 animation = DIVIDE(DIRECTION(target->x - object->x, target->y - object->y, -1), 2);
        if (DIVIDE(object->direction, 2) != animation) {
            object->sub_8047154(animation, 0);
        }
    }
    script->field_17E_2 = 1;
}

HANDLER(sub_8146004) {
    u8* data = (u8*)object->script.field_158[0];

    object->field_2DC = 0x200;
    object->script.field_178 = sub_81DD77C(4, genrand_int32());
    object->field_2DE = data[object->script.field_178 + 14];
    object->blocksBrothers = 0;
    object->field_20C_7 = 0;
    object->collidesWithBrothers = 0;
    object->field_210_4 = 0;
    object->field_20C_10 = 0;
    handlers->field_0 = sub_814608C;
}

HANDLER(sub_814608C) {
    FieldObjectEvent* script = &object->script;

    if (++script->field_17C > 1) {
        script->field_17A++;
        if (script->field_17E_2) {
            object->setSpriteActive(0);
            object->velocityX = object->field_2DC;
            object->x += object->velocityX;
        } else {
            object->setSpriteActive(1);
            object->velocityX = -object->field_2DC;
            object->x += object->velocityX;
        }
        if (script->field_17A > 1) {
            if (script->field_17E_2) {
                script->field_17E_2 = 0;
            } else {
                script->field_17E_2 = 1;
            }
            script->field_17A = 0;
        }
        script->field_17C = 0;
    }
    if (--object->field_2DE == 0) {
        object->setSpriteActive(0);
        handlers->field_0 = handlers->field_8;
    }
}

// Not matching yet. The register allocation differs, and the draft is 4 bytes short.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_814616C.s\"");
#else
HANDLER(sub_814616C) {
    u8* data = (u8*)object->script.field_158[0];
    FieldObject* target;
    int attempts;
    u8 brother;
    int floor;
    int ceiling;
    int top;

    object->field_20C_18 = 1;
    object->field_214_0 = 0;
    object->setSpriteActive(1);
    object->field_2DE = data[object->script.field_178 + 10];
    object->field_2DC = 0x200;
    PICK_TARGET(target);
    attempts = 0;
    while (1) {
        int dirHalf = DIVIDE(target->direction, 2);
        switch (dirHalf) {
            case 0: {
                u32 random = sub_81DD77C(100, genrand_int32()) & 3;
                switch (random) {
                    case 0:
                        object->sub_8047F60(target->x, target->y - 0x6000, target->z, 0, 0);
                        break;
                    case 1:
                        object->sub_8047F60(target->x + 0x2000, target->y - 0x2000, target->z, 0,
                                            0);
                        break;
                    case 2:
                        object->sub_8047F60(target->x, target->y + 0x3000, target->z, 0, 0);
                        break;
                    case 3:
                        object->sub_8047F60(target->x - 0x2000, target->y - 0x2000, target->z, 0,
                                            0);
                        break;
                    default:
                        break;
                }
                break;
            }
            case 1: {
                u32 random = sub_81DD77C(100, genrand_int32()) & 3;
                switch (random) {
                    case 0:
                        object->sub_8047F60(target->x + 0x2000, target->y - 0x2000, target->z, 0,
                                            0);
                        break;
                    case 1:
                        object->sub_8047F60(target->x + 0x6000, target->y, target->z, 0, 0);
                        break;
                    case 2:
                        object->sub_8047F60(target->x + 0x2000, target->y + 0x2000, target->z, 0,
                                            0);
                        break;
                    case 3:
                        object->sub_8047F60(target->x - 0x3000, target->y, target->z, 0, 0);
                        break;
                    default:
                        break;
                }
                break;
            }
            case 2: {
                u32 random = sub_81DD77C(100, genrand_int32()) & 3;
                switch (random) {
                    case 0:
                        object->sub_8047F60(target->x, target->y - 0x3000, target->z, 0, 0);
                        break;
                    case 1:
                        object->sub_8047F60(target->x + 0x2000, target->y + 0x2000, target->z, 0,
                                            0);
                        break;
                    case 2:
                        object->sub_8047F60(target->x, target->y + 0x6000, target->z, 0, 0);
                        break;
                    case 3:
                        object->sub_8047F60(target->x - 0x2000, target->y + 0x2000, target->z, 0,
                                            0);
                        break;
                    default:
                        break;
                }
                break;
            }
            case 3: {
                u32 random = sub_81DD77C(100, genrand_int32()) & 3;
                switch (random) {
                    case 0:
                        object->sub_8047F60(target->x - 0x2000, target->y - 0x2000, target->z, 0,
                                            0);
                        break;
                    case 1:
                        object->sub_8047F60(target->x + 0x3000, target->y, target->z, 0, 0);
                        break;
                    case 2:
                        object->sub_8047F60(target->x - 0x2000, target->y + 0x2000, target->z, 0,
                                            0);
                        break;
                    case 3:
                        object->sub_8047F60(target->x - 0x6000, target->y, target->z, 0, 0);
                        break;
                    default:
                        break;
                }
                break;
            }
            default:
                break;
        }
        if (!sub_803FBA4(object->field_290, object->x, object->y, &floor, &ceiling, &top, false,
                         true)
                 ->solid
            && !sub_813A068(fieldManager, object, object->x, object->y, object->z + object->height,
                            1, NULL)) {
            handlers->field_0 = sub_8146498;
            return;
        }
        if (++attempts > 3) {
            break;
        }
    }
    object->sub_8047F60(object->previousX, object->previousY, object->previousZ, 0, 0);
    handlers->field_0 = sub_8146498;
}
#endif

HANDLER(sub_8146498) {
    FieldObjectEvent* script = &object->script;

    if (++script->field_17C > 1) {
        script->field_17A++;
        if (script->field_17E_2) {
            object->setSpriteActive(0);
            object->velocityX = object->field_2DC;
            object->x += object->velocityX;
        } else {
            object->setSpriteActive(1);
            object->velocityX = -object->field_2DC;
            object->x += object->velocityX;
        }
        if (script->field_17A > 1) {
            if (script->field_17E_2) {
                script->field_17E_2 = 0;
            } else {
                script->field_17E_2 = 1;
            }
            script->field_17A = 0;
        }
        script->field_17C = 0;
    }
    if (--object->field_2DE == 0) {
        object->setSpriteActive(1);
        object->blocksBrothers = 1;
        object->field_20C_7 = 1;
        object->collidesWithBrothers = 1;
        object->field_210_4 = 1;
        object->field_20C_10 = 1;
        handlers->field_0 = sub_81465B0;
    }
}

HANDLER(sub_81465B0) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)script->field_158[0];
    FieldObject* target;
    u8 brother;

    PICK_TARGET(target);
    object->field_214_0 = 1;
    object->sprite->speed = data[script->field_178 + 18];
    object->sub_8047154(DIVIDE(DIRECTION(target->x - object->x, target->y - object->y, -1), 2) + 4,
                        0);
    script->field_17A = data[script->field_178 + 22];
    handlers->field_0 = sub_813B1E8;
    handlers->field_C = sub_81466A8;
}

HANDLER(sub_81466A8) {
    FieldObjectEvent* script = &object->script;
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    FieldObject* target;
    u8 brother;
    u8* data = (u8*)object->script.field_158[0];
    u8 directionHalf;

    PICK_TARGET(target);
    directionHalf = DIVIDE(object->direction, 2);
    sub_8146DC8(child);
    child->sub_804776C(1);
    child->setSpriteActive(1);
    switch (directionHalf) {
        case 0:
            if (target->y - object->y >= -0x1000) {
                child->sub_804776C(0);
                child->setSpriteActive(0);
                handlers->field_0 = sub_8146004;
                return;
            }
            child->sub_8047F60(object->x, object->y, object->z + object->height + 0x1400, 1,
                               directionHalf);
            break;
        case 1:
            if (target->x - object->x <= 0x1000) {
                child->sub_804776C(0);
                child->setSpriteActive(0);
                handlers->field_0 = sub_8146004;
                return;
            }
            child->sub_8047F60(object->x + 0xA00, object->y, object->z + object->height + 0x1400,
                               directionHalf, 0);
            break;
        case 2:
            if (target->y - object->y <= 0x1000) {
                child->sub_804776C(0);
                child->setSpriteActive(0);
                handlers->field_0 = sub_8146004;
                return;
            }
            child->sub_8047F60(object->x, object->y, object->z + object->height + 0x1400, 1, 0);
            break;
        case 3:
            if (target->x - object->x >= -0x1000) {
                child->sub_804776C(0);
                child->setSpriteActive(0);
                handlers->field_0 = sub_8146004;
                return;
            }
            child->sub_8047F60(object->x - 0xA00, object->y, object->z + object->height + 0x1400, 1,
                               0);
            break;
        default:
            break;
    }
    object->sub_8047154(directionHalf + 8, 0);
    child->field_214_0 = 1;
    u16 speed = ((u16*)data)[script->field_178 + 13];
    sub_813A284(child, target->x, target->y, speed, false);
    if (directionHalf == 0) {
        int absX = child->velocityX < 0 ? -child->velocityX : child->velocityX;
        int absY = child->velocityY < 0 ? -child->velocityY : child->velocityY;
        if (absX >= absY) {
            sprite_set_animation(child->sprite, 11, -1, NULL, directionHalf);
            child->sprite->hFlip = child->velocityX < 0;
        } else {
            sprite_set_animation(child->sprite, 9, -1, NULL, directionHalf);
            child->field_278 = 16;
            child->field_272 = 16;
            child->field_27A = 6;
            child->field_274 = 6;
            child->field_27C = 6;
            child->field_276 = 6;
        }
    } else if (directionHalf == 1) {
        int absX = child->velocityX < 0 ? -child->velocityX : child->velocityX;
        int absY = child->velocityY < 0 ? -child->velocityY : child->velocityY;
        if (absX <= absY) {
            sprite_set_animation(child->sprite, 11, -1, NULL, 0);
            child->sprite->hFlip = child->velocityY >= 0;
        } else {
            sprite_set_animation(child->sprite, 10, -1, NULL, 0);
            child->field_278 = 6;
            child->field_272 = 6;
            child->field_27A = 6;
            child->field_274 = 6;
            child->field_27C = 6;
            child->field_276 = 6;
        }
    } else if (directionHalf == 2) {
        int absX = child->velocityX < 0 ? -child->velocityX : child->velocityX;
        int absY = child->velocityY < 0 ? -child->velocityY : child->velocityY;
        if (absX >= absY) {
            sprite_set_animation(child->sprite, 11, -1, NULL, 0);
            child->sprite->hFlip = child->velocityX >= 0;
        } else {
            sprite_set_animation(child->sprite, 9, -1, NULL, 0);
            child->field_278 = 16;
            child->field_272 = 16;
            child->field_27A = 6;
            child->field_274 = 6;
            child->field_27C = 6;
            child->field_276 = 6;
        }
    } else {
        int absX = child->velocityX < 0 ? -child->velocityX : child->velocityX;
        int absY = child->velocityY < 0 ? -child->velocityY : child->velocityY;
        if (absX <= absY) {
            sprite_set_animation(child->sprite, 11, -1, NULL, 0);
            child->sprite->hFlip = child->velocityY < 0;
        } else {
            sprite_set_animation(child->sprite, 10, -1, NULL, 0);
            child->field_278 = 6;
            child->field_272 = 6;
            child->field_27A = 6;
            child->field_274 = 6;
            child->field_27C = 6;
            child->field_276 = 6;
        }
    }
    sprite_update(child->sprite);
    script->field_17A = 15;
    script->field_17E_4 = 0;
    object->field_20C_10 = 0;
    handlers->field_0 = sub_8146AFC;
}

HANDLER(sub_8146AFC) {
    FieldObjectEvent* script = &object->script;
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;

    if (!script->field_17E_4 && --script->field_17A == 0) {
        object->sub_8047154(DIVIDE(object->direction, 2), 0);
        script->field_17E_4 = 1;
    }
    child->x += child->velocityX;
    child->y += child->velocityY;
    if (child->spriteActive && !child->field_214_21 && child->field_20C_0) {
        if (!(u8)child->method13()) {
            return;
        }
    }
    object->sub_8047154(DIVIDE(object->direction, 2), 0);
    child->sub_804776C(0);
    child->setSpriteActive(0);
    script->field_17A = 1;
    object->field_20C_10 = 1;
    handlers->field_0 = sub_813B1E8;
    handlers->field_C = sub_8146004;
    if (sub_8139E88(fieldManager, object, 0) != -1) {
        handlers->field_8 = sub_814616C;
    } else {
        handlers->field_8 = sub_8146E40;
    }
}

HANDLER(sub_8146C78) {
    FieldObjectEvent* script = &object->script;

    if (++script->field_17C > 1) {
        script->field_17A++;
        if (script->field_17E_2) {
            object->setSpriteActive(0);
            object->velocityX = object->field_2DC;
            object->x += object->velocityX;
        } else {
            object->setSpriteActive(1);
            object->velocityX = -object->field_2DC;
            object->x += object->velocityX;
        }
        if (script->field_17A > 1) {
            if (script->field_17E_2) {
                script->field_17E_2 = 0;
            } else {
                script->field_17E_2 = 1;
            }
            script->field_17A = 0;
        }
        script->field_17C = 0;
    }
    if (--object->field_2DE == 0) {
        object->setSpriteActive(1);
        object->blocksBrothers = 1;
        object->field_20C_7 = 1;
        object->collidesWithBrothers = 1;
        object->field_210_4 = 1;
        object->field_20C_10 = 1;
        object->field_214_0 = 1;
        object->sprite->speed = ((u8*)script->field_158[0])[script->field_178 + 6];
        handlers->field_0 = sub_8145E8C;
    }
}

void sub_8146DC8(FieldObject* object) {
    object->field_20C_18 = 0;
    object->field_20C_11 = 1;
    object->field_20C_13 = 0;
    object->field_20C_14 = 0;
    object->field_20C_15 = 0;
    object->field_20C_26 = 0;
    object->field_20C_7 = 1;
    object->collidesWithBrothers = 1;
    object->blocksBrothers = 1;
    object->field_20C_18 = 0;
    object->field_20C_10 = 0;
}

HANDLER(sub_8146E40) {
    object->sub_8047F60(object->script.field_184, object->script.field_188,
                        object->script.field_18C + object->script.field_190, 0, 0);
    object->field_2DC = 0x200;
    object->field_2DE = 60;
    handlers->field_0 = sub_8146C78;
}

HANDLER(sub_8146E9C) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)script->field_158[0];
    FieldObject* target;
    u8 brother;

    PICK_TARGET(target);
    sub_813A284(object, target->x, target->y, ((u16*)data)[sub_81DD77C(4, genrand_int32()) + 23],
                false);
    script->field_184 = object->x;
    script->field_188 = object->y;
    handlers->field_0 = sub_814704C;
}

HANDLER(sub_8146F2C) {
    u8* data = (u8*)object->script.field_158[0];

    object->script.field_17C = data[sub_81DD77C(4, genrand_int32()) + 30];
    object->script.field_17E_4 = 1;
    object->field_20C_15 = 1;
    object->field_20C_26 = 1;
    object->field_214_0 = 1;
    handlers->field_0 = sub_8145C58;
}

HANDLER(sub_8146FAC) {
    s16* work = object->script.field_A8.work;
    u16 speed = work[sub_81368C4(4)];
    u16 distance = work[sub_81368C4(2) + 24];

    sub_813A5C8(object, distance, speed);
    object->field_214_0 = 3;
    handlers->field_0 = sub_8145B88;
}

BEHAVIOR(sub_8147010) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    sub_8139AA0((FieldMonster*)object);
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_8146FAC;
}

HANDLER(sub_814704C) {
    if (sub_813B650(object) == 0) {
        handlers->field_0 = sub_814706C;
    }
}

HANDLER(sub_814706C) {
    u32* data = (u32*)object->script.field_158[0];
    FieldObjectEvent* script = &object->script;
    u16 speed;

    speed = ((u16*)data)[sub_81368C4(4) + 27];
    sub_813A284(object, script->field_184, script->field_188, speed, false);
    handlers->field_0 = sub_81470B8;
}

HANDLER(sub_81470B8) {
    u8* data = (u8*)object->script.field_158[0];

    if (sub_813B650(object) == 0) {
        object->script.field_17A = data[62];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_8146FAC;
    }
}

// Not matching yet. The draft has an extra mask in the field_20C bits and other registers.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_81470F8.s\"");
#else
BEHAVIOR(sub_81470F8) {
    ((FieldMonster*)object)->field_33E_4 = 0;
    sub_81387C8(object, 0);
    sub_8139030(object, 0);
    sub_8148C20(((FieldMonster*)object)->field_344);
    object->field_214_0 = 0;
    object->field_20C_7 = 0;
    object->collidesWithBrothers = 0;
    object->field_20C_0 = 0;
    object->blocksBrothers = 0;
    object->setSpriteActive(0);
    object->field_20C_24 = 0;
    object->field_20C_26 = 0;
    object->field_20C_18 = 1;
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_8148D40;
}
#endif

// Not matching yet. The register allocation and the order of the success block differ.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_81471A0.s\"");
#else
HANDLER(sub_81471A0) {
    FieldObject* target;
    u8 brother;
    s32 floor;
    s32 ceiling;
    s32 top;
    struct Coldef* coldef;
    u8 solid;
    FieldObjectEvent* childScript;
    FieldObjectSubclass4* child;

    child = ((FieldMonster*)object)->field_344;
    childScript = &child->script;
    if (sub_80FBD44(fieldManager, &brother) == 0) {
        brother = fieldManager->field_208_1;
    }
    target = *(fieldManager->objects + brother);
    if (fieldManager->leader->state == 4 && fieldManager->follower->state == 4) {
        coldef = sub_803FBA4(object->field_290, target->x + target->velocityX * 57,
                             target->y + target->velocityY * 57, &floor, &ceiling, &top, false,
                             true);
        solid = (coldef->solid & 0x80) != 0;
        if (!solid && !sub_813A068(fieldManager, object, target->x + target->velocityX * 57,
                                   target->y + target->velocityY * 57, floor, 1, (u16*)solid)) {
            child->sub_8047F60(target->x + target->velocityX * 57,
                               target->y + target->velocityY * 57, floor, 1, 0);
            goto success;
        }
    } else {
        coldef = sub_803FBA4(object->field_290, target->x + target->velocityX * 32,
                             target->y + target->velocityY * 32, &floor, &ceiling, &top, false,
                             true);
        solid = (coldef->solid & 0x80) != 0;
        if (!solid && !sub_813A068(fieldManager, object, target->x + target->velocityX * 32,
                                   target->y + target->velocityY * 32, floor, 1, (u16*)solid)) {
            child->sub_8047F60(target->x + target->velocityX * 32,
                               target->y + target->velocityY * 32, floor, 1, 0);
            goto success;
        }
    }
    return;
success:
    child->sprite->vFlip = 1;
    child->script.field_188 = target->y;
    child->collidesWithObjects = 0;
    child->field_20C_11 = 0;
    child->sub_804776C(1);
    child->setSpriteActive(1);
    child->field_214_0 = 1;
    sprite_set_animation(child->sprite, 1);
    sprite_update(child->sprite);
    childScript->field_162 = child->field_52;
    childScript->field_17C = 0;
    handlers->field_0 = sub_8148CF8;
}
#endif
// Not matching yet. The register allocation differs.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_8147440.s\"");
#else
HANDLER(sub_8147440) {
    FieldObjectEvent* script = &object->script;
    FieldObject* target;
    u8 brother;
    FieldObjectSubclass4* child;
    u16* data;
    u16* data2;

    child = ((FieldMonster*)object)->field_344;
    PICK_TARGET(target);
    object->x = child->x;
    object->y = child->y;
    object->z = child->z;
    if (child->script.field_188 - target->y >= 0) {
        object->height = target->height + (child->script.field_188 - target->y) + 0xA000;
    } else {
        object->height = target->height + 0xA000;
    }
    data = (u16*)script->field_158[0];
    data2 = (u16*)script->field_158[1];
    (void)data2;
    object->field_2DC = data[24];
    script->field_17A = data[23];
    if (sub_813B920(fieldManager, object->x, object->y, object->z, object->field_27A, 1, NULL)) {
        handlers->field_0 = sub_8148C60;
    } else {
        object->field_20C_7 = 1;
        object->collidesWithBrothers = 1;
        object->blocksBrothers = 1;
        object->setSpriteActive(1);
        object->field_20C_26 = 1;
        script->field_17C = data[25];
        object->field_23E = data[26];
        handlers->field_0 = sub_8148CA4;
    }
}
#endif
// Not matching yet. The load of the sine value and one comparison differ.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_8147590.s\"");
#else
BEHAVIOR(sub_8147590) {
    FieldObjectBehaviorHandlers* handlers = &object->script.handlers;

    handlers->field_0(fieldManager, object, handlers);
    if (handlers->field_0 == sub_814796C || handlers->field_0 == sub_8148B60) {
        return;
    }
    {
        s32 diff = object->field_2EC - object->z;
        s32 sine = word_8198504[object->field_2F4 & 0xFF];

        if (sine < 0) {
            sine += 63;
        }
        object->height = diff + ((sine >> 6) << 1);
        object->field_2F4 = ((object->field_2F8 * (s8)object->sprite->speed + 8) / 16
                             + object->field_2F4)
                            & 0xFF;
    }
    if (object->field_2EC - object->z > 8192) {
        object->field_2EC -= 96;
        if (object->field_2EC - object->z > 8192) {
            return;
        }
    } else {
        if (object->field_2EC - object->z < 8192) {
            object->field_2EC += 96;
            if (object->field_2EC - object->z < 8192) {
                return;
            }
        } else {
            return;
        }
    }
    object->field_2EC = object->z + 8192;
}
#endif
HANDLER(sub_814765C) {
    FieldObject* target;
    u8 brother;
    s16* work = object->script.field_A8.work;
    u8 index = sub_81368C4(4);

    PICK_TARGET(target);
    sub_813AA5C(fieldManager, object, target, work[24 + sub_81368C4(2)], work[index],
                ((s8*)work)[0x40], ((s8*)work)[0x41], 34, 0);
    object->field_214_0 = 3;
    object->sprite->speed = work[index + 4];
    handlers->field_0 = sub_8147728;
}

// Not matching yet. The register allocation and the stack frame differ.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_8147728.s\"");
#else
HANDLER(sub_8147728) {
    FieldObjectEvent* script = &object->script;
    s16* work = object->script.field_A8.work;
    u16* data = (u16*)script->field_158[0];
    FieldObject* target;
    u8 brother;
    s16 bounds[2];

    if (script->field_17C == 0) {
        PICK_TARGET(target);
        sub_8139CAC(bounds, object, 20, 34);
        if (sub_80FBB50(bounds, object, target, 0x7FFF, 0x7FF) != 0) {
            if (sub_8148AB0(fieldManager, object, handlers) != 0) {
                handlers->field_0 = sub_8147810;
                return;
            }
        }
        script->field_17C = data[13];
    } else {
        script->field_17C--;
    }
    if (sub_813B564(object) != 0) {
        return;
    }
    {
        u16 index = sub_81368C4(4);

        script->field_17A = work[20 + index];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_814765C;
    }
}
#endif
HANDLER(sub_8147810) {
    FieldObjectEvent* script = &object->script;
    FieldObject* target;
    u8 brother;
    u8* data = (u8*)script->field_158[0];
    s32 dx;
    s32 dy;
    u16 angle;

    PICK_TARGET(target);
    dx = target->x - object->x;
    dy = target->y - object->y;
    if (dx | dy) {
        angle = (u32)(sub_80E9594(dx, dy) + 16) >> 8;
    } else {
        angle = 0xFF;
    }
    object->angle = angle;
    object->sprite->speed = data[script->field_178 + 42];
    {
        u16 speed = *(u16*)(data + script->field_178 * 2 + 46);
        sub_813A284(object, target->x, target->y, speed, false);
    }
    script->field_17A = data[script->field_178 + 54];
    handlers->field_0 = sub_81478DC;
}

// Not matching yet. The register allocation and the stack frame differ.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_81478DC.s\"");
#else
HANDLER(sub_81478DC) {
    s16 bounds[2];
    u8 brother;
    FieldObject* target;

    PICK_TARGET(target);
    sub_8139CAC(bounds, object, 20, 38);
    if (sub_80FBB50(bounds, object, target, 0x7FFF, 0x7FF) == 0) {
        handlers->field_0 = sub_814796C;
        return;
    }
    object->script.field_17C--;
    if (object->script.field_17C != 0 && sub_813B650(object) != 0) {
        return;
    }
    handlers->field_0 = sub_8147810;
}
#endif
// Not matching yet. The register allocation and the place of the first DIVIDE differ.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_814796C.s\"");
#else
HANDLER(sub_814796C) {
    FieldObjectEvent* script = &object->script;
    FieldObject* target;
    u8 brother;
    u8* data = (u8*)script->field_158[0];
    u16 speed;

    PICK_TARGET(target);
    speed = *(u16*)(data + script->field_178 * 2 + 62);
    sub_813A284(object, target->x, target->y, speed, false);
    object->sprite->speed = data[script->field_178 + 58];
    sub_813B394(object, object->z + object->height + (data[script->field_178 + 58] << 8), speed, false,
                0);
    {
        s32 dir;

        if (object->velocityX | object->velocityY) {
            dir = (sub_80E9594(object->velocityX, object->velocityY) + 4096) >> 13 & 7;
        } else {
            dir = -1;
        }
        {
            s32 first = DIVIDE(dir, 2);

            if (first != DIVIDE(object->direction, 2)) {
                object->sub_8047154(first, 0);
            }
        }
    }
    object->field_214_0 = 0;
    script->field_184 = object->x;
    script->field_188 = object->y;
    script->field_190 = object->z;
    script->field_18C = object->height;
    handlers->field_0 = sub_8148B60;
}
#endif
HANDLER(sub_8147AD4) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)script->field_158[0];
    s32 dx = script->field_184 - object->x;
    s32 dy = script->field_188 - object->y;
    u16 angle;

    if (dx | dy) {
        angle = (u32)(sub_80E9594(dx, dy) + 16) >> 8;
    } else {
        angle = 0xFF;
    }
    object->angle = angle;
    {
        u16 speed = *(u16*)(data + script->field_178 * 2 + 74);
        sub_813A44C(object, script->field_184, script->field_188,
                    script->field_18C + script->field_190, speed, false);
    }
    object->field_214_0 = 4;
    object->sprite->speed = data[70];
    handlers->field_0 = sub_8148B04;
}

// Not matching yet. The register allocation and the stack frame differ.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_8147B9C.s\"");
#else
HANDLER(sub_8147B9C) {
    s16* work = object->script.field_A8.work;
    u8 index = sub_81368C4(4);
    s16* slot = work + index;
    FieldObject* target;
    u8 brother;

    PICK_TARGET(target);
    sub_813AA5C(fieldManager, object, target, work[24 + sub_81368C4(2)], *slot,
                ((s8*)work)[0x40], ((s8*)work)[0x41], 34, 0);
    object->sub_8047154(byte_83A05EC[object->field_214_18 * 16 + object->direction + 8], 0);
    object->field_214_0 = 3;
    object->sprite->speed = slot[4];
    object->sprite->animationEndAction = 0;
    handlers->field_0 = sub_8147C8C;
}
#endif
// Not matching yet. The register allocation differs.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_8147C8C.s\"");
#else
HANDLER(sub_8147C8C) {
    u16* data = (u16*)object->script.field_158[0];
    s16* work = object->script.field_A8.work;
    FieldObjectEvent* script = &object->script;

    if (script->field_17C == 0) {
        if (sub_81489E0(fieldManager, object) != 0) {
            handlers->field_0 = sub_8147DC4;
            return;
        }
        script->field_17C = data[13];
    } else {
        script->field_17C--;
    }
    if (sub_813B564(object) != 0) {
        return;
    }
    if (sub_81368C4(100) > 59) {
        u32 index = sub_81368C4(4);

        script->field_17A = ((u8*)data)[index + 74];
        object->sub_8047154(byte_83A05EC[object->field_214_18 * 16 + object->direction + 8] + 16, 0);
        object->field_214_0 = 1;
        object->sprite->animationEndAction = 0;
    } else {
        u32 index = sub_81368C4(4);

        script->field_17A = work[20 + index];
        object->sub_8047928();
        object->field_214_0 = 0;
    }
    handlers->field_0 = sub_813B1E8;
    handlers->field_C = sub_8147B9C;
}
#endif

// Not matching yet. The draft has one redundant mask in the field_20C bits.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_8147DC4.s\"");
#else
HANDLER(sub_8147DC4) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)script->field_158[0];
    u16 index = sub_81368C4(4);

    script->field_178 = index;
    object->sub_8047154(byte_83A05EC[object->field_214_18 * 16 + object->direction + 8] + 4, 0);
    object->field_214_0 = 4;
    object->sprite->animationEndAction = 1;
    object->sprite->speed = data[script->field_178 + 34];
    script->field_17E_0 = 1;
    object->field_20C_10 = 0;
    object->collidesWithObjects = 0;
    handlers->field_0 = sub_8147E7C;
}
#endif

HANDLER(sub_8147E7C) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)script->field_158[0];
    FieldObject* target;
    u8 brother;
    s32 dx;
    s32 dy;

    if (script->field_17E_0) {
        if (!object->sprite->animationComplete) {
            return;
        }
        script->field_17A = (s8)data[script->field_178 + 38];
        object->sub_8047154(byte_83A05EC[object->field_214_18 * 16 + object->direction + 8] + 8, 0);
        object->sprite->animationEndAction = 0;
        script->field_17E_0 = 0;
        return;
    }
    script->field_17A--;
    if (script->field_17A != 0) {
        return;
    }
    PICK_TARGET(target);
    dx = target->x - object->x;
    dy = target->y - object->y;
    if (abs(dx) > abs(dy)) {
        object->sprite->animation = 1;
        object->sprite->hFlip = dx < 0;
        object->direction = dx < 0 ? 6 : 2;
    } else {
        object->sprite->animation = dy < 0 ? 0 : 2;
        object->direction = dy < 0 ? 0 : 4;
    }
    object->sub_8047154(byte_83A05EC[object->field_214_18 * 16 + object->direction + 8] + 12, 0);
    object->field_214_0 = 1;
    object->sprite->animationEndAction = 1;
    handlers->field_0 = sub_8148038;
}

HANDLER(sub_8148038) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)script->field_158[0];
    FieldObjectEventA8* work = &script->field_A8;
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;

    if (!object->sprite->animationComplete) {
        return;
    }
    sub_81488F0(child);
    switch (DIVIDE(object->direction, 2)) {
        case 0:
            child->sub_8047F60(object->x, object->y - object->field_276,
                               object->z + object->height + 0x800, 1, 0);
            break;
        case 1:
            child->sub_8047F60(object->x + 0xA00, object->y,
                               object->z + object->height + 0x800, 1, 0);
            break;
        case 2:
            child->sub_8047F60(object->x, object->y,
                               object->z + object->height + 0x800, 1, 0);
            break;
        case 3:
            child->sub_8047F60(object->x - 0xA00, object->y,
                               object->z + object->height + 0x800, 1, 0);
            break;
        default:
            break;
    }
    child->sub_804776C(1);
    child->setSpriteActive(1);
    {
        u32 index = sub_81DD77C(4, genrand_int32());
        child->sprite->speed = ((s16*)work)[4 + index];
    }
    child->field_2E4 = child->x;
    child->field_2E8 = child->y;
    child->field_2EC = child->z;
    child->field_2F4 = 0;
    child->field_2F0 = 0;
    child->field_30A[0] = 256;
    child->field_30A[1] = 384;
    child->field_32C = 0;
    child->field_328 = 0;
    child->field_30A[2] = 192;
    child->field_30A[3] = 320;
    script->field_17A = *(u16*)(data + script->field_178 * 2 + 42);
    object->sub_8047154(byte_83A05EC[object->field_214_18 * 16 + object->direction + 8] + 16, 0);
    object->field_214_0 = 1;
    object->sprite->animationEndAction = 0;
    handlers->field_0 = sub_8148264;
}

HANDLER(sub_8148264) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)script->field_158[0];
    FieldObjectEventA8* work = &script->field_A8;
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    u8 brother;
    FieldObject* target;

    if (!sub_80FBD44(fieldManager, &brother)) {
        script->field_17A = ((s16*)work)[20 + script->field_178];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_8147B9C;
        return;
    }
    target = *(fieldManager->objects + brother);
    if (sub_813B8A8(child, target) && sub_813B878(child, target) && target->state == 5) {
        child->field_30A[2] = 1280;
        child->field_30A[3] = 1280;
        child->field_20C_11 = 0;
        handlers->field_0 = sub_81486F8;
        return;
    }
    {
        s32 z;
        s32 value;

        if (fieldManager->leader->state != 4 && fieldManager->follower->state != 4) {
            z = fieldManager->leader->z + fieldManager->leader->height + 0x2900;
            value = *(u16*)(data + script->field_178 * 2 + 58);
        } else {
            z = fieldManager->leader->z + fieldManager->leader->height;
            value = *(u16*)(data + script->field_178 * 2 + 50);
        }
        {
            s32 adjusted = value;
            if (child->field_30A[0] < 0) {
                adjusted = -adjusted;
            }
            child->field_30A[0] = adjusted;
        }
        {
            s32 adjusted = value + 128;
            if (child->field_30A[1] < 0) {
                adjusted = -adjusted;
            }
            child->field_30A[1] = adjusted;
        }
        if (abs(target->x - child->x) >= abs(target->y - child->y)) {
            child->field_30A[2] = 320;
            child->field_30A[3] = 192;
        } else {
            child->field_30A[2] = 192;
            child->field_30A[3] = 320;
        }
        sub_813A44C(child, target->x, target->y, z, value, false);
        child->field_2D8 = child->velocityX;
        child->field_2DA = child->velocityY;
        child->gravity = child->field_2DC << 1;
        child->field_2E4 += child->field_2D8;
        child->field_2E8 += child->field_2DA;
        child->field_2EC += child->gravity;
        {
            s32 firstValue = word_8198584[child->field_32C / 256 & 0xFF] / 64;
            s32 secondValue = word_8198504[child->field_328 / 256 & 0xFF] / 64;

            child->x = child->field_2E4 + firstValue * DIVIDE(child->field_2F4, 256);
            child->y = child->field_2E8 + secondValue * DIVIDE(child->field_2F0, 256);
            child->height += child->gravity;
            child->field_32C = (((child->field_32C + child->field_30A[2]) / 256) & 0xFF) << 8;
            child->field_328 = (((child->field_328 + child->field_30A[3]) / 256) & 0xFF) << 8;
        }
        child->field_2F4 += child->field_30A[0];
        if (child->field_2F4 < 0 || child->field_2F4 > 22 * value) {
            child->field_2B5_4 = 1;
        }
        child->field_2F0 += child->field_30A[1];
        if (child->field_2F0 < 0 || child->field_2F0 > 22 * value) {
            child->field_2B5_6 = 1;
        }
        if (child->field_2B5_4) {
            child->field_30A[0] = -child->field_30A[0];
            child->field_2B5_4 = 0;
        }
        if (child->field_2B5_6) {
            child->field_30A[1] = -child->field_30A[1];
            child->field_2B5_6 = 0;
        }
        if (!child->field_20C_0) {
            child->setSpriteActive(0);
            object->field_20C_10 = 1;
            handlers->field_0 = sub_8147B9C;
        }
        child->velocityX = child->x - child->previousX;
        child->velocityY = child->y - child->previousY;
        if (--script->field_17A == 0) {
            child->field_2E4 = child->x;
            child->field_2E8 = child->y;
            child->field_2F4 = 0;
            child->field_2F0 = 0;
            child->field_30A[0] = 256;
            child->field_30A[1] = 256;
            child->field_32C = 0;
            child->field_328 = 0;
            child->field_30A[2] = 1280;
            child->field_30A[3] = 1280;
            child->field_20C_11 = 0;
            handlers->field_0 = sub_81486F8;
        }
    }
}

HANDLER(sub_81486F8) {
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    s32 firstValue = word_8198584[child->field_32C / 256 & 0xFF] / 64;
    s32 secondValue = word_8198504[child->field_328 / 256 & 0xFF] / 64;

    child->x = child->field_2E4 + firstValue * DIVIDE(child->field_2F4, 256);
    child->y = child->field_2E8 + secondValue * DIVIDE(child->field_2F0, 256);
    {
        u16 index = child->script.field_178;
        u8* data = (u8*)child->script.field_158[0];
        s32 value = *(u16*)(data + index * 2 + 66);

        child->height += value;
        child->field_30A[0] = value;
        child->field_30A[1] = value + 128;
        child->field_2F4 += child->field_30A[0];
        if (child->field_2F4 < 0 || child->field_2F4 > value + 0xC00) {
            child->field_2F4 = value + 0xC00;
        }
        child->field_2F0 += child->field_30A[1];
        if (child->field_2F0 < 0 || child->field_2F0 > value + 0xC00) {
            child->field_2F0 = value + 0xC00;
        }
        child->field_32C += child->field_30A[2];
        if (child->field_32C > 0xFF00) {
            child->field_32C = 0;
        }
        child->field_328 += child->field_30A[3];
        if (child->field_328 > 0xFF00) {
            child->field_328 = 0;
        }
    }
    child->velocityX = child->x - child->previousX;
    child->velocityY = child->y - child->previousY;
    if (child->height > 0x13FFF) {
        child->sub_804776C(0);
        child->setSpriteActive(0);
        object->field_20C_10 = 1;
        handlers->field_0 = sub_8147B9C;
    }
}
