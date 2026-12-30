#ifndef BATTLE_PROCESS_H
#define BATTLE_PROCESS_H

#include "process.h"

// Start of the battle buffer (struc_3000FDC) that the field code fills in.
struct BattleParameters {
    u16 encounter; // Index in stru_850300C
    s8 field_2;    // 0: use the default of the encounter, or else that of the room
};

// An entry of the encounter table at 0x0850300C.
struct BattleEncounterData {
    u8 pad_0[0x3];
    s8 field_3; // Default of BattleParameters::field_2
    u8 pad_4[0x1C];
};

#pragma interface

// The battle ("BTL ").
class BattleProcess : public Process {
  public:
    BattleProcess(u8 priority, char* label, BattleParameters* parameters)
        asm("init_btl_process_80FC25C");
    ~BattleProcess(); // 0x080FC310
    virtual void update() asm("btl_update_80FC8F4");
};

#endif
