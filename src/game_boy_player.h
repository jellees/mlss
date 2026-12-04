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

void startGameBoyPlayerSerial();
void stopGameBoyPlayerSerial();
void startTimedRumble(u16 delay, u16 duration, int hardStop);
void updateRumble();
void hardStopRumble();
void stopRumble();
void startRumble();

#endif
