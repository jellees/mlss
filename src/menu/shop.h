#ifndef SHOP_H
#define SHOP_H

#include "process.h"

class PANM;
class Tmev;

#pragma interface

// Renderer process of the shop ("SHDR").
class ShopRenderer : public Process {
  public:
    ShopRenderer(u8 priority, char* label) : Process(priority, label) {
    }
    virtual void update();
};

/**
 * The shop menu ("SHOP").
 */
class Shop : public Process {
  public:
    Process* shdr; // Renderer
    PANM* fade;
    Tmev* tmev;
    void* field_28; // "BSPL", made by sub_801B75C
    struct Sprite* field_2C;
    struct Sprite* field_30;
    struct struc_80E94AC* field_34;
    u16* field_38; // "SMSB"
    struct KeyInput* input;
    u8* field_40;  // "SLSI" or "SLIB"
    u8* field_44;  // "SLBB"
    u8* field_48;  // "SLWB"
    u16* field_4C; // "SLBC"
    u16* field_50; // "SLWC"
    u16* field_54; // "SLSP"
    u16* field_58; // "SLSC" or "SLIC"
    u8 pad5C[0xC];
    int field_68;
    int field_6C;
    s16 field_70[6]; // Three points (x, y) for sub_801B748
    u16 field_7C[9]; // Tilemaps (offsets in VRAM)
    u16 enabledKeys;
    u8 repeatDelay;
    u8 repeatInterval;
    u8 pad92[2];
    int field_94;
    void* field_98;
    void* field_9C;
    int field_A0;
    u16 field_A4;
    u16 field_A6;
    u16 field_A8;
    u16 field_AA;
    u16 field_AC;
    u16 field_AE;
    u16 field_B0;
    u16 field_B2;
    u16 field_B4;
    u16 field_B6;
    u8 field_B8;
    u8 field_B9;
    u8 field_BA;
    u8 field_BB;
    u8 field_BC;
    u8 field_BD; // arg3 of the constructor
    u8 field_BE; // arg4 of the constructor
    u8 field_BF;
    u8 field_C0;
    u8 field_C1;
    u8 field_C2;
    u8 field_C3;
    u8 field_C4;
    u8 field_C5;
    u8 field_C6;
    u8 padC7;

    Shop(u8 priority, char* label, int arg3, int arg4, int arg5);
    ~Shop();
    virtual void update();
    u8 sub_812B9A0();
    u8 sub_812BFB4();
    u8 sub_812C350();
    void sub_812CDA0();
    u16* sub_812CF54(u16* oam);
    void sub_812E0D0();
    u16 sub_812EF44(u16 arg1, u8 arg2, u8 arg3, u8 arg4);
    void sub_812F1E4();
    void sub_812F2F8();
    u8 sub_812F510();
    void sub_812F528();
    void sub_812F550();
};

#endif
