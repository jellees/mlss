#include "global.h"
#include "common.h"
#include "heap.h"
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
