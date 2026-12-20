#include "global.h"

s16 sub_08019778(s16 num1) {
    s32 result;

    result = 0x10000;
    result /= num1;
    return result;
}

s16 sub_08019790(s16 num1, s16 num2) {
    s32 result;

    result = num1 * 0x100;
    result /= num2;
    return result;
}

s16 sub_080197A8(s16 num1, s16 num2) {
    s32 result;

    result = num1 * num2;
    result /= 0x100;
    return result;
}

s32 sub_80197C4(s32 value) {
    s32 digitsPlace;
    s32 nbrDigits;

    nbrDigits = 0;
    digitsPlace = 1;
    do {
        nbrDigits += 1;
        digitsPlace *= 10;
    } while (digitsPlace <= value);
    return nbrDigits;
}
