#pragma implementation "menu_event_script.h"

#include "global.h"
#include "common.h"
#include "decompress.h"
#include "heap.h"
#include "sprite.h"
#include "asm_processes.h"
#include "field/field.h"
#include "field/field_object.h"
#include "event/event.h"
#include "event/field_event_script.h"
#include "event/text080E9D50.h"
#include "event/menu_event_script.h"
#include "event/message_window.h"
#include "menu/menu.h"
#include "text08199424.h"

inline Tmev::Tmev(u8 priority, char* label) : Process(priority, label) {
    field_28 = NULL;
    field_20 = NULL;
    field_24 = (TmevData*)heap_alloc(1, sizeof(TmevData), "AMEW");
    IWRAM_FILL(0, field_24, sizeof(TmevData));

    CommonEvent::instance->hasResultVariable = off_83B9704[2];
    CommonEvent::instance->argumentCount = off_83B98C4[2];
    CommonEvent::instance->argumentSizes = off_83B9D00[2];
    CommonEvent::instance->argumentSigns = off_83BA13C[2];
    CommonEvent::instance->argumentPropertyIndex = off_83BA4A8[2];
}

inline Tmev::~Tmev() {
    sub_80FAEFC();

    if (field_20 != NULL) {
        delete field_20;
        field_20 = NULL;
    }

    if (field_28 != NULL) {
        delete field_28;
        field_28 = NULL;
    }

    heap_free(field_24);

    CommonEvent::instance->hasResultVariable = off_83B9704[0];
    CommonEvent::instance->argumentCount = off_83B98C4[0];
    CommonEvent::instance->argumentSizes = off_83B9D00[0];
    CommonEvent::instance->argumentSigns = off_83BA13C[0];
    CommonEvent::instance->argumentPropertyIndex = off_83BA4A8[0];
}

void Tmev::update() {
    TmevData* data = field_24;
    EventThread* script = data->scripts;
    EventThread* end;
    u8* index = &data->field_9A0;

    data->field_9A2_0 = 0;
    sub_80F940C();
    *index = 0;

    if (!(script->flags & 0x14)) {
        sub_80FAD6C(script);
    }

    (*index)++;

    for (script++, end = script + 12; script != end; script++, (*index)++) {
        if (!(script->flags & 0x36)) {
            field_24->engineRegisters[35] = *index - 1;
            sub_80FAD6C(script);
        }
    }

    if (field_28->field_4->field_1B2) {
        field_28->field_4->field_1B2 = field_28->sub_80E635C();
    }

    if (field_24->field_9A3_0) {
        s16 i;
        struc_3000FC8Entry* entry;

        for (i = 0, entry = field_20->entries; i < 4; i++, entry++) {
            if (field_20->sub_80E8EA0(i)) {
                if (entry->field_E) {
                    MenuEventData* object = &((Menu*)parentProcess)->field_158[entry->field_C];

                    entry->field_8 = object->field_14 / 256;
                    entry->field_A = object->field_18 / 256 - object->field_3D;
                }

                field_20->sub_80E8E78(i);
            }
        }
    }
}

void Tmev::sub_80F909C(int x, int y, u8** texts) {
    s16 tailX = x;
    u16 flags = 9;
    FieldObject* leader =
        *(((FieldManager*)parentProcess)->objects + ((FieldManager*)parentProcess)->leadingBrother);
    int leaderX;
    int leaderY;
    u16 columns;
    s16 tailOffset;
    u8 side;

    ((FieldManager*)parentProcess)
        ->get_fobj_screen_pos(((FieldManager*)parentProcess)->leadingBrother, &leaderX, &leaderY);

    if (y > 84) {
        side = 2;
        if (y - 8 + leader->field_283 > leaderY) {
            side = 0x82;
            if (160 - y > 48) {
                side = 1;
            }
        }
    } else {
        side = 1;
        if (y < leaderY) {
            side = 0x81;
            if (y - 8 > 48) {
                side = 2;
            }
        }
    }

    if (side & 0x80) {
        int dx = leaderX - x;

        if (dx >= 0) {
            if (dx < 16) {
                flags |= 0xC0;
                tailX -= 24;
            }
        } else if (dx > -16) {
            flags |= 0x40;
            tailX += 24;
        }
    }

    flags |= (side << 8) & 0x300;

    if ((flags & 0x300) == 0x200) {
        y -= 61;
    } else {
        y -= 2;
    }

    if (y < 0) {
        y = 0;
        if (flags & 0x100) {
            y = 16;
            flags |= 0x40;
        }
    } else if (y + 44 >= 160) {
        y = 120;
        if (flags & 0x200) {
            y = 104;
            flags |= 0x40;
        }
    }

    columns = (field_28->sub_80E9310(texts) >> 16) & 0xFF;

    if (x < 0) {
        tailX = 32;
        flags = (flags & ~0x80) | 0x40;
    } else if (x >= 240) {
        tailX = 208;
        flags |= 0xC0;
    }

    x -= columns * 4 + 16;
    if (x + 24 > tailX) {
        x = tailX - 24;
    } else if (x + columns * 8 + 8 < tailX) {
        x = tailX - (columns * 8 + 8);
    }

    if (tailX < 24) {
        if (flags & 0x80 && flags & 0x40) {
            tailX += 48;
        } else {
            tailX = 24;
        }

        x = 0;
        flags = (flags & ~0x80) | 0x40;
        if (x < tailX - columns * 2 - 24) {
            x = tailX - columns * 2 - 24;
        }
    } else if (tailX >= 216) {
        if (!(flags & 0x80) && flags & 0x40) {
            tailX -= 48;
        } else {
            tailX = 200;
        }

        x = 208 - columns * 8;
        flags |= 0xC0;
        if (x > tailX - 24) {
            x = tailX - 24;
        }
    }

    if (x < 0) {
        x = 0;
    } else if (x + columns * 8 + 32 > 240) {
        x = 208 - columns * 8;
    }

    tailOffset = tailX - x;
    flags -= 0x100;
    field_28->sub_80E5BCC(4, x, y, columns, 3, tailOffset, flags, 0, (s32)texts);
}

struc_80E94AC* Tmev::sub_80F92DC(u8 bg, u8 palette, void* tiles, int size, u16* tilemap, u16 arg6,
                                 u16 arg7, u8 arg8, u8 arg9) {
    TmevData* data = field_24;

    dword_3000D44->field_20 = arg7;
    dword_3000D44->field_28_2 = arg8;
    field_28 = new (0, "AMMW", 0) struc_3000FCC(tiles, size, 10);
    field_28->sub_80E5AA0(bg, palette, tilemap, 2, arg6, &data->engineRegisters[36], NULL, NULL);
    field_28->field_4->field_1B8_1 = 0;
    field_20 = new (0, "AMBW", 0) struc_3000FC8;
    field_24->field_9A3_0 = arg9 == 0;

    if (arg9 == 0) {
        s16 i;
        MenuEventData* object;

        for (i = 12, object = ((Menu*)parentProcess)->field_158; i > 0; i--, object++) {
            object->field_0 = NULL;
            object->field_3A = 0x100;
            object->field_3C_0 = 1;
        }
    }

    return field_28->sub_80E92A8();
}

void Tmev::sub_80F940C() {
    s16 i;
    EventThread* script;

    for (i = 1, script = field_24->scripts; i > 0; i--, script++) {
        if (script->flags & 0x10) {
            sub_80EA778(script);
        }
    }

    for (i = 0; i < 12; i++, script++) {
        if (script->flags & 0x84) {
            continue;
        }

        if (script->flags & 2) {
            sub_80FAEC4(script, i);
        }

        if (script->flags & 0x20) {
            sub_80FAE64(script, i);
        }

        if (script->flags & 0x10) {
            sub_80EA778(script);
        }
    }
}

void Tmev::sub_80F94A8() {
    if (field_24->field_9A3_0) {
        s16 i;
        MenuEventData* object;

        for (i = 12, object = ((Menu*)parentProcess)->field_158; i > 0; object++, i--) {
            if (object->field_0 != NULL) {
                sprite_destroy(object->field_0);
                object->field_0 = NULL;
                object->field_3A = 0x100;
                object->field_3C_0 = 1;
            }
        }
    }

    IWRAM_FILL(0, field_24->engineFlags, sizeof(field_24->engineFlags));
    IWRAM_FILL(0, field_24->engineRegisters, sizeof(field_24->engineRegisters));
    field_24->field_9A1 = 0;
}

void Tmev::sub_80F9544(u8 index) {
    MenuEventData* object = &((Menu*)parentProcess)->field_158[index];
    Sprite* sprite = object->field_0;

    if (sprite != NULL) {
        object->field_12 = sprite->field_E;
        object->field_F = sprite->speed;
        object->field_10_3 = sprite->priority0;
        object->field_10_5 = sprite->priority1;
        object->field_10_7 = sprite->priority2;
        object->field_10_9 = sprite->priority3;
    } else {
        object->field_12 = 0x8000;
        object->field_F = 16;
        object->field_10_9 = 1;
        object->field_10_7 = 1;
        object->field_10_5 = 1;
        object->field_10_3 = 1;
    }
}

void Tmev::sub_80F95FC(u8 index) {
    MenuEventData* object = &((Menu*)parentProcess)->field_158[index];
    Sprite* sprite = object->field_0;

    sprite->field_E = object->field_12;
    sprite->speed = object->field_F;
    sprite->priority0 = object->field_10_3;
    sprite->priority1 = object->field_10_5;
    sprite->priority2 = object->field_10_7;
    sprite->priority3 = object->field_10_9;
}

bool Tmev::sub_80F9668(EventThread* script) {
    if (script->position != script->endPosition) {
        return false;
    }

    if (script->flags & 8) {
        EventThread* parent = &field_24->scripts[script->parentIndex];

        parent->flags &= ~4;
        script->flags &= ~8;
    }

    if (!(script->flags & ~1)) {
        if (script->nextPosition != NULL) {
            script->position = script->nextPosition;
            script->endPosition = script->nextEndPosition;
            script->flags = script->nextFlags;
            script->parentIndex = script->nextParentIndex;
            script->nextEndPosition = NULL;
            script->nextPosition = NULL;
            script->nextFlags = 0;
            script->nextParentIndex = 0;
            return false;
        }

        script->flags = 0;
    }

    if (field_24->field_9A0 == 0 && field_24->field_9A1 != 1) {
        field_24->field_9A1 = 0;
    }

    return true;
}

s8 Tmev::executeNextCommand(EventThread* script, s32* arguments) {
    switch (script->currentOpcode) {
        case 0:
            return commandEnd(script);
        case 1:
            return commandReturn(script);
        case 2:
            return commandCall(script, arguments);
        case 3:
            return commandWaitFrames(script, arguments);
        case 4:
            return sub_80F9D5C(script, arguments, field_24->field_9A0);
        case 5:
            return sub_80FAD2C(script, arguments);
        case 6:
            return sub_80FACCC(script, arguments, field_24->field_9A0);
        case 7:
            return sub_80FAC5C(script, arguments);
        case 9:
            return sub_80FAC30(script, arguments);
        case 13:
            return sub_80FA734(script, arguments);
        case 16:
            return sub_80FAAA0(script, arguments);
        case 17:
            return sub_80FAA34(script, arguments);
        case 18:
            return sub_80FA960(script, arguments);
        case 19:
            return sub_80FA908(script, arguments);
        case 20:
            return sub_80FA8A4(script, arguments);
        case 21:
            return sub_80EB11C(field_28, script, arguments);
        case 23:
            return sub_80FA2F0(field_28, script, arguments);
        case 22:
            return sub_80E9D50(field_28, script, arguments);
        case 24:
            return commandWaitForUserInput(field_28, script, arguments);
        case 25:
            return sub_80EB09C(field_28, script, arguments);
        case 26:
            return sub_80EB05C(field_28, script, arguments);
        case 31:
            return sub_80EB048(field_28, arguments);
        case 35:
            return sub_80EAFB4(script, arguments);
        case 36:
            return sub_80EAF4C(script, arguments);
        case 37:
            return commandSoundEffect(script, arguments);
        case 38:
            return sub_80EAEE0(script, arguments);
        case 28:
            return sub_80EAEBC(field_28, script, arguments);
        case 29:
            return sub_80EAE9C(script, arguments);
        case 30:
            return sub_80EAE70(script, arguments, field_24->engineRegisters);
        case 32:
            return sub_80EAE30(field_20, script, arguments);
        case 33:
            return sub_80FA600(script, arguments);
        case 34:
            return sub_80EADEC(field_20, script, arguments);
        case 39:
            return sub_80EADC4(script, arguments);
        case 40:
            return sub_80EAD98(script, arguments);
        case 41:
            return sub_80EAD7C(script, arguments);
        case 42:
            return sub_80E9E10(script, arguments);
        case 43:
            return sub_80EACDC(script, arguments, field_24->engineRegisters);
        case 44:
            return sub_80FA6DC(script, arguments);
        case 47:
            return sub_80FA6BC(script);
        case 49:
            return sub_80E9EE0(script, arguments);
        case 50:
            return sub_80EA064(script, arguments);
        case 51:
            return sub_80EAC78(script, arguments, field_24->engineRegisters);
        case 52:
            return sub_80EA144(script, arguments, field_24->engineRegisters);
        case 53:
            return sub_80EA358(script, arguments, field_24->engineRegisters);
        case 54:
            return commandCalculate(script, arguments, field_24->engineRegisters, field_24->engineFlags,
                                    NULL);
        case 55:
            return sub_80EAB20(script, arguments);
        case 57:
            return sub_80EAA84(script, arguments, field_24->engineRegisters);
        case 58:
            return sub_80EAA5C(script, arguments, field_24->engineRegisters);
        case 59:
            return sub_80EAA04(script, arguments);
        case 60:
            return sub_80EA9B8(script, arguments);
        case 56:
            return sub_80EAB00(script, arguments);
        case 61:
            return sub_80EA9A8(script, arguments);
        case 63:
            return commandConditionalJump(script, arguments);
        case 65:
            return sub_80EA968(script, arguments, field_24->engineRegisters);
        case 66:
            return sub_80EA940(script, arguments);
        case 67:
            return sub_80EA928(script, arguments);
        case 70:
            return commandSetCompareValue(script, arguments);
        case 68:
            return sub_80EA904(script);
        case 69:
            return sub_80EA478(script, arguments);
        case 71:
            return commandCompareJump(script, arguments);
        case 72:
            return sub_80EA8A4(script, arguments);
        case 73:
            return sub_80EA88C(script, arguments);
        case 74:
            return sub_80EA854(script, arguments, field_24->engineRegisters);
        case 77:
            return sub_80F9E64(script, arguments);
        case 78:
            return sub_80F9F2C(script, arguments);
        case 79:
            return sub_80FACA4(script, arguments);
        case 80:
            return sub_80FA078(script, arguments);
        case 81:
            return sub_80FA180(script, arguments);
        case 82:
            return sub_80FA220(script, arguments);
        case 83:
            return sub_80FAB9C(script, arguments);
        case 84:
            return sub_80FAB18(script, arguments);
        case 85:
            return sub_80FA104(script, arguments);
        case 86:
            return sub_80FA9C4(script, arguments);
        case 87:
            return sub_80EAACC(script, arguments);
        case 88:
            return sub_80FA818(script, arguments);
        case 89:
            return sub_80FA7E4(script);
        case 90:
            return sub_80FA7C4(script, arguments);
        case 91:
            return sub_80FA7A0(script, arguments);
    }

    return TRUE;
}

s8 Tmev::sub_80F9D5C(EventThread* script, s32* arguments, u8 index) {
    EventThread* target = field_24->scripts + arguments[1] + 1;
    int flags = 1;

    if (arguments[0] & flags) {
        script->flags |= 4;
        flags = 9;
    }

    switch (arguments[0]) {
        case 0:
        case 1:
            startScript(target, script->position, (u8*)arguments[2], flags, index);
            script->position = (u8*)arguments[2];
            break;

        case 2:
        case 3:
            startScript(target, (u8*)arguments[2], NULL, flags, index);
            break;

        case 4:
        case 5:
            if (!(target->flags & 1)) {
                startScript(target, script->position, (u8*)arguments[2], flags, index);
            } else {
                replaceNextScript(target, script->position, (u8*)arguments[2], flags, index);
            }

            script->position = (u8*)arguments[2];
            break;

        case 6:
        case 7:
            if (!(target->flags & 1)) {
                startScript(target, (u8*)arguments[2], NULL, flags, index);
            } else {
                replaceNextScript(target, (u8*)arguments[2], NULL, flags, index);
            }
            break;
    }

    return !(script->flags & 4);
}

s8 Tmev::sub_80F9E64(EventThread* script, s32* arguments) {
    switch (arguments[0]) {
        case 0:
        case 1:
            ((Menu*)parentProcess)->field_158[field_24->field_9A0 - 1].field_3C_0 = arguments[0] & 1;
            break;

        case 2:
            ((Menu*)parentProcess)->field_158[field_24->field_9A0 - 1].field_0->field_E = 0;
            break;

        case 3:
            ((Menu*)parentProcess)->field_158[field_24->field_9A0 - 1].field_0->field_E = 0xF000;
            break;

        case 4:
            ((Menu*)parentProcess)->field_158[field_24->field_9A0 - 1].field_0->field_E = 0x8000;
            break;
    }

    return TRUE;
}

s8 Tmev::sub_80F9F2C(EventThread* script, s32* arguments) {
    u8 index = field_24->field_9A0 - 1;
    Sprite* sprite;
    u16 value;

    switch (*arguments++) {
        case 0:
            if (*arguments & 0x40) {
                ((Menu*)parentProcess)->field_158[index].field_3A = (*arguments & 0xF) << 4;
            } else {
                ((Menu*)parentProcess)->field_158[index].field_3A = *arguments << 8;
            }
            break;

        case 1:
            if (*arguments & 0x40) {
                ((Menu*)parentProcess)->field_158[index].field_0->speed = *arguments & 0xF;
            } else {
                ((Menu*)parentProcess)->field_158[index].field_0->speed = *arguments << 4;
            }
            break;

        case 2:
            sprite = ((Menu*)parentProcess)->field_158[index].field_0;
            value = ((Menu*)parentProcess)->field_158[*arguments].field_0->field_E;

            if (value > 0) {
                sprite->field_E = value - 1;
            }
            break;

        case 3:
            sprite = ((Menu*)parentProcess)->field_158[index].field_0;
            value = ((Menu*)parentProcess)->field_158[*arguments].field_0->field_E;

            if (value > 0xF000) {
                sprite->field_E = value + 1;
            }
            break;

        case 4:
            ((Menu*)parentProcess)->field_158[index].field_3D = *arguments;
            break;

        case 5:
            ((Menu*)parentProcess)->field_158[index].field_0->priority0 =
                ((Menu*)parentProcess)->field_158[index].field_0->priority1 = *arguments;
            break;
    }

    return TRUE;
}

s8 Tmev::sub_80FA078(EventThread* script, s32* arguments) {
    u8 index = *arguments++;

    switch (*arguments++) {
        case 0:
            if (*arguments & 0x40) {
                ((Menu*)parentProcess)->field_158[index].field_3A = (*arguments & 0xF) << 4;
            } else {
                ((Menu*)parentProcess)->field_158[index].field_3A = *arguments << 8;
            }
            break;

        case 1:
            if (*arguments & 0x40) {
                ((Menu*)parentProcess)->field_158[index].field_0->speed = *arguments & 0xF;
            } else {
                ((Menu*)parentProcess)->field_158[index].field_0->speed = *arguments << 4;
            }
            break;
    }

    return TRUE;
}

u8 Tmev::sub_80FA104(EventThread* script, s32* arguments) {
    Sprite* sprite;

    sub_80F9544(arguments[0]);
    ((Menu*)parentProcess)->sub_8121910(arguments[0], arguments[1]);
    ((Menu*)parentProcess)->sub_81218E4(arguments[0], arguments[2], 0);
    sub_80F95FC(arguments[0]);

    sprite = ((Menu*)parentProcess)->field_158[arguments[0]].field_0;
    sprite->paused = FALSE;
    sprite->hFlip = arguments[3];

    return sub_80EA60C(script, sprite, arguments[4], 0);
}

s8 Tmev::sub_80FA180(EventThread* script, s32* arguments) {
    int mode = (arguments[1] >> 1) & 3;
    int relative = arguments[1] & 1;
    u8 index = field_24->field_9A0 - 1;

    if (arguments[0]) {
        arguments[2] <<= 4;
        arguments[3] <<= 4;
    }

    if (mode == 1) {
        if (arguments[4] & 0x40) {
            arguments[4] = (arguments[4] & 0xF) << 4;
        } else {
            arguments[4] <<= 8;
        }

        if (arguments[4]) {
            ((Menu*)parentProcess)->field_158[index].field_3A = arguments[4];
        }
    }

    ((Menu*)parentProcess)
        ->sub_8120C54(index, mode, relative, arguments[2], arguments[3], arguments[4]);
    script->flags |= 2;

    return FALSE;
}

s8 Tmev::sub_80FA220(EventThread* script, s32* arguments) {
    u8 index = field_24->field_9A0 - 1;
    int x;
    int y;

    if (arguments[0] & 2) {
        arguments[1] <<= 4;
        arguments[2] <<= 4;

        if ((arguments[0] & 1) == 0) {
            arguments[1] += 8;
            arguments[2] += 8;
        }
    }

    if (arguments[0] & 1) {
        x = ((Menu*)parentProcess)->field_158[index].field_14;
        y = ((Menu*)parentProcess)->field_158[index].field_18;
    } else {
        x = y = 0;
    }

    ((Menu*)parentProcess)->field_158[index].field_14 = (arguments[1] << 8) + x;
    ((Menu*)parentProcess)->field_158[index].field_18 = (arguments[2] << 8) + y;
    ((Menu*)parentProcess)->field_158[index].field_0->xPosition = arguments[1] + x / 256;
    ((Menu*)parentProcess)->field_158[index].field_0->yPosition = arguments[2] + y / 256;

    return FALSE;
}

s8 Tmev::sub_80FA2F0(struc_3000FCC* windows, EventThread* script, s32* arguments) {
    int x = ((Menu*)parentProcess)->field_158[arguments[1]].field_14 / 256;
    int y = ((Menu*)parentProcess)->field_158[arguments[1]].field_18 / 256;
    u8 objectHeight = ((Menu*)parentProcess)->field_158[arguments[1]].field_3D;
    s16 tailX = x;
    u8 height = word_83BA4B4[(u8)arguments[2]];
    u16 flags = (arguments[3] & 0x1F) | ((arguments[3] << 1) & 0x3C0) | ((arguments[3] << 2) & 0x800);
    u16 columns;
    u8 width;
    s16 tailOffset;

    if ((flags & 3) == 2) {
        if (height <= 3) {
            height = 4;
        } else {
            height = (height + 1) & ~1;
        }
    }

    if ((flags & 0x300) == 0) {
        u8 side = 2;

        if (y - objectHeight - (s16)(height + 3) * 8 < 0) {
            side = 1;
        }

        flags |= (side << 8) & 0x300;
    } else if (flags & 0x40) {
        s16 dx = (flags & 0x80) ? -24 : 24;

        tailX += dx;
    }

    if ((flags & 0x300) == 0x200) {
        y -= (height + 2) * 8 + objectHeight + 13;
    } else {
        y -= 2;
    }

    if (y < 0) {
        y = 0;
        if (flags & 0x100) {
            y = 16;
            flags |= 0x40;
        }
    } else if (y + height * 8 + 20 >= 160) {
        y = 144 - height * 8;
        if (flags & 0x200) {
            y -= 16;
            flags |= 0x40;
        }
    }

    columns = (arguments[2] >> 8) & 0xFF;
    if (columns == 0) {
        columns = (field_28->sub_80E9310((u8**)arguments[5]) >> 16) & 0xFF;
    }

    if ((flags & 3) == 2) {
        columns = (columns + 2) / 3 * 3;
        if (columns & 1) {
            x += 4;
        }
    }

    width = columns;
    if (width == 0) {
        width = columns = 2;
    }

    if (x < 0) {
        tailX = 32;
        flags = (flags & ~0x80) | 0x40;
    } else if (x >= 240) {
        tailX = 208;
        flags |= 0xC0;
    }

    x -= columns * 4 + 16;
    if (x + 24 > tailX) {
        x = tailX - 24;
    } else if (x + columns * 8 + 8 < tailX) {
        x = tailX - (columns * 8 + 8);
    }

    if (tailX < 24) {
        if (flags & 0x80 && flags & 0x40) {
            tailX += 48;
        } else {
            tailX = 24;
        }

        x = 0;
        flags = (flags & ~0x80) | 0x40;
        if (x < tailX - columns * 2 - 24) {
            x = tailX - columns * 2 - 24;
        }
    } else if (tailX >= 216) {
        if (!(flags & 0x80) && flags & 0x40) {
            tailX -= 48;
        } else {
            tailX = 216;
        }

        x = 208 - columns * 8;
        flags |= 0xC0;
        if (x > tailX - 24) {
            x = tailX - 24;
        }
    }

    if (x < 0) {
        x = (flags & 3) == 2 ? tailX % 8 : 0;
    } else if (x + columns * 8 + 32 > 240) {
        x = 208 - columns * 8 + ((flags & 3) == 2 ? tailX % 8 - 8 : 0);
    }

    tailOffset = tailX - x;
    flags -= 0x100;
    field_28->sub_80E5BCC(arguments[0], x, y, width, height, tailOffset, flags, arguments[4],
                          arguments[5]);

    return TRUE;
}

s8 Tmev::sub_80FA600(EventThread* script, s32* arguments) {
    u8 objectIndex = field_24->field_9A0 - 1;
    int x;
    int y;
    u8 index;

    x = y = 0;

    if (arguments[2]) {
        x = ((Menu*)parentProcess)->field_158[objectIndex].field_14 / 256;
        y = ((Menu*)parentProcess)->field_158[objectIndex].field_18 / 256
            - ((Menu*)parentProcess)->field_158[objectIndex].field_3D;
    }

    if (arguments[5] == 0xFF) {
        arguments[5] = byte_83B950C[arguments[1]];
    }

    index = field_20->sub_80E8878(arguments[0], arguments[1], arguments[2], arguments[3], arguments[4],
                                  arguments[5]);

    if (index != 0x3F) {
        struc_3000FC8Entry* entry = &field_20->entries[index];

        entry->field_8 = x;
        entry->field_A = y;
        field_20->sub_80E8E78(index);
    }

    return TRUE;
}

s8 Tmev::sub_80FA6BC(EventThread* script) {
    if (((Menu*)parentProcess)->sub_81219C4()) {
        script->position = script->commandPosition;
        return FALSE;
    }

    return TRUE;
}

s8 Tmev::sub_80FA6DC(EventThread* script, s32* arguments) {
    if (arguments[0] & 1) {
        ((Menu*)parentProcess)->sub_81219EC();
    } else {
        ((Menu*)parentProcess)->sub_8121A20();
    }

    return TRUE;
}

s8 Tmev::sub_80FA700(EventThread* script) {
    if (((Menu*)parentProcess)->sub_81218E0() != 1) {
        script->position = script->commandPosition;
        return FALSE;
    }

    field_24->field_9A1 = 2;

    return TRUE;
}

s8 Tmev::sub_80FA734(EventThread* script, s32* arguments) {
    u8 index = field_24->field_9A0 - 1;
    s32 x;
    s32 y;
    s32 z;

    sub_80EA6D4(arguments, &x, &y, &z);
    arguments += 3;
    ((Menu*)parentProcess)->sub_8120C54(index, arguments[0] & 3, 1, x, y, arguments[1]);
    script->flags |= 2;

    return FALSE;
}

s8 Tmev::sub_80FA7A0(EventThread* script, s32* arguments) {
    switch (arguments[0]) {
        case 0:
            ((Menu*)parentProcess)->sub_81218C8();
            break;

        case 1:
            ((Menu*)parentProcess)->sub_81218D4();
            break;
    }

    return TRUE;
}

u8 Tmev::sub_80FA7C4(EventThread* script, s32* arguments) {
    field_24->field_9A1 = 1;

    return commandReturn(script);
}

s8 Tmev::sub_80FA7E4(EventThread* script) {
    if (field_24->field_9A2_0 | gDecompressJobCount) {
        script->position = script->commandPosition;
        return FALSE;
    }

    return TRUE;
}

s8 Tmev::sub_80FA818(EventThread* script, s32* arguments) {
    Sprite* sprite = sprite_create(0, arguments[0]);

    sprite_set_animation(sprite, 0);
    field_24->sprites[field_24->field_9A2_1++] = sprite;
    field_24->field_9A2_0 = 1;

    return FALSE;
}

s8 Tmev::sub_80FA8A4(EventThread* script, s32* arguments) {
    ((Menu*)parentProcess)
        ->sub_81218E4(arguments[0], ((Menu*)parentProcess)->field_158[arguments[0]].field_0->field_24,
                      arguments[1]);
    ((Menu*)parentProcess)->field_158[arguments[0]].field_0->hFlip = arguments[2];
    ((Menu*)parentProcess)->field_158[arguments[0]].field_0->paused = TRUE;

    return TRUE;
}

s8 Tmev::sub_80FA908(EventThread* script, s32* arguments) {
    ((Menu*)parentProcess)->sub_81218E4(arguments[0], arguments[1], arguments[2]);
    ((Menu*)parentProcess)->field_158[arguments[0]].field_0->hFlip = arguments[3];
    ((Menu*)parentProcess)->field_158[arguments[0]].field_0->paused = TRUE;

    return TRUE;
}

u8 Tmev::sub_80FA960(EventThread* script, s32* arguments) {
    Sprite* sprite;

    ((Menu*)parentProcess)->sub_81218E4(arguments[0], arguments[1], 0);

    sprite = ((Menu*)parentProcess)->field_158[arguments[0]].field_0;
    sprite->hFlip = arguments[2];
    sprite->paused = FALSE;

    return sub_80EA60C(script, sprite, arguments[3], 0);
}

s8 Tmev::sub_80FA9C4(EventThread* script, s32* arguments) {
    sub_80F9544(arguments[0]);
    ((Menu*)parentProcess)->sub_8121910(arguments[0], arguments[1]);
    ((Menu*)parentProcess)->sub_81218E4(arguments[0], arguments[2], arguments[3]);
    sub_80F95FC(arguments[0]);

    ((Menu*)parentProcess)->field_158[arguments[0]].field_0->hFlip = arguments[4];
    ((Menu*)parentProcess)->field_158[arguments[0]].field_0->paused = TRUE;

    return TRUE;
}

s8 Tmev::sub_80FAA34(EventThread* script, s32* arguments) {
    u8 index = field_24->field_9A0 - 1;

    ((Menu*)parentProcess)->sub_81218E4(index, arguments[0], arguments[1]);
    ((Menu*)parentProcess)->field_158[index].field_0->hFlip = arguments[2];
    ((Menu*)parentProcess)->field_158[index].field_0->paused = TRUE;

    return TRUE;
}

u8 Tmev::sub_80FAAA0(EventThread* script, s32* arguments) {
    u8 index = field_24->field_9A0 - 1;
    Sprite* sprite;

    ((Menu*)parentProcess)->sub_81218E4(index, arguments[0], 0);

    sprite = ((Menu*)parentProcess)->field_158[index].field_0;
    sprite->paused = FALSE;
    sprite->hFlip = arguments[1];

    return sub_80EA60C(script, sprite, arguments[2], 0);
}

s8 Tmev::sub_80FAB18(EventThread* script, s32* arguments) {
    u8 index = field_24->field_9A0 - 1;

    sub_80F9544(index);
    ((Menu*)parentProcess)->sub_8121910(index, arguments[0]);
    ((Menu*)parentProcess)->sub_81218E4(index, arguments[1], arguments[2]);
    sub_80F95FC(index);

    ((Menu*)parentProcess)->field_158[index].field_0->hFlip = arguments[3];
    ((Menu*)parentProcess)->field_158[index].field_0->paused = TRUE;

    return TRUE;
}

u8 Tmev::sub_80FAB9C(EventThread* script, s32* arguments) {
    u8 index = field_24->field_9A0 - 1;
    Sprite* sprite;

    sub_80F9544(index);
    ((Menu*)parentProcess)->sub_8121910(index, arguments[0]);
    ((Menu*)parentProcess)->sub_81218E4(index, arguments[1], 0);
    sub_80F95FC(index);

    sprite = ((Menu*)parentProcess)->field_158[index].field_0;
    sprite->paused = FALSE;
    sprite->hFlip = arguments[2];

    return sub_80EA60C(script, sprite, arguments[3], 0);
}

s8 Tmev::sub_80FAC30(EventThread* script, s32* arguments) {
    startScript(&dword_3000FD0->scripts[3], (u8*)arguments[1], NULL, 1, 0xFF);

    return TRUE;
}

s8 Tmev::sub_80FAC5C(EventThread* script, s32* arguments) {
    EventThread* target = field_24->scripts + arguments[0] + 1;
    Sprite* sprite = ((Menu*)parentProcess)->field_158[arguments[0]].field_0;

    target->flags = 0;
    target->position = target->endPosition;
    sprite->animationEndAction = 1;

    return TRUE;
}

s8 Tmev::sub_80FACA4(EventThread* script, s32* arguments) {
    ((Menu*)parentProcess)->field_158[arguments[0]].field_3C_0 = arguments[1];

    return TRUE;
}

s8 Tmev::sub_80FACCC(EventThread* script, s32* arguments, u8 index) {
    EventThread* target = &field_24->scripts[1];
    u8 count = 12;
    s16 i;

    if (arguments[0] == 0) {
        target += arguments[1];
        count = 1;
    }

    for (i = count; i > 0; i--, target++) {
        if (target->flags & 1 && target->parentIndex == index) {
            script->position = script->commandPosition;
            return FALSE;
        }
    }

    return TRUE;
}

s8 Tmev::sub_80FAD2C(EventThread* script, s32* arguments) {
    EventThread* target = field_24->scripts + arguments[1] + 1;

    switch (arguments[0]) {
        case 0:
            target->flags |= 4;
            break;

        case 1:
            target->flags &= ~4;
            break;
    }

    return TRUE;
}

bool Tmev::sub_80FAD6C(EventThread* script) {
    s32 arguments[13];

    if (!(script->flags & 1)) {
        return false;
    }

    while (!sub_80F9668(script)) {
        CommonEvent::readCommand(script, arguments, CommonEvent::instance, field_24->engineRegisters,
                                 field_24->engineFlags, NULL);
        if (!executeNextCommand(script, arguments)) {
            break;
        }
    }

    return true;
}

void Tmev::sub_80FADD4() {
    s16 i;
    Sprite** sprite;

    for (i = field_24->field_9A2_1, sprite = field_24->sprites; i > 0; i--, sprite++) {
        if (*sprite != NULL) {
            sprite_destroy(*sprite);
            *sprite = NULL;
        }
    }

    field_24->field_9A2_1 = 0;
    field_24->field_9A2_0 = 0;
}

void Tmev::sub_80FAE34() {
    s16 i;
    EventThread* script;

    for (i = 13, script = field_24->scripts; i > 0; script++, i--) {
        IWRAM_FILL(0, script, sizeof(*script));
    }
}

void Tmev::sub_80FAE64(EventThread* script, u8 index) {
    Sprite* sprite = ((Menu*)parentProcess)->field_158[index].field_0;

    sprite->animationEndAction = 1;

    if (sprite->animationComplete) {
        if (--script->waitFrames == 0) {
            sprite->paused = TRUE;
            script->flags ^= 0x20;
        }

        sprite->animationEndAction = 0;
    }
}

void Tmev::sub_80FAEC4(EventThread* script, u8 index) {
    if (((Menu*)parentProcess)->sub_8120E90(index) == 1) {
        script->flags ^= 2;
    }
}

u8 Tmev::sub_80FAEEC() {
    return field_24->field_9A1;
}

void Tmev::sub_80FAEFC() {
    sub_80F94A8();
    sub_80FADD4();
    CommonEvent::instance->savedFlags[56] &= ~1;
}

void Tmev::sub_80FAF28() {
    if (field_24->field_9A3_0) {
        s16 i;
        MenuEventData* object;

        for (i = 12, object = ((Menu*)parentProcess)->field_158; i > 0; object++, i--) {
            if (object->field_0 != NULL) {
                object->field_0->speed = 0;
            }
        }
    }

    sub_80FAE34();
}

void Tmev::sub_80FAF78() {
    sub_80FAE34();
    sub_80F94A8();
}

void Tmev::sub_80FAF8C(u8* position) {
    startScript(&field_24->scripts[0], position, NULL, 1, 0xFF);
    field_24->field_9A1 = 2;
}

void Tmev::sub_80FAFBC() {
    field_28->sub_80E6FB8(4);
    field_28->sub_80E7118(0x10);
}
