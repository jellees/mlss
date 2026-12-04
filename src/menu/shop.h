#ifndef SHOP_H
#define SHOP_H

#include "process.h"

#pragma interface

/**
 * The shop menu ("SHOP").
 */
class Shop : public Process {
  public:
    Process* shdr; // Renderer
    Process* fade;
    u8 pad24[0x18];
    struct KeyInput* input;
    u8 pad40[0x7D];
    u8 field_BD; // arg3 of the constructor
    u8 field_BE; // arg4 of the constructor
    u8 padBF[0x9];

    Shop(u8 priority, char* label, int arg3, int arg4, int arg5);
    ~Shop();
    virtual void update();
};

#endif
