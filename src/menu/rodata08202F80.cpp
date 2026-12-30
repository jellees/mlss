#include "global.h"
#include "common.h"
#include "assets/localization/item_text.h"

// Stat gains and experience of each brother per level
struct LevelUp dLevelUps[2][99] = {
    {
        { { 10, 10, 12, 13, 6, 9 }, 7, 0 },  { { 2, 0, 1, 3, 1, 2 }, 32, 0 },
        { { 1, 1, 2, 2, 2, 1 }, 68, 0 },     { { 1, 0, 3, 2, 0, 2 }, 108, 0 },
        { { 1, 1, 2, 3, 1, 2 }, 218, 0 },    { { 1, 0, 2, 2, 1, 1 }, 336, 0 },
        { { 2, 1, 3, 2, 2, 2 }, 470, 0 },    { { 0, 0, 1, 2, 0, 1 }, 694, 0 },
        { { 1, 1, 2, 3, 1, 2 }, 962, 0 },    { { 1, 1, 1, 2, 0, 2 }, 1254, 0 },
        { { 2, 0, 4, 1, 1, 2 }, 1578, 0 },   { { 1, 1, 1, 2, 2, 2 }, 1924, 0 },
        { { 1, 0, 2, 3, 3, 2 }, 2306, 0 },   { { 2, 1, 2, 2, 2, 3 }, 2756, 0 },
        { { 1, 0, 3, 2, 1, 2 }, 3256, 0 },   { { 1, 0, 3, 1, 3, 3 }, 3830, 0 },
        { { 2, 1, 2, 2, 1, 2 }, 4480, 0 },   { { 1, 0, 3, 2, 2, 1 }, 5195, 0 },
        { { 1, 1, 2, 3, 2, 2 }, 5975, 0 },   { { 2, 0, 3, 2, 3, 3 }, 6845, 0 },
        { { 1, 1, 3, 2, 2, 2 }, 7805, 0 },   { { 1, 0, 2, 2, 4, 2 }, 8805, 0 },
        { { 2, 1, 2, 3, 3, 3 }, 9845, 0 },   { { 1, 0, 3, 2, 3, 3 }, 10925, 0 },
        { { 2, 1, 2, 1, 4, 2 }, 12025, 0 },  { { 0, 0, 1, 2, 2, 1 }, 13225, 0 },
        { { 1, 1, 2, 3, 1, 2 }, 14575, 0 },  { { 2, 0, 3, 3, 0, 3 }, 16085, 0 },
        { { 0, 1, 2, 2, 2, 1 }, 17765, 0 },  { { 2, 0, 3, 2, 1, 2 }, 19625, 0 },
        { { 1, 1, 1, 2, 5, 2 }, 21685, 0 },  { { 0, 0, 2, 2, 2, 3 }, 23965, 0 },
        { { 2, 0, 3, 1, 5, 2 }, 26485, 0 },  { { 1, 1, 2, 3, 2, 2 }, 29265, 0 },
        { { 2, 0, 3, 1, 2, 3 }, 32325, 0 },  { { 0, 1, 2, 2, 3, 1 }, 35685, 0 },
        { { 1, 0, 2, 1, 4, 4 }, 39365, 0 },  { { 0, 1, 1, 2, 3, 2 }, 43385, 0 },
        { { 2, 0, 2, 1, 5, 2 }, 47805, 0 },  { { 1, 0, 1, 2, 4, 1 }, 52805, 0 },
        { { 2, 1, 1, 3, 4, 2 }, 58305, 0 },  { { 0, 0, 2, 1, 2, 3 }, 64405, 0 },
        { { 1, 0, 3, 4, 2, 1 }, 6369, 1 },   { { 1, 1, 2, 2, 1, 2 }, 14169, 1 },
        { { 0, 0, 3, 3, 2, 1 }, 22269, 1 },  { { 1, 0, 2, 4, 2, 1 }, 30669, 1 },
        { { 0, 1, 2, 3, 2, 3 }, 39369, 1 },  { { 1, 0, 1, 2, 3, 1 }, 48369, 1 },
        { { 1, 1, 2, 1, 1, 2 }, 57669, 1 },  { { 0, 0, 1, 3, 2, 1 }, 1733, 2 },
        { { 1, 1, 1, 3, 3, 2 }, 11633, 2 },  { { 0, 0, 2, 1, 1, 3 }, 21833, 2 },
        { { 1, 0, 1, 3, 3, 1 }, 32333, 2 },  { { 0, 0, 2, 1, 1, 2 }, 43133, 2 },
        { { 1, 1, 3, 3, 2, 1 }, 54233, 2 },  { { 0, 0, 2, 3, 2, 1 }, 97, 3 },
        { { 1, 0, 1, 3, 1, 1 }, 11797, 3 },  { { 1, 0, 1, 1, 2, 2 }, 23797, 3 },
        { { 0, 1, 2, 1, 1, 1 }, 36097, 3 },  { { 1, 0, 1, 3, 2, 1 }, 48697, 3 },
        { { 2, 1, 1, 3, 2, 1 }, 61597, 3 },  { { 0, 0, 1, 1, 1, 2 }, 9261, 4 },
        { { 2, 0, 2, 2, 2, 1 }, 22761, 4 },  { { 1, 0, 1, 2, 1, 2 }, 36561, 4 },
        { { 1, 1, 3, 2, 2, 1 }, 50661, 4 },  { { 0, 0, 1, 2, 3, 1 }, 65061, 4 },
        { { 1, 0, 2, 3, 1, 1 }, 14225, 5 },  { { 0, 1, 1, 2, 2, 1 }, 29225, 5 },
        { { 1, 0, 2, 1, 2, 2 }, 44525, 5 },  { { 1, 1, 1, 2, 2, 1 }, 60125, 5 },
        { { 0, 0, 1, 2, 2, 1 }, 10489, 6 },  { { 1, 0, 1, 1, 1, 2 }, 26689, 6 },
        { { 0, 0, 2, 2, 2, 1 }, 43189, 6 },  { { 1, 0, 1, 2, 1, 2 }, 59989, 6 },
        { { 0, 1, 2, 3, 2, 1 }, 11553, 7 },  { { 0, 0, 1, 3, 1, 0 }, 28953, 7 },
        { { 1, 1, 1, 2, 2, 1 }, 46653, 7 },  { { 0, 0, 1, 2, 2, 1 }, 64653, 7 },
        { { 0, 0, 2, 1, 1, 2 }, 17417, 8 },  { { 1, 0, 1, 2, 2, 1 }, 36017, 8 },
        { { 0, 1, 1, 2, 3, 1 }, 54917, 8 },  { { 0, 0, 1, 1, 1, 2 }, 8581, 9 },
        { { 1, 1, 2, 1, 2, 0 }, 28081, 9 },  { { 0, 0, 1, 2, 1, 1 }, 47881, 9 },
        { { 0, 0, 1, 3, 2, 2 }, 2445, 10 },  { { 0, 0, 2, 1, 1, 1 }, 22845, 10 },
        { { 1, 1, 1, 3, 2, 0 }, 43545, 10 }, { { 0, 0, 1, 2, 2, 2 }, 64545, 10 },
        { { 0, 0, 2, 1, 1, 1 }, 20309, 11 }, { { 1, 0, 1, 2, 2, 1 }, 41909, 11 },
        { { 0, 1, 1, 1, 1, 2 }, 63809, 11 }, { { 1, 0, 1, 1, 2, 1 }, 20473, 12 },
        { { 0, 0, 1, 1, 1, 1 }, 42973, 12 }, { { 0, 0, 1, 2, 1, 0 }, 237, 13 },
        { { 0, 0, 1, 1, 2, 1 }, 23337, 13 }, { { 0, 0, 1, 1, 1, 2 }, 46737, 13 },
        { { 0, 0, 1, 1, 2, 1 }, 4901, 14 },  { { 0, 0, 1, 2, 1, 0 }, 28901, 14 },
        { { 0, 0, 1, 1, 1, 1 }, 0, 0 },
    },
    {
        { { 12, 10, 11, 9, 5, 9 }, 10, 0 },  { { 2, 1, 2, 2, 1, 3 }, 37, 0 },
        { { 1, 1, 1, 1, 1, 2 }, 77, 0 },     { { 1, 2, 2, 2, 1, 1 }, 123, 0 },
        { { 2, 0, 2, 1, 0, 2 }, 233, 0 },    { { 1, 1, 2, 2, 1, 2 }, 353, 0 },
        { { 2, 0, 2, 2, 0, 1 }, 493, 0 },    { { 1, 1, 2, 0, 2, 3 }, 699, 0 },
        { { 1, 1, 1, 1, 0, 2 }, 969, 0 },    { { 2, 1, 2, 2, 1, 2 }, 1272, 0 },
        { { 2, 0, 3, 1, 1, 2 }, 1552, 0 },   { { 1, 1, 2, 1, 3, 3 }, 1898, 0 },
        { { 1, 0, 1, 2, 2, 2 }, 2280, 0 },   { { 2, 2, 2, 2, 1, 2 }, 2730, 0 },
        { { 2, 0, 2, 0, 2, 3 }, 3239, 0 },   { { 1, 1, 1, 2, 3, 3 }, 3813, 0 },
        { { 2, 0, 2, 1, 2, 3 }, 4463, 0 },   { { 2, 1, 2, 2, 1, 2 }, 5178, 0 },
        { { 1, 0, 3, 1, 1, 3 }, 5958, 0 },   { { 2, 1, 2, 2, 3, 1 }, 6858, 0 },
        { { 0, 1, 1, 2, 1, 2 }, 7818, 0 },   { { 1, 0, 2, 2, 0, 3 }, 8838, 0 },
        { { 2, 2, 2, 1, 2, 3 }, 9878, 0 },   { { 1, 0, 3, 3, 1, 2 }, 10958, 0 },
        { { 2, 1, 2, 1, 1, 3 }, 12118, 0 },  { { 1, 0, 2, 2, 3, 2 }, 13318, 0 },
        { { 1, 1, 2, 1, 4, 2 }, 14668, 0 },  { { 2, 0, 1, 2, 3, 3 }, 16178, 0 },
        { { 1, 1, 3, 1, 2, 2 }, 17858, 0 },  { { 1, 0, 1, 2, 4, 1 }, 19718, 0 },
        { { 2, 1, 1, 2, 5, 2 }, 21778, 0 },  { { 1, 2, 2, 2, 2, 3 }, 24058, 0 },
        { { 0, 0, 2, 1, 3, 3 }, 26578, 0 },  { { 1, 1, 2, 3, 4, 2 }, 29358, 0 },
        { { 2, 0, 3, 1, 2, 3 }, 32418, 0 },  { { 0, 1, 2, 2, 3, 2 }, 35778, 0 },
        { { 2, 0, 2, 1, 4, 3 }, 39458, 0 },  { { 1, 1, 1, 2, 3, 3 }, 43478, 0 },
        { { 2, 0, 2, 1, 5, 2 }, 47898, 0 },  { { 1, 1, 2, 2, 2, 1 }, 52898, 0 },
        { { 2, 0, 1, 3, 4, 2 }, 58398, 0 },  { { 1, 1, 2, 1, 2, 3 }, 64498, 0 },
        { { 1, 0, 1, 2, 5, 1 }, 6462, 1 },   { { 1, 1, 2, 2, 2, 3 }, 14262, 1 },
        { { 0, 0, 3, 1, 2, 1 }, 22362, 1 },  { { 1, 0, 2, 3, 3, 2 }, 30762, 1 },
        { { 1, 1, 2, 1, 4, 3 }, 39462, 1 },  { { 1, 1, 1, 2, 3, 1 }, 48462, 1 },
        { { 1, 1, 2, 1, 4, 2 }, 57762, 1 },  { { 0, 0, 1, 3, 4, 1 }, 1826, 2 },
        { { 2, 1, 1, 1, 4, 2 }, 11726, 2 },  { { 1, 0, 2, 1, 1, 3 }, 21926, 2 },
        { { 0, 1, 1, 2, 3, 1 }, 32426, 2 },  { { 1, 0, 2, 1, 2, 2 }, 43226, 2 },
        { { 1, 1, 3, 2, 2, 1 }, 54326, 2 },  { { 0, 0, 2, 2, 3, 2 }, 190, 3 },
        { { 1, 0, 1, 3, 1, 1 }, 11890, 3 },  { { 0, 1, 1, 1, 2, 2 }, 23890, 3 },
        { { 1, 1, 2, 1, 3, 1 }, 36190, 3 },  { { 0, 0, 1, 2, 2, 2 }, 48790, 3 },
        { { 0, 1, 1, 3, 4, 1 }, 61690, 3 },  { { 1, 0, 1, 1, 1, 2 }, 9354, 4 },
        { { 1, 0, 2, 2, 2, 1 }, 22854, 4 },  { { 0, 0, 1, 2, 1, 2 }, 36654, 4 },
        { { 1, 1, 3, 2, 2, 1 }, 50754, 4 },  { { 0, 0, 1, 2, 3, 1 }, 65154, 4 },
        { { 1, 0, 2, 1, 1, 2 }, 14318, 5 },  { { 0, 1, 1, 2, 2, 1 }, 29318, 5 },
        { { 1, 0, 2, 1, 4, 2 }, 44618, 5 },  { { 1, 1, 1, 2, 2, 1 }, 60218, 5 },
        { { 0, 0, 1, 2, 2, 1 }, 10582, 6 },  { { 1, 0, 1, 1, 1, 2 }, 26782, 6 },
        { { 0, 1, 2, 2, 3, 1 }, 43282, 6 },  { { 1, 0, 1, 2, 2, 2 }, 60082, 6 },
        { { 0, 1, 2, 2, 2, 1 }, 11646, 7 },  { { 0, 0, 1, 3, 1, 1 }, 29046, 7 },
        { { 1, 1, 0, 2, 2, 1 }, 46746, 7 },  { { 1, 0, 1, 2, 2, 1 }, 64746, 7 },
        { { 0, 1, 2, 1, 1, 2 }, 17510, 8 },  { { 1, 0, 1, 2, 2, 1 }, 36110, 8 },
        { { 0, 0, 1, 0, 3, 1 }, 55010, 8 },  { { 0, 0, 1, 1, 1, 2 }, 8674, 9 },
        { { 1, 1, 2, 1, 2, 1 }, 28174, 9 },  { { 1, 0, 1, 2, 1, 1 }, 47974, 9 },
        { { 0, 0, 1, 2, 2, 2 }, 2538, 10 },  { { 1, 0, 0, 1, 1, 1 }, 22938, 10 },
        { { 0, 1, 1, 1, 2, 1 }, 43638, 10 }, { { 0, 0, 1, 2, 2, 2 }, 64638, 10 },
        { { 1, 0, 2, 1, 1, 1 }, 20402, 11 }, { { 1, 0, 1, 2, 2, 1 }, 42002, 11 },
        { { 0, 1, 1, 1, 1, 2 }, 63902, 11 }, { { 0, 0, 1, 1, 2, 1 }, 20566, 12 },
        { { 1, 0, 0, 0, 1, 1 }, 43066, 12 }, { { 0, 0, 1, 2, 1, 1 }, 330, 13 },
        { { 0, 0, 1, 1, 2, 1 }, 23430, 13 }, { { 0, 0, 1, 1, 1, 2 }, 46830, 13 },
        { { 0, 0, 0, 1, 2, 1 }, 4994, 14 },  { { 0, 0, 1, 0, 1, 1 }, 28994, 14 },
        { { 0, 0, 1, 1, 1, 1 }, 0, 0 },
    },
};

// Texts of dItems, per language
#include "assets/localization/item.inc"

struct Item dItems[25] = {
    { 1, 4, 0, 0, 3, 0, { 0, 0 }, 25, 24, dItemTextPointers[0] },
    { 1, 4, 0, 1, 3, 0, { 0, 0 }, 50, 60, dItemTextPointers[1] },
    { 1, 4, 0, 2, 3, 0, { 0, 0 }, 120, 100, dItemTextPointers[12] },
    { 1, 4, 0, 3, 3, 0, { 0, 0 }, 65535, 180, dItemTextPointers[2] },
    { 1, 5, 1, 0, 3, 1, { 0, 0 }, 20, 50, dItemTextPointers[3] },
    { 1, 5, 1, 1, 3, 1, { 0, 0 }, 40, 90, dItemTextPointers[4] },
    { 1, 5, 1, 2, 3, 1, { 0, 0 }, 100, 140, dItemTextPointers[13] },
    { 1, 5, 1, 3, 3, 1, { 0, 0 }, 65535, 220, dItemTextPointers[5] },
    { 11, 6, 2, 0, 3, 0, { 0, 0 }, 20, 24, dItemTextPointers[6] },
    { 11, 6, 2, 1, 3, 0, { 0, 0 }, 40, 50, dItemTextPointers[7] },
    { 11, 6, 2, 2, 3, 0, { 0, 0 }, 100, 80, dItemTextPointers[14] },
    { 11, 6, 2, 3, 3, 0, { 0, 0 }, 65535, 150, dItemTextPointers[8] },
    { 3, 7, 3, 4, 2, 0, { 0, 0 }, 65534, 80, dItemTextPointers[10] },
    { 3, 7, 3, 4, 2, 0, { 0, 0 }, 65535, 240, dItemTextPointers[11] },
    { 12, 8, 4, 4, 3, 0, { 0, 0 }, 65535, 240, dItemTextPointers[15] },
    { 2, 9, 5, 1, 2, 0, { 0, 0 }, 0, 30, dItemTextPointers[9] },
    { 13, 10, 6, 5, 2, 0, { 0, 0 }, 128, 200, dItemTextPointers[16] },
    { 14, 11, 7, 5, 2, 0, { 0, 0 }, 128, 200, dItemTextPointers[17] },
    { 4, 0, 8, 0, 1, 0, { 0, 0 }, 4, 400, dItemTextPointers[18] },
    { 7, 0, 8, 0, 1, 0, { 0, 0 }, 4, 400, dItemTextPointers[19] },
    { 5, 0, 8, 0, 1, 0, { 0, 0 }, 4, 400, dItemTextPointers[20] },
    { 6, 0, 8, 0, 1, 0, { 0, 0 }, 4, 400, dItemTextPointers[21] },
    { 8, 0, 8, 0, 1, 0, { 0, 0 }, 4, 400, dItemTextPointers[22] },
    { 9, 0, 8, 0, 1, 0, { 0, 0 }, 4, 400, dItemTextPointers[23] },
    { 10, 0, 8, 0, 1, 0, { 0, 0 }, 6, 400, dItemTextPointers[24] },
};

// Texts of dKeyItems, per language
#include "assets/localization/key_item.inc"

struct KeyItem dKeyItems[52] = {
    { dKeyItemTextPointers[0], 32967, 0, 0 },  { dKeyItemTextPointers[25], 32822, 0, 1 },
    { dKeyItemTextPointers[1], 32857, 0, 0 },  { dKeyItemTextPointers[2], 32834, 0, 0 },
    { dKeyItemTextPointers[3], 32835, 0, 0 },  { dKeyItemTextPointers[4], 32838, 0, 1 },
    { dKeyItemTextPointers[5], 32836, 0, 1 },  { dKeyItemTextPointers[6], 32837, 0, 1 },
    { dKeyItemTextPointers[7], 32887, 0, 0 },  { dKeyItemTextPointers[8], 32932, 0, 0 },
    { dKeyItemTextPointers[9], 12612, 0, 0 },  { dKeyItemTextPointers[10], 32890, 0, 0 },
    { dKeyItemTextPointers[11], 32902, 0, 1 }, { dKeyItemTextPointers[12], 32951, 0, 0 },
    { dKeyItemTextPointers[13], 32951, 0, 1 }, { dKeyItemTextPointers[44], 12625, 0, 0 },
    { dKeyItemTextPointers[44], 12625, 0, 0 }, { dKeyItemTextPointers[44], 12625, 0, 0 },
    { dKeyItemTextPointers[44], 12625, 0, 0 }, { dKeyItemTextPointers[44], 12625, 0, 0 },
    { dKeyItemTextPointers[44], 12625, 0, 0 }, { dKeyItemTextPointers[44], 12625, 0, 0 },
    { dKeyItemTextPointers[37], 12623, 0, 1 }, { dKeyItemTextPointers[38], 12622, 0, 1 },
    { dKeyItemTextPointers[39], 12621, 0, 1 }, { dKeyItemTextPointers[40], 12624, 0, 1 },
    { dKeyItemTextPointers[41], 12625, 0, 1 }, { dKeyItemTextPointers[42], 12626, 0, 1 },
    { dKeyItemTextPointers[43], 12627, 0, 1 }, { dKeyItemTextPointers[21], 32880, 0, 0 },
    { dKeyItemTextPointers[22], 32880, 0, 1 }, { dKeyItemTextPointers[23], 32880, 0, 2 },
    { dKeyItemTextPointers[24], 32880, 0, 3 }, { dKeyItemTextPointers[26], 32858, 0, 0 },
    { dKeyItemTextPointers[29], 33017, 0, 0 }, { dKeyItemTextPointers[27], 12473, 0, 0 },
    { dKeyItemTextPointers[27], 12473, 0, 0 }, { dKeyItemTextPointers[27], 12473, 0, 0 },
    { dKeyItemTextPointers[27], 12473, 0, 0 }, { dKeyItemTextPointers[27], 12473, 0, 0 },
    { dKeyItemTextPointers[28], 12474, 0, 0 }, { dKeyItemTextPointers[28], 12474, 0, 0 },
    { dKeyItemTextPointers[28], 12474, 0, 0 }, { dKeyItemTextPointers[28], 12474, 0, 0 },
    { dKeyItemTextPointers[28], 12474, 0, 0 }, { dKeyItemTextPointers[28], 12474, 0, 0 },
    { dKeyItemTextPointers[28], 12474, 0, 0 }, { dKeyItemTextPointers[28], 12474, 0, 0 },
    { dKeyItemTextPointers[28], 12474, 0, 0 }, { dKeyItemTextPointers[28], 12474, 0, 0 },
    { dKeyItemTextPointers[45], 33075, 0, 0 }, { dKeyItemTextPointers[46], 33076, 0, 0 },
};

// Texts of dBeans, per language
#include "assets/localization/bean.inc"

struct Bean dBeans[4] = {
    { dBeanTextPointers[0], 0 },
    { dBeanTextPointers[1], 1 },
    { dBeanTextPointers[2], 2 },
    { dBeanTextPointers[3], 3 },
};

// Texts of dBadges, per language
#include "assets/localization/badge.inc"

struct Equipment dBadges[44] = {
    { dBadgeTextPointers[0], 40, 102, 0, 8, 101, 0, 6, 0, 0, 1, 0 },
    { dBadgeTextPointers[40], 75, 102, 0, 10, 255, 0, 0, 0, 0, 0, 0 },
    { dBadgeTextPointers[1], 90, 102, 0, 12, 101, 0, 2, 0, 0, 0, 0 },
    { dBadgeTextPointers[41], 78, 102, 0, 10, 101, 0, 6, 1, 0, 0, 0 },
    { dBadgeTextPointers[2], 140, 102, 0, 8, 0, 0, 0, 1, 0, 0, 0 },
    { dBadgeTextPointers[3], 140, 102, 0, 15, 255, 0, 0, 1, 0, 0, 0 },
    { dBadgeTextPointers[4], 150, 102, 0, 25, 101, 0, 8, 2, 0, 0, 0 },
    { dBadgeTextPointers[5], 120, 102, 0, 22, 3, 0, 0, 2, 0, 0, 0 },
    { dBadgeTextPointers[6], 130, 102, 0, 22, 5, 0, 0, 2, 0, 0, 0 },
    { dBadgeTextPointers[7], 160, 102, 0, 20, 8, 0, 0, 0, 0, 0, 0 },
    { dBadgeTextPointers[8], 190, 102, 0, 20, 2, 0, 0, 0, 0, 0, 0 },
    { dBadgeTextPointers[9], 220, 102, 0, 25, 0, 0, 0, 0, 0, 0, 0 },
    { dBadgeTextPointers[10], 280, 102, 0, 50, 1, 0, 0, 4, 0, 0, 0 },
    { dBadgeTextPointers[11], 300, 102, 0, 40, 8, 0, 0, 4, 0, 0, 0 },
    { dBadgeTextPointers[12], 400, 102, 0, 45, 9, 0, 0, 5, 0, 0, 0 },
    { dBadgeTextPointers[13], 480, 102, 0, 45, 8, 0, 0, 5, 0, 0, 0 },
    { dBadgeTextPointers[14], 160, 102, 0, 20, 0, 0, 0, 3, 0, 0, 0 },
    { dBadgeTextPointers[15], 140, 102, 0, 22, 6, 0, 0, 3, 0, 0, 0 },
    { dBadgeTextPointers[16], 200, 102, 0, 28, 255, 0, 0, 3, 0, 0, 0 },
    { dBadgeTextPointers[17], 320, 102, 0, 40, 9, 0, 0, 4, 0, 0, 0 },
    { dBadgeTextPointers[18], 280, 102, 0, 35, 0, 0, 0, 4, 0, 0, 0 },
    { dBadgeTextPointers[19], 350, 102, 0, 45, 255, 0, 0, 4, 0, 0, 0 },
    { dBadgeTextPointers[20], 300, 101, 0, 15, 7, 0, 0, 5, 0, 0, 0 },
    { dBadgeTextPointers[21], 350, 102, 0, 45, 101, 0, 15, 5, 0, 0, 0 },
    { dBadgeTextPointers[22], 400, 102, 0, 45, 3, 0, 0, 5, 0, 0, 0 },
    { dBadgeTextPointers[23], 100, 102, 0, 18, 255, 0, 0, 0, 0, 0, 0 },
    { dBadgeTextPointers[24], 100, 102, 0, 25, 101, 0, 12, 0, 0, 0, 0 },
    { dBadgeTextPointers[25], 100, 102, 0, 28, 5, 0, 0, 0, 0, 0, 0 },
    { dBadgeTextPointers[26], 100, 102, 0, 22, 1, 0, 0, 0, 0, 0, 0 },
    { dBadgeTextPointers[27], 100, 102, 0, 22, 2, 0, 15, 1, 0, 0, 0 },
    { dBadgeTextPointers[28], 100, 102, 0, 25, 4, 0, 0, 1, 0, 0, 0 },
    { dBadgeTextPointers[29], 800, 102, 0, 20, 101, 0, 20, 4, 0, 0, 0 },
    { dBadgeTextPointers[30], 100, 101, 0, 22, 6, 0, 0, 2, 0, 0, 0 },
    { dBadgeTextPointers[31], 100, 102, 0, 42, 8, 0, 0, 2, 0, 0, 0 },
    { dBadgeTextPointers[32], 100, 101, 0, 40, 2, 0, 0, 2, 0, 0, 0 },
    { dBadgeTextPointers[33], 100, 101, 0, 12, 7, 0, 0, 3, 0, 0, 0 },
    { dBadgeTextPointers[34], 100, 102, 0, 20, 5, 0, 0, 3, 0, 0, 0 },
    { dBadgeTextPointers[35], 100, 102, 0, 25, 4, 0, 0, 3, 0, 0, 0 },
    { dBadgeTextPointers[36], 100, 102, 0, 26, 6, 0, 0, 4, 0, 0, 0 },
    { dBadgeTextPointers[37], 100, 102, 0, 72, 2, 0, 0, 4, 0, 0, 0 },
    { dBadgeTextPointers[38], 100, 102, 0, 10, 7, 0, 0, 4, 0, 0, 0 },
    { dBadgeTextPointers[39], 100, 101, 0, 50, 0, 0, 0, 5, 0, 0, 0 },
    { dBadgeTextPointers[42], 100, 102, 0, 8, 1, 0, 0, 5, 0, 0, 0 },
    { dBadgeTextPointers[43], 100, 102, 0, 28, 255, 0, 0, 5, 0, 0, 0 },
};

// Texts of dPants, per language
#include "assets/localization/pants.inc"

struct Equipment dPants[46] = {
    { dPantsTextPointers[0], 40, 103, 0, 4, 255, 0, 0, 0, 2, 1, 1 },
    { dPantsTextPointers[1], 40, 103, 0, 5, 255, 0, 0, 0, 0, 0, 2 },
    { dPantsTextPointers[2], 100, 103, 0, 12, 255, 0, 0, 0, 0, 0, 1 },
    { dPantsTextPointers[3], 130, 103, 0, 10, 100, 0, 4, 0, 0, 0, 3 },
    { dPantsTextPointers[41], 220, 103, 0, 16, 100, 0, 5, 0, 0, 0, 2 },
    { dPantsTextPointers[15], 180, 100, 0, 7, 21, 0, 0, 1, 0, 0, 1 },
    { dPantsTextPointers[42], 130, 103, 0, 18, 255, 0, 0, 1, 0, 0, 1 },
    { dPantsTextPointers[5], 120, 103, 0, 10, 100, 0, 9, 1, 0, 0, 2 },
    { dPantsTextPointers[43], 300, 103, 0, 40, 255, 0, 0, 2, 0, 0, 3 },
    { dPantsTextPointers[6], 250, 103, 0, 35, 13, 0, 0, 2, 0, 0, 3 },
    { dPantsTextPointers[7], 220, 103, 0, 35, 16, 0, 0, 2, 0, 0, 3 },
    { dPantsTextPointers[8], 200, 103, 0, 30, 22, 0, 0, 0, 0, 0, 1 },
    { dPantsTextPointers[9], 380, 103, 0, 50, 255, 0, 0, 0, 0, 0, 3 },
    { dPantsTextPointers[10], 250, 103, 0, 35, 24, 0, 0, 0, 0, 0, 3 },
    { dPantsTextPointers[11], 280, 103, 0, 65, 11, 0, 0, 4, 0, 0, 2 },
    { dPantsTextPointers[12], 264, 103, 0, 60, 22, 0, 0, 4, 0, 0, 3 },
    { dPantsTextPointers[13], 258, 103, 0, 65, 24, 0, 0, 5, 0, 0, 1 },
    { dPantsTextPointers[14], 280, 103, 0, 70, 12, 0, 0, 5, 0, 0, 2 },
    { dPantsTextPointers[16], 400, 103, 0, 60, 255, 0, 0, 3, 0, 0, 2 },
    { dPantsTextPointers[17], 280, 103, 0, 30, 100, 0, 12, 3, 0, 0, 3 },
    { dPantsTextPointers[18], 300, 103, 0, 45, 16, 0, 0, 3, 0, 0, 1 },
    { dPantsTextPointers[4], 500, 103, 0, 60, 13, 0, 3, 4, 0, 0, 3 },
    { dPantsTextPointers[19], 450, 103, 0, 70, 18, 0, 0, 4, 0, 0, 3 },
    { dPantsTextPointers[20], 550, 103, 0, 75, 100, 0, 14, 4, 0, 0, 3 },
    { dPantsTextPointers[21], 600, 103, 0, 55, 10, 0, 0, 5, 0, 0, 2 },
    { dPantsTextPointers[22], 520, 103, 0, 60, 21, 0, 0, 5, 0, 0, 1 },
    { dPantsTextPointers[23], 550, 103, 0, 70, 100, 0, 20, 5, 0, 0, 3 },
    { dPantsTextPointers[44], 120, 103, 0, 45, 100, 0, 6, 0, 0, 0, 3 },
    { dPantsTextPointers[45], 100, 103, 0, 45, 16, 0, 0, 0, 0, 0, 1 },
    { dPantsTextPointers[24], 100, 103, 0, 50, 255, 0, 0, 0, 0, 0, 1 },
    { dPantsTextPointers[25], 100, 103, 0, 18, 11, 0, 0, 0, 0, 0, 2 },
    { dPantsTextPointers[26], 8, 103, 0, 16, 100, 0, 6, 4, 0, 0, 3 },
    { dPantsTextPointers[27], 100, 103, 0, 28, 255, 0, 0, 1, 0, 0, 3 },
    { dPantsTextPointers[28], 100, 103, 0, 80, 16, 0, 0, 1, 0, 0, 3 },
    { dPantsTextPointers[29], 100, 103, 0, 30, 10, 0, 0, 2, 0, 0, 3 },
    { dPantsTextPointers[30], 100, 103, 0, 40, 13, 0, 0, 2, 0, 0, 2 },
    { dPantsTextPointers[31], 100, 103, 0, 40, 22, 0, 0, 2, 0, 0, 3 },
    { dPantsTextPointers[32], 100, 103, 0, 48, 19, 0, 0, 3, 0, 0, 3 },
    { dPantsTextPointers[33], 100, 103, 0, 48, 18, 0, 0, 3, 0, 0, 3 },
    { dPantsTextPointers[34], 100, 100, 0, 60, 20, 0, 0, 3, 0, 0, 1 },
    { dPantsTextPointers[35], 100, 103, 0, 60, 21, 0, 0, 4, 0, 0, 2 },
    { dPantsTextPointers[36], 100, 103, 0, 32, 10, 0, 0, 4, 0, 0, 3 },
    { dPantsTextPointers[37], 100, 103, 0, 60, 20, 0, 0, 4, 0, 0, 3 },
    { dPantsTextPointers[38], 100, 103, 0, 74, 255, 0, 0, 5, 0, 0, 2 },
    { dPantsTextPointers[39], 100, 103, 0, 78, 16, 0, 0, 5, 0, 0, 3 },
    { dPantsTextPointers[40], 100, 103, 0, 70, 19, 0, 0, 5, 0, 0, 1 },
};

// Texts of stru_83BEBB8, per language
#include "assets/localization/stru_83BEBB8.inc"

struct struc_83BF370 stru_83BEBB8[7] = {
    { dStru83BEBB8TextPointers[0], 25, 0 }, { dStru83BEBB8TextPointers[2], 26, 0 },
    { dStru83BEBB8TextPointers[6], 27, 0 }, { dStru83BEBB8TextPointers[1], 28, 0 },
    { dStru83BEBB8TextPointers[4], 29, 0 }, { dStru83BEBB8TextPointers[5], 30, 0 },
    { dStru83BEBB8TextPointers[3], 31, 0 },
};

// Names of dEquipmentEffects, per language
#include "assets/localization/equipment_effect.inc"

struct struc_83BF370 dEquipmentEffects[32] = {
    { dEquipmentEffectTextPointers[0], 0, 20 },   { dEquipmentEffectTextPointers[1], 0, 2 },
    { dEquipmentEffectTextPointers[2], 0, 10 },   { dEquipmentEffectTextPointers[3], 0, 10 },
    { dEquipmentEffectTextPointers[4], 0, 10 },   { dEquipmentEffectTextPointers[5], 0, 10 },
    { dEquipmentEffectTextPointers[6], 0, 20 },   { dEquipmentEffectTextPointers[7], 0, 255 },
    { dEquipmentEffectTextPointers[8], 0, 1 },    { dEquipmentEffectTextPointers[9], 0, 20 },
    { dEquipmentEffectTextPointers[10], 0, 10 },  { dEquipmentEffectTextPointers[11], 0, 255 },
    { dEquipmentEffectTextPointers[12], 0, 255 }, { dEquipmentEffectTextPointers[13], 0, 30 },
    { dEquipmentEffectTextPointers[14], 0, 30 },  { dEquipmentEffectTextPointers[15], 0, 60 },
    { dEquipmentEffectTextPointers[16], 0, 60 },  { dEquipmentEffectTextPointers[17], 0, 255 },
    { dEquipmentEffectTextPointers[18], 0, 255 }, { dEquipmentEffectTextPointers[19], 0, 255 },
    { dEquipmentEffectTextPointers[20], 0, 255 }, { dEquipmentEffectTextPointers[21], 0, 255 },
    { dEquipmentEffectTextPointers[22], 0, 1 },   { dEquipmentEffectTextPointers[23], 0, 1 },
    { dEquipmentEffectTextPointers[24], 0, 1 },   { dEquipmentEffectTextPointers[25], 0, 0 },
    { dEquipmentEffectTextPointers[26], 0, 0 },   { dEquipmentEffectTextPointers[27], 0, 0 },
    { dEquipmentEffectTextPointers[28], 0, 0 },   { dEquipmentEffectTextPointers[29], 0, 0 },
    { dEquipmentEffectTextPointers[30], 0, 0 },   { dEquipmentEffectTextPointers[31], 0, 0 },
};

// Location names, per language
#include "assets/localization/location.inc"

// Location names by nameIndex (0: none)
char*** dLocationNameTable[100] = {
    NULL,
    dLocationTextPointers[26],
    dLocationTextPointers[27],
    dLocationTextPointers[28],
    dLocationTextPointers[2],
    dLocationTextPointers[29],
    dLocationTextPointers[30],
    dLocationTextPointers[31],
    dLocationTextPointers[27],
    dLocationTextPointers[32],
    dLocationTextPointers[33],
    dLocationTextPointers[34],
    dLocationTextPointers[35],
    dLocationTextPointers[36],
    dLocationTextPointers[37],
    dLocationTextPointers[38],
    dLocationTextPointers[39],
    dLocationTextPointers[40],
    dLocationTextPointers[41],
    dLocationTextPointers[42],
    dLocationTextPointers[43],
    dLocationTextPointers[44],
    dLocationTextPointers[45],
    dLocationTextPointers[46],
    dLocationTextPointers[47],
    dLocationTextPointers[48],
    dLocationTextPointers[49],
    dLocationTextPointers[50],
    dLocationTextPointers[51],
    dLocationTextPointers[52],
    dLocationTextPointers[53],
    dLocationTextPointers[54],
    dLocationTextPointers[55],
    dLocationTextPointers[56],
    dLocationTextPointers[57],
    dLocationTextPointers[58],
    dLocationTextPointers[59],
    dLocationTextPointers[60],
    dLocationTextPointers[61],
    dLocationTextPointers[62],
    dLocationTextPointers[63],
    dLocationTextPointers[64],
    dLocationTextPointers[65],
    dLocationTextPointers[66],
    dLocationTextPointers[67],
    dLocationTextPointers[68],
    dLocationTextPointers[69],
    dLocationTextPointers[70],
    dLocationTextPointers[71],
    dLocationTextPointers[72],
    dLocationTextPointers[73],
    dLocationTextPointers[74],
    dLocationTextPointers[75],
    dLocationTextPointers[76],
    dLocationTextPointers[77],
    dLocationTextPointers[78],
    dLocationTextPointers[79],
    dLocationTextPointers[80],
    dLocationTextPointers[0],
    dLocationTextPointers[1],
    dLocationTextPointers[3],
    dLocationTextPointers[4],
    dLocationTextPointers[5],
    dLocationTextPointers[6],
    dLocationTextPointers[7],
    dLocationTextPointers[8],
    dLocationTextPointers[9],
    dLocationTextPointers[10],
    dLocationTextPointers[11],
    dLocationTextPointers[12],
    dLocationTextPointers[13],
    dLocationTextPointers[14],
    dLocationTextPointers[15],
    dLocationTextPointers[16],
    dLocationTextPointers[17],
    dLocationTextPointers[18],
    dLocationTextPointers[19],
    dLocationTextPointers[20],
    dLocationTextPointers[21],
    dLocationTextPointers[22],
    dLocationTextPointers[23],
    dLocationTextPointers[24],
    dLocationTextPointers[25],
    dLocationTextPointers[81],
    dLocationTextPointers[82],
    dLocationTextPointers[83],
    dLocationTextPointers[84],
    dLocationTextPointers[87],
    dLocationTextPointers[88],
    dLocationTextPointers[86],
    dLocationTextPointers[89],
    dLocationTextPointers[90],
    dLocationTextPointers[91],
    dLocationTextPointers[92],
    dLocationTextPointers[93],
    dLocationTextPointers[94],
    dLocationTextPointers[95],
    dLocationTextPointers[96],
    dLocationTextPointers[97],
    dLocationTextPointers[98],
};

// Stats of each brother at the start of a new game
struct struc_3000FF4_0 dStartingStats[2] = {
    {
        0,    0,    0,    0,   0,  0,  1,  0,   0,  0,    0,    0,    0,      // pad0 to padA
        10,   10,   10,   10,  10, 10, 12, 12,  13, 13,   9,    9,    6,   6, // field_E to field_28
        0,    0,    0,    0,   0,  0,  1,  255, 0,  0xFF, 0xFF, 0xFF, 255, 255,
        0xFF, 0xA0, 0x80, 0x70 // pad2A to field_38
    },
    {
        0,    0,    0,    0,   0,  3,  1,  0,   0, 0,    0,    0,    0,      // pad0 to padA
        12,   12,   12,   10,  10, 10, 11, 11,  9, 9,    9,    9,    5,   5, // field_E to field_28
        0,    0,    0,    0,   0,  0,  1,  255, 1, 0xFF, 0xFF, 0xFF, 255, 255,
        0xFF, 0x80, 0xA0, 0x70 // pad2A to field_38
    },
};

// Item lists (used by the shop)
s16 word_83C05F0[20] = {
    512, 520, 527, -1, 524, -2, 513, 516, 517, 521, -3, 518, 522, -4, 515, 519, 523, -5, 525, -100,
};

s16 word_83C0618[41] = {
    129, 130, 258, 259, 260, -1, 131, 132, 133, 261, 262, 263, -2,   134,
    135, 136, 264, 265, 266, -3, 144, 145, 146, 274, 275, 276, -4,   147,
    148, 149, 277, 278, 279, -5, 150, 151, 152, 280, 281, 282, -100,
};

s16 word_83C066A[13] = {
    512, 513, 514, 516, 517, 520, 521, 527, -4, 524, -5, 525, -100,
};

s16 word_83C0684[17] = {
    137, 138, 139, 267, 268, 269, -4, 140, 141, 270, 271, -5, 142, 143, 272, 273, -100,
};

// Used by sub_812EF44
u8 byte_83C06A6[6] = {
    11, 19, 32, 35, 48, 75,
};

u8 byte_83C06AC[6] = {
    6, 4, 5, 5, 4, 4,
};

u32 dword_83C06B4[6][5] = {
    { 0x300, 0x233, 0x100, 0x80, 0x4C }, { 0x2CC, 0x66, 0x200, 0x80, 0x33 },
    { 0x299, 0x100, 0x33, 0x200, 0x4C }, { 0x266, 0x166, 0x100, 0x66, 0x33 },
    { 0x80, 0x280, 0x33, 0x166, 0x33 },  { 0x66, 0x280, 0xCC, 0x66, 0x33 },
};

u32 dword_83C072C[6][5] = {
    { 0x1200, 0x1D00, 0x2600, 0x2D80, 0x3200 }, { 0xF33, 0x10CC, 0x24CC, 0x2D4C, 0x3200 },
    { 0xCCC, 0x12CC, 0x13CC, 0x27CC, 0x3200 },  { 0xE99, 0x1599, 0x1E99, 0x27CC, 0x3200 },
    { 0x680, 0x1F80, 0x21E6, 0x2A4C, 0x3200 },  { 0x6CC, 0x184C, 0x22B3, 0x2980, 0x3200 },
};
