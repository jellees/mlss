#pragma implementation "game_boy_player.h"

#include "global.h"
#include "common.h"
#include "main.h"
#include "heap.h"
#include "process.h"
#include "game_boy_player.h"

enum GameBoyPlayerSerialState {
    SERIAL_STATE_OFF,
    SERIAL_STATE_HANDSHAKE,
    SERIAL_STATE_CONNECT,
    SERIAL_STATE_CONFIRM,
    SERIAL_STATE_RUMBLE,
    SERIAL_STATE_STOPPING,
    SERIAL_STATE_TIMED_OUT
};

enum RumbleCommand { RUMBLE_COMMAND_STOP, RUMBLE_COMMAND_HARD_STOP, RUMBLE_COMMAND_START };

enum RumbleTimerState { RUMBLE_TIMER_IDLE, RUMBLE_TIMER_DELAY, RUMBLE_TIMER_ACTIVE };

/**
 * ID the Game Boy Player sends after the handshake.
 */
#define GAME_BOY_PLAYER_ID 0x8002

struct GameBoyPlayerSerial {
    u8 enabled : 1;
    u8 state : 3;              // GameBoyPlayerSerialState
    u8 rumbleCommand : 2;      // RumbleCommand
    u8 rumbleCommandShift : 2; // In steps of 2 bits, always 0
    u32 sentPacket;
    u32 receivedPacket;
    u32 receivedPayload; // Bit 0 of the payload received in SERIAL_STATE_CONNECT, sent back afterwards
};

struct RumbleTimer {
    u8 state : 2; // RumbleTimerState
    u8 hardStop : 1;
    u16 duration;
    u16 framesLeft; // Of the delay or the rumble, 0 = rumble until stopped
};

/**
 * State of the "NINTENDO" handshake, the same as struct RfuSIO32Id in Nintendo's librfu.
 */
struct GameBoyPlayerHandshake {
    u8 masterMode; // 0 = slave, 1 = master. Always 0.
    u16 count;     // Number of correct replies, index in sHandshakeKey
    u16 sendId;
    u16 receiveId;
    u16 reserved;
    u16 lastId;
};

struct GameBoyPlayerSerial gGameBoyPlayerSerial;
struct RumbleTimer gRumbleTimer;
struct GameBoyPlayerHandshake gGameBoyPlayerHandshake;

// "NINTENDO"
static const u16 sHandshakeKey[] = { 0x494E, 0x544E, 0x4E45, 0x4F44 };

static const u16 sLogoPalette[] ALIGNED(4) = {
#include "assets/game_boy_player/logo.gbapal.inc"
};

static const u8 sLogoTiles[] ALIGNED(4) = {
#include "assets/game_boy_player/logo.8bpp.inc"
};

static const u8 sLogoTilemap[] ALIGNED(4) = {
#include "assets/game_boy_player/logo_tilemap.bin.inc"
};

static void sio32Interrupt();
static int sio32ValidateResponse(u8 state);
static u32 sio32BuildCommand(u8 state);
static void resetRumbleTimer();
static void sio32TimeoutInterrupt();
static u32 encodeRumbleCommand(u32 command);
static u8 sio32VerifyChecksum();

GameBoyPlayerLogo::GameBoyPlayerLogo(u8 priority, char* label, void (*finishCallback)(void))
    : Process(priority, label) {
    gGameState.field_88A_3 = 0;
    brightness = 16;
    this->finishCallback = finishCallback;
    dpadInput = 0;
    previousDpadInput = 0;
    frames = 0;
    previousFrames = 0;
    CpuFastSet(sLogoPalette, (void*)0x2000080, 128);
    sub_8018218((void*)sLogoTiles, (void*)BG_CHAR_ADDR(2), sizeof(sLogoTiles), 32, 0);
    sub_8018218((void*)sLogoTilemap, (void*)BG_SCREEN_ADDR(0), sizeof(sLogoTilemap), 32, 0);
    gGameState.field_884 |= 0xFFFF;
    gGameState.field_2 = 0xFFFF;
    sub_8017E34();
    BUFFER_REG_BLDCNT = BLDCNT_TGT1_ALL | BLDCNT_EFFECT_LIGHTEN;
    BUFFER_REG_BLDY = 16;
    BUFFER_REG_BG0CNT = BGCNT_CHARBASE(2) | BGCNT_256COLOR;
    BUFFER_REG_DISPCNT = DISPCNT_OBJ_1D_MAP | DISPCNT_BG0_ON;
}

inline GameBoyPlayerLogo::~GameBoyPlayerLogo() {
    gGameState.field_88A_3 = 1;
    BUFFER_REG_DISPCNT = 0;
    BUFFER_REG_BLDCNT = 0;
}

void GameBoyPlayerLogo::update() {
    u16 dpadHeld;

    switch (state) {
        case 0:
            brightness--;
            BUFFER_REG_BLDY = brightness;
            if (brightness == 0) {
                brightness = 50;
                state++;
            }
            break;

        case 1:
            brightness--;
            if (brightness == 0) {
                brightness = 16;
                state++;
            }
            break;

        case 2:
            brightness--;
            BUFFER_REG_BLDY = 16 - brightness;
            if (brightness == 0) {
                delete this;

                if (finishCallback != NULL) {
                    finishCallback();
                }

                return;
            }
    }

    previousDpadInput = dpadInput;
    dpadInput = DPAD_ANY & ~REG_KEYINPUT;
    dpadHeld = dpadInput & ~previousDpadInput & DPAD_ANY;

    if (dpadHeld == DPAD_ANY) {
        previousFrames = frames;
        frames = Process::frames;
        if (previousFrames != 0 && frames - previousFrames < 4) {
            gGameState.isGameBoyPlayer = true;
            gGameBoyPlayerSerial.state = SERIAL_STATE_OFF;
        }
    }
}

void startGameBoyPlayerSerial() {
    if (gGameState.isGameBoyPlayer == 1) {
        resetRumbleTimer();
        gGameBoyPlayerSerial.rumbleCommand = RUMBLE_COMMAND_STOP;
        gGameBoyPlayerSerial.rumbleCommandShift = 0;
        gGameBoyPlayerSerial.enabled = 1;

        REG_IME = 0;
        REG_IE &= ~INTR_FLAG_TIMER3;
        REG_IF |= INTR_FLAG_TIMER3;
        REG_IME = 1;

        REG_IME = 0;
        REG_IE &= ~INTR_FLAG_SERIAL;
        REG_IF |= INTR_FLAG_SERIAL;
        REG_IME = 1;

        REG_RCNT = 0;
        REG_SIOCNT = SIO_32BIT_MODE | SIO_MULTI_SD;
        REG_SIOCNT |= SIO_INTR_ENABLE;

        runtime_install_interrupt_callback(1, sio32Interrupt);
        runtime_install_interrupt_callback(0, sio32TimeoutInterrupt);

        REG_IME = 0;
        REG_IE |= INTR_FLAG_SERIAL;
        REG_IF |= INTR_FLAG_SERIAL;
        REG_IME = 1;

        REG_IME = 0;
        REG_IE |= INTR_FLAG_TIMER3;
        REG_IF |= INTR_FLAG_TIMER3;
        REG_IME = 1;

        ((struct SioNormalCnt*)REG_ADDR_SIOCNT)->internalClock = 0;
        gGameBoyPlayerSerial.state = SERIAL_STATE_HANDSHAKE;
        CpuFill32(0, &gGameBoyPlayerHandshake, sizeof(gGameBoyPlayerHandshake));

        REG_IME = 0;
        REG_SIOCNT |= SIO_START;
        REG_IME = 1;

        REG_TM3CNT_L = 0x8000;
        REG_TM3CNT_H = TIMER_ENABLE | TIMER_INTR_ENABLE | TIMER_64CLK;
    }
}

void stopGameBoyPlayerSerial() {
    if (gGameState.isGameBoyPlayer == 1) {
        gGameBoyPlayerSerial.enabled = 0;
        gGameBoyPlayerSerial.state = SERIAL_STATE_OFF;
        gGameBoyPlayerSerial.rumbleCommand = RUMBLE_COMMAND_STOP;

        REG_IME = 0;
        REG_IE &= ~INTR_FLAG_TIMER3;
        REG_IF |= INTR_FLAG_TIMER3;
        REG_IME = 1;

        REG_IME = 0;
        REG_IE &= ~INTR_FLAG_SERIAL;
        REG_IF |= INTR_FLAG_SERIAL;
        REG_IME = 1;

        REG_IME = 0;
        REG_SIOCNT = SIO_MULTI_MODE;
        REG_TM3CNT = 0x8000;
        REG_IME = 1;
    }
}

/**
 * Serial interrupt. The handshake is the same as Sio32IDIntr in Nintendo's librfu. Pokemon Pinball:
 * Ruby & Sapphire has almost the same Game Boy Player code (gbplayer.c in its decompilation).
 */
static void sio32Interrupt() {
    gGameBoyPlayerSerial.receivedPacket = REG_SIODATA32;
    REG_TM3CNT_H = 0;
    REG_TM3CNT_L = 0x8000;

    switch (gGameBoyPlayerSerial.state) {
        case SERIAL_STATE_HANDSHAKE: {
            u32 data = REG_SIODATA32;
            u32 receivedHalfword = (data << (16 * gGameBoyPlayerHandshake.masterMode)) >> 16;
            data = (data << (16 * (1 - gGameBoyPlayerHandshake.masterMode))) >> 16;

            if (gGameBoyPlayerHandshake.lastId == 0) {
                u16 received = receivedHalfword;

                if (received == gGameBoyPlayerHandshake.receiveId) {
                    if (gGameBoyPlayerHandshake.count <= 3) {
                        if (received == (u16)~gGameBoyPlayerHandshake.sendId
                            && data == (u16)~gGameBoyPlayerHandshake.receiveId) {
                            gGameBoyPlayerHandshake.count++;
                        }
                    } else {
                        gGameBoyPlayerHandshake.lastId = data;
                        if (data == GAME_BOY_PLAYER_ID) {
                            gGameBoyPlayerSerial.state = SERIAL_STATE_CONNECT;
                            gGameBoyPlayerSerial.sentPacket =
                                sio32BuildCommand(gGameBoyPlayerSerial.state);
                            REG_SIODATA32 = gGameBoyPlayerSerial.sentPacket;
                            gGameBoyPlayerHandshake.count = 0;
                            break;
                        }
                        gGameBoyPlayerHandshake.lastId = 0;
                        gGameBoyPlayerHandshake.count = 0;
                    }
                } else {
                    gGameBoyPlayerHandshake.count = 0;
                }
            }

            if (gGameBoyPlayerHandshake.count < 4) {
                gGameBoyPlayerHandshake.sendId = *(gGameBoyPlayerHandshake.count + sHandshakeKey);
            } else {
                gGameBoyPlayerHandshake.sendId = 0x8000;
            }
            gGameBoyPlayerHandshake.receiveId = ~data;
            REG_SIODATA32 =
                (gGameBoyPlayerHandshake.sendId << (16 * (1 - gGameBoyPlayerHandshake.masterMode)))
                + (gGameBoyPlayerHandshake.receiveId << (16 * gGameBoyPlayerHandshake.masterMode));
            break;
        }

        case SERIAL_STATE_CONNECT:
            if (sio32ValidateResponse(gGameBoyPlayerSerial.state)) {
                gGameBoyPlayerHandshake.count = 0;
                CpuFill32(0, &gGameBoyPlayerHandshake, sizeof(gGameBoyPlayerHandshake));
                gGameBoyPlayerSerial.state = SERIAL_STATE_HANDSHAKE;
            } else {
                gGameBoyPlayerSerial.state = SERIAL_STATE_CONFIRM;
            }
            if (!gGameBoyPlayerSerial.enabled) {
                gGameBoyPlayerSerial.state = SERIAL_STATE_STOPPING;
            }
            gGameBoyPlayerSerial.sentPacket = sio32BuildCommand(gGameBoyPlayerSerial.state);
            REG_SIODATA32 = gGameBoyPlayerSerial.sentPacket;
            break;

        case SERIAL_STATE_CONFIRM:
            if (sio32ValidateResponse(gGameBoyPlayerSerial.state)) {
                gGameBoyPlayerHandshake.count = 0;
                CpuFill32(0, &gGameBoyPlayerHandshake, sizeof(gGameBoyPlayerHandshake));
                gGameBoyPlayerSerial.state = SERIAL_STATE_HANDSHAKE;
            } else {
                gGameBoyPlayerSerial.state = SERIAL_STATE_RUMBLE;
            }
            if (!gGameBoyPlayerSerial.enabled) {
                gGameBoyPlayerSerial.state = SERIAL_STATE_STOPPING;
            }
            gGameBoyPlayerSerial.sentPacket = sio32BuildCommand(gGameBoyPlayerSerial.state);
            REG_SIODATA32 = gGameBoyPlayerSerial.sentPacket;
            break;

        case SERIAL_STATE_RUMBLE:
            if (sio32ValidateResponse(gGameBoyPlayerSerial.state)) {
                gGameBoyPlayerHandshake.count = 0;
                CpuFill32(0, &gGameBoyPlayerHandshake, sizeof(gGameBoyPlayerHandshake));
                gGameBoyPlayerSerial.state = SERIAL_STATE_HANDSHAKE;
            }
            if (!gGameBoyPlayerSerial.enabled) {
                gGameBoyPlayerSerial.state = SERIAL_STATE_STOPPING;
            }
            gGameBoyPlayerSerial.sentPacket = sio32BuildCommand(gGameBoyPlayerSerial.state);
            REG_SIODATA32 = gGameBoyPlayerSerial.sentPacket;
            break;

        case SERIAL_STATE_STOPPING:
        case SERIAL_STATE_TIMED_OUT:
        default:
            REG_IME = 0;
            REG_IE &= ~INTR_FLAG_SERIAL;
            REG_IME = 1;
            return;
    }

    REG_SIOCNT |= SIO_START;
    REG_TM3CNT_H = TIMER_ENABLE | TIMER_INTR_ENABLE | TIMER_64CLK;
}

/**
 * Returns 1 if the received packet is wrong.
 */
static int sio32ValidateResponse(u8 state) {
    u32 command = gGameBoyPlayerSerial.receivedPacket >> 28;

    if (sio32VerifyChecksum()) {
        return 1;
    }

    switch (state) {
        case SERIAL_STATE_CONNECT:
            gGameBoyPlayerSerial.receivedPayload =
                ((gGameBoyPlayerSerial.receivedPacket << 4) >> 8) & 1;
            if (command != 1) {
                return 1;
            }
            break;

        case SERIAL_STATE_CONFIRM:
            if (command != 2
                || gGameBoyPlayerSerial.receivedPayload
                       != (gGameBoyPlayerSerial.receivedPacket << 4) >> 8) {
                return 1;
            }
            break;

        case SERIAL_STATE_RUMBLE:
            if (command != 3) {
                return 1;
            }
            break;

        default:
            return 1;
    }

    return 0;
}

/**
 * Creates a packet: the command (bits 28-31), the payload (bits 4-27) and their checksum (bits 0-3).
 */
static inline u32 sio32EncodePacket(u32 command, u32 payload) {
    u32 data = ((payload & 0xFFFFFF) << 4) | (command << 28);
    u8 checksum = data >> 28;
    u8 i;

    for (i = 6; i != 0; i--) {
        checksum ^= (data >> (i * 4)) & 0xF;
    }

    return (checksum & 0xF) | data;
}

/**
 * Returns the packet to send.
 */
static u32 sio32BuildCommand(u8 state) {
    u32 data;

    switch (state) {
        case SERIAL_STATE_CONNECT:
            data = sio32EncodePacket(1, 1);
            break;

        case SERIAL_STATE_CONFIRM:
            data = sio32EncodePacket(2, gGameBoyPlayerSerial.receivedPayload);
            break;

        case SERIAL_STATE_RUMBLE:
            if (gGameBoyPlayerSerial.rumbleCommand == RUMBLE_COMMAND_STOP) {
                data = sio32EncodePacket(4, encodeRumbleCommand(RUMBLE_COMMAND_STOP));
            }
            if (gGameBoyPlayerSerial.rumbleCommand == RUMBLE_COMMAND_HARD_STOP) {
                data = sio32EncodePacket(4, encodeRumbleCommand(RUMBLE_COMMAND_HARD_STOP));
            }
            if (gGameBoyPlayerSerial.rumbleCommand == RUMBLE_COMMAND_START) {
                data = sio32EncodePacket(4, encodeRumbleCommand(RUMBLE_COMMAND_START));
            }
            break;

        case SERIAL_STATE_STOPPING:
        case SERIAL_STATE_TIMED_OUT:
            data = sio32EncodePacket(1, 1);
            break;
    }

    return data;
}

/**
 * Rumbles for a number of frames after a delay. A duration of 0 rumbles until it is stopped.
 */
void startTimedRumble(u16 delay, u16 duration, int hardStop) {
    if (gGameState.isGameBoyPlayer == 1) {
        if (delay != 0) {
            gRumbleTimer.state = RUMBLE_TIMER_DELAY;
            gRumbleTimer.hardStop = hardStop;
            gRumbleTimer.duration = duration;
            gRumbleTimer.framesLeft = delay;
        }
        if (delay == 0) {
            //! \bug hardStop isn't stored here, so the value of an earlier call with a delay is used.
            if (gGameState.rumbleEnabled) {
                gGameBoyPlayerSerial.rumbleCommand = RUMBLE_COMMAND_START;
            }
            gRumbleTimer.state = RUMBLE_TIMER_ACTIVE;
            gRumbleTimer.framesLeft = duration;
        }
    }
}

/**
 * Called every frame.
 */
void updateRumble() {
    if (gGameState.isGameBoyPlayer == 1) {
        switch (gRumbleTimer.state) {
            case RUMBLE_TIMER_DELAY:
                if (--gRumbleTimer.framesLeft == 0) {
                    if (gGameState.rumbleEnabled) {
                        gGameBoyPlayerSerial.rumbleCommand = RUMBLE_COMMAND_START;
                    }
                    gRumbleTimer.state = RUMBLE_TIMER_ACTIVE;
                    gRumbleTimer.framesLeft = gRumbleTimer.duration;
                }
                break;

            case RUMBLE_TIMER_ACTIVE:
                if (gRumbleTimer.framesLeft != 0 && --gRumbleTimer.framesLeft == 0) {
                    if (!gRumbleTimer.hardStop) {
                        gGameBoyPlayerSerial.rumbleCommand = RUMBLE_COMMAND_STOP;
                        gRumbleTimer.state = RUMBLE_TIMER_IDLE;
                    } else {
                        gGameBoyPlayerSerial.rumbleCommand = RUMBLE_COMMAND_HARD_STOP;
                        gRumbleTimer.state = RUMBLE_TIMER_IDLE;
                    }
                }
                break;
        }
    }
}

void hardStopRumble() {
    if (gGameState.isGameBoyPlayer == 1) {
        gGameBoyPlayerSerial.rumbleCommand = RUMBLE_COMMAND_HARD_STOP;
        gRumbleTimer.state = RUMBLE_TIMER_IDLE;
    }
}

void stopRumble() {
    if (gGameState.isGameBoyPlayer == 1) {
        gGameBoyPlayerSerial.rumbleCommand = RUMBLE_COMMAND_STOP;
        gRumbleTimer.state = RUMBLE_TIMER_IDLE;
    }
}

void startRumble() {
    if (gGameState.isGameBoyPlayer == 1) {
        if (gGameState.rumbleEnabled) {
            gGameBoyPlayerSerial.rumbleCommand = RUMBLE_COMMAND_START;
        }
        gRumbleTimer.framesLeft = 0;
        gRumbleTimer.state = RUMBLE_TIMER_ACTIVE;
    }
}

static void resetRumbleTimer() {
    CpuFill32(0, &gRumbleTimer, sizeof(gRumbleTimer));
}

/**
 * Timer 3 interrupt: the serial communication timed out.
 */
static void sio32TimeoutInterrupt() {
    REG_IME = 0;
    REG_IE &= ~INTR_FLAG_TIMER3;
    REG_IME = 1;

    REG_IME = 0;
    REG_SIOCNT &= ~SIO_START;
    REG_IME = 1;

    REG_TM3CNT_H = 0;
    REG_TM3CNT_L = 0x8000;
    gGameBoyPlayerSerial.state = SERIAL_STATE_TIMED_OUT;
}

static u32 encodeRumbleCommand(u32 command) {
    u32 result;

    switch (gGameBoyPlayerSerial.rumbleCommandShift) {
        case 0:
            result = command;
            break;
        case 1:
            result = command << 2;
            break;
        case 2:
            result = command << 4;
            break;
        case 3:
            result = command << 6;
            break;
    }

    return result;
}

/**
 * Returns 1 if the checksum of the received packet is wrong.
 */
static u8 sio32VerifyChecksum() {
    u32 data = (gGameBoyPlayerSerial.receivedPacket >> 4) & 0xFFFFFFF;
    u8 expected = gGameBoyPlayerSerial.receivedPacket & 0xF;
    u8 checksum = data >> 24;
    u8 i;

    for (i = 6; i != 0; i--) {
        checksum ^= (data >> ((i - 1) * 4)) & 0xF;
    }

    return checksum != expected;
}
