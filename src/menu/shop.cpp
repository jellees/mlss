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
#include "menu/text08127BC8.h"
#include "music_player.h"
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
