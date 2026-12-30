#ifndef SAVE_H
#define SAVE_H

struct struc_203FFF8;

struct SaveSlotPlayer {
    u16 roomId;
    u8 field_2_0 : 3;
    u8 field_2_3 : 5;
    u8 pad3;
    s16 field_4;
    s16 field_6;
    s16 field_8;
    s16 field_A;
};

struct SaveSlotData {
    u32 field_0_0 : 1;
    u32 field_0_1 : 1;
    u32 field_0_2 : 1;
    u32 leadingBrother : 1; // enum Brother
    u32 field_0_4 : 1;
    u32 brothersTogether : 1;
    u32 field_0_6 : 3;
    u32 field_0_9 : 1;
    u32 brothersForm : 3; // BrothersForm (FieldManager::brothersForm)
    u32 field_0_13 : 5;
    u32 field_0_18 : 1;
    u32 field_0_19 : 1;
    u32 field_0_20 : 10;
    u32 field_0_30 : 2;
    struct SaveSlotPlayer field_4[2];
    struct struc_3000FF4 field_1C; // Copy of *dword_3000FF4
    u8 savedFlags[0x36C]; // Copy of CommonEvent::savedFlags
    u8 variables[0x1A8];  // Copy of CommonEvent::halfwordVariables and savedByteVariables
    u32 field_6EC;
};

struct SaveSlot {
    u8 field_0; // Slot index
    u8 field_1; // Checksum of data
    u8 field_2; // 'A'
    u8 field_3; // 'D'
    struct SaveSlotData data;
    u8 field_6F4[4];
};

struct SaveData {
    char name[6];
    u8 field_6;
    u8 field_7;
    u8 field_8_0 : 3;
    u8 field_8_3 : 1;
    u8 field_8_4 : 1;
    u8 field_8_5 : 1;
    u8 field_8_6 : 1;
    u8 pad9[6];
    u8 field_F; // Checksum of bytes 0x8-0xE
    struct SaveSlot slots[3];
};

extern struct SaveData* gSaveData;
extern u32 dword_3001000;
extern u8 byte_3001004;
extern u8 byte_3001005;
extern u8 byte_3001006[2];

#pragma interface

class Save {
  public:
    static u8 sub_81233B4(void);
    static u8 sub_812378C(int arg0, u8 flags, u8* arg2);
    static u8 sub_81237B0(u8* songIds);
    static void sub_8123BA8(int arg0);
    static u16 sub_8123DC4(u16 block, u16 size);
    static void sub_812418C(void);
    static u16 sub_8124270(u16 block, u16 size);
    static int sub_812454C(void);
    static u8 sub_8124740(struct struc_203FFF8* score, u8 noPause);
    static bool sub_8124978(int arg0, u8 value);
    static void sub_8124C44(u8* buffer, u16 size);
    static u16 sub_8124D84(int arg0, int arg1, u16 block);
    static bool sub_8124E9C(u8* buffer);
    static bool sub_8125000(u8* buffer);
    static struct struc_203FFF8* sub_81251DC(void);
    static u8 sub_81251F0(void);
    static void sub_8125220(u8 flags, u8* unused, u8 volume);
    static u8 sub_81252BC(u8* songIds, int fadeDuration);
    static int calcChecksum(u8* data, u16 size);
};

#endif
