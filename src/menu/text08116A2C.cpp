#pragma implementation "text08116A2C.h"

#include "global.h"
#include "common.h"
#include "random.h"
#include "menu/menu.h"
#include "menu/text08116A2C.h"

#define IWRAM_DIV(a, b)                                                                                \
    (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_819832C - (u8*)&loc_8198220)))(a, b))

#define BRO(brother) (dword_3000FF4->field_0[brother])

extern "C" void* memcpy(void*, const void*, unsigned long);

// Possible fake match: these are probably initializers of the local arrays that they are copied to, but
// this build's compiler pads the initializers of each function to 4 bytes and the original has no
// padding between them.
static const u16 sItemListSizes[3] = { 25, ITEM_LIST_KEY_ITEMS_SIZE, ITEM_LIST_BEANS_SIZE };
static const u8 sEquipmentListSizes[3] = { 46, 44, 7 };

/**
 * Picks an item from stru_8520200 and adds it to the inventory.
 *
 * For kinds 0x10 and 0x20, the brother decides which of the two items it is, otherwise it's random.
 *
 * Returns the item's icon type (bits 0-3), 0x10, and its ID or amount (bits 5-11).
 */
u16 sub_8116A2C(u16 index, u8 kind, u8 brother) {
    u8 type;
    u8 id;
    u8 amount;

    if (kind == 0x10 || kind == 0x20) {
        if (brother == 0) {
            type = stru_8520200[index].type0;
            id = stru_8520200[index].id0;
        } else {
            type = stru_8520200[index].type1;
            id = stru_8520200[index].id1;
        }
    } else {
        if ((u8)sub_81368C4(4) <= stru_8520200[index].chance) {
            type = stru_8520200[index].type0;
            id = stru_8520200[index].id0;
        } else {
            type = stru_8520200[index].type1;
            id = stru_8520200[index].id1;
        }
    }
    amount = id;
    if (type > 7) {
        id = 0;
    }
    if (type != 0) {
        sub_8122E30(type, id, 1);
    }
    switch (type) {
        case 0:
            type = 0;
            break;
        case 2:
            type = 4;
            break;
        case 4:
            type = dItems[id].field_1;
            break;
        case 5:
            type = 5;
            break;
        case 3:
            type = id + 12;
            break;
        case 8:
            type = 1;
            break;
        case 9:
            type = 2;
            break;
        case 1:
        case 12:
            type = 3;
            break;
    }
    return amount << 5 | 0x10 | (type & 0xF);
}

/**
 * Writes the IDs of the owned items of a list (enum ItemList) to out and fills the rest with 0xFF.
 *
 * Only items with one of the bits of mask in Item::field_4 are listed (ITEM_LIST_ITEMS only). out can
 * be NULL to only count the items.
 *
 * Returns the number of items.
 */
u8 sub_8116B48(u8* out, u8 mask, u8 list) {
    u8 count = 0;
    u16 sizes[3];
    u8* end;
    int i;

    memcpy(sizes, sItemListSizes, sizeof(sizes));
    u8* lists[3] = { dword_3000FF4->field_8A, dword_3000FF4->field_B2, dword_3000FF4->field_AA };
    end = out + sizes[list];

    for (i = 0; i < sizes[list]; i++) {
        if ((list == 1 && (lists[list][i >> 3] >> (i & 7) & 1))
            || (list != 1 && lists[list][i] != 0 && lists[list][i] != 0xFF)) {
            if (list != 0 || (dItems[i].field_4 & mask)) {
                count++;
                if (out != NULL) {
                    *out++ = i;
                }
            }
        }
    }
    while (out < end) {
        *out++ = 0xFF;
    }
    return count;
}

/**
 * Returns the brother with the lower share of his HP, or ITEM_TARGET_NONE if nobody can be healed.
 */
int sub_8116CF4(void) {
    int percent0, percent1;

    if (BRO(0).field_E == 0 || BRO(0).field_E == BRO(0).maxHp) {
        if (BRO(1).field_E == 0 || BRO(1).field_E == BRO(1).maxHp) {
            return ITEM_TARGET_NONE;
        }
        return 1;
    }
    if (BRO(1).field_E == 0 || BRO(1).field_E == BRO(1).maxHp) {
        return 0;
    }
    percent0 = BRO(0).field_E * 100;
    percent0 = IWRAM_DIV(percent0, BRO(0).maxHp);
    percent1 = BRO(1).field_E * 100;
    percent1 = IWRAM_DIV(percent1, BRO(1).maxHp);
    return percent0 > percent1;
}

/**
 * Returns the brother with the lower share of his BP, or ITEM_TARGET_NONE if nobody can be refilled.
 */
int sub_8116D98(void) {
    int percent0, percent1;
    int result;

    if ((BRO(0).field_14 == BRO(0).maxBp && BRO(1).field_14 == BRO(1).maxBp)
        || (BRO(0).field_E == 0 && BRO(1).field_E == 0)
        || (BRO(0).field_E == 0 && BRO(1).field_14 == BRO(1).maxBp)
        || (BRO(1).field_E == 0 && BRO(0).field_14 == BRO(0).maxBp)) {
        return ITEM_TARGET_NONE;
    }
    if (BRO(1).field_E == 0 || BRO(1).field_14 == BRO(1).maxBp) {
        return 0;
    }
    if (BRO(0).field_E == 0 || BRO(0).field_14 == BRO(0).maxBp) {
        return 1;
    }
    percent0 = BRO(0).field_14 * 100;
    percent0 = IWRAM_DIV(percent0, BRO(0).maxBp);
    percent1 = BRO(1).field_14 * 100;
    percent1 = IWRAM_DIV(percent1, BRO(1).maxBp);
    if (percent0 == 0 && percent1 == 0) {
        result = BRO(0).maxBp > BRO(1).maxBp;
    } else {
        result = percent0 > percent1;
    }
    return result;
}

// Sets result to the brother with the lower stat, or ITEM_TARGET_NONE if nobody's can be raised.
#define STAT_TARGET(f)                                                                                 \
    if (BRO(0).field_E == 0 || BRO(0).f == 999) {                                                      \
        if (BRO(1).field_E == 0 || BRO(1).f == 999) {                                                  \
            result = ITEM_TARGET_NONE;                                                                 \
        } else {                                                                                       \
            result = 1;                                                                                \
        }                                                                                              \
    } else if (BRO(1).field_E == 0 || BRO(1).f == 999) {                                               \
        result = 0;                                                                                    \
    } else {                                                                                           \
        result = BRO(0).f > BRO(1).f;                                                                  \
    }

/**
 * Returns the brother that an item is used on by default (enum ItemTarget), or ITEM_TARGET_NONE if it
 * can't be used.
 */
int sub_8116E84(u8 id) {
    struct Item* item = &dItems[id];
    int result = ITEM_TARGET_NONE;
    int i;

    if (dword_3000FF4->field_8A[id] == 0xFF || dword_3000FF4->field_8A[id] == 0) {
        return ITEM_TARGET_NONE;
    }
    switch (item->field_0) {
        case 1:
            if (id >= 4 && id <= 7) {
                if ((BRO(0).field_E == BRO(0).maxHp && BRO(1).field_E == BRO(1).maxHp)
                    || (BRO(0).field_E == 0 && BRO(1).field_E == 0)
                    || (BRO(0).field_E == BRO(0).maxHp && BRO(1).field_E == 0)
                    || (BRO(0).field_E == 0 && BRO(1).field_E == BRO(1).maxHp)) {
                    result = ITEM_TARGET_NONE;
                } else {
                    result = ITEM_TARGET_BOTH;
                }
            } else {
                result = sub_8116CF4();
            }
            break;
        case 11:
            result = sub_8116D98();
            break;
        case 12: {
            int hp = sub_8116CF4();
            int bp = sub_8116D98();
            if (hp == ITEM_TARGET_NONE && bp == ITEM_TARGET_NONE) {
                result = ITEM_TARGET_NONE;
            } else if (hp != ITEM_TARGET_NONE) {
                result = hp;
            } else if (bp != ITEM_TARGET_NONE) {
                result = bp;
            } else {
                result = 0;
            }
            break;
        }
        case 2:
            if (BRO(0).field_E == 0) {
                if (BRO(1).field_E == 0) {
                    return ITEM_TARGET_NONE;
                }
                result = 1;
            } else if (BRO(1).field_E == 0) {
                result = 0;
            } else {
                result = 0xFE; // Either brother
            }
            break;
        case 3:
            for (i = 0; i < 2; i++) {
                if (BRO(i).field_E == 0) {
                    result = i;
                    break;
                }
            }
            if (i == 2) {
                result = ITEM_TARGET_NONE;
            }
            break;
        case 4:
            STAT_TARGET(baseMaxHp)
            break;
        case 5:
            STAT_TARGET(field_1E)
            break;
        case 6:
            STAT_TARGET(field_26)
            break;
        case 7:
            STAT_TARGET(baseMaxBp)
            break;
        case 8:
            STAT_TARGET(basePow)
            break;
        case 9:
            STAT_TARGET(baseDef)
            break;
        case 10: {
            // Possible fake match: the original code needs both initializers, though the loops set the
            // variables again.
            int brother = 0;
            int stat = 0;

            for (brother = 0; brother < 2; brother++) {
                u16 stats[6] = {
                    BRO(brother).baseMaxHp, BRO(brother).field_1E, BRO(brother).field_26,
                    BRO(brother).baseMaxBp, BRO(brother).basePow,  BRO(brother).baseDef,
                };

                for (stat = 0; stat < 6; stat++) {
                    if (stats[stat] != 999) {
                        break;
                    }
                }
                if (stat != 6) {
                    break;
                }
            }
            result = brother;
            if (brother == 2 && stat == 6) {
                result = ITEM_TARGET_NONE;
            }
            break;
        }
    }
    return result;
}

// Raises a stat and its value with equipment by the item's amount, both up to 999.
#define RAISE(base, stat)                                                                              \
    if (BRO(target).base >= 999) {                                                                     \
        return 0;                                                                                      \
    }                                                                                                  \
    BRO(target).base += item->field_8;                                                                 \
    if (BRO(target).base >= 999) {                                                                     \
        BRO(target).base = 999;                                                                        \
    }                                                                                                  \
    BRO(target).stat += item->field_8;                                                                 \
    if (BRO(target).stat >= 999) {                                                                     \
        BRO(target).stat = 999;                                                                        \
    }

/**
 * Uses an item on a brother, or on both with ITEM_TARGET_BOTH (type 1 only).
 *
 * stat is the stat raised by items of type 10 (0-5 for types 4-9, 0xFF: none).
 *
 * Returns 1 if the item was used up, 0 if it has no effect.
 */
u8 sub_8117270(u8 id, u8 target, u8 stat) {
    struct Item* item = &dItems[id];
    u8 type;

    if (dword_3000FF4->field_8A[id] == 0xFF || dword_3000FF4->field_8A[id] == 0) {
        return 0;
    }
    if (item->field_0 == 10) {
        if (stat == 0xFF) {
            return 0;
        }
        type = stat + 4;
    } else {
        type = item->field_0;
    }
    switch (type) {
        case 1:
            if (target == ITEM_TARGET_BOTH) {
                if (BRO(0).field_E != 0 && BRO(0).maxHp > BRO(0).field_E) {
                    BRO(0).field_E = sub_8117C50(BRO(0).field_E, BRO(0).maxHp, item->field_8);
                }
                if (BRO(1).field_E != 0 && BRO(1).maxHp > BRO(1).field_E) {
                    BRO(1).field_E = sub_8117C50(BRO(1).field_E, BRO(1).maxHp, item->field_8);
                }
            } else {
                if (BRO(target).field_E == 0 || BRO(target).maxHp <= BRO(target).field_E) {
                    return 0;
                }
                BRO(target).field_E =
                    sub_8117C50(BRO(target).field_E, BRO(target).maxHp, item->field_8);
            }
            break;
        case 11:
            if (BRO(target).maxBp <= BRO(target).field_14) {
                return 0;
            }
            BRO(target).field_14 = sub_8117C50(BRO(target).field_14, BRO(target).maxBp, item->field_8);
            break;
        case 12:
            if (BRO(target).field_E == 0
                || (BRO(target).maxHp <= BRO(target).field_E
                    && BRO(target).maxBp <= BRO(target).field_14)) {
                return 0;
            }
            if (BRO(target).maxHp > BRO(target).field_E) {
                BRO(target).field_E =
                    sub_8117C50(BRO(target).field_E, BRO(target).maxHp, item->field_8);
            }
            if (BRO(target).maxBp > BRO(target).field_14) {
                BRO(target).field_14 =
                    sub_8117C50(BRO(target).field_14, BRO(target).maxBp, item->field_8);
            }
            break;
        case 3:
            if (BRO(target).field_E != 0) {
                return 0;
            }
            BRO(target).field_E = sub_8117C50(BRO(target).field_E, BRO(target).maxHp, item->field_8);
            break;
        case 4:
            RAISE(baseMaxHp, maxHp)
            break;
        case 5:
            RAISE(field_1E, field_20)
            break;
        case 6:
            RAISE(field_26, field_28)
            break;
        case 7:
            if (BRO(target).baseMaxBp >= 999) {
                return 0;
            }
            BRO(target).baseMaxBp += item->field_8;
            if (BRO(target).baseMaxBp >= 999) {
                BRO(target).baseMaxBp = 999;
            }
            BRO(target).maxBp += item->field_8;
            //! \bug This should limit maxBp, which can get higher than 999 (baseMaxBp already has a
            //! limit).
            if (BRO(target).baseMaxBp >= 999) {
                BRO(target).baseMaxBp = 999;
            }
            break;
        case 8:
            RAISE(basePow, pow)
            break;
        case 9:
            RAISE(baseDef, def)
            break;
        case 2:
        case 10:
            break;
    }
    dword_3000FF4->field_8A[id]--;
    return 1;
}

/**
 * Puts equipment on a brother, unless checkOnly is set.
 *
 * list is 0 for pants, 1 for badges and 2 for the third list (stru_83BEBB8).
 *
 * Returns 0 if he can't wear it or if the other brother wears the only one, otherwise 1.
 */
u8 sub_8117778(u8 list, u8 id, u8 brother, u8 checkOnly) {
    u8* equipped[3] = { &BRO(brother).pants, &BRO(brother).badge, &BRO(brother).field_33[0] };
    u8 otherEquipped[3] = { BRO(brother ^ 1).pants, BRO(brother ^ 1).badge,
                            BRO(brother ^ 1).field_33[0] };
    u8* counts[3] = { dword_3000FF4->field_F2, dword_3000FF4->field_BA, dword_3000FF4->field_12A };

    if (counts[list][id] == 1 && otherEquipped[list] == id) {
        return 0;
    }
    //! Possible fake match: `!(x & 1)` gives different code in C++ (bool), so `== 0`.
    if (list == 0 && (dPants[id].field_11 >> brother & 1) == 0) {
        return 0;
    }
    if (checkOnly == 0) {
        // Written, but never read
        u8 stats[2];
        u8 values[2];

        *equipped[list] = id;
        if (list != 2) {
            sub_81230D0(brother);
            if (list == 0) {
                BRO(brother).field_36 = stats[0] = dPants[id].field_6;
                BRO(brother).field_37 = stats[1] = dPants[id].field_A;
                values[0] = dPants[id].field_8;
                values[1] = dPants[id].field_C;
            } else {
                BRO(brother).field_33[1] = stats[0] = dBadges[id].field_6;
                BRO(brother).field_33[2] = stats[1] = dBadges[id].field_A;
                values[0] = dBadges[id].field_8;
                values[1] = dBadges[id].field_C;
            }
        } else {
            BRO(brother).field_28 = BRO(brother).field_26;
            BRO(brother).field_38[0] = stru_83BEBB8[id].field_4;
            if (stru_83BEBB8[id].field_4 == 30) {
                BRO(brother).field_28 = BRO(brother).field_26 * 2;
                if (BRO(brother).field_28 >= 999) {
                    BRO(brother).field_28 = 999;
                }
            }
        }
    }
    return 1;
}

/**
 * Writes the IDs of the owned equipment of a list (see sub_8117778) to out and fills the rest with
 * 0xFF.
 *
 * With mode 1, equipment is left out if the brothers wear all of it. out can be NULL to only count.
 *
 * Returns the number of entries.
 */
u8 sub_811795C(u8 list, u8* out, u8 mode) {
    u8 count = 0;
    u8 equipped0[3] = { BRO(0).pants, BRO(0).badge, BRO(0).field_33[0] };
    u8 equipped1[3] = { BRO(1).pants, BRO(1).badge, BRO(1).field_33[0] };
    u8* lists[3] = { dword_3000FF4->field_172, dword_3000FF4->field_13A, dword_3000FF4->field_1AA };
    u8* counts[3] = { dword_3000FF4->field_F2, dword_3000FF4->field_BA, dword_3000FF4->field_12A };
    u8 sizes[3];
    memcpy(sizes, sEquipmentListSizes, sizeof(sizes));
    u8* end = out + sizes[list];
    int i;

    for (i = 0; i < sizes[list]; i++) {
        if (lists[list][i] == 0xFF || counts[list][lists[list][i]] == 0
            || counts[list][lists[list][i]] == 0xFF) {
            continue;
        }
        if (mode == 1) {
            if (lists[list][i] == equipped0[list]) {
                if (equipped0[list] == equipped1[list] && counts[list][equipped0[list]] == 2) {
                    continue;
                }
                if (counts[list][equipped0[list]] == 1) {
                    continue;
                }
            }
            if (lists[list][i] == equipped1[list] && counts[list][equipped1[list]] == 1) {
                continue;
            }
        }
        count++;
        if (out != NULL) {
            *out++ = lists[list][i];
        }
    }
    while (out < end) {
        *out++ = 0xFF;
    }
    return count;
}

/**
 * Returns the first effect (Equipment::field_6) of a brother's equipment of a list, or 0xFF.
 *
 * Never called.
 */
u8 sub_8117B34(u8 list, u8 brother) {
    u8 result;

    switch (list) {
        case 0:
            if (BRO(brother).pants == 0xFF) {
                result = 0xFF;
            } else {
                result = dPants[BRO(brother).pants].field_6;
            }
            break;
        case 1:
            if (BRO(brother).badge == 0xFF) {
                result = 0xFF;
            } else {
                result = dBadges[BRO(brother).badge].field_6;
            }
            break;
        case 2:
            result = 0xFF;
            break;
    }
    return result;
}

/**
 * Returns the second effect (Equipment::field_A) of a brother's equipment of a list, or the only effect
 * for the third list, or 0xFF.
 *
 * Never called.
 */
u8 sub_8117BAC(u8 list, u8 brother) {
    u8 result;

    switch (list) {
        case 0:
            if (BRO(brother).pants == 0xFF) {
                result = 0xFF;
            } else {
                result = dPants[BRO(brother).pants].field_A;
            }
            break;
        case 1:
            if (BRO(brother).badge == 0xFF) {
                result = 0xFF;
            } else {
                result = dBadges[BRO(brother).badge].field_A;
            }
            break;
        case 2:
            if (BRO(brother).field_33[0] == 0xFF) {
                result = 0xFF;
            } else {
                result = stru_83BEBB8[BRO(brother).field_33[0]].field_4;
            }
            break;
    }
    return result;
}
