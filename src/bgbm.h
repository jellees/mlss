#ifndef BGBM_H
#define BGBM_H

#include "global.h"

class BGBM {
  public:
    u8 pad0[0x1C];

    BGBM(u16 arg1, u16 arg2, u8 arg3);
    ~BGBM();
};

#endif // BGBM_H
