#ifndef TEXT08019CA4_H
#define TEXT08019CA4_H

#include "global.h"

struct Unk_03000D0C_30 {
    u8 field_0;
    u8 field_1;
    u16 field_2;
    u8 field_4[0x10];
    u8 pad14[0x18 - 0x14];
};

struct Unk_03000D0C {
    u8 field_0;
    u8 field_1;
    u8 field_2;
    u8 field_3;
    u8 field_4;
    u8 field_5;
    u8 field_6;
    u8 field_7;
    u8 field_8;
    u8 field_9;
    u8 padA[0xB - 0xA];
    u8 field_B;
    u8 padC[0x14 - 0xC];
    u32 field_14;
    u32 field_18;
    struct Unk_03000D0C_30* field_1C; // field_30
    struct Unk_03000D0C_30* field_20; // field_48
    struct Unk_03000D0C_30* field_24; // field_60
    struct Unk_03000D0C_30* field_28; // field_C0
    struct Unk_03000D0C_30* field_2C; // field_120
    struct Unk_03000D0C_30 field_30;
    struct Unk_03000D0C_30 field_48;
    struct Unk_03000D0C_30 field_60[4];
    struct Unk_03000D0C_30 field_C0[4];
    struct Unk_03000D0C_30 field_120[4];
    u8 (*volatile field_180)();
    void (*field_184)();
};

extern struct Unk_03000D0C* gUnk_03000D0C;

struct Unk_03000D10 {
    u32 field_0_0 : 2;
    u32 field_0_2 : 1;
    u32 field_0_3 : 4;
    u32 field_0_7 : 1;
    u32 field_1_0 : 4;
    u32 field_1_4 : 1;
    u32 field_1_5 : 1;
    u32 field_1_6 : 1;
    u8 field_2;
    u8 pad3[5];
};

extern struct Unk_03000D10* gUnk_03000D10;

void sub_08019CA4(void);
void sub_08019E58(void);
void sub_08019F24(void);
void sub_0801A15C(void);
u8 sub_0801A1D4(u8* arg0);
void sub_0801A2A0(void);
void sub_0801A33C(void);

#endif
