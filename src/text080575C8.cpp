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

// https://decomp.me/scratch/TODO
// Only differs in case -5: agbcp expands `field_579 = 1` as (x & 0) | 1 and CSE reuses that 0 for
// the job's status/field_C, so it lives across the sub_8059F80 call in r5. The original
// rematerializes it (movs r3, #0) after the call.
#ifndef NONMATCHING
asm_unified(".include \"asm/nonmatching/update__4S_MP.s\"");
#else
void S_MP::update() {
    u8* archive = (u8*)dword_86527F4;
    u32* offsets = dword_86527F4;
    u8 index = stru_3000DD0.imageIndex;

    field_599 = 0;

    switch (field_1C) {
        case -5:
            field_579 = 1;
            sub_8059F80();
            stru_3000DC0.status = DECOMPRESS_JOB_DONE;
            if (byte_83AAA6C[index * 4] != 0xFF) {
                stru_3000DC0.src = archive + offsets[byte_83AAA6C[index * 4]];
                stru_3000DC0.dest = cmpw;
                stru_3000DC0.onFinished = NULL;
                queueDecompressJob(&stru_3000DC0);
            }
            field_1C++;
            break;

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
#endif
