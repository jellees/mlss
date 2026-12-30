#include "global.h"
#include "common.h"
#include "event/event.h"
#include "sprite.h"
#include "field/field.h"
#include "field/field_object.h"
#include "field/field_monster.h"
#include "field/field_player_character.h"
#include "field/field_sprite_layout.h"
#include "field_object_behavior0814DCC4.h"
#include "random.h"

#define SQRT ((int (*)(int))dword_3001038)
#define DIVIDE                                                     \
    ((int (*)(int, int))((u8*)dword_3001038                        \
                         + ((u8*)&loc_819832C - (u8*)&loc_8198220)))

// Not matching yet. Only the register that holds the result differs.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_814DCC4.s\"");
#else
u8 sub_814DCC4(FieldObject* object) {
    s16 bounds[8];
    sub_8139BB0(bounds, object, 34, 0);
    u8 result = sub_80FBDE0(bounds, object, 0x7FFF, 0);
    if (!result) goto done;
    result = 1;
done:
    return result;
}
#endif

HANDLER(sub_814DCFC) {
    sub_814DB34(fieldManager, object);
    handlers->field_0 = sub_814D838;
}

HANDLER(sub_814DD14) {
    if (!sub_813B650(object)) {
        handlers->field_0 = sub_814D35C;
    }
}

BEHAVIOR(sub_814DD34) {
}

BEHAVIOR(sub_814DD38) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    sub_8139AA0((FieldMonster*)object);
    ((FieldMonster*)object)->field_33D_3 = 1;
    sub_814C04C(object);
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_814C5C4;
    object->script.handlers.field_4 = sub_814C5C4;
    object->script.handlers.field_8 = sub_814C5C4;
}

BEHAVIOR(sub_814DD98) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    sub_8139AA0((FieldMonster*)object);
    ((FieldMonster*)object)->field_33D_3 = 1;
    sub_814C04C(object);
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_814C0CC;
    object->script.handlers.field_4 = sub_814C0CC;
    object->script.handlers.field_8 = sub_814C0CC;
}

HANDLER(sub_814DDF8) {
    if (fieldManager->objects[0]->field_20C_0 && fieldManager->objects[1]->field_20C_0) {
        handlers->field_0 = sub_814D35C;
    } else if (!sub_813B564(object)) {
        handlers->field_0 = sub_814DC6C;
    }
}

BEHAVIOR(sub_814DE4C) {
    FieldObject* subclass = ((FieldMonster*)object)->field_344;
    FieldObjectEvent* script = &object->script;
    FieldObjectEvent* subclassScript = &subclass->script;
    ((FieldMonster*)object)->field_33E_4 = 1;
    if (object->sprite->animation == 1) {
        object->field_272 = 0xA00;
        object->field_274 = 0x1000;
        object->field_276 = 0xA00;
    }
    sub_814E378(object);
    object->field_214_0 = 1;
    ((FieldMonster*)object)->field_33D_3 = 1;
    sub_814E4A4(subclass);
    Sprite* sprite = object->sprite;
    s8 dataByte = ((s8*)object->script.field_158[1])[8];
    sprite->hFlip = dataByte;
    script->field_166 = (u8)object->sprite->animation;
    script->field_184 = object->x;
    script->field_188 = object->y;
    script->field_178 = sub_81DD77C(4, genrand_int32());
    subclassScript->handlers.field_0 = NULL;
    script->behavior = sub_814DF7C;
    script->handlers.field_0 = sub_814E060;
    if (fieldManager->roomId == 0x197) {
        script->field_17A = 15;
        script->handlers.field_0 = sub_813B1E8;
        script->handlers.field_C = sub_814E060;
    }
}

BEHAVIOR(sub_814DF7C) {
    FieldObject* subclass = ((FieldMonster*)object)->field_344;
    FieldObjectEvent* script = &object->script;
    FieldObjectEvent* subclassScript = &subclass->script;
    script->handlers.field_0(fieldManager, object, &script->handlers);
    if (subclassScript->handlers.field_0) {
        subclassScript->handlers.field_0(fieldManager, subclass, &subclassScript->handlers);
        if ((u8)subclass->method13() || subclass->field_214_21 || !subclass->field_20C_0
            || sub_813A068(fieldManager, subclass, subclass->x, subclass->y,
                           subclass->z + subclass->height, 1, NULL)) {
            subclassScript->handlers.field_0 = NULL;
            subclass->field_20C_11 = 1;
            sub_8150590(subclass);
            sub_814E410(object, &script->handlers);
        }
    }
}

HANDLER(sub_814E060) {
    s16 bounds[8];
    u8 brother;
    if (!sub_80FBD44(fieldManager, &brother)) {
        return;
    }
    FieldObject* target = *(fieldManager->objects + brother);
    if (sub_814E820(object, target)) {
        handlers->field_0 = sub_81505A8;
        return;
    }
    brother = !brother;
    target = *(fieldManager->objects + brother);
    if (target->field_20C_0 & ((FieldPlayerCharacter*)target)->field_352_3) {
        if (sub_814E820(object, target)) {
            handlers->field_0 = sub_81505A8;
            return;
        }
    }
    if (((FieldMonster*)object)->field_344->script.handlers.field_0 == NULL) {
        handlers->field_0 = sub_814E108;
    }
}

HANDLER(sub_814E108) {
    FieldObjectEvent* script = &object->script;
    s16* work = script->field_A8.work;
    object->sprite->animationEndAction = 1;
    object->sprite->speed = work[sub_81DD77C(4, genrand_int32()) + 4];
    switch (script->field_166) {
    case 0:
        sprite_set_animation(object->sprite, 4, -1, NULL, 0);
        break;
    case 1:
        sprite_set_animation(object->sprite, 5, -1, NULL, 0);
        break;
    default:
        break;
    }
    sprite_update(object->sprite);
    script->field_178 = sub_81DD77C(4, genrand_int32());
    handlers->field_0 = sub_8150618;
}

// Not matching yet. The register allocation and some branches differ, and the draft is 28 bytes short.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_814E1BC.s\"");
#else
HANDLER(sub_814E1BC) {
    FieldObjectBehaviorHandlers* handlersCopy = handlers;
    FieldObjectEvent* script = &object->script;
    s16* work = script->field_A8.work;
    s16 bounds[8];
    u8 brother;
    if (!sub_80FBD44(fieldManager, &brother)) {
        handlersCopy->field_0 = sub_814E060;
        return;
    }
    FieldObject* target = *(fieldManager->objects + brother);
    bool move = false;
    switch (script->field_166) {
    case 0: {
        if (sub_814E820(object, target)) {
            move = true;
            break;
        }
        brother = !brother;
        target = *(fieldManager->objects + brother);
        bool bits = target->field_20C_0 & ((FieldPlayerCharacter*)target)->field_352_3;
        if (bits) {
            if (sub_814E820(object, target)) {
                move = true;
                break;
            }
        }
        handlersCopy->field_0 = sub_814E060;
        return;
    }
    case 1: {
        if (sub_814E820(object, target)) {
            move = true;
            break;
        }
        brother = !brother;
        target = *(fieldManager->objects + brother);
        bool bits = target->field_20C_0 & ((FieldPlayerCharacter*)target)->field_352_3;
        if (bits) {
            if (sub_814E820(object, target)) {
                move = true;
                break;
            }
        }
        handlersCopy->field_0 = sub_814E060;
        return;
    }
    default:
        move = true;
        break;
    }
    if (!move) {
        return;
    }
    switch (script->field_166) {
    case 0:
        if (object->y <= target->y) {
            object->velocityY = work[script->field_178];
        } else {
            object->velocityY = -work[script->field_178];
        }
        object->y += (s16)object->velocityY;
        break;
    case 1:
        if (target->y <= object->y) {
            return;
        }
        if (object->x <= target->x) {
            object->velocityX = work[script->field_178];
        } else {
            object->velocityX = -work[script->field_178];
        }
        object->x += (s16)object->velocityX;
        break;
    default:
        break;
    }
}
#endif

// Not matching yet. Only the register allocation differs.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_814E378.s\"");
#else
void sub_814E378(FieldObject* object) {
    FieldObjectEvent* script = &object->script;
    s16* work = script->field_A8.work;
    FieldObject* subclass = ((FieldMonster*)object)->field_344;
    FieldObjectEvent* subclassScript = &subclass->script;
    s16* subclassWork = subclassScript->field_A8.work;
    u8* data = (u8*)object->script.field_158[0];
    CpuSet(data, work, 4);
    data += 8;
    work[4] = (s8)data[0];
    work[5] = (s8)data[1];
    data += 2;
    work[6] = (s8)data[0];
    data += 1;
    work[7] = (s8)data[0];
    data += 1;
    CpuSet(data, subclassWork, 4);
    data += 8;
    CpuSet(data, (u8*)subclassWork + 24, 4);
    data += 8;
    CpuSet(data, (u8*)subclassWork + 32, 4);
    data += 8;
    work[20] = (s8)data[0];
    work[21] = (s8)data[1];
    data += 2;
    work[22] = (s8)data[0];
    work[23] = (s8)data[1];
}
#endif

void sub_814E410(FieldObject* object, FieldObjectBehaviorHandlers* handlers) {
    s16* work = object->script.field_A8.work;
    object->field_20C_10 = 1;
    object->sprite->animationEndAction = 0;
    object->field_214_0 = 1;
    sprite_set_animation(object->sprite, object->script.field_166, -1, NULL, 0);
    sprite_update(object->sprite);
    object->script.field_17A = work[sub_81DD77C(4, genrand_int32()) + 20];
    handlers->field_0 = sub_813B1E8;
    handlers->field_C = sub_814E060;
}

void sub_814E4A4(FieldObject* object) {
    object->field_214_0 = 4;
    object->sprite->speed = 16;
    sprite_set_animation(object->sprite, 8, -1, NULL, 0);
    sprite_update(object->sprite);
    object->field_278 = 0x800;
    object->field_272 = 0x800;
    object->field_27A = 0x600;
    object->field_274 = 0x600;
    object->field_27C = 0x600;
    object->field_276 = 0x600;
    object->field_20C_11 = 1;
    object->field_20C_13 = 0;
    object->field_20C_10 = 0;
    object->field_20C_18 = 0;
    object->field_20C_26 = 1;
}

// Not matching yet. Only the register allocation differs.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_814E554.s\"");
#else
void sub_814E554(FieldObject* object, u8 arg) {
    FieldObject* subclass = ((FieldMonster*)object)->field_344;
    FieldObjectEvent* subclassScript = &subclass->script;
    s16* work = object->script.field_A8.work;
    u16 speed;
    if (arg == 0) {
        u16 value = (u16)work[sub_81DD77C(4, genrand_int32()) + 12];
        object->gravity = value;
        object->field_2C8 = value;
        speed = (u16)work[sub_81DD77C(4, genrand_int32()) + 16];
    } else if (arg == 1) {
        speed = (u16)work[sub_81DD77C(4, genrand_int32())];
    }
    switch (subclassScript->field_166) {
    case 0:
        if (subclass->sprite->hFlip) {
            object->sub_8047F60(subclass->x - 0x1400, subclass->y,
                                subclass->z + subclass->height + 0xB00, 1,
                                subclassScript->field_166);
            object->velocityX = -speed;
            object->velocityY = subclassScript->field_166;
        } else {
            object->sub_8047F60(subclass->x + 0x1400, subclass->y,
                                subclass->z + subclass->height + 0xB00, 1,
                                subclassScript->field_166);
            object->velocityX = speed;
            object->velocityY = subclassScript->field_166;
        }
        break;
    case 1:
        object->sub_8047F60(subclass->x, subclass->y + 0x2000,
                            subclass->z + subclass->height + 0xB00,
                            subclassScript->field_166, 0);
        object->velocityX = 0;
        object->velocityY = speed;
        break;
    default:
        break;
    }
    object->sprite->speed = 16;
    object->field_214_0 = 1;
    object->sub_804776C(1);
    object->setSpriteActive(1);
}
#endif

// Not matching yet. The register and stack allocation differ, and the draft is 8 bytes short.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_814E6D8.s\"");
#else
u8 sub_814E6D8(FieldManager* fieldManager, FieldObject* object, FieldObject* other) {
    DIVIDE(object->x, 256);
    DIVIDE(object->y, 256);
    DIVIDE(object->z + object->height, 256);
    DIVIDE(other->x, 256);
    DIVIDE(other->y, 256);
    DIVIDE(other->z + other->height, 256);
    s32 xOffset, xLimit, yOffset, yLimit;
    switch (object->script.field_166) {
    case 0:
        if (object->sprite->hFlip) {
            xOffset = 0;
            xLimit = 0x6400;
            yOffset = 0x400;
            yLimit = 0x400;
        } else {
            xOffset = 0x6400;
            xLimit = 0;
            yOffset = 0x400;
            yLimit = 0x400;
        }
        break;
    case 1:
        xOffset = 0x400;
        xLimit = 0x400;
        yOffset = 0x6400;
        yLimit = 0;
        break;
    default:
        break;
    }
    if (object->x + xOffset < other->x) {
        return 0;
    }
    if (object->x - xLimit > other->x) {
        return 0;
    }
    if (object->y + yOffset < other->y) {
        return 0;
    }
    if (object->y - yLimit > other->y) {
        return 0;
    }
    if (object->z + object->height + 0x400 < other->z + other->height) {
        return 0;
    }
    if (object->z + object->height > other->z + other->height) {
        return 0;
    }
    return 1;
}
#endif

u8 sub_814E820(FieldObject* object, FieldObject* other) {
    u8* data = (u8*)object->script.field_158[1];
    s16 mode = object->script.field_166;
    if (mode == 0) {
        if ((s8)data[9] == 1) {
            s32 half = (u16)DIVIDE(object->field_278, 2);
            if (object->x - half <= other->x && object->x + half >= other->x) {
                return 1;
            }
        }
        return 0;
    }
    if (mode != 1) {
        return 0;
    }
    if ((s8)data[9] == 1) {
        if (object->y < other->y) {
            return 0;
        }
        if (object->y - object->field_27C > other->y) {
            return 0;
        }
        return 1;
    }
    return 0;
}

// Not matching yet. The register allocation and the direction checks differ, and the draft is 8 bytes short.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_814E8B0.s\"");
#else
HANDLER(sub_814E8B0) {
    FieldObjectEvent* script = &object->script;
    u16* bounds = (u16*)object->script.field_158[1];
    s8 result = sub_8139E88(fieldManager, object, 0);
    FieldObject* target;
    if (result == 0) {
        target = fieldManager->objects[0];
    } else if (result == 1) {
        target = fieldManager->objects[1];
    } else if (result == 2) {
        target = fieldManager->leader;
    } else if (result == -1) {
        sub_815033C(object, 1);
        return;
    }
    if (((u16)bounds[12] << 8) > target->z + target->height
        || ((u16)bounds[13] << 8) < target->z + target->height) {
        sub_815033C(object, 1);
        return;
    }
    s32 dx = target->x - object->x;
    s32 dy = target->y - object->y;
    s32 absDx = dx < 0 ? -dx : dx;
    s32 absDy = dy < 0 ? -dy : dy;
    if (absDx > absDy) {
        object->sprite->animation = 1;
        object->sprite->hFlip = dx < 0;
        object->direction = dx >= 0 ? 2 : 6;
    } else {
        object->sprite->animation = dy >= 0 ? 2 : 0;
        object->direction = dy < 0 ? 4 : 0;
    }
    if (sub_814EE18(object, target)) {
        u16* data = (u16*)script->field_158[0];
        if (script->field_17C >= (s16)data[13]) {
            script->field_178 += (u16)data[14];
            if (script->field_178 > (s16)data[15]) {
                script->field_178 = (u16)data[15];
            }
        }
        script->field_17C = 0;
        sub_815041C(object, 4);
        handlers->field_0 = sub_8150498;
        return;
    }
    s32 dx2 = target->x - object->x;
    s32 dy2 = target->y - object->y;
    u16 angle;
    if (dx2 | dy2) {
        angle = (u32)(sub_80E9594(dx2, dy2) + 16) >> 8;
    } else {
        angle = 0xFF;
    }
    object->angle = angle;
    s16 bounds2[8];
    sub_8139BB0(bounds2, object, 40, 16);
    bounds2[0] = -bounds2[0];
    bounds2[3] = -bounds2[3];
    u16 speed = sub_80FBB50(bounds2, object, target, 0x7FFF, 0x7FFF) ? object->field_2F8
                                                                    : object->field_23E;
    s32 z = target->z + target->height + (sub_813B178(target, object) > 8192 ? 0x2900 : 0x800);
    sub_813A44C(object, target->x, target->y, z, speed, false);
    sub_813B5B4(object);
    script->field_17C++;
}
#endif

// Not matching yet. The register allocation and the direction checks differ, and the draft is 12 bytes too long.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_814EADC.s\"");
#else
HANDLER(sub_814EADC) {
    FieldObjectEvent* script = &object->script;
    s16* work = script->field_A8.work;
    u16* bounds = (u16*)script->field_158[1];
    if (sub_8139E88(fieldManager, object, 0) == -1) {
        return;
    }
    u8 brother;
    int index;
    if (sub_80FBD44(fieldManager, &brother)) {
        index = brother;
    } else {
        index = fieldManager->field_208_1;
    }
    FieldObject* target = fieldManager->objects[index];
    if (((u16)bounds[12] << 8) > target->z + target->height) {
        return;
    }
    if (((u16)bounds[13] << 8) < target->z + target->height) {
        return;
    }
    int picked = sub_81DD77C(4, genrand_int32());
    object->field_23E = (u16)work[picked];
    object->field_2BC = (s16)work[picked];
    object->field_2F8 = (u16)work[picked + 8];
    object->gravity = (s16)work[picked + 12];
    s32 dx = target->x - object->x;
    s32 dy = target->y - object->y;
    s32 absDx = dx < 0 ? -dx : dx;
    s32 absDy = dy < 0 ? -dy : dy;
    if (absDx > absDy) {
        object->sprite->animation = 1;
        object->sprite->hFlip = dx < 0;
        s32 dir = dx >= 0 ? 2 : 6;
        object->direction = dir;
    } else {
        object->sprite->animation = dy >= 0 ? 2 : 0;
        s32 dir = dy < 0 ? 4 : 0;
        object->direction = dir;
    }
    sprite_set_animation(object->sprite, object->sprite->animation, -1, NULL);
    object->sub_8047154(((object->direction >> 2) & 1) << 1, 0);
    sub_815033C(object, 0);
}
#endif

HANDLER(sub_814EC48) {
    FieldObjectEvent* script = &object->script;
    s16* work = script->field_A8.work;
    if (!script->field_17E_2) {
        object->setSpriteActive(1);
        object->sub_8046A90(2, 0, 256, (u16)work[sub_81DD77C(4, genrand_int32()) + 20]);
        object->sub_8046D18();
        script->field_17E_2 = 1;
    }
    if (!object->sub_8047A3C()) {
        object->sub_80479A8();
        object->field_20C_7 = 1;
        object->collidesWithBrothers = 1;
        object->blocksBrothers = 1;
        script->field_17E_2 = 0;
        handlers->field_0 = sub_814E8B0;
    }
}

HANDLER(sub_814ECE0) {
    FieldObjectEvent* script = &object->script;
    s16* work = object->script.field_A8.work;
    if (!script->field_17E_2) {
        object->sub_8046A90(2, 0, 16, (u16)work[sub_81DD77C(4, genrand_int32()) + 20]);
        object->sub_8046D18();
        script->field_17E_2 = 1;
    }
    if (!object->sub_8047A3C()) {
        object->sub_80479A8();
        object->setSpriteActive(0);
        object->x = script->field_184;
        object->y = script->field_188;
        object->z = script->field_18C;
        object->height = script->field_190;
        script->field_178 = (u16)((u16*)script->field_158[0])[12];
        object->field_20C_7 = 0;
        object->collidesWithBrothers = 0;
        object->blocksBrothers = 0;
        script->field_17E_2 = 0;
        handlers->field_0 = sub_814EADC;
    }
}

// Not matching yet. Only the register allocation differs.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_814EDAC.s\"");
#else
void sub_814EDAC(FieldObject* object) {
    FieldObjectEvent* script = &object->script;
    s16* work = script->field_A8.work;
    s8* data = (s8*)script->field_158[0];
    CpuSet(data, work, 4);
    data += 8;
    work[4] = (s8)data[0];
    work[5] = (s8)data[1];
    data += 2;
    work[6] = (s8)*data++;
    work[7] = (s8)*data++;
    CpuSet(data, (u8*)work + 16, 4);
    data += 8;
    work[20] = (s8)data[0];
    work[21] = (s8)data[1];
    data += 2;
    work[22] = (s8)*data++;
    work[23] = (s8)*data++;
}
#endif

// Not matching yet. The register and stack allocation differ, and the draft is 8 bytes short.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_814EE18.s\"");
#else
u8 sub_814EE18(FieldObject* object, FieldObject* other) {
    s32 otherX = other->x;
    s32 otherY = other->y;
    s32 objectX = object->x;
    s32 objectY = object->y;
    s16 bounds[8];
    sub_8139BB0(bounds, object, 40, 8);
    bounds[0] = -bounds[0];
    bounds[3] = -bounds[3];
    if (!sub_80FBB50(bounds, object, other, 0x7FFF, 0x7FFF)) {
        return 0;
    }
    s32 dx = otherX - objectX;
    s32 absDx = dx >= 0 ? dx : -dx;
    s32 dy = otherY - objectY;
    s32 absDy = dy >= 0 ? dy : -dy;
    if (absDx >= absDy) {
        if (absDx > 0x3000) {
            s32 x = objectY - (otherY - other->field_276 - absDx);
            s32 y = otherY + absDx - objectY;
            if (dx < 0) {
                return sub_8150388(other, x, y, 2, 1, 3);
            }
            return sub_8150388(other, x, y, 6, 7, 5);
        }

        if (dx < 0) {
            if (object->direction != 2 && other->direction == 2) {
                return 1;
            }
            if (otherY < objectY) {
                return other->direction == 3;
            }
            return other->direction == 1;
        }

        if (dx >= 0) {
            if (object->direction != 6 && other->direction == 6) {
                return 1;
            }
            if (otherY >= objectY) {
                return other->direction == 7;
            }
            return other->direction == 5;
        }

    }
    if (absDy > 0x3000) {
        s32 x = objectX - (otherX - DIVIDE(other->field_272, 2) - absDy);
        s32 y = otherX + DIVIDE(other->field_272, 2) + absDy - objectX;
        if (dy < 0) {
            return sub_8150388(other, x, y, 4, 5, 3);
        }
        return sub_8150388(other, x, y, 0, 7, 1);
    }

        if (dy < 0) {
            if (object->direction != 4 && other->direction == 4) {
                return 1;
            }
            if (otherX < objectX) {
                return other->direction == 3;
            }
            return other->direction == 5;
        }

        if (dy >= 0) {
            if (object->direction != 0 && other->direction == 0) {
                return 1;
            }
            if (otherX < objectX) {
                return other->direction == 1;
            }
            return other->direction == 7;
        }
}
#endif

HANDLER(sub_814F06C) {
    FieldObjectEvent* script = &object->script;
    s16* work = script->field_A8.work;
    u8 brother;
    if (sub_80FBD44(fieldManager, &brother)) {
        FieldObject* target = *(fieldManager->objects + brother);
        if (sub_8150270(object, target)) {
            s32 newX;
            s32 newY;
            if (sub_81DD77C(100, genrand_int32()) & 1) {
                int (*divide)(int, int) = DIVIDE;
                s32 dx = target->x - object->x;
                s32 dy = target->y - object->y;
                s32 dir = (dx | dy) ? (sub_80E9594(dx, dy) + 0x1000) >> 13 & 7 : -1;
                switch (divide(dir, 2)) {
                case 0:
                    newX = object->x - 0x600;
                    newY = object->y - 0x1500;
                    break;
                case 1:
                    newX = object->x + 0x1200;
                    newY = object->y - 0x600;
                    break;
                case 2:
                    newX = object->x + 0x500;
                    newY = object->y;
                    break;
                case 3:
                    newX = object->x - 0x1200;
                    newY = object->y;
                    break;
                }
            } else {
                s32 dx = target->x - object->x;
                s32 dy = target->y - object->y;
                s32 dir = (dx | dy) ? (sub_80E9594(dx, dy) + 0x1000) >> 13 & 7 : -1;
                switch (dir) {
                case 0:
                    newX = object->x - 0x600;
                    newY = object->y - 0x1500;
                    break;
                case 1:
                    newX = object->x + 0x1200;
                    newY = object->y;
                    break;
                case 2:
                    newX = object->x + 0x500;
                    newY = object->y + 0xA00;
                    break;
                case 3:
                    newX = object->x - 0x1200;
                    newY = object->y;
                    break;
                }
            }
            s32 z = object->z + object->height + 0x300;
            if (!sub_813A068(fieldManager, ((FieldMonster*)object)->field_344, newX, newY, z, 1,
                             NULL)) {
                sub_814FDEC(fieldManager, object, 0, 1);
                script->field_17C = 0;
                handlers->field_0 = sub_814F298;
                return;
            }
        }
    }
    if (sub_813B564(object)) {
        return;
    }
    u16 distance = (u16)work[sub_81DD77C(2, genrand_int32()) + 24];
    s16 speed = work[sub_81DD77C(4, genrand_int32())];
    sub_813A5C8(object, distance, speed);
}

HANDLER(sub_814F298) {
    switch (object->script.field_17C) {
    case 0:
        if (object->sprite->animationComplete) {
            sub_814FDEC(fieldManager, object, 1, 1);
            object->script.field_17C++;
        }
        break;
    case 1:
        if (object->sprite->animationComplete) {
            sub_814FDEC(fieldManager, object, 2, 1);
            object->script.field_17C++;
        }
        break;
    case 2:
        if (object->sprite->animationTicks > 0x5F) {
            object->field_20C_10 = 0;
            ((FieldMonster*)object)->field_344->field_20C_10 = 0;
            object->field_214_0 = 0;
            handlers->field_0 = sub_814F350;
        }
        break;
    }
}

// Not matching yet. This is a rough draft: the block order and stack use differ, and it is 216 bytes short.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_814F350.s\"");
#else
HANDLER(sub_814F350) {
    s16 bounds[8];
    FieldObjectEvent* script = &object->script;
    FieldObject* subclass = ((FieldMonster*)object)->field_344;
    s16* work = subclass->script.field_A8.work;
    FieldObject* other = fieldManager->leader;

    switch (script->field_17C) {
    case 0:
    case 1:
        break;
    case 2:
        if (sub_81DD77C(100, genrand_int32()) <= 59) {
            sub_814FFAC(object, 0);
            subclass->field_214_0 = 4;
            subclass->sprite->speed = work[sub_81DD77C(4, genrand_int32()) + 4];
            subclass->blocksBrothers = 0;
            subclass->collidesWithBrothers = 0;
            subclass->field_20C_7 = 0;
            subclass->field_20C_26 = 0;
            script->field_17C = 0x400;
            break;
        }
        subclass->blocksBrothers = 1;
        subclass->collidesWithBrothers = 1;
        subclass->field_20C_7 = 1;
        sub_814FFAC(object, 1);
        subclass->field_20C_26 = 1;
        {
            s16 target = sub_8150244(3);
            subclass->sub_8046A90(2, 0, target, 1);
            subclass->sub_8046B30(2, 0, target, 1);
        }
        subclass->sub_8046D18();
        subclass->sub_80479A8();
        subclass->sub_8047994();
        subclass->field_2DC = work[sub_81DD77C(4, genrand_int32()) + 8];
        subclass->gravity = work[sub_81DD77C(4, genrand_int32()) + 12];
        subclass->field_214_0 = 0;
        {
            s32 dx = other->x - subclass->x;
            s32 dy = other->y - subclass->y;
            s32 length = SQRT(dx * dx + dy * dy) / 256;
            subclass->velocityX = DIVIDE(dx, length);
            subclass->velocityY = DIVIDE(dy, length);
        }
        script->field_17C += 1;
        break;
    case 3:
        subclass->height += (s16)subclass->field_2DC;
        subclass->x += (s16)subclass->velocityX;
        subclass->y += (s16)subclass->velocityY;
        if (subclass->field_2DC <= 0) {
            subclass->sub_8046A90(2, 0, 5, sub_8150244(3) / 2);
            subclass->sub_8046B30(2, 0, 5, sub_8150244(3) / 2);
            script->field_178 = 30;
            subclass->field_214_0 = 4;
            subclass->sprite->speed = work[sub_81DD77C(4, genrand_int32()) + 4];
            script->field_17A = work[sub_81DD77C(4, genrand_int32()) + 20];
            handlers->field_0 = sub_813B1E8;
            handlers->field_C = sub_814F350;
            subclass->field_2CC = other->x;
            subclass->field_2D0 = other->y;
            script->field_17C += 1;
        }
        break;
    case 4: {
        s32 newX = subclass->field_2CC + (other->x - subclass->field_2CC) / 20;
        s32 newY = subclass->field_2D0 + (other->y - subclass->field_2D0) / 20;
        s32 newZ = other->z + other->height + 0xF00;
        sub_813A44C(subclass, newX, newY, newZ, work[sub_81DD77C(4, genrand_int32())], false);
        if (subclass->velocityX != 0 && subclass->velocityY != 0) {
            subclass->velocityX -= DIVIDE(subclass->velocityX, 2);
            subclass->velocityY -= DIVIDE(subclass->velocityY, 2);
        } else {
            s32 dx = other->x - subclass->x;
            s32 dy = other->y - subclass->y;
            s32 length = SQRT(dx * dx + dy * dy) / 256;
            if (subclass->velocityX == 0) {
                subclass->velocityX = DIVIDE(dx, length);
            }
            if (subclass->velocityY == 0) {
                subclass->velocityY = DIVIDE(dy, length);
            }
        }
        script->field_17C += 1;
        break;
    }
    case 5:
        goto case_5;
    case 6:
        subclass->x += (s16)subclass->velocityX;
        subclass->y += (s16)subclass->velocityY;
        subclass->sub_8046D18();
        if (subclass->sprite->yScale <= 160) {
            subclass->sub_80479A8();
            script->field_17E_2 = 1;
        }
        if (subclass->sprite->field_A <= 160) {
            subclass->sub_8047994();
            script->field_17E_3 = 1;
        }
        if (!subclass->field_20C_0 || subclass->field_214_21
            || (script->field_17E_2 && script->field_17E_3)) {
            object->field_20C_10 = 1;
            goto setup_subclass;
        }
        break;
    case 1024:
        if (subclass->sprite->animationComplete) {
            object->setSpriteActive(0);
            subclass->sub_804776C(0);
            script->field_178 = 15;
            handlers->field_C = handlers->field_0;
            handlers->field_0 = sub_813B1E8;
            script->field_17C += 1;
        }
        break;
    case 1025:
        sub_814FDEC(fieldManager, object, 2, 0);
        object->field_214_0 = 1;
        object->sprite->animationEndAction = 0;
        script->field_17A = 60;
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_813B360;
        script->field_144 = (void (*)(FieldManager*, FieldObject*))sub_814F06C;
        break;
    default:
        break;
    }
    goto tail;

case_5:
    sub_8139BB0(bounds, object, 40, 16);
    bounds[0] = -bounds[0];
    bounds[3] = -bounds[3];
    if (script->field_17E_4) {
        if (sub_80FBB50(bounds, object, other, 0x7FFF, 0x7FFF) != 0) {
            if (script->field_178 != 0) {
                goto case_5_done;
            }
            {
                s32 dx = other->x - subclass->x;
                s32 dy = other->y - subclass->y;
                s32 length = SQRT(dx * dx + dy * dy) / 256;
                subclass->velocityX = DIVIDE(dx, length);
                subclass->velocityY = DIVIDE(dy, length);
            }
            script->field_17E_4 = 0;
            script->field_17C += 1;
            return;
        }
        goto case_5_done;
    }
    if (sub_80FBB50(bounds, object, other, 0x7FFF, 0x7FFF) == 0) {
        script->field_17E_4 = 1;
    }
case_5_done:
    // Move the subclass by its velocity and update its sprite animations.
    subclass->x += (s16)subclass->velocityX;
    subclass->y += (s16)subclass->velocityY;
    subclass->height += (s16)subclass->field_2DC;
    subclass->field_2DC -= (s16)subclass->gravity;
    subclass->sub_8046D18();
    if ((u16)subclass->sprite->yScale <= 160) {
        subclass->sub_80479A8();
        script->field_17E_2 = 1;
    }
    if (subclass->sprite->field_A <= 160) {
        subclass->sub_8047994();
        script->field_17E_3 = 1;
    }
    if (!subclass->field_20C_0 || subclass->field_214_21
        || (script->field_17E_2 && script->field_17E_3)) {
        goto setup_subclass;
    }
    if (script->field_178 != 0) {
        script->field_178 -= 1;
    }
    script->field_17C -= 1;
    goto tail;

setup_subclass:
    script->field_17E_2 = 0;
    script->field_17E_3 = 0;
    subclass->sub_8047F60(object->x, object->y, object->z + object->height, 1, 0);
    subclass->sub_804776C(0);
    subclass->setSpriteActive(0);
    script->field_17A = work[sub_81DD77C(4, genrand_int32()) + 20];
    handlers->field_0 = sub_813B1E8;
    handlers->field_C = sub_813B360;
    script->field_144 = (void (*)(FieldManager*, FieldObject*))sub_814F06C;
    return;

tail:
    subclass->field_272 = sub_81501E4(subclass->sprite->field_A);
    subclass->field_274 = sub_8150178(subclass->sprite->field_A);
    subclass->field_276 = sub_8150118(subclass->sprite->field_A);
    return;
}
#endif

void sub_814FC88(FieldObject* object) {
    s16* work = object->script.field_A8.work;
    FieldObject* subclass = ((FieldMonster*)object)->field_344;
    object->sub_8047F60(subclass->x, subclass->y, subclass->z + subclass->height, 1, 0);
    object->field_214_0 = 4;
    sprite_set_animation(object->sprite, 12, -1, NULL, 0);
    object->field_20C_11 = 1;
    object->field_20C_13 = 0;
    object->field_20C_14 = 0;
    object->field_20C_18 = 0;
    object->field_20C_15 = 1;
    object->field_20C_26 = 1;
    u8* data = (u8*)object->script.field_158[0];
    CpuSet(data + 28, (u8*)work + 16, 4);
    work[12] = (s8)data[36];
    work[13] = (s8)data[37];
    work[14] = (s8)data[38];
    work[15] = (s8)data[39];
    work[4] = (s8)data[40];
    work[5] = (s8)data[41];
    work[6] = (s8)data[42];
    work[7] = (s8)data[43];
    work[20] = (s8)data[44];
    work[21] = (s8)data[45];
    work[22] = (s8)data[46];
    work[23] = (s8)data[47];
    CpuSet(data + 48, work, 4);
}

void sub_814FDEC(FieldManager* fieldManager, FieldObject* object, u16 arg2, u8 arg3) {
    s16* work = object->script.field_A8.work;
    object->sprite->speed = work[sub_81DD77C(4, genrand_int32()) + 4];
    object->field_214_0 = 1;
    if (arg3 != 0) {
        u8 brother;
        FieldObject* target;
        if (sub_80FBD44(fieldManager, &brother)) {
            target = *(fieldManager->objects + brother);
        } else {
            target = *(fieldManager->objects + fieldManager->field_208_1);
        }
        s32 dx = target->x - object->x;
        s32 dy = target->y - object->y;
        if ((dx < 0 ? -dx : dx) > (dy < 0 ? -dy : dy)) {
            object->sprite->animation = 1;
            object->sprite->hFlip = dx < 0;
            object->direction = dx < 0 ? 6 : 2;
        } else {
            object->sprite->animation = dy < 0 ? 0 : 2;
            object->direction = dy < 0 ? 0 : 4;
        }
    }
    switch (arg2) {
    case 0:
        object->sub_8047154(byte_83A05EC[object->field_214_18 * 16 + object->direction + 8] + 4, 0);
        object->sprite->animationEndAction = 1;
        break;
    case 1:
        object->sub_8047154(byte_83A05EC[object->field_214_18 * 16 + object->direction + 8] + 8, 0);
        object->sprite->animationEndAction = 1;
        break;
    case 2:
        object->sub_8047154(byte_83A05EC[object->field_214_18 * 16 + object->direction + 8] + 12, 0);
        object->sprite->animationEndAction = 1;
        break;
    default:
        return;
    }
}

void sub_814FFAC(FieldObject* object, u8 arg) {
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    s32 newX;
    s32 newY;
    if (arg) {
        switch (byte_83A05EC[object->field_214_18 * 16 + object->direction + 8]) {
        case 0:
            newX = object->x - 0x600;
            newY = object->y - 0x1500;
            break;
        case 1:
            newX = object->x + 0x1200;
            newY = object->y - 0x600;
            break;
        case 2:
            newX = object->x + 0x500;
            newY = object->y;
            break;
        case 3:
            newX = object->x - 0x1200;
            newY = object->y;
            break;
        default:
            break;
        }
    } else {
        switch (byte_83A05EC[object->field_214_18 * 16 + object->direction + 8]) {
        case 0:
            newX = object->x - 0x600;
            newY = object->y - 0x1500;
            break;
        case 1:
            newX = object->x + 0x1200;
            newY = object->y;
            break;
        case 2:
            newX = object->x + 0x500;
            newY = object->y + 0xA00;
            break;
        case 3:
            newX = object->x - 0x1200;
            newY = object->y;
            break;
        default:
            break;
        }
    }
    s32 newHeight = object->z + object->height + 0x600;
    child->sub_8047F60(newX, newY, newHeight, 1, 0);
    if (arg) {
        sprite_set_animation(child->sprite, 12, -1, NULL, 0);
    } else {
        sprite_set_animation(child->sprite, 13, -1, NULL, arg);
    }
    sprite_update(child->sprite);
    child->sub_804776C(1);
    child->setSpriteActive(1);
}

s16 sub_8150118(s16 value) {
    if (value <= 208) {
        return 1024;
    } else if (value <= 256) {
        return 1536;
    } else if (value <= 304) {
        return 1536;
    } else if (value <= 352) {
        return 1792;
    } else if (value <= 400) {
        return 2048;
    } else if (value <= 448) {
        return 2048;
    } else if (value <= 512) {
        return 2560;
    }
    return 0;
}

s16 sub_8150178(s16 value) {
    if (value <= 208) {
        return 1280;
    } else if (value <= 256) {
        return 1792;
    } else if (value <= 304) {
        return 2304;
    } else if (value <= 352) {
        return 2816;
    } else if (value <= 400) {
        return 3072;
    } else if (value <= 448) {
        return 3328;
    } else if (value <= 512) {
        return 3840;
    }
    return 0;
}

s16 sub_81501E4(s16 value) {
    if (value <= 208) {
        return 2048;
    } else if (value <= 256) {
        return 2560;
    } else if (value <= 304) {
        return 2560;
    } else if (value <= 352) {
        return 3072;
    } else if (value <= 400) {
        return 3072;
    } else if (value <= 448) {
        return 4608;
    } else if (value <= 512) {
        return 5120;
    }
    return 0;
}

s16 sub_8150244(s8 value) {
    if (value == 0) {
        return 256;
    } else if (value == 1) {
        return 384;
    } else if (value > 1) {
        return 352;
    }
    return 16;
}

// Not matching yet. Only the register that holds the result differs.
#ifndef NONMATCHING
asm(".include \"asm/nonmatching/sub_8150270.s\"");
#else
u8 sub_8150270(FieldObject* object, FieldObject* other) {
    s16 bounds[8];
    sub_8139CAC(bounds, object, 40, 8);
    u8 result = sub_80FBB50(bounds, object, other, 48, 48);
    if (!(result << 24)) {
        return result;
    }
    return 1;
}
#endif

BEHAVIOR(sub_81502A8) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    ((FieldMonster*)object)->field_344->field_20C_10 = 0;
    sub_8139AA0((FieldMonster*)object);
    sub_814FC88(((FieldMonster*)object)->field_344);
    ((FieldMonster*)object)->field_33D_3 = 1;
    object->script.field_178 = 0;
    object->script.field_17E_0 = 0;
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_813B360;
    object->script.handlers.field_4 = sub_814F06C;
}

void sub_815033C(FieldObject* object, u8 arg) {
    object->flickerMode = FIELD_OBJECT_FLICKER_NONE;
    object->flickerTimer = 0;
    if (arg == 0) {
        object->script.handlers.field_0 = sub_814EC48;
    } else {
        object->script.handlers.field_0 = sub_814ECE0;
    }
}

u8 sub_8150388(FieldObject* object, s32 arg1, s32 arg2, u8 arg3, u8 arg4, u8 arg5) {
    s32 threshold = object->field_283 << 8;
    if (arg1 <= threshold) {
        if (arg2 <= threshold) {
            u8 code = object->direction;
            if (code == arg3 || code == arg4 || code == arg5) {
                return 1;
            }
        } else {
            u8 code = object->direction;
            if (code == arg4) {
                return 1;
            }
        }
    } else if (arg2 <= threshold) {
        u8 code = object->direction;
        if (code == arg5) {
            return 1;
        }
    } else {
        u8 code = object->direction;
        if (code == arg3) {
            return 1;
        }
    }
    return 0;
}

void sub_815041C(FieldObject* object, u8 arg) {
    s16* work = object->script.field_A8.work;
    u32 picked = sub_81DD77C(4, genrand_int32());
    object->sprite->speed = work[picked + 4];
    object->field_214_0 = 1;
    u8 value = byte_83A05EC[object->field_214_18 * 16 + object->direction + 8];
    object->sub_8047154(arg + value, 0);
}

HANDLER(sub_8150498) {
    if (sub_8139E88(fieldManager, object, 0) == -1) {
        sub_815033C(object, 1);
    } else if (!sub_814EE18(object, fieldManager->leader)) {
        object->script.field_17A = object->script.field_178;
        handlers->field_0 = sub_81506DC;
        handlers->field_C = sub_81506B4;
    }
}

BEHAVIOR(sub_81504F4) {
    ((FieldMonster*)object)->field_33E_4 = 0;
    sub_814EDAC(object);
    object->sub_8046A90(2, 0, 16, 1);
    object->sub_8046D18();
    object->sub_80479A8();
    object->setSpriteActive(0);
    object->script.field_184 = object->x;
    object->script.field_188 = object->y;
    object->script.field_18C = object->z;
    object->script.field_190 = object->height;
    object->script.field_178 = ((u16*)object->script.field_158[0])[12];
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_814EADC;
}

void sub_8150590(FieldObject* object) {
    object->sub_804776C(0);
    object->setSpriteActive(0);
}

HANDLER(sub_81505A8) {
    s16 value = object->script.field_166;
    switch (value) {
    case 0:
        sprite_set_animation(object->sprite, 6, -1, NULL, 0);
        break;
    case 1:
        sprite_set_animation(object->sprite, 7, -1, NULL, 0);
        break;
    default:
        break;
    }
    object->field_214_0 = 1;
    handlers->field_0 = sub_814E1BC;
}

HANDLER(sub_8150618) {
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    if (object->sprite->animationTicks > 223) {
        object->field_214_0 = 0;
        object->field_20C_10 = 0;
        child->field_214_21 = 0;
        u32 random = genrand_int32();
        if (sub_81DD77C(1000, random) > 249) {
            sub_814E554(child, 1);
            child->script.handlers.field_0 = sub_8150728;
        } else {
            sub_814E554(child, 0);
            child->script.handlers.field_0 = sub_815071C;
        }
        handlers->field_0 = sub_8150734;
    }
}

HANDLER(sub_81506B4) {
    sub_815041C(object, 0);
    handlers->field_C = sub_814E8B0;
    handlers->field_C(fieldManager, object, handlers);
}

HANDLER(sub_81506DC) {
    if (sub_8139E88(fieldManager, object, 0) == -1) {
        sub_815033C(object, 1);
    } else {
        object->script.field_17A--;
        if (object->script.field_17A == 0) {
            handlers->field_0 = handlers->field_C;
        }
    }
}

HANDLER(sub_815071C) {
    handlers->field_0 = sub_81507A8;
}

HANDLER(sub_8150728) {
    handlers->field_0 = sub_81507EC;
}

HANDLER(sub_8150734) {
    if (((FieldMonster*)object)->field_344 == NULL) {
        handlers->field_0 = sub_814E060;
        return;
    }
    u8 brother;
    sub_80FBD44(fieldManager, &brother);
    FieldObject* target = *(fieldManager->objects + brother);
    if (sub_814E820(object, target)) {
        handlers->field_0 = sub_81505A8;
        return;
    }
    brother = !brother;
    target = *(fieldManager->objects + brother);
    if (sub_814E820(object, target)) {
        handlers->field_0 = sub_81505A8;
    }
}

HANDLER(sub_81507A8) {
    object->height -= object->gravity;
    if (object->height <= 0) {
        object->height = 0;
        object->field_20C_11 = 0;
        handlers->field_0 = sub_8150810;
    } else {
        object->gravity += 32;
    }
}

HANDLER(sub_81507EC) {
    object->x += object->velocityX;
    object->y += object->velocityY;
}

HANDLER(sub_8150810) {
    if (object->height > 255) {
        object->gravity = object->field_2C8;
        handlers->field_0 = sub_81507A8;
    } else {
        object->x += object->velocityX;
        object->y += object->velocityY;
    }
}

void (*off_83C9FC0[])(FieldManager* fieldManager, FieldObject* object) = {
    sub_8139A6C,
    sub_8139A38,
    sub_8139A04,
    sub_81399C4,
    sub_8139988,
    sub_8139970,
    sub_813993C,
    sub_81398FC,
    sub_81394EC,
    sub_81394CC,
    sub_813C7D8,
    sub_813C72C,
    sub_813D8A0,
    sub_813D74C,
    sub_813D6A8,
    sub_813D570,
    sub_813DEE4,
    sub_814294C,
    sub_81403BC,
    sub_8142B04,
    sub_813FB44,
    sub_81427E0,
    sub_81426A4,
    sub_8142E6C,
    sub_813E468,
    sub_81433D0,
    sub_8144428,
    sub_8143894,
    sub_8145B00,
    sub_8145920,
    sub_8147010,
    sub_8145DD4,
    sub_81470F8,
    (void (*)(FieldManager*, FieldObject*))sub_8148BBC,
    sub_814BCC0,
    sub_814BAC8,
    sub_814B8C8,
    (void (*)(FieldManager*, FieldObject*))sub_8148A38,
    (void (*)(FieldManager*, FieldObject*))sub_814B5F4,
    sub_814DD98,
    sub_814DD38,
    (void (*)(FieldManager*, FieldObject*))sub_814D13C,
    sub_814DD34,
    sub_814DE4C,
    sub_81502A8,
    sub_81504F4,
    sub_8142EB4,
    sub_813C420,
    sub_813C3C8,
    sub_813C394,
    sub_813C368,
    sub_8051608,
};
