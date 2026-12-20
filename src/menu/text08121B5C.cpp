#pragma implementation "text08121B5C.h"

#include "global.h"
#include "common.h"
#include "menu/text08121B5C.h"
#include "menu/text08127BC8.h"
#include "text08019778.h"

#define IWRAM_DIV(a, b)                                                                                \
    (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))(a, b))

inline u16* MenuGraphics::writeSprite(u16* oam, u16 y, u8 affineMode, u8 objMode, u8 mosaic, u8 bpp,
                                      u8 shape, u16 x, u8 matrixNum, u8 size, u16 tile, u8 priority,
                                      u8 palette) {
    oam[0] = (shape << 14) | (bpp << 13) | (mosaic << 12) | (objMode << 10) | (affineMode << 8) | y;
    oam[1] = (size << 14) | (matrixNum << 9) | x;
    oam[2] = (palette << 12) | (priority << 10) | tile;
    return oam + 4;
}

inline u16* MenuGraphics::drawSprite(u16* oam, s16 x, s16 y, u8 objMode, u8 shape, u8 size, u16 tile,
                                     u8 priority, u8 palette, u8 hFlip, u8 vFlip) {
    u8 heights[3][4] = {
        { 8, 16, 32, 64 },
        { 8, 8, 16, 32 },
        { 16, 32, 32, 64 },
    };

    //! \bug This should be -heights[shape][size], so sprites partly above the screen aren't drawn.
    if (y < 0 && y < heights[shape][size]) {
        return oam;
    }
    oam = writeSprite(oam, y & 0xFF, 0, objMode, 0, 0, shape, x & 0x1FF, (vFlip << 4) | (hFlip << 3),
                      size, tile, priority, palette);
    return oam;
}

u16* MenuGraphics::drawNumber(u8 flags, int value, u16* oam, u16 x, u16 y, u16 width, int palette,
                              int spacing) {
    u16 digits = sub_80197C4(value);
    u8 digitWidth;
    int i;

    if (spacing == -1) {
        digitWidth = 8;
    } else {
        digitWidth = spacing;
    }

    for (i = 0; i < digits; i++) {
        int divisor = 1;
        int tiles[3] = { 1, 21, 46 };
        u16 digitX = x + i * digitWidth;
        u16 tile;
        u8 digitPalette;
        int j;

        if (width != digits) {
            switch (flags & 0x18) {
                case 0x10:
                    digitX += (width - digits) * digitWidth;
                    break;
                case 8:
                    digitX += (width - digits) * digitWidth >> 1;
                    break;
            }
        }
        for (j = 0; j < digits - i - 1; j++) {
            divisor *= 10;
        }
        tile = tiles[flags & 3] + IWRAM_DIV(value, divisor) * 2 + 0x20;
        value -= IWRAM_DIV(value, divisor) * divisor;
        if (palette != -1) {
            digitPalette = palette;
        } else if (flags & 4) {
            digitPalette = 4;
        } else if (flags & 2) {
            digitPalette = 1;
        } else {
            digitPalette = 0;
        }
        oam = writeSprite(oam, y, 0, 0, 0, 0, 2, digitX, 0, 0, tile, 1, digitPalette);
    }
    return oam;
}

u8 MenuGraphics::drawNumberUnused(u8 flags, int value, struct OamData* oam, u16 x, u16 y, u16 width) {
    u16 digits = sub_80197C4(value);
    u8 digitWidth = 8;
    int i;

    for (i = 0; i < digits; i++) {
        int divisor = 1;
        int j;

        oam->y = y;
        oam->objMode = 0;
        oam->bpp = 0;
        oam->shape = 2;
        oam->x = x + i * digitWidth;
        if (width != digits) {
            switch (flags & 0x18) {
                case 0x10:
                    oam->x += (width - digits) * digitWidth;
                    break;
                case 8:
                    oam->x += (width - digits) * digitWidth >> 1;
                    break;
            }
        }
        oam->size = 0;
        for (j = 0; j < digits - i - 1; j++) {
            divisor *= 10;
        }
        if (flags & 1) {
            oam->tileNum = IWRAM_DIV(value, divisor) * 2 + 0x35;
        } else {
            oam->tileNum = IWRAM_DIV(value, divisor) * 2 + 0x21;
        }
        value -= IWRAM_DIV(value, divisor) * divisor;
        oam->priority = 1;
        if (flags & 4) {
            oam->paletteNum = 4;
        } else {
            oam->paletteNum = 0;
        }
        oam++;
    }
    return digits;
}

u16* MenuGraphics::drawCoinsAndPlayTime(u16* oam, u8 hours, u8 minutes, u16 coins) {
    oam = drawNumber(0x10, coins, oam, 136, 40, 4, -1, 7);

    if (hours > 99) {
        oam = drawNumber(2, 99, oam, 186, 40, 1, -1, -1);
    } else {
        if (hours < 10) {
            oam = drawNumber(2, 0, oam, 186, 40, 1, -1, -1);
        }
        oam = drawNumber(0x12, hours, oam, 186, 40, 2, -1, 6);
    }

    if (minutes > 59) {
        oam = drawNumber(2, 59, oam, 200, 40, 1, -1, -1);
    } else {
        if (minutes < 10) {
            oam = drawNumber(2, 0, oam, 200, 40, 1, -1, -1);
        }
        oam = drawNumber(0x12, minutes, oam, 200, 40, 2, -1, 6);
    }

    oam = drawSprite(oam, 197, 40, 0, 2, 0, 0x4A, 2, 1, 0, 0);
    oam = drawSprite(oam, 124, 32, 0, 1, 3, 0xAC, 2, 1, 0, 0);
    oam = drawSprite(oam, 188, 32, 0, 0, 2, 0xCC, 2, 1, 0, 0);
    return oam;
}

u16* MenuGraphics::drawPortraitBackgrounds(u16* oam, u8 arg1, u8 arg2) {
    u16 tiles[2] = { arg1 ? 0xD4 : 0xC0, arg2 ? 0xD4 : 0xC0 };
    u8 palettes[2] = { arg1 ? 3 : 2, arg2 ? 3 : 2 };
    int i;

    for (i = 0; i < 2; i++) {
        oam = MenuGraphics::drawSprite(oam, 172 - i * 40, 68, 0, 0, 2, tiles[i] + 0x20, 3, palettes[i],
                                       0, 0);
        oam = drawSprite(oam, 172 - i * 40, 100, 0, 1, 1, tiles[i] + 0x30, 3, palettes[i], 0, 0);
    }
    return oam;
}

u16* MenuGraphics::drawLevels(u16* oam, u8 arg1, u8 arg2, u8 onlyFirst) {
    u8 levels[2] = { arg1, arg2 };
    int i;

    for (i = 0; i < 2; i++) {
        if (i != 0 && onlyFirst) {
            break;
        }
        oam = drawSprite(oam, 160 - i * 40, 96, 0, 1, 1, 0x98, 0, 0, 0, 0);
        oam = drawNumber(0x10, levels[i], oam, 185 - i * 40, 89, 2, -1, -1);
    }
    return oam;
}

u16* MenuGraphics::drawStat(u16* oam, u8 brother, u8 stat) {
    int x = (((stat - 100) & 2) >> 1) * 104;

    switch (stat) {
        case 100:
            oam = drawNumber(8, dword_3000FF4->field_0[brother].maxHp, oam, x + 72, 100, 3, -1, -1);
            break;
        case 103:
            oam = drawNumber(8, dword_3000FF4->field_0[brother].def, oam, x + 72, 100, 3, -1, -1);
            break;
        case 101:
            oam = drawNumber(8, dword_3000FF4->field_0[brother].maxBp, oam, x + 72, 100, 3, -1, -1);
            break;
        case 102:
            oam = drawNumber(8, dword_3000FF4->field_0[brother].pow, oam, x + 72, 100, 3, -1, -1);
            break;
    }
    oam = drawSprite(oam, x + 64, 100, 0, 2, 0, 0x6C, 2, 2, 0, 0);
    return oam;
}

u16* MenuGraphics::drawPantsPreview(u16* oam, u8 brother, u8 oldItem, u8 newItem, u8 arg4) {
    int value;

    if (dword_3000FF4->field_F2[newItem] == 1 && dword_3000FF4->field_0[brother ^ 1].pants == newItem
        && !arg4) {
        return oam;
    }
    if (((dPants[newItem].field_11 >> brother) & 1) == 0) {
        return oam;
    }

    if (dPants[newItem].field_6 == 100) {
        value = dword_3000FF4->field_0[brother].baseMaxHp + dPants[newItem].field_8;
    } else if (dPants[newItem].field_A == 100) {
        value = dword_3000FF4->field_0[brother].baseMaxHp + dPants[newItem].field_C;
    } else {
        value = dword_3000FF4->field_0[brother].baseMaxHp;
    }
    if (value > 999) {
        value = 999;
    }
    if (value != 0) {
        oam = drawNumber(8, value, oam, 72, 100, 3, -1, -1);
        if (dword_3000FF4->field_0[brother].maxHp < value) {
            oam = drawSprite(oam, 64, 100, 0, 2, 0, 0x6C, 2, 2, 0, 0);
        } else if (dword_3000FF4->field_0[brother].maxHp > value) {
            oam = drawSprite(oam, 64, 100, 0, 2, 0, 0x6E, 2, 2, 0, 0);
        } else {
            oam = drawSprite(oam, 64, 108, 0, 0, 0, 0x4D, 2, 0, 0, 0);
        }
    }

    if (dPants[newItem].field_6 == 103) {
        value = dword_3000FF4->field_0[brother].baseDef + dPants[newItem].field_8;
    } else if (dPants[newItem].field_A == 103) {
        value = dword_3000FF4->field_0[brother].baseDef + dPants[newItem].field_C;
    } else {
        value = dword_3000FF4->field_0[brother].baseDef;
    }
    if (value > 999) {
        value = 999;
    }
    if (value != 0) {
        oam = drawNumber(8, value, oam, 176, 100, 3, -1, -1);
        if (dword_3000FF4->field_0[brother].def < value) {
            oam = drawSprite(oam, 168, 100, 0, 2, 0, 0x6C, 2, 2, 0, 0);
        } else if (dword_3000FF4->field_0[brother].def > value) {
            oam = drawSprite(oam, 168, 100, 0, 2, 0, 0x6E, 2, 2, 0, 0);
        } else {
            oam = drawSprite(oam, 168, 108, 0, 0, 0, 0x4D, 2, 0, 0, 0);
        }
    }

    oam = drawEffectPreview(oam, dPants[oldItem].field_A, dPants[newItem].field_A);
    return oam;
}

u16* MenuGraphics::drawBadgePreview(u16* oam, u8 brother, u8 oldItem, u8 newItem, u8 arg4) {
    int value;

    if (dword_3000FF4->field_BA[newItem] == 1 && dword_3000FF4->field_0[brother ^ 1].badge == newItem
        && !arg4) {
        return oam;
    }

    if (dBadges[newItem].field_6 == 101) {
        value = dword_3000FF4->field_0[brother].baseMaxBp + dBadges[newItem].field_8;
    } else if (dBadges[newItem].field_A == 101) {
        value = dword_3000FF4->field_0[brother].baseMaxBp + dBadges[newItem].field_C;
    } else {
        value = dword_3000FF4->field_0[brother].baseMaxBp;
    }
    if (value > 999) {
        value = 999;
    }
    if (value != 0) {
        oam = drawNumber(8, value, oam, 72, 100, 3, -1, -1);
        if (dword_3000FF4->field_0[brother].maxBp < value) {
            oam = drawSprite(oam, 64, 100, 0, 2, 0, 0x6C, 2, 2, 0, 0);
        } else if (dword_3000FF4->field_0[brother].maxBp > value) {
            oam = drawSprite(oam, 64, 100, 0, 2, 0, 0x6E, 2, 2, 0, 0);
        } else {
            oam = drawSprite(oam, 64, 108, 0, 0, 0, 0x4D, 2, 0, 0, 0);
        }
    }

    if (dBadges[newItem].field_6 == 102) {
        value = dword_3000FF4->field_0[brother].basePow + dBadges[newItem].field_8;
    } else if (dBadges[newItem].field_A == 102) {
        value = dword_3000FF4->field_0[brother].basePow + dBadges[newItem].field_C;
    } else {
        value = dword_3000FF4->field_0[brother].basePow;
    }
    if (value > 999) {
        value = 999;
    }
    if (value != 0) {
        oam = drawNumber(8, value, oam, 176, 100, 3, -1, -1);
        if (dword_3000FF4->field_0[brother].pow < value) {
            oam = drawSprite(oam, 168, 100, 0, 2, 0, 0x6C, 2, 2, 0, 0);
        } else if (dword_3000FF4->field_0[brother].pow > value) {
            oam = drawSprite(oam, 168, 100, 0, 2, 0, 0x6E, 2, 2, 0, 0);
        } else {
            oam = drawSprite(oam, 168, 108, 0, 0, 0, 0x4D, 2, 0, 0, 0);
        }
    }

    if (oldItem == 0xFF) {
        oam = drawEffectPreview(oam, 0xFF, dBadges[newItem].field_A);
    } else {
        oam = drawEffectPreview(oam, dBadges[oldItem].field_A, dBadges[newItem].field_A);
    }
    return oam;
}

u16* MenuGraphics::drawEffectPreview(u16* oam, u8 oldEffect, u8 newEffect) {
    if (oldEffect < 100) {
        if (oldEffect != newEffect && oldEffect != 0xFF) {
            oam = drawSprite(oam, 32, 120, 0, 0, 1, 0x148, 0, 0, 0, 0);
        }
        if (dEquipmentEffects[oldEffect].field_4) {
            oam = drawSprite(oam, 8, 116, 0, 1, 2, dEquipmentEffects[oldEffect].field_4 * 8 - 0x260, 2,
                             2, 0, 0);
        }
    }
    if (newEffect < 100 && oldEffect != newEffect && dEquipmentEffects[newEffect].field_4) {
        oam = drawSprite(oam, 112, 116, 0, 1, 2, dEquipmentEffects[newEffect].field_4 * 8 - 0x260, 2, 2,
                         0, 0);
    }
    return oam;
}

void MenuGraphics::loadLanguageTiles(void* tiles) {
    sub_8127E50(sub_8127ECC(gGameState.field_8C0 + 7, NULL), (u8*)tiles + 0x840, 0);
}
