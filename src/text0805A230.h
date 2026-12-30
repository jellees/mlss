#ifndef TEXT0805A230_H
#define TEXT0805A230_H

#include "process.h"

#pragma interface

class struc_8CDC2A8 : public Process {
  public:
    s16 field_1C;
    u16 field_1E;
    u16 field_20;
    u16 field_22;
    u16 field_24;
    u16 field_26;
    s16 field_28;
    s16 field_2A;
    u8 field_2C;
    u8 field_2D;
    u8 field_2E;
    u8 pad2F;
    s16 field_30;
    s16 field_32;
    s16 field_34;
    s16 field_36;
    u8* bbmw;
    u8* bbmd;
    u8* bbcm;
    u8* bbcl;
    u8 pad48[0x720];
    void* field_768;

    struc_8CDC2A8(u8 priority, char* label, u16 arg3, u16 arg4, u16 arg5, void* arg6);
    virtual void update();
    void sub_805A618();
    void sub_805A6EC();
    void sub_805A7C0();
    void sub_805A900();
    void sub_805A95C();
    void sub_805AC98();
    void sub_805AEC8();
    void sub_805B074();
};

#endif
