#pragma implementation "text0805A230.h"
#include "global.h"
#include "common.h"
#include "main.h"
#include "heap.h"
#include "decompress.h"
#include "process.h"
#include "text0805A230.h"

struc_8CDC2A8::struc_8CDC2A8(u8 priority, char* label, u16 arg3, u16 arg4, u16 arg5, void* arg6)
    : Process(priority, label) {
    u8 lock;
    u8 bg0Priority;
    u8 bg1Priority;

    field_768 = arg6;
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
