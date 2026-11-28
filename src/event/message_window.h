#ifndef MESSAGE_WINDOW_H
#define MESSAGE_WINDOW_H

// The message windows (text boxes) shared by the field, battle and menu event scripts, and the
// reaction bubbles. Implemented in asm/event/message_window.s (0x080E57FC-0x080E9714, rodata
// 0x08200130-0x0820018F, .data 0x083B8F24-0x083B954F, .bss 0x03000FB4-0x03000FBF). The field's
// instances (dword_3000FC8, dword_3000FCC) are globals of src/event/field_event_script.cpp.

// A 0x4C-byte entry of struc_3000FCC::field_4 (windows? see sub_80E9D50)
struct struc_3000FCCEntry {
    u8 pad_0[0x42];
    u8 field_42_0 : 2;
    u8 field_42_2 : 1; // sub_80EB05C waits until it is set
    u8 pad_43[0x9];
};

struct struc_3000FCCData {
    struct struc_3000FCCEntry entries[5]; // Count unknown (at least the ones before field_1B2)
    u8 pad_17C[0x36];
    u8 field_1B2; // Flags tested by sub_80EAEBC
    u8 field_1B3; // Passed to sub_80E7118 by sub_80EB09C
    u8 field_1B4; // Flags: commandWaitForUserInput waits while one is set
};

// Most likely the text box manager.
class struc_3000FCC {
  public:
    u32 field_0;
    struct struc_3000FCCData* field_4;

    struc_3000FCC(void* tiles, int arg2, int arg3); // 0x080E588C
    void sub_80E5AA0(int arg1, int arg2, u16* arg3, int arg4, int arg5, u32* arg6, u32* arg7,
                     u32* arg8);
    void sub_80E5BCC(u8 arg1, s16 x, s16 y, u8 width, u8 height, u16 arg6, u16 flags, u8 arg8,
                     s32 text);
    void sub_80E5FB0(u8 arg1, s16 x, s16 y, u8 width, u8 height, u16 arg6, u16 flags, u8 arg8,
                     u8* text);
    u8 sub_80E635C();
    void sub_80E6E68();
    void sub_80E6FB8(u16 arg1);
    void sub_80E7118(u8 arg1);
    void sub_80E71D0(u8 arg1, s16 arg2, s16 arg3, s16 arg4);
    void sub_80E7438();
    u32 sub_80E92AC(u8* text, int arg2);
    u32 sub_80E9310(u8** texts);
    void sub_80E9330(u16 arg1);
};

// An entry of struc_3000FC8 (4 of them, 16 bytes each)
struct struc_3000FC8Entry {
    struct Sprite* sprite;
    u16 field_4; // sub_80E8E78 puts the sprite at field_4/6 + field_8/A
    u16 field_6;
    u16 field_8; // Screen position (script_cmd_show_reaction_bubble)
    u16 field_A;
    u8 field_C; // Id (sub_80EADEC, sub_80EAE30); EVTS::sub_80EF70C uses it as an object index
    u8 pad_D;
    u8 field_E; // EVTS::sub_80EF70C keeps field_8/A at the screen position of object field_C
    u8 field_F; // Active
};

struct struc_3000FC8 {
    struct struc_3000FC8Entry* entries;
};

#endif
