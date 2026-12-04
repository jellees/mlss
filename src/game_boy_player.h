#ifndef GAME_BOY_PLAYER_H
#define GAME_BOY_PLAYER_H

#include "process.h"

#pragma interface

class GameBoyPlayerLogo : public Process {
  public:
    s8 brightness;
    u16 dpadInput;
    u16 previousDpadInput;
    u32 frames;
    u32 previousFrames;
    void (*finishCallback)(void);

    GameBoyPlayerLogo(u8 priority, char* label, void (*finishCallback)(void));
    ~GameBoyPlayerLogo();
    virtual void update();
};

void sub_801A548();
void sub_801A6B0();
void sub_801ABE8(u16 arg0, u16 arg1, int arg2);
void sub_801AC7C();
void sub_801AD3C();
void sub_801AD80();
void sub_801ADC0();

#endif
