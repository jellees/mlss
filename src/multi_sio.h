#ifndef MULTI_SIO_H
#define MULTI_SIO_H

#include "global.h"

#define MULTI_SIO_BLOCK_SIZE 16

#define MULTI_SIO_PARENT        0x0008
#define MULTI_SIO_CHILD         0x0000

struct MultiSioPacket {
    u8 frameCounter;
    u8 recvErrorFlags;
    u16 checksum;
    u16 data[MULTI_SIO_BLOCK_SIZE / sizeof(u16)];
    u16 overrunCatch[2];
};

struct MultiSioArea {
    u8 type;
    u8 state;
    u8 connectedFlags;
    u8 recvSuccessFlags;
    u8 sendReadyFlag;
    u8 syncRecvFlag;
    u8 startFlag;
    u8 error;
    u8 field_8;
    u8 serialIntrFinished;
    u8 padA[0xB - 0xA];
    u8 frameCounter;
    u8 padC[0x14 - 0xC];

    s32 sendBufCounter;
    s32 recvBufCounter;

    u16* nextSendBufp;
    u16* currentSendBufp;
    u16* currentRecvBufp;
    u16* lastRecvBufp;
    u16* recvCheckBufp;

    struct MultiSioPacket sendBuf[2];
    struct MultiSioPacket recvBuf[3][4];

    u8 (*volatile recvBufChangeFunc)();
    void (*intrFunc)();
};

extern struct MultiSioArea* gMultiSioArea;

struct MultiSio {
    u32 id : 2;
    u32 parentConnected : 1;
    u32 recvSuccessFlags : 4;
    u32 isParent : 1;
    u32 connectedFlags : 4;
    u32 error : 1;
    u32 field_1_5 : 1;
    u32 field_1_6 : 1;
    u16 sendBuf[MULTI_SIO_BLOCK_SIZE / sizeof(u16)];
    u16 recvBuf[4 * (MULTI_SIO_BLOCK_SIZE / sizeof(u16))];
};

extern struct MultiSio* gMultiSio;

void MultiSioInit(void);
void MultiSioStop(void);
void MultiSioMain(void);
void MultiSioSendDataSet(void);
u8 MultiSioRecvDataCheck(u8* recvp);
void MultiSioVBlank(void);
void MultiSioStart(void);

#endif
