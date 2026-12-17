#include "global.h"
#include "common.h"
#include "heap.h"
#include "main.h"
#include "multi_sio.h"

#define SIO_MULTI_CNT ((struct SioMultiCnt*)REG_ADDR_SIOCNT)

struct MultiSioArea* gMultiSioArea;
struct MultiSio* gMultiSio;

extern u8 MultiSioIntr_start[];
extern u8 MultiSioIntr_end[];
extern u8 MultiSioRecvBufChange_start[];
extern u8 MultiSioRecvBufChange_end[];

static inline u32 CalculateChecksum(u16* p) {
    u32 checksum = 0;
    for (int i = 0; i < 10; i++) {
        checksum += p[i];
    }
    return checksum;
}

void MultiSioInit(void) {
    REG_IME = 0;
    REG_IE &= ~INTR_FLAG_TIMER3;
    REG_IF |= INTR_FLAG_TIMER3;
    REG_IME = 1;

    REG_IME = 0;
    REG_IE &= ~INTR_FLAG_SERIAL;
    REG_IF |= INTR_FLAG_SERIAL;
    REG_IME = 1;

    REG_RCNT = 0;
    REG_SIOCNT = SIO_MULTI_MODE;
    REG_SIOCNT |= SIO_INTR_ENABLE | SIO_115200_BPS;

    gMultiSioArea = (struct MultiSioArea*)operator new(sizeof(struct MultiSioArea), 0, "MSA", 0);
    CpuFill32(0, gMultiSioArea, sizeof(struct MultiSioArea));

    gMultiSio = (struct MultiSio*)operator new(sizeof(struct MultiSio), 0, "MSIO", 0);
    CpuFill32(0, gMultiSio, sizeof(struct MultiSio));

    u32** tmp = (u32**)&gMultiSioArea->recvBufChangeFunc;
    u32 func1 = ((u32)&MultiSioRecvBufChange_end - (u32)&MultiSioRecvBufChange_start);
    u32 func2 = ((u32)&MultiSioIntr_end - (u32)&MultiSioIntr_start);
    *tmp = (u32*)operator new[](((func1 + func2) / 4) * 4, 0, "MFNC", 0);
    gMultiSioArea->intrFunc = (void (*)())((u32)gMultiSioArea->recvBufChangeFunc + ((func1 / 4) * 4));

    CpuCopy32(&MultiSioRecvBufChange_start, gMultiSioArea->recvBufChangeFunc, func1);
    CpuCopy32(&MultiSioIntr_start, gMultiSioArea->intrFunc, func2);

    gMultiSioArea->sendBufCounter = 23;
    gMultiSioArea->recvBufCounter = 23;
    gMultiSioArea->nextSendBufp = (u16*)&gMultiSioArea->sendBuf[0];
    gMultiSioArea->currentSendBufp = (u16*)&gMultiSioArea->sendBuf[1];
    gMultiSioArea->currentRecvBufp = (u16*)&gMultiSioArea->recvBuf[0][0];
    gMultiSioArea->lastRecvBufp = (u16*)&gMultiSioArea->recvBuf[1][0];
    gMultiSioArea->recvCheckBufp = (u16*)&gMultiSioArea->recvBuf[2][0];

    runtime_install_interrupt_callback(1, gMultiSioArea->intrFunc);
    REG_IME = 0;
    REG_IE |= INTR_FLAG_SERIAL;
    REG_IF |= INTR_FLAG_SERIAL;
    REG_IME = 1;
}

void MultiSioStop(void) {
    REG_IME = 0;
    REG_IE &= ~INTR_FLAG_TIMER3;
    REG_IF |= INTR_FLAG_TIMER3;
    REG_IME = 1;

    REG_IME = 0;
    REG_IE &= ~INTR_FLAG_SERIAL;
    REG_IF |= INTR_FLAG_SERIAL;
    REG_IME = 1;

    REG_IME = 0;
    REG_SIOCNT = SIO_MULTI_MODE | SIO_115200_BPS;
    REG_TM3CNT = 0xABFB;
    REG_IME = 1;

    heap_free(gMultiSio);
    heap_free(gMultiSioArea->recvBufChangeFunc);
    heap_free(gMultiSioArea);

    REG_IME = 0;
    gMultiSioArea = NULL;
    gMultiSio = NULL;
    gGameState.field_888_7 = 0;
    REG_IME = 1;
}

void MultiSioMain(void) {
    if (gMultiSioArea == NULL) {
        return;
    }

    struct SioMultiCnt sio = *SIO_MULTI_CNT;
    switch (gMultiSioArea->state) {
        case 0:
            if (gMultiSioArea->recvBufCounter == 23) {
                if (!sio.sd || sio.enable) {
                    break;
                }
                if (!sio.si) {
                    REG_IME = 0;
                    REG_IE &= ~INTR_FLAG_SERIAL;
                    REG_IF |= INTR_FLAG_SERIAL;
                    REG_IME = 1;
                    runtime_install_interrupt_callback(0, gMultiSioArea->intrFunc);
                    REG_TM3CNT = 0xABFB;
                    REG_IME = 0;
                    REG_IE |= INTR_FLAG_TIMER3;
                    REG_IF |= INTR_FLAG_TIMER3;
                    REG_IME = 1;
                    gMultiSioArea->type = MULTI_SIO_PARENT;
                }
            }
            gMultiSioArea->state = 1;
            /* fallthrough  */
        case 1:
            if (gMultiSioArea->connectedFlags != 0) {
                if (gMultiSioArea->field_8 < 8) {
                    gMultiSioArea->field_8 += 1;
                } else {
                    gMultiSioArea->state = 2;
                }
            }
            /* fallthrough  */
        case 2:
            MultiSioRecvDataCheck((u8*)&gMultiSio->recvBuf);
            break;
    }

    gMultiSioArea->frameCounter += 1;
    gMultiSio->recvSuccessFlags = gMultiSioArea->recvSuccessFlags;
    gMultiSio->isParent = (gMultiSioArea->type == MULTI_SIO_PARENT);
    gMultiSio->connectedFlags = gMultiSioArea->connectedFlags;
    gMultiSio->error = (gMultiSioArea->error != 0);
    gMultiSio->field_1_5 = (sio.id > 3); // id is only 2 bits, 0-3, condition always false
    gMultiSio->field_1_6 = gMultiSioArea->field_8 >> 3;

    if (!(gMultiSio->connectedFlags & 1) || (gMultiSio->isParent)) {
        gGameState.field_888_7 = 0;
    } else {
        gGameState.field_888_7 = 1;
    }

    if (gMultiSio->parentConnected) {
        return;
    }

    if (gMultiSio->connectedFlags & 1) {
        gMultiSio->id = SIO_MULTI_CNT->id;
        gMultiSio->parentConnected = 1;
    }
}

void MultiSioSendDataSet(void) {
    ((struct MultiSioPacket*)gMultiSioArea->nextSendBufp)->frameCounter = gMultiSioArea->frameCounter;
    ((struct MultiSioPacket*)gMultiSioArea->nextSendBufp)->recvErrorFlags =
        gMultiSioArea->connectedFlags ^ gMultiSioArea->recvSuccessFlags;
    ((struct MultiSioPacket*)gMultiSioArea->nextSendBufp)->checksum = 0;
    CpuCopy32(&gMultiSio->sendBuf, &((struct MultiSioPacket*)gMultiSioArea->nextSendBufp)->data,
              MULTI_SIO_BLOCK_SIZE);
    ((struct MultiSioPacket*)gMultiSioArea->nextSendBufp)->checksum =
        ~CalculateChecksum((u16*)gMultiSioArea->nextSendBufp) - 12;
    gMultiSioArea->sendReadyFlag = 1;
}

u8 MultiSioRecvDataCheck(u8* recvp) {
    u8 syncRecvFlag = gMultiSioArea->recvBufChangeFunc();
    gMultiSioArea->recvSuccessFlags = 0;

    if (syncRecvFlag) {
        for (int i = 0; i < 4; i++) {
            struct MultiSioPacket* recvCheckBufp =
                &((struct MultiSioPacket*)gMultiSioArea->recvCheckBufp)[i];
            u32 checksum = CalculateChecksum((u16*)recvCheckBufp);
            if ((s16)checksum == (-1 - 12)) {
                CpuCopy32(&recvCheckBufp->data, &recvp[i * 0x10], MULTI_SIO_BLOCK_SIZE);
                gMultiSioArea->recvSuccessFlags |= (1 << i);
            }
            CpuFill32(0, &recvCheckBufp->data, MULTI_SIO_BLOCK_SIZE);
        }
    }

    gMultiSioArea->connectedFlags |= gMultiSioArea->recvSuccessFlags;
    return gMultiSioArea->recvSuccessFlags;
}

void MultiSioVBlank(void) {
    u16* tmp;

    if (gMultiSioArea == NULL) {
        return;
    }

    if (gMultiSioArea->type != MULTI_SIO_CHILD) {
        if ((gMultiSioArea->state != 0) && (gMultiSioArea->startFlag)) {
            gMultiSioArea->recvBufCounter = -2;
            tmp = gMultiSioArea->lastRecvBufp;
            gMultiSioArea->lastRecvBufp = gMultiSioArea->currentRecvBufp;
            gMultiSioArea->currentRecvBufp = tmp;

            if (gMultiSioArea->sendReadyFlag != 0) {
                tmp = gMultiSioArea->currentSendBufp;
                gMultiSioArea->currentSendBufp = gMultiSioArea->nextSendBufp;
                gMultiSioArea->nextSendBufp = tmp;
                gMultiSioArea->sendReadyFlag = 0;
                gMultiSioArea->sendBufCounter = 0;
            }

            gMultiSioArea->error = SIO_MULTI_CNT->error;
            SIO_MULTI_CNT->data = 0xFEFE;
            REG_SIOCNT |= SIO_ENABLE;
            REG_TM3CNT_H = TIMER_ENABLE | TIMER_INTR_ENABLE | TIMER_1CLK;
        }
    } else {
        if (!gMultiSioArea->serialIntrFinished) {
            REG_IME = 0;
            INTR_CHECK |= INTR_FLAG_SERIAL;
            REG_IME = 1;
        }
        gMultiSioArea->serialIntrFinished = FALSE;
    }
}

void MultiSioStart(void) {
    if (gMultiSioArea->type != MULTI_SIO_CHILD) {
        gMultiSioArea->startFlag = TRUE;
    }
}
