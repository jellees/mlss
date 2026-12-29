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
    Sprite* sprites[32];
    u32 engineRegisters[ENGINE_REGISTER_COUNT];
    u32 engineFlags[1];
    u8 field_9A0;
    u8 field_9A1;
    u8 field_9A2_0 : 1;
    u8 field_9A2_1 : 7;
    u8 field_9A3_0 : 1;
    u32 field_9A4;
};

class Tmev : public Process, public EventBase {
  public:
    struc_3000FC8* field_20;
    TmevData* field_24;
    struc_3000FCC* field_28;

    Tmev(u8 priority, char* label);
    ~Tmev();
    virtual void update();
    void sub_80F909C(int x, int y, u8** texts);
    struc_80E94AC* sub_80F92DC(u8 bg, u8 palette, void* tiles, int size, u16* tilemap, u16 arg6,
                               u16 arg7, u8 arg8, u8 arg9);
    void sub_80F940C();
    void sub_80F94A8();
    void sub_80F9544(u8 index);
    void sub_80F95FC(u8 index);
    bool sub_80F9668(EventThread* script);
    s8 executeNextCommand(EventThread* script, s32* arguments);
    s8 sub_80F9D5C(EventThread* script, s32* arguments, u8 index);
    s8 sub_80F9E64(EventThread* script, s32* arguments);
    s8 sub_80F9F2C(EventThread* script, s32* arguments);
    s8 sub_80FA078(EventThread* script, s32* arguments);
    u8 sub_80FA104(EventThread* script, s32* arguments);
    s8 sub_80FA180(EventThread* script, s32* arguments);
    s8 sub_80FA220(EventThread* script, s32* arguments);
    s8 sub_80FA2F0(struc_3000FCC* windows, EventThread* script, s32* arguments);
    s8 sub_80FA600(EventThread* script, s32* arguments);
    s8 sub_80FA6BC(EventThread* script);
    s8 sub_80FA6DC(EventThread* script, s32* arguments);
    s8 sub_80FA700(EventThread* script);
    s8 sub_80FA734(EventThread* script, s32* arguments);
    s8 sub_80FA7A0(EventThread* script, s32* arguments);
    u8 sub_80FA7C4(EventThread* script, s32* arguments);
    s8 sub_80FA7E4(EventThread* script);
    s8 sub_80FA818(EventThread* script, s32* arguments);
    s8 sub_80FA8A4(EventThread* script, s32* arguments);
    s8 sub_80FA908(EventThread* script, s32* arguments);
    u8 sub_80FA960(EventThread* script, s32* arguments);
    s8 sub_80FA9C4(EventThread* script, s32* arguments);
    s8 sub_80FAA34(EventThread* script, s32* arguments);
    u8 sub_80FAAA0(EventThread* script, s32* arguments);
    s8 sub_80FAB18(EventThread* script, s32* arguments);
    u8 sub_80FAB9C(EventThread* script, s32* arguments);
    s8 sub_80FAC30(EventThread* script, s32* arguments);
    s8 sub_80FAC5C(EventThread* script, s32* arguments);
    s8 sub_80FACA4(EventThread* script, s32* arguments);
    s8 sub_80FACCC(EventThread* script, s32* arguments, u8 index);
    s8 sub_80FAD2C(EventThread* script, s32* arguments);
    bool sub_80FAD6C(EventThread* script);
    void sub_80FADD4();
    void sub_80FAE34();
    void sub_80FAE64(EventThread* script, u8 index);
    void sub_80FAEC4(EventThread* script, u8 index);
    u8 sub_80FAEEC();
    void sub_80FAEFC();
    void sub_80FAF28();
    void sub_80FAF78();
    void sub_80FAF8C(u8* position);
    void sub_80FAFBC();
};

#endif
