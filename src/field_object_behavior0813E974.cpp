#include "global.h"
#include "common.h"
#include "event/event.h"
#include "sprite.h"
#include "field/field.h"
#include "field/field_object.h"
#include "field/field_monster.h"
#include "field/field_player_character.h"
#include "field_object_behavior0813E974.h"
#include "random.h"

// dword_3001038 points to the IWRAM copy of the routines at loc_8198220: the square root, followed by
// the signed division (loc_819832C).
#define DIVIDE                                                     \
    ((int (*)(int, int))((u8*)dword_3001038                        \
                         + ((u8*)&loc_819832C - (u8*)&loc_8198220)))

// Facing angle (FieldObject::angle) of the vector, 0xFF if it is zero.
#define ANGLE(dx, dy) (((dx) | (dy)) ? (sub_80E9594(dx, dy) + 0x10u) >> 8 : 0xFF)

// Facing direction (FieldObject::direction) of the vector, none if it is zero.
#define DIRECTION(dx, dy, none) (((dx) | (dy)) ? ((sub_80E9594(dx, dy) + 0x1000) >> 13 & 7) : (none))

// Animation of the direction the object faces.
#define DIRECTION_ANIMATION(object) \
    byte_83A05EC[(object)->field_214_18 * 16 + (object)->direction + 8]

// Sets target to the brother found by sub_80FBD44, else to the one in field_208_1. Uses the local
// variable brother.
#define PICK_TARGET(target)                                               \
    if (sub_80FBD44(fieldManager, &brother)) {                            \
        target = *(fieldManager->objects + brother);                      \
    } else {                                                              \
        target = *(fieldManager->objects + fieldManager->field_208_1);    \
    }

// Inferred: the same test through an inline function, which gives another register allocation in
// sub_813E974, sub_813FEF4 and sub_8140840.
static inline u8 findBrother(FieldManager* fieldManager, u8* brother) {
    return sub_80FBD44(fieldManager, brother);
}

// Possible fake match: only sub_8143BE8 needs the bool result, for its register allocation.
static inline bool hasBrother(FieldManager* fieldManager, u8* brother) {
    return sub_80FBD44(fieldManager, brother) != 0;
}

#define PICK_TARGET_INLINE(target)                                        \
    if (findBrother(fieldManager, &brother)) {                            \
        target = *(fieldManager->objects + brother);                      \
    } else {                                                              \
        target = *(fieldManager->objects + fieldManager->field_208_1);    \
    }

// Box from 6 signed bytes in 16-pixel units (bounds of sub_80FBC14).
#define LOAD_BOX(bounds, data, offset)       \
    (bounds)[0] = (data)[(offset)] * 16;     \
    (bounds)[2] = (data)[(offset) + 1] * 16; \
    (bounds)[4] = (data)[(offset) + 2] * 16; \
    (bounds)[1] = (data)[(offset) + 3] * 16; \
    (bounds)[3] = (data)[(offset) + 4] * 16; \
    (bounds)[5] = (data)[(offset) + 5] * 16

// Area from 4 tile coordinates (bounds of sub_80FBDE0).
#define LOAD_AREA(bounds, data, offset)          \
    (bounds)[0] = (data)[(offset)] * 16 + 8;     \
    (bounds)[3] = (data)[(offset) + 1] * 16 + 8; \
    (bounds)[1] = (data)[(offset) + 2] * 16 + 8; \
    (bounds)[2] = (data)[(offset) + 3] * 16 + 8

// Whether the position is inside the area (pixels, bounds of sub_8139BB0).
#define IN_AREA(bounds, x, y)                                       \
    ((x) >= (bounds)[0] << 8 && (x) <= (bounds)[1] << 8             \
     && (y) >= (bounds)[3] << 8 && (y) <= (bounds)[2] << 8)

// Heights of a collision cell (FieldObject::sub_80457E8)
#define NO_TOP 0x7FFFFFFF
#define IS_CELL(floorHeight, ceilingHeight, topHeight) \
    (floor == (floorHeight) && ceiling == (ceilingHeight) && top == (topHeight))

// Possible fake match: the declarations in the middle place speed and y in their stack slots.
HANDLER(sub_813E974) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    u8 brother;
    FieldObject* target;
    s32 absoluteX;
    s32 absoluteY;
    s32 x;

    PICK_TARGET_INLINE(target);
    script->field_18C = object->z;
    script->field_190 = object->height;
    if (object->z + object->height <= target->z + target->height) {
        handlers->field_0 = sub_813F790;
        return;
    }
    switch (DIVIDE(object->direction, 2)) {
        case 0:
            if (object->y <= target->y) {
                handlers->field_0 = sub_813F790;
                return;
            }
            break;
        case 1:
            if (object->x >= target->x) {
                handlers->field_0 = sub_813F790;
                return;
            }
            break;
        case 2:
            if (object->y >= target->y) {
                handlers->field_0 = sub_813F790;
                return;
            }
            break;
        case 3:
            if (object->x <= target->x) {
                handlers->field_0 = sub_813F790;
                return;
            }
            break;
    }
    u16 speed = ((u16*)script->field_158[0])[script->field_178 + 30];
    s32 y;
    s32 dx;
    s32 dy;

    x = target->x + target->velocityX * 16;
    y = target->y + target->velocityY * 16;
    sub_813A284(object, x, y, speed, 0);
    object->velocityX /= 2;
    object->velocityY /= 2;
    sub_813B394(object, target->z + target->height, speed, 0, script->field_18C + script->field_190);
    dx = x - object->x;
    absoluteX = dx < 0 ? -dx : dx;
    dy = y - object->y;
    absoluteY = dy < 0 ? -dy : dy;
    if (absoluteX > absoluteY) {
        if (dx >= 0) {
            object->direction = 2;
        } else {
            object->direction = 6;
        }
    } else {
        if (dy >= 0) {
            object->direction = 4;
        } else {
            object->direction = 0;
        }
    }
    object->sub_8047154(object->direction >> 1, 0);
    object->sprite->speed = data[script->field_178 + 0x38];
    handlers->field_0 = sub_813EBA8;
}

// Moves the object towards the target of sub_813E974 until it hits a wall that is not one of the
// passable cells of the room.
// Possible fake match: the cells with 0xE000 are tested twice in some rooms, so the second test never
// applies.
HANDLER(sub_813EBA8) {
    int floor;
    int ceiling;
    int top;
    struct Coldef* coldef;

    if (!sub_813ADF0(object)) {
        object->field_2F4 = 0;
        object->field_2EC = object->z + object->height;
        handlers->field_0 = sub_813F790;
        return;
    }
    object->x += object->velocityX;
    object->y += object->velocityY;
    switch (object->direction) {
        case 0:
            if ((object->method13() & 1) == 0) {
                return;
            }
            coldef = object->sub_80457E8(DIVIDE(object->x, 0x1000), DIVIDE(object->y, 0x1000) - 1,
                                         &floor, &ceiling, &top);
            if (fieldManager->roomId == 0x81) {
                if (IS_CELL(NO_TOP, -1, -1)) {
                    if (object->y > 0x274FF) {
                        return;
                    }
                    if (object->x <= 0xA00) {
                        return;
                    }
                }
                if (coldef->solid) {
                    break;
                }
            }
            if (fieldManager->roomId == 0x83) {
                if (!sub_813F9DC(fieldManager, object, floor, ceiling, top)) {
                    return;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP) && object->x <= 0x8000) {
                    break;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP) && object->z + object->height <= 0x2000) {
                    break;
                }
                if (object->y > 0x26BFF && object->z + object->height <= 0x2000) {
                    break;
                }
                if (object->x > 0x19BFF && object->z + object->height <= 0x3000) {
                    break;
                }
            } else if (fieldManager->roomId == 0x157 || fieldManager->roomId == 0x16D) {
                if (IS_CELL(NO_TOP, -1, -1)) {
                    return;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP) && object->height <= 0x800) {
                    break;
                }
                if (fieldManager->roomId == 0x16D && floor >= 0 && ceiling == -1 && top == -1) {
                    if (object->height <= 0xC00) {
                        break;
                    }
                    return;
                }
            } else if (fieldManager->roomId == 0x165 || fieldManager->roomId == 0x170
                       || fieldManager->roomId == 0x171) {
                if (IS_CELL(NO_TOP, -1, -1)) {
                    return;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP)) {
                    break;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP)) {
                    if (object->height <= 0x3000) {
                        break;
                    }
                } else if (IS_CELL(0x4000, 0x4000, NO_TOP)) {
                    break;
                }
            } else if (fieldManager->roomId == 0x16B) {
                if (IS_CELL(NO_TOP, -1, -1)) {
                    return;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP)) {
                    break;
                }
            }
            if (!(((floor != 0 && ceiling != 0) || (floor == 0 && ceiling == 0)) && top == NO_TOP)) {
                break;
            }
            return;
        case 2:
            if (!(object->method13() & 2)) {
                return;
            }
            coldef = object->sub_80457E8(DIVIDE(object->x, 0x1000) + 1, DIVIDE(object->y, 0x1000),
                                         &floor, &ceiling, &top);
            if (fieldManager->roomId == 0x7A && object->x > 0x2C3FF) {
                return;
            }
            if (fieldManager->roomId == 0x81) {
                if (IS_CELL(NO_TOP, -1, -1)) {
                    if (object->y > 0x274FF) {
                        return;
                    }
                    if (object->x <= 0xA00) {
                        return;
                    }
                }
                if (coldef->solid) {
                    break;
                }
            }
            if (fieldManager->roomId == 0x83) {
                if (object->x > 0x19BFF && object->z + object->height <= 0x3000) {
                    break;
                }
            } else if (fieldManager->roomId == 0x157 || fieldManager->roomId == 0x16D) {
                if (IS_CELL(NO_TOP, -1, -1)) {
                    return;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP) && object->height <= 0x800) {
                    break;
                }
                if (fieldManager->roomId == 0x16D && floor >= 0 && ceiling == -1 && top == -1) {
                    if (object->height <= 0xC00) {
                        break;
                    }
                    return;
                }
            } else if (fieldManager->roomId == 0x165 || fieldManager->roomId == 0x170
                       || fieldManager->roomId == 0x171) {
                if (IS_CELL(NO_TOP, -1, -1)) {
                    return;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP)) {
                    break;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP)) {
                    if (object->height <= 0x3000) {
                        break;
                    }
                } else if (IS_CELL(0x4000, 0x4000, NO_TOP)) {
                    break;
                }
            } else if (fieldManager->roomId == 0x16B) {
                if (IS_CELL(NO_TOP, -1, -1)) {
                    return;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP)) {
                    break;
                }
            }
            if (!(((floor != 0 && ceiling != 0) || (floor == 0 && ceiling == 0)) && top == NO_TOP)) {
                break;
            }
            return;
        case 4:
            if (!(object->method13() & 4)) {
                return;
            }
            coldef = object->sub_80457E8(DIVIDE(object->x, 0x1000), DIVIDE(object->y, 0x1000) + 1,
                                         &floor, &ceiling, &top);
            if (fieldManager->roomId == 0x81) {
                if (IS_CELL(NO_TOP, -1, -1)) {
                    if (object->y > 0x274FF) {
                        return;
                    }
                    if (object->x <= 0xA00) {
                        return;
                    }
                }
                if (coldef->solid) {
                    break;
                }
            }
            if (fieldManager->roomId == 0x83) {
                if (!sub_813F9DC(fieldManager, object, floor, ceiling, top)) {
                    return;
                }
                if (object->y > 0x26BFF && object->z + object->height <= 0x2000) {
                    break;
                }
                if (object->x > 0x19BFF && object->z + object->height <= 0x3000) {
                    break;
                }
            } else if (fieldManager->roomId == 0x157 || fieldManager->roomId == 0x16D) {
                if (IS_CELL(NO_TOP, -1, -1)) {
                    return;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP) && object->height <= 0x800) {
                    break;
                }
                if (fieldManager->roomId == 0x16D && floor >= 0 && ceiling == -1 && top == -1) {
                    if (object->height <= 0xC00) {
                        break;
                    }
                    return;
                }
            } else if (fieldManager->roomId == 0x165 || fieldManager->roomId == 0x170
                       || fieldManager->roomId == 0x171) {
                if (IS_CELL(NO_TOP, -1, -1)) {
                    return;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP)) {
                    break;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP)) {
                    if (object->height <= 0x3000) {
                        break;
                    }
                } else if (IS_CELL(0x4000, 0x4000, NO_TOP)) {
                    break;
                }
            } else if (fieldManager->roomId == 0x16B) {
                if (IS_CELL(NO_TOP, -1, -1)) {
                    return;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP)) {
                    break;
                }
            }
            if (((floor != 0 && ceiling != 0) || (floor == 0 && ceiling == 0)) && top == NO_TOP) {
                return;
            }
            object->sub_80457E8(DIVIDE(object->x, 0x1000) - 1, DIVIDE(object->y, 0x1000) + 1, &floor,
                                &ceiling, &top);
            if (IS_CELL(0xE000, 0xE000, NO_TOP)) {
                return;
            }
            object->sub_80457E8(DIVIDE(object->x, 0x1000) + 1, DIVIDE(object->y, 0x1000) + 1, &floor,
                                &ceiling, &top);
            if (IS_CELL(0xE000, 0xE000, NO_TOP)) {
                return;
            }
            break;
        case 6:
            if (!(object->method13() & 8)) {
                return;
            }
            coldef = object->sub_80457E8(DIVIDE(object->x, 0x1000) - 1, DIVIDE(object->y, 0x1000),
                                         &floor, &ceiling, &top);
            if (fieldManager->roomId == 0x81) {
                if (IS_CELL(NO_TOP, -1, -1)) {
                    if (object->y > 0x274FF) {
                        return;
                    }
                    if (object->x <= 0xA00) {
                        return;
                    }
                }
                if (coldef->solid) {
                    break;
                }
            }
            if (fieldManager->roomId == 0x83) {
                if (!sub_813F9DC(fieldManager, object, floor, ceiling, top)) {
                    return;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP)) {
                    if (object->x <= 0x5000) {
                        break;
                    }
                    if (object->y > 0x26BFF && object->z + object->height <= 0x2000) {
                        break;
                    }
                    if (object->x > 0x19BFF && object->z + object->height <= 0x3000) {
                        break;
                    }
                }
            } else if (fieldManager->roomId == 0x157 || fieldManager->roomId == 0x16D) {
                if (IS_CELL(NO_TOP, -1, -1)) {
                    return;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP) && object->height <= 0x800) {
                    break;
                }
                if (fieldManager->roomId == 0x16D && floor >= 0 && ceiling == -1 && top == -1) {
                    if (object->height <= 0xC00) {
                        break;
                    }
                    return;
                }
            } else if (fieldManager->roomId == 0x165 || fieldManager->roomId == 0x170
                       || fieldManager->roomId == 0x171) {
                if (IS_CELL(NO_TOP, -1, -1)) {
                    return;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP)) {
                    break;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP)) {
                    if (object->height <= 0x3000) {
                        break;
                    }
                } else if (IS_CELL(0x4000, 0x4000, NO_TOP)) {
                    break;
                }
            } else if (fieldManager->roomId == 0x16B) {
                if (IS_CELL(NO_TOP, -1, -1)) {
                    return;
                }
                if (IS_CELL(0xE000, 0xE000, NO_TOP)) {
                    break;
                }
            }
if (((floor != 0 && ceiling != 0) || (floor == 0 && ceiling == 0)) && top == NO_TOP) {
                return;
            }
            break;
        default:
            return;
    }
    handlers->field_0 = sub_813F6CC;
    handlers->field_4 = sub_813F790;
}

HANDLER(sub_813F6CC) {
    u8* data = (u8*)object->script.field_158[0];

    object->field_214_0 = 1;
    object->sub_8047154(DIRECTION_ANIMATION(object) + 4, 0);
    ((FieldMonster*)object)->field_33E_3 = 1;
    object->sprite->speed = data[object->script.field_178 + 0x44];
    object->script.field_17A = ((u8*)object->script.field_158[0])[sub_81368C4(4) + 0x48];
    object->field_2DC = ((u16*)object->script.field_158[0])[38];
    object->gravity = ((u8*)object->script.field_158[0])[0x54];
    handlers->field_0 = sub_8142C88;
}

HANDLER(sub_813F790) {
    int floor;
    int ceiling;
    int top;
    u16 speed;

    object->sub_80457E8(object->x / 0x1000, object->y / 0x1000, &floor, &ceiling, &top);
    if (top != -1) {
        floor = top;
    }
    speed = ((u16*)object->script.field_158[0])[sub_81368C4(4) + 44];
    sub_813A44C(object, object->x, object->y, floor + 0x3000, speed, 0);
    object->field_214_0 = 4;
    object->sub_8047154(DIRECTION_ANIMATION(object), 0);
    handlers->field_0 = sub_8142C18;
}

HANDLER(sub_813F85C) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    u16 speed;

    object->angle =
        ANGLE(object->script.field_184 - object->x, object->script.field_188 - object->y);
    speed = ((u16*)script->field_158[0])[sub_81368C4(4) + 50];
    sub_813A284(object, script->field_184, script->field_188, speed, 0);
    object->field_214_0 = 4;
    object->sub_8047154(DIRECTION_ANIMATION(object), 0);
    object->sprite->speed = data[script->field_178 + 0x60];
    handlers->field_0 = sub_8142BCC;
}

u8 sub_813F954(FieldManager* fieldManager, FieldObject* object) {
    s16 bounds[8];
    u8 brother;
    FieldObject* target;

    if (sub_80FBD44(fieldManager, &brother)) {
        target = *(fieldManager->objects + brother);
        if (((u16*)object->script.field_158[1])[4] == 0
            || (sub_8139BB0(bounds, object, 0x12, 0), !sub_80FBDE0(bounds, target, 0x7FFF, 0))) {
            sub_8139D44(bounds, object, 0x11, 28);
            if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
                goto found;
            }
        }
    }
    return 0;
found:
    return 1;
}

u8 sub_813F9DC(FieldManager* fieldManager, FieldObject* object, int floor, int ceiling, int top) {
    switch (object->direction) {
        case 2:
            if (IS_CELL(0, 0, NO_TOP)) {
                return 0;
            }
            break;
        case 6:
            if (IS_CELL(NO_TOP, -1, -1)) {
                return 0;
            }
        case 0:
        case 4:
            if (IS_CELL(0, 0, NO_TOP)) {
                return 0;
            }
            if (IS_CELL(0x2000, -1, -1) && object->x <= 0x5000) {
                return 0;
            }
            break;
    }
    return 1;
}

HANDLER(sub_813FA68) {
    u16* data = (u16*)object->script.field_158[0];
    u8 brother;
    u8 animation;
    FieldObject* target;

    PICK_TARGET(target);
    animation = DIVIDE(DIRECTION(target->x - object->x, target->y - object->y, -1), 2);
    object->sub_8047154(animation, 0);
    object->field_2D4 = object->z + object->height + (data[18] << 12);
    object->sprite->speed = 16;
    object->field_214_0 = 1;
    handlers->field_0 = sub_8142B4C;
}

BEHAVIOR(sub_813FB44) {
    s8* data;

    ((FieldMonster*)object)->field_33E_4 = 0;
    data = (s8*)object->script.field_158[1];
    if (!(*(fieldManager->objects + object->objectIndex + data[10]))->field_20C_0) {
        object->setSpriteActive(0);
        object->sub_804776C(0);
    } else {
        object->field_20C_26 = 1;
        object->setSpriteActive(0);
        object->field_20C_10 = 0;
        object->script.behavior = nullsub_8;
        object->script.handlers.field_4 = sub_813FBE8;
    }
}

HANDLER(sub_813FBE8) {
    u8* data = (u8*)object->script.field_158[1];
    s16 bounds[8];
    int floor;
    int ceiling;
    int top;
    s32 x = object->x + object->velocityX;
    s32 y = object->y + object->velocityY;
    u8 i;
    s32 width;
    s32 offsetX;
    s32 offsetY;

    if (object->field_2DE) {
        for (i = 0; i < data[11]; i++) {
            sub_8139BB0(bounds, object, 0x22, i * 8 + 12);
            if (!IN_AREA(bounds, object->x, object->y) && IN_AREA(bounds, x, y)) {
                object->x -= object->velocityX;
                object->y -= object->velocityY;
                object->field_2DE = 0;
            }
        }
    }
    width = DIVIDE(object->field_272, 2);
    offsetX = object->velocityX <= 0 ? (object->velocityX < 0 ? -width : 0) : width;
    offsetY = object->velocityY <= 0 ? -object->field_276 : 0;
    x = object->x + object->velocityX + offsetX;
    y = object->y + object->velocityY + offsetY;
    if (object->velocityX | object->velocityY) {
        if (sub_803FBA4(object->field_290, x, y, &floor, &ceiling, &top, false, true)->solid) {
            object->velocityX = 0;
            object->velocityY = 0;
        }
    }
    sub_813B650(object);
    if (!sub_813ADF0(object)) {
        object->field_20C_14 = 1;
        object->field_20C_18 = 0;
        object->sub_8047154(0, 0);
        sub_813FDF4(fieldManager, object, handlers);
    }
}

HANDLER(sub_813FDF4) {
    s16* work = object->script.field_A8.work;
    u8 brother;
    int floor;
    int ceiling;
    int top;
    FieldObject* target;
    u16 speed;
    u16 distance;

    if (object->sub_80457E8(object->x / 0x1000, object->y / 0x1000, &floor, &ceiling, &top)->solid) {
        object->script.field_17E_5 = 1;
        return;
    }
    object->field_214_0 = 4;
    PICK_TARGET(target);
    speed = work[sub_81368C4(4)];
    distance = work[sub_81368C4(2) + 24];
    sub_813AA5C(fieldManager, object, target, distance, speed, ((s8*)work)[0x40], ((s8*)work)[0x41],
                0x22, 0);
    handlers->field_0 = sub_813FEF4;
}

// The result of the division is not used in the original either.
HANDLER(sub_813FEF4) {
    FieldObjectEvent* script = &object->script;
    s16* work = object->script.field_A8.work;
    u16* data = (u16*)object->script.field_158[0];
    u8* area = (u8*)object->script.field_158[1];
    s16 bounds[8];
    u8 brother;
    u8 i;
    FieldObject* target;

    if (((u16*)area)[4] != 0) {
        s32 x = object->x + object->velocityX;
        s32 y = object->y + object->velocityY;

        DIVIDE(object->field_272, 2);
        for (i = 0; i < area[11]; i++) {
            sub_8139BB0(bounds, object, 0x22, i * 8 + 12);
            if (IN_AREA(bounds, x, y)) {
                object->x -= object->velocityX;
                object->y -= object->velocityY;
                object->velocityX = -object->velocityX;
                object->velocityY = -object->velocityY;
                handlers->field_0 = sub_813FDF4;
                return;
            }
        }
    }
    PICK_TARGET_INLINE(target);
    if (script->field_17C == 0) {
        sub_8139D44(bounds, object, 0x11, 28);
        if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
            if (((u16*)area)[4] != 0 && sub_8142A10(object, target)) {
                script->field_17A = work[sub_81368C4(4) + 20];
                handlers->field_0 = sub_813B1E8;
                handlers->field_C = sub_813FDF4;
            } else {
                handlers->field_0 = sub_8140108;
            }
            return;
        }
        script->field_17C = data[13];
    } else {
        script->field_17C--;
    }
    if (!sub_813B4C4(object)) {
        script->field_17A = work[sub_81368C4(4) + 20];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_813FDF4;
    }
}

HANDLER(sub_8140108) {
    u8 brother;
    u16 height;
    u16 speed;
    FieldObject* target;

    object->script.field_17E_4 = 0;
    object->field_20C_14 = 0;
    object->field_20C_26 = 1;
    object->script.field_178 = sub_81368C4(4);
    height = ((u16*)object->script.field_158[0])[object->script.field_178 + 17];
    speed = ((u16*)object->script.field_158[0])[object->script.field_178 + 21];
    sub_813B394(object, object->z + object->height + height, speed, 0, 0);
    PICK_TARGET(target);
    object->sub_8047154(DIRECTION(target->x - object->x, target->y - object->y, 0) >> 1, 7);
    object->field_214_0 = 0;
    handlers->field_0 = sub_8140200;
}

HANDLER(sub_8140200) {
    FieldObjectEvent* script = &object->script;
    s16* work = object->script.field_A8.work;
    u8* data = (u8*)object->script.field_158[0];
    u16* area = (u16*)object->script.field_158[1];
    u8 brother;
    u16 speed;
    FieldObject* target;

    if (!object->script.field_17E_4) {
        if (!sub_813ADF0(object)) {
            PICK_TARGET(target);
            object->angle = ANGLE(target->x - object->x, target->y - object->y);
            object->field_214_0 = 3;
            if (area[4] != 0) {
                object->field_20C_14 = 1;
                if (sub_8142A10(object, target)) {
                    script->field_17A = work[sub_81368C4(4) + 20];
                    handlers->field_0 = sub_813B1E8;
                    handlers->field_C = sub_813FDF4;
                    return;
                }
                object->sprite->speed = data[script->field_178 + 0x32];
                speed = ((u16*)data)[script->field_178 + 27];
                sub_813A284(object, target->x, target->y, speed, 0);
            } else {
                object->sprite->speed = data[script->field_178 + 0x32];
                speed = ((u16*)data)[script->field_178 + 27];
                sub_813A284(object, target->x, target->y, speed, 0);
            }
            script->field_17E_4 = 1;
        }
    } else if (!sub_813B650(object)) {
        object->script.field_17A = data[object->script.field_178 + 0x3E];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_813FDF4;
    }
}

BEHAVIOR(sub_81403BC) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    u8* area = (u8*)object->script.field_158[1];
    u16* speeds;
    u8 i;

    ((FieldMonster*)object)->field_33E_4 = 1;
    for (i = 1; i < area[0] + 1; i++) {
        FieldObject* child = *(fieldManager->objects + object->objectIndex + i);

        ((FieldMonster*)child)->field_33E_4 = 0;
        child->setSpriteActive(0);
        child->sub_804776C(0);
    }
    script->field_178 = sub_81368C4(4);
    script->field_17A = data[script->field_178 + 0x16];
    speeds = (u16*)data + script->field_178;
    object->field_23E = speeds[3];
    object->field_2D8 = speeds[3];
    object->field_2EC = object->z + object->height;
    object->field_2F4 = 0;
    object->field_2F8 = data[1];
    object->field_20C_18 = 1;
    object->field_20C_13 = 1;
    script->behavior = sub_81404F0;
    script->handlers.field_0 = sub_81407A0;
    script->handlers.field_8 = sub_8140FAC;
}

BEHAVIOR(sub_81404F0) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    u8 brother;
    int floor;
    int ceiling;
    int top;
    u8 amplitude;
    u16 base;
    u16 speed;
    s32 height;
    u8 i;
    FieldObjectBehaviorHandler* step;

    sub_80FBD44(fieldManager, &brother);
    step = &object->script.handlers.field_8;
    (*step)(fieldManager, object, &object->script.handlers);
    amplitude = data[0];
    object->height =
        object->field_2EC - object->z + word_8198504[object->field_2F4 & 0xFF] / 64 * amplitude;
    object->field_2F4 =
        ((object->field_2F8 * object->sprite->speed + 8) / 16 + object->field_2F4) & 0xFF;
    if (!sub_803FBA4(object->field_290, object->x, object->y, &floor, &ceiling, &top, false, true)
             ->solid) {
        base = ((u16*)data)[1];
        speed = ((u16*)data)[2];
        height = base << 12;
        if (object->field_2EC - object->z > height) {
            object->field_2EC -= speed;
            if (object->field_2EC - object->z <= height) {
                object->field_2EC = object->z + height;
            }
        } else if (object->field_2EC - object->z < height) {
            object->field_2EC += speed;
            if (object->field_2EC - object->z >= height) {
                object->field_2EC = object->z + height;
            }
        }
    }
    for (i = 1; i < ((u8*)object->script.field_158[1])[0] + 1; i++) {
        FieldObject* child = *(fieldManager->objects + object->objectIndex + i);

        if (child->script.field_17E_5) {
            child->script.behavior = nullsub_8;
            child->flickerMode = FIELD_OBJECT_FLICKER_NONE;
            child->setSpriteActive(0);
            child->sub_8047F60(object->x, object->y, object->z + object->height, 1, 0);
            child->blocksBrothers = 0;
            child->field_20C_7 = 0;
            child->collidesWithBrothers = 0;
            ((FieldMonster*)child)->field_33C_0 = 0;
            child->script.field_17E_5 = 0;
        } else if (child->field_20C_0 && child->spriteActive) {
            if (child->field_214_21 || child->flickerMode == FIELD_OBJECT_FLICKER_OUT) {
                child->script.behavior = nullsub_8;
                child->flickerMode = FIELD_OBJECT_FLICKER_NONE;
                child->setSpriteActive(0);
                child->sub_804776C(0);
                child->sub_8047F60(object->x, object->y, object->z + object->height, 1, 0);
                child->blocksBrothers = 0;
                child->field_20C_7 = 0;
                child->collidesWithBrothers = 0;
                ((FieldMonster*)child)->field_33C_0 = 0;
            }
        }
    }
    script->handlers.field_0(fieldManager, object, &script->handlers);
}

HANDLER(sub_81407A0) {
    u8* data = (u8*)object->script.field_158[0];

    if (--object->script.field_17A == 0) {
        object->field_214_0 = 4;
        object->sprite->animationEndAction = ANIMATION_END_STOP;
        object->sprite->speed = data[object->script.field_178 + 0x1E];
        object->sub_8047154(DIVIDE(object->direction, 2) + 4, 0);
        handlers->field_0 = sub_8140840;
    }
}

// Offset of the given lengths in the direction of the object. Returns the direction, 0xFF if it is not
// valid. Inferred: the code of sub_8140840 checks the returned direction again.
static inline u8 directionOffset(FieldObject* object, s32* x, s32* y, s32 lengthX, s32 lengthY) {
    switch (object->direction) {
        case 0:
            *x = 0;
            *y = -lengthY;
            return 0;
        case 1:
            *x = lengthX;
            *y = -lengthY;
            return 1;
        case 2:
            *x = lengthX;
            *y = 0;
            return 2;
        case 3:
            *x = lengthX;
            *y = lengthY;
            return 3;
        case 4:
            *x = 0;
            *y = lengthY;
            return 4;
        case 5:
            *x = -lengthX;
            *y = lengthY;
            return 5;
        case 6:
            *x = -lengthX;
            *y = 0;
            return 6;
        case 7:
            *x = -lengthX;
            *y = -lengthY;
            return 7;
    }
    return 0xFF;
}

// Starts a jump from the current height.
static inline void launch(FieldObject* object, s32 height, u16 velocity) {
    sub_813B394(object, object->z + object->height + height, velocity, 0, 0);
}

//! \bug The collision cell uses the x coordinate of the target but the y coordinate of the object.
HANDLER(sub_8140840) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    u8* area = (u8*)object->script.field_158[1];
    s16 bounds[8];
    u8 brother;
    s32 offsetX;
    s32 offsetY;
    int floor;
    int ceiling;
    int top;
    u8 i;
    u8 j;
    u8 count;
    u16 speed;
    s8 cellX;
    s8 cellY;
    s32 x;
    s32 y;
    FieldObject* target;
    FieldObject* child;
    struct Coldef* coldef;

    if (object->sprite->animationTicks < 0x60) {
        return;
    }
    PICK_TARGET_INLINE(target);
    sub_8139BB0(bounds, object, 0x11, script->field_178 + 0x22);
    if (!sub_80FBB50(bounds, object, target, 0x7FFF, 0x7FFF)) {
        return;
    }
    for (i = 0; i < area[1]; i++) {
        sub_8139BB0(bounds, object, 0x22, i * 8 + 2);
        if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            return;
        }
        if (sub_80FBDE0(bounds, object, 0x7FFF, 0)) {
            return;
        }
    }
    script->field_17C = 0;
    count = ((u8*)object->script.field_158[1])[0] + 1;
    for (i = 1; i < count; i++) {
        child = *(fieldManager->objects + object->objectIndex + i);
        if (!child->field_20C_0 && !child->spriteActive
            && child->flickerMode != FIELD_OBJECT_FLICKER_IN
            && child->flickerMode != FIELD_OBJECT_FLICKER_OUT) {
            switch (directionOffset(target, &offsetX, &offsetY, 0x2000, 0x2000)) {
                case 0:
                    cellX = 0;
                    cellY = -1;
                    break;
                case 1:
                    cellX = 1;
                    cellY = -1;
                    break;
                case 2:
                    cellX = 1;
                    cellY = 0;
                    break;
                case 3:
                    cellX = 1;
                    cellY = 1;
                    break;
                case 4:
                    cellX = 0;
                    cellY = 1;
                    break;
                case 5:
                    cellX = -1;
                    cellY = 1;
                    break;
                case 6:
                    cellX = -1;
                    cellY = 0;
                    break;
                case 7:
                    cellX = -1;
                    cellY = -1;
                    break;
                default:
                    cellX = 0;
                    cellY = 0;
                    break;
            }
            if (target->velocityX) {
                offsetX *= 4;
            }
            if (target->velocityY) {
                offsetY *= 4;
            }
            coldef = sub_803FBA4(object->field_290, target->x + offsetX, target->y + offsetY, &floor,
                                 &ceiling, &top, false, true);
            if (sub_813A068(fieldManager, child, target->x + offsetX, target->y + offsetY, 0, 1,
                            NULL)) {
                return;
            }
            if (coldef->solid) {
                return;
            }
            coldef = object->sub_80457E8(target->x / 0x1000 + cellX, object->y / 0x1000 + cellY, &floor,
                                         &ceiling, &top);
            if (coldef->solid) {
                return;
            }
            x = target->x + offsetX;
            y = target->y + offsetY;
            for (j = 0; j < area[1]; j++) {
                sub_8139BB0(bounds, object, 0x22, j * 8 + 2);
                if (IN_AREA(bounds, x, y)) {
                    return;
                }
            }
            x = target->x + DIVIDE(offsetX, 2);
            y = target->y + DIVIDE(offsetY, 2);
            for (j = 0; j < area[1]; j++) {
                sub_8139BB0(bounds, object, 0x22, j * 8 + 2);
                if (IN_AREA(bounds, x, y)) {
                    return;
                }
            }
            child->script.behavior = sub_8142A70;
            child->sub_804776C(1);
            child->setSpriteActive(1);
            child->script.behavior = sub_8142A70;
            child->field_20C_14 = 0;
            child->field_20C_18 = 1;
            child->field_20C_13 = 0;
            child->sub_8047F60(object->x, object->y + 0x200, object->z + object->height + 0x1000, 1, 0);
            launch(child, 0x180, 0xA0);
            script->field_17C = i;
            speed = 0x180;
            sub_813A284(child, target->x + offsetX, target->y + offsetY, speed, 0);
            child->blocksBrothers = 1;
            child->field_20C_7 = 1;
            child->collidesWithBrothers = 1;
            ((FieldMonster*)child)->field_33C_0 = 1;
            ((FieldMonster*)child)->field_33C_1 = 0;
            child->sprite->paused = 0;
            child->field_214_0 = 3;
            sprite_set_animation(child->sprite, 3, 0);
            sprite_update(child->sprite);
            break;
        }
    }
    if (script->field_17C) {
        object->sprite->animationEndAction = ANIMATION_END_LOOP;
        object->sub_8047154(DIVIDE(object->direction, 2), 0);
        script->field_17A = data[script->field_178 + 0x16];
        handlers->field_0 = sub_81407A0;
    }
}

// Not referenced. Moves the child object number field_17C.
BEHAVIOR(sub_8140E58) {
    FieldObject* child =
        *(fieldManager->objects + object->objectIndex + object->script.field_17C);
    u8* area = (u8*)object->script.field_158[1];
    s16 bounds[8];
    s32 x = child->x + child->velocityX;
    s32 y = child->y + child->velocityY;
    u8 i;

    if (child->field_2DE) {
        for (i = 0; i < area[1]; i++) {
            sub_8139BB0(bounds, object, 0x22, i * 8 + 2);
            if (!IN_AREA(bounds, child->x, child->y) && IN_AREA(bounds, x, y)) {
                child->x -= child->velocityX;
                child->y -= child->velocityY;
                child->field_2DE = 0;
            }
        }
    }
    sub_813B650(child);
    if (!sub_813ADF0(child)) {
        child->field_20C_14 = 1;
        child->field_20C_18 = 0;
        child->sub_8047154(0, 0);
        sub_81429BC(object);
    }
}

// Possible fake match: brother is reused as the loop counter.
HANDLER(sub_8140FAC) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    u8* area = (u8*)object->script.field_158[1];
    s16 bounds[8];
    u8 brother;
    FieldObject* target;

    PICK_TARGET(target);
    for (brother = 0; brother < area[1]; brother++) {
        sub_8139BB0(bounds, object, 0x22, brother * 8 + 2);
        if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            return;
        }
    }
    if (handlers->field_0 == sub_8140840) {
        object->field_2D8 = ((u16*)data)[script->field_178 + 7];
    } else {
        object->field_2D8 = ((u16*)data)[script->field_178 + 3];
    }
    object->angle = ANGLE(target->x - object->x, target->y - object->y);
    sub_813A284(object, target->x, target->y, object->field_2D8, 0);
    sub_813B650(object);
}

BEHAVIOR(sub_81410D0) {
    u8* data = (u8*)object->script.field_158[0];
    FieldObjectBehaviorHandlers* handlers = &object->script.handlers;
    u8 amplitude;
    u16 base;
    s32 height;
    u16 speed;

    handlers->field_0(fieldManager, object, handlers);
    if (handlers->field_0 != sub_8141250 && handlers->field_0 != sub_8141370
        && handlers->field_0 != sub_8142880 && handlers->field_0 != sub_814281C) {
        amplitude = data[0x22];
        object->height = object->field_2EC - object->z
                         + word_8198504[object->field_2F4 & 0xFF] / 64 * amplitude;
        object->field_2F4 =
            ((object->field_2F8 * object->sprite->speed + 8) / 16 + object->field_2F4) & 0xFF;
        base = ((u16*)data)[18];
        speed = ((u16*)data)[19];
        height = base << 12;
        if (object->field_2EC - object->z > height) {
            object->field_2EC -= speed;
            if (object->field_2EC - object->z <= height) {
                object->field_2EC = object->z + height;
            }
        } else if (object->field_2EC - object->z < height) {
            object->field_2EC += speed;
            if (object->field_2EC - object->z >= height) {
                object->field_2EC = object->z + height;
            }
        }
    }
}

HANDLER(sub_81411BC) {
    FieldObjectEvent* script = &object->script;
    s16* work = object->script.field_A8.work;
    u16* data = (u16*)object->script.field_158[0];

    if (object->script.field_17C == 0) {
        if (sub_813F954(fieldManager, object)) {
            handlers->field_0 = sub_8141250;
            return;
        }
        object->script.field_17C = data[13];
    } else {
        object->script.field_17C--;
    }
    if (!sub_813B564(object)) {
        script->field_17A = work[sub_81368C4(4) + 20];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_81428FC;
    }
}

HANDLER(sub_8141250) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    u8 brother;
    u8 animation;
    FieldObject* target;

    PICK_TARGET(target);
    script->field_178 = sub_81368C4(4);
    object->field_214_0 = 1;
    object->sprite->speed = data[script->field_178 + 0x28];
    animation = DIVIDE(DIRECTION(target->x - object->x, target->y - object->y, -1), 2);
    object->sub_8047154(animation + 4, 0);
    script->field_17E_4 = 0;
    script->field_17A = data[script->field_178 + 0x2C];
    handlers->field_0 = sub_8141370;
}

// Possible fake match: the copy of animation and the do/while (0) change the register allocation.
HANDLER(sub_8141370) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    u8 brother;
    u8 animation;
    u8 direction;
    FieldObject* target;

    if (script->field_17A) {
        PICK_TARGET(target);
        animation = DIVIDE(DIRECTION(target->x - object->x, target->y - object->y, -1), 2);
        direction = animation;
        if (DIVIDE(object->direction, 2) != direction) {
            object->sub_8047154(direction + 4, 0);
        }
        if (--script->field_17A == 0) {
            sub_813A44C(object, target->x + target->velocityX * 16, target->y + target->velocityY * 16,
                        target->z + target->height, ((u16*)data)[script->field_178 + 24], 0);
            do {
                script->field_184 = object->x;
                script->field_188 = object->y;
                script->field_18C = object->z;
                script->field_190 = object->height;
                script->field_17E_4 = 1;
            } while (0);
        }
    } else if (object->script.field_17E_4) {
        if (!sub_813B5B4(object)) {
            handlers->field_0 = sub_8142880;
        }
    }
}

HANDLER(sub_8141508) {
    s16* work = object->script.field_A8.work;
    u8 brother;
    FieldObject* target;
    s8 random;
    u16 speed;
    u16 distance;

    random = sub_81368C4(4);
    object->field_214_0 = 4;
    object->sprite->speed = work[random + 4];
    speed = work[random];
    distance = work[sub_81368C4(2) + 24];
    PICK_TARGET(target);
    sub_813AA5C(fieldManager, object, target, distance, speed,
                ((s8*)work)[0x40], ((s8*)work)[0x41], 0x22, 0);
    handlers->field_0 = sub_81415D4;
}

HANDLER(sub_81415D4) {
    FieldObjectEvent* script = &object->script;
    s16* work = object->script.field_A8.work;
    s16 bounds[8];
    FieldObject* target;

    if (object->script.field_17C == 0) {
        if (sub_8142704(fieldManager, object, &target)) {
            sub_8139BB0(bounds, object, 0x22, 0);
            if (sub_80FBDE0(bounds, object, 0x7FFF, 0)) {
                if (target->z == object->z) {
                    handlers->field_0 = sub_81416B0;
                    return;
                }
                if (target != fieldManager->follower && fieldManager->follower->z == object->z) {
                    handlers->field_0 = sub_81416B0;
                    return;
                }
            }
        }
        script->field_17C = ((u16*)script->field_158[0])[13];
    } else {
        object->script.field_17C--;
    }
    if (!sub_813B4C4(object)) {
        script->field_17A = work[sub_81368C4(4) + 20];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_8141508;
    }
}

HANDLER(sub_81416B0) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    u8 brother;
    u8 animation;
    FieldObject* target;

    PICK_TARGET(target);
    animation = DIVIDE(DIRECTION(target->x - object->x, target->y - object->y, -1), 2);
    if (DIVIDE(object->direction, 2) != animation) {
        object->sub_8047154(animation, 0);
    }
    script->field_178 = sub_81368C4(4);
    script->field_17A = data[script->field_178 + 0x26];
    object->field_214_0 = 1;
    object->sprite->speed = data[script->field_178 + 0x22];
    sprite_set_animation(object->sprite, 3);
    sprite_update(object->sprite);
    handlers->field_0 = sub_81427AC;
}

HANDLER(sub_81417F8) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    u16 speed;
    u8 brother;
    FieldObject* target;

    object->script.field_17A = data[object->script.field_178 + 0x2E];
    sprite_set_animation(object->sprite, 3);
    sprite_update(object->sprite);
    object->sprite->speed = data[object->script.field_178 + 0x2A];
    object->sprite->animationEndAction = ANIMATION_END_LOOP;
    object->field_214_0 = 1;
    PICK_TARGET(target);
    object->field_214_0 = 1;
    sprite_set_animation(object->sprite, 3);
    sprite_update(object->sprite);
    speed = ((u16*)data)[script->field_178 + 29];
    sub_813A284(object, target->x, target->y, speed, 0);
    script->field_184 = object->x;
    script->field_188 = object->y;
    script->field_18C = object->z;
    script->field_190 = object->height;
    script->field_17E_0 = 0;
    script->field_17E_4 = 0;
    handlers->field_0 = sub_8141948;
}

//! \bug target is not set when field_17E_0 is set.
HANDLER(sub_8141948) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    s16 bounds[8];
    u8 brother;
    u16 speed;
    FieldObject* target;

    if (object->script.field_17E_0) {
        if (object->sprite->animationComplete && --object->script.field_17A == 0) {
            object->script.field_17A = (s8)data[object->script.field_178 + 0x2E];
            object->field_214_0 = 3;
            object->sub_8047154(
                DIVIDE(DIRECTION(target->x - object->x, target->y - object->y, -1), 2), 0);
            script->field_17E_0 = 0;
        }
        return;
    }
    if (--object->script.field_17A == 0) {
        sub_8139BB0(bounds, object, 0x22, 0);
        if (!sub_80FBDE0(bounds, object, 0x7FFF, 0)) {
            handlers->field_0 = sub_8141C30;
            return;
        }
        if (!sub_80FBD44(fieldManager, &brother)) {
            handlers->field_0 = sub_8141C30;
            return;
        }
        target = *(fieldManager->objects + brother);
        if (target->z != object->z) {
            if (target != fieldManager->follower && fieldManager->follower->z != object->z) {
                handlers->field_0 = sub_8141C30;
                return;
            }
            target = fieldManager->follower;
        }
        if (script->field_17E_4) {
            object->field_214_0 = 3;
            object->sub_8047154(
                DIVIDE(DIRECTION(target->x - object->x, target->y - object->y, -1), 2), 0);
            speed = ((u16*)data)[script->field_178 + 25];
        } else {
            object->field_214_0 = 1;
            sprite_set_animation(object->sprite, 3);
            sprite_update(object->sprite);
            speed = ((u16*)data)[script->field_178 + 29];
        }
        object->angle = ANGLE(target->x - object->x, target->y - object->y);
        sub_813A284(object, target->x + target->velocityX * 16, target->y + target->velocityY * 16,
                    speed, 0);
        script->field_17E_4 = !script->field_17E_4;
        script->field_17A = data[script->field_178 + 0x2E];
    }
    sub_813B650(object);
}

HANDLER(sub_8141C30) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    u16 speed;

    object->field_214_0 = 4;
    object->sprite->speed = data[object->script.field_178 + 0x42];
    object->angle =
        ANGLE(object->script.field_184 - object->x, object->script.field_188 - object->y);
    object->sub_8047154(
        DIVIDE(DIRECTION(script->field_184 - object->x, script->field_188 - object->y, -1), 2), 0);
    speed = ((u16*)data)[script->field_178 + 35];
    sub_813A284(object, script->field_184, script->field_188, speed, 0);
    handlers->field_0 = sub_8142760;
}

HANDLER(sub_8141D54) {
    s16* work = object->script.field_A8.work;
    u8* data = (u8*)object->script.field_158[0];
    u8 brother;
    FieldObject* target;
    u16 speed;
    u16 distance;
    s8 chanceX;
    s8 chanceY;
    s8 animation;

    object->script.field_178 = sub_81368C4(4);
    if (object->script.field_17E_4) {
        object->field_214_0 = 2;
        object->sprite->speed = data[object->script.field_178 + 0x28];
        speed = ((u16*)data)[object->script.field_178 + 22];
        distance = data[sub_81368C4(2) + 0x34];
        chanceX = data[0x36];
        chanceY = data[0x37];
        animation = 4;
    } else {
        object->field_214_0 = 4;
        object->sprite->speed = work[object->script.field_178 + 4];
        speed = work[object->script.field_178];
        distance = work[sub_81368C4(2) + 24];
        chanceX = ((s8*)work)[0x40];
        chanceY = ((s8*)work)[0x41];
        animation = 0;
    }
    PICK_TARGET(target);
    sub_813AA5C(fieldManager, object, target, distance, speed, chanceX,
                chanceY, 0x22, 0);
    object->sub_8047154(DIVIDE(object->direction, 2) + animation, 0);
    handlers->field_0 = sub_8141EE4;
}

// Finds a brother in the box at offset 28 of the object's record. Inferred: sub_8141EE4 contains this
// code with a separate 0 or 1 result; sub_8142704 is the same test as a function.
static inline u8 findTarget(FieldManager* fieldManager, FieldObject* object, FieldObject** result) {
    s16 bounds[8];
    u8 brother;
    FieldObject* target;

    if (!sub_80FBD44(fieldManager, &brother)) {
        return 0;
    }
    target = *(fieldManager->objects + brother);
    sub_8139D44(bounds, object, 0x11, 28);
    if (!sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
        return 0;
    }
    *result = target;
    return 1;
}

HANDLER(sub_8141EE4) {
    FieldObjectEvent* script = &object->script;
    s16* work = object->script.field_A8.work;
    u16* data = (u16*)object->script.field_158[0];
    FieldObject* target;

    if (!script->field_17E_4) {
        if (object->script.field_17C == 0) {
            if (findTarget(fieldManager, object, &target)) {
                if (target->z == object->z) {
                    handlers->field_0 = sub_8142150;
                    return;
                }
                if (target != fieldManager->follower && fieldManager->follower->z == object->z) {
                    handlers->field_0 = sub_8142150;
                    return;
                }
            }
            script->field_17C = ((u16*)script->field_158[0])[13];
        } else {
            object->script.field_17C--;
        }
    }
    if (script->field_17E_4) {
        if (--script->field_17A == 0) {
            object->field_214_0 = 2;
            object->sub_8047154(DIVIDE(object->direction, 2), 0);
            script->field_190 = data[29];
            script->field_17E_4 = 0;
            handlers->field_0 = sub_8142658;
            return;
        }
    } else if (script->field_190) {
        script->field_190--;
    }
    if (!sub_813B564(object)) {
        if (!script->field_17E_4 && script->field_190 == 0 && (u8)sub_81368C4(100) < data[17]) {
            object->field_214_0 = 2;
            object->sub_8047154(DIVIDE(object->direction, 2) + 4, 0);
            script->field_17E_4 = 1;
            handlers->field_0 = sub_8142658;
            return;
        }
        if (script->field_17E_4) {
            handlers->field_0 = sub_8141D54;
            return;
        }
        script->field_17A = work[sub_81368C4(4) + 20];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_8141D54;
    }
}

HANDLER(sub_8142150) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    u8 brother;
    FieldObject* target;

    PICK_TARGET(target);
    object->field_214_0 = 1;
    object->field_239 = data[script->field_178 + 0x40];
    object->direction = DIRECTION(target->x - object->x, target->y - object->y, -1);
    object->sub_8047154(DIVIDE(object->direction, 2), 0);
    script->field_17A = data[script->field_178 + 0x3C];
    script->field_184 = object->x;
    script->field_188 = object->y;
    handlers->field_0 = sub_8142268;
}

HANDLER(sub_8142268) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    s16 bounds[8];
    u8 brother;
    u16 speed;
    FieldObject* target;

    if (script->field_17A) {
        if (--script->field_17A == 0) {
            if (!sub_80FBD44(fieldManager, &brother)) {
                handlers->field_0 = sub_8142400;
                return;
            }
            target = *(fieldManager->objects + brother);
            object->field_214_0 = 1;
            object->direction = DIRECTION(target->x - object->x, target->y - object->y, -1);
            object->sub_8047154(DIVIDE(object->direction, 2), 0);
            speed = ((u16*)data)[script->field_178 + 34];
            sub_813A284(object, target->x + target->velocityX * 20, target->y + target->velocityY * 20,
                        speed, 0);
        }
    } else if (!sub_813B650(object)) {
        sub_8139BB0(bounds, object, 0x12, 0);
        if (sub_80FBDE0(bounds, object, 0x7FFF, 0)) {
            script->field_17A = data[script->field_178 + 0x58];
            handlers->field_0 = sub_813B1E8;
            handlers->field_C = sub_813B360;
            handlers->field_4 = sub_8141D54;
        } else {
            handlers->field_0 = sub_81424E8;
        }
    }
}

HANDLER(sub_8142400) {
    s16 bounds[8];

    object->sprite->speed = DIVIDE(object->field_2FA[0], 256);
    object->field_2FA[0] += object->field_30A[0];
    if (--object->script.field_17A == 0) {
        object->field_214_0 = 1;
        object->sub_8047154(DIVIDE(object->direction, 2), 0);
        sub_8139BB0(bounds, object, 0x22, 0);
        if (sub_80FBDE0(bounds, object, 0x7FFF, 0)) {
            handlers->field_0 = sub_813B360;
            handlers->field_4 = sub_8141D54;
        } else {
            handlers->field_0 = sub_81424E8;
        }
    }
}

HANDLER(sub_81424E8) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    u16 speed;

    object->field_214_0 = 4;
    object->sprite->speed = data[object->script.field_178 + 0x4C];
    object->angle =
        ANGLE(object->script.field_184 - object->x, object->script.field_188 - object->y);
    object->sub_8047154(
        DIVIDE(DIRECTION(script->field_184 - object->x, script->field_188 - object->y, -1), 2), 0);
    speed = ((u16*)data)[script->field_178 + 40];
    sub_813A284(object, script->field_184, script->field_188, speed, 0);
    handlers->field_0 = sub_814260C;
}

HANDLER(sub_814260C) {
    u8* data = (u8*)object->script.field_158[0];

    if (!sub_813B650(object)) {
        object->script.field_17A = data[object->script.field_178 + 0x58];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_813B360;
        handlers->field_4 = sub_8141D54;
    }
}

HANDLER(sub_8142658) {
    u8* data = (u8*)object->script.field_158[0];

    object->sub_8046A90(2, 0, ((s16*)data)[18], data[0x26]);
    object->sub_8046D18();
    object->script.field_17E_0 = 0;
    handlers->field_0 = sub_8142EFC;
}

BEHAVIOR(sub_81426A4) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    sub_8139AA0((FieldMonster*)object);
    object->script.field_17C = 0;
    object->script.field_17E_4 = 0;
    object->script.field_190 = 0;
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_8141D54;
}

// The goto keeps the code of the found case last. The same applies to sub_813F954 and sub_8142D10.
u8 sub_8142704(FieldManager* fieldManager, FieldObject* object, FieldObject** result) {
    s16 bounds[8];
    u8 brother;
    FieldObject* target;

    if (sub_80FBD44(fieldManager, &brother)) {
        target = *(fieldManager->objects + brother);
        sub_8139D44(bounds, object, 0x11, 28);
        if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
            goto found;
        }
    }
    return 0;
found:
    if (result != NULL) {
        *result = target;
    }
    return 1;
}

HANDLER(sub_8142760) {
    u8* data = (u8*)object->script.field_158[0];

    if (!sub_813B650(object)) {
        object->script.field_17A = data[object->script.field_178 + 0x4E];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_813B360;
        handlers->field_4 = sub_8141508;
    }
}

HANDLER(sub_81427AC) {
    if (object->sprite->animationComplete && --object->script.field_17A == 0) {
        handlers->field_0 = sub_81417F8;
    }
}

BEHAVIOR(sub_81427E0) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    sub_8139AA0((FieldMonster*)object);
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_8141508;
}

HANDLER(sub_814281C) {
    u8* data = (u8*)object->script.field_158[0];

    if (!sub_813B5B4(object)) {
        object->field_2EC = object->z + object->height;
        object->field_2F4 = 0;
        object->script.field_17A = data[object->script.field_178 + 0x44];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_813B360;
        handlers->field_4 = sub_81428FC;
    }
}

HANDLER(sub_8142880) {
    u8* data = (u8*)object->script.field_158[0];
    u16 speed;

    object->sprite->speed = data[object->script.field_178 + 0x38];
    speed = ((u16*)data)[object->script.field_178 + 30];
    sub_813A44C(object, object->script.field_184, object->script.field_188,
                object->script.field_18C + object->script.field_190, speed, 0);
    handlers->field_0 = sub_814281C;
}

HANDLER(sub_81428FC) {
    s16* work = object->script.field_A8.work;
    u16 speed = work[sub_81368C4(4)];

    sub_813A5C8(object, work[sub_81368C4(2) + 24], speed);
    handlers->field_0 = sub_81411BC;
}

BEHAVIOR(sub_814294C) {
    u8* data = (u8*)object->script.field_158[0];

    ((FieldMonster*)object)->field_33E_4 = 1;
    sub_8139AA0((FieldMonster*)object);
    object->field_2EC = object->z + object->height;
    object->field_2F4 = 0;
    object->field_2F8 = data[0x23];
    object->script.field_17C = 0;
    object->script.behavior = sub_81410D0;
    object->script.handlers.field_0 = sub_81428FC;
}

void sub_81429BC(FieldObject* object) {
    u8* data = (u8*)object->script.field_158[0];

    object->script.field_178 = sub_81368C4(4);
    object->sprite->speed = data[object->script.field_178 + 0x1A];
    object->script.field_17A = ((u8*)object->script.field_158[0])[object->script.field_178 + 0x16];
    object->script.handlers.field_0 = sub_81407A0;
}

u8 sub_8142A10(FieldObject* object, FieldObject* target) {
    s16 bounds[8];
    u8 count = ((u8*)object->script.field_158[1])[11];
    u8 i;

    for (i = 0; i < count; i++) {
        sub_8139BB0(bounds, object, 0x22, i * 8 + 12);
        if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            return 1;
        }
    }
    return 0;
}

BEHAVIOR(nullsub_8) {
}

BEHAVIOR(sub_8142A70) {
    sub_8139AA0((FieldMonster*)object);
    object->field_20C_10 = 0;
    object->field_210_4 = 1;
    object->script.field_17C = 0;
    object->setSpriteActive(1);
    object->field_214_0 = 1;
    sprite_set_animation(object->sprite, 3);
    sprite_update(object->sprite);
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_813FBE8;
}

BEHAVIOR(sub_8142B04) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    sub_8139AA0((FieldMonster*)object);
    object->script.field_17C = 0;
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_813FDF4;
}

HANDLER(sub_8142B4C) {
    object->height += 0x100;
    if (object->z + object->height >= object->field_2D4) {
        object->script.behavior = sub_813E504;
        handlers->field_0 = sub_813E618;
    }
}

HANDLER(sub_8142B88) {
    sprite_set_animation(object->sprite, object->sprite->animation, 2);
    sprite_update(object->sprite);
    object->height = 0;
    handlers->field_0 = sub_8142F74;
}

HANDLER(sub_8142BCC) {
    u8* data = (u8*)object->script.field_158[0];

    if (!sub_813B650(object)) {
        object->script.field_17A = data[object->script.field_178 + 0x6C];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_813B360;
        handlers->field_4 = sub_813E618;
    }
}

HANDLER(sub_8142C18) {
    s16 bounds[8];

    if (!sub_813B5B4(object)) {
        object->field_2EC = object->z + object->height;
        object->field_2F4 = 0;
        sub_8139BB0(bounds, object, 0x22, 0);
        if (sub_80FBDE0(bounds, object, 0x7FFF, 0)) {
            handlers->field_0 = sub_813B360;
            handlers->field_4 = sub_813E618;
        } else {
            handlers->field_0 = sub_813F85C;
        }
    }
}

HANDLER(sub_8142C88) {
    FieldObjectEvent* script = &object->script;

    if (object->height > 0) {
        object->height -= object->field_2DC;
        if (object->height <= 0) {
            object->height = 0;
        } else {
            object->field_2DC += object->gravity;
        }
    }
    if (--script->field_17A == 0) {
        ((FieldMonster*)object)->field_33E_3 = 0;
        handlers->field_0 = handlers->field_4;
    }
}

HANDLER(sub_8142CF0) {
    if (!sub_813B5B4(object)) {
        handlers->field_0 = sub_813E974;
    }
}

u8 sub_8142D10(FieldManager* fieldManager, FieldObject* object, FieldObject** result) {
    s16 bounds[8];
    u8 brother;
    FieldObject* target;

    if (sub_80FBD44(fieldManager, &brother)) {
        target = *(fieldManager->objects + brother);
        if (result != NULL) {
            *result = target;
        }
        sub_8139D44(bounds, object, 0x11, 28);
        if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
            goto found;
        }
    }
    return 0;
found:
    return 1;
}

HANDLER(sub_8142D6C) {
    s16 bounds[8];

    sub_8139BB0(bounds, object, 0x22, 0);
    if (sub_80FBDE0(bounds, object, bounds[4], bounds[5]) || !sub_813B650(object)) {
        handlers->field_0 = sub_813E05C;
    }
}

HANDLER(sub_8142DB0) {
    FieldObjectEvent* script = &object->script;
    FieldObject* leader = fieldManager->leader;
    u16 speed;

    object->script.field_184 = object->x;
    object->script.field_188 = object->y;
    speed = ((u16*)script->field_158[0])[script->field_178 + 21];
    sub_813A284(object, leader->x + leader->velocityX * 16, leader->y + leader->velocityY * 16, speed,
                0);
    handlers->field_0 = sub_8142FC8;
}

HANDLER(sub_8142E28) {
    if (object->sprite->animationComplete) {
        object->field_274 = 0x600;
        object->field_214_0 = 0;
        handlers->field_0 = sub_813E2A4;
    }
}

BEHAVIOR(sub_8142E6C) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    sub_8139AA0((FieldMonster*)object);
    object->script.field_17C = 0;
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_813E05C;
}

BEHAVIOR(sub_8142EB4) {
}

// Not referenced.
BEHAVIOR(sub_8142EB8) {
    object->script.field_17A = 30;
    object->script.handlers.field_0 = sub_813B1E8;
    object->script.handlers.field_8 = sub_813B360;
    object->field_23E = 0x200;
    object->script.handlers.field_C = sub_813B2C0;
}

HANDLER(sub_8142EFC) {
    u8* data = (u8*)object->script.field_158[0];

    if (!object->script.field_17E_0) {
        if (!object->sub_8047A3C()) {
            object->sub_8046A90(2, 0, 0x100, data[0x27]);
            object->sub_8046D18();
            object->script.field_17E_0 = 1;
        }
    } else if (!object->sub_8047A3C()) {
        object->script.field_17A = ((u16*)data)[28];
        handlers->field_0 = sub_8141D54;
    }
}

HANDLER(sub_8142F74) {
    s16 bounds[8];
    u8 brother;
    FieldObject* target;

    if (sub_80FBD44(fieldManager, &brother)) {
        target = *(fieldManager->objects + brother);
        sub_8139BB0(bounds, object, 0x22, 12);
        if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            handlers->field_0 = sub_813FA68;
        }
    }
}

HANDLER(sub_8142FC8) {
    s16 bounds[8];

    if (!sub_813B650(object)) {
        sub_8139BB0(bounds, object, 0x22, 0);
        object->script.field_17A = ((s8*)object->script.field_158[0])[0x42];
        if (sub_80FBDE0(bounds, object, 0x7FFF, 0)) {
            handlers->field_0 = sub_813B1E8;
            handlers->field_C = sub_8143058;
            handlers->field_8 = sub_813B360;
            handlers->field_4 = sub_813E05C;
        } else {
            handlers->field_0 = sub_813B1E8;
            handlers->field_C = sub_8143058;
            handlers->field_8 = sub_813E338;
        }
    }
}

HANDLER(sub_8143058) {
    u8* data = (u8*)object->script.field_158[0];

    object->sprite->speed = data[object->script.field_178 + 0x32];
    object->field_214_0 = 1;
    object->sprite->animationEndAction = ANIMATION_END_STOP;
    sprite_set_animation(object->sprite, 5, 0);
    sprite_update(object->sprite);
    handlers->field_0 = sub_81430CC;
}

HANDLER(sub_81430CC) {
    if (object->sprite->animationTicks >= 0x190) {
        object->field_274 = 0x1200;
        sprite_set_animation(object->sprite, 5, 7);
        sprite_update(object->sprite);
        object->field_214_0 = 0;
        handlers->field_0 = handlers->field_8;
    }
}

BEHAVIOR(sub_8143128) {
    u8 brother;
    s8* data;
    FieldObject* target;

    object->script.handlers.field_0(fieldManager, object, &object->script.handlers);
    if (sub_80FBD44(fieldManager, &brother)) {
        s16 bounds[8];

        target = *(fieldManager->objects + brother);
        data = (s8*)object->script.field_158[0];
        LOAD_BOX(bounds, data, 26);
        if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
            object->script.behavior = sub_8143314;
            object->script.field_144 = sub_81431CC;
        }
    }
}

// Possible fake match: box is only used for the first byte. The same applies to sub_8144560.
BEHAVIOR(sub_81431CC) {
    FieldObjectEvent* script = &object->script;
    u8 brother;
    s8* data;
    s8* box;
    FieldObject* target;

    object->script.handlers.field_0(fieldManager, object, &object->script.handlers);
    if (object->script.field_17E_0) {
        if (sub_80FBD44(fieldManager, &brother)) {
            s16 bounds[8];

            target = *(fieldManager->objects + brother);
            data = (s8*)object->script.field_158[0];
            box = data + 54;
            bounds[0] = *box * 16;
            bounds[2] = data[55] * 16;
            bounds[4] = data[56] * 16;
            bounds[1] = data[57] * 16;
            bounds[3] = data[58] * 16;
            bounds[5] = data[59] * 16;
            if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
                object->script.behavior = sub_81432CC;
                object->script.field_144 = sub_8143374;
                object->script.handlers.field_0 = sub_81392F4;
                object->script.handlers.field_4 = sub_81392F4;
                return;
            }
        }
        script->behavior = sub_8143374;
    }
}

BEHAVIOR(sub_81432CC) {
    object->script.handlers.field_0(fieldManager, object, &object->script.handlers);
    if (object->script.field_17E_0 || (object->script.field_17E_2 & object->script.field_17E_3)) {
        object->script.behavior = object->script.field_144;
    }
}

BEHAVIOR(sub_8143314) {
    sub_81387C8(object, 16);
    object->script.behavior = object->script.field_144;
    object->script.handlers.field_0 = sub_8136D00;
    object->script.handlers.field_4 = sub_8136D00;
    object->field_214_0 = 1;
    object->sub_8047154(4, 0);
    object->script.behavior(fieldManager, object);
}

BEHAVIOR(sub_8143374) {
    void (*behavior)(FieldManager*, FieldObject*);

    sub_81387C8(object, 0);
    sub_8139030(object, 0);
    object->field_214_0 = 3;
    object->script.behavior = behavior = sub_8143128;
    object->script.handlers.field_0 = sub_8139420;
    object->script.handlers.field_4 = sub_8139420;
    behavior(fieldManager, object);
}

BEHAVIOR(sub_81433D0) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    object->field_2B6_6 = 1;
    sub_8143374(fieldManager, object);
}

BEHAVIOR(sub_81433FC) {
    u8 brother;
    s16* area;
    FieldObject* target;
    void (*behavior)(FieldManager*, FieldObject*);

    if (sub_80FBD44(fieldManager, &brother)) {
        s16 bounds[8];

        target = *(fieldManager->objects + brother);
        area = (s16*)object->script.field_158[1];
        LOAD_AREA(bounds, area, 4);
        if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            sub_8138944(object, 0);
            object->field_20C_15 = 1;
            object->field_20C_14 = 1;
            object->height++;
            object->field_20C_18 = 1;
            object->script.field_17E_1 = 1;
            object->script.field_17E_0 = 0;
            object->script.behavior = behavior = sub_813939C;
            object->script.field_144 = sub_814432C;
            object->script.handlers.field_0 = sub_81443D0;
            object->script.handlers.field_4 = sub_81443D0;
            behavior(fieldManager, object);
        }
    }
}

HANDLER(sub_81434F4) {
    FieldObjectEventA8* work;
    s16* data;
    u16 index;

    if (object->sprite->animationComplete) {
        work = &object->script.field_A8;
        data = (s16*)object->script.field_158[1];
        object->field_214_0 = 3;
        object->sprite->speed = object->field_239 = work->parameters.field_8[index = sub_81368C4(4)];
        object->field_23E = work->parameters.field_0[index];
        object->blocksBrothers = 1;
        object->field_20C_7 = 1;
        object->collidesWithBrothers = 1;
        object->field_210_4 = 1;
        object->script.field_160 = data[12] * 16;
        object->script.field_162 = data[13] * 16;
        object->script.field_164 = data[14] * 16;
        sub_8137A4C(object, 1, object->script.field_160 << 8, object->script.field_162 << 8);
        sub_81382A8(object);
        handlers->field_0 = sub_814437C;
    }
}

BEHAVIOR(sub_81435E4) {
    u8 brother;
    s16* area;
    s8* data;
    FieldObject* target;

    object->script.handlers.field_0(fieldManager, object, &object->script.handlers);
    if (object->script.field_17C == 0) {
        if (sub_80FBD44(fieldManager, &brother)) {
            s16 bounds[8];

            area = (s16*)object->script.field_158[1];
            target = *(fieldManager->objects + brother);
            LOAD_AREA(bounds, area, 8);
            if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
                data = (s8*)object->script.field_158[0];
                LOAD_BOX(bounds, data, 24);
                if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
                    object->script.behavior = sub_81442D4;
                    object->script.field_144 = sub_81436E4;
                }
            }
        }
    } else {
        object->script.field_17C--;
    }
}

BEHAVIOR(sub_81436E4) {
    FieldObjectEvent* script = &object->script;
    u8 brother;
    s16* area;
    s8* data;
    FieldObject* target;
    u32 direction;

    if (!sub_80FBD44(fieldManager, &brother)) {
        brother = fieldManager->leadingBrother;
    }
    target = *(fieldManager->objects + brother);
    direction = DIRECTION(target->x - object->x, target->y - object->y, 0xFFFF);
    if (direction != object->direction) {
        object->sub_80478AC(direction);
    }
    script->handlers.field_0(fieldManager, object, &script->handlers);
    if (script->field_17E_0) {
        s16 bounds[8];

        area = (s16*)script->field_158[1];
        target = *(fieldManager->objects + brother);
        LOAD_AREA(bounds, area, 8);
        if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            data = (s8*)script->field_158[0] + 52;
            object->field_214_0 = 3;
            bounds[0] = *data++ * 16;
            bounds[2] = *data++ * 16;
            bounds[4] = *data++ * 16;
            bounds[1] = *data++ * 16;
            bounds[3] = *data++ * 16;
            bounds[5] = *data * 16;
            if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
                script->behavior = sub_813939C;
                script->field_144 = sub_814432C;
                script->handlers.field_0 = sub_814426C;
                return;
            }
        }
        script->behavior = sub_814432C;
    }
}

BEHAVIOR(sub_8143894) {
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;

    ((FieldMonster*)object)->field_33E_4 = 1;
    sub_8139AA0((FieldMonster*)object);
    object->script.field_17C = 0;
    ((FieldMonster*)object)->field_33D_3 = 1;
    child->field_20C_10 = 0;
    child->field_214_0 = 0;
    child->field_210_3 = 0;
    child->field_20C_11 = 1;
    child->field_20C_13 = 0;
    child->field_20C_14 = 0;
    child->field_20C_15 = 1;
    child->field_20C_26 = 1;
    child->setSpriteActive(0);
    child->sub_804776C(0);
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_814396C;
}

HANDLER(sub_814396C) {
    FieldObjectEvent* script = &object->script;
    s16* work = object->script.field_A8.work;
    u8 random = sub_81368C4(4);
    u8 brother;
    FieldObject* target;

    PICK_TARGET(target);
    sub_813AA5C(fieldManager, object, target, work[sub_81368C4(2) + 24], work[random],
                ((s8*)work)[0x40], ((s8*)work)[0x41], 0x22, 0);
    object->direction = DIRECTION(object->velocityX, object->velocityY, -1);
    object->field_214_0 = 3;
    object->sprite->animationEndAction = ANIMATION_END_LOOP;
    object->sprite->speed = work[random + 4];
    object->sub_8047154(DIVIDE(object->direction, 2), 0);
    script->field_178 = random;
    handlers->field_0 = sub_8143ADC;
}

HANDLER(sub_8143ADC) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    s16 bounds[8];
    u8 brother;
    FieldObject* target;

    if (object->script.field_17C == 0) {
        if (sub_80FBD44(fieldManager, &brother)) {
            target = *(fieldManager->objects + brother);
            sub_8139D44(bounds, object, 0x11, 28);
            if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
                object->script.field_17A = data[object->script.field_178 + 0x26];
                object->sprite->speed = data[object->script.field_178 + 0x22];
                object->field_214_0 = 1;
                handlers->field_0 = sub_8143BE8;
                return;
            }
        }
        script->field_17C = ((u16*)data)[13];
    } else {
        object->script.field_17C--;
    }
    if (!sub_813B4C4(object)) {
        script->field_17A = script->field_A8.parameters.field_28[sub_81368C4(4)];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_814396C;
    }
}

// Possible fake match: brother is reused for the animation.
HANDLER(sub_8143BE8) {
    s16* work = object->script.field_A8.work;
    u8 brother;
    FieldObject* target;

    if (!hasBrother(fieldManager, &brother)) {
        object->script.field_17A = work[sub_81368C4(4) + 20];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_814396C;
        return;
    }
    if (--object->script.field_17A == 0) {
        object->script.field_178 = sub_81368C4(4);
        handlers->field_0 = sub_8143D0C;
        return;
    }
    target = *(fieldManager->objects + brother);
    brother = DIVIDE(DIRECTION(target->x - object->x, target->y - object->y, -1), 2);
    if (DIVIDE(object->direction, 2) != brother) {
        object->sub_8047154(brother, object->sprite->frame);
    }
}

HANDLER(sub_8143D0C) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)script->field_158[0];
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    u8 brother;
    FieldObject* target;
    s32 x;
    s32 y;
    s32 absoluteX;
    s32 absoluteY;

    object->field_20C_10 = 0;
    child->sub_8047F60(object->x, object->y, object->z + object->height + 0x1800, 1, 0);
    if (sub_813A068(fieldManager, child, child->x, child->y, child->z + child->height, 1, NULL)) {
        sub_814396C(fieldManager, object, handlers);
        return;
    }
    PICK_TARGET(target);
    x = target->x - object->x;
    y = target->y - object->y;
    object->gravity = ((u16*)data)[script->field_178 + 27];
    absoluteX = x < 0 ? -x : x;
    absoluteY = y < 0 ? -y : y;
    if (absoluteX > absoluteY) {
        object->sprite->animation = 4;
        object->sprite->hFlip = x < 0;
    } else {
        object->sprite->animation = y >= 0 ? 5 : 3;
        object->sprite->hFlip = 0;
    }
    object->sub_8047928();
    object->field_214_0 = 1;
    object->sprite->animationEndAction = ANIMATION_END_STOP;
    object->sprite->speed = data[script->field_178 + 0x2A];
    handlers->field_0 = sub_8144238;
}

HANDLER(sub_8143E90) {
    FieldObjectEvent* script = &object->script;
    u16* data = (u16*)object->script.field_158[0];
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    u8 brother;
    FieldObject* target;
    s32 x;
    s32 y;
    s32 z;
    s32 dx;
    s32 dy;
    u16 speed;
    s32 absoluteX;
    s32 absoluteY;

    PICK_TARGET(target);
    x = target->x + (target->x - object->x);
    y = target->y + (target->y - object->y);
    if (fieldManager->leader->state == 0x55) {
        z = fieldManager->follower->z + fieldManager->follower->height + 0x3600;
    } else {
        z = fieldManager->leader->z + 0x1800;
    }
    speed = data[script->field_178 + 23];
    dx = x - object->x;
    dy = y - object->y;
    sub_813A44C(child, x, y, z, speed, 0);
    absoluteX = dx < 0 ? -dx : dx;
    absoluteY = dy < 0 ? -dy : dy;
    if (absoluteX > absoluteY) {
        object->sprite->animation = 4;
        object->sprite->hFlip = dx < 0;
    } else {
        object->sprite->animation = dy >= 0 ? 5 : 3;
        object->sprite->hFlip = 0;
    }
    sprite_set_animation(object->sprite, object->sprite->animation, 1);
    object->field_214_0 = 0;
    child->sprite->animation = object->sprite->animation + 3;
    child->sprite->hFlip = object->sprite->hFlip;
    child->sub_8047928();
    child->sub_804776C(1);
    child->setSpriteActive(1);
    handlers->field_0 = sub_8144020;
}

HANDLER(sub_8144020) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    int hit;
    u8 i;

    if (object->sprite->animationComplete) {
        object->field_214_0 = 0;
    }
    child->x += child->velocityX;
    child->y += child->velocityY;
    child->height += child->field_2DC;
    child->field_2DC -= object->gravity;
    hit = 0;
    if (fieldManager->field_117) {
        for (i = fieldManager->field_116; i < fieldManager->field_116 + fieldManager->field_117; i++) {
            FieldObject* other = *(fieldManager->objects + i);

            if (other->field_20C_0
                && child->x + (child->field_272 >> 1) >= other->x - (other->field_272 >> 1)
                && child->x - (child->field_272 >> 1) <= other->x + (other->field_272 >> 1)
                && child->y >= other->y - other->field_276 && child->y - child->field_276 <= other->y
                && child->z + child->height + child->field_274 >= other->z + other->height
                && child->z + child->height <= other->z + other->height + other->field_274) {
                hit = 1;
                break;
            }
        }
    }
    if ((!child->field_20C_0 && !child->spriteActive) || child->field_24_11 || child->field_24_15
        || child->field_214_21 || child->field_24_9 || child->field_4C_3 || hit) {
        object->field_20C_10 = 1;
        child->setSpriteActive(0);
        child->sub_804776C(0);
        script->field_17A = data[script->field_178 + 0x3E];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_813B360;
        handlers->field_4 = sub_814396C;
    }
}

HANDLER(sub_8144238) {
    Sprite* sprite = object->sprite;

    if (sprite->frame == 0 && sprite->frameTicksLeft <= sprite->speed) {
        handlers->field_0 = sub_8143E90;
    }
}

HANDLER(sub_814426C) {
    u8 brother;
    FieldObject* target;

    if (!sub_80FBD44(fieldManager, &brother)) {
        brother = fieldManager->leadingBrother;
    }
    target = *(fieldManager->objects + brother);
    sub_8137A4C(object, 0, target->x, target->y);
    sub_81382A8(object);
    object->script.field_17E_1 = 1;
    object->script.field_17E_0 = 0;
    handlers->field_0 = sub_8139364;
}

BEHAVIOR(sub_81442D4) {
    sub_81387C8(object, 15);
    object->script.behavior = object->script.field_144;
    object->script.handlers.field_0 = sub_8136D00;
    object->script.handlers.field_4 = sub_8136D00;
    object->field_214_0 = 1;
    object->script.behavior(fieldManager, object);
}

BEHAVIOR(sub_814432C) {
    sub_81387C8(object, 0);
    sub_8139030(object, 0);
    sub_8138FD4(object, 11);
    object->script.behavior = sub_81435E4;
    object->script.handlers.field_0 = sub_8139420;
    object->script.handlers.field_4 = sub_8139420;
    object->script.behavior(fieldManager, object);
}

HANDLER(sub_814437C) {
    if (sub_8138C8C(fieldManager, object) == 1) {
        sub_81382A8(object);
    } else {
        object->script.field_17E_0 = 1;
        object->script.field_17E_1 = 0;
        object->field_20C_11 = 1;
        object->field_210_3 = 1;
        object->field_210_6 = 1;
    }
}

HANDLER(sub_81443D0) {
    if (object->height <= 0) {
        object->height = 0;
        object->field_20C_18 = 0;
        object->sub_8047154(6, 0);
        object->sub_804790C(16);
        object->field_214_0 = 1;
        handlers->field_0 = sub_81434F4;
    }
}

BEHAVIOR(sub_8144428) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    object->sub_8047154(5, 0);
    object->field_214_0 = 0;
    object->field_210_3 = 0;
    object->field_210_6 = 0;
    object->field_2B6_6 = 1;
    sub_81433FC(fieldManager, object);
}

BEHAVIOR(sub_814448C) {
    FieldObjectEvent* script = &object->script;
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    u8 brother;
    s8* data;
    FieldObject* target;

    script->handlers.field_0(fieldManager, object, &script->handlers);
    if (child->script.handlers.field_0) {
        child->script.handlers.field_0(fieldManager, object, &child->script.handlers);
    }
    if (object->script.field_17C == 0) {
        if (sub_80FBD44(fieldManager, &brother)) {
            s16 bounds[8];

            data = (s8*)object->script.field_158[0];
            target = *(fieldManager->objects + brother);
            LOAD_BOX(bounds, data, 24);
            if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
                object->script.behavior = sub_8145A58;
                object->script.field_144 = sub_8144560;
            }
        }
    } else {
        object->script.field_17C--;
    }
}

BEHAVIOR(sub_8144560) {
    FieldObjectEvent* script = &object->script;
    FieldObjectEvent* childScript = &((FieldMonster*)object)->field_344->script;
    u8 brother;
    s8* data;
    s8* box;
    FieldObject* target;
    u32 direction;

    if (!sub_80FBD44(fieldManager, &brother)) {
        brother = fieldManager->leadingBrother;
    }
    target = *(fieldManager->objects + brother);
    direction = DIRECTION(target->x - object->x, target->y - object->y, 0xFFFF);
    if (direction != object->direction) {
        object->sub_80478AC(direction);
    }
    script->handlers.field_0(fieldManager, object, &script->handlers);
    if (childScript->handlers.field_0) {
        childScript->handlers.field_0(fieldManager, object, &childScript->handlers);
    }
    if (script->field_17E_0) {
        s16 bounds[8];

        data = (s8*)script->field_158[0];
        box = data + 52;
        bounds[0] = *box * 16;
        bounds[2] = data[53] * 16;
        bounds[4] = data[54] * 16;
        bounds[1] = data[55] * 16;
        bounds[3] = data[56] * 16;
        bounds[5] = data[57] * 16;
        if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
            script->behavior = sub_81446F8;
            script->handlers.field_0 = sub_8136B30;
            script->handlers.field_4 = sub_8136B30;
        } else {
            object->field_214_0 = 3;
            script->behavior = sub_8145AB0;
        }
    }
}

BEHAVIOR(sub_81446F8) {
    FieldObjectEvent* script = &object->script;
    FieldObjectEvent* childScript = &((FieldMonster*)object)->field_344->script;
    s16 area[8];
    u16* values;
    s8* data;
    FieldObject* target;

    sub_8139BB0(area, object, 0x22, 0);
    if (sub_80FBDE0(area, object, 0x7FFF, 0)) {
        object->script.handlers.field_0(fieldManager, object, &object->script.handlers);
    } else {
        object->script.field_17E_0 = 1;
    }
    if (childScript->handlers.field_0) {
        childScript->handlers.field_0(fieldManager, object, &childScript->handlers);
    }
    if (script->field_17E_0) {
        if (object->field_2CC == object->x && object->field_2D0 == object->y
            && !((FieldMonster*)object)->field_344->field_20C_0) {
            object->sub_8047154(DIRECTION_ANIMATION(object) + 4, 0);
            object->sub_804790C(16);
            script->behavior = sub_814494C;
            script->field_144 = sub_81459FC;
        } else if (!(object->field_212_9 & 3)) {
            object->field_214_0 = 3;
            values = (u16*)script->field_158[0];
            script->field_17A = values[11];
            if (values[11]) {
                script->behavior = sub_813939C;
                script->handlers.field_0 = sub_813B1E8;
                script->field_144 = sub_8145AB0;
            } else {
                script->behavior = sub_8145AB0;
            }
        } else {
            script->behavior = sub_8145A58;
        }
        script->behavior(fieldManager, object);
    } else {
        s16 bounds[8];
        u8 brother;

        data = (s8*)script->field_158[0] + 52;
        if (!sub_80FBD44(fieldManager, &brother)) {
            brother = fieldManager->leadingBrother;
        }
        target = *(fieldManager->objects + brother);
        bounds[0] = *data++ * 16;
        bounds[2] = *data++ * 16;
        bounds[4] = *data++ * 16;
        bounds[1] = *data++ * 16;
        bounds[3] = *data++ * 16;
        bounds[5] = *data * 16;
        if (!sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
            script->behavior = sub_8145A58;
        }
    }
}

// Possible fake match: copy is not used, but changes the register allocation.
BEHAVIOR(sub_814494C) {
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    FieldObjectEvent* script = &object->script;
    u16 random;
    s16 value;
    s8 copy;
    u8 animation;
    s32 x;
    s32 y;
    s32 z;

    if (object->script.field_17C == 7 && object->sprite->animationTicks > 0xE0) {
        object->script.field_17C++;
    }
    if (script->field_17C < 6 && object->sprite->animationComplete) {
        if (++script->field_17C == 6) {
            object->sub_8047154(DIRECTION_ANIMATION(object) + 8, 0);
            script->field_17C++;
            object->sprite->animationEndAction = ANIMATION_END_STOP;
        }
    }
    if (script->field_17C >= 8) {
        script->field_17C = 0;
        random = sub_81368C4(4);
        value = ((s8*)script->field_158[0])[random + 0x3A];
        object->field_20C_10 = 0;
        copy = animation = DIRECTION_ANIMATION(object);
        child->sub_8047154((animation & 1) + 12, 0);
        child->sub_804790C(12);
        child->sub_804794C(value);
        child->sub_804776C(1);
        child->setSpriteActive(1);
        child->field_214_0 = 1;
        child->field_210_3 = 0;
        child->field_20C_11 = 0;
        child->field_20C_13 = 0;
        child->field_20C_14 = 0;
        child->field_20C_15 = 0;
        child->sprite->animationEndAction = ANIMATION_END_STOP;
        child->sprite->paused = 1;
        x = object->x;
        y = object->y;
        z = object->z + object->height + 0x400;
        switch (animation) {
            case 0:
                y -= 0x100;
                break;
            case 1:
                x += 0x800;
                y += 0x100;
                break;
            case 2:
                y += 0x300;
                break;
            default:
                x -= 0x800;
                y += 0x100;
                break;
        }
        child->sub_8047F60(x, y, z, 1, 0);
        script->behavior = script->field_144;
        child->script.handlers.field_0 = sub_8144B98;
    }
}

//! \bug x and y are not set if the animation is not 0-3.
HANDLER(sub_8144B98) {
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    s32 x;
    s32 y;

    sub_8138F64(fieldManager, 0xFF);
    if (!child->field_20C_0) {
        handlers->field_0 = NULL;
        return;
    }
    if (sub_813A068(fieldManager, child, child->x, child->y, child->z + child->height, 1, NULL)) {
        child->setSpriteActive(0);
        child->sub_804776C(0);
        object->field_214_0 = 3;
        object->script.behavior = sub_8145AB0;
        handlers->field_0 = NULL;
        return;
    }
    switch (DIRECTION_ANIMATION(object)) {
        case 0:
            x = 0;
            y = 0x80000000;
            break;
        case 1:
            x = 0x3FFFFFF;
            y = 0;
            break;
        case 2:
            x = 0;
            y = 0x3FFFFFF;
            break;
        case 3:
            x = 0x80000000;
            y = 0;
            break;
    }
    child->field_20C_11 = 1;
    sub_8137CD8(child, 1, x, y);
    sub_8138494(child);
    handlers->field_0 = sub_8145968;
}

HANDLER(sub_8144CD4) {
    FieldObjectEvent* script = &object->script;
    s16* work = object->script.field_A8.work;
    u16 distance = work[sub_81368C4(2) + 24];
    u16 speed = work[sub_81368C4(4)];
    u8 brother;
    u8 random;
    s16 mode;
    FieldObject* target;

    PICK_TARGET(target);
    mode = ((s16*)script->field_158[0])[13];
    switch (mode) {
        case 0:
            sub_813AA5C(fieldManager, object, target, distance, speed, ((s8*)work)[0x40],
                        ((s8*)work)[0x41], 0x22, 0);
            break;
        case 1:
            random = sub_81368C4(100);
            random &= 1;
            if (random) {
                if (sub_813AA5C(fieldManager, object, target, distance, speed, ((s8*)work)[0x40],
                                ((s8*)work)[0x41], 0x22, 0)
                    == -1) {
                    sub_813AA5C(fieldManager, object, target, DIVIDE(distance, 2), speed,
                                ((s8*)work)[0x40], ((s8*)work)[0x41], 0x22, 0);
                }
            } else {
                if (sub_813AC5C(fieldManager, object, target, distance, speed, ((s8*)work)[0x40],
                                ((s8*)work)[0x41], 0x22, 0)
                    == -1) {
                    sub_813AC5C(fieldManager, object, target, DIVIDE(distance, 2), speed,
                                ((s8*)work)[0x40], ((s8*)work)[0x41], 0x22, 0);
                }
            }
            break;
        default:
            sub_813AC5C(fieldManager, object, target, distance, speed, ((s8*)work)[0x40],
                        ((s8*)work)[0x41], 0x22, 0);
            break;
    }
    object->field_214_0 = 4;
    object->sub_8047154(DIVIDE(object->direction, 2), 0);
    object->sprite->speed = work[script->field_178 + 4];
    handlers->field_0 = sub_8144F4C;
}

// Possible fake match: bounds is not used, but the original has its stack space.
HANDLER(sub_8144F4C) {
    FieldObjectEvent* script = &object->script;
    u16* data = (u16*)object->script.field_158[0];
    s16 bounds[8];

    if (!sub_813B514(object)) {
        object->script.field_17A = *(script->field_A8.parameters.field_28 + sub_81368C4(4));
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_8144CD4;
    }
    if (object->script.field_17C == 0) {
        if (sub_8139FB0(fieldManager, object, 0x11, 30, 3)) {
            if (!sub_81457C4(fieldManager, object)) {
                return;
            }
            handlers->field_0 = sub_8144FF0;
        }
        object->script.field_17C = data[14];
    } else {
        object->script.field_17C--;
    }
}

HANDLER(sub_8144FF0) {
    u8* data = (u8*)object->script.field_158[0];

    object->script.field_178 = sub_81368C4(4);
    object->script.field_17A = data[object->script.field_178 + 0x24];
    object->field_214_0 = 4;
    object->sprite->animation = 4;
    object->sub_8047928();
    object->sprite->speed = 16;
    handlers->field_0 = sub_8145060;
}
