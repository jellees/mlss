#ifndef MESSAGE_WINDOW_H
#define MESSAGE_WINDOW_H

// The message windows (text boxes) shared by the field, battle and menu event scripts, and the
// reaction bubbles. Implemented in message_window.cpp (0x080E57FC-0x080E9713, rodata 0x08200130-
// 0x0820018F, .data 0x083B8F24-0x083B954F, .bss 0x03000FB4-0x03000FBF). The field's
// instances (dword_3000FC8, dword_3000FCC) are globals of src/event/field_event_script.cpp.

// A 0x4C-byte entry of struc_3000FCC::field_4 (windows? see sub_80E9D50)
struct struc_3000FCCEntry {
    struct struc_15 printer; // Text printer (sub_8199D78, sub_8199D5C)
    u8 field_14[0x14];       // Buffer of sub_80E8C28/sub_80E8D20 (control codes 14-16)
    u8* field_28;            // Text position to resume at after an inserted text (control codes 13-16)
    u8* tiles;    // Tile buffer of the window, at its VRAM address + struc_3000FCCData::field_194
    u16 field_30; // Offset in tiles of the changed part, whose size is field_32 (sub_80E906C)
    u16 field_32; // Set when characters were printed this frame; the tiles are then copied to VRAM
    s16 x;
    s16 y;
    u8 width; // In tiles, frame included
    u8 height;
    u16 field_3A;
    u16 flags; // Bits 0-2: frame style (sub_80E5BCC)
    u8 pad_3E[0x2];
    u32 field_40 : 8;
    u32 field_41_0 : 3;
    u32 field_41_3 : 2;
    u32 field_41_5 : 3; // Sound effect index (word_83B9512), stopped by the destructor
    u32 field_42_0 : 1;
    u32 field_42_1 : 1;
    u32 field_42_2 : 1; // sub_80EB05C waits until it is set
    u32 field_42_3 : 4;
    u32 field_42_7 : 1; // Sprite OAM bit 13 (sub_80E7A84); set for sprites at the top (sub_80E84BC)
    u32 field_43_0 : 1; // Sprite horizontal flip (OAM bit 12)
    u32 field_43_1 : 1; // Sprite OAM attr1 bit 14 (size)
    u32 field_43_2 : 1; // Sprite OAM attr0 bit 15 (shape)
    u32 field_43_3 : 5; // Sprite tile
    u32 field_44;       // Sprite x offset (sub_80E84BC, sub_80E7A84)
    u32 field_48;       // Sprite y offset
};

struct struc_3000FCCData {
    struct struc_3000FCCEntry entries[5]; // Count unknown (at least the ones before field_1B2)
    void* field_17C;                      // "AERW" buffer (size + 0x20 bytes)
    u8* field_180;                        // Window frame tiles (byte_83B8F64)
    u16* tilemap;                         // Set by sub_80E5AA0
    u16* bgControl;                       // Shadow BGxCNT of the windows' background
    u16* bgHorizontalOffset;              // Shadow BGxHOFS
    u16* bgVerticalOffset;                // Shadow BGxVOFS
    u32 field_194;                        // field_17C aligned to 32 bytes, minus the tiles address
    s16 field_198;                        // Cleared with field_19A by sub_80E6E68
    s16 field_19A;
    s16 field_19C; // field_19C-field_1A6: window move distance, step and progress? (sub_80E71D0)
    s16 field_19E;
    s16 field_1A0;
    s16 field_1A2;
    s16 field_1A4;
    s16 field_1A6;
    s16 left; // Window 0 bounds around the open windows (sub_80E71D0)
    s16 top;
    s16 right;
    s16 bottom;
    u16 field_1B0;
    u8 field_1B2; // Flags tested by sub_80EAEBC
    u8 field_1B3; // Passed to sub_80E7118 by sub_80EB09C
    u8 field_1B4; // Flags: commandWaitForUserInput waits while one is set
    u8 field_1B5; // Window index of control code 17 (sub_80E635C)
    u16 field_1B6_0 : 1;
    u16 field_1B6_1 : 3; // Frame counter (sub_80E635C)
    u16 field_1B6_4 : 1;
    u16 field_1B6_5 : 1;
    u16 field_1B6_6 : 1;
    u16 bg : 2;
    u16 palette : 4;
    u16 field_1B6_13 : 3;
    u32 field_1B8_0 : 1;
    u32 field_1B8_1 : 1; // sub_80E635C doesn't call sub_80E7118 while set
    u32 field_1B8_2 : 1; // Window 0 is on (sub_80E6E68 turns it off)
    u32 field_1B8_3 : 5;
    u32 field_1B8_8 : 24;
};

// The 0x34-byte "AMS2" buffer (dword_3000FBC).
struct struc_3000FBC {
    u32* field_0; // field_0-field_8 are set by sub_80E5AA0
    u32* field_4;
    u32* field_8;
    u8* field_C;       // Text position to resume at after an inserted text (sub_80E8B84)
    u8 field_10[0x24]; // Buffer of sub_80E8C28/sub_80E8D20 (sub_80E8B84)
};

// "AMCW". Gets the tile area of struc_3000FCC's constructor; keeps count 12-byte entries ("AMBW"),
// the first of which covers the whole area.
struct struc_80E94ACEntry {
    struct struc_80E94ACEntry* next;
    u32 address; // Of the tiles
    u32 size;
};

class struc_80E94AC {
  public:
    struct struc_80E94ACEntry* field_0; // Tiles in use
    struct struc_80E94ACEntry* field_4; // Free tiles, sorted by address
    struct struc_80E94ACEntry* field_8; // Unused entries
    struct struc_80E94ACEntry* field_C; // "AMBW"

    struc_80E94AC(void* tiles, int size, int count); // 0x080E94AC
    ~struc_80E94AC();                                // 0x080E9484
    void sub_80E9384(u32 address);
    void* sub_80E9414(u32 size);
};

// Most likely the text box manager.
class struc_3000FCC {
  public:
    struc_80E94AC* field_0;
    struct struc_3000FCCData* field_4;

    struc_3000FCC(void* tiles, int size, int count);
    ~struc_3000FCC();
    void sub_80E5AA0(u8 bg, u8 palette, u16* tilemap, u8 arg4, u16 arg5, u32* arg6, u32* arg7,
                     u32* arg8);
    void sub_80E5BCC(u8 arg1, s16 x, s16 y, u8 width, u8 height, u16 arg6, u16 flags, u8 arg8,
                     s32 text);
    void sub_80E5FB0(u8 arg1, s16 x, s16 y, u8 width, u8 height, u16 arg6, u16 flags, u8 arg8,
                     u8* text);
    u16 sub_80E635C();
    void sub_80E6E68();
    void sub_80E6FB8(u16 arg1);
    void sub_80E7118(u8 arg1);
    void sub_80E71D0(u8 flags, s16 x, s16 y, s16 speed);
    void sub_80E7438();
    void sub_80E76B8(struct struc_3000FB8* cursor);
    void sub_80E7A84(struct struc_3000FCCEntry* entry, u16 index);
    void sub_80E7B48(u8* tiles, s16 x, s16 y, u8 width, u8 height);
    void sub_80E7E0C(u8* tiles, s16 x, s16 y, u8 width, u8 height);
    void sub_80E8228(u8* tiles, s16 x, s16 y, u8 width, u8 height);
    void sub_80E85C4(struct struc_3000FCCEntry* entry);
    void sub_80E84BC(struct struc_3000FCCEntry* entry, u8 index, u8 width, u8 height, u16 arg5,
                     u16 flags);
    u16 sub_80E8F1C(u32 arg1);
    void sub_80E8F38(u16 sfx, u16 state);
    void sub_80E8FB8(struct struc_3000FCCEntry* entry, u16 x, u16 y, u8 width, u8 height);
    void sub_80E906C(struct struc_3000FCCEntry* entry, s16 arg2, s16 arg3, s16 arg4, s16 arg5);
    void sub_80E90CC(u8* tiles, s16 x, s16 y, u8 width, u8 height);
    void sub_80E9140(u8* tiles, s16 x, s16 y, u8 width, u8 height);
    void sub_80E91B4(u8* tiles, s16 x, s16 y, u8 width, u8 height);
    void sub_80E9228(u8* tiles, s16 x, s16 y, u8 width, u8 height);
    void sub_80E926C(u8* tiles, s16 x, s16 y, u8 width, u8 height, u32 color);
    struc_80E94AC* sub_80E92A8();
    u32 sub_80E92AC(u8* text, int arg2);
    u32 sub_80E9310(u8** texts);
    void sub_80E9330(u16 index);
};

// An entry of struc_3000FC8 (4 of them, 16 bytes each)
struct struc_3000FC8Entry {
    struct Sprite* sprite;
    u16 field_4; // sub_80E8E78 puts the sprite at field_4/6 + field_8/A
    u16 field_6;
    u16 field_8; // Screen position (script_cmd_show_reaction_bubble)
    u16 field_A;
    u8 field_C; // Id (sub_80EADEC, sub_80EAE30); EVTS::sub_80EF70C uses it as an object index
    u8 field_D; // Set by struc_3000FC8::sub_80E8878 (arguments[5] of script_cmd_show_reaction_bubble)
    u8 field_E; // EVTS::sub_80EF70C keeps field_8/A at the screen position of object field_C
    u8 field_F; // Active
};

// The reaction bubbles ("ABPW" entries).
struct struc_3000FC8 {
    struct struc_3000FC8Entry* entries;

    struc_3000FC8();  // 0x080E87E4
    ~struc_3000FC8(); // 0x080E8EFC
    u8 sub_80E8878(u8 id, u8 animation, u8 follow, s16 x, s16 y, u8 arg6);
    void sub_80E8E78(u8 index);
    u8 sub_80E8EA0(u8 index);
    void sub_80E8EE0(u8 index);
};

u32 sub_80E8944(struct struc_15 printer, int arg1);
void sub_80E95F4(s16 brother, s16 group, s16 bit);
void sub_80E9688(s16 brother, s16 group, s16 bit);

#endif
