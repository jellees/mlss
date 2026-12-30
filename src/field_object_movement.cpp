#include "global.h"
#include "common.h"
#include "event/event.h"
#include "sprite.h"
#include "field/field.h"
#include "field/field_object.h"
#include "field/field_monster.h"
#include "field/field_player_character.h"
#include "field_object_movement.h"
#include "random.h"

// dword_3001038 points to the IWRAM copy of the routines at loc_8198220: the square root, followed by
// the signed division (loc_819832C).
#define SQRT ((int (*)(int))dword_3001038)
#define DIVIDE                                                     \
    ((int (*)(int, int))((u8*)dword_3001038                        \
                         + ((u8*)&loc_819832C - (u8*)&loc_8198220)))

// Facing angle (FieldObject::angle) of the vector, 0xFF if it is zero.
#define ANGLE(dx, dy) (((dx) | (dy)) ? (sub_80E9594(dx, dy) + 0x10u) >> 8 : 0xFF)

// Facing direction (FieldObject::direction) of the vector, none if it is zero.
#define DIRECTION(dx, dy, none) (((dx) | (dy)) ? ((sub_80E9594(dx, dy) + 0x1000) >> 13 & 7) : (none))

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

// Horizontal step of a move (sub_813A284, sub_813A5C8, sub_813A818): returns 0 when it is over.
// Inferred: the same code is in sub_813B474, sub_813B4C4, sub_813B514, sub_813B564 and five handlers.
static inline u8 stepMove(FieldObject* object) {
    if (object->field_2DE == 0) {
        return 0;
    }
    object->x += object->velocityX;
    object->y += object->velocityY;
    return --object->field_2DE != 0;
}

static inline u8 overlapsX(FieldObject* object, FieldObject* other) {
    u16 width = DIVIDE(object->field_272, 2);
    u16 otherWidth = DIVIDE(other->field_272, 2);
    u8 result = 0;

    if (object->x + width >= other->x - otherWidth && object->x - width <= other->x + otherWidth) {
        result = 1;
    }
    return result;
}

static inline u8 overlapsY(FieldObject* object, FieldObject* other) {
    u8 result = 0;

    if (object->y >= other->y - other->field_276 && object->y - object->field_276 <= other->y) {
        result = 1;
    }
    return result;
}

static inline u8 overlapsZ(FieldObject* object, FieldObject* other) {
    s32 z = object->z + object->height;
    s32 otherZ = other->z + other->height;
    u16 height = object->field_274;
    u16 otherHeight = other->field_274;
    u8 result = 0;

    if (z + height >= otherZ && z <= otherZ + otherHeight) {
        result = 1;
    }
    return result;
}

u8 sub_8139FB0(FieldManager* fieldManager, FieldObject* object, u16 flags, u16 offset, u16 mode) {
    s16 bounds[8];

    if (mode == 0) {
        return 0;
    }
    sub_8139D44(bounds, object, flags, offset);
    switch (mode) {
        case 1:
            if (!sub_80FBC14(bounds, object, fieldManager->leader, bounds[4], bounds[5])) {
                return 0;
            }
            break;
        case 2:
            if (!sub_80FBC14(bounds, object, fieldManager->follower, bounds[4], bounds[5])) {
                return 0;
            }
            break;
        case 3:
            if (!sub_80FBC14(bounds, object, fieldManager->leader, bounds[4], bounds[5])
                && !sub_80FBC14(bounds, object, fieldManager->follower, bounds[4], bounds[5])) {
                return 0;
            }
            break;
        case 4:
            if (!sub_80FBC14(bounds, object, fieldManager->leader, bounds[4], bounds[5])
                || !sub_80FBC14(bounds, object, fieldManager->follower, bounds[4], bounds[5])) {
                return 0;
            }
            break;
    }
    return 1;
}

u8 sub_813A068(FieldManager* fieldManager, FieldObject* object, s32 x, s32 y, s32 z, u8 arg5,
               u16* flags) {
    if (sub_813B920(fieldManager, x, y, z, object->field_27A, arg5, flags)) {
        return 1;
    }
    if (sub_813B920(fieldManager, x - DIVIDE(object->field_278, 2), y - object->field_27C, z,
                    object->field_27A, arg5, flags)) {
        return 1;
    }
    if (sub_813B920(fieldManager, x + DIVIDE(object->field_278, 2), y - object->field_27C, z,
                    object->field_27A, arg5, flags)) {
        return 1;
    }
    if (sub_813B920(fieldManager, x - DIVIDE(object->field_278, 2), y, z, object->field_27A, arg5,
                    flags)) {
        return 1;
    }
    return sub_813B920(fieldManager, x + DIVIDE(object->field_278, 2), y, z, object->field_27A, arg5,
                       flags);
}

u8 sub_813A1A4(FieldObject* object, FieldObject* other) {
    u8 result = 0;

    if (overlapsX(object, other) && overlapsY(object, other) && overlapsZ(object, other)) {
        result = 1;
    }
    return result;
}

void sub_813A284(FieldObject* object, s32 x, s32 y, s32 speed, bool relative) {
    if (relative) {
        x += object->x;
        y += object->y;
    }
    object->field_2BC = object->x;
    object->field_2C0 = object->y;
    object->field_2CC = x;
    object->field_2D0 = y;
    x -= object->x;
    y -= object->y;
    x = DIVIDE(x, 16);
    y = DIVIDE(y, 16);
    object->script.field_168 = SQRT(x * x + y * y) << 4;
    object->script.field_174 = DIVIDE(object->script.field_168, speed);
    if ((object->field_2DE = object->script.field_174)) {
        object->velocityX = DIVIDE(x << 4, object->field_2DE);
        object->velocityY = DIVIDE(y << 4, object->field_2DE);
    } else {
        object->velocityX = object->velocityY = 0;
    }
}

void sub_813A394(FieldObject* object, s32 z, s32 speed, bool relative) {
    if (relative) {
        z += object->z + object->height;
    }
    object->field_2C4 = object->z + object->height;
    object->field_2D4 = z;
    z -= object->field_2C4;
    z = DIVIDE(z, 16);
    object->script.field_168 = SQRT(z * z) << 4;
    object->script.field_174 = DIVIDE(object->script.field_168, speed);
    object->field_2DE = object->script.field_174;
    if (object->field_2DE) {
        object->field_2DC = DIVIDE(z << 4, object->field_2DE);
    } else {
        object->field_2DC = 0;
    }
}

void sub_813A44C(FieldObject* object, s32 x, s32 y, s32 z, s32 speed, bool relative) {
    if (relative) {
        x += object->x;
        y += object->y;
        z += object->z + object->height;
    }
    object->field_2BC = object->x;
    object->field_2C0 = object->y;
    object->field_2C4 = object->z + object->height;
    object->field_2CC = x;
    object->field_2D0 = y;
    object->field_2D4 = z;
    x -= object->x;
    y -= object->y;
    z -= object->z + object->height;
    x = DIVIDE(x, 16);
    y = DIVIDE(y, 16);
    z = DIVIDE(z, 16);
    object->script.field_168 = SQRT(x * x + y * y + z * z) << 4;
    object->script.field_174 = DIVIDE(object->script.field_168, speed);
    object->field_2DE = object->script.field_174;
    if (object->field_2DE) {
        object->velocityX = DIVIDE(x << 4, object->field_2DE);
        object->velocityY = DIVIDE(y << 4, object->field_2DE);
        object->field_2DC = DIVIDE(z << 4, object->field_2DE);
    } else {
        object->velocityX = object->velocityY = object->field_2DC = 0;
    }
}

//! \bug The coordinate that does not change is set to 0 in field_2CC / field_2D0.
// Possible fake match: count is reused for the chosen direction, and the do/while (0) changes the
// register allocation.
s8 sub_813A5C8(FieldObject* object, u16 distance, s32 speed) {
    s8 directions[4];
    s16* data = (s16*)object->script.field_158[1];
    s32 x = object->x;
    s32 y = object->y;
    s32 length = distance << 8;
    s8 count = 0;

    if (x - length > *data++ << 12) {
        directions[count++] = 0;
    }
    if (y - length > *data++ << 12) {
        directions[count++] = 1;
    }
    if (x + length < *data++ << 12) {
        directions[count++] = 2;
    }
    if (y + length < *data << 12) {
        directions[count++] = 3;
    }
    if (count == 0) {
        return -1;
    }
    do {
        count = directions[sub_81368C4(count)];
    } while (0);
    object->field_2BC = object->x;
    object->field_2C0 = object->y;
    switch (count) {
        case 0:
            object->field_2CC = x - length;
            object->field_2D0 = 0;
            object->velocityX = object->field_2CC - object->field_2BC;
            object->velocityX = object->velocityX / DIVIDE(length, speed);
            object->velocityY = 0;
            break;
        case 1:
            object->field_2CC = 0;
            object->field_2D0 = y - length;
            object->velocityX = 0;
            object->velocityY = object->field_2D0 - object->field_2C0;
            object->velocityY = object->velocityY / DIVIDE(length, speed);
            break;
        case 2:
            object->field_2CC = x + length;
            object->field_2D0 = 0;
            object->velocityX = object->field_2CC - object->field_2BC;
            object->velocityX = object->velocityX / DIVIDE(length, speed);
            object->velocityY = 0;
            break;
        case 3:
            object->field_2CC = 0;
            object->field_2D0 = y + length;
            object->velocityX = 0;
            object->velocityY = object->field_2D0 - object->field_2C0;
            object->velocityY = object->velocityY / DIVIDE(length, speed);
            break;
    }
    object->angle = ANGLE(object->velocityX, object->velocityY);
    object->field_2DE = DIVIDE(length, speed);
    return count;
}

// Possible fake match: count is reused for the chosen direction.
s8 sub_813A818(FieldObject* object, u16 distance, s32 speed) {
    s8 directions[4];
    s16* data = (s16*)object->script.field_158[1];
    s32 x = object->x;
    s32 y = object->y;
    s32 length = distance << 8;
    s32 minX = *data++ << 12;
    s32 minY = *data++ << 12;
    s32 maxX = *data++ << 12;
    s32 maxY = *data << 12;
    s8 count = 0;

    if (x - length > minX) {
        if (y - length > minY) {
            directions[count++] = 0;
        }
        if (y + length < maxY) {
            directions[count++] = 1;
        }
    }
    if (x + length < maxX) {
        if (y - length > minY) {
            directions[count++] = 2;
        }
        if (y + length < maxY) {
            directions[count++] = 3;
        }
    }
    if (count == 0) {
        return -1;
    }
    count = directions[sub_81368C4(count)];
    object->field_2BC = object->x;
    object->field_2C0 = object->y;
    switch (count) {
        case 0:
            object->field_2CC = x - length;
            object->field_2D0 = y - length;
            break;
        case 1:
            object->field_2CC = x - length;
            object->field_2D0 = y + length;
            break;
        case 2:
            object->field_2CC = x + length;
            object->field_2D0 = y - length;
            break;
        case 3:
            object->field_2CC = x + length;
            object->field_2D0 = y + length;
            break;
    }
    object->velocityX = object->field_2CC - object->x;
    object->velocityX = object->velocityX / DIVIDE(length, speed);
    object->velocityY = object->field_2D0 - object->y;
    object->velocityY = object->velocityY / DIVIDE(length, speed);
    object->angle = ANGLE(object->velocityX, object->velocityY);
    object->field_2DE = DIVIDE(length, speed);
    return count;
}

// Possible fake match: sides is reused for the direction.
s8 sub_813AA5C(FieldManager* fieldManager, FieldObject* object, FieldObject* other, u16 distance,
               u16 speed, s8 chanceX, s8 chanceY, u16 flags, u16 offset) {
    u8 sides = sub_813AEAC(object, other, distance, chanceX, chanceY, flags, offset);

    if (sides != 0xFF) {
        distance <<= 8;
        if (sides & 0xA) {
            if (sides & 5) {
                if (sub_81368C4(100) & 1) {
                    if (sides & 2) {
                        sub_813A284(object, distance, 0, speed, 1);
                        sides = 2;
                    } else {
                        sub_813A284(object, -distance, 0, speed, 1);
                        sides = 0;
                    }
                } else {
                    if (sides & 4) {
                        sub_813A284(object, 0, distance, speed, 1);
                        sides = 1;
                    } else {
                        sub_813A284(object, 0, -distance, speed, 1);
                        sides = 3;
                    }
                }
            } else {
                if (sides & 2) {
                    sub_813A284(object, distance, 0, speed, 1);
                    sides = 2;
                } else {
                    sub_813A284(object, -distance, 0, speed, 1);
                    sides = 0;
                }
            }
        } else if (sides & 5) {
            if (sides & 4) {
                sub_813A284(object, 0, distance, speed, 1);
                sides = 1;
            } else {
                sub_813A284(object, 0, -distance, speed, 1);
                sides = 3;
            }
        }
        object->angle = ANGLE(object->velocityX, object->velocityY);
        object->direction = DIRECTION(object->velocityX, object->velocityY, -1);
    } else {
        sides = sub_813A5C8(object, distance, speed);
        object->angle = ANGLE(object->velocityX, object->velocityY);
        object->direction = DIRECTION(object->velocityX, object->velocityY, -1);
    }
    return sides;
}

//! \bug The conditions on sides exclude each other, so the move is always the random one.
// Possible fake match: sides is reused for the direction, and the conditions use a flag and a goto.
s8 sub_813AC5C(FieldManager* fieldManager, FieldObject* object, FieldObject* other, u16 distance,
               u16 speed, s8 chanceX, s8 chanceY, u16 flags, u16 offset) {
    u8 diagonal = 1;
    u8 sides = sub_813AEAC(object, other, distance, chanceX, chanceY, flags, offset);

    if (sides == 0xFF || (sides != 2 && sides != 8)) {
        goto random;
    }
    if (sides != 1 && sides != 4) {
        diagonal = 0;
    }
    if (diagonal) {
        if (sides & 2) {
            if (sides & 1) {
                sub_813A284(object, distance, -distance, speed, 1);
                sides = 0;
            } else if (sides & 4) {
                sub_813A284(object, distance, distance, speed, 1);
                sides = 1;
            }
        } else if (sides & 8) {
            if (sides & 1) {
                sub_813A284(object, -distance, -distance, speed, 1);
                sides = 3;
            } else if (sides & 4) {
                sub_813A284(object, -distance, distance, speed, 1);
                sides = 2;
            }
        }
    } else {
    random:
        sides = sub_813A818(object, distance, speed);
    }
    object->angle = ANGLE(object->velocityX, object->velocityY);
    object->direction = DIRECTION(object->velocityX, object->velocityY, -1);
    return sides;
}

u8 sub_813ADF0(FieldObject* object) {
    s32 distance = DIVIDE(object->field_2D4 - object->field_2C4, 4);

    if (distance) {
        s32 length = SQRT(distance * distance);
        object->height += DIVIDE(object->field_2DC * distance, length);
    }
    object->field_2DC -= object->gravity < 0 ? -object->gravity : object->gravity;
    if (object->gravity > 0) {
        if (object->field_2DC <= 0 && object->height <= object->field_2C8) {
            object->height = object->field_2C8;
            return 0;
        }
    } else {
        if (object->field_2DC <= 0 && object->height >= object->field_2C8) {
            object->height = object->field_2C8;
            return 0;
        }
    }
    return 1;
}

u8 sub_813AEAC(FieldObject* object, FieldObject* other, u16 distance, s8 chanceX, s8 chanceY,
               u16 flags, u16 offset) {
    s16 bounds[8];
    s32 length = distance << 8;
    s8 random = sub_81368C4(100);
    s32 minX;
    s32 maxX;
    s32 minY;
    s32 maxY;
    u16 sides;

    sub_8139BB0(bounds, object, flags, offset);
    minX = bounds[0] << 8;
    maxX = bounds[1] << 8;
    minY = bounds[3] << 8;
    maxY = bounds[2] << 8;
    sides = 0;
    if (random < chanceX) {
        if (object->x >= other->x) {
            if (object->x - length >= minX) {
                sides |= 8;
            }
        } else if (object->x + length <= maxX) {
            sides |= 2;
        }
    }
    if (random < chanceY) {
        if (object->y >= other->y) {
            if (object->y - length >= minY) {
                sides |= 1;
            }
        } else if (object->y + length <= maxY) {
            sides |= 4;
        }
    }
    return sides ? sides : 0xFF;
}

// Possible fake match: the do/while (0) changes the register allocation. The parameters are indexed
// through work: 0 = parameters.field_0, 4 = field_8, 20 = field_28, 24 = values_81370C4.field_30.
void sub_813AF94(FieldObject* object, FieldObjectMoveStarter start) {
    s16* work = object->script.field_A8.work;
    u16 distance;

    do {
        distance = work[sub_81368C4(2) + 24];
        start(object, distance, work[sub_81368C4(4)]);
    } while (0);
    object->sprite->speed = work[sub_81368C4(4) + 4];
    object->sub_8047154(byte_83A05EC[object->field_214_18 * 16 + object->direction + 8], 0);
    object->field_214_0 = 3;
}

u8 sub_813B040(s16* bounds, FieldObject* object, FieldObject* other) {
    s32 x = DIVIDE(object->x, 256);
    s32 y = DIVIDE(object->y, 256);
    s32 z = DIVIDE(object->z, 256);
    s32 otherX = DIVIDE(other->x, 256);
    s32 otherY = DIVIDE(other->y, 256);
    s32 otherZ = DIVIDE(other->z, 256);

    if (x - bounds[0] <= otherX && x + bounds[1] >= otherX && y - bounds[3] <= otherY
        && y + bounds[2] >= otherY && z - bounds[5] <= otherZ && z + bounds[4] >= otherZ) {
        return 1;
    }
    return 0;
}

s32 sub_813B138(FieldObject* object, FieldObject* other) {
    s32 x = object->x - other->x;
    s32 y = object->y - other->y;
    s32 z = object->z + object->height - (other->z + other->height);

    return SQRT(x * x + y * y + z * z);
}

s32 sub_813B178(FieldObject* object, FieldObject* other) {
    s32 x = object->x - other->x;
    s32 y = object->y - other->y;

    return SQRT(x * x + y * y);
}

HANDLER(sub_813B1A4) {
    if (--object->script.field_17A == 0) {
        object->script.field_17E_0 = 1;
        object->script.field_17E_1 = 0;
        handlers->field_0 = object->script.handlers.field_C;
        handlers->field_0(fieldManager, object, handlers);
    }
}

HANDLER(sub_813B1E8) {
    FieldObjectEvent* script = &object->script;
    if (--script->field_17A == 0) {
        script->field_17E_0 = 1;
        script->field_17E_1 = 0;
        handlers->field_0 = script->handlers.field_C;
    }
}

HANDLER(sub_813B224) {
    FieldObjectEvent* script = &object->script;
    FieldObject* leader = fieldManager->leader;

    object->angle = ANGLE(leader->x - object->x, leader->y - object->y);
    sub_813A284(object, leader->x, leader->y, (s16)object->field_23E, 0);
    script->field_184 = object->x;
    script->field_188 = object->y;
    object->field_214_0 = 3;
    handlers->field_0 = sub_813B9B4;
}

HANDLER(sub_813B2C0) {
    sub_813AF94(object, sub_813A5C8);
    handlers->field_0 = sub_813BA0C;
}

HANDLER(sub_813B2E0) {
    sub_813AF94(object, sub_813A5C8);
    handlers->field_0 = sub_813BA80;
}

HANDLER(sub_813B300) {
    sub_813AF94(object, sub_813A818);
    handlers->field_0 = sub_813BAF0;
}

HANDLER(sub_813B320) {
    sub_813AF94(object, sub_813A5C8);
    handlers->field_0 = sub_813BAF0;
}

HANDLER(sub_813B340) {
    sub_813AF94(object, sub_813A818);
    handlers->field_0 = sub_813BB60;
}

HANDLER(sub_813B360) {
    sub_813AF94(object, sub_813A5C8);
    handlers->field_0 = sub_813BB60;
}

BEHAVIOR(sub_813B380) {
    object->script.handlers.field_0(fieldManager, object, &object->script.handlers);
}

void sub_813B394(FieldObject* object, s32 z, u16 velocity, bool relative, s32 endHeight) {
    s32 total;

    if (relative) {
        z += object->z + object->height;
    }
    object->field_2D4 = z;
    object->field_2C4 = object->z + object->height;
    object->field_2C8 = endHeight;
    object->script.field_168 = object->field_2D4 - object->field_2C4;
    object->field_2DC = velocity;
    total = velocity + object->script.field_168 * 2;
    object->gravity = -DIVIDE(-velocity * velocity + total / 2, total);
    if (object->gravity == 0) {
        object->gravity = 1;
    }
}

u8 sub_813B428(FieldObject* object) {
    object->height += object->velocityZ;
    if (object->height <= 0) {
        return 0;
    }
    object->velocityZ -= object->gravity;
    return 1;
}

void sub_813B458(FieldObject* object, s32 velocityZ, s32 gravity) {
    object->velocityZ = velocityZ;
    object->gravity = gravity;
}

u8 sub_813B474(FieldObject* object) {
    return stepMove(object);
}

u8 sub_813B4C4(FieldObject* object) {
    return stepMove(object);
}

u8 sub_813B514(FieldObject* object) {
    return stepMove(object);
}

u8 sub_813B564(FieldObject* object) {
    return stepMove(object);
}

// Possible fake match: the switch puts the code of the zero case last, as in the original. The same
// applies to sub_813B614, sub_813B650, sub_813B6A0 and sub_813B748.
u8 sub_813B5B4(FieldObject* object) {
    switch (object->field_2DE) {
        case 0:
            return 0;
        default:
            object->x += object->velocityX;
            object->y += object->velocityY;
            object->height += object->field_2DC;
            return --object->field_2DE != 0;
    }
}

u8 sub_813B614(FieldObject* object) {
    switch (object->field_2DE) {
        case 0:
            return 0;
        default:
            object->height += object->field_2DC;
            return --object->field_2DE != 0;
    }
}

u8 sub_813B650(FieldObject* object) {
    switch (object->field_2DE) {
        case 0:
            return 0;
        default:
            object->x += object->velocityX;
            object->y += object->velocityY;
            return --object->field_2DE != 0;
    }
}

u8 sub_813B6A0(FieldObject* object) {
    switch (object->field_2DE) {
        case 0:
            return 0;
        default:
            object->height += object->field_2DC;
            return --object->field_2DE != 0;
    }
}

void sub_813B6DC(FieldObject* object, s32 z, u16 frames, bool relative) {
    if (relative) {
        z += object->z + object->height;
    }
    object->field_2DE = frames;
    object->field_2C4 = object->z + object->height;
    object->field_2D4 = z;
    z -= object->field_2C4;
    object->field_2DC = DIVIDE(z, frames);
}

u8 sub_813B748(FieldObject* object) {
    switch (object->field_2DE) {
        case 0:
            return 0;
        default:
            object->x += object->velocityX;
            object->y += object->velocityY;
            return --object->field_2DE != 0;
    }
}

void sub_813B798(FieldObject* object, s32 x, s32 y, u16 frames, bool relative) {
    if (relative) {
        x += object->x;
        y += object->y;
    }
    object->field_2DE = frames;
    object->field_2BC = object->x;
    object->field_2C0 = object->y;
    object->field_2CC = x;
    object->field_2D0 = y;
    x -= object->x;
    y -= object->y;
    object->velocityX = DIVIDE(x, frames);
    object->velocityY = DIVIDE(y, frames);
}

u8 sub_813B844(FieldObject* object, FieldObject* other) {
    s32 z = object->z + object->height;
    s32 otherZ = other->z + other->height;
    u16 height = object->field_274;
    u16 otherHeight = other->field_274;
    u8 result = 0;

    if (z + height >= otherZ && z <= otherZ + otherHeight) {
        result = 1;
    }
    return result;
}

u8 sub_813B878(FieldObject* object, FieldObject* other) {
    return overlapsY(object, other);
}

u8 sub_813B8A8(FieldObject* object, FieldObject* other) {
    u16 width = DIVIDE(object->field_272, 2);
    u16 otherWidth = DIVIDE(other->field_272, 2);
    u8 result = 0;

    if (object->x + width >= other->x - otherWidth && object->x - width <= other->x + otherWidth) {
        result = 1;
    }
    return result;
}

u8 sub_813B920(FieldManager* fieldManager, s32 x, s32 y, s32 z, s32 height, u8 arg5, u16* flags) {
    int floor;
    int ceiling;
    int top;
    struct Coldef* coldef =
        sub_803FBA4(fieldManager->field_304, x, y, &floor, &ceiling, &top, true, arg5 != 0);

    if (flags != NULL && (coldef->floorType == 1 || coldef->floorType == 6)) {
        *flags |= 1;
    }
    if (!coldef->solid) {
        if (z <= ceiling) {
            if (z >= floor && z + height < ceiling) {
                return 0;
            }
        } else if ((z >= top && ceiling >= 0) || (z >= floor && ceiling == -1)) {
            return 0;
        }
    }
    return 1;
}

HANDLER(sub_813B9B4) {
    if (!stepMove(object)) {
        handlers->field_0 = handlers->field_8;
    }
}

HANDLER(sub_813BA0C) {
    if (sub_8139F08(fieldManager, object, 0) != -1) {
        handlers->field_0 = sub_813B224;
    } else if (!stepMove(object)) {
        handlers->field_0 = handlers->field_4;
    }
}

HANDLER(sub_813BA80) {
    if (sub_8139F08(fieldManager, object, 0) != -1) {
        handlers->field_0 = handlers->field_8;
    } else if (!stepMove(object)) {
        handlers->field_0 = handlers->field_4;
    }
}

HANDLER(sub_813BAF0) {
    if (sub_8139E88(fieldManager, object, 0) != -1) {
        handlers->field_0 = handlers->field_8;
    } else if (!stepMove(object)) {
        handlers->field_0 = handlers->field_4;
    }
}

HANDLER(sub_813BB60) {
    if (!stepMove(object)) {
        handlers->field_0 = handlers->field_4;
    }
}

// Normalizes the vector to a length of 256.
void sub_813BBB8(Vector3* vector, Vector3* result) {
    s32 length = SQRT(vector->x * vector->x + vector->y * vector->y + vector->z * vector->z);

    result->x = (vector->x << 8) / length;
    result->y = (vector->y << 8) / length;
    result->z = (vector->z << 8) / length;
}

void sub_813BC14(Vector2* vector, Vector2* result) {
    s32 length = SQRT(vector->x * vector->x + vector->y * vector->y);

    result->x = (vector->x << 8) / length;
    result->y = (vector->y << 8) / length;
}

void sub_813BC58(Vector3* vector, Vector3* result) {
    result->x = vector->x << 8;
    result->y = vector->y << 8;
    result->z = vector->z << 8;
}

void sub_813BC6C(Vector2* vector, Vector2* result) {
    result->x = vector->x << 8;
    result->y = vector->y << 8;
}

void sub_813BC7C(Vector3* vector, Vector3* result) {
    result->x = DIVIDE(vector->x, 256);
    result->y = DIVIDE(vector->y, 256);
    result->z = DIVIDE(vector->z, 256);
}

void sub_813BCE4(Vector2* vector, Vector2* result) {
    result->x = DIVIDE(vector->x, 256);
    result->y = DIVIDE(vector->y, 256);
}

void sub_813BD38(Vector3* vector, Vector3* result) {
    s32 length = SQRT(vector->x * vector->x + vector->y * vector->y + vector->z * vector->z);

    result->x = DIVIDE(vector->x, length);
    result->y = DIVIDE(vector->y, length);
    result->z = DIVIDE(vector->z, length);
}

void sub_813BDC4(Vector2* vector, Vector2* result) {
    s32 length = SQRT(vector->x * vector->x + vector->y * vector->y);

    result->x = DIVIDE(vector->x, length);
    result->y = DIVIDE(vector->y, length);
}

s32 sub_813BE2C(Vector3* vector) {
    return SQRT(vector->x * vector->x + vector->y * vector->y + vector->z * vector->z);
}

s32 sub_813BE60(Vector2* vector) {
    return SQRT(vector->x * vector->x + vector->y * vector->y);
}

// Cross product
void sub_813BE88(Vector3* a, Vector3* b, Vector3* result) {
    s32 ax;
    s32 ay = a->y;
    s32 az;

    result->x = ay * b->z - (az = a->z) * b->y;
    result->y = az * b->x - (ax = a->x) * b->z;
    result->z = ax * b->y - ay * b->x;
}

// Dot product
s32 sub_813BEBC(Vector3* a, Vector3* b) {
    return a->x * b->x + a->y * b->y + a->z * b->z;
}

s32 sub_813BEDC(Vector2* a, Vector2* b) {
    return a->x * b->x + a->y * b->y;
}

void sub_813BEF0(Vector3* vector, s32 factor, Vector3* result) {
    result->x = vector->x * factor;
    result->y = vector->y * factor;
    result->z = vector->z * factor;
}

void sub_813BF04(Vector2* vector, s32 factor, Vector2* result) {
    result->x = vector->x * factor;
    result->y = vector->y * factor;
}

void sub_813BF14(Vector3* a, Vector3* b, Vector3* result) {
    result->x = a->x - b->x;
    result->y = a->y - b->y;
    result->z = a->z - b->z;
}

void sub_813BF34(Vector2* a, Vector2* b, Vector2* result) {
    result->x = a->x - b->x;
    result->y = a->y - b->y;
}

void sub_813BF4C(Vector3* a, Vector3* b, Vector3* result) {
    result->x = a->x + b->x;
    result->y = a->y + b->y;
    result->z = a->z + b->z;
}

void sub_813BF6C(Vector2* a, Vector2* b, Vector2* result) {
    result->x = a->x + b->x;
    result->y = a->y + b->y;
}

void sub_813BF84(s32 x, s32 y, s32 z, Vector3* result) {
    result->x = x;
    result->y = y;
    result->z = z;
}

void sub_813BF8C(s32 x, s32 y, Vector2* result) {
    result->x = x;
    result->y = y;
}

// Possible fake match: the goto keeps the sub_8139420 case first. The same applies to sub_813D91C.
HANDLER(sub_813BF94) {
    u8 brother;

    if (sub_80FBD44(fieldManager, &brother)) {
        FieldObject* target = *(fieldManager->objects + brother);
        s8* data = (s8*)object->script.field_158[0];
        s16 bounds[8];

        LOAD_BOX(bounds, data, 26);
        if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
            goto found;
        }
    }
    handlers->field_0 = sub_8139420;
    return;
found:
    handlers->field_0 = sub_813C034;
    object->script.field_17E_0 = 0;
    object->script.field_17E_1 = 1;
}

HANDLER(sub_813C034) {
    u8 brother;
    FieldObjectEvent* script;
    FieldObject* target;
    s32 x;
    s32 y;
    u8 random;

    if (!sub_80FBD44(fieldManager, &brother)) {
        handlers->field_0 = sub_8139420;
        return;
    }
    {
        s16 bounds[8];
        Vector2 move;

        script = &object->script;
        target = *(fieldManager->objects + brother);
        sub_813C1C0(object, target, 0, &move);
        sub_813BCE4(&move, &move);
        x = DIVIDE(object->x, 256);
        y = DIVIDE(object->y, 256);
        bounds[0] = (move.x > 0 ? 0 : move.x) + x - 16;
        bounds[3] = (move.y > 0 ? 0 : move.y) + y - 16;
        bounds[1] = (move.x < 0 ? 0 : move.x) + x + 16;
        bounds[2] = (move.y < 0 ? 0 : move.y) + y + 16;
        if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            random = sub_81368C4(100);
            if (random > 90 && (random & 1)) {
                sub_813BC6C(&move, &move);
            } else if (move.x != 0) {
                s32 length = move.x << 8;

                if (!(sub_81368C4(2) & 1)) {
                    length = -length;
                }
                move.y = length;
                move.x = 0;
            } else {
                s32 length = move.y;

                length <<= 8;
                if (!(sub_81368C4(2) & 1)) {
                    length = -length;
                }
                move.x = length;
                move.y = 0;
            }
        } else {
            sub_813BC6C(&move, &move);
        }
        sub_81378CC(object, 1, move.x, move.y);
        handlers->field_0 = sub_813980C;
        script->handlers.field_4 = sub_813BF94;
    }
}

void sub_813C1C0(FieldObject* object, FieldObject* target, u8 absolute, Vector2* result) {
    s32 x = target->x - object->x;
    s32 y = target->y - object->y;
    s32 absoluteX;
    s32 absoluteY;
    u8 random;

    if (x != 0) {
        if (y != 0) {
            absoluteX = x < 0 ? -x : x;
            absoluteY = y < 0 ? -y : y;
            if (absoluteX > absoluteY) {
                x = x > 0 ? 1 : -1;
                result->x = (x << 8) * object->script.field_A8.values_81370C4.field_30[sub_81368C4(2)];
                result->y = 0;
            } else if (absoluteX < absoluteY) {
                y = y > 0 ? 1 : -1;
                result->x = 0;
                result->y = (y << 8) * object->script.field_A8.values_81370C4.field_30[sub_81368C4(2)];
            } else {
                random = sub_81368C4(2);
                if (random & 1) {
                    x = x > 0 ? 1 : -1;
                    result->x = (x << 8) * object->script.field_A8.values_81370C4.field_30[random];
                    result->y = 0;
                } else {
                    y = y > 0 ? 1 : -1;
                    result->x = 0;
                    result->y = (y << 8) * object->script.field_A8.values_81370C4.field_30[random];
                }
            }
            if (absolute) {
                result->x = result->x == 0 ? object->x : target->x;
                result->y = result->y == 0 ? object->y : target->y;
            }
            return;
        }
        x = x > 0 ? 1 : -1;
        result->x = (x << 8) * object->script.field_A8.values_81370C4.field_30[sub_81368C4(2)];
        result->y = 0;
    } else if (y != 0) {
        y = y > 0 ? 1 : -1;
        result->x = 0;
        result->y = (y << 8) * object->script.field_A8.values_81370C4.field_30[sub_81368C4(2)];
    }
    if (absolute) {
        result->x += target->x;
        result->y += target->y;
    }
}

BEHAVIOR(sub_813C368) {
    object->sprite->hFlip = 1;
    object->field_214_0 = 4;
}

BEHAVIOR(sub_813C390) {
}

BEHAVIOR(sub_813C394) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    object->script.behavior = sub_813C480;
    object->field_214_0 = 4;
}

BEHAVIOR(sub_813C3C8) {
    sub_81387C8(object, 0);
    sub_8139030(object, 0);
    object->script.behavior = sub_813C484;
    object->script.handlers.field_0 = sub_8139420;
    object->script.handlers.field_4 = sub_813BF94;
    object->field_214_0 = 3;
}

BEHAVIOR(sub_813C420) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    sub_81387C8(object, 0);
    sub_8139030(object, 0);
    object->script.behavior = sub_813C498;
    object->script.handlers.field_0 = sub_8139420;
    object->script.handlers.field_4 = sub_8139420;
    object->field_214_0 = 3;
}

BEHAVIOR(sub_813C480) {
}

BEHAVIOR(sub_813C484) {
    object->script.handlers.field_0(fieldManager, object, &object->script.handlers);
}

BEHAVIOR(sub_813C498) {
    object->script.handlers.field_0(fieldManager, object, &object->script.handlers);
}

// Possible fake match: airFrames + 1 == 0 instead of airFrames == -1.
HANDLER(sub_813C4AC) {
    u8 done = 0;

    if (sub_8138C8C(fieldManager, object) == 1) {
        sub_81381D4(object);
    } else {
        done = object->airFrames + 1 == 0;
    }
    if (object->field_2B5_3) {
        sub_8139200(object);
    } else {
        done = object->airFrames + 1 == 0;
    }
    if (done) {
        object->script.field_17A = object->script.field_A8.parameters.field_28[sub_81368C4(4)];
        object->script.field_17E_0 = 1;
        object->script.field_17E_1 = 0;
        if (object->script.field_17A) {
            object->field_214_0 = 0;
            handlers->field_0 = sub_813B1E8;
            object->script.handlers.field_C = handlers->field_4;
        } else {
            handlers->field_0 = handlers->field_4;
        }
    }
}

BEHAVIOR(sub_813C57C) {
    s16 bounds[8];
    u8 brother;
    FieldObjectEventA8* work;
    FieldObject* target;

    object->script.handlers.field_0(fieldManager, object, &object->script.handlers);
    if (object->script.field_17E_0) {
        work = &object->script.field_A8;
        if (sub_80FBD44(fieldManager, &brother)) {
            target = *(fieldManager->objects + brother);
            bounds[0] = work->values_8138A78.field_3C[0];
            bounds[1] = work->values_8138A78.field_3C[1];
            bounds[2] = work->values_8138A78.field_38[1];
            bounds[3] = work->values_8138A78.field_38[0];
            if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
                object->script.behavior = sub_813C69C;
            }
        }
    }
}

BEHAVIOR(sub_813C5FC) {
    s16 bounds[8];
    u8 brother;
    s16* data;
    FieldObject* target;

    object->script.handlers.field_0(fieldManager, object, &object->script.handlers);
    if (object->script.field_17E_0) {
        if (sub_80FBD44(fieldManager, &brother)) {
            data = (s16*)object->script.field_158[1];
            target = *(fieldManager->objects + brother);
            bounds[0] = *data++ * 16 + 8;
            bounds[3] = *data++ * 16 + 8;
            bounds[1] = *data * 16 + 8;
            bounds[2] = data[1] * 16 + 8;
            if (!sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
                object->script.behavior = sub_813C6E4;
            }
        }
    }
}

BEHAVIOR(sub_813C69C) {
    sub_81387C8(object, 21);
    sub_8138FF0(object, 40);
    object->script.behavior = sub_813C5FC;
    object->script.handlers.field_0 = sub_813C810;
    object->script.handlers.field_4 = sub_813C810;
    object->script.behavior(fieldManager, object);
}

BEHAVIOR(sub_813C6E4) {
    sub_81387C8(object, 0);
    sub_8139030(object, 0);
    object->script.behavior = sub_813C57C;
    object->script.handlers.field_0 = sub_813C758;
    object->script.handlers.field_4 = sub_813C758;
    object->script.behavior(fieldManager, object);
}

BEHAVIOR(sub_813C72C) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    object->field_2B6_6 = 1;
    sub_813C6E4(fieldManager, object);
}

HANDLER(sub_813C758) {
    object->field_214_0 = 4;
    sub_81370C4(object, sub_81386C0(fieldManager, object));
    sub_81378CC(object, 1, object->script.field_160 << 8, object->script.field_162 << 8);
    sub_813805C(object);
    sub_81381D4(object);
    sub_8139200(object);
    object->script.field_17E_0 = 0;
    object->script.field_17E_1 = 1;
    handlers->field_0 = sub_813C4AC;
}

BEHAVIOR(sub_813C7D8) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    object->script.field_A8.values_81370C4.field_36 = 1;
    object->field_2B6_6 = 1;
    sub_813C88C(fieldManager, object);
}

HANDLER(sub_813C810) {
    object->field_214_0 = 4;
    sub_8137550(object, sub_8138F64(fieldManager, 0xFF));
    sub_81378CC(object, 1, object->script.field_160 << 8, object->script.field_162 << 8);
    sub_813805C(object);
    sub_81381D4(object);
    sub_8139200(object);
    object->script.field_17E_0 = 0;
    object->script.field_17E_1 = 1;
    handlers->field_0 = sub_813C4AC;
}

BEHAVIOR(sub_813C88C) {
    sub_81387C8(object, 0);
    sub_8139030(object, 0);
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_813C758;
    object->script.handlers.field_4 = sub_813C758;
    object->script.behavior(fieldManager, object);
}

BEHAVIOR(sub_813C8D4) {
    u8 brother;
    s8* data;
    FieldObject* target;

    object->script.handlers.field_0(fieldManager, object, &object->script.handlers);
    if (object->script.field_17C == 0) {
        if (sub_80FBD44(fieldManager, &brother)) {
            s16 bounds[8];

            data = (s8*)object->script.field_158[0];
            target = *(fieldManager->objects + brother);
            LOAD_BOX(bounds, data, 24);
            if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
                object->script.behavior = sub_813D7F8;
                object->script.field_144 = sub_813C988;
            }
        }
    } else {
        object->script.field_17C--;
    }
}

BEHAVIOR(sub_813C988) {
    FieldObjectEvent* script = &object->script;
    u8 brother;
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

        data = (s8*)script->field_158[0] + 48;
        object->field_214_0 = 3;
        bounds[0] = *data++ * 16;
        bounds[2] = *data++ * 16;
        bounds[4] = *data++ * 16;
        bounds[1] = *data++ * 16;
        bounds[3] = *data++ * 16;
        bounds[5] = *data * 16;
        if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
            script->behavior = sub_813D778;
            script->field_144 = sub_813D850;
            script->handlers.field_0 = sub_81392F4;
            script->handlers.field_4 = sub_81392F4;
        } else {
            script->behavior = sub_813D850;
        }
    }
}

BEHAVIOR(sub_813CAEC) {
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
            LOAD_AREA(bounds, area, 4);
            if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
                data = (s8*)object->script.field_158[0];
                LOAD_BOX(bounds, data, 24);
                if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
                    object->script.behavior = sub_813D7F8;
                    object->script.field_144 = sub_813CBEC;
                }
            }
        }
    } else {
        object->script.field_17C--;
    }
}

// Possible fake match: the do/while (0) changes the register allocation.
BEHAVIOR(sub_813CBEC) {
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
        do {
            target = *(fieldManager->objects + brother);
            LOAD_AREA(bounds, area, 4);
            object->field_214_0 = 3;
        } while (0);
        if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            data = (s8*)script->field_158[0];
            LOAD_BOX(bounds, data, 48);
            if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
                script->behavior = sub_813D778;
                script->field_144 = sub_813D6FC;
                script->handlers.field_0 = sub_81392F4;
                script->handlers.field_4 = sub_81392F4;
                return;
            }
        }
        script->behavior = sub_813D6FC;
    }
}

BEHAVIOR(sub_813CDB8) {
    FieldObjectBehaviorHandlers* handlers = &object->script.handlers;
    u8 brother;
    s8* data;
    FieldObject* target;

    handlers->field_0(fieldManager, object, handlers);
    if (object->script.field_17C == 0) {
        if (sub_80FBD44(fieldManager, &brother)) {
            s16 bounds[8];

            target = *(fieldManager->objects + brother);
            data = (s8*)object->script.field_158[0];
            LOAD_BOX(bounds, data, 24);
            if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
                object->script.field_17E_0 = 0;
                object->script.field_17E_1 = 1;
                object->script.behavior = sub_813939C;
                object->script.field_144 = sub_813D048;
                handlers->field_0 = sub_813CE8C;
            }
        }
    } else {
        object->script.field_17C--;
    }
}

HANDLER(sub_813CE8C) {
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    FieldObjectEvent* script = &child->script;
    FieldObjectEventA8* work = &script->field_A8;
    u16 index = sub_81368C4(4);
    s32 x;
    s32 y;
    s32 z;

    object->field_20C_10 = 0;
    child->sub_8047154(8, object->direction >> 1);
    child->sub_804790C(work->parameters.field_8[index]);
    child->sub_804794C(work->parameters.field_0[index]);
    child->sub_804776C(1);
    child->setSpriteActive(1);
    child->field_214_0 = 1;
    child->field_210_3 = 0;
    child->field_20C_11 = 0;
    child->field_20C_13 = 0;
    child->field_20C_14 = 0;
    x = object->x;
    y = object->y;
    z = object->z + object->height + 0x600;
    switch (object->direction) {
        case 0:
            y -= 0x100;
            break;
        case 2:
            x += 0x800;
            y += 0x100;
            break;
        case 4:
            y += 0x100;
            break;
        default:
            x -= 0x800;
            y += 0x100;
            break;
    }
    child->sub_8047F60(x, y, z, 1, 0);
    object->sub_8047154((object->direction >> 1) + 4, 0);
    object->field_214_0 = 1;
    script->field_17A = work->parameters.field_28[index];
    if (script->field_17A) {
        handlers->field_0 = sub_813915C;
        ((FieldMonster*)object)->field_344->script.handlers.field_C = sub_813D0F0;
    } else {
        script->behavior = script->field_144;
        script->behavior(fieldManager, object);
    }
}

BEHAVIOR(sub_813D048) {
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;

    sub_8138F64(fieldManager, 0xFF);
    if (sub_813A068(fieldManager, child, child->x, child->y, child->z + child->height, 1, NULL)) {
        child->setSpriteActive(0);
        child->sub_804776C(0);
        object->field_214_0 = 3;
        object->sub_8047154(object->direction >> 1, 0);
        object->script.behavior = sub_813D64C;
    } else {
        sub_813D0F0(fieldManager, object, &object->script.handlers);
        object->script.behavior = sub_813939C;
        object->script.field_144 = sub_813D64C;
    }
}

// Possible fake match: distance is reused for the y coordinate.
HANDLER(sub_813D0F0) {
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    FieldObject* target = sub_8138F64(fieldManager, 0xFF);
    s32 length = SQRT((target->x - child->x) / 4 * (target->x - child->x) / 4
                      + (target->y - child->y) / 4 * (target->y - child->y) / 4);
    s32 distance = child->script.field_A8.values_81370C4.field_30[sub_81368C4(2)];
    s32 x = ((target->x - child->x) << 6) / length * distance + child->x;

    distance = ((target->y - child->y) << 6) / length * distance + child->y;
    sub_8137BB0(child, 0, x, distance);
    sub_8138364(child);
    child->field_20C_11 = 1;
    child->field_20C_15 = 1;
    object->script.field_17E_0 = 0;
    object->script.field_17E_1 = 1;
    handlers->field_0 = sub_813D204;
}

HANDLER(sub_813D204) {
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;

    if (child->field_24_11) {
        child->field_2D8 += child->gravity;
        child->field_2D8 *= -1;
        child->field_20C_11 = 0;
    }
    if (sub_8138C8C(fieldManager, child) == 1) {
        sub_8138364(child);
    } else {
        handlers->field_0 = sub_813D5B8;
        child->field_20C_18 = 0;
    }
}

BEHAVIOR(sub_813D284) {
    FieldObjectBehaviorHandlers* handlers = &object->script.handlers;
    u8 brother;
    s16* area;
    s8* data;
    FieldObject* target;

    handlers->field_0(fieldManager, object, handlers);
    if (object->script.field_17C == 0) {
        if (sub_80FBD44(fieldManager, &brother)) {
            s16 bounds[8];

            target = *(fieldManager->objects + brother);
            area = (s16*)object->script.field_158[1];
            LOAD_AREA(bounds, area, 4);
            if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
                data = (s8*)object->script.field_158[0];
                LOAD_BOX(bounds, data, 24);
                if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
                    object->script.field_17E_0 = 0;
                    object->script.field_17E_1 = 1;
                    object->script.behavior = sub_813939C;
                    object->script.field_144 = sub_813D3A0;
                    handlers->field_0 = sub_813CE8C;
                }
            }
        }
    } else {
        object->script.field_17C--;
    }
}

BEHAVIOR(sub_813D3A0) {
    FieldObjectEvent* script = &object->script;
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;
    u8 brother;
    s16* area;
    s8* data;
    FieldObject* target;

    sub_8138F64(fieldManager, 0xFF);
    if (!sub_813A068(fieldManager, child, child->x, child->y, child->z + child->height, 1, NULL)
        && sub_80FBD44(fieldManager, &brother)) {
        s16 bounds[8];

        target = *(fieldManager->objects + brother);
        area = (s16*)object->script.field_158[1];
        LOAD_AREA(bounds, area, 4);
        if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            data = (s8*)object->script.field_158[0];
            LOAD_BOX(bounds, data, 24);
            if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
                sub_813D0F0(fieldManager, object, &object->script.handlers);
                object->script.behavior = sub_813939C;
                object->script.field_144 = sub_813D514;
                return;
            }
        }
    }
    child->setSpriteActive(0);
    child->sub_804776C(0);
    object->field_214_0 = 3;
    object->sub_8047154(object->direction >> 1, 0);
    script->behavior = sub_813D514;
}

BEHAVIOR(sub_813D514) {
    sub_8138944(object, 0);
    sub_8139030(object, 0);
    sub_8138FD4(object, 11);
    sub_8138944(((FieldMonster*)object)->field_344, 15);
    object->script.behavior = sub_813D284;
    object->script.handlers.field_0 = sub_8139420;
    object->script.handlers.field_4 = sub_8139420;
    object->script.behavior(fieldManager, object);
}

BEHAVIOR(sub_813D570) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    ((FieldMonster*)object)->field_344->field_20C_10 = 0;
    object->field_2B6_6 = 1;
    sub_813D514(fieldManager, object);
}

HANDLER(sub_813D5B8) {
    FieldObjectSubclass4* child = ((FieldMonster*)object)->field_344;

    if (child->sprite->frame == object->direction >> 1) {
        object->field_20C_10 = 1;
        child->setSpriteActive(0);
        child->sub_804776C(0);
        child->field_20C_15 = 0;
        object->field_214_0 = 3;
        object->sub_8047154(object->direction >> 1, 0);
        object->script.field_17E_0 = 1;
        object->script.field_17E_1 = 0;
    }
}

BEHAVIOR(sub_813D64C) {
    sub_8138944(object, 0);
    sub_8139030(object, 0);
    sub_8138FD4(object, 11);
    sub_8138944(((FieldMonster*)object)->field_344, 15);
    object->script.behavior = sub_813CDB8;
    object->script.handlers.field_0 = sub_8139420;
    object->script.handlers.field_4 = sub_8139420;
    object->script.behavior(fieldManager, object);
}

BEHAVIOR(sub_813D6A8) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    ((FieldMonster*)object)->field_344->field_20C_10 = 0;
    ((FieldMonster*)object)->field_344->field_20C_11 = 1;
    object->field_2B6_6 = 1;
    sub_813D64C(fieldManager, object);
}

BEHAVIOR(sub_813D6FC) {
    sub_8138944(object, 0);
    sub_8139030(object, 0);
    sub_8138FD4(object, 11);
    object->script.behavior = sub_813CAEC;
    object->script.handlers.field_0 = sub_8139420;
    object->script.handlers.field_4 = sub_8139420;
    object->script.behavior(fieldManager, object);
}

BEHAVIOR(sub_813D74C) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    object->field_2B6_6 = 1;
    sub_813D6FC(fieldManager, object);
}

BEHAVIOR(sub_813D778) {
    FieldObjectBehaviorHandlers* handlers = &object->script.handlers;

    handlers->field_0(fieldManager, object, handlers);
    if (object->script.field_17E_0) {
        if (sub_81368C4(100) < ((s16*)object->script.field_158[0])[27]) {
            sub_8139070(object, 28);
            handlers->field_0 = sub_8136C3C;
            object->script.handlers.field_4 = sub_8136C3C;
            object->script.behavior = sub_813D8CC;
        } else {
            object->script.behavior = object->script.field_144;
        }
    }
}

BEHAVIOR(sub_813D7F8) {
    sub_8138944(object, 15);
    object->script.behavior = object->script.field_144;
    object->script.handlers.field_0 = sub_8136D00;
    object->script.handlers.field_4 = sub_8136D00;
    object->field_214_0 = 1;
    object->script.behavior(fieldManager, object);
}

BEHAVIOR(sub_813D850) {
    sub_8138944(object, 0);
    sub_8139030(object, 0);
    sub_8138FD4(object, 11);
    object->script.behavior = sub_813C8D4;
    object->script.handlers.field_0 = sub_8139420;
    object->script.handlers.field_4 = sub_8139420;
    object->script.behavior(fieldManager, object);
}

BEHAVIOR(sub_813D8A0) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    object->field_2B6_6 = 1;
    sub_813D850(fieldManager, object);
}

BEHAVIOR(sub_813D8CC) {
    FieldObjectBehaviorHandlers* handlers = &object->script.handlers;

    handlers->field_0(fieldManager, object, handlers);
    if (object->script.field_17E_0) {
        sub_8138944(object, 32);
        handlers->field_0 = sub_8136EFC;
        object->script.handlers.field_4 = sub_8136EFC;
        object->script.behavior = sub_813939C;
    }
}

//! \bug The bounds are not converted to pixels.
HANDLER(sub_813D91C) {
    s16 bounds[8];
    u8 brother;
    FieldObject* target;

    if (sub_80FBD44(fieldManager, &brother)) {
        target = *(fieldManager->objects + brother);
        CpuFill16(0, bounds, sizeof(bounds));
        bounds[0] = object->x - 0x2000;
        bounds[3] = object->y - 0x2000;
        bounds[1] = object->x + 0x2000;
        bounds[2] = object->y + 0x2000;
        if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            goto found;
        }
    }
    handlers->field_0 = sub_8139420;
    return;
found:
    handlers->field_0 = sub_813DF58;
    object->field_239 = 127;
    object->script.field_17C = 120;
    object->script.field_17E_0 = 0;
    object->script.field_17E_1 = 1;
}

HANDLER(sub_813D9D4) {
    s16* data = (s16*)object->script.field_158[1];
    u8 brother;
    FieldObject* target;

    if (sub_80FBD44(fieldManager, &brother)) {
        s16 bounds[8];

        target = *(fieldManager->objects + brother);
        bounds[0] = *data++ * 16 + 8;
        bounds[3] = *data++ * 16 + 8;
        bounds[1] = *data * 16 + 8;
        bounds[2] = data[1] * 16 + 8;
        if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            handlers->field_0 = sub_813DA64;
            object->script.field_17E_0 = 0;
            object->script.field_17E_1 = 1;
        }
    }
}

HANDLER(sub_813DA64) {
    FieldObjectEvent* script = &object->script;
    u16 flags;
    int floor;
    int ceiling;
    int top;
    s32 x;
    s32 y;

    sub_813774C(object, sub_8138F64(fieldManager, 0xFF));
    flags = 0;
    x = ((object->script.field_160 << 8) - object->x) / 4;
    y = ((object->script.field_162 << 8) - object->y) / 4;
    object->script.field_174 = SQRT(x * x + y * y) << 2;
    object->script.field_17A = object->script.field_A8.parameters.field_28[object->script.field_178];
    object->x = object->script.field_160 << 8;
    object->y = object->script.field_162 << 8;
    object->z = -1;
    object->height = 0;
    sub_803FBA4(fieldManager->field_304, object->x, object->y, &floor, &ceiling, &top, false, true);
    object->z = floor;
    if (!sub_813A068(fieldManager, object, object->x, object->y, object->z + object->height, 1, &flags)
        && !(u8)object->method13() && !(flags & 1)
        && !sub_8138E28(fieldManager, object, object->x, object->y, object->z + object->height)) {
        object->sub_8047154(12, 0);
        object->field_214_0 = 1;
        object->sprite->animationEndAction = ANIMATION_END_STOP;
        object->setSpriteActive(1);
        object->FieldObject::method15(1);
        object->field_214_24 = 1;
        object->field_20C_18 = 1;
        handlers->field_0 = sub_813DC54;
    } else if (script->field_17A) {
        handlers->field_0 = sub_813B1E8;
    } else {
        handlers->field_0 = handlers->field_4;
        script->field_17E_0 = 1;
        script->field_17E_1 = 0;
    }
}

HANDLER(sub_813DC54) {
    Sprite* sprite = object->sprite;
    FieldObjectEvent* script;
    FieldObject* target;

    if (sprite->animationComplete) {
        script = &object->script;
        target = sub_8138F64(fieldManager, 0xFF);
        object->direction = DIRECTION(target->x - object->x, target->y - object->y, -1);
        object->sub_8047154(object->direction >> 1, 0);
        object->blocksBrothers = 1;
        object->collidesWithBrothers = 1;
        object->field_20C_7 = 1;
        object->field_210_4 = 1;
        sprite->animationEndAction = ANIMATION_END_STOP;
        sprite->animationComplete = 0;
        script->field_17C = 0;
        handlers->field_0 = sub_813DD30;
        handlers->field_0(fieldManager, object, handlers);
    }
}

HANDLER(sub_813DD30) {
    Sprite* sprite = object->sprite;

    if (object->script.field_17C == 0) {
        if (sprite->animationComplete) {
            object->sub_8047154((object->direction >> 1) + 4, 0);
            object->script.field_17C =
                object->script.field_A8.values_80EE26C.field_36[sub_81368C4(4)];
            sprite->animationComplete = 0;
            if (object->script.field_17C) {
                sprite->animationEndAction = ANIMATION_END_LOOP;
                return;
            }
        } else {
            if (sprite->animationTicks >= 0x80) {
                object->field_274 = 20;
            } else if (sprite->animationTicks >= 0x40) {
                object->field_274 = 12;
            }
            return;
        }
    } else if (--object->script.field_17C != 0) {
        return;
    }
    object->sub_8047154((object->direction >> 1) + 8, 0);
    sprite->animationEndAction = ANIMATION_END_STOP;
    sprite->animationComplete = 0;
    handlers->field_0 = sub_813DE14;
    handlers->field_0(fieldManager, object, handlers);
}

HANDLER(sub_813DE14) {
    Sprite* sprite = object->sprite;

    if (sprite->animationComplete) {
        sprite->animationEndAction = ANIMATION_END_STOP;
        object->field_20C_18 = 0;
        object->setSpriteActive(0);
        if (object->script.field_17A) {
            handlers->field_0 = sub_813B1E8;
        } else {
            handlers->field_0 = handlers->field_4;
            object->script.flags &= ~0x400;
            object->script.field_17E_0 = 1;
            object->script.field_17E_1 = 0;
        }
    } else if (sprite->animationTicks >= 0x80) {
        object->blocksBrothers = 0;
        object->collidesWithBrothers = 0;
        object->field_20C_7 = 0;
        object->field_210_4 = 0;
        object->field_274 = 4;
    } else if (sprite->animationTicks >= 0x40) {
        object->field_274 = 12;
    }
}

BEHAVIOR(sub_813DEE4) {
    ((FieldMonster*)object)->field_33E_4 = 0;
    object->field_20C_10 = 0;
    object->field_210_5 = 1;
    object->blocksBrothers = 0;
    object->collidesWithBrothers = 0;
    object->field_20C_7 = 0;
    object->field_274 = 4;
    object->setSpriteActive(0);
    sub_813DFA4(fieldManager, object);
}

HANDLER(sub_813DF58) {
    if (--object->script.field_17C == 0) {
        object->field_239 = 127;
        handlers->field_0 = sub_813DFF0;
    }
}

BEHAVIOR(sub_813DF88) {
    object->field_2B6_6 = 1;
    sub_813DFF8(fieldManager, object);
}

BEHAVIOR(sub_813DFA4) {
    sub_8138944(object, 0);
    sub_8138C20(object, 9);
    object->script.behavior = sub_813B380;
    object->script.handlers.field_0 = sub_813D9D4;
    object->script.handlers.field_4 = sub_813D9D4;
    object->script.handlers.field_C = sub_813D9D4;
    object->script.behavior(fieldManager, object);
}

HANDLER(sub_813DFF0) {
    object->y -= 0x40;
}

BEHAVIOR(sub_813DFF8) {
    void (*behavior)(FieldManager*, FieldObject*);

    sub_8138944(object, 0);
    sub_8138FA4(object, 11);
    sub_8139030(object, 0);
    object->script.behavior = behavior = sub_81398C4;
    object->script.handlers.field_0 = sub_8139420;
    object->script.handlers.field_4 = sub_8139420;
    object->field_214_0 = 4;
    behavior(fieldManager, object);
}

HANDLER(sub_813E05C) {
    s16* work = object->script.field_A8.work;
    u16 speed;
    u16 distance;
    u8 index;
    u8 brother;

    object->sprite->speed = work[sub_81368C4(4) + 4];
    object->field_214_0 = 4;
    object->sprite->animationEndAction = ANIMATION_END_LOOP;
    speed = work[sub_81368C4(4)];
    distance = work[sub_81368C4(2) + 24];
    if (sub_80FBD44(fieldManager, &brother)) {
        index = brother;
    } else {
        index = fieldManager->field_208_1;
    }
    sub_813AA5C(fieldManager, object, *(fieldManager->objects + index), distance, speed,
                ((s8*)work)[0x40], ((s8*)work)[0x41], 0x22, 0);
    handlers->field_0 = sub_813E140;
}

HANDLER(sub_813E140) {
    FieldObjectEvent* script = &object->script;
    s16* work = object->script.field_A8.work;
    u16* data = (u16*)object->script.field_158[0];
    s16 bounds[8];
    FieldObject* target;

    if (object->script.field_17C == 0) {
        if (sub_8142D10(fieldManager, object, &target)) {
            if (((u16*)object->script.field_158[1])[4] == 0
                || (sub_8139BB0(bounds, object, 0x12, 10), sub_80FBDE0(bounds, target, 0x7FFF, 0))) {
                handlers->field_0 = sub_813E20C;
                return;
            }
        }
        script->field_17C = data[13];
    } else {
        object->script.field_17C--;
    }
    if (!sub_813B4C4(object)) {
        script->field_17A = work[sub_81368C4(4) + 20];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_813E05C;
    }
}

HANDLER(sub_813E20C) {
    u8* data = (u8*)object->script.field_158[0];

    object->script.field_178 = sub_81368C4(4);
    object->sprite->speed = data[object->script.field_178 + 0x22];
    object->field_214_0 = 1;
    object->sprite->animationEndAction = ANIMATION_END_STOP;
    sprite_set_animation(object->sprite, 3, 0);
    sprite_update(object->sprite);
    object->sprite->animationEndAction = ANIMATION_END_STOP;
    handlers->field_0 = sub_8142E28;
}

HANDLER(sub_813E2A4) {
    u8* data = (u8*)object->script.field_158[0];

    object->sprite->speed = data[object->script.field_178 + 0x22];
    object->field_214_0 = 1;
    object->sprite->animationEndAction = ANIMATION_END_LOOP;
    sprite_set_animation(object->sprite, 4, 0);
    sprite_update(object->sprite);
    object->script.field_17A = (s8)data[object->script.field_178 + 0x26];
    handlers->field_0 = sub_813B1E8;
    handlers->field_C = sub_8142DB0;
}

HANDLER(sub_813E338) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];

    s32 speed;

    object->angle =
        ANGLE(object->script.field_184 - object->x, object->script.field_188 - object->y);
    object->sprite->speed = data[script->field_178 + 0x36];
    object->field_214_0 = 4;
    object->sprite->animationEndAction = ANIMATION_END_LOOP;
    object->sub_8047154(
        DIVIDE(DIRECTION(script->field_184 - object->x, script->field_188 - object->y, -1), 2), 0);
    speed = ((u16*)(data + 0x3A))[script->field_178];
    sub_813A284(object, script->field_184, script->field_188, speed, 0);
    handlers->field_0 = sub_8142D6C;
}

BEHAVIOR(sub_813E468) {
    u8* data = (u8*)object->script.field_158[0];
    u16* area = (u16*)object->script.field_158[1];

    ((FieldMonster*)object)->field_33E_4 = 1;
    sub_8139AA0((FieldMonster*)object);
    object->field_2EC = object->z + object->height;
    object->field_2F4 = 0;
    object->field_2F8 = data[0x23];
    object->script.field_17C = 0;
    if (area[5] == 1) {
        object->script.behavior = sub_813B380;
        object->script.handlers.field_0 = sub_8142B88;
    } else {
        object->script.behavior = sub_813E504;
        object->script.handlers.field_0 = sub_813E618;
    }
}

BEHAVIOR(sub_813E504) {
    u8* data = (u8*)object->script.field_158[0];
    FieldObjectBehaviorHandlers* handlers = &object->script.handlers;
    u8 amplitude;
    u16 base;
    s32 height;
    u16 speed;

    handlers->field_0(fieldManager, object, handlers);
    if (handlers->field_0 != sub_813F6CC && handlers->field_0 != sub_8142C88
        && handlers->field_0 != sub_813E7CC && handlers->field_0 != sub_8142CF0
        && handlers->field_0 != sub_813E974 && handlers->field_0 != sub_813EBA8
        && handlers->field_0 != sub_813F790 && handlers->field_0 != sub_8142C18) {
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

HANDLER(sub_813E618) {
    s16* work = object->script.field_A8.work;
    FieldObject* target;
    u8 index;
    u8 brother;
    u16 speed;
    u16 distance;

    object->sprite->speed = work[sub_81368C4(4) + 4];
    object->field_214_0 = 4;
    object->sprite->animationEndAction = ANIMATION_END_LOOP;
    object->field_214_0 = 4;
    object->sub_8047154(byte_83A05EC[object->field_214_18 * 16 + object->direction + 8], 0);
    if (sub_80FBD44(fieldManager, &brother)) {
        index = brother;
    } else {
        index = fieldManager->field_208_1;
    }
    target = *(fieldManager->objects + index);
    speed = work[sub_81368C4(4)];
    distance = work[sub_81368C4(2) + 24];
    sub_813AA5C(fieldManager, object, target, distance, speed, ((s8*)work)[0x40],
                ((s8*)work)[0x41], 0x22, 0);
    handlers->field_0 = sub_813E738;
}

HANDLER(sub_813E738) {
    FieldObjectEvent* script = &object->script;
    s16* work = object->script.field_A8.work;
    u16* data = (u16*)object->script.field_158[0];

    if (object->script.field_17C == 0) {
        if (sub_813F954(fieldManager, object)) {
            handlers->field_0 = sub_813E7CC;
            return;
        }
        object->script.field_17C = data[13];
    } else {
        object->script.field_17C--;
    }
    if (!sub_813B564(object)) {
        script->field_17A = work[sub_81368C4(4) + 20];
        handlers->field_0 = sub_813B1E8;
        handlers->field_C = sub_813E618;
    }
}

HANDLER(sub_813E7CC) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    u8 index;
    u8 brother;
    FieldObject* target;
    s32 z;
    s32 targetZ;
    s32 x;
    s32 y;
    s32 absoluteX;
    s32 absoluteY;

    if (sub_80FBD44(fieldManager, &brother)) {
        index = brother;
    } else {
        index = fieldManager->field_208_1;
    }
    target = *(fieldManager->objects + index);
    script->field_178 = sub_81368C4(4);
    z = ((u8*)script->field_158[0])[script->field_178 + 0x34];
    targetZ = target->z + target->height;
    if (object->z + object->height > targetZ) {
        z = z << 12;
    } else {
        z = targetZ + (z << 12) - (object->z + object->height);
    }
    sub_813A44C(object, 0, 0, z, ((u16*)script->field_158[0])[script->field_178 + 22], 1);
    x = target->x - object->x;
    absoluteX = x < 0 ? -x : x;
    y = target->y - object->y;
    absoluteY = y < 0 ? -y : y;
    if (absoluteX > absoluteY) {
        if (x >= 0) {
            object->direction = 2;
        } else {
            object->direction = 6;
        }
    } else {
        if (y >= 0) {
            object->direction = 4;
        } else {
            object->direction = 0;
        }
    }
    object->field_214_0 = 1;
    object->sub_8047154(byte_83A05EC[object->field_214_18 * 16 + object->direction + 8], 0);
    object->sprite->speed = data[script->field_178 + 0x28];
    script->field_184 = object->x;
    script->field_188 = object->y;
    script->field_18C = object->z;
    script->field_190 = object->height;
    handlers->field_0 = sub_8142CF0;
}
