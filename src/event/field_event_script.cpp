#pragma implementation "field_event_script.h"

#include "global.h"
#include "common.h"
#include "heap.h"
#include "sprite.h"
#include "field/field.h"
#include "field/field_object.h"
#include "field/field_block.h"
#include "field/field_monster.h"
#include "event/event.h"
#include "event/text080E9D50.h"
#include "event/field_event_script.h"
#include "event/message_window.h"
#include "random.h"
#include "text080575C8.h"

struc_3000FC8* dword_3000FC8;
struc_3000FCC* dword_3000FCC;
MapEventInfo* dword_3000FD0;
BEVS* dword_3000FD4;

u8 byte_83B9550[] ALIGNED(4) = { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0,
                                 0, 0, 0, 1, 1, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0,
                                 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0 };

u8 byte_83B9610[] ALIGNED(4) = { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1,
                                 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1,
                                 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0,
                                 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 };

u8 byte_83B96A8[] ALIGNED(4) = { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0,
                                 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0,
                                 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 };

u8* off_83B9704[] = { byte_83B9550, byte_83B9610, byte_83B96A8 };

u8 byte_83B9710[] ALIGNED(4) = { 0, 0, 2, 1, 3, 2, 2, 1, 1, 2, 1, 2, 1, 5, 1, 1, 3, 3, 4, 4, 3, 8, 6, 6,
                                 1, 1, 2, 4, 2, 2, 0, 1, 1, 6, 1, 3, 4, 2, 3, 3, 1, 2, 1, 1, 2, 4, 7, 0,
                                 1, 4, 3, 2, 4, 1, 3, 2, 1, 1, 0, 4, 4, 1, 3, 5, 3, 1, 4, 1, 0, 4, 1, 3,
                                 1, 4, 1, 2, 1, 5, 2, 0, 2, 3, 3, 3, 2, 2, 0, 2, 2, 2, 4, 1, 4, 6, 6, 5,
                                 7, 4, 2, 2, 3, 2, 3, 3, 1, 4, 4, 5, 5, 0, 1, 2, 2, 1, 2, 3, 4, 4, 5, 6,
                                 1, 1, 2, 2, 2, 3, 5, 5, 3, 9, 3, 6, 5, 1, 3, 8, 8, 5, 5, 3, 2, 5, 0, 1,
                                 1, 1, 2, 4, 0, 0, 2, 1, 7, 1, 1, 2, 0, 1, 2, 1, 1, 0, 1, 1, 1, 1, 2, 2,
                                 0, 3, 2, 1, 1, 0, 3, 1, 2, 2, 1, 2, 3, 3, 0, 3, 6, 8, 6, 2, 3, 1 };

u8 byte_83B97D0[] ALIGNED(4) = { 0, 0, 2, 1, 3, 2, 2, 1, 1, 2, 1, 2, 1, 5, 1, 1, 3, 3, 4, 4, 3, 8,
                                 6, 6, 1, 1, 2, 4, 2, 2, 0, 1, 1, 6, 1, 3, 4, 2, 3, 3, 1, 2, 1, 1,
                                 2, 4, 7, 0, 1, 4, 3, 2, 4, 1, 3, 2, 1, 1, 0, 4, 4, 1, 3, 5, 3, 1,
                                 4, 1, 0, 4, 1, 3, 1, 4, 1, 2, 1, 1, 3, 4, 1, 1, 2, 2, 3, 2, 6, 4,
                                 4, 2, 2, 3, 4, 4, 5, 5, 1, 2, 1, 2, 2, 3, 1, 2, 2, 3, 3, 3, 1, 2,
                                 2, 1, 0, 7, 8, 1, 1, 3, 4, 2, 3, 2, 1, 2, 1, 5, 2, 3, 2, 3, 2, 2,
                                 3, 4, 3, 0, 2, 1, 4, 5, 1, 1, 4, 0, 0, 4, 4, 1, 1, 1 };

u8 byte_83B9868[] ALIGNED(4) = { 0, 0, 2, 1, 3, 2, 2, 1, 1, 2, 1, 2, 1, 5, 1, 1, 3, 3, 4, 4, 3, 8, 6,
                                 6, 1, 1, 2, 4, 2, 2, 0, 1, 1, 6, 1, 3, 4, 2, 3, 3, 1, 2, 1, 1, 2, 4,
                                 7, 0, 1, 4, 3, 2, 4, 1, 3, 2, 1, 1, 0, 4, 4, 1, 3, 5, 3, 1, 4, 1, 0,
                                 4, 1, 3, 1, 4, 1, 2, 1, 1, 2, 2, 3, 5, 3, 4, 4, 5, 5, 1, 1, 0, 0, 1 };

u8* off_83B98C4[] = { byte_83B9710, byte_83B97D0, byte_83B9868 };

u8 byte_83B98D0[] ALIGNED(4) = {
    2,   255, 11,  3,  6,   255, 1,  6,   1,   6,   6,   1,   2,   255, 2,   2,   255, 2,   6,  16,
    1,   3,   16,  8,  8,   8,   1,  3,   8,   8,   1,   6,   8,   1,   3,   6,   8,   8,   1,  6,
    8,   1,   3,   10, 10,  16,  8,  10,  3,   128, 3,   8,   16,  4,   3,   128, 3,   8,   16, 10,
    3,   128, 5,   5,  1,   5,   3,  16,  16,  16,  3,   255, 4,   255, 7,   6,   6,   3,   1,  16,
    16,  8,   6,   3,  6,   7,   3,  6,   7,   8,   3,   9,   3,   9,   8,   7,   7,   7,   6,  8,
    8,   2,   2,   4,  8,   2,   8,  16,  16,  1,   8,   5,   5,   5,   16,  16,  6,   2,   4,  1,
    16,  4,   1,   16, 1,   4,   3,  12,  1,   10,  12,  4,   32,  32,  2,   10,  6,   1,   2,  2,
    16,  255, 2,   2,  16,  255, 10, 1,   8,   255, 4,   32,  32,  1,   255, 3,   16,  255, 32, 2,
    255, 255, 255, 15, 5,   5,   16, 255, 15,  5,   16,  255, 5,   5,   16,  16,  2,   5,   6,  255,
    255, 6,   8,   8,  8,   1,   3,  255, 5,   2,   4,   2,   16,  6,   4,   1,   4,   7,   16, 1,
    1,   2,   2,   16, 6,   6,   6,  6,   6,   1,   8,   8,   8,   2,   6,   6,   6,   9,   1,  3,
    16,  16,  16,  16, 5,   2,   16, 16,  16,  16,  3,   2,   16,  16,  16,  1,   16,  16,  16, 2,
    1,   1,   6,   8,  8,   8,   2,  16,  1,   255, 6,   1,   255, 2,   7,   6,   16,  16,  4,  16,
    16,  6,   8,   8,  1,   3,   8,  8,   8,   1,   6,   8,   8,   1,   3,   6,   8,   8,   8,  1,
    5,   8,   1,   8,  1,   6,   6,  5,   8,   1,   3,   6,   8,   1,   3,   8,   8,   1,   3,  6,
    8,   8,   1,   3,  6,   8,   8,  8,   4,   1,   16,  2,   6,   16,  6,   2,   10,  1,   6,  5,
    255, 2,   16,  16, 16,  16,  2,  6,   16,  16,  16,  2,   8,   8,   1,   16,  16,  16,  16, 16,
    16,  16,  16,  1,  3,   10,  1,  4,   16,  16,  16,  16,  1,   4,   16,  16,  10,  7,   7,  254,
    254, 10,  2,   6,  10,  10,  10, 7,   254, 10,  2,   6,   12,  11,  11,  7,   254, 1,   3,  16,
    16,  8,   3,   6,  12,  12,  8,  5,   5,   5,   1,   8,   2,   3,   16,  16,  8,   6,   6,  8,
    8,   1,   1,   7,  8,   6,   6,  1,   6,   32,  6,   6,   16,  7,   3,   6,   5,   6,   4,  4,
    3,   2,   255, 1,  6,   2,   5,  6,   6,   4,   255, 4,   6,   10,  6,   1,   6,   3,   3,  3,
    6,   4,   1,   4,  6,   6,   6,  6,   6,   4,   6,   2,   6,   6,   1,   16,  16,  4,   2,  6,
    4,   2,   16,  16, 16,  16,  4,  2,   16,  16,  16,  16,  16,  16,  4,   6,   3,   1,   8,  255,
    2,   6,   6,   1,  255, 14
};

u8 byte_83B9AB8[] ALIGNED(4) = {
    2,  255, 11,  3,   6,  255, 1,  6,   1,   6,  6,   1,   2,   255, 2,   2,   255, 2,  6,  16,  1,
    3,  16,  8,   8,   8,  1,   3,  8,   8,   1,  6,   8,   1,   3,   6,   8,   8,   1,  6,  8,   1,
    3,  10,  10,  16,  8,  10,  3,  128, 3,   8,  16,  4,   3,   128, 3,   8,   16,  10, 3,  128, 5,
    5,  1,   5,   3,   16, 16,  16, 3,   255, 4,  255, 7,   6,   6,   3,   1,   16,  16, 8,  6,   3,
    6,  7,   3,   6,   7,  8,   3,  9,   3,   9,  8,   7,   7,   7,   6,   8,   8,   2,  2,  4,   8,
    2,  8,   16,  16,  1,  8,   5,  5,   5,   16, 16,  6,   2,   4,   1,   16,  4,   1,  16, 1,   4,
    3,  12,  1,   10,  12, 4,   32, 32,  2,   10, 6,   1,   2,   2,   16,  255, 2,   2,  16, 255, 10,
    1,  8,   255, 4,   32, 32,  1,  255, 3,   16, 255, 32,  2,   255, 255, 255, 15,  5,  5,  16,  255,
    15, 5,   16,  255, 5,  5,   16, 16,  2,   5,  6,   255, 255, 1,   4,   1,   255, 6,  4,  1,   255,
    4,  4,   3,   8,   4,  6,   6,  2,   8,   6,  16,  1,   3,   16,  16,  16,  16,  2,  16, 16,  16,
    6,  16,  16,  16,  16, 16,  1,  255, 6,   1,  255, 16,  8,   1,   3,   16,  8,   8,  1,  6,   16,
    8,  1,   3,   6,   16, 8,   8,  1,   3,   3,  6,   4,   4,   32,  6,   6,   4,   6,  6,  4,   4,
    16, 4,   16,  6,   17, 6,   6,  3,   16,  6,  3,   32,  6,   4,   1,   6,   6,   10, 6,  6,   4,
    17, 17,  17,  4,   6,  6,   6,  4,   17,  17, 17,  4,   4,   7,   16,  8,   10,  6,  16, 8,   10,
    3,  6,   6,   2,   16, 1,   6,  2,   6,   8,  6,   1,   6,   16,  16,  16,  6,   6,  6,  16,  1,
    6,  6,   4,   6,   16, 3,   6,  3,   16,  6,  4,   16,  2,   16,  16,  1,   2,   16, 16, 1,   16,
    16, 16,  16,  16,  16, 6,   16, 16,  16,  16, 6,   7,   1,   6,   6,   6,   3,   16, 16, 1,   16,
    16, 16,  1,   4,   7,  14
};

u8 byte_83B9C24[] ALIGNED(4) = {
    2,   255, 11, 3,   6,   255, 1,   6,   1,   6,   6,  1,   2,  255, 2,  2,  255, 2,   6,  16, 1,  3,
    16,  8,   8,  8,   1,   3,   8,   8,   1,   6,   8,  1,   3,  6,   8,  8,  1,   6,   8,  1,  3,  10,
    10,  16,  8,  10,  3,   128, 3,   8,   16,  4,   3,  128, 3,  8,   16, 10, 3,   128, 5,  5,  1,  5,
    3,   16,  16, 16,  3,   255, 4,   255, 7,   6,   6,  3,   1,  16,  16, 8,  6,   3,   6,  7,  3,  6,
    7,   8,   3,  9,   3,   9,   8,   7,   7,   7,   6,  8,   8,  2,   2,  4,  8,   2,   8,  16, 16, 1,
    8,   5,   5,  5,   16,  16,  6,   2,   4,   1,   16, 4,   1,  16,  1,  4,  3,   12,  1,  10, 12, 4,
    32,  32,  2,  10,  6,   1,   2,   2,   16,  255, 2,  2,   16, 255, 10, 1,  8,   255, 4,  32, 32, 1,
    255, 3,   16, 255, 32,  2,   255, 255, 255, 15,  5,  5,   16, 255, 15, 5,  16,  255, 5,  5,  16, 16,
    2,   5,   6,  255, 255, 3,   3,   8,   6,   1,   6,  1,   8,  1,   3,  16, 16,  16,  2,  16, 16, 16,
    8,   1,   3,  16,  8,   8,   1,   6,   16,  8,   1,  3,   6,  16,  8,  8,  1,   10,  16, 1
};

u8* off_83B9D00[] = { byte_83B98D0, byte_83B9AB8, byte_83B9C24 };

u8 byte_83B9D0C[] ALIGNED(4) = {
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0,
    0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 1, 1, 1, 0, 0, 1, 1, 1, 0, 0,
    0, 0, 1, 0, 0, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1,
    1, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 0, 0, 1, 1, 1, 1, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 1, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1,
    0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1
};

u8 byte_83B9EF4[] ALIGNED(4) = {
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0,
    0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 1, 1, 1, 1, 0, 1, 1, 1, 0, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 0, 1, 1, 1, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0, 1
};

u8 byte_83BA060[] ALIGNED(4) = {
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 1, 0, 1, 0,
    0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1,
    1, 1, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
};

u8* off_83BA13C[] = { byte_83B9D0C, byte_83B9EF4, byte_83BA060 };

u16 word_83BA148[] = { 0,   0,   0,   2,   3,   6,   8,   10,  11,  12,  14,  15,  17,  18,  23,  24,
                       25,  28,  31,  35,  39,  42,  50,  56,  62,  63,  64,  66,  70,  72,  74,  74,
                       75,  76,  82,  83,  86,  90,  92,  95,  98,  99,  101, 102, 103, 105, 109, 116,
                       116, 117, 121, 124, 126, 130, 131, 134, 136, 137, 138, 138, 142, 146, 147, 150,
                       155, 158, 159, 163, 164, 164, 168, 169, 172, 173, 177, 178, 180, 181, 186, 188,
                       188, 190, 193, 196, 199, 201, 203, 203, 205, 207, 209, 213, 214, 218, 224, 230,
                       235, 242, 246, 248, 250, 253, 255, 258, 261, 262, 266, 270, 275, 280, 280, 281,
                       283, 285, 286, 288, 291, 295, 299, 304, 310, 311, 312, 314, 316, 318, 321, 326,
                       331, 334, 343, 346, 352, 357, 358, 361, 369, 377, 382, 387, 390, 392, 397, 397,
                       398, 399, 400, 402, 406, 406, 406, 408, 409, 416, 417, 418, 420, 420, 421, 423,
                       424, 425, 425, 426, 427, 428, 429, 431, 433, 433, 436, 438, 439, 440, 440, 443,
                       444, 446, 448, 449, 451, 454, 457, 457, 460, 466, 474, 480, 482, 485 };

u16 word_83BA2C4[] = { 0,   0,   0,   2,   3,   6,   8,   10,  11,  12,  14,  15,  17,  18,  23,
                       24,  25,  28,  31,  35,  39,  42,  50,  56,  62,  63,  64,  66,  70,  72,
                       74,  74,  75,  76,  82,  83,  86,  90,  92,  95,  98,  99,  101, 102, 103,
                       105, 109, 116, 116, 117, 121, 124, 126, 130, 131, 134, 136, 137, 138, 138,
                       142, 146, 147, 150, 155, 158, 159, 163, 164, 164, 168, 169, 172, 173, 177,
                       178, 180, 181, 182, 185, 189, 190, 191, 193, 195, 198, 200, 206, 210, 214,
                       216, 218, 221, 225, 229, 234, 239, 240, 242, 243, 245, 247, 250, 251, 253,
                       255, 258, 261, 264, 265, 267, 269, 270, 270, 277, 285, 286, 287, 290, 294,
                       296, 299, 301, 302, 304, 305, 310, 312, 315, 317, 320, 322, 324, 327, 331,
                       334, 334, 336, 337, 341, 346, 347, 348, 352, 352, 352, 356, 360, 361, 362 };

u16 word_83BA3F0[] = { 0,   0,   0,   2,   3,   6,   8,   10,  11,  12,  14,  15,  17,  18,  23,  24,
                       25,  28,  31,  35,  39,  42,  50,  56,  62,  63,  64,  66,  70,  72,  74,  74,
                       75,  76,  82,  83,  86,  90,  92,  95,  98,  99,  101, 102, 103, 105, 109, 116,
                       116, 117, 121, 124, 126, 130, 131, 134, 136, 137, 138, 138, 142, 146, 147, 150,
                       155, 158, 159, 163, 164, 164, 168, 169, 172, 173, 177, 178, 180, 181, 182, 184,
                       186, 189, 194, 197, 201, 205, 210, 215, 216, 217, 217, 217 };

u16* off_83BA4A8[] = { word_83BA148, word_83BA2C4, word_83BA3F0 };

u16 word_83BA4B4[] = { 3, 5, 6, 9 };

u8 (*off_83BA4BC[])(FieldManager* fieldManager, MapEventInfoEntry320* entry) = {
    sub_80FC164, sub_80FC148, sub_80FC128, sub_80FC0C0, sub_80FC058, sub_80FBFEC,
    sub_80FBF7C, sub_80FBF10, sub_80FBEA0, sub_80FB800, sub_80FB888, sub_80FB914,
    sub_80FB99C, sub_80FBA28, sub_80FBE7C, sub_80FBE5C
};

inline bool FieldEventScript::sub_80F1E44(FieldObject* object, FieldObjectEvent* script) {
    s32 arguments[13];

    if (!(script->flags & 1)) {
        return false;
    }
    while (sub_80EB838(object, script) == 0) {
        CommonEvent::readCommand(script, arguments, CommonEvent::instance,
                                 dword_3000FD0->engineRegisters,
                                 CommonEvent::instance->fieldEngineFlags, 0);
        if (!executeNextCommand(object, script, arguments)) {
            break;
        }
    }
    return true;
}

inline void FieldEventScript::sub_80F1E1C(FieldObject* object, EventThread* script) {
    if (!((FieldManager*)parentProcess)->sub_8028E70()) {
        script->flags ^= 0x100;
    }
}

inline void FieldEventScript::sub_80F1DF8(FieldObject* object, EventThread* script) {
    if (!object->sub_8047B78()) {
        script->flags ^= 2;
    }
}

inline void FieldEventScript::sub_80F1DD4(FieldObject* object, EventThread* script) {
    if (!object->sub_8047AF4()) {
        script->flags ^= 0x40;
    }
}

inline void FieldEventScript::sub_80F1D94(EventThread* script) {
    if (script->nextPosition != NULL && !(script->flags & 1)) {
        startScript(script, script->nextPosition, script->nextEndPosition, script->nextFlags,
                    script->nextParentIndex);
    }
}

inline bool FieldEventScript::sub_80F1D34(FieldObject* object) {
    if (!object->field_2B5_0) {
        return false;
    }

    if (object->field_2B6_6 && object->field_24_3) {
        return false;
    }

    if (object->field_2B6_7 && object->field_24_11) {
        return false;
    }

    return true;
}

void FieldEventScript::sub_80EB248() {
    s16 count = ((FieldManager*)parentProcess)->objectCount;
    FieldObject** objects;
    FieldObjectEvent* script;
    s16 i;

    for (i = 0, objects = ((FieldManager*)parentProcess)->objects; i < count; i++, objects++) {
        if (!(*objects)->field_214_21) {
            script = &(*objects)->script;

            if (!(script->flags & 0x1B6)) {
                CommonEvent::setVariable(dword_3000FD0->engineRegisters, script->registers,
                                         CommonEvent::instance->fieldEngineFlags, 0, 0x33, i);
                sub_80F1E44(*objects, script);
            }
        }
    }

    for (i = ((FieldManager*)parentProcess)->objectCount,
        objects = ((FieldManager*)parentProcess)->objects;
         i > 0; i--, objects++) {
        script = &(*objects)->script;

        (*objects)->sub_8046D18();
        if ((script->flags & 0x42) && !(script->flags & 0x84)) {
            if (!(*objects)->field_214_21) {
                (*objects)->sub_80461B4(((FieldManager*)parentProcess)->objects);
            }
        } else if ((script->flags & 0x484) == 0x400) {
            FieldObject* object = *objects;

            if (object->field_20C_0
                && (!object->field_214_21
                    || (object->type == FIELD_OBJECT_TYPE_FMON
                        && ((FieldMonster*)object)->field_344 != NULL
                        && ((FieldMonster*)object)->field_344->field_20C_0))
                && (object->type != FIELD_OBJECT_TYPE_FMON
                    || (((FieldMonster*)object)->field_33C_0 == 1
                        && ((FieldMonster*)object)->field_33C_1 == 0))) {
                object->script.behavior((FieldManager*)parentProcess, object);
            }
        } else if (script->flags & 0x100) {
            if (!(*objects)->field_214_21) {
                ((FieldManager*)parentProcess)->sub_8028C40();
            }
        }
    }
}

void FieldEventScript::sub_80EB490(FieldObject* object, FieldObjectEvent* script) {
    if (object->sprite->animationEndAction != ANIMATION_END_STOP) {
        object->sprite->animationEndAction = ANIMATION_END_STOP;
    }

    if (object->sprite->animationComplete) {
        if (--script->waitFrames == 0) {
            if (script->flags & 0x200) {
                object->field_214_0 = 0;
                script->flags &= ~0x220;
                return;
            }

            object->sub_80474D0();
            script->flags ^= 0x20;
        }

        object->sprite->animationEndAction = ANIMATION_END_LOOP;
    }
}

void FieldEventScript::sub_80EB524(FieldObject* object, u8 type, int arg) {
    EventThread* slot;

    switch (type) {
        case 4:
            if (object != NULL && !(object->script.flags & 1)) {
                startScript(&object->script, (u8*)arg, NULL, 1, 0xFF);
            }
            break;
        case 2:
            slot = &dword_3000FD0->scripts[1];
            if (!(slot->flags & 1)) {
                startScript(slot, (u8*)arg, NULL, 1, 0xFF);
                FieldManager* fieldManager = (FieldManager*)parentProcess;
                if (fieldManager->objects[0]->collidesWithObjects) {
                    dword_3000FD0->field_55A_6 &= ~1;
                    fieldManager->objects[0]->collidesWithObjects = 0;
                }
                if (fieldManager->objects[1]->collidesWithObjects) {
                    dword_3000FD0->field_55A_6 &= ~2;
                    fieldManager->objects[1]->collidesWithObjects = 0;
                }
                if (!dword_3000FD0->field_55A_1) {
                    ((FieldManager*)parentProcess)->sub_8028D6C(0x3FF);
                }
                break;
            }
        case 3:
            slot = &dword_3000FD0->scripts[2];
            if (!(slot->flags & 1) && dword_3000FD0->field_55A_0) {
                startScript(slot, (u8*)arg, NULL, 1, 0xFF);
            }
            break;
        case 0:
            slot = &dword_3000FD0->scripts[0];
            if (!(slot->flags & 1)) {
                startScript(slot, (u8*)arg, NULL, 1, 0xFF);
            }
            break;
        case 1:
            slot = &dword_3000FD0->scripts[3];
            if (!(slot->flags & 1)) {
                startScript(slot, (u8*)arg, NULL, 1, 0xFF);
            }
            break;
        default:
            if (object != NULL && !(object->script.flags & 1)) {
                startScript(&object->script, (u8*)arg, NULL, 1, 0xFF);
                break;
            }
            slot = &dword_3000FD0->scripts[1];
            if (!(slot->flags & 1)) {
                startScript(slot, (u8*)arg, NULL, 1, 0xFF);
                FieldManager* fieldManager = (FieldManager*)parentProcess;
                if (fieldManager->objects[0]->collidesWithObjects) {
                    dword_3000FD0->field_55A_6 &= ~1;
                    fieldManager->objects[0]->collidesWithObjects = 0;
                }
                if (fieldManager->objects[1]->collidesWithObjects) {
                    dword_3000FD0->field_55A_6 &= ~2;
                    fieldManager->objects[1]->collidesWithObjects = 0;
                }
                if (!dword_3000FD0->field_55A_1) {
                    ((FieldManager*)parentProcess)->sub_8028D6C(0x3FF);
                }
                break;
            }
            slot = &dword_3000FD0->scripts[2];
            if (!(slot->flags & 1) && dword_3000FD0->field_55A_0) {
                startScript(slot, (u8*)arg, NULL, 1, 0xFF);
                break;
            }
            slot = &dword_3000FD0->scripts[3];
            if (!(slot->flags & 1)) {
                startScript(slot, (u8*)arg, NULL, 1, 0xFF);
                break;
            }
            slot = &dword_3000FD0->scripts[0];
            if (!(slot->flags & 1)) {
                startScript(slot, (u8*)arg, NULL, 1, 0xFF);
            }
            break;
    }
}

bool FieldEventScript::sub_80EB838(FieldObject* object, FieldObjectEvent* script) {
    if (script->position != script->endPosition) {
        return false;
    }

    if (script->flags & 8) {
        u8 index = script->parentIndex;
        EventThread* other;

        if (index <= 3) {
            other = &dword_3000FD0->scripts[index];
        } else {
            other = &(*(((FieldManager*)parentProcess)->objects + index - 4))->script;
        }
        other->flags &= ~4;
        script->flags &= ~8;
    }

    if (object == NULL) {
        struct MapEventInfo* p = dword_3000FD0;
        u16 index = p->field_548 - 1;

        if (p->field_550 & (1 << index)) {
            p->field_550 &= ~(1 << index);
            FieldObject* fieldObject = *(((FieldManager*)parentProcess)->objects + p->field_544[index]);
            fieldObject->script.flags &= ~0x80;
            fieldObject->previousAngle = p->field_546[index];
            fieldObject->angle = p->field_546[index];
            if (fieldObject->field_20C_4 || fieldObject->field_214_0 == 3
                || fieldObject->field_214_0 == 4) {
                fieldObject->direction = dword_3000FD0->field_546[index] >> 5;
            }
        }
    }

    if (script->flags & ~0x403) {
        return true;
    }

    if (script->nextPosition != 0) {
        script->position = script->nextPosition;
        script->endPosition = script->nextEndPosition;
        script->flags = script->nextFlags;
        script->parentIndex = script->nextParentIndex;
        script->nextEndPosition = 0;
        script->nextPosition = 0;
        script->nextFlags = 0;
        script->nextParentIndex = 0;
        return false;
    }

    script->flags &= ~1;
    if (object == NULL) {
        if (dword_3000FD0->field_548 == 1) {
            FieldManager* fieldManager = (FieldManager*)parentProcess;
            fieldManager->objects[0]->collidesWithObjects |= ~dword_3000FD0->field_55A_6 & 1;
            fieldManager->objects[1]->collidesWithObjects |= ~(dword_3000FD0->field_55A_6 >> 1) & 1;
        }
        if (!dword_3000FD0->field_55A_1) {
            if (dword_3000FD0->field_548 == 1) {
                ((FieldManager*)parentProcess)->sub_8028D6C(0);
            }
        } else if (!dword_3000FD0->field_55A_2
                   && dword_3000FD0->field_55A_3 == dword_3000FD0->field_548) {
            ((FieldManager*)parentProcess)->sub_8028D6C(dword_3000FD0->field_554[0]);
            dword_3000FD0->field_55A_1 = dword_3000FD0->field_55A_2 = dword_3000FD0->field_554[0] != 0;
            dword_3000FD0->field_55A_3 = 0;
        }
    }
    return true;
}

s8 FieldEventScript::executeNextCommand(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    switch (script->currentOpcode) {
        case 0:
            return commandEnd(script);
        case 1:
            return commandReturn(script);
        case 2:
            return commandCall(script, arguments);
        case 3:
            return commandWaitFrames(script, arguments);
        case 4:
            return sub_80EC970(object, script, arguments, dword_3000FD0->field_548);
        case 5:
            return sub_80F1CF8(script, arguments);
        case 6:
            return sub_80F1C7C(object, script, arguments, dword_3000FD0->field_548,
                               ((FieldManager*)parentProcess)->objectCount);
        case 7:
            return sub_80F1C34(script, arguments);
        case 8:
            return sub_80F1C0C(script, arguments);
        case 9:
            return sub_80ECB20(script, arguments);
        case 10:
            return sub_80ECCB0(script, arguments);
        case 11:
            return sub_80F1BA4(script, arguments);
        case 12:
            return sub_80F1B14(script, arguments, dword_3000FD0->engineRegisters);
        case 13:
            return sub_80F131C(object, script, arguments);
        case 14:
            return sub_80F12C8(object, script, arguments);
        case 15:
            return sub_80F11D0(object, script, arguments);
        case 16:
            return sub_80F18C4(object, script, arguments);
        case 17:
            return sub_80F1858(object, script, arguments);
        case 18:
            return sub_80F1648(script, arguments);
        case 19:
            return sub_80F15DC(script, arguments);
        case 20:
            return sub_80ED750(script, arguments);
        case 21:
            return sub_80EB11C(dword_3000FCC, script, arguments);
        case 23:
            return script_cmd_start_dialogue(script, arguments);
        case 22:
            return sub_80E9D50(dword_3000FCC, script, arguments);
        case 24:
            return commandWaitForUserInput(dword_3000FCC, script, arguments);
        case 25:
            return sub_80EB09C(dword_3000FCC, script, arguments);
        case 26:
            return sub_80EB05C(dword_3000FCC, script, arguments);
        case 31:
            return sub_80EB048(dword_3000FCC, arguments);
        case 27:
            dword_3000FCC->sub_80E71D0(arguments[0], arguments[1], arguments[2], arguments[3]);
            break;
        case 35:
            return sub_80EAFB4(script, arguments);
        case 36:
            return sub_80EAF4C(script, arguments);
        case 37:
            return commandSoundEffect(script, arguments);
        case 38:
            return sub_80EAEE0(script, arguments);
        case 28:
            return sub_80EAEBC(dword_3000FCC, script, arguments);
        case 29:
            return sub_80EAE9C(script, arguments);
        case 30:
            return sub_80EAE70(script, arguments, dword_3000FD0->engineRegisters);
        case 32:
            return sub_80EAE30(dword_3000FC8, script, arguments);
        case 33:
            return script_cmd_show_reaction_bubble(script, arguments);
        case 34:
            return sub_80EADEC(dword_3000FC8, script, arguments);
        case 39:
            return sub_80EADC4(script, arguments);
        case 40:
            return sub_80EAD98(script, arguments);
        case 41:
            return sub_80EAD7C(script, arguments);
        case 42:
            return sub_80E9E10(script, arguments);
        case 43:
            return sub_80EACDC(script, arguments, dword_3000FD0->engineRegisters);
        case 44:
            return sub_80F0A30(script, arguments);
        case 45:
            return sub_80F09E8(script, arguments);
        case 46:
            return sub_80F09A8(script, arguments);
        case 47:
            return sub_80F0984(script);
        case 48:
            return sub_80F095C(script, arguments);
        case 49:
            return sub_80E9EE0(script, arguments);
        case 50:
            return sub_80EA064(script, arguments);
        case 51:
            return sub_80EAC78(script, arguments, dword_3000FD0->engineRegisters);
        case 52:
            return sub_80EA144(script, arguments, dword_3000FD0->engineRegisters);
        case 53:
            return sub_80EA358(script, arguments, dword_3000FD0->engineRegisters);
        case 54:
            return commandCalculate(script, arguments, dword_3000FD0->engineRegisters,
                                    CommonEvent::instance->fieldEngineFlags, NULL);
        case 55:
            return sub_80EAB20(script, arguments);
        case 57:
            return sub_80EAA84(script, arguments, dword_3000FD0->engineRegisters);
        case 58:
            return sub_80EAA5C(script, arguments, dword_3000FD0->engineRegisters);
        case 59:
            return sub_80EAA04(script, arguments);
        case 60:
            return sub_80EA9B8(script, arguments);
        case 56:
            return sub_80EAB00(script, arguments);
        case 61:
            return sub_80EA9A8(script, arguments);
        case 63:
            return commandConditionalJump(script, arguments);
        case 65:
            return sub_80EA968(script, arguments, dword_3000FD0->engineRegisters);
        case 66:
            return sub_80EA940(script, arguments);
        case 67:
            return sub_80EA928(script, arguments);
        case 70:
            return commandSetCompareValue(script, arguments);
        case 68:
            return sub_80EA904(script);
        case 69:
            return sub_80EA478(script, arguments);
        case 71:
            return commandCompareJump(script, arguments);
        case 72:
            return sub_80EA8A4(script, arguments);
        case 73:
            return sub_80EA88C(script, arguments);
        case 74:
            return sub_80EA854(script, arguments, dword_3000FD0->engineRegisters);
        case 75:
            return sub_80F1AEC(script, arguments);
        case 76:
            return sub_80F1AE4(script, arguments);
        case 80:
            return sub_80ECDA4(object, script, arguments);
        case 81:
            return sub_80ED17C(object, script, arguments);
        case 82:
            return sub_80ED304(script, arguments);
        case 83:
            return sub_80ED4EC(script, arguments);
        case 84:
            return sub_80F1AA4(object, script, arguments);
        case 88:
            return sub_80F1A7C(object, script, arguments);
        case 89:
            return sub_80F1A3C(object, script, arguments);
        case 90:
            object->sub_804173C(arguments[0], arguments[1], arguments[3], arguments[2]);
            break;
        case 91:
            return sub_80F1A1C(object, script, arguments);
        case 92:
            ((FieldManager*)parentProcess)
                ->showItemPopOutAbove(((FieldManager*)parentProcess)->objects[arguments[0]],
                                      arguments[1], arguments[2] != 0, arguments[3], false);
            break;
        case 85:
            object->sub_80477A8(arguments[0], arguments[1]);
            break;
        case 86:
            object->sub_8047784();
            break;
        case 87:
            ((FieldManager*)parentProcess)->sub_8028E14(0, arguments[0], arguments[1]);
            break;
        case 109:
            object->sub_80473DC();
            break;
        case 110:
            object->sub_8047364(arguments[0]);
            break;
        case 111:
            return sub_80F17F4(script, arguments);
        case 112:
            return sub_80ED6A8(script, arguments);
        case 105:
            return sub_80F1998(object, script, arguments);
        case 106:
            return sub_80F1934(object, script, arguments);
        case 107:
            return sub_80F1738(script, arguments);
        case 108:
            return sub_80F16C0(script, arguments);
        case 113:
            return sub_80F17DC(script, arguments);
        case 114:
            return script_cmd_80F17C4(script, arguments);
        case 115:
            return sub_80F155C(object, script, arguments);
        case 116:
            return sub_80F14D4(script, arguments);
        case 117:
            return sub_80ED7D4(object, script, arguments);
        case 118:
            return sub_80ED86C(script, arguments);
        case 119:
            return sub_80ED90C(script, arguments);
        case 120:
            return sub_80F14C4(object, script, arguments);
        case 121:
            return sub_80F1490(object, script, arguments);
        case 122:
            return sub_80F1478(script, arguments);
        case 123:
            return sub_80F143C(script, arguments);
        case 124:
            return sub_80ED9A4(object, script, arguments);
        case 125:
            return sub_80EDAB0(script, arguments);
        case 93:
            return sub_80F13A4(object, script, arguments);
        case 94:
            return sub_80EDBC4(object, script, arguments);
        case 95:
            return sub_80EDD48(object, script, arguments);
        case 96:
            return sub_80F1230(object, script, arguments);
        case 97:
            return sub_80F1170(object, script, arguments);
        case 98:
            return sub_80F112C(object, script, arguments);
        case 99:
            return sub_80F110C(object, script, arguments);
        case 100:
            return sub_80F10E0(script, arguments);
        case 101:
            return sub_80EDEB4(object, script, arguments);
        case 102:
            return sub_80F1088(object, script, arguments);
        case 103:
            return sub_80F1054(object, script, arguments);
        case 104:
            return sub_80F0FA0(object, script, arguments);
        case 126:
            return sub_80EDF90(object, script, arguments);
        case 127:
            return sub_80EE028(object, script, arguments);
        case 128:
            return sub_80F0F60(object, script, arguments);
        case 129:
            return sub_80EE140(object, script, arguments);
        case 130:
            return sub_80EE1A4(object, script, arguments);
        case 131:
            return sub_80EE26C(object, script, arguments);
        case 132:
            return sub_80F0EEC(object, script, arguments);
        case 133:
            return sub_80EE440(object, script, arguments);
        case 134:
            return sub_80EE4CC(object, script, arguments);
        case 135:
            return sub_80F0E80(script, arguments);
        case 136:
            return sub_80F0E18(script, arguments);
        case 137:
            return sub_80F0DA0(script, arguments);
        case 138:
            return sub_80EE594(script, arguments);
        case 139:
            return sub_80F0D38(script, arguments);
        case 140:
            return sub_80F0CC4(script, arguments);
        case 141:
            return sub_80EE624(object, script, arguments);
        case 142:
            return sub_80F0C08(object, script);
        case 143:
            return sub_80F0BF0(script, arguments);
        case 144:
            return sub_80F0BD8(script, arguments);
        case 145:
            return sub_80F0BC0(script, arguments);
        case 146:
            return sub_80F0BA4(script, arguments);
        case 147:
            return sub_80EE73C(script, arguments);
        case 148:
            return sub_80F0B80(script, arguments);
        case 149:
            return sub_80F0B4C(script, arguments);
        case 150:
            return sub_80F0B0C(script, arguments);
        case 151:
            return sub_80F0AE0(script, arguments);
        case 152:
            ((FieldManager*)parentProcess)
                ->setBattleParameters(arguments[0],
                                      arguments[1] == 0x3F ? (u8)dword_3000FD0->engineRegisters[31]
                                                           : arguments[1],
                                      0, arguments[2], arguments[3], arguments[4], arguments[5] & 1,
                                      (arguments[5] >> 1) & 1, (arguments[5] >> 2) & 1, arguments[6]);
            return 0;
        case 153:
            ((FieldManager*)parentProcess)->sub_8029024(arguments[0]);
            return 0;
        case 156:
            ((FieldManager*)parentProcess)->requestViewingSign();
            return 0;
        case 154:
            return sub_80F0938(script, arguments);
        case 157:
            return sub_80F0914(script, arguments);
        case 158:
            return sub_80F08C0(script, arguments);
        case 155:
            ((FieldManager*)parentProcess)->sub_8029030(arguments[0], arguments[1]);
            return 0;
        case 159:
            return sub_80F08A0(script, arguments);
        case 160:
            return sub_80EEC18(script, arguments);
        case 161:
            return sub_80F087C(script, arguments);
        case 163:
            return sub_80F0814(script, arguments);
        case 164:
            return sub_80F0794(script, arguments);
        case 165:
            return sub_80F0780(script, arguments);
        case 78:
        case 166:
            return sub_80EECD0(script, arguments);
        case 167:
            return sub_80F0744(script, arguments);
        case 168:
            return sub_80F0724(script);
        case 169:
            return sub_80EEE08(script, arguments);
        case 170:
            ((FieldManager*)parentProcess)->sub_802C428(arguments[0], arguments[1]);
            break;
        case 162:
            ((FieldManager*)parentProcess)->field_20A_7 = arguments[0];
            break;
        case 171:
            ((FieldManager*)parentProcess)->sub_802FAE4(arguments[0], 0);
            break;
        case 172:
            ((FieldManager*)parentProcess)->sub_803C538(arguments[0]);
            break;
        case 173:
            return sub_80F0704(script);
        case 174:
            return sub_80EEECC(script, arguments);
        case 175:
            return sub_80F06EC(script, arguments);
        case 176:
            BUFFER_REG_BLDALPHA = (arguments[1] << 8) | arguments[0];
            return true;
        case 177: {
            int value = (arguments[1] << 8) | arguments[0];

            if (arguments[1] != 16 && arguments[0] != 16) {
                value |= 0x40;
            }
            BUFFER_REG_BLDCNT = value;
        } break;
        case 178:
            return sub_80EEF54(script, arguments, dword_3000FD0->engineRegisters);
        case 179:
            return sub_80EF0B0(script, arguments, dword_3000FD0->engineRegisters);
        case 180:
            return sub_80F0678(script, arguments, dword_3000FD0->engineRegisters);
        case 181:
            return sub_80F0618(script, arguments, dword_3000FD0->engineRegisters);
        case 182:
            return sub_80F05DC(script, arguments, dword_3000FD0->engineRegisters);
        case 183:
            return sub_80F056C(script, arguments);
        case 184:
            return sub_80EF220(script, arguments);
        case 185:
            return sub_80EF27C(script, arguments);
        case 186:
            return sub_80EF2EC(object, script, arguments);
        case 187:
            return sub_80F0540(object, script, arguments);
        case 188:
            return sub_80F04F8(object, script, arguments);
    }

    return true;
}

static inline void sub_80EC970_prepare(FieldObject* target, FieldObjectEvent* targetScript) {
    if (targetScript->flags & 2) {
        target->sub_8046980();
    }
    if (targetScript->flags & 0x40) {
        target->sub_8046A10();
    }
    if (targetScript->flags & 0x20) {
        target->sub_80473DC();
    }
}

s8 FieldEventScript::sub_80EC970(FieldObject* object, FieldObjectEvent* script, s32* arguments,
                                 u8 index) {
    FieldObject* target = *(((FieldManager*)parentProcess)->objects + arguments[1]);
    FieldObjectEvent* targetScript = &target->script;
    int flags = 1;

    if (object != NULL) {
        index = object->objectIndex + 4;
    }
    if (arguments[0] & flags) {
        script->flags |= 4;
        flags = 9;
    }

    switch (arguments[0]) {
        case 0:
        case 1:
            sub_80EC970_prepare(target, targetScript);
            startScript(targetScript, script->position, (u8*)arguments[2], flags, index);
            script->position = (u8*)arguments[2];
            break;
        case 2:
        case 3:
            sub_80EC970_prepare(target, targetScript);
            startScript(targetScript, (u8*)arguments[2], NULL, flags, index);
            break;
        case 4:
        case 5:
            if (!(targetScript->flags & 1)) {
                sub_80EC970_prepare(target, targetScript);
                startScript(targetScript, script->position, (u8*)arguments[2], flags, index);
            } else {
                replaceNextScript(targetScript, script->position, (u8*)arguments[2], flags, index);
            }
            script->position = (u8*)arguments[2];
            break;
        case 6:
        case 7:
            if (!(targetScript->flags & 1)) {
                sub_80EC970_prepare(target, targetScript);
                startScript(targetScript, (u8*)arguments[2], NULL, flags, index);
            } else {
                replaceNextScript(targetScript, (u8*)arguments[2], NULL, flags, index);
            }
            break;
    }
    return !(script->flags & 4);
}

s8 FieldEventScript::sub_80ECB20(FieldObjectEvent* script, s32* arguments) {
    EventThread* slot;
    int type = *arguments++;

    switch (type) {
        case 0:
            slot = &dword_3000FD0->scripts[0];
            startScript(slot, (u8*)*arguments, NULL, 1, 0xFF);
            break;
        case 1:
            slot = &dword_3000FD0->scripts[3];
            startScript(slot, (u8*)*arguments, NULL, 1, 0xFF);
            break;
        case 2:
            slot = &dword_3000FD0->scripts[1];
            if (!(slot->flags & 1)) {
                startScript(slot, (u8*)*arguments, NULL, 1, 0xFF);
                FieldManager* fieldManager = (FieldManager*)parentProcess;
                if (fieldManager->objects[0]->collidesWithObjects) {
                    dword_3000FD0->field_55A_6 &= ~1;
                    fieldManager->objects[0]->collidesWithObjects = 0;
                }
                if (fieldManager->objects[1]->collidesWithObjects) {
                    dword_3000FD0->field_55A_6 &= ~2;
                    fieldManager->objects[1]->collidesWithObjects = 0;
                }
                if (!dword_3000FD0->field_55A_1) {
                    ((FieldManager*)parentProcess)->sub_8028D6C(0x3FF);
                }
                break;
            }
        case 3: {
            EventThread* slot = &dword_3000FD0->scripts[2];
            if (!(slot->flags & 1) && dword_3000FD0->field_55A_0) {
                startScript(slot, (u8*)*arguments, NULL, 1, 0xFF);
            }
            break;
        }
    }
    return true;
}

s8 FieldEventScript::sub_80ECCB0(FieldObjectEvent* script, s32* arguments) {
    EventThread* slot = script;
    u8 index;

    switch (arguments[0]) {
        case 0:
            index = 0;
            slot = &dword_3000FD0->scripts[0];
            break;
        case 1:
            index = 3;
            slot = &dword_3000FD0->scripts[3];
            break;
        case 2:
            index = 1;
            slot = &dword_3000FD0->scripts[1];
            break;
        case 3:
            index = 2;
            slot = &dword_3000FD0->scripts[2];
            break;
    }
    slot->endPosition = slot->position;
    slot->flags = 1;

    s16 count;
    EventThread* other = dword_3000FD0->scripts;
    for (count = 4; count > 0; other++, count--) {
        if (other->parentIndex == index && other->endPosition != 0) {
            other->endPosition = other->position;
        }
    }

    FieldManager* fieldManager = (FieldManager*)parentProcess;
    count = fieldManager->objectCount;
    FieldObject** objects = fieldManager->objects;
    for (; count > 0; count--, objects++) {
        other = &(*objects)->script;

        if (other->parentIndex == index) {
            other->parentIndex = 0xFF;
            other->flags &= ~8;
        }
    }
    return true;
}

s8 FieldEventScript::sub_80ECDA4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    switch (*arguments++) {
        case 1:
            object->sub_804776C(*arguments);
        case 0:
            object->setSpriteActive(*arguments);
            break;
        case 2:
            object->field_20C_11 = *arguments;
            break;
        case 3:
            switch (*arguments) {
                case 0:
                    object->field_214_13 = 14;
                    break;
                case 1:
                    object->sub_80472D0(NULL, false);
                    break;
                case 2:
                    object->sub_80472D0(NULL, true);
                    break;
            }
            break;
        case 4: {
            u8* header = *(dword_83D6C58 + ((FieldManager*)parentProcess)->field_126);
            u8* record = header - ((header[7] << 8) | header[6]) + object->objectIndex * 0x14;

            if (object->objectIndex <= 1) {
                dword_3000FD0->field_55A_6 |= 1 << object->objectIndex;
                object->blocksBrothers = 0;
                object->collidesWithBrothers = 0;
                object->field_20C_7 = 0;
            } else {
                object->blocksBrothers = *arguments ? (record[0x10] >> 5) & 1 : 0;
                object->collidesWithBrothers = *arguments ? (record[0x10] >> 6) & 1 : 0;
                object->field_20C_7 = *arguments ? (record[0x10] >> 7) & 1 : 0;
            }
            object->collidesWithObjects = *arguments ? record[0x11] & 1 : 0;
            object->blocksObjects = *arguments ? (record[0x11] >> 1) & 1 : 0;
            break;
        }
        case 5:
            if (object->objectIndex <= 1) {
                dword_3000FD0->field_55A_6 |= 1 << object->objectIndex;
            }
            object->collidesWithBrothers = *arguments;
            object->field_20C_7 = *arguments;
            object->collidesWithObjects = *arguments;
            object->blocksObjects = *arguments;
            break;
        case 6:
            object->field_20C_24 = *arguments;
            break;
        case 7:
            object->field_20C_14 = *arguments;
            break;
        case 8:
            object->field_20C_13 = *arguments;
            break;
        case 9:
            object->field_20C_26 = *arguments;
            break;
        case 10:
            object->field_20C_18 = *arguments;
            break;
        case 11:
            object->sub_804776C(*arguments);
            break;
        case 12:
            object->sprite->field_11_2 = *arguments;
            break;
        case 13:
            object->field_210_0 = *arguments;
            break;
        case 14:
            object->field_210_4 = *arguments;
            break;
        case 15:
            object->field_20C_4 = *arguments;
            break;
        case 16:
            object->field_210_3 = *arguments;
            break;
        case 17:
            object->field_211_0 = *arguments;
            break;
        case 18:
            if (*arguments) {
                ((FieldMonster*)object)->field_33D_4 |= 1;
            } else {
                ((FieldMonster*)object)->field_33D_4 &= ~1;
            }
            break;
    }
    return true;
}

s8 FieldEventScript::sub_80ED17C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    s32 value = arguments[2];

    switch (*arguments++) {
        case 0:
            object->sub_80472D0(*(((FieldManager*)parentProcess)->objects + value), *arguments);
            break;
        case 1:
            if (*arguments++) {
                if (arguments[0] & 0x40) {
                    object->sub_804790C(arguments[0] & 0xF);
                } else {
                    object->sub_804790C(arguments[0] << 4);
                }
            } else {
                if (arguments[0] & 0x40) {
                    object->sub_804794C((arguments[0] & 0xF) << 4);
                } else {
                    object->sub_804794C(arguments[0] << 8);
                }
            }
            break;
        case 2:
            if (object->objectIndex <= 1) {
                dword_3000FD0->field_55A_6 |= 1 << object->objectIndex;
            }

            if ((value >> 4) & 1) {
                object->blocksBrothers = *arguments;
            }

            if ((value >> 3) & 1) {
                object->collidesWithBrothers = *arguments;
            }

            if ((value >> 2) & 1) {
                object->field_20C_7 = *arguments;
            }

            if ((value >> 1) & 1) {
                object->collidesWithObjects = *arguments;
            }

            if (value & 1) {
                object->blocksObjects = *arguments;
            }
            break;
        case 3:
            object->field_20C_1 = value;
            break;
        case 4:
            object->field_270 = value;
            break;
    }

    return true;
}

s8 FieldEventScript::sub_80ED304(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + *arguments++);

    switch (*arguments++) {
        case 0:
            object->setSpriteActive(*arguments);
            break;
        case 1:
            object->field_20C_18 = *arguments;
            break;
        case 2:
            object->field_20C_4 = *arguments;
            break;
        case 3: {
            u8* header = *(dword_83D6C58 + ((FieldManager*)parentProcess)->field_126);
            u8* record = header - ((header[7] << 8) | header[6]) + object->objectIndex * 0x14;

            if (object->objectIndex <= 1) {
                dword_3000FD0->field_55A_6 |= 1 << object->objectIndex;
                object->blocksBrothers = 0;
                object->collidesWithBrothers = 0;
                object->field_20C_7 = 0;
            } else {
                object->blocksBrothers = *arguments ? (record[0x10] >> 5) & 1 : 0;
                object->collidesWithBrothers = *arguments ? (record[0x10] >> 6) & 1 : 0;
                object->field_20C_7 = *arguments ? (record[0x10] >> 7) & 1 : 0;
            }
            object->collidesWithObjects = *arguments ? record[0x11] & 1 : 0;
            object->blocksObjects = *arguments ? (record[0x11] >> 1) & 1 : 0;
            break;
        }
        case 4:
            if (*arguments) {
                ((FieldMonster*)object)->field_33D_4 |= 1;
            } else {
                ((FieldMonster*)object)->field_33D_4 &= ~1;
            }
            break;
    }
    return true;
}

s8 FieldEventScript::sub_80ED4EC(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object;

    switch (*arguments++) {
        case 0:
            if (*arguments & 0x40) {
                object = *(((FieldManager*)parentProcess)->objects
                           + ((FieldManager*)parentProcess)->leadingBrother);
            } else {
                object = *(((FieldManager*)parentProcess)->objects + *arguments);
            }
            if (arguments[1] & 0x40) {
                object->sub_804794C((arguments[1] & 0xF) << 4);
            } else {
                object->sub_804794C((s8)arguments[1] << 8);
            }
            break;
        case 1:
            object = *(((FieldManager*)parentProcess)->objects + *arguments++);
            object->sprite->field_11_2 = *arguments;
            break;
        case 2:
            object = *(((FieldManager*)parentProcess)->objects + *arguments++);
            object->field_20C_1 = *arguments;
            break;
        case 3:
            object = *(((FieldManager*)parentProcess)->objects + *arguments++);
            object->field_270 = *arguments;
            break;
        case 4: {
            int value;

            object = *(((FieldManager*)parentProcess)->objects + *arguments++);
            value = (*arguments >> 15) & 1;
            if (object->objectIndex <= 1) {
                dword_3000FD0->field_55A_6 |= 1 << object->objectIndex;
            }
            if ((*arguments >> 4) & 1) {
                object->blocksBrothers = value;
            }
            if ((*arguments >> 3) & 1) {
                object->collidesWithBrothers = value;
            }
            if ((*arguments >> 2) & 1) {
                object->field_20C_7 = value;
            }
            if ((*arguments >> 1) & 1) {
                object->collidesWithObjects = value;
            }
            if (*arguments & 1) {
                object->blocksObjects = value;
            }
            break;
        }
    }
    return true;
}

s8 FieldEventScript::sub_80ED6A8(FieldObjectEvent* script, s32* arguments) {
    if (arguments[0] != 0xFF) {
        ((FieldManager*)parentProcess)->field_FA_5 = arguments[0];
        ((FieldManager*)parentProcess)->sub_8028EE8();
    } else {
        ((FieldManager*)parentProcess)->field_FA_5 = ((FieldManager*)parentProcess)->leadingBrother;
        ((FieldManager*)parentProcess)->field_F8_6 = arguments[1];
    }
    if (((FieldManager*)parentProcess)->field_F8_6) {
        ((FieldManager*)parentProcess)->sub_80284B0(((FieldManager*)parentProcess)->field_FA_5, 0);
    }
    dword_3000FD0->engineRegisters[32] = ((FieldManager*)parentProcess)->field_FA_5;
    return true;
}

s8 FieldEventScript::sub_80ED750(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_8047364(0);
    sprite_set_animation(object->sprite, object->sprite->animation, arguments[1]);
    object->field_214_7 = 0;
    object->field_214_9 = 0;
    object->sprite->animationEndAction = ANIMATION_END_LOOP;
    object->sprite->hFlip ^= arguments[2];
    return true;
}

u8 FieldEventScript::sub_80ED7D4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    object->sub_8047364(1);
    object->sub_8047258(arguments[3]);
    if (arguments[3]) {
        object->field_21C = object->field_218;
        object->field_214_8 = 1;
    }
    object->method18(arguments[0]);
    object->sub_8047154(arguments[1], 0);
    script->flags |= 0x200;
    return sub_80EA60C(script, object->sprite, arguments[3], arguments[2]);
}

u8 FieldEventScript::sub_80ED86C(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_8047364(1);
    object->sub_8047258(0);
    if (arguments[4]) {
        object->field_21C = object->field_218;
        object->field_214_8 = 1;
    }
    object->method18(arguments[1]);
    object->sub_8047154(arguments[2], 0);
    object->script.flags |= 0x200;
    return sub_80EA60C(&object->script, object->sprite, arguments[4], arguments[3]);
}

s8 FieldEventScript::sub_80ED90C(FieldObjectEvent* script, s32* arguments) {
    LoadMenuItem* item = dword_3000FF8 + *arguments++;
    u8* header = *(dword_83D6C58 + ((FieldManager*)parentProcess)->field_126);
    u8 animation;
    u8 flip;

    header -= (header[3] << 8) | header[2];
    item->id = *((u16*)header + *arguments++);
    animation = *arguments++;
    sub_803FDBC((item->id >> 12) - 1, item->id & 0xFFF, animation, &animation, &flip);
    item->field_2 = animation;
    item->field_3 = *arguments++;
    item->field_4 = *arguments++;
    item->field_5_0 = *arguments ^ flip;
    item->field_5_1 = 0;
    return true;
}

s8 FieldEventScript::sub_80ED9A4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    s32 index = arguments[1];

    dword_3000FD0->field_554[index] = arguments[0];
    if (arguments[0]) {
        ((FieldManager*)parentProcess)->sub_8028D6C(arguments[0]);
        if (index == 1) {
            if (object) {
                dword_3000FD0->field_55A_3 = object->objectIndex + 4;
            } else {
                dword_3000FD0->field_55A_3 = dword_3000FD0->field_548;
            }
        }
        dword_3000FD0->field_55A_2 = index == 0;
        dword_3000FD0->field_55A_1 = 1;
    } else {
        ((FieldManager*)parentProcess)->sub_8028D6C(dword_3000FD0->field_554[0]);
        dword_3000FD0->field_55A_1 = dword_3000FD0->field_554[0] != 0;
        dword_3000FD0->field_55A_3 = dword_3000FD0->field_554[0] != 0;
    }
    return true;
}

s8 FieldEventScript::sub_80EDAB0(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + *arguments++);
    FieldObjectEvent* objectScript = &object->script;
    u8 result;

    switch (arguments[0] >> 1) {
        case 0:
            result = (arguments[0] & 1) == object->spriteActive;
            break;
        case 1:
            result = (objectScript->flags & 1) ? arguments[0] & 1 : !(arguments[0] & 1);
            break;
        case 2:
            result = (object->field_24_3 | object->field_24_7) ? arguments[0] & 1 : !(arguments[0] & 1);
            break;
        case 3:
            result = object->field_24_11 ? arguments[0] & 1 : !(arguments[0] & 1);
            break;
        case 4:
            result = (((FieldManager*)parentProcess)->leader->field_33C_0 == object->objectIndex
                      || ((FieldManager*)parentProcess)->follower->field_33C_0 == object->objectIndex)
                         ? arguments[0] & 1
                         : !(arguments[0] & 1);
            break;
        case 5:
            result = (arguments[0] & 1) == object->field_20C_0;
            break;
    }

    if (result) {
        script->position = (u8*)arguments[1];
    }

    return true;
}

s8 FieldEventScript::sub_80EDBC4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    int centerX;
    int centerY;
    int centerZ;
    int moveX;
    int moveY;
    int moveZ;

    if ((arguments[0] >> 4) & 1) {
        arguments[2] <<= 4;
        arguments[3] <<= 4;
    }
    switch (arguments[1]) {
        case 0:
            if (!((arguments[0] >> 1) & 1)) {
                centerX = object->x / 256;
            } else {
                centerX = 0;
            }
            centerY = arguments[2];
            centerZ = arguments[3];
            moveX = 1;
            moveY = 0;
            moveZ = 0;
            break;
        case 1:
            centerX = arguments[2];
            if (!((arguments[0] >> 1) & 1)) {
                centerY = object->y / 256;
            } else {
                centerY = 0;
            }
            centerZ = arguments[3];
            moveX = 0;
            moveY = 1;
            moveZ = 0;
            break;
        case 2:
            centerX = arguments[2];
            centerY = arguments[3];
            if (!((arguments[0] >> 1) & 1)) {
                centerZ = (object->z + object->height) / 256;
            } else {
                centerZ = 0;
            }
            moveX = 0;
            moveY = 0;
            moveZ = 1;
            break;
    }
    if (((arguments[0] >> 2) & 3) == 0) {
        if (arguments[5] & 0x40) {
            arguments[5] = (arguments[5] & 0xF) << 4;
        } else {
            arguments[5] <<= 8;
        }
        if (arguments[5]) {
            object->sub_804794C(arguments[5]);
        }
    }
    if (object->sub_8045F04(((arguments[0] >> 2) & 3) + 3, (arguments[0] >> 1) & 1, centerX, centerY,
                            centerZ, moveX << 8, moveY << 8, moveZ << 8, 0x100, 0x100, 0x100,
                            arguments[4], arguments[5], arguments[0] & 1 ? 1 : -1, -1)) {
        script_enable_flag_2(object, script, NULL);
        return false;
    }
    return true;
}

s8 FieldEventScript::sub_80EDD48(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObject* other = *(((FieldManager*)parentProcess)->objects + arguments[2]);
    int centerX;
    int centerY;
    int centerZ;
    int moveX;
    int moveY;
    int moveZ;

    switch (arguments[1]) {
        case 0:
            centerX = object->x / 256;
            centerY = other->y / 256;
            centerZ = (other->z + other->height) / 256;
            moveX = 1;
            moveY = 0;
            moveZ = 0;
            break;
        case 1:
            centerX = other->x / 256;
            centerY = object->y / 256;
            centerZ = (other->z + other->height) / 256;
            moveX = 0;
            moveY = 1;
            moveZ = 0;
            break;
        case 2:
            centerX = other->x / 256;
            centerY = other->y / 256;
            centerZ = (object->z + object->height) / 256;
            moveX = 0;
            moveY = 0;
            moveZ = 1;
            break;
    }
    if (((arguments[0] >> 1) & 3) == 0) {
        if (arguments[4] & 0x40) {
            arguments[4] = (arguments[4] & 0xF) << 4;
        } else {
            arguments[4] <<= 8;
        }
        if (arguments[4]) {
            object->sub_804794C(arguments[2]);
        }
    }
    if (object->sub_8045F04(((arguments[0] >> 1) & 3) + 3, 0, centerX, centerY, centerZ, moveX << 8,
                            moveY << 8, moveZ << 8, 0x100, 0x100, 0x100, arguments[3], arguments[4],
                            arguments[0] & 1 ? 1 : -1, arguments[2])) {
        script_enable_flag_2(object, script, NULL);
        return false;
    }
    return true;
}

s8 FieldEventScript::sub_80EDEB4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    u8 direction;

    if (script->flags & 2) {
        object->sub_8046980();
        script->flags &= ~2;
    }
    if (script->flags & 0x40) {
        object->sub_8046A10();
        script->flags &= ~0x40;
    }
    switch (*arguments++) {
        case 0:
            direction = *arguments;
            break;
        case 1:
            direction = (object->direction + *arguments) & 7;
            break;
        case 2: {
            FieldObject* other;

            if (*arguments == -1) {
                *arguments = ((FieldManager*)parentProcess)->leadingBrother;
            }
            other = *(((FieldManager*)parentProcess)->objects + *arguments);
            direction = sub_80EA670(object->x, object->y, other->x, other->y);
            break;
        }
        case 3:
            direction = sub_81DD77C(8, genrand_int32());
            break;
    }
    object->sub_80478AC(direction);
    return true;
}

s8 FieldEventScript::sub_80EDF90(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    s16* work = object->script.field_A8.work;
    s16 scale = arguments[0] & 1 ? 16 : 1;
    s16 offset = arguments[0] & 1 ? 8 : 0;
    s16 y = (arguments[0] & 2 ? object->y / 256 : 0) + offset;
    s16 x;

    x = offset + (*arguments++ & 2 ? object->x / 256 : 0);

    work[30] = x + *arguments++ * scale;
    work[28] = y + *arguments++ * scale;
    work[31] = x + *arguments++ * scale;
    work[29] = y + *arguments * scale;
    return TRUE;
}

static inline void sub_80EE07C(FieldObjectEventA8::Points* points, s16 index, s32* arguments) {
    arguments[2] += points->x[index];
    arguments[3] += points->y[index];
    arguments[4] = arguments[4] != 0x8000 ? arguments[4] + points->z[index] : arguments[4];
}

static inline void sub_80EE0FE(FieldObject* object, FieldObjectEventA8::Points* points, s16 index,
                               s32* arguments) {
    points->x[index] = arguments[2];
    points->y[index] = arguments[3];
    points->z[index] = arguments[4] != 0x8000 ? arguments[4] : (object->z + object->height) / 256;
}

s8 FieldEventScript::sub_80EE028(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObjectEventA8::Points* points = &object->script.field_A8.points;
    s32 mode;

    if (arguments[0] & 1) {
        arguments[2] <<= 4;
        arguments[3] <<= 4;
        arguments[4] = arguments[4] != 0x8000 ? arguments[4] << 4 : arguments[4];
    }
    mode = arguments[0] >> 1;
    if (mode == 1) {
        if (arguments[1]) {
            sub_80EE07C(points, arguments[1] - 1, arguments);
        } else {
            arguments[2] += object->x / 256;
            arguments[3] += object->y / 256;
            arguments[4] = arguments[4] != 0x8000 ? arguments[4] + (object->z + object->height) / 256
                                                  : arguments[4];
        }
    }
    sub_80EE0FE(object, points, arguments[1], arguments);
    return TRUE;
}

s8 FieldEventScript::sub_80EE140(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (*arguments++ & 2) {
        object = ((FieldMonster*)object)->field_344;
    }
    object->script.field_A8.work[35] = *arguments++;
    object->script.field_A8.work[36] = *arguments++;
    object->script.field_A8.work[37] = *arguments++;
    object->script.field_A8.work[38] = *arguments++;
    object->script.field_A8.work[39] = *arguments++;
    object->script.field_A8.work[40] = *arguments++;
    object->script.field_A8.work[41] = *arguments++;
    object->script.field_A8.work[42] = *arguments;
    return TRUE;
}

s8 FieldEventScript::sub_80EE1A4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (*arguments++) {
        object = ((FieldMonster*)object)->field_344;
    }
    switch (*arguments++) {
        case 0:
            object->script.field_A8.values_80EE1A4.field_31 = *arguments;
            break;
        case 1:
            object->field_2F4 = *arguments;
            break;
        case 2:
            object->field_2F8 = *arguments;
            break;
        case 3:
            object->script.field_A8.values_80EE1A4.field_36 = *arguments;
            break;
        case 4:
            object->script.field_A8.values_80EE1A4.field_37_0 = *arguments;
            break;
        case 5:
            object->script.field_A8.values_80EE1A4.field_30_0 = *arguments;
            break;
        case 6:
            object->script.field_A8.values_80EE1A4.field_30_2 = *arguments;
            break;
        case 7:
            object->script.field_A8.values_80EE1A4.field_34 = *arguments;
            break;
    }
    return TRUE;
}

s8 FieldEventScript::sub_80EE26C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObjectEventA8::Parameters* parameters;
    FieldObjectEventA8::Values80EE26C* values;

    if (*arguments++) {
        object = ((FieldMonster*)object)->field_344;
    }
    parameters = &object->script.field_A8.parameters;
    values = &object->script.field_A8.values_80EE26C;
    switch (*arguments++) {
        case 0:
            if (*arguments & 0x40) {
                parameters->field_8[0] = *arguments & 0xF;
            } else {
                parameters->field_8[0] = *arguments << 4;
            }
            arguments++;
            if (*arguments & 0x40) {
                parameters->field_8[1] = *arguments & 0xF;
            } else {
                parameters->field_8[1] = *arguments << 4;
            }
            arguments++;
            if (*arguments & 0x40) {
                parameters->field_8[2] = *arguments & 0xF;
            } else {
                parameters->field_8[2] = *arguments << 4;
            }
            arguments++;
            if (*arguments & 0x40) {
                parameters->field_8[3] = *arguments & 0xF;
            } else {
                parameters->field_8[3] = *arguments << 4;
            }
            break;
        case 1:
            if (*arguments & 0x40) {
                parameters->field_0[0] = (*arguments & 0xF) << 4;
            } else {
                parameters->field_0[0] = *arguments << 8;
            }
            arguments++;
            if (*arguments & 0x40) {
                parameters->field_0[1] = (*arguments & 0xF) << 4;
            } else {
                parameters->field_0[1] = *arguments << 8;
            }
            arguments++;
            if (*arguments & 0x40) {
                parameters->field_0[2] = (*arguments & 0xF) << 4;
            } else {
                parameters->field_0[2] = *arguments << 8;
            }
            arguments++;
            if (*arguments & 0x40) {
                parameters->field_0[3] = (*arguments & 0xF) << 4;
            } else {
                parameters->field_0[3] = *arguments << 8;
            }
            break;
        case 2:
            parameters->field_28[0] = *arguments++;
            parameters->field_28[1] = *arguments++;
            parameters->field_28[2] = *arguments++;
            parameters->field_28[3] = *arguments;
            break;
        case 3:
            arguments[0] <<= 4;
            arguments[1] <<= 4;
            arguments[2] <<= 4;
            arguments[3] <<= 4;
        case 4:
            parameters->field_20[0] = *arguments++;
            parameters->field_20[1] = *arguments++;
            parameters->field_20[2] = *arguments++;
            parameters->field_20[3] = *arguments;
            break;
        case 5:
            parameters->field_10[0] = *arguments++;
            parameters->field_10[1] = *arguments++;
            parameters->field_10[2] = *arguments++;
            parameters->field_10[3] = *arguments;
            break;
        case 6:
            parameters->field_18[0] = *arguments++;
            parameters->field_18[1] = *arguments++;
            parameters->field_18[2] = *arguments++;
            parameters->field_18[3] = *arguments;
            break;
        case 7:
            values->field_3E[0] = *arguments++;
            values->field_3E[1] = *arguments++;
            values->field_3E[2] = *arguments++;
            values->field_3E[3] = *arguments;
            break;
        case 8:
            values->field_36[0] = *arguments++;
            values->field_36[1] = *arguments++;
            values->field_36[2] = *arguments++;
            values->field_36[3] = *arguments;
            break;
        case 9:
            parameters->field_8[0] = *arguments++;
            parameters->field_8[1] = *arguments++;
            parameters->field_8[2] = *arguments++;
            parameters->field_8[3] = *arguments;
            break;
        case 10:
            parameters->field_0[0] = *arguments++;
            parameters->field_0[1] = *arguments++;
            parameters->field_0[2] = *arguments++;
            parameters->field_0[3] = *arguments;
            break;
    }
    return TRUE;
}

s8 FieldEventScript::sub_80EE440(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObjectEvent* objectScript = &object->script;

    object->field_2B6_7 = 1;
    switch (arguments[0]) {
        case 0:
            object->field_2B6_6 = 1;
            break;
        case 1:
            object->field_2B6_6 = 0;
            break;
    }
    if (arguments[0] < 0x34) {
        objectScript->behavior = off_83C9FC0[arguments[0]];
        objectScript->flags |= 0x400;
        objectScript->field_17E_1 = 0;
        objectScript->field_17E_0 = 0;
    } else {
        objectScript->flags &= ~0x400;
    }
    return TRUE;
}

s8 FieldEventScript::sub_80EE4CC(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObjectEvent* objectScript = &object->script;
    FieldObject* monster;

    object->field_2B6_7 = 1;
    switch (arguments[0]) {
        case 0:
            object->field_2B6_6 = 1;
            break;
        case 1:
            object->field_2B6_6 = 0;
            break;
    }
    if (arguments[0] < 0x34) {
        objectScript->behavior = off_83C9FC0[arguments[0]];
        objectScript->flags |= 0x400;
        objectScript->field_17E_1 = 0;
        objectScript->field_17E_0 = 0;
    } else {
        objectScript->flags &= ~0x400;
    }
    arguments++;
    objectScript->field_158[0] = *arguments++;
    objectScript->field_158[1] = *arguments;
    monster = ((FieldMonster*)object)->field_344;
    if (monster) {
        monster->script.field_158[0] = objectScript->field_158[0];
        monster->script.field_158[1] = objectScript->field_158[1];
    }
    return TRUE;
}

s8 FieldEventScript::sub_80EE594(FieldObjectEvent* script, s32* arguments) {
    int x;
    int y;

    if (arguments[0] & 1) {
        arguments[2] <<= 4;
        arguments[3] <<= 4;
    }
    if (((arguments[0] >> 1) & 3) == 1) {
        if (arguments[4] & 0x40) {
            arguments[4] = (arguments[4] & 0xF) << 4;
        } else {
            arguments[4] <<= 8;
        }
    }
    ((FieldManager*)parentProcess)->get_fobj_screen_pos(arguments[1], &x, &y);
    ((FieldManager*)parentProcess)
        ->sub_8028AFC((arguments[0] >> 1) & 3, 1, x + arguments[2] - 120, y + arguments[3] - 112,
                      arguments[4]);
    script->flags |= 0x100;
    return FALSE;
}

s8 FieldEventScript::sub_80EE624(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    MapEventInfoEntry* entry = &dword_3000FD0->field_2A0[*arguments];
    int length;

    dword_3000FD0->field_55A_9 |= 1 << *arguments++;
    arguments[1] = -arguments[1];
    arguments[2] = -arguments[2];
    if (arguments[0] & 1) {
        arguments[1] <<= 4;
        arguments[2] <<= 4;
    }
    if (((arguments[0] >> 1) & 3) == 1) {
        length = ((int (*)(int))dword_3001038)(
            (arguments[1] * arguments[1] + arguments[2] * arguments[2]) << 4);
        if (arguments[3] & 0x40) {
            arguments[3] = (arguments[3] & 0xF) << 2;
        } else {
            arguments[3] <<= 6;
        }
        entry->field_14 = (arguments[3] * arguments[1] << 4) / length;
        entry->field_18 = (arguments[3] * arguments[2] << 4) / length;
    } else {
        entry->field_14 = (arguments[1] << 8) / arguments[3];
        entry->field_18 = (arguments[2] << 8) / arguments[3];
    }
    entry->field_0 = entry->field_4 = entry->field_8 = entry->field_C = 0;
    entry->field_1C = object ? object->objectIndex + 4 : dword_3000FD0->field_548;
    entry->field_10 = arguments[1];
    entry->field_12 = arguments[2];
    return TRUE;
}

s8 FieldEventScript::sub_80EE73C(FieldObjectEvent* script, s32* arguments) {
    dword_3000FD0->field_55E_15 = *arguments++;
    dword_3000FD0->field_55E_6 = *arguments++;
    dword_3000FD0->field_55D = *arguments++;
    dword_3000FD0->field_55E_0 = *arguments;
    dword_3000FD0->field_55E_13 = 2;
    return TRUE;
}

s8 FieldEventScript::script_cmd_start_dialogue(FieldObjectEvent* script, s32* arguments) {
    FieldObject* speaker = ((FieldManager*)parentProcess)->objects[arguments[1]];
    int x;
    int y;
    int leaderX;
    int leaderY;
    s16 tailX;
    u8 height;
    u16 flags;
    u16 columns;
    u8 width;
    s16 tailOffset;

    ((FieldManager*)parentProcess)->get_fobj_screen_pos(arguments[1], &x, &y);
    tailX = x;
    height = word_83BA4B4[(u8)arguments[2]];
    flags = (arguments[3] & 0x1F) | ((arguments[3] << 1) & 0x3C0) | ((arguments[3] << 2) & 0x800);
    if ((flags & 3) == 2) {
        if (height <= 3) {
            height = 4;
        } else {
            height = (height + 1) & ~1;
        }
    }

    if ((flags & 0x300) == 0) {
        FieldObject* leader =
            *(((FieldManager*)parentProcess)->objects + ((FieldManager*)parentProcess)->leadingBrother);
        u8 side;

        ((FieldManager*)parentProcess)
            ->get_fobj_screen_pos(((FieldManager*)parentProcess)->leadingBrother, &leaderX, &leaderY);
        if ((speaker->field_283 >> 1) + 80 < y) {
            side = 2;
            if (y - speaker->field_283 + leader->field_283 > leaderY) {
                side = 0x82;
                if (160 - y > (height + 3) * 8) {
                    side = 1;
                }
            }
        } else {
            side = 1;
            if (y < leaderY) {
                side = 0x81;
                if (y - speaker->field_283 > (height + 3) * 8) {
                    side = 2;
                }
            }
        }

        if (side & 0x80) {
            int dx = leaderX - x;

            if (dx >= 0) {
                if (dx < 16) {
                    flags |= 0xC0;
                    tailX -= 24;
                }
            } else if (dx > -16) {
                flags |= 0x40;
                tailX += 24;
            }
        }

        flags |= (side << 8) & 0x300;
    } else if (flags & 0x40) {
        s16 dx = (flags & 0x80) ? -24 : 24;

        tailX += dx;
    }

    if ((flags & 0x300) == 0x200) {
        y -= (height + 2) * 8 + speaker->field_283 + 13;
    } else {
        y -= 2;
    }

    if (y < 0) {
        y = 0;
        if (flags & 0x100) {
            y = 16;
            flags |= 0x40;
        }
    } else if (y + height * 8 + 20 >= 160) {
        y = 144 - height * 8;
        if (flags & 0x200) {
            y -= 16;
            flags |= 0x40;
        }
    }

    columns = (arguments[2] >> 8) & 0xFF;
    if (columns == 0) {
        columns = (dword_3000FCC->sub_80E9310((u8**)arguments[5]) >> 16) & 0xFF;
    }

    if ((flags & 3) == 2) {
        columns = (columns + 2) / 3 * 3;
        if (columns & 1) {
            x += 4;
        }
    }

    width = columns;
    if (width == 0) {
        width = columns = 2;
    }

    if (x < 0) {
        tailX = 32;
        flags = (flags & ~0x80) | 0x40;
    } else if (x >= 240) {
        tailX = 208;
        flags |= 0xC0;
    }

    x -= columns * 4 + 16;
    if (x + 24 > tailX) {
        x = tailX - 24;
    } else if (x + columns * 8 + 8 < tailX) {
        x = tailX - (columns * 8 + 8);
    }

    if (tailX < 24) {
        if (flags & 0x80 && flags & 0x40) {
            tailX += 48;
        } else {
            tailX = 24;
        }

        x = 0;
        flags = (flags & ~0x80) | 0x40;
        if (x < tailX - columns * 2 - 24) {
            x = tailX - columns * 2 - 24;
        }
    } else if (tailX >= 216) {
        if (!(flags & 0x80) && flags & 0x40) {
            tailX -= 48;
        } else {
            tailX = 200;
        }

        x = 208 - columns * 8;
        flags |= 0xC0;
        if (x > tailX - 24) {
            x = tailX - 24;
        }
    }

    if (x < 0) {
        x = (flags & 3) == 2 ? tailX % 8 : 0;
    } else if (x + columns * 8 + 32 > 240) {
        x = 208 - columns * 8 + ((flags & 3) == 2 ? tailX % 8 - 8 : 0);
    }

    tailOffset = tailX - x;
    flags -= 0x100;
    dword_3000FCC->sub_80E5BCC(arguments[0], x, y, width, height, tailOffset, flags, arguments[4],
                               arguments[5]);

    return TRUE;
}

s8 FieldEventScript::script_cmd_show_reaction_bubble(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);
    int x;
    int y;
    u8 index;

    x = y = 0;
    if (arguments[2]) {
        ((FieldManager*)parentProcess)->get_fobj_screen_pos(arguments[0], &x, &y);
        y -= object->field_283;
    }
    if (arguments[5] == 0xFF) {
        arguments[5] = byte_83B950C[arguments[1]];
    }
    index = dword_3000FC8->sub_80E8878(arguments[0], arguments[1], arguments[2], arguments[3],
                                       arguments[4], arguments[5]);
    if (index != 0x3F) {
        struc_3000FC8Entry* entry = &dword_3000FC8->entries[index];

        entry->field_8 = x;
        entry->field_A = y;
        dword_3000FC8->sub_80E8E78(index);
    }
    return TRUE;
}

s8 FieldEventScript::sub_80EEC18(FieldObjectEvent* script, s32* arguments) {
    if (((FieldManager*)parentProcess)->fieldMode >= FIELD_MODE_REGROUP
        && ((FieldManager*)parentProcess)->fieldMode <= FIELD_MODE_PUMP_FORM) {
        script->position = script->commandPosition;
        return FALSE;
    }

    switch (arguments[0]) {
        case 0:
        case 1:
        case 2:
        case 3:
            ((FieldManager*)parentProcess)->sub_802E754(arguments[0] & 1, (arguments[0] >> 1) & 1, 0);
            break;
        case 4:
            ((FieldManager*)parentProcess)->sub_802E4C8(0);
            break;
        case 5:
            ((FieldManager*)parentProcess)->brothersTogether = FALSE;
        case 6:
            ((FieldManager*)parentProcess)->field_208_3 = arguments[0] - 5;
            break;
        case 7:
            ((FieldManager*)parentProcess)->sub_802E4C8(1);
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80EECD0(FieldObjectEvent* script, s32* arguments) {
    switch (*arguments++) {
        case 0:
            if (((FieldManager*)parentProcess)->sub_80316FC() != 0) {
                script->position = (u8*)*arguments;
            }
            break;
        case 1:
            if (((FieldManager*)parentProcess)->sub_80316FC() > 1) {
                script->position = (u8*)*arguments;
            }
            break;
        case 2:
            if (((FieldManager*)parentProcess)->sub_80316FC() == 2) {
                script->position = (u8*)*arguments;
            }
            break;
        case 3:
            if (((FieldManager*)parentProcess)->sub_80316FC() == 4) {
                script->position = (u8*)*arguments;
            }
            break;
        case 4:
            if (((FieldManager*)parentProcess)->sub_80316FC() == 3) {
                script->position = (u8*)*arguments;
            }
            break;
        case 5:
            if (((FieldManager*)parentProcess)->leader->field_368->actionMode
                    == ACTION_MODE_BARREL_LUIGI
                || ((FieldManager*)parentProcess)->follower->field_368->actionMode
                       == ACTION_MODE_BARREL_LUIGI) {
                script->position = (u8*)*arguments;
            }
            break;
        case 6:
            if (((FieldManager*)parentProcess)->field_F8_1) {
                script->position = (u8*)*arguments;
            }
            ((FieldManager*)parentProcess)->field_F8_1 = 0;
            break;
        case 7:
            if (((FieldManager*)parentProcess)->field_2B8_6) {
                script->position = (u8*)*arguments;
            }
            break;
        case 8:
            if (((FieldManager*)parentProcess)->sub_803C440()) {
                script->position = (u8*)*arguments;
            }
            break;
        case 9:
            if (((FieldManager*)parentProcess)->sub_803C4D8()) {
                script->position = (u8*)*arguments;
            }
            break;
        case 10:
            if (((FieldManager*)parentProcess)->field_F8_2) {
                script->position = (u8*)*arguments;
            }
            break;
        case 11:
            if (!((FieldManager*)parentProcess)->field_F8_2) {
                script->position = (u8*)*arguments;
            }
            break;
    }
    return TRUE;
}

s8 FieldEventScript::sub_80EEE08(FieldObjectEvent* script, s32* arguments) {
    if (arguments[0] != 0x3FF) {
        RoomHeader* room = &stru_83A78D4[*arguments++];
        u8* header = *(dword_83D6C58 + room->objectsIndex);
        u8* record = header - ((header[7] << 8) | header[6]) + *arguments++ * 0x14;

        if (((record[0x12] >> 3) & 7) == 3) {
            CommonEvent::setFlag(
                NULL, NULL,
                ((u32)(record[0xF] << 24 | record[0xE] << 16 | record[0xD] << 8 | record[0xC]) >> 10)
                    + 0x960,
                *arguments);
        }
    } else {
        u32* flags = &CommonEvent::instance->savedFlags[0x960 / 32];

        *flags = arguments[0] = arguments[2] ? -1 : 0;
        flags++;
        dword_3001034(arguments[0], flags, 0xFC);
        flags += 62;
        *flags = arguments[0];
    }

    return TRUE;
}

static inline void sub_80EEEF6(FieldPlayerCharacter* player, int value) {
    player->field_350_15 = value;
}

s8 FieldEventScript::sub_80EEECC(FieldObjectEvent* script, s32* arguments) {
    FieldPlayerCharacter* player =
        (FieldPlayerCharacter*)((FieldManager*)parentProcess)->objects[*arguments++];

    switch (*arguments++) {
        case 0:
            sub_80EEEF6(player, *arguments);
            break;
        case 1:
            ((FieldManager*)parentProcess)->field_209_6 = *arguments;
            break;
        case 2:
            ((FieldManager*)parentProcess)->field_20B_5 = *arguments;
            break;
        case 3:
            ((FieldManager*)parentProcess)->field_26A_6 = *arguments;
            break;
    }
    return TRUE;
}

s8 FieldEventScript::sub_80EEF54(FieldObjectEvent* script, s32* arguments, u32* engineRegisters) {
    switch (arguments[1]) {
        case 0:
            CommonEvent::setVariable(dword_3000FD0->engineRegisters, script->registers,
                                     CommonEvent::instance->fieldEngineFlags, 0, arguments[0],
                                     ((FieldManager*)parentProcess)->roomId);
            break;
        case 1:
            CommonEvent::setVariable(dword_3000FD0->engineRegisters, script->registers,
                                     CommonEvent::instance->fieldEngineFlags, 0, arguments[0],
                                     ((FieldManager*)parentProcess)->field_27E);
            break;
        case 2:
            CommonEvent::setVariable(dword_3000FD0->engineRegisters, script->registers,
                                     CommonEvent::instance->fieldEngineFlags, 0, arguments[0],
                                     ((FieldManager*)parentProcess)->field_280);
            break;
        case 3:
            CommonEvent::setVariable(dword_3000FD0->engineRegisters, script->registers,
                                     CommonEvent::instance->fieldEngineFlags, 0, arguments[0],
                                     ((FieldManager*)parentProcess)->shotBulletIndex);
            break;
        case 4:
            CommonEvent::setVariable(dword_3000FD0->engineRegisters, script->registers,
                                     CommonEvent::instance->fieldEngineFlags, 0, arguments[0],
                                     ((FieldManager*)parentProcess)->field_26E);
            break;
    }
    return TRUE;
}

s8 FieldEventScript::sub_80EF0B0(FieldObjectEvent* script, s32* arguments, u32* engineRegisters) {
    FieldObject* object = ((FieldManager*)parentProcess)->objects[arguments[2]];
    int value;
    int other;

    switch (arguments[1]) {
        case 0:
            value = object->x / 256;
            break;
        case 1:
            value = object->y / 256;
            break;
        case 2:
            value = (object->z + object->height) / 256;
            break;
        case 3:
            value = object->direction;
            break;
        case 4: {
            FieldPlayerCharacter* leader = ((FieldManager*)parentProcess)->leader;
            FieldPlayerCharacter* follower = ((FieldManager*)parentProcess)->follower;

            if (leader->field_33C_0 == arguments[2]) {
                value = leader->objectIndex;
            } else if (follower->field_33C_0 == arguments[2]) {
                value = follower->objectIndex;
            } else {
                value = 0xFF;
            }
        } break;
        case 5:
            value = (u8)object->field_0;
            break;
        case 6:
            value = (s16)object->field_23E >> 8;
            if (value == 0) {
                value = (((s16)object->field_23E >> 4) & 0xC) | 0x40;
            }
            break;
        case 7:
            ((FieldManager*)parentProcess)->get_fobj_screen_pos(arguments[2], &value, &other);
            break;
        case 8:
            ((FieldManager*)parentProcess)->get_fobj_screen_pos(arguments[2], &other, &value);
            break;
        case 9:
            value = object->sprite->frame;
            break;
        case 10:
            value = ((FieldManager*)parentProcess)->sub_803C66C(arguments[2]);
            break;
        case 11:
            value = ((FieldManager*)parentProcess)->sub_8025C04(arguments[2]);
            break;
    }
    CommonEvent::setVariable(engineRegisters, script->registers,
                             CommonEvent::instance->fieldEngineFlags, 0, arguments[0], value);
    return TRUE;
}

s8 FieldEventScript::sub_80EF220(FieldObjectEvent* script, s32* arguments) {
    MapEventInfoEntry320* entry = &dword_3000FD0->field_320[*arguments++];
    s32 flags = *arguments++;
    MapEventInfoEntry320Part* part = &entry->parts[flags & 1];

    if (flags & 2) {
        arguments[0] <<= 4;
        arguments[1] <<= 4;
        arguments[2] <<= 4;
        arguments[3] <<= 4;
    }
    part->field_0 = *arguments++;
    part->field_6 = *arguments++;
    part->field_2 = *arguments++;
    part->field_4 = *arguments;
    return TRUE;
}

s8 FieldEventScript::sub_80EF27C(FieldObjectEvent* script, s32* arguments) {
    MapEventInfoEntry320* entry = &dword_3000FD0->field_320[*arguments++];
    s32 flags = *arguments++;
    MapEventInfoEntry320Part* part = &entry->parts[flags & 1];

    if (flags & 2) {
        arguments[0] <<= 4;
        arguments[1] <<= 4;
        arguments[2] <<= 4;
        arguments[3] <<= 4;
        arguments[4] <<= 4;
        arguments[5] <<= 4;
    }
    part->field_0 = *arguments++;
    part->field_6 = *arguments++;
    part->field_8 = *arguments++;
    part->field_2 = *arguments++;
    part->field_4 = *arguments++;
    part->field_A = *arguments;
    return TRUE;
}

s8 FieldEventScript::sub_80EF2EC(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    MapEventInfoEntry320* entry;

    dword_3000FD0->field_54A |= 1 << *arguments;
    entry = &dword_3000FD0->field_320[*arguments++];
    entry->field_9 = *arguments++;
    entry->field_A = *arguments++;
    entry->field_B_0 = *arguments++;
    entry->field_8 = *arguments++;
    entry->field_4 = *arguments;
    if (object != NULL) {
        entry->object = object;
    }
    return TRUE;
}

void BEVS::update() {
    EventThread* script;
    u8* field_548 = &dword_3000FD0->field_548;

    sub_80F03C8();
    *field_548 = 3;
    script = &dword_3000FD0->scripts[3];
    if (script->flags & 0x100) {
        ((FieldManager*)parentProcess)->sub_8028C40();
    } else if (!(script->flags & 0x14)) {
        sub_80F1E44(NULL, (FieldObjectEvent*)script);
    }
}

EVTS::EVTS(u8 priority, char* label) : FieldEventScript(priority, label) {
    dword_3000FD0 = (MapEventInfo*)heap_alloc(1, sizeof(MapEventInfo), "MEVI");
    dword_3001034(0, dword_3000FD0, sizeof(MapEventInfo));
    CommonEvent::instance->hasResultVariable = off_83B9704[0];
    CommonEvent::instance->argumentCount = off_83B98C4[0];
    CommonEvent::instance->argumentSizes = off_83B9D00[0];
    CommonEvent::instance->argumentSigns = off_83BA13C[0];
    CommonEvent::instance->argumentPropertyIndex = off_83BA4A8[0];
    dword_3000FCC = NULL;
    dword_3000FC8 = NULL;
    dword_3000D44->field_26 = dword_3000D44->field_27 = 0;
}

void EVTS::update() {
    EventThread* script;
    u8* field_548 = &dword_3000FD0->field_548;

    sub_80EFC08();
    for (*field_548 = 0, script = dword_3000FD0->scripts; *field_548 < 3; (*field_548)++, script++) {
        if (script->flags & 0x100) {
            ((FieldManager*)parentProcess)->sub_8028C40();
        } else if (!(script->flags & 0x14)) {
            sub_80F1E44(NULL, (FieldObjectEvent*)script);
        }
    }
    sub_80EB248();
    sub_80EFE7C();
    sub_80F0000();
    if (dword_3000FCC->field_4->field_1B2) {
        dword_3000FCC->field_4->field_1B2 = dword_3000FCC->sub_80E635C();
        dword_3000FCC->sub_80E7438();
    }
}

void EVTS::sub_80EF618(u16 y, u8* text, u16 width) {
    s32 top = y;
    u16 height = word_83BA4B4[0];
    s32 x;
    u16* palette;

    if (width == 0) {
        width = (((dword_3000FCC->sub_80E92AC(text, 0) >> 16) & 0xFF) + 7) >> 3;
    }
    x = 0x70 - (width + 2) * 4;
    if (x < 0) {
        x = 10;
    } else if (x > 0xE8 - width * 8) {
        x = 0xE8 - width * 8;
    }
    if (top < 0) {
        top = 10;
    } else if (top > 0x94 - height * 8) {
        top = 0x94 - height * 8;
    }
    palette = word_83B8F24;
    if (gGameState.isGameBoyPlayer) {
        palette += 16;
    }
    CpuFastSet(palette, (void*)0x02000260, 8);
    gGameState.field_2 |= 0x8000;
    dword_3000FCC->sub_80E5FB0(4, x, top, width, height, 0, 0x803, 0, text - 2);
}

void EVTS::sub_80EF70C() {
    s16 i;
    struc_3000FC8Entry* entry;

    for (i = 0, entry = dword_3000FC8->entries; i < 4; i++, entry++) {
        if (dword_3000FC8->sub_80E8EA0(i)) {
            if (entry->field_E) {
                FieldObject* object = ((FieldManager*)parentProcess)->objects[entry->field_C];
                int x;
                int y;

                ((FieldManager*)parentProcess)->get_fobj_screen_pos(entry->field_C, &x, &y);
                y -= object->field_283;
                entry->field_8 = x;
                entry->field_A = y;
            }
            dword_3000FC8->sub_80E8E78(i);
        }
    }
}

void EVTS::sub_80EF79C(u8* script) {
    s16 i;
    FieldObject** objects;

    dword_3000FD0->field_55A_1 = 0;
    dword_3000FD0->field_55A_3 = 0;
    dword_3000FD0->field_554[0] = dword_3000FD0->field_554[1] = dword_3000FD0->field_558 = 0;
    dword_3000FD0->field_549 = 0x10;
    ((FieldManager*)parentProcess)->sub_8028D6C(0);
    for (i = ((FieldManager*)parentProcess)->objectCount,
        objects = ((FieldManager*)parentProcess)->objects;
         i > 0; i--, objects++) {
        startScript(&(*objects)->script, (u8*)(*objects)->startScript, NULL, 1, 0xFF);
    }
    update();
    startScript(&dword_3000FD0->scripts[0], script, NULL, 1, 0xFF);
}

void EVTS::sub_80EF874(u8 objectIndex, u32 script, u8 direction, u8 arg4, u8 arg5, u16 arg6) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + objectIndex);
    s32 arguments[2];
    int slot;
    MapEventInfo* info;

    arguments[0] = 2;
    arguments[1] = script;
    info = dword_3000FD0;
    slot = 0;
    if (info->scripts[1].flags & 1) {
        if (info->scripts[2].flags & 1) {
            return;
        }
        if (!info->field_55A_0) {
            return;
        }
        slot = 1;
    }
    dword_3000FD0->field_550 |= 1 << slot;
    dword_3000FD0->field_544[slot] = objectIndex;
    dword_3000FD0->field_546[slot] = object->angle;
    object->script.flags |= 0x80;
    object->velocityX = object->velocityY = 0;
    if (arg4) {
        CommonEvent::setVariable(dword_3000FD0->engineRegisters, NULL,
                                 CommonEvent::instance->fieldEngineFlags, 0, 0x31, arg4 + 7);
    } else {
        if (object->field_20C_4 & arg5) {
            object->sub_80478AC(direction);
        }
        CommonEvent::setVariable(dword_3000FD0->engineRegisters, NULL,
                                 CommonEvent::instance->fieldEngineFlags, 0, 0x31, direction);
    }
    CommonEvent::setVariable(dword_3000FD0->engineRegisters, NULL,
                             CommonEvent::instance->fieldEngineFlags, 0, 0x2F, objectIndex);
    sub_80ECB20((FieldObjectEvent*)&dword_3000FD0->scripts[1], arguments);
    dword_3000FD0->field_54C = arg6;
}

void EVTS::sub_80EFA14(u16 screenBase, u16 charBase) {
    MapEventInfo* info = dword_3000FD0;
    int zero;

    BUFFER_REG_BG0HOFS = zero = 0;
    BUFFER_REG_BG0VOFS = zero;
    BUFFER_REG_BG0CNT = ((screenBase >> 11) << 8) | ((charBase >> 14) << 2);
    dword_3000FCC = new (0, "AFMW", 0) struc_3000FCC((void*)(0x06000020 + charBase), 0x4AE0, 6);
    dword_3001034(0x01800180, (void*)(0x06000000 + screenBase), 0x800);
    dword_3001034(0, (void*)(0x06000000 + charBase), 0x20);
    dword_3000FD0->field_4AC = (u16*)heap_alloc(1, 0x800, "AMSW");
    dword_3001034(0x01800180, dword_3000FD0->field_4AC, 0x800);
    dword_3000FCC->sub_80E5AA0(0, 0xF, dword_3000FD0->field_4AC, 2, 0x180, &info->engineRegisters[36],
                               &info->engineRegisters[34], &info->engineRegisters[30]);
}

void EVTS::sub_80EFB18() {
    s16 i;
    EventThread* script;

    for (script = dword_3000FD0->scripts, i = 0; i < 4; script++, i++) {
        if (i != 3) {
            dword_3001034(0, script, sizeof(EventThread));
        }
    }
    CpuFill16(0, dword_3000FD0->field_544, sizeof(dword_3000FD0->field_544));
    dword_3001034(0, CommonEvent::instance->fieldEngineFlags,
                  sizeof(CommonEvent::instance->fieldEngineFlags));
    CpuFill16(0, CommonEvent::instance->temporaryByteVariables,
              sizeof(CommonEvent::instance->temporaryByteVariables));
    dword_3000FD0->field_55A_0 = 0;
    dword_3000FD0->field_55A_6 = 0;
    dword_3000FD0->field_550 = 0;
    dword_3000FD0->field_54A = 0;
    dword_3000FD0->field_549 = 0;
    dword_3000FD0->field_55A_13 = 0;
    dword_3000FD0->field_55E_13 = 0;
}

void EVTS::sub_80EFC08() {
    s16 i;
    EventThread* thread;
    FieldObject** objects;
    MapEventInfoEntry320* entry;
    u16 mask;

    for (i = 3, thread = dword_3000FD0->scripts; i > 0; i--, thread++) {
        if (thread->flags & 0x100) {
            sub_80F1E1C(NULL, thread);
        }
        if (thread->flags & 0x10) {
            sub_80EA778(thread);
        }
    }
    for (i = ((FieldManager*)parentProcess)->objectCount,
        objects = ((FieldManager*)parentProcess)->objects;
         i > 0; i--, objects++) {
        FieldObject* object = *objects;
        FieldObjectEvent* script = &object->script;

        if (object->script.flags & 0x84) {
            continue;
        }
        if (object->script.flags & 2) {
            sub_80F1DF8(object, &object->script);
        }
        if (script->flags & 0x40) {
            sub_80F1DD4(*objects, script);
        }
        if (script->flags & 0x20) {
            sub_80EB490(*objects, script);
        }
        if (script->flags & 0x100) {
            sub_80F1E1C(*objects, script);
        }
        if (script->flags & 0x10) {
            sub_80EA778(script);
        }
    }
    if (dword_3000FD0->field_549 != 0) {
        dword_3000FD0->field_549--;
        return;
    }
    for (entry = dword_3000FD0->field_320, mask = dword_3000FD0->field_54A, i = 0; mask != 0;
         mask >>= 1, entry++, i++) {
        if (mask & 1) {
            MapEventInfoEntry320& current = *entry;
            FieldObject* object = current.object;

            if (object != NULL && object->type == FIELD_OBJECT_TYPE_FMON
                && !(((FieldMonster*)object)->field_33C_0
                     && ((FieldMonster*)object)->field_33C_1 == 0)) {
                continue;
            }
            if (current.field_8 != 0) {
                current.field_8--;
                continue;
            }
            if (off_83BA4BC[current.field_9]((FieldManager*)parentProcess, entry)
                != current.field_B_0) {
                continue;
            }
            if (object != NULL && (object->script.field_17E_1 || !object->field_20C_0)) {
                continue;
            }
            sub_80EB524(object, current.field_A, current.field_4);
            dword_3000FD0->field_54A &= ~(1 << i);
            object->script.flags &= ~0xC00;
        }
    }
}

void EVTS::sub_80EFE7C() {
    s16* offset;
    s16 value;
    s16 limit;

    if (dword_3000FD0->field_55E_0 || dword_3000FD0->field_55E_13) {
        if (dword_3000FD0->field_55E_15) {
            offset = &((FieldManager*)parentProcess)->field_130;
        } else {
            offset = &((FieldManager*)parentProcess)->field_12E;
        }

        *offset += dword_3000FD0->field_55D;

        if (*offset >= 0) {
            value = *offset;
            limit = dword_3000FD0->field_55E_6;
        } else {
            value = -*offset;
            limit = -dword_3000FD0->field_55E_6;
        }

        if (value >= dword_3000FD0->field_55E_6) {
            if (dword_3000FD0->field_55E_0 && --dword_3000FD0->field_55E_0 == 0) {
                dword_3000FD0->field_55E_13 = 1;
            }
            *offset = limit;
            dword_3000FD0->field_55D *= -1;
        }

        if (dword_3000FD0->field_55E_13 == 1) {
            limit = dword_3000FD0->field_55D;
            value = *offset;

            if (value < 0) {
                value = -value;
                if (limit < 0) {
                    limit = -limit;
                }
            } else if (limit < 0) {
                limit = -limit;
            }

            if (value - limit <= 0) {
                ((FieldManager*)parentProcess)->field_130 = 0;
                ((FieldManager*)parentProcess)->field_12E = 0;
                dword_3000FD0->field_55E_13 = 0;
            }
        }
    }
}

void EVTS::sub_80F0000() {
    MapEventInfoEntry* entry;
    int i;

    for (entry = dword_3000FD0->field_2A0, i = 0; i < 4; entry++, i++) {
        if (dword_3000FD0->field_55A_9 >> i & 1) {
            s16 finished = 0;

            if (entry->field_14 >= 0) {
                if (entry->field_0 - entry->field_8 >= 0x100) {
                    entry->field_8 = entry->field_0 & ~0xFF;
                }

                entry->field_0 += entry->field_14;

                if (entry->field_10 << 8 <= entry->field_0) {
                    entry->field_0 = entry->field_10 << 8;
                    finished = 1;
                }
            } else {
                if (entry->field_8 - entry->field_0 >= 0x100) {
                    entry->field_8 = entry->field_0 & ~0xFF;
                }

                entry->field_0 += entry->field_14;

                if (entry->field_10 << 8 >= entry->field_0) {
                    entry->field_0 = entry->field_10 << 8;
                    finished = 1;
                }
            }

            if (entry->field_18 >= 0) {
                if (entry->field_4 - entry->field_C >= 0x100) {
                    entry->field_C = entry->field_4 & ~0xFF;
                }

                entry->field_4 += entry->field_18;

                if (entry->field_12 << 8 <= entry->field_4) {
                    entry->field_4 = entry->field_12 << 8;
                    finished |= 2;
                }
            } else {
                if (entry->field_C - entry->field_4 >= 0x100) {
                    entry->field_C = entry->field_4 & ~0xFF;
                }

                entry->field_4 += entry->field_18;

                if (entry->field_12 << 8 >= entry->field_4) {
                    entry->field_4 = entry->field_12 << 8;
                    finished |= 2;
                }
            }

            switch (i) {
                case 1:
                case 2:
                    ((FieldManager*)parentProcess)
                        ->field_304->sub_8057F60(i - 1, (entry->field_0 - entry->field_8) / 256,
                                                 (entry->field_4 - entry->field_C) / 256);
                    break;
            }

            if (finished == 3) {
                dword_3000FD0->field_55A_9 &= ~(1 << i);
            }
        }
    }
}

void EVTS::sub_80F0184() {
    heap_free(dword_3000FD0->field_4AC);
    dword_3000FD0->field_4AC = NULL;

    if (dword_3000FCC != NULL) {
        delete dword_3000FCC;
        dword_3000FCC = NULL;
    }

    if (dword_3000FC8 != NULL) {
        delete dword_3000FC8;
        dword_3000FC8 = NULL;
    }
}

void EVTS::sub_80F01D4(u16 arg0, u8 arg1) {
    dword_3000D44->field_20 = arg0;
    dword_3000D44->field_28_2 = arg1;
    dword_3000FC8 = new (0, "AFBW", 0) struc_3000FC8;
}

void EVTS::sub_80F0218(u8 objectIndex, u8* position) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + objectIndex);
    FieldObjectEvent* script = &object->script;

    if (script->flags & 2) {
        object->sub_8046980();
    }

    if (script->flags & 0x40) {
        object->sub_8046A10();
    }

    if (script->flags & 0x20) {
        object->sub_80473DC();
    }

    startScript(script, position, NULL, 1, 0xFF);
}

void EVTS::sub_80F028C(u32 script, u8 objectIndex, u16 arg2) {
    s32 arguments[2];

    if (dword_3000FD0->scripts[1].flags & 1) {
        if (dword_3000FD0->scripts[2].flags & 1 || !dword_3000FD0->field_55A_0) {
            return;
        }
    }

    arguments[0] = 2;
    arguments[1] = script;
    CommonEvent::setVariable(dword_3000FD0->engineRegisters, NULL,
                             CommonEvent::instance->fieldEngineFlags, 0, 0x2F, objectIndex);
    sub_80ECB20((FieldObjectEvent*)&dword_3000FD0->scripts[1], arguments);
    dword_3000FD0->field_54C = arg2;
}

void EVTS::sub_80F032C() {
    dword_3000FCC->sub_80E6FB8(4);
    dword_3000FCC->sub_80E7118(0x10);
}

EVTS::~EVTS() {
    sub_80E8DC0();
    heap_free(dword_3000FD0);
}

void BEVS::sub_80F03C8() {
    EventThread* script = &dword_3000FD0->scripts[3];

    if (script->flags & 0x100) {
        sub_80F1E1C(NULL, script);
    }

    if (script->flags & 0x10) {
        sub_80EA778(script);
    }
}

BEVS::~BEVS() {
}

BEVS::BEVS(u8 priority, char* label) : FieldEventScript(priority, label) {
    dword_3000FD4 = this;
}

void FieldEventScript::script_enable_flag_2(FieldObject* object, FieldObjectEvent* script,
                                            s32* arguments) {
    script->flags |= 2;
}

s8 FieldEventScript::sub_80F04F8(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    MapEventInfoEntry320* entry = &dword_3000FD0->field_320[8];

    if (object != NULL) {
        entry->object = object;
    }

    if (off_83BA4BC[arguments[0]]((FieldManager*)parentProcess, entry) == arguments[1]) {
        script->position = (u8*)arguments[2];
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0540(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (*arguments++ == 0) {
        dword_3000FD0->field_54A &= ~(1 << *arguments);
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F056C(FieldObjectEvent* script, s32* arguments) {
    MapEventInfoEntry320* entry = &dword_3000FD0->field_320[*arguments++];
    s32 flags = *arguments++;
    MapEventInfoEntry320Part* part = &entry->parts[flags & 1];

    if (flags & 2) {
        if (*arguments >= ((FieldManager*)parentProcess)->objectCount) {
            entry->field_B_1 = *arguments & 1;
            part->field_C = 0xFF;
        } else {
            part->field_C = *arguments;
        }
    } else {
        entry->object = *(((FieldManager*)parentProcess)->objects + *arguments);
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F05DC(FieldObjectEvent* script, s32* arguments, u32* engineRegisters) {
    CommonEvent::setVariable(engineRegisters, script->registers,
                             CommonEvent::instance->fieldEngineFlags, 0, arguments[0],
                             ((FieldManager*)parentProcess)->field_11E);

    return TRUE;
}

s8 FieldEventScript::sub_80F0618(FieldObjectEvent* script, s32* arguments, u32* engineRegisters) {
    if (arguments[1]) {
        arguments[2] >>= 4;
        arguments[3] >>= 4;
    }

    CommonEvent::setVariable(engineRegisters, script->registers,
                             CommonEvent::instance->fieldEngineFlags, 0, arguments[0],
                             (u32)((FieldManager*)parentProcess)
                                 ->field_304->get_coldef_ptr_by_xz(arguments[2], arguments[3]));

    return TRUE;
}

s8 FieldEventScript::sub_80F0678(FieldObjectEvent* script, s32* arguments, u32* engineRegisters) {
    FieldObject* first = ((FieldManager*)parentProcess)->objects[arguments[2]];
    FieldObject* second = ((FieldManager*)parentProcess)->objects[arguments[3]];
    u8 value;

    if (arguments[1] == 0) {
        value = sub_80EA670(first->x, first->y, second->x, second->y);
    }

    CommonEvent::setVariable(engineRegisters, script->registers,
                             CommonEvent::instance->fieldEngineFlags, 0, arguments[0], value);

    return TRUE;
}

s8 FieldEventScript::sub_80F06EC(FieldObjectEvent* script, s32* arguments) {
    if (arguments[0] == 0) {
        ((FieldManager*)parentProcess)->sub_8029380();
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0704(FieldObjectEvent* script) {
    if (((FieldManager*)parentProcess)->sub_803C508()) {
        script->position = script->commandPosition;
        return FALSE;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0724(FieldObjectEvent* script) {
    if (((FieldManager*)parentProcess)->isBattleTransitionActive()) {
        script->position = script->commandPosition;
        return FALSE;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0744(FieldObjectEvent* script, s32* arguments) {
    switch (*arguments++) {
        case 0:
            ((FieldManager*)parentProcess)->startBattleTransition(*arguments, false);
            break;
        case 1:
            ((FieldManager*)parentProcess)->sub_80297D8(0);
            break;
        case 2:
            ((FieldManager*)parentProcess)->sub_8029788();
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0780(FieldObjectEvent* script, s32* arguments) {
    if (arguments[0] != 5) {
        ((FieldManager*)parentProcess)->sub_803C898(arguments[0]);
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0794(FieldObjectEvent* script, s32* arguments) {
    switch (arguments[0]) {
        case 5:
            ((FieldManager*)parentProcess)->sub_803AC8C();
            break;
        case 6:
            ((FieldManager*)parentProcess)->sub_803AAE4();
            break;
        case 7:
            ((FieldManager*)parentProcess)->sub_803AE38();
            break;
        case 8:
            ((FieldManager*)parentProcess)->sub_803ADA8(true);
            break;
        case 9:
            ((FieldManager*)parentProcess)->sub_802F834();
            break;
        case 10:
            ((FieldManager*)parentProcess)->sub_803C638();
            break;
        case 11:
            ((FieldManager*)parentProcess)->sub_803C424();
            break;
        default:
            ((FieldManager*)parentProcess)->changeBrotherForm(arguments[0], FALSE);
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0814(FieldObjectEvent* script, s32* arguments) {
    switch ((arguments[0] >> 1) & 0xF) {
        case 0:
            switch (arguments[0] & 1) {
                case 0:
                    ((FieldManager*)parentProcess)->sub_80326F4();
                    break;
                case 1:
                    if (((FieldManager*)parentProcess)->sub_803C4A0()) {
                        script->position = script->commandPosition;
                        return FALSE;
                    }
                    break;
            }
            break;
        case 1:
            switch (arguments[0] & 1) {
                case 0:
                    ((FieldManager*)parentProcess)->sub_80328B4();
                    break;
                case 1:
                    if (((FieldManager*)parentProcess)->sub_803C468()) {
                        script->position = script->commandPosition;
                        return FALSE;
                    }
                    break;
            }
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F087C(FieldObjectEvent* script, s32* arguments) {
    if (!((FieldManager*)parentProcess)->brothersTogether) {
        script->position = script->commandPosition;
        return FALSE;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F08A0(FieldObjectEvent* script, s32* arguments) {
    ((FieldManager*)parentProcess)->field_208_0 = arguments[0];
    return TRUE;
}

s8 FieldEventScript::sub_80F08C0(FieldObjectEvent* script, s32* arguments) {
    u8 count = sub_8116B48(NULL, 3, 0);

    if (count == 0) {
        count = sub_811795C(0, NULL, 1);
    }

    if (count == 0) {
        count = sub_811795C(1, NULL, 1);
    }

    if ((count == 0) == *arguments++) {
        script->position = (u8*)*arguments;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0914(FieldObjectEvent* script, s32* arguments) {
    switch (arguments[0]) {
        case 0:
            ((FieldManager*)parentProcess)->sub_8028F40();
            break;
        case 1:
            ((FieldManager*)parentProcess)->sub_8028F2C();
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0938(FieldObjectEvent* script, s32* arguments) {
    if (arguments[0] != -32) {
        ((FieldManager*)parentProcess)->sub_80290CC(arguments[0]);
    } else {
        ((FieldManager*)parentProcess)->sub_8029070();
    }

    return FALSE;
}

s8 FieldEventScript::sub_80F095C(FieldObjectEvent* script, s32* arguments) {
    switch (arguments[0]) {
        case 0:
        case 1:
            ((FieldManager*)parentProcess)->sub_8029170(arguments[0]);
            break;
        case 2:
            ((FieldManager*)parentProcess)->sub_80291C8();
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0984(FieldObjectEvent* script) {
    if (((FieldManager*)parentProcess)->sub_8027378() == 1) {
        script->position = script->commandPosition;
        return FALSE;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F09A8(FieldObjectEvent* script, s32* arguments) {
    ((FieldManager*)parentProcess)
        ->sub_8027030(arguments[0] ? 2 : 1, arguments[1], RGB(arguments[2], arguments[3], arguments[4]),
                      arguments[5], arguments[6]);
    return TRUE;
}

s8 FieldEventScript::sub_80F09E8(FieldObjectEvent* script, s32* arguments) {
    u16 color = arguments[0] & 2 ? RGB_WHITE : RGB_BLACK;

    ((FieldManager*)parentProcess)
        ->sub_8027030(arguments[0] & 1 ? 2 : 1, arguments[1], color, arguments[2], arguments[3]);
    return TRUE;
}

s8 FieldEventScript::sub_80F0A30(FieldObjectEvent* script, s32* arguments) {
    u16 mode = 0;
    u16 color;
    int x;
    int y;

    switch (*arguments++) {
        case 0:
            mode = 1;
            color = 0;
            break;
        case 1:
            mode = 2;
            color = 0;
            break;
        case 2:
            mode = 1;
            color = 0xFFFF;
            break;
        case 3:
            mode = 2;
            color = 0xFFFF;
            break;
        case 5:
            mode = 1;
        case 4:
            ((FieldManager*)parentProcess)
                ->get_fobj_screen_pos(((FieldManager*)parentProcess)->leader->objectIndex, &x, &y);
            ((FieldManager*)parentProcess)->sub_8027168(mode + 6, arguments[0], x, y - 16);
            return TRUE;
        default:
            mode = arguments[0];
            break;
    }

    ((FieldManager*)parentProcess)->sub_8027030(mode, arguments[0], color, 0xFFFF, 0xFFFF);
    return TRUE;
}

s8 FieldEventScript::sub_80F0AE0(FieldObjectEvent* script, s32* arguments) {
    if (((arguments[0] >> 1) & 1) == 0) {
        ((FieldManager*)parentProcess)->field_F9_2 = arguments[0] & 1;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0B0C(FieldObjectEvent* script, s32* arguments) {
    CommonEvent::setFlag(
        NULL, NULL, stru_83B7108[stru_3000DD0.tileModsIndex].field_0[arguments[0]].field_10_0 + 0x720,
        arguments[1]);
    return TRUE;
}

s8 FieldEventScript::sub_80F0B4C(FieldObjectEvent* script, s32* arguments) {
    if (dword_3000FD0->field_55E_0 || dword_3000FD0->field_55E_13) {
        script->position = script->commandPosition;
        return FALSE;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0B80(FieldObjectEvent* script, s32* arguments) {
    dword_3000FD0->field_55E_13 = 1;
    return TRUE;
}

s8 FieldEventScript::sub_80F0BA4(FieldObjectEvent* script, s32* arguments) {
    ((FieldManager*)parentProcess)->field_304->sub_805C78C(arguments[0], arguments[1]);
    return TRUE;
}

s8 FieldEventScript::sub_80F0BC0(FieldObjectEvent* script, s32* arguments) {
    ((FieldManager*)parentProcess)->field_304->sub_805C7B4(arguments[0]);
    return TRUE;
}

s8 FieldEventScript::sub_80F0BD8(FieldObjectEvent* script, s32* arguments) {
    ((FieldManager*)parentProcess)->field_304->sub_805B490(arguments[0]);
    return FALSE;
}

s8 FieldEventScript::sub_80F0BF0(FieldObjectEvent* script, s32* arguments) {
    ((FieldManager*)parentProcess)->field_304->sub_805B618(arguments[0]);
    return FALSE;
}

s8 FieldEventScript::sub_80F0C08(FieldObject* object, FieldObjectEvent* script) {
    MapEventInfoEntry* entry;
    int i;

    for (entry = dword_3000FD0->field_2A0, i = 0; i < 4; entry++, i++) {
        if (dword_3000FD0->field_55A_9 >> i & 1) {
            if (object != NULL) {
                if (object->objectIndex + 4 == entry->field_1C) {
                    script->position = script->commandPosition;
                    return FALSE;
                }
            } else if (dword_3000FD0->field_548 == entry->field_1C) {
                script->position = script->commandPosition;
                return FALSE;
            }
        }
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0CC4(FieldObjectEvent* script, s32* arguments) {
    int x;
    int y;

    if (arguments[0] == 0) {
        if (arguments[1] & 0x40) {
            arguments[1] = (arguments[1] & 0xF) << 4;
        } else {
            arguments[1] <<= 8;
        }
    }

    ((FieldManager*)parentProcess)
        ->get_fobj_screen_pos(((FieldManager*)parentProcess)->leadingBrother, &x, &y);
    ((FieldManager*)parentProcess)->sub_8028AFC(arguments[0] + 1, 1, x - 120, y - 100, arguments[1]);
    script->flags |= 0x100;
    return FALSE;
}

s8 FieldEventScript::sub_80F0D38(FieldObjectEvent* script, s32* arguments) {
    int layer0Rate = arguments[1];
    int layer1Rate;

    if (layer0Rate & 0x40) {
        layer0Rate &= 0x3F;
        layer0Rate = (u32)layer0Rate >> 2;
    } else {
        layer0Rate = layer0Rate > 1 ? 3 : 0;
    }

    layer1Rate = arguments[2];

    if (layer1Rate & 0x40) {
        layer1Rate &= 0x3F;
        layer1Rate = (u32)layer1Rate >> 2;
    } else {
        layer1Rate = layer1Rate > 1 ? 3 : 0;
    }

    ((FieldManager*)parentProcess)->field_D4->layerScroll =
        0xE000 | (layer0Rate << 8) | (layer1Rate << 6) | (arguments[0] << 3) | arguments[0];
    return FALSE;
}

s8 FieldEventScript::sub_80F0DA0(FieldObjectEvent* script, s32* arguments) {
    if (arguments[0]) {
        arguments[2] <<= 4;
        arguments[3] <<= 4;
    }

    if (((arguments[1] >> 1) & 3) == 1) {
        if (arguments[4] & 0x40) {
            arguments[4] = (arguments[4] & 0xF) << 4;
        } else {
            arguments[4] <<= 8;
        }
    }

    ((FieldManager*)parentProcess)
        ->sub_8028AFC((arguments[1] >> 1) & 3, arguments[1] & 1, arguments[2], arguments[3],
                      arguments[4]);
    script->flags |= 0x100;
    return FALSE;
}

s8 FieldEventScript::sub_80F0E18(FieldObjectEvent* script, s32* arguments) {
    arguments[3] <<= 8;
    arguments[4] <<= 8;
    arguments[5] <<= 8;

    if (arguments[7] == -1) {
        arguments[7] = 0;
    }

    ((FieldManager*)parentProcess)
        ->sub_8027E90(arguments[0], arguments[1] & 1, arguments[2], arguments[3], arguments[4],
                      arguments[5], 0, arguments[7], arguments[6], (arguments[1] >> 1) & 1);
    return FALSE;
}

s8 FieldEventScript::sub_80F0E80(FieldObjectEvent* script, s32* arguments) {
    arguments[3] <<= 12;
    arguments[4] <<= 12;
    arguments[5] = (arguments[5] << 11) / 5;

    if (arguments[7] == -1) {
        arguments[7] = 0;
    }

    ((FieldManager*)parentProcess)
        ->sub_8027E90(arguments[0], arguments[1] & 1, arguments[2], arguments[3], arguments[4],
                      arguments[5], 0, arguments[7], arguments[6], (arguments[1] >> 1) & 1);
    return FALSE;
}

s8 FieldEventScript::sub_80F0EEC(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (*arguments++) {
        object = ((FieldMonster*)object)->field_344;
    }

    if (*arguments & 1) {
        arguments[1] <<= 4;
        arguments[2] <<= 4;
        arguments[3] <<= 4;
    }

    switch (*arguments++) {
        case 0:
        case 1:
            object->field_2BC = *arguments++;
            object->field_2C0 = *arguments++;
            object->field_2C8 = *arguments;
            break;
        case 2:
        case 3:
            object->field_2CC = *arguments++;
            object->field_2D0 = *arguments;
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0F60(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObjectEventA8::Parameters* parameters;
    s16 scale;

    if (*arguments & 2) {
        object = ((FieldMonster*)object)->field_344;
    }

    scale = *arguments++ & 1 ? 16 : 1;
    parameters = &object->script.field_A8.parameters;
    parameters->field_30 = *arguments++ * scale;
    parameters->field_32 = *arguments * scale;
    return TRUE;
}

s8 FieldEventScript::sub_80F0FA0(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    switch (arguments[0]) {
        case 6:
            object->sub_8047994();
        case 2:
            object->sub_80479A8();
            break;
        case 4:
            object->sub_8047994();
            break;
        case 16:
            object->sub_8047958();
            break;
        case 7:
            if (!object->sub_8047A1C()) {
                break;
            }
        case 3:
            if (object->sub_8047A3C()) {
                script->position = script->commandPosition;
                return FALSE;
            }
            break;
        case 5:
            if (object->sub_8047A1C()) {
                script->position = script->commandPosition;
                return FALSE;
            }
            break;
        case 17:
            if (object->sub_80479BC()) {
                script->position = script->commandPosition;
                return FALSE;
            }
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F1054(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    object->sub_8047A5C(((arguments[0] >> 1) & 1) + 1, arguments[1], arguments[0] & 1 ? -1 : 1,
                        arguments[2]);
    return TRUE;
}

s8 FieldEventScript::sub_80F1088(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (arguments[0] & 4) {
        object->sub_8046A90(((arguments[0] >> 1) & 1) + 1, arguments[0] & 1, arguments[1],
                            arguments[2]);
    }

    if (arguments[0] & 8) {
        object->sub_8046B30(((arguments[0] >> 1) & 1) + 1, arguments[0] & 1, arguments[1],
                            arguments[2]);
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F10E0(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + *arguments++);

    if ((object->airFrames >= 0) == *arguments++) {
        script->position = (u8*)*arguments;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F110C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if ((object->airFrames >= 0) == *arguments++) {
        script->position = (u8*)*arguments;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F112C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    int type = *arguments++;

    if (!(type & 2)) {
        object->sub_8047B08(type, *arguments);
        script->flags |= 0x42;
    } else if (type == 2) {
        object->sub_8047B5C(*arguments);
    } else {
        object->sub_8046A10();
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F1170(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObject* target = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    if (object->sub_8045A94(2, 0, (target->x >> 8) + arguments[1], (target->y >> 8) + arguments[2],
                            (target->z >> 8) + arguments[3], 1)) {
        script_enable_flag_2(object, script, NULL);
        return FALSE;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F11D0(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObject* target = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_8047F60(target->x, target->y, target->z + target->height, 1, 0);

    if (((FieldManager*)parentProcess)->field_F8_6
        && ((FieldManager*)parentProcess)->field_FA_5 == object->objectIndex) {
        ((FieldManager*)parentProcess)->sub_80284B0(((FieldManager*)parentProcess)->field_FA_5, 0);
    }

    return FALSE;
}

s8 FieldEventScript::sub_80F1230(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    bool isFollowed;

    if (arguments[0]) {
        arguments[1] <<= 4;
        arguments[2] <<= 4;
        arguments[3] <<= 4;

        if ((arguments[0] & 0xF) == 0) {
            arguments[1] += 8;
            arguments[2] += 8;
        }
    }

    object->sub_8047F60(arguments[1] << 8, arguments[2] << 8, arguments[3] << 8, arguments[5],
                        arguments[6]);
    isFollowed = ((FieldManager*)parentProcess)->field_F8_6
                 && ((FieldManager*)parentProcess)->field_FA_5 == object->objectIndex;

    if (isFollowed & arguments[5]) {
        ((FieldManager*)parentProcess)->sub_80284B0(object->objectIndex, 0);
    }

    return FALSE;
}

s8 FieldEventScript::sub_80F12C8(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObject* target = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    if (object->sub_8045A94(1, 0, target->x >> 8, target->y >> 8, target->z >> 8, 0)) {
        script_enable_flag_2(object, script, NULL);
        return FALSE;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F131C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    int x;
    int y;
    int z;
    int mode;

    sub_80EA6D4(arguments, &x, &y, &z);
    arguments += 3;
    mode = *arguments++;

    if ((mode & 3) == 1) {
        if (*arguments & 0x40) {
            *arguments = (*arguments & 0xF) << 4;
        } else {
            *arguments <<= 8;
        }

        if (*arguments) {
            object->sub_804794C(*arguments);
        }
    }

    object->sub_8045A94(mode & 3, 1, x, y, z, *arguments);
    script_enable_flag_2(object, script, NULL);
    return FALSE;
}

s8 FieldEventScript::sub_80F13A4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (arguments[0]) {
        arguments[2] <<= 4;
        arguments[3] <<= 4;
        arguments[4] <<= 4;
    }

    if (((arguments[1] >> 1) & 3) == 1) {
        if (arguments[5] & 0x40) {
            arguments[5] = (arguments[5] & 0xF) << 4;
        } else {
            arguments[5] <<= 8;
        }

        if (arguments[5]) {
            object->sub_804794C(arguments[5]);
        }
    }

    if (object->sub_8045A94((arguments[1] >> 1) & 3, arguments[1] & 1, arguments[2], arguments[3],
                            arguments[4], arguments[5])) {
        script_enable_flag_2(object, script, NULL);
        return FALSE;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F143C(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + *arguments++);

    switch (*arguments) {
        case 0:
            object->sub_8047D84(1);
            break;
        case 1:
            object->sub_8047D64();
            break;
        case 2:
            object->sub_8047D44();
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F1478(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + *arguments++);

    object->sub_8047E50(*arguments);
    return TRUE;
}

s8 FieldEventScript::sub_80F1490(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    switch (arguments[0]) {
        case 0:
            object->sub_8047D84(1);
            break;
        case 1:
            object->sub_8047D64();
            break;
        case 2:
            object->sub_8047D44();
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F14C4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    object->sub_8047E50(arguments[0]);
    return TRUE;
}

u8 FieldEventScript::sub_80F14D4(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_8047364(1);
    object->sub_8047258(arguments[3]);
    object->sub_8047154(arguments[1], 0);

    if (arguments[3]) {
        object->field_214_8 = 0;
    } else {
        object->field_214_7 = 0;
    }

    object->script.flags |= 0x200;
    return sub_80EA60C(&object->script, object->sprite, arguments[3], arguments[2]);
}

u8 FieldEventScript::sub_80F155C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    object->sub_8047364(1);
    object->sub_8047258(arguments[2]);
    object->sub_8047154(arguments[0], 0);

    if (arguments[2]) {
        object->field_214_8 = 0;
    } else {
        object->field_214_7 = 0;
    }

    script->flags |= 0x200;
    return sub_80EA60C(script, object->sprite, arguments[2], arguments[1]);
}

s8 FieldEventScript::sub_80F15DC(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_8047364(0);
    object->sub_8047258(0);
    object->sub_8047154(arguments[1], arguments[2]);
    object->field_214_7 = 0;
    object->sprite->animationEndAction = ANIMATION_END_LOOP;
    object->sprite->hFlip ^= arguments[3];
    return TRUE;
}

u8 FieldEventScript::sub_80F1648(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_8047364(1);
    object->sub_8047258(arguments[3]);
    object->sub_8047154(arguments[1], 0);

    if (arguments[3]) {
        object->field_214_8 = 0;
    } else {
        object->field_214_7 = 0;
    }

    return sub_80EA60C(&object->script, object->sprite, arguments[3], arguments[2]);
}

s8 FieldEventScript::sub_80F16C0(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_8047364(0);
    object->sub_8047258(0);
    object->method18(arguments[1]);
    object->sub_8047154(arguments[2], arguments[3]);
    object->sprite->animationEndAction = ANIMATION_END_LOOP;
    object->sprite->hFlip ^= arguments[4];
    return TRUE;
}

u8 FieldEventScript::sub_80F1738(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_8047364(1);
    object->sub_8047258(0);

    if (arguments[4]) {
        object->method19(arguments[1]);
    } else {
        object->method18(arguments[1]);
    }

    object->sub_8047154(arguments[2], 0);
    return sub_80EA60C(&object->script, object->sprite, arguments[4], arguments[3]);
}

s8 FieldEventScript::script_cmd_80F17C4(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + *arguments++);

    object->sub_8047364(*arguments);
    return TRUE;
}

s8 FieldEventScript::sub_80F17DC(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_80473DC();
    return TRUE;
}

s8 FieldEventScript::sub_80F17F4(FieldObjectEvent* script, s32* arguments) {
    int brother;

    if (arguments[0] != 0xFF) {
        if (((FieldManager*)parentProcess)->leadingBrother != arguments[0]) {
            if (((FieldManager*)parentProcess)->brothersTogether) {
                ((FieldManager*)parentProcess)->sub_802E854(arguments[1]);
            } else {
                ((FieldManager*)parentProcess)->sub_802EC64(arguments[1]);
            }
        }

        brother = arguments[0];
        ((FieldManager*)parentProcess)->sub_8029830();
    } else {
        brother = 0xFF;
        ((FieldManager*)parentProcess)->sub_8029804();
    }

    dword_3000FD0->engineRegisters[30] = brother;
    return FALSE;
}

s8 FieldEventScript::sub_80F1858(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    object->sub_8047364(0);

    if (arguments[0] == 0xFF) {
        arguments[0] = object->sprite->animation;
    }

    object->sub_8047258(0);
    object->sub_8047154(arguments[0], arguments[1]);
    object->field_214_7 = 0;
    object->sprite->hFlip ^= arguments[2];
    return TRUE;
}

u8 FieldEventScript::sub_80F18C4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    object->sub_8047364(1);
    object->sub_8047258(arguments[2]);
    object->sub_8047154(arguments[0], 0);

    if (arguments[2]) {
        object->field_214_8 = 0;
    } else {
        object->field_214_7 = 0;
    }

    return sub_80EA60C(script, object->sprite, arguments[2], arguments[1]);
}

s8 FieldEventScript::sub_80F1934(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    object->sub_8047364(0);
    object->sub_8047258(0);
    object->method18(arguments[0]);
    object->sub_8047154(arguments[1], arguments[2]);
    object->sprite->hFlip ^= arguments[3];
    return TRUE;
}

u8 FieldEventScript::sub_80F1998(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    object->sub_8047364(1);
    object->sub_8047258(arguments[3]);

    if (arguments[3]) {
        object->method19(arguments[0]);
    } else {
        object->method18(arguments[0]);
    }

    object->sub_8047154(arguments[1], 0);
    return sub_80EA60C(script, object->sprite, arguments[3], arguments[2]);
}

s8 FieldEventScript::sub_80F1A1C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    switch (arguments[0]) {
        case 0:
            ((FieldBlock*)object)->setEmpty();
            break;
        case 1:
            ((FieldBlock*)object)->reset();
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F1A3C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (*arguments != 0x3F) {
        object = *(((FieldManager*)parentProcess)->objects + *arguments++);
    } else {
        arguments++;
    }

    object->sprite->hFlip ^= *arguments;
    return TRUE;
}

s8 FieldEventScript::sub_80F1A7C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (*arguments != 0x3F) {
        object = *(((FieldManager*)parentProcess)->objects + *arguments++);
    } else {
        arguments++;
    }

    object->sub_80475A0(*arguments);
    return TRUE;
}

s8 FieldEventScript::sub_80F1AA4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (*arguments++) {
        object->field_2B6_7 = *arguments;
    } else {
        object->field_2B6_6 = *arguments;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F1AE4(FieldObjectEvent* script, s32* arguments) {
    script->position = (u8*)arguments[0];
    return TRUE;
}

s8 FieldEventScript::sub_80F1AEC(FieldObjectEvent* script, s32* arguments) {
    if (dword_3000FD0->field_54C == *arguments++) {
        script->position = (u8*)*arguments;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F1B14(FieldObjectEvent* script, s32* arguments, u32* engineRegisters) {
    EventThread* thread;

    switch (arguments[1]) {
        case 0:
            thread = &dword_3000FD0->scripts[0];
            break;
        case 1:
            thread = &dword_3000FD0->scripts[3];
            break;
        case 2:
            thread = &dword_3000FD0->scripts[1];
            break;
        case 3:
            thread = &dword_3000FD0->scripts[2];
            break;
    }

    CommonEvent::setVariable(engineRegisters, script->registers,
                             CommonEvent::instance->fieldEngineFlags, NULL, arguments[0],
                             thread->flags & 1);
    return TRUE;
}

s8 FieldEventScript::sub_80F1BA4(FieldObjectEvent* script, s32* arguments) {
    EventThread* thread;

    switch (*arguments++) {
        case 0:
            thread = &dword_3000FD0->scripts[0];
            break;
        case 1:
            thread = &dword_3000FD0->scripts[3];
            break;
        case 2:
            thread = &dword_3000FD0->scripts[1];
            break;
        case 3:
            thread = &dword_3000FD0->scripts[2];
            break;
    }

    if (thread->flags & 1) {
        script->position = (u8*)*arguments;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F1C0C(FieldObjectEvent* script, s32* arguments) {
    dword_3000FD0->field_55A_0 = arguments[0];
    return TRUE;
}

s8 FieldEventScript::sub_80F1C34(FieldObjectEvent* script, s32* arguments) {
    FieldObject** object = ((FieldManager*)parentProcess)->objects + arguments[0];
    FieldObjectEvent* target = &(*object)->script;

    if (target->flags & 2) {
        (*object)->sub_8046980();
    }

    if (target->flags & 0x40) {
        (*object)->sub_8046A10();
    }

    target->flags = 0;
    target->position = target->endPosition;
    target->returnPosition = NULL;
    return TRUE;
}

s8 FieldEventScript::sub_80F1C7C(FieldObject* object, FieldObjectEvent* script, s32* arguments,
                                 u8 index, s16 count) {
    FieldObject** objects = ((FieldManager*)parentProcess)->objects;
    s16 i;

    if (object != NULL) {
        index = object->objectIndex + 4;
    }

    if (arguments[0] == 0) {
        objects += arguments[1];
        count = 1;
    }

    for (i = count; i > 0; i--, objects++) {
        FieldObjectEvent* target = &(*objects)->script;

        if (target->flags & 1 && target->parentIndex == index) {
            script->position = script->commandPosition;
            return FALSE;
        }
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F1CF8(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[1]);

    switch (arguments[0]) {
        case 0:
            object->script.flags |= 4;
            break;
        case 1:
            object->script.flags &= ~4;
            break;
    }

    return TRUE;
}
