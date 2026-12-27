#include "global.h"
#include "common.h"

// 3 players, 12 channels
// 36 total channels
// Channels 0-7 are PCM
// Channels 8-11 are PSG

enum PcmChannelId {
    PCM_CHANNEL_0,
    PCM_CHANNEL_1,
    PCM_CHANNEL_2,
    PCM_CHANNEL_3,
    PCM_CHANNEL_4,
    PCM_CHANNEL_5,
    PCM_CHANNEL_6,
    PCM_CHANNEL_7,

    PCM_CHANNEL_COUNT
};

enum PsgChannelId {
    PSG_CHANNEL_SQUARE_1,
    PSG_CHANNEL_SQUARE_2,
    PSG_CHANNEL_WAVE,
    PSG_CHANNEL_NOISE,

    PSG_CHANNEL_COUNT
};

enum TrackPlayerId {
    TRACK_PLAYER_SFX,
    TRACK_PLAYER_BGM1,
    TRACK_PLAYER_BGM2,

    TRACK_PLAYER_COUNT
};

#define CHANNEL_COUNT      (PCM_CHANNEL_COUNT + PSG_CHANNEL_COUNT)
#define PSG_CHANNEL_MASK   (3)
#define PSG_CHANNEL_OFFSET (PCM_CHANNEL_COUNT)

struct TrackData {
    u16 flags;
    u8 tempo; // bpm
    u8 tempoRemainder;
    u8* field_4; // channelStart
    u16 field_8; // channelOffset
    u8 rest;     // wait
    u8 note;     // key
    u8 instrument;
    u8 volume;
    u8 pan;
    u8 bendRange; // pitch range
    s8 pitchBend; // pitch amount
    s8 field_11;
    u8 channel;
    u8 player;
    u8 field_14;
    u8 field_15;
    u8 field_16;
    u8 field_17;
    u8 field_18;
    u8 field_19;
    u8 field_1A;
    u8 field_1B;
    u8 field_1C[4];
};

enum PsgChannelState {
    PSG_CHANNEL_STATE_OFF,
    PSG_CHANNEL_STATE_START,
    PSG_CHANNEL_STATE_ATTACK,
    PSG_CHANNEL_STATE_DECAY,
    PSG_CHANNEL_STATE_SUSTAIN,
    PSG_CHANNEL_STATE_START_RELEASE,
    PSG_CHANNEL_STATE_RELEASE
};

struct PsgChannel {
    u8 attack;
    u8 decay;
    u8 sustain;
    u8 release;
    u8 volume;
    u8 length;
    u8 duty;
    u8 state;
    u16 frequency; // technically is the rate, but used to calculate frequency (f = 131072/(2048-r) Hz)
    u8 envelope;   // adsr
};

struct SoundInfo {
    struct TrackData tracks[TRACK_PLAYER_COUNT][CHANNEL_COUNT];
    u16 field_480[8]; // buffers
    s16 field_490;    // bufferLast
    s16 field_492;    // bufferNext
    u8 playerEnabled[TRACK_PLAYER_COUNT];
    u16 playerVolume[TRACK_PLAYER_COUNT];
    u8 pad[6];
    s32 tempoDivisors[TRACK_PLAYER_COUNT];
    u16 sfxIds[CHANNEL_COUNT];
    struct PsgChannel psgChannels[PSG_CHANNEL_COUNT];
    u8 wavePatternIndex;
};

// PCMChannel
struct Unk_03001B50 {
    u8 field_0;  // flags
    u16 field_2; // sample
    s32 field_4; // playback
    u8 field_8;  // volumeRight
    u8 field_9;  // volumeLeft
    u16 field_A; // pitch/note
    u8 attack;
    u8 decay;
    u8 sustain;
    u8 release;
};
extern struct Unk_03001B50 gUnk_03001B50[];

struct Instrument {
    u8 field_0;  // minNote
    u8 field_1;  // maxNote
    u16 field_2; // sample index for PCM, duty for PSG (square), pattern index for wave
    u8 attack;
    u8 decay;
    u8 sustain;
    u8 release;
};
extern const struct Instrument dInstruments[];

extern const u16* dSongs[];
extern const u16* dSoundEffects[];
extern const u16 dWavePatterns[];

typedef void (*SoundFunc)(struct TrackData*);

struct Instrument* sub_819A8EC(s32 arg0, s32 arg1);

void sub_819A694(struct TrackData* trackData) {
    trackData->flags &= ~0x3000;
    trackData->field_17 = trackData->field_16;
}

void sub_819A6A8(struct TrackData* trackData, const SoundFunc* channelFuncs) {
    if (trackData->field_17 != 0) {
        trackData->field_17 -= 1;
        return;
    }

    trackData->field_17 = trackData->field_15;
    if (trackData->flags & 0x1000) {
        trackData->flags ^= 0x2000;
        channelFuncs[2](trackData);
    } else {
        trackData->flags |= 0x1000;
    }
}

s32 sub_819A6EC(struct TrackData* trackData) {
    if (trackData->flags & 0x1000) {
        if (trackData->flags & 0x2000) {
            return -trackData->field_14;
        } else {
            return trackData->field_14;
        }
    }
    return 0;
}

void sub_819A718(struct TrackData* trackData) {
    trackData->flags &= ~0x600;
    trackData->field_1B = trackData->field_1A;
}

void sub_819A72C(struct TrackData* trackData, const SoundFunc* channelFuncs) {
    if (trackData->field_1B != 0) {
        trackData->field_1B -= 1;
        return;
    }

    trackData->field_1B = trackData->field_19;
    if (trackData->flags & 0x200) {
        trackData->flags ^= 0x400;
        channelFuncs[4](trackData);
    } else {
        trackData->flags |= 0x200;
    }
}

s32 sub_819A770(struct TrackData* trackData) {
    if (trackData->flags & 0x200) {
        if (trackData->flags & 0x400) {
            return -trackData->field_18;
        } else {
            return trackData->field_18;
        }
    }
    return 0;
}

// https://decomp.me/scratch/CNFcB
void sub_819A79C(struct TrackData* trackData) {
    u16 var_r4;
    // struct Unk_03001B50 *temp_r0;
    u16* temp_r0;

    var_r4 = trackData->note << 8;
    var_r4 += (2 * trackData->pitchBend * trackData->bendRange);
    var_r4 += trackData->field_11;
    if (trackData->flags & 0x100) {
        var_r4 += sub_819A770(trackData);
    }
    // *((arg0->field_12 * 0x8) + &gUnk_03001B50->field_A) = var_r4;
    // gUnk_03001B50[arg0->field_12].field_A = var_r4;
    // temp_r0 = &gUnk_03001B50[arg0->field_12];
    // temp_r0->field_A = var_r4;
    temp_r0 = &gUnk_03001B50[trackData->channel].field_A;
    *temp_r0 = var_r4;
}

void sub_819A7EC(struct TrackData* trackData) {
    struct Instrument* temp_r0;
    struct Unk_03001B50* temp_r4;

    temp_r4 = &gUnk_03001B50[trackData->channel];
    temp_r4->field_0 = 0;
    temp_r0 = sub_819A8EC(trackData->instrument, trackData->note);
    if (temp_r0 != NULL) {
        sub_819A79C(trackData);
        temp_r4->field_2 = temp_r0->field_2;
        temp_r4->attack = temp_r0->attack;
        temp_r4->decay = temp_r0->decay;
        temp_r4->sustain = temp_r0->sustain;
        temp_r4->release = temp_r0->release;
        temp_r4->field_4 = 0;
        temp_r4->field_0 = 0x80;
    }
}

void sub_819A834(struct TrackData* trackData) {
    s32 var_r4;
    u8 var_r6;
    u8 var_r7;
    s32 var_r1;
    s32 var_r2;

    if (trackData->pan < 0x80) {
        var_r7 = 0x7F;
        var_r6 = trackData->pan;
    } else {
        var_r7 = 0xFF - trackData->pan;
        var_r6 = 0x7F;
    }

    var_r4 = trackData->volume;
    if (trackData->flags & 0x800) {
        var_r4 += sub_819A6EC(trackData);
        if (var_r4 < 0) {
            var_r4 = 0;
        } else if (var_r4 > 0xFF) {
            var_r4 = 0xFF;
        }
    }

    var_r4 = (var_r4 * ((SOUND_INFO_PTR->playerVolume[trackData->player] >> 8) + 1)) >> 8;
    var_r1 = (var_r7 * (var_r4 + 1)) >> 8;
    var_r2 = (var_r6 * (var_r4 + 1)) >> 8;
    gUnk_03001B50[trackData->channel].field_8 = var_r1;
    gUnk_03001B50[trackData->channel].field_9 = var_r2;
}

void sub_819A8C0(struct TrackData* trackData) {
    gUnk_03001B50[trackData->channel].field_0 |= 0x40;
}

void sub_819A8D8(struct TrackData* trackData) {
    sub_819A79C(trackData);
    sub_819A834(trackData);
}

// clang-format off
const SoundFunc dPcmFuncs[7] = {
    sub_819A7EC,
    sub_819A7EC,
    sub_819A834,
    sub_819A834,
    sub_819A79C,
    sub_819A8C0,
    sub_819A8D8
};
// clang-format on

struct Instrument* sub_819A8EC(s32 instrument, s32 note) {
    struct Instrument* var_r1;
    struct Instrument* temp_r2;
    u16* entry;

    entry = (u16*)dInstruments;
    var_r1 = (struct Instrument*)((u8*)dInstruments + entry[instrument]);
    instrument++;
    temp_r2 = (struct Instrument*)((u8*)dInstruments + entry[instrument]);

    while (var_r1 != temp_r2) {
        if ((var_r1->field_0 <= note) && (var_r1->field_1 >= note)) {
            return var_r1;
        }
        var_r1 += 1;
    }

    return NULL;
}

void SoundPsgInit(void) {
    REG_NR50 = 0x77; // Sound 1-4 Master Volume Left and Right 100%
    REG_NR52 = SOUND_MASTER_ENABLE | SOUND_1_ON | SOUND_2_ON | SOUND_3_ON | SOUND_4_ON;
    REG_SOUNDCNT_H = (REG_SOUNDCNT_H & ~3) | SOUND_CGB_MIX_FULL; // Sound 1-4 100% Volume
    REG_NR14 = 0x80;                                             // Restart Sound
    SOUND_INFO_PTR->wavePatternIndex = -1;
}

// clang-format off
const u16 dUnk_0821C9A8[102] = {
	0x07D3, 0x0763, 0x06F9, 0x0695, 0x0636, 0x05DD, 0x0589, 0x0539,
	0x04EE, 0x04A7, 0x0464, 0x0425, 0x03E9, 0x03B1, 0x037C, 0x034A,
	0x031B, 0x02EE, 0x02C4, 0x029C, 0x0277, 0x0253, 0x0232, 0x0212,
	0x01F4, 0x01D8, 0x01BE, 0x01A5, 0x018D, 0x0177, 0x0162, 0x014E,
	0x013B, 0x0129, 0x0119, 0x0109, 0x00FA, 0x00EC, 0x00DF, 0x00D2,
	0x00C6, 0x00BB, 0x00B1, 0x00A7, 0x009D, 0x0094, 0x008C, 0x0084,
	0x007D, 0x0076, 0x006F, 0x0069, 0x0063, 0x005D, 0x0058, 0x0053,
	0x004E, 0x004A, 0x0046, 0x0042, 0x003E, 0x003B, 0x0037, 0x0034,
	0x0031, 0x002E, 0x002C, 0x0029, 0x0027, 0x0025, 0x0023, 0x0021,
	0x001F, 0x001D, 0x001B, 0x001A, 0x0018, 0x0017, 0x0016, 0x0014,
	0x0013, 0x0012, 0x0011, 0x0010, 0x000F, 0x000E, 0x000D, 0x000D,
	0x000C, 0x000B, 0x000A, 0x0009, 0x0008, 0x0007, 0x0006, 0x0005,
	0x0004, 0x0003, 0x0002, 0x0001, 0x0000, 0x0000
};
// clang-format on

u16 sub_819A96C(u16 arg0) {
    s32 temp_r3;
    u16 temp_r1;
    u32 temp_r4;

    temp_r3 = (arg0 >> 8);
    temp_r4 = arg0 & 0xFF;

    temp_r3 -= 0x24;
    if (temp_r3 < 0) {
        return 0;
    }

    temp_r1 = dUnk_0821C9A8[temp_r3];
    return 0x800 - (temp_r1 + (((dUnk_0821C9A8[temp_r3 + 1] - temp_r1) * temp_r4) >> 8));
}

// clang-format off
const u8 dUnk_0821CA74[60] = {
	0xD7, 0xD6, 0xD5, 0xD4,
	0xC7, 0xC6, 0xC5, 0xC4,
	0xB7, 0xB6, 0xB5, 0xB4,
	0xA7, 0xA6, 0xA5, 0xA4,
	0x97, 0x96, 0x95, 0x94,
	0x87, 0x86, 0x85, 0x84,
	0x77, 0x76, 0x75, 0x74,
	0x67, 0x66, 0x65, 0x64,
	0x57, 0x56, 0x55, 0x54,
	0x47, 0x46, 0x45, 0x44,
	0x37, 0x36, 0x35, 0x34,
	0x27, 0x26, 0x25, 0x24,
	0x17, 0x16, 0x15, 0x14,
	0x07, 0x06, 0x05, 0x04,
	0x03, 0x02, 0x01, 0x00
};
// clang-format on

u8 sub_819A9B4(s32 note) {
    if (note < 0x15) {
        return 0xD7;
    }
    if (note > 0x50) {
        return 0;
    }
    return dUnk_0821CA74[note - 0x15];
}

void sub_819A9DC(s32 wavePatternIndex) {
    const u16* wavePattern;
    vu16* waveRam;

    wavePattern = &dWavePatterns[wavePatternIndex * 8];
    REG_NR30 = 0xC0; // Bank 0 off, Bank 1 on, Channel 3 on

    waveRam = (vu16*)REG_ADDR_WAVE_RAM0;
    *waveRam++ = *wavePattern++;
    *waveRam++ = *wavePattern++;
    *waveRam++ = *wavePattern++;
    *waveRam++ = *wavePattern++;
    *waveRam++ = *wavePattern++;
    *waveRam++ = *wavePattern++;
    *waveRam++ = *wavePattern++;
    *waveRam++ = *wavePattern++;

    REG_NR30 = 0x80; // Bank 0 On, Bank 1 off, Channel 3 On
}

void sub_819AA38(struct TrackData* trackData) {
    u16 var_r4;

    var_r4 = trackData->note << 8;
    var_r4 += trackData->pitchBend * trackData->bendRange;
    var_r4 += trackData->field_11;
    if (trackData->flags & 0x100) {
        var_r4 += sub_819A770(trackData);
    }

    SOUND_INFO_PTR->psgChannels[trackData->channel & PSG_CHANNEL_MASK].frequency = sub_819A96C(var_r4);
}

void sub_819AA9C(struct TrackData* trackData) {
    SOUND_INFO_PTR->psgChannels[3].frequency = sub_819A9B4(trackData->note);
}

void sub_819AAC0(struct TrackData* trackData) {
    SOUND_INFO_PTR->psgChannels[trackData->channel & PSG_CHANNEL_MASK].state =
        PSG_CHANNEL_STATE_START_RELEASE;
}

void sub_819AAE4(struct TrackData* trackData) {
    struct Instrument* temp_r0;
    struct PsgChannel* psgChannel;

    temp_r0 = sub_819A8EC(trackData->instrument, trackData->note);
    if (temp_r0 != NULL) {
        psgChannel = &SOUND_INFO_PTR->psgChannels[trackData->channel & PSG_CHANNEL_MASK];
        psgChannel->attack = temp_r0->attack;
        psgChannel->decay = temp_r0->decay;
        psgChannel->sustain = temp_r0->sustain;
        psgChannel->release = temp_r0->release;
        psgChannel->duty = temp_r0->field_2;
        psgChannel->state = PSG_CHANNEL_STATE_START;
    }
}

void sub_819AB30(struct TrackData* trackData) {
    struct Instrument* temp_r0;

    temp_r0 = sub_819A8EC(trackData->instrument, trackData->note);
    if (temp_r0 != NULL) {
        if (SOUND_INFO_PTR->wavePatternIndex != temp_r0->field_2) {
            SOUND_INFO_PTR->wavePatternIndex = temp_r0->field_2;
            sub_819A9DC(SOUND_INFO_PTR->wavePatternIndex);
        }
        SOUND_INFO_PTR->psgChannels[2].state = PSG_CHANNEL_STATE_START;
    }
}

void sub_819AB78(struct TrackData* trackData) {
    u8 temp_r3;
    u8 var_r1;
    u8 nr51;

    temp_r3 = 1 << (trackData->channel & PSG_CHANNEL_MASK);
    nr51 = REG_NR51;
    var_r1 = nr51 & ~(temp_r3 | (temp_r3 << 4));
    if (trackData->pan <= 0x80) {
        var_r1 |= temp_r3;
    }
    if (trackData->pan >= 0x7F) {
        var_r1 |= (temp_r3 << 4);
    }
    REG_NR51 = var_r1;
}

void sub_819ABB8(struct TrackData* trackData) {
    SOUND_INFO_PTR->psgChannels[trackData->channel & PSG_CHANNEL_MASK].volume =
        (((SOUND_INFO_PTR->playerVolume[trackData->player] >> 8) + 1) * trackData->volume) >> 12;
}

void sub_819ABF8(struct TrackData* trackData) {
    sub_819AA38(trackData);
    sub_819ABB8(trackData);
    sub_819AB78(trackData);
}

// clang-format off
const SoundFunc dPsgFuncs[PSG_CHANNEL_COUNT][7] = {
    [PSG_CHANNEL_SQUARE_1] = {
        sub_819AAE4,
        sub_819AAE4,
        sub_819ABB8,
        sub_819AB78,
        sub_819AA38,
        sub_819AAC0,
        sub_819ABF8,
    },
    [PSG_CHANNEL_SQUARE_2] = {
        sub_819AAE4,
        sub_819AAE4,
        sub_819ABB8,
        sub_819AB78,
        sub_819AA38,
        sub_819AAC0,
        sub_819ABF8,
    },
    [PSG_CHANNEL_WAVE] = {
        sub_819AB30,
        sub_819AB30,
        sub_819ABB8,
        sub_819AB78,
        sub_819AA38,
        sub_819AAC0,
        sub_819ABF8,
    },
    [PSG_CHANNEL_NOISE] = {
        sub_819AAE4,
        sub_819AAE4,
        sub_819ABB8,
        sub_819AB78,
        sub_819AA9C,
        sub_819AAC0,
        sub_819ABF8,
    }
};

const SoundFunc* dChannelFuncs[CHANNEL_COUNT] = {
    [PCM_CHANNEL_0] = dPcmFuncs,
    [PCM_CHANNEL_1] = dPcmFuncs,
    [PCM_CHANNEL_2] = dPcmFuncs,
    [PCM_CHANNEL_3] = dPcmFuncs,
    [PCM_CHANNEL_4] = dPcmFuncs,
    [PCM_CHANNEL_5] = dPcmFuncs,
    [PCM_CHANNEL_6] = dPcmFuncs,
    [PCM_CHANNEL_7] = dPcmFuncs,
    [PSG_CHANNEL_OFFSET + PSG_CHANNEL_SQUARE_1] = dPsgFuncs[PSG_CHANNEL_SQUARE_1],
    [PSG_CHANNEL_OFFSET + PSG_CHANNEL_SQUARE_2] = dPsgFuncs[PSG_CHANNEL_SQUARE_2],
    [PSG_CHANNEL_OFFSET + PSG_CHANNEL_WAVE]     = dPsgFuncs[PSG_CHANNEL_WAVE],
    [PSG_CHANNEL_OFFSET + PSG_CHANNEL_NOISE]    = dPsgFuncs[PSG_CHANNEL_NOISE]
};
// clang-format on

u8 sub_819AC14(s32 channel) {
    s32 temp_r1;
    s32 var_r4;
    u8 temp_r3;

    temp_r3 = SOUND_INFO_PTR->psgChannels[channel].envelope;
    var_r4 = temp_r3 >> 4;
    if (!(temp_r3 & 0xF)) {
        return var_r4;
    }

    temp_r1 = temp_r3 & 7;
    if (temp_r3 & 8) {
        var_r4 += SOUND_INFO_PTR->psgChannels[channel].length / temp_r1;
        if (var_r4 > 0xF) {
            var_r4 = 0xF;
        }
    } else {
        var_r4 -= SOUND_INFO_PTR->psgChannels[channel].length / temp_r1;
        if (var_r4 < 0) {
            var_r4 = 0;
        }
    }
    return var_r4;
}

// fakematch(?): https://decomp.me/scratch/ggM4u
void sub_819AC84(s32 channel) {
    u32 sustainVolume;
    u32 envelopeStepTime;
    struct PsgChannel* psgChannel;
    u8 envelopeVolume;
    // clang-format off
    vu16* dFrequencyRegs[4] = {
        (vu16*)REG_ADDR_SOUND1CNT_X,
        (vu16*)REG_ADDR_SOUND2CNT_H,
        NULL,
        (vu16*)REG_ADDR_SOUND4CNT_H
    };
    vu8* dEnvelopeRegs[4] = {
        (vu8*)REG_ADDR_NR12,
        (vu8*)REG_ADDR_NR22,
        NULL,
        (vu8*)REG_ADDR_NR42
    };
    vu8* dWaveDutyRegs[4] = {
        (vu8*)REG_ADDR_NR11,
        (vu8*)REG_ADDR_NR21,
        NULL,
        NULL
    };
    // clang-format on

    psgChannel = &SOUND_INFO_PTR->psgChannels[channel];
    if (psgChannel->envelope != 0) {
        if (psgChannel->length != 0xFF) {
            psgChannel->length += 1;
        }
    }

    switch (psgChannel->state) {
        case PSG_CHANNEL_STATE_OFF:
            break;
        case PSG_CHANNEL_STATE_START:
            psgChannel->state++;
            if (psgChannel->attack != 0xFF) {
                psgChannel->length = 0;
                *dEnvelopeRegs[channel] = psgChannel->envelope = ((0xFF - psgChannel->attack) >> 5) | 8;
                *dFrequencyRegs[channel] = SOUND_INFO_PTR->psgChannels[0].frequency | 0x8000;
                if (dWaveDutyRegs[channel] != NULL) {
                    *dWaveDutyRegs[channel] = psgChannel->duty << 6;
                }
                break;
            }
            goto block_12;
        case PSG_CHANNEL_STATE_ATTACK:
            envelopeVolume = sub_819AC14(channel);
            if (envelopeVolume < psgChannel->volume) {
                *dFrequencyRegs[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency;
                break;
            }
        block_12:
            psgChannel->length = 0;
            *dEnvelopeRegs[channel] = psgChannel->envelope =
                ((0xFF - psgChannel->decay) >> 5) | (psgChannel->volume << 4);
            *dFrequencyRegs[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency | 0x8000;
            if (dWaveDutyRegs[channel] != NULL) {
                *dWaveDutyRegs[channel] = psgChannel->duty << 6;
            }
            psgChannel->state++;
            break;
        case PSG_CHANNEL_STATE_DECAY:
            envelopeVolume = sub_819AC14(channel);
            sustainVolume = (u32)(psgChannel->volume * psgChannel->sustain) >> 8;
            if (envelopeVolume > sustainVolume) {
                *dFrequencyRegs[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency;
                break;
            }
            psgChannel->length = 0;
            *dEnvelopeRegs[channel] = psgChannel->envelope = sustainVolume << 4;
            *dFrequencyRegs[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency | 0x8000;
            psgChannel->state++;
            break;
        case PSG_CHANNEL_STATE_SUSTAIN:
            *dFrequencyRegs[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency;
            break;
        case PSG_CHANNEL_STATE_START_RELEASE:
            envelopeVolume = sub_819AC14(channel);
            psgChannel->length = 0;
            envelopeStepTime = (0xFF - psgChannel->release) >> 5;
            if ((envelopeStepTime == 0) || (envelopeVolume == 0)) {
                *dEnvelopeRegs[channel] = 0;
                psgChannel->state = PSG_CHANNEL_STATE_OFF;
                break;
            }
            *dEnvelopeRegs[channel] = psgChannel->envelope = (envelopeVolume << 4) | envelopeStepTime;
            *dFrequencyRegs[channel] = SOUND_INFO_PTR->psgChannels[0].frequency | 0x8000;
            psgChannel->state++;
            break;
        case PSG_CHANNEL_STATE_RELEASE:
            envelopeVolume = sub_819AC14(channel);
            if (envelopeVolume != 0) {
                *dFrequencyRegs[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency;
                break;
            }
            *dEnvelopeRegs[channel] = psgChannel->envelope = 0;
            psgChannel->state = PSG_CHANNEL_STATE_OFF;
            break;
    }
}

// clang-format off
const u8 dWaveVolumes[4] = {
    3 << 5, // 25% volume
    2 << 5, // 50% volume
    4 << 5, // 75% volume
    1 << 5  // 100% volume
};
// clang-format on

void sub_819AF18(void) {
    struct PsgChannel* psgChannel;

    psgChannel = &SOUND_INFO_PTR->psgChannels[2];
    switch (psgChannel->state) {
        case PSG_CHANNEL_STATE_OFF:
            break;
        case PSG_CHANNEL_STATE_START:
            REG_SOUND3CNT_X = psgChannel->frequency | 0x8000;
            REG_SOUND3CNT_H = dWaveVolumes[psgChannel->volume >> 2] << 8;
            psgChannel->state++;
            break;
        case PSG_CHANNEL_STATE_ATTACK:
            REG_SOUND3CNT_X = psgChannel->frequency;
            break;
        case PSG_CHANNEL_STATE_START_RELEASE:
            REG_NR32 = 0;
            psgChannel->state = 0;
            break;
    }
}

void sub_819AF88(void) {
    sub_819AC84(PSG_CHANNEL_SQUARE_1);
    sub_819AC84(PSG_CHANNEL_SQUARE_2);
    sub_819AF18();
    sub_819AC84(PSG_CHANNEL_NOISE);
}

void nullsub_7(struct TrackData* trackData) {
    return;
}

void SoundInit(struct SoundInfo* soundInfo) {
    s32 channel;
    s32 player;

    SOUND_INFO_PTR = soundInfo;
    SoundPsgInit();
    SOUND_INFO_PTR->field_490 = SOUND_INFO_PTR->field_492 = 0;
    SOUND_INFO_PTR->playerEnabled[TRACK_PLAYER_SFX] = 1;
    SOUND_INFO_PTR->playerEnabled[TRACK_PLAYER_BGM1] = 0;
    SOUND_INFO_PTR->playerEnabled[TRACK_PLAYER_BGM2] = 0;
    SOUND_INFO_PTR->tempoDivisors[TRACK_PLAYER_SFX] = 75;

    for (player = 0; player < TRACK_PLAYER_COUNT; player++) {
        SOUND_INFO_PTR->playerVolume[player] = 0xFFFF;
        for (channel = 0; channel < CHANNEL_COUNT; channel++) {
            SOUND_INFO_PTR->tracks[player][channel].flags = 0;
            SOUND_INFO_PTR->tracks[player][channel].channel = channel;
            SOUND_INFO_PTR->tracks[player][channel].player = player;
        }
    }
}

void SoundTrackInit(struct TrackData* trackData, u8* arg1) {
    trackData->flags = 0x80 | 0x2 | 0x1;
    trackData->field_4 = arg1;
    trackData->field_8 = 0;
    trackData->tempo = 120;
    trackData->tempoRemainder = 0;
    trackData->instrument = 0;
    trackData->pan = 0x7F;
    trackData->rest = 1;
    trackData->volume = 200;
    trackData->pitchBend = 0;
    trackData->bendRange = 2;
    trackData->field_11 = 0;
}

void sub_819B070(s32 arg0, struct TrackData* trackData) {
    if (!(trackData->flags & 2)) {
        if (trackData->flags & 0x80) {
            dChannelFuncs[trackData->channel][5](trackData);
        }
        trackData->flags |= 2;
    }
}

void sub_819B0AC(s32 player) {
    s32 channel;
    struct TrackData* trackData;

    channel = 0;
    trackData = &SOUND_INFO_PTR->tracks[player][0];
    while (channel < CHANNEL_COUNT) {
        if (trackData->flags & 1) {
            sub_819B070(channel, trackData);
        }
        channel += 1;
        trackData += 1;
    }
    SOUND_INFO_PTR->playerEnabled[player] &= ~1;
}

void sub_819B0F8(s32 player, s32 tempoDivisor) {
    SOUND_INFO_PTR->tempoDivisors[player] = tempoDivisor;
}

void sub_819B110(s32 player, s32 songId) {
    u16 var_r6;
    s32 channel;
    struct TrackData* trackData;
    const u16* temp_r5;
    const u16* var_r5;

    sub_819B0AC(player);
    sub_819B0F8(player, 75);
    SOUND_INFO_PTR->playerEnabled[player] |= 1;
    SOUND_INFO_PTR->playerEnabled[player] &= ~2;
    var_r5 = dSongs[songId];
    temp_r5 = dSongs[songId];
    trackData = &SOUND_INFO_PTR->tracks[player][0];
    var_r6 = *var_r5++;
    channel = 0;
    while (channel < CHANNEL_COUNT) {
        if (var_r6 & 1) {
            SoundTrackInit(trackData, (u8*)temp_r5 + *var_r5++);
        } else {
            trackData->flags = 0;
        }
        trackData += 1;
        var_r6 >>= 1;
        channel += 1;
    }
}

void sub_819B19C(s32 player) {
    SOUND_INFO_PTR->playerEnabled[player] |= 1;
}

void sub_819B1B8(s32 player, s32 arg1) {
    s32 channel;
    struct TrackData* trackData;

    SOUND_INFO_PTR->playerVolume[player] = arg1 * 0x101;
    if (SOUND_INFO_PTR->playerEnabled[player] & 1) {
        for (channel = 0; channel < CHANNEL_COUNT; channel++) {
            trackData = &SOUND_INFO_PTR->tracks[player][channel];
            if ((trackData->flags & 1) && !(trackData->flags & 2)) {
                dChannelFuncs[channel][2](trackData);
            }
        }
    }
}

void sub_819B22C(s32 sfxId) {
    u16 var_r5;
    s32 channel;
    struct TrackData* trackData;
    const u16* temp_r4;
    const u16* var_r4;

    var_r4 = dSoundEffects[sfxId];
    temp_r4 = dSoundEffects[sfxId];
    var_r5 = *var_r4++;
    trackData = &SOUND_INFO_PTR->tracks[TRACK_PLAYER_SFX][0];
    channel = 0;
    while (channel < CHANNEL_COUNT) {
        if (var_r5 & 1) {
            SoundTrackInit(trackData, (u8*)temp_r4 + *var_r4++);
            SOUND_INFO_PTR->sfxIds[channel] = sfxId;
        }
        channel += 1;
        trackData += 1;
        var_r5 >>= 1;
    }
}

void sub_819B290(s32 arg0) {
    s32 channel;
    struct TrackData* trackData;

    channel = 0;
    trackData = &SOUND_INFO_PTR->tracks[TRACK_PLAYER_SFX][0];
    while (channel < CHANNEL_COUNT) {
        if ((trackData->flags & 1) && (SOUND_INFO_PTR->sfxIds[channel] == arg0)) {
            sub_819B070(channel, trackData);
            trackData->flags &= ~1;
        }
        channel += 1;
        trackData += 1;
    }
}

void sub_819B2E0(void) {
    s32 channel;
    struct TrackData* trackData;

    channel = 0;
    trackData = &SOUND_INFO_PTR->tracks[TRACK_PLAYER_SFX][0];
    while (channel < CHANNEL_COUNT) {
        if (trackData->flags & 1) {
            sub_819B070(channel, trackData);
            trackData->flags &= ~1;
        }
        channel += 1;
        trackData += 1;
    }
}

void sub_819B31C(void) {
    while (SOUND_INFO_PTR->field_490 != SOUND_INFO_PTR->field_492) {
        u16 temp_r3 = SOUND_INFO_PTR->field_480[SOUND_INFO_PTR->field_490];
        SOUND_INFO_PTR->field_490 = (SOUND_INFO_PTR->field_490 + 1) & 7;
        switch (temp_r3 >> 12) {
            case 0:
                sub_819B110((temp_r3 >> 8) & 0xF, temp_r3 & 0xFF);
                break;
            case 1:
                sub_819B0AC((temp_r3 >> 8) & 0xF);
                break;
            case 2:
                sub_819B19C((temp_r3 >> 8) & 0xF);
                break;
            case 9:
                sub_819B1B8((temp_r3 >> 8) & 0xF, temp_r3 & 0xFF);
                break;
            case 5:
                sub_819B22C(temp_r3 & 0xFFF);
                break;
            case 6:
                sub_819B290(temp_r3 & 0xFFF);
                break;
            case 7:
                sub_819B2E0();
                break;
            case 8:
                sub_819B0F8((temp_r3 >> 8) & 0xF, temp_r3 & 0xFF);
                break;
        }
    }
}

s32 sub_819B418(u16 arg0) {
    SOUND_INFO_PTR->field_480[SOUND_INFO_PTR->field_492] = arg0;
    SOUND_INFO_PTR->field_492 = (SOUND_INFO_PTR->field_492 + 1) & 7;
    return 0;
}

// fakematches: https://decomp.me/scratch/XOXbl
void sub_819B450(struct TrackData* trackData, const SoundFunc* channelFuncs, s32 tempoDivisor) {
    s32 var_r1;
    s32 var_r8;
    u8 temp_r4;
    u8 event;

    if (trackData->flags & 0x80) {
        if (trackData->flags & 0x100) {
            sub_819A72C(trackData, channelFuncs);
        }
        if (trackData->flags & 0x800) {
            sub_819A6A8(trackData, channelFuncs);
        }
    }

    // var_r1 = trackData->field_3 + trackData->tempo
    // var_r8 = (var_r1 - 1) / arg2;
    // trackData->field_3 = (var_r1 - 1) % arg2 + 1;
    var_r1 = trackData->tempoRemainder + trackData->tempo;
    var_r8 = 0;
    while (var_r1 > tempoDivisor) {
        var_r8 += 1;
        var_r1 -= tempoDivisor;
    }
    trackData->tempoRemainder = var_r1;
    if (var_r8 == 0) {
        return;
    }

loop_9:
    var_r8 -= trackData->rest;
    if (var_r8 < 0) {
        trackData->rest = -var_r8;
        return;
    }

here:
    if ((trackData->flags & 0xC0) == 0x80) {
        trackData->flags &= ~0xC0;
        channelFuncs[5](trackData);
        if (trackData->flags & 0x20) {
            trackData->rest = trackData->field_4[trackData->field_8++];
            goto loop_9;
        }
    }

loop_14:
    event = trackData->field_4[trackData->field_8++];
    switch (event) {
        default:
            temp_r4 = trackData->field_4[trackData->field_8++];
            trackData->note = temp_r4 & 0x7F;
            if (trackData->flags & 0x40) {
                channelFuncs[4](trackData);
                trackData->flags &= ~0x40;
            } else {
                if (trackData->flags & 0x800) {
                    sub_819A694(trackData);
                }
                if (trackData->flags & 0x100) {
                    sub_819A718(trackData);
                }
                channelFuncs[4](trackData);
                channelFuncs[0](trackData);
                trackData->flags |= 0x80;
            }

            if (event == 0) {
                trackData->flags |= 0x40;
                if (!(temp_r4 & 0x80)) {
                    goto loop_14;
                }
                trackData->rest = trackData->field_4[trackData->field_8++];
            } else {
                if (temp_r4 & 0x80) {
                    trackData->flags |= 0x20;
                }
                trackData->rest = event;
            }
            goto loop_9;
        case 0xE0:
            trackData->field_18 = trackData->field_4[trackData->field_8++];
            trackData->field_19 = trackData->field_4[trackData->field_8++];
            trackData->field_1A = trackData->field_4[trackData->field_8++];
            goto loop_14;
        case 0xE1:
            trackData->flags |= 0x100;
            goto loop_14;
        case 0xE2:
            trackData->flags &= ~0x100;
            goto loop_14;
        case 0xE3:
            trackData->field_14 = trackData->field_4[trackData->field_8++];
            trackData->field_15 = trackData->field_4[trackData->field_8++];
            trackData->field_16 = trackData->field_4[trackData->field_8++];
            goto loop_14;
        case 0xE4:
            trackData->flags |= 0x800;
            goto loop_14;
        case 0xE5:
            trackData->flags &= ~0x800;
            goto loop_14;
        case 0xF0:
            trackData->instrument = trackData->field_4[trackData->field_8++];
            goto loop_14;
        case 0xF9:
            trackData->tempo = trackData->field_4[trackData->field_8++];
            goto loop_14;
        case 0xF1:
            trackData->volume = trackData->field_4[trackData->field_8++];
            channelFuncs[2](trackData);
            goto loop_14;
        case 0xF2:
            trackData->pan = trackData->field_4[trackData->field_8++];
            channelFuncs[3](trackData);
            goto loop_14;
        case 0xF3:
            trackData->field_11 = trackData->field_4[trackData->field_8++];
            goto loop_14;
        case 0xF4:
            trackData->bendRange = trackData->field_4[trackData->field_8++];
            channelFuncs[4](trackData);
            goto loop_14;
        case 0xF5:
            trackData->pitchBend = trackData->field_4[trackData->field_8++];
            channelFuncs[4](trackData);
            goto loop_14;
        case 0xF6:
            trackData->rest = trackData->field_4[trackData->field_8++];
            goto loop_9;
        case 0xF7:
            // TODO: is the goto fake?
            goto here;
            if ((trackData->flags & 0xC0) == 0x80) {
                trackData->flags &= ~0xC0;
                channelFuncs[5](trackData);
                if (trackData->flags & 0x20) {
                    trackData->rest = trackData->field_4[trackData->field_8++];
                    goto loop_9;
                }
            }
            goto loop_14;
        case 0xF8:
            trackData->field_8 += (trackData->field_4[trackData->field_8++]
                                   | (trackData->field_4[trackData->field_8++] << 8));
            goto loop_14;
        case 0xE8:
        case 0xE9:
        case 0xEA:
        case 0xEB: {
            s32 var2 = trackData->field_4[trackData->field_8++];
            s32 var = trackData->field_4[trackData->field_8++]
                      | (trackData->field_4[trackData->field_8++] << 8);
            trackData->field_1C[event & 3] += 1;
            if (var2 < trackData->field_1C[event & 3]) {
                trackData->field_8 += var;
            } else {
                trackData->field_1C[event & 3] = 0;
            }
        }
            goto loop_14;
        case 0xEC:
        case 0xED:
        case 0xEE:
        case 0xEF: {
            s32 var2 = trackData->field_4[trackData->field_8++];
            s32 var = trackData->field_4[trackData->field_8++]
                      | (trackData->field_4[trackData->field_8++] << 8);
            trackData->field_1C[event & 3] += 1;
            if (var2 >= trackData->field_1C[event & 3]) {
                trackData->field_8 += var;
                trackData->field_1C[event & 3] = 0;
            }
        }
            goto loop_14;
        case 0xFF:
            if (trackData->flags & 0x80) {
                channelFuncs[5](trackData);
            }
            trackData->flags = 0;
            return;
    }
}

// clang-format off
void (*const dChannelSilentFuncs[7])(struct TrackData*) = {
    nullsub_7,
    nullsub_7,
    nullsub_7,
    nullsub_7,
    nullsub_7,
    nullsub_7,
    NULL,
};
// clang-format on

void sub_819B864(void) {
    const SoundFunc* channelFuncs;
    s32 player;
    s32 channel;
    u32 var_r9;
    struct TrackData* trackData;

    var_r9 = 0;
    for (player = 0; player < TRACK_PLAYER_COUNT; player++) {
        if (SOUND_INFO_PTR->playerEnabled[player] & 1) {
            for (channel = 0; channel < CHANNEL_COUNT; channel++) {
                trackData = &SOUND_INFO_PTR->tracks[player][channel];
                if (trackData->flags & 1) {
                    if (var_r9 & (1 << channel)) {
                        trackData->flags |= 2;
                        sub_819B450(trackData, dChannelSilentFuncs,
                                    SOUND_INFO_PTR->tempoDivisors[player]);
                    } else {
                        var_r9 |= (1 << channel);
                        channelFuncs = dChannelFuncs[channel];
                        if (trackData->flags & 2) {
                            trackData->flags &= ~2;
                            channelFuncs[6](trackData);
                            if (trackData->flags & 0x80) {
                                channelFuncs[0](trackData);
                            }
                        }
                        sub_819B450(trackData, channelFuncs, SOUND_INFO_PTR->tempoDivisors[player]);
                    }
                }
            }
        }
    }
}

void sub_819B95C(void) {
    sub_819B31C();
    sub_819B864();
    sub_819AF88();
}

s32 sub_819B970(s32 arg0, s32 arg1) {
    return sub_819B418((arg0 << 8) | arg1);
}

s32 sub_819B984(s32 arg0) {
    return sub_819B418((arg0 << 8) | 0x1000);
}

s32 sub_819B99C(s32 arg0) {
    return sub_819B418((arg0 << 8) | 0x2000);
}

s32 sub_819B9B4(s32 arg0, s32 arg1) {
    return sub_819B418(~0x6FFF | (arg0 << 8) | arg1);
}

s32 sub_819B9D0(s32 sfxId) {
    return sub_819B418(sfxId | 0x5000);
}

s32 sub_819B9E8(s32 sfxId) {
    return sub_819B418(sfxId | 0x6000);
}

s32 sub_819BA00(void) {
    return sub_819B418(0x7000);
}

s32 sub_819BA10(s32 arg0, s32 arg1) {
    return sub_819B418(~0x7FFF | (arg0 << 8) | arg1);
}

s32 SoundGetActivePlayers(void) {
    s32 player;
    s32 channel;
    s32 activePlayers;

    activePlayers = 0;
    for (player = 0; player < TRACK_PLAYER_COUNT; player++) {
        if (SOUND_INFO_PTR->playerEnabled[player] & 1) {
            for (channel = 0; channel < CHANNEL_COUNT; channel++) {
                if (SOUND_INFO_PTR->tracks[player][channel].flags & 1) {
                    activePlayers |= 1 << player;
                    break;
                }
            }
        }
    }
    return activePlayers;
}

s32 SoundGetChannelsPlayingSfx(s32 sfxId) {
    s32 channel;
    s32 activeChannels;

    activeChannels = 0;
    if (SOUND_INFO_PTR->playerEnabled[TRACK_PLAYER_SFX] & 1) {
        for (channel = 0; channel < CHANNEL_COUNT; channel++) {
            if (SOUND_INFO_PTR->tracks[TRACK_PLAYER_SFX][channel].flags & 1) {
                if (SOUND_INFO_PTR->sfxIds[channel] != sfxId) {
                    // Likely bug, should be continue
                    break;
                }
                activeChannels |= 1 << channel;
            }
        }
    }
    return activeChannels;
}
