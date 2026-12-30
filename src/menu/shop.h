#ifndef SHOP_H
#define SHOP_H

#include "process.h"

class PANM;
class Tmev;

#pragma interface

class ShopRenderer : public Process {
  public:
    ShopRenderer(u8 priority, char* label) : Process(priority, label) {
    }
    virtual void update();
};

class Shop : public Process {
  public:
    Process* shdr;
    PANM* fade;
    Tmev* tmev;
    void* field_28;
    struct Sprite* field_2C;
    struct Sprite* field_30;
    struct struc_80E94AC* field_34;
    u16* field_38;
    struct KeyInput* input;
    u8* field_40;
    u8* field_44;
    u8* field_48;
    u16* field_4C;
    u16* field_50;
    u16* field_54;
    u16* field_58;
    u8* field_5C;
    u8* field_60;
    u8* field_64;
    int field_68;
    int field_6C;
    s16 field_70[6];
    u16 field_7C[9];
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
    u8 field_BD;
    u8 field_BE;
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
