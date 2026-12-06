#include "global.h"
#include "common.h"
#include "background_task.h"
#include "decompress.h"
#include "game_boy_player.h"
#include "game_mode.h"
#include "heap.h"
#include "system_screens.h"
#include "title_screen.h"

void sub_8018080(void);
void nullsub_16();
void sub_8018920(u16 arg0, u32 arg1);
void sub_8018170(void);
void sub_801859C(void);
void sub_80187A8(void);
void reset_game_80189C4(void);
void sub_8018A68(void);

extern void sub_8018FC4(void);
extern void sub_8019694(void);
extern void sub_80196BC(void);
extern void sub_8019F24(void);
extern void sub_801A2A0(void);

#define IWRAM_COPY ((void (*)(void*, void*, int))((u8*)dword_3001034 + (loc_8198154 - loc_81980D8)))

extern u8 gIntrMainBuf[];
extern u8 gUnk_081DD790[]; // "VBCP"
extern u8 gUnk_081DD798[]; // "MATH"
extern u8 gUnk_081DD7A0[]; // "CLEA"
extern u8 gUnk_081DD7A8[]; // "RAND"
extern u8 gUnk_081DD7B0[]; // "MBER"
extern u8 gUnk_081DD7B8[]; // "OPEN"
extern u8 gUnk_081DD7C0[]; // "GBS "

extern void sub_8018E24();
extern void sub_8199498(...);
extern u8 sub_81233B4(...);
extern s32 sub_8057568();
extern void sub_81DD76C();
extern void IntrMain();
extern void copy_callarm_fill_memory(...);

void AgbMain(void) {
    s32 var_r7;
    u64* var_r6;

    REG_WAITCNT = 0x4014;
    if (stru_203FFF8.field_7_0 == 1) {
        sub_81DD76C();
    }
    REG_SOUNDCNT_L = 0;
    REG_SOUNDCNT_H &= ~0x3300;
    RegisterRamReset(0xFC);
    REG_WAITCNT = 0x4014;
    CpuFill32(0, (void*)IWRAM_START, (u32)gIwramHeapEnd - 0x03000200);
    CpuFill32(0, (void*)EWRAM_START, EWRAM_END - EWRAM_START - 8);
    gGameState.isGameBoyPlayer = stru_203FFF8.field_7_7;
    gGameState.field_88A_5 = 0;
    REG_IME = 0;
    REG_IE = INTR_FLAG_GAMEPAK;
    REG_IME = 1;
    REG_DISPCNT = 0x80;
    BUFFER_REG_DISPCNT = 0x80;
    CpuFill32(nullsub_16, gIntrTable, 0x38);
    CpuSet(&IntrMain, &gIntrMainBuf, 0x180);
    gIntrTable[2] = &sub_8018080; // VBlankIntr
    gGameState.field_8C4 = &nullsub_16;
    INTR_VECTOR = &gIntrMainBuf;
    heap_init();
    gGameState.field_4 = (struct GameState_4*)operator new[](0x800, 1, (char*)&gUnk_081DD790, 0);
    CpuFill32(0, gGameState.field_4, 0x800);

    var_r6 = (u64*)&gGameState.oamBuffers[0][0];
    for (var_r7 = 0x100; var_r7 != 0; var_r7 -= 0x1) {
        *var_r6++ = 0x200;
    }
    gGameState.field_888_3 = 0;
    gGameState.oamCursor = (u16*)&gGameState.oamBuffers;
    gGameState.enabledKeys = 0x3FF;
    for (var_r7 = 0; var_r7 < 4; var_r7++) {
        (&gGameState.rawInput)[var_r7].repeatDelay = 0xA;
        (&gGameState.rawInput)[var_r7].repeatInterval = 2;
    }
    gGameState.field_889_5 = 1;
    gGameState.field_889_1 = 0;

    if (gGameState.field_8C8 == NULL) {
        gGameState.field_8C8 = (void (*)()) operator new((u32)&word_8198504 - (u32)&loc_8198220, 0,
                                                         (char*)&gUnk_081DD798, 0);
    }

    sub_8199498(gGameState.field_8C8);
    if (gGameState.field_8CC == NULL) {
        // TODO: second loc_8198220 symbol create here, what did devs originally do
        gGameState.field_8CC = (void (*)()) operator new((u32)&loc_8198220_2 - (u32)&loc_81980D8, 0,
                                                         (char*)&gUnk_081DD7A0, 0);
    }

    copy_callarm_fill_memory(gGameState.field_8CC);
    if (gGameState.field_8D0 == NULL) {
        gGameState.field_8D0 = (void (*)()) operator new(0x9C8, 1, (char*)&gUnk_081DD7A8, 0);
    }

    sub_819A138(gGameState.field_8D0, 0x49895963);
    gGameState.field_88A_2 = sub_81233B4();
    stru_203FFF8.field_6_7 = 0;
    if (gGameState.field_88A_2 && (stru_203FFF8.field_7_0 == 2)) {
        stru_203FFF8.field_6_7 = sub_8057568();
    }

    sub_8018E24();
    initBackgroundTask();
    initDecompressJobs();
    REG_IME = 0;
    BUFFER_REG_DISPSTAT |= 8;
    REG_IE |= 1;
    REG_IF |= 1;
    REG_IME = 1;
    BUFFER_REG_SOUNDCNT_L = 0x7FFF;
    gGameState.field_884 = (u32)-1;
    gGameState.field_0 = (u16)-1;
    gGameState.field_2 = (u16)-1;
    sub_8018170();
    sub_80187A8();
    sub_8017E34();
    gGameState.field_88A_3 = 1;

    if (stru_203FFF8.field_7_0 == 2) {
        sub_8018920(~REG_KEYINPUT, 0);
        stru_203FFF8.field_7_0 = 0;
        if (!stru_203FFF8.field_6_7) {
            stru_203FFF8.field_6_7 = 0;
            new (0, (char*)&gUnk_081DD7B0, 0) MarioBrosSaveError(8, (char*)gUnk_081DD7B8);
        } else {
            new (0, (char*)gUnk_081DD7B8, 0) TitleScreen(8, (char*)gUnk_081DD7B8, 2);
        }
    } else {
        new (0, (char*)gUnk_081DD7C0, 0)
            GameBoyPlayerLogo(1, (char*)gUnk_081DD7C0, &GameMode::sub_801B034);
    }

    while (1) {
        Process::executeAll();
        runBackgroundTaskFromThumb();
        sub_8017E34();
    }
}

// not matching
void sub_8017E34(void) {
    u32 temp_r1;
    s32 var_r5;
    u16* var_r12;
    u16* var_r2;

    updateRumble();
    sub_8018FC4();
    if (gGameState.field_88A_3) {
        temp_r1 = gGameState.rawInput.held & 0xF;
        if (temp_r1 == 0xF) {
            temp_r1 &= gGameState.rawInput.pressed;
            if (temp_r1) {
                reset_game_80189C4();
            }
        }
    }

    if (gGameState.field_88A_4 && gGameState.field_88A_5) {
        if (gGameState.field_88A_7) {
            if (!(gGameState.rawInput.held & 0x304)) {
                gGameState.field_88A_7 = 0;
            }
        } else if (gGameState.field_88A_6) {
            if (gGameState.rawInput.held & ~0x304) {
                gGameState.field_88A_6 = 0;
            } else if (!(gGameState.rawInput.held & 0x304)) {
                gGameState.field_88A_6 = 0;
                sub_8018A68();
                gGameState.field_88A_7 = 1;
            }
        } else if ((gGameState.rawInput.held & 0x304) == 0x304) {
            gGameState.field_88A_6 = 1;
        }
    }

    if (!gGameState.field_888_7) {
        if (gBackgroundTaskSuspended == 0) {
            VBlankIntrWait();
        }
    } else {
        IntrWait(1, 0x80);
    }

    gGameState.field_8C1 = 0;
    sub_8019F24();
    gGameState.field_1C += 1;
    if (gGameState.playTime <= -2) {
        gGameState.playTime += gGameState.field_889_0;
    }

    if (++gGameState.field_889_1 >= gGameState.field_889_5) {
        sub_8018920(~REG_KEYINPUT, 0);
        gGameState.field_889_1 = 0;
    }

    if (!gGameState.field_888_4) {
        // TODO: field_888_3 needs to be u32 to match this function, but doing so breaks sprite_draw
        gGameState.field_888_3 ^= gGameState.field_888_5;
        gGameState.oamCursor = (u16*)gGameState.oamBuffers[gGameState.field_888_3];
        var_r12 = gGameState.oamCursor;
        var_r2 = (u16*)gGameState.oamBuffers[gGameState.field_888_3 ^ gGameState.field_888_5];
        for (var_r5 = 0x80; var_r5 != 0;) {
            *(u32*)var_r12 = 0x200;
            var_r12[2] = 0;
            var_r12[3] = var_r2[3];
            var_r5 -= 1;
            var_r12 += 4;
            var_r2 += 4;
        }
    }

    if ((gUnk_03000D0C == 0) && !gGameState.field_78_14) {
        sub_8018818();
    }
}

void sub_8018080(void) {
    sub_801A2A0();
    if (!gGameState.field_88C_1) {
        sub_80196BC();
    }

    sub_80187A8();
    if (!gGameState.field_888_6) {
        DmaCopy32(3, gGameState.oamBuffers[gGameState.field_888_3 ^ gGameState.field_888_5], OAM,
                  OAM_SIZE);
    } else {
        IWRAM_COPY(gGameState.oamBuffers[gGameState.field_888_3 ^ gGameState.field_888_5], (void*)OAM,
                   OAM_SIZE);
    }

    sub_8018170();
    sub_801859C();
    gGameState.field_8C4();
    sub_8019694();
    gGameState.field_8C1 += 1;
    gGameState.gap20 += 1;

    REG_IME = 0;
    INTR_CHECK |= 1;
    REG_IME = 1;
}

void sub_8018170(void) {
    u8* var_r5;
    u8* var_r6;
    u32 var_r4;

    if (gGameState.field_884 != 0) {
        var_r4 = ((gGameState.field_0 << 0x10) | gGameState.field_2) & gGameState.field_884;
        if (!gGameState.field_888_6) {
            var_r6 = (u8*)BUFFER_BG_PLTT;
            var_r5 = (u8*)PLTT;
            while (var_r4 != 0) {
                if (var_r4 & 1) {
                    DmaCopy32(3, var_r6, var_r5, 0x20);
                }
                var_r6 += 0x20;
                var_r5 += 0x20;
                var_r4 >>= 1;
            }
        } else {
            var_r6 = (u8*)BUFFER_BG_PLTT;
            var_r5 = (u8*)PLTT;
            while (var_r4 != 0) {
                if (var_r4 & 1) {
                    CpuFastSet(var_r6, var_r5, 8);
                }
                var_r6 += 0x20;
                var_r5 += 0x20;
                var_r4 >>= 1;
            }
        }

        gGameState.field_2 = 0;
        gGameState.field_0 = 0;
    }
}

// (64.35%) https://decomp.me/scratch/15cYn
s32 sub_8018218(void* arg0, void* arg1, u32 arg2, s32 arg3, s32 arg4) {
    u32 sp0;
    s32 var_r1;
    s32 var_r1_2;
    s32 var_r1_3;
    struct GameState_4* var_r3;
    u32 var_r0;
    u32 var_r0_2;
    u8 temp_r2;
    void* temp_r0;

    if (arg4 == 2) {
        if (arg3 == 0x20) {
            if (gGameState.field_888_6) {
                // (dword_3001034 + (loc_8198154 - loc_81980D8))(arg0, arg1, arg2);
            } else {
                // (void *)0x040000D4->unk0 = arg0;
                // (void *)0x040000D4->unk4 = arg1;
                // var_r0 = arg2 >> 2;
                // var_r1 = 0x84000000;
                // (void *)0x040000D4->unk8 = (s32) (var_r0 | var_r1);
            }
        } else if (gGameState.field_888_6) {
            CpuSet(arg0, arg1, (u32)(arg2 << 0xA) >> 0xB);
        } else {
            // (void *)0x040000D4->unk0 = arg0;
            // (void *)0x040000D4->unk4 = arg1;
            // var_r0 = arg2 >> 1;
            // var_r1 = 0x80000000;
            // (void *)0x040000D4->unk8 = (s32) (var_r0 | var_r1);
        }
        goto block_22;
    }
    REG_IME = 0;
    var_r3 = gGameState.field_4;
    var_r1_2 = 0x80;
    sp0 = arg2 >> 2;
loop_10:
    temp_r0 = var_r3->field_4;
    if (temp_r0 != NULL) {
        if (temp_r0 == arg1) {
            goto block_14;
        }
        var_r1_2 -= 1;
        var_r3 += 0x10;
        if (var_r1_2 == 0) {
            REG_IME = 1;
            return 0;
        }
        goto loop_10;
    }
    gGameState.field_8 += 1;
block_14:
    var_r3->field_0 = arg0;
    var_r3->field_4 = arg1;
    // var_r3->unk8 = (s32) ((var_r3->unk8 & 0xFFF80000) | (0x7FFFF & arg2));
    // temp_r2 = -9 & var_r3->unkA;
    // var_r3->unkA = temp_r2;
    var_r1_3 = 0;
    if (arg3 == 0x20) {
        var_r1_3 = 1;
    }
    // var_r3->unkA = (u8) ((((temp_r2 & ~0x10) | ((var_r1_3 & 1) * 0x10)) & ~0x20) | ((arg4 & 1) <<
    // 5));
    if (arg3 == 0x20) {
        var_r0_2 = 0x84000000 | sp0;
    } else {
        var_r0_2 = 0x80000000 | (arg2 >> 1);
    }
    var_r3->field_C = var_r0_2;
    REG_IME = 1;
block_22:
    return 1;
}

// (49.14%) https://decomp.me/scratch/WJF1N
s32 sub_80183A4(s32 arg0, void* arg1, u32 arg2, s32 arg3, s32 arg4) {
    s16 sp0;
    s32 var_r0;
    s32 var_r1;
    struct GameState_4* var_r2;
    u32 var_r0_2;
    u8 temp_r1;
    void* temp_r0;

    if (arg4 == 2) {
        if (arg3 == 0x20) {
            dword_3001034(arg0, arg1, arg2);
        } else if (gGameState.field_888_6) {
            // sp0 = (s16) arg0;
            // CpuSet(&sp0, arg1, ((u32) (arg2 << 0xA) >> 0xB) | 0x01000000);
            CpuFill16(arg0, arg1, arg2);
        } else {
            // sp0 = (s16) arg0;
            // (void *)0x040000D4->unk0 = &sp0;
            // (void *)0x040000D4->unk4 = arg1;
            // (void *)0x040000D4->unk8 = (s32) (((u32) arg2 >> 1) | 0x81000000);
            DmaFill16(3, arg0, arg1, arg2);
        }
    } else {
        REG_IME = 0;
        var_r2 = gGameState.field_4;
        var_r1 = 0x80;
        // loop_7:
        // temp_r0 = var_r2->field_4;
        while (var_r2->field_4 != NULL) {
            if (var_r2->field_4 == arg1) {
                goto block_11;
            }
            var_r1 -= 1;
            var_r2 += 1;
            if (var_r1 == 0) {
                REG_IME = 1;
                return 0;
            }
            // goto loop_7;
        }
        gGameState.field_8 += 1;
    block_11:
        var_r2->field_0 = (void*)arg0;
        var_r2->field_4 = arg1;
        // var_r2->unk8 = (s32) ((var_r2->unk8 & 0xFFF80000) | (0x7FFFF & arg2));
        var_r2->field_8_0 = arg2;
        // temp_r1 = var_r2->unkA | 8;
        // var_r2->unkA = temp_r1;
        var_r2->field_A_3 = 1;
        if (arg3 == 0x20) {
            var_r2->field_A_4 = 1;
        } else {
            var_r2->field_A_4 = 0;
        }
        // var_r2->unkA = (u8) ((((temp_r1 & ~0x10) | ((var_r0 & 1) * 0x10)) & ~0x20) | ((arg4 & 1) <<
        // 5)); var_r2->field_A_4 = var_r0;
        var_r2->field_A_5 = arg4;
        if (arg3 == 0x20) {
            var_r2->field_C = 0x85000000 | ((u32)arg2 >> 2);
        } else {
            var_r2->field_C = 0x81000000 | ((u32)arg2 >> 1);
        }
        // var_r2->field_C = var_r0_2;
        REG_IME = 1;
    }
    return 1;
}

// (98.90%) https://decomp.me/scratch/lk4Xf
s32 sub_80184F4(struct GameState_4* arg0) {
    s32 var_r3;
    s32 var_r4;
    struct GameState_4* temp_r0;
    struct GameState_4* temp_r1;

    var_r3 = 0;
    var_r4 = 0;
    while (var_r3 < gGameState.field_8) {
        if (gGameState.field_4[var_r4].field_4 == arg0) {
            REG_IME = 0;
            while (var_r3 < (gGameState.field_8 - 1)) {
                temp_r1 = &gGameState.field_4[var_r4];
                temp_r0 = &gGameState.field_4[var_r3 + 1];
                *temp_r1 = *temp_r0;
                var_r4 += 1;
                var_r3 += 1;
            }
            gGameState.field_4[var_r4].field_0 = 0;
            gGameState.field_4[var_r4].field_4 = 0;
            gGameState.field_8 -= 1;
            REG_IME = 1;
            return 1;
        }

        var_r4 += 1;
        var_r3 += 1;
    }

    return 0;
}

void sub_801859C(void) {
    s32 var_r3;
    s32 var_r9;
    struct GameState_4* var_r2;
    struct GameState_4* var_r4;
    u32 var_r2_2;
    u32 var_r5;
    u32 var_r6;

    if (!gGameState.field_888_6) {
        var_r4 = gGameState.field_4;
        var_r6 = gGameState.field_8;
        while (var_r6 != 0) {
            if (((REG_DISPSTAT ^ 1) & 1))
                break;

            if (!var_r4->field_A_3) {
                DmaSet(3, var_r4->field_0, var_r4->field_4, var_r4->field_C);
            } else if (var_r4->field_A_4) {
                dword_3001034((s32)var_r4->field_0, var_r4->field_4, var_r4->field_8_0);
            } else {
                vu16 sp0 = (vu16)var_r4->field_0;
                DmaSet(3, &sp0, var_r4->field_4, var_r4->field_C);
            }

            if (!var_r4->field_A_5) {
                var_r4->field_4 = 0;
            }
            var_r6 -= 1;
            var_r4 += 1;
        }
    } else {
        var_r4 = gGameState.field_4;
        var_r5 = gGameState.field_8;
        while ((var_r5 != 0)) {
            if ((REG_DISPSTAT ^ 1) & 1)
                break;

            if (!var_r4->field_A_3) {
                if (var_r4->field_A_4) {
                    IWRAM_COPY(var_r4->field_0, var_r4->field_4, var_r4->field_8_0);
                } else {
                    CpuSet(var_r4->field_0, var_r4->field_4, var_r4->field_8_0 >> 1);
                }
            } else if (var_r4->field_A_4) {
                dword_3001034((s32)var_r4->field_0, var_r4->field_4, var_r4->field_8_0);
            } else {
                CpuFill16(var_r4->field_0, var_r4->field_4, var_r4->field_8_0);
            }

            if ((var_r4->field_A_5) == 0) {
                var_r4->field_4 = 0;
            }
            var_r5 -= 1;
            var_r4 += 1;
        }
    }

    var_r9 = 0;
    var_r4 = gGameState.field_4;
    while (var_r9 < (gGameState.field_8 - 1)) {
        if (var_r4->field_4 == NULL) {
            var_r3 = var_r9;
            var_r2 = var_r4;
            while (var_r3 < gGameState.field_8) {
                if (var_r2->field_4 != NULL) {
                    *var_r4 = *var_r2;
                    var_r2->field_4 = NULL;
                    break;
                }
                var_r3 += 1;
                var_r2 += 1;
            }

            if (var_r3 == gGameState.field_8) {
                break;
            }
        }
        var_r9 += 1;
        var_r4 += 1;
    }

    var_r2_2 = 0;
    while (gGameState.field_4[var_r2_2].field_4 != NULL) {
        var_r2_2 += 1;
    }
    gGameState.field_8 = var_r2_2;
}

void sub_80187A8(void) {
    u32* src = (u32*)BUFFER_REG_BASE;
    u32* dst = (u32*)REG_BASE;

    *(u16*)dst++ = *(u16*)src++; // DISPCNT
    *(u16*)dst++ = *(u16*)src++; // undocumented
    *dst++ = *src++;             // DISPSTAT and VCOUNT
    *dst++ = *src++;             // BG0CNT and BG1CNT
    *dst++ = *src++;             // BG2CNT and BG3CNT
    *dst++ = *src++;             // BG0HOFS and BG0VOFS
    *dst++ = *src++;             // BG1HOFS and BG1VOFS
    *dst++ = *src++;             // BG2HOFS and BG2VOFS
    *dst++ = *src++;             // BG3HOFS and BG3VOFS
    *dst++ = *src++;             // BG2PA and BG2PB
    *dst++ = *src++;             // BG2PC and BG2PD
    *dst++ = *src++;             // BG2X
    *dst++ = *src++;             // BG2Y
    *dst++ = *src++;             // BG3PA and BG3PB
    *dst++ = *src++;             // BG3PC and BG3PD
    *dst++ = *src++;             // BG3X
    *dst++ = *src++;             // BG3Y
    *dst++ = *src++;             // WIN0H and WIN1H
    *dst++ = *src++;             // WIN0V and WIN1V
    *(u16*)dst++ = *(u16*)src++; // WININ
    *dst++ = *src++;             // WINOUT and MOSAIC
    *(u16*)dst++ = *(u16*)src++; // unused
}

void sub_8018818(void) {
    u8 sp0[4];
    s32 var_r6;
    u16 temp_r1;

    temp_r1 = gGameState.rawInput.held & gGameState.enabledKeys;
    sp0[0] = (temp_r1 >> 0x6) & 1;
    sp0[1] = (temp_r1 >> 0x4) & 1;
    sp0[2] = (temp_r1 >> 0x7) & 1;
    sp0[3] = (temp_r1 >> 0x5) & 1;

    for (var_r6 = 0; var_r6 < gGameState.field_78_10; var_r6++) {
        u32 tmp = sp0[0];
        sp0[0] = sp0[3];
        sp0[3] = sp0[2];
        sp0[2] = sp0[1];
        sp0[1] = tmp;
    }

    if (gGameState.field_78_12) {
        u32 tmp = sp0[0];
        sp0[0] = sp0[2];
        sp0[2] = tmp;
    }

    if (gGameState.field_78_13) {
        u32 tmp = sp0[1];
        sp0[1] = sp0[3];
        sp0[3] = tmp;
    }

    temp_r1 &= 0xFF0F;
    temp_r1 |= ((sp0[0] << 6) | (sp0[1] << 4) | (sp0[2] << 7) | (sp0[3] << 5));
    gGameState.input.held &= ~gGameState.field_7C;
    sub_8018920(temp_r1 | gGameState.field_7A | gGameState.field_7C, 1);
    gGameState.field_7C = 0;
}

struct Unk_0839EC6C {
    u16 unk0;
    u16 unk2;
};
extern struct Unk_0839EC6C gUnk_0839EC6C[];

void sub_8018920(u16 arg0, u32 arg1) {
    struct Unk_0839EC6C* var_r6;
    struct KeyInput* input;
    u16 temp_r1;
    u16 temp_r7;
    u16 var_r4;
    u32 temp_r5;
    u32 var_r12;
    u8* var_r3;
    u32 temp_r1_2;
    u32 temp_r1_3;

    input =
        &(&gGameState.rawInput)[arg1]; // TODO: rawInput and input likely combined into an array of [4]
    temp_r5 = arg0 & KEYS_MASK;
    temp_r1 = input->held;
    input->pressed = temp_r5 & ~temp_r1;
    input->released = temp_r1 & ~temp_r5;
    var_r4 = 0;
    temp_r7 = input->held;

    // TODO: can almost get rid of the pointers, but causes an increment mismatch
    var_r12 = 0;
    var_r3 = input->repeatTimers;
    var_r6 = gUnk_0839EC6C;
    while (var_r12 < 8) {
        temp_r1_2 = var_r6->unk0 & temp_r5;
        if (temp_r1_2 != 0) {
            if (!(temp_r7 & temp_r1_2)) {
                var_r4 |= temp_r1_2;
                var_r3[0] = input->repeatDelay;
            } else {
                var_r3[0] -= 1;
                if (var_r3[0] == 0) {
                    var_r4 |= temp_r1_2;
                    var_r3[0] = input->repeatInterval;
                }
            }
        } else {
            var_r3[0] = 0;
        }

        temp_r1_3 = var_r6->unk2 & temp_r5;
        if (temp_r1_3 != 0) {
            if (!(temp_r7 & temp_r1_3)) {
                var_r4 |= temp_r1_3;
                var_r3[1] = input->repeatDelay;
            } else {
                var_r3[1] -= 1;
                if (var_r3[1] == 0) {
                    var_r4 |= temp_r1_3;
                    var_r3[1] = input->repeatInterval;
                }
            }
        } else {
            var_r3[1] = 0;
        }

        var_r3 += 2;
        var_r6 += 1;
        var_r12 += 2;
    }

    input->repeated = var_r4;
    input->held = temp_r5;
}

void reset_game_80189C4(void) {
    gGameState.field_888_0 = 1;
    DmaStop(0);
    DmaStop(1);
    DmaStop(2);
    DmaStop(3);
    SoftResetRom(0xFC);
}

void nullsub_17(void) {
    return;
}

void sub_8018A4C(s32 playTime) {
    gGameState.playTime = playTime;
    gGameState.field_889_0 = 1;
}

void sub_8018A68(void) {
    u16 dispcnt_bak = BUFFER_REG_DISPCNT;
    REG_DISPCNT = DISPCNT_FORCED_BLANK;
    BUFFER_REG_DISPCNT = REG_DISPCNT;
    REG_KEYCNT = KEY_AND_INTR | L_BUTTON | R_BUTTON | SELECT_BUTTON;

    REG_IME = 0;
    u16 ie_bak = REG_IE;
    REG_IE = INTR_FLAG_KEYPAD | INTR_FLAG_GAMEPAK;
    REG_IF = 0;
    REG_IME = 1;

    SoundBiasReset();
    asm("svc 3"); // Stop
    SoundBiasSet();

    REG_IME = 0;
    REG_IE = ie_bak;
    REG_IME = 1;
    BUFFER_REG_DISPCNT = dispcnt_bak;
    VBlankIntrWait();
}

void sub_8018AEC(void) {
    u16* p = (u16*)&gGameState.oamBuffers[gGameState.field_888_3][0];
    s32 i;

    for (i = 0x20; i != 0;) {
        p[3] = 0x100;  // pa
        p[7] = 0;      // pb
        p[11] = 0;     // pc
        p[15] = 0x100; // pd
        i--;
        p += 16;
    }
}

void nullsub_16() {
    return;
}

void runtime_install_interrupt_callback(s32 arg0, void (*arg1)(void)) {
    if (arg1 == NULL) {
        arg1 = nullsub_16;
    }

    REG_IME = 0;

    if (arg0 == 2) {
        gGameState.field_8C4 = arg1;
    } else {
        gIntrTable[arg0] = arg1;
    }

    REG_IME = 1;
}
