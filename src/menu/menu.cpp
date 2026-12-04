#include "global.h"
#include "common.h"
#include "sprite.h"
#include "heap.h"
#include "event/event.h"
#include "menu/menu.h"
#include "asm_processes.h"

Menu::Menu(u8 priority, char* label, int arg3, int arg4, int arg5) : Process(priority, label) {
    this->field_151 = arg3;
    this->input = &gGameState.input;
    this->enabledKeys = gGameState.enabledKeys;
    gGameState.enabledKeys = KEYS_MASK;
    this->repeatDelay = this->input->repeatDelay;
    this->repeatInterval = this->input->repeatInterval;
    this->input->repeatDelay = 10;
    this->input->repeatInterval = 8;

    BUFFER_REG_DISPCNT = 0;
    BUFFER_REG_BLDCNT = 0;

    this->tmdr = new (0, "TMDR", 1) MenuRenderer(8, "TMDR");
    this->fade = init_ybpa_process_8114B4C(operator new(0x5C, 0, "FADE", 1), 8, "FADE", 8);
    this->field_2C = sub_801B75C(operator new(0x10, 0, "BSPL", 1));
    this->tmdr->parentProcess = this;
}

Menu::~Menu() {
    int i;

    BUFFER_REG_DISPCNT = 0;
    BUFFER_REG_WININ = 0;
    BUFFER_REG_WINOUT = 0;
    BUFFER_REG_BLDCNT = 0;

    for (i = 10; i >= 0; i--) {
        if (this->field_1E0[i]) {
            operator delete[](this->field_1E0[i]);
        }
    }

    if (CommonEvent::getFlag(CommonEvent::instance->fieldEngineFlags, 0, 0x225)
        && this->field_151 == 0xFF && this->field_28) {
        sub_8059E5C(this->field_28, 3);
    }

    if (this->tmev) {
        sub_80FAFD8(this->tmev, 3);
    }

    sprite_context_release();

    for (i = 1; i >= 0; i--) {
        if (this->field_258[i]) {
            operator delete[](this->field_258[i]);
        }
    }
    if (this->field_158) {
        operator delete[](this->field_158);
    }
    if (this->field_88) {
        operator delete[](this->field_88);
    }
    if (this->field_144) {
        operator delete[](this->field_144);
    }
    if (this->field_220) {
        operator delete[](this->field_220);
    }
    operator delete(this->field_2C);

    if (this->fade) {
        sub_81166AC(this->fade, 3);
    }

    if (this->tmdr) {
        delete this->tmdr;
    }
}
