#include "global.h"
#include "common.h"

struct TrackData {
    u16 flags;
    u8 bpm;
    u8 field_3;
    u8* trackStart;
    u16 trackOffset;
    u8 rest;
    u8 note;
    u8 instrument;
    u8 volume;
    u8 pan;
    u8 pitchRange;
    s8 pitch;
    s8 field_11;
    u8 trackNum;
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

#define TRACK_FLAGS_ACTIVE (1 << 0)
#define TRACK_FLAGS_INIT (1 << 1)
#define TRACK_FLAGS_UNK0004 (1 << 2)
#define TRACK_FLAGS_UNK0008 (1 << 3)
#define TRACK_FLAGS_UNK0010 (1 << 4)
#define TRACK_FLAGS_UNK0020 (1 << 5)
#define TRACK_FLAGS_EXTEND (1 << 6)
#define TRACK_FLAGS_PLAYING (1 << 7)
#define TRACK_FLAGS_UNK0100 (1 << 8)
#define TRACK_FLAGS_UNK0200 (1 << 9)
#define TRACK_FLAGS_UNK0400 (1 << 10)
#define TRACK_FLAGS_UNK0800 (1 << 11)
#define TRACK_FLAGS_UNK1000 (1 << 12)
#define TRACK_FLAGS_UNK2000 (1 << 13)
#define TRACK_FLAGS_UNK4000 (1 << 14)
#define TRACK_FLAGS_UNK8000 (1 << 15)

struct PSGChannel {
    u8 attack;
    u8 decay;
    u8 sustain;
    u8 release;
    u8 volume;
    u8 length;
    u8 duty;
    u8 adsrPhase;
    u16 frequency;
    u8 adsrVol;
};

struct SoundInfo {
    struct TrackData field_0[3][0xC];
    u16 field_480[8];
    s16 field_490;
    s16 field_492;
    u8 field_494[3];
    u16 field_498[6]; // TODO: only first three elements accessible?
    s32 field_4A4[3];
    u16 field_4B0[12];
    struct PSGChannel psgChannels[4];
    u8 field_4F8;
};

struct PCMChannel {
    u8 flags;
    u8 adsrVol;
    u16 sample;
    s32 samplePlayback;
    u8 rightVol;
    u8 leftVol;
    u16 pitch; // TODO: this is supposed to be two variables but for some reason sub_819A79C treats it as one variable?
    u8 attack;
    u8 decay;
    u8 sustain;
    u8 release;
};
extern struct PCMChannel pcmChannels[8];

struct InstrumentRegion {
    u8 lowNote;
    u8 highNote;
    u16 sample;
    u8 attack;
    u8 decay;
    u8 sustain;
    u8 release;
};
extern const struct InstrumentRegion dInstruments[];

extern const u16* dSongs[];
extern const u16* dSoundEffects[];
extern const u16 dWavePatterns[];

struct InstrumentRegion* sub_819A8EC(s32 arg0, s32 arg1);

void sub_819A694(struct TrackData* trackData) {
    trackData->flags &= ~0x3000;
    trackData->field_17 = trackData->field_16;
}

void sub_819A6A8(struct TrackData* trackData, void (*const* arg1)(struct TrackData*)) {
    if (trackData->field_17 != 0) {
        trackData->field_17 -= 1;
        return;
    }

    trackData->field_17 = trackData->field_15;
    if (trackData->flags & TRACK_FLAGS_UNK1000) {
        trackData->flags ^= TRACK_FLAGS_UNK2000;
        arg1[2](trackData);
    } else {
        trackData->flags |= TRACK_FLAGS_UNK1000;
    }
}

s32 sub_819A6EC(struct TrackData* trackData) {
    if (trackData->flags & TRACK_FLAGS_UNK1000) {
        if (trackData->flags & TRACK_FLAGS_UNK2000) {
            return -trackData->field_14;
        } else {
            return trackData->field_14;
        }
    }
    return 0;
}

void sub_819A718(struct TrackData* trackData) {
    trackData->flags &= ~(TRACK_FLAGS_UNK0200 | TRACK_FLAGS_UNK0400);
    trackData->field_1B = trackData->field_1A;
}

void sub_819A72C(struct TrackData* trackData, void (*const* arg1)(struct TrackData*)) {
    if (trackData->field_1B != 0) {
        trackData->field_1B -= 1;
        return;
    }

    trackData->field_1B = trackData->field_19;
    if (trackData->flags & TRACK_FLAGS_UNK0200) {
        trackData->flags ^= TRACK_FLAGS_UNK0400;
        arg1[4](trackData);
    } else {
        trackData->flags |= TRACK_FLAGS_UNK0200;
    }
}

s32 sub_819A770(struct TrackData* trackData) {
    if (trackData->flags & TRACK_FLAGS_UNK0200) {
        if (trackData->flags & TRACK_FLAGS_UNK0400) {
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
    // struct PCMChannel *temp_r0;
    u16* temp_r0;

    var_r4 = trackData->note << 8;
    var_r4 += (2 * trackData->pitch * trackData->pitchRange);
    var_r4 += trackData->field_11;
    if (trackData->flags & TRACK_FLAGS_UNK0100) {
        var_r4 += sub_819A770(trackData);
    }
    // *((trackData->trackNum * 0x8) + &pcmChannels->field_A) = var_r4;
    // pcmChannels[trackData->trackNum].field_A = var_r4;
    // temp_r0 = &pcmChannels[trackData->trackNum];
    // temp_r0->field_A = var_r4;
    temp_r0 = &pcmChannels[trackData->trackNum].pitch;
    *temp_r0 = var_r4;
}

void sub_819A7EC(struct TrackData* trackData) {
    struct InstrumentRegion* region;
    struct PCMChannel* pcmChannel;

    pcmChannel = &pcmChannels[trackData->trackNum];
    pcmChannel->flags = 0;
    region = sub_819A8EC(trackData->instrument, trackData->note);
    if (region != NULL) {
        sub_819A79C(trackData);
        pcmChannel->sample = region->sample;
        pcmChannel->attack = region->attack;
        pcmChannel->decay = region->decay;
        pcmChannel->sustain = region->sustain;
        pcmChannel->release = region->release;
        pcmChannel->samplePlayback = 0;
        pcmChannel->flags = TRACK_FLAGS_PLAYING;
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
    if (trackData->flags & TRACK_FLAGS_UNK0800) {
        var_r4 += sub_819A6EC(trackData);
        if (var_r4 < 0) {
            var_r4 = 0;
        } else if (var_r4 > 0xFF) {
            var_r4 = 0xFF;
        }
    }

    var_r4 = (var_r4 * ((SOUND_INFO_PTR->field_498[trackData->player] >> 8) + 1)) >> 8;
    var_r1 = (var_r7 * (var_r4 + 1)) >> 8;
    var_r2 = (var_r6 * (var_r4 + 1)) >> 8;
    pcmChannels[trackData->trackNum].rightVol = var_r1;
    pcmChannels[trackData->trackNum].leftVol = var_r2;
}

void sub_819A8C0(struct TrackData* trackData) {
    pcmChannels[trackData->trackNum].flags |= 0x40;
}

void sub_819A8D8(struct TrackData* trackData) {
    sub_819A79C(trackData);
    sub_819A834(trackData);
}

// clang-format off
void (*const dUnk_0821C98C[7])(struct TrackData*) = {
    sub_819A7EC,
    sub_819A7EC,
    sub_819A834,
    sub_819A834,
    sub_819A79C,
    sub_819A8C0,
    sub_819A8D8
};
// clang-format on

struct InstrumentRegion* sub_819A8EC(s32 instrument, s32 note) {
    struct InstrumentRegion* region;
    struct InstrumentRegion* regionEnd;
    u16* entry;

    entry = (u16*)dInstruments;
    region = (struct InstrumentRegion*)((u8*)dInstruments + entry[instrument]);
    instrument++;
    regionEnd = (struct InstrumentRegion*)((u8*)dInstruments + entry[instrument]);

    while (region != regionEnd) {
        if ((region->lowNote <= note) && (region->highNote >= note)) {
            return region;
        }
        region += 1;
    }

    return NULL;
}

void sub_819A928(void) {
    REG_NR50 = 0x77; // Sound 1-4 Master Volume Left and Right 100%
    REG_NR52 = SOUND_MASTER_ENABLE | SOUND_1_ON | SOUND_2_ON | SOUND_3_ON | SOUND_4_ON;
    REG_SOUNDCNT_H = (REG_SOUNDCNT_H & ~3) | SOUND_CGB_MIX_FULL; // Sound 1-4 100% Volume
    REG_NR14 = 0x80;                                             // Restart Sound
    SOUND_INFO_PTR->field_4F8 = 0xFF;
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

u8 sub_819A9B4(s32 arg0) {
    if (arg0 < 0x15) {
        return 0xD7;
    }
    if (arg0 > 0x50) {
        return 0;
    }
    return dUnk_0821CA74[arg0 - 0x15];
}

void sub_819A9DC(s32 arg0) {
    const u16* pWavePatterns;
    vu16* pWaveRam;

    pWavePatterns = &dWavePatterns[arg0 * 8];
    REG_NR30 = 0xC0;
    pWaveRam = (vu16*)REG_ADDR_WAVE_RAM0;
    *pWaveRam++ = *pWavePatterns++;
    *pWaveRam++ = *pWavePatterns++;
    *pWaveRam++ = *pWavePatterns++;
    *pWaveRam++ = *pWavePatterns++;
    *pWaveRam++ = *pWavePatterns++;
    *pWaveRam++ = *pWavePatterns++;
    *pWaveRam++ = *pWavePatterns++;
    *pWaveRam++ = *pWavePatterns++;

    REG_NR30 = 0x80;
}

void sub_819AA38(struct TrackData* trackData) {
    u16 var_r4;

    var_r4 = trackData->note << 8;
    var_r4 += trackData->pitch * trackData->pitchRange;
    var_r4 += trackData->field_11;
    if (trackData->flags & TRACK_FLAGS_UNK0100) {
        var_r4 += sub_819A770(trackData);
    }

    SOUND_INFO_PTR->psgChannels[trackData->trackNum & 3].frequency = sub_819A96C(var_r4);
}

void sub_819AA9C(struct TrackData* trackData) {
    SOUND_INFO_PTR->psgChannels[3].frequency = sub_819A9B4(trackData->note);
}

void sub_819AAC0(struct TrackData* trackData) {
    SOUND_INFO_PTR->psgChannels[trackData->trackNum & 3].adsrPhase = 5;
}

void sub_819AAE4(struct TrackData* trackData) {
    struct InstrumentRegion* region;
    struct PSGChannel* psgChannel;

    region = sub_819A8EC(trackData->instrument, trackData->note);
    if (region != NULL) {
        psgChannel = &SOUND_INFO_PTR->psgChannels[trackData->trackNum & 3];
        psgChannel->attack = region->attack;
        psgChannel->decay = region->decay;
        psgChannel->sustain = region->sustain;
        psgChannel->release = region->release;
        psgChannel->duty = region->sample;
        psgChannel->adsrPhase = 1;
    }
}

void sub_819AB30(struct TrackData* trackData) {
    struct InstrumentRegion* region;

    region = sub_819A8EC(trackData->instrument, trackData->note);
    if (region != NULL) {
        if (SOUND_INFO_PTR->field_4F8 != region->sample) {
            SOUND_INFO_PTR->field_4F8 = region->sample;
            sub_819A9DC(SOUND_INFO_PTR->field_4F8);
        }
        SOUND_INFO_PTR->psgChannels[2].adsrPhase = 1;
    }
}

void sub_819AB78(struct TrackData* trackData) {
    u8 temp_r3;
    u8 var_r1;
    u8 nr51;

    temp_r3 = 1 << (trackData->trackNum & 3);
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
    SOUND_INFO_PTR->psgChannels[trackData->trackNum & 3].volume =
        (((SOUND_INFO_PTR->field_498[trackData->player] >> 8) + 1) * trackData->volume) >> 12;
}

void sub_819ABF8(struct TrackData* trackData) {
    sub_819AA38(trackData);
    sub_819ABB8(trackData);
    sub_819AB78(trackData);
}

// clang-format off
void (*const dUnk_0821CAB0[4][7])(struct TrackData*) = {
    [0] = {
        sub_819AAE4,
        sub_819AAE4,
        sub_819ABB8,
        sub_819AB78,
        sub_819AA38,
        sub_819AAC0,
        sub_819ABF8,
    },
    [1] = {
        sub_819AAE4,
        sub_819AAE4,
        sub_819ABB8,
        sub_819AB78,
        sub_819AA38,
        sub_819AAC0,
        sub_819ABF8,
    },
    [2] = {
        sub_819AB30,
        sub_819AB30,
        sub_819ABB8,
        sub_819AB78,
        sub_819AA38,
        sub_819AAC0,
        sub_819ABF8,
    },
    [3] = {
        sub_819AAE4,
        sub_819AAE4,
        sub_819ABB8,
        sub_819AB78,
        sub_819AA9C,
        sub_819AAC0,
        sub_819ABF8,
    }
};

void (*const* dUnk_08A80688[0xC])(struct TrackData*) = {
    dUnk_0821C98C, dUnk_0821C98C, dUnk_0821C98C, dUnk_0821C98C,
    dUnk_0821C98C, dUnk_0821C98C, dUnk_0821C98C, dUnk_0821C98C,
    dUnk_0821CAB0[0], dUnk_0821CAB0[1], dUnk_0821CAB0[2], dUnk_0821CAB0[3]
};
// clang-format on

u8 sub_819AC14(s32 channel) {
    s32 temp_r1;
    s32 var_r4;
    u8 adsrVol;

    adsrVol = SOUND_INFO_PTR->psgChannels[channel].adsrVol;
    var_r4 = adsrVol >> 4;
    if (!(adsrVol & 0xF)) {
        return var_r4;
    }

    temp_r1 = adsrVol & 7;
    if (adsrVol & 8) {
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
    u32 temp_r1_3;
    u32 temp_r1_4;
    struct PSGChannel* psgChannel;
    u8 temp_r4;
    // clang-format off
    vu16* dUnk_0821CB20[4] = {
        (vu16*)REG_ADDR_SOUND1CNT_X,
        (vu16*)REG_ADDR_SOUND2CNT_H,
        NULL,
        (vu16*)REG_ADDR_SOUND4CNT_H
    };
    vu8* dUnk_0821CB30[4] = {
        (vu8*)REG_ADDR_NR12,
        (vu8*)REG_ADDR_NR22,
        NULL,
        (vu8*)REG_ADDR_NR42
    };
    vu8* dUnk_0821CB40[4] = {
        (vu8*)REG_ADDR_NR11,
        (vu8*)REG_ADDR_NR21,
        NULL,
        NULL
    };
    // clang-format on

    psgChannel = &SOUND_INFO_PTR->psgChannels[channel];
    if (psgChannel->adsrVol != 0) {
        if (psgChannel->length != 0xFF) {
            psgChannel->length += 1;
        }
    }

    switch (psgChannel->adsrPhase) {
        case 0:
            break;
        case 1:
            psgChannel->adsrPhase += 1;
            if (psgChannel->attack != 0xFF) {
                psgChannel->length = 0;
                *dUnk_0821CB30[channel] = psgChannel->adsrVol = ((0xFF - psgChannel->attack) >> 5) | 8;
                *dUnk_0821CB20[channel] = SOUND_INFO_PTR->psgChannels[0].frequency | 0x8000;
                if (dUnk_0821CB40[channel] != NULL) {
                    *dUnk_0821CB40[channel] = psgChannel->duty << 6;
                }
                break;
            }
            goto block_12;
        case 2:
            temp_r4 = sub_819AC14(channel);
            if (temp_r4 < psgChannel->volume) {
                *dUnk_0821CB20[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency;
                break;
            }
        block_12:
            psgChannel->length = 0;
            *dUnk_0821CB30[channel] = psgChannel->adsrVol =
                ((0xFF - psgChannel->decay) >> 5) | (psgChannel->volume << 4);
            *dUnk_0821CB20[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency | 0x8000;
            if (dUnk_0821CB40[channel] != NULL) {
                *dUnk_0821CB40[channel] = psgChannel->duty << 6;
            }
            psgChannel->adsrPhase += 1;
            break;
        case 3:
            temp_r4 = sub_819AC14(channel);
            temp_r1_3 = (u32)(psgChannel->volume * psgChannel->sustain) >> 8;
            if (temp_r4 > temp_r1_3) {
                *dUnk_0821CB20[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency;
                break;
            }
            psgChannel->length = 0;
            *dUnk_0821CB30[channel] = psgChannel->adsrVol = temp_r1_3 << 4;
            *dUnk_0821CB20[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency | 0x8000;
            psgChannel->adsrPhase += 1;
            break;
        case 4:
            *dUnk_0821CB20[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency;
            break;
        case 5:
            temp_r4 = sub_819AC14(channel);
            psgChannel->length = 0;
            temp_r1_4 = (0xFF - psgChannel->release) >> 5;
            if ((temp_r1_4 == 0) || (temp_r4 == 0)) {
                *dUnk_0821CB30[channel] = 0;
                psgChannel->adsrPhase = 0;
                break;
            }
            *dUnk_0821CB30[channel] = psgChannel->adsrVol = (temp_r4 << 4) | temp_r1_4;
            *dUnk_0821CB20[channel] = SOUND_INFO_PTR->psgChannels[0].frequency | 0x8000;
            psgChannel->adsrPhase += 1;
            break;
        case 6:
            temp_r4 = sub_819AC14(channel);
            if (temp_r4 != 0) {
                *dUnk_0821CB20[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency;
                break;
            }
            *dUnk_0821CB30[channel] = psgChannel->adsrVol = 0;
            psgChannel->adsrPhase = 0;
            break;
    }
}

// clang-format off
const u8 dUnk_0821CB50[] = {
    0x60, 0x40, 0x80, 0x20
};
// clang-format on

void sub_819AF18(void) {
    struct PSGChannel* psgChannel;

    psgChannel = &SOUND_INFO_PTR->psgChannels[2];
    switch (psgChannel->adsrPhase) {
        case 0:
            break;
        case 1:
            REG_SOUND3CNT_X = psgChannel->frequency | 0x8000;
            REG_SOUND3CNT_H = dUnk_0821CB50[psgChannel->volume >> 2] << 8;
            psgChannel->adsrPhase = psgChannel->adsrPhase + 1;
            break;
        case 2:
            REG_SOUND3CNT_X = psgChannel->frequency;
            break;
        case 5:
            REG_NR32 = 0;
            psgChannel->adsrPhase = 0;
            break;
    }
}

void sub_819AF88(void) {
    sub_819AC84(0);
    sub_819AC84(1);
    sub_819AF18();
    sub_819AC84(3);
}

void nullsub_7(struct TrackData* trackData) {
    return;
}

void sub_819AFA8(struct SoundInfo* arg0) {
    s32 var_r1;
    s32 var_r3;

    SOUND_INFO_PTR = arg0;
    sub_819A928();
    SOUND_INFO_PTR->field_490 = SOUND_INFO_PTR->field_492 = 0;
    SOUND_INFO_PTR->field_494[0] = 1;
    SOUND_INFO_PTR->field_494[1] = 0;
    SOUND_INFO_PTR->field_494[2] = 0;
    SOUND_INFO_PTR->field_4A4[0] = 0x4B;

    for (var_r3 = 0; var_r3 < 3; var_r3++) {
        SOUND_INFO_PTR->field_498[var_r3] = 0xFFFF;
        for (var_r1 = 0; var_r1 < 0xC; var_r1++) {
            SOUND_INFO_PTR->field_0[var_r3][var_r1].flags = 0;
            SOUND_INFO_PTR->field_0[var_r3][var_r1].trackNum = var_r1;
            SOUND_INFO_PTR->field_0[var_r3][var_r1].player = var_r3;
        }
    }
}

void sub_819B040(struct TrackData* trackData, u8* arg1) {
    trackData->flags = (TRACK_FLAGS_ACTIVE | TRACK_FLAGS_INIT | TRACK_FLAGS_PLAYING);
    trackData->trackStart = arg1;
    trackData->trackOffset = 0;
    trackData->bpm = 120;
    trackData->field_3 = 0;
    trackData->instrument = 0;
    trackData->pan = 127;
    trackData->rest = 1;
    trackData->volume = 200;
    trackData->pitch = 0;
    trackData->pitchRange = 2;
    trackData->field_11 = 0;
}

void sub_819B070(s32 arg0, struct TrackData* trackData) {
    if (!(trackData->flags & TRACK_FLAGS_INIT)) {
        if (trackData->flags & TRACK_FLAGS_PLAYING) {
            dUnk_08A80688[trackData->trackNum][5](trackData);
        }
        trackData->flags |= TRACK_FLAGS_INIT;
    }
}

void sub_819B0AC(s32 arg0) {
    s32 var_r5;
    struct TrackData* trackData;

    var_r5 = 0;
    trackData = &SOUND_INFO_PTR->field_0[arg0][0];
    while (var_r5 < 0xC) {
        if (trackData->flags & TRACK_FLAGS_ACTIVE) {
            sub_819B070(var_r5, trackData);
        }
        var_r5 += 1;
        trackData += 1;
    }
    SOUND_INFO_PTR->field_494[arg0] &= ~1;
}

void sub_819B0F8(s32 arg0, s32 arg1) {
    SOUND_INFO_PTR->field_4A4[arg0] = arg1;
}

void sub_819B110(s32 arg0, s32 arg1) {
    u16 var_r6;
    s32 var_r7;
    struct TrackData* trackData;
    const u16* temp_r5;
    const u16* var_r5;

    sub_819B0AC(arg0);
    sub_819B0F8(arg0, 0x4B);
    SOUND_INFO_PTR->field_494[arg0] |= 1;
    SOUND_INFO_PTR->field_494[arg0] &= ~2;
    var_r5 = dSongs[arg1];
    temp_r5 = dSongs[arg1];
    trackData = &SOUND_INFO_PTR->field_0[arg0][0];
    var_r6 = *var_r5++;
    var_r7 = 0;
    while (var_r7 < 0xC) {
        if (var_r6 & 1) {
            sub_819B040(trackData, (u8*)temp_r5 + *var_r5++);
        } else {
            trackData->flags = 0;
        }
        trackData += 1;
        var_r6 >>= 1;
        var_r7 += 1;
    }
}

void sub_819B19C(s32 arg0) {
    SOUND_INFO_PTR->field_494[arg0] |= 1;
}

void sub_819B1B8(s32 arg0, s32 arg1) {
    s32 var_r4;
    struct TrackData* trackData;

    SOUND_INFO_PTR->field_498[arg0] = arg1 * 0x101;
    if (SOUND_INFO_PTR->field_494[arg0] & 1) {
        for (var_r4 = 0; var_r4 < 0xC; var_r4++) {
            trackData = &SOUND_INFO_PTR->field_0[arg0][var_r4];
            if ((trackData->flags & TRACK_FLAGS_ACTIVE) && !(trackData->flags & TRACK_FLAGS_INIT)) {
                dUnk_08A80688[var_r4][2](trackData);
            }
        }
    }
}

void sub_819B22C(s32 arg0) {
    u16 var_r5;
    s32 var_r7;
    struct TrackData* trackData;
    const u16* temp_r4;
    const u16* var_r4;

    var_r4 = dSoundEffects[arg0];
    temp_r4 = dSoundEffects[arg0];
    var_r5 = *var_r4++;
    trackData = &SOUND_INFO_PTR->field_0[0][0];
    var_r7 = 0;
    while (var_r7 < 0xC) {
        if (var_r5 & 1) {
            sub_819B040(trackData, (u8*)temp_r4 + *var_r4++);
            SOUND_INFO_PTR->field_4B0[var_r7] = arg0;
        }
        var_r7 += 1;
        trackData += 1;
        var_r5 >>= 1;
    }
}

void sub_819B290(s32 arg0) {
    s32 var_r5;
    struct TrackData* trackData;

    var_r5 = 0;
    trackData = &SOUND_INFO_PTR->field_0[0][0];
    while (var_r5 < 0xC) {
        if ((trackData->flags & TRACK_FLAGS_ACTIVE) && (SOUND_INFO_PTR->field_4B0[var_r5] == arg0)) {
            sub_819B070(var_r5, trackData);
            trackData->flags &= ~TRACK_FLAGS_ACTIVE;
        }
        var_r5 += 1;
        trackData += 1;
    }
}

void sub_819B2E0(void) {
    s32 var_r5;
    struct TrackData* trackData;

    var_r5 = 0;
    trackData = &SOUND_INFO_PTR->field_0[0][0];
    while (var_r5 < 0xC) {
        if (trackData->flags & TRACK_FLAGS_ACTIVE) {
            sub_819B070(var_r5, trackData);
            trackData->flags &= ~TRACK_FLAGS_ACTIVE;
        }
        var_r5 += 1;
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
void sub_819B450(struct TrackData* trackData, void (*const* arg1)(struct TrackData*), s32 arg2) {
    s32 var_r1;
    s32 var_r8;
    u8 temp_r4;
    u8 temp_r6;

    if (trackData->flags & TRACK_FLAGS_PLAYING) {
        if (trackData->flags & TRACK_FLAGS_UNK0100) {
            sub_819A72C(trackData, arg1);
        }
        if (trackData->flags & TRACK_FLAGS_UNK0800) {
            sub_819A6A8(trackData, arg1);
        }
    }

    var_r1 = trackData->field_3 + trackData->bpm;
    var_r8 = 0;
    while (var_r1 > arg2) {
        var_r8 += 1;
        var_r1 -= arg2;
    }
    trackData->field_3 = var_r1;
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
    if ((trackData->flags & (TRACK_FLAGS_EXTEND | TRACK_FLAGS_PLAYING)) == TRACK_FLAGS_PLAYING) {
        trackData->flags &= ~(TRACK_FLAGS_EXTEND | TRACK_FLAGS_PLAYING);
        arg1[5](trackData);
        if (trackData->flags & TRACK_FLAGS_UNK0020) {
            trackData->rest = trackData->trackStart[trackData->trackOffset++];
            goto loop_9;
        }
    }

loop_14:
    temp_r6 = trackData->trackStart[trackData->trackOffset++];
    switch (temp_r6 - 0xE0) {
        default:
            temp_r4 = trackData->trackStart[trackData->trackOffset++];
            trackData->note = temp_r4 & 0x7F;
            if (trackData->flags & TRACK_FLAGS_EXTEND) {
                arg1[4](trackData);
                trackData->flags &= ~TRACK_FLAGS_EXTEND;
            } else {
                if (trackData->flags & TRACK_FLAGS_UNK0800) {
                    sub_819A694(trackData);
                }
                if (trackData->flags & TRACK_FLAGS_UNK0100) {
                    sub_819A718(trackData);
                }
                arg1[4](trackData);
                arg1[0](trackData);
                trackData->flags |= 0x80;
            }

            if (temp_r6 == 0) {
                trackData->flags |= TRACK_FLAGS_EXTEND;
                if (!(temp_r4 & 0x80)) {
                    goto loop_14;
                }
                trackData->rest = trackData->trackStart[trackData->trackOffset++];
            } else {
                if (temp_r4 & 0x80) {
                    trackData->flags |= TRACK_FLAGS_UNK0020;
                }
                trackData->rest = temp_r6;
            }
            goto loop_9;
        case 0:
            trackData->field_18 = trackData->trackStart[trackData->trackOffset++];
            trackData->field_19 = trackData->trackStart[trackData->trackOffset++];
            trackData->field_1A = trackData->trackStart[trackData->trackOffset++];
            goto loop_14;
        case 1:
            trackData->flags |= TRACK_FLAGS_UNK0100;
            goto loop_14;
        case 2:
            trackData->flags &= ~TRACK_FLAGS_UNK0100;
            goto loop_14;
        case 3:
            trackData->field_14 = trackData->trackStart[trackData->trackOffset++];
            trackData->field_15 = trackData->trackStart[trackData->trackOffset++];
            trackData->field_16 = trackData->trackStart[trackData->trackOffset++];
            goto loop_14;
        case 4:
            trackData->flags |= TRACK_FLAGS_UNK0800;
            goto loop_14;
        case 5:
            trackData->flags &= ~TRACK_FLAGS_UNK0800;
            goto loop_14;
        case 16:
            trackData->instrument = trackData->trackStart[trackData->trackOffset++];
            goto loop_14;
        case 25:
            trackData->bpm = trackData->trackStart[trackData->trackOffset++];
            goto loop_14;
        case 17:
            trackData->volume = trackData->trackStart[trackData->trackOffset++];
            arg1[2](trackData);
            goto loop_14;
        case 18:
            trackData->pan = trackData->trackStart[trackData->trackOffset++];
            arg1[3](trackData);
            goto loop_14;
        case 19:
            trackData->field_11 = trackData->trackStart[trackData->trackOffset++];
            goto loop_14;
        case 20:
            trackData->pitchRange = trackData->trackStart[trackData->trackOffset++];
            arg1[4](trackData);
            goto loop_14;
        case 21:
            trackData->pitch = trackData->trackStart[trackData->trackOffset++];
            arg1[4](trackData);
            goto loop_14;
        case 22:
            trackData->rest = trackData->trackStart[trackData->trackOffset++];
            goto loop_9;
        case 23:
            // TODO: is the goto fake?
            goto here;
            if ((trackData->flags & (TRACK_FLAGS_EXTEND | TRACK_FLAGS_PLAYING)) == TRACK_FLAGS_PLAYING) {
                trackData->flags &= ~(TRACK_FLAGS_EXTEND | TRACK_FLAGS_PLAYING);
                arg1[5](trackData);
                if (trackData->flags & TRACK_FLAGS_UNK0020) {
                    trackData->rest = trackData->trackStart[trackData->trackOffset++];
                    goto loop_9;
                }
            }
            goto loop_14;
        case 24:
            trackData->trackOffset += (trackData->trackStart[trackData->trackOffset++] | (trackData->trackStart[trackData->trackOffset++] << 8));
            goto loop_14;
        case 8:
        case 9:
        case 10:
        case 11: {
            s32 var2 = trackData->trackStart[trackData->trackOffset++];
            s32 var = trackData->trackStart[trackData->trackOffset++] | (trackData->trackStart[trackData->trackOffset++] << 8);
            trackData->field_1C[temp_r6 & 3] += 1;
            if (var2 < trackData->field_1C[temp_r6 & 3]) {
                trackData->trackOffset += var;
            } else {
                trackData->field_1C[temp_r6 & 3] = 0;
            }
        }
            goto loop_14;
        case 12:
        case 13:
        case 14:
        case 15: {
            s32 var2 = trackData->trackStart[trackData->trackOffset++];
            s32 var = trackData->trackStart[trackData->trackOffset++] | (trackData->trackStart[trackData->trackOffset++] << 8);
            trackData->field_1C[temp_r6 & 3] += 1;
            if (var2 >= trackData->field_1C[temp_r6 & 3]) {
                trackData->trackOffset += var;
                trackData->field_1C[temp_r6 & 3] = 0;
            }
        }
            goto loop_14;
        case 31:
            if (trackData->flags & TRACK_FLAGS_PLAYING) {
                arg1[5](trackData);
            }
            trackData->flags = 0;
            return;
    }
}

// clang-format off
void (*const dUnk_0821CB54[7])(struct TrackData*) = {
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
    void (*const* temp_r5)(struct TrackData*);
    s32 var_r2;
    s32 var_r6;
    u32 var_r9;
    struct TrackData* trackData;

    var_r9 = 0;
    for (var_r2 = 0; var_r2 < 3; var_r2++) {
        if (SOUND_INFO_PTR->field_494[var_r2] & 1) {
            for (var_r6 = 0; var_r6 < 12; var_r6++) {
                trackData = &SOUND_INFO_PTR->field_0[var_r2][var_r6];
                if (trackData->flags & TRACK_FLAGS_ACTIVE) {
                    if (var_r9 & (1 << var_r6)) {
                        trackData->flags |= TRACK_FLAGS_INIT;
                        sub_819B450(trackData, dUnk_0821CB54, SOUND_INFO_PTR->field_4A4[var_r2]);
                    } else {
                        var_r9 |= (1 << var_r6);
                        temp_r5 = dUnk_08A80688[var_r6];
                        if (trackData->flags & TRACK_FLAGS_INIT) {
                            trackData->flags &= ~TRACK_FLAGS_INIT;
                            temp_r5[6](trackData);
                            if (trackData->flags & TRACK_FLAGS_PLAYING) {
                                temp_r5[0](trackData);
                            }
                        }
                        sub_819B450(trackData, temp_r5, SOUND_INFO_PTR->field_4A4[var_r2]);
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

s32 sub_819B9D0(s32 arg0) {
    return sub_819B418(arg0 | 0x5000);
}

s32 sub_819B9E8(s32 arg0) {
    return sub_819B418(arg0 | 0x6000);
}

s32 sub_819BA00(void) {
    return sub_819B418(0x7000);
}

s32 sub_819BA10(s32 arg0, s32 arg1) {
    return sub_819B418(~0x7FFF | (arg0 << 8) | arg1);
}

s32 sub_819BA2C(void) {
    s32 var_r3;
    s32 var_r4;
    s32 var_r6;

    var_r6 = 0;
    for (var_r3 = 0; var_r3 < 3; var_r3++) {
        if (SOUND_INFO_PTR->field_494[var_r3] & 1) {
            for (var_r4 = 0; var_r4 < 0xC; var_r4++) {
                if (SOUND_INFO_PTR->field_0[var_r3][var_r4].flags & TRACK_FLAGS_ACTIVE) {
                    var_r6 |= 1 << var_r3;
                    break;
                }
            }
        }
    }
    return var_r6;
}

s32 sub_819BABC(s32 arg0) {
    s32 var_r3;
    s32 var_r6;

    var_r6 = 0;
    if (SOUND_INFO_PTR->field_494[0] & 1) {
        for (var_r3 = 0; var_r3 < 0xC; var_r3++) {
            if (SOUND_INFO_PTR->field_0[0][var_r3].flags & TRACK_FLAGS_ACTIVE) {
                if (SOUND_INFO_PTR->field_4B0[var_r3] != arg0) {
                    break;
                }
                var_r6 |= 1 << var_r3;
            }
        }
    }
    return var_r6;
}
