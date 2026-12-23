#include "global.h"
#include "common.h"
#include "heap.h"
#include "game_mode.h"
#include "music_player.h"

extern "C" {
#include "gba/eeprom.h"
}

char* off_83C07A4 = "MALRPG";

static inline int calcChecksum(u8* data, u16 size) {
    int sum = 0;
    int i;

    for (i = 0; i < size; i++) {
        sum += data[i];
    }
    return sum;
}

u8 sub_81233B4(void) {
    vu16 ie;
    //! Possible fake match: an unused array that only reserves the stack slot at sp+4
    u8 unused[4];
    struct EeprStruct1* save;
    struct struc_203FFF8* score;
    u16* data;
    int tries;
    int i;

    if (EEPROMConfigure(64) != 0) {
        return 0;
    }
    if (dword_3000FFC != NULL) {
        return 0;
    }

    dword_3000FFC = (struct EeprStruct1*)new (1, "EEPR", 1) u8[0x2000];
    ie = REG_IE;
    REG_IME = 0;
    REG_IE = 0;
    data = (u16*)dword_3000FFC;
    for (i = 0; i < gEEPROMConfig->size; i++) {
        for (tries = 0; tries < 5; tries++) {
            if (EEPROMRead(i, data) == 0) {
                break;
            }
        }
        if (tries == 5) {
            break;
        }
        data += 4;
    }

    save = dword_3000FFC;
    for (i = 0; i < 6; i++) {
        if (save->name[i] != off_83C07A4[i]) {
            save->field_7 |= 1;
            save->name[i] = off_83C07A4[i];
        }
    }

    for (i = 0; i < 3; i++) {
        if ((save->field_6 >> i) & 1) {
            if (save->slots[i].field_0 != i || save->slots[i].field_2 != 'A'
                || save->slots[i].field_3 != 'D'
                || save->slots[i].field_1
                       != (u8)calcChecksum((u8*)&save->slots[i].data, sizeof(save->slots[i].data))) {
                save->field_7 |= 1 << (i + 1);
            }
        } else {
            CpuFill32(0, &save->slots[i], sizeof(save->slots[i]));
        }
    }
    REG_IE = ie;

    if (save->field_7 & 1) {
        CpuFastFill(0, save, 0x2000);
        save->name[0] = 'M';
        save->name[1] = 'A';
        save->name[2] = 'L';
        save->name[3] = 'R';
        save->name[4] = 'P';
        save->name[5] = 'G';
        save->field_6 = 0;
        save->field_7 = 0;
        if (tries != 5) {
            sub_8123DC4(0, 8);
            sub_812454C();
        }
        score = sub_81251DC();
        score->field_0 = 20000;
        *(u32*)&score->field_4 = 3;
        if (tries == 5) {
            sub_8124740(score, 1);
        }
        gGameState.field_8C0 = 0;
        gGameState.field_88A_4 = 0;
        gGameState.rumbleEnabled = 0;
    } else {
        if (save->field_7 != 0) {
            for (i = 0; i < 3; i++) {
                if ((save->field_7 >> (i + 1)) & 1) {
                    save->field_6 &= ~(1 << i);
                    CpuFill32(0, &save->slots[i], sizeof(save->slots[i]));
                }
            }
        }
        score = sub_81251DC();
        if (((u8*)score)[7] != (u8)calcChecksum((u8*)score, 7)) {
            score->field_0 = 20000;
            *(u32*)&score->field_4 = 3;
        }
        if (save->field_F == (u8)calcChecksum((u8*)save + 8, 7)) {
            gGameState.field_8C0 = 0;
            gGameState.field_88A_4 = save->field_8_3;
            gGameState.rumbleEnabled = save->field_8_4;
        } else {
            gGameState.field_8C0 = 0;
            gGameState.field_88A_4 = 0;
            gGameState.rumbleEnabled = 0;
        }
    }
    save->field_7 = 0;

    if (tries == 5) {
        return 0;
    }
    return 1;
}

#define IWRAM_COPY ((void (*)(void*, void*, int))((u8*)dword_3001034 + (loc_8198154 - loc_81980D8)))

static inline u8 sub_81237B0(u8* arg0) {
    u8 flags = 0;

    if (MusicPlayerBgmPlaying(0) == 1) {
        flags = 1;
    }
    arg0[0] = gGameState.bgmSongId[0];
    MusicPlayerStopBgm(0);
    if (MusicPlayerBgmPlaying(1) == 1) {
        flags |= 2;
    }
    arg0[1] = gGameState.bgmSongId[1];
    MusicPlayerStopBgm(1);
    MusicPlayerDisableAudio();
    return flags;
}

static inline void sub_8123A7E(u8 flags) {
    if (flags != 0) {
        if (flags & 1) {
            MusicPlayerResumeBgm(0, 0xFF, 30);
        }
        if (flags & 2) {
            MusicPlayerResumeBgm(1, 0xFF, 30);
        }
    }
}

// Never called
//! Possible fake match: the unused second parameter is reused for the flags
u8 sub_812378C(int arg0, u8 flags, u8* arg2) {
    vu16 ie;
    struct EeprStruct1* save;
    u16* data;
    u16 result;
    int block;
    u16 size;
    int tries;
    int i;

    save = dword_3000FFC;
    ie = REG_IE;
    REG_IME = 0;
    REG_IE = 0;

    flags = sub_81237B0(arg2);

    save->name[0] = 'M';
    save->name[1] = 'A';
    save->name[2] = 'L';
    save->name[3] = 'R';
    save->name[4] = 'P';
    save->name[5] = 'G';
    save->field_7 = 0;

    if (arg0 != 1) {
        if (arg0 == 0) {
            GameMode::sub_801AF50();
            save->slots[stru_3000D40.slot].data.field_6EC = gGameState.playTime;
            IWRAM_COPY(dword_3000FF4, save->slots[stru_3000D40.slot].data.field_1C, 0x1BC);
        }
        save->field_6 |= 1 << stru_3000D40.slot;
        save->slots[stru_3000D40.slot].field_0 = stru_3000D40.slot;
        save->slots[stru_3000D40.slot].field_1 = calcChecksum(
            (u8*)&save->slots[stru_3000D40.slot].data, sizeof(save->slots[stru_3000D40.slot].data));
        save->slots[stru_3000D40.slot].field_2 = 'A';
        save->slots[stru_3000D40.slot].field_3 = 'D';
        for (i = 0; i < 4; i++) {
            save->slots[stru_3000D40.slot].field_6F4[i] = 0;
        }
    }

    block = 0;
    size = 8;
    for (tries = 0; tries < 5; tries++) {
        result = 0;
        data = (u16*)dword_3000FFC;
        for (i = 0; i < size / 8; i++) {
            result = EEPROMWrite1(block + i, data);
            if (result != 0) {
                break;
            }
            data += 4;
        }
        if (result == 0) {
            data = (u16*)dword_3000FFC;
            for (i = 0; i < size / 8; i++) {
                result = EEPROMCompare(block + i, data);
                if (result != 0) {
                    break;
                }
                data += 4;
            }
            if (result == 0) {
                break;
            }
        }
    }
    if (tries == 5) {
        sub_8123A7E(flags);
        REG_IE = ie;
        return 0;
    }

    block = stru_3000D40.slot * (sizeof(struct SaveSlot) / 8) + 2;
    size = sizeof(struct SaveSlot);
    for (tries = 0; tries < 5; tries++) {
        result = 0;
        data = (u16*)&dword_3000FFC->slots[stru_3000D40.slot];
        for (i = 0; i < size / 8; i++) {
            result = EEPROMWrite1(block + i, data);
            if (result != 0) {
                break;
            }
            data += 4;
        }
        if (result == 0) {
            data = (u16*)&dword_3000FFC->slots[stru_3000D40.slot];
            for (i = 0; i < size / 8; i++) {
                result = EEPROMCompare(block + i, data);
                if (result != 0) {
                    break;
                }
                data += 4;
            }
            if (result == 0) {
                break;
            }
        }
    }
    REG_IE = ie;
    if (tries == 5) {
        return 0;
    }
    return 1;
}

void sub_8123BA8(int arg0) {
    struct EeprStruct1* save = dword_3000FFC;
    int i;

    save->name[0] = 'M';
    save->name[1] = 'A';
    save->name[2] = 'L';
    save->name[3] = 'R';
    save->name[4] = 'P';
    save->name[5] = 'G';
    save->field_7 = 0;

    if (arg0 != 1) {
        if (arg0 == 0) {
            GameMode::sub_801AF50();
            save->slots[stru_3000D40.slot].data.field_6EC = gGameState.playTime;
            CpuCopy16(dword_3000FF4, save->slots[stru_3000D40.slot].data.field_1C, 0x1BC);
        }
        save->field_6 |= 1 << stru_3000D40.slot;
        save->slots[stru_3000D40.slot].field_0 = stru_3000D40.slot;
        save->slots[stru_3000D40.slot].field_1 = calcChecksum(
            (u8*)&save->slots[stru_3000D40.slot].data, sizeof(save->slots[stru_3000D40.slot].data));
        save->slots[stru_3000D40.slot].field_2 = 'A';
        save->slots[stru_3000D40.slot].field_3 = 'D';
        for (i = 0; i < 4; i++) {
            save->slots[stru_3000D40.slot].field_6F4[i] = 0;
        }
    } else {
        CpuFill32(0, &save->slots[stru_3000D40.slot], sizeof(save->slots[stru_3000D40.slot]));
        save->field_6 &= ~(arg0 << stru_3000D40.slot);
    }
}

//! The gotos are needed: with break instead, the loops are not unrolled like in the original
u16 sub_8123DC4(u16 block, u16 size) {
    vu16 ie;
    vu16 dispstat;
    u8 written = 0xFF;
    u8* data;
    int tries;

    if (block == 0) {
        size = 8;
    }

    ie = REG_IE;
    dispstat = REG_DISPSTAT;
    REG_IME = 0;
    REG_IE = 0;
    REG_DISPSTAT = 0;
    REG_DMA0CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_DMA1CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_DMA2CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_DMA3CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_TM0CNT_H &= ~TIMER_INTR_ENABLE;
    REG_TM1CNT_H &= ~TIMER_INTR_ENABLE;
    REG_TM2CNT_H &= ~TIMER_INTR_ENABLE;
    REG_TM3CNT_H &= ~TIMER_INTR_ENABLE;
    REG_KEYCNT &= ~0x4000;
    REG_JOYCNT &= ~0x40;
    REG_IF = ie;

    {
        int i;

        data = (u8*)dword_3000FFC + block * 8;
        for (i = 0; i < size / 8; i++) {
            for (tries = 0; tries < 5; tries++) {
                if (EEPROMWrite1(block + i, (u16*)data) == 0) {
                    break;
                }
            }
            if (tries == 5) {
                goto end;
            }
            data += 8;
            if (block + i + 1 == (stru_3000D40.slot + 1) * (sizeof(struct SaveSlot) / 8) + 2) {
                written = i + 1;
                break;
            }
        }
    }
    if (tries != 5) {
        int i;

        data = (u8*)dword_3000FFC + block * 8;
        for (i = 0; i < size / 8; i++) {
            for (tries = 0; tries < 5; tries++) {
                if (EEPROMCompare(block + i, (u16*)data) == 0) {
                    break;
                }
            }
            if (tries == 5) {
                goto end;
            }
            data += 8;
            if (block + i + 1 == (stru_3000D40.slot + 1) * (sizeof(struct SaveSlot) / 8) + 2) {
                break;
            }
        }
    }

end:
    REG_DISPSTAT = dispstat;
    REG_IME = 0;
    REG_IE = ie;
    REG_IF = ie;
    REG_IME = 1;

    if (tries == 5) {
        block = 0xFFFF;
    } else if (block == 0) {
        block = stru_3000D40.slot * (sizeof(struct SaveSlot) / 8) + 2;
    } else if (written != 0xFF) {
        block += written;
    } else {
        block += size / 8;
        if (block > 0x400) {
            block = 0x400;
        }
    }
    return block;
}

void sub_812418C(void) {
    struct EeprStruct1* save = dword_3000FFC;
    struct struc_203FFF8* score;

    CpuFastFill(0, save, 0x2000);
    save->name[0] = 'M';
    save->name[1] = 'A';
    save->name[2] = 'L';
    save->name[3] = 'R';
    save->name[4] = 'P';
    save->name[5] = 'G';
    save->field_6 = 0;
    save->field_7 = 0;
    save->field_8_0 = 0;
    save->field_8_3 = 0;
    save->field_8_4 = 0;
    save->field_8_5 = 0;
    save->field_F = calcChecksum((u8*)save + 8, 7);

    score = sub_81251DC();
    score->field_0 = 20000;
    *(u32*)&score->field_4 = 3;
    ((u8*)score)[7] = calcChecksum((u8*)score, 7);

    MusicPlayerStopBgm(0);
    MusicPlayerStopBgm(1);
    DmaStop(1);
    DmaStop(2);
}

// https://decomp.me/scratch/TODO
// Only differs in the write loop's entry test: the original folds i = 0 into it (cmp r1, #0; beq),
// mine compares the counter register (cmp sl, r1; bge). The permuter found nothing in 200k iterations.
#ifndef NONMATCHING
asm_unified(".include \"asm/nonmatching/sub_8124270.s\"");
#else
//! The gotos are needed: with break instead, the loops are not unrolled like in the original
u16 sub_8124270(u16 block, u16 size) {
    vu16 ie;
    vu16 dispstat;
    u8* data;
    int tries;

    ie = REG_IE;
    dispstat = REG_DISPSTAT;
    REG_IME = 0;
    REG_IE = 0;
    REG_IF = ie;
    REG_DISPSTAT = 0;
    REG_DMA0CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_DMA1CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_DMA2CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_DMA3CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_TM0CNT_H &= ~TIMER_INTR_ENABLE;
    REG_TM1CNT_H &= ~TIMER_INTR_ENABLE;
    REG_TM2CNT_H &= ~TIMER_INTR_ENABLE;
    REG_TM3CNT_H &= ~TIMER_INTR_ENABLE;
    REG_KEYCNT &= ~0x4000;
    REG_JOYCNT &= ~0x40;

    {
        int i;

        data = (u8*)dword_3000FFC + block * 8;
        for (i = 0; i < size / 8; i++) {
            for (tries = 0; tries < 5; tries++) {
                if (EEPROMWrite1(block + i, (u16*)data) == 0) {
                    break;
                }
            }
            if (tries == 5) {
                goto verify;
            }
            data += 8;
            if (block + i + 1 == 0x400) {
                break;
            }
        }
    }
    //! \bug Inverted check: the blocks are only verified when writing failed
    if (tries != 5) {
        goto end;
    }
verify:
    {
        int i;

        data = (u8*)dword_3000FFC + block * 8;
        for (i = 0; i < size / 8; i++) {
            for (tries = 0; tries < 5; tries++) {
                if (EEPROMCompare(block + i, (u16*)data) == 0) {
                    break;
                }
            }
            if (tries == 5) {
                goto end;
            }
            data += 8;
            if (block + i + 1 == 0x400) {
                break;
            }
        }
    }

end:
    REG_DISPSTAT = dispstat;
    REG_IME = 0;
    REG_IE = ie;
    REG_IF = ie;
    REG_IME = 1;

    if (tries == 5) {
        block = 0xFFFF;
    } else {
        block += size / 8;
        if (block > 0x400) {
            block = 0x400;
        }
    }
    return block;
}
#endif

int sub_812454C(void) {
    vu16 ie;
    vu16 dispstat;
    u8 unused[2];
    struct EeprStruct1* save = dword_3000FFC;
    u8* data;
    int tries;
    u16 block;

    sub_81237B0(unused);

    ie = REG_IE;
    dispstat = REG_DISPSTAT;
    REG_IME = 0;
    REG_IE = 0;
    REG_IF = ie;
    REG_DISPSTAT = 0;
    REG_DMA0CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_DMA1CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_DMA2CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_DMA3CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_TM0CNT_H &= ~TIMER_INTR_ENABLE;
    REG_TM1CNT_H &= ~TIMER_INTR_ENABLE;
    REG_TM2CNT_H &= ~TIMER_INTR_ENABLE;
    REG_TM3CNT_H &= ~TIMER_INTR_ENABLE;
    REG_KEYCNT &= ~0x4000;
    REG_JOYCNT &= ~0x40;

    save->field_F = calcChecksum((u8*)save + 8, 7);

    block = 1;
    {
        u32 i;

        data = (u8*)dword_3000FFC + 8;
        for (i = 0; i < 1; i++) {
            for (tries = 0; tries < 5; tries++) {
                if (EEPROMWrite1(block + i, (u16*)data) == 0) {
                    break;
                }
            }
            if (tries == 5) {
                break;
            }
            data += 8;
        }
    }
    //! \bug Inverted check: the block is only verified when writing failed
    if (tries == 5) {
        u32 i;

        data = (u8*)dword_3000FFC + 8;
        for (i = 0; i < 1; i++) {
            for (tries = 0; tries < 5; tries++) {
                if (EEPROMCompare(block + i, (u16*)data) == 0) {
                    break;
                }
            }
            if (tries == 5) {
                break;
            }
            data += 8;
        }
    }

    REG_DISPSTAT = dispstat;
    REG_IME = 0;
    REG_IE = ie;
    REG_IF = ie;
    REG_IME = 1;

    sub_819A43C();
    if (tries == 5) {
        return 0;
    }
    return 1;
}

// https://decomp.me/scratch/TODO
// Only differs in the write loop's registers: the original puts the counter in r2 and the shifted
// block number in r3, mine the other way around. Declaration order, types and the permuter didn't help.
#ifndef NONMATCHING
asm_unified(".include \"asm/nonmatching/sub_8124740.s\"");
#else
u8 sub_8124740(struct struc_203FFF8* score, u8 noPause) {
    vu16 ie;
    vu16 dispstat;
    u8 unused[2];
    u8 flags;
    u8* data;
    int tries;
    u16 block;

    if (noPause == 0) {
        flags = sub_81237B0(unused);
    }

    ie = REG_IE;
    dispstat = REG_DISPSTAT;
    REG_IME = 0;
    REG_IE = 0;
    REG_IE = 0;
    REG_IF = ie;
    REG_DISPSTAT = 0;
    REG_DMA0CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_DMA1CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_DMA2CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_DMA3CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_TM0CNT_H &= ~TIMER_INTR_ENABLE;
    REG_TM1CNT_H &= ~TIMER_INTR_ENABLE;
    REG_TM2CNT_H &= ~TIMER_INTR_ENABLE;
    REG_TM3CNT_H &= ~TIMER_INTR_ENABLE;
    REG_KEYCNT &= ~0x4000;
    REG_JOYCNT &= ~0x40;

    ((u8*)score)[7] = calcChecksum((u8*)score, 7);

    block = 0x3FF;
    {
        int i;

        data = (u8*)score;
        for (i = 0; i < 1; i++) {
            for (tries = 0; tries < 5; tries++) {
                if (EEPROMWrite1(block + i, (u16*)data) == 0) {
                    break;
                }
            }
            if (tries == 5) {
                break;
            }
            data += 8;
        }
    }
    //! \bug Inverted check: the block is only verified when writing failed
    if (tries == 5) {
        int i;

        data = (u8*)score;
        for (i = 0; i < 1; i++) {
            for (tries = 0; tries < 5; tries++) {
                if (EEPROMCompare(block + i, (u16*)data) == 0) {
                    break;
                }
            }
            if (tries == 5) {
                break;
            }
            data += 8;
        }
    }

    REG_DISPSTAT = dispstat;
    REG_IME = 0;
    REG_IE = ie;
    REG_IF = ie;
    REG_IME = 1;

    if (noPause == 0) {
        sub_819A43C();
        sub_8123A7E(flags);
    }
    if (tries == 5) {
        return 0;
    }
    return 1;
}
#endif

bool sub_8124978(int arg0, u8 value) {
    vu16 ie;
    vu16 dispstat;
    u16 buffer[4];
    u8 unused[2];
    u8 flags;
    u8* src;
    u8* data;
    int tries;
    int start;
    int end;
    int i;
    u16 result;

    ie = REG_IE;
    dispstat = REG_DISPSTAT;
    REG_IME = 0;
    REG_IE = 0;
    REG_IF = ie;
    REG_DISPSTAT = 0;

    flags = sub_81237B0(unused);

    REG_DMA0CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_DMA1CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_DMA2CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_DMA3CNT_H &= ~(DMA_ENABLE | DMA_INTR_ENABLE);
    REG_TM0CNT_H &= ~TIMER_INTR_ENABLE;
    REG_TM1CNT_H &= ~TIMER_INTR_ENABLE;
    REG_TM2CNT_H &= ~TIMER_INTR_ENABLE;
    REG_TM3CNT_H &= ~TIMER_INTR_ENABLE;
    REG_KEYCNT &= ~0x4000;
    REG_JOYCNT &= ~0x40;

    {
        u16 v = value << 8 | value;

        data = src = (u8*)buffer;
        for (i = sizeof(buffer) - 2; i >= 0; i -= 2) {
            *(u16*)data = v;
            data += 2;
        }
    }

    switch (arg0) {
        case 0:
            start = 0;
            end = 0x2A0;
            break;
        case 1:
            start = 0;
            end = gEEPROMConfig->size;
            break;
    }

    //! \bug data moves 8 bytes per block through the 8-byte buffer, so every block after the first
    //! is written from (and compared with) whatever follows it on the stack
    for (tries = 0; tries < 5; tries++) {
        result = 0;
        data = src;
        for (i = start; i < end; i++) {
            result = EEPROMWrite1(i, (u16*)data);
            if (result != 0) {
                break;
            }
            data += 8;
        }
        if (result == 0) {
            data = src;
            for (i = start; i < end; i++) {
                result = EEPROMCompare(i, (u16*)data);
                if (result != 0) {
                    break;
                }
                data += 8;
            }
            if (result == 0) {
                break;
            }
        }
    }

    if (tries != 5) {
        CpuFill32(0, dword_3000FFC, 0x2000);
    }
    sub_8123A7E(flags);

    REG_DISPSTAT = dispstat;
    REG_IME = 0;
    REG_IE = ie;
    REG_IF = ie;
    REG_IME = 1;

    if (tries == 5) {
        return false;
    }
    return true;
}

void sub_8124C44(u8* buffer, u16 size) {
    vu16 ie;
    //! Possible fake match: an unused buffer that only reserves the stack slot at sp+4, like the
    //! fill buffer in sub_8124978
    u16 unused2[4];
    u8 unused[2];
    u8 flags;
    u8* data;
    int start;
    int i;

    ie = REG_IE;
    REG_IME = 0;
    REG_IE = 0;

    flags = sub_81237B0(unused);

    start = 0x400;
    if (size % 8 != 0) {
        start -= size / 8 + 1;
    } else {
        start -= size / 8;
    }

    data = buffer;
    for (i = start; i < gEEPROMConfig->size; i++) {
        EEPROMWrite1(i, (u16*)data);
        data += 8;
    }
    data = buffer;
    for (i = start; i < gEEPROMConfig->size; i++) {
        EEPROMCompare(i, (u16*)data);
        data += 8;
    }

    sub_819A43C();
    sub_8123A7E(flags);

    //! \bug REG_IME is never set back to 1, so interrupts stay disabled
    REG_IE = ie;
}

// https://decomp.me/scratch/TODO
// Only differs in the buffer address for EEPROMCompare: the original keeps the address in r3 for
// EEPROMWrite1 and recomputes it (add r1, sp, #4) after the call, mine CSEs it into r4 for both calls.
#ifndef NONMATCHING
asm_unified(".include \"asm/nonmatching/sub_8124D84.s\"");
#else
u16 sub_8124D84(int arg0, int arg1, u16 block) {
    vu16 ie;
    u16 buffer[4];
    int i;

    ie = REG_IE;
    REG_IME = 0;
    REG_IE = 0;

    if (block == 0) {
        gGameState.field_888_6 = 1;
        byte_3001004 = sub_81237B0(byte_3001006);
    }

    {
        u16* data = buffer;

        for (i = sizeof(buffer) - 2; i >= 0; i -= 2) {
            *data++ = 0;
        }
    }
    EEPROMWrite1(block, buffer);
    EEPROMCompare(block, buffer);

    if (block + 1 == 0x400) {
        gGameState.field_888_6 = 0;
        sub_8123A7E(byte_3001004);
    }

    REG_IE = ie;
    return block + 1;
}
#endif

bool sub_8124E9C(u8* buffer) {
    vu16 ie;
    u8 unused[2];
    u8 flags;
    u8* data;
    int tries;
    int i;
    u16 result;

    flags = sub_81237B0(unused);

    ie = REG_IE;
    REG_IME = 0;
    REG_IE = 0;

    for (tries = 0; tries < 5; tries++) {
        result = 0;
        data = buffer;
        for (i = 0; i < gEEPROMConfig->size; i++) {
            result = EEPROMRead(i, (u16*)data);
            if (result != 0) {
                break;
            }
            data += 8;
        }
        if (result == 0) {
            break;
        }
    }

    sub_8123A7E(flags);

    //! \bug REG_IME is never set back to 1, so interrupts stay disabled
    REG_IE = ie;
    return true;
}

bool sub_8125000(u8* buffer) {
    vu16 ie;
    u8 unused[2];
    u8 flags;
    u8* data;
    int tries;
    int start;
    int end;
    int i;
    u16 result;

    flags = sub_81237B0(unused);

    ie = REG_IE;
    REG_IME = 0;
    REG_IE = 0;

    start = 0;
    end = gEEPROMConfig->size;

    for (tries = 0; tries < 5; tries++) {
        result = 0;
        data = buffer;
        for (i = start; i < end; i++) {
            result = EEPROMWrite1(i, (u16*)data);
            if (result != 0) {
                break;
            }
            data += 8;
        }
        if (result == 0) {
            data = buffer;
            for (i = start; i < end; i++) {
                result = EEPROMCompare(i, (u16*)data);
                if (result != 0) {
                    break;
                }
                data += 8;
            }
            if (result == 0) {
                break;
            }
        }
    }

    //! \bug REG_IME is never set back to 1, so interrupts stay disabled
    REG_IE = ie;
    sub_8123A7E(flags);

    if (tries == 5) {
        return false;
    }
    return true;
}

struct struc_203FFF8* sub_81251DC() {
    return (struct struc_203FFF8*)dword_3000FFC + 0x3FF;
}

u8 sub_81251F0(void) {
    if ((dword_3000FFC->field_6 >> stru_3000D40.slot) & 1) {
        return 1;
    }
    return 0;
}

void sub_8125220(u8 flags, u8* unused, u8 volume) {
    if (flags != 0) {
        if (flags & 1) {
            MusicPlayerResumeBgm(0, volume, 30);
        }
        if (flags & 2) {
            MusicPlayerResumeBgm(1, volume, 30);
        }
    }
}

extern "C" s32 sub_812525C(s8* songIDs) {
    s32 var_r4;

    var_r4 = 0;
    if (MusicPlayerBgmPlaying(0) == 1) {
        var_r4 = 1;
    }
    
    songIDs[0] = gGameState.bgmSongId[0];
    
    MusicPlayerStopBgm(0);
    if (MusicPlayerBgmPlaying(1) == 1) {
        var_r4 |= 2;
    }
    
    songIDs[1] = gGameState.bgmSongId[1];
    
    MusicPlayerStopBgm(1);
    MusicPlayerDisableAudio();
    
    return var_r4;
}

extern "C" u8 sub_81252BC(u8* arg0, s32 arg1) {
    u8 var_r5;
    u8 temp_r4;

    var_r5 = 0;
    if (MusicPlayerBgmPlaying(0) == 1) {
        var_r5 = 1;
    }
    
    arg0[0] = (s8) gGameState.bgmSongId[0];
    temp_r4 = arg1;
    
    MusicPlayerSetBgmVolume(0, 0, temp_r4);
    if (MusicPlayerBgmPlaying(1) == 1) {
        var_r5 |= 2;
    }
    
    arg0[1] = (s8) gGameState.bgmSongId[1];
    MusicPlayerSetBgmVolume(1, 0, temp_r4);
    
    return var_r5;
}

extern "C" s32 sub_8125324(u8* data, u16 length) {
    s32 sum = 0;
    s32 i;

    for (i = 0; i < length; i++) {
        sum += data[i];
    }
    
    return sum;
}