#include "global.h"
#include "common.h"
#include "background_task.h"
#include "decompress.h"
#include "game_boy_player.h"
#include "game_mode.h"
#include "heap.h"
#include "main.h"
#include "multi_sio.h"
#include "system_screens.h"
#include "title_screen.h"
#include "random.h"
#include "music_player.h"
#include "menu/text081233B4.h"

struct Unk_0839EC6C {
    u16 unk0;
    u16 unk2;
};
// Keys whose repeat timers sub_8018920 updates, two at a time.
struct Unk_0839EC6C gUnk_0839EC6C[] = {
    { DPAD_UP | DPAD_DOWN, DPAD_RIGHT | DPAD_LEFT },
    { A_BUTTON, B_BUTTON },
    { START_BUTTON, SELECT_BUTTON },
    { L_BUTTON, R_BUTTON },
};

#define IWRAM_COPY ((void (*)(void*, void*, int))((u8*)dword_3001034 + (loc_8198154 - loc_81980D8)))

extern u8 gIntrMainBuf[0x300];

void AgbMain(void) {
    s32 var_r7;
    u64* var_r6;

    REG_WAITCNT = WAITCNT_PREFETCH_ENABLE | WAITCNT_WS0_S_1 | WAITCNT_WS0_N_3;
    if (stru_203FFF8.field_7_0 == 1) {
        sub_81DD76C();
    }

    REG_SOUNDCNT_L = 0;
    REG_SOUNDCNT_H &=
        ~(SOUND_A_LEFT_OUTPUT | SOUND_A_RIGHT_OUTPUT | SOUND_B_LEFT_OUTPUT | SOUND_B_RIGHT_OUTPUT);
    RegisterRamReset(RESET_ALL & ~(RESET_EWRAM | RESET_IWRAM));
    REG_WAITCNT = WAITCNT_PREFETCH_ENABLE | WAITCNT_WS0_S_1 | WAITCNT_WS0_N_3;

    CpuFill32(0, (void*)IWRAM_START, (u32)gIwramHeapEnd - 0x200 - IWRAM_START);
    CpuFill32(0, (void*)EWRAM_START, EWRAM_END - 8 - EWRAM_START);
    gGameState.isGameBoyPlayer = stru_203FFF8.field_7_7;
    gGameState.field_88A_5 = 0;

    REG_IME = 0;
    REG_IE = INTR_FLAG_GAMEPAK;
    REG_IME = 1;
    REG_DISPCNT = DISPCNT_FORCED_BLANK | DISPCNT_MODE_0;
    BUFFER_REG_DISPCNT = DISPCNT_FORCED_BLANK | DISPCNT_MODE_0;

    CpuFill32(InterruptStub, gIntrTable, sizeof(gIntrTable));
    CpuCopy16(&IntrMain, &gIntrMainBuf, sizeof(gIntrMainBuf));
    gIntrTable[INTERRUPT_VBLANK] = &VBlankIntrMain;
    gGameState.vBlankFunc = &InterruptStub;
    INTR_VECTOR = &gIntrMainBuf;

    heap_init();
    gGameState.field_4 =
        (struct GameState_4*)operator new[](128 * sizeof(struct GameState_4), 1, "VBCP", 0);
    CpuFill32(0, gGameState.field_4, 128 * sizeof(struct GameState_4));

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
        gGameState.field_8C8 =
            (void (*)()) operator new[]((u32)&word_8198504 - (u32)&loc_8198220, 0, "MATH", 0);
    }
    sub_8199498(gGameState.field_8C8);

    if (gGameState.field_8CC == NULL) {
        // TODO: second loc_8198220 symbol create here, what did devs originally do
        gGameState.field_8CC =
            (void (*)()) operator new[]((u32)&loc_8198220_2 - (u32)&loc_81980D8, 0, "CLEA", 0);
    }
    copy_callarm_fill_memory(gGameState.field_8CC);

    if (gGameState.random == NULL) {
        gGameState.random = (struct Random*)operator new[](sizeof(struct Random), 1, "RAND", 0);
    }
    init_genrand(gGameState.random, 0x49895963);

    gGameState.field_88A_2 = Class_81233B4::sub_81233B4();
    stru_203FFF8.field_6_7 = 0;
    if (gGameState.field_88A_2 && (stru_203FFF8.field_7_0 == 2)) {
        stru_203FFF8.field_6_7 = sub_8057568();
    }

    MusicPlayerInit();
    initBackgroundTask();
    initDecompressJobs();
    REG_IME = 0;
    BUFFER_REG_DISPSTAT |= 8;
    REG_IE |= 1;
    REG_IF |= 1;
    REG_IME = 1;
    BUFFER_REG_SOUNDCNT_L = 0x7FFF;
    ;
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
            new (0, "MBER", 0) MarioBrosSaveError(8, "OPEN");
        } else {
            new (0, "OPEN", 0) TitleScreen(8, "OPEN", 2);
        }
    } else {
        new (0, "GBS ", 0) GameBoyPlayerLogo(1, "GBS ", &GameMode::sub_801B034);
    }

    while (1) {
        Process::executeAll();
        runBackgroundTaskFromThumb();
        sub_8017E34();
    }
}

void sub_8017E34(void) {
    u32 resetInput;
    s32 i;
    u16* pOamCursor;
    u16* pOamBuf;

    updateRumble();
    MusicPlayerUpdateVolume();
    if (gGameState.field_88A_3) {
        resetInput = gGameState.rawInput.held & (SELECT_BUTTON | START_BUTTON | A_BUTTON | B_BUTTON);
        if (resetInput == (SELECT_BUTTON | START_BUTTON | A_BUTTON | B_BUTTON)) {
            resetInput &= gGameState.rawInput.pressed;
            if (resetInput) {
                reset_game_80189C4();
            }
        }
    }

    if (gGameState.field_88A_4 && gGameState.field_88A_5) {
        if (gGameState.field_88A_7) {
            if (!(gGameState.rawInput.held & (SELECT_BUTTON | L_BUTTON | R_BUTTON))) {
                gGameState.field_88A_7 = 0;
            }
        } else if (gGameState.field_88A_6) {
            if (gGameState.rawInput.held & ~(SELECT_BUTTON | L_BUTTON | R_BUTTON)) {
                gGameState.field_88A_6 = 0;
            } else if (!(gGameState.rawInput.held & (SELECT_BUTTON | L_BUTTON | R_BUTTON))) {
                gGameState.field_88A_6 = 0;
                sub_8018A68();
                gGameState.field_88A_7 = 1;
            }
        } else {
            if ((gGameState.rawInput.held & (SELECT_BUTTON | L_BUTTON | R_BUTTON))
                == (SELECT_BUTTON | L_BUTTON | R_BUTTON)) {
                gGameState.field_88A_6 = 1;
            }
        }
    }

    if (!gGameState.field_888_7) {
        if (gBackgroundTaskSuspended == 0) {
            VBlankIntrWait();
        }
    } else {
        IntrWait(1, INTR_FLAG_SERIAL);
    }

    gGameState.field_8C1 = 0;
    MultiSioMain();
    gGameState.randomSeed += 1;
    if (gGameState.playTime < 0xFFFFFFFF) {
        gGameState.playTime += gGameState.field_889_0;
    }

    if (++gGameState.field_889_1 >= gGameState.field_889_5) {
        sub_8018920(~REG_KEYINPUT, 0);
        gGameState.field_889_1 = 0;
    }

    if (!gGameState.field_888_4) {
        gGameState.field_888_3 ^= gGameState.field_888_5;
        gGameState.oamCursor = (u16*)gGameState.oamBuffers[gGameState.field_888_3];
        pOamCursor = gGameState.oamCursor;
        pOamBuf = (u16*)gGameState.oamBuffers[gGameState.field_888_3 ^ gGameState.field_888_5];
        for (i = 0x80; i != 0;) {
            *(u32*)pOamCursor = 0x200;
            pOamCursor[2] = 0;
            pOamCursor[3] = pOamBuf[3];
            i -= 1;
            pOamCursor += 4;
            pOamBuf += 4;
        }
    }

    if ((gMultiSioArea == NULL) && !gGameState.field_78_14) {
        sub_8018818();
    }
}

void VBlankIntrMain(void) {
    MultiSioVBlank();
    if (!gGameState.field_88C_1) {
        MusicPlayerVCount();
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
    gGameState.vBlankFunc();
    MusicPlayerVBlank();
    gGameState.field_8C1 += 1;
    gGameState.gap20 += 1;

    REG_IME = 0;
    INTR_CHECK |= INTR_FLAG_VBLANK;
    REG_IME = 1;
}

void sub_8018170(void) {
    u8* dest;
    u8* src;
    u32 var_r4;

    if (gGameState.field_884 != 0) {
        var_r4 = ((gGameState.field_0 << 0x10) | gGameState.field_2) & gGameState.field_884;
        if (!gGameState.field_888_6) {
            src = (u8*)BUFFER_BG_PLTT;
            dest = (u8*)PLTT;
            while (var_r4 != 0) {
                if (var_r4 & 1) {
                    DmaCopy32(3, src, dest, 0x20);
                }
                src += 0x20;
                dest += 0x20;
                var_r4 >>= 1;
            }
        } else {
            src = (u8*)BUFFER_BG_PLTT;
            dest = (u8*)PLTT;
            while (var_r4 != 0) {
                if (var_r4 & 1) {
                    CpuFastCopy(src, dest, 0x20);
                }
                src += 0x20;
                dest += 0x20;
                var_r4 >>= 1;
            }
        }

        gGameState.field_2 = 0;
        gGameState.field_0 = 0;
    }
}

int sub_8018218(void* src, void* dest, size_t size, int bits, int mode) {
    struct GameState_4* entry;
    s32 count;

    if (mode == 2) {
        if (bits == 32) {
            if (gGameState.field_888_6) {
                IWRAM_COPY(src, dest, size);
            } else {
                DmaCopy32(3, src, dest, size);
            }
        } else {
            if (gGameState.field_888_6) {
                CpuCopy16(src, dest, size);
            } else {
                DmaCopy16(3, src, dest, size);
            }
        }
    } else {
        REG_IME = 0;
        entry = gGameState.field_4;
        for (count = 128; count != 0; count--, entry++) {
            if (entry->dest != NULL) {
                if (entry->dest != dest) {
                    continue;
                }
            } else {
                gGameState.field_8++;
            }
            entry->src = src;
            entry->dest = dest;
            entry->size = size;
            entry->fill = 0;
            entry->transfer32bits = bits == 32;
            entry->field_A_5 = mode;
            if (bits == 32) {
                entry->control = (DMA_ENABLE | DMA_START_NOW | DMA_32BIT | DMA_SRC_INC | DMA_DEST_INC)
                                     << 16
                                 | size / 4;
            } else {
                entry->control = (DMA_ENABLE | DMA_START_NOW | DMA_16BIT | DMA_SRC_INC | DMA_DEST_INC)
                                     << 16
                                 | size / 2;
            }
            REG_IME = 1;
            return 1;
        }
        REG_IME = 1;
        return 0;
    }
    return 1;
}

int sub_80183A4(int value, void* dest, size_t size, int bits, int mode) {
    struct GameState_4* entry;
    s32 count;

    if (mode == 2) {
        if (bits == 32) {
            dword_3001034(value, dest, size);
        } else {
            if (gGameState.field_888_6) {
                CpuFill16(value, dest, size);
            } else {
                DmaFill16(3, value, dest, size);
            }
        }
    } else {
        REG_IME = 0;
        entry = gGameState.field_4;
        for (count = 128; count != 0; count--, entry++) {
            if (entry->dest != NULL) {
                if (entry->dest != dest) {
                    continue;
                }
            } else {
                gGameState.field_8++;
            }
            entry->src = (void*)value;
            entry->dest = dest;
            entry->size = size;
            entry->fill = 1;
            entry->transfer32bits = bits == 32;
            entry->field_A_5 = mode;
            if (bits == 32) {
                entry->control = (DMA_ENABLE | DMA_START_NOW | DMA_32BIT | DMA_SRC_FIXED | DMA_DEST_INC)
                                     << 16
                                 | size / 4;
            } else {
                entry->control = (DMA_ENABLE | DMA_START_NOW | DMA_16BIT | DMA_SRC_FIXED | DMA_DEST_INC)
                                     << 16
                                 | size / 2;
            }
            REG_IME = 1;
            return 1;
        }
        REG_IME = 1;
        return 0;
    }
    return 1;
}

int sub_80184F4(void* dest) {
    s32 var_r3;
    s32 var_r4;

    for (var_r3 = 0; var_r3 < gGameState.field_8; var_r3++) {
        if (gGameState.field_4[var_r3].dest == dest) {
            REG_IME = 0;
            for (var_r4 = var_r3 + 1; var_r3 < (gGameState.field_8 - 1); var_r4++) {
                gGameState.field_4[var_r3] = gGameState.field_4[var_r4];
                var_r3++;
            }
            gGameState.field_4[var_r3].src = 0;
            gGameState.field_4[var_r3].dest = 0;
            gGameState.field_8 -= 1;
            REG_IME = 1;
            return 1;
        }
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
            if (!(REG_DISPSTAT & DISPSTAT_VBLANK))
                break;

            if (!var_r4->fill) {
                DmaSet(3, var_r4->src, var_r4->dest, var_r4->control);
            } else {
                if (var_r4->transfer32bits) {
                    dword_3001034((s32)var_r4->src, var_r4->dest, var_r4->size);
                } else {
                    vu16 sp0 = (vu16)var_r4->src;
                    DmaSet(3, &sp0, var_r4->dest, var_r4->control);
                }
            }

            if (var_r4->field_A_5 == 0) {
                var_r4->dest = NULL;
            }
            var_r6 -= 1;
            var_r4 += 1;
        }
    } else {
        var_r4 = gGameState.field_4;
        var_r5 = gGameState.field_8;
        while (var_r5 != 0) {
            if (!(REG_DISPSTAT & DISPSTAT_VBLANK))
                break;

            if (!var_r4->fill) {
                if (var_r4->transfer32bits) {
                    IWRAM_COPY(var_r4->src, var_r4->dest, var_r4->size);
                } else {
                    CpuCopy16(var_r4->src, var_r4->dest, var_r4->size);
                }
            } else {
                if (var_r4->transfer32bits) {
                    dword_3001034((s32)var_r4->src, var_r4->dest, var_r4->size);
                } else {
                    CpuFill16(var_r4->src, var_r4->dest, var_r4->size);
                }
            }

            if (var_r4->field_A_5 == 0) {
                var_r4->dest = NULL;
            }
            var_r5 -= 1;
            var_r4 += 1;
        }
    }

    var_r9 = 0;
    var_r4 = gGameState.field_4;
    while (var_r9 < (gGameState.field_8 - 1)) {
        if (var_r4->dest == NULL) {
            var_r3 = var_r9;
            var_r2 = var_r4;
            while (var_r3 < gGameState.field_8) {
                if (var_r2->dest != NULL) {
                    *var_r4 = *var_r2;
                    var_r2->dest = NULL;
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
    while (gGameState.field_4[var_r2_2].dest != NULL) {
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
    sp0[0] = (temp_r1 & DPAD_UP) != 0;
    sp0[1] = (temp_r1 & DPAD_RIGHT) != 0;
    sp0[2] = (temp_r1 & DPAD_DOWN) != 0;
    sp0[3] = (temp_r1 & DPAD_LEFT) != 0;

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

    temp_r1 &= ~DPAD_ANY;
    temp_r1 |=
        ((sp0[0] * DPAD_UP) | (sp0[1] * DPAD_RIGHT) | (sp0[2] * DPAD_DOWN) | (sp0[3] * DPAD_LEFT));
    gGameState.input.held &= ~gGameState.field_7C;
    sub_8018920(temp_r1 | gGameState.field_7A | gGameState.field_7C, 1);
    gGameState.field_7C = 0;
}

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
    SoftResetRom(RESET_ALL & ~(RESET_EWRAM | RESET_IWRAM));
}

void nullsub_17(void) {
    return;
}

void sub_8018A4C(u32 playTime) {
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

void InterruptStub(void) {
    return;
}

void runtime_install_interrupt_callback(s32 intrIdx, void (*intrFunc)(void)) {
    if (intrFunc == NULL) {
        intrFunc = InterruptStub;
    }

    REG_IME = 0;

    if (intrIdx == INTERRUPT_VBLANK) {
        gGameState.vBlankFunc = intrFunc;
    } else {
        gIntrTable[intrIdx] = intrFunc;
    }

    REG_IME = 1;
}
