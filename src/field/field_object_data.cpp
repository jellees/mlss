#include "global.h"
#include "common.h"
#include "event/field_event_script.h"
#include "field/field.h"
#include "field/field_object.h"

extern "C" u8 sub_80FBC14(s16* bounds, FieldObject* object, FieldObject* other, s16 arg3, s16 arg4);

extern u8* dword_83D7458[];
extern u8* dword_851FA00[];
extern u8 byte_82FBDC4[]; // Collision boxes (9 bytes each), used by sub_80FB448

// Little-endian reads of unaligned map data
#define READ_U16(p) ((p)[1] << 8 | (p)[0])
#define READ_U32(p) ((p)[3] << 24 | (p)[2] << 16 | (p)[1] << 8 | (p)[0])

// Reads a room's object-list header (dword_83D6C58[roomId]) and the 20-byte record
// for index, then initialises the FieldObject from it.
FieldObject* init_fobj_with_data_80FB128(u16 roomId, u8 index, FieldObject* object) {
    u8* header = *(dword_83D6C58 + roomId);
    u8* record = header - READ_U16(header + 6) + index * 20;
    // Each coordinate is split into high bits and sign-extended low bits
    s32 xLow = record[3] & 0x1F;
    s32 xHigh = record[0] << 4;
    s32 x = (xHigh + ((record[3] & 0x10) ? xLow | -0x20 : xLow)) << 8;
    s32 yLow = record[4] & 0x1F;
    s32 yHigh = record[1] << 4;
    s32 y = (yHigh + ((record[4] & 0x10) ? yLow | -0x20 : yLow)) << 8;
    s32 heightLow = ((record[4] >> 2) & 0x18) | (record[3] >> 5);
    s32 heightHigh = (record[2] & 0x7F) << 3;
    s32 height = (heightHigh + ((record[4] & 0x40) ? heightLow | -0x20 : heightLow)) << 8;
    object->sub_8047F60(x, y, height, 1, 0);
    object->spriteActive = object->field_20C_0 = record[0x10] & 1;
    object->field_20C_1 = (record[0x10] >> 1) & 7;
    object->field_20C_4 = (record[0x10] >> 4) & 1;
    object->blocksBrothers = (record[0x10] >> 5) & 1;
    object->collidesWithBrothers = (record[0x10] >> 6) & 1;
    object->field_20C_7 = (record[0x10] >> 7) & 1;
    object->collidesWithObjects = record[0x11] & 1;
    object->blocksObjects = (record[0x11] >> 1) & 1;
    object->field_20C_11 = (record[0x11] >> 2) & 1;
    object->field_20C_12 = (record[0x11] >> 3) & 1;
    object->field_20C_10 = (record[0x12] >> 7) & 1;
    object->field_20C_13 = (record[0x11] >> 4) & 1;
    object->field_20C_14 = (record[0x11] >> 5) & 1;
    object->field_20C_18 = (record[0x11] >> 6) & 1;
    object->type = (record[0x12] >> 3) & 7;
    object->field_20C_22 = (record[0x11] >> 7) & 1;
    object->field_20C_23 = (record[0x12] >> 6) & 1;
    object->field_222 = (record[5] & 0x7F) == 0x7F ? 0xFF : record[5] & 0x7F;
    object->field_223 = (record[6] & 0x3F) == 0x3F ? 0xFF : record[6] & 0x3F;
    object->field_214_17 = (record[2] >> 7) & 1;
    object->initialDirection = record[7];
    object->startScript = READ_U32(record + 8);
    // Sets all three field_22C bitfields with a single word store, as in the FieldBlock constructor.
    *(u32*)((u8*)object + 0x22C) = READ_U32(record + 12);
    if ((object->field_20C_15 = record[0x12] & 7) == 0) {
        object->field_20C_15 = 1;
        object->field_20C_26 = 0;
    } else {
        object->field_20C_26 = 1;
    }
    object->field_20C_24 = 1;
    return object;
}

// Copies the setup of object source to object, with the collision box of entry index of byte_82FBDC4.
void sub_80FB448(u8 index, FieldObject* source, FieldObject* object) {
    u8* entry = byte_82FBDC4 + index * 9;
    object->spriteActive = object->field_20C_0 = 0;
    object->field_278 = entry[5] << 8;
    object->field_27A = entry[6] << 8;
    object->field_27C = entry[7] << 8;
    object->field_272 = entry[2] << 8;
    object->field_274 = entry[3] << 8;
    object->field_276 = entry[4] << 8;
    object->field_20C_1 = source->field_20C_1;
    object->field_20C_4 = source->field_20C_4;
    object->blocksBrothers = source->blocksBrothers;
    object->collidesWithBrothers = source->collidesWithBrothers;
    object->field_20C_7 = source->field_20C_7;
    object->collidesWithObjects = source->collidesWithObjects;
    object->blocksObjects = source->blocksObjects;
    object->field_20C_11 = source->field_20C_11;
    object->field_20C_12 = source->field_20C_12;
    object->field_20C_10 = source->field_20C_10;
    object->field_20C_13 = source->field_20C_13;
    object->field_20C_14 = source->field_20C_14;
    object->field_20C_18 = source->field_20C_18;
    object->type = source->type;
    object->field_20C_22 = source->field_20C_22;
    object->field_20C_23 = source->field_20C_23;
    object->field_222 = source->field_222;
    object->field_223 = source->field_223;
    object->field_214_17 = source->field_214_17;
    object->initialDirection = source->initialDirection;
    object->startScript = source->startScript;
    *(u32*)((u8*)object + 0x22C) = *(u32*)((u8*)source + 0x22C);
    if ((object->field_20C_15 = entry[0x12] & 7) == 0) {
        object->field_20C_15 = 1;
        object->field_20C_26 = 0;
    } else {
        object->field_20C_26 = 1;
    }
    object->field_20C_24 = source->field_20C_24;
}

u8 sub_80FB6D4(u16 roomId, u8* arg1, void* object) {
    u8* header = *(dword_83D6C58 + roomId);
    u8* record = header - READ_U16(header + 2);
    u8* entry = byte_82FBDC4;
    u16 target = *(u16*)(record + ((FieldObject*)object)->field_222 * 2);
    u16 value = READ_U16(entry);
    for (*arg1 = 0; value != 0; (*arg1)++) {
        if (value == target) {
            return 1;
        }
        entry += 9;
        value = READ_U16(entry);
    }
    return 0;
}

u8 get_field_object_type(u16 roomId, u8 index) {
    if (index <= 1) {
        return 0;
    }
    u8* header = *(dword_83D6C58 + roomId);
    u8* record = header - READ_U16(header + 6);
    record += index * 20;
    return (record[0x12] >> 3) & 7;
}

u8 get_field_object_count(u16 roomId, u8* count) {
    u8* header = *(dword_83D6C58 + roomId);
    *count = header[1] >> 3;
    return *count;
}

u16* sub_80FB790(u16 roomId, u8* arg1) {
    u8* header = *(dword_83D6C58 + roomId);
    *arg1 = ((header[1] << 2) | (header[0] >> 6)) & 0x1F;
    return (u16*)(header - READ_U16(header + 4));
}

u16* sub_80FB7BC(u16 roomId, u8* arg1) {
    u8* header = *(dword_83D6C58 + roomId);
    *arg1 = header[0] & 0x3F;
    return (u16*)(header - READ_U16(header + 2));
}

u8* sub_80FB7E0(u16 roomId) {
    return *(dword_83D7458 + roomId);
}

u8* sub_80FB7F0(u16 roomId) {
    return *(dword_851FA00 + roomId);
}

u8 sub_80FB800(FieldManager* fieldManager, MapEventInfoEntry320* entry) {
    MapEventInfoEntry320Part* part = &entry->parts[0];
    FieldObject* object = entry->object;
    if (!sub_80FBDE0((s16*)part, object, 0x7FFF, 0)) {
        return 0;
    }
    part++;
    u8 brother;
    int index;
    if (part->field_C < 0) {
        if (entry->field_B_1) {
            brother = fieldManager->leadingBrother;
        } else if (!sub_80FBD44(fieldManager, &brother)) {
            return 0;
        }
        index = brother;
    } else {
        index = part->field_C;
    }
    return sub_80FBC14((s16*)part, object, *(fieldManager->objects + index), 0x7FFF, 0x7FFF);
}

u8 sub_80FB888(FieldManager* fieldManager, MapEventInfoEntry320* entry) {
    MapEventInfoEntry320Part* part = &entry->parts[0];
    FieldObject* object = entry->object;
    if (!sub_80FBDE0((s16*)part, object, 0x7FFF, 0)) {
        return 0;
    }
    part++;
    u8 brother;
    int index;
    if (part->field_C < 0) {
        if (entry->field_B_1) {
            brother = fieldManager->leadingBrother;
        } else if (!sub_80FBD44(fieldManager, &brother)) {
            return 0;
        }
        index = brother;
    } else {
        index = part->field_C;
    }
    return sub_80FBC14((s16*)part, object, *(fieldManager->objects + index), part->field_8,
                       part->field_A);
}

u8 sub_80FB914(FieldManager* fieldManager, MapEventInfoEntry320* entry) {
    MapEventInfoEntry320Part* part = &entry->parts[0];
    FieldObject* object = entry->object;
    u8 brother;
    FieldObject* other;
    if (part->field_C < 0) {
        if (entry->field_B_1) {
            brother = fieldManager->leadingBrother;
        } else if (!sub_80FBD44(fieldManager, &brother)) {
            return 0;
        }
        other = *(fieldManager->objects + brother);
    } else {
        other = *(fieldManager->objects + part->field_C);
    }
    if (!sub_80FBDE0((s16*)part, other, 0x7FFF, 0)) {
        return 0;
    }
    part++;
    return sub_80FBC14((s16*)part, object, other, 0x7FFF, 0x7FFF);
}

u8 sub_80FB99C(FieldManager* fieldManager, MapEventInfoEntry320* entry) {
    MapEventInfoEntry320Part* part = &entry->parts[0];
    FieldObject* object = entry->object;
    u8 brother;
    int index;
    if (part->field_C < 0) {
        if (entry->field_B_1) {
            brother = fieldManager->leadingBrother;
        } else if (!sub_80FBD44(fieldManager, &brother)) {
            return 0;
        }
        index = brother;
    } else {
        index = part->field_C;
    }
    FieldObject* other = *(fieldManager->objects + index);
    if (!sub_80FBDE0((s16*)part, other, 0x7FFF, 0)) {
        return 0;
    }
    part++;
    return sub_80FBC14((s16*)part, object, other, part->field_8, part->field_A);
}

u8 sub_80FBA28(FieldManager* fieldManager, MapEventInfoEntry320* entry) {
    MapEventInfoEntry320Part* part = &entry->parts[0];
    FieldObject* object = entry->object;
    u8 brother;
    int index;
    if (part->field_C < 0) {
        if (entry->field_B_1) {
            brother = fieldManager->leadingBrother;
        } else if (!sub_80FBD44(fieldManager, &brother)) {
            return 0;
        }
        index = brother;
    } else {
        index = part->field_C;
    }
    FieldObject* other = *(fieldManager->objects + index);
    switch ((u16)sub_80E9594(object->x - other->x, object->y - other->y) >> 13) {
        case 0:
            if (other->direction < 2 || other->direction > 6) {
                return 1;
            }
            break;
        case 1:
            if (other->direction <= 2) {
                return 1;
            }
            break;
        case 2:
            if (other->direction >= 1 && other->direction <= 3) {
                return 1;
            }
            break;
        case 3:
            if (other->direction >= 2 && other->direction <= 4) {
                return 1;
            }
            break;
        case 4:
            if (other->direction >= 3 && other->direction <= 5) {
                return 1;
            }
            break;
        case 5:
            if (other->direction >= 4 && other->direction <= 6) {
                return 1;
            }
            break;
        case 6:
            if (other->direction > 4) {
                return 1;
            }
            break;
        case 7:
            if (other->direction > 5 || other->direction == 0) {
                return 1;
            }
            break;
    }
    return 0;
}

extern "C" u8 sub_80FBB50(s16* bounds, FieldObject* object, FieldObject* other, s16 arg3, s16 arg4) {
    if (object->x / 256 - bounds[0] > other->x / 256) {
        return 0;
    }
    if (object->x / 256 + bounds[1] < other->x / 256) {
        return 0;
    }
    if (object->y / 256 - bounds[3] > other->y / 256) {
        return 0;
    }
    if (object->y / 256 + bounds[2] < other->y / 256) {
        return 0;
    }
    if ((object->z + object->height) / 256 - arg4 > (other->z + other->height) / 256) {
        return 0;
    }
    if ((object->z + object->height) / 256 + arg3 < (other->z + other->height) / 256) {
        return 0;
    }
    return 1;
}

extern "C" u8 sub_80FBC14(s16* bounds, FieldObject* object, FieldObject* other, s16 arg3, s16 arg4) {
    int mode = byte_83A05EC[object->field_214_18 * 16 + object->direction + 8];
    s16 a;
    s16 b;
    s16 c;
    s16 d;
    switch (mode) {
        case 0:
            a = bounds[0];
            b = bounds[1];
            c = bounds[2];
            d = bounds[3];
            break;
        case 1:
            a = bounds[3];
            b = bounds[2];
            c = bounds[0];
            d = bounds[1];
            break;
        case 2:
            a = bounds[1];
            b = bounds[0];
            c = bounds[3];
            d = bounds[2];
            break;
        default:
            a = bounds[2];
            b = bounds[3];
            c = bounds[1];
            d = bounds[0];
            break;
    }
    if (object->x / 256 - a > other->x / 256) {
        return 0;
    }
    if (object->x / 256 + b < other->x / 256) {
        return 0;
    }
    if (object->y / 256 - c > other->y / 256) {
        return 0;
    }
    if (object->y / 256 + d < other->y / 256) {
        return 0;
    }
    if ((object->z + object->height) / 256 - arg4 > (other->z + other->height) / 256) {
        return 0;
    }
    if ((object->z + object->height) / 256 + arg3 < (other->z + other->height) / 256) {
        return 0;
    }
    return 1;
}

extern "C" {

// Writes a brother index to brother; returns 0 without writing it.
u8 sub_80FBD44(FieldManager* fieldManager, u8* brother) {
    FieldPlayerCharacter* player =
        (FieldPlayerCharacter*)*(fieldManager->objects + fieldManager->leadingBrother);

    if (!(player->field_20C_0 & player->field_352_3 & player->blocksObjects)) {
        player = (FieldPlayerCharacter*)*(fieldManager->objects + !fieldManager->leadingBrother);
        if (!(player->field_20C_0 & player->field_352_3)) {
            return 0;
        }
        *brother = !fieldManager->leadingBrother;
    } else {
        *brother = fieldManager->leadingBrother;
    }
    return 1;
}

u8 sub_80FBDE0(s16* bounds, FieldObject* object, s16 maxZ, s16 minZ) {
    s16 x = object->x / 256;
    s16 y = object->y / 256;
    s16 height = (object->z + object->height) / 256;

    if (x < bounds[0] || x > bounds[1] || y < bounds[3] || y > bounds[2] || height < minZ) {
        return 0;
    }
    if (height > maxZ) {
        return 0;
    }
    return 1;
}

u8 sub_80FBE5C(FieldManager* fieldManager, MapEventInfoEntry320* entry) {
    if (entry->object->script.field_17E_0) {
        return 1;
    }
    return 0;
}

u8 sub_80FBE7C(FieldManager* fieldManager, MapEventInfoEntry320* entry) {
    FieldObject* object = entry->object;

    if (object->script.field_17E_2 & object->script.field_17E_3) {
        return 0;
    }
    return 1;
}

u8 sub_80FBEA0(FieldManager* fieldManager, MapEventInfoEntry320* entry) {
    MapEventInfoEntry320Part* part = &entry->parts[0];
    FieldObject* object = entry->object;
    u8 brother;

    if (part->field_C < 0) {
        if (entry->field_B_1) {
            brother = fieldManager->leadingBrother;
        } else if (!sub_80FBD44(fieldManager, &brother)) {
            return 0;
        }
        return sub_80FBC14((s16*)part, object, *(fieldManager->objects + brother), part->field_8,
                           part->field_A);
    }
    return sub_80FBC14((s16*)part, object, *(fieldManager->objects + part->field_C), part->field_8,
                       part->field_A);
}

u8 sub_80FBF10(FieldManager* fieldManager, MapEventInfoEntry320* entry) {
    MapEventInfoEntry320Part* part = &entry->parts[0];
    FieldObject* object = entry->object;
    u8 brother;

    if (part->field_C < 0) {
        if (entry->field_B_1) {
            brother = fieldManager->leadingBrother;
        } else if (!sub_80FBD44(fieldManager, &brother)) {
            return 0;
        }
        return sub_80FBC14((s16*)part, object, *(fieldManager->objects + brother), 0x7FFF, 0x7FFF);
    }
    return sub_80FBC14((s16*)part, object, *(fieldManager->objects + part->field_C), 0x7FFF,
                       0x7FFF);
}

u8 sub_80FBF7C(FieldManager* fieldManager, MapEventInfoEntry320* entry) {
    MapEventInfoEntry320Part* part = &entry->parts[0];
    FieldObject* object = entry->object;
    u8 brother;

    if (part->field_C < 0) {
        if (entry->field_B_1) {
            brother = fieldManager->leadingBrother;
        } else if (!sub_80FBD44(fieldManager, &brother)) {
            return 0;
        }
        return sub_80FBB50((s16*)part, object, *(fieldManager->objects + brother), part->field_8,
                           part->field_A);
    }
    return sub_80FBB50((s16*)part, object, *(fieldManager->objects + part->field_C), part->field_8,
                       part->field_A);
}

u8 sub_80FBFEC(FieldManager* fieldManager, MapEventInfoEntry320* entry) {
    MapEventInfoEntry320Part* part = &entry->parts[0];
    FieldObject* object = entry->object;
    u8 brother;

    if (part->field_C < 0) {
        if (entry->field_B_1) {
            brother = fieldManager->leadingBrother;
        } else if (!sub_80FBD44(fieldManager, &brother)) {
            return 0;
        }
        return sub_80FBB50((s16*)part, object, *(fieldManager->objects + brother), 0x7FFF, 0x7FFF);
    }
    return sub_80FBB50((s16*)part, object, *(fieldManager->objects + part->field_C), 0x7FFF,
                       0x7FFF);
}

u8 sub_80FC058(FieldManager* fieldManager, MapEventInfoEntry320* entry) {
    MapEventInfoEntry320Part* part = &entry->parts[0];
    u8 brother;

    if (part->field_C < 0) {
        if (entry->field_B_1) {
            brother = fieldManager->leadingBrother;
        } else if (!sub_80FBD44(fieldManager, &brother)) {
            return 0;
        }
        return sub_80FBDE0((s16*)part, *(fieldManager->objects + brother), part->field_8,
                           part->field_A);
    }
    return sub_80FBDE0((s16*)part, *(fieldManager->objects + part->field_C), part->field_8,
                       part->field_A);
}

u8 sub_80FC0C0(FieldManager* fieldManager, MapEventInfoEntry320* entry) {
    MapEventInfoEntry320Part* part = &entry->parts[0];
    u8 brother;

    if (part->field_C < 0) {
        if (entry->field_B_1) {
            brother = fieldManager->leadingBrother;
        } else if (!sub_80FBD44(fieldManager, &brother)) {
            return 0;
        }
        return sub_80FBDE0((s16*)part, *(fieldManager->objects + brother), 0x7FFF, 0);
    }
    return sub_80FBDE0((s16*)part, *(fieldManager->objects + part->field_C), 0x7FFF, 0);
}

u8 sub_80FC128(FieldManager* fieldManager, MapEventInfoEntry320* entry) {
    MapEventInfoEntry320Part* part = &entry->parts[0];

    return sub_80FBDE0((s16*)part, entry->object, part->field_8, part->field_A);
}

u8 sub_80FC148(FieldManager* fieldManager, MapEventInfoEntry320* entry) {
    FieldObject* object = entry->object;

    return sub_80FBDE0((s16*)&entry->parts[0], object, 0x7FFF, 0);
}

u8 sub_80FC164(FieldManager* fieldManager, MapEventInfoEntry320* entry) {
    FieldObject* object = entry->object;
    MapEventInfoEntry320Part* part = &entry->parts[0];
    u8 index;

    if (part->field_C >= 0) {
        index = part->field_C;
    } else {
        index = fieldManager->leadingBrother;
    }
    if (object->field_0 == index) {
        return 1;
    }
    return 0;
}

} // extern "C"
