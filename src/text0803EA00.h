#ifndef TEXT0803EA00_H
#define TEXT0803EA00_H

#include "process.h"

// Processes of the running field. Implemented in src/text0803EA00.cpp, which also emits their
// vtables (0x08CDBDC8 and 0x08CDBDD8) and the out-of-line copies of the inline members.
#pragma interface

// "FMDR": process at FieldManager::field_30C. Draws the action icons, the sprites and the objects.
class FMDR : public Process {
  public:
    FMDR(u8 priority, char* label) : Process(priority, label) {
    }
    virtual void update();
    u16* sub_803F92C(u16* oam, int brother, int squashed);
};

// "FMPR": process at FieldManager::field_310. Handles what the brothers touch: map trigger boxes and
// other field objects.
class FieldProcess803EA00 : public Process {
  public:
    FieldProcess803EA00(u8 priority, char* label) : Process(priority, label) {
    }
    ~FieldProcess803EA00() {
    }
    virtual void update();
};

#endif
