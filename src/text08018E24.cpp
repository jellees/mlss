#include "global.h"
#include "common.h"
#include "main.h"
#include "text08018E24.h"

void sub_8018E24(void) {
    gGameState.field_890 = 0xFF00;
    gGameState.field_89C[0] = 0xFF00;
    gGameState.field_89C[1] = 0xFF00;

    gGameState.field_8A4[0] = 0x4B00;
    gGameState.field_8A4[1] = 0x4B00;

    sub_819A43C();
    sub_819AFA8(0x02000480);
    gGameState.field_88C_1 = 3;
    sub_8018E88(0, 100);
}

void sub_8018E88(s32 arg0, s32 vCount) {
    if ((arg0 != gGameState.field_88C_1)
        || ((arg0 == 1) && (gGameState.field_88C_1 == 1) && (vCount != gGameState.vCount))) {
        DmaStop(1);
        DmaStop(2);

        if (gGameState.field_88C_1 == 1) {
            REG_IME = 0;
            BUFFER_REG_DISPSTAT &= ~DISPSTAT_VCOUNT_INTR;
            REG_IE &= ~INTR_FLAG_VCOUNT;
            REG_IF |= INTR_FLAG_VCOUNT;
            REG_IME = 1;
        }
        gGameState.field_88C_1 = arg0;

        if (arg0 == 1) {
            runtime_install_interrupt_callback(INTERRUPT_VCOUNT, sub_80196BC);
            REG_IME = 0;
            BUFFER_REG_DISPSTAT &= 0xFF;
            BUFFER_REG_DISPSTAT |= (vCount << 8) | DISPSTAT_VCOUNT_INTR;
            REG_IE |= INTR_FLAG_VCOUNT;
            REG_IF |= INTR_FLAG_VCOUNT;
            REG_IME = 1;
            gGameState.vCount = vCount;
        }
    }

    gGameState.field_88C_0 = 1;
}

static inline s32 sub_8018FC4_inline(s16 var_r6, s32 var_r3_2, s32 var_r2_3, u16* var_r5, u8* var_4) {
    if (++(*var_4) == var_r2_3) {
        *var_r5 = var_r3_2;
        return 0;
    } else {
        s32 var_r1 = *var_r5;
        var_r1 += var_r6;
        if (var_r6 > 0) {
            if (var_r1 > var_r3_2) {
                var_r1 = var_r3_2;
            }
        } else if (var_r6 < 0) {
            if (var_r1 < var_r3_2) {
                var_r1 = var_r3_2;
            }
        }
        *var_r5 = var_r1;
        return 1;
    }
}

void sub_8018FC4(void) {
    if (gGameState.field_88D_2) {
        gGameState.field_88D_2 =
            sub_8018FC4_inline(gGameState.field_896, gGameState.field_894, gGameState.field_892,
                               &gGameState.field_890, &gGameState.field_893);
        sub_819B9B4(0, gGameState.field_890 >> 8);
    }

    if (gGameState.field_88D_3) {
        gGameState.field_88D_3 = sub_8018FC4_inline(gGameState.field_8B0[0], gGameState.field_8AC[0],
                                                    gGameState.field_8A8[0], &gGameState.field_89C[0],
                                                    &gGameState.field_8AA[0]);
        sub_819B9B4(1, gGameState.field_89C[0] >> 8);
        gGameState.field_8A0[0] = gGameState.field_89C[0];
        if (!gGameState.field_88D_3 && (gGameState.field_89C[0] == 0)) {
            sub_8019628(0);
        }
    }

    if (gGameState.field_88D_4) {
        gGameState.field_88D_4 = sub_8018FC4_inline(gGameState.field_8B0[1], gGameState.field_8AC[1],
                                                    gGameState.field_8A8[1], &gGameState.field_89C[1],
                                                    &gGameState.field_8AA[1]);
        sub_819B9B4(2, gGameState.field_89C[1] >> 8);
        gGameState.field_8A0[1] = gGameState.field_89C[1];
        if (!gGameState.field_88D_4 && (gGameState.field_89C[1] == 0)) {
            sub_8019628(1);
        }
    }

    if (gGameState.field_88D_5) {
        gGameState.field_88D_5 = sub_8018FC4_inline(gGameState.field_8BC[0], gGameState.field_8B8[0],
                                                    gGameState.field_8B4[0], &gGameState.field_8A4[0],
                                                    &gGameState.field_8B6[0]);
        sub_819BA10(1, gGameState.field_8A4[0] >> 8);
    }

    if (gGameState.field_88D_6) {
        gGameState.field_88D_6 = sub_8018FC4_inline(gGameState.field_8BC[1], gGameState.field_8B8[1],
                                                    gGameState.field_8B4[1], &gGameState.field_8A4[1],
                                                    &gGameState.field_8B6[1]);
        sub_819BA10(2, gGameState.field_8A4[1] >> 8);
    }
}

void sub_8019308(s32 arg0, s32 arg1, s32 arg2) {
    if (arg1 == 0) {
        sub_8019628(arg0);
    } else {
        if ((sub_80195F8(arg0) == 0) || (gGameState.field_898[arg0] != arg1)) {
            sub_819B970(arg0 + 1, arg1);
            if (arg2 == -1) {
                if (gGameState.field_8A0[arg0] == 0) {
                    sub_80193B4(arg0, 0xFF, 0);
                } else {
                    gGameState.field_89C[arg0] = gGameState.field_8A0[arg0];
                }
            } else {
                sub_80193B4(arg0, arg2, 0);
            }
            gGameState.field_8A4[arg0] = 0x4B00;
        }
    }
    gGameState.field_898[arg0] = arg1;
}

void sub_80193B4(s32 arg0, u8 arg1, u8 arg2) {
    s32 temp_r0;

    if (arg2 == 0) {
        gGameState.field_89C[arg0] = gGameState.field_8A0[arg0] = arg1 << 8;
        sub_819B9B4(arg0 + 1, arg1);
        return;
    }

    temp_r0 = arg1 << 8;
    gGameState.field_8AC[arg0] = temp_r0;
    gGameState.field_8A8[arg0] = arg2;
    gGameState.field_8AA[arg0] = 0;
    gGameState.field_8B0[arg0] = (temp_r0 - gGameState.field_89C[arg0]) / arg2;
    if (arg0 == 0) {
        gGameState.field_88D_3 = 1;
    } else {
        gGameState.field_88D_4 = 1;
    }
}

void sub_8019460(s32 arg0, u8 arg1, u8 arg2) {
    s32 temp_r0;

    if (arg2 == 0) {
        gGameState.field_8A4[arg0] = arg1 << 8;
        sub_819BA10(arg0 + 1, arg1);
        return;
    }

    temp_r0 = arg1 << 8;
    gGameState.field_8B8[arg0] = temp_r0;
    gGameState.field_8B4[arg0] = arg2;
    gGameState.field_8B6[arg0] = 0;
    gGameState.field_8BC[arg0] = (temp_r0 - (gGameState.field_8A4[arg0] << 8)) / arg2;
    if (arg0 == 0) {
        gGameState.field_88D_5 = 1;
    } else {
        gGameState.field_88D_6 = 1;
    }
}

void sub_8019508(u8 arg0, u8 arg1) {
    s32 temp_r0;

    if (arg1 == 0) {
        gGameState.field_890 = arg0 << 8;
        sub_819B9B4(0, arg0);
        return;
    }

    temp_r0 = arg0 << 8;
    gGameState.field_894 = temp_r0;
    gGameState.field_892 = arg1;
    gGameState.field_893 = 0;
    gGameState.field_88D_2 = 1;
    gGameState.field_896 = (temp_r0 - (gGameState.field_890 << 8)) / arg1;
}

bool sub_8019588(int arg0) {
    return sub_819BABC(arg0) != 0;
}

void stop_all_sfx_801959C(void) {
    sub_819BA00();
}

void stop_sfx_80195A8(s32 arg0) {
    sub_819B9E8(arg0);
}

void play_sfx_80195B4(s32 arg0, s32 arg1) {
    sub_819B9D0(arg0);
    if ((arg1 != -1) || (gGameState.field_890 == 0)) {
        if (gGameState.field_890 == 0) {
            arg1 = 0xFF;
        }
        sub_8019508(arg1, 0);
    }
}

u8 sub_80195F8(int arg0) {
    u32 var = sub_819BA2C() >> (arg0 + 1);
    return var % 2;
}

int sub_8019610(int arg0) {
    return gGameState.field_898[arg0];
}

void sub_8019628(s32 arg0) {
    sub_819B984(arg0 + 1);
    gGameState.field_89C[arg0] = 0;
}

void sub_8019650(s32 arg0, s32 arg1, u8 arg2) {
    sub_819B99C(arg0 + 1);
    if (arg1 == -1) {
        arg1 = gGameState.field_8A0[arg0] >> 8;
        if (arg1 == 0) {
            arg1 = 0xFF;
        }
    }
    sub_80193B4(arg0, arg1, arg2);
}

void sub_8019694(void) {
    if (gGameState.field_88C_0) {
        sub_819B95C();
        sub_819A600();
    }
}

void sub_80196BC(void) {
    if (gGameState.field_88C_0) {
        sub_819A5D2();
    }
}

void sub_80196E0(void) {
    REG_TM0CNT_H &= ~TIMER_ENABLE;
    REG_SOUNDCNT_H = 0x80 | SOUND_B_MIX_FULL;

    REG_DMA1CNT = (REG_DMA1CNT & ((DMA_INTR_ENABLE | DMA_SRC_FIXED | DMA_SRC_DEC) << 16))
                  | ((DMA_ENABLE | DMA_START_NOW | DMA_32BIT | DMA_SRC_INC | DMA_DEST_FIXED) << 16) | 4;
    asm("nop");
    asm("nop");
    asm("nop");
    asm("nop");
    REG_DMA1CNT &= ~(DMA_ENABLE << 16);

    REG_DMA2CNT = (REG_DMA2CNT & ((DMA_INTR_ENABLE | DMA_SRC_FIXED | DMA_SRC_DEC) << 16))
                  | ((DMA_ENABLE | DMA_START_NOW | DMA_32BIT | DMA_SRC_INC | DMA_DEST_FIXED) << 16) | 4;
    asm("nop");
    asm("nop");
    asm("nop");
    asm("nop");
    REG_DMA2CNT &= ~(DMA_ENABLE << 16);
}

void sub_08019744(void) {
    sub_819B984(0);
    sub_819B984(1);
    sub_819BA00();
    sub_80196E0();
    gGameState.field_88C_0 = 0;
}
