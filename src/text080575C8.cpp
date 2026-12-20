#include "global.h"
#include "common.h"
#include "main.h"
#include "decompress.h"
#include "heap.h"
#include "process.h"
#include "text080575C8.h"

S_MP::S_MP(u8 priority, char* label, u16 roomId, s16 scrollX, s16 scrollY, Process* panm)
    : Process(priority, label) {
    s16 i;
    u8 bg1Priority;
    u8 bg2Priority;
    u8 bg3Priority;
    u8 mode;

    this->panm = panm;
    field_1C = -5;
    this->roomId = roomId;
    this->scrollX = scrollX;
    this->scrollY = scrollY;

    mapw = new (1, "MAPW", 0) u8[0x3000];
    mpdw = new (1, "MPDW", 0) u8[0x3000];
    mpcl = new (1, "MPCL", 0) u8[0x2800];
    mids = new (1, "MIDS", 0) u8[0x1000];
    midt = new (1, "MIDT", 0) u8[0x400];
    cmpw = new (1, "CMPW", 0) u8[0x2000];

    CpuFastFill(0, mapw, 0x3000);
    CpuFastFill(0, mpdw, 0x3000);
    CpuFastFill(0, mpcl, 0x2800);
    CpuFastFill(0, mids, 0x1000);
    CpuFastFill(0, midt, 0x400);
    CpuFastFill(0, cmpw, 0x2000);

    sub_8059EC8(this->roomId & 0x7FFF);

    offsetX[2] = 0;
    offsetY[2] = 0;
    layerFlags[2] = 0;

    if (stru_3000DD0.layerOffsets & 0x80) {
        offsetX[1] = -((stru_3000DD0.layerOffsets & 0x70) >> 4) * 480;
    } else {
        offsetX[1] = ((stru_3000DD0.layerOffsets & 0x70) >> 4) * 480;
    }

    if (stru_3000DD0.layerOffsets & 0x8) {
        offsetY[1] = -(stru_3000DD0.layerOffsets & 7) * 320;
    } else {
        offsetY[1] = (stru_3000DD0.layerOffsets & 7) * 320;
    }

    layerFlags[1] = 0;
    if ((stru_3000DD0.layerScroll & 0x3000) == 0x1000) {
        layerFlags[1] = 0x80;
        layerFlags[1] |= stru_3000DD0.layerScroll & 7;
    }
    if (stru_3000DD0.layerScroll & 0x400) {
        layerFlags[1] |= 0x40;
    }

    if (stru_3000DD0.layerOffsets & 0x8000) {
        offsetX[0] = -((stru_3000DD0.layerOffsets & 0x7000) >> 12) * 480;
    } else {
        offsetX[0] = ((stru_3000DD0.layerOffsets & 0x7000) >> 12) * 480;
    }

    if (stru_3000DD0.layerOffsets & 0x800) {
        offsetY[0] = -((stru_3000DD0.layerOffsets & 0x700) >> 8) * 320;
    } else {
        offsetY[0] = ((stru_3000DD0.layerOffsets & 0x700) >> 8) * 320;
    }

    layerFlags[0] = 0;
    if ((stru_3000DD0.layerScroll & 0xC000) == 0x4000) {
        layerFlags[0] = 0x80;
        layerFlags[0] |= (stru_3000DD0.layerScroll & 0x38) >> 3;
    }
    if (stru_3000DD0.layerScroll & 0x800) {
        layerFlags[0] |= 0x40;
    }

    rateY[2] = 4;
    rateX[2] = 4;

    switch (stru_3000DD0.layerScroll & 0x300) {
        case 0:
            rateX[0] = 4;
            rateY[0] = 4;
            field_90[0] = 4;
            break;
        case 0x100:
            rateX[0] = 1;
            rateY[0] = 1;
            field_90[0] = 1;
            break;
        case 0x200:
            rateX[0] = 2;
            rateY[0] = 2;
            field_90[0] = 2;
            break;
        case 0x300:
            rateX[0] = 8;
            rateY[0] = 8;
            field_90[0] = 8;
            break;
    }

    if ((stru_3000DD0.layerScroll & 0x38) == 0x8) {
        rateY[0] = 4;
    } else if ((stru_3000DD0.layerScroll & 0x38) == 0x10) {
        rateX[0] = 4;
    }

    switch (stru_3000DD0.layerScroll & 0xC0) {
        case 0:
            rateX[1] = 4;
            rateY[1] = 4;
            field_90[1] = 4;
            break;
        case 0x40:
            rateX[1] = 1;
            rateY[1] = 1;
            field_90[1] = 1;
            break;
        case 0x80:
            rateX[1] = 2;
            rateY[1] = 2;
            field_90[1] = 2;
            break;
        case 0xC0:
            rateX[1] = 8;
            rateY[1] = 8;
            field_90[1] = 8;
            break;
    }

    if ((stru_3000DD0.layerScroll & 7) == 1) {
        rateY[1] = 4;
    } else if ((stru_3000DD0.layerScroll & 7) == 2) {
        rateX[1] = 4;
    }

    for (i = 2; i >= 0; i--) {
        if (i != 2 && !(layerFlags[i] & 0x80)) {
            layerX[i] = offsetX[i] + ((field_5A[2] * rateX[i]) >> 2);
            layerY[i] = offsetY[i] + ((field_60[2] * rateY[i]) >> 2);

            if (layerX[i] < 0) {
                layerX[i] = 0;
            } else if (layerX[i] > width[i] - 240) {
                layerX[i] = width[i] - 240;
            }

            if (layerY[i] < 0) {
                layerY[i] = 0;
            } else if (layerY[i] > height[i] - 160) {
                layerY[i] = height[i] - 160;
            }

            field_5A[i] = layerX[i];
            field_60[i] = layerY[i];
        } else {
            layerX[i] = this->scrollX;
            layerY[i] = this->scrollY;
            field_5A[i] = this->scrollX;
            field_60[i] = this->scrollY;
        }
        field_66[i] = 0;
        field_6C[i] = 0;
    }

    mode = stru_3000DD0.flags & ROOM_FLAG_LAYER_ORDER_MASK;
    bg1Priority = 0;
    bg2Priority = 0;
    bg3Priority = 0;
    switch (mode) {
        case ROOM_FLAG_LAYERS_BG1_BG2_BG3:
            bg1Priority = 1;
            bg2Priority = 2;
            bg3Priority = 3;
            break;
        case ROOM_FLAG_LAYERS_BG1_BG3_BG2:
            bg1Priority = 1;
            bg2Priority = 3;
            bg3Priority = 2;
            break;
        case ROOM_FLAG_LAYERS_BG3_BG1_BG2:
            bg1Priority = 2;
            bg2Priority = 3;
            bg3Priority = 1;
            break;
    }

    BUFFER_REG_BG1CNT = (BGCNT_TXT512x256 | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0)) | bg1Priority;
    BUFFER_REG_BG2CNT = (BGCNT_TXT512x256 | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(2)) | bg2Priority;
    BUFFER_REG_BG3CNT = (BGCNT_TXT512x256 | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(4)) | bg3Priority;
    field_578 = 0;
}

S_MP::~S_MP() {
    if (field_584) {
        sub_805C6B8();
    }
    sub_80184F4((void*)VRAM);
    delete[] cmpw;
    delete[] midt;
    delete[] mids;
    delete[] mpcl;
    delete[] mpdw;
    delete[] mapw;
}

void S_MP::sub_8057BE4() {
    u8 bg1Priority;
    u8 bg2Priority;
    u8 bg3Priority;
    u8 mode;

    field_1C = -5;
    field_578 = 1;
    cmpw = new (1, "CMPW", 0) u8[0x2000];
    CpuFastFill(0, cmpw, 0x2000);

    mode = stru_3000DD0.flags & ROOM_FLAG_LAYER_ORDER_MASK;
    bg1Priority = 0;
    bg2Priority = 0;
    bg3Priority = 0;
    switch (mode) {
        case ROOM_FLAG_LAYERS_BG1_BG2_BG3:
            bg1Priority = 1;
            bg2Priority = 2;
            bg3Priority = 3;
            break;
        case ROOM_FLAG_LAYERS_BG1_BG3_BG2:
            bg1Priority = 1;
            bg2Priority = 3;
            bg3Priority = 2;
            break;
        case ROOM_FLAG_LAYERS_BG3_BG1_BG2:
            bg1Priority = 2;
            bg2Priority = 3;
            bg3Priority = 1;
            break;
    }

    BUFFER_REG_BG1CNT = (BGCNT_TXT512x256 | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0)) | bg1Priority;
    BUFFER_REG_BG2CNT = (BGCNT_TXT512x256 | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(2)) | bg2Priority;
    BUFFER_REG_BG3CNT = (BGCNT_TXT512x256 | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(4)) | bg3Priority;
}

// Sets the scroll position of layer 2, clamped to its size. Returns the edges it was clamped to
// (1: top, 2: bottom, 4: left, 8: right).
u8 S_MP::sub_8057C9C(s16 x, s16 y) {
    u8 edges = 0;
    int layer = 2;

    if (x <= 0) {
        x = 0;
        edges = 4;
    } else if (x >= width[layer] - 240) {
        x = width[layer] - 240;
        edges = 8;
    }

    if (y <= 0) {
        y = 0;
        edges |= 1;
    } else if (y >= height[layer] - 160) {
        y = height[layer] - 160;
        edges |= 2;
    }

    field_66[layer] = x - layerX[layer];
    field_6C[layer] = y - layerY[layer];
    return edges;
}

void S_MP::update() {
    u8* archive = (u8*)dword_86527F4;
    u32* offsets = dword_86527F4;
    u8 index = stru_3000DD0.imageIndex;

    field_599 = 0;

    switch (field_1C) {
        case -5: {
            //! Possible fake match: a plain `field_579 = 1` is a read-modify-write whose 0 mask CSE
            //! keeps for the job status across the call, and without the status local the zero is
            //! loaded after the job address.
            u8* flag = &field_579;
            *flag = 1;
            sub_8059F80();
            DecompressJobStatus status = DECOMPRESS_JOB_DONE;
            stru_3000DC0.status = status;
            if (byte_83AAA6C[index * 4] != 0xFF) {
                stru_3000DC0.src = archive + offsets[byte_83AAA6C[index * 4]];
                stru_3000DC0.dest = cmpw;
                stru_3000DC0.onFinished = NULL;
                queueDecompressJob(&stru_3000DC0);
            }
            field_1C++;
            break;
        }

        case -4:
            if (stru_3000DC0.status != DECOMPRESS_JOB_DONE) {
                break;
            }
            CpuFastSet(cmpw, (void*)(VRAM + 0x4000), 0x800);
            stru_3000DC0.status = DECOMPRESS_JOB_DONE;
            if (byte_83AAA6C[index * 4 + 1] != 0xFF) {
                stru_3000DC0.src = archive + offsets[byte_83AAA6C[index * 4 + 1]];
                stru_3000DC0.dest = cmpw;
                stru_3000DC0.onFinished = NULL;
                queueDecompressJob(&stru_3000DC0);
            }
            field_1C++;
            break;

        case -3:
            if (stru_3000DC0.status != DECOMPRESS_JOB_DONE) {
                break;
            }
            CpuFastSet(cmpw, (void*)(VRAM + 0x6000), 0x800);
            stru_3000DC0.status = DECOMPRESS_JOB_DONE;
            if (byte_83AAA6C[index * 4 + 2] != 0xFF) {
                stru_3000DC0.src = archive + offsets[byte_83AAA6C[index * 4 + 2]];
                stru_3000DC0.dest = cmpw;
                stru_3000DC0.onFinished = NULL;
                queueDecompressJob(&stru_3000DC0);
                field_1C++;
            } else {
                field_1C = -1;
            }
            break;

        case -2:
            if (stru_3000DC0.status != DECOMPRESS_JOB_DONE) {
                break;
            }
            CpuFastSet(cmpw, (void*)(VRAM + 0x8000), 0x800);
            field_1C++;
            break;

        case -1:
            if (field_578 == 0) {
                sub_8059FE4();
            }
            sub_805B31C();
            sub_805B7F0();
            load_col_set_to_dest();
            sub_805A00C();
            sub_805B9D4();
            sub_805B590();
            field_584 = 0;
            field_1C++;
            break;

        default:
            sub_8057FCC();
            sub_8058148();
            sub_805B154();
            sub_805B8BC();
            sub_8059F24();
            if (field_584) {
                sub_805C14C();
            }
            break;
    }

    if (field_579) {
        sub_8018218(mapw, (void*)VRAM, 0x3000, 0x20, 0);
        field_579 = 0;
    }
}

void S_MP::sub_8057F60(u8 layer, s16 x, s16 y) {
    switch (layer) {
        case 0:
            if ((stru_3000DD0.layerScroll & 0xC000) == 0x8000) {
                offsetX[0] += x;
                offsetY[0] += y;
            }
            break;
        case 1:
            if ((stru_3000DD0.layerScroll & 0x3000) == 0x2000) {
                offsetX[1] += x;
                offsetY[1] += y;
            }
            break;
    }
}

void S_MP::sub_8057FCC() {
    s16 i;

    for (i = 2; i >= 0; i--) {
        if (word_83AAE08[roomId][2 - i] != 0xFFFF) {
            if (i != 2) {
                if (!(layerFlags[i] & 0x80)) {
                    s16 x = offsetX[i] + (field_5A[2] * rateX[i] >> 2);
                    field_66[i] = x - field_5A[i];
                    s16 y = offsetY[i] + (field_60[2] * rateY[i] >> 2);
                    field_6C[i] = y - field_60[i];
                } else {
                    field_66[i] = field_66[2];
                    field_6C[i] = field_6C[2];
                }
            }
            if (field_66[i] != 0 || field_6C[i] != 0) {
                sub_8058944(i, field_66[i], field_6C[i]);
            }
        } else {
            layerX[i] = layerX[2];
            layerY[i] = layerY[2];
            field_5A[i] = layerX[i];
            field_60[i] = layerY[i];
        }
    }

    field_66[2] = 0;
    field_66[1] = 0;
    field_66[0] = 0;
    field_6C[2] = 0;
    field_6C[1] = 0;
    field_6C[0] = 0;
}

void S_MP::sub_8058148() {
    u16 i;

    for (i = 0; i < 2; i++) {
        if (word_83AAE08[roomId][2 - i] != 0xFFFF) {
            if (layerFlags[i] & 0x80) {
                field_8D[i] += field_90[i];
                field_66[i] = word_83A75DC[layerFlags[i] & 0xF] * (field_8D[i] >> 2);
                field_6C[i] = word_83A75EC[layerFlags[i] & 0xF] * (field_8D[i] >> 2);
                if (field_66[i] != 0 || field_6C[i] != 0) {
                    sub_8058944(i, field_66[i], field_6C[i]);
                    field_8D[i] = 0;
                }
            }
            field_66[i] = 0;
            field_6C[i] = 0;
        } else {
            layerX[i] = layerX[2];
            layerY[i] = layerY[2];
            field_5A[i] = layerX[i];
            field_60[i] = layerY[i];
        }
    }
}

void S_MP::sub_8058278() {
    u16 i;

    for (i = 0; i < 2; i++) {
        layerX[i] = offsetX[i] + (layerX[2] * rateX[i] >> 2);
        layerY[i] = offsetY[i] + (layerY[2] * rateY[i] >> 2);
    }
}

void S_MP::sub_80582DC() {
    u16 i;
    u8* archive = (u8*)dword_8754D74;

    for (i = 0; i < 3; i++) {
        if (word_83AAE08[roomId][2 - i] != 0xFFFF) {
            u8* data = archive + dword_8754D74[word_83AAE08[roomId][2 - i]];
            int size = data[0] * 15;
            u8 tileWidth;
            u8 tileHeight;
            u16 index;
            u16 out;
            u16 y;
            u16 x;
            u16 k;

            if ((size & 3) == 0) {
                field_2A[i] = tileWidth = (size >> 2) << 2;
            } else {
                field_2A[i] = tileWidth = ((size >> 2) + 1) << 2;
            }
            field_30[i] = tileHeight = data[1] * 10;
            field_26 = field_42[i] = data[0] * 15;
            field_28 = field_48[i] = data[1] * 10;
            width[i] = data[0] * 15 * 16;
            height[i] = data[1] * 10 * 16;

            index = 2;
            out = 0;
            for (y = 0; y < tileHeight; y++) {
                for (x = 0; x < tileWidth; x += 4) {
                    u8 bits = data[index++];
                    for (k = 0; k < 4; k++) {
                        u16 tile = ((bits & 0xC0) << 2) | data[index++];
                        ((u16*)mpdw)[i * 0x800 + out] = tile;
                        bits <<= 2;
                        out++;
                    }
                }
            }
        }
    }

    for (i = 0; i < 2; i++) {
        if (word_83AAE08[roomId][2 - i] == 0xFFFF) {
            field_2A[i] = field_2A[2];
            field_30[i] = field_30[2];
            width[i] = width[2];
            height[i] = height[2];
            field_42[i] = field_42[2];
            field_48[i] = field_48[2];
        }
    }
}

void S_MP::sub_80584F8() {
    u16 i;

    field_579 = 1;
    for (i = 0; i < 3; i++) {
        if (word_83AAE08[roomId][2 - i] != 0xFFFF) {
            u16 stride;
            u16 columns;
            u16 rows;
            s16 startX;
            s16 startY;
            s16 x;
            s16 y;

            if (layerFlags[i] & 0x40) {
                stride = field_2A[i];
                startX = (layerX[i] >> 4) - 1;
                startY = (layerY[i] >> 4) - 1;
                columns = 18;
                rows = 13;
                for (y = 0; y < rows; y++) {
                    for (x = 0; x < columns; x++) {
                        s16 tileX = x + startX;
                        s16 tileY = y + startY;

                        while (tileX < 0) {
                            tileX += field_42[i];
                        }
                        while (tileY < 0) {
                            tileY += field_48[i];
                        }
                        tileX = tileX % field_42[i];
                        tileY = tileY % field_48[i];
                        sub_8058898(i, startX + x, startY + y,
                                    ((u16*)mpdw)[i * 0x800 + tileY * stride + tileX]);
                    }
                }
            } else {
                s16 tile;

                stride = field_2A[i];
                startX = (tile = layerX[i] >> 4) - 1;
                startY = (layerY[i] >> 4) - 1;
                columns = 18;
                rows = 13;
                if (tile == 0) {
                    columns = 17;
                    startX++;
                }
                if (tile + 15 > field_42[i]) {
                    columns--;
                }
                tile = layerY[i] >> 4;
                if (tile == 0) {
                    rows = 12;
                    startY++;
                }
                //! \bug decrements columns instead of rows
                if (tile + 10 > field_48[i]) {
                    columns--;
                }
                for (y = 0; y < rows; y++) {
                    for (x = 0; x < columns; x++) {
                        sub_8058898(i, x + startX, y + startY,
                                    ((u16*)mpdw)[i * 0x800 + (y + startY) * stride + x + startX]);
                    }
                }
            }
        }
    }
}

void S_MP::sub_80587BC(int arg1) {
    u8* archive = (u8*)dword_86FFC20;
    u32* offsets = dword_86FFC20;
    u8 tileset = stru_3000DD0.tilesetIndex;
    u16* src = (u16*)(archive + offsets[stru_83AAC4C[tileset].field_0]);
    u16 i;
    u8 tileMods;

    for (i = 0; i < 0x800; i++) {
        ((u16*)mpcl)[i] = src[i];
    }

    src = (u16*)(archive + offsets[stru_83AAC4C[tileset].field_2]);
    for (i = 0; i < 0x800; i++) {
        ((u16*)mpcl)[0x800 + i] = src[i];
    }

    tileMods = stru_3000DD0.tileModsIndex;
    if (tileMods != 0) {
        src = (u16*)((u8*)dword_89744D0 + dword_89744D0[stru_83B7108[tileMods].field_4]);
        for (i = 0; i < 0x400; i++) {
            ((u16*)mpcl)[0x1000 + i] = src[i];
        }
    }
}

void S_MP::sub_8058898(u16 layer, s16 x, s16 y, u16 tile) {
    u16* cells = (u16*)mpcl;
    u16 top;
    u16 bottom;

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
    ((u16*)mapw)[top] = cells[tile * 4];
    ((u16*)mapw)[top + 1] = cells[tile * 4 + 1];
    ((u16*)mapw)[bottom] = cells[tile * 4 + 2];
    ((u16*)mapw)[bottom + 1] = cells[tile * 4 + 3];
}

// https://decomp.me/scratch/ouLqS
#ifndef NONMATCHING
asm_unified(".include \"asm/nonmatching/sub_8058944__4S_MPUsss.s\"");
#else
void S_MP::sub_8058944(u16 layer, s16 x, s16 y) {
    s16 oldTileX;
    s16 oldTileY;
    s16 oldScreenX;
    s16 oldScreenY;
    s16 newTileX;
    s16 newTileY;
    s16 newScreenX;
    s16 newScreenY;
    s16 i;
    u8 wrap = layerFlags[layer] & 0x40;

    if (wrap == 0) {
        oldTileX = layerX[layer] >> 4;
        oldTileY = layerY[layer] >> 4;
        layerX[layer] += x;
        layerY[layer] += y;

        if (layerX[layer] < 0) {
            layerX[layer] = 0;
        } else if (layerX[layer] > width[layer] - 240) {
            layerX[layer] = width[layer] - 240;
        }
        if (layerY[layer] < 0) {
            layerY[layer] = 0;
        } else if (layerY[layer] > height[layer] - 160) {
            layerY[layer] = height[layer] - 160;
        }

        newTileX = layerX[layer] >> 4;
        newTileY = layerY[layer] >> 4;

        if (newTileX > oldTileX) {
            for (i = oldTileX + 1; i <= newTileX; i++) {
                if (i < field_42[layer] - 16) {
                    sub_805905C(layer, i + 16, newTileY - 1);
                }
            }
        } else if (newTileX < oldTileX) {
            for (i = oldTileX - 1; i >= newTileX; i--) {
                if (i > 0) {
                    sub_805905C(layer, i - 1, newTileY - 1);
                }
            }
        }

        if (newTileY > oldTileY) {
            for (i = oldTileY + 1; i <= newTileY; i++) {
                if (i < field_48[layer] - 11) {
                    sub_8058ED0(layer, newTileX - 1, i + 11);
                }
            }
        } else if (newTileY < oldTileY) {
            for (i = oldTileY - 1; i >= newTileY; i--) {
                if (i > 0) {
                    sub_8058ED0(layer, newTileX - 1, i - 1);
                }
            }
        }

        field_5A[layer] = layerX[layer];
        field_60[layer] = layerY[layer];
    } else {
        oldScreenX = field_5A[layer] >> 4;
        oldScreenY = field_60[layer] >> 4;
        field_5A[layer] += x;
        field_60[layer] += y;
        newScreenX = field_5A[layer] >> 4;
        newScreenY = field_60[layer] >> 4;

        oldTileX = layerX[layer] >> 4;
        oldTileY = layerY[layer] >> 4;
        layerX[layer] += x;
        layerY[layer] += y;

        if (layerX[layer] < 0) {
            layerX[layer] += width[layer];
        } else if (layerX[layer] >= width[layer]) {
            layerX[layer] -= width[layer];
        }
        if (layerY[layer] < 0) {
            layerY[layer] += height[layer];
        } else if (layerY[layer] >= height[layer]) {
            layerY[layer] -= height[layer];
        }

        newTileX = layerX[layer] >> 4;
        newTileY = layerY[layer] >> 4;

        if (x > 0 && newScreenX != oldScreenX) {
            for (i = 0; i < x / 16 + 1; i++) {
                sub_80592C8(layer, (16 + oldTileX + i) % field_42[layer], newTileY - 1,
                            16 + oldScreenX + i, newScreenY - 1);
            }
        } else if (x < 0 && newScreenX != oldScreenX) {
            u16 count = -x;

            for (i = 0; i < (s16)count / 16 + 1; i++) {
                sub_80592C8(layer, (oldTileX - 1 - i) % field_42[layer], newTileY - 1,
                            oldScreenX - 1 - i, newScreenY - 1);
            }
        }

        if (y > 0 && newScreenY != oldScreenY) {
            for (i = 0; i < y / 16 + 1; i++) {
                sub_8059190(layer, newTileX - 1, (i + 11 + oldTileY) % field_48[layer], newScreenX - 1,
                            oldScreenY + i + 11);
            }
        } else if (y < 0 && newScreenY != oldScreenY) {
            u16 count = -y;

            for (i = 0; i < (s16)count / 16 + 1; i++) {
                sub_8059190(layer, newTileX - 1, (oldTileY - 1 - i) % field_48[layer], newScreenX - 1,
                            oldScreenY - i - 1);
            }
        }
    }
}
#endif

// https://decomp.me/scratch/esGEK
#ifndef NONMATCHING
asm_unified(".include \"asm/nonmatching/sub_8058ED0__4S_MPUsss.s\"");
#else
void S_MP::sub_8058ED0(u16 layer, s16 x, s16 y) {
    u16* cells = (u16*)mpcl;
    u16 top;
    u16 bottom;
    u16 top2;
    u16 bottom2;
    u16 stride;
    s16 start;
    u16 base;
    u16 i;
    int row;

    field_579 = 1;
    start = x;
    row = y & 15;
    top = layer * 0x800 + row * 2 * 32;
    bottom = layer * 0x800 + (row * 2 + 1) * 32;
    top2 = layer * 0x800 + row * 2 * 32 + 0x400;
    bottom2 = layer * 0x800 + (row * 2 + 1) * 32 + 0x400;

    if (word_83AAE08[roomId][2 - layer] == 0xFFFF) {
        return;
    }

    stride = field_2A[layer];
    if (x < 0) {
        start = 0;
    }
    base = layer * 0x800 + y * stride + start;
    for (i = 0; i < 18; i++) {
        u16 column = start + i;

        if (column & 0x10) {
            column &= 15;
            column *= 2;
            ((u16*)mapw)[top2 + column] = cells[((u16*)mpdw)[base + i] * 4];
            ((u16*)mapw)[top2 + column + 1] = cells[((u16*)mpdw)[base + i] * 4 + 1];
            ((u16*)mapw)[bottom2 + column] = cells[((u16*)mpdw)[base + i] * 4 + 2];
            ((u16*)mapw)[bottom2 + column + 1] = cells[((u16*)mpdw)[base + i] * 4 + 3];
        } else {
            column &= 15;
            column *= 2;
            ((u16*)mapw)[top + column] = cells[((u16*)mpdw)[base + i] * 4];
            ((u16*)mapw)[top + column + 1] = cells[((u16*)mpdw)[base + i] * 4 + 1];
            ((u16*)mapw)[bottom + column] = cells[((u16*)mpdw)[base + i] * 4 + 2];
            ((u16*)mapw)[bottom + column + 1] = cells[((u16*)mpdw)[base + i] * 4 + 3];
        }
    }
}
#endif

// https://decomp.me/scratch/hfZdo
#ifndef NONMATCHING
asm_unified(".include \"asm/nonmatching/sub_805905C__4S_MPUsss.s\"");
#else
static inline u16 sub_80590EE(u16 value) {
    return value;
}

void S_MP::sub_805905C(u16 layer, s16 x, s16 y) {
    u16* cells = (u16*)mpcl;
    u16 left;
    u16 right;
    u16 stride;
    s16 start;
    u16 index;
    u16 i;
    u16 column;

    field_579 = 1;
    column = x & 15;
    start = y;
    left = layer * 0x800 + column * 2;
    right = layer * 0x800 + column * 2 + 0x400;

    if (word_83AAE08[roomId][2 - layer] != 0xFFFF) {
        if (y < 0) {
            start = 0;
        }
        stride = field_2A[layer];
        index = layer * 0x800 + start * stride + x;
        for (i = 0; i < 13; i++) {
            u16 tileY = i + start;
            int row = (sub_80590EE(tileY) & 15) * 64;

            if (x & 0x10) {
                ((u16*)mapw)[right + row] = cells[((u16*)mpdw)[index] * 4];
                ((u16*)mapw)[right + row + 1] = cells[((u16*)mpdw)[index] * 4 + 1];
                ((u16*)mapw)[right + row + 32] = cells[((u16*)mpdw)[index] * 4 + 2];
                ((u16*)mapw)[right + row + 33] = cells[((u16*)mpdw)[index] * 4 + 3];
            } else {
                ((u16*)mapw)[left + row] = cells[((u16*)mpdw)[index] * 4];
                ((u16*)mapw)[left + row + 1] = cells[((u16*)mpdw)[index] * 4 + 1];
                ((u16*)mapw)[left + row + 32] = cells[((u16*)mpdw)[index] * 4 + 2];
                ((u16*)mapw)[left + row + 33] = cells[((u16*)mpdw)[index] * 4 + 3];
            }
            index += stride;
        }
    }
}
#endif
