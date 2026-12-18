#include "global.h"

// Only the data of the shop: its code is still in asm/menu/shop.s

// Texts per language and shop
#include "assets/text/shop.inc"

// Texts per language, one array per shop
char** dShop0TextPointers[5] = {
    dShopTexts[0][0], dShopTexts[1][0], dShopTexts[2][0], dShopTexts[3][0], dShopTexts[4][0],
};

char** dShop2TextPointers[5] = {
    dShopTexts[0][2], dShopTexts[1][2], dShopTexts[2][2], dShopTexts[3][2], dShopTexts[4][2],
};

char** dShop1TextPointers[5] = {
    dShopTexts[0][1], dShopTexts[1][1], dShopTexts[2][1], dShopTexts[3][1], dShopTexts[4][1],
};

char** dShop3TextPointers[5] = {
    dShopTexts[0][3], dShopTexts[1][3], dShopTexts[2][3], dShopTexts[3][3], dShopTexts[4][3],
};
