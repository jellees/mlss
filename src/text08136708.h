#ifndef MLSS_TEXT08136708_H
#define MLSS_TEXT08136708_H

#include "global.h"
#include "process.h"

#pragma interface

// Child process of struc_8CDC490 ("HASD"). Its update does nothing.
class struc_8CDC4A0 : public Process {
  public:
    struc_8CDC4A0(u8 priority, char* label);
    ~struc_8CDC4A0();
    virtual void update();
};

// Menu with two choices that fades in from black. Select or choosing 1 closes it; choosing 0 does
// nothing. No direct call or stored address of its constructor was found in the ROM.
class struc_8CDC490 : public Process {
  public:
    u8 field_1C;
    u8 pad_1D[0x7];
    struc_8CDC4A0* renderer;
    s8 selection; // 0 or 1
    u16 savedBldy; // Blend registers from before the menu, restored by close
    u16 savedBldcnt;
    u16 brightness; // 8.8 fixed-point BLDY value, counts down to 0

    struc_8CDC490(u8 priority, char* label);
    ~struc_8CDC490();
    virtual void update();
    void close();
    s8 getSelection();
};

#endif // MLSS_TEXT08136708_H
