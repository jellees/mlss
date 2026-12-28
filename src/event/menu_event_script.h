#ifndef MENU_EVENT_SCRIPT_H
#define MENU_EVENT_SCRIPT_H

#include "process.h"
#include "event/event.h"
#include "event/text080E9D50.h"

class struc_80E94AC;

#pragma interface

// "AMEW", 0x9A8 bytes.
struct TmevData {
    struct EventThread scripts[13];
    u8 pad_888[0x80];
    u32 engineRegisters[ENGINE_REGISTER_COUNT];
    u32 engineFlags[1];
    u8 field_9A0;
    u8 field_9A1;
    u8 field_9A2_0 : 1;
    u8 field_9A2_1 : 7;
    u8 field_9A3_0 : 1;
};

class Tmev : public Process, public EventBase {
  public:
    struc_3000FC8* field_20;
    TmevData* field_24;
    struc_3000FCC* field_28;

    Tmev(u8 priority, char* label);
    virtual void update();
    void sub_80F909C(int x, int y, u8** texts);
    struc_80E94AC* sub_80F92DC(u8 bg, u8 palette, void* tiles, int size, u16* tilemap, u16 arg6,
                               u16 arg7, u8 arg8, u8 arg9);
    void sub_80F940C();
    void sub_80F94A8();
    void sub_80F9544(u8 index);
    void sub_80F95FC(u8 index);
    bool sub_80F9668(EventThread* script);
    bool sub_80FAD6C(EventThread* script);
    void sub_80FAE64(EventThread* script, u8 index);
    void sub_80FAEC4(EventThread* script, u8 index);
};

#endif
