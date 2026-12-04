#include "global.h"
#include "common.h"
#include "heap.h"
#include "menu/menu.h"
#include "menu/save_menu.h"
#include "menu/text08122BA0.h"

void createMenu(int arg0, int saveMenu) {
    if (saveMenu == 0) {
        new (0, "MENU", 0) Menu(8, "MENU", arg0, -2, 0);
    } else {
        new (0, "SAVE", 0) SaveMenu(8, "SAVE", -2);
    }
}
