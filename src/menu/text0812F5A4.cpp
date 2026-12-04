#include "global.h"
#include "common.h"
#include "heap.h"
#include "menu/shop.h"
#include "menu/text0812F5A4.h"

void createShop(int arg0, int arg1) {
    new (0, "SHOP", 0) Shop(8, "SHOP", arg0, arg1, -2);
}
