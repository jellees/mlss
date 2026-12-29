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
    u8 pad2C[0xC];
    u16* field_38; // "SMSB"
    struct KeyInput* input;
    u8* field_40;  // "SLSI" or "SLIB"
    u8* field_44;  // "SLBB"
    u8* field_48;  // "SLWB"
    u16* field_4C; // "SLBC"
    u16* field_50; // "SLWC"
    u16* field_54; // "SLSP"
    u16* field_58; // "SLSC" or "SLIC"
    u8 pad5C[0x32];
    u16 enabledKeys;
    u8 repeatDelay;
    u8 repeatInterval;
    u8 pad92[0x2B];
    u8 field_BD; // arg3 of the constructor
    u8 field_BE; // arg4 of the constructor
    u8 padBF[0x9];

    Shop(u8 priority, char* label, int arg3, int arg4, int arg5);
    ~Shop();
    virtual void update();
};

#endif
