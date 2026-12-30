#pragma implementation "text0805A230.h"
#include "global.h"
#include "common.h"
#include "main.h"
#include "heap.h"
#include "decompress.h"
#include "process.h"
#include "event/event.h"
#include "text080575C8.h"
#include "text0805A230.h"

void sub_805C5F4();
void sub_805C644();
void sub_805C700();

struc_8CDC2A8::struc_8CDC2A8(u8 priority, char* label, u16 arg3, u16 arg4, u16 arg5, Process* panm)
    : Process(priority, label) {
    u8 lock;
    u8 bg0Priority;
    u8 bg1Priority;

    this->panm = panm;
    bbmw = new (1, "BBMW", 0) u8[0x2000];
    bbmd = new (1, "BBMD", 0) u8[0x800];
    bbcl = new (1, "BBCL", 0) u8[0x800];
    bbcm = new (1, "BBCM", 0) u8[0x2000];
    CpuFastFill(0, bbmw, 0x2000);
    CpuFastFill(0, bbmd, 0x800);
    CpuFastFill(0, bbcl, 0x800);
    CpuFastFill(0, bbcm, 0x2000);
    field_1C = -4;
    field_1E = arg3;
    field_32 = arg4;
    field_36 = arg5;
    field_22 = 0;
    field_20 = 0;
    field_24 = (stru_83AFC5C[field_1E].field_8 >> 4) * 32;
    field_26 = (stru_83AFC5C[field_1E].field_8 & 0xF) * 16;
    switch (stru_83AFC5C[field_1E].field_7 & 0x30) {
        case 0x00:
            field_28 = 4;
            field_2A = 4;
            field_2E = 4;
            break;
        case 0x10:
            field_28 = 1;
            field_2A = 1;
            field_2E = 1;
            break;
        case 0x20:
            field_28 = 2;
            field_2A = 2;
            field_2E = 2;
            break;
        case 0x30:
            field_28 = 8;
            field_2A = 8;
            field_2E = 8;
            break;
    }
    lock = stru_83AFC5C[field_1E].field_7 & 3;
    if (lock == 1) {
        field_2A = 4;
    } else if (lock == 2) {
        field_28 = 4;
    }
    field_2D = 0;
    field_30 = ((field_32 * field_28) >> 2) + field_24;
    field_34 = ((field_36 * field_2A) >> 2) + field_26;
    {
        static const u16 priorities[] = { 1, 2, 3 };

        bg0Priority = stru_83AFC5C[field_1E].field_9 >> 4;
        bg1Priority = stru_83AFC5C[field_1E].field_9 & 0xF;
        BUFFER_REG_BG0CNT = priorities[bg0Priority] | (BGCNT_TXT512x256 | BGCNT_SCREENBASE(26));
        BUFFER_REG_BG1CNT = priorities[bg1Priority] | (BGCNT_TXT512x256 | BGCNT_SCREENBASE(28));
    }
}

void struc_8CDC2A8::update() {
    u32* archive = dword_89FC058;
    u8 index = stru_83AFC5C[field_1E].field_0;
    u8 file;
    u32 offset;

    switch (field_1C) {
        case -4:
            stru_3000DC0.status = DECOMPRESS_JOB_DONE;
            file = byte_83AFE48[index].files[0];
            offset = archive[file];
            stru_3000DC0.src = (u8*)archive + offset;
            stru_3000DC0.dest = bbcm;
            stru_3000DC0.onFinished = NULL;
            queueDecompressJob(&stru_3000DC0);
            field_1C++;
            break;

        case -3:
            if (stru_3000DC0.status != DECOMPRESS_JOB_DONE) {
                break;
            }
            CpuFastSet(bbcm, (void*)VRAM, 0x800);
            field_1C++;
            stru_3000DC0.status = DECOMPRESS_JOB_DONE;
            file = byte_83AFE48[index].files[1];
            offset = archive[file];
            stru_3000DC0.src = (u8*)archive + offset;
            stru_3000DC0.dest = bbcm;
            stru_3000DC0.onFinished = NULL;
            queueDecompressJob(&stru_3000DC0);
            break;

        case -2:
            if (stru_3000DC0.status != DECOMPRESS_JOB_DONE) {
                break;
            }
            CpuFastSet(bbcm, (void*)(VRAM + 0x2000), 0x800);
            field_1C++;
            break;

        case -1:
            sub_805A618();
            sub_805B074();
            sub_805AEC8();
            field_1C++;
            break;

        default:
            if (*(u32*)&field_20 != 0) {
                field_32 += field_20;
                field_36 += field_22;
            }
            if (stru_83AFC5C[field_1E].field_7 & 0x80) {
                field_2D += field_2E;
                field_30 +=
                    word_83A75DC[stru_83AFC5C[field_1E].field_7 & 7] * (field_2D >> 2) + field_20;
                field_34 +=
                    word_83A75EC[stru_83AFC5C[field_1E].field_7 & 7] * (field_2D >> 2) + field_22;
                field_2D &= 3;
            } else {
                field_30 = ((field_32 * field_28) >> 2) + field_24;
                field_34 = ((field_36 * field_2A) >> 2) + field_26;
            }
            field_22 = 0;
            field_20 = 0;
            sub_805AC98();
            sub_805A95C();
            break;
    }
}

void struc_8CDC2A8::sub_805A618() {
    u8* archive;
    u32* offsets;

    BUFFER_REG_BG0HOFS = field_30 & 0x1FF;
    BUFFER_REG_BG1HOFS = field_32 & 0x1FF;
    BUFFER_REG_BG0VOFS = field_34 & 0xFF;
    BUFFER_REG_BG1VOFS = field_36 & 0xFF;
    sub_805A6EC();
    sub_805A900();
    sub_805A7C0();
    sub_8018218(bbmw, (void*)(VRAM + 0xD000), 0x2000, 0x20, 0);
    if (gGameState.isGameBoyPlayer == 1) {
        archive = (u8*)dword_8A53B30;
        offsets = dword_8A53B30;
    } else {
        archive = (u8*)dword_8A4FCCC;
        offsets = dword_8A4FCCC;
    }
    CpuFastSet(archive + offsets[byte_83AFFD8[stru_83AFC5C[field_1E].field_2]], (void*)BUFFER_BG_PLTT,
               0x40);
    gGameState.field_2 = 0x7FFF;
}

void struc_8CDC2A8::sub_805A6EC() {
    u8* archive = (u8*)dword_8A46198;
    u8 map = stru_83AFC5C[field_1E].field_3;
    u16 layer;
    u16 x;
    u16 y;

    for (layer = 0; layer < 2; layer++) {
        u16 file = word_83AFF3C[map][layer];

        if (file != 0xFFFF) {
            u8* data = archive + dword_8A46198[file];

            for (y = 0; y < 16; y++) {
                for (x = 0; x < 32; x++) {
                    //! Possible fake match: the grouping of the index affects register allocation.
                    ((u16*)bbmd)[y * 32 + (layer * 0x200 + x)] = data[y * 32 + x];
                }
            }
        } else {
            for (y = 0; y < 16; y++) {
                for (x = 0; x < 32; x++) {
                    ((u16*)bbmd)[y * 32 + (layer * 0x200 + x)] = 0;
                }
            }
        }
    }
}

void struc_8CDC2A8::sub_805A7C0() {
    u8 map = stru_83AFC5C[field_1E].field_3;
    u16 layer;
    u16 x;
    u16 y;

    for (layer = 0; layer < 2; layer++) {
        if (word_83AFF3C[map][layer] != 0xFFFF) {
            for (y = 0; y < 16; y++) {
                for (x = 0; x < 32; x++) {
                    sub_805A868(layer, x, y, ((u16*)bbmd)[layer * 0x200 + y * 32 + x]);
                }
            }
        }
    }
}

void struc_8CDC2A8::sub_805A868(u16 layer, s16 x, s16 y, u16 tile) {
    u16* cells;
    u16 top;
    u16 bottom;

    tile &= 0x3FF;
    cells = (u16*)bbcl;
    if ((x & 0x10) == 0) {
        x &= 15;
        y &= 15;
        top = layer * 0x800 + y * 2 * 32 + x * 2;
        bottom = layer * 0x800 + (y * 2 + 1) * 32 + x * 2;
    } else {
        x &= 15;
        y &= 15;
        top = layer * 0x800 + y * 2 * 32 + x * 2 + 0x400;
        bottom = layer * 0x800 + (y * 2 + 1) * 32 + x * 2 + 0x400;
    }
    ((u16*)bbmw)[top] = cells[tile * 4];
    ((u16*)bbmw)[top + 1] = cells[tile * 4 + 1];
    ((u16*)bbmw)[bottom] = cells[tile * 4 + 2];
    ((u16*)bbmw)[bottom + 1] = cells[tile * 4 + 3];
}

void struc_8CDC2A8::sub_805A900() {
    u8* archive = (u8*)dword_8A2711C;
    u8 index = stru_83AFC5C[field_1E].field_1;
    u16* data = (u16*)(archive + dword_8A2711C[word_83AFEC0[index][0]]);
    u16 i;

    for (i = 0; i < 0x400; i++) {
        ((u16*)bbcl)[i] = data[i];
    }
}

void struc_8CDC2A8::sub_805A954(s16 x, s16 y) {
    field_20 = x;
    field_22 = y;
}

void struc_8CDC2A8::sub_805A95C() {
    BUFFER_REG_BG0HOFS = field_30 & 0x1FF;
    BUFFER_REG_BG1HOFS = field_32 & 0x1FF;
    BUFFER_REG_BG0VOFS = field_34 & 0xFF;
    BUFFER_REG_BG1VOFS = field_36 & 0xFF;
}

struc_8CDC2A8::~struc_8CDC2A8() {
    sub_80184F4((void*)VRAM);
    delete[] bbcm;
    delete[] bbcl;
    delete[] bbmd;
    delete[] bbmw;
}

// Starts the animated map parts. Nothing calls it.
void struc_8CDC2A8::sub_805A9E8() {
    u8 index = stru_83AFC5C[field_1E].field_4;
    struct MapAnimationData* list = stru_83B00E4[index];
    u16 i;
    u16 j;

    for (i = 0; i < 4; i++) {
        mapAnimations[i].active = 0;
        mapAnimations[i].field_1 = 0;
        mapAnimations[i].frame = 0;
        mapAnimations[i].timer = 0;
    }
    if (list != NULL) {
        i = 0;
        do {
            struct MapAnimationFrame* frames;

            mapAnimations[i].active = 0x80;
            mapAnimations[i].field_1 = list[i].field_0 & 0x7F;
            mapAnimations[i].frame = 0;
            frames = list[i].frames;
            j = 0;
            do {
                mapAnimations[i].durations[j] = frames[j].duration & 0x7F;
                mapAnimations[i].layer0[j] = frames[j].layers[0];
                mapAnimations[i].layer1[j] = frames[j].layers[1];
            } while (!(frames[j++].duration & 0x80));
            mapAnimations[i].frameCount = j;
            mapAnimations[i].timer = mapAnimations[i].durations[0];
        } while (!(list[i++].field_0 & 0x80));
    }
}

// Runs the animated map parts. Nothing calls it.
void struc_8CDC2A8::sub_805AB24() {
    u8 changed = 0;
    u8 i;

    for (i = 0; i < 4; i++) {
        u8 frame;

        if (mapAnimations[i].active && --mapAnimations[i].timer == 0) {
            mapAnimations[i].frame++;
            if (mapAnimations[i].frame >= mapAnimations[i].frameCount) {
                mapAnimations[i].frame = 0;
            }
            frame = mapAnimations[i].frame;
            mapAnimations[i].timer = mapAnimations[i].durations[frame];
            if (mapAnimations[i].layer0[frame] != NULL) {
                sub_805ABE8(0, mapAnimations[i].layer0[frame]);
            }
            if (mapAnimations[i].layer1[frame] != NULL) {
                sub_805ABE8(1, mapAnimations[i].layer1[frame]);
            }
            changed++;
        }
    }
    if (changed) {
        sub_8018218(bbmw, (void*)(VRAM + 0xD000), 0x2000, 0x20, 0);
    }
}

// Overwrites a rectangle of the map (see TileMod::layers).
void struc_8CDC2A8::sub_805ABE8(u16 layer, u16* mod) {
    u16 left = mod[0] >> 8;
    u16 top = mod[0] & 0xFF;
    u16 width = mod[1] >> 8;
    u16 height = mod[1] & 0xFF;
    u16 index = 2;
    u8 x;
    u8 y;

    for (y = 0; y < height; y++) {
        u16 base = left + (layer * 0x200 + (top + y) * 32);

        for (x = 0; x < width; x++) {
            if (mod[index] != 0) {
                ((u16*)bbmd)[base + x] = mod[index];
                sub_805A868(layer, left + x, top + y, ((u16*)bbmd)[base + x]);
            }
            index++;
        }
    }
}

void struc_8CDC2A8::sub_805AC98() {
    u8 i;

    if (field_770) {
        return;
    }
    for (i = 0; i < 16; i++) {
        switch (tileAnimations[i].state & 0xF0) {
            case 0x00: // Off
                break;
            case 0x10:
                if (--tileAnimations[i].timer == 0) {
                    tileAnimations[i].state &= 0xF;
                    tileAnimations[i].state += 0x20;
                }
                break;
            case 0x20:
                tileAnimations[i].state &= 0xF;
                tileAnimations[i].state += 0x10;
                switch (tileAnimations[i].state & 0xF) {
                    case 0:
                        if (++tileAnimations[i].frame >= tileAnimations[i].frameCount) {
                            tileAnimations[i].frame = 0;
                        }
                        tileAnimations[i].timer = tileAnimations[i].durations[tileAnimations[i].frame];
                        sub_805B120(tileAnimations[i].tile, tileAnimations[i].tileCount,
                                    tileAnimations[i].files[tileAnimations[i].frame]);
                        break;
                    case 1:
                        if (tileAnimations[i].direction & 1) {
                            if (--tileAnimations[i].frame < 0) {
                                tileAnimations[i].direction++;
                                tileAnimations[i].frame = 1;
                            }
                        } else {
                            if (++tileAnimations[i].frame >= tileAnimations[i].frameCount) {
                                tileAnimations[i].direction++;
                                tileAnimations[i].frame = tileAnimations[i].frameCount - 2;
                            }
                        }
                        tileAnimations[i].timer = tileAnimations[i].durations[tileAnimations[i].frame];
                        sub_805B120(tileAnimations[i].tile, tileAnimations[i].tileCount,
                                    tileAnimations[i].files[tileAnimations[i].frame]);
                        break;
                    case 2:
                        if (++tileAnimations[i].frame >= tileAnimations[i].frameCount) {
                            tileAnimations[i].state = 0;
                        } else {
                            tileAnimations[i].timer =
                                tileAnimations[i].durations[tileAnimations[i].frame];
                            sub_805B120(tileAnimations[i].tile, tileAnimations[i].tileCount,
                                        tileAnimations[i].files[tileAnimations[i].frame]);
                        }
                        break;
                }
                break;
        }
    }
}

void struc_8CDC2A8::sub_805AEC8() {
    u8 index;
    struct TileAnimationData* list;
    u8 i;
    u8 j;

    field_770 = 0;
    for (i = 0; i < 16; i++) {
        tileAnimations[i].state = 0;
        tileAnimations[i].tile = 0;
        tileAnimations[i].tileCount = 0;
        tileAnimations[i].timer = 0;
        tileAnimations[i].frameCount = 0;
        tileAnimations[i].frame = 0;
        tileAnimations[i].direction = 0;
        for (j = 0; j < 16; j++) {
            tileAnimations[i].files[j] = 0;
            tileAnimations[i].durations[j] = 0;
        }
    }
    index = stru_83AFC5C[field_1E].field_4;
    list = stru_83B283C[index];
    if (list != NULL) {
        i = 0;
        do {
            if (list[i].flags & 0x40) {
                tileAnimations[i].state = 0;
            } else {
                struct TileAnimationFrame* frames;

                tileAnimations[i].state = list[i].mode + 0x20;
                tileAnimations[i].tile = list[i].tile;
                tileAnimations[i].tileCount = list[i].tileCount;
                frames = list[i].frames;
                j = 0;
                do {
                    tileAnimations[i].files[j] = frames[j].file;
                    tileAnimations[i].durations[j] = frames[j].duration & 0x7FFF;
                } while (!(frames[j++].duration & 0x8000));
                tileAnimations[i].frameCount = j;
                tileAnimations[i].frame = 0;
                tileAnimations[i].direction = 0;
            }
        } while (!(list[i++].flags & 0x80));
    }
}

void struc_8CDC2A8::sub_805B074() {
    struct PaletteAnimationData* list;
    u8 i;

    for (i = 0; i < 4; i++) {
        paletteAnimations[i] = 0xFF;
    }
    if (panm != NULL) {
        u8 index = stru_83AFC5C[field_1E].field_5;

        list = stru_83B79C4[index];
        if (list != NULL) {
            i = 0;
            do {
                if (!list[i].skip) {
                    paletteAnimations[i] =
                        sub_8114C1C(panm, 0xFF, 0x5000 | list[i].id, 0xFF, 0xFFFF, 0xFFFF);
                }
            } while (!list[i++].last);
        }
    }
}

void struc_8CDC2A8::sub_805B120(u16 tile, u8 tileCount, u16 file) {
    sub_8018218((u8*)dword_8940C9C + dword_8940C9C[file], (void*)(VRAM + tile * 32), tileCount * 32,
                0x20, 0);
}

void S_MP::sub_805B154() {
    u8 i;

    for (i = 0; i < 16; i++) {
        switch (tileAnimations[i].state & 0xF0) {
            case 0x00: // Off
                break;
            case 0x10:
                if (--tileAnimations[i].timer == 0) {
                    tileAnimations[i].state &= 0xF;
                    tileAnimations[i].state += 0x20;
                }
                break;
            case 0x20:
                tileAnimations[i].state &= 0xF;
                tileAnimations[i].state += 0x10;
                switch (tileAnimations[i].state & 0xF) {
                    case 0:
                        if (++tileAnimations[i].frame >= tileAnimations[i].frameCount) {
                            tileAnimations[i].frame = 0;
                        }
                        tileAnimations[i].timer = tileAnimations[i].durations[tileAnimations[i].frame];
                        sub_805C9A4(tileAnimations[i].tile, tileAnimations[i].tileCount,
                                    tileAnimations[i].files[tileAnimations[i].frame]);
                        break;
                    case 1:
                        if (tileAnimations[i].direction & 1) {
                            if (--tileAnimations[i].frame < 0) {
                                tileAnimations[i].direction++;
                                tileAnimations[i].frame = 1;
                            }
                        } else {
                            if (++tileAnimations[i].frame >= tileAnimations[i].frameCount) {
                                tileAnimations[i].direction++;
                                tileAnimations[i].frame = tileAnimations[i].frameCount - 2;
                            }
                        }
                        tileAnimations[i].timer = tileAnimations[i].durations[tileAnimations[i].frame];
                        sub_805C9A4(tileAnimations[i].tile, tileAnimations[i].tileCount,
                                    tileAnimations[i].files[tileAnimations[i].frame]);
                        break;
                    case 2:
                        if (++tileAnimations[i].frame >= tileAnimations[i].frameCount) {
                            tileAnimations[i].state = 0;
                        } else {
                            tileAnimations[i].timer =
                                tileAnimations[i].durations[tileAnimations[i].frame];
                            sub_805C9A4(tileAnimations[i].tile, tileAnimations[i].tileCount,
                                        tileAnimations[i].files[tileAnimations[i].frame]);
                        }
                        break;
                }
                break;
        }
    }
}

void S_MP::sub_805B31C() {
    u8 index;
    struct TileAnimationData* list;
    u8 i;
    u8 j;

    for (i = 0; i < 16; i++) {
        tileAnimations[i].state = 0;
        tileAnimations[i].tile = 0;
        tileAnimations[i].tileCount = 0;
        tileAnimations[i].timer = 0;
        tileAnimations[i].frameCount = 0;
        tileAnimations[i].frame = 0;
        tileAnimations[i].direction = 0;
        for (j = 0; j < 16; j++) {
            tileAnimations[i].files[j] = 0;
            tileAnimations[i].durations[j] = 0;
        }
    }
    index = stru_3000DD0.tileAnimationIndex;
    list = stru_83B283C[index];
    if (list != NULL) {
        i = 0;
        do {
            if (list[i].flags & 0x40) {
                tileAnimations[i].state = 0;
            } else {
                struct TileAnimationFrame* frames;

                tileAnimations[i].state = list[i].mode + 0x20;
                tileAnimations[i].tile = list[i].tile;
                tileAnimations[i].tileCount = list[i].tileCount;
                frames = list[i].frames;
                j = 0;
                do {
                    tileAnimations[i].files[j] = frames[j].file;
                    tileAnimations[i].durations[j] = frames[j].duration & 0x7FFF;
                } while (!(frames[j++].duration & 0x8000));
                tileAnimations[i].frameCount = j;
                tileAnimations[i].frame = -1;
                tileAnimations[i].direction = 0;
            }
        } while (!(list[i++].flags & 0x80));
    }
}

// Starts a tile animation of the room that sub_805B31C skipped, in the first free slot.
void S_MP::sub_805B490(u16 index) {
    struct TileAnimationData* list;
    struct TileAnimationFrame* frames;
    u8 i;
    u8 j;

    i = 0;
    while (tileAnimations[i].state != 0 && i < 16) {
        i++;
    }
    if (i < 16) {
        u8 animation = stru_3000DD0.tileAnimationIndex;

        list = stru_83B283C[animation];
        //! \bug tests the entry of the slot instead of the entry of index
        if (list != NULL && (list[i].flags & 0x40)) {
            tileAnimations[i].state = list[index].mode + 0x20;
            tileAnimations[i].tile = list[index].tile;
            tileAnimations[i].tileCount = list[index].tileCount;
            frames = list[index].frames;
            j = 0;
            do {
                tileAnimations[i].files[j] = frames[j].file;
                tileAnimations[i].durations[j] = frames[j].duration & 0x7FFF;
            } while (!(frames[j++].duration & 0x8000));
            tileAnimations[i].frameCount = j;
            tileAnimations[i].frame = 0;
            tileAnimations[i].direction = 0;
        }
    }
}

// Applies the tile mods whose flag is set.
void S_MP::sub_805B590() {
    struct TileMod* mods;
    u8 i;
    u8 tileMods = stru_3000DD0.tileModsIndex;

    if (tileMods != 0) {
        mods = stru_83B7108[tileMods].mods;
        i = 0;
        do {
            if (mods[i].flag != 0x7FFF) {
                u16 flag = mods[i].flag;

                if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, NULL,
                                         0x720 + flag) == 1) {
                    sub_805B618(i);
                }
            }
        } while (!mods[i++].last);
    }
}

// Applies a tile mod and sets its flag.
void S_MP::sub_805B618(u16 index) {
    struct TileMod* mods;
    u8 tileMods = stru_3000DD0.tileModsIndex;

    if (tileMods != 0) {
        mods = stru_83B7108[tileMods].mods;
        if (mods[index].layers[0] != NULL) {
            sub_805B6C4(0, mods[index].layers[0]);
        }
        if (mods[index].layers[1] != NULL) {
            sub_805B6C4(1, mods[index].layers[1]);
        }
        if (mods[index].layers[2] != NULL) {
            sub_805B6C4(2, mods[index].layers[2]);
        }
        if (mods[index].collision != NULL) {
            sub_805C824(mods[index].collision);
        }
        field_579 = 1;
        if (mods[index].flag != 0x7FFF) {
            u16 flag = mods[index].flag;

            CommonEvent::setFlag(CommonEvent::instance->fieldEngineFlags, NULL, 0x720 + flag, 1);
        }
        field_599 = 1;
    }
}

// Overwrites a rectangle of a layer (see TileMod::layers) and draws the visible part.
void S_MP::sub_805B6C4(u16 layer, u16* mod) {
    u16 left = mod[0] >> 8;
    u16 top = mod[0] & 0xFF;
    u16 width = mod[1] >> 8;
    u16 height = mod[1] & 0xFF;
    s16 screenY = layerY[layer] >> 4;
    s16 screenX = layerX[layer] >> 4;
    u16 index = 2;
    u8 x;
    u8 y;

    for (y = 0; y < height; y++) {
        u16 base = left + (layer * 0x800 + (top + y) * field_2A[layer]);

        for (x = 0; x < width; x++) {
            if (mod[index] != 0) {
                ((u16*)mpdw)[base + x] = mod[index];
                if (((u16*)mpdw)[base + x] != 0 && top + y >= screenY - 1 && top + y <= screenY + 11 &&
                    left + x >= screenX - 1 && left + x <= screenX + 16) {
                    sub_8058898(layer, left + x, top + y, ((u16*)mpdw)[base + x]);
                }
            }
            index++;
        }
    }
}

void S_MP::sub_805B7F0() {
    u8 index;

    blendState = 0;
    blendTurns = 0;
    blendControl = 0;
    blendTimer = 0;
    blendStep = 0;
    blendSteps = NULL;
    BUFFER_REG_BLDALPHA = 0;
    BUFFER_REG_BLDCNT = 0;
    index = stru_3000DD0.blendingIndex;
    if (stru_83B78AC[index].steps != NULL) {
        blendState = stru_83B78AC[index].mode + 0x80;
        blendControl = (stru_83B78AC[index].target2 << 8) + BLDCNT_EFFECT_BLEND +
                       stru_83B78AC[index].target1;
        blendSteps = stru_83B78AC[index].steps;
        blendTimer = blendSteps->duration;
        BUFFER_REG_BLDALPHA = (blendSteps[blendStep].evb << 8) + blendSteps[blendStep].eva;
        BUFFER_REG_BLDCNT = blendControl;
    }
}

void S_MP::sub_805B8BC() {
    if (blendState & 0x80) {
        if (--blendTimer == 0) {
            u8 mode = blendState & 3;

            if (mode == 1) {
                if (blendTurns & 1) {
                    if (blendStep == 0) {
                        blendStep++;
                        blendTurns++;
                    } else {
                        blendStep--;
                    }
                } else {
                    if (blendSteps[blendStep].last) {
                        blendStep--;
                        blendTurns++;
                    } else {
                        blendStep++;
                    }
                }
            } else if (mode == 0) {
                if (blendSteps[blendStep].last) {
                    blendStep = 0;
                } else {
                    blendStep++;
                }
            }
            blendTimer = blendSteps[blendStep].duration;
            BUFFER_REG_BLDALPHA = (blendSteps[blendStep].evb << 8) + blendSteps[blendStep].eva;
        }
        BUFFER_REG_BLDCNT = blendControl;
    }
}

void S_MP::sub_805B9D4() {
    struct PaletteAnimationData* list;
    u8 i;

    for (i = 0; i < 4; i++) {
        paletteAnimations[i] = 0xFF;
    }
    if (panm != NULL) {
        u8 animation = stru_3000DD0.paletteAnimationIndex;

        list = stru_83B79C4[animation];
        if (list != NULL) {
            i = 0;
            do {
                if (!list[i].skip) {
                    paletteAnimations[i] =
                        sub_8114C1C(panm, 0xFF, 0x5000 | list[i].id, 0xFF, 0xFFFF, 0xFFFF);
                }
            } while (!list[i++].last);
        }
    }
}

// The division routine in IWRAM
#define DIVIDE ((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))

struc_8CDC2B8::struc_8CDC2B8(u8 priority, char* label, u16 roomId) : Process(priority, label) {
    u16 index;

    field_1C = 0;
    index = roomId * 3;
    dword_3000E00 = new (1, "GRDS", 0) u16[0x140];
    dword_3000E04 = new (0, "GRDT", 0) u16[0x140];
    if (word_83B79F0[index] != 0xFF) {
        u8 palette;
        u16* archive;
        u32* offsets;
        u16* colors;
        s16 red0, green0, blue0;
        //! Possible fake match: declared between the colors to get the original stack slots.
        s16 count0;
        s16 count1;
        s16 count2;
        s16 red1, green1, blue1;
        s16 red2, green2, blue2;
        s16 red, green, blue;
        u16 i;

        if (gGameState.isGameBoyPlayer == 1) {
            archive = (u16*)dword_88D4808;
            offsets = dword_88D4808;
        } else {
            archive = (u16*)dword_88C8730;
            offsets = dword_88C8730;
        }
        palette = stru_83A78D4[roomId & 0x7FFF].paletteIndex;
        colors = archive + offsets[byte_83AAD68[palette]] / 2;
        red0 = colors[0] & 0x1F;
        green0 = colors[0] & 0x3E0;
        blue0 = colors[0] & 0x7C00;
        red1 = colors[1] & 0x1F;
        green1 = colors[1] & 0x3E0;
        blue1 = colors[1] & 0x7C00;
        red2 = colors[2] & 0x1F;
        green2 = colors[2] & 0x3E0;
        blue2 = colors[2] & 0x7C00;
        count0 = word_83B79F0[index];
        count1 = word_83B79F0[index + 1] - count0;
        count2 = word_83B79F0[index + 2] - count1;

        for (i = 0; i < count0; i++) {
            dword_3000E00[i] = colors[0];
        }
        for (i = 0; i < count1; i++) {
            red = (red0 + DIVIDE((red1 - red0) * i, count1)) & 0x1F;
            green = (green0 + DIVIDE((green1 - green0) * i, count1)) & 0x3E0;
            blue = (blue0 + DIVIDE((blue1 - blue0) * i, count1)) & 0x7C00;
            dword_3000E00[i + count0] = red | green | blue;
        }
        for (i = 0; i < count2; i++) {
            red = (red1 + DIVIDE((red2 - red1) * i, count2)) & 0x1F;
            green = (green1 + DIVIDE((green2 - green1) * i, count2)) & 0x3E0;
            blue = (blue1 + DIVIDE((blue2 - blue1) * i, count2)) & 0x7C00;
            dword_3000E00[i + count1 + count0] = red | green | blue;
        }
        if (count1 + i < 160) {
            u16 line;

            for (line = i + count1; line < 160; line++) {
                dword_3000E00[line] = red | green | blue;
            }
        }
        for (i = 0; i < 160; i++) {
            dword_3000E04[i] = dword_3000E00[i];
        }
        field_1C = 1;
    }
}

// A scanline of dword_3000E08
struct LineScroll {
    u16 x;
    u16 y;
};

// Starts the wavy layer of the room (stru_83B8658). Nothing calls it.
void S_MP::sub_805BDB4() {
    u16 i;

    if (field_584 == 0) {
        u8 index = stru_3000DD0.field_B;

        index &= 0x1F;

        waveLayer = stru_83B8658[index].layer;
        waveFrequencyX = stru_83B8658[index].frequency;
        waveAmplitudeX = stru_83B8658[index].amplitude;
        waveFirstLine = stru_83B8658[index].firstLine;
        waveLastLine = stru_83B8658[index].lastLine;
        waveSpeedX = stru_83B8658[index].speed;
        waveMode = stru_83B8658[index].mode;
        wavePhaseX = 0;
        field_584 = 1;
        dword_3000E08 = new (1, "RSTS", 0) u16[0x280];
        dword_3000E0C = new (0, "RSTT", 0) u16[0x280];
        for (i = 0; i < 160; i++) {
            dword_3000E08[i * 2] = dword_3000E0C[i * 2] = field_5A[waveLayer];
            dword_3000E08[i * 2 + 1] = dword_3000E0C[i * 2 + 1] = field_60[waveLayer];
        }
        sub_805C14C();
        sub_8029888(sub_805C644, 0);
    }
}

void S_MP::sub_805BED8() {
    u16 i;

    if (field_584 == 0) {
        waveLayer = 2;
        waveFrequencyX = 3;
        waveAmplitudeX = 0;
        waveFrequencyY = 6;
        waveAmplitudeY = 0;
        waveSpeedX = 2;
        waveSpeedY = 8;
        wavePhaseX = 0;
        wavePhaseY = 0;
        waveMode = 3;
        field_584 = 1;
        waveTimer = 0;
        dword_3000E08 = new (1, "RSTS", 0) u16[0x280];
        dword_3000E0C = new (0, "RSTT", 0) u16[0x280];
        for (i = 0; i < 160; i++) {
            dword_3000E08[i * 2] = dword_3000E0C[i * 2] = field_5A[waveLayer];
            dword_3000E08[i * 2 + 1] = dword_3000E0C[i * 2 + 1] = field_60[waveLayer];
        }
        sub_805C14C();
        sub_8029888(sub_805C5F4, 0);
    }
}

void S_MP::sub_805BFF0() {
    u16 i;

    if (field_584 == 0) {
        waveLayer = 2;
        waveFrequencyX = 3;
        waveAmplitudeX = 2;
        waveFrequencyY = 6;
        waveAmplitudeY = 4;
        waveSpeedX = 2;
        waveSpeedY = 8;
        wavePhaseX = 0;
        wavePhaseY = 0;
        waveMode = 2;
        field_584 = 1;
        if (field_60[waveLayer] < 152) {
            waveFirstLine = 0;
            waveLastLine = 152 - field_60[waveLayer];
        } else {
            waveFirstLine = 160;
            waveLastLine = 0;
        }
        dword_3000E08 = new (1, "RSTS", 0) u16[0x280];
        dword_3000E0C = new (0, "RSTT", 0) u16[0x280];
        for (i = 0; i < 160; i++) {
            dword_3000E08[i * 2] = dword_3000E0C[i * 2] = field_5A[waveLayer];
            dword_3000E08[i * 2 + 1] = dword_3000E0C[i * 2 + 1] = field_60[waveLayer];
        }
        sub_805C14C();
        sub_8029888(sub_805C5F4, 0);
    }
}

// Computes the scroll position of each scanline of the wavy layer.
void S_MP::sub_805C14C() {
    u16 phaseX;
    u16 phaseY;

    {
        u32 scroll = field_5A[waveLayer] + (field_60[waveLayer] << 16);
        u32* lines = (u32*)dword_3000E08;
        u8 i;

        for (i = 0; i < 160; i++) {
            lines[i] = scroll;
        }
    }
    phaseX = wavePhaseX >> 2;
    phaseY = wavePhaseY >> 2;
    if (waveMode == 0) {
        u16 i;

        for (i = waveFirstLine; i <= waveLastLine; i++) {
            ((struct LineScroll*)dword_3000E08)[i].x =
                field_5A[waveLayer] +
                word_8198504[((i + phaseX + field_60[waveLayer]) * waveFrequencyX) & 0xFF] / 64 *
                    waveAmplitudeX / 256;
        }
    } else if (waveMode == 1) {
        u16 i;

        for (i = waveFirstLine; i <= waveLastLine; i++) {
            ((struct LineScroll*)dword_3000E08)[i].y =
                field_60[waveLayer] +
                word_8198504[((i + phaseX + field_60[waveLayer]) * waveFrequencyX) & 0xFF] / 64 *
                    waveAmplitudeX / 256;
        }
    } else if (waveMode == 2) {
        u16 i;

        if (field_60[waveLayer] < 152) {
            waveFirstLine = 0;
            waveLastLine = 152 - field_60[waveLayer];
        } else {
            waveFirstLine = 160;
            waveLastLine = 0;
        }
        for (i = waveFirstLine; i <= waveLastLine; i++) {
            ((struct LineScroll*)dword_3000E08)[i].x =
                field_5A[waveLayer] +
                word_8198504[((i + phaseX + field_60[waveLayer]) * waveFrequencyX) & 0xFF] / 64 *
                    waveAmplitudeX / 256;
            ((struct LineScroll*)dword_3000E08)[i].y =
                field_60[waveLayer] +
                word_8198504[((i + phaseY + field_60[waveLayer]) * waveFrequencyY) & 0xFF] / 64 *
                    waveAmplitudeY / 256;
        }
    } else {
        u16 i;

        if (field_60[waveLayer] < 152) {
            waveFirstLine = 0;
            waveLastLine = 152 - field_60[waveLayer];
        } else {
            waveFirstLine = 160;
            waveLastLine = 0;
        }
        if (++waveTimer >= 30) {
            waveTimer = 0;
            if (waveAmplitudeY < 4) {
                waveAmplitudeY++;
            } else if (waveAmplitudeX < 2) {
                waveAmplitudeX++;
            }
        }
        for (i = waveFirstLine; i <= waveLastLine; i++) {
            ((struct LineScroll*)dword_3000E08)[i].x =
                field_5A[waveLayer] +
                word_8198504[((i + phaseX + field_60[waveLayer]) * waveFrequencyX) & 0xFF] / 64 *
                    waveAmplitudeX / 256;
            ((struct LineScroll*)dword_3000E08)[i].y =
                field_60[waveLayer] +
                word_8198504[((i + phaseY + field_60[waveLayer]) * waveFrequencyY) & 0xFF] / 64 *
                    waveAmplitudeY / 256;
        }
    }
    wavePhaseX += waveSpeedX;
    wavePhaseY += waveSpeedY;
}

// Starts the HBlank DMA that scrolls BG3.
void sub_805C5F4() {
    vu16* regs = (vu16*)REG_ADDR_BG1HOFS;
    vu16* scroll = &regs[4];
    vu32* dma;

    regs[4] = dword_3000E0C[0];
    regs[5] = dword_3000E0C[1];
    CpuFastSet(dword_3000E08, dword_3000E0C, 160);
    dma = (vu32*)REG_ADDR_DMA0;
    REG_DMA0CNT_H = 0;
    dma[0] = (u32)(dword_3000E0C + 1);
    dma[1] = (u32)scroll;
    dma[2] = (DMA_ENABLE | DMA_START_HBLANK | DMA_32BIT | DMA_REPEAT | DMA_DEST_FIXED) << 16 | 1;
}

// Starts the HBlank DMA that scrolls the room's wavy layer.
void sub_805C644() {
    u8 index = stru_3000DD0.field_B & 0x1F;
    int layer = stru_83B8658[index].layer;
    vu32* dma;

    ((vu16*)REG_ADDR_BG1HOFS)[layer * 2] = dword_3000E0C[0];
    ((vu16*)REG_ADDR_BG1VOFS)[layer * 2] = dword_3000E0C[1];
    CpuFastSet(dword_3000E08, dword_3000E0C, 160);
    dma = (vu32*)REG_ADDR_DMA0;
    REG_DMA0CNT_H = 0;
    dma[0] = (u32)(dword_3000E0C + 1);
    dma[1] = (u32) & ((vu16*)REG_ADDR_BG1HOFS)[layer * 2];
    dma[2] = (DMA_ENABLE | DMA_START_HBLANK | DMA_32BIT | DMA_REPEAT | DMA_DEST_FIXED) << 16 | 1;
}

void S_MP::sub_805C6B8() {
    REG_DMA0CNT_H = 0;
    sub_8029888(NULL, 0);
    delete[] dword_3000E0C;
    delete[] dword_3000E08;
    field_584 = 0;
}

// Starts the HBlank DMA that shows the gradient of struc_8CDC2B8. Nothing refers to it.
void sub_805C700() {
    vu32* dma;

    *(vu16*)BG_PLTT = dword_3000E04[0];
    dma = (vu32*)REG_ADDR_DMA0;
    REG_DMA0CNT_H = 0;
    dma[0] = (u32)(dword_3000E04 + 1);
    dma[1] = BG_PLTT;
    dma[2] = (DMA_ENABLE | DMA_START_HBLANK | DMA_REPEAT | DMA_DEST_FIXED) << 16 | 1;
}

void struc_8CDC2B8::update() {
}

struc_8CDC2B8::~struc_8CDC2B8() {
    REG_DMA0CNT_H = 0;
    sub_8029888(NULL, 0);
    field_1C = 0;
    delete[] dword_3000E04;
    delete[] dword_3000E00;
}

void S_MP::sub_805C78C(u8 index, u8 arg2) {
    sub_8115048(panm, paletteAnimations[index], arg2);
}

// Starts a palette animation of the room that sub_805B9D4 skipped.
void S_MP::sub_805C7B4(u8 index) {
    struct PaletteAnimationData* list;

    if (panm != NULL) {
        u8 animation = stru_3000DD0.paletteAnimationIndex;

        list = stru_83B79C4[animation];
        if (list != NULL && list[index].skip) {
            paletteAnimations[index] =
                sub_8114C1C(panm, 0xFF, 0x5000 | list[index].id, 0xFF, 0xFFFF, 0xFFFF);
        }
    }
}

// Overwrites a rectangle of the collision map (see TileMod::collision).
void S_MP::sub_805C824(u8* mod) {
    u8 left = mod[0];
    u8 top = mod[1];
    u8 width = mod[2];
    u8 height = mod[3];
    u16 index = 4;
    u8 x;
    u8 y;

    for (y = 0; y < height; y++) {
        u16 base = left + (top + y) * field_26;

        for (x = 0; x < width; x++) {
            mids[base + x] = mod[index++];
        }
    }
}

// Applies the tile mods of a collision cell type.
void S_MP::sub_805C8A4(u16 collisionId) {
    struct TileMod* mods;
    u16 i;
    u8 tileMods = stru_3000DD0.tileModsIndex;

    if (tileMods != 0) {
        mods = stru_83B7108[tileMods].mods;
        i = 0;
        do {
            if (mods[i].collisionId == collisionId) {
                sub_805B618(i);
            }
        } while (!mods[i++].last);
    }
}

// Applies the tile mods of an index found by the player (FieldPlayerCharacter::sub_804FB3C).
void S_MP::sub_805C908(u16 playerId) {
    struct TileMod* mods;
    u16 i;
    u8 tileMods = stru_3000DD0.tileModsIndex;

    if (tileMods != 0) {
        mods = stru_83B7108[tileMods].mods;
        i = 0;
        do {
            if (mods[i].playerId == playerId) {
                sub_805B618(i);
            }
        } while (!mods[i++].last);
    }
}

// Overwrites metatile definitions. Nothing calls it.
void S_MP::sub_805C96C(u16 cell, u16 count, u16* data) {
    u16 start = cell * 4;
    u16 i;

    for (i = 0; i < count * 4; i++) {
        ((u16*)mpcl)[start + i] = data[i];
    }
}

void S_MP::sub_805C9A4(u16 tile, u8 tileCount, u16 file) {
    sub_8018218((u8*)dword_8940C9C + dword_8940C9C[file], (void*)(VRAM + 0x4000 + tile * 32),
                tileCount * 32, 0x20, 0);
}

// Starts a transition. Returns whether it was started.
bool S_FX::sub_805C9DC(u8 type) {
    u8* map;
    u16 x;
    u16 y;

    if (field_A) {
        return false;
    }
    mapc = new (1, "MAPC", 0) u8[0x200];
    CpuFastFill(stru_83A7894[type].fill, mapc, 0x200);
    sub_8018218(mapc, (void*)(VRAM + 0x3E00), 0x200, 0x20, 2);
    mape = new (1, "MAPE", 0) u16[0x280];
    CpuFastFill(0, mape, 0x500);
    map = stru_83A7894[type].map;
    for (y = 0; y < 10; y++) {
        for (x = 0; x < 15; x++) {
            // The other quarters of the screen are flipped copies.
            mape[y * 32 + x] = 0xF1F0 + map[y * 15 + x];
            mape[y * 32 + (29 - x)] = 0xF5F0 + map[y * 15 + x];
            mape[(19 - y) * 32 + x] = 0xF9F0 + map[y * 15 + x];
            mape[(19 - y) * 32 + (29 - x)] = 0xFDF0 + map[y * 15 + x];
        }
    }
    sub_8018218(mape, (void*)(VRAM + 0x3000), 0x500, 0x20, 2);
    BUFFER_REG_BG0CNT = BGCNT_SCREENBASE(6);
    BUFFER_REG_BG0HOFS = 0;
    BUFFER_REG_BG0VOFS = 0;
    this->type = type;
    frame = 0;
    field_A = 1;
    return true;
}

// Runs the transition. Returns whether it is still running.
bool S_FX::sub_805CB54() {
    u8* pixels;
    u16 tile;
    u16 step;
    u8 i;

    if (field_A == 0) {
        return false;
    }
    pixels = stru_83A7894[type].pixels;
    for (tile = 0; tile < 16; tile++) {
        if (tile <= frame) {
            step = frame - tile;
            if (step > 15) {
                step = 15;
            }
            for (i = 0; i < 32; i++) {
                switch ((pixels[(i >> 2) * 16 + step] >> ((~i & 3) * 2)) & 3) {
                    case 0:
                        mapc[tile * 32 + i] = 0;
                        break;
                    case 1:
                        mapc[tile * 32 + i] = 0x90;
                        break;
                    case 2:
                        mapc[tile * 32 + i] = 0x09;
                        break;
                    case 3:
                        mapc[tile * 32 + i] = 0x99;
                        break;
                }
            }
        }
    }
    sub_8018218(mapc, (void*)(VRAM + 0x3E00), 0x200, 0x20, 0);
    if (++frame > 32) {
        field_A = 0;
        delete[] mapc;
        delete[] mape;
        if (stru_83A7894[type].field_C) {
            BUFFER_REG_BG0CNT = 0x1508;
        }
        return false;
    }
    return true;
}

// Stops the transition. Nothing calls it.
void S_FX::sub_805CC7C() {
    field_A = 0;
    delete[] mapc;
    delete[] mape;
    if (stru_83A7894[type].field_C) {
        BUFFER_REG_BG0CNT = 0x1508;
    }
}

S_FX::~S_FX() {
}

S_FX::S_FX() {
    field_A = 0;
}
