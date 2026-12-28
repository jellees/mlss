#include "global.h"
#include "common.h"
#include "main.h"
#include "decompress.h"
#include "heap.h"
#include "sprite.h"
#include "event/message_window.h"
#include "music_player.h"
#include "assets/localization/item_text.h"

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
#include "assets/message_window/palette_gbp.gbapal.inc"
};

// Message window frame tiles (struc_3000FCC's constructor).
u8 byte_83B8F64[] = {
#include "assets/message_window/frame.4bpp.inc"
#include "assets/message_window/tiles_83B93E4.4bpp.inc"
};

const u8* off_83B9504 = byte_8200138;
const u8* off_83B9508 = byte_8200140;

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
                MusicPlayerStopSfx(word_83B9512[entry->field_41_5]);
            }
        }
        if (field_4->field_17C) {
            heap_free(field_4->field_17C);
        }
        heap_free(field_4);
        field_4 = NULL;
    }
}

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
void struc_3000FCC::sub_80E5BCC(u8 index, s16 x, s16 y, u8 width, u8 height, u16 arg6, u16 flags,
                                u8 arg8, s32 texts) {
    u8* text;
    struc_3000FCCEntry* entry;
    u8* tiles;
    u32 size;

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
    size = (width + 1) * (height + 1) * 32;
    tiles = entry->tiles = (u8*)field_0->sub_80E9414(size) + field_4->field_194;
    dword_3001034(0, tiles, size);
    sub_80E8FB8(entry, x, y, width + 1, height + 1);
    sub_80E84BC(entry, index, width, height, arg6, flags);
    text += 2;
    x %= 8;
    y %= 8;
    sub_8199D78(&entry->printer, tiles, width + 1, x + 16, 24 - x, 0, 0, 6, 1, field_4->field_1B6_13);
    sub_8199D5C(&entry->printer, 0, y + 9 + (height - 4 <= 5 ? byte_83B9530[height - 4] : 3),
                (int)text);
    field_4->field_1B4 |= field_4->field_1B2 |= 1 << index;
    switch (flags & 7) {
        case 1:
            sub_80E7B48(tiles, x, y, width, height);
            sub_80E91B4(tiles, x, y, width, height);
            break;
        case 2:
            sub_80E7E0C(tiles, x, y, width, height);
            sub_80E91B4(tiles, x, y, width, height);
            break;
        case 3:
            sub_80E8228(tiles, x, y, width, height);
            sub_80E90CC(tiles, x, y, width, height);
            break;
        default:
            dword_3001034(0, tiles, (width + 1) * 4 * (height + 1) * 8);
            break;
    }
    if ((field_4->field_1B3 >> index) & 1) {
        sub_8018218(tiles, tiles - field_4->field_194, (width + 1) * 4 * (height + 1) * 8, 0x20, 0);
    } else {
        DmaSet(3, tiles, tiles - field_4->field_194,
               0x84000000 | ((u32)((width + 1) * 4 * (height + 1) * 8) >> 2));
    }
}

// Like sub_80E5BCC for a single text (no language table): opens window index at (x, y) with text,
// width 0 = the text's own width.
void struc_3000FCC::sub_80E5FB0(u8 index, s16 x, s16 y, u8 width, u8 height, u16 arg6, u16 flags,
                                u8 arg8, u8* text) {
    struc_3000FCCEntry* entry;
    u8* tiles;
    u32 size;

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
    size = (width + 1) * (height + 1) * 32;
    tiles = entry->tiles = (u8*)field_0->sub_80E9414(size) + field_4->field_194;
    dword_3001034(0, tiles, size);
    sub_80E8FB8(entry, x, y, width + 1, height + 1);
    sub_80E84BC(entry, index, width, height, arg6, flags);
    text += 2;
    x %= 8;
    y %= 8;
    sub_8199D78(&entry->printer, tiles, width + 1, x + 16, 24 - x, 0, 0, 6, 1, field_4->field_1B6_13);
    sub_8199D5C(&entry->printer, 0, y + 9 + (height - 4 <= 5 ? byte_83B9530[height - 4] : 3),
                (int)text);
    field_4->field_1B4 |= field_4->field_1B2 |= 1 << index;
    switch (flags & 7) {
        case 1:
            sub_80E7B48(tiles, x, y, width, height);
            sub_80E91B4(tiles, x, y, width, height);
            break;
        case 2:
            sub_80E7E0C(tiles, x, y, width, height);
            sub_80E91B4(tiles, x, y, width, height);
            break;
        case 3:
            sub_80E8228(tiles, x, y, width, height);
            sub_80E90CC(tiles, x, y, width, height);
            break;
        default:
            dword_3001034(0, tiles, (width + 1) * 4 * (height + 1) * 8);
            break;
    }
    if ((field_4->field_1B3 >> index) & 1) {
        sub_8018218(tiles, tiles - field_4->field_194, (width + 1) * 4 * (height + 1) * 8, 0x20, 0);
    } else {
        DmaSet(3, tiles, tiles - field_4->field_194,
               0x84000000 | ((u32)((width + 1) * 4 * (height + 1) * 8) >> 2));
    }
}

// Updates the open windows once per frame: the choice cursor (dword_3000FB8) and the text printers,
// which print characters and handle control codes (sub_8199624 returns 0xFF00 | code for them).
// Text advances on one frame of every 8 (field_1B6_1) unless field_1B6_5 is set. Returns the
// windows that are still busy.
u16 struc_3000FCC::sub_80E635C() {
    struc_3000FCCEntry* entry;
    struc_3000FB8* cursor;
    struc_15* printer;
    u16 lineY;
    u16 result;
    u16 skipText;
    u16 closedMask;
    s16 i;
    u16 c;
    u8 state;
    u32 width;

    if (field_4->field_1B2 == 0) {
        return 0;
    }
    field_4->field_1B6_1++;
    if (field_4->field_1B6_4) {
        dword_3000FB8->field_4_1 = 0;
        dword_3000FB8->field_4_0 = 0;
        field_4->field_1B6_4 = 0;
    } else if (field_4->field_1B6_6) {
        cursor = dword_3000FB8;
        if (cursor->field_31 > 1) {
            if (gGameState.rawInput.held & 0x40) {
                if (gGameState.rawInput.repeated & 0x40) {
                    if (cursor->field_30 != 0) {
                        cursor->field_30--;
                    } else {
                        cursor->field_30 = cursor->field_31 - 1;
                    }
                    MusicPlayerPlaySfx(0x4E, -1);
                }
            } else if (gGameState.rawInput.held & 0x20) {
                if (gGameState.rawInput.repeated & 0x20) {
                    if (cursor->field_30 != 0) {
                        cursor->field_30--;
                    } else {
                        cursor->field_30 = cursor->field_31 - 1;
                    }
                    MusicPlayerPlaySfx(0x4E, -1);
                }
            } else if (gGameState.rawInput.held & 0x80) {
                if (gGameState.rawInput.repeated & 0x80) {
                    if (cursor->field_30 < cursor->field_31 - 1) {
                        cursor->field_30++;
                    } else {
                        cursor->field_30 = 0;
                    }
                    MusicPlayerPlaySfx(0x4E, -1);
                }
            } else if (gGameState.rawInput.held & 0x10) {
                if (gGameState.rawInput.repeated & 0x10) {
                    if (cursor->field_30 < cursor->field_31 - 1) {
                        cursor->field_30++;
                    } else {
                        cursor->field_30 = 0;
                    }
                    MusicPlayerPlaySfx(0x4E, -1);
                }
            }
            cursor->field_0 = dword_3000FB8->field_8[dword_3000FB8->field_30];
            cursor->field_2 = dword_3000FB8->field_18[dword_3000FB8->field_30];
        } else if (cursor->field_31 == 0) {
            entry = &field_4->entries[field_4->field_1B5];
            cursor->field_0 = entry->width * 8 + entry->x - 17;
            cursor->field_2 = entry->height * 8 + entry->y - 20;
            field_4->field_1B6_0++;
            dword_3000FB8->field_31++;
        }
        if (field_4->field_1B6_0) {
            cursor->field_4_0 = 1;
            cursor->field_4_3 = 0;
            cursor->field_4_6 = 1;
            field_4->field_1B6_0 = 0;
        } else if (dword_3000FB8->field_31 > 1) {
            if (dword_3000FB8->field_2A & gGameState.rawInput.pressed) {
                MusicPlayerPlaySfx(0x60, -1);
                field_4->field_1B6_6 = 0;
                field_4->field_1B6_4 = 1;
                dword_3000FB8->field_32 = 1;
                dword_3000FB8->field_31 = 0;
            } else if (dword_3000FB8->field_32 < dword_3000FB8->field_31
                       && (dword_3000FB8->field_2C & gGameState.rawInput.pressed)) {
                MusicPlayerPlaySfx(0x61, -1);
                field_4->field_1B6_6 = 0;
                field_4->field_1B6_4 = 1;
                dword_3000FB8->field_30 = dword_3000FB8->field_32;
                dword_3000FB8->field_32 = 1;
                dword_3000FB8->field_31 = 0;
            }
        } else if (dword_3000FB8->field_28 & gGameState.rawInput.pressed) {
            field_4->field_1B6_6 = 0;
            field_4->field_1B6_4 = 1;
            dword_3000FB8->field_31 = 0;
        }
        sub_80E76B8(cursor);
    } else if (dword_3000FB8->field_2E & gGameState.rawInput.pressed) {
        field_4->field_1B6_5 = 1;
    }

    closedMask = 0;
    result = 0;
    skipText = 0;
    field_4->field_1B4 = 0x7F;
    if (!field_4->field_1B6_5) {
        skipText = field_4->field_1B6_1 != 1;
    }
    for (i = 0, entry = field_4->entries; i < 5; i++, entry++) {
        if (!((field_4->field_1B2 >> i) & 1)) {
            continue;
        }
        if (skipText) {
            sub_80E7A84(entry, i);
            result |= 1 << i;
            continue;
        }
        if (entry->field_42_1) {
            sub_80E7A84(entry, i);
            field_4->field_1B2 &= ~(1 << i);
            field_4->field_1B3 |= 1 << i;
            entry->field_41_3 = 0;
            entry->field_42_1 = 0;
            closedMask |= 1 << i;
            result |= 1 << i;
            continue;
        }
        if (entry->field_42_2) {
            sub_80E7A84(entry, i);
            entry->field_41_3 = 0;
            result |= 1 << i;
            continue;
        }
        if (field_4->field_1B6_6 && field_4->field_1B5 == i) {
            sub_80E7A84(entry, i);
            entry->field_41_3 = 0;
            result |= 1 << i;
            continue;
        }
        if (entry->field_3A != 0) {
            sub_80E7A84(entry, i);
            entry->field_41_3 = 0;
            entry->field_3A--;
            result |= 1 << i;
            continue;
        }
        printer = &entry->printer;
        entry->field_32 = 0;
        state = entry->field_41_3;
    // A label, not a while loop: a loop moves the first exit test to the bottom and changes
    // the register allocation.
    loop:
        c = sub_8199624(printer);
        if (c == 0) {
            continue;
        }
        if (c != 0xFF00) {
            switch ((c & 0xFFE0) == 0xFF00 ? c & 0x1F : 0) {
                case 0:
                    entry->field_42_0 |= field_4->field_1B6_5;
                    if (state != 0) {
                        if (entry->field_42_0) {
                            state = 2;
                        }
                    } else {
                        state = 1;
                    }
                    entry->field_32 = 1;
                    if (entry->field_42_0 || c == 0xFF) {
                        goto loop;
                    }
                    break;
                case 1:
                    sub_80E85C4(entry);
                    entry->field_42_1 = 1;
                    entry->field_42_0 = 0;
                    state = 0;
                    if (entry->field_41_5 > 4) {
                        MusicPlayerStopSfx(word_83B9512[entry->field_41_5]);
                        entry->field_41_5 = 1;
                    }
                    goto loop;
                case 3:
                    entry->field_42_0 = 1;
                    state = 2;
                    goto loop;
                case 4:
                    if (dword_3000FB8->field_31 == 0) {
                        if (entry->field_42_0 && (state & 1)) {
                            state = 2;
                        }
                        dword_3000FB8->field_4_1 = 2;
                        dword_3000FB8->field_30 = 0;
                        field_4->field_1B6_4 = 0;
                        field_4->field_1B6_0++;
                    }
                    {
                        struc_3000FB8* choices = dword_3000FB8;
                        choices->field_8[choices->field_31] = (entry->x & ~7) + printer->field_C + 11;
                        //! Possible fake match: - 7 gives subs instead of adding 0xFFF9.
                        choices->field_18[choices->field_31] =
                            (entry->y & ~7) + printer->field_D + 0xFFF9u;
                        choices->field_31++;
                    }
                    goto loop;
                case 5:
                    if (entry->field_42_3) {
                        entry->field_42_3--;
                        goto loop;
                    }
                    if (state & 1) {
                        state = 0;
                    }
                    entry->field_42_2 = 1;
                    break;
                case 11:
                    c = *printer->field_8++;
                    //! \bug skipText doubles as the y offset here, so when it isn't 0 the
                    //! windows after this one skip their text this frame.
                    skipText = entry->y % 8;
                    width = sub_80E8944(*printer, 0) & 0xFFFF;
                    switch (c) {
                        case 0:
                            lineY = 9;
                            break;
                        case 1:
                            lineY = (u16)((entry->height - 1) * 8 - width + 10) >> 1;
                            break;
                        case 2:
                            lineY = (entry->height - 1) * 8 - width - 4;
                            break;
                    }
                    sub_8199D5C(printer, 0, skipText + lineY, (int)printer->field_8);
                    goto loop;
                case 12:
                    if (state & 1) {
                        state = 0;
                    }
                    entry->field_3A = *printer->field_8++;
                    break;
                case 13:
                    c = *printer->field_8++;
                    entry->field_28 = printer->field_8;
                    if (*dword_3000FBC->field_8 != c) {
                        printer->field_8 = (u8*)off_83B9504;
                    } else {
                        printer->field_8 = (u8*)off_83B9508;
                    }
                    goto loop;
                case 14:
                    printer->field_8++;
                    entry->field_28 = printer->field_8;
                    printer->field_8 = sub_80E8D20(entry->field_14, *(u16*)dword_3000FBC->field_4);
                    goto loop;
                case 15:
                    printer->field_8++;
                    entry->field_28 = printer->field_8;
                    printer->field_8 = sub_80E8C28(entry->field_14, 0, *dword_3000FBC->field_0);
                    goto loop;
                case 16:
                    c = *printer->field_8++;
                    entry->field_28 = printer->field_8;
                    printer->field_8 = sub_80E8C28(entry->field_14, (u8)c, *dword_3000FBC->field_0);
                    goto loop;
                case 17: {
                    struc_3000FB8* choices = dword_3000FB8;
                    if (choices->field_31 == 0) {
                        choices->field_4_1 = *printer->field_8++;
                    } else {
                        printer->field_8++;
                    }
                    if (state & 1) {
                        state = 0;
                    }
                    entry->field_42_0 = 0;
                    field_4->field_1B6_6 = 1;
                    field_4->field_1B5 = i;
                    break;
                }
                case 10:
                    if (state & 1) {
                        state = 0;
                    }
                    if (entry->field_28 == NULL) {
                        if (entry->flags & 0x800) {
                            if (!(field_4->field_1B6_4 || field_4->field_1B6_6)) {
                                field_4->field_1B2 |= closedMask;
                                sub_80E6FB8(i);
                                field_4->field_1B2 &= ~closedMask;
                                closedMask = 0;
                                sub_80E8F38(entry->field_41_5, state);
                                entry->field_41_3 = 0;
                                continue;
                            }
                        } else {
                            field_4->field_1B4 &= ~(1 << i);
                        }
                        printer->field_8 -= 2;
                        if (entry->field_42_0 | entry->field_42_1) {
                            break;
                        }
                        sub_80E7A84(entry, i);
                        result |= 1 << i;
                        sub_80E8F38(entry->field_41_5, state);
                        entry->field_41_3 = 0;
                        continue;
                    }
                    printer->field_8 = entry->field_28;
                    entry->field_28 = NULL;
                    goto loop;
            }
        }
        if (entry->field_32) {
            sub_8018218(entry->tiles, entry->tiles - field_4->field_194,
                        (entry->width + 1) * (entry->height + 1) * 32, 0x20, 0);
            entry->field_32 = 0;
        }
        sub_80E7A84(entry, i);
        result |= 1 << i;
        sub_80E8F38(entry->field_41_5, state);
        entry->field_41_3 = (state == 0 || state == 2) ? 0 : 3;
    }
    if (result == 0 || field_4->field_1B6_1 > 1) {
        field_4->field_1B6_1 = 0;
    }
    if (!field_4->field_1B8_1) {
        sub_80E7118(field_4->field_1B2 ^ field_4->field_1B3);
    }
    field_4->field_1B3 = field_4->field_1B2;
    field_4->field_1B4 &= result;
    field_4->field_1B6_5 = 0;
    return result;
}

// Closes all open windows: fills their tile map areas with field_1B0, frees their tiles and turns
// window 0 off if field_1B8_2 is set.
void struc_3000FCC::sub_80E6E68() {
    struc_3000FCCData* data;
    struc_3000FCCEntry* entry;
    u16 i;
    u16 x;
    u16 y;
    u8 right;
    u8 bottom;
    u16 row;
    u16 column;

    for (i = 0, entry = field_4->entries; i < 5; i++, entry++) {
        if (!((field_4->field_1B2 >> i) & 1)) {
            continue;
        }
        x = entry->x >> 3;
        y = entry->y >> 3;
        right = entry->width + x + 1;
        bottom = entry->height + y + 1;
        field_0->sub_80E9384((int)(entry->tiles - field_4->field_194));
        entry->tiles = NULL;
        for (row = y; row < bottom; row++) {
            for (column = x; column < right; column++) {
                field_4->tilemap[row * 32 + column] = field_4->field_1B0;
            }
        }
        entry->printer.field_8 = NULL;
    }
    field_4->field_1B2 = field_4->field_1B4 = 0;
    data = field_4;
    if (data->field_1B8_2) {
        BUFFER_REG_DISPCNT ^= DISPCNT_WIN0_ON;
        *data->bgHorizontalOffset = 0;
        *data->bgVerticalOffset = 0;
        data->field_19A = 0;
        data->field_198 = 0;
        data->field_1B8_2 = 0;
    }
}

// Closes window index like sub_80E6E68, and turns window 0 off if it was the last one open.
void struc_3000FCC::sub_80E6FB8(u16 index) {
    struc_3000FCCData* data;
    struc_3000FCCEntry* entry;
    u16 x;
    u16 y;
    u8 right;
    u8 bottom;
    u16 row;
    u16 column;

    if (!((field_4->field_1B2 >> index) & 1)) {
        return;
    }
    entry = &field_4->entries[index];
    x = entry->x >> 3;
    y = entry->y >> 3;
    right = entry->width + x + 1;
    bottom = entry->height + y + 1;
    field_0->sub_80E9384((int)(entry->tiles - field_4->field_194));
    entry->tiles = NULL;
    for (row = y; row < bottom; row++) {
        for (column = x; column < right; column++) {
            field_4->tilemap[row * 32 + column] = field_4->field_1B0;
        }
    }
    field_4->field_1B2 &= ~(1 << index);
    field_4->field_1B4 &= field_4->field_1B2;
    entry->printer.field_8 = NULL;
    data = field_4;
    //! Possible fake match: & 1 on a 1-bit field.
    if (data->field_1B2 == 0 && data->field_1B8_2 & 1) {
        BUFFER_REG_DISPCNT ^= DISPCNT_WIN0_ON;
        *data->bgHorizontalOffset = 0;
        *data->bgVerticalOffset = 0;
        data->field_19A = 0;
        data->field_198 = 0;
        data->field_1B8_2 = 0;
    }
}

static inline bool sub_80E716E(u32 value) {
    return !(value & 1);
}

// Copies the tile map areas of the windows in mask (bits 0-4) to the background's screen block in
// VRAM (sub_8018218).
void struc_3000FCC::sub_80E7118(u8 mask) {
    struc_3000FCCEntry* entry;
    u16* screen;
    s16 i;

    if (mask == 0) {
        return;
    }
    screen = (u16*)(VRAM + ((*field_4->bgControl & 0x1F00) >> 8) * 0x800);
    for (i = 0, entry = field_4->entries; i < 5; i++, entry++) {
        if (!sub_80E716E(mask >> i)) {
            u16 x = entry->x >> 3;
            u16 y = entry->y >> 3;
            u32 offset = y * 32 + x;
            u16* start = &field_4->tilemap[offset];
            u16* end = field_4->tilemap + (entry->height + y + 1) * 32 + (entry->width + x + 2);
            u32 size = (u32)end - (u32)start;

            offset = (u32)(screen + offset);
            sub_8018218(start, (void*)offset, size, 0x20, 0);
        }
    }
}

// Probably starts moving the windows by (x, y) (pixels, or tiles when flags & 1): field_19C/19E =
// distance and field_1A0/1A2 = step per frame (1/16 pixels), field_1A4/1A6 = progress. With
// (flags >> 1) & 3 == 1 the step has length speed ((speed & 0xF) * 4 if speed & 0x40, else
// speed * 64) along (x, y); otherwise the move takes speed frames. Window 0 is turned on around
// the open windows the first time.
void struc_3000FCC::sub_80E71D0(u8 flags, s16 x, s16 y, s16 speed) {
    struc_3000FCCData* data;
    struc_3000FCCEntry* entry;
    s16 i;
    int length;

    if (flags & 1) {
        x <<= 4;
        y <<= 4;
    }
    if (((flags >> 1) & 3) == 1) {
        length = ((int (*)(int))dword_3001038)((x * x + y * y) << 4);
        if (speed & 0x40) {
            speed = (speed & 0xF) << 2;
        } else {
            speed <<= 6;
        }
        field_4->field_1A0 = speed * x / length;
        field_4->field_1A2 = speed * y / length;
    } else {
        field_4->field_1A0 = (x << 4) / speed;
        field_4->field_1A2 = (y << 4) / speed;
    }
    field_4->field_19C = x << 4;
    field_4->field_19E = y << 4;
    if (field_4->field_1B8_2) {
        return;
    }
    field_4->right = field_4->bottom = field_4->field_1A4 = field_4->field_1A6 = 0;
    field_4->left = 240;
    field_4->top = 160;
    field_4->field_1B8_2 = 1;
    for (i = 0, entry = field_4->entries; i < 5; i++, entry++) {
        if (!((field_4->field_1B2 >> i) & 1)) {
            continue;
        }
        if (entry->x < field_4->left) {
            field_4->left = entry->x;
        }
        if (entry->y < field_4->top) {
            field_4->top = entry->y;
        }
        if (entry->x + entry->width * 8 > field_4->right) {
            field_4->right = entry->x + entry->width * 8;
        }
        if (entry->y + entry->height * 8 > field_4->bottom) {
            field_4->bottom = entry->y + entry->height * 8;
        }
    }
    data = field_4;
    *data->bgHorizontalOffset = 0;
    *data->bgVerticalOffset = 0;
    BUFFER_REG_DISPCNT |= DISPCNT_WIN0_ON;
    BUFFER_REG_WIN0H = (data->left << 8) | data->right;
    BUFFER_REG_WIN0V = (data->top << 8) | data->bottom;
    BUFFER_REG_WININ = 0x3F;
    BUFFER_REG_WINOUT = 0x3E;
}

// Moves the windows started by sub_80E71D0 one step: advances field_1A4/1A6 by field_1A0/1A2 until
// they reach field_19C/19E, moves window 0 along (kept on screen) and scrolls BG0.
void struc_3000FCC::sub_80E7438() {
    struc_3000FCCData* data;
    struc_3000FCCData* window;
    s16 dx;
    s16 dy;

    if (!field_4->field_1B8_2) {
        return;
    }
    field_4->field_1A4 += field_4->field_1A0;
    field_4->field_1A6 += field_4->field_1A2;
    data = field_4;
    dx = data->field_1A4 / 16 - data->field_198;
    dy = data->field_1A6 / 16 - data->field_19A;
    data->left += dx;
    field_4->top += dy;
    field_4->right += dx;
    field_4->bottom += dy;
    if (field_4->field_1A0 >= 0) {
        if (field_4->field_1A4 >= field_4->field_19C) {
            field_4->field_1A4 = field_4->field_19C;
            field_4->field_1A0 = 0;
        }
        if (field_4->left > 240) {
            field_4->left = 240;
        }
        if (field_4->right > 240) {
            field_4->right = 240;
        }
    } else {
        if (field_4->field_1A4 <= field_4->field_19C) {
            field_4->field_1A4 = field_4->field_19C;
            field_4->field_1A0 = 0;
        }
        if (field_4->left < 0) {
            field_4->left = 0;
        }
        if (field_4->right < 0) {
            field_4->right = 0;
        }
    }
    if (field_4->field_1A2 >= 0) {
        if (field_4->field_1A6 >= field_4->field_19E) {
            field_4->field_1A6 = field_4->field_19E;
            field_4->field_1A2 = 0;
        }
        if (field_4->top > 160) {
            field_4->top = 160;
        }
        if (field_4->bottom > 160) {
            field_4->bottom = 160;
        }
    } else {
        if (field_4->field_1A6 <= field_4->field_19E) {
            field_4->field_1A6 = field_4->field_19E;
            field_4->field_1A2 = 0;
        }
        if (field_4->top < 0) {
            field_4->top = 0;
        }
        if (field_4->bottom < 0) {
            field_4->bottom = 0;
        }
    }
    BUFFER_REG_BG0HOFS = -(field_4->field_198 = field_4->field_1A4 / 16);
    BUFFER_REG_BG0VOFS = -(field_4->field_19A = field_4->field_1A6 / 16);
    //! Possible fake match: assigning window inside the expression loads the register address first.
    BUFFER_REG_WIN0H = ((window = field_4)->left << 8) | window->right;
    BUFFER_REG_WIN0V = (window->top << 8) | window->bottom;
}

// Draws the choice cursor (one OAM entry at gGameState.oamCursor) at its position plus the window
// offset (field_198/field_19A), in style field_4_1 (0-2), animated by field_4_3 (frame) and field_4_6
// (frame timer).
void struc_3000FCC::sub_80E76B8(struc_3000FB8* cursor) {
    u16* oam;
    s16 x;
    s16 y;

    oam = gGameState.oamCursor;
    x = cursor->field_0 + field_4->field_198;
    y = cursor->field_2 + field_4->field_19A;
    if (x < -12 || x > 252 || y < -12 || y > 172) {
        return;
    }
    switch (cursor->field_4_1) {
        case 0:
            switch (cursor->field_4_3) {
                case 0:
                    *oam++ = (y + 3) & 0xFF;
                    break;
                case 1:
                    *oam++ = (y + 6) & 0xFF;
                    break;
            }
            *oam++ = (x + 1) & 0x1FF;
            if (cursor->field_4_6 > 20) {
                cursor->field_4_3 ^= 1;
                cursor->field_4_6 = 0;
            }
            *oam++ = 0xF004;
            break;
        case 1:
            *oam++ = (y + 3) & 0x1FF;
            *oam++ = (cursor->field_0 + field_4->field_198 + 1) & 0xFF;
            switch (cursor->field_4_3) {
                case 0:
                    if (cursor->field_4_6 > 40) {
                        cursor->field_4_3 = 1;
                        cursor->field_4_6 = 0;
                    }
                    break;
                case 1:
                    if (cursor->field_4_6 > 20) {
                        cursor->field_4_3 = 0;
                        cursor->field_4_6 = 0;
                    }
                    break;
            }
            *oam++ = (cursor->field_4_3 + 17) | 0xF000;
            break;
        case 2:
            *oam++ = (y - 8) & 0xFF;
            switch (cursor->field_4_3) {
                case 0:
                    *oam++ = ((x - 16) & 0x1FF) | 0x4000;
                    if (cursor->field_4_6 != 0) {
                        cursor->field_4_3++;
                        cursor->field_4_6 = 0;
                    }
                    break;
                case 1:
                    *oam++ = ((x - 15) & 0x1FF) | 0x4000;
                    if (cursor->field_4_6 != 0) {
                        cursor->field_4_3++;
                        cursor->field_4_6 = 0;
                    }
                    break;
                case 2:
                    *oam++ = ((x - 14) & 0x1FF) | 0x4000;
                    if (cursor->field_4_6 > 2) {
                        cursor->field_4_3++;
                        cursor->field_4_6 = 0;
                    }
                    break;
                case 3:
                    *oam++ = ((x - 13) & 0x1FF) | 0x4000;
                    if (cursor->field_4_6 > 4) {
                        cursor->field_4_3++;
                        cursor->field_4_6 = 0;
                    }
                    break;
                case 4:
                    *oam++ = ((x - 12) & 0x1FF) | 0x4000;
                    if (cursor->field_4_6 > 6) {
                        cursor->field_4_3++;
                        cursor->field_4_6 = 0;
                    }
                    break;
                case 5:
                    *oam++ = ((x - 13) & 0x1FF) | 0x4000;
                    if (cursor->field_4_6 > 4) {
                        cursor->field_4_3++;
                        cursor->field_4_6 = 0;
                    }
                    break;
                case 6:
                    *oam++ = ((x - 14) & 0x1FF) | 0x4000;
                    if (cursor->field_4_6 > 2) {
                        cursor->field_4_3++;
                        cursor->field_4_6 = 0;
                    }
                    break;
                case 7:
                    *oam++ = ((x - 15) & 0x1FF) | 0x4000;
                    if (cursor->field_4_6 != 0) {
                        cursor->field_4_3 = 0;
                        cursor->field_4_6 = 0;
                    }
                    break;
            }
            *oam++ = 0xF000;
            break;
    }
    cursor->field_4_6++;
    oam++;
    gGameState.oamCursor = oam;
}

// Draws the sprite of window entry (one OAM entry at gGameState.oamCursor, if flags & 0x38) at its
// position plus field_44/field_48 and the window offset. index is unused.
void struc_3000FCC::sub_80E7A84(struc_3000FCCEntry* entry, u16 index) {
    u16* oam;
    s16 x;
    s16 y;

    if (!(entry->flags & 0x38)) {
        return;
    }
    x = entry->x + entry->field_44 + field_4->field_198;
    y = entry->y + entry->field_48 + field_4->field_19A;
    if (x < -12 || x > 252 || y < -12 || y > 172) {
        return;
    }
    oam = gGameState.oamCursor;
    *oam++ = (entry->field_43_2 << 15) | (y & 0xFF);
    *oam++ =
        (entry->field_43_1 << 14) | (x & 0x1FF) | (entry->field_42_7 << 13) | (entry->field_43_0 << 12);
    *oam++ = entry->field_43_3 | 0xF000;
    oam++;
    gGameState.oamCursor = oam;
}

// ARM routines of the "AMSF" buffer (sub_80E5810) that draw frame tiles into a window's tiles
// (columns tiles wide): AMSF_FUNC(type, func) is the RAM copy of the ROM routine func.
#define AMSF_FUNC(type, func) ((type)((u8*)dword_3000FB4 + (func - sub_8001010)))
// sub_8001010
typedef void (*FrameDrawFunc5)(u8* tiles, u8* frame, u16 x, u16 y, u8 columns);
// sub_800112C, sub_8001778, sub_80018A8
typedef void (*FrameDrawFunc)(u8* tiles, u8* frame, u16 x, u16 y, u8 columns, u16 count);
// sub_80013E4, sub_8001A60
typedef void (*FrameDrawFunc7)(u8* tiles, u8* frame, u16 x, u16 y, u8 columns, u16 arg5, u16 count);
#define FRAME_DRAW_FUNC(func) AMSF_FUNC(FrameDrawFunc, func)

// Draws frame style 1 into tiles (window at (x, y), width x height tiles): copies each piece's
// frame tiles (field_180) into an "AMCG" buffer and draws it with the AMSF routines.
void struc_3000FCC::sub_80E7B48(u8* tiles, s16 x, s16 y, u8 width, u8 height) {
    u8* frame;
    u8 columns;
    u8* buffer;

    frame = field_4->field_180;
    columns = width + 1;
    buffer = (u8*)heap_alloc(1, 0x80, "AMCG");
    DmaCopy32(3, frame + 0xC0, buffer, 0x20);
    DmaCopy32(3, frame + 0xE0, buffer + 0x20, 0x20);
    DmaCopy32(3, frame + 0x40, buffer + 0x40, 0x20);
    FRAME_DRAW_FUNC(sub_800112C)(tiles, buffer, x, y + 4, columns, 3);
    DmaCopy32(3, frame + 0x40, buffer, 0x20);
    DmaCopy32(3, frame + 0x100, buffer + 0x20, 0x20);
    DmaCopy32(3, frame + 0x120, buffer + 0x40, 0x20);
    FRAME_DRAW_FUNC(sub_800112C)(tiles, buffer, x + (width - 3) * 8, y + 4, columns, 3);
    FRAME_DRAW_FUNC(sub_8001778)(tiles, buffer, 24, y + 4, columns, width - 5);
    DmaCopy32(3, frame + 0x140, buffer, 0x20);
    DmaCopy32(3, frame + 0x160, buffer + 0x20, 0x20);
    DmaCopy32(3, frame + 0x60, buffer + 0x40, 0x20);
    FRAME_DRAW_FUNC(sub_800112C)(tiles, buffer, x, y + (height - 1) * 8 - 4, columns, 3);
    DmaCopy32(3, frame + 0x60, buffer, 0x20);
    DmaCopy32(3, frame + 0x180, buffer + 0x20, 0x20);
    DmaCopy32(3, frame + 0x1A0, buffer + 0x40, 0x20);
    FRAME_DRAW_FUNC(sub_800112C)(tiles, buffer, x + (width - 3) * 8, y + (height - 1) * 8 - 4, columns,
                                 3);
    FRAME_DRAW_FUNC(sub_8001778)(tiles, buffer, 24, y + (height - 1) * 8 - 4, columns, width - 5);
    DmaCopy32(3, frame + 0x80, buffer, 0x20);
    FRAME_DRAW_FUNC(sub_80018A8)(tiles, buffer, x, y + 12, columns, height - 3);
    DmaCopy32(3, frame + 0xA0, buffer, 0x20);
    FRAME_DRAW_FUNC(sub_80018A8)(tiles, buffer, x + (width - 1) * 8, y + 12, columns, height - 3);
    heap_free(buffer);
}

// Draws frame style 2 into tiles like sub_80E7B48 (window at (x, y), width x height tiles).
void struc_3000FCC::sub_80E7E0C(u8* tiles, s16 x, s16 y, u8 width, u8 height) {
    u8* frame;
    u8 columns;
    u8* buffer;

    frame = field_4->field_180;
    columns = width + 1;
    buffer = (u8*)heap_alloc(1, 0x80, "AMCG");
    DmaCopy32(3, frame + 0x320, buffer, 0x20);
    DmaCopy32(3, frame + 0x340, buffer + 0x20, 0x20);
    DmaCopy32(3, frame + 0x1C0, buffer + 0x40, 0x20);
    FRAME_DRAW_FUNC(sub_800112C)(tiles, buffer, x, y, columns, 3);
    DmaCopy32(3, frame + 0x300, buffer, 0x20);
    AMSF_FUNC(FrameDrawFunc5, sub_8001010)(tiles, buffer, x, y + 8, columns);
    DmaCopy32(3, frame + 0x3E0, buffer, 0x20);
    DmaCopy32(3, frame + 0x400, buffer + 0x20, 0x20);
    DmaCopy32(3, frame + 0x220, buffer + 0x40, 0x20);
    FRAME_DRAW_FUNC(sub_800112C)(tiles, buffer, x, y + (height - 1) * 8, columns, 3);
    DmaCopy32(3, frame + 0x3C0, buffer, 0x20);
    AMSF_FUNC(FrameDrawFunc5, sub_8001010)(tiles, buffer, x, y + (height - 2) * 8, columns);
    DmaCopy32(3, frame + 0x200, buffer, 0x20);
    DmaCopy32(3, frame + 0x360, buffer + 0x20, 0x20);
    DmaCopy32(3, frame + 0x380, buffer + 0x40, 0x20);
    FRAME_DRAW_FUNC(sub_800112C)(tiles, buffer, x + (width - 3) * 8, y, columns, 3);
    DmaCopy32(3, frame + 0x3A0, buffer, 0x20);
    AMSF_FUNC(FrameDrawFunc5, sub_8001010)(tiles, buffer, x + (width - 1) * 8, y + 8, columns);
    DmaCopy32(3, frame + 0x260, buffer, 0x20);
    DmaCopy32(3, frame + 0x420, buffer + 0x20, 0x20);
    DmaCopy32(3, frame + 0x440, buffer + 0x40, 0x20);
    FRAME_DRAW_FUNC(sub_800112C)(tiles, buffer, x + (width - 3) * 8, y + (height - 1) * 8, columns, 3);
    DmaCopy32(3, frame + 0x460, buffer, 0x20);
    AMSF_FUNC(FrameDrawFunc5, sub_8001010)(tiles, buffer, x + (width - 1) * 8, y + (height - 2) * 8,
                                           columns);
    DmaCopy32(3, frame + 0x280, buffer, 0x20);
    DmaCopy32(3, frame + 0x2A0, buffer + 0x20, 0x20);
    AMSF_FUNC(FrameDrawFunc7, sub_8001A60)(tiles, buffer, x, y + 16, columns, 2, (height - 3) >> 1);
    DmaCopy32(3, frame + 0x1C0, buffer, 0x20);
    DmaCopy32(3, frame + 0x1E0, buffer + 0x20, 0x20);
    DmaCopy32(3, frame + 0x200, buffer + 0x40, 0x20);
    AMSF_FUNC(FrameDrawFunc7, sub_80013E4)(tiles, buffer, x + 24, y, columns, 3, (width - 4) / 3);
    DmaCopy32(3, frame + 0x220, buffer, 0x20);
    DmaCopy32(3, frame + 0x240, buffer + 0x20, 0x20);
    DmaCopy32(3, frame + 0x260, buffer + 0x40, 0x20);
    AMSF_FUNC(FrameDrawFunc7, sub_80013E4)(tiles, buffer, x + 24, y + (height - 1) * 8, columns, 3,
                                           (width - 4) / 3);
    DmaCopy32(3, frame + 0x2C0, buffer, 0x20);
    DmaCopy32(3, frame + 0x2E0, buffer + 0x20, 0x20);
    AMSF_FUNC(FrameDrawFunc7, sub_8001A60)(tiles, buffer, x + (width - 1) * 8, y + 16, columns, 2,
                                           (height - 3) >> 1);
    heap_free(buffer);
}

// Draws frame style 3 into tiles like sub_80E7B48 (window at (x, y), width x height tiles).
void struc_3000FCC::sub_80E8228(u8* tiles, s16 x, s16 y, u8 width, u8 height) {
    u8* frame;
    u8 columns;
    u8* buffer;

    frame = field_4->field_180;
    columns = width + 1;
    buffer = (u8*)heap_alloc(1, 0x80, "AMCG");
    DmaCopy32(3, frame + 0x480, buffer, 0x20);
    DmaCopy32(3, frame + 0x4A0, buffer + 0x20, 0x20);
    FRAME_DRAW_FUNC(sub_800112C)(tiles, buffer, x, y, columns, 2);
    DmaCopy32(3, frame + 0x4A0, buffer, 0x20);
    DmaCopy32(3, frame + 0x4C0, buffer + 0x20, 0x20);
    FRAME_DRAW_FUNC(sub_800112C)(tiles, buffer, x + (width - 2) * 8, y, columns, 2);
    FRAME_DRAW_FUNC(sub_8001778)(tiles, buffer, 16, y, columns, width - 3);
    DmaCopy32(3, frame + 0x540, buffer, 0x20);
    DmaCopy32(3, frame + 0x560, buffer + 0x20, 0x20);
    FRAME_DRAW_FUNC(sub_800112C)(tiles, buffer, x, y + (height - 1) * 8, columns, 2);
    DmaCopy32(3, frame + 0x560, buffer, 0x20);
    DmaCopy32(3, frame + 0x580, buffer + 0x20, 0x20);
    FRAME_DRAW_FUNC(sub_800112C)(tiles, buffer, x + (width - 2) * 8, y + (height - 1) * 8, columns, 2);
    FRAME_DRAW_FUNC(sub_8001778)(tiles, buffer, 16, y + (height - 1) * 8, columns, width - 3);
    DmaCopy32(3, frame + 0x4E0, buffer, 0x20);
    FRAME_DRAW_FUNC(sub_80018A8)(tiles, buffer, x, y + 8, columns, height - 2);
    DmaCopy32(3, frame + 0x520, buffer, 0x20);
    FRAME_DRAW_FUNC(sub_80018A8)(tiles, buffer, x + (width - 1) * 8, y + 8, columns, height - 2);
    heap_free(buffer);
}

// Sets up the sprite of window entry (drawn by sub_80E7A84) from flags: bits 3-6 = sprite type,
// bit 7 = horizontal flip, bits 8-10 = placement (0: at the top, field_42_7 set; 1: at the bottom of
// a window height tiles high), arg5 = x offset.
void struc_3000FCC::sub_80E84BC(struc_3000FCCEntry* entry, u8 index, u8 width, u8 height, u16 arg5,
                                u16 flags) {
    int placement;

    if (!(flags & 0x38)) {
        return;
    }
    placement = (flags & 0x700) >> 8;
    if (placement > 1) {
        return;
    }
    if (placement < 0) {
        return;
    }
    entry->field_44 = arg5;
    entry->field_43_0 = (flags & 0x80) >> 7;
    if (placement == 0) {
        entry->field_42_7 = 1;
    } else {
        entry->field_48 = height * 8;
    }
    entry->field_48 -= 8;
    switch ((flags & 0x78) >> 3) {
        case 1:
        case 3:
            entry->field_43_3 = 5;
            entry->field_43_2 = 1;
            entry->field_44 -= 4;
            break;
        case 9:
        case 11:
            entry->field_43_3 = 9;
            entry->field_43_1 = 1;
            entry->field_44 -= 8;
            break;
        case 2:
            entry->field_43_3 = 7;
            entry->field_43_2 = 1;
            entry->field_44 -= 4;
            break;
        case 10:
            entry->field_43_3 = 13;
            entry->field_43_1 = 1;
            entry->field_44 -= 8;
            break;
    }
}

// Fills the window's tiles inside a border of border tiles with palette color color (inlined into
// sub_80E85C4).
static inline void sub_80E85EA(struc_3000FCCEntry* entry, s16 x, s16 y, u8 width, u8 height, u16 border,
                               u8 color) {
    u8* tiles = entry->tiles;

    dword_3000F8C(tiles, entry->width + 1, x + border * 8, y + border * 8,
                  x + (u16)(width - border) * 8, y + (u16)(height - border) * 8, color * 0x11111111);
}

// Clears the text area of window entry (inside the frame for frame styles 1-3) and its VRAM tiles,
// and moves its text printer back to the first line.
void struc_3000FCC::sub_80E85C4(struc_3000FCCEntry* entry) {
    struc_15* printer;

    switch (entry->flags & 7) {
        case 1:
        case 2:
            sub_80E85EA(entry, entry->x % 8, entry->y % 8, entry->width, entry->height, 1, 5);
            break;
        case 3:
            sub_80E85EA(entry, entry->x % 8, entry->y % 8, entry->width, entry->height, 1, 8);
            break;
        default:
            sub_80E85EA(entry, entry->x % 8, entry->y % 8, entry->width, entry->height, 0, 0);
            break;
    }
    sub_8018218(entry->tiles, entry->tiles - field_4->field_194,
                (entry->width + 1) * ((entry->height + 1) << 2) * 8, 0x20, 0);
    printer = &entry->printer;
    printer->field_C = 0;
    printer->field_D =
        entry->y % 8 + 9 + (entry->height - 4 <= 5 ? byte_83B9530[entry->height - 4] : 3);
    printer->field_12_5 = 0;
    printer->field_8++;
    printer->field_12_0 = 0;
    printer->field_12_1 = 0;
    printer->field_12_2 = 0;
    printer->field_12_4 = 1;
}

// Allocates the 4 reaction bubble entries, loads their palette and creates their sprites.
struc_3000FC8::struc_3000FC8() {
    struc_3000FC8Entry* entry;
    s16 i;
    u32 mask;

    entry = entries = (struc_3000FC8Entry*)heap_alloc(1, 4 * sizeof(struc_3000FC8Entry), "ABPW");
    dword_3001034(0, entry, 4 * sizeof(struc_3000FC8Entry));
    sub_8021574(SPRITE_BANK_OBJECTS, PALETTE_ID(SPRITE_BANK_OBJECTS, 1), 1, 0, 0, &mask, 15);
    for (i = 4; i > 0; i--, entry++) {
        entry->field_C = 0xFF;
        Sprite* sprite = entry->sprite =
            sprite_create(SPRITE_BANK_FIELD_BROTHERS, SPRITE_ID(SPRITE_BANK_OBJECTS, 4));
        sprite->priority0 = 0;
        sprite->priority1 = 0;
        sprite->priority2 = 0;
        sprite->priority3 = 0;
        sprite_set_animation(sprite, 0);
    }
}

// Shows a reaction bubble with animation over object id (follow: keep it at the object's screen
// position, EVTS::sub_80EF70C) at offset (x, y) in the first free entry. Returns the entry index, or
// 0xFF when all 4 are in use.
u8 struc_3000FC8::sub_80E8878(u8 id, u8 animation, u8 follow, s16 x, s16 y, u8 arg6) {
    struc_3000FC8Entry* entry;
    s16 i;

    for (i = 0, entry = entries; i < 4; i++, entry++) {
        if (entry->field_F == 0) {
            Sprite* sprite = entry->sprite;

            sprite_set_animation(sprite, animation);
            entry->field_C = id;
            entry->field_E = follow;
            entry->field_4 = x;
            entry->field_6 = y;
            entry->field_8 = 0;
            entry->field_A = 0;
            entry->field_D = arg6;
            entry->field_F = 1;
            sprite->priority3 = 1;
            sprite->priority2 = 1;
            sprite->priority1 = 1;
            sprite->priority0 = 1;
            sprite->field_E = 0;
            sprite_show(sprite);
            return i;
        }
    }
    return 0xFF;
}

// Measures text printed by printer (passed by value, so it isn't changed): returns the width of the
// widest line << 16 | the height. With arg1 & 1, control code 0x11 argument 1 ends a block (the
// size is taken over the largest block) instead of ending the text.
u32 sub_80E8944(struc_15 printer, int arg1) {
    u32 maxX;
    u32 width;
    u32 height;
    u32 startX;
    u32 startY;
    u32 bottom;
    u32 lineHeight;
    u8 c;
    u32 end = 0; // Never set: the original tests a variable that is always 0 here

    if (printer.field_8 == NULL) {
        return 0;
    }
    bottom = 0;
    maxX = 0;
    height = 0;
    width = 0;
    lineHeight = (**printer.field_4 & 0xF) * 4;
    printer.field_D = 32;
    startX = printer.field_C;
    startY = printer.field_D;
    printer.field_12_5 = 1;
    c = *printer.field_8;
    while (1) {
        if (maxX < printer.field_C) {
            maxX = printer.field_C;
        }
        if (!printer.field_12_5) {
            printer.field_C = 0;
            printer.field_D += printer.field_10_4 + lineHeight;
            lineHeight = (**printer.field_4 & 0xF) * 4;
            printer.field_12_5 = 1;
        }
        if (bottom < printer.field_D + lineHeight) {
            bottom = printer.field_D + lineHeight;
        }
        if (c == 0) {
            bottom -= 32;
            if (width < maxX) {
                width = maxX;
            }
            if (height < bottom) {
                height = bottom;
            }
            return (height & 0xFFFF) | (width << 16);
        }
        if (c == 0xFF) {
            u8 code = (printer.field_8[1] & 0xE0) == 0 ? printer.field_8[1] & 0x1F : 0;

            c = printer.field_8[2];
            printer.field_8 += 2;
            sub_8199888(&printer, 1);
            if (code == 0x11 && c == 1) {
                if (c & arg1) {
                    printer.field_C = startX;
                    printer.field_D = startY;
                    printer.field_12_5 = 1;
                    bottom -= 32;
                    if (width < maxX) {
                        width = maxX;
                    }
                    if (height < bottom) {
                        height = bottom;
                    }
                    bottom = 0;
                    maxX = 0;
                } else {
                    c = 0;
                    continue;
                }
            }
        } else if (c == ' ') {
            printer.field_C += printer.field_12_6;
            printer.field_8++;
        } else {
            u32* font;
            u8 header;
            u32 fontHeight;
            int index = 0xFF - c;

            if (index <= 5 && printer.field_4[index] != NULL) {
                printer.field_8++;
                font = printer.field_4[index];
            } else {
                font = printer.field_4[0];
            }
            header = *font;
            c = *printer.field_8;
            fontHeight = (header & 0xF) * 4;
            if (printer.field_12_0) {
                fontHeight = (header & 0xF) * 8;
            }
            if (lineHeight < fontHeight) {
                lineHeight = fontHeight;
            }
            printer.field_C += printer.field_10_0;
            if (printer.field_12_4) {
                printer.field_C += (((font[c / 8 + 1] >> ((c & 7) * 4)) & 0xF) + 1)
                                   << printer.field_12_1;
            } else {
                // (header >> 4) * 4, written so it masks like the original
                printer.field_C += ((header >> 2) & 0xFC) << printer.field_12_1;
            }
            printer.field_8++;
        }
        if (end && *printer.field_8 == 0) {
            printer.field_8 = (u8*)end;
        }
        c = *printer.field_8;
    }
}

void sub_80E8B84(struc_15* printer, int arg1) {
    u8 code = printer->field_8[-1];
    u8 c = printer->field_8[0];

    if (arg1 != 0) {
        if (code > 10) {
            printer->field_8++;
        }
        switch (code) {
            case 14:
                dword_3000FBC->field_C = printer->field_8;
                printer->field_8 = sub_80E8D20(dword_3000FBC->field_10, *(u16*)dword_3000FBC->field_4);
                break;
            case 15:
                dword_3000FBC->field_C = printer->field_8;
                printer->field_8 = sub_80E8C28(dword_3000FBC->field_10, 0, *dword_3000FBC->field_0);
                break;
            case 16:
                dword_3000FBC->field_C = printer->field_8;
                printer->field_8 = sub_80E8C28(dword_3000FBC->field_10, c, *dword_3000FBC->field_0);
                break;
            case 10:
                if (dword_3000FBC->field_C != NULL) {
                    printer->field_8 = dword_3000FBC->field_C;
                    dword_3000FBC->field_C = NULL;
                }
                break;
        }
    }
}

u8* sub_80E8C28(u8* buffer, s16 arg1, s32 value) {
    u8* text = buffer;
    bool negative = false;
    bool started;
    s16 i;

    if (value < 0) {
        if (arg1 != 0) {
            negative = true;
        } else {
            *text++ = '-';
        }
        value = -value;
    }
    value %= 1000000;
    started = false;
    for (i = arg1 != 0 ? 6 - arg1 : 0; i < sizeof(dword_83B9538) / sizeof(dword_83B9538[0]); i++) {
        u16 digit = 0;
        u32 power = dword_83B9538[i];

        if (i == sizeof(dword_83B9538) / sizeof(dword_83B9538[0]) - 1) {
            started = true;
        }
        while (value >= power) {
            value -= power;
            digit++;
        }
        if (digit != 0 || started) {
            *text = digit + '0';
            started = true;
            text++;
        } else {
            *text = ' ';
            if (arg1 != 0) {
                text++;
            }
        }
    }
    text[0] = 0xFF;
    text[1] = 10;
    text[2] = 0;
    if (negative) {
        do {
            text--;
        } while (text != buffer && *text != ' ');
        *text = '-';
    }
    return buffer;
}

u8* sub_80E8D20(u8* buffer, u16 item) {
    const char* name = dItems[item & 0xFF].texts[gGameState.field_8C0]->name;
    u8* text = buffer;

    while (*name != 0) {
        *text++ = *name++;
    }
    text[0] = 0xFF;
    text[1] = 10;
    text[2] = 0;
    return buffer;
}

static inline void sub_80E8DF0() {
    dword_3000FB8 = (struc_3000FB8*)heap_alloc(1, sizeof(struc_3000FB8), "AMS1");
    dword_3001034(0, dword_3000FB8, sizeof(struc_3000FB8));
}

static inline void sub_80E8E10() {
    u8* tiles = (u8*)dSpriteTiles[SPRITE_BANK_OBJECTS] + dSpriteTiles[SPRITE_BANK_OBJECTS][3];
    u8* buffer = (u8*)heap_alloc(1, getDecompressedSize(tiles), "AMOC");

    gDecompress(tiles, buffer);
    DmaCopy32(3, buffer, OBJ_VRAM0, 0x280);
    heap_free(buffer);
}

void sub_80E8D74() {
    if (dword_3000FBC != NULL) {
        heap_free(dword_3000FBC);
        dword_3000FBC = NULL;
    }
}

void sub_80E8D90() {
    dword_3000FBC = (struc_3000FBC*)heap_alloc(1, sizeof(struc_3000FBC), "AMS2");
    dword_3001034(0, dword_3000FBC, sizeof(struc_3000FBC));
}

void sub_80E8DC0() {
    sub_80E57FC();
    if (dword_3000FB8 != NULL) {
        heap_free(dword_3000FB8);
        dword_3000FB8 = NULL;
    }
    sub_80E8D74();
}

void sub_80E8DE4() {
    sub_80E5810();
    sub_8199F24(sub_80E8B84);
    sub_80E8DF0();
    sub_80E8D90();
    sub_80E8E10();
}

void struc_3000FC8::sub_80E8E78(u8 index) {
    struc_3000FC8Entry* entry = &entries[index];
    Sprite* sprite = entry->sprite;

    sprite->xPosition = entry->field_4 + entry->field_8;
    sprite->yPosition = entry->field_6 + entry->field_A;
    sprite->field_E = 0x7FFF - sprite->yPosition;
}

u8 struc_3000FC8::sub_80E8EA0(u8 index) {
    struc_3000FC8Entry* entry = &entries[index];

    if (entry->field_F == 0) {
        return 0;
    }
    if (entry->field_D != 0 && --entry->field_D == 0) {
        struc_3000FC8Entry* expired = &entries[index];

        sprite_hide(expired->sprite);
        expired->field_F = 0;
        return 0;
    }
    return 1;
}

void struc_3000FC8::sub_80E8EE0(u8 index) {
    struc_3000FC8Entry* entry = &entries[index];

    sprite_hide(entry->sprite);
    entry->field_F = 0;
}

struc_3000FC8::~struc_3000FC8() {
    heap_free(entries);
}

u16 struc_3000FCC::sub_80E8F1C(u32 arg1) {
    return (u16)(arg1 - ((*field_4->bgControl & 0xC) << 12)) / 32;
}

void struc_3000FCC::sub_80E8F38(u16 sfx, u16 state) {
    switch (state) {
        case 0:
            if (sfx != 0) {
                MusicPlayerStopSfx(word_83B9512[sfx]);
            }
            break;
        case 1:
            if (sfx != 0) {
                MusicPlayerPlaySfx(word_83B9512[sfx], -1);
            }
            break;
        case 2:
            if (sfx != 0) {
                MusicPlayerStopSfx(word_83B9512[sfx]);
                MusicPlayerPlaySfx(word_83B9512[sfx + 7], -1);
            }
            break;
    }
}

void struc_3000FCC::sub_80E8FB8(struc_3000FCCEntry* entry, u16 x, u16 y, u8 width, u8 height) {
    u16 tile = (field_4->palette << 12) | sub_80E8F1C((u32)entry->tiles - field_4->field_194);
    u16 row;
    u16 column;

    x /= 8;
    y /= 8;
    width += x;
    height += y;
    for (row = y; row < height; row++) {
        for (column = x; column < width; column++) {
            field_4->tilemap[row * 32 + column] = tile++;
        }
    }
}

void struc_3000FCC::sub_80E906C(struc_3000FCCEntry* entry, s16 arg2, s16 arg3, s16 arg4, s16 arg5) {
    u16 offset = entry->field_30;
    u16 size = entry->field_32;
    int columns = entry->width + 1;
    int startRow = arg3 * columns;
    int endRow;

    entry->field_30 = (arg2 + startRow) * 32;
    endRow = arg5 * columns;
    entry->field_32 = (arg4 + endRow) * 32 - entry->field_30;
    if (size != 0) {
        if (offset < entry->field_30) {
            entry->field_32 += entry->field_30 - offset;
            entry->field_30 = offset;
        } else {
            entry->field_32 = size + (offset - entry->field_30);
        }
    }
}

void struc_3000FCC::sub_80E90CC(u8* tiles, s16 x, s16 y, u8 width, u8 height) {
    dword_3000F8C(tiles, width + 1, x + 8, y + 8, x + (u16)(width - 1) * 8, y + (u16)(height - 1) * 8,
                  0x88888888);
}

void struc_3000FCC::sub_80E9140(u8* tiles, s16 x, s16 y, u8 width, u8 height) {
    dword_3000F8C(tiles, width + 1, x + 8, y + 8, x + (u16)(width - 1) * 8, y + (u16)(height - 1) * 8,
                  0x55555555);
}

void struc_3000FCC::sub_80E91B4(u8* tiles, s16 x, s16 y, u8 width, u8 height) {
    dword_3000F8C(tiles, width + 1, x + 8, y + 8, x + (u16)(width - 1) * 8, y + (u16)(height - 1) * 8,
                  0x55555555);
}

void struc_3000FCC::sub_80E9228(u8* tiles, s16 x, s16 y, u8 width, u8 height) {
    dword_3000F8C(tiles, width + 1, x, y, x + width * 8, y + height * 8, 0);
}

void struc_3000FCC::sub_80E926C(u8* tiles, s16 x, s16 y, u8 width, u8 height, u32 color) {
    dword_3000F8C(tiles, width + 1, 0, 0, width * 8, height * 8, color);
}

struc_80E94AC* struc_3000FCC::sub_80E92A8() {
    return field_0;
}

u32 struc_3000FCC::sub_80E92AC(u8* text, int arg2) {
    struc_15 printer;

    sub_8199D78(&printer, NULL, 32, 0, 0, 0, 0, 6, 1, field_4->field_1B6_13);
    sub_8199D5C(&printer, 0, 0, (int)text);
    return sub_80E8944(printer, arg2);
}

u32 struc_3000FCC::sub_80E9310(u8** texts) {
    u8* text = texts[gGameState.field_8C0];

    return (text[0] << 16) | text[1];
}

void struc_3000FCC::sub_80E9330(u16 index) {
    struc_3000FCCEntry* entry;

    if (!((field_4->field_1B2 >> index) & 1)) {
        return;
    }
    entry = &field_4->entries[index];
    if (entry->field_42_2) {
        entry->field_42_2 = 0;
    } else {
        entry->field_42_3++;
    }
}

void struc_80E94AC::sub_80E9384(u32 address) {
    struc_80E94ACEntry* previous;
    struc_80E94ACEntry* entry;
    struc_80E94ACEntry* next;

    previous = NULL;
    entry = field_0;
    while (entry != NULL && entry->address != address) {
        previous = entry;
        entry = entry->next;
    }
    if (entry == NULL) {
        while (1) {
        }
    }
    if (previous != NULL) {
        previous->next = entry->next;
    } else {
        field_0 = entry->next;
    }

    previous = NULL;
    next = field_4;
    while (next != NULL && next->address <= address) {
        previous = next;
        next = previous->next;
    }
    if (previous != NULL) {
        previous->next = entry;
    } else {
        field_4 = entry;
    }
    entry->next = next;

    if (next != NULL && entry->address + entry->size == next->address) {
        entry->size += next->size;
        entry->next = next->next;
        next->next = field_8;
        field_8 = next;
    }
    if (previous != NULL && previous->address + previous->size == entry->address) {
        previous->size += entry->size;
        previous->next = entry->next;
        entry->next = field_8;
        field_8 = entry;
    }
}

void* struc_80E94AC::sub_80E9414(u32 size) {
    struc_80E94ACEntry* larger;
    struc_80E94ACEntry* previous;
    struc_80E94ACEntry* entry;

    if (field_8 == NULL) {
        return NULL;
    }
    larger = NULL;
    previous = NULL;
    for (entry = field_4; entry != NULL; entry = entry->next) {
        if (entry->size > size) {
            if (larger == NULL) {
                larger = entry;
            }
        } else if (entry->size == size) {
            if (previous != NULL) {
                previous->next = entry->next;
            } else {
                field_4 = entry->next;
            }
            entry->next = field_0;
            field_0 = entry;
            return (void*)entry->address;
        }
        previous = entry;
    }
    if (larger != NULL) {
        entry = field_8;
        entry->size = size;
        larger->size -= size;
        entry->address = larger->address + larger->size;
        field_8 = entry->next;
        entry->next = field_0;
        field_0 = entry;
        return (void*)entry->address;
    } else {
        return NULL;
    }
}

struc_80E94AC::~struc_80E94AC() {
    if (field_C != NULL) {
        heap_free(field_C);
        field_C = NULL;
    }
}

struc_80E94AC::struc_80E94AC(void* tiles, int size, int count) {
    struc_80E94ACEntry* entry;

    field_C = NULL;
    field_0 = NULL;
    if (size != 0 && count != 0) {
        field_C = (struc_80E94ACEntry*)heap_alloc(1, count * sizeof(struc_80E94ACEntry), "AMBW");
        dword_3001034(0, field_C, count * sizeof(struc_80E94ACEntry));
        field_4 = field_C;
        field_4->next = NULL;
        field_C->address = (u32)tiles;
        field_C->size = size;
        count--;
        if (count == 0) {
            field_8 = NULL;
        } else {
            count--;
            entry = &field_C[count];
            field_8 = entry;
            while (count != 0) {
                count--;
                entry->next = &field_C[count];
                entry = entry->next;
            }
            entry->next = NULL;
        }
    }
}

u16 sub_80E9594(s32 x, s32 y) {
    bool negativeX;
    bool negativeY;

    if (x < 0) {
        negativeX = true;
        x = -x;
    } else {
        negativeX = false;
    }
    if (y < 0) {
        negativeY = true;
        y = -y;
    } else {
        negativeY = false;
    }
    while ((x | y) & 0xFFFF8000) {
        x >>= 1;
        y >>= 1;
    }
    if (negativeX) {
        x = -x;
    }
    if (negativeY) {
        y = -y;
    }
    return ArcTan2(x, y) + 0x5000;
}

void sub_80E95F4(s16 brother, s16 group, s16 bit) {
    struc_3000FF4_0* entry = &dword_3000FF4->field_0[brother];

    switch (group) {
        case 0:
            entry->field_7_2 |= 1 << bit;
            break;
        case 1:
            entry->field_8_0 |= 1 << bit;
            break;
        case 2:
            entry->field_8_6 |= 1 << bit;
            break;
    }
}

void sub_80E9688(s16 brother, s16 group, s16 bit) {
    struc_3000FF4_0* entry = &dword_3000FF4->field_0[brother];

    switch (group) {
        case 0:
            entry->field_7_2 &= ~(1 << bit);
            break;
        case 1:
            entry->field_8_0 &= ~(1 << bit);
            break;
        case 2:
            entry->field_8_6 &= ~(1 << bit);
            break;
    }
}
