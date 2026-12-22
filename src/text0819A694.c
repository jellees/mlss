#include "global.h"
#include "common.h"

struct SoundInfo_0 {
    u16 field_0;
    u8 field_2;
    u8 field_3;
    u8* field_4;
    u16 field_8;
    u8 field_A;
    u8 field_B;
    u8 field_C;
    u8 field_D;
    u8 field_E;
    u8 field_F;
    s8 field_10;
    s8 field_11;
    u8 field_12;
    u8 field_13;
    u8 field_14;
    u8 field_15;
    u8 field_16;
    u8 field_17;
    u8 field_18;
    u8 field_19;
    u8 field_1A;
    u8 field_1B;
    u8 field_1C[4];
};

struct SoundInfo_4C8 {
    u8 field_0;
    u8 field_1;
    u8 field_2;
    u8 field_3;
    u8 field_4;
    u8 field_5;
    u8 field_6;
    u8 field_7;
    u16 field_8;
    u8 field_A;
};

struct SoundInfo {
    struct SoundInfo_0 field_0[3][0xC];
    u16 field_480[8];
    s16 field_490;
    s16 field_492;
    u8 field_494[3];
    u16 field_498[6]; // TODO: only first three elements accessible?
    s32 field_4A4[3];
    u16 field_4B0[12];
    struct SoundInfo_4C8 field_4C8[4];
    u8 field_4F8;
};

struct Unk_03001B50 {
    u8 field_0;
    u16 field_2;
    s32 field_4;
    u8 field_8;
    u8 field_9;
    u16 field_A;
    u8 field_C;
    u8 field_D;
    u8 field_E;
    u8 field_F;
};
extern struct Unk_03001B50 gUnk_03001B50[];

struct Instrument {
    u8 field_0;
    u8 field_1;
    u16 field_2;
    u8 field_4;
    u8 field_5;
    u8 field_6;
    u8 field_7;
};
extern const struct Instrument dInstruments[];

extern void sub_819A7EC(struct SoundInfo_0*);
extern void sub_819A7EC(struct SoundInfo_0*);
extern void sub_819A834(struct SoundInfo_0*);
extern void sub_819A834(struct SoundInfo_0*);
extern void sub_819A79C(struct SoundInfo_0*);
extern void sub_819A8C0(struct SoundInfo_0*);
extern void sub_819A8D8(struct SoundInfo_0*);
extern void sub_819AAE4(struct SoundInfo_0*);
extern void sub_819ABB8(struct SoundInfo_0*);
extern void sub_819AB78(struct SoundInfo_0*);
extern void sub_819AA38(struct SoundInfo_0*);
extern void sub_819AAC0(struct SoundInfo_0*);
extern void sub_819ABF8(struct SoundInfo_0*);
extern void sub_819AB30(struct SoundInfo_0*);
extern void sub_819AA9C(struct SoundInfo_0*);
extern void nullsub_7(struct SoundInfo_0*);

// clang-format off
void (*const dUnk_0821C98C[7])(struct SoundInfo_0*) = {
    sub_819A7EC,
    sub_819A7EC,
    sub_819A834,
    sub_819A834,
    sub_819A79C,
    sub_819A8C0,
    sub_819A8D8,
};

const u16 dUnk_0821C9A8[102] = {
	0x07D3, 0x0763, 0x06F9, 0x0695, 0x0636, 0x05DD, 0x0589, 0x0539,
	0x04EE, 0x04A7, 0x0464, 0x0425, 0x03E9, 0x03B1, 0x037C, 0x034A,
	0x031B, 0x02EE, 0x02C4, 0x029C, 0x0277, 0x0253, 0x0232, 0x0212,
	0x01F4, 0x01D8, 0x01BE, 0x01A5, 0x018D, 0x0177, 0x0162, 0x014E,
	0x013B, 0x0129, 0x0119, 0x0109, 0x00FA, 0x00EC, 0x00DF, 0x00D2,
	0x00C6, 0x00BB, 0x00B1, 0x00A7, 0x009D, 0x0094, 0x008C, 0x0084,
	0x007D, 0x0076, 0x006F, 0x0069, 0x0063, 0x005D, 0x0058, 0x0053,
	0x004E, 0x004A, 0x0046, 0x0042, 0x003E, 0x003B, 0x0037, 0x0034,
	0x0031, 0x002E, 0x002C, 0x0029, 0x0027, 0x0025, 0x0023, 0x0021,
	0x001F, 0x001D, 0x001B, 0x001A, 0x0018, 0x0017, 0x0016, 0x0014,
	0x0013, 0x0012, 0x0011, 0x0010, 0x000F, 0x000E, 0x000D, 0x000D,
	0x000C, 0x000B, 0x000A, 0x0009, 0x0008, 0x0007, 0x0006, 0x0005,
	0x0004, 0x0003, 0x0002, 0x0001, 0x0000, 0x0000
};

const u8 dUnk_0821CA74[60] = {
	0xD7, 0xD6, 0xD5, 0xD4,
	0xC7, 0xC6, 0xC5, 0xC4,
	0xB7, 0xB6, 0xB5, 0xB4,
	0xA7, 0xA6, 0xA5, 0xA4,
	0x97, 0x96, 0x95, 0x94,
	0x87, 0x86, 0x85, 0x84,
	0x77, 0x76, 0x75, 0x74,
	0x67, 0x66, 0x65, 0x64,
	0x57, 0x56, 0x55, 0x54,
	0x47, 0x46, 0x45, 0x44,
	0x37, 0x36, 0x35, 0x34,
	0x27, 0x26, 0x25, 0x24,
	0x17, 0x16, 0x15, 0x14,
	0x07, 0x06, 0x05, 0x04,
	0x03, 0x02, 0x01, 0x00
};

void (*const dUnk_0821CAB0[4][7])(struct SoundInfo_0*) = {
    [0] = {
        sub_819AAE4,
        sub_819AAE4,
        sub_819ABB8,
        sub_819AB78,
        sub_819AA38,
        sub_819AAC0,
        sub_819ABF8,
    },
    [1] = {
        sub_819AAE4,
        sub_819AAE4,
        sub_819ABB8,
        sub_819AB78,
        sub_819AA38,
        sub_819AAC0,
        sub_819ABF8,
    },
    [2] = {
        sub_819AB30,
        sub_819AB30,
        sub_819ABB8,
        sub_819AB78,
        sub_819AA38,
        sub_819AAC0,
        sub_819ABF8,
    },
    [3] = {
        sub_819AAE4,
        sub_819AAE4,
        sub_819ABB8,
        sub_819AB78,
        sub_819AA9C,
        sub_819AAC0,
        sub_819ABF8,
    }
};

void (*const* dUnk_08A80688[0xC])(struct SoundInfo_0*) = {
    dUnk_0821C98C, dUnk_0821C98C, dUnk_0821C98C, dUnk_0821C98C,
    dUnk_0821C98C, dUnk_0821C98C, dUnk_0821C98C, dUnk_0821C98C,
    dUnk_0821CAB0[0], dUnk_0821CAB0[1], dUnk_0821CAB0[2], dUnk_0821CAB0[3]
};
// clang-format on

extern const u16* dSongs[];
extern const u16* dSoundEffects[];
extern const u16 dWavePatterns[];

struct Instrument* sub_819A8EC(s32 arg0, s32 arg1);

void sub_819A694(struct SoundInfo_0* arg0) {
    arg0->field_0 &= ~0x3000;
    arg0->field_17 = arg0->field_16;
}

void sub_819A6A8(struct SoundInfo_0* arg0, void (*const* arg1)(struct SoundInfo_0*)) {
    if (arg0->field_17 != 0) {
        arg0->field_17 -= 1;
        return;
    }

    arg0->field_17 = arg0->field_15;
    if (arg0->field_0 & 0x1000) {
        arg0->field_0 ^= 0x2000;
        arg1[2](arg0);
    } else {
        arg0->field_0 |= 0x1000;
    }
}

s32 sub_819A6EC(struct SoundInfo_0* arg0) {
    if (arg0->field_0 & 0x1000) {
        if (arg0->field_0 & 0x2000) {
            return -arg0->field_14;
        } else {
            return arg0->field_14;
        }
    }
    return 0;
}

void sub_819A718(struct SoundInfo_0* arg0) {
    arg0->field_0 &= ~0x600;
    arg0->field_1B = arg0->field_1A;
}

void sub_819A72C(struct SoundInfo_0* arg0, void (*const* arg1)(struct SoundInfo_0*)) {
    if (arg0->field_1B != 0) {
        arg0->field_1B -= 1;
        return;
    }

    arg0->field_1B = arg0->field_19;
    if (arg0->field_0 & 0x200) {
        arg0->field_0 ^= 0x400;
        arg1[4](arg0);
    } else {
        arg0->field_0 |= 0x200;
    }
}

s32 sub_819A770(struct SoundInfo_0* arg0) {
    if (arg0->field_0 & 0x200) {
        if (arg0->field_0 & 0x400) {
            return -arg0->field_18;
        } else {
            return arg0->field_18;
        }
    }
    return 0;
}

// https://decomp.me/scratch/CNFcB
void sub_819A79C(struct SoundInfo_0* arg0) {
    u16 var_r4;
    // struct Unk_03001B50 *temp_r0;
    u16* temp_r0;

    var_r4 = arg0->field_B << 8;
    var_r4 += (2 * arg0->field_10 * arg0->field_F);
    var_r4 += arg0->field_11;
    if (arg0->field_0 & 0x100) {
        var_r4 += sub_819A770(arg0);
    }
    // *((arg0->field_12 * 0x8) + &gUnk_03001B50->field_A) = var_r4;
    // gUnk_03001B50[arg0->field_12].field_A = var_r4;
    // temp_r0 = &gUnk_03001B50[arg0->field_12];
    // temp_r0->field_A = var_r4;
    temp_r0 = &gUnk_03001B50[arg0->field_12].field_A;
    *temp_r0 = var_r4;
}

void sub_819A7EC(struct SoundInfo_0* arg0) {
    struct Instrument* temp_r0;
    struct Unk_03001B50* temp_r4;

    temp_r4 = &gUnk_03001B50[arg0->field_12];
    temp_r4->field_0 = 0;
    temp_r0 = sub_819A8EC(arg0->field_C, arg0->field_B);
    if (temp_r0 != NULL) {
        sub_819A79C(arg0);
        temp_r4->field_2 = temp_r0->field_2;
        temp_r4->field_C = temp_r0->field_4;
        temp_r4->field_D = temp_r0->field_5;
        temp_r4->field_E = temp_r0->field_6;
        temp_r4->field_F = temp_r0->field_7;
        temp_r4->field_4 = 0;
        temp_r4->field_0 = 0x80;
    }
}

void sub_819A834(struct SoundInfo_0* arg0) {
    s32 var_r4;
    u8 var_r6;
    u8 var_r7;
    s32 var_r1;
    s32 var_r2;

    if (arg0->field_E < 0x80) {
        var_r7 = 0x7F;
        var_r6 = arg0->field_E;
    } else {
        var_r7 = 0xFF - arg0->field_E;
        var_r6 = 0x7F;
    }

    var_r4 = arg0->field_D;
    if (arg0->field_0 & 0x800) {
        var_r4 += sub_819A6EC(arg0);
        if (var_r4 < 0) {
            var_r4 = 0;
        } else if (var_r4 > 0xFF) {
            var_r4 = 0xFF;
        }
    }

    var_r4 = (var_r4 * ((SOUND_INFO_PTR->field_498[arg0->field_13] >> 8) + 1)) >> 8;
    var_r1 = (var_r7 * (var_r4 + 1)) >> 8;
    var_r2 = (var_r6 * (var_r4 + 1)) >> 8;
    gUnk_03001B50[arg0->field_12].field_8 = var_r1;
    gUnk_03001B50[arg0->field_12].field_9 = var_r2;
}

void sub_819A8C0(struct SoundInfo_0* arg0) {
    gUnk_03001B50[arg0->field_12].field_0 |= 0x40;
}

void sub_819A8D8(struct SoundInfo_0* arg0) {
    sub_819A79C(arg0);
    sub_819A834(arg0);
}

struct Instrument* sub_819A8EC(s32 arg0, s32 arg1) {
    struct Instrument* var_r1;
    struct Instrument* temp_r2;
    u16* entry;

    entry = (u16*)dInstruments;
    var_r1 = (struct Instrument*)((u8*)dInstruments + entry[arg0]);
    arg0++;
    temp_r2 = (struct Instrument*)((u8*)dInstruments + entry[arg0]);

    while (var_r1 != temp_r2) {
        if ((var_r1->field_0 <= arg1) && (var_r1->field_1 >= arg1)) {
            return var_r1;
        }
        var_r1 += 1;
    }

    return NULL;
}

void sub_819A928(void) {
    REG_NR50 = 0x77; // Sound 1-4 Master Volume Left and Right 100%
    REG_NR52 = SOUND_MASTER_ENABLE | SOUND_1_ON | SOUND_2_ON | SOUND_3_ON | SOUND_4_ON;
    REG_SOUNDCNT_H = (REG_SOUNDCNT_H & ~3) | SOUND_CGB_MIX_FULL; // Sound 1-4 100% Volume
    REG_NR14 = 0x80;                                             // Restart Sound
    SOUND_INFO_PTR->field_4F8 = 0xFF;
}

u16 sub_819A96C(u16 arg0) {
    s32 temp_r3;
    u16 temp_r1;
    u32 temp_r4;

    temp_r3 = (arg0 >> 8);
    temp_r4 = arg0 & 0xFF;

    temp_r3 -= 0x24;
    if (temp_r3 < 0) {
        return 0;
    }

    temp_r1 = dUnk_0821C9A8[temp_r3];
    return 0x800 - (temp_r1 + (((dUnk_0821C9A8[temp_r3 + 1] - temp_r1) * temp_r4) >> 8));
}

u8 sub_819A9B4(s32 arg0) {
    if (arg0 < 0x15) {
        return 0xD7;
    }
    if (arg0 > 0x50) {
        return 0;
    }
    return dUnk_0821CA74[arg0 - 0x15];
}

void sub_819A9DC(s32 arg0) {
    const u16* pWavePatterns;
    vu16* pWaveRam;

    pWavePatterns = &dWavePatterns[arg0 * 8];
    REG_NR30 = 0xC0;
    pWaveRam = (vu16*)REG_ADDR_WAVE_RAM0;
    *pWaveRam++ = *pWavePatterns++;
    *pWaveRam++ = *pWavePatterns++;
    *pWaveRam++ = *pWavePatterns++;
    *pWaveRam++ = *pWavePatterns++;
    *pWaveRam++ = *pWavePatterns++;
    *pWaveRam++ = *pWavePatterns++;
    *pWaveRam++ = *pWavePatterns++;
    *pWaveRam++ = *pWavePatterns++;

    REG_NR30 = 0x80;
}

void sub_819AA38(struct SoundInfo_0* arg0) {
    u16 var_r4;

    var_r4 = arg0->field_B << 8;
    var_r4 += arg0->field_10 * arg0->field_F;
    var_r4 += arg0->field_11;
    if (arg0->field_0 & 0x100) {
        var_r4 += sub_819A770(arg0);
    }

    SOUND_INFO_PTR->field_4C8[arg0->field_12 & 3].field_8 = sub_819A96C(var_r4);
}

void sub_819AA9C(struct SoundInfo_0* arg0) {
    SOUND_INFO_PTR->field_4C8[3].field_8 = sub_819A9B4(arg0->field_B);
}

void sub_819AAC0(struct SoundInfo_0* arg0) {
    SOUND_INFO_PTR->field_4C8[arg0->field_12 & 3].field_7 = 5;
}

void sub_819AAE4(struct SoundInfo_0* arg0) {
    struct Instrument* temp_r0;
    struct SoundInfo_4C8* temp_r1;

    temp_r0 = sub_819A8EC(arg0->field_C, arg0->field_B);
    if (temp_r0 != NULL) {
        temp_r1 = &SOUND_INFO_PTR->field_4C8[arg0->field_12 & 3];
        temp_r1->field_0 = temp_r0->field_4;
        temp_r1->field_1 = temp_r0->field_5;
        temp_r1->field_2 = temp_r0->field_6;
        temp_r1->field_3 = temp_r0->field_7;
        temp_r1->field_6 = temp_r0->field_2;
        temp_r1->field_7 = 1;
    }
}

void sub_819AB30(struct SoundInfo_0* arg0) {
    struct Instrument* temp_r0;

    temp_r0 = sub_819A8EC(arg0->field_C, arg0->field_B);
    if (temp_r0 != NULL) {
        if (SOUND_INFO_PTR->field_4F8 != temp_r0->field_2) {
            SOUND_INFO_PTR->field_4F8 = temp_r0->field_2;
            sub_819A9DC(SOUND_INFO_PTR->field_4F8);
        }
        SOUND_INFO_PTR->field_4C8[2].field_7 = 1;
    }
}

void sub_819AB78(struct SoundInfo_0* arg0) {
    u8 temp_r3;
    u8 var_r1;
    u8 nr51;

    temp_r3 = 1 << (arg0->field_12 & 3);
    nr51 = REG_NR51;
    var_r1 = nr51 & ~(temp_r3 | (temp_r3 << 4));
    if (arg0->field_E <= 0x80) {
        var_r1 |= temp_r3;
    }
    if (arg0->field_E >= 0x7F) {
        var_r1 |= (temp_r3 << 4);
    }
    REG_NR51 = var_r1;
}

void sub_819ABB8(struct SoundInfo_0* arg0) {
    SOUND_INFO_PTR->field_4C8[arg0->field_12 & 3].field_4 =
        (((SOUND_INFO_PTR->field_498[arg0->field_13] >> 8) + 1) * arg0->field_D) >> 12;
}

void sub_819ABF8(struct SoundInfo_0* arg0) {
    sub_819AA38(arg0);
    sub_819ABB8(arg0);
    sub_819AB78(arg0);
}

u8 sub_819AC14(s32 arg0) {
    s32 temp_r1;
    s32 var_r4;
    u8 temp_r3;

    temp_r3 = SOUND_INFO_PTR->field_4C8[arg0].field_A;
    var_r4 = temp_r3 >> 4;
    if (!(temp_r3 & 0xF)) {
        return var_r4;
    }

    temp_r1 = temp_r3 & 7;
    if (temp_r3 & 8) {
        var_r4 += SOUND_INFO_PTR->field_4C8[arg0].field_5 / temp_r1;
        if (var_r4 > 0xF) {
            var_r4 = 0xF;
        }
    } else {
        var_r4 -= SOUND_INFO_PTR->field_4C8[arg0].field_5 / temp_r1;
        if (var_r4 < 0) {
            var_r4 = 0;
        }
    }
    return var_r4;
}

// fakematch(?): https://decomp.me/scratch/ggM4u
void sub_819AC84(s32 arg0) {
    u32 temp_r1_3;
    u32 temp_r1_4;
    struct SoundInfo_4C8* temp_r5;
    u8 temp_r4;
    // clang-format off
    vu16* dUnk_0821CB20[4] = {
        (vu16*)REG_ADDR_SOUND1CNT_X,
        (vu16*)REG_ADDR_SOUND2CNT_H,
        NULL,
        (vu16*)REG_ADDR_SOUND4CNT_H
    };
    vu8* dUnk_0821CB30[4] = {
        (vu8*)REG_ADDR_NR12,
        (vu8*)REG_ADDR_NR22,
        NULL,
        (vu8*)REG_ADDR_NR42
    };
    vu8* dUnk_0821CB40[4] = {
        (vu8*)REG_ADDR_NR11,
        (vu8*)REG_ADDR_NR21,
        NULL,
        NULL
    };
    // clang-format on

    temp_r5 = &SOUND_INFO_PTR->field_4C8[arg0];
    if (temp_r5->field_A != 0) {
        if (temp_r5->field_5 != 0xFF) {
            temp_r5->field_5 += 1;
        }
    }

    switch (temp_r5->field_7) {
        case 0:
            break;
        case 1:
            temp_r5->field_7 += 1;
            if (temp_r5->field_0 != 0xFF) {
                temp_r5->field_5 = 0;
                *dUnk_0821CB30[arg0] = temp_r5->field_A = ((0xFF - temp_r5->field_0) >> 5) | 8;
                *dUnk_0821CB20[arg0] = SOUND_INFO_PTR->field_4C8[0].field_8 | 0x8000;
                if (dUnk_0821CB40[arg0] != NULL) {
                    *dUnk_0821CB40[arg0] = temp_r5->field_6 << 6;
                }
                break;
            }
            goto block_12;
        case 2:
            temp_r4 = sub_819AC14(arg0);
            if (temp_r4 < temp_r5->field_4) {
                *dUnk_0821CB20[arg0] = SOUND_INFO_PTR->field_4C8[arg0].field_8;
                break;
            }
        block_12:
            temp_r5->field_5 = 0;
            *dUnk_0821CB30[arg0] = temp_r5->field_A =
                ((0xFF - temp_r5->field_1) >> 5) | (temp_r5->field_4 << 4);
            *dUnk_0821CB20[arg0] = SOUND_INFO_PTR->field_4C8[arg0].field_8 | 0x8000;
            if (dUnk_0821CB40[arg0] != NULL) {
                *dUnk_0821CB40[arg0] = temp_r5->field_6 << 6;
            }
            temp_r5->field_7 += 1;
            break;
        case 3:
            temp_r4 = sub_819AC14(arg0);
            temp_r1_3 = (u32)(temp_r5->field_4 * temp_r5->field_2) >> 8;
            if (temp_r4 > temp_r1_3) {
                *dUnk_0821CB20[arg0] = SOUND_INFO_PTR->field_4C8[arg0].field_8;
                break;
            }
            temp_r5->field_5 = 0;
            *dUnk_0821CB30[arg0] = temp_r5->field_A = temp_r1_3 << 4;
            *dUnk_0821CB20[arg0] = SOUND_INFO_PTR->field_4C8[arg0].field_8 | 0x8000;
            temp_r5->field_7 += 1;
            break;
        case 4:
            *dUnk_0821CB20[arg0] = SOUND_INFO_PTR->field_4C8[arg0].field_8;
            break;
        case 5:
            temp_r4 = sub_819AC14(arg0);
            temp_r5->field_5 = 0;
            temp_r1_4 = (0xFF - temp_r5->field_3) >> 5;
            if ((temp_r1_4 == 0) || (temp_r4 == 0)) {
                *dUnk_0821CB30[arg0] = 0;
                temp_r5->field_7 = 0;
                break;
            }
            *dUnk_0821CB30[arg0] = temp_r5->field_A = (temp_r4 << 4) | temp_r1_4;
            *dUnk_0821CB20[arg0] = SOUND_INFO_PTR->field_4C8[0].field_8 | 0x8000;
            temp_r5->field_7 += 1;
            break;
        case 6:
            temp_r4 = sub_819AC14(arg0);
            if (temp_r4 != 0) {
                *dUnk_0821CB20[arg0] = SOUND_INFO_PTR->field_4C8[arg0].field_8;
                break;
            }
            *dUnk_0821CB30[arg0] = temp_r5->field_A = 0;
            temp_r5->field_7 = 0;
            break;
    }
}

// clang-format off
const u8 dUnk_0821CB50[] = {
    0x60, 0x40, 0x80, 0x20
};
// clang-format on

void sub_819AF18(void) {
    struct SoundInfo_4C8* temp_r3;

    temp_r3 = &SOUND_INFO_PTR->field_4C8[2];
    switch (temp_r3->field_7) {
        case 0:
            break;
        case 1:
            REG_SOUND3CNT_X = temp_r3->field_8 | 0x8000;
            REG_SOUND3CNT_H = dUnk_0821CB50[temp_r3->field_4 >> 2] << 8;
            temp_r3->field_7 = temp_r3->field_7 + 1;
            break;
        case 2:
            REG_SOUND3CNT_X = temp_r3->field_8;
            break;
        case 5:
            REG_NR32 = 0;
            temp_r3->field_7 = 0;
            break;
    }
}

void sub_819AF88(void) {
    sub_819AC84(0);
    sub_819AC84(1);
    sub_819AF18();
    sub_819AC84(3);
}

void nullsub_7(struct SoundInfo_0* arg0) {
    return;
}

void sub_819AFA8(struct SoundInfo* arg0) {
    s32 var_r1;
    s32 var_r3;

    SOUND_INFO_PTR = arg0;
    sub_819A928();
    SOUND_INFO_PTR->field_490 = SOUND_INFO_PTR->field_492 = 0;
    SOUND_INFO_PTR->field_494[0] = 1;
    SOUND_INFO_PTR->field_494[1] = 0;
    SOUND_INFO_PTR->field_494[2] = 0;
    SOUND_INFO_PTR->field_4A4[0] = 0x4B;

    for (var_r3 = 0; var_r3 < 3; var_r3++) {
        SOUND_INFO_PTR->field_498[var_r3] = 0xFFFF;
        for (var_r1 = 0; var_r1 < 0xC; var_r1++) {
            SOUND_INFO_PTR->field_0[var_r3][var_r1].field_0 = 0;
            SOUND_INFO_PTR->field_0[var_r3][var_r1].field_12 = var_r1;
            SOUND_INFO_PTR->field_0[var_r3][var_r1].field_13 = var_r3;
        }
    }
}

void sub_819B040(struct SoundInfo_0* arg0, u8* arg1) {
    arg0->field_0 = 0x83;
    arg0->field_4 = arg1;
    arg0->field_8 = 0;
    arg0->field_2 = 0x78;
    arg0->field_3 = 0;
    arg0->field_C = 0;
    arg0->field_E = 0x7F;
    arg0->field_A = 1;
    arg0->field_D = 0xC8;
    arg0->field_10 = 0;
    arg0->field_F = 2;
    arg0->field_11 = 0;
}

void sub_819B070(s32 arg0, struct SoundInfo_0* arg1) {
    if (!(arg1->field_0 & 2)) {
        if (arg1->field_0 & 0x80) {
            dUnk_08A80688[arg1->field_12][5](arg1);
        }
        arg1->field_0 |= 2;
    }
}

void sub_819B0AC(s32 arg0) {
    s32 var_r5;
    struct SoundInfo_0* var_r4;

    var_r5 = 0;
    var_r4 = &SOUND_INFO_PTR->field_0[arg0][0];
    while (var_r5 < 0xC) {
        if (var_r4->field_0 & 1) {
            sub_819B070(var_r5, var_r4);
        }
        var_r5 += 1;
        var_r4 += 1;
    }
    SOUND_INFO_PTR->field_494[arg0] &= ~1;
}

void sub_819B0F8(s32 arg0, s32 arg1) {
    SOUND_INFO_PTR->field_4A4[arg0] = arg1;
}

void sub_819B110(s32 arg0, s32 arg1) {
    u16 var_r6;
    s32 var_r7;
    struct SoundInfo_0* var_r4;
    const u16* temp_r5;
    const u16* var_r5;

    sub_819B0AC(arg0);
    sub_819B0F8(arg0, 0x4B);
    SOUND_INFO_PTR->field_494[arg0] |= 1;
    SOUND_INFO_PTR->field_494[arg0] &= ~2;
    var_r5 = dSongs[arg1];
    temp_r5 = dSongs[arg1];
    var_r4 = &SOUND_INFO_PTR->field_0[arg0][0];
    var_r6 = *var_r5++;
    var_r7 = 0;
    while (var_r7 < 0xC) {
        if (var_r6 & 1) {
            sub_819B040(var_r4, (u8*)temp_r5 + *var_r5++);
        } else {
            var_r4->field_0 = 0;
        }
        var_r4 += 1;
        var_r6 >>= 1;
        var_r7 += 1;
    }
}

void sub_819B19C(s32 arg0) {
    SOUND_INFO_PTR->field_494[arg0] |= 1;
}

void sub_819B1B8(s32 arg0, s32 arg1) {
    s32 var_r4;
    struct SoundInfo_0* temp_r2;

    SOUND_INFO_PTR->field_498[arg0] = arg1 * 0x101;
    if (SOUND_INFO_PTR->field_494[arg0] & 1) {
        for (var_r4 = 0; var_r4 < 0xC; var_r4++) {
            temp_r2 = &SOUND_INFO_PTR->field_0[arg0][var_r4];
            if ((temp_r2->field_0 & 1) && !(temp_r2->field_0 & 2)) {
                dUnk_08A80688[var_r4][2](temp_r2);
            }
        }
    }
}

void sub_819B22C(s32 arg0) {
    u16 var_r5;
    s32 var_r7;
    struct SoundInfo_0* var_r6;
    const u16* temp_r4;
    const u16* var_r4;

    var_r4 = dSoundEffects[arg0];
    temp_r4 = dSoundEffects[arg0];
    var_r5 = *var_r4++;
    var_r6 = &SOUND_INFO_PTR->field_0[0][0];
    var_r7 = 0;
    while (var_r7 < 0xC) {
        if (var_r5 & 1) {
            sub_819B040(var_r6, (u8*)temp_r4 + *var_r4++);
            SOUND_INFO_PTR->field_4B0[var_r7] = arg0;
        }
        var_r7 += 1;
        var_r6 += 1;
        var_r5 >>= 1;
    }
}

void sub_819B290(s32 arg0) {
    s32 var_r5;
    struct SoundInfo_0* var_r4;

    var_r5 = 0;
    var_r4 = &SOUND_INFO_PTR->field_0[0][0];
    while (var_r5 < 0xC) {
        if ((var_r4->field_0 & 1) && (SOUND_INFO_PTR->field_4B0[var_r5] == arg0)) {
            sub_819B070(var_r5, var_r4);
            var_r4->field_0 &= ~1;
        }
        var_r5 += 1;
        var_r4 += 1;
    }
}

void sub_819B2E0(void) {
    s32 var_r5;
    struct SoundInfo_0* var_r4;

    var_r5 = 0;
    var_r4 = &SOUND_INFO_PTR->field_0[0][0];
    while (var_r5 < 0xC) {
        if (var_r4->field_0 & 1) {
            sub_819B070(var_r5, var_r4);
            var_r4->field_0 &= ~1;
        }
        var_r5 += 1;
        var_r4 += 1;
    }
}

void sub_819B31C(void) {
    while (SOUND_INFO_PTR->field_490 != SOUND_INFO_PTR->field_492) {
        u16 temp_r3 = SOUND_INFO_PTR->field_480[SOUND_INFO_PTR->field_490];
        SOUND_INFO_PTR->field_490 = (SOUND_INFO_PTR->field_490 + 1) & 7;
        switch (temp_r3 >> 12) {
            case 0:
                sub_819B110((temp_r3 >> 8) & 0xF, temp_r3 & 0xFF);
                break;
            case 1:
                sub_819B0AC((temp_r3 >> 8) & 0xF);
                break;
            case 2:
                sub_819B19C((temp_r3 >> 8) & 0xF);
                break;
            case 9:
                sub_819B1B8((temp_r3 >> 8) & 0xF, temp_r3 & 0xFF);
                break;
            case 5:
                sub_819B22C(temp_r3 & 0xFFF);
                break;
            case 6:
                sub_819B290(temp_r3 & 0xFFF);
                break;
            case 7:
                sub_819B2E0();
                break;
            case 8:
                sub_819B0F8((temp_r3 >> 8) & 0xF, temp_r3 & 0xFF);
                break;
        }
    }
}

s32 sub_819B418(u16 arg0) {
    SOUND_INFO_PTR->field_480[SOUND_INFO_PTR->field_492] = arg0;
    SOUND_INFO_PTR->field_492 = (SOUND_INFO_PTR->field_492 + 1) & 7;
    return 0;
}

// fakematches: https://decomp.me/scratch/XOXbl
void sub_819B450(struct SoundInfo_0* arg0, void (*const* arg1)(struct SoundInfo_0*), s32 arg2) {
    s32 var_r1;
    s32 var_r8;
    u8 temp_r4;
    u8 temp_r6;

    if (arg0->field_0 & 0x80) {
        if (arg0->field_0 & 0x100) {
            sub_819A72C(arg0, arg1);
        }
        if (arg0->field_0 & 0x800) {
            sub_819A6A8(arg0, arg1);
        }
    }

    var_r1 = arg0->field_3 + arg0->field_2;
    var_r8 = 0;
    while (var_r1 > arg2) {
        var_r8 += 1;
        var_r1 -= arg2;
    }
    arg0->field_3 = var_r1;
    if (var_r8 == 0) {
        return;
    }

loop_9:
    var_r8 -= arg0->field_A;
    if (var_r8 < 0) {
        arg0->field_A = -var_r8;
        return;
    }

here:
    if ((arg0->field_0 & 0xC0) == 0x80) {
        arg0->field_0 &= ~0xC0;
        arg1[5](arg0);
        if (arg0->field_0 & 0x20) {
            arg0->field_A = arg0->field_4[arg0->field_8++];
            goto loop_9;
        }
    }

loop_14:
    temp_r6 = arg0->field_4[arg0->field_8++];
    switch (temp_r6 - 0xE0) {
        default:
            temp_r4 = arg0->field_4[arg0->field_8++];
            arg0->field_B = temp_r4 & 0x7F;
            if (arg0->field_0 & 0x40) {
                arg1[4](arg0);
                arg0->field_0 &= ~0x40;
            } else {
                if (arg0->field_0 & 0x800) {
                    sub_819A694(arg0);
                }
                if (arg0->field_0 & 0x100) {
                    sub_819A718(arg0);
                }
                arg1[4](arg0);
                arg1[0](arg0);
                arg0->field_0 |= 0x80;
            }

            if (temp_r6 == 0) {
                arg0->field_0 |= 0x40;
                if (!(temp_r4 & 0x80)) {
                    goto loop_14;
                }
                arg0->field_A = arg0->field_4[arg0->field_8++];
            } else {
                if (temp_r4 & 0x80) {
                    arg0->field_0 |= 0x20;
                }
                arg0->field_A = temp_r6;
            }
            goto loop_9;
        case 0:
            arg0->field_18 = arg0->field_4[arg0->field_8++];
            arg0->field_19 = arg0->field_4[arg0->field_8++];
            arg0->field_1A = arg0->field_4[arg0->field_8++];
            goto loop_14;
        case 1:
            arg0->field_0 |= 0x100;
            goto loop_14;
        case 2:
            arg0->field_0 &= ~0x100;
            goto loop_14;
        case 3:
            arg0->field_14 = arg0->field_4[arg0->field_8++];
            arg0->field_15 = arg0->field_4[arg0->field_8++];
            arg0->field_16 = arg0->field_4[arg0->field_8++];
            goto loop_14;
        case 4:
            arg0->field_0 |= 0x800;
            goto loop_14;
        case 5:
            arg0->field_0 &= ~0x800;
            goto loop_14;
        case 16:
            arg0->field_C = arg0->field_4[arg0->field_8++];
            goto loop_14;
        case 25:
            arg0->field_2 = arg0->field_4[arg0->field_8++];
            goto loop_14;
        case 17:
            arg0->field_D = arg0->field_4[arg0->field_8++];
            arg1[2](arg0);
            goto loop_14;
        case 18:
            arg0->field_E = arg0->field_4[arg0->field_8++];
            arg1[3](arg0);
            goto loop_14;
        case 19:
            arg0->field_11 = arg0->field_4[arg0->field_8++];
            goto loop_14;
        case 20:
            arg0->field_F = arg0->field_4[arg0->field_8++];
            arg1[4](arg0);
            goto loop_14;
        case 21:
            arg0->field_10 = arg0->field_4[arg0->field_8++];
            arg1[4](arg0);
            goto loop_14;
        case 22:
            arg0->field_A = arg0->field_4[arg0->field_8++];
            goto loop_9;
        case 23:
            // TODO: is the goto fake?
            goto here;
            if ((arg0->field_0 & 0xC0) == 0x80) {
                arg0->field_0 &= ~0xC0;
                arg1[5](arg0);
                if (arg0->field_0 & 0x20) {
                    arg0->field_A = arg0->field_4[arg0->field_8++];
                    goto loop_9;
                }
            }
            goto loop_14;
        case 24:
            arg0->field_8 += (arg0->field_4[arg0->field_8++] | (arg0->field_4[arg0->field_8++] << 8));
            goto loop_14;
        case 8:
        case 9:
        case 10:
        case 11: {
            s32 var2 = arg0->field_4[arg0->field_8++];
            s32 var = arg0->field_4[arg0->field_8++] | (arg0->field_4[arg0->field_8++] << 8);
            arg0->field_1C[temp_r6 & 3] += 1;
            if (var2 < arg0->field_1C[temp_r6 & 3]) {
                arg0->field_8 += var;
            } else {
                arg0->field_1C[temp_r6 & 3] = 0;
            }
        }
            goto loop_14;
        case 12:
        case 13:
        case 14:
        case 15: {
            s32 var2 = arg0->field_4[arg0->field_8++];
            s32 var = arg0->field_4[arg0->field_8++] | (arg0->field_4[arg0->field_8++] << 8);
            arg0->field_1C[temp_r6 & 3] += 1;
            if (var2 >= arg0->field_1C[temp_r6 & 3]) {
                arg0->field_8 += var;
                arg0->field_1C[temp_r6 & 3] = 0;
            }
        }
            goto loop_14;
        case 31:
            if (arg0->field_0 & 0x80) {
                arg1[5](arg0);
            }
            arg0->field_0 = 0;
            return;
    }
}

// clang-format off
void (*const dUnk_0821CB54[7])(struct SoundInfo_0*) = {
    nullsub_7,
    nullsub_7,
    nullsub_7,
    nullsub_7,
    nullsub_7,
    nullsub_7,
    NULL,
};
// clang-format on

void sub_819B864(void) {
    void (*const* temp_r5)(struct SoundInfo_0*);
    s32 var_r2;
    s32 var_r6;
    u32 var_r9;
    struct SoundInfo_0* temp_r4;

    var_r9 = 0;
    for (var_r2 = 0; var_r2 < 3; var_r2++) {
        if (SOUND_INFO_PTR->field_494[var_r2] & 1) {
            for (var_r6 = 0; var_r6 < 12; var_r6++) {
                temp_r4 = &SOUND_INFO_PTR->field_0[var_r2][var_r6];
                if (temp_r4->field_0 & 1) {
                    if (var_r9 & (1 << var_r6)) {
                        temp_r4->field_0 |= 2;
                        sub_819B450(temp_r4, dUnk_0821CB54, SOUND_INFO_PTR->field_4A4[var_r2]);
                    } else {
                        var_r9 |= (1 << var_r6);
                        temp_r5 = dUnk_08A80688[var_r6];
                        if (temp_r4->field_0 & 2) {
                            temp_r4->field_0 &= ~2;
                            temp_r5[6](temp_r4);
                            if (temp_r4->field_0 & 0x80) {
                                temp_r5[0](temp_r4);
                            }
                        }
                        sub_819B450(temp_r4, temp_r5, SOUND_INFO_PTR->field_4A4[var_r2]);
                    }
                }
            }
        }
    }
}

void sub_819B95C(void) {
    sub_819B31C();
    sub_819B864();
    sub_819AF88();
}

s32 sub_819B970(s32 arg0, s32 arg1) {
    return sub_819B418((arg0 << 8) | arg1);
}

s32 sub_819B984(s32 arg0) {
    return sub_819B418((arg0 << 8) | 0x1000);
}

s32 sub_819B99C(s32 arg0) {
    return sub_819B418((arg0 << 8) | 0x2000);
}

s32 sub_819B9B4(s32 arg0, s32 arg1) {
    return sub_819B418(~0x6FFF | (arg0 << 8) | arg1);
}

s32 sub_819B9D0(s32 arg0) {
    return sub_819B418(arg0 | 0x5000);
}

s32 sub_819B9E8(s32 arg0) {
    return sub_819B418(arg0 | 0x6000);
}

s32 sub_819BA00(void) {
    return sub_819B418(0x7000);
}

s32 sub_819BA10(s32 arg0, s32 arg1) {
    return sub_819B418(~0x7FFF | (arg0 << 8) | arg1);
}

s32 sub_819BA2C(void) {
    s32 var_r3;
    s32 var_r4;
    s32 var_r6;

    var_r6 = 0;
    for (var_r3 = 0; var_r3 < 3; var_r3++) {
        if (SOUND_INFO_PTR->field_494[var_r3] & 1) {
            for (var_r4 = 0; var_r4 < 0xC; var_r4++) {
                if (SOUND_INFO_PTR->field_0[var_r3][var_r4].field_0 & 1) {
                    var_r6 |= 1 << var_r3;
                    break;
                }
            }
        }
    }
    return var_r6;
}

s32 sub_819BABC(s32 arg0) {
    s32 var_r3;
    s32 var_r6;

    var_r6 = 0;
    if (SOUND_INFO_PTR->field_494[0] & 1) {
        for (var_r3 = 0; var_r3 < 0xC; var_r3++) {
            if (SOUND_INFO_PTR->field_0[0][var_r3].field_0 & 1) {
                if (SOUND_INFO_PTR->field_4B0[var_r3] != arg0) {
                    break;
                }
                var_r6 |= 1 << var_r3;
            }
        }
    }
    return var_r6;
}
