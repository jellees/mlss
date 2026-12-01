#include "global.h"
#include "common.h"
#include "heap.h"
#include "event/message_window.h"

void* dword_3000FB4; // "AMSF" buffer (sub_80E5810)
struc_3000FB8* dword_3000FB8;
struc_3000FBC* dword_3000FBC; // "AMS2" buffer (sub_80E8D90)

// Frees the "AMSF" buffer allocated by sub_80E5810.
void sub_80E57FC() {
    heap_free(dword_3000FB4);
}

// Allocates the "AMSF" buffer and fills it with sub_8001010-sub_8001AF8 (ARM code), the data
// sub_81994EC makes from off_851F9E8, and sub_8000DB4-sub_8000F9C (copied by sub_80E3FD8).
void sub_80E5810() {
    void** buffer = &dword_3000FB4;
    u32 codeSize = sub_8001AF8 - sub_8001010;
    u32 offset = codeSize + (sub_819941C - sub_8198784);

    *buffer = heap_alloc(0, offset + (sub_8000F9C - sub_8000DB4), "AMSF");
    CPU_COPY(sub_8001010, *buffer, codeSize, 32);
    sub_81994EC((int*)((u8*)*buffer + codeSize), off_851F9E8);
    sub_80E3FD8((u8*)*buffer + offset);
}

// Texts (control codes 0xFF 0x2D / 0xFF 0x29, then 0xFF 0x0A) pointed to by .data 0x083B9504/08.
extern const u8 byte_8200138[8];
const u8 byte_8200138[8] = { 0xFF, 0x2D, 0xFF, 0x0A };
extern const u8 byte_8200140[8];
const u8 byte_8200140[8] = { 0xFF, 0x29, 0xFF, 0x0A };

// Two 16-color window palettes: normal, and darker for the TV when running on the Game Boy Player.
u16 word_83B8F24[] = {
#include "assets/message_window/palette.gbapal.inc"
#include "assets/message_window/palette_game_boy_player.gbapal.inc"
};

// Message window frame tiles (struc_3000FCC's constructor).
u8 byte_83B8F64[] = {
#include "assets/message_window/frame.4bpp.inc"
#include "assets/message_window/tiles_83B93E4.4bpp.inc"
};

const u8* off_83B9504[] = { byte_8200138, byte_8200140 };

// Default last argument of script_cmd_show_reaction_bubble per bubble.
u8 byte_83B950C[] = { 40, 40, 40, 76, 40, 40 };

// Sound effects of the message windows (struc_3000FCCEntry::field_41_5).
u16 word_83B9512[] = { 0, 111, 110, 112, 147, 190, 191, 188, 308, 307, 309, 310, 308, 308, 308 };

// Text y offset per window height - 4 (0-5).
u8 byte_83B9530[] = { 3, 1, 3, 3, 1, 1 };

u32 dword_83B9538[] = { 100000, 10000, 1000, 100, 10, 1 };

struc_3000FCC::struc_3000FCC(void* tiles, int size, int count) {
    void* buffer;
    u32 alignedBuffer;

    dword_3001034(0, dword_3000FB8, 0x34);
    dword_3001034(0, dword_3000FBC, 0x34);
    dword_3000FB8->field_28 = 1;
    dword_3000FB8->field_2A = 1;
    dword_3000FB8->field_2C = 2;
    dword_3000FB8->field_2E = 1;
    dword_3000FB8->field_32 = 1;
    field_4 = (struc_3000FCCData*)heap_alloc(1, sizeof(struc_3000FCCData), "AMSI");
    dword_3001034(0, field_4, sizeof(struc_3000FCCData));
    field_0 = new (1, "AMCW", 0) struc_80E94AC(tiles, size, count);
    buffer = heap_alloc(1, size + 0x20, "AERW");
    field_4->field_17C = buffer;
    alignedBuffer = ((u32)buffer + 0x1F) & ~0x1F;
    field_4->field_194 = alignedBuffer - (u32)tiles;
    field_4->field_180 = byte_83B8F64;
}

// Stops the sound effects of the active windows (bits of field_1B2) and frees the buffers.
// https://decomp.me/scratch/TODO
#ifndef NONMATCHING
asm_unified(".include \"asm/nonmatching/_._13struc_3000FCC.s\"");
#else
struc_3000FCC::~struc_3000FCC() {
    int i;
    struc_3000FCCEntry* entry;

    delete field_0;
    field_0 = NULL;
    if (field_4) {
        for (i = 0, entry = field_4->entries; i < 5; i++, entry++) {
            if (!((field_4->field_1B2 >> i) & 1)) {
                continue;
            }
            if (sub_8019588(word_83B9512[entry->field_41_5])) {
                stop_sfx_80195A8(word_83B9512[entry->field_41_5]);
            }
        }
        if (field_4->field_17C) {
            heap_free(field_4->field_17C);
        }
        heap_free(field_4);
        field_4 = NULL;
    }
}
#endif

// Sets the background (bg, its tile map and shadow registers) and palette slot the windows use, and
// loads the frame palette (word_83B8F24, or the one after it when gGameState.isGameBoyPlayer is set)
// into palette slot palette.
void struc_3000FCC::sub_80E5AA0(u8 bg, u8 palette, u16* tilemap, u8 arg4, u16 arg5, u32* arg6,
                                u32* arg7, u32* arg8) {
    u16* colors;

    field_4->bgControl = (u16*)0x02000008 + bg;
    field_4->bgHorizontalOffset = (u16*)(0x02000010 + bg * 4);
    field_4->bgVerticalOffset = (u16*)(0x02000012 + bg * 4);
    field_4->bg = bg;
    field_4->palette = palette;
    field_4->tilemap = tilemap;
    field_4->field_1B0 = arg5;
    field_4->field_1B2 = field_4->field_1B3 = 0;
    field_4->field_1B4 = 0;
    field_4->field_1B6_13 = arg4;
    dword_3000FBC->field_0 = arg6;
    dword_3000FBC->field_4 = arg7;
    dword_3000FBC->field_8 = arg8;
    if (palette < 16) {
        colors = word_83B8F24;
        if (gGameState.isGameBoyPlayer) {
            colors += 16;
        }
        CpuFastSet(colors, (u16*)0x02000080 + palette * 16, 8);
        gGameState.field_2 |= 1 << palette;
    }
}

// Opens window index at (x, y) with texts[language] (texts is a u8** table per language), width
// and height in tiles (width 0 = the text's own width). Frame style flags & 7 (2 rounds the size
// up), arg8 is the sound effect index (word_83B9512).
// https://decomp.me/scratch/TODO
#ifndef NONMATCHING
asm_unified(".include \"asm/nonmatching/sub_80E5BCC__13struc_3000FCCUcssUcUcUsUsUci.s\"");
#else
void struc_3000FCC::sub_80E5BCC(u8 index, s16 x, s16 y, u8 width, u8 height, u16 arg6, u16 flags,
                                u8 arg8, s32 texts) {
    u8* text;
    struc_3000FCCEntry* entry;
    int columns;
    int rows;
    u8* tiles;

    if (width == 0) {
        width = sub_80E9310((u8**)texts) >> 16;
    }
    text = ((u8**)texts)[gGameState.field_8C0];
    if ((flags & 7) == 2) {
        if (height < 4) {
            height = 4;
        }
        width = (width + 2) / 3 * 3;
        height = (height + 1) & ~1;
    }
    width += 4;
    height += 2;
    if (index != 4) {
        sub_80E6FB8(4);
        sub_80E7118(0x10);
    }
    entry = &field_4->entries[index];
    entry->x = x;
    entry->y = y;
    entry->width = width;
    entry->height = height;
    entry->flags = flags;
    entry->field_41_5 = arg8;
    entry->field_41_3 = 0;
    entry->field_42_0 = 0;
    entry->field_42_1 = 1;
    entry->field_42_2 = 0;
    entry->field_42_3 = 0;
    entry->field_28 = 0;
    entry->field_3A = 0;
    entry->field_43_2 = 0;
    entry->field_43_1 = 0;
    entry->field_43_0 = 0;
    entry->field_42_7 = 0;
    entry->field_44 = entry->field_48 = 0;
    columns = width + 1;
    rows = height + 1;
    tiles = entry->tiles = (u8*)sub_80E9414(field_0, columns * rows * 32) + field_4->field_194;
    dword_3001034(0, tiles, columns * rows * 32);
    sub_80E8FB8(this, entry, x, y, columns, rows);
    sub_80E84BC(this, entry, index, width, height, arg6, flags);
    text += 2;
    x %= 8;
    y %= 8;
    sub_8199D78(&entry->printer, tiles, columns, x + 16, 24 - x, 0, 0, 6, 1, field_4->field_1B6_13);
    sub_8199D5C(&entry->printer, 0, y + 9 + (height - 4 <= 5 ? byte_83B9530[height - 4] : 3),
                (int)text);
    field_4->field_1B4 |= field_4->field_1B2 |= 1 << index;
    switch (flags & 7) {
        case 1:
            sub_80E7B48(this, tiles, x, y, width, height);
            sub_80E91B4(this, tiles, x, y, width, height);
            break;
        case 2:
            sub_80E7E0C(this, tiles, x, y, width, height);
            sub_80E91B4(this, tiles, x, y, width, height);
            break;
        case 3:
            sub_80E8228(this, tiles, x, y, width, height);
            sub_80E90CC(this, tiles, x, y, width, height);
            break;
        default:
            dword_3001034(0, tiles, columns * rows * 32);
            break;
    }
    if ((field_4->field_1B3 >> index) & 1) {
        sub_8018218(tiles, tiles - field_4->field_194, columns * rows * 32, 0x20, 0);
    } else {
        DmaCopy32(3, tiles, tiles - field_4->field_194, columns * rows * 32);
    }
}
#endif

// Like sub_80E5BCC for a single text (no language table): opens window index at (x, y) with text,
// width 0 = the text's own width.
// https://decomp.me/scratch/TODO
#ifndef NONMATCHING
asm_unified(".include \"asm/nonmatching/sub_80E5FB0__13struc_3000FCCUcssUcUcUsUsUcPUc.s\"");
#else
void struc_3000FCC::sub_80E5FB0(u8 index, s16 x, s16 y, u8 width, u8 height, u16 arg6, u16 flags,
                                u8 arg8, u8* text) {
    struc_3000FCCEntry* entry;
    u8* tiles;

    if (width == 0) {
        width = sub_80E92AC(text, 0) >> 16;
    }
    if ((flags & 7) == 2) {
        if (height < 4) {
            height = 4;
        }
        width = (width + 2) / 3 * 3;
        height = (height + 1) & ~1;
    }
    width += 4;
    height += 2;
    entry = &field_4->entries[index];
    entry->x = x;
    entry->y = y;
    entry->width = width;
    entry->height = height;
    entry->flags = flags;
    entry->field_41_5 = arg8;
    entry->field_41_3 = 0;
    entry->field_42_0 = 0;
    entry->field_42_1 = 1;
    entry->field_42_2 = 0;
    entry->field_42_3 = 0;
    entry->field_28 = 0;
    entry->field_3A = 0;
    entry->field_43_2 = 0;
    entry->field_43_1 = 0;
    entry->field_43_0 = 0;
    entry->field_42_7 = 0;
    entry->field_44 = entry->field_48 = 0;
    tiles = entry->tiles =
        (u8*)sub_80E9414(field_0, (width + 1) * (height + 1) * 32) + field_4->field_194;
    dword_3001034(0, tiles, (width + 1) * (height + 1) * 32);
    sub_80E8FB8(this, entry, x, y, width + 1, height + 1);
    sub_80E84BC(this, entry, index, width, height, arg6, flags);
    text += 2;
    x %= 8;
    y %= 8;
    sub_8199D78(&entry->printer, tiles, width + 1, x + 16, 24 - x, 0, 0, 6, 1, field_4->field_1B6_13);
    sub_8199D5C(&entry->printer, 0, y + 9 + (height - 4 <= 5 ? byte_83B9530[height - 4] : 3),
                (int)text);
    field_4->field_1B4 |= field_4->field_1B2 |= 1 << index;
    switch (flags & 7) {
        case 1:
            sub_80E7B48(this, tiles, x, y, width, height);
            sub_80E91B4(this, tiles, x, y, width, height);
            break;
        case 2:
            sub_80E7E0C(this, tiles, x, y, width, height);
            sub_80E91B4(this, tiles, x, y, width, height);
            break;
        case 3:
            sub_80E8228(this, tiles, x, y, width, height);
            sub_80E90CC(this, tiles, x, y, width, height);
            break;
        default:
            dword_3001034(0, tiles, (height + 1) * 4 * ((width + 1) * 8));
            break;
    }
    if ((field_4->field_1B3 >> index) & 1) {
        sub_8018218(tiles, tiles - field_4->field_194, (height + 1) * 4 * ((width + 1) * 8), 0x20, 0);
    } else {
        DmaCopy32(3, tiles, tiles - field_4->field_194, (height + 1) * 4 * ((width + 1) * 8));
    }
}
#endif
