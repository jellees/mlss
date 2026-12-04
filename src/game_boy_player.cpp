#pragma implementation "game_boy_player.h"

#include "global.h"
#include "common.h"
#include "heap.h"
#include "process.h"
#include "game_boy_player.h"

struct struc_3000D18 {
    u8 field_0_0 : 1;
    u8 field_0_1 : 3; // State of the serial communication, see sub_801A74C
    u8 field_0_4 : 2; // Rumble command sent in state 4
    u8 field_0_6 : 2;
    u32 field_4; // Last data sent
    u32 field_8; // Last data received
    u32 field_C;
};

struct struc_3000D28 {
    u8 field_0_0 : 2;
    u8 field_0_2 : 1;
    u16 field_2;
    u16 field_4;
};

// State of the "NINTENDO" handshake
struct struc_3000D30 {
    u8 field_0;
    u16 field_2; // Index in sHandshakeKey
    u16 field_4; // Last key sent
    u16 field_6; // Last inverted key sent
    u16 field_8;
    u16 field_A;
};

struct struc_3000D18 stru_3000D18;
struct struc_3000D28 stru_3000D28;
struct struc_3000D30 stru_3000D30;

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

static void sub_801A74C();
static int sub_801AA0C(u8 state);
static u32 sub_801AA70(u8 state);
static void sub_801AE1C();
static void sub_801AE3C();
static u32 sub_801AEA0(u32 arg0);
static u8 sub_801AEDC();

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
            stru_3000D18.field_0_1 = 0;
        }
    }
}

void sub_801A548() {
    if (gGameState.isGameBoyPlayer == 1) {
        sub_801AE1C();
        stru_3000D18.field_0_4 = 0;
        stru_3000D18.field_0_6 = 0;
        stru_3000D18.field_0_0 = 1;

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

        runtime_install_interrupt_callback(1, sub_801A74C);
        runtime_install_interrupt_callback(0, sub_801AE3C);

        REG_IME = 0;
        REG_IE |= INTR_FLAG_SERIAL;
        REG_IF |= INTR_FLAG_SERIAL;
        REG_IME = 1;

        REG_IME = 0;
        REG_IE |= INTR_FLAG_TIMER3;
        REG_IF |= INTR_FLAG_TIMER3;
        REG_IME = 1;

        ((struct SioNormalCnt*)REG_ADDR_SIOCNT)->internalClock = 0;
        stru_3000D18.field_0_1 = 1;
        CpuFill32(0, &stru_3000D30, sizeof(stru_3000D30));

        REG_IME = 0;
        REG_SIOCNT |= SIO_START;
        REG_IME = 1;

        REG_TM3CNT_L = 0x8000;
        REG_TM3CNT_H = TIMER_ENABLE | TIMER_INTR_ENABLE | TIMER_64CLK;
    }
}

void sub_801A6B0() {
    if (gGameState.isGameBoyPlayer == 1) {
        stru_3000D18.field_0_0 = 0;
        stru_3000D18.field_0_1 = 0;
        stru_3000D18.field_0_4 = 0;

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

// Serial interrupt. State 1 is the "NINTENDO" handshake (like Sio32IDIntr in Nintendo's librfu), states
// 2-4 exchange commands, states 5 and 6 stop the communication.
static void sub_801A74C() {
    stru_3000D18.field_8 = REG_SIODATA32;
    REG_TM3CNT_H = 0;
    REG_TM3CNT_L = 0x8000;

    switch (stru_3000D18.field_0_1) {
        case 1: {
            u32 data = REG_SIODATA32;
            u16 received;

            //! Possible fake match: the do-while gives received a higher register priority (a macro?)
            do {
                received = (data << (16 * stru_3000D30.field_0)) >> 16;
            } while (0);
            data = (data << (16 * (1 - stru_3000D30.field_0))) >> 16;

            if (stru_3000D30.field_A == 0) {
                if (received == stru_3000D30.field_6) {
                    if (stru_3000D30.field_2 <= 3) {
                        if (received == (u16)~stru_3000D30.field_4
                            && data == (u16)~stru_3000D30.field_6) {
                            stru_3000D30.field_2++;
                        }
                    } else {
                        stru_3000D30.field_A = data;
                        if (data == 0x8002) {
                            stru_3000D18.field_0_1 = 2;
                            stru_3000D18.field_4 = sub_801AA70(stru_3000D18.field_0_1);
                            REG_SIODATA32 = stru_3000D18.field_4;
                            stru_3000D30.field_2 = 0;
                            break;
                        }
                        stru_3000D30.field_A = 0;
                        stru_3000D30.field_2 = 0;
                    }
                } else {
                    stru_3000D30.field_2 = 0;
                }
            }

            if (stru_3000D30.field_2 < 4) {
                stru_3000D30.field_4 = *(stru_3000D30.field_2 + sHandshakeKey);
            } else {
                stru_3000D30.field_4 = 0x8000;
            }
            stru_3000D30.field_6 = ~data;
            REG_SIODATA32 = (stru_3000D30.field_4 << (16 * (1 - stru_3000D30.field_0)))
                            + (stru_3000D30.field_6 << (16 * stru_3000D30.field_0));
            break;
        }

        case 2:
            if (sub_801AA0C(stru_3000D18.field_0_1)) {
                stru_3000D30.field_2 = 0;
                CpuFill32(0, &stru_3000D30, sizeof(stru_3000D30));
                stru_3000D18.field_0_1 = 1;
            } else {
                stru_3000D18.field_0_1 = 3;
            }
            if (!stru_3000D18.field_0_0) {
                stru_3000D18.field_0_1 = 5;
            }
            stru_3000D18.field_4 = sub_801AA70(stru_3000D18.field_0_1);
            REG_SIODATA32 = stru_3000D18.field_4;
            break;

        case 3:
            if (sub_801AA0C(stru_3000D18.field_0_1)) {
                stru_3000D30.field_2 = 0;
                CpuFill32(0, &stru_3000D30, sizeof(stru_3000D30));
                stru_3000D18.field_0_1 = 1;
            } else {
                stru_3000D18.field_0_1 = 4;
            }
            if (!stru_3000D18.field_0_0) {
                stru_3000D18.field_0_1 = 5;
            }
            stru_3000D18.field_4 = sub_801AA70(stru_3000D18.field_0_1);
            REG_SIODATA32 = stru_3000D18.field_4;
            break;

        case 4:
            if (sub_801AA0C(stru_3000D18.field_0_1)) {
                stru_3000D30.field_2 = 0;
                CpuFill32(0, &stru_3000D30, sizeof(stru_3000D30));
                stru_3000D18.field_0_1 = 1;
            }
            if (!stru_3000D18.field_0_0) {
                stru_3000D18.field_0_1 = 5;
            }
            stru_3000D18.field_4 = sub_801AA70(stru_3000D18.field_0_1);
            REG_SIODATA32 = stru_3000D18.field_4;
            break;

        case 5:
        case 6:
        default:
            REG_IME = 0;
            REG_IE &= ~INTR_FLAG_SERIAL;
            REG_IME = 1;
            return;
    }

    REG_SIOCNT |= SIO_START;
    REG_TM3CNT_H = TIMER_ENABLE | TIMER_INTR_ENABLE | TIMER_64CLK;
}

// Checks the received data, returns 1 if it is wrong.
static int sub_801AA0C(u8 state) {
    u32 command = stru_3000D18.field_8 >> 28;

    if (sub_801AEDC()) {
        return 1;
    }

    switch (state) {
        case 2:
            stru_3000D18.field_C = ((stru_3000D18.field_8 << 4) >> 8) & 1;
            if (command != 1) {
                return 1;
            }
            break;

        case 3:
            if (command != 2 || stru_3000D18.field_C != (stru_3000D18.field_8 << 4) >> 8) {
                return 1;
            }
            break;

        case 4:
            if (command != 3) {
                return 1;
            }
            break;

        default:
            return 1;
    }

    return 0;
}

// Combines the command (bits 28-31), the payload (bits 4-27) and their checksum (bits 0-3).
static inline u32 sub_801AAA0(u32 command, u32 payload) {
    u32 data = ((payload & 0xFFFFFF) << 4) | (command << 28);
    u8 checksum = data >> 28;
    u8 i;

    for (i = 6; i != 0; i--) {
        checksum ^= (data >> (i * 4)) & 0xF;
    }

    return (checksum & 0xF) | data;
}

// Returns the data to send.
static u32 sub_801AA70(u8 state) {
    u32 data;

    switch (state) {
        case 2:
            data = sub_801AAA0(1, 1);
            break;

        case 3:
            data = sub_801AAA0(2, stru_3000D18.field_C);
            break;

        case 4:
            if (stru_3000D18.field_0_4 == 0) {
                data = sub_801AAA0(4, sub_801AEA0(0));
            }
            if (stru_3000D18.field_0_4 == 1) {
                data = sub_801AAA0(4, sub_801AEA0(1));
            }
            if (stru_3000D18.field_0_4 == 2) {
                data = sub_801AAA0(4, sub_801AEA0(2));
            }
            break;

        case 5:
        case 6:
            data = sub_801AAA0(1, 1);
            break;
    }

    return data;
}

void sub_801ABE8(u16 arg0, u16 arg1, int arg2) {
    if (gGameState.isGameBoyPlayer == 1) {
        if (arg0 != 0) {
            stru_3000D28.field_0_0 = 1;
            stru_3000D28.field_0_2 = arg2;
            stru_3000D28.field_2 = arg1;
            stru_3000D28.field_4 = arg0;
        }
        if (arg0 == 0) {
            if (gGameState.field_88B_0) {
                stru_3000D18.field_0_4 = 2;
            }
            stru_3000D28.field_0_0 = 2;
            stru_3000D28.field_4 = arg1;
        }
    }
}

void sub_801AC7C() {
    if (gGameState.isGameBoyPlayer == 1) {
        switch (stru_3000D28.field_0_0) {
            case 1:
                if (--stru_3000D28.field_4 == 0) {
                    if (gGameState.field_88B_0) {
                        stru_3000D18.field_0_4 = 2;
                    }
                    stru_3000D28.field_0_0 = 2;
                    stru_3000D28.field_4 = stru_3000D28.field_2;
                }
                break;

            case 2:
                if (stru_3000D28.field_4 != 0 && --stru_3000D28.field_4 == 0) {
                    if (!stru_3000D28.field_0_2) {
                        stru_3000D18.field_0_4 = 0;
                        stru_3000D28.field_0_0 = 0;
                    } else {
                        stru_3000D18.field_0_4 = 1;
                        stru_3000D28.field_0_0 = 0;
                    }
                }
                break;
        }
    }
}

void sub_801AD3C() {
    if (gGameState.isGameBoyPlayer == 1) {
        stru_3000D18.field_0_4 = 1;
        stru_3000D28.field_0_0 = 0;
    }
}

void sub_801AD80() {
    if (gGameState.isGameBoyPlayer == 1) {
        stru_3000D18.field_0_4 = 0;
        stru_3000D28.field_0_0 = 0;
    }
}

void sub_801ADC0() {
    if (gGameState.isGameBoyPlayer == 1) {
        if (gGameState.field_88B_0) {
            stru_3000D18.field_0_4 = 2;
        }
        stru_3000D28.field_4 = 0;
        stru_3000D28.field_0_0 = 2;
    }
}

static void sub_801AE1C() {
    CpuFill32(0, &stru_3000D28, sizeof(stru_3000D28));
}

// Timer 3 interrupt: the serial communication timed out
static void sub_801AE3C() {
    REG_IME = 0;
    REG_IE &= ~INTR_FLAG_TIMER3;
    REG_IME = 1;

    REG_IME = 0;
    REG_SIOCNT &= ~SIO_START;
    REG_IME = 1;

    REG_TM3CNT_H = 0;
    REG_TM3CNT_L = 0x8000;
    stru_3000D18.field_0_1 = 6;
}

static u32 sub_801AEA0(u32 arg0) {
    u32 result;

    switch (stru_3000D18.field_0_6) {
        case 0:
            result = arg0;
            break;
        case 1:
            result = arg0 << 2;
            break;
        case 2:
            result = arg0 << 4;
            break;
        case 3:
            result = arg0 << 6;
            break;
    }

    return result;
}

// Returns whether the checksum of the received data is wrong.
static u8 sub_801AEDC() {
    u32 data = (stru_3000D18.field_8 >> 4) & 0xFFFFFFF;
    u8 expected = stru_3000D18.field_8 & 0xF;
    u8 checksum = data >> 24;
    u8 i;

    for (i = 6; i != 0; i--) {
        checksum ^= (data >> ((i - 1) * 4)) & 0xF;
    }

    return checksum != expected;
}
