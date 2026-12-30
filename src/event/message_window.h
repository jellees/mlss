#ifndef MESSAGE_WINDOW_H
#define MESSAGE_WINDOW_H

struct struc_3000FCCEntry {
    struct struc_15 printer;
    u8 field_14[0x14];
    u8* field_28;
    u8* tiles;
    u16 field_30;
    u16 field_32;
    s16 x;
    s16 y;
    u8 width;
    u8 height;
    u16 field_3A;
    u16 flags;
    u8 pad_3E[0x2];
    u32 field_40 : 8;
    u32 field_41_0 : 3;
    u32 field_41_3 : 2;
    u32 field_41_5 : 3;
    u32 field_42_0 : 1;
    u32 field_42_1 : 1;
    u32 field_42_2 : 1;
    u32 field_42_3 : 4;
    u32 field_42_7 : 1;
    u32 field_43_0 : 1;
    u32 field_43_1 : 1;
    u32 field_43_2 : 1;
    u32 field_43_3 : 5;
    u32 field_44;
    u32 field_48;
};

struct struc_3000FCCData {
    struct struc_3000FCCEntry entries[5];
    void* field_17C;
    u8* field_180;
    u16* tilemap;
    u16* bgControl;
    u16* bgHorizontalOffset;
    u16* bgVerticalOffset;
    u32 field_194;
    s16 field_198;
    s16 field_19A;
    s16 field_19C;
    s16 field_19E;
    s16 field_1A0;
    s16 field_1A2;
    s16 field_1A4;
    s16 field_1A6;
    s16 left;
    s16 top;
    s16 right;
    s16 bottom;
    u16 field_1B0;
    u8 field_1B2;
    u8 field_1B3;
    u8 field_1B4;
    u8 field_1B5;
    u16 field_1B6_0 : 1;
    u16 field_1B6_1 : 3;
    u16 field_1B6_4 : 1;
    u16 field_1B6_5 : 1;
    u16 field_1B6_6 : 1;
    u16 bg : 2;
    u16 palette : 4;
    u16 field_1B6_13 : 3;
    u32 field_1B8_0 : 1;
    u32 field_1B8_1 : 1;
    u32 field_1B8_2 : 1;
    u32 field_1B8_3 : 5;
    u32 field_1B8_8 : 24;
};

struct struc_3000FBC {
    u32* field_0;
    u32* field_4;
    u32* field_8;
    u8* field_C;
    u8 field_10[0x24];
};

struct struc_80E94ACEntry {
    struct struc_80E94ACEntry* next;
    u32 address;
    u32 size;
};

class struc_80E94AC {
  public:
    struct struc_80E94ACEntry* field_0;
    struct struc_80E94ACEntry* field_4;
    struct struc_80E94ACEntry* field_8;
    struct struc_80E94ACEntry* field_C;

    struc_80E94AC(void* tiles, int size, int count);
    ~struc_80E94AC();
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

struct struc_3000FC8Entry {
    struct Sprite* sprite;
    u16 field_4;
    u16 field_6;
    u16 field_8;
    u16 field_A;
    u8 field_C;
    u8 field_D;
    u8 field_E;
    u8 field_F;
};

// Probably reaction bubble.
struct struc_3000FC8 {
    struct struc_3000FC8Entry* entries;

    struc_3000FC8();
    ~struc_3000FC8();
    u8 sub_80E8878(u8 id, u8 animation, u8 follow, s16 x, s16 y, u8 arg6);
    void sub_80E8E78(u8 index);
    u8 sub_80E8EA0(u8 index);
    void sub_80E8EE0(u8 index);
};

u32 sub_80E8944(struct struc_15 printer, int arg1);
void sub_80E95F4(s16 brother, s16 group, s16 bit);
void sub_80E9688(s16 brother, s16 group, s16 bit);

#endif
