#include "global.h"
#include "common.h"
#include "event/event.h"
#include "sprite.h"
#include "field/field.h"
#include "field/field_object.h"
#include "field/field_monster.h"
#include "field_object_behavior.h"

// Inlined in sub_81368AC (twice), sub_8136A84, sub_8136C3C, sub_8136D00, sub_8136EFC, sub_81370C4
// (twice), sub_813729C, sub_8137440 (three times), sub_8137550 (three times), sub_813774C (four times)
// and sub_81386C0.
static inline u32 sub_81368C4(u32 max) {
    return sub_81DD77C(max, sub_8199F30());
}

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
    handlers->field_0 = sub_8139758;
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
            handlers->field_0 = sub_813B1E8;
        } else {
            handlers->field_0 = handlers->field_4;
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
                handlers->field_0 = handlers->field_4;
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
                handlers->field_0 = handlers->field_4;
                return;
            }
            break;
    }
    sub_81381D4(object);
    handlers->field_0 = sub_8136D80;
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
        handlers->field_0 = sub_813B1A4;
        object->script.field_154 = sub_81392CC;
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
        handlers->field_0 = sub_813B1E8;
        object->script.field_154 = handlers->field_4;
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
        handlers->field_0 = handlers->field_4;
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
    handlers->field_0 = sub_8139364;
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

// Only register allocation differs: direction and work swap r4/r5 (direction has a much higher
// allocation priority here, because it's dead inside the direction > 3 block).
#ifndef NONMATCHING
asm_unified(".include \"asm/nonmatching/sub_81370C4.s\"");
#else
void sub_81370C4(FieldObject* object, u16 direction) {
    FieldObjectEvent* script = &object->script;
    FieldObjectEventA8* work = &script->field_A8;
    s32 x = object->x / 256;
    s32 y = object->y / 256;
    s16 distance = work->values_81370C4.field_30[sub_81368C4(2)];
    u16 index;

    if (direction > 3) {
        s32 directions[4];
        s16 margin = (work->values_81370C4.field_36 & 1) * distance;
        u16 count = 0;

        if (y - margin > work->values_81370C4.field_38) {
            directions[count++] = 0;
        }
        if (y + margin < work->values_81370C4.field_3A) {
            directions[count++] = 1;
        }
        if (x - margin > work->values_81370C4.field_3C) {
            directions[count++] = 2;
        }
        if (x + margin < work->values_81370C4.field_3E) {
            directions[count++] = 3;
        }
        if (count == 0) {
            return;
        }
        direction = directions[sub_81368C4(count)];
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
    object->sprite->speed = object->field_239 = work->parameters.field_8[index = sub_81368C4(4)];
    object->field_23E = work->parameters.field_0[index];
    script->field_178 = index;
    script->field_160 = x;
    script->field_162 = y;
    script->field_164 = 0;
}
#endif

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

// Only register allocation differs: distance and count swap r4/r5, and distance is loaded before the
// field_36 flag instead of after it.
#ifndef NONMATCHING
asm_unified(".include \"asm/nonmatching/sub_8137550.s\"");
#else
void sub_8137550(FieldObject* object, FieldObject* other) {
    FieldObjectEvent* script = &object->script;
    FieldObjectEventA8* work = &script->field_A8;
    s32 x = object->x / 256;
    s32 y = object->y / 256;
    s32 otherY = other->y;
    s16 minY = otherY / 256 - work->values_81370C4.field_38;
    s16 maxY = otherY / 256 + work->values_81370C4.field_3A;
    s32 otherX = other->x;
    s16 minX = otherX / 256 - work->values_81370C4.field_3C;
    s16 maxX = otherX / 256 + work->values_81370C4.field_3E;
    int distance;
    s32 directions[4];
    s16 margin = (distance = work->values_81370C4.field_30[sub_81368C4(2)])
                 * (work->values_81370C4.field_36 & 1);
    u16 count = 0;
    u16 direction;
    u16 index;

    if (y - margin > minY) {
        directions[count++] = 0;
    }
    if (y + margin < maxY) {
        directions[count++] = 1;
    }
    if (x - margin > minX) {
        directions[count++] = 2;
    }
    if (x + margin < maxX) {
        directions[count++] = 3;
    }
    if (count == 0) {
        return;
    }
    direction = directions[sub_81368C4(count)];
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
    object->sprite->speed = object->field_239 = work->parameters.field_8[index = sub_81368C4(4)];
    object->field_23E = work->parameters.field_0[index];
    script->field_178 = index;
    script->field_160 = x;
    script->field_162 = y;
    script->field_164 = 0;
}
#endif

// NONMATCHING: the original masks the angle with 0xFF again at the table lookups and keeps a second
// copy of distance for the second multiply, which changes the register allocation of that part.
#ifndef NONMATCHING
asm_unified(".include \"asm/nonmatching/sub_813774C.s\"");
#else
void sub_813774C(FieldObject* object, FieldObject* other) {
    FieldObjectEvent* script = &object->script;
    FieldObjectEventA8* work = &script->field_A8;
    s16* weights = work->values_813774C.field_46;
    s16* weight;
    s16 i;
    int total;
    u8 angle;
    int distance;
    s16 index;

    weight = weights;
    i = 8;
    total = 0;
    for (; i > 0; i--) {
        total += *weight++;
    }
    i = 0;
    total = sub_81368C4(total);
    while (total > *weights) {
        total -= *weights++;
        i++;
    }
    angle = i * 32 - 0x40 + other->angle + sub_81368C4(0x20) - 0x10;
    distance = work->values_80EE26C.field_3E[sub_81368C4(4)] << 4;
    script->field_160 = other->x / 256 + word_8198584[angle] * distance / 0x4000;
    script->field_162 = other->y / 256 + word_8198504[angle] * distance / 0x4000;
    script->field_164 = object->z / 256;
    script->field_178 = index = sub_81368C4(4);
    object->sprite->speed = object->field_239 = work->parameters.field_8[index];
    object->field_23E = work->parameters.field_0[index] * 16;
}
#endif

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
        velocityX = object->field_23E;
    } else if (x < object->x) {
        velocityX = -object->field_23E;
    } else {
        velocityX = 0;
    }
    object->field_2D8 = object->velocityX = velocityX;
    if (y > object->y) {
        velocityY = object->field_23E;
    } else if (y < object->y) {
        velocityY = -object->field_23E;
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
    script->field_174 = ((int (*)(int))dword_3001038)(
        (object->field_2CC - object->field_2BC) * (object->field_2CC - object->field_2BC)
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
    distance = ((int (*)(int))dword_3001038)(object->velocityX * object->velocityX
                                             + object->velocityY * object->velocityY);
    object->field_2E0 =
        ((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))(
            distance, (s16)object->field_23E)
        << 2;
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
    distance = ((int (*)(int))dword_3001038)((x - object->x) / 4 * (x - object->x) / 4
                                             + (y - object->y) / 4 * (y - object->y) / 4);
    object->field_2D8 = object->field_23E;
    object->velocityX = object->field_23E;
    speed = (s16)object->field_23E;
    total = speed + distance * 8;
    object->gravity =
        -((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))(
            -speed * speed + total / 2, total);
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
        velocityX = object->field_23E;
    } else if (x < object->x) {
        velocityX = -object->field_23E;
    } else {
        object->field_2BC = 0;
        velocityX = 0;
    }
    object->field_2D8 = object->velocityX = velocityX;
    if (y > object->y) {
        velocityY = object->field_23E;
    } else if (y < object->y) {
        velocityY = -object->field_23E;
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
    script->field_174 = ((int (*)(int))dword_3001038)(
        (object->field_2CC - object->x) * (object->field_2CC - object->x)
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
            object->x =
                ((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))(
                    object->field_2DE * object->field_2D8, object->field_2E0)
                    * 4
                + object->field_2BC;
            object->y =
                ((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))(
                    object->field_2DE * object->field_2DA, object->field_2E0)
                    * 4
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
            distance = ((int (*)(int))dword_3001038)(dx * dx + dy * dy);
            object->x +=
                ((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))(
                    dx * object->field_2D8, distance);
            object->y +=
                ((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))(
                    dy * object->field_2D8, distance);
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
