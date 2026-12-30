#ifndef ASM_PROCESSES_H
#define ASM_PROCESSES_H

#include "process.h"

// Process subclasses implemented in asm. Interface-only, so that no file emits their inline
// members or vtables (those are in the ROM with the asm code).
#pragma interface

// "PANM"/"FADE": screen fade process, implemented in asm (constructor 0x08114B4C).
class PANM : public Process {
  public:
    u8 pad1C[0x18];
    u16 field_34; // Length of the running fade (0: none)
    u8 pad36[0x14];
    u16 field_4A; // Position in the fade
    u8 pad4C[0x10];

    PANM(u8 priority, char* label, u8 arg3);
    virtual void update();
};

// "WIPE": screen wipe process, implemented in asm (constructor 0x08079D1C). release is called with
// shape when the wipe ends.
class WIPE : public Process {
  public:
    u8 pad1C[0x28];

    WIPE(u8 priority, char* label, u8 kind, u16 duration, u16* shape, int window, int windowArg,
         void (*release)(s16*));
    virtual void update();
};

// "S_FX": map effect owned by the FieldManager (field_1FC), implemented in asm/text0805A230.s.
class S_FX {
  public:
    u8 pad0[0xA];
    u8 field_A;
    u8 padB;

    S_FX();
    ~S_FX();
    void sub_805CB54();
};

#endif
