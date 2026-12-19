#include "global.h"
#include "assets/localization/shop_text.h"

// Only the data of the shop: its code is still in asm/menu/shop.s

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
