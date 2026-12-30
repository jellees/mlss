#ifndef TEXT08116A2C_H
#define TEXT08116A2C_H

#pragma interface

// Entry of stru_8520200 (index: bytes 6-7 of a room object entry): one of two items that a block or
// dig spot gives. The types are those of sub_8122E30.
struct struc_8520200 {
    u32 chance : 2; // The first item is given if a random number below 4 is not above this
    u32 type0 : 4;
    u32 id0 : 7; // Amount instead of an ID if the type is above 7 (coins)
    u32 type1 : 4;
    u32 id1 : 7;
};

extern "C" {
extern struct struc_8520200 stru_8520200[];

/**
 * Returns value (HP or BP) after healing it by amount, limited to max.
 *
 * amount can also be 0xFFFD (a quarter of max), 0xFFFE (half of max) or 0xFFFF (max). The fractions are
 * rounded up and replace the value instead of being added to it.
 *
 * Inlined in sub_8117270 (7 times).
 */
inline int sub_8117C50(int value, int max, int amount) {
    int result = value;

    switch (amount) {
        case 0xFFFD:
            result = max >> 2;
            if (max & 3) {
                result++;
            }
            break;
        case 0xFFFE:
            result = max >> 1;
            if (max & 1) {
                result++;
            }
            break;
        case 0xFFFF:
            result = max;
            break;
        default:
            result += amount;
            if (max < result) {
                result = max;
            }
            break;
    }
    return result;
}

int sub_8116CF4(void);
int sub_8116D98(void);
u8 sub_8117B34(u8 list, u8 brother);
u8 sub_8117BAC(u8 list, u8 brother);
}

#endif
