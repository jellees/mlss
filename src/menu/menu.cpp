#include "global.h"
#include "common.h"
#include "sprite.h"
#include "heap.h"
#include "event/event.h"
#include "menu/menu.h"
#include "asm_processes.h"
#include "background_task.h"
#include "decompress.h"
#include "field/field.h"
#include "menu/text08127BC8.h"

Menu::Menu(u8 priority, char* label, int arg3, int arg4, int arg5) : Process(priority, label) {
    this->field_151 = arg3;
    this->input = &gGameState.input;
    this->enabledKeys = gGameState.enabledKeys;
    gGameState.enabledKeys = KEYS_MASK;
    this->repeatDelay = this->input->repeatDelay;
    this->repeatInterval = this->input->repeatInterval;
    this->input->repeatDelay = 10;
    this->input->repeatInterval = 8;

    BUFFER_REG_DISPCNT = 0;
    BUFFER_REG_BLDCNT = 0;

    this->tmdr = new (0, "TMDR", 1) MenuRenderer(8, "TMDR");
    this->fade = new (0, "FADE", 1) PANM(8, "FADE", 8);
    this->field_2C = sub_801B75C(operator new(0x10, 0, "BSPL", 1));
    this->tmdr->parentProcess = this;
}

Menu::~Menu() {
    int i;

    BUFFER_REG_DISPCNT = 0;
    BUFFER_REG_WININ = 0;
    BUFFER_REG_WINOUT = 0;
    BUFFER_REG_BLDCNT = 0;

    for (i = 10; i >= 0; i--) {
        if (this->field_1E0[i]) {
            operator delete[](this->field_1E0[i]);
        }
    }

    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
        && this->field_151 == 0xFF && this->field_28) {
        sub_8059E5C(this->field_28, 3);
    }

    if (this->tmev) {
        sub_80FAFD8(this->tmev, 3);
    }

    sprite_context_release();

    for (i = 1; i >= 0; i--) {
        if (this->field_258[i]) {
            operator delete[](this->field_258[i]);
        }
    }
    if (this->field_158) {
        operator delete[](this->field_158);
    }
    if (this->field_88) {
        operator delete[](this->field_88);
    }
    if (this->field_144) {
        operator delete[](this->field_144);
    }
    if (this->field_220) {
        operator delete[](this->field_220);
    }
    operator delete(this->field_2C);

    if (this->fade) {
        sub_81166AC(this->fade, 3);
    }

    if (this->tmdr) {
        delete this->tmdr;
    }
}

#define VRAM_ALIGN_800(offset)                                                                         \
    if (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_8198350 - (u8*)&loc_8198220)))(offset,    \
                                                                                            0x800)) {  \
        offset = (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))( \
                      offset, 0x800)                                                                   \
                  << 11)                                                                               \
                 + 0x800;                                                                              \
    }

void Menu::update() {
    FieldManager* parent = (FieldManager*)this->parentProcess;

    switch (this->state) {
        case 0: {
            dword_3001034(0, (void*)VRAM, 0x10000);
            this->field_220 = new (1, "MMSB", 1) u8[0x800];
            this->field_144 = new (1, "MRST", 1) u16[160];
            dword_3000FE8 = dword_3000FE4 = this->field_144;
            for (int i = 0; i < 160; i++) {
                u16 y = i;
                int halfWidth;
                u16 window;

                if (y <= 46) {
                    y = 46 - y;
                } else {
                    y = y - 46;
                }
                halfWidth = 0;
                if (y <= 29) {
                    halfWidth = ((int (*)(int))dword_3001038)(29 * 29 - y * y);
                }
                window = 0;
                if (halfWidth < 40) {
                    window = (40 - halfWidth) << 8 | (40 + halfWidth);
                }
                dword_3000FE4[i] = window;
            }
            dword_3000FE4 = dword_3000FE8;
            this->field_88 = new (1, "MBGW", 1) u16[32];
            this->field_158 = new (1, "MEVD", 1) u8[0x300];
            if (this->field_151 == 0xFF) {
                this->field_14F = 0;
                this->field_189 = 0;
                this->field_18A =
                    CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225) ? 4 : 3;
            } else {
                this->field_14F = stru_83BA9F0[this->field_151].field_C;
                switch (this->field_14F) {
                    case 0:
                        this->field_189 = 0;
                        break;
                    case 1:
                        this->field_189 = 0;
                        break;
                }
                this->field_18A =
                    CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225) ? 4 : 3;
            }
            this->field_164 = 1;
            this->field_167 = 0;
            this->field_152 = 0;
            this->field_153 = 0;
            this->field_154 = 0;
            this->field_155 = 0;
            this->field_191[0] = sub_8116B48(this->field_8C, 3, 0);
            this->field_191[1] = sub_8116B48(this->field_A6, 1, 1);
            this->field_191[2] = sub_8116B48(this->field_DA, 1, 2);
            this->field_194 = 0;
            for (int i = 0; i < 3; i++) {
                this->field_18B[i] = 0;
                this->field_18E[i] = 0;
            }
            for (int i = 0; i < 3; i++) {
                if (this->field_191[i]) {
                    this->field_194 = i;
                    break;
                }
            }
            this->field_197 = 0;
            this->field_198 = 0;
            this->field_199 = 0;
            this->field_19A = 0;
            this->field_19B = 0;
            this->field_19E = 0;
            this->field_19F = 0;
            this->field_1A0 = 0;
            this->field_1A6 = 0;
            this->field_1A4 = 45;
            this->field_1A5 = 0;
            this->field_1A1[0] = sub_811795C(0, this->field_DE, 0);
            this->field_1A1[1] = sub_811795C(1, this->field_10C, 0);
            this->field_1A1[2] = sub_811795C(2, this->field_138, 0);
            this->field_1BC = 0;
            this->field_1BD = 0;
            this->field_156 = 0;
            this->field_1BE = 0;
            if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
                && this->field_151 == 0xFF) {
                u32** font = sub_81980C8(1);

                this->field_1BF[parent->leadingBrother] = stru_83A78D4[parent->roomId].mapIconIndex;
                if (parent->brothersTogether || parent->field_2D8_0 == 0x1F) {
                    this->field_1BF[1 - parent->leadingBrother] =
                        stru_83A78D4[parent->roomId].mapIconIndex;
                } else {
                    this->field_1BF[1 - parent->leadingBrother] =
                        stru_83A78D4[parent->followerRoomId].mapIconIndex;
                }
                if (this->field_1BF[parent->leadingBrother] == 0) {
                    this->field_1BE = 0xFF;
                } else {
                    for (int i = 0; i < 2; i++) {
                        u8* text;
                        u8* tiles;

                        this->field_1C1[i] = 0;
                        if (i != 0) {
                            if (CommonEvent::getGlobalVariable(0x1BC8) == 0
                                || this->field_1BF[parent->leadingBrother]
                                       == CommonEvent::getGlobalVariable(0x1BC8)) {
                                this->field_258[i] = NULL;
                                break;
                            }
                            if (this->field_1BF[parent->leadingBrother] == 53
                                && CommonEvent::getGlobalVariable(0x1BC8) == 16) {
                                this->field_258[i] = NULL;
                                break;
                            }
                            if (this->field_1BF[parent->leadingBrother] == 2
                                && CommonEvent::getGlobalVariable(0x1BC8) == 3) {
                                this->field_258[i] = NULL;
                                break;
                            }
                            text = sub_81232E0(
                                stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].nameIndex);
                        } else {
                            text = sub_8123308(parent->roomId);
                        }
                        while (*text != 0) {
                            int k;
                            int c;

                            do {
                                c = *text++;
                            } while (c == 0xFF);
                            k = 0xFF - c;
                            if (k == 0xFF) {
                                break;
                            }
                            if (k > 1) {
                                k = 0;
                            } else {
                                if (font[k] == NULL) {
                                    continue;
                                }
                                c = *text++;
                            }
                            this->field_1C1[i] =
                                this->field_1C1[i]
                                + (((font[k][(c / 8) + 1] >> ((c & 7) * 4)) & 0xF) + 1);
                        }
                        if (this->field_1C1[i] == 0) {
                            this->field_258[i] = NULL;
                        } else {
                            this->field_1C1[i] = ((this->field_1C1[i] + 7) & ~7) + 8;
                            // 16 rows of 4bpp pixels, and room to align them to 32 bytes.
                            //! Possible fake match: the cast to u16.
                            this->field_258[i] =
                                new (1, "MMPP", 1) u8[(u16)(this->field_1C1[i] * 16) / 2 + 32];
                            tiles = (u8*)(((u32)this->field_258[i] + 31) & ~31);
                            if (i != 0) {
                                text = sub_81232E0(
                                    stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].nameIndex);
                            } else {
                                text = sub_8123308(parent->roomId);
                            }
                            sub_8127CDC(tiles, this->field_1C1[i] / 8, 0, 0, text, 2);
                        }
                    }
                    if (this->field_258[0]) {
                        this->field_1C3[0] = stru_83BADD4[this->field_1BF[parent->leadingBrother]].x;
                        if (this->field_1C3[0] + this->field_1C1[0] > 239) {
                            this->field_1C3[0] = 239 - this->field_1C1[0];
                        }
                        this->field_1C5[0] =
                            stru_83BADD4[this->field_1BF[parent->leadingBrother]].y + 4;
                        if (this->field_1C5[0] + 16 > 159) {
                            this->field_1C5[0] =
                                stru_83BADD4[this->field_1BF[parent->leadingBrother]].y - 4;
                        }
                    }
                    if (this->field_258[1]) {
                        this->field_1C3[1] = stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].x;
                        if (this->field_1C3[1] + this->field_1C1[1] > 239) {
                            this->field_1C3[1] = 239 - this->field_1C1[1];
                        }
                        this->field_1C5[1] = stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].y + 4;
                        if (this->field_1C5[1] + 12 > 159) {
                            this->field_1C5[1] =
                                stru_83BADD4[CommonEvent::getGlobalVariable(0x1BC8)].y - 4;
                        }
                        if (this->field_1C5[1] - this->field_1C5[0] > -12
                            && this->field_1C5[1] - this->field_1C5[0] < 12) {
                            if (this->field_1C5[0] < 80) {
                                if (this->field_1C5[1] < this->field_1C5[0]) {
                                    this->field_1C5[0] = this->field_1C5[0] + 12;
                                } else {
                                    this->field_1C5[1] = this->field_1C5[1] + 12;
                                }
                            } else {
                                if (this->field_1C5[1] < this->field_1C5[0]) {
                                    this->field_1C5[1] = this->field_1C5[1] - 12;
                                } else {
                                    this->field_1C5[0] = this->field_1C5[0] - 12;
                                }
                            }
                        }
                    }
                }
            } else {
                this->field_258[0] = NULL;
                this->field_258[1] = NULL;
            }
            for (int i = 0; i < 2; i++) {
                this->field_4C[i] = NULL;
            }
            this->field_54 = NULL;
            for (int i = 0; i < 4; i++) {
                this->field_58[i] = NULL;
            }
            for (int i = 0; i < 7; i++) {
                this->field_68[i] = NULL;
            }
            this->field_14D = 0;
            this->field_14E = 4;
            this->field_188 = 0;
            this->field_168 = 0;
            this->field_14A = 0;
            this->state = 1;
            break;
        }

        case 1:
            gBackgroundTask = NULL;
            gGameState.field_884 = 0;
            this->field_170 = sub_8127ECC(0, 0);
            this->field_16C = getDecompressedSize(this->field_170);
            this->field_174 = heap_alloc(1, this->field_16C, "WORK");
            gDecompress(this->field_170, this->field_174);
            this->field_170 = sub_8127ECC(gGameState.field_8C0 + 1, 0);
            sub_8127E50(this->field_170, (u8*)this->field_174 + 0x1400, 0);
            this->state = 2;
            break;

        case 2:
            CpuCopy32(this->field_174, (void*)0x6010400, this->field_16C);
            heap_free(this->field_174);
            this->state = 3;
            break;

        case 3:
            sprite_context_init(this->field_16C + 0x400, 0, 0, 0);
            this->state = 4;
            break;

        case 4:
            sub_811B9E4();
            this->state = 5;
            break;

        case 5:
            this->tmev = (Tmev*)sub_80FB080(operator new(0x2C, 0, "TMEV", 0), 7, "TMEV");
            this->tmev->parentProcess = this;
            dword_3001034(0, (void*)(VRAM + 0x8000), 0x4000);
            this->field_15C = sub_80F92DC(this->tmev, 0, 0xF, (void*)(VRAM + 0x8000), 0x4B00,
                                          this->field_220, 0, 0x7000, 0xF, 0);
            this->field_152 = 3;
            sub_811EE20();
            if (!CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
                || this->field_151 != 0xFF) {
                this->state = 7;
            } else {
                this->state = 6;
            }
            break;

        case 6:
            this->field_28 = (Tmap*)sub_8059704(operator new(0x80, 0, "TMAP", 1), 8, "TMAP", 0x200, 7);
            this->state = 7;
            break;

        case 7:
            this->field_17C = 0;
            this->field_170 = sub_8127ECC(13, 0);
            this->field_178 = getDecompressedSize(this->field_170);
            this->field_174 = heap_alloc(1, this->field_178, "WORK");
            gDecompress(this->field_170, this->field_174);
            this->field_170 = sub_8127ECC(gGameState.field_8C0 + 14, 0);
            sub_8127E50(this->field_170, (u8*)this->field_174 + 0x3800, 0);
            this->state = 8;
            break;

        case 8:
            CpuCopy32(this->field_174, (void*)(VRAM + this->field_17C), this->field_178);
            heap_free(this->field_174);
            this->field_17C += this->field_178;
            VRAM_ALIGN_800(this->field_17C);
            this->state = 9;
            break;

        case 9: {
            u8 ids[16] = { 21, 22, 23, 24, 25, 26, 33, 34, 35, 36, 27, 28, 29, 30, 31, 32 };
            int j = 0;

            for (int i = 0; i < 3; i++) {
                this->field_170 = sub_8127ECC(ids[i], 0);
                this->field_1C8[i] = this->field_17C;
                dword_3001034(0, (void*)(VRAM + this->field_17C), 0x800);
                this->field_178 = sub_8127E50(this->field_170, (void*)(VRAM + this->field_17C), 0);
                this->field_17C += this->field_178;
                VRAM_ALIGN_800(this->field_17C);
            }
            for (int i = 0; i < 11; i++, j++) {
                this->field_1E0[i] = new (1, "MSCR", 1) u8[0x800];
                if (i == 10) {
                    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x220)) {
                        i = 11;
                    }
                    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x222)) {
                        i++;
                    }
                }
                this->field_170 = sub_8127ECC(ids[i + 3], 0);
                this->field_178 = sub_8127E50(this->field_170, this->field_1E0[j], 0);
            }
            this->state = 10;
            break;
        }

        case 10: {
            int size;

            if (gGameState.isGameBoyPlayer == false) {
                this->field_170 = sub_8127ECC(19, &size);
            } else {
                this->field_170 = sub_8127ECC(20, &size);
            }
            CpuCopy32(this->field_170, (void*)BUFFER_PLTT, size);
            gGameState.field_2 = 0xFFFF;
            BUFFER_REG_BG0VOFS = 224;
            BUFFER_REG_BG1HOFS = this->field_88[16] = 0;
            BUFFER_REG_BG1VOFS = this->field_88[17] = 0;
            BUFFER_REG_BG2HOFS = this->field_88[8] = 0;
            BUFFER_REG_BG2VOFS = this->field_88[9] = 0;
            BUFFER_REG_BG3HOFS = this->field_88[0] = 0;
            BUFFER_REG_BG3VOFS = this->field_88[1] = 96;
            BUFFER_REG_BG0CNT = BGCNT_SCREENBASE(this->field_1C8[2] >> 11);
            BUFFER_REG_BG3CNT = BGCNT_SCREENBASE(this->field_1C8[0] >> 11) | BGCNT_PRIORITY(3);
            BUFFER_REG_BG2CNT = BGCNT_SCREENBASE(this->field_1C8[1] >> 11) | BGCNT_PRIORITY(2);
            this->field_17E = 0x3D40;
            BUFFER_REG_WIN0H = 240;
            BUFFER_REG_WIN0V = 0x90A0;
            BUFFER_REG_WININ = 0x3F;
            BUFFER_REG_WINOUT = 0x1F00;
            BUFFER_REG_BLDCNT = 0x1E41;
            BUFFER_REG_BLDALPHA = this->field_14E << 8 | this->field_14D;
            this->state = 11;
            break;
        }

        case 11:
            if (gDecompressJobCount == 0) {
                if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
                    && this->field_151 == 0xFF) {
                    if (this->field_28->field_1C != 0) {
                        break;
                    }
                    CpuCopy32(this->field_28->field_78, (void*)(BUFFER_PLTT + 0xE0), 0xA0);
                    gGameState.field_2 = 0xFFFF;
                }
                gBackgroundTask = runDecompressJobs;
                this->state = 14;
                this->field_152 = 1;
                if (this->field_151 != 0xFF) {
                    sub_80FAF8C(this->tmev, stru_83BA9F0[this->field_151].field_0);
                    this->state = 19;
                }
            }
            break;

        case 14:
            if (this->field_38->paused) {
                play_sfx_80195B4(100, -1);
                sub_8121A20();
                this->field_38->paused = false;
                this->field_188 = 1;
            }
            this->state = 15;
            break;

        case 15:
            if (this->field_38->animationComplete) {
                sprite_hide(this->field_38);
                this->field_188 = 0;
                BUFFER_REG_WININ = 0x1B;
                BUFFER_REG_WINOUT = 0x1F;
                sub_811E7E4();
                this->state = 16;
            }
            break;

        case 12:
            if (this->field_156 != 1) {
                sub_8121A20();
            }
            this->state = 13;
            break;

        case 13:
            if (!sub_81219C4()) {
                this->state = 16;
            }
            break;

        case 16:
            switch (sub_8118FEC()) {
                case 1:
                    break;
                case 2:
                    this->state = 20;
                    break;
            }
            break;

        case 19:
            if (sub_80FAEEC(this->tmev) == 1) {
                this->state = 14;
                sub_80FAF8C(this->tmev, stru_83BA9F0[this->field_151].field_4);
            }
            break;

        case 20:
            sub_81219EC();
            this->state = 21;
            break;

        case 21:
            if (!sub_81219C4()) {
                if (this->field_14F == 2) {
                    runtime_install_interrupt_callback(2, NULL);
                    DmaStop(0);
                }
                *(u16*)BUFFER_PLTT = 0;
                gGameState.field_2 = 1;
                gGameState.enabledKeys = this->enabledKeys;
                this->input->repeatDelay = this->repeatDelay;
                this->input->repeatInterval = this->repeatInterval;
                delete this;
                parent->enable();
            }
            break;
    }
}

u8 Menu::sub_8118FEC() {
    if (this->field_156 != 0) {
        if (this->fade->field_34 - this->fade->field_4A == 5) {
            sub_8116610(this->fade);
            this->field_156 = 2;
        }
        if (this->field_156 == 2) {
            if (this->field_14F <= 4) {
                sub_81165CC(this->fade, 1);
                this->field_156 = 3;
            }
        } else if (this->field_156 == 3) {
            if (sub_8116620(this->fade) == 0) {
                this->field_156 = 0;
                if (this->field_14F == 1 && this->field_194 == 1) {
                    sprite_show(this->field_40);
                }
            }
        }
    } else {
        if (this->field_151 != 0xFF && sub_80FAEEC(this->tmev) == 0) {
            sub_80FAF28(this->tmev);
            return 2;
        }
        switch (this->field_14F) {
            case 0:
                if (sub_81191F4() == 2) {
                    return 2;
                }
                break;
            case 1:
                sub_8119C38();
                break;
            case 2:
                if (this->field_1A6 == 1) {
                    if (!sub_801B1C8(this->field_2C, &this->field_1A8, &this->field_1AC)) {
                        u8* items[3] = { this->field_DE, this->field_10C, this->field_138 };

                        sprite_set_animation(this->field_84, 6);
                        sprite_show(this->field_84);
                        this->field_84->animationEndAction = 2;
                        sub_8117778(this->field_19E & 0x7F,
                                    items[this->field_19E & 0x7F][this->field_1A4], this->field_19F, 0);
                        this->field_1A6 = 2;
                        this->field_152 = 1;
                        this->field_153 = 1;
                        play_sfx_80195B4(103, -1);
                    }
                } else if (this->field_1A6 == 2) {
                    if (this->field_84->animationComplete) {
                        this->field_1A6 = 0;
                    }
                } else {
                    sub_811AB8C();
                }
                break;
            case 3:
                sub_811B478();
                break;
            case 4:
                sub_811B798();
                break;
        }
    }
    return 0;
}
