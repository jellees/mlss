#ifndef GAME_MODE_H
#define GAME_MODE_H

#pragma interface

class GameMode {
  public:
    static void sub_801AF50();
    static void make_fldm_801AF5C(int fromSave);
    static void sub_801AFA0();
    static void sub_801AFE4(int arg0);
    static void sub_801B014();
    static void sub_801B034();
    static void playBuzzerForKeys();
    static void setBuzzerKeys(u16 mask);
};

#endif
