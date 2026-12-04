#ifndef MENU_H
#define MENU_H

#include "process.h"

#pragma interface

/**
 * The menu in the suitcase, opened with SELECT: items, equipment, bros. info and map ("MENU").
 */
class Menu : public Process {
  public:
    Process* tmdr; // Renderer
    Process* fade;
    u8 pad24[0x12D];
    u8 field_151; // arg3 of the constructor
    u8 pad152[0x2E];
    struct KeyInput* input;
    u8 pad184[0xDC];

    Menu(u8 priority, char* label, int arg3, int arg4, int arg5);
    ~Menu();
    virtual void update();
};

#endif
