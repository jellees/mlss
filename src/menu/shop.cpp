#pragma implementation "shop.h"

#include "global.h"
#include "common.h"
#include "main.h"
#include "background_task.h"
#include "decompress.h"
#include "sprite.h"
#include "heap.h"
#include "asm_processes.h"
#include "event/menu_event_script.h"
#include "event/message_window.h"
#include "event/event.h"
#include "field/field.h"
#include "menu/shop.h"
#include "menu/text08121B5C.h"
#include "menu/text08127BC8.h"
#include "music_player.h"
#include "assets/localization/item_text.h"
#include "assets/localization/shop_text.h"

// Texts per language and shop
#include "assets/localization/shop.inc"

// Texts per language, one array per shop
struct ShopText* dShop0TextPointers[5] = {
    &dShopTexts[0][0], &dShopTexts[1][0], &dShopTexts[2][0], &dShopTexts[3][0], &dShopTexts[4][0],
};

struct ShopText* dShop2TextPointers[5] = {
    &dShopTexts[0][2], &dShopTexts[1][2], &dShopTexts[2][2], &dShopTexts[3][2], &dShopTexts[4][2],
};

struct ShopText* dShop1TextPointers[5] = {
    &dShopTexts[0][1], &dShopTexts[1][1], &dShopTexts[2][1], &dShopTexts[3][1], &dShopTexts[4][1],
};

struct ShopText* dShop3TextPointers[5] = {
    &dShopTexts[0][3], &dShopTexts[1][3], &dShopTexts[2][3], &dShopTexts[3][3], &dShopTexts[4][3],
};

Shop::Shop(u8 priority, char* label, int arg3, int arg4, int arg5) : Process(priority, label) {
    BUFFER_REG_DISPCNT = 0;
    BUFFER_REG_BLDCNT = 0;

    input = &gGameState.input;
    enabledKeys = gGameState.enabledKeys;
    gGameState.enabledKeys = KEYS_MASK;
    repeatDelay = input->repeatDelay;
    repeatInterval = input->repeatInterval;
    input->repeatDelay = 10;
    input->repeatInterval = 8;
    field_BD = arg3;
    field_BE = arg4;

    shdr = new (0, "SHDR", 1) ShopRenderer(8, "SHDR");
    fade = new (0, "FADE", 1) PANM(8, "FADE", 8);
    field_28 = sub_801B75C(operator new(0x10, 0, "BSPL", 1));
    shdr->parentProcess = this;
    fade->parentProcess = this;
}

Shop::~Shop() {
    BUFFER_REG_DISPCNT = 0;
    BUFFER_REG_WININ = 0;
    BUFFER_REG_WINOUT = 0;
    BUFFER_REG_BLDCNT = 0;
    sub_80184F4((void*)(VRAM + 0xD000));
    sprite_context_release();

    delete tmev;
    delete[] field_38;

    if (field_BD == 0) {
        delete[] field_58;
        delete[] field_54;
        delete[] field_40;
    } else if (field_BE & 1) {
        delete[] field_50;
        delete[] field_4C;
        delete[] field_48;
        delete[] field_44;
    } else {
        delete[] field_58;
        delete[] field_40;
    }

    operator delete(field_28);
    field_28 = NULL;

    if (fade) {
        sub_81166AC(fade, 3);
    }

    fade = NULL;
    delete shdr;
    shdr = NULL;
}

#define IWRAM_DIV(a, b)                                                                                \
    (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))(a, b))

#define IWRAM_MOD(a, b)                                                                                \
    (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_8198350 - (u8*)&loc_8198220)))(a, b))

#define VRAM_ALIGN_800(offset)                                                                         \
    if (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_8198350 - (u8*)&loc_8198220)))(offset,    \
                                                                                            0x800)) {  \
        offset = (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))( \
                      offset, 0x800)                                                                   \
                  << 11)                                                                               \
                 + 0x800;                                                                              \
    }

void Shop::update() {
    switch (state) {
        case 0:
            gGameState.field_884 = 0;
            field_B8 = 0;
            field_B9 = 0;

            if (field_BD == 0) {
                field_BA = 0;
            } else {
                field_BA = 1;
            }

            field_C0 = 0;
            field_C1 = 0;
            field_A8 = 0;
            field_AC = 0;
            field_AE = 0;
            field_C4 = 0;
            field_C5 = 0;
            field_B2 = 0;
            field_C2 = 1;

            if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x237 + field_BE)) {
                field_BF = 1;
                CommonEvent::setFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x237 + field_BE, 0);
            } else {
                field_BF = 0;
            }

            field_B4 = 0;
            field_B6 = 3;
            field_B0 = 0;

            if (field_BD == 0) {
                field_40 = new (1, "SLSI", 1) u8[0x100];
                field_54 = new (1, "SLSP", 1) u16[0x100];
                field_58 = new (1, "SLSC", 1) u16[0x100];
                sub_812F2F8();
                sub_812F1E4();
            } else {
                int end = -1;
                int separator = end;
                s16* lists[4] = { word_83C05F0, word_83C0618, word_83C066A, word_83C0684 };
                int i;

                for (i = 5; i > 0; i--) {
                    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x227 + i)) {
                        if (i == 5) {
                            end = -100;
                        } else {
                            end = -(i + 1);
                        }
                        break;
                    }
                }

                i = 0;
                while (lists[field_BE][i] != end) {
                    if (lists[field_BE][i] > -1) {
                        field_A8++;

                        if (field_BE & 1) {
                            if (lists[field_BE][i] >> 7 == 1) {
                                field_AC++;
                            } else {
                                field_AE++;
                            }
                        }
                    } else {
                        separator = lists[field_BE][i];
                    }

                    i++;
                    if (lists[field_BE][i] < end) {
                        break;
                    }
                }

                if (field_BE & 1) {
                    int badge = 0;
                    int pants = 0;
                    int isNew = 0;

                    field_44 = new (1, "SLBB", 1) u8[field_A8];
                    field_48 = new (1, "SLWB", 1) u8[field_A8];
                    field_4C = new (1, "SLBC", 1) u16[field_A8];
                    field_50 = new (1, "SLWC", 1) u16[field_A8];

                    for (i = 0; lists[field_BE][i] != end; i++) {
                        if (lists[field_BE][i] > -1) {
                            if (lists[field_BE][i] >> 7 == 1) {
                                field_44[badge] = lists[field_BE][i] & 0x7F;
                                field_4C[badge] = sub_812EF44(dBadges[field_44[badge]].field_4,
                                                              dBadges[field_44[badge]].field_E, 3, 0);

                                if (isNew) {
                                    field_44[badge] |= 0x80;
                                }

                                badge++;
                            } else {
                                field_48[pants] = lists[field_BE][i] & 0x7F;
                                field_50[pants] = sub_812EF44(dPants[field_48[pants]].field_4,
                                                              dPants[field_48[pants]].field_E,
                                                              dPants[field_48[pants]].field_11, 0);

                                if (isNew) {
                                    field_48[pants] |= 0x80;
                                }

                                pants++;
                            }
                        } else {
                            if (lists[field_BE][i] < end) {
                                break;
                            }

                            if (end != -1 && lists[field_BE][i] == separator && field_BF) {
                                isNew = 1;
                            }
                        }
                    }
                } else {
                    int item = 0;
                    int isNew = 0;

                    field_40 = new (1, "SLIB", 1) u8[field_A8];
                    field_58 = new (1, "SLIC", 1) u16[field_A8];

                    for (i = 0; lists[field_BE][i] != end; i++) {
                        if (lists[field_BE][i] > -1) {
                            field_40[item] = lists[field_BE][i] & 0x7F;
                            field_58[item] = sub_812EF44(dItems[field_40[item]].field_A,
                                                         dItems[field_40[item]].field_3, 3, 0);

                            if (isNew) {
                                field_40[item] |= 0x80;
                            }

                            item++;
                        } else {
                            if (lists[field_BE][i] < end) {
                                break;
                            }

                            if (end != -1 && lists[field_BE][i] == separator && field_BF) {
                                isNew = 1;
                            }
                        }
                    }

                    field_B0 = sub_812EF44(0, dItems[field_40[field_C4 & 0x7F] & 0x7F].field_3, 3, 0);
                }
            }

            field_C6 = 0;
            field_38 = new (1, "SMSB", 1) u16[0x400];
            sub_8018218(field_38, (void*)(VRAM + 0xD000), 0x800, 32, 1);
            state = 1;
            break;

        case 1:
            gBackgroundTask = NULL;
            gGameState.field_884 = 0;
            field_98 = sub_8127ECC(0, 0);
            field_94 = getDecompressedSize(field_98);
            field_9C = heap_alloc(1, field_94, "WORK");
            gDecompress(field_98, field_9C);
            field_98 = sub_8127ECC(gGameState.field_8C0 + 1, 0);
            sub_8127E50(field_98, (u8*)field_9C + 0x1400, 0);
            state = 2;
            break;

        case 2:
            CpuCopy32(field_9C, (void*)0x6010400, field_94);
            heap_free(field_9C);
            state = 3;
            break;

        case 3:
            sprite_context_init(field_94 + 0x400, 0, 0, 0);
            state = 4;
            break;

        case 4:
            sub_812CDA0();
            state = 5;
            break;

        case 5:
            tmev = new (0, "TMEV", 0) Tmev(7, "TMEV");
            tmev->parentProcess = this;
            dword_3001034(0, (void*)(VRAM + 0x8000), 0x4000);
            field_34 =
                tmev->sub_80F92DC(0, 0xF, (void*)(VRAM + 0x8000), 0x4B00, field_38, 0, 0x7000, 0xF, 1);
            field_B8 = 3;
            sub_812E0D0();
            state = 6;
            break;

        case 6:
            field_A4 = 0;
            field_98 = sub_8127ECC(49, 0);
            field_A0 = getDecompressedSize(field_98);
            field_9C = heap_alloc(1, field_A0, "WORK");
            gDecompress(field_98, field_9C);
            state = 7;
            break;

        case 7:
            CpuCopy32(field_9C, (void*)(VRAM + field_A4), field_A0);
            heap_free(field_9C);
            field_A4 += field_A0;
            VRAM_ALIGN_800(field_A4);
            state = 8;
            break;

        case 8: {
            u8 ids[9] = { 52, 53, 54, 55, 56, 57, 58, 59, 60 };

            for (int i = 0; i < 9; i++) {
                field_98 = sub_8127ECC(ids[i], 0);
                field_7C[i] = field_A4;
                dword_3001034(0, (void*)(VRAM + field_A4), 0x800);
                field_A0 = sub_8127E50(field_98, (void*)(VRAM + field_A4), 0);
                field_A4 += field_A0;
                VRAM_ALIGN_800(field_A4);
            }

            state = 9;
            break;
        }

        case 9: {
            int size;

            if (gGameState.isGameBoyPlayer == false) {
                field_98 = sub_8127ECC(50, &size);
            } else {
                field_98 = sub_8127ECC(51, &size);
            }

            CpuCopy32(field_98, (void*)BUFFER_BG_PLTT, size);
            gGameState.field_2 = 0xFFFF;
            BUFFER_REG_BG0VOFS = BUFFER_REG_BG1HOFS = 0;
            BUFFER_REG_BG1VOFS = BUFFER_REG_BG2HOFS = 0;
            BUFFER_REG_BG2VOFS = BUFFER_REG_BG3HOFS = 0;
            BUFFER_REG_BG3VOFS = BUFFER_REG_BG3VOFS = 0;
            BUFFER_REG_BG0CNT = BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(26);
            BUFFER_REG_BG3CNT = BGCNT_SCREENBASE((field_7C[0] >> 11) & 0x1F) | BGCNT_PRIORITY(2);

            if (field_BD == 0) {
                BUFFER_REG_BG2CNT = BGCNT_SCREENBASE((field_7C[8] >> 11) & 0x1F) | BGCNT_PRIORITY(2);
                field_A6 = 0x1D40;
            } else if (field_BE & 1) {
                BUFFER_REG_BG2CNT = BGCNT_SCREENBASE((field_7C[2] >> 11) & 0x1F) | BGCNT_PRIORITY(2);
                BUFFER_REG_BG1CNT = BGCNT_SCREENBASE((field_7C[6] >> 11) & 0x1F) | BGCNT_PRIORITY(2);
                field_A6 = 0x1F40;
            } else {
                BUFFER_REG_BG2CNT = BGCNT_SCREENBASE((field_7C[1] >> 11) & 0x1F) | BGCNT_PRIORITY(2);
                field_A6 = 0x1D40;
            }

            BUFFER_REG_DISPCNT = field_A6;
            state = 10;
            break;
        }

        case 10:
            if (gDecompressJobCount == 0) {
                gBackgroundTask = runDecompressJobs;
                field_B8 = 1;
                state = 11;
            }
            break;

        case 11:
            sub_812F550();
            state = 12;
            break;

        case 12:
            if (!sub_812F510()) {
                if (field_BD == 0) {
                    state = 13;
                } else if (field_BE & 1) {
                    state = 15;
                } else {
                    state = 14;
                }
            }
            break;

        case 13:
            switch (sub_812B9A0()) {
                case 1:
                    break;

                case 2:
                    state = 16;
                    break;
            }
            break;

        case 14: {
            u8 result = 0;

            if (field_BB == 1) {
                if (!sub_801B1C8(field_28, &field_68, &field_6C)) {
                    sprite_set_animation(field_30, 6);
                    sprite_show(field_30);
                    field_30->animationEndAction = 2;
                    field_B8 = 1;
                    field_BB = 2;

                    if (dword_3000FF4->field_8A[field_40[field_C4 & 0x7F] & 0x7F] == 0xFF) {
                        dword_3000FF4->field_8A[field_40[field_C4 & 0x7F] & 0x7F] = field_C2;
                    } else {
                        dword_3000FF4->field_8A[field_40[field_C4 & 0x7F] & 0x7F] += field_C2;
                    }

                    dword_3000FF4->field_88 -= field_B2 * field_C2;
                    field_C4 &= 0x7F;
                    field_C2 = 1;
                    MusicPlayerPlaySfx(103, -1);
                }
            } else if (field_BB == 2) {
                if (field_30->animationComplete) {
                    field_BB = 0;
                    sprite_show(field_2C);
                    field_2C->xPosition = 36;
                    field_2C->yPosition = field_C5 * 11 + 28;
                }
            } else {
                result = sub_812BFB4();
            }

            switch (result) {
                case 1:
                    break;

                case 2:
                    state = 16;
                    break;
            }
            break;
        }

        case 15: {
            u8 result = 0;

            if (field_BB == 1) {
                if (!sub_801B1C8(field_28, &field_68, &field_6C)) {
                    u8 sizes[2] = { 46, 44 };
                    u8* counts[2] = { dword_3000FF4->field_F2, dword_3000FF4->field_BA };
                    u8* order[2] = { dword_3000FF4->field_172, dword_3000FF4->field_13A };

                    sprite_set_animation(field_30, 6);
                    sprite_show(field_30);

                    if (field_BC != 0xFF) {
                        field_30->xPosition = 20;
                        field_30->yPosition = 76;
                    } else {
                        field_30->xPosition = 192;
                        field_30->yPosition = 44;
                    }

                    field_30->animationEndAction = 2;
                    field_B8 = 1;
                    field_B9 = 1;
                    field_BB = 2;

                    if (counts[field_C0 & 0x7F][field_40[field_C4 & 0x7F] & 0x7F] == 0xFF) {
                        counts[field_C0 & 0x7F][field_40[field_C4 & 0x7F] & 0x7F] = 1;

                        for (int i = 0; i < sizes[field_C0 & 0x7F]; i++) {
                            if (order[field_C0 & 0x7F][i] == 0xFF) {
                                order[field_C0 & 0x7F][i] = field_40[field_C4 & 0x7F] & 0x7F;
                                break;
                            }
                        }
                    } else {
                        counts[field_C0 & 0x7F][field_40[field_C4 & 0x7F] & 0x7F]++;
                    }

                    dword_3000FF4->field_88 -= field_58[field_C4 & 0x7F];

                    if (field_BC != 0xFF) {
                        sub_8117778(field_C0 & 0x7F, field_40[field_C4 & 0x7F] & 0x7F, field_BC, 0);
                        field_40[field_C4 & 0x7F] &= 0x7F;
                    }

                    MusicPlayerPlaySfx(103, -1);
                }
            } else if (field_BB == 2) {
                if (field_30->animationComplete) {
                    field_C6 = 0;
                    field_C4 &= 0x7F;
                    BUFFER_REG_BG1CNT =
                        BGCNT_SCREENBASE(field_7C[field_C1 + 4] >> 11) | BGCNT_PRIORITY(2);
                    field_BB = 0;
                    sprite_show(field_2C);
                    field_2C->xPosition = 36;
                    field_2C->yPosition = field_C5 * 11 + 12;
                    field_B8 = 1;
                    field_B9 = 1;
                }
            } else {
                result = sub_812C350();
            }

            switch (result) {
                case 1:
                    break;

                case 2:
                    state = 16;
                    break;
            }
            break;
        }

        case 16:
            sub_812F528();
            state = 17;
            break;

        case 17:
            if (!sub_812F510()) {
                BUFFER_BACKDROP_COLOR = RGB_BLACK;
                gGameState.field_2 = 1;
                gGameState.enabledKeys = enabledKeys;
                input->repeatDelay = repeatDelay;
                input->repeatInterval = repeatInterval;
                delete this;
                parentProcess->enable();
            }
            break;
    }
}

u8 Shop::sub_812B9A0() {
    if (field_C4 & 0x80) {
        if (input->pressed & A_BUTTON) {
            int count = field_A8;
            int removed = 0;

            if ((field_C4 & 0x7F) < field_AA) {
                dword_3000FF4->field_8A[field_40[field_C4 & 0x7F]] -= field_C2;

                if (dword_3000FF4->field_8A[field_40[field_C4 & 0x7F]] == 0) {
                    removed = 1;
                }
            } else if (field_AA <= (field_C4 & 0x7F) && (field_C4 & 0x7F) < field_AA + field_AE
                       && field_AE != 0) {
                dword_3000FF4->field_F2[field_40[field_C4 & 0x7F]] -= field_C2;

                if (dword_3000FF4->field_F2[field_40[field_C4 & 0x7F]] == 0
                    || (dword_3000FF4->field_F2[field_40[field_C4 & 0x7F]] == 2
                        && dword_3000FF4->field_0[0].pants == field_40[field_C4 & 0x7F]
                        && dword_3000FF4->field_0[0].pants == dword_3000FF4->field_0[1].pants)
                    || (dword_3000FF4->field_F2[field_40[field_C4 & 0x7F]] == 1
                        && (dword_3000FF4->field_0[0].pants == field_40[field_C4 & 0x7F]
                            || dword_3000FF4->field_0[1].pants == field_40[field_C4 & 0x7F]))) {
                    removed = 2;
                }
            } else if (field_AA + field_AE <= (field_C4 & 0x7F) && (field_C4 & 0x7F) < field_A8
                       && field_AC != 0) {
                dword_3000FF4->field_BA[field_40[field_C4 & 0x7F]] -= field_C2;

                if (dword_3000FF4->field_BA[field_40[field_C4 & 0x7F]] == 0
                    || (dword_3000FF4->field_BA[field_40[field_C4 & 0x7F]] == 2
                        && dword_3000FF4->field_0[0].badge == field_40[field_C4 & 0x7F]
                        && dword_3000FF4->field_0[0].badge == dword_3000FF4->field_0[1].badge)
                    || (dword_3000FF4->field_BA[field_40[field_C4 & 0x7F]] == 1
                        && (dword_3000FF4->field_0[0].badge == field_40[field_C4 & 0x7F]
                            || dword_3000FF4->field_0[1].badge == field_40[field_C4 & 0x7F]))) {
                    removed = 3;
                }
            }

            dword_3000FF4->field_88 += field_B2 * field_C2;

            if (dword_3000FF4->field_88 > 9999) {
                dword_3000FF4->field_88 = 9999;
            }

            field_B2 = 0;
            MusicPlayerPlaySfx(103, -1);

            if (removed) {
                u16* counts[3] = { &field_AA, &field_AE, &field_AC };

                for (int i = field_C4 & 0x7F; i < field_A8 - 1; i++) {
                    field_40[i] = field_40[i + 1];
                    field_54[i] = field_54[i + 1];
                    field_58[i] = field_58[i + 1];
                }

                field_40[field_A8 - 1] = 0xFF;
                field_54[field_A8 - 1] = 0xFFFF;
                field_58[field_A8 - 1] = 0xFFFF;
                (*counts[removed - 1])--;
                field_A8--;
            }

            if (field_A8 == 0) {
                sprite_hide(field_2C);
                return 2;
            }

            if (count == 7 && field_A8 == 6) {
                field_C4 = 0;
                field_C5 = 0;
            } else {
                field_C4 &= 0x7F;

                if (field_A8 - 1 < field_C4) {
                    field_C4 = field_A8 - 1;

                    if (field_A8 - 1 < 6 && field_C4 < field_C5) {
                        field_C5 = field_C4;
                    }
                }
            }

            field_C2 = 1;
            field_2C->xPosition = 36;
            field_2C->yPosition = field_C5 * 11 + 28;
            field_B8 = 1;
            field_B9 = 1;
        }

        if (input->pressed & B_BUTTON) {
            field_C4 &= 0x7F;
            field_C2 = 1;
            field_2C->xPosition = 36;
            field_2C->yPosition = field_C5 * 11 + 28;
            field_B8 = 1;
            field_B9 = 1;
            MusicPlayerPlaySfx(97, -1);
        } else if (input->repeated & DPAD_UP) {
            field_C2++;

            if (field_C2 > field_C3) {
                field_C2 = 1;
            }

            MusicPlayerPlaySfx(95, -1);
        } else if (input->repeated & DPAD_DOWN) {
            field_C2--;

            if (field_C2 == 0) {
                field_C2 = field_C3;
            }

            MusicPlayerPlaySfx(95, -1);
        }
    } else {
        if (input->pressed & B_BUTTON) {
            MusicPlayerPlaySfx(97, -1);
            return 2;
        }

        if (input->pressed & A_BUTTON) {
            field_C2 = 1;

            if (field_C4 < field_AA) {
                field_C3 = dword_3000FF4->field_8A[field_40[field_C4]];
                field_B2 = field_58[field_C4];
            } else if (field_AA <= field_C4 && field_C4 < field_AA + field_AE && field_AE != 0) {
                field_C3 = dword_3000FF4->field_F2[field_40[field_C4]];

                if (dword_3000FF4->field_0[0].pants == field_40[field_C4]) {
                    field_C3--;
                }

                if (dword_3000FF4->field_0[1].pants == field_40[field_C4]) {
                    field_C3--;
                }

                field_B2 = field_58[field_C4];
            } else if (field_AA + field_AE <= field_C4 && field_C4 < field_A8 && field_AC != 0) {
                field_C3 = dword_3000FF4->field_BA[field_40[field_C4]];

                if (dword_3000FF4->field_0[0].badge == field_40[field_C4]) {
                    field_C3--;
                }

                if (dword_3000FF4->field_0[1].badge == field_40[field_C4]) {
                    field_C3--;
                }

                field_B2 = field_58[field_C4];
            }

            field_C4 |= 0x80;
            field_2C->xPosition = 164;
            field_2C->yPosition = 114;
            field_BA = 0;
            field_B8 = 1;
            field_B9 = 1;
            MusicPlayerPlaySfx(96, -1);
        } else if (input->repeated & DPAD_UP) {
            if (field_C4 == 0) {
                field_C4 = field_A8 - 1;
            } else {
                field_C4--;
            }

            if (field_A8 < 7 && field_C4 == field_A8 - 1) {
                field_C5 = field_A8 - 1;
            } else if (field_C5 != 0) {
                field_C5--;
            }

            field_2C->yPosition = field_C5 * 11 + 28;
            MusicPlayerPlaySfx(95, -1);
            sub_812F1E4();
            field_B8 = 1;
            field_B9 = 1;
        } else if (input->repeated & DPAD_DOWN) {
            if (field_C4 == field_A8 - 1) {
                field_C4 = 0;
            } else {
                field_C4++;
            }

            if (field_A8 < 7 && field_C4 == 0) {
                field_C5 = 0;
            } else if (field_C5 != 5) {
                field_C5++;
            }

            field_2C->yPosition = field_C5 * 11 + 28;
            MusicPlayerPlaySfx(95, -1);
            sub_812F1E4();
            field_B8 = 1;
            field_B9 = 1;
        }
    }

    return 0;
}

u8 Shop::sub_812BFB4() {
    if (field_C4 & 0x80) {
        if (input->pressed & A_BUTTON) {
            field_BB = 1;
            field_70[0] = 28;
            field_70[1] = field_C5 * 11 + 24;
            field_70[4] = 192;
            field_70[5] = 44;
            field_70[2] = 192;
            field_70[3] = field_C5 * 11 + 24;
            sub_801B748(field_28, field_70, 3, 0xA00);
            field_68 = 28 << 8;
            field_6C = (field_C5 * 11 + 24) << 8;
            MusicPlayerPlaySfx(96, -1);
            sprite_hide(field_2C);
        }

        if (input->pressed & B_BUTTON) {
            field_C4 &= 0x7F;
            field_C2 = 1;
            field_2C->xPosition = 36;
            field_2C->yPosition = field_C5 * 11 + 28;
            field_B8 = 1;
            field_B9 = 1;
            MusicPlayerPlaySfx(97, -1);
        } else if (input->repeated & DPAD_UP) {
            field_C2++;

            if (field_C2 > field_C3) {
                field_C2 = 1;
            }

            MusicPlayerPlaySfx(95, -1);
        } else if (input->repeated & DPAD_DOWN) {
            field_C2--;

            if (field_C2 == 0) {
                field_C2 = field_C3;
            }

            MusicPlayerPlaySfx(95, -1);
        }
    } else {
        if (input->pressed & B_BUTTON) {
            MusicPlayerPlaySfx(97, -1);
            return 2;
        }

        if (input->pressed & A_BUTTON) {
            u16 price = field_58[field_C4];
            u16 max = IWRAM_DIV(dword_3000FF4->field_88, price);

            if (dword_3000FF4->field_8A[field_40[field_C4 & 0x7F] & 0x7F] != 99
                && price <= dword_3000FF4->field_88) {
                field_C2 = 1;

                if (max > 99) {
                    max = 99;
                }

                if (dword_3000FF4->field_8A[field_40[field_C4 & 0x7F] & 0x7F] != 0xFF
                    && dword_3000FF4->field_8A[field_40[field_C4 & 0x7F] & 0x7F] + max > 99) {
                    max = 99 - dword_3000FF4->field_8A[field_40[field_C4 & 0x7F] & 0x7F];
                }

                field_C3 = max;
                field_B2 = price;
                field_C4 |= 0x80;
                field_2C->xPosition = 164;
                field_2C->yPosition = 114;
                field_BA = 0;
                field_B8 = 1;
                field_B9 = 1;
                MusicPlayerPlaySfx(96, -1);
            } else {
                MusicPlayerPlaySfx(80, -1);
            }
        } else if (input->repeated & DPAD_UP) {
            if (field_C4 == 0) {
                field_C4 = field_A8 - 1;
            } else {
                field_C4--;
            }

            if (field_A8 < 7 && field_C4 == field_A8 - 1) {
                field_C5 = field_A8 - 1;
            } else if (field_C5 != 0) {
                field_C5--;
            }

            field_2C->yPosition = field_C5 * 11 + 28;
            field_B0 = sub_812EF44(0, dItems[field_40[field_C4 & 0x7F] & 0x7F].field_3, 3, 0);
            field_B8 = 1;
            field_B9 = 1;
            MusicPlayerPlaySfx(95, -1);
        } else if (input->repeated & DPAD_DOWN) {
            if (field_C4 == field_A8 - 1) {
                field_C4 = 0;
            } else {
                field_C4++;
            }

            if (field_A8 < 7 && field_C4 == 0) {
                field_C5 = 0;
            } else if (field_C5 != 5) {
                field_C5++;
            }

            field_2C->yPosition = field_C5 * 11 + 28;
            field_B0 = sub_812EF44(0, dItems[field_40[field_C4 & 0x7F] & 0x7F].field_3, 3, 0);
            field_B8 = 1;
            field_B9 = 1;
            MusicPlayerPlaySfx(95, -1);
        }
    }

    return 0;
}

u8 Shop::sub_812C350() {
    FieldManager* parent = (FieldManager*)parentProcess;
    u8* counts[2] = { dword_3000FF4->field_F2, dword_3000FF4->field_BA };

    if (field_C0 & 0x80) {
        if (field_C6 & 0x80) {
            if (input->pressed & A_BUTTON) {
                if (field_C0 & 0x7F) {
                    if (!parent->brothersTogether && !parent->field_208_6) {
                        if ((field_C6 & 0x7F) == 0) {
                            field_BC = parent->leadingBrother;
                        } else {
                            field_BC = 0xFF;
                        }
                    } else if ((field_C6 & 0x7F) != 2) {
                        field_BC = field_C6 & 0x7F;
                    } else {
                        field_BC = 0xFF;
                    }
                } else if (!parent->brothersTogether && !parent->field_208_6) {
                    if ((field_C6 & 0x7F) == 0) {
                        field_BC = parent->leadingBrother;
                    } else {
                        field_BC = 0xFF;
                    }
                } else if ((field_C6 & 0x7F)
                           != (dPants[field_40[field_C4 & 0x7F] & 0x7F].field_11 + 1) >> 1) {
                    if (dPants[field_40[field_C4 & 0x7F] & 0x7F].field_11 == 3) {
                        field_BC = field_C6 & 0x7F;
                    } else {
                        field_BC = dPants[field_40[field_C4 & 0x7F] & 0x7F].field_11 - 1;
                    }
                } else {
                    field_BC = 0xFF;
                }

                field_BB = 1;
                field_70[0] = 28;
                field_70[1] = field_C5 * 11 + 8;

                if (field_BC != 0xFF) {
                    field_70[4] = 16;
                    field_70[5] = 72;
                    field_70[2] = 0;
                    field_70[3] = IWRAM_DIV(field_70[1] + field_70[5], 2);
                    MusicPlayerPlaySfx(96, -1);
                } else {
                    field_70[4] = 192;
                    field_70[5] = 44;
                    field_70[2] = 192;
                    field_70[3] = field_C5 * 11 + 8;
                    MusicPlayerPlaySfx(97, -1);
                }

                sub_801B748(field_28, field_70, 3, 0xA00);
                field_68 = 28 << 8;
                field_6C = (field_C5 * 11 + 8) << 8;
                sprite_hide(field_2C);
            } else if (input->pressed & B_BUTTON) {
                field_BC = 0xFF;
                field_BB = 1;
                field_70[0] = 28;
                field_70[1] = field_C5 * 11 + 8;
                field_70[4] = 192;
                field_70[5] = 44;
                field_70[2] = 192;
                field_70[3] = field_C5 * 11 + 8;
                sub_801B748(field_28, field_70, 3, 0xA00);
                field_68 = 28 << 8;
                field_6C = (field_C5 * 11 + 8) << 8;
                sprite_hide(field_2C);
                MusicPlayerPlaySfx(97, -1);
            } else if (input->pressed & DPAD_LEFT) {
                if (field_C6 & 0x7F) {
                    field_C6--;
                    field_2C->xPosition = (field_C6 & 0x7F) * 62 + 24;
                }

                MusicPlayerPlaySfx(95, -1);
            } else if (input->pressed & DPAD_RIGHT) {
                if (field_C0 & 0x7F) {
                    if (!parent->brothersTogether && !parent->field_208_6) {
                        if ((field_C6 & 0x7F) != 1) {
                            field_C6++;
                            field_2C->xPosition = (field_C6 & 0x7F) * 62 + 24;
                        }
                    } else if ((field_C6 & 0x7F) != 2) {
                        field_C6++;
                        field_2C->xPosition = (field_C6 & 0x7F) * 62 + 24;
                    }
                } else if (!parent->brothersTogether && !parent->field_208_6
                           && ((dPants[field_40[field_C4 & 0x7F] & 0x7F].field_11
                                >> parent->leadingBrother)
                               & 1)) {
                    if ((field_C6 & 0x7F) != 1) {
                        field_C6++;
                        field_2C->xPosition = (field_C6 & 0x7F) * 62 + 24;
                    }
                } else if ((field_C6 & 0x7F)
                           != (dPants[field_40[field_C4 & 0x7F] & 0x7F].field_11 + 1) >> 1) {
                    field_C6++;
                    field_2C->xPosition = (field_C6 & 0x7F) * 62 + 24;
                }

                MusicPlayerPlaySfx(95, -1);
            }
        } else if (field_C4 & 0x80) {
            if (input->pressed & B_BUTTON) {
                field_C4 &= 0x7F;
                BUFFER_REG_BG1CNT = BGCNT_SCREENBASE(field_7C[field_C1 + 4] >> 11) | BGCNT_PRIORITY(2);
                field_2C->xPosition = 36;
                field_2C->yPosition = field_C5 * 11 + 12;
                field_B8 = 1;
                field_B9 = 1;
                MusicPlayerPlaySfx(97, -1);
            } else if (input->pressed & A_BUTTON) {
                if (field_C6 != 0) {
                    field_C4 &= 0x7F;
                    BUFFER_REG_BG1CNT =
                        BGCNT_SCREENBASE(field_7C[field_C1 + 4] >> 11) | BGCNT_PRIORITY(2);
                    field_2C->xPosition = 36;
                    field_2C->yPosition = field_C5 * 11 + 12;
                    field_B8 = 1;
                    field_B9 = 1;
                    MusicPlayerPlaySfx(97, -1);
                } else if (!parent->brothersTogether && !parent->field_208_6 && (field_C0 & 0x7F) == 0
                           && ((dPants[field_40[field_C4 & 0x7F] & 0x7F].field_11
                                >> parent->leadingBrother)
                               & 1)
                                  == 0) {
                    field_BC = 0xFF;
                    field_BB = 1;
                    field_70[0] = 28;
                    field_70[1] = field_C5 * 11 + 8;
                    field_70[4] = 192;
                    field_70[5] = 44;
                    field_70[2] = 192;
                    field_70[3] = field_C5 * 11 + 8;
                    sub_801B748(field_28, field_70, 3, 0xA00);
                    field_68 = 28 << 8;
                    field_6C = (field_C5 * 11 + 8) << 8;
                    sprite_hide(field_2C);
                    MusicPlayerPlaySfx(96, -1);
                } else {
                    field_C6 = 0x80;
                    field_2C->xPosition = 24;
                    field_B8 = 1;
                    field_B9 = 1;
                    MusicPlayerPlaySfx(96, -1);
                }
            } else if (input->repeated & DPAD_LEFT) {
                if (field_C6 == 1) {
                    field_C6 = 0;
                    field_2C->xPosition = 24;
                }

                MusicPlayerPlaySfx(95, -1);
            } else if (input->repeated & DPAD_RIGHT) {
                if (field_C6 == 0) {
                    field_C6 = 1;
                    field_2C->xPosition = 86;
                }

                MusicPlayerPlaySfx(95, -1);
            }
        } else {
            if (input->pressed & B_BUTTON) {
                field_C0 &= 0x7F;
                field_2C->xPosition = 36;
                field_2C->yPosition = field_C0 * 24 + 43;
                BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(field_7C[2] >> 11) | BGCNT_PRIORITY(2);
                BUFFER_REG_BG1CNT = BGCNT_SCREENBASE(field_7C[field_C1 + 6] >> 11) | BGCNT_PRIORITY(2);
                field_B8 = 1;
                field_B9 = 1;
                field_BA = 1;
                MusicPlayerPlaySfx(97, -1);
            }

            if (input->pressed & A_BUTTON) {
                if (counts[field_C0 & 0x7F][field_40[field_C4] & 0x7F] != 9
                    && field_58[field_C4] <= dword_3000FF4->field_88) {
                    field_C6 = 0;
                    field_C4 |= 0x80;
                    field_2C->xPosition = field_C6 * 62 + 24;
                    field_2C->yPosition = 126;
                    BUFFER_REG_BG1CNT =
                        BGCNT_SCREENBASE(field_7C[field_C1 + 6] >> 11) | BGCNT_PRIORITY(2);
                    field_B8 = 1;
                    field_B9 = 1;
                    MusicPlayerPlaySfx(96, -1);
                } else {
                    MusicPlayerPlaySfx(80, -1);
                }
            } else if (input->repeated & DPAD_UP) {
                if (field_C4 == 0) {
                    field_C4 = field_A8 - 1;
                } else {
                    field_C4--;
                }

                if (field_A8 < 7 && field_C4 == field_A8 - 1) {
                    field_C5 = field_A8 - 1;
                } else if (field_C5 != 0) {
                    field_C5--;
                }

                field_2C->yPosition = field_C5 * 11 + 12;
                MusicPlayerPlaySfx(95, -1);

                if (field_C0 & 0x7F) {
                    field_B6 = 3;
                    field_B4 = dBadges[field_40[field_C4 & 0x7F] & 0x7F].field_E;
                } else {
                    field_B6 = dPants[field_40[field_C4 & 0x7F] & 0x7F].field_11;
                    field_B4 = dPants[field_40[field_C4 & 0x7F] & 0x7F].field_E;
                }

                field_B0 = sub_812EF44(0, field_B4, field_B6, 0);
                field_B8 = 1;
                field_B9 = 1;
            } else if (input->repeated & DPAD_DOWN) {
                if (field_C4 == field_A8 - 1) {
                    field_C4 = 0;
                } else {
                    field_C4++;
                }

                if (field_A8 < 7 && field_C4 == 0) {
                    field_C5 = 0;
                } else if (field_C5 != 5) {
                    field_C5++;
                }

                field_2C->yPosition = field_C5 * 11 + 12;
                MusicPlayerPlaySfx(95, -1);

                if (field_C0 & 0x7F) {
                    field_B6 = 3;
                    field_B4 = dBadges[field_40[field_C4 & 0x7F] & 0x7F].field_E;
                } else {
                    field_B6 = dPants[field_40[field_C4 & 0x7F] & 0x7F].field_11;
                    field_B4 = dPants[field_40[field_C4 & 0x7F] & 0x7F].field_E;
                }

                field_B0 = sub_812EF44(0, field_B4, field_B6, 0);
                field_B8 = 1;
                field_B9 = 1;
            }
        }
    } else {
        if (input->pressed & B_BUTTON) {
            MusicPlayerPlaySfx(97, -1);
            return 2;
        }

        if (input->pressed & A_BUTTON) {
            field_A8 = field_C0 ? field_AC : field_AE;
            field_40 = field_C0 ? field_44 : field_48;
            field_58 = field_C0 ? field_4C : field_50;
            field_C4 = 0;
            field_C5 = 0;
            field_C0 |= 0x80;
            field_2C->xPosition = 36;
            field_2C->yPosition = field_C5 * 11 + 12;
            BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(field_7C[3] >> 11) | BGCNT_PRIORITY(2);
            BUFFER_REG_BG1CNT = BGCNT_SCREENBASE(field_7C[field_C1 + 4] >> 11) | BGCNT_PRIORITY(2);

            if (field_C0 & 0x7F) {
                field_B6 = 3;
                field_B4 = dBadges[field_40[field_C4 & 0x7F]].field_E;
            } else {
                field_B6 = dPants[field_40[field_C4 & 0x7F]].field_11;
                field_B4 = dPants[field_40[field_C4 & 0x7F]].field_E;
            }

            field_B0 = sub_812EF44(0, field_B4, field_B6, 0);
            field_BA = 0;
            field_B8 = 1;
            field_B9 = 1;
            MusicPlayerPlaySfx(96, -1);
        } else if (input->repeated & DPAD_UP) {
            if (field_C0 == 1) {
                field_C0 = 0;
                field_2C->yPosition = 43;
                field_B8 = 1;
                field_B9 = 1;
            }

            MusicPlayerPlaySfx(95, -1);
        } else if (input->repeated & DPAD_DOWN) {
            if (field_C0 == 0) {
                field_C0 = 1;
                field_2C->yPosition = 67;
                field_B8 = 1;
                field_B9 = 1;
            }

            MusicPlayerPlaySfx(95, -1);
        }
    }

    if (!(field_C4 & 0x80) && (input->pressed & (L_BUTTON | R_BUTTON))) {
        field_C1 ^= 1;
        BUFFER_REG_BG1CNT =
            BGCNT_SCREENBASE(field_7C[field_C1 + 6 - (field_C0 >> 7) * 2] >> 11) | BGCNT_PRIORITY(2);
        field_B8 = 1;
        field_B9 = 1;
    }

    return 0;
}

void Shop::sub_812CDA0() {
    field_2C = sprite_create(SPRITE_BANK_MENU, SPRITE_ID(SPRITE_BANK_MENU, 0));
    sprite_set_animation(field_2C, 0);
    sprite_show(field_2C);

    if (field_BD == 0 || (field_BE & 1) == 0) {
        field_2C->xPosition = 36;
        field_2C->yPosition = field_C4 * 11 + 28;
    } else {
        field_2C->xPosition = 36;
        field_2C->yPosition = field_C0 * 24 + 43;
    }

    field_2C->priority0 = 0;
    field_2C->priority1 = 0;
    field_2C->priority2 = 0;
    field_2C->priority3 = 0;
    field_2C->field_E = 0xEFFF;
    field_2C->field_10_1 = 0;
    field_2C->callbackEveryFrame = false;
    field_2C->field_28_13 = 0;

    field_30 = sprite_create(SPRITE_BANK_MENU, SPRITE_ID(SPRITE_BANK_MENU, 0));
    sprite_set_animation(field_30, 6);
    field_30->xPosition = 192;
    field_30->yPosition = 44;
    field_30->field_E = 0xEFFF;
    field_30->priority0 = 0;
    field_30->priority1 = 0;
    field_30->priority2 = 0;
    field_30->priority3 = 0;
    field_30->field_10_1 = 0;
    field_30->callbackEveryFrame = false;
    field_30->field_28_13 = 0;
    field_30->animationEndAction = 2;

    sprites_update();
    sprites_draw();
    gOamNodesSort(gSpriteContext.oamNodes, gSpriteContext.oamNodes + OAM_NODE_COUNT - 1);
}

u16* Shop::sub_812CF54(u16* oam) {
    if (field_BB == 1) {
        u16 tile;

        if (field_BD != 0) {
            if (field_BE & 1) {
                if (field_C0 & 0x7F) {
                    tile = 474;
                } else {
                    tile = dPants[field_40[field_C4 & 0x7F] & 0x7F].field_11 + 474;
                }
            } else {
                tile = dItems[field_40[field_C4 & 0x7F] & 0x7F].field_1 + 456;
            }
        }

        oam = MenuGraphics::drawSprite(oam, field_68 >> 8, field_6C >> 8, 0, 0, 0, tile, 2, 2, 0, 0);
    }

    if (field_BD == 0 || (field_BE & 1) == 0 || (field_C0 & 0x80)) {
        oam = MenuGraphics::drawSprite(oam, 165, 13, 0, 1, 1, 324, 1, 0, 0, 0);

        if (field_BD == 0) {
            oam = MenuGraphics::drawNumber(9, IWRAM_DIV(field_54[field_C4 & 0x7F], 4), oam, 168, 8, 3,
                                           -1, -1);
            oam = MenuGraphics::drawNumber(18, field_B0, oam, 191, 5, 3, 6, 6);
            oam = MenuGraphics::drawSprite(oam, 200, 16, 0, 1, 0, 245, 2, 1, 0, 0);
            oam = MenuGraphics::drawSprite(oam, 210, 12, 0, 0, 0, 242, 2, 1, 0, 0);

            for (int i = 0; i < 2; i++) {
                if ((field_B6 >> i) & 1) {
                    oam = MenuGraphics::drawSprite(oam, i * 3 + 217, i * 8 + 8, 0, 1, 0, i * 2 + 604, 2,
                                                   2, 0, 0);
                }
            }
        } else {
            if (field_BE & 1) {
                oam = MenuGraphics::drawNumber(9,
                                               (field_C0 & 0x7F)
                                                   ? dBadges[field_40[field_C4 & 0x7F] & 0x7F].field_4
                                                   : dPants[field_40[field_C4 & 0x7F] & 0x7F].field_4,
                                               oam, 168, 8, 3, -1, -1);
            } else {
                oam = MenuGraphics::drawNumber(9, dItems[field_40[field_C4 & 0x7F] & 0x7F].field_A, oam,
                                               168, 8, 3, -1, -1);
            }

            oam = MenuGraphics::drawNumber(18, field_B0, oam, 191, 5, 3, 6, 6);
            oam = MenuGraphics::drawSprite(oam, 200, 16, 0, 1, 0, 243, 2, 1, 0, 0);
            oam = MenuGraphics::drawSprite(oam, 210, 12, 0, 0, 0, 242, 2, 1, 0, 0);

            for (int i = 0; i < 2; i++) {
                if ((field_B6 >> i) & 1) {
                    oam = MenuGraphics::drawSprite(oam, i * 3 + 217, i * 8 + 8, 0, 1, 0, i * 2 + 604, 2,
                                                   2, 0, 0);
                }
            }
        }

        if (field_BD == 0 || (field_BE & 1) == 0) {
            if (field_C5 < 2) {
                oam = MenuGraphics::drawSprite(oam, 160, 24, 0, 1, 1, 632, 2, 0, 0, 0);
            } else if (field_C5 < 4) {
                oam = MenuGraphics::drawSprite(oam, 160, 24, 0, 2, 2, 636, 2, 0, 0, 0);
            } else {
                oam = MenuGraphics::drawSprite(oam, 160, 24, 0, 2, 2, 644, 2, 0, 0, 0);
                oam = MenuGraphics::drawSprite(oam, 160, 56, 0, 0, 1, 652, 2, 0, 0, 0);
            }
        } else if (field_C5 == 0) {
            oam = MenuGraphics::drawSprite(oam, 160, 24, 0, 1, 1, 342, 2, 0, 0, 0);
        } else if (field_C5 < 3) {
            oam = MenuGraphics::drawSprite(oam, 160, 24, 0, 1, 1, 632, 2, 0, 0, 0);
        } else if (field_C5 < 5) {
            oam = MenuGraphics::drawSprite(oam, 160, 24, 0, 2, 2, 636, 2, 0, 0, 0);
        } else {
            oam = MenuGraphics::drawSprite(oam, 160, 24, 0, 2, 2, 644, 2, 0, 0, 0);
            oam = MenuGraphics::drawSprite(oam, 160, 56, 0, 0, 1, 652, 2, 0, 0, 0);
        }
    }

    if (field_BD != 0) {
        if (field_BE & 1) {
            if (field_C0 & 0x80) {
                oam = MenuGraphics::drawSprite(oam, 8, 67, 0, 2, 2, (field_C0 & 0x7F) * 8 + 608, 2, 2,
                                               0, 0);
            } else {
                oam = MenuGraphics::drawSprite(oam, 24, 32, 0, 2, 2, 608, 2, 2, 0, 0);
                oam = MenuGraphics::drawSprite(oam, 24, 58, 0, 2, 2, 616, 2, 2, 0, 0);
            }
        } else {
            oam = MenuGraphics::drawSprite(oam, 0, 0, 0, 0, 2, 544, 1, 2, 0, 0);
        }
    }

    if ((field_BD == 0 || (field_BE & 1) == 0 || (field_C0 & 0x80)) && field_A8 > 6) {
        for (int i = 0; i < 2; i++) {
            oam = MenuGraphics::drawSprite(oam, 80, i * 72 + ((field_C0 & 0x80) == 0 ? 16 : 0), 0, 0, 0,
                                           103, 0, 2, 0, i);
        }
    }

    if (field_BD == 0) {
        int index = (field_C4 & 0x7F) - field_C5;

        if (index < 0) {
            index = field_A8 + (field_C4 & 0x7F) - field_C5;
        }

        for (int i = 0; i < (field_A8 > 5 ? 6 : field_A8); i++) {
            int item = field_40[index];
            int wornBy = 0;
            u16 tile;

            if (index < field_AA) {
                tile = dItems[item].field_2 + 460;
            } else if (field_AA <= index && index < field_AA + field_AE && field_AE != 0) {
                if (item == dword_3000FF4->field_0[0].pants
                    && item == dword_3000FF4->field_0[1].pants) {
                    wornBy = 3;
                } else if (item == dword_3000FF4->field_0[0].pants) {
                    wornBy = 1;
                } else if (item == dword_3000FF4->field_0[1].pants) {
                    wornBy = 2;
                }

                tile = dPants[item].field_11 + 474;
            } else if (field_AA + field_AE <= index && index < field_A8 && field_AC != 0) {
                if (item == dword_3000FF4->field_0[0].badge
                    && item == dword_3000FF4->field_0[1].badge) {
                    wornBy = 3;
                } else if (item == dword_3000FF4->field_0[0].badge) {
                    wornBy = 1;
                } else if (item == dword_3000FF4->field_0[1].badge) {
                    wornBy = 2;
                }

                tile = 474;
            }

            oam = MenuGraphics::drawNumber(17, field_58[index], oam, 136, i * 11 + 20, 3, -1, -1);
            oam = MenuGraphics::drawSprite(oam, 28, i * 11 + 24, 0, 0, 0, tile, 2, 2, 0, 0);

            if (wornBy == 3) {
                for (int j = 0; j < 2; j++) {
                    oam = MenuGraphics::drawSprite(oam, j * 6 + 14, i * 11 + 24, 0, 0, 0, j + 240, 2, 2,
                                                   0, 0);
                }
            } else if (wornBy != 0) {
                oam = MenuGraphics::drawSprite(oam, 20, i * 11 + 24, 0, 0, 0, wornBy + 239, 2, 2, 0, 0);
            }

            index++;

            if (index >= field_A8) {
                index = 0;
            }
        }
    } else if (field_BE & 1) {
        if (field_C0 & 0x80) {
            int index = (field_C4 & 0x7F) - field_C5;

            if (index < 0) {
                index = field_A8 + (field_C4 & 0x7F) - field_C5;
            }

            for (int i = 0; i < (field_A8 > 5 ? 6 : field_A8); i++) {
                int item = field_40[index] & 0x7F;
                int wornBy = 0;
                u16 price;
                u16 tile;

                if (field_C0 & 0x7F) {
                    if (item == dword_3000FF4->field_0[0].badge
                        && item == dword_3000FF4->field_0[1].badge) {
                        wornBy = 3;
                    } else if (item == dword_3000FF4->field_0[0].badge) {
                        wornBy = 1;
                    } else if (item == dword_3000FF4->field_0[1].badge) {
                        wornBy = 2;
                    }

                    price = field_58[index];
                    tile = 474;
                } else {
                    if (item == dword_3000FF4->field_0[0].pants
                        && item == dword_3000FF4->field_0[1].pants) {
                        wornBy = 3;
                    } else if (item == dword_3000FF4->field_0[0].pants) {
                        wornBy = 1;
                    } else if (item == dword_3000FF4->field_0[1].pants) {
                        wornBy = 2;
                    }

                    price = field_58[index];
                    tile = dPants[item].field_11 + 474;
                }

                oam = MenuGraphics::drawNumber(17, price, oam, 136, i * 11 + 4, 3, -1, -1);
                oam = MenuGraphics::drawSprite(oam, 28, i * 11 + 8, 0, 0, 0, tile, 2, 2, 0, 0);

                if (wornBy == 3) {
                    for (int j = 0; j < 2; j++) {
                        oam = MenuGraphics::drawSprite(oam, j * 6 + 14, i * 11 + 8, 0, 0, 0, j + 240, 2,
                                                       2, 0, 0);
                    }
                } else if (wornBy != 0) {
                    oam = MenuGraphics::drawSprite(oam, 20, i * 11 + 8, 0, 0, 0, wornBy + 239, 2, 2, 0,
                                                   0);
                }

                if (field_40[index] & 0x80) {
                    oam = MenuGraphics::drawSprite(oam, 12, i * 11 + 8, 0, 1, 0, 247, 2, 2, 0, 0);
                }

                index++;

                if (index >= field_A8) {
                    index = 0;
                }
            }
        }
    } else {
        int index = (field_C4 & 0x7F) - field_C5;

        if (index < 0) {
            index = field_A8 + (field_C4 & 0x7F) - field_C5;
        }

        for (int i = 0; i < (field_A8 > 5 ? 6 : field_A8); i++) {
            int item = field_40[index] & 0x7F;

            oam = MenuGraphics::drawNumber(17, field_58[index], oam, 136, i * 11 + 20, 3, -1, -1);
            oam = MenuGraphics::drawSprite(oam, 28, i * 11 + 24, 0, 0, 0, dItems[item].field_1 + 456, 2,
                                           2, 0, 0);

            if (field_40[index] & 0x80) {
                oam = MenuGraphics::drawSprite(oam, 12, i * 11 + 24, 0, 1, 0, 247, 2, 2, 0, 0);
            }

            index++;

            if (index >= field_A8) {
                index = 0;
            }
        }
    }

    oam = MenuGraphics::drawNumber(16, dword_3000FF4->field_88, oam, 192, 72, 4, -1, 7);

    if (field_BD != 0) {
        if (field_BE & 1) {
            if (field_C0 & 0x80) {
                u8* counts[2] = { dword_3000FF4->field_F2, dword_3000FF4->field_BA };

                if (field_C0 & 0x7F) {
                    oam = MenuGraphics::drawSprite(oam, 192, 44, 0, 0, 0, 474, 2, 2, 0, 0);
                } else {
                    oam = MenuGraphics::drawSprite(
                        oam, 192, 44, 0, 0, 0, dPants[field_40[field_C4 & 0x7F] & 0x7F].field_11 + 474,
                        2, 2, 0, 0);
                }

                if (counts[field_C0 & 0x7F][field_40[field_C4 & 0x7F] & 0x7F] == 0xFF) {
                    oam = MenuGraphics::drawNumber(9, 0, oam, 192, 48, 2, -1, -1);
                } else {
                    oam = MenuGraphics::drawNumber(
                        9, counts[field_C0 & 0x7F][field_40[field_C4 & 0x7F] & 0x7F], oam, 192, 48, 2,
                        -1, -1);
                }
            }
        } else {
            oam = MenuGraphics::drawSprite(oam, 192, 44, 0, 0, 0,
                                           dItems[field_40[field_C4 & 0x7F] & 0x7F].field_1 + 456, 2, 2,
                                           0, 0);

            if (dword_3000FF4->field_8A[field_40[field_C4 & 0x7F] & 0x7F] == 0xFF) {
                oam = MenuGraphics::drawNumber(9, 0, oam, 192, 48, 2, -1, -1);
            } else {
                oam = MenuGraphics::drawNumber(
                    9, dword_3000FF4->field_8A[field_40[field_C4 & 0x7F] & 0x7F], oam, 192, 48, 2, -1,
                    -1);
            }
        }
    } else {
        int item = field_40[field_C4 & 0x7F] & 0x7F;
        u16 tile;
        u8 count;

        if ((field_C4 & 0x7F) < field_AA) {
            tile = dItems[item].field_2 + 460;
            count = dword_3000FF4->field_8A[item];
        } else if (field_AA <= (field_C4 & 0x7F) && (field_C4 & 0x7F) < field_AA + field_AE
                   && field_AE != 0) {
            tile = dPants[item].field_11 + 474;
            count = dword_3000FF4->field_F2[item];
        } else if (field_AA + field_AE <= (field_C4 & 0x7F) && (field_C4 & 0x7F) < field_A8
                   && field_AC != 0) {
            tile = 474;
            count = dword_3000FF4->field_BA[item];
        }

        oam = MenuGraphics::drawSprite(oam, 192, 44, 0, 0, 0, tile, 2, 2, 0, 0);
        oam = MenuGraphics::drawNumber(9, count, oam, 192, 48, 2, -1, -1);
    }

    if ((field_C4 & 0x80) && ((field_BE & 1) == 0 || field_BD == 0)) {
        oam = MenuGraphics::drawNumber(9, field_C2, oam, 156, 104, 3, -1, -1);
        oam = MenuGraphics::drawSprite(oam, 179, 109, 0, 0, 0, 76, 1, 0, 0, 0);

        if (field_C3 > 1) {
            for (int i = 0; i < 2; i++) {
                oam = MenuGraphics::drawSprite(oam, 164, i * 19 + 100, 0, 0, 0, 103, 0, 2, 0, i);
            }
        }

        if (field_BD == 0) {
            oam = MenuGraphics::drawNumber(8, field_B2 * field_C2, oam, 187, 104, 4, -1, -1);
        } else {
            oam = MenuGraphics::drawNumber(8, field_B2 * field_C2, oam, 187, 104, 4, -1, -1);
        }
    }

    if (field_BD != 0 && (field_BE & 1) && (field_C4 & 0x80) == 0) {
        if (field_C0 & 0x80) {
            u8 equipped[2] = {
                dword_3000FF4->field_0[field_C1].pants,
                dword_3000FF4->field_0[field_C1].badge,
            };

            if ((field_C0 & 0x7F) == 0) {
                oam = MenuGraphics::drawSprite(oam, 8, 100, 0, 1, 2, 192, 2, 2, 0, 0);
                oam = MenuGraphics::drawSprite(oam, 112, 100, 0, 1, 2, 216, 2, 2, 0, 0);
                oam = MenuGraphics::drawNumber(9, dword_3000FF4->field_0[field_C1].maxHp, oam, 40, 100,
                                               3, -1, -1);
                oam = MenuGraphics::drawNumber(9, dword_3000FF4->field_0[field_C1].def, oam, 144, 100,
                                               3, -1, -1);
                oam = MenuGraphics::drawPantsPreview(oam, field_C1, equipped[field_C0 & 0x7F],
                                                     field_40[field_C4 & 0x7F] & 0x7F, 1);
            } else if ((field_C0 & 0x7F) == 1) {
                oam = MenuGraphics::drawSprite(oam, 8, 100, 0, 1, 2, 200, 2, 2, 0, 0);
                oam = MenuGraphics::drawSprite(oam, 112, 100, 0, 1, 2, 208, 2, 2, 0, 0);
                oam = MenuGraphics::drawNumber(9, dword_3000FF4->field_0[field_C1].maxBp, oam, 40, 100,
                                               3, -1, -1);
                oam = MenuGraphics::drawNumber(9, dword_3000FF4->field_0[field_C1].pow, oam, 144, 100,
                                               3, -1, -1);
                oam = MenuGraphics::drawBadgePreview(oam, field_C1, equipped[field_C0 & 0x7F],
                                                     field_40[field_C4 & 0x7F] & 0x7F, 1);
            }
        }

        oam = MenuGraphics::drawSprite(oam, 28, 70, 0, 0, 1, 334, 1, 0, 0, 0);
        oam = MenuGraphics::drawSprite(oam, 108, 70, 0, 0, 1, 338, 1, 0, 0, 0);
    }

    return oam;
}

#define TMEV_BASE (tmev->field_28->field_4->field_194)

void Shop::sub_812E0D0() {
    FieldManager* parent = (FieldManager*)parentProcess;

    if (field_B8 == 1) {
        struct ShopText* texts[4] = {
            dShop0TextPointers[gGameState.field_8C0],
            dShop1TextPointers[gGameState.field_8C0],
            dShop2TextPointers[gGameState.field_8C0],
            dShop3TextPointers[gGameState.field_8C0],
        };

        if (field_B9 != 1) {
            dword_3001034(0, field_5C, 27 * 3 * TILE_SIZE_4BPP);

            if (field_BD == 0) {
                if ((field_C4 & 0x7F) < field_AA) {
                    sub_8083860(
                        field_5C, 27, 0, 6,
                        dItems[field_40[field_C4 & 0x7F]].texts[gGameState.field_8C0]->description, 1);
                } else if (field_AA <= (field_C4 & 0x7F) && (field_C4 & 0x7F) < field_AA + field_AE
                           && field_AE != 0) {
                    sub_8083860(
                        field_5C, 27, 0, 6,
                        dPants[field_40[field_C4 & 0x7F]].texts[gGameState.field_8C0]->description, 1);
                } else if (field_AA + field_AE <= (field_C4 & 0x7F) && (field_C4 & 0x7F) < field_A8
                           && field_AC != 0) {
                    sub_8083860(
                        field_5C, 27, 0, 6,
                        dBadges[field_40[field_C4 & 0x7F]].texts[gGameState.field_8C0]->description, 1);
                }
            } else if (field_BE & 1) {
                if (field_C0 & 0x80) {
                    if (field_C0 & 0x7F) {
                        sub_8083860(field_5C, 27, 0, 6,
                                    dBadges[field_40[field_C4 & 0x7F] & 0x7F]
                                        .texts[gGameState.field_8C0]
                                        ->description,
                                    1);
                    } else {
                        sub_8083860(field_5C, 27, 0, 6,
                                    dPants[field_40[field_C4 & 0x7F] & 0x7F]
                                        .texts[gGameState.field_8C0]
                                        ->description,
                                    1);
                    }
                }
            } else {
                sub_8083860(
                    field_5C, 27, 0, 6,
                    dItems[field_40[field_C4 & 0x7F] & 0x7F].texts[gGameState.field_8C0]->description,
                    1);
            }

            sub_8018218(field_5C, field_5C - TMEV_BASE, 27 * 3 * TILE_SIZE_4BPP, 32, 0);
        }

        if (field_B9 != 2) {
            dword_3001034(0, field_60, 18 * 11 * TILE_SIZE_4BPP);

            if (field_BD == 0) {
                int index = (field_C4 & 0x7F) - field_C5;

                if (index < 0) {
                    index = field_A8 + (field_C4 & 0x7F) - field_C5;
                }

                for (int i = 0; i < (field_A8 > 5 ? 6 : field_A8); i++) {
                    int item = field_40[index] & 0x7F;
                    int color = 1;

                    if (index < field_AA) {
                        sub_8083860(field_60, 18, 24, i * 11 + 16,
                                    dItems[item].texts[gGameState.field_8C0]->name, color);
                    } else if (field_AA <= index && index < field_AA + field_AE && field_AE != 0) {
                        sub_8083860(field_60, 18, 24, i * 11 + 16,
                                    dPants[item].texts[gGameState.field_8C0]->name, color);
                    } else if (field_AA + field_AE <= index && index < field_A8 && field_AC != 0) {
                        sub_8083860(field_60, 18, 24, i * 11 + 16,
                                    dBadges[item].texts[gGameState.field_8C0]->name, color);
                    }

                    index++;

                    if (index >= field_A8) {
                        index = 0;
                    }
                }
            } else if (field_BE & 1) {
                if (field_C0 & 0x80) {
                    int index = (field_C4 & 0x7F) - field_C5;

                    if (index < 0) {
                        index = field_A8 + (field_C4 & 0x7F) - field_C5;
                    }

                    for (int i = 0; i < (field_A8 > 5 ? 6 : field_A8); i++) {
                        int item = field_40[index] & 0x7F;
                        int color = 9;

                        if (field_C0 & 0x7F) {
                            u16 price = field_58[index];

                            if (((field_C4 & 0x80) && index != (field_C4 & 0x7F))
                                || price > dword_3000FF4->field_88
                                || dword_3000FF4->field_BA[item] == 9) {
                                color = 11;
                            }

                            sub_8083860(field_60, 18, 24, i * 11,
                                        dBadges[item].texts[gGameState.field_8C0]->name, color);
                        } else {
                            u16 price = field_58[index];

                            if (((field_C4 & 0x80) && index != (field_C4 & 0x7F))
                                || price > dword_3000FF4->field_88
                                || dword_3000FF4->field_F2[item] == 9) {
                                color = 11;
                            }

                            sub_8083860(field_60, 18, 24, i * 11,
                                        dPants[item].texts[gGameState.field_8C0]->name, color);
                        }

                        index++;

                        if (index >= field_A8) {
                            index = 0;
                        }
                    }
                } else {
                    sub_8083860(field_60, 18, 28, 31, texts[field_BE]->texts[15], 9);
                    sub_8083860(field_60, 18, 28, 55, texts[field_BE]->texts[16], 9);
                }

                if (field_C0 & 0x7F) {
                    if (dword_3000FF4->field_0[field_C1].badge != 0xFF) {
                        sub_8083860(field_60, 18, 13, 77,
                                    dBadges[dword_3000FF4->field_0[field_C1].badge]
                                        .texts[gGameState.field_8C0]
                                        ->name,
                                    5);
                    }
                } else {
                    sub_8083860(field_60, 18, 13, 77,
                                dPants[dword_3000FF4->field_0[field_C1].pants]
                                    .texts[gGameState.field_8C0]
                                    ->name,
                                5);
                }
            } else {
                int index = (field_C4 & 0x7F) - field_C5;

                if (index < 0) {
                    index = field_A8 + (field_C4 & 0x7F) - field_C5;
                }

                for (int i = 0; i < (field_A8 > 5 ? 6 : field_A8); i++) {
                    int item = field_40[index] & 0x7F;
                    int color = 9;
                    u16 price = field_58[index];

                    if (((field_C4 & 0x80) && index != (field_C4 & 0x7F))
                        || price > dword_3000FF4->field_88 || dword_3000FF4->field_8A[item] == 99) {
                        color = 11;
                    }

                    sub_8083860(field_60, 18, 24, i * 11 + 16,
                                dItems[item].texts[gGameState.field_8C0]->name, color);

                    index++;

                    if (index >= field_A8) {
                        index = 0;
                    }
                }
            }

            sub_8018218(field_60, field_60 - TMEV_BASE, 18 * 11 * TILE_SIZE_4BPP, 32, 0);
        }

        if (field_B9 != 1) {
            dword_3001034(0, field_64, 26 * 4 * TILE_SIZE_4BPP);

            switch (field_BA) {
                case 1:
                    sub_8083860(field_64, 26, 8, 2, texts[field_BE]->texts[8], 5);
                    break;

                case 0:
                    if (field_BD == 0) {
                        if (field_C4 & 0x80) {
                            sub_8083860(field_64, 26, 8, 2, texts[field_BE]->texts[3], 5);
                        }
                    } else if (field_BE & 1) {
                        if (field_C6 & 0x80) {
                            int count = 0;

                            sub_8083860(field_64, 26, 8, 2,
                                        texts[field_BE]->texts[(field_C0 * 2 + 4) & 0x7F], 5);

                            if (field_C0 & 0x7F) {
                                if (!parent->brothersTogether && !parent->field_208_6) {
                                    if (parent->leadingBrother == 0) {
                                        sub_8083860(field_64, 26, count++ * 62 + 3, 18,
                                                    texts[field_BE]->texts[13], 5);
                                    } else {
                                        sub_8083860(field_64, 26, count++ * 62 + 3, 18,
                                                    texts[field_BE]->texts[14], 5);
                                    }
                                } else {
                                    sub_8083860(field_64, 26, count++ * 62 + 3, 18,
                                                texts[field_BE]->texts[13], 5);
                                    sub_8083860(field_64, 26, count++ * 62 + 3, 18,
                                                texts[field_BE]->texts[14], 5);
                                }
                            } else {
                                if ((dPants[field_40[field_C4 & 0x7F] & 0x7F].field_11 & 1)
                                    && !(!parent->brothersTogether && !parent->field_208_6
                                         && parent->leadingBrother == 1)) {
                                    sub_8083860(field_64, 26, count++ * 62 + 3, 18,
                                                texts[field_BE]->texts[13], 5);
                                }

                                if ((dPants[field_40[field_C4 & 0x7F] & 0x7F].field_11 & 2)
                                    && !(!parent->brothersTogether && !parent->field_208_6
                                         && parent->leadingBrother == 0)) {
                                    sub_8083860(field_64, 26, count++ * 62 + 3, 18,
                                                texts[field_BE]->texts[14], 5);
                                }
                            }

                            sub_8083860(field_64, 26, count * 62 + 3, 18,
                                        texts[field_BE]->texts[(field_C0 * 2 + 5) & 0x7F], 5);
                        } else if (field_C4 & 0x80) {
                            sub_8083860(field_64, 26, 8, 2, texts[field_BE]->texts[0], 5);
                            sub_8083860(field_64, 26, 3, 18, texts[field_BE]->texts[11], 5);
                            sub_8083860(field_64, 26, 66, 18, texts[field_BE]->texts[12], 5);
                        } else {
                            u8 equipped[2] = { dword_3000FF4->field_0[field_C1].pants,
                                               dword_3000FF4->field_0[field_C1].badge };
                            u8 effects[2] = { dPants[dword_3000FF4->field_0[field_C1].pants].field_A,
                                              dBadges[dword_3000FF4->field_0[field_C1].badge].field_A };

                            if (field_C0 & 0x80) {
                                u8 effect = 0xFF;

                                if ((field_C0 & 0x7F) == 0) {
                                    if ((dPants[field_40[field_C4 & 0x7F] & 0x7F].field_11 >> field_C1)
                                        & 1) {
                                        effect = dPants[field_40[field_C4 & 0x7F] & 0x7F].field_A;
                                    }
                                } else if ((field_C0 & 0x7F) == 1) {
                                    effect = dBadges[field_40[field_C4 & 0x7F] & 0x7F].field_A;
                                }

                                if (effect < 100) {
                                    u16 x = dEquipmentEffects[effect].field_4 != 0 ? 128 : 107;

                                    if (effect != effects[field_C0 & 0x7F]) {
                                        sub_8083860(
                                            field_64, 26, x, 18,
                                            dEquipmentEffects[effect].texts[gGameState.field_8C0]->name,
                                            5);
                                    }
                                }
                            }

                            if (equipped[field_C0 & 0x7F] != 0xFF && effects[field_C0 & 0x7F] < 100) {
                                u16 x =
                                    dEquipmentEffects[effects[field_C0 & 0x7F]].field_4 != 0 ? 24 : 3;

                                sub_8083860(field_64, 26, x, 18,
                                            dEquipmentEffects[effects[field_C0 & 0x7F]]
                                                .texts[gGameState.field_8C0]
                                                ->name,
                                            5);
                            }
                        }
                    } else if (field_C4 & 0x80) {
                        sub_8083860(field_64, 26, 8, 2, texts[field_BE]->texts[2], 5);
                    }
                    break;
            }

            sub_8018218(field_64, field_64 - TMEV_BASE, 26 * 4 * TILE_SIZE_4BPP, 32, 0);
        }
    } else if (field_B8 == 2) {
        dword_3001034(0, field_5C, 27 * 3 * TILE_SIZE_4BPP);
        field_34->sub_80E9384((int)field_5C - TMEV_BASE);

        dword_3001034(0, field_60, 18 * 11 * TILE_SIZE_4BPP);
        field_34->sub_80E9384((int)field_60 - TMEV_BASE);

        dword_3001034(0, field_64, 26 * 4 * TILE_SIZE_4BPP);
        field_34->sub_80E9384((int)field_64 - TMEV_BASE);

        dword_3001034(0, field_38, 0x800);
    } else if (field_B8 == 3) {
        field_5C = (u8*)field_34->sub_80E9414(27 * 3 * TILE_SIZE_4BPP) + TMEV_BASE;
        dword_3001034(0, field_5C, 27 * 3 * TILE_SIZE_4BPP);
        dword_3001034(0, (void*)(field_5C - TMEV_BASE), 27 * 3 * TILE_SIZE_4BPP);
        sub_8127DB4(field_38, 16, 136, 27, 3, sub_8127E38((u32)field_5C - TMEV_BASE) | 0xE000, 1);

        field_60 = (u8*)field_34->sub_80E9414(18 * 11 * TILE_SIZE_4BPP) + TMEV_BASE;
        dword_3001034(0, field_60, 18 * 11 * TILE_SIZE_4BPP);
        dword_3001034(0, (void*)(field_60 - TMEV_BASE), 18 * 11 * TILE_SIZE_4BPP);
        sub_8127DB4(field_38, 16, 8, 18, 11, sub_8127E38((u32)field_60 - TMEV_BASE) | 0xE000, 1);

        field_64 = (u8*)field_34->sub_80E9414(26 * 4 * TILE_SIZE_4BPP) + TMEV_BASE;
        dword_3001034(0, field_64, 26 * 4 * TILE_SIZE_4BPP);
        dword_3001034(0, (void*)(field_64 - TMEV_BASE), 26 * 4 * TILE_SIZE_4BPP);
        sub_8127DB4(field_38, 16, 104, 26, 4, sub_8127E38((u32)field_64 - TMEV_BASE) | 0xE000, 1);
    }

    if (field_B9 == 0 || field_B9 == 2) {
        field_B8 = 0;
        field_B9 = 0;
    } else {
        field_B9++;
    }
}

u16 Shop::sub_812EF44(u16 arg1, u8 arg2, u8 arg3, u8 arg4) {
    u16 stat;
    u32 total;
    int i;

    if (arg3 == 3) {
        stat = IWRAM_DIV(dword_3000FF4->field_0[0].field_28 + dword_3000FF4->field_0[1].field_28, 2);
    } else {
        stat = dword_3000FF4->field_0[arg3 >> 1].field_28;
    }

    if (stat <= byte_83C06A6[arg2]) {
        if (arg4) {
            if (arg1) {
                int value = IWRAM_DIV(arg1, 4);
                value += IWRAM_DIV(value * byte_83C06AC[arg2] * 2, 100);
                return value;
            }

            return byte_83C06AC[arg2] * 2;
        }

        if (arg1) {
            return arg1 - IWRAM_DIV(arg1 * byte_83C06AC[arg2], 100);
        }

        return byte_83C06AC[arg2];
    }

    stat -= byte_83C06A6[arg2];
    total = byte_83C06AC[arg2] << 8;

    for (i = 0; i < 5; i++) {
        u32 previous = i ? dword_83C072C[arg2][i - 1] : byte_83C06AC[arg2] << 8;
        u32 count = IWRAM_DIV(dword_83C072C[arg2][i] - previous, dword_83C06B4[arg2][i]);

        if (IWRAM_MOD(dword_83C072C[arg2][i], dword_83C06B4[arg2][i])) {
            count++;
        }

        if (count >= stat) {
            total += dword_83C06B4[arg2][i] * stat;

            if (total > 0x3200) {
                total = 0x3200;
            }
            break;
        }

        total += dword_83C06B4[arg2][i] * count;
        stat -= count;

        if (total > 0x3200) {
            total = 0x3200;
            break;
        }
    }

    total &= ~0xFF;

    if (arg4) {
        if (arg1) {
            int value = IWRAM_DIV(arg1, 4);
            value += IWRAM_DIV(value * total * 2, 0x6400);
            return value;
        }

        return (total >> 8) * 2;
    }

    if (arg1) {
        return arg1 - IWRAM_DIV(arg1 * total, 0x6400);
    }

    return total >> 8;
}

void Shop::sub_812F1E4() {
    if ((field_C4 & 0x7F) < field_AA) {
        field_B6 = 3;
        field_B4 = dItems[field_40[field_C4 & 0x7F]].field_3;
    } else if (field_AA <= (field_C4 & 0x7F) && (field_C4 & 0x7F) < field_AA + field_AE && field_AE) {
        field_B6 = dPants[field_40[field_C4 & 0x7F]].field_11;
        field_B4 = dPants[field_40[field_C4 & 0x7F]].field_E;
    } else if (field_AA + field_AE <= (field_C4 & 0x7F) && (field_C4 & 0x7F) < field_A8 && field_AC) {
        field_B6 = 3;
        field_B4 = dBadges[field_40[field_C4 & 0x7F]].field_E;
    }

    field_B0 = sub_812EF44(0, field_B4, field_B6, 1);
}

void Shop::sub_812F2F8() {
    int i;

    CpuFill32(-1, field_40, 0x100);
    CpuFill32(-1, field_54, 0x200);
    CpuFill32(-1, field_58, 0x200);

    field_AA = sub_8116B48(field_40, 3, 0);
    field_48 = field_40 + field_AA;
    field_AE = sub_811795C(0, field_48, 1);
    field_44 = field_48 + field_AE;
    field_AC = sub_811795C(1, field_44, 1);
    field_A8 = field_AA + field_AE + field_AC;

    for (i = 0; i < field_A8; i++) {
        if (i < field_AA) {
            field_54[i] = dItems[field_40[i]].field_A;
            field_58[i] = sub_812EF44(dItems[field_40[i]].field_A, dItems[field_40[i]].field_3, 3, 1);
        } else if (field_AA <= i && i < field_AA + field_AE && field_AE) {
            field_54[i] = dPants[field_40[i]].field_4;
            field_58[i] = sub_812EF44(dPants[field_40[i]].field_4, dPants[field_40[i]].field_E,
                                      dPants[field_40[i]].field_11, 1);
        } else if (field_AA + field_AE <= i && i < field_A8 && field_AC) {
            field_54[i] = dBadges[field_40[i]].field_4;
            field_58[i] = sub_812EF44(dBadges[field_40[i]].field_4, dBadges[field_40[i]].field_E, 3, 1);
        }
    }
}

void ShopRenderer::update() {
    Shop* shop = (Shop*)parentProcess;
    u16* oam = gGameState.oamCursor;

    if (shop->state > 3) {
        if (shop->field_B8) {
            shop->sub_812E0D0();
        }

        sprites_update();
        sprites_draw();
        gOamNodesSort(gSpriteContext.oamNodes, &gSpriteContext.oamNodes[OAM_NODE_COUNT - 1]);
        oam = gOamNodesCopy(gSpriteContext.oamNodes, oam);
        oam = shop->sub_812CF54(oam);
        gGameState.oamCursor = oam;
    }
}

u8 Shop::sub_812F510() {
    if (!sub_8116620(fade)) {
        return 0;
    }

    return 1;
}

void Shop::sub_812F528() {
    sub_81151E4(fade, 4, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
}

void Shop::sub_812F550() {
    gGameState.field_884 = 0xFFFFFFFF;
    sub_81151E4(fade, 0, 0, 8, 0xFFFF, 0xFFFF, 0, 0);
}
