#ifndef TEXT081233B4_H
#define TEXT081233B4_H

#pragma interface

class Class_81233B4 {
  public:
    static int calcChecksum(u8* data, u16 size);
    static u8 sub_81237B0(u8* songIds);
    static u8 sub_81252BC(u8* songIds, int fadeDuration);
};

#endif
