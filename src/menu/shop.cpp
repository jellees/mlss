#include "global.h"
#include "common.h"
#include "main.h"
#include "sprite.h"
#include "heap.h"
#include "asm_processes.h"
#include "event/menu_event_script.h"
#include "menu/shop.h"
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
