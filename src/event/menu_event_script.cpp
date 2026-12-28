#include "global.h"
#include "common.h"
#include "heap.h"
#include "sprite.h"
#include "asm_processes.h"
#include "field/field.h"
#include "field/field_object.h"
#include "event/event.h"
#include "event/text080E9D50.h"
#include "event/menu_event_script.h"
#include "event/message_window.h"
#include "menu/menu.h"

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

    dword_3001034(0, field_24->engineFlags, sizeof(field_24->engineFlags));
    dword_3001034(0, field_24->engineRegisters, sizeof(field_24->engineRegisters));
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
