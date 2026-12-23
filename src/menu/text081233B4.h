#ifndef TEXT081233B4_H
#define TEXT081233B4_H

struct EeprStruct1;
struct struc_203FFF8;

extern struct EeprStruct1* dword_3000FFC;
extern u32 dword_3001000;
extern u8 byte_3001004;
extern u8 byte_3001005;
extern u8 byte_3001006[2];

#pragma interface

class Class_81233B4 {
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
