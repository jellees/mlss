#include "global.h"
#include "common.h"
#include "heap.h"
#include "main.h"
#include "text08019CA4.h"

void sub_0801A1D4(void*);

extern u8 sub_080003E8_start[];
extern u8 sub_080003E8_end[];
extern u8 sub_080003A4_start[];
extern u8 sub_080003A4_end[];

#define SIO_MULTI_CNT ((struct SioMultiCnt*)REG_ADDR_SIOCNT)

static inline u16 ArraySum(u16* p) {
    u32 a = 0;
    for (int i = 0; i < 10; i++) {
        a += p[i];
    }
    return a;
}

void sub_08019CA4(void) {
    REG_IME = 0;
    REG_IE &= ~0x40;
    REG_IF |= 0x40;
    REG_IME = 1;

    REG_IME = 0;
    REG_IE &= ~0x80;
    REG_IF |= 0x80;
    REG_IME = 1;

    REG_RCNT = 0;
    REG_SIOCNT = 0x2000;
    REG_SIOCNT |= 0x4003;

    gUnk_03000D0C = (struct Unk_03000D0C*)operator new(0x188, 0, "MSA", 0);
    CpuFill32(0, gUnk_03000D0C, 0x188);

    gUnk_03000D10 = (struct Unk_03000D10*)operator new(0x54, 0, "MSIO", 0);
    CpuFill32(0, gUnk_03000D10, 0x54);

    u32** tmp = (u32**)&gUnk_03000D0C->field_180;
    u32 func1 = ((u32)&sub_080003A4_end - (u32)&sub_080003A4_start);
    u32 func2 = ((u32)&sub_080003E8_end - (u32)&sub_080003E8_start);
    *tmp = (u32*)operator new[](((func1 + func2) / 4) * 4, 0, "MFNC", 0);
    gUnk_03000D0C->field_184 = (void (*)())((u32)gUnk_03000D0C->field_180 + ((func1 / 4) * 4));

    CpuCopy32(&sub_080003A4_start, gUnk_03000D0C->field_180, func1);
    CpuCopy32(&sub_080003E8_start, gUnk_03000D0C->field_184, func2);

    gUnk_03000D0C->field_14 = 0x17;
    gUnk_03000D0C->field_18 = 0x17;
    gUnk_03000D0C->field_1C = &gUnk_03000D0C->field_30;
    gUnk_03000D0C->field_20 = &gUnk_03000D0C->field_48;
    gUnk_03000D0C->field_24 = gUnk_03000D0C->field_60;
    gUnk_03000D0C->field_28 = gUnk_03000D0C->field_C0;
    gUnk_03000D0C->field_2C = gUnk_03000D0C->field_120;

    runtime_install_interrupt_callback(1, gUnk_03000D0C->field_184);
    REG_IME = 0;
    REG_IE |= 0x80;
    REG_IF |= 0x80;
    REG_IME = 1;
}

void sub_08019E58(void) {
    REG_IME = 0;
    REG_IE &= ~0x40;
    REG_IF |= 0x40;
    REG_IME = 1;

    REG_IME = 0;
    REG_IE &= ~0x80;
    REG_IF |= 0x80;
    REG_IME = 1;

    REG_IME = 0;
    REG_SIOCNT = 0x2003;
    REG_TM3CNT = 0xABFB;
    REG_IME = 1;

    heap_free(gUnk_03000D10);
    heap_free(gUnk_03000D0C->field_180);
    heap_free(gUnk_03000D0C);

    REG_IME = 0;
    gUnk_03000D0C = NULL;
    gUnk_03000D10 = NULL;
    gGameState.field_888_7 = 0;
    REG_IME = 1;
}

void sub_08019F24(void) {
    if (gUnk_03000D0C == NULL) {
        return;
    }

    struct SioMultiCnt sio = *SIO_MULTI_CNT;
    switch (gUnk_03000D0C->field_1) {
        case 0:
            if (gUnk_03000D0C->field_18 == 0x17) {
                if (!sio.sd || sio.enable) {
                    break;
                }
                if (!sio.si) {
                    REG_IME = 0;
                    REG_IE &= ~0x80;
                    REG_IF |= 0x80;
                    REG_IME = 1;
                    runtime_install_interrupt_callback(0, gUnk_03000D0C->field_184);
                    REG_TM3CNT = 0xABFB;
                    REG_IME = 0;
                    REG_IE |= 0x40;
                    REG_IF |= 0x40;
                    REG_IME = 1;
                    gUnk_03000D0C->field_0 = 8;
                }
            }
            gUnk_03000D0C->field_1 = 1;
            /* fallthrough  */
        case 1:
            if (gUnk_03000D0C->field_2 != 0) {
                if (gUnk_03000D0C->field_8 < 8) {
                    gUnk_03000D0C->field_8 += 1;
                } else {
                    gUnk_03000D0C->field_1 = 2;
                }
            }
            /* fallthrough  */
        case 2:
            sub_0801A1D4((u8*)gUnk_03000D10 + 0x12);
            break;
    }

    gUnk_03000D0C->field_B += 1;
    gUnk_03000D10->field_0_3 = gUnk_03000D0C->field_3;
    gUnk_03000D10->field_0_7 = (gUnk_03000D0C->field_0 == 8);
    gUnk_03000D10->field_1_0 = gUnk_03000D0C->field_2;
    gUnk_03000D10->field_1_4 = (gUnk_03000D0C->field_7 != 0);
    gUnk_03000D10->field_1_5 = (sio.id > 3);
    gUnk_03000D10->field_1_6 = gUnk_03000D0C->field_8 >> 3;

    if (!(gUnk_03000D10->field_1_0 & 1) || (gUnk_03000D10->field_0_7)) {
        gGameState.field_888_7 = 0;
    } else {
        gGameState.field_888_7 = 1;
    }

    if (gUnk_03000D10->field_0_2) {
        return;
    }

    if (gUnk_03000D10->field_1_0 & 1) {
        gUnk_03000D10->field_0_0 = SIO_MULTI_CNT->id;
        gUnk_03000D10->field_0_2 = 1;
    }
}

void sub_0801A15C(void) {
    gUnk_03000D0C->field_1C->field_0 = gUnk_03000D0C->field_B;
    gUnk_03000D0C->field_1C->field_1 = gUnk_03000D0C->field_2 ^ gUnk_03000D0C->field_3;
    gUnk_03000D0C->field_1C->field_2 = 0;
    CpuCopy32(&gUnk_03000D10->field_2, &gUnk_03000D0C->field_1C->field_4, 0x10);
    gUnk_03000D0C->field_1C->field_2 = ~ArraySum((u16*)gUnk_03000D0C->field_1C) - 12;
    gUnk_03000D0C->field_4 = 1;
}

u8 sub_0801A1D4(u8* arg0) {
    u8 temp_r0 = gUnk_03000D0C->field_180();
    gUnk_03000D0C->field_3 = 0;
    if (temp_r0 != 0) {
        for (int var_r5 = 0; var_r5 < 4; var_r5++) {
            u16* temp_r1 = (u16*)&gUnk_03000D0C->field_2C[var_r5];
            s16 var = ArraySum(temp_r1);
            if (var == -0xD) {
                CpuCopy32(temp_r1 + 2, arg0 + (var_r5 * 0x10), 0x10);
                gUnk_03000D0C->field_3 |= (1 << var_r5);
            }
            CpuFill32(0, temp_r1 + 2, 0x10);
        }
    }
    gUnk_03000D0C->field_2 |= gUnk_03000D0C->field_3;
    return gUnk_03000D0C->field_3;
}

void sub_0801A2A0(void) {
    struct Unk_03000D0C_30* tmp;

    if (gUnk_03000D0C != NULL) {
        if (gUnk_03000D0C->field_0 != 0) {
            if ((gUnk_03000D0C->field_1 != 0) && (gUnk_03000D0C->field_6 != 0)) {
                gUnk_03000D0C->field_18 = (u32)-2;
                tmp = gUnk_03000D0C->field_28;
                gUnk_03000D0C->field_28 = gUnk_03000D0C->field_24;
                gUnk_03000D0C->field_24 = tmp;
                if (gUnk_03000D0C->field_4 != 0) {
                    tmp = gUnk_03000D0C->field_20;
                    gUnk_03000D0C->field_20 = gUnk_03000D0C->field_1C;
                    gUnk_03000D0C->field_1C = tmp;
                    gUnk_03000D0C->field_4 = 0;
                    gUnk_03000D0C->field_14 = 0;
                }
                gUnk_03000D0C->field_7 = SIO_MULTI_CNT->error;
                SIO_MULTI_CNT->data = 0xFEFE;
                REG_SIOCNT |= SIO_ENABLE;
                REG_TM3CNT_H = 0xC0;
            }
        } else {
            if (gUnk_03000D0C->field_9 == 0) {
                REG_IME = 0;
                INTR_CHECK |= 0x80;
                REG_IME = 1;
            }
            gUnk_03000D0C->field_9 = 0;
        }
    }
}

void sub_0801A33C(void) {
    if (gUnk_03000D0C->field_0 != 0) {
        gUnk_03000D0C->field_6 = 1;
    }
}
