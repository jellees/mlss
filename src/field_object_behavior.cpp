#include "global.h"
#include "common.h"
#include "event/event.h"
#include "sprite.h"
#include "field/field.h"
#include "field/field_object.h"
#include "field/field_monster.h"
#include "field/field_player_character.h"
#include "field_object_behavior.h"
#include "random.h"
#include "text08199424.h"

void sub_81368AC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEvent* script = &object->script;
    FieldObjectEventA8* work = &script->field_A8;
    u16 index;

    object->sprite->speed = object->field_239 = work->parameters.field_8[index = sub_81368C4(4)];
    object->field_23E = work->parameters.field_0[index];
    script->field_178 = index;
    work->values_80EE1A4.field_30_3 ^= 1;
    if ((!work->values_80EE1A4.field_30_2 && !work->values_80EE1A4.field_30_3)
        || (work->values_80EE1A4.field_30_2 && sub_81368C4(10000) < 5000)) {
        if (++work->points.field_93 == work->values_80EE1A4.field_31) {
            switch (work->values_80EE1A4.field_30_0) {
                case 0:
                    work->points.field_93 = 0;
                    break;
                case 1:
                    work->values_80EE1A4.field_30_3 = 1;
                    work->points.field_93 -= 2;
                    break;
                case 2:
                    work->points.field_93 = work->values_80EE1A4.field_31 - 1;
                    break;
            }
        }
    } else if (--work->points.field_93 < 0) {
        switch (work->values_80EE1A4.field_30_0) {
            case 0:
                work->points.field_93 = work->values_80EE1A4.field_31 - 1;
                break;
            case 1:
                work->values_80EE1A4.field_30_3 = 0;
                work->points.field_93 += 2;
                break;
            case 2:
                work->points.field_93 = 0;
                work->values_80EE1A4.field_30_2 = 0;
                break;
        }
    }
    work->points.field_92 = work->points.field_93;
    script->field_160 = work->points.x[work->points.field_92];
    script->field_162 = work->points.y[work->points.field_92];
    script->field_164 = (object->z + object->height) / 256;
    sub_8137A4C(object, 0, script->field_160 << 8, script->field_162 << 8);
    sub_81382A8(object);
    handlers->functions[0] = sub_8139758;
}

void sub_8136A84(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    u8 flag = 0;

    if (sub_8138C8C(fieldManager, object) == 1) {
        sub_81381D4(object);
    } else {
        flag = object->script.field_166 == 0;
    }
    if (object->field_2B5_3) {
        sub_81385A8(object);
    } else {
        flag |= object->script.field_166;
    }
    if (flag) {
        object->script.field_17A = object->script.field_A8.parameters.field_28[sub_81368C4(4)];
        if (object->script.field_17A) {
            object->sub_8047364(object->script.field_A8.values_80EE1A4.field_37_0);
            handlers->functions[0] = sub_813B1E8;
        } else {
            handlers->functions[0] = handlers->functions[1];
        }
    }
}

void sub_8136B30(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEvent* script = &object->script;
    u8 brother;
    FieldObject* target;

    if (!sub_80FBD44(fieldManager, &brother)) {
        brother = fieldManager->leadingBrother;
    }
    target = *(fieldManager->objects + brother);
    switch (byte_83A05EC[object->field_214_18 * 16 + object->direction + 8]) {
        case 0:
        case 2:
            if (object->x > target->x) {
                sub_81378CC(object, 1, 0x80000000, 0);
            } else if (object->x < target->x) {
                sub_81378CC(object, 1, 0xFFFFF, 0);
            } else {
                script->field_17E_1 = 0;
                script->field_17E_0 = 1;
                handlers->functions[0] = handlers->functions[1];
                return;
            }
            break;
        case 1:
        default:
            if (object->y > target->y) {
                sub_81378CC(object, 1, 0, 0x80000000);
            } else if (object->y < target->y) {
                sub_81378CC(object, 1, 0, 0xFFFFF);
            } else {
                script->field_17E_1 = 0;
                script->field_17E_0 = 1;
                handlers->functions[0] = handlers->functions[1];
                return;
            }
            break;
    }
    sub_81381D4(object);
    handlers->functions[0] = sub_8136D80;
    script->field_17E_1 = 1;
    script->field_17E_0 = 0;
}

void sub_8136C3C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    Sprite* sprite = object->sprite;
    u8 hFlip = sprite->hFlip;

    object->sub_8047364(1);
    object->sub_8047258(0);
    object->sub_8047154(sprite->animation + 4, 0);
    sprite->hFlip = hFlip;
    object->script.field_17A = object->script.field_A8.parameters.field_28[sub_81368C4(4)];
    if (object->script.field_17A) {
        handlers->functions[0] = sub_813B1A4;
        object->script.handlers.functions[3] = sub_81392CC;
        object->script.field_17E_1 = 1;
        object->script.field_17E_0 = 0;
    } else {
        object->script.field_17E_1 = 0;
        object->script.field_17E_0 = 1;
        object->script.flags &= ~0x400;
    }
}

void sub_8136D00(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    sub_81390AC(object);
    object->script.field_17A = object->script.field_A8.parameters.field_28[sub_81368C4(4)];
    object->script.field_17E_1 = 1;
    object->script.field_17E_0 = 0;
    if (object->script.field_17A) {
        handlers->functions[0] = sub_813B1E8;
        object->script.handlers.functions[3] = handlers->functions[1];
    } else {
        object->script.field_17E_1 = 0;
        object->script.field_17E_0 = 1;
        object->script.flags &= ~0x400;
    }
}

void sub_8136D80(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    u8 brother;
    FieldObject* target;
    int step;

    if (sub_8138C8C(fieldManager, object) == 1) {
        sub_81381D4(object);
        if (!sub_80FBD44(fieldManager, &brother)) {
            brother = fieldManager->leadingBrother;
        }
        target = *(fieldManager->objects + brother);
        switch (byte_83A05EC[object->field_214_18 * 16 + object->direction + 8]) {
            case 0:
            case 2:
                if (object->field_2D8 >= 0) {
                    if (object->x < target->x) {
                        break;
                    }
                    step = object->field_2D8;
                } else {
                    if (object->x >= target->x) {
                        break;
                    }
                    step = -object->field_2D8;
                }
                if (object->previousX - step < target->x && object->previousX + step > target->x) {
                    object->field_2CC = target->x;
                } else {
                    object->field_2CC = object->previousX - object->field_2D8;
                }
                object->x = object->field_2CC;
                object->field_2D0 = object->y;
                break;
            case 1:
            default:
                if (object->field_2DA >= 0) {
                    if (object->y < target->y) {
                        break;
                    }
                    step = object->field_2DA;
                } else {
                    if (object->y >= target->y) {
                        break;
                    }
                    step = -object->field_2DA;
                }
                if (object->previousY - step < target->y && object->previousY + step > target->y) {
                    object->field_2D0 = target->y;
                } else {
                    object->field_2D0 = object->previousY - object->field_2DA;
                }
                object->field_2CC = object->x;
                object->y = object->field_2D0;
                break;
        }
    } else {
        object->script.field_17E_0 = 1;
        object->script.field_17E_1 = 0;
        handlers->functions[0] = handlers->functions[1];
    }
}

void sub_8136EFC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEventA8* work = &object->script.field_A8;
    u16 index;

    object->script.field_160 = object->script.field_16C;
    object->script.field_162 = object->script.field_16E;
    object->sprite->speed = object->field_239 = work->parameters.field_8[index = sub_81368C4(4)];
    object->field_23E = work->parameters.field_0[index];
    sub_8137A4C(object, 0, object->script.field_160 << 8, object->script.field_162 << 8);
    sub_81382A8(object);
    object->script.field_17E_0 = 0;
    object->script.field_17E_1 = 1;
    handlers->functions[0] = sub_8139364;
}

void sub_8136FB4(FieldManager* fieldManager, FieldObject* object) {
    FieldObjectEvent* script = &object->script;
    FieldMonster* monster1;
    FieldMonster* monster2;

    if (object->sprite->animationComplete) {
        object->sub_80473DC();
        object->script.behavior = sub_8139260;
        monster1 = (FieldMonster*)*(fieldManager->objects + object->objectIndex + 1);
        if (!monster1->field_20C_0 && !monster1->field_33C_1) {
            monster1->setSpriteActive(1);
            monster1->sub_804776C(1);
            monster1->sub_8047F60(object->x, object->y + 0x100, object->z + object->height + 0x1000, 1,
                                  0);
        } else {
            monster2 = (FieldMonster*)*(fieldManager->objects + object->objectIndex + 2);
            if (!monster2->field_20C_0 && !monster2->field_33C_1) {
                monster2->setSpriteActive(1);
                monster2->sub_804776C(1);
                monster2->sub_8047F60(object->x, object->y + 0x100, object->z + object->height + 0x1000,
                                      1, 0);
            }
        }
        script->field_17A = 120;
    }
}

void sub_81370C4(FieldObject* object, u16 direction) {
    FieldObjectEvent* script = &object->script;
    FieldObjectEventA8* work = &script->field_A8;
    s32 x = object->x / 256;
    s32 y = object->y / 256;
    s16 distance = work->values_81370C4.field_30[sub_81368C4(2)];

    if (direction > 3) {
        s32 directions[4];
        s16 margin = (work->values_81370C4.field_36 & 1) * distance;

        direction = 0;
        if (y - margin > work->values_81370C4.field_38) {
            directions[direction++] = 0;
        }
        if (y + margin < work->values_81370C4.field_3A) {
            directions[direction++] = 1;
        }
        if (x - margin > work->values_81370C4.field_3C) {
            directions[direction++] = 2;
        }
        if (x + margin < work->values_81370C4.field_3E) {
            directions[direction++] = 3;
        }
        if (direction == 0) {
            return;
        }
        direction = directions[sub_81368C4(direction)];
    }
    x *= direction >> 1;
    if (direction >> 1) {
        y = 0;
    }
    switch (direction) {
        case 0:
            if (y - distance < work->values_81370C4.field_38) {
                y = work->values_81370C4.field_38 - y;
            } else {
                y = -distance;
            }
            break;
        case 1:
            if (y + distance > work->values_81370C4.field_3A) {
                y = work->values_81370C4.field_3A - y;
            } else {
                y = distance;
            }
            break;
        case 2:
            if (x - distance < work->values_81370C4.field_3C) {
                x = work->values_81370C4.field_3C - x;
            } else {
                x = -distance;
            }
            break;
        case 3:
            if (x + distance > work->values_81370C4.field_3E) {
                x = work->values_81370C4.field_3E - x;
            } else {
                x = distance;
            }
            break;
    }
    object->sprite->speed = object->field_239 = work->parameters.field_8[direction = sub_81368C4(4)];
    object->field_23E = work->parameters.field_0[direction];
    script->field_178 = direction;
    script->field_160 = x;
    script->field_162 = y;
    script->field_164 = 0;
}

void sub_813729C(FieldObject* object) {
    FieldObjectEventA8* work = &object->script.field_A8;
    u16 index;

    object->sprite->speed = object->field_239 = work->parameters.field_8[index = sub_81368C4(4)];
    object->field_23E = work->parameters.field_0[index];
    object->script.field_178 = index;
    work->points.field_93 = work->points.field_92;
    object->script.field_160 = work->points.x[work->points.field_92];
    object->script.field_162 = work->points.y[work->points.field_92];
    object->script.field_164 = (object->z + object->height) / 256;
    object->script.field_17E_0 = 0;
    if ((!work->values_80EE1A4.field_30_2 && !work->values_80EE1A4.field_30_3)
        || (work->values_80EE1A4.field_30_2 && sub_81368C4(10000) < 5000)) {
        if (++work->points.field_92 == work->values_80EE1A4.field_31) {
            switch (work->values_80EE1A4.field_30_0) {
                case 0:
                    work->points.field_92 = 0;
                    break;
                case 1:
                    work->values_80EE1A4.field_30_3 = 1;
                    work->points.field_92 -= 2;
                    break;
                case 2:
                    work->points.field_92 = work->values_80EE1A4.field_31 - 1;
                    object->script.field_17E_0 = 1;
                    break;
            }
        }
    } else if (--work->points.field_92 < 0) {
        switch (work->values_80EE1A4.field_30_0) {
            case 0:
                work->points.field_92 = work->values_80EE1A4.field_31 - 1;
                break;
            case 1:
                work->values_80EE1A4.field_30_3 = 0;
                work->points.field_92 += 2;
                break;
            case 2:
                work->points.field_92 = 0;
                work->values_80EE1A4.field_30_2 = 0;
                break;
        }
    }
}

void sub_8137440(FieldObject* object) {
    FieldObjectEventA8* work = &object->script.field_A8;
    u16 index;
    u8 directions[2];

    object->script.field_174 = work->values_81370C4.field_30[sub_81368C4(2)] << 8;
    object->field_239 = object->sprite->speed = work->parameters.field_8[index = sub_81368C4(4)];
    object->field_23E = work->parameters.field_0[index];
    object->script.field_178 = index;
    if (object->direction & 2) {
        directions[0] = 0;
        directions[1] = 4;
    } else {
        directions[0] = 2;
        directions[1] = 6;
    }
    object->sub_80478AC(directions[sub_81368C4(2)]);
    object->field_2CC = object->x;
    object->field_2D0 = object->y;
    switch (object->direction) {
        case 0:
            object->field_2D0 = work->values_81370C4.field_38 << 8;
            break;
        case 2:
            object->field_2CC = work->values_81370C4.field_3E << 8;
            break;
        case 4:
            object->field_2D0 = work->values_81370C4.field_3A << 8;
            break;
        case 6:
            object->field_2CC = work->values_81370C4.field_3C << 8;
            break;
    }
}

void sub_8137550(FieldObject* object, FieldObject* other) {
    FieldObjectEvent* script = &object->script;
    FieldObjectEventA8* work = &script->field_A8;
    s32 x = object->x / 256;
    s32 y = object->y / 256;
    s16 minY = other->y / 256 - work->values_81370C4.field_38;
    s16 maxY = work->values_81370C4.field_3A + other->y / 256;
    s16 minX = other->x / 256 - work->values_81370C4.field_3C;
    s16 maxX = work->values_81370C4.field_3E + other->x / 256;
    s16 distance = work->values_81370C4.field_30[sub_81368C4(2)];
    s16 margin = (work->values_81370C4.field_36 & 1) * distance;
    s32 directions[4];
    u16 direction = 0;

    if (y - margin > minY) {
        directions[direction++] = 0;
    }
    if (y + margin < maxY) {
        directions[direction++] = 1;
    }
    if (x - margin > minX) {
        directions[direction++] = 2;
    }
    if (x + margin < maxX) {
        directions[direction++] = 3;
    }
    if (direction == 0) {
        return;
    }
    direction = directions[sub_81368C4(direction)];
    x *= direction >> 1;
    if (direction >> 1) {
        y = 0;
    }
    switch (direction) {
        case 0:
            if (y - distance < minY) {
                y = minY - y;
            } else {
                y = -distance;
            }
            break;
        case 1:
            if (y + distance > maxY) {
                y = maxY - y;
            } else {
                y = distance;
            }
            break;
        case 2:
            if (x - distance < minX) {
                x = minX - x;
            } else {
                x = -distance;
            }
            break;
        case 3:
            if (x + distance > maxX) {
                x = maxX - x;
            } else {
                x = distance;
            }
            break;
    }
    object->sprite->speed = object->field_239 = work->parameters.field_8[direction = sub_81368C4(4)];
    object->field_23E = work->parameters.field_0[direction];
    script->field_178 = direction;
    script->field_160 = x;
    script->field_162 = y;
    script->field_164 = 0;
}

static inline int sub_8137802(int position, int angle, int radius) {
    return position / 256 + word_8198584[angle & 0xFF] * radius / 0x4000;
}

static inline int sub_8137832(int position, int angle, int radius) {
    return position / 256 + word_8198504[angle & 0xFF] * radius / 0x4000;
}

void sub_813774C(FieldObject* object, FieldObject* other) {
    FieldObjectEvent* script = &object->script;
    FieldObjectEventA8* work = &script->field_A8;
    s16* weights = work->values_813774C.field_46;
    s16* weight = weights;
    s16 i = 8;
    int value = 0;
    s16 distance;
    s16 index;

    for (; i > 0; i--) {
        value += *weight++;
    }
    i = 0;
    value = sub_81368C4(value);
    while (value > *weights) {
        value -= *weights++;
        i++;
    }
    value = (u8)(i * 32 - 0x40 + other->angle + sub_81368C4(0x20) - 0x10);
    distance = work->values_80EE26C.field_3E[sub_81368C4(4)];
    script->field_160 = sub_8137802(other->x, value, distance * 16);
    script->field_162 = sub_8137832(other->y, value, distance * 16);
    script->field_164 = object->z / 256;
    script->field_178 = index = sub_81368C4(4);
    object->sprite->speed = object->field_239 = work->parameters.field_8[index];
    object->field_23E = work->parameters.field_0[index] * 16;
}

void sub_81378CC(FieldObject* object, u8 relative, s32 x, s32 y) {
    FieldObjectEvent* script = &object->script;
    int velocityX;
    int velocityY;

    script->field_16C = object->x / 256;
    script->field_16E = object->y / 256;
    script->field_170 = (object->z + object->height) / 256;
    if (relative == 1) {
        x += object->x;
        y += object->y;
    }
    object->field_2BC = object->x;
    object->field_2C0 = object->y;
    object->field_2CC = x;
    object->field_2D0 = y;
    if (x > object->x) {
        velocityX = (u16)object->field_23E;
    } else if (x < object->x) {
        velocityX = -(u16)object->field_23E;
    } else {
        velocityX = 0;
    }
    object->field_2D8 = object->velocityX = velocityX;
    if (y > object->y) {
        velocityY = (u16)object->field_23E;
    } else if (y < object->y) {
        velocityY = -(u16)object->field_23E;
    } else {
        velocityY = 0;
    }
    object->field_2DA = object->velocityY = velocityY;
    object->field_2DE = 0;
    if (object->field_2D8 | object->field_2DA) {
        object->angle = (sub_80E9594(object->field_2D8, object->field_2DA) + 0x10u) >> 8;
    } else {
        object->angle = 0xFF;
    }
    script->field_174 =
        IWRAM_SQRT((object->field_2CC - object->field_2BC) * (object->field_2CC - object->field_2BC)
                   + (object->field_2D0 - object->field_2C0) * (object->field_2D0 - object->field_2C0));
    script->flags |= 0x800;
}

void sub_8137A4C(FieldObject* object, u8 relative, s32 x, s32 y) {
    FieldObjectEvent* script = &object->script;
    int distance;

    script->field_16C = object->x / 256;
    script->field_16E = object->y / 256;
    script->field_170 = (object->z + object->height) / 256;
    if (relative == 1) {
        x += object->x;
        y += object->y;
    }
    object->field_2BC = object->x;
    object->field_2C0 = object->y;
    object->field_2CC = x;
    object->field_2D0 = y;
    object->field_2D8 = object->velocityX = (x - object->x) / 4;
    object->field_2DA = object->velocityY = (y - object->y) / 4;
    distance =
        IWRAM_SQRT(object->velocityX * object->velocityX + object->velocityY * object->velocityY);
    object->field_2E0 = IWRAM_DIV(distance, (s16)object->field_23E) << 2;
    script->field_174 = distance << 2;
    object->field_2DE = 0;
    if (object->velocityX | object->velocityY) {
        object->angle = (sub_80E9594(object->velocityX, object->velocityY) + 0x10u) >> 8;
    } else {
        object->angle = 0xFF;
    }
    script->flags |= 0x800;
}

void sub_8137BB0(FieldObject* object, u8 relative, s32 x, s32 y) {
    FieldObjectEvent* script = &object->script;
    int distance;
    int speed;
    int total;

    script->field_16C = object->x / 256;
    script->field_16E = object->y / 256;
    script->field_170 = (object->z + object->height) / 256;
    if (relative == 1) {
        x += object->x;
        y += object->y;
    }
    object->field_2CC = object->x;
    object->field_2D0 = object->y;
    object->field_2BC = x;
    object->field_2C0 = y;
    distance = IWRAM_SQRT((x - object->x) / 4 * (x - object->x) / 4
                          + (y - object->y) / 4 * (y - object->y) / 4);
    object->field_2D8 = object->field_23E;
    object->velocityX = object->field_23E;
    speed = (s16)object->field_23E;
    total = speed + distance * 8;
    object->gravity = -IWRAM_DIV(-speed * speed + total / 2, total);
    if (object->gravity == 0) {
        object->gravity = 1;
    }
    object->field_2DE = 0;
    script->flags |= 0x800;
}

void sub_8137CD8(FieldObject* object, u8 relative, s32 x, s32 y) {
    FieldObjectEvent* script = &object->script;
    int velocityX;
    int velocityY;

    script->field_16C = object->x / 256;
    script->field_16E = object->y / 256;
    script->field_170 = (object->z + object->height) / 256;
    if (relative == 1) {
        x += object->x;
        y += object->y;
    }
    object->field_2BC = 0;
    object->field_2C0 = 0;
    object->field_2CC = x;
    object->field_2D0 = y;
    if (x > object->x) {
        velocityX = (u16)object->field_23E;
    } else if (x < object->x) {
        velocityX = -(u16)object->field_23E;
    } else {
        object->field_2BC = 0;
        velocityX = 0;
    }
    object->field_2D8 = object->velocityX = velocityX;
    if (y > object->y) {
        velocityY = (u16)object->field_23E;
    } else if (y < object->y) {
        velocityY = -(u16)object->field_23E;
    } else {
        object->field_2C0 = 0;
        velocityY = 0;
    }
    object->field_2DA = object->velocityY = velocityY;
    object->field_2DE = 0;
    if (object->field_2D8 | object->field_2DA) {
        object->angle = (sub_80E9594(object->field_2D8, object->field_2DA) + 0x10u) >> 8;
    } else {
        object->angle = 0xFF;
    }
    script->field_174 = IWRAM_SQRT((object->field_2CC - object->x) * (object->field_2CC - object->x)
                                   + (object->field_2D0 - object->y) * (object->field_2D0 - object->y));
    script->flags |= 0x800;
}

void sub_8137E50(FieldObject* object) {
    switch (object->direction) {
        case 0:
            object->field_2D8 = 0;
            object->field_2DA = -object->field_23E;
            break;
        case 1:
            object->field_2D8 = object->field_23E;
            object->field_2DA = -object->field_23E;
            break;
        case 2:
            object->field_2D8 = object->field_23E;
            object->field_2DA = 0;
            break;
        case 3:
            object->field_2D8 = object->field_23E;
            object->field_2DA = object->field_23E;
            break;
        case 4:
            object->field_2D8 = 0;
            object->field_2DA = object->field_23E;
            break;
        case 5:
            object->field_2D8 = -object->field_23E;
            object->field_2DA = object->field_23E;
            break;
        case 6:
            object->field_2D8 = -object->field_23E;
            object->field_2DA = 0;
            break;
        case 7:
            object->field_2D8 = -object->field_23E;
            object->field_2DA = -object->field_23E;
            break;
    }
    object->velocityX = object->field_2D8;
    object->velocityY = object->field_2DA;
    object->field_2DE = 0;
    object->script.flags |= 0x800;
}

void sub_8137FA4(FieldObject* object) {
    u16 value = object->script.field_A8.parameters.field_20[object->script.field_178];

    if (object->airFrames == -1) {
        if (value != 0) {
            object->field_2B6_7 = 0;
            object->field_2B6_6 = 0;
            object->script.field_166 = value;
            object->script.field_168 = object->script.field_174;
            object->airStartZ = object->z + object->height;
            object->airStartHeight = object->height;
            object->jumpVelocity = (s16)object->field_23E;
            object->airFrames = 0;
            object->field_2B5_3 = 1;
        } else {
            object->field_2B6_7 = 1;
            object->field_2B6_6 = 1;
        }
    }
}

void sub_813805C(FieldObject* object) {
    s16 velocity = object->script.field_A8.parameters.field_10[object->script.field_178];
    s16 gravity = object->script.field_A8.parameters.field_18[object->script.field_178];

    if (object->airFrames == -1) {
        if (velocity | gravity) {
            object->field_2B6_7 = 0;
            object->field_2B6_6 = 0;
            object->airStartZ = object->z + object->height;
            object->airStartHeight = object->height;
            object->jumpVelocity = object->velocityZ = velocity;
            object->gravity = gravity;
            object->airFrames = 0;
            object->field_2B5_3 = 1;
        } else {
            object->field_2B6_7 = 1;
            object->field_2B6_6 = 1;
        }
    }
}

void sub_8138110(FieldObject* object) {
    if (object->airFrames == -1) {
        if (object->script.field_174 != 0) {
            object->field_2B6_7 = 0;
            object->field_2B6_6 = 0;
            object->script.field_166 = (object->z + object->height) / 256 - object->script.field_164;
            object->script.field_168 = object->script.field_174 * 2;
            object->airStartZ = object->script.field_164 << 8;
            object->airStartHeight = 0;
            object->jumpVelocity = (s16)object->field_23E / 2;
            object->airFrames = object->script.field_168 / (object->jumpVelocity * 8);
            object->field_2B5_3 = 1;
        } else {
            object->field_2B6_7 = 1;
            object->field_2B6_6 = 1;
        }
    }
}

void sub_81381D4(FieldObject* object) {
    if (!object->field_214_21) {
        object->x += object->field_2D8;
        object->y += object->field_2DA;
        object->field_2DE++;
        if ((object->field_2D8 > 0 && object->x + 0x100 > object->field_2CC)
            || (object->field_2D8 < 0 && object->x - 0x100 < object->field_2CC)
            || object->field_2D8 == 0) {
            object->x = object->field_2CC;
        }
        if ((object->field_2DA > 0 && object->y + 0x100 > object->field_2D0)
            || (object->field_2DA < 0 && object->y - 0x100 < object->field_2D0)
            || object->field_2DA == 0) {
            object->y = object->field_2D0;
        }
    }
}

void sub_81382A8(FieldObject* object) {
    if (!object->field_214_21) {
        if (++object->field_2DE >= object->field_2E0) {
            object->x = object->field_2CC;
            object->y = object->field_2D0;
        } else {
            object->x = IWRAM_DIV(object->field_2DE * object->field_2D8, object->field_2E0) * 4
                        + object->field_2BC;
            object->y = IWRAM_DIV(object->field_2DE * object->field_2DA, object->field_2E0) * 4
                        + object->field_2C0;
        }
    }
}

void sub_8138364(FieldObject* object) {
    int dx;
    int dy;
    int distance;

    if (!object->field_214_21) {
        object->field_2DE++;
        dx = (object->field_2BC - object->field_2CC) / 4;
        dy = (object->field_2C0 - object->field_2D0) / 4;
        if (dx | dy) {
            distance = IWRAM_SQRT(dx * dx + dy * dy);
            object->x += IWRAM_DIV(dx * object->field_2D8, distance);
            object->y += IWRAM_DIV(dy * object->field_2D8, distance);
        }
        if ((object->field_2D8 -= object->gravity) <= 0) {
            object->field_20C_11 = 0;
            if (-object->field_2D8 >= (s16)object->field_23E) {
                object->x = object->field_2CC;
                object->y = object->field_2D0;
            }
        }
    }
}

void sub_8138494(FieldObject* object) {
    if (!object->field_214_21) {
        object->x += object->field_2BC;
        object->y += object->field_2C0;
        object->velocityX = object->field_2BC;
        object->velocityY = object->field_2C0;
        object->field_2BC += object->field_2D8;
        object->field_2C0 += object->field_2DA;
        if (object->field_2BC > 0x600) {
            object->field_2BC = 0x600;
        }
        if (object->field_2C0 > 0x600) {
            object->field_2C0 = 0x600;
        }
        object->field_2DE++;
        if ((object->field_2BC > 0 && object->x + 0x100 > object->field_2CC)
            || (object->field_2BC < 0 && object->x - 0x100 < object->field_2CC)
            || object->field_2BC == 0) {
            object->x = object->field_2CC;
        }
        if ((object->field_2C0 > 0 && object->y + 0x100 > object->field_2D0)
            || (object->field_2C0 < 0 && object->y - 0x100 < object->field_2D0)
            || object->field_2C0 == 0) {
            object->y = object->field_2D0;
        }
    }
}

void sub_81385A8(FieldObject* object) {
    if (object->airFrames != -1) {
        object->height = sub_8138F1C(++object->airFrames, object->script.field_168,
                                     object->script.field_166, object->jumpVelocity)
                         + object->airStartZ - object->z;
        if (object->height <= 0) {
            object->height = 0;
            object->airFrames = -1;
            object->field_2B5_3 = 0;
        }
    }
}

void sub_8138610(FieldObject* object) {
    object->x =
        object->field_2CC * word_8198584[object->field_2F4 & 0xFF] / 64 + (object->field_2BC << 8);
    object->y =
        object->field_2D0 * word_8198504[object->field_2F4 & 0xFF] / 64 + (object->field_2C0 << 8);
    object->height = (object->field_2C8 << 8) - object->z;
    object->field_2F4 = (object->field_2F4 + object->field_2F8) & 0xFF;
    object->velocityX = object->x - object->previousX;
    object->velocityY = object->y - object->previousY;
}

u16 sub_81386C0(FieldManager* fieldManager, FieldObject* object) {
    FieldObjectEventA8* work = &object->script.field_A8;
    FieldObject* other;
    s32 x;
    s32 y;
    s16 margin;
    s16 random;

    if (work->values_81370C4.field_40 | work->values_81370C4.field_41) {
        other = sub_8138F64(fieldManager, 0xFF);
        x = object->x / 256;
        y = object->y / 256;
        margin = (work->values_81370C4.field_36 & 1) * work->values_81370C4.field_30[0];
        if (other != NULL) {
            random = sub_81368C4(100);
            if (work->values_81370C4.field_40 > random) {
                if (object->x >= other->x) {
                    if (x - margin > work->values_81370C4.field_3C) {
                        return 2;
                    }
                } else if (x + margin < work->values_81370C4.field_3E) {
                    return 3;
                }
            } else {
                random -= work->values_81370C4.field_40;
                if (work->values_81370C4.field_41 > random) {
                    if (object->y >= other->y) {
                        if (y - margin > work->values_81370C4.field_38) {
                            return 0;
                        }
                    } else if (y + margin < work->values_81370C4.field_3A) {
                        return 1;
                    }
                }
            }
        }
    }
    return 0xFF;
}

void sub_81387C8(FieldObject* object, s16 index) {
    FieldObjectEventA8* work = &object->script.field_A8;
    u16* data = (u16*)object->script.field_158[0] + index;
    s16 flags = *data++;
    s16 i;
    s8* bytes;

    if (flags & 1) {
        for (i = 0; i < 4; i++) {
            work->parameters.field_28[i] = *data++;
        }
    }
    if (flags & 2) {
        for (i = 0; i < 4; i++) {
            work->parameters.field_0[i] = *data++;
        }
    }
    if (flags & 4) {
        bytes = (s8*)data;
        for (i = 0; i < 4; i++, bytes++) {
            work->parameters.field_8[i] = *bytes & 0x40 ? *bytes & 0xF : *bytes << 4;
        }
        data = (u16*)bytes;
    }
    if (flags & 8) {
        for (i = 0; i < 4; i++) {
            work->parameters.field_10[i] = *data++;
        }
    }
    if (flags & 0x10) {
        for (i = 0; i < 4; i++) {
            work->parameters.field_18[i] = *data++;
        }
    }
    bytes = (s8*)data;
    if (flags & 0x20) {
        work->parameters.field_30 = *bytes++ << 4;
        work->parameters.field_32 = *bytes++ << 4;
    }
    if (flags & 0x40) {
        work->values_81370C4.field_40 = bytes[0];
        work->values_81370C4.field_41 = bytes[1];
    }
    if (flags & 0xF000) {
        ((FieldMonster*)object)->field_33D_4 = (u16)flags >> 12;
    }
}

void sub_8138944(FieldObject* object, s16 index) {
    FieldObjectEventA8* work = &object->script.field_A8;
    u16* data = (u16*)object->script.field_158[0] + index;
    s16 flags = *data++;
    s16 i;
    s8* bytes;

    if (flags & 1) {
        for (i = 0; i < 4; i++) {
            work->parameters.field_28[i] = *data++;
        }
    }
    bytes = (s8*)data;
    if (flags & 2) {
        for (i = 0; i < 4; i++, bytes++) {
            work->parameters.field_0[i] = *bytes & 0x40 ? (*bytes & 0xF) << 4 : *bytes << 8;
        }
    }
    if (flags & 4) {
        for (i = 0; i < 4; i++, bytes++) {
            work->parameters.field_8[i] = *bytes & 0x40 ? *bytes & 0xF : *bytes << 4;
        }
    }
    if (flags & 0x20) {
        work->parameters.field_30 = *bytes++ << 4;
        work->parameters.field_32 = *bytes++ << 4;
    }
    if (flags & 0x40) {
        work->values_81370C4.field_40 = bytes[0];
        work->values_81370C4.field_41 = bytes[1];
    }
    if (flags & 0xF000) {
        ((FieldMonster*)object)->field_33D_4 = (u16)flags >> 12;
    }
}

// Inlined in sub_8138A78 (four times).
static inline int sub_8138A98(u8* flags, s16 value) {
    int result = value;
    int bit = *flags & 1;
    if (bit) {
        result <<= 4;
    }
    return result + (bit ? 8 : 0);
}

void sub_8138A78(FieldObject* object, s16 index) {
    FieldObjectEventA8* work = &object->script.field_A8;
    s16* data = (s16*)object->script.field_158[1] + index;
    s16* values = data + 1;
    u8* flags = (u8*)data;

    work->values_8138A78.field_3C[0] = sub_8138A98(flags, *values++);
    work->values_8138A78.field_38[0] = sub_8138A98(flags, *values++);
    work->values_8138A78.field_3C[1] = sub_8138A98(flags, *values++);
    work->values_8138A78.field_38[1] = sub_8138A98(flags, *values);
    work->values_8138A78.field_3C[0] += (*flags & 2) ? object->x / 256 : 0;
    work->values_8138A78.field_38[0] += (*flags & 2) ? object->y / 256 : 0;
    work->values_8138A78.field_3C[1] += (*flags & 2) ? object->x / 256 : 0;
    work->values_8138A78.field_38[1] += (*flags & 2) ? object->y / 256 : 0;
}

void sub_8138B84(FieldObject* object, s16 index) {
    FieldObjectEventA8* work = &object->script.field_A8;
    u8* data = (u8*)((s16*)object->script.field_158[1] + index);
    s16* values = (s16*)data + 1;
    s16* x;
    s16* y;
    s16 count;

    work->values_80EE1A4.field_30_0 = *data++;
    work->values_80EE1A4.field_30_2 = *data;
    x = work->points.x;
    y = work->points.y;
    work->values_80EE1A4.field_31 = count = *values++;
    work->points.field_93 = 0;
    work->points.field_92 = 0;
    work->values_80EE1A4.field_30_3 = 0;
    do {
        *x++ = *values++;
        *y++ = *values++;
    } while (--count > 0);
}

void sub_8138C20(FieldObject* object, s16 index) {
    FieldObjectEventA8* work = &object->script.field_A8;
    s16* data = (s16*)object->script.field_158[0] + index;
    s8* bytes = (s8*)(data + 4);
    s16 i;

    for (i = 0; i < 4; i++, bytes++) {
        work->values_80EE26C.field_36[i] = *data++;
        work->values_80EE26C.field_3E[i] = bytes[0];
        work->values_813774C.field_46[i] = bytes[4];
        work->values_813774C.field_46[i + 4] = bytes[8];
    }
}

u8 sub_8138C8C(FieldManager* fieldManager, FieldObject* object) {
    FieldObjectEvent* script = &object->script;
    u8 blocked = 0;

    if (!(script->flags & 0x800)) {
        return 0;
    }
    if (object->x == object->field_2CC && object->y == object->field_2D0) {
        object->sub_8046980();
        script->flags ^= 0x800;
        return 0;
    }
    script->field_17E_2 = 0;
    script->field_17E_3 = 0;
    script->field_17E_4 = 0;
    script->field_17E_5 = 0;
    if (object->field_24_3) {
        //! \bug fieldManager is indexed as an array of FieldPlayerCharacter (reads past its end).
        if (!(object->type == 3 && (object->field_0 & 0xFE) == 0
              && (((FieldPlayerCharacter*)fieldManager)[object->field_0].field_37A & 8))) {
            if (object->field_212_9 == 0) {
                object->velocityY = 0;
                object->velocityX = 0;
                if (object->field_2B6_6) {
                    if (object->field_2DE) {
                        object->field_2DE--;
                    }
                    object->airFrames = -1;
                    object->field_2B5_3 = 0;
                    return 0;
                }
            }
            blocked |= 1;
        }
    }
    if (object->field_24_11) {
        if ((object->field_212_9 & 0xC) == 0) {
            object->velocityY = 0;
            object->velocityX = 0;
            if (object->field_2B6_7) {
                if (object->field_2DE) {
                    object->field_2DE--;
                }
                object->airFrames = -1;
                object->field_2B5_3 = 0;
                return 0;
            }
        }
        blocked |= 1;
    }
    if (blocked && object->field_2DE) {
        object->field_2DE--;
    } else {
        object->velocityX = object->field_2D8;
        object->velocityY = object->field_2DA;
    }
    return 1;
}

u8 sub_8138E28(FieldManager* fieldManager, FieldObject* object, s32 x, s32 y, s32 z) {
    s32 luigiX = fieldManager->objects[BROTHER_LUIGI]->x / 256;
    s32 luigiY = fieldManager->objects[BROTHER_LUIGI]->y / 256;
    s32 luigiZ = fieldManager->objects[BROTHER_LUIGI]->z / 256;
    s16 width = fieldManager->objects[BROTHER_LUIGI]->field_278 >> 8;
    s16 height = fieldManager->objects[BROTHER_LUIGI]->field_27C >> 8;

    x /= 256;
    y /= 256;
    z /= 256;
    if (fieldManager->brothersForm != BROTHERS_FORM_MOLE_LUIGI) {
        return 0;
    }
    if (!fieldManager->objects[BROTHER_LUIGI]->field_20C_0) {
        return 0;
    }
    if (luigiZ != z) {
        return 0;
    }
    if (luigiX - (width >> 1) - 2 > x + (object->field_278 >> 9)) {
        return 0;
    }
    if (luigiX + (width >> 1) + 2 < x - (object->field_278 >> 9)) {
        return 0;
    }
    if (luigiY - height - 2 > y) {
        return 0;
    }
    if (luigiY + 2 < y - object->field_27C) {
        return 0;
    }
    return 1;
}

s32 sub_8138F1C(s32 x, s32 width, s32 height, s32 speed) {
    width /= 8;
    x *= speed;
    x -= width;
    return (IWRAM_DIV(-height * x * x, width * width) + height) << 8;
}

FieldObject* sub_8138F64(FieldManager* fieldManager, u16 index) {
    u8 brother;

    if (index < fieldManager->objectCount
        || (sub_80FBD44(fieldManager, &brother) && (index = brother, TRUE))) {
        return *(fieldManager->objects + index);
    }
    return NULL;
}

void sub_8138FA4(FieldObject* object, s16 index) {
    s16* data = (s16*)object->script.field_158[0] + index;

    object->field_2F4 = data[0];
    object->field_2F8 = data[1];
}

void sub_8138FD4(FieldObject* object, s16 index) {
    object->script.field_17C = *((u16*)object->script.field_158[0] + index);
}

void sub_8138FF0(FieldObject* object, s16 index) {
    FieldObjectEventA8* work = &object->script.field_A8;
    s8* data = (s8*)((s16*)object->script.field_158[0] + index);

    work->values_8138A78.field_3C[0] = *data++ * 16 + 8;
    work->values_8138A78.field_38[0] = *data++ * 16 + 8;
    work->values_8138A78.field_3C[1] = *data++ * 16 + 8;
    work->values_8138A78.field_38[1] = *data * 16 + 8;
}

void sub_8139030(FieldObject* object, s16 index) {
    FieldObjectEventA8* work = &object->script.field_A8;
    s16* data = (s16*)object->script.field_158[1] + index;

    work->values_8138A78.field_3C[0] = *data++ * 16 + 8;
    work->values_8138A78.field_38[0] = *data++ * 16 + 8;
    work->values_8138A78.field_3C[1] = *data++ * 16 + 8;
    work->values_8138A78.field_38[1] = *data * 16 + 8;
}

void sub_8139070(FieldObject* object, s16 index) {
    s16* data = (s16*)object->script.field_158[0] + index;
    s16 i;

    for (i = 0; i < 4; i++, data++) {
        object->script.field_A8.parameters.field_28[i] = *data;
    }
}

void sub_81390AC(FieldObject* object) {
    FieldObjectEventA8* work = &object->script.field_A8;
    u16 index;

    object->sprite->speed = object->field_239 = work->parameters.field_8[index = sub_81368C4(4)];
    object->field_23E = work->parameters.field_0[index];
}

void sub_81390FC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
}

void sub_8139100(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
}

void sub_8139104(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectSubclass4* other = ((FieldMonster*)object)->field_344;
    FieldObjectEvent* script = &object->script;

    other->script.field_17A--;
    if (script->field_17A == 0) {
        script->field_17E_0 = 1;
        script->field_17E_1 = 0;
        handlers->functions[0] = other->script.handlers.functions[3];
        handlers->functions[0](fieldManager, object, handlers);
    }
}

void sub_813915C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectSubclass4* other = ((FieldMonster*)object)->field_344;

    if (--other->script.field_17A == 0) {
        object->script.field_17E_0 = 1;
        object->script.field_17E_1 = 0;
        handlers->functions[0] = other->script.handlers.functions[3];
    }
}

void sub_81391A0(FieldObject* object) {
    object->height += word_8198504[object->field_2F4 & 0xFF] / 128;
    object->field_2F4 = ((object->field_2F8 * object->field_239 + 8) / 16 + object->field_2F4) & 0xFF;
}

void sub_8139200(FieldObject* object) {
    if (object->airFrames != -1) {
        object->height += object->velocityZ;
        object->velocityZ -= object->gravity;
        object->airFrames++;
        if (object->height <= 0) {
            object->height = 0;
            object->airFrames = -1;
            object->field_2B5_3 = 0;
        }
    }
}

void sub_813925C(void) {
}

void sub_8139260(FieldManager* fieldManager, FieldObject* object) {
    FieldObjectEventA8* work = &object->script.field_A8;

    sub_8138F64(fieldManager, work->parameters.field_34);
    object->sub_8047364(1);
    object->sub_8047258(0);
    object->sub_8047154((object->direction >> 1) + 4, 0);
    object->sub_804790C(16);
    object->script.behavior = sub_8136FB4;
}

void sub_81392B0(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    object->script.field_17E_0 = 1;
    object->script.field_17E_1 = 0;
    handlers->functions[0] = handlers->functions[1];
}

void sub_81392CC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    if (object->field_214_6) {
        object->sub_80473DC();
    }
    handlers->functions[0] = handlers->functions[1];
}

void sub_81392F4(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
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
    object->script.field_17E_3 = 0;
    object->script.field_17E_2 = 0;
    handlers->functions[0] = sub_8139364;
}

void sub_8139364(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    if (sub_8138C8C(fieldManager, object) == 1) {
        sub_81382A8(object);
    } else {
        object->script.field_17E_1 = 0;
        object->script.field_17E_0 = 1;
        handlers->functions[0] = handlers->functions[1];
    }
}

void sub_813939C(FieldManager* fieldManager, FieldObject* object) {
    object->script.handlers.functions[0](fieldManager, object, &object->script.handlers);
    if (!object->script.field_17E_1) {
        u8 finished = object->script.field_17E_0;

        if (finished) {
            object->script.behavior = object->script.field_144;
        }
    }
}

void sub_81393D8(FieldManager* fieldManager, FieldObject* object) {
    sub_81387C8(object, 0);
    sub_8138B84(object, 0);
    object->script.behavior = sub_813B380;
    object->script.handlers.functions[0] = sub_81397CC;
    object->script.handlers.functions[1] = sub_81397CC;
    object->script.behavior(fieldManager, object);
}

void sub_8139420(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    sub_81370C4(object, sub_81386C0(fieldManager, object));
    sub_81378CC(object, 1, object->script.field_160 << 8, object->script.field_162 << 8);
    sub_81381D4(object);
    handlers->functions[0] = sub_813980C;
}

void sub_813946C(FieldManager* fieldManager, FieldObject* object) {
    sub_81387C8(object, 0);
    sub_8138A78(object, 0);
    object->script.behavior = sub_81398C4;
    object->script.handlers.functions[0] = sub_8139420;
    object->script.handlers.functions[1] = sub_8139420;
    object->script.handlers.functions[0](fieldManager, object, &object->script.handlers);
    if (object->field_2F8 != 0) {
        sub_81391A0(object);
    }
}

void sub_81394CC(FieldManager* fieldManager, FieldObject* object) {
    object->field_2B6_6 = 0;
    sub_81393D8(fieldManager, object);
}

void sub_81394EC(FieldManager* fieldManager, FieldObject* object) {
    object->field_2B6_6 = 1;
    sub_813946C(fieldManager, object);
}

void sub_8139508(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEventA8* work = &object->script.field_A8;

    sub_8137550(object, sub_8138F64(fieldManager, work->parameters.field_34));
    sub_81378CC(object, 1, object->script.field_160 << 8, object->script.field_162 << 8);
    sub_8137FA4(object);
    sub_81381D4(object);
    handlers->functions[0] = sub_8136A84;
}

void sub_813955C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEventA8* work = &object->script.field_A8;

    sub_8137550(object, sub_8138F64(fieldManager, work->parameters.field_34));
    sub_81378CC(object, 1, object->script.field_160 << 8, object->script.field_162 << 8);
    sub_81381D4(object);
    handlers->functions[0] = sub_813980C;
}

void sub_81395AC(FieldManager* fieldManager, FieldObject* object) {
    s32 dx;
    s32 dy;
    u32 direction;

    sub_8138610(object);
    dx = object->x - object->previousX;
    dy = object->y - object->previousY;
    if (dx | dy) {
        direction = (sub_80E9594(dx, dy) + 0x1000) >> 13 & 7;
    } else {
        direction = 0xFFFF;
    }
    if (direction != object->direction) {
        object->sub_80478AC(direction);
    }
    object->velocityX = 1;
}

void sub_8139614(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    if (sub_8138C8C(fieldManager, object) == 1) {
        sub_81381D4(object);
        if (!object->field_2B5_3) {
            sub_8137FA4(object);
        }
    } else {
        object->script.field_17A = object->script.field_A8.parameters.field_28[sub_81368C4(4)];
        handlers->functions[0] = object->script.field_17A ? sub_813B1E8 : handlers->functions[1];
    }
}

void sub_813967C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    sub_8137440(object);
    sub_8137E50(object);
    sub_8137FA4(object);
    sub_81381D4(object);
    handlers->functions[0] = sub_8139614;
}

void sub_81396A8(FieldManager* fieldManager, FieldObject* object) {
    object->script.handlers.functions[0](fieldManager, object, &object->script.handlers);
    if (object->field_2B5_3) {
        sub_81385A8(object);
    }
}

void sub_81396D8(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    if (object->field_214_6) {
        object->sub_80473DC();
    }
    handlers->functions[1](fieldManager, object, handlers);
}

void sub_8139708(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    sub_81370C4(object, 0xFF);
    sub_81378CC(object, 1, object->script.field_160 << 8, object->script.field_162 << 8);
    sub_8137FA4(object);
    sub_81381D4(object);
    sub_81385A8(object);
    handlers->functions[0] = sub_8136A84;
}

void sub_8139758(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    if (sub_8138C8C(fieldManager, object) == 1) {
        sub_81382A8(object);
    } else {
        object->script.field_17A = object->script.field_A8.parameters.field_28[sub_81368C4(4)];
        if (object->script.field_17A) {
            handlers->functions[0] = sub_813B1E8;
            object->script.handlers.functions[3] = handlers->functions[1];
        } else {
            handlers->functions[0] = handlers->functions[1];
            object->script.field_17E_1 = 0;
            object->script.field_17E_0 = 1;
        }
    }
}

void sub_81397CC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    sub_813729C(object);
    sub_8137A4C(object, 0, object->script.field_160 << 8, object->script.field_162 << 8);
    sub_81382A8(object);
    handlers->functions[0] = sub_8139758;
}

void sub_813980C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    if (sub_8138C8C(fieldManager, object) == 1) {
        sub_81381D4(object);
    } else {
        object->script.field_17A = object->script.field_A8.parameters.field_28[sub_81368C4(4)];
        if (object->script.field_17A) {
            handlers->functions[0] = sub_813B1E8;
            object->script.handlers.functions[3] = handlers->functions[1];
        } else {
            handlers->functions[0] = handlers->functions[1];
            object->script.field_17E_1 = 0;
            object->script.field_17E_0 = 1;
        }
    }
}

void sub_8139880(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    sub_81370C4(object, 0xFF);
    sub_81378CC(object, 1, object->script.field_160 << 8, object->script.field_162 << 8);
    sub_81381D4(object);
    handlers->functions[0] = sub_813980C;
}

void sub_81398C4(FieldManager* fieldManager, FieldObject* object) {
    object->script.handlers.functions[0](fieldManager, object, &object->script.handlers);
    if (object->field_2F8 != 0) {
        sub_81391A0(object);
    }
}

void sub_81398F0(FieldManager* fieldManager, FieldObject* object) {
    sub_8139260(fieldManager, object);
}

void sub_81398FC(FieldManager* fieldManager, FieldObject* object) {
    object->script.behavior = sub_813B380;
    object->script.handlers.functions[0] = sub_8139508;
    object->script.handlers.functions[1] = sub_8139508;
    object->script.handlers.functions[3] = sub_81396D8;
    object->script.behavior(fieldManager, object);
}

void sub_813993C(FieldManager* fieldManager, FieldObject* object) {
    object->script.behavior = sub_81398C4;
    object->script.handlers.functions[0] = sub_813955C;
    object->script.handlers.functions[1] = sub_813955C;
    object->script.behavior(fieldManager, object);
}

void sub_8139970(FieldManager* fieldManager, FieldObject* object) {
    object->script.behavior = sub_81395AC;
    object->script.behavior(fieldManager, object);
}

void sub_8139988(FieldManager* fieldManager, FieldObject* object) {
    object->script.behavior = sub_81396A8;
    object->script.handlers.functions[0] = sub_813967C;
    object->script.handlers.functions[1] = sub_813967C;
    object->script.handlers.functions[3] = sub_813967C;
    object->script.behavior(fieldManager, object);
}

void sub_81399C4(FieldManager* fieldManager, FieldObject* object) {
    object->script.behavior = sub_813B380;
    object->script.handlers.functions[0] = sub_8139708;
    object->script.handlers.functions[1] = sub_8139708;
    object->script.handlers.functions[3] = sub_81396D8;
    object->script.behavior(fieldManager, object);
}

void sub_8139A04(FieldManager* fieldManager, FieldObject* object) {
    object->script.behavior = sub_813B380;
    object->script.handlers.functions[0] = sub_81368AC;
    object->script.handlers.functions[1] = sub_81368AC;
    object->script.behavior(fieldManager, object);
}

void sub_8139A38(FieldManager* fieldManager, FieldObject* object) {
    object->script.behavior = sub_813B380;
    object->script.handlers.functions[0] = sub_81397CC;
    object->script.handlers.functions[1] = sub_81397CC;
    object->script.behavior(fieldManager, object);
}

void sub_8139A6C(FieldManager* fieldManager, FieldObject* object) {
    object->script.behavior = sub_81398C4;
    object->script.handlers.functions[0] = sub_8139880;
    object->script.handlers.functions[1] = sub_8139880;
    object->script.behavior(fieldManager, object);
}

void sub_8139AA0(FieldMonster* monster) {
    FieldObjectEventA8* work = &monster->script.field_A8;
    s16* data = (s16*)monster->script.field_158[0];
    s8* bytes;
    s16 flags = *data++;

    if (flags & 1) {
        CpuCopy16(data, work->parameters.field_28, sizeof(work->parameters.field_28));
        data += 4;
    }
    if (flags & 2) {
        CpuCopy16(data, work->parameters.field_0, sizeof(work->parameters.field_0));
        data += 4;
    }
    if (flags & 4) {
        bytes = (s8*)data;
        work->parameters.field_8[0] = *bytes++;
        work->parameters.field_8[1] = *bytes++;
        work->parameters.field_8[2] = *bytes++;
        work->parameters.field_8[3] = *bytes++;
        data = (s16*)bytes;
    }
    if (flags & 8) {
        CpuCopy16(data, work->parameters.field_10, sizeof(work->parameters.field_10));
        data += 4;
    }
    if (flags & 0x10) {
        CpuCopy16(data, work->parameters.field_18, sizeof(work->parameters.field_18));
        data += 4;
    }
    if (flags & 0x20) {
        bytes = (s8*)data;
        work->parameters.field_30 = *bytes++;
        work->parameters.field_32 = *bytes++;
    }
    if (flags & 0x40) {
        //! \bug bytes is only set when flag 0x20 (or 4) is set too.
        *work->parameters.field_40 = bytes[0];
        *(work->parameters.field_40 + 1) = bytes[1];
    }
    if (flags & 0xF000) {
        monster->field_33D_4 = (u16)flags >> 12;
    }
}

void sub_8139BB0(s16* values, FieldObject* object, u16 flags, u16 offset) {
    u32 index = (flags & 0x10) == 0;

    if (flags & 1) {
        u8* data = (u8*)object->script.field_158[index] + offset;
        values[0] = *data++ * 16;
        values[3] = *data++ * 16;
        values[1] = *data * 16;
        values[2] = data[1] * 16;
    } else if (flags & 2) {
        u16* data = (u16*)((u8*)object->script.field_158[index] + offset);
        values[0] = *data++ * 16;
        values[3] = *data++ * 16;
        values[1] = *data * 16;
        values[2] = data[1] * 16;
    } else if (flags & 4) {
        s8* data = (s8*)object->script.field_158[index] + offset;
        values[0] = *data++ * 16;
        values[3] = *data++ * 16;
        values[1] = *data * 16;
        values[2] = data[1] * 16;
    } else if (flags & 8) {
        s16* data = (s16*)((u8*)object->script.field_158[index] + offset);
        values[0] = *data++ * 16;
        values[3] = *data++ * 16;
        values[1] = *data * 16;
        values[2] = data[1] * 16;
    }
}

void sub_8139CAC(s16* values, FieldObject* object, u16 flags, u16 offset) {
    u32 index = (flags & 0x10) == 0;

    if (flags & 4) {
        s8* data = (s8*)object->script.field_158[index] + offset;
        values[0] = -*data++ * 16;
        values[3] = -*data++ * 16;
        values[1] = *data * 16;
        values[2] = data[1] * 16;
    } else if (flags & 8) {
        s16* data = (s16*)((u8*)object->script.field_158[index] + offset);
        values[0] = -*data++ * 16;
        values[3] = -*data++ * 16;
        values[1] = *data * 16;
        values[2] = data[1] * 16;
    }
}

void sub_8139D44(s16* values, FieldObject* object, u16 flags, u16 offset) {
    u32 index = (flags & 0x10) == 0;

    if (flags & 1) {
        u8* data = (u8*)object->script.field_158[index] + offset;
        values[0] = *data++ * 16;
        values[3] = *data++ * 16;
        values[5] = *data++ * 16;
        values[1] = *data++ * 16;
        values[2] = *data * 16;
        values[4] = data[1] * 16;
    } else if (flags & 2) {
        u16* data = (u16*)((u8*)object->script.field_158[index] + offset);
        values[0] = *data++ * 16;
        values[3] = *data++ * 16;
        values[5] = *data++ * 16;
        values[1] = *data++ * 16;
        values[2] = *data * 16;
        values[4] = data[1] * 16;
    } else if (flags & 4) {
        s8* data = (s8*)object->script.field_158[index] + offset;
        values[0] = *data++ * 16;
        values[3] = *data++ * 16;
        values[5] = *data++ * 16;
        values[1] = *data++ * 16;
        values[2] = *data * 16;
        values[4] = data[1] * 16;
    } else if (flags & 8) {
        s16* data = (s16*)((u8*)object->script.field_158[index] + offset);
        values[0] = *data++ * 16;
        values[3] = *data++ * 16;
        values[5] = *data++ * 16;
        values[1] = *data++ * 16;
        values[2] = *data * 16;
        values[4] = data[1] * 16;
    }
}

s8 sub_8139E88(FieldManager* fieldManager, FieldObject* object, int margin) {
    s16 bounds[8];
    s16* data = (s16*)object->script.field_158[1];
    s8 result = -1;

    bounds[0] = *data++ * 16 - margin;
    bounds[3] = *data++ * 16 - margin;
    bounds[1] = *data * 16 + margin;
    bounds[2] = data[1] * 16 + margin;

    if (sub_80FBDE0(bounds, fieldManager->objects[0], 0x7FFF, 0)) {
        result = 0;
    }
    if (sub_80FBDE0(bounds, fieldManager->objects[1], 0x7FFF, 0)) {
        if (result == 0) {
            result = 2;
        } else {
            result = 1;
        }
    }
    return result;
}

s8 sub_8139F08(FieldManager* fieldManager, FieldObject* object, int margin) {
    s16 bounds[8];
    s8 result = sub_8139E88(fieldManager, object, margin);

    if (result == -1) {
        return -1;
    }
    if (result == 0) {
        if (object->z != fieldManager->objects[0]->z) {
            return -1;
        }
    } else if (result == 1) {
        if (object->z != fieldManager->objects[1]->z) {
            return -1;
        }
    } else if (result == 2) {
        if (object->z != fieldManager->objects[0]->z && object->z != fieldManager->objects[1]->z) {
            return -1;
        }
    }

    result = -1;
    sub_8139BB0(bounds, object, 0x28, 8);
    bounds[0] = -bounds[0];
    bounds[3] = -bounds[3];

    if (sub_80FBB50(bounds, object, fieldManager->objects[0], 0, 0)) {
        result = 0;
    }
    if (sub_80FBB50(bounds, object, fieldManager->objects[1], 0, 0)) {
        if (result == 0) {
            result = 2;
        } else {
            result = 1;
        }
    }
    return result;
}

u8 sub_8139FB0(FieldManager* fieldManager, FieldObject* object, u16 flags, u16 offset, u16 mode) {
    s16 bounds[8];

    if (mode == 0) {
        return FALSE;
    }

    sub_8139D44(bounds, object, flags, offset);

    switch (mode) {
        case 1:
            if (!sub_80FBC14(bounds, object, fieldManager->leader, bounds[4], bounds[5])) {
                return FALSE;
            }
            break;

        case 2:
            if (!sub_80FBC14(bounds, object, fieldManager->follower, bounds[4], bounds[5])) {
                return FALSE;
            }
            break;

        case 3:
            if (!sub_80FBC14(bounds, object, fieldManager->leader, bounds[4], bounds[5])
                && !sub_80FBC14(bounds, object, fieldManager->follower, bounds[4], bounds[5])) {
                return FALSE;
            }
            break;

        case 4:
            if (!sub_80FBC14(bounds, object, fieldManager->leader, bounds[4], bounds[5])
                || !sub_80FBC14(bounds, object, fieldManager->follower, bounds[4], bounds[5])) {
                return FALSE;
            }
            break;
    }

    return TRUE;
}

u8 sub_813A068(FieldManager* fieldManager, FieldObject* object, s32 x, s32 y, s32 z, u8 arg5,
               u16* arg6) {
    if (sub_813B920(fieldManager, x, y, z, object->field_27A, arg5, arg6)) {
        return TRUE;
    }

    if (sub_813B920(fieldManager, x - IWRAM_DIV(object->field_278, 2), y - object->field_27C, z,
                    object->field_27A, arg5, arg6)) {
        return TRUE;
    }

    if (sub_813B920(fieldManager, x + IWRAM_DIV(object->field_278, 2), y - object->field_27C, z,
                    object->field_27A, arg5, arg6)) {
        return TRUE;
    }

    if (sub_813B920(fieldManager, x - IWRAM_DIV(object->field_278, 2), y, z, object->field_27A, arg5,
                    arg6)) {
        return TRUE;
    }

    return sub_813B920(fieldManager, x + IWRAM_DIV(object->field_278, 2), y, z, object->field_27A, arg5,
                       arg6);
}

//! Possible fake match. Check if this is a fake match later.
inline u16 FieldObject::sub_813A1C2() {
    return field_272;
}

inline u16 FieldObject::sub_813A23A() {
    return field_274;
}

u8 sub_813A1A4(FieldObject* object, FieldObject* other) {
    u8 result = FALSE;
    u16 radius = IWRAM_DIV(object->sub_813A1C2(), 2);
    u16 otherRadius = IWRAM_DIV(other->sub_813A1C2(), 2);
    bool overlapsX =
        object->x + radius >= other->x - otherRadius && object->x - radius <= other->x + otherRadius;

    if (overlapsX) {
        bool overlapsY =
            object->y >= other->y - other->field_276 && object->y - object->field_276 <= other->y;

        if (overlapsY) {
            s32 bottom = object->z + object->height;
            s32 otherBottom = other->z + other->height;
            u16 height = object->sub_813A23A();
            u16 otherHeight = other->sub_813A23A();
            bool overlapsZ = bottom + height >= otherBottom && bottom <= otherBottom + otherHeight;

            if (overlapsZ) {
                result = TRUE;
            }
        }
    }

    return result;
}

void sub_813A284(FieldObject* object, s32 x, s32 y, s32 speed, bool relative) {
    FieldObjectEvent* script = &object->script;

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
    x = IWRAM_DIV(x, 16);
    y = IWRAM_DIV(y, 16);
    script->field_168 = IWRAM_SQRT(x * x + y * y) << 4;
    script->field_174 = IWRAM_DIV(script->field_168, speed);
    object->field_2DE = script->field_174;

    if (object->field_2DE) {
        object->velocityX = IWRAM_DIV(x << 4, object->field_2DE);
        object->velocityY = IWRAM_DIV(y << 4, object->field_2DE);
    } else {
        object->velocityX = object->velocityY = 0;
    }
}

void sub_813A394(FieldObject* object, s32 z, s32 speed, bool relative) {
    FieldObjectEvent* script = &object->script;

    if (relative) {
        z += object->z + object->height;
    }

    object->field_2C4 = object->z + object->height;
    object->field_2D4 = z;

    z -= object->field_2C4;
    z = IWRAM_DIV(z, 16);
    script->field_168 = IWRAM_SQRT(z * z) << 4;
    script->field_174 = IWRAM_DIV(script->field_168, speed);
    object->field_2DE = script->field_174;

    if (object->field_2DE) {
        object->field_2DC = IWRAM_DIV(z << 4, object->field_2DE);
    } else {
        object->field_2DC = 0;
    }
}

void sub_813A44C(FieldObject* object, s32 x, s32 y, s32 z, s32 speed, bool relative) {
    FieldObjectEvent* script = &object->script;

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
    x = IWRAM_DIV(x, 16);
    y = IWRAM_DIV(y, 16);
    z = IWRAM_DIV(z, 16);
    script->field_168 = IWRAM_SQRT(x * x + y * y + z * z) << 4;
    script->field_174 = IWRAM_DIV(script->field_168, speed);
    object->field_2DE = script->field_174;

    if (object->field_2DE) {
        object->velocityX = IWRAM_DIV(x << 4, object->field_2DE);
        object->velocityY = IWRAM_DIV(y << 4, object->field_2DE);
        object->field_2DC = IWRAM_DIV(z << 4, object->field_2DE);
    } else {
        object->velocityX = object->velocityY = object->field_2DC = 0;
    }
}

s8 sub_813A5C8(FieldObject* object, u16 distance, s32 speed) {
    s8 directions[4];
    s16* bounds = (s16*)object->script.field_158[1];
    s32 x = object->x;
    s32 y = object->y;
    s32 length = distance << 8;
    s8 count = 0;

    s32 left = x - length;
    if (left > *bounds++ * 0x1000) {
        directions[count++] = 0;
    }

    s32 top = y - length;
    if (top > *bounds++ * 0x1000) {
        directions[count++] = 1;
    }

    s32 right = x + length;
    if (right < *bounds++ * 0x1000) {
        directions[count++] = 2;
    }

    s32 bottom = y + length;
    if (bottom < *bounds * 0x1000) {
        directions[count++] = 3;
    }

    if (count == 0) {
        return -1;
    }

    count = directions[sub_81368C4(count)];
    //! Possible fake match: without this copy, speed and right swap their register and stack slot
    s8 direction = count;
    object->field_2BC = object->x;
    object->field_2C0 = object->y;

    switch (direction) {
        case 0:
            object->field_2CC = left;
            object->field_2D0 = 0;
            object->velocityX = object->field_2CC - object->field_2BC;
            object->velocityX /= IWRAM_DIV(length, speed);
            object->velocityY = 0;
            break;

        case 1:
            object->field_2CC = 0;
            object->field_2D0 = top;
            object->velocityX = 0;
            object->velocityY = object->field_2D0 - object->field_2C0;
            object->velocityY /= IWRAM_DIV(length, speed);
            break;

        case 2:
            object->field_2CC = right;
            object->field_2D0 = 0;
            object->velocityX = object->field_2CC - object->field_2BC;
            object->velocityX /= IWRAM_DIV(length, speed);
            object->velocityY = 0;
            break;

        case 3:
            object->field_2CC = 0;
            object->field_2D0 = bottom;
            object->velocityX = 0;
            object->velocityY = object->field_2D0 - object->field_2C0;
            object->velocityY /= IWRAM_DIV(length, speed);
            break;
    }

    if (object->velocityX | object->velocityY) {
        object->angle = (sub_80E9594(object->velocityX, object->velocityY) + 0x10u) >> 8;
    } else {
        object->angle = 0xFF;
    }

    object->field_2DE = IWRAM_DIV(length, speed);
    return count;
}

s8 sub_813A818(FieldObject* object, u16 distance, s32 speed) {
    s8 directions[4];
    s16* bounds = (s16*)object->script.field_158[1];
    s32 x = object->x;
    s32 y = object->y;
    s32 length = distance << 8;
    s32 minX = *bounds++ * 0x1000;
    s32 minY = *bounds++ * 0x1000;
    s32 maxX = *bounds++ * 0x1000;
    s32 maxY = *bounds * 0x1000;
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
    object->velocityX /= IWRAM_DIV(length, speed);
    object->velocityY = object->field_2D0 - object->y;
    object->velocityY /= IWRAM_DIV(length, speed);

    if (object->velocityX | object->velocityY) {
        object->angle = (sub_80E9594(object->velocityX, object->velocityY) + 0x10u) >> 8;
    } else {
        object->angle = 0xFF;
    }

    object->field_2DE = IWRAM_DIV(length, speed);
    return count;
}

s8 sub_813AA5C(FieldManager* fieldManager, FieldObject* object, FieldObject* other, u16 distance,
               u16 speed, s8 arg5, s8 arg6, u16 flags, u16 offset) {
    u8 direction = sub_813AEAC(object, other, distance, arg5, arg6, flags, offset);

    if (direction != 0xFF) {
        distance <<= 8;

        if (direction & 10) {
            if (direction & 5) {
                if (sub_81368C4(100) & 1) {
                    if (direction & 2) {
                        sub_813A284(object, distance, 0, speed, TRUE);
                        direction = 2;
                    } else {
                        sub_813A284(object, -distance, 0, speed, TRUE);
                        direction = 0;
                    }
                } else {
                    if (direction & 4) {
                        sub_813A284(object, 0, distance, speed, TRUE);
                        direction = 1;
                    } else {
                        sub_813A284(object, 0, -distance, speed, TRUE);
                        direction = 3;
                    }
                }
            } else {
                if (direction & 2) {
                    sub_813A284(object, distance, 0, speed, TRUE);
                    direction = 2;
                } else {
                    sub_813A284(object, -distance, 0, speed, TRUE);
                    direction = 0;
                }
            }
        } else if (direction & 5) {
            if (direction & 4) {
                sub_813A284(object, 0, distance, speed, TRUE);
                direction = 1;
            } else {
                sub_813A284(object, 0, -distance, speed, TRUE);
                direction = 3;
            }
        }

        object->angle = object->velocityX | object->velocityY
                            ? (sub_80E9594(object->velocityX, object->velocityY) + 0x10u) >> 8
                            : 0xFF;
        object->direction =
            object->velocityX | object->velocityY
                ? ((sub_80E9594(object->velocityX, object->velocityY) + 0x1000) >> 13) & 7
                : -1;
    } else {
        direction = sub_813A5C8(object, distance, speed);

        object->angle = object->velocityX | object->velocityY
                            ? (sub_80E9594(object->velocityX, object->velocityY) + 0x10u) >> 8
                            : 0xFF;
        object->direction =
            object->velocityX | object->velocityY
                ? ((sub_80E9594(object->velocityX, object->velocityY) + 0x1000) >> 13) & 7
                : -1;
    }

    return direction;
}

s8 sub_813AC5C(FieldManager* fieldManager, FieldObject* object, FieldObject* other, u16 distance,
               u16 speed, s8 arg5, s8 arg6, u16 flags, u16 offset) {
    bool diagonal = TRUE;
    u8 direction = sub_813AEAC(object, other, distance, arg5, arg6, flags, offset);

    //! \bug direction can't be 2 or 8 and also 1 or 4, so diagonal is always FALSE. The bits should
    //! have been tested with &.
    if (direction == 0xFF) {
        diagonal = FALSE;
    } else if (direction != 2 && direction != 8) {
        diagonal = FALSE;
    } else if (direction != 1 && direction != 4) {
        diagonal = FALSE;
    }

    if (diagonal) {
        if (direction & 2) {
            if (direction & 1) {
                sub_813A284(object, distance, -distance, speed, TRUE);
                direction = 0;
            } else if (direction & 4) {
                sub_813A284(object, distance, distance, speed, TRUE);
                direction = 1;
            }
        } else if (direction & 8) {
            if (direction & 1) {
                sub_813A284(object, -distance, -distance, speed, TRUE);
                direction = 3;
            } else if (direction & 4) {
                sub_813A284(object, -distance, distance, speed, TRUE);
                direction = 2;
            }
        }
    } else {
        direction = sub_813A818(object, distance, speed);
    }

    object->angle = object->velocityX | object->velocityY
                        ? (sub_80E9594(object->velocityX, object->velocityY) + 0x10u) >> 8
                        : 0xFF;
    object->direction = object->velocityX | object->velocityY
                            ? ((sub_80E9594(object->velocityX, object->velocityY) + 0x1000) >> 13) & 7
                            : -1;

    return direction;
}

bool8 sub_813ADF0(FieldObject* object) {
    s32 distance = IWRAM_DIV(object->field_2D4 - object->field_2C4, 4);

    if (distance != 0) {
        s32 length = IWRAM_SQRT(distance * distance);
        object->height += IWRAM_DIV(object->field_2DC * distance, length);
    }

    object->field_2DC -= object->gravity < 0 ? -object->gravity : object->gravity;

    if (object->gravity > 0) {
        if (object->field_2DC <= 0 && object->height <= object->field_2C8) {
            object->height = object->field_2C8;
            return FALSE;
        }
    } else {
        if (object->field_2DC <= 0 && object->height >= object->field_2C8) {
            object->height = object->field_2C8;
            return FALSE;
        }
    }

    return TRUE;
}

u8 sub_813AEAC(FieldObject* object, FieldObject* other, u16 distance, s8 arg3, s8 arg4, u16 flags,
               u16 offset) {
    s16 values[8];
    s32 length = distance << 8;
    s8 random = sub_81368C4(100);
    sub_8139BB0(values, object, flags, offset);

    s32 minX = values[0] << 8;
    s32 maxX = values[1] << 8;
    s32 minY = values[3] << 8;
    s32 maxY = values[2] << 8;
    u16 directions = 0;

    if (random < arg3) {
        if (object->x >= other->x) {
            if (object->x - length >= minX) {
                directions = 8;
            }
        } else {
            if (object->x + length <= maxX) {
                directions = 2;
            }
        }
    }

    if (random < arg4) {
        if (object->y >= other->y) {
            if (object->y - length >= minY) {
                directions |= 1;
            }
        } else {
            if (object->y + length <= maxY) {
                directions |= 4;
            }
        }
    }

    return directions ? directions : 0xFF;
}

void sub_813AF94(FieldObject* object, s8 (*move)(FieldObject* object, u16 distance, s32 speed)) {
    FieldObjectEventA8* work = &object->script.field_A8;

    s16 distance = *(work->values_81370C4.field_30 + sub_81368C4(2));
    s16 speed = *(work->parameters.field_0 + sub_81368C4(4));

    move(object, distance, speed);
    object->sprite->speed = *(work->parameters.field_8 + sub_81368C4(4));
    object->sub_8047154(byte_83A05EC[object->field_214_18 * 16 + object->direction + 8], 0);
    object->field_214_0 = 3;
}

bool8 sub_813B040(s16* bounds, FieldObject* object, FieldObject* other) {
    s32 x = IWRAM_DIV(object->x, 256);
    s32 y = IWRAM_DIV(object->y, 256);
    s32 z = IWRAM_DIV(object->z, 256);
    s32 otherX = IWRAM_DIV(other->x, 256);
    s32 otherY = IWRAM_DIV(other->y, 256);
    s32 otherZ = IWRAM_DIV(other->z, 256);

    if (x - bounds[0] <= otherX && x + bounds[1] >= otherX && y - bounds[3] <= otherY
        && y + bounds[2] >= otherY && z - bounds[5] <= otherZ && z + bounds[4] >= otherZ) {
        return TRUE;
    }

    return FALSE;
}

s32 sub_813B138(FieldObject* object, FieldObject* other) {
    s32 x = object->x - other->x;
    s32 y = object->y - other->y;
    s32 z = (object->z + object->height) - (other->z + other->height);

    return IWRAM_SQRT(x * x + y * y + z * z);
}

s32 sub_813B178(FieldObject* object, FieldObject* other) {
    s32 x = object->x - other->x;
    s32 y = object->y - other->y;

    return IWRAM_SQRT(x * x + y * y);
}

void sub_813B1A4(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    if (--object->script.field_17A == 0) {
        object->script.field_17E_0 = 1;
        object->script.field_17E_1 = 0;
        handlers->functions[0] = object->script.handlers.functions[3];
        handlers->functions[0](fieldManager, object, handlers);
    }
}

void sub_813B1E8(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEvent* script = &object->script;

    if (--script->field_17A == 0) {
        script->field_17E_0 = 1;
        script->field_17E_1 = 0;
        handlers->functions[0] = script->handlers.functions[3];
    }
}

void sub_813B224(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEvent* script = &object->script;
    FieldObject* target = fieldManager->leader;
    s32 x = target->x - object->x;
    s32 y = target->y - object->y;

    object->angle = x | y ? (sub_80E9594(x, y) + 0x10u) >> 8 : 0xFF;
    sub_813A284(object, target->x, target->y, (s16)object->field_23E, FALSE);
    script->field_184 = object->x;
    script->field_188 = object->y;
    object->field_214_0 = 3;
    handlers->functions[0] = sub_813B9B4;
}

void sub_813B2C0(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    sub_813AF94(object, sub_813A5C8);
    handlers->functions[0] = sub_813BA0C;
}

void sub_813B2E0(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    sub_813AF94(object, sub_813A5C8);
    handlers->functions[0] = sub_813BA80;
}

void sub_813B300(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    sub_813AF94(object, sub_813A818);
    handlers->functions[0] = sub_813BAF0;
}

void sub_813B320(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    sub_813AF94(object, sub_813A5C8);
    handlers->functions[0] = sub_813BAF0;
}

void sub_813B340(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    sub_813AF94(object, sub_813A818);
    handlers->functions[0] = sub_813BB60;
}

void sub_813B360(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    sub_813AF94(object, sub_813A5C8);
    handlers->functions[0] = sub_813BB60;
}

void sub_813B380(FieldManager* fieldManager, FieldObject* object) {
    object->script.handlers.functions[0](fieldManager, object, &object->script.handlers);
}

void sub_813B394(FieldObject* object, s32 z, u16 speed, bool relative, s32 height) {
    if (relative) {
        z += object->z + object->height;
    }

    object->field_2D4 = z;
    object->field_2C4 = object->z + object->height;
    object->field_2C8 = height;
    object->script.field_168 = object->field_2D4 - object->field_2C4;
    object->field_2DC = speed;

    s32 total = speed + object->script.field_168 * 2;
    object->gravity = -IWRAM_DIV(-speed * speed + total / 2, total);

    if (object->gravity == 0) {
        object->gravity = 1;
    }
}

bool8 sub_813B428(FieldObject* object) {
    object->height += object->velocityZ;

    if (object->height <= 0) {
        return FALSE;
    }

    object->velocityZ -= object->gravity;
    return TRUE;
}

void sub_813B458(FieldObject* object, s32 velocityZ, s32 gravity) {
    object->velocityZ = velocityZ;
    object->gravity = gravity;
}

static inline bool sub_813B478(FieldObject* object) {
    if (object->field_2DE == 0) {
        return FALSE;
    }

    object->x += object->velocityX;
    object->y += object->velocityY;
    return --object->field_2DE != 0;
}

bool8 sub_813B474(FieldObject* object) {
    return sub_813B478(object);
}

bool8 sub_813B4C4(FieldObject* object) {
    return sub_813B478(object);
}

bool8 sub_813B514(FieldObject* object) {
    return sub_813B478(object);
}

bool8 sub_813B564(FieldObject* object) {
    return sub_813B478(object);
}

bool8 sub_813B5B4(FieldObject* object) {
    if (object->field_2DE == 0) {
        return FALSE;
    }

    object->x += object->velocityX;
    object->y += object->velocityY;
    object->height += object->field_2DC;
    return --object->field_2DE != 0;
}

bool8 sub_813B614(FieldObject* object) {
    if (object->field_2DE == 0) {
        return FALSE;
    }

    object->height += object->field_2DC;
    return --object->field_2DE != 0;
}

bool8 sub_813B650(FieldObject* object) {
    if (object->field_2DE == 0) {
        return FALSE;
    }

    object->x += object->velocityX;
    object->y += object->velocityY;
    return --object->field_2DE != 0;
}

bool8 sub_813B6A0(FieldObject* object) {
    if (object->field_2DE == 0) {
        return FALSE;
    }

    object->height += object->field_2DC;
    return --object->field_2DE != 0;
}

void sub_813B6DC(FieldObject* object, s32 z, u16 time, bool relative) {
    if (relative) {
        z += object->z + object->height;
    }

    object->field_2DE = time;
    object->field_2C4 = object->z + object->height;
    object->field_2D4 = z;

    z -= object->field_2C4;
    object->field_2DC = IWRAM_DIV(z, time);
}

bool8 sub_813B748(FieldObject* object) {
    if (object->field_2DE == 0) {
        return FALSE;
    }

    object->x += object->velocityX;
    object->y += object->velocityY;
    return --object->field_2DE != 0;
}

void sub_813B798(FieldObject* object, s32 x, s32 y, u16 time, bool relative) {
    if (relative) {
        x += object->x;
        y += object->y;
    }

    object->field_2DE = time;
    object->field_2BC = object->x;
    object->field_2C0 = object->y;
    object->field_2CC = x;
    object->field_2D0 = y;

    x -= object->x;
    y -= object->y;
    object->velocityX = IWRAM_DIV(x, time);
    object->velocityY = IWRAM_DIV(y, time);
}

bool8 sub_813B844(FieldObject* object, FieldObject* other) {
    s32 bottom = object->z + object->height;
    s32 otherBottom = other->z + other->height;
    u16 height = object->field_274;
    u16 otherHeight = other->field_274;

    return bottom + height >= otherBottom && bottom <= otherBottom + otherHeight;
}

bool8 sub_813B878(FieldObject* object, FieldObject* other) {
    return object->y >= other->y - other->field_276 && object->y - object->field_276 <= other->y;
}

bool8 sub_813B8A8(FieldObject* object, FieldObject* other) {
    u16 radius = IWRAM_DIV(object->field_272, 2);
    u16 otherRadius = IWRAM_DIV(other->field_272, 2);

    return object->x + radius >= other->x - otherRadius && object->x - radius <= other->x + otherRadius;
}

u8 sub_813B920(FieldManager* fieldManager, s32 x, s32 y, s32 z, s32 height, u8 arg5, u16* arg6) {
    int floor;
    int ceiling;
    int top;
    Coldef* coldef =
        sub_803FBA4(fieldManager->field_304, x, y, &floor, &ceiling, &top, TRUE, arg5 != 0);

    if (arg6 && (coldef->floorType == 1 || coldef->floorType == 6)) {
        *arg6 |= 1;
    }

    if (!coldef->solid) {
        if (z <= ceiling) {
            if (z >= floor && z + height < ceiling) {
                return FALSE;
            }
        } else if ((z >= top && ceiling >= 0) || (z >= floor && ceiling == -1)) {
            return FALSE;
        }
    }

    return TRUE;
}

void sub_813B9B4(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    if (!sub_813B478(object)) {
        handlers->functions[0] = handlers->functions[2];
    }
}

void sub_813BA0C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    if (sub_8139F08(fieldManager, object, 0) != -1) {
        handlers->functions[0] = sub_813B224;
    } else if (!sub_813B478(object)) {
        handlers->functions[0] = handlers->functions[1];
    }
}

void sub_813BA80(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    if (sub_8139F08(fieldManager, object, 0) != -1) {
        handlers->functions[0] = handlers->functions[2];
    } else if (!sub_813B478(object)) {
        handlers->functions[0] = handlers->functions[1];
    }
}

void sub_813BAF0(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    if (sub_8139E88(fieldManager, object, 0) != -1) {
        handlers->functions[0] = handlers->functions[2];
    } else if (!sub_813B478(object)) {
        handlers->functions[0] = handlers->functions[1];
    }
}

void sub_813BB60(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    if (!sub_813B478(object)) {
        handlers->functions[0] = handlers->functions[1];
    }
}

void sub_813BBB8(s32* vector, s32* result) {
    s32 length = IWRAM_SQRT(vector[0] * vector[0] + vector[1] * vector[1] + vector[2] * vector[2]);

    result[0] = (vector[0] << 8) / length;
    result[1] = (vector[1] << 8) / length;
    result[2] = (vector[2] << 8) / length;
}

void sub_813BC14(s32* vector, s32* result) {
    s32 length = IWRAM_SQRT(vector[0] * vector[0] + vector[1] * vector[1]);

    result[0] = (vector[0] << 8) / length;
    result[1] = (vector[1] << 8) / length;
}

void sub_813BC58(s32* vector, s32* result) {
    result[0] = vector[0] << 8;
    result[1] = vector[1] << 8;
    result[2] = vector[2] << 8;
}

void sub_813BC6C(s32* vector, s32* result) {
    result[0] = vector[0] << 8;
    result[1] = vector[1] << 8;
}

void sub_813BC7C(s32* vector, s32* result) {
    result[0] = IWRAM_DIV(vector[0], 256);
    result[1] = IWRAM_DIV(vector[1], 256);
    result[2] = IWRAM_DIV(vector[2], 256);
}

void sub_813BCE4(s32* vector, s32* result) {
    result[0] = IWRAM_DIV(vector[0], 256);
    result[1] = IWRAM_DIV(vector[1], 256);
}

void sub_813BD38(s32* vector, s32* result) {
    s32 length = IWRAM_SQRT(vector[0] * vector[0] + vector[1] * vector[1] + vector[2] * vector[2]);

    result[0] = IWRAM_DIV(vector[0], length);
    result[1] = IWRAM_DIV(vector[1], length);
    result[2] = IWRAM_DIV(vector[2], length);
}

void sub_813BDC4(s32* vector, s32* result) {
    s32 length = IWRAM_SQRT(vector[0] * vector[0] + vector[1] * vector[1]);

    result[0] = IWRAM_DIV(vector[0], length);
    result[1] = IWRAM_DIV(vector[1], length);
}

s32 sub_813BE2C(s32* vector) {
    return IWRAM_SQRT(vector[0] * vector[0] + vector[1] * vector[1] + vector[2] * vector[2]);
}

s32 sub_813BE60(s32* vector) {
    return IWRAM_SQRT(vector[0] * vector[0] + vector[1] * vector[1]);
}

void sub_813BE88(s32* vector, s32* other, s32* result) {
    result[0] = vector[1] * other[2] - vector[2] * other[1];
    result[1] = vector[2] * other[0] - vector[0] * other[2];
    result[2] = vector[0] * other[1] - vector[1] * other[0];
}

s32 sub_813BEBC(s32* vector, s32* other) {
    return vector[0] * other[0] + vector[1] * other[1] + vector[2] * other[2];
}

s32 sub_813BEDC(s32* vector, s32* other) {
    return vector[0] * other[0] + vector[1] * other[1];
}

void sub_813BEF0(s32* vector, s32 factor, s32* result) {
    result[0] = vector[0] * factor;
    result[1] = vector[1] * factor;
    result[2] = vector[2] * factor;
}

void sub_813BF04(s32* vector, s32 factor, s32* result) {
    result[0] = vector[0] * factor;
    result[1] = vector[1] * factor;
}

void sub_813BF14(s32* vector, s32* other, s32* result) {
    result[0] = vector[0] - other[0];
    result[1] = vector[1] - other[1];
    result[2] = vector[2] - other[2];
}

void sub_813BF34(s32* vector, s32* other, s32* result) {
    result[0] = vector[0] - other[0];
    result[1] = vector[1] - other[1];
}

void sub_813BF4C(s32* vector, s32* other, s32* result) {
    result[0] = vector[0] + other[0];
    result[1] = vector[1] + other[1];
    result[2] = vector[2] + other[2];
}

void sub_813BF6C(s32* vector, s32* other, s32* result) {
    result[0] = vector[0] + other[0];
    result[1] = vector[1] + other[1];
}

void sub_813BF84(s32 x, s32 y, s32 z, s32* result) {
    result[0] = x;
    result[1] = y;
    result[2] = z;
}

void sub_813BF8C(s32 x, s32 y, s32* result) {
    result[0] = x;
    result[1] = y;
}

void sub_813BF94(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    u8 brother;

    if (!sub_80FBD44(fieldManager, &brother)) {
        handlers->functions[0] = sub_8139420;
        return;
    }

    s16 bounds[8];
    FieldObject* target = *(fieldManager->objects + brother);
    s8* data = (s8*)object->script.field_158[0];

    bounds[0] = data[0x1A] * 16;
    bounds[2] = data[0x1B] * 16;
    bounds[4] = data[0x1C] * 16;
    bounds[1] = data[0x1D] * 16;
    bounds[3] = data[0x1E] * 16;
    bounds[5] = data[0x1F] * 16;

    if (!sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
        handlers->functions[0] = sub_8139420;
        return;
    }

    handlers->functions[0] = sub_813C034;
    object->script.field_17E_0 = 0;
    object->script.field_17E_1 = 1;
}

void sub_813C034(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    u8 brother;

    if (!sub_80FBD44(fieldManager, &brother)) {
        handlers->functions[0] = sub_8139420;
        return;
    }

    s16 bounds[8];
    s32 vector[2];
    FieldObjectEvent* script = &object->script;
    FieldObject* target = *(fieldManager->objects + brother);

    sub_813C1C0(object, target, 0, vector);
    sub_813BCE4(vector, vector);

    s32 x = IWRAM_DIV(object->x, 256);
    s32 y = IWRAM_DIV(object->y, 256);
    bounds[0] = (vector[0] > 0 ? 0 : vector[0]) + x - 16;
    bounds[3] = (vector[1] > 0 ? 0 : vector[1]) + y - 16;
    bounds[1] = (vector[0] < 0 ? 0 : vector[0]) + x + 16;
    bounds[2] = (vector[1] < 0 ? 0 : vector[1]) + y + 16;

    if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
        u8 random = sub_81368C4(100);

        if (random > 90 && (random & 1)) {
            sub_813BC6C(vector, vector);
        } else if (vector[0]) {
            s32 speed = vector[0];
            speed <<= 8;

            if (!(sub_81368C4(2) & 1)) {
                speed = -speed;
            }

            vector[1] = speed;
            vector[0] = 0;
        } else {
            s32 speed = vector[1];
            speed <<= 8;

            if (!(sub_81368C4(2) & 1)) {
                speed = -speed;
            }

            vector[0] = speed;
            vector[1] = 0;
        }
    } else {
        sub_813BC6C(vector, vector);
    }

    sub_81378CC(object, 1, vector[0], vector[1]);
    handlers->functions[0] = sub_813980C;
    script->handlers.functions[1] = sub_813BF94;
}

void sub_813C1C0(FieldObject* object, FieldObject* other, u8 absolute, s32* result) {
    s32 x = other->x - object->x;
    s32 y = other->y - object->y;

    if (x && y) {
        s32 distanceX = x < 0 ? -x : x;
        s32 distanceY = y < 0 ? -y : y;

        if (distanceX > distanceY) {
            x = x > 0 ? 1 : -1;
            result[0] = (x << 8) * object->script.field_A8.values_81370C4.field_30[sub_81368C4(2)];
            result[1] = 0;
        } else if (distanceX < distanceY) {
            y = y > 0 ? 1 : -1;
            result[0] = 0;
            result[1] = (y << 8) * object->script.field_A8.values_81370C4.field_30[sub_81368C4(2)];
        } else {
            u8 random = sub_81368C4(2);

            if (random & 1) {
                x = x > 0 ? 1 : -1;
                result[0] = (x << 8) * object->script.field_A8.values_81370C4.field_30[random];
                result[1] = 0;
            } else {
                y = y > 0 ? 1 : -1;
                result[0] = 0;
                result[1] = (y << 8) * object->script.field_A8.values_81370C4.field_30[random];
            }
        }

        if (absolute) {
            result[0] = result[0] == 0 ? object->x : other->x;
            result[1] = result[1] == 0 ? object->y : other->y;
        }
    } else {
        if (x) {
            x = x > 0 ? 1 : -1;
            result[0] = (x << 8) * object->script.field_A8.values_81370C4.field_30[sub_81368C4(2)];
            result[1] = 0;
        } else if (y) {
            y = y > 0 ? 1 : -1;
            result[0] = 0;
            result[1] = (y << 8) * object->script.field_A8.values_81370C4.field_30[sub_81368C4(2)];
        }

        if (absolute) {
            result[0] += other->x;
            result[1] += other->y;
        }
    }
}

void sub_813C368(FieldManager* fieldManager, FieldObject* object) {
    object->sprite->hFlip = 1;
    object->field_214_0 = 4;
}

void sub_813C390(FieldManager* fieldManager, FieldObject* object) {
}

void sub_813C394(FieldManager* fieldManager, FieldObject* object) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    object->script.behavior = sub_813C480;
    object->field_214_0 = 4;
}

void sub_813C3C8(FieldManager* fieldManager, FieldObject* object) {
    sub_81387C8(object, 0);
    sub_8139030(object, 0);
    object->script.behavior = sub_813C484;
    object->script.handlers.functions[0] = sub_8139420;
    object->script.handlers.functions[1] = sub_813BF94;
    object->field_214_0 = 3;
}

void sub_813C420(FieldManager* fieldManager, FieldObject* object) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    sub_81387C8(object, 0);
    sub_8139030(object, 0);
    object->script.behavior = sub_813C498;
    object->script.handlers.functions[0] = sub_8139420;
    object->script.handlers.functions[1] = sub_8139420;
    object->field_214_0 = 3;
}

void sub_813C480(FieldManager* fieldManager, FieldObject* object) {
}

void sub_813C484(FieldManager* fieldManager, FieldObject* object) {
    object->script.handlers.functions[0](fieldManager, object, &object->script.handlers);
}

void sub_813C498(FieldManager* fieldManager, FieldObject* object) {
    object->script.handlers.functions[0](fieldManager, object, &object->script.handlers);
}

void sub_813C4AC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    u8 flag = 0;

    if (sub_8138C8C(fieldManager, object) == 1) {
        sub_81381D4(object);
    } else {
        flag = object->airFrames + 1 == 0;
    }

    if (object->field_2B5_3) {
        sub_8139200(object);
    } else {
        flag = object->airFrames + 1 == 0;
    }

    if (flag) {
        object->script.field_17A = object->script.field_A8.parameters.field_28[sub_81368C4(4)];
        object->script.field_17E_0 = 1;
        object->script.field_17E_1 = 0;

        if (object->script.field_17A) {
            object->field_214_0 = 0;
            handlers->functions[0] = sub_813B1E8;
            object->script.handlers.functions[3] = handlers->functions[1];
        } else {
            handlers->functions[0] = handlers->functions[1];
        }
    }
}

void sub_813C57C(FieldManager* fieldManager, FieldObject* object) {
    s16 bounds[8];
    u8 brother;

    object->script.handlers.functions[0](fieldManager, object, &object->script.handlers);

    if (object->script.field_17E_0) {
        FieldObjectEventA8* work = &object->script.field_A8;

        if (sub_80FBD44(fieldManager, &brother)) {
            FieldObject* target = *(fieldManager->objects + brother);

            bounds[0] = work->values_81370C4.field_3C;
            bounds[1] = work->values_81370C4.field_3E;
            bounds[2] = work->values_81370C4.field_3A;
            bounds[3] = work->values_81370C4.field_38;

            if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
                object->script.behavior = sub_813C69C;
            }
        }
    }
}

void sub_813C5FC(FieldManager* fieldManager, FieldObject* object) {
    s16 bounds[8];
    u8 brother;

    object->script.handlers.functions[0](fieldManager, object, &object->script.handlers);

    if (object->script.field_17E_0 && sub_80FBD44(fieldManager, &brother)) {
        s16* data = (s16*)object->script.field_158[1];
        FieldObject* target = *(fieldManager->objects + brother);

        bounds[0] = *data++ * 16 + 8;
        bounds[3] = *data++ * 16 + 8;
        bounds[1] = *data * 16 + 8;
        bounds[2] = data[1] * 16 + 8;

        if (!sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            object->script.behavior = sub_813C6E4;
        }
    }
}

void sub_813C69C(FieldManager* fieldManager, FieldObject* object) {
    sub_81387C8(object, 21);
    sub_8138FF0(object, 40);
    object->script.behavior = sub_813C5FC;
    object->script.handlers.functions[0] = sub_813C810;
    object->script.handlers.functions[1] = sub_813C810;
    object->script.behavior(fieldManager, object);
}

void sub_813C6E4(FieldManager* fieldManager, FieldObject* object) {
    sub_81387C8(object, 0);
    sub_8139030(object, 0);
    object->script.behavior = sub_813C57C;
    object->script.handlers.functions[0] = sub_813C758;
    object->script.handlers.functions[1] = sub_813C758;
    object->script.behavior(fieldManager, object);
}

void sub_813C72C(FieldManager* fieldManager, FieldObject* object) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    object->field_2B6_6 = 1;
    sub_813C6E4(fieldManager, object);
}

void sub_813C758(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    object->field_214_0 = 4;
    sub_81370C4(object, sub_81386C0(fieldManager, object));
    sub_81378CC(object, 1, object->script.field_160 << 8, object->script.field_162 << 8);
    sub_813805C(object);
    sub_81381D4(object);
    sub_8139200(object);
    object->script.field_17E_0 = 0;
    object->script.field_17E_1 = 1;
    handlers->functions[0] = sub_813C4AC;
}

void sub_813C7D8(FieldManager* fieldManager, FieldObject* object) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    object->script.field_A8.values_81370C4.field_36 = 1;
    object->field_2B6_6 = 1;
    sub_813C88C(fieldManager, object);
}

void sub_813C810(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    object->field_214_0 = 4;
    sub_8137550(object, sub_8138F64(fieldManager, 0xFF));
    sub_81378CC(object, 1, object->script.field_160 << 8, object->script.field_162 << 8);
    sub_813805C(object);
    sub_81381D4(object);
    sub_8139200(object);
    object->script.field_17E_0 = 0;
    object->script.field_17E_1 = 1;
    handlers->functions[0] = sub_813C4AC;
}

void sub_813C88C(FieldManager* fieldManager, FieldObject* object) {
    sub_81387C8(object, 0);
    sub_8139030(object, 0);
    object->script.behavior = sub_813B380;
    object->script.handlers.functions[0] = sub_813C758;
    object->script.handlers.functions[1] = sub_813C758;
    object->script.behavior(fieldManager, object);
}

void sub_813C8D4(FieldManager* fieldManager, FieldObject* object) {
    u8 brother;

    object->script.handlers.functions[0](fieldManager, object, &object->script.handlers);

    if (object->script.field_17C == 0) {
        if (sub_80FBD44(fieldManager, &brother)) {
            s16 bounds[8];
            s8* data = (s8*)object->script.field_158[0];
            FieldObject* target = *(fieldManager->objects + brother);

            bounds[0] = data[0x18] * 16;
            bounds[2] = data[0x19] * 16;
            bounds[4] = data[0x1A] * 16;
            bounds[1] = data[0x1B] * 16;
            bounds[3] = data[0x1C] * 16;
            bounds[5] = data[0x1D] * 16;

            if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
                object->script.behavior = sub_813D7F8;
                object->script.field_144 = sub_813C988;
            }
        }
    } else {
        object->script.field_17C--;
    }
}

void sub_813C988(FieldManager* fieldManager, FieldObject* object) {
    FieldObjectEvent* script = &object->script;
    u8 brother;

    if (!sub_80FBD44(fieldManager, &brother)) {
        brother = fieldManager->leadingBrother;
    }

    FieldObject* target = *(fieldManager->objects + brother);
    s32 x = target->x - object->x;
    s32 y = target->y - object->y;
    u16 direction;

    if (x | y) {
        direction = (sub_80E9594(x, y) + 0x1000) >> 13 & 7;
    } else {
        direction = 0xFFFF;
    }

    if (direction != object->direction) {
        object->sub_80478AC(direction);
    }

    FieldObjectBehaviorHandlers* handlers = &script->handlers;
    handlers->functions[0](fieldManager, object, handlers);

    if (script->field_17E_0) {
        s16 bounds[8];
        s8* data = (s8*)script->field_158[0] + 0x30;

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
            handlers->functions[0] = sub_81392F4;
            script->handlers.functions[1] = sub_81392F4;
        } else {
            script->behavior = sub_813D850;
        }
    }
}

void sub_813CAEC(FieldManager* fieldManager, FieldObject* object) {
    u8 brother;

    object->script.handlers.functions[0](fieldManager, object, &object->script.handlers);

    if (object->script.field_17C == 0) {
        if (sub_80FBD44(fieldManager, &brother)) {
            s16 bounds[8];
            s16* area = (s16*)object->script.field_158[1];
            FieldObject* target = *(fieldManager->objects + brother);

            bounds[0] = area[4] * 16 + 8;
            bounds[3] = area[5] * 16 + 8;
            bounds[1] = area[6] * 16 + 8;
            bounds[2] = area[7] * 16 + 8;

            if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
                s8* data = (s8*)object->script.field_158[0];

                bounds[0] = data[0x18] * 16;
                bounds[2] = data[0x19] * 16;
                bounds[4] = data[0x1A] * 16;
                bounds[1] = data[0x1B] * 16;
                bounds[3] = data[0x1C] * 16;
                bounds[5] = data[0x1D] * 16;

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

void sub_813CBEC(FieldManager* fieldManager, FieldObject* object) {
    FieldObjectEvent* script = &object->script;
    u8 brother;

    if (!sub_80FBD44(fieldManager, &brother)) {
        brother = fieldManager->leadingBrother;
    }

    FieldObject* target = *(fieldManager->objects + brother);
    s32 x = target->x - object->x;
    s32 y = target->y - object->y;
    u16 direction;

    if (x | y) {
        direction = (sub_80E9594(x, y) + 0x1000) >> 13 & 7;
    } else {
        direction = 0xFFFF;
    }

    if (direction != object->direction) {
        object->sub_80478AC(direction);
    }

    FieldObjectBehaviorHandlers* handlers = &script->handlers;
    handlers->functions[0](fieldManager, object, handlers);

    if (script->field_17E_0) {
        s16 bounds[8];
        s16* area = (s16*)script->field_158[1];
        target = *(fieldManager->objects + brother);

        bounds[0] = area[4] * 16 + 8;
        bounds[3] = area[5] * 16 + 8;
        bounds[1] = area[6] * 16 + 8;
        bounds[2] = area[7] * 16 + 8;
        object->field_214_0 = 3;

        if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            s8* data = (s8*)script->field_158[0];

            bounds[0] = data[0x30] * 16;
            bounds[2] = data[0x31] * 16;
            bounds[4] = data[0x32] * 16;
            bounds[1] = data[0x33] * 16;
            bounds[3] = data[0x34] * 16;
            bounds[5] = data[0x35] * 16;

            if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
                script->behavior = sub_813D778;
                script->field_144 = sub_813D6FC;
                handlers->functions[0] = sub_81392F4;
                script->handlers.functions[1] = sub_81392F4;
                return;
            }
        }

        script->behavior = sub_813D6FC;
    }
}

void sub_813CDB8(FieldManager* fieldManager, FieldObject* object) {
    FieldObjectBehaviorHandlers* handlers = &object->script.handlers;
    u8 brother;

    handlers->functions[0](fieldManager, object, handlers);

    if (object->script.field_17C == 0) {
        if (sub_80FBD44(fieldManager, &brother)) {
            s16 bounds[8];
            FieldObject* target = *(fieldManager->objects + brother);
            s8* data = (s8*)object->script.field_158[0];

            bounds[0] = data[0x18] * 16;
            bounds[2] = data[0x19] * 16;
            bounds[4] = data[0x1A] * 16;
            bounds[1] = data[0x1B] * 16;
            bounds[3] = data[0x1C] * 16;
            bounds[5] = data[0x1D] * 16;

            if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
                object->script.field_17E_0 = 0;
                object->script.field_17E_1 = 1;
                object->script.behavior = sub_813939C;
                object->script.field_144 = sub_813D048;
                handlers->functions[0] = sub_813CE8C;
            }
        }
    } else {
        object->script.field_17C--;
    }
}

void sub_813CE8C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObject* other = ((FieldMonster*)object)->field_344;
    FieldObjectEvent* script = &other->script;
    FieldObjectEventA8* work = &script->field_A8;
    u16 index = sub_81368C4(4);

    object->field_20C_10 = 0;
    other->sub_8047154(8, object->direction >> 1);
    other->sub_804790C(work->parameters.field_8[index]);
    other->sub_804794C(work->parameters.field_0[index]);
    other->sub_804776C(1);
    other->setSpriteActive(1);
    other->field_214_0 = 1;
    other->field_210_3 = 0;
    other->field_20C_11 = 0;
    other->field_20C_13 = 0;
    other->field_20C_14 = 0;

    s32 x = object->x;
    s32 y = object->y;
    s32 z = object->z + object->height + 0x600;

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

    other->sub_8047F60(x, y, z, 1, 0);
    object->sub_8047154((object->direction >> 1) + 4, 0);
    object->field_214_0 = 1;
    script->field_17A = work->parameters.field_28[index];

    if (script->field_17A) {
        handlers->functions[0] = sub_813915C;
        ((FieldMonster*)object)->field_344->script.handlers.functions[3] = sub_813D0F0;
    } else {
        script->behavior = script->field_144;
        script->behavior(fieldManager, object);
    }
}

void sub_813D048(FieldManager* fieldManager, FieldObject* object) {
    FieldObject* other = ((FieldMonster*)object)->field_344;

    sub_8138F64(fieldManager, 0xFF);

    if (sub_813A068(fieldManager, other, other->x, other->y, other->z + other->height, 1, NULL)) {
        other->setSpriteActive(0);
        other->sub_804776C(0);
        object->field_214_0 = 3;
        object->sub_8047154(object->direction >> 1, 0);
        object->script.behavior = sub_813D64C;
    } else {
        sub_813D0F0(fieldManager, object, &object->script.handlers);
        object->script.behavior = sub_813939C;
        object->script.field_144 = sub_813D64C;
    }
}

void sub_813D0F0(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObject* other = ((FieldMonster*)object)->field_344;
    FieldObject* target = sub_8138F64(fieldManager, 0xFF);
    s32 distance = IWRAM_SQRT((target->x - other->x) / 4 * (target->x - other->x) / 4
                              + (target->y - other->y) / 4 * (target->y - other->y) / 4);
    //! Possible fake match: y holds the range first
    s32 y = other->script.field_A8.values_81370C4.field_30[sub_81368C4(2)];
    s32 x = ((target->x - other->x) << 6) / distance * y + other->x;
    y = ((target->y - other->y) << 6) / distance * y + other->y;

    sub_8137BB0(other, 0, x, y);
    sub_8138364(other);
    other->field_20C_11 = 1;
    other->field_20C_15 = 1;
    object->script.field_17E_0 = 0;
    object->script.field_17E_1 = 1;
    handlers->functions[0] = sub_813D204;
}

void sub_813D204(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObject* other = ((FieldMonster*)object)->field_344;

    if (other->field_24_11) {
        other->field_2D8 += other->gravity;
        other->field_2D8 *= -1;
        other->field_20C_11 = 0;
    }

    if (sub_8138C8C(fieldManager, other) == 1) {
        sub_8138364(other);
    } else {
        handlers->functions[0] = sub_813D5B8;
        other->field_20C_18 = 0;
    }
}

void sub_813D284(FieldManager* fieldManager, FieldObject* object) {
    FieldObjectBehaviorHandlers* handlers = &object->script.handlers;
    u8 brother;

    handlers->functions[0](fieldManager, object, handlers);

    if (object->script.field_17C == 0) {
        if (sub_80FBD44(fieldManager, &brother)) {
            s16 bounds[8];
            FieldObject* target = *(fieldManager->objects + brother);
            s16* area = (s16*)object->script.field_158[1];

            bounds[0] = area[4] * 16 + 8;
            bounds[3] = area[5] * 16 + 8;
            bounds[1] = area[6] * 16 + 8;
            bounds[2] = area[7] * 16 + 8;

            if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
                s8* data = (s8*)object->script.field_158[0];

                bounds[0] = data[0x18] * 16;
                bounds[2] = data[0x19] * 16;
                bounds[4] = data[0x1A] * 16;
                bounds[1] = data[0x1B] * 16;
                bounds[3] = data[0x1C] * 16;
                bounds[5] = data[0x1D] * 16;

                if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
                    object->script.field_17E_0 = 0;
                    object->script.field_17E_1 = 1;
                    object->script.behavior = sub_813939C;
                    object->script.field_144 = sub_813D3A0;
                    handlers->functions[0] = sub_813CE8C;
                }
            }
        }
    } else {
        object->script.field_17C--;
    }
}

void sub_813D3A0(FieldManager* fieldManager, FieldObject* object) {
    FieldObjectEvent* script = &object->script;
    FieldObject* other = ((FieldMonster*)object)->field_344;
    u8 brother;

    sub_8138F64(fieldManager, 0xFF);

    if (!sub_813A068(fieldManager, other, other->x, other->y, other->z + other->height, 1, NULL)
        && sub_80FBD44(fieldManager, &brother)) {
        s16 bounds[8];
        FieldObject* target = *(fieldManager->objects + brother);
        s16* area = (s16*)script->field_158[1];

        bounds[0] = area[4] * 16 + 8;
        bounds[3] = area[5] * 16 + 8;
        bounds[1] = area[6] * 16 + 8;
        bounds[2] = area[7] * 16 + 8;

        if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            s8* data = (s8*)script->field_158[0];

            bounds[0] = data[0x18] * 16;
            bounds[2] = data[0x19] * 16;
            bounds[4] = data[0x1A] * 16;
            bounds[1] = data[0x1B] * 16;
            bounds[3] = data[0x1C] * 16;
            bounds[5] = data[0x1D] * 16;

            if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
                sub_813D0F0(fieldManager, object, &script->handlers);
                script->behavior = sub_813939C;
                script->field_144 = sub_813D514;
                return;
            }
        }
    }

    other->setSpriteActive(0);
    other->sub_804776C(0);
    object->field_214_0 = 3;
    object->sub_8047154(object->direction >> 1, 0);
    script->behavior = sub_813D514;
}

void sub_813D514(FieldManager* fieldManager, FieldObject* object) {
    sub_8138944(object, 0);
    sub_8139030(object, 0);
    sub_8138FD4(object, 11);
    sub_8138944(((FieldMonster*)object)->field_344, 15);
    object->script.behavior = sub_813D284;
    object->script.handlers.functions[0] = sub_8139420;
    object->script.handlers.functions[1] = sub_8139420;
    object->script.behavior(fieldManager, object);
}

void sub_813D570(FieldManager* fieldManager, FieldObject* object) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    ((FieldMonster*)object)->field_344->field_20C_10 = 0;
    object->field_2B6_6 = 1;
    sub_813D514(fieldManager, object);
}

void sub_813D5B8(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObject* other = ((FieldMonster*)object)->field_344;

    if (other->sprite->frame == object->direction >> 1) {
        object->field_20C_10 = 1;
        other->setSpriteActive(0);
        other->sub_804776C(0);
        other->field_20C_15 = 0;
        object->field_214_0 = 3;
        object->sub_8047154(object->direction >> 1, 0);
        object->script.field_17E_0 = 1;
        object->script.field_17E_1 = 0;
    }
}

void sub_813D64C(FieldManager* fieldManager, FieldObject* object) {
    sub_8138944(object, 0);
    sub_8139030(object, 0);
    sub_8138FD4(object, 11);
    sub_8138944(((FieldMonster*)object)->field_344, 15);
    object->script.behavior = sub_813CDB8;
    object->script.handlers.functions[0] = sub_8139420;
    object->script.handlers.functions[1] = sub_8139420;
    object->script.behavior(fieldManager, object);
}

void sub_813D6A8(FieldManager* fieldManager, FieldObject* object) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    ((FieldMonster*)object)->field_344->field_20C_10 = 0;
    ((FieldMonster*)object)->field_344->field_20C_11 = 1;
    object->field_2B6_6 = 1;
    sub_813D64C(fieldManager, object);
}

void sub_813D6FC(FieldManager* fieldManager, FieldObject* object) {
    sub_8138944(object, 0);
    sub_8139030(object, 0);
    sub_8138FD4(object, 11);
    object->script.behavior = sub_813CAEC;
    object->script.handlers.functions[0] = sub_8139420;
    object->script.handlers.functions[1] = sub_8139420;
    object->script.behavior(fieldManager, object);
}

void sub_813D74C(FieldManager* fieldManager, FieldObject* object) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    object->field_2B6_6 = 1;
    sub_813D6FC(fieldManager, object);
}

void sub_813D778(FieldManager* fieldManager, FieldObject* object) {
    FieldObjectBehaviorHandlers* handlers = &object->script.handlers;

    handlers->functions[0](fieldManager, object, handlers);

    if (object->script.field_17E_0) {
        if (sub_81368C4(100) < ((s16*)object->script.field_158[0])[27]) {
            sub_8139070(object, 28);
            handlers->functions[0] = sub_8136C3C;
            object->script.handlers.functions[1] = sub_8136C3C;
            object->script.behavior = sub_813D8CC;
        } else {
            object->script.behavior = object->script.field_144;
        }
    }
}

void sub_813D7F8(FieldManager* fieldManager, FieldObject* object) {
    sub_8138944(object, 15);
    object->script.behavior = object->script.field_144;
    object->script.handlers.functions[0] = sub_8136D00;
    object->script.handlers.functions[1] = sub_8136D00;
    object->field_214_0 = 1;
    object->script.behavior(fieldManager, object);
}

void sub_813D850(FieldManager* fieldManager, FieldObject* object) {
    sub_8138944(object, 0);
    sub_8139030(object, 0);
    sub_8138FD4(object, 11);
    object->script.behavior = sub_813C8D4;
    object->script.handlers.functions[0] = sub_8139420;
    object->script.handlers.functions[1] = sub_8139420;
    object->script.behavior(fieldManager, object);
}

void sub_813D8A0(FieldManager* fieldManager, FieldObject* object) {
    ((FieldMonster*)object)->field_33E_4 = 1;
    object->field_2B6_6 = 1;
    sub_813D850(fieldManager, object);
}

void sub_813D8CC(FieldManager* fieldManager, FieldObject* object) {
    FieldObjectBehaviorHandlers* handlers = &object->script.handlers;

    handlers->functions[0](fieldManager, object, handlers);

    if (object->script.field_17E_0) {
        sub_8138944(object, 32);
        handlers->functions[0] = sub_8136EFC;
        object->script.handlers.functions[1] = sub_8136EFC;
        object->script.behavior = sub_813939C;
    }
}

void sub_813D91C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    s16 bounds[8];
    u8 brother;

    if (!sub_80FBD44(fieldManager, &brother)) {
        handlers->functions[0] = sub_8139420;
        return;
    }

    FieldObject* target = *(fieldManager->objects + brother);

    CpuFill16(0, bounds, sizeof(bounds));
    bounds[0] = object->x - 0x2000;
    bounds[3] = object->y - 0x2000;
    bounds[1] = object->x + 0x2000;
    bounds[2] = object->y + 0x2000;

    if (!sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
        handlers->functions[0] = sub_8139420;
        return;
    }

    handlers->functions[0] = sub_813DF58;
    object->field_239 = 127;
    object->script.field_17C = 120;
    object->script.field_17E_0 = 0;
    object->script.field_17E_1 = 1;
}

void sub_813D9D4(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    s16* area = (s16*)object->script.field_158[1];
    u8 brother;

    if (sub_80FBD44(fieldManager, &brother)) {
        s16 bounds[8];
        FieldObject* target = *(fieldManager->objects + brother);

        bounds[0] = *area++ * 16 + 8;
        bounds[3] = *area++ * 16 + 8;
        bounds[1] = *area++ * 16 + 8;
        bounds[2] = *area * 16 + 8;

        if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            handlers->functions[0] = sub_813DA64;
            object->script.field_17E_0 = 0;
            object->script.field_17E_1 = 1;
        }
    }
}

void sub_813DA64(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEvent* script = &object->script;
    u16 flags;
    int floor;
    int ceiling;
    int top;

    sub_813774C(object, sub_8138F64(fieldManager, 0xFF));
    flags = 0;

    s32 x = ((script->field_160 << 8) - object->x) / 4;
    s32 y = ((script->field_162 << 8) - object->y) / 4;

    script->field_174 = IWRAM_SQRT(x * x + y * y) * 4;
    script->field_17A = script->field_A8.parameters.field_28[script->field_178];
    object->x = script->field_160 << 8;
    object->y = script->field_162 << 8;
    object->z = -1;
    object->height = 0;
    sub_803FBA4(fieldManager->field_304, object->x, object->y, &floor, &ceiling, &top, FALSE, TRUE);
    object->z = floor;

    if (!sub_813A068(fieldManager, object, object->x, object->y, object->z + object->height, 1, &flags)
        && !(u8)object->method13() && !(flags & 1)
        && !sub_8138E28(fieldManager, object, object->x, object->y, object->z + object->height)) {
        object->sub_8047154(12, 0);
        object->field_214_0 = 1;
        object->sprite->animationEndAction = 1;
        object->setSpriteActive(1);
        object->FieldObject::method15(1);
        object->field_214_24 = 1;
        object->field_20C_18 = 1;
        handlers->functions[0] = sub_813DC54;
    } else if (script->field_17A) {
        handlers->functions[0] = sub_813B1E8;
    } else {
        handlers->functions[0] = handlers->functions[1];
        script->field_17E_0 = 1;
        script->field_17E_1 = 0;
    }
}

void sub_813DC54(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    struct Sprite* sprite = object->sprite;

    if (sprite->animationComplete) {
        FieldObjectEvent* script = &object->script;
        FieldObject* target = sub_8138F64(fieldManager, 0xFF);
        s32 x = target->x - object->x;
        s32 y = target->y - object->y;

        object->direction = x | y ? (sub_80E9594(x, y) + 0x1000) >> 13 & 7 : -1;
        object->sub_8047154(object->direction >> 1, 0);
        object->blocksBrothers = 1;
        object->collidesWithBrothers = 1;
        object->field_20C_7 = 1;
        object->field_210_4 = 1;
        sprite->animationEndAction = 1;
        sprite->animationComplete = 0;
        script->field_17C = 0;
        handlers->functions[0] = sub_813DD30;
        handlers->functions[0](fieldManager, object, handlers);
    }
}

void sub_813DD30(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    struct Sprite* sprite = object->sprite;

    if (object->script.field_17C == 0) {
        if (sprite->animationComplete) {
            object->sub_8047154((object->direction >> 1) + 4, 0);
            object->script.field_17C = object->script.field_A8.values_80EE26C.field_36[sub_81368C4(4)];
            sprite->animationComplete = 0;

            if (object->script.field_17C != 0) {
                sprite->animationEndAction = 0;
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
    sprite->animationEndAction = 1;
    sprite->animationComplete = 0;
    handlers->functions[0] = sub_813DE14;
    handlers->functions[0](fieldManager, object, handlers);
}

void sub_813DE14(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    struct Sprite* sprite = object->sprite;

    if (sprite->animationComplete) {
        sprite->animationEndAction = 1;
        object->field_20C_18 = 0;
        object->setSpriteActive(0);

        if (object->script.field_17A) {
            handlers->functions[0] = sub_813B1E8;
        } else {
            handlers->functions[0] = handlers->functions[1];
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

void sub_813DEE4(FieldManager* fieldManager, FieldObject* object) {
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

void sub_813DF58(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    if (--object->script.field_17C == 0) {
        object->field_239 = 127;
        handlers->functions[0] = sub_813DFF0;
    }
}

void sub_813DF88(FieldManager* fieldManager, FieldObject* object) {
    object->field_2B6_6 = 1;
    sub_813DFF8(fieldManager, object);
}

void sub_813DFA4(FieldManager* fieldManager, FieldObject* object) {
    sub_8138944(object, 0);
    sub_8138C20(object, 9);
    object->script.behavior = sub_813B380;
    object->script.handlers.functions[0] = sub_813D9D4;
    object->script.handlers.functions[1] = sub_813D9D4;
    object->script.handlers.functions[3] = sub_813D9D4;
    object->script.behavior(fieldManager, object);
}

void sub_813DFF0(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    object->y -= 0x40;
}

void sub_813DFF8(FieldManager* fieldManager, FieldObject* object) {
    sub_8138944(object, 0);
    sub_8138FA4(object, 11);
    sub_8139030(object, 0);

    void (*behavior)(FieldManager*, FieldObject*) = object->script.behavior = sub_81398C4;

    object->script.handlers.functions[0] = sub_8139420;
    object->script.handlers.functions[1] = sub_8139420;
    object->field_214_0 = 4;
    behavior(fieldManager, object);
}

static inline FieldObject* sub_813E0D6(FieldManager* fieldManager) {
    u8 brother;

    if (sub_80FBD44(fieldManager, &brother)) {
        return *(fieldManager->objects + brother);
    }

    return *(fieldManager->objects + fieldManager->field_208_1);
}

void sub_813E05C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEventA8* work = &object->script.field_A8;

    object->sprite->speed = *(work->parameters.field_8 + sub_81368C4(4));
    object->field_214_0 = 4;
    object->sprite->animationEndAction = 0;

    u16 speed = *(work->parameters.field_0 + sub_81368C4(4));
    u16 distance = *(work->values_81370C4.field_30 + sub_81368C4(2));
    FieldObject* target = sub_813E0D6(fieldManager);

    sub_813AA5C(fieldManager, object, target, distance, speed, work->parameters.field_40[0],
                work->parameters.field_40[1], 0x22, 0);
    handlers->functions[0] = sub_813E140;
}

void sub_813E140(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEvent* script = &object->script;
    FieldObjectEventA8* work = &object->script.field_A8;
    u16* data = (u16*)object->script.field_158[0];
    s16 bounds[8];
    FieldObject* target;

    if (object->script.field_17C == 0) {
        if (sub_8142D10(fieldManager, object, &target)) {
            if (((u16*)object->script.field_158[1])[4] == 0) {
                handlers->functions[0] = sub_813E20C;
                return;
            }

            sub_8139BB0(bounds, object, 0x12, 10);

            if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
                handlers->functions[0] = sub_813E20C;
                return;
            }
        }

        script->field_17C = data[13];
    } else {
        object->script.field_17C--;
    }

    if (!sub_813B4C4(object)) {
        script->field_17A = *(work->parameters.field_28 + sub_81368C4(4));
        handlers->functions[0] = sub_813B1E8;
        handlers->functions[3] = sub_813E05C;
    }
}

void sub_813E20C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    s8* data = (s8*)object->script.field_158[0];

    object->script.field_178 = sub_81368C4(4);
    object->sprite->speed = data[object->script.field_178 + 0x22];
    object->field_214_0 = 1;
    object->sprite->animationEndAction = 1;
    sprite_set_animation(object->sprite, 3, 0, NULL);
    sprite_update(object->sprite);
    object->sprite->animationEndAction = 1;
    handlers->functions[0] = sub_8142E28;
}

void sub_813E2A4(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    s8* data = (s8*)object->script.field_158[0];

    object->sprite->speed = data[object->script.field_178 + 0x22];
    object->field_214_0 = 1;
    object->sprite->animationEndAction = 0;
    sprite_set_animation(object->sprite, 4, 0, NULL);
    sprite_update(object->sprite);
    object->script.field_17A = data[object->script.field_178 + 0x26];
    handlers->functions[0] = sub_813B1E8;
    handlers->functions[3] = sub_8142DB0;
}

void sub_813E338(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    s32 x = object->script.field_184 - object->x;
    s32 y = object->script.field_188 - object->y;

    object->angle = x | y ? (sub_80E9594(x, y) + 0x10u) >> 8 : 0xFF;
    object->sprite->speed = data[script->field_178 + 0x36];
    object->field_214_0 = 4;
    object->sprite->animationEndAction = 0;

    object->sub_8047154(
        IWRAM_DIV(
            (script->field_184 - object->x) | (script->field_188 - object->y)
                ? (sub_80E9594(script->field_184 - object->x, script->field_188 - object->y) + 0x1000)
                          >> 13
                      & 7
                : -1,
            2),
        0);

    u16 speed = ((u16*)data)[script->field_178 + 29];

    sub_813A284(object, script->field_184, script->field_188, speed, FALSE);
    handlers->functions[0] = sub_8142D6C;
}

void sub_813E468(FieldManager* fieldManager, FieldObject* object) {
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
        object->script.handlers.functions[0] = sub_8142B88;
    } else {
        object->script.behavior = sub_813E504;
        object->script.handlers.functions[0] = sub_813E618;
    }
}

void sub_813E504(FieldManager* fieldManager, FieldObject* object) {
    u8* data = (u8*)object->script.field_158[0];
    FieldObjectBehaviorHandlers* handlers = &object->script.handlers;

    handlers->functions[0](fieldManager, object, handlers);

    if (handlers->functions[0] != sub_813F6CC && handlers->functions[0] != sub_8142C88
        && handlers->functions[0] != sub_813E7CC && handlers->functions[0] != sub_8142CF0
        && handlers->functions[0] != sub_813E974 && handlers->functions[0] != sub_813EBA8
        && handlers->functions[0] != sub_813F790 && handlers->functions[0] != sub_8142C18) {
        u8 amplitude = data[0x22];

        object->height =
            object->field_2EC - object->z + word_8198504[object->field_2F4 & 0xFF] / 64 * amplitude;
        object->field_2F4 =
            ((object->field_2F8 * object->sprite->speed + 8) / 16 + object->field_2F4) & 0xFF;

        u16 height = ((u16*)data)[18];
        u16 step = ((u16*)data)[19];
        s32 limit = height << 12;

        if (object->field_2EC - object->z > limit) {
            object->field_2EC -= step;

            if (object->field_2EC - object->z <= limit) {
                object->field_2EC = object->z + limit;
            }
        } else if (object->field_2EC - object->z < limit) {
            object->field_2EC += step;

            if (object->field_2EC - object->z >= limit) {
                object->field_2EC = object->z + limit;
            }
        }
    }
}

void sub_813E618(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEventA8* work = &object->script.field_A8;

    object->sprite->speed = *(work->parameters.field_8 + sub_81368C4(4));
    object->field_214_0 = 4;
    object->sprite->animationEndAction = 0;
    object->field_214_0 = 4;
    object->sub_8047154(byte_83A05EC[object->field_214_18 * 16 + object->direction + 8], 0);

    FieldObject* target = sub_813E0D6(fieldManager);
    u16 speed = *(work->parameters.field_0 + sub_81368C4(4));
    u16 distance = *(work->values_81370C4.field_30 + sub_81368C4(2));

    sub_813AA5C(fieldManager, object, target, distance, speed, work->parameters.field_40[0],
                work->parameters.field_40[1], 0x22, 0);
    handlers->functions[0] = sub_813E738;
}

void sub_813E738(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEvent* script = &object->script;
    FieldObjectEventA8* work = &object->script.field_A8;
    u16* data = (u16*)object->script.field_158[0];

    if (object->script.field_17C == 0) {
        if (sub_813F954(fieldManager, object)) {
            handlers->functions[0] = sub_813E7CC;
            return;
        }

        object->script.field_17C = data[13];
    } else {
        object->script.field_17C--;
    }

    if (!sub_813B564(object)) {
        script->field_17A = *(work->parameters.field_28 + sub_81368C4(4));
        handlers->functions[0] = sub_813B1E8;
        handlers->functions[3] = sub_813E618;
    }
}

void sub_813E7CC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    FieldObject* target = sub_813E0D6(fieldManager);

    script->field_178 = sub_81368C4(4);

    s32 z = ((u8*)script->field_158[0])[script->field_178 + 0x34];
    s32 targetZ = target->z + target->height;
    s32 objectZ = object->z + object->height;

    if (objectZ > targetZ) {
        z <<= 12;
    } else {
        z = targetZ + (z << 12) - objectZ;
    }

    sub_813A44C(object, 0, 0, z, ((u16*)script->field_158[0])[script->field_178 + 22], TRUE);

    if (abs(target->x - object->x) > abs(target->y - object->y)) {
        if (target->x - object->x >= 0) {
            object->direction = 2;
        } else {
            object->direction = 6;
        }
    } else {
        if (target->y - object->y >= 0) {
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
    handlers->functions[0] = sub_8142CF0;
}

void sub_813E974(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    FieldObject* target = sub_813E0D6(fieldManager);

    script->field_18C = object->z;
    script->field_190 = object->height;

    if (object->z + object->height <= target->z + target->height) {
        handlers->functions[0] = sub_813F790;
        return;
    }

    switch (IWRAM_DIV(object->direction, 2)) {
        case 0:
            if (object->y <= target->y) {
                handlers->functions[0] = sub_813F790;
                return;
            }
            break;

        case 1:
            if (object->x >= target->x) {
                handlers->functions[0] = sub_813F790;
                return;
            }
            break;

        case 2:
            if (object->y >= target->y) {
                handlers->functions[0] = sub_813F790;
                return;
            }
            break;

        case 3:
            if (object->x <= target->x) {
                handlers->functions[0] = sub_813F790;
                return;
            }
            break;
    }

    u16 speed = ((u16*)script->field_158[0])[script->field_178 + 30];
    s32 x = target->x + target->velocityX * 16;
    s32 y = target->y + target->velocityY * 16;

    sub_813A284(object, x, y, speed, FALSE);
    object->velocityX /= 2;
    object->velocityY /= 2;
    sub_813B394(object, target->z + target->height, speed, 0, script->field_18C + script->field_190);

    if (abs(x - object->x) > abs(y - object->y)) {
        if (x - object->x >= 0) {
            object->direction = 2;
        } else {
            object->direction = 6;
        }
    } else {
        if (y - object->y >= 0) {
            object->direction = 4;
        } else {
            object->direction = 0;
        }
    }

    object->sub_8047154(object->direction >> 1, 0);
    object->sprite->speed = data[script->field_178 + 0x38];
    handlers->functions[0] = sub_813EBA8;
}

void sub_813EBA8(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    int floor;
    int ceiling;
    int top;
    struct Coldef* coldef;

    if (!sub_813ADF0(object)) {
        object->field_2F4 = 0;
        object->field_2EC = object->z + object->height;
        handlers->functions[0] = sub_813F790;
        return;
    }

    object->x += object->velocityX;
    object->y += object->velocityY;

    switch (object->direction) {
        case 0:
            if ((object->method13() & 1) != 1) {
                return;
            }

            coldef = object->sub_80457E8(IWRAM_DIV(object->x, 0x1000), IWRAM_DIV(object->y, 0x1000) - 1,
                                         &floor, &ceiling, &top);

            if (fieldManager->roomId == 129) {
                if (floor == 0x7FFFFFFF && ceiling == -1 && top == -1
                    && (object->y > 0x274FF || object->x <= 0xA00)) {
                    return;
                }

                if (coldef->solid) {
                    break;
                }
            }

            if (fieldManager->roomId == 131) {
                if (!sub_813F9DC(fieldManager, object, floor, ceiling, top)) {
                    return;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF && object->x <= 0x8000) {
                    break;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF
                    && object->z + object->height <= 0x2000) {
                    break;
                }

                if (object->y > 0x26BFF && object->z + object->height <= 0x2000) {
                    break;
                }

                if (object->x > 0x19BFF && object->z + object->height <= 0x3000) {
                    break;
                }
            } else if (fieldManager->roomId == 343 || fieldManager->roomId == 365) {
                if (floor == 0x7FFFFFFF && ceiling == -1 && top == -1) {
                    return;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF
                    && object->height <= 0x800) {
                    break;
                }

                if (fieldManager->roomId == 365 && floor >= 0 && ceiling == -1 && top == -1) {
                    if (object->height <= 0xC00) {
                        break;
                    }

                    return;
                }
            } else if (fieldManager->roomId == 357 || fieldManager->roomId == 368
                       || fieldManager->roomId == 369) {
                if (floor == 0x7FFFFFFF && ceiling == -1 && top == -1) {
                    return;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF) {
                    break;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF) {
                    if (object->height <= 0x3000) {
                        break;
                    }
                } else if (floor == 0x4000 && ceiling == 0x4000 && top == 0x7FFFFFFF) {
                    break;
                }
            } else if (fieldManager->roomId == 363) {
                if (floor == 0x7FFFFFFF && ceiling == -1 && top == -1) {
                    return;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF) {
                    break;
                }
            }

            if (((floor == 0 || ceiling == 0) && (floor != 0 || ceiling != 0)) || top != 0x7FFFFFFF) {
                break;
            }

            return;

        case 2:
            if ((object->method13() & 2) != 2) {
                return;
            }

            coldef = object->sub_80457E8(IWRAM_DIV(object->x, 0x1000) + 1, IWRAM_DIV(object->y, 0x1000),
                                         &floor, &ceiling, &top);

            if (fieldManager->roomId == 122 && object->x > 0x2C3FF) {
                return;
            }

            if (fieldManager->roomId == 129) {
                if (floor == 0x7FFFFFFF && ceiling == -1 && top == -1
                    && (object->y > 0x274FF || object->x <= 0xA00)) {
                    return;
                }

                if (coldef->solid) {
                    break;
                }
            }

            if (fieldManager->roomId == 131) {
                if (object->x > 0x19BFF && object->z + object->height <= 0x3000) {
                    break;
                }
            } else if (fieldManager->roomId == 343 || fieldManager->roomId == 365) {
                if (floor == 0x7FFFFFFF && ceiling == -1 && top == -1) {
                    return;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF
                    && object->height <= 0x800) {
                    break;
                }

                if (fieldManager->roomId == 365 && floor >= 0 && ceiling == -1 && top == -1) {
                    if (object->height <= 0xC00) {
                        break;
                    }

                    return;
                }
            } else if (fieldManager->roomId == 357 || fieldManager->roomId == 368
                       || fieldManager->roomId == 369) {
                if (floor == 0x7FFFFFFF && ceiling == -1 && top == -1) {
                    return;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF) {
                    break;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF) {
                    if (object->height <= 0x3000) {
                        break;
                    }
                } else if (floor == 0x4000 && ceiling == 0x4000 && top == 0x7FFFFFFF) {
                    break;
                }
            } else if (fieldManager->roomId == 363) {
                if (floor == 0x7FFFFFFF && ceiling == -1 && top == -1) {
                    return;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF) {
                    break;
                }
            }

            if (((floor == 0 || ceiling == 0) && (floor != 0 || ceiling != 0)) || top != 0x7FFFFFFF) {
                break;
            }

            return;

        case 4:
            if ((object->method13() & 4) != 4) {
                return;
            }

            coldef = object->sub_80457E8(IWRAM_DIV(object->x, 0x1000), IWRAM_DIV(object->y, 0x1000) + 1,
                                         &floor, &ceiling, &top);

            if (fieldManager->roomId == 129) {
                if (floor == 0x7FFFFFFF && ceiling == -1 && top == -1
                    && (object->y > 0x274FF || object->x <= 0xA00)) {
                    return;
                }

                if (coldef->solid) {
                    break;
                }
            }

            if (fieldManager->roomId == 131) {
                if (!sub_813F9DC(fieldManager, object, floor, ceiling, top)) {
                    return;
                }

                if (object->y > 0x26BFF && object->z + object->height <= 0x2000) {
                    break;
                }

                if (object->x > 0x19BFF && object->z + object->height <= 0x3000) {
                    break;
                }
            } else if (fieldManager->roomId == 343 || fieldManager->roomId == 365) {
                if (floor == 0x7FFFFFFF && ceiling == -1 && top == -1) {
                    return;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF
                    && object->height <= 0x800) {
                    break;
                }

                if (fieldManager->roomId == 365 && floor >= 0 && ceiling == -1 && top == -1) {
                    if (object->height <= 0xC00) {
                        break;
                    }

                    return;
                }
            } else if (fieldManager->roomId == 357 || fieldManager->roomId == 368
                       || fieldManager->roomId == 369) {
                if (floor == 0x7FFFFFFF && ceiling == -1 && top == -1) {
                    return;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF) {
                    break;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF) {
                    if (object->height <= 0x3000) {
                        break;
                    }
                } else if (floor == 0x4000 && ceiling == 0x4000 && top == 0x7FFFFFFF) {
                    break;
                }
            } else if (fieldManager->roomId == 363) {
                if (floor == 0x7FFFFFFF && ceiling == -1 && top == -1) {
                    return;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF) {
                    break;
                }
            }

            if (((floor != 0 && ceiling != 0) || (floor == 0 && ceiling == 0)) && top == 0x7FFFFFFF) {
                return;
            }

            object->sub_80457E8(IWRAM_DIV(object->x, 0x1000) - 1, IWRAM_DIV(object->y, 0x1000) + 1,
                                &floor, &ceiling, &top);

            if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF) {
                return;
            }

            object->sub_80457E8(IWRAM_DIV(object->x, 0x1000) + 1, IWRAM_DIV(object->y, 0x1000) + 1,
                                &floor, &ceiling, &top);

            if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF) {
                return;
            }
            break;

        case 6:
            if ((object->method13() & 8) != 8) {
                return;
            }

            coldef = object->sub_80457E8(IWRAM_DIV(object->x, 0x1000) - 1, IWRAM_DIV(object->y, 0x1000),
                                         &floor, &ceiling, &top);

            if (fieldManager->roomId == 129) {
                if (floor == 0x7FFFFFFF && ceiling == -1 && top == -1
                    && (object->y > 0x274FF || object->x <= 0xA00)) {
                    return;
                }

                if (coldef->solid) {
                    break;
                }
            }

            if (fieldManager->roomId == 131) {
                if (!sub_813F9DC(fieldManager, object, floor, ceiling, top)) {
                    return;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF) {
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
            } else if (fieldManager->roomId == 343 || fieldManager->roomId == 365) {
                if (floor == 0x7FFFFFFF && ceiling == -1 && top == -1) {
                    return;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF
                    && object->height <= 0x800) {
                    break;
                }

                if (fieldManager->roomId == 365 && floor >= 0 && ceiling == -1 && top == -1) {
                    if (object->height <= 0xC00) {
                        break;
                    }

                    return;
                }
            } else if (fieldManager->roomId == 357 || fieldManager->roomId == 368
                       || fieldManager->roomId == 369) {
                if (floor == 0x7FFFFFFF && ceiling == -1 && top == -1) {
                    return;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF) {
                    break;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF) {
                    if (object->height <= 0x3000) {
                        break;
                    }
                } else if (floor == 0x4000 && ceiling == 0x4000 && top == 0x7FFFFFFF) {
                    break;
                }
            } else if (fieldManager->roomId == 363) {
                if (floor == 0x7FFFFFFF && ceiling == -1 && top == -1) {
                    return;
                }

                if (floor == 0xE000 && ceiling == 0xE000 && top == 0x7FFFFFFF) {
                    break;
                }
            }

            if (((floor == 0 || ceiling == 0) && (floor != 0 || ceiling != 0)) || top != 0x7FFFFFFF) {
                break;
            }

            return;

        default:
            return;
    }

    handlers->functions[0] = sub_813F6CC;
    handlers->functions[1] = sub_813F790;
}

void sub_813F6CC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    u8* data = (u8*)object->script.field_158[0];

    object->field_214_0 = 1;
    object->sub_8047154(byte_83A05EC[object->field_214_18 * 16 + object->direction + 8] + 4, 0);
    ((FieldMonster*)object)->field_33E_3 = 1;
    object->sprite->speed = data[object->script.field_178 + 0x44];
    object->script.field_17A = ((u8*)object->script.field_158[0])[sub_81368C4(4) + 0x48];
    object->field_2DC = *(u16*)((u8*)object->script.field_158[0] + 0x4C);
    object->gravity = ((u8*)object->script.field_158[0])[0x54];
    handlers->functions[0] = sub_8142C88;
}

void sub_813F790(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    int floor;
    int ceiling;
    int top;

    object->sub_80457E8(object->x / 0x1000, object->y / 0x1000, &floor, &ceiling, &top);

    if (top != -1) {
        floor = top;
    }

    u16 speed = ((u16*)object->script.field_158[0])[sub_81368C4(4) + 44];

    sub_813A44C(object, object->x, object->y, floor + 0x3000, speed, FALSE);
    object->field_214_0 = 4;
    object->sub_8047154(byte_83A05EC[object->field_214_18 * 16 + object->direction + 8], 0);
    handlers->functions[0] = sub_8142C18;
}

void sub_813F85C(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    s32 x = object->script.field_184 - object->x;
    s32 y = object->script.field_188 - object->y;

    object->angle = x | y ? (sub_80E9594(x, y) + 0x10u) >> 8 : 0xFF;

    u16 speed = ((u16*)script->field_158[0])[sub_81368C4(4) + 50];

    sub_813A284(object, script->field_184, script->field_188, speed, FALSE);
    object->field_214_0 = 4;
    object->sub_8047154(byte_83A05EC[object->field_214_18 * 16 + object->direction + 8], 0);
    object->sprite->speed = data[script->field_178 + 0x60];
    handlers->functions[0] = sub_8142BCC;
}

u8 sub_813F954(FieldManager* fieldManager, FieldObject* object) {
    s16 bounds[8];
    u8 brother;

    if (!sub_80FBD44(fieldManager, &brother)) {
        return FALSE;
    }

    FieldObject* target = *(fieldManager->objects + brother);

    if (((u16*)object->script.field_158[1])[4] != 0) {
        sub_8139BB0(bounds, object, 0x12, 0);

        if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            return FALSE;
        }
    }

    sub_8139D44(bounds, object, 0x11, 28);

    if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
        return TRUE;
    }

    return FALSE;
}

u8 sub_813F9DC(FieldManager* fieldManager, FieldObject* object, s32 floor, s32 ceiling, s32 top) {
    switch (object->direction) {
        case 2:
            if (floor == 0 && ceiling == 0 && top == 0x7FFFFFFF) {
                return FALSE;
            }
            break;

        case 6:
            if (floor == 0x7FFFFFFF && ceiling == -1 && top == -1) {
                return FALSE;
            }

        case 0:
        case 4:
            if (floor == 0 && ceiling == 0 && top == 0x7FFFFFFF) {
                return FALSE;
            }

            if (floor == 0x2000 && ceiling == -1 && top == -1 && object->x <= 0x5000) {
                return FALSE;
            }
            break;
    }

    return TRUE;
}

void sub_813FA68(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    u16* data = (u16*)object->script.field_158[0];
    FieldObject* target = sub_813E0D6(fieldManager);
    u8 animation =
        IWRAM_DIV((target->x - object->x) | (target->y - object->y)
                      ? (sub_80E9594(target->x - object->x, target->y - object->y) + 0x1000) >> 13 & 7
                      : -1,
                  2);

    object->sub_8047154(animation, 0);
    object->field_2D4 = object->z + object->height + (data[18] << 12);
    object->sprite->speed = 16;
    object->field_214_0 = 1;
    handlers->functions[0] = sub_8142B4C;
}

void sub_813FB44(FieldManager* fieldManager, FieldObject* object) {
    ((FieldMonster*)object)->field_33E_4 = 0;

    s8* area = (s8*)object->script.field_158[1];

    if (!(*(fieldManager->objects + object->objectIndex + area[10]))->field_20C_0) {
        object->setSpriteActive(0);
        object->sub_804776C(0);
        return;
    }

    object->field_20C_26 = 1;
    object->setSpriteActive(0);
    object->field_20C_10 = 0;
    object->script.behavior = nullsub_8;
    object->script.handlers.functions[1] = sub_813FBE8;
}

void sub_813FBE8(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    u8* area = (u8*)object->script.field_158[1];
    s16 bounds[8];
    int floor;
    int ceiling;
    int top;
    s32 x = object->x + object->velocityX;
    s32 y = object->y + object->velocityY;

    if (object->field_2DE != 0) {
        for (u8 i = 0; i < area[11]; i++) {
            sub_8139BB0(bounds, object, 0x22, i * 8 + 12);

            if ((object->x < bounds[0] << 8 || object->x > bounds[1] << 8 || object->y < bounds[3] << 8
                 || object->y > bounds[2] << 8)
                && x >= bounds[0] << 8 && x <= bounds[1] << 8 && y >= bounds[3] << 8
                && y <= bounds[2] << 8) {
                object->x -= object->velocityX;
                object->y -= object->velocityY;
                object->field_2DE = 0;
            }
        }
    }

    s32 radius = IWRAM_DIV(object->field_272, 2);
    s32 offsetX = object->velocityX > 0 ? radius : object->velocityX < 0 ? -radius : 0;
    s32 offsetY = object->velocityY > 0 ? 0 : -object->field_276;

    x = object->x + object->velocityX + offsetX;
    y = object->y + object->velocityY + offsetY;

    if (object->velocityX | object->velocityY) {
        struct Coldef* coldef =
            sub_803FBA4(object->field_290, x, y, &floor, &ceiling, &top, FALSE, TRUE);

        if (coldef->solid) {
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

void sub_813FDF4(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEventA8* work = &object->script.field_A8;
    int floor;
    int ceiling;
    int top;
    struct Coldef* coldef =
        object->sub_80457E8(object->x / 0x1000, object->y / 0x1000, &floor, &ceiling, &top);

    if (coldef->solid) {
        object->script.field_17E_5 = 1;
        return;
    }

    object->field_214_0 = 4;

    FieldObject* target = sub_813E0D6(fieldManager);

    u16 speed = *(work->parameters.field_0 + sub_81368C4(4));
    u16 distance = *(work->values_81370C4.field_30 + sub_81368C4(2));

    sub_813AA5C(fieldManager, object, target, distance, speed, work->parameters.field_40[0],
                work->parameters.field_40[1], 0x22, 0);
    handlers->functions[0] = sub_813FEF4;
}

void sub_813FEF4(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEvent* script = &object->script;
    FieldObjectEventA8* work = &object->script.field_A8;
    u16* data = (u16*)object->script.field_158[0];
    u16* area = (u16*)object->script.field_158[1];
    s16 bounds[8];

    if (area[4] != 0) {
        s32 x = object->x + object->velocityX;
        s32 y = object->y + object->velocityY;

        IWRAM_DIV(object->field_272, 2);

        for (u8 i = 0; i < ((u8*)area)[11]; i++) {
            sub_8139BB0(bounds, object, 0x22, i * 8 + 12);

            if (x >= bounds[0] << 8 && x <= bounds[1] << 8 && y >= bounds[3] << 8
                && y <= bounds[2] << 8) {
                object->x -= object->velocityX;
                object->y -= object->velocityY;
                object->velocityX = -object->velocityX;
                object->velocityY = -object->velocityY;
                handlers->functions[0] = sub_813FDF4;
                return;
            }
        }
    }

    FieldObject* target = sub_813E0D6(fieldManager);

    if (script->field_17C == 0) {
        sub_8139D44(bounds, object, 0x11, 28);

        if (sub_80FBC14(bounds, object, target, bounds[4], bounds[5])) {
            if (area[4] != 0 && sub_8142A10(object, target)) {
                script->field_17A = *(work->parameters.field_28 + sub_81368C4(4));
                handlers->functions[0] = sub_813B1E8;
                handlers->functions[3] = sub_813FDF4;
            } else {
                handlers->functions[0] = sub_8140108;
            }

            return;
        }

        script->field_17C = data[13];
    } else {
        script->field_17C--;
    }

    if (!sub_813B4C4(object)) {
        script->field_17A = *(work->parameters.field_28 + sub_81368C4(4));
        handlers->functions[0] = sub_813B1E8;
        handlers->functions[3] = sub_813FDF4;
    }
}

static inline void sub_8140162(FieldObject* object, s32 height, u16 speed) {
    sub_813B394(object, object->z + object->height + height, speed, FALSE, 0);
}

void sub_8140108(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    object->script.field_17E_4 = 0;
    object->field_20C_14 = 0;
    object->field_20C_26 = 1;
    object->script.field_178 = sub_81368C4(4);

    u16 index = object->script.field_178;
    u16* data = (u16*)object->script.field_158[0];

    sub_8140162(object, data[index + 17], data[index + 21]);

    FieldObject* target = sub_813E0D6(fieldManager);

    object->sub_8047154(
        ((target->x - object->x) | (target->y - object->y)
             ? (sub_80E9594(target->x - object->x, target->y - object->y) + 0x1000) >> 13 & 7
             : -1)
            / 2,
        7);
    object->field_214_0 = 0;
    handlers->functions[0] = sub_8140200;
}

void sub_8140200(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEvent* script = &object->script;
    FieldObjectEventA8* work = &object->script.field_A8;
    u8* data = (u8*)object->script.field_158[0];
    u16* area = (u16*)object->script.field_158[1];

    if (!object->script.field_17E_4) {
        if (sub_813ADF0(object)) {
            return;
        }

        FieldObject* target = sub_813E0D6(fieldManager);
        s32 x = target->x - object->x;
        s32 y = target->y - object->y;

        object->angle = x | y ? (sub_80E9594(x, y) + 0x10u) >> 8 : 0xFF;
        object->field_214_0 = 3;

        if (area[4] != 0) {
            object->field_20C_14 = 1;

            if (sub_8142A10(object, target)) {
                script->field_17A = *(work->parameters.field_28 + sub_81368C4(4));
                handlers->functions[0] = sub_813B1E8;
                handlers->functions[3] = sub_813FDF4;
                return;
            }

            object->sprite->speed = data[script->field_178 + 50];

            u16 speed = ((u16*)data)[script->field_178 + 27];

            sub_813A284(object, target->x, target->y, speed, FALSE);
        } else {
            object->sprite->speed = data[script->field_178 + 50];

            u16 speed = ((u16*)data)[script->field_178 + 27];

            sub_813A284(object, target->x, target->y, speed, FALSE);
        }

        script->field_17E_4 = 1;
    } else if (!sub_813B650(object)) {
        object->script.field_17A = data[object->script.field_178 + 62];
        handlers->functions[0] = sub_813B1E8;
        handlers->functions[3] = sub_813FDF4;
    }
}

void sub_81403BC(FieldManager* fieldManager, FieldObject* object) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    u8* area = (u8*)object->script.field_158[1];

    ((FieldMonster*)object)->field_33E_4 = 1;

    for (u8 i = 1; i < area[0] + 1; i++) {
        FieldObject* other = *(fieldManager->objects + object->objectIndex + i);

        ((FieldMonster*)other)->field_33E_4 = 0;
        other->setSpriteActive(0);
        other->sub_804776C(0);
    }

    script->field_178 = sub_81368C4(4);
    script->field_17A = data[script->field_178 + 22];

    u16* speeds = (u16*)data + script->field_178;

    object->field_23E = speeds[3];
    object->field_2D8 = speeds[3];
    object->field_2EC = object->z + object->height;
    object->field_2F4 = 0;
    object->field_2F8 = data[1];
    object->field_20C_18 = 1;
    object->field_20C_13 = 1;
    script->behavior = sub_81404F0;
    script->handlers.functions[0] = sub_81407A0;
    script->handlers.functions[2] = sub_8140FAC;
}

void sub_81404F0(FieldManager* fieldManager, FieldObject* object) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    u8 brother;
    int floor;
    int ceiling;
    int top;

    sub_80FBD44(fieldManager, &brother);

    object->script.handlers.functions[2](fieldManager, object, &object->script.handlers);

    u8 amplitude = data[0];

    object->height =
        object->field_2EC - object->z + word_8198504[object->field_2F4 & 0xFF] / 64 * amplitude;
    object->field_2F4 =
        ((object->field_2F8 * object->sprite->speed + 8) / 16 + object->field_2F4) & 0xFF;

    struct Coldef* coldef =
        sub_803FBA4(object->field_290, object->x, object->y, &floor, &ceiling, &top, FALSE, TRUE);

    if (!coldef->solid) {
        u16 height = ((u16*)data)[1];
        u16 step = ((u16*)data)[2];
        s32 limit = height << 12;

        if (object->field_2EC - object->z > limit) {
            object->field_2EC -= step;

            if (object->field_2EC - object->z <= limit) {
                object->field_2EC = object->z + limit;
            }
        } else if (object->field_2EC - object->z < limit) {
            object->field_2EC += step;

            if (object->field_2EC - object->z >= limit) {
                object->field_2EC = object->z + limit;
            }
        }
    }

    for (u8 i = 1; i < *(u8*)object->script.field_158[1] + 1; i++) {
        FieldObject* other = *(fieldManager->objects + object->objectIndex + i);

        if (other->script.field_17E_5) {
            other->script.behavior = nullsub_8;
            other->flickerMode = FIELD_OBJECT_FLICKER_NONE;
            other->setSpriteActive(0);
            other->sub_8047F60(object->x, object->y, object->z + object->height, 1, 0);
            other->blocksBrothers = 0;
            other->field_20C_7 = 0;
            other->collidesWithBrothers = 0;
            ((FieldMonster*)other)->field_33C_0 = 0;
            other->script.field_17E_5 = 0;
        } else if (other->field_20C_0 && other->spriteActive
                   && (other->field_214_21 || other->flickerMode == FIELD_OBJECT_FLICKER_OUT)) {
            other->script.behavior = nullsub_8;
            other->flickerMode = FIELD_OBJECT_FLICKER_NONE;
            other->setSpriteActive(0);
            other->sub_804776C(0);
            other->sub_8047F60(object->x, object->y, object->z + object->height, 1, 0);
            other->blocksBrothers = 0;
            other->field_20C_7 = 0;
            other->collidesWithBrothers = 0;
            ((FieldMonster*)other)->field_33C_0 = 0;
        }
    }

    script->handlers.functions[0](fieldManager, object, &script->handlers);
}

void sub_81407A0(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    u8* data = (u8*)object->script.field_158[0];

    if (--object->script.field_17A == 0) {
        object->field_214_0 = 4;
        object->sprite->animationEndAction = 1;
        object->sprite->speed = data[object->script.field_178 + 30];
        object->sub_8047154(IWRAM_DIV(object->direction, 2) + 4, 0);
        handlers->functions[0] = sub_8140840;
    }
}

static inline u8 sub_814099E(FieldObject* object, int* x, int* y, int distanceX, int distanceY) {
    switch (object->direction) {
        case 0:
            *x = 0;
            *y = -distanceY;
            return 0;

        case 1:
            *x = distanceX;
            *y = -distanceY;
            return 1;

        case 2:
            *x = distanceX;
            *y = 0;
            return 2;

        case 3:
            *x = distanceX;
            *y = distanceY;
            return 3;

        case 4:
            *x = 0;
            *y = distanceY;
            return 4;

        case 5:
            *x = -distanceX;
            *y = distanceY;
            return 5;

        case 6:
            *x = -distanceX;
            *y = 0;
            return 6;

        case 7:
            *x = -distanceX;
            *y = -distanceY;
            return 7;
    }

    return 0xFF;
}

void sub_8140840(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    u8* area = (u8*)object->script.field_158[1];
    s16 bounds[8];

    if (object->sprite->animationTicks < 96) {
        return;
    }

    FieldObject* target = sub_813E0D6(fieldManager);

    sub_8139BB0(bounds, object, 0x11, script->field_178 + 34);

    if (!sub_80FBB50(bounds, object, target, 0x7FFF, 0x7FFF)) {
        return;
    }

    u8 i;

    for (i = 0; i < area[1]; i++) {
        sub_8139BB0(bounds, object, 0x22, i * 8 + 2);

        if (sub_80FBDE0(bounds, target, 0x7FFF, 0) || sub_80FBDE0(bounds, object, 0x7FFF, 0)) {
            return;
        }
    }

    script->field_17C = 0;

    u8 count = *(u8*)object->script.field_158[1] + 1;

    for (i = 1; i < count; i++) {
        FieldObject* other = *(fieldManager->objects + object->objectIndex + i);

        if (other->field_20C_0 || other->spriteActive || other->flickerMode == FIELD_OBJECT_FLICKER_IN
            || other->flickerMode == FIELD_OBJECT_FLICKER_OUT) {
            continue;
        }

        int x;
        int y;
        int floor;
        int ceiling;
        int top;
        s8 offsetX;
        s8 offsetY;

        switch (sub_814099E(target, &x, &y, 0x2000, 0x2000)) {
            case 0:
                offsetX = 0;
                offsetY = -1;
                break;

            case 1:
                offsetX = 1;
                offsetY = -1;
                break;

            case 2:
                offsetX = 1;
                offsetY = 0;
                break;

            case 3:
                offsetX = 1;
                offsetY = 1;
                break;

            case 4:
                offsetX = 0;
                offsetY = 1;
                break;

            case 5:
                offsetX = -1;
                offsetY = 1;
                break;

            case 6:
                offsetX = -1;
                offsetY = 0;
                break;

            case 7:
                offsetX = -1;
                offsetY = -1;
                break;

            default:
                offsetX = 0;
                offsetY = 0;
                break;
        }

        if (target->velocityX != 0) {
            x *= 4;
        }

        if (target->velocityY != 0) {
            y *= 4;
        }

        struct Coldef* coldef = sub_803FBA4(object->field_290, target->x + x, target->y + y, &floor,
                                            &ceiling, &top, FALSE, TRUE);

        if (sub_813A068(fieldManager, other, target->x + x, target->y + y, 0, 1, NULL)
            || coldef->solid) {
            return;
        }

        coldef = object->sub_80457E8(target->x / 0x1000 + offsetX, object->y / 0x1000 + offsetY, &floor,
                                     &ceiling, &top);

        if (coldef->solid) {
            return;
        }

        s32 newX = target->x + x;
        s32 newY = target->y + y;

        for (u8 j = 0; j < area[1]; j++) {
            sub_8139BB0(bounds, object, 0x22, j * 8 + 2);

            if (newX >= bounds[0] << 8 && newX <= bounds[1] << 8 && newY >= bounds[3] << 8
                && newY <= bounds[2] << 8) {
                return;
            }
        }

        newX = target->x + IWRAM_DIV(x, 2);
        newY = target->y + IWRAM_DIV(y, 2);

        for (u8 j = 0; j < area[1]; j++) {
            sub_8139BB0(bounds, object, 0x22, j * 8 + 2);

            if (newX >= bounds[0] << 8 && newX <= bounds[1] << 8 && newY >= bounds[3] << 8
                && newY <= bounds[2] << 8) {
                return;
            }
        }

        other->script.behavior = sub_8142A70;
        other->sub_804776C(1);
        other->setSpriteActive(1);
        other->script.behavior = sub_8142A70;
        other->field_20C_14 = 0;
        other->field_20C_18 = 1;
        other->field_20C_13 = 0;
        other->sub_8047F60(object->x, object->y + 0x200, object->z + object->height + 0x1000, 1, 0);
        sub_8140162(other, 0x180, 0xA0);
        script->field_17C = i;

        u16 speed = 0x180;

        sub_813A284(other, target->x + x, target->y + y, speed, FALSE);
        other->blocksBrothers = 1;
        other->field_20C_7 = 1;
        other->collidesWithBrothers = 1;
        ((FieldMonster*)other)->field_33C_0 = 1;
        ((FieldMonster*)other)->field_33C_1 = 0;
        other->sprite->paused = 0;
        other->field_214_0 = 3;
        sprite_set_animation(other->sprite, 3, 0, NULL);
        sprite_update(other->sprite);
        break;
    }

    if (script->field_17C != 0) {
        object->sprite->animationEndAction = 0;
        object->sub_8047154(IWRAM_DIV(object->direction, 2), 0);
        script->field_17A = data[script->field_178 + 22];
        handlers->functions[0] = sub_81407A0;
    }
}

void sub_8140E58(FieldManager* fieldManager, FieldObject* object) {
    FieldObject* other = *(fieldManager->objects + object->objectIndex + object->script.field_17C);
    u8* area = (u8*)object->script.field_158[1];
    s16 bounds[8];
    s32 x = other->x + other->velocityX;
    s32 y = other->y + other->velocityY;

    if (other->field_2DE != 0) {
        for (u8 i = 0; i < area[1]; i++) {
            sub_8139BB0(bounds, object, 0x22, i * 8 + 2);

            if ((other->x < bounds[0] << 8 || other->x > bounds[1] << 8 || other->y < bounds[3] << 8
                 || other->y > bounds[2] << 8)
                && x >= bounds[0] << 8 && x <= bounds[1] << 8 && y >= bounds[3] << 8
                && y <= bounds[2] << 8) {
                other->x -= other->velocityX;
                other->y -= other->velocityY;
                other->field_2DE = 0;
            }
        }
    }

    sub_813B650(other);

    if (!sub_813ADF0(other)) {
        other->field_20C_14 = 1;
        other->field_20C_18 = 0;
        other->sub_8047154(0, 0);
        sub_81429BC(object);
    }
}

void sub_8140FAC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEvent* script = &object->script;
    u16* data = (u16*)object->script.field_158[0];
    u8* area = (u8*)object->script.field_158[1];
    s16 bounds[8];
    u8 brother;
    FieldObject* target;

    if (sub_80FBD44(fieldManager, &brother)) {
        target = *(fieldManager->objects + brother);
    } else {
        target = *(fieldManager->objects + fieldManager->field_208_1);
    }

    for (brother = 0; brother < area[1]; brother++) {
        sub_8139BB0(bounds, object, 0x22, brother * 8 + 2);

        if (sub_80FBDE0(bounds, target, 0x7FFF, 0)) {
            return;
        }
    }

    if (handlers->functions[0] == sub_8140840) {
        object->field_2D8 = data[script->field_178 + 7];
    } else {
        object->field_2D8 = data[script->field_178 + 3];
    }

    s32 x = target->x - object->x;
    s32 y = target->y - object->y;

    object->angle = x | y ? (sub_80E9594(x, y) + 0x10u) >> 8 : 0xFF;
    sub_813A284(object, target->x, target->y, object->field_2D8, FALSE);
    sub_813B650(object);
}

void sub_81410D0(FieldManager* fieldManager, FieldObject* object) {
    u8* data = (u8*)object->script.field_158[0];
    FieldObjectBehaviorHandlers* handlers = &object->script.handlers;

    handlers->functions[0](fieldManager, object, handlers);

    if (handlers->functions[0] != sub_8141250 && handlers->functions[0] != sub_8141370
        && handlers->functions[0] != sub_8142880 && handlers->functions[0] != sub_814281C) {
        u8 amplitude = data[0x22];

        object->height =
            object->field_2EC - object->z + word_8198504[object->field_2F4 & 0xFF] / 64 * amplitude;
        object->field_2F4 =
            ((object->field_2F8 * object->sprite->speed + 8) / 16 + object->field_2F4) & 0xFF;

        u16 height = ((u16*)data)[18];
        u16 step = ((u16*)data)[19];
        s32 limit = height << 12;

        if (object->field_2EC - object->z > limit) {
            object->field_2EC -= step;

            if (object->field_2EC - object->z <= limit) {
                object->field_2EC = object->z + limit;
            }
        } else if (object->field_2EC - object->z < limit) {
            object->field_2EC += step;

            if (object->field_2EC - object->z >= limit) {
                object->field_2EC = object->z + limit;
            }
        }
    }
}

void sub_81411BC(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEvent* script = &object->script;
    FieldObjectEventA8* work = &object->script.field_A8;
    u16* data = (u16*)object->script.field_158[0];

    if (object->script.field_17C == 0) {
        if (sub_813F954(fieldManager, object)) {
            handlers->functions[0] = sub_8141250;
            return;
        }

        object->script.field_17C = data[13];
    } else {
        object->script.field_17C--;
    }

    if (!sub_813B564(object)) {
        script->field_17A = *(work->parameters.field_28 + sub_81368C4(4));
        handlers->functions[0] = sub_813B1E8;
        handlers->functions[3] = sub_81428FC;
    }
}

void sub_8141250(FieldManager* fieldManager, FieldObject* object,
                 FieldObjectBehaviorHandlers* handlers) {
    FieldObjectEvent* script = &object->script;
    u8* data = (u8*)object->script.field_158[0];
    FieldObject* target = sub_813E0D6(fieldManager);

    script->field_178 = sub_81368C4(4);
    object->field_214_0 = 1;
    object->sprite->speed = data[script->field_178 + 40];

    u8 animation =
        IWRAM_DIV((target->x - object->x) | (target->y - object->y)
                      ? (sub_80E9594(target->x - object->x, target->y - object->y) + 0x1000) >> 13 & 7
                      : -1,
                  2);

    object->sub_8047154(animation + 4, 0);
    script->field_17E_4 = 0;
    script->field_17A = data[script->field_178 + 44];
    handlers->functions[0] = sub_8141370;
}
