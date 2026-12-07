#include "global.h"
#include "common.h"
#include "main.h"
#include "heap.h"
#include "menu/text08122BFC.h"

#define IWRAM_MOD(a, b)                                                                                \
    (((int (*)(int, int))((u8*)dword_3001038 + ((u8*)&loc_8198350 - (u8*)&loc_8198220)))(a, b))

void sub_8122BFC(void) {
    u8 i;

    for (i = 0; i < 2; i++) {
        CpuCopy16(&stru_83C0578[i], &dword_3000FF4->field_0[i], sizeof(struct struc_3000FF4_0));
    }

    if (!(dword_3000FF4->field_0[0].pants & 0x80)) {
        dword_3000FF4->field_0[0].field_36 = gPants[dword_3000FF4->field_0[0].pants].field_6;
        dword_3000FF4->field_0[0].field_37 = gPants[dword_3000FF4->field_0[0].pants].field_A;
        sub_81230D0(0);
    }
    if (!(dword_3000FF4->field_0[1].pants & 0x80)) {
        dword_3000FF4->field_0[1].field_36 = gPants[dword_3000FF4->field_0[1].pants].field_6;
        dword_3000FF4->field_0[1].field_37 = gPants[dword_3000FF4->field_0[1].pants].field_A;
        sub_81230D0(1);
    }

    CpuFill16(0, dword_3000FF4->field_78, sizeof(dword_3000FF4->field_78));
    dword_3000FF8 = dword_3000FF4->field_78;
    dword_3000FF4->field_88 = 0;

    for (i = 0; i < sizeof(dword_3000FF4->field_8A); i++) {
        dword_3000FF4->field_8A[i] |= 0xFF;
    }
    for (i = 0; i < sizeof(dword_3000FF4->field_B2); i++) {
        dword_3000FF4->field_B2[i] = 0;
    }
    for (i = 0; i < sizeof(dword_3000FF4->field_AA); i++) {
        dword_3000FF4->field_AA[i] |= 0xFF;
    }
    for (i = 0; i < sizeof(dword_3000FF4->field_BA); i++) {
        dword_3000FF4->field_BA[i] |= 0xFF;
    }
    for (i = 0; i < sizeof(dword_3000FF4->field_F2); i++) {
        dword_3000FF4->field_F2[i] |= 0xFF;
    }
    for (i = 0; i < sizeof(dword_3000FF4->field_12A); i++) {
        dword_3000FF4->field_12A[i] |= 0xFF;
    }
    for (i = 0; i < sizeof(dword_3000FF4->field_13A); i++) {
        dword_3000FF4->field_13A[i] |= 0xFF;
    }
    for (i = 0; i < sizeof(dword_3000FF4->field_172); i++) {
        dword_3000FF4->field_172[i] |= 0xFF;
    }
    for (i = 0; i < sizeof(dword_3000FF4->field_1AA); i++) {
        dword_3000FF4->field_1AA[i] |= 0xFF;
    }

    dword_3000FF4->field_F2[dword_3000FF4->field_0[0].pants] = 1;
    dword_3000FF4->field_F2[dword_3000FF4->field_0[1].pants] = 1;
    dword_3000FF4->field_172[0] = dword_3000FF4->field_0[0].pants;
    dword_3000FF4->field_172[1] = dword_3000FF4->field_0[1].pants;

    sub_8018A4C(0);
}

u8 sub_8122E30(u8 type, u8 id, u8 amount) {
    u8 result = 0;
    u8 i;

    switch (type) {
        case 8:
            dword_3000FF4->field_88 += amount;
            if (dword_3000FF4->field_88 > 9999) {
                dword_3000FF4->field_88 -= amount;
                break;
            }
            result = 1;
            break;
        case 9:
            dword_3000FF4->field_88 += amount * 5;
            if (dword_3000FF4->field_88 > 9999) {
                dword_3000FF4->field_88 = 9999;
                break;
            }
            result = 1;
            break;
        case 12:
            dword_3000FF4->field_88 += amount * 10;
            if (dword_3000FF4->field_88 > 9999) {
                dword_3000FF4->field_88 = 9999;
                break;
            }
            result = 1;
            break;
        case 2:
            for (i = 0; i < 46; i++) {
                if (dword_3000FF4->field_172[i] != 0xFF) {
                    if (dword_3000FF4->field_172[i] != id) {
                        continue;
                    }
                } else {
                    dword_3000FF4->field_172[i] = id;
                    dword_3000FF4->field_F2[id] = 0;
                }
                dword_3000FF4->field_F2[id] += amount;
                if (dword_3000FF4->field_F2[id] > 9) {
                    dword_3000FF4->field_F2[id] = 9;
                }
                result = 1;
                break;
            }
            break;
        case 1:
            for (i = 0; i < 44; i++) {
                if (dword_3000FF4->field_13A[i] != 0xFF) {
                    if (dword_3000FF4->field_13A[i] != id) {
                        continue;
                    }
                } else {
                    dword_3000FF4->field_13A[i] = id;
                    dword_3000FF4->field_BA[id] = 0;
                }
                dword_3000FF4->field_BA[id] += amount;
                if (dword_3000FF4->field_BA[id] > 9) {
                    dword_3000FF4->field_BA[id] = 9;
                }
                result = 1;
                break;
            }
            break;
        case 6:
            for (i = 0; i < 7; i++) {
                if (dword_3000FF4->field_1AA[i] != 0xFF) {
                    if (dword_3000FF4->field_1AA[i] != id) {
                        continue;
                    }
                } else {
                    dword_3000FF4->field_1AA[i] = id;
                    dword_3000FF4->field_12A[id] = 0;
                }
                dword_3000FF4->field_12A[id] += amount;
                if (dword_3000FF4->field_12A[id] > 9) {
                    dword_3000FF4->field_12A[id] = 9;
                }
                result = 1;
                break;
            }
            break;
        case 4:
            if (dword_3000FF4->field_8A[id] == 0xFF) {
                dword_3000FF4->field_8A[id] = 0;
            }
            dword_3000FF4->field_8A[id] += amount;
            if (dword_3000FF4->field_8A[id] > 99) {
                dword_3000FF4->field_8A[id] = 99;
                break;
            }
            result = 1;
            break;
        case 5:
            //! \bug id >> 8 is always 0 for a u8, so all ids share the bits of field_B2[0] (id >> 3 was
            //! probably intended). The test also lacks & 1, so any higher set bit counts as set.
            if (dword_3000FF4->field_B2[id >> 8] >> IWRAM_MOD(id, 8)) {
                break;
            }
            dword_3000FF4->field_B2[id >> 8] |= 1 << IWRAM_MOD(id, 8);
            result = 1;
            break;
        case 3:
            if (dword_3000FF4->field_AA[id] == 0xFF) {
                dword_3000FF4->field_AA[id] = 0;
            }
            dword_3000FF4->field_AA[id] += amount;
            if (dword_3000FF4->field_AA[id] > 99) {
                dword_3000FF4->field_AA[id] = 99;
                break;
            }
            result = 1;
            break;
    }

    return result;
}

void sub_81230D0(u8 brother) {
    u8 stats[4];
    u16 values[4];
    int i;

    stats[0] = gPants[dword_3000FF4->field_0[brother].pants].field_6;
    stats[1] = gPants[dword_3000FF4->field_0[brother].pants].field_A;
    if (dword_3000FF4->field_0[brother].badge != 0xFF) {
        stats[2] = gBadges[dword_3000FF4->field_0[brother].badge].field_6;
        stats[3] = gBadges[dword_3000FF4->field_0[brother].badge].field_A;
    } else {
        stats[2] = 0xFF;
        stats[3] = 0xFF;
    }

    values[0] = gPants[dword_3000FF4->field_0[brother].pants].field_8;
    values[1] = gPants[dword_3000FF4->field_0[brother].pants].field_C;
    if (dword_3000FF4->field_0[brother].badge != 0xFF) {
        values[2] = gBadges[dword_3000FF4->field_0[brother].badge].field_8;
        values[3] = gBadges[dword_3000FF4->field_0[brother].badge].field_C;
    } else {
        values[2] = 0xFF;
        values[3] = 0xFF;
    }

    dword_3000FF4->field_0[brother].maxHp = dword_3000FF4->field_0[brother].baseMaxHp;
    dword_3000FF4->field_0[brother].pow = dword_3000FF4->field_0[brother].basePow;
    dword_3000FF4->field_0[brother].field_20 = dword_3000FF4->field_0[brother].field_1E;
    dword_3000FF4->field_0[brother].def = dword_3000FF4->field_0[brother].baseDef;
    dword_3000FF4->field_0[brother].field_28 = dword_3000FF4->field_0[brother].field_26;
    dword_3000FF4->field_0[brother].maxBp = dword_3000FF4->field_0[brother].baseMaxBp;

    for (i = 0; i < 4; i++) {
        if (stats[i] < 100 || stats[i] == 0xFF) {
            continue;
        }
        switch (stats[i]) {
            case 100:
                dword_3000FF4->field_0[brother].maxHp =
                    dword_3000FF4->field_0[brother].baseMaxHp + values[i];
                if (dword_3000FF4->field_0[brother].maxHp > 999) {
                    dword_3000FF4->field_0[brother].maxHp = 999;
                }
                break;
            case 101:
                dword_3000FF4->field_0[brother].maxBp =
                    dword_3000FF4->field_0[brother].baseMaxBp + values[i];
                if (dword_3000FF4->field_0[brother].maxBp > 999) {
                    dword_3000FF4->field_0[brother].maxBp = 999;
                }
                break;
            case 102:
                dword_3000FF4->field_0[brother].pow =
                    dword_3000FF4->field_0[brother].basePow + values[i];
                if (dword_3000FF4->field_0[brother].pow > 999) {
                    dword_3000FF4->field_0[brother].pow = 999;
                }
                break;
            case 103:
                dword_3000FF4->field_0[brother].def =
                    dword_3000FF4->field_0[brother].baseDef + values[i];
                if (dword_3000FF4->field_0[brother].def > 999) {
                    dword_3000FF4->field_0[brother].def = 999;
                }
                break;
        }
    }

    if (dword_3000FF4->field_0[brother].maxHp < dword_3000FF4->field_0[brother].field_E) {
        dword_3000FF4->field_0[brother].field_E = dword_3000FF4->field_0[brother].maxHp;
    }
    if (dword_3000FF4->field_0[brother].maxBp < dword_3000FF4->field_0[brother].field_14) {
        dword_3000FF4->field_0[brother].field_14 = dword_3000FF4->field_0[brother].maxBp;
    }
}

// Never called
void sub_81232C4(u8* arg0) {
    if (gGameState.rawInput.pressed & B_BUTTON) {
        *arg0 = 0;
    }
}

u8* sub_81232E0(u16 nameIndex) {
    return *off_83C03E8[nameIndex][gGameState.field_8C0];
}

u8* sub_8123308(u16 roomId) {
    return *off_83C03E8[stru_83A78D4[roomId].nameIndex][gGameState.field_8C0];
}

void sub_8123340(void) {
    if (dword_3000FF4 != NULL) {
        operator delete[](dword_3000FF4);
    }
    dword_3000FF4 = NULL;
}

void sub_812335C(void) {
    struct EeprStruct1* save = dword_3000FFC;

    dword_3000FF4 = new (1, "DBPD", 0) struc_3000FF4;
    CpuCopy16(save->slots[stru_3000D40.slot].data.field_1C, dword_3000FF4, sizeof(struc_3000FF4));
    dword_3000FF8 = dword_3000FF4->field_78;
}
