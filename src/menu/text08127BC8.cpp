#include "global.h"
#include "common.h"
#include "decompress.h"
#include "heap.h"
#include "menu/save.h"
#include "menu/text08127BC8.h"

#define IWRAM_DIV(a, b)                                                                                \
    (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))(a, b))

#define IWRAM_MOD(a, b)                                                                                \
    (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_8198350 - (u8*)&loc_8198220)))(a, b))

void sub_8127BC8(struct LoadMenuEntry* entry, u8 slot) {
    struct SaveData* save = gSaveData;
    u32 value;

    entry->field_14 = save->slots[slot].data.field_1C.field_0[0].level;
    entry->field_15 = save->slots[slot].data.field_1C.field_0[1].level;
    entry->items[0] = save->slots[slot].data.field_1C.field_78[0];
    entry->items[1] = save->slots[slot].data.field_1C.field_78[1];
    entry->field_10 = save->slots[slot].data.field_1C.field_88;

    value = IWRAM_DIV(save->slots[slot].data.field_6EC, 216000);
    if (value > 99) {
        entry->field_17 = 59;
        entry->field_16 = 99;
    } else {
        entry->field_16 = value;
        value = IWRAM_DIV(save->slots[slot].data.field_6EC, 3600);
        entry->field_17 = IWRAM_MOD(value, 60);
    }

    //! Possible fake match: a separate variable for the brother gives different registers.
    value = save->slots[slot].data.leadingBrother;
    entry->field_12 = save->slots[slot].data.field_4[value].roomId;

    if (!save->slots[slot].data.brothersTogether && !save->slots[slot].data.field_0_18) {
        entry->field_18 = save->slots[slot].data.leadingBrother;
    } else {
        entry->field_18 = 2;
    }
}

void sub_8127CDC(void* tiles, u8 columns, u16 x, u16 y, char* text, u8 color) {
    u32** font = sub_81980C8(1);

    y += (font[0][0] & 0xF) * 4;
    y++;
    color &= 0xF;

    while (*text != 0 && x + 8 <= columns * 8) {
        int k;
        int c;

        do {
            c = *text++;
        } while (c == 0xFF);
        k = 0xFF - c;
        if (k == 0xFF) {
            break;
        }
        if (k > 1) {
            k = 0;
        } else {
            if (font[k] == NULL) {
                continue;
            }
            c = *text++;
        }
        sub_8199E48(tiles, columns, x, y, font[k], c, color, 0);
        x += ((font[k][(c / 8) + 1] >> ((c & 7) * 4)) & 0xF) + 1;
    }
}

void sub_8127DB4(void* tilemap, int x, int y, int width, int height, u16 tile, u8 fill) {
    u16 row;
    u16 column;

    x >>= 3;
    y >>= 3;
    width += x;
    height += y;
    for (row = y; row < height; row++) {
        for (column = x; column < width; column++) {
            if (fill == 0) {
                ((u16(*)[32])tilemap)[row][column] = 0;
            } else {
                ((u16(*)[32])tilemap)[row][column] = tile++;
            }
        }
    }
}

u16 sub_8127E38(u32 offset) {
    return ((offset - ((BUFFER_REG_BG0CNT & 0xC) << 12)) >> 5) & 0x3FF;
}

int sub_8127E50(void* src, void* dest, int allocate) {
    int size = getDecompressedSize(src);

    if (allocate) {
        dest = heap_alloc(1, size, "WORK");
        gDecompress(src, dest);
    } else {
        void* buffer = heap_alloc(1, size, "WORK");

        gDecompress(src, buffer);
        CpuCopy32(buffer, dest, size);
        heap_free(buffer);
    }
    return size;
}

void* sub_8127ECC(int index, int* size) {
    u8* data = (u8*)dword_8A57994 + *(dword_8A57994 + index);

    if (size) {
        u8* end = (u8*)dword_8A57994 + *(dword_8A57994 + index + 1);

        *size = end - data;
    }
    return data;
}
