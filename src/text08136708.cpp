#pragma implementation "text08136708.h"

#include "global.h"
#include "common.h"
#include "heap.h"
#include "text08136708.h"

// 0x08136708
void struc_8CDC490::update() {
    if (brightness != 0) {
        brightness -= 0x10;
        BUFFER_REG_BLDY = brightness / 256;
    }

    if (gGameState.rawInput.pressed & DPAD_UP) {
        if (--selection < 0) {
            selection = 1;
        }
    } else if (gGameState.rawInput.pressed & DPAD_DOWN) {
        if (++selection > 1) {
            selection = 0;
        }
    }

    if (gGameState.rawInput.pressed & A_BUTTON) {
        switch (selection) {
            case 0:
                break;
            case 1:
                close();
                break;
        }
    }
    if (gGameState.rawInput.pressed & SELECT_BUTTON) {
        close();
    }
}

// 0x081367A8
void struc_8CDC4A0::update() {
}

// The compiler emits the inline functions after the others, in reverse order of definition.

// 0x081368A0
inline s8 struc_8CDC490::getSelection() {
    return selection;
}

// 0x08136830
inline struc_8CDC490::struc_8CDC490(u8 priority, char* label) : Process(priority, label) {
    field_1C = 0;
    renderer = new (0, "HDRW", 0) struc_8CDC4A0(8, "HASD");
    renderer->parentProcess = this;
    selection = 0;
    brightness = 0x1000;
    savedBldcnt = BUFFER_REG_BLDCNT;
    BUFFER_REG_BLDCNT = 0xFF;
    savedBldy = BUFFER_REG_BLDY;
    BUFFER_REG_BLDY = 16;
    BUFFER_REG_DISPCNT = DISPCNT_MODE_0 | DISPCNT_OBJ_1D_MAP | DISPCNT_BG0_ON | DISPCNT_OBJ_ON;
}

// 0x0813681C
inline struc_8CDC490::~struc_8CDC490() {
}

// 0x081367DC
inline void struc_8CDC490::close() {
    BUFFER_REG_BLDCNT = savedBldcnt;
    BUFFER_REG_BLDY = savedBldy;
    if (renderer != NULL) {
        delete renderer;
    }
    renderer = NULL;
    delete this;
}

// 0x081367C0
inline struc_8CDC4A0::struc_8CDC4A0(u8 priority, char* label) : Process(priority, label) {
}

// 0x081367AC
inline struc_8CDC4A0::~struc_8CDC4A0() {
}
