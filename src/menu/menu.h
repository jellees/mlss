#ifndef MENU_H
#define MENU_H

#include "process.h"

class Tmev;

#pragma interface

// Renderer process of the menu ("TMDR").
class MenuRenderer : public Process {
  public:
    MenuRenderer(u8 priority, char* label) : Process(priority, label) {
    }
    virtual void update();
};

/**
 * The menu in the suitcase, opened with SELECT: items, equipment, bros. info and map ("MENU").
 */
class Menu : public Process {
  public:
    Process* tmdr; // Renderer
    Process* fade;
    Tmev* tmev;
    Process* field_28; // Made by sub_8059704, only if flag 0x225 is set
    void* field_2C;    // "BSPL", made by sub_801B75C
    u8 pad30[0x58];
    void* field_88;
    u8 pad8C[0xB8];
    void* field_144;
    u8 pad148[9];
    u8 field_151; // arg3 of the constructor
    u8 pad152[6];
    void* field_158;
    u8 pad15C[0x24];
    struct KeyInput* input;
    u16 enabledKeys;   // Saved gGameState.enabledKeys
    u8 repeatDelay;    // Saved input->repeatDelay
    u8 repeatInterval; // Saved input->repeatInterval
    u8 pad188[0x58];
    void* field_1E0[11];
    u8 pad20C[0x14];
    void* field_220;
    u8 pad224[0x34];
    void* field_258[2];

    Menu(u8 priority, char* label, int arg3, int arg4, int arg5);
    ~Menu();
    virtual void update();
};

#endif
