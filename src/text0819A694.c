#include "global.h"
#include "common.h"

#define SLOT_COUNT  3
#define TRACK_COUNT 12

#define TRACK_FLAGS_ACTIVE  (1 << 0)
#define TRACK_FLAGS_INIT    (1 << 1)
#define TRACK_FLAGS_UNK0004 (1 << 2)
#define TRACK_FLAGS_UNK0008 (1 << 3)
#define TRACK_FLAGS_UNK0010 (1 << 4)
#define TRACK_FLAGS_UNK0020 (1 << 5)
#define TRACK_FLAGS_EXTEND  (1 << 6)
#define TRACK_FLAGS_PLAYING (1 << 7)
#define TRACK_FLAGS_UNK0100 (1 << 8)
#define TRACK_FLAGS_UNK0200 (1 << 9)
#define TRACK_FLAGS_UNK0400 (1 << 10)
#define TRACK_FLAGS_UNK0800 (1 << 11)
#define TRACK_FLAGS_UNK1000 (1 << 12)
#define TRACK_FLAGS_UNK2000 (1 << 13)
#define TRACK_FLAGS_UNK4000 (1 << 14)
#define TRACK_FLAGS_UNK8000 (1 << 15)

enum ChannelFunc {
    CHANNEL_SET_INSTRUMENT,
    CHANNEL_SET_INSTRUMENT_1,
    CHANNEL_SET_VOLUME,
    CHANNEL_SET_PAN,
    CHANNEL_SET_PITCH,
    CHANNEL_SET_EXTEND,
    CHANNEL_SET_MAIN
};

#define CHANNEL_FUNC_COUNT 7

enum EventTypes {
    EVENT_PLAY_BGM,
    EVENT_STOP_BGM,
    EVENT_RESUME_BGM,
    EVENT_UNUSED_3,
    EVENT_UNUSED_4,
    EVENT_PLAY_SFX,
    EVENT_STOP_SFX,
    EVENT_STOP_ALL_SFX,
    EVENT_UNKNOWN_8,
    EVENT_SET_SLOT_VOLUME,
};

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
    u8 track;
    u8 slot;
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

struct PSGChannel {
    u8 attack;
    u8 decay;
    u8 sustain;
    u8 release;
    u8 volume;
    u8 adsrLength;
    u8 duty;
    u8 adsrPhase;
    u16 frequency;
    u8 adsrVol;
};

struct SoundInfo {
    struct TrackData slotTracks[SLOT_COUNT][TRACK_COUNT];
    u16 eventQueue[8];
    s16 eventCurrent;
    s16 eventIndex;
    u8 slotFlags[SLOT_COUNT];
    u16 slotVolume[SLOT_COUNT];
    u16 unused_49E[SLOT_COUNT];
    s32 field_4A4[SLOT_COUNT];
    u16 trackSequence[12];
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
    u16 noteFixed;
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

struct InstrumentRegion* SoundEngineGetInstrument(s32 instrument, s32 note);

void sub_819A694(struct TrackData* trackData) {
    trackData->flags &= ~(TRACK_FLAGS_UNK1000 | TRACK_FLAGS_UNK2000);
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
void PCMFuncPitch(struct TrackData* trackData) {
    u16 noteFixed;
    u16* trackNoteFixed;

    noteFixed = trackData->note << 8;
    noteFixed += (2 * trackData->pitch * trackData->pitchRange);
    noteFixed += trackData->field_11;
    if (trackData->flags & TRACK_FLAGS_UNK0100) {
        noteFixed += sub_819A770(trackData);
    }

    trackNoteFixed = &pcmChannels[trackData->track].noteFixed;
    *trackNoteFixed = noteFixed;
}

void PCMFuncInstrument(struct TrackData* trackData) {
    struct InstrumentRegion* region;
    struct PCMChannel* pcmChannel;

    pcmChannel = &pcmChannels[trackData->track];
    pcmChannel->flags = 0;
    region = SoundEngineGetInstrument(trackData->instrument, trackData->note);
    if (region != NULL) {
        PCMFuncPitch(trackData);
        pcmChannel->sample = region->sample;
        pcmChannel->attack = region->attack;
        pcmChannel->decay = region->decay;
        pcmChannel->sustain = region->sustain;
        pcmChannel->release = region->release;
        pcmChannel->samplePlayback = 0;
        pcmChannel->flags = TRACK_FLAGS_PLAYING;
    }
}

void PCMFuncVolume(struct TrackData* trackData) {
    s32 volume;
    u8 leftPan;
    u8 rightPan;
    s32 rightVol;
    s32 leftVol;

    if (trackData->pan < 128) {
        rightPan = 127;
        leftPan = trackData->pan;
    } else {
        rightPan = 255 - trackData->pan;
        leftPan = 127;
    }

    volume = trackData->volume;
    if (trackData->flags & TRACK_FLAGS_UNK0800) {
        volume += sub_819A6EC(trackData);
        if (volume < 0) {
            volume = 0;
        } else if (volume > 255) {
            volume = 255;
        }
    }

    volume = (volume * ((SOUND_INFO_PTR->slotVolume[trackData->slot] >> 8) + 1)) >> 8;
    rightVol = (rightPan * (volume + 1)) >> 8;
    leftVol = (leftPan * (volume + 1)) >> 8;
    pcmChannels[trackData->track].rightVol = rightVol;
    pcmChannels[trackData->track].leftVol = leftVol;
}

void PCMFuncExtend(struct TrackData* trackData) {
    pcmChannels[trackData->track].flags |= 0x40;
}

void PCMFuncMain(struct TrackData* trackData) {
    PCMFuncPitch(trackData);
    PCMFuncVolume(trackData);
}

// clang-format off
void (*const dChannelFuncPCM[CHANNEL_FUNC_COUNT])(struct TrackData*) = {
    PCMFuncInstrument,
    PCMFuncInstrument,
    PCMFuncVolume,
    PCMFuncVolume,
    PCMFuncPitch,
    PCMFuncExtend,
    PCMFuncMain
};
// clang-format on

struct InstrumentRegion* SoundEngineGetInstrument(s32 instrument, s32 note) {
    struct InstrumentRegion* region;
    struct InstrumentRegion* regionEnd;
    u16* entry;

    entry = (void*)dInstruments;
    region = (struct InstrumentRegion*)((void*)dInstruments + entry[instrument]);
    instrument++;
    regionEnd = (struct InstrumentRegion*)((void*)dInstruments + entry[instrument]);

    while (region != regionEnd) {
        if ((region->lowNote <= note) && (region->highNote >= note)) {
            return region;
        }
        region++;
    }

    return NULL;
}

void SoundEngineResetPSG(void) {
    REG_NR50 = 0x77; // Sound 1-4 Master Volume Left and Right 100%
    REG_NR52 = SOUND_MASTER_ENABLE | SOUND_1_ON | SOUND_2_ON | SOUND_3_ON | SOUND_4_ON;
    REG_SOUNDCNT_H = (REG_SOUNDCNT_H & ~3) | SOUND_CGB_MIX_FULL; // Sound 1-4 100% Volume
    REG_NR14 = 0x80;                                             // Restart Sound
    SOUND_INFO_PTR->field_4F8 = 0xFF;
}

// clang-format off
const u16 dPCMFrequencyTable[] = {
	0x07D3, 0x0763, 0x06F9, 0x0695, 0x0636, 0x05DD,
    0x0589, 0x0539, 0x04EE, 0x04A7, 0x0464, 0x0425,
    0x03E9, 0x03B1, 0x037C, 0x034A, 0x031B, 0x02EE,
    0x02C4, 0x029C, 0x0277, 0x0253, 0x0232, 0x0212,
	0x01F4, 0x01D8, 0x01BE, 0x01A5, 0x018D, 0x0177,
    0x0162, 0x014E, 0x013B, 0x0129, 0x0119, 0x0109,
    0x00FA, 0x00EC, 0x00DF, 0x00D2, 0x00C6, 0x00BB,
    0x00B1, 0x00A7, 0x009D, 0x0094, 0x008C, 0x0084,
	0x007D, 0x0076, 0x006F, 0x0069, 0x0063, 0x005D,
    0x0058, 0x0053, 0x004E, 0x004A, 0x0046, 0x0042,
    0x003E, 0x003B, 0x0037, 0x0034, 0x0031, 0x002E,
    0x002C, 0x0029, 0x0027, 0x0025, 0x0023, 0x0021,
	0x001F, 0x001D, 0x001B, 0x001A, 0x0018, 0x0017,
    0x0016, 0x0014, 0x0013, 0x0012, 0x0011, 0x0010,
    0x000F, 0x000E, 0x000D, 0x000D, 0x000C, 0x000B,
    0x000A, 0x0009, 0x0008, 0x0007, 0x0006, 0x0005,
	0x0004, 0x0003, 0x0002, 0x0001, 0x0000, 0x0000
};
// clang-format on

u16 PCMGetFrequency(u16 noteFixed) {
    s32 note;
    u16 frequency;
    u32 pitch;

    note = (noteFixed >> 8);
    pitch = noteFixed & 0xFF;

    note -= 36;
    if (note < 0) {
        return 0;
    }

    frequency = dPCMFrequencyTable[note];
    return 0x800 - (frequency + (((dPCMFrequencyTable[note + 1] - frequency) * pitch) >> 8));
}

// clang-format off
const u8 dPSGFrequencyTable[] = {
	0xD7, 0xD6, 0xD5, 0xD4, 0xC7, 0xC6,
    0xC5, 0xC4, 0xB7, 0xB6, 0xB5, 0xB4,
	0xA7, 0xA6, 0xA5, 0xA4, 0x97, 0x96,
    0x95, 0x94, 0x87, 0x86, 0x85, 0x84,
	0x77, 0x76, 0x75, 0x74, 0x67, 0x66,
    0x65, 0x64, 0x57, 0x56, 0x55, 0x54,
	0x47, 0x46, 0x45, 0x44, 0x37, 0x36,
    0x35, 0x34, 0x27, 0x26, 0x25, 0x24,
	0x17, 0x16, 0x15, 0x14, 0x07, 0x06,
    0x05, 0x04, 0x03, 0x02, 0x01, 0x00
};
// clang-format on

u8 PSGGetFrequency(s32 note) {
    if (note < 21) {
        return 215;
    }
    if (note > 80) {
        return 0;
    }
    return dPSGFrequencyTable[note - 21];
}

void SoundEngineLoadWave(s32 wave) {
    const u16* pWavePatterns;
    vu16* pWaveRam;

    pWavePatterns = &dWavePatterns[wave * 8];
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

void PSGFuncPitch(struct TrackData* trackData) {
    u16 noteFixed;

    noteFixed = trackData->note << 8;
    noteFixed += trackData->pitch * trackData->pitchRange;
    noteFixed += trackData->field_11;
    if (trackData->flags & TRACK_FLAGS_UNK0100) {
        noteFixed += sub_819A770(trackData);
    }

    SOUND_INFO_PTR->psgChannels[trackData->track & 3].frequency = PCMGetFrequency(noteFixed);
}

void PSGFuncNoisePitch(struct TrackData* trackData) {
    SOUND_INFO_PTR->psgChannels[3].frequency = PSGGetFrequency(trackData->note);
}

void PSGFuncExtend(struct TrackData* trackData) {
    SOUND_INFO_PTR->psgChannels[trackData->track & 3].adsrPhase = 5;
}

void PSGFuncInstrument(struct TrackData* trackData) {
    struct InstrumentRegion* region;
    struct PSGChannel* psgChannel;

    region = SoundEngineGetInstrument(trackData->instrument, trackData->note);
    if (region != NULL) {
        psgChannel = &SOUND_INFO_PTR->psgChannels[trackData->track & 3];
        psgChannel->attack = region->attack;
        psgChannel->decay = region->decay;
        psgChannel->sustain = region->sustain;
        psgChannel->release = region->release;
        psgChannel->duty = region->sample;
        psgChannel->adsrPhase = 1;
    }
}

void PSGFuncWaveInstrument(struct TrackData* trackData) {
    struct InstrumentRegion* region;

    region = SoundEngineGetInstrument(trackData->instrument, trackData->note);
    if (region != NULL) {
        if (SOUND_INFO_PTR->field_4F8 != region->sample) {
            SOUND_INFO_PTR->field_4F8 = region->sample;
            SoundEngineLoadWave(SOUND_INFO_PTR->field_4F8);
        }
        SOUND_INFO_PTR->psgChannels[2].adsrPhase = 1;
    }
}

void PSGFuncPan(struct TrackData* trackData) {
    u8 enabled;
    u8 state;
    u8 nr51;

    enabled = 1 << (trackData->track & 3);
    nr51 = REG_NR51;
    state = nr51 & ~(enabled | (enabled << 4));
    if (trackData->pan <= 128) {
        state |= enabled;
    }
    if (trackData->pan >= 127) {
        state |= (enabled << 4);
    }
    REG_NR51 = state;
}

void PSGFuncVolume(struct TrackData* trackData) {
    SOUND_INFO_PTR->psgChannels[trackData->track & 3].volume =
        (((SOUND_INFO_PTR->slotVolume[trackData->slot] >> 8) + 1) * trackData->volume) >> 12;
}

void PSGFuncMain(struct TrackData* trackData) {
    PSGFuncPitch(trackData);
    PSGFuncVolume(trackData);
    PSGFuncPan(trackData);
}

// clang-format off
void (*const dChannelFuncPSG[4][CHANNEL_FUNC_COUNT])(struct TrackData*) = {
    [0] = { // PULSE 1
        PSGFuncInstrument,
        PSGFuncInstrument,
        PSGFuncVolume,
        PSGFuncPan,
        PSGFuncPitch,
        PSGFuncExtend,
        PSGFuncMain,
    },
    [1] = { // PULSE 2
        PSGFuncInstrument,
        PSGFuncInstrument,
        PSGFuncVolume,
        PSGFuncPan,
        PSGFuncPitch,
        PSGFuncExtend,
        PSGFuncMain,
    },
    [2] = { // WAVE
        PSGFuncWaveInstrument,
        PSGFuncWaveInstrument,
        PSGFuncVolume,
        PSGFuncPan,
        PSGFuncPitch,
        PSGFuncExtend,
        PSGFuncMain,
    },
    [3] = { // NOISE
        PSGFuncInstrument,
        PSGFuncInstrument,
        PSGFuncVolume,
        PSGFuncPan,
        PSGFuncNoisePitch,
        PSGFuncExtend,
        PSGFuncMain,
    }
};

void (*const* TrackFunc[TRACK_COUNT])(struct TrackData*) = {
    dChannelFuncPCM, dChannelFuncPCM, dChannelFuncPCM, dChannelFuncPCM,
    dChannelFuncPCM, dChannelFuncPCM, dChannelFuncPCM, dChannelFuncPCM,
    dChannelFuncPSG[0], dChannelFuncPSG[1], dChannelFuncPSG[2], dChannelFuncPSG[3]
};
// clang-format on

u8 SoundEngineGetPSGEnvelope(s32 channel) {
    s32 maskedVol;
    s32 result;
    u8 adsrVol;

    adsrVol = SOUND_INFO_PTR->psgChannels[channel].adsrVol;
    result = adsrVol >> 4;
    if (!(adsrVol & 15)) {
        return result;
    }

    maskedVol = adsrVol & 7;
    if (adsrVol & 8) {
        result += SOUND_INFO_PTR->psgChannels[channel].adsrLength / maskedVol;
        if (result > 15) {
            result = 15;
        }
    } else {
        result -= SOUND_INFO_PTR->psgChannels[channel].adsrLength / maskedVol;
        if (result < 0) {
            result = 0;
        }
    }
    return result;
}

// fakematch(?): https://decomp.me/scratch/ggM4u
void SoundEngineUpdatePSG(s32 channel) {
    u32 sustainVol;
    u32 releaseVol;
    struct PSGChannel* psgChannel;
    u8 envelopeVol;
    // clang-format off
    vu16* dPSGFrequencyReg[4] = {
        (vu16*)REG_ADDR_SOUND1CNT_X,
        (vu16*)REG_ADDR_SOUND2CNT_H,
        NULL,
        (vu16*)REG_ADDR_SOUND4CNT_H
    };
    vu8* dPSGVolumeReg[4] = {
        (vu8*)REG_ADDR_NR12,
        (vu8*)REG_ADDR_NR22,
        NULL,
        (vu8*)REG_ADDR_NR42
    };
    vu8* dPSGDutyReg[4] = {
        (vu8*)REG_ADDR_NR11,
        (vu8*)REG_ADDR_NR21,
        NULL,
        NULL
    };
    // clang-format on

    psgChannel = &SOUND_INFO_PTR->psgChannels[channel];
    if (psgChannel->adsrVol != 0) {
        if (psgChannel->adsrLength != 255) {
            psgChannel->adsrLength++;
        }
    }

    switch (psgChannel->adsrPhase) {
        case 0:
            break;
        case 1:
            psgChannel->adsrPhase++;
            if (psgChannel->attack != 255) {
                psgChannel->adsrLength = 0;
                *dPSGVolumeReg[channel] = psgChannel->adsrVol = ((255 - psgChannel->attack) >> 5) | 8;
                *dPSGFrequencyReg[channel] = SOUND_INFO_PTR->psgChannels[0].frequency | 0x8000;
                if (dPSGDutyReg[channel] != NULL) {
                    *dPSGDutyReg[channel] = psgChannel->duty << 6;
                }
                break;
            }
            goto block_12;
        case 2:
            envelopeVol = SoundEngineGetPSGEnvelope(channel);
            if (envelopeVol < psgChannel->volume) {
                *dPSGFrequencyReg[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency;
                break;
            }
        block_12:
            psgChannel->adsrLength = 0;
            *dPSGVolumeReg[channel] = psgChannel->adsrVol =
                ((255 - psgChannel->decay) >> 5) | (psgChannel->volume << 4);
            *dPSGFrequencyReg[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency | 0x8000;
            if (dPSGDutyReg[channel] != NULL) {
                *dPSGDutyReg[channel] = psgChannel->duty << 6;
            }
            psgChannel->adsrPhase++;
            break;
        case 3:
            envelopeVol = SoundEngineGetPSGEnvelope(channel);
            sustainVol = (u32)(psgChannel->volume * psgChannel->sustain) >> 8;
            if (envelopeVol > sustainVol) {
                *dPSGFrequencyReg[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency;
                break;
            }
            psgChannel->adsrLength = 0;
            *dPSGVolumeReg[channel] = psgChannel->adsrVol = sustainVol << 4;
            *dPSGFrequencyReg[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency | 0x8000;
            psgChannel->adsrPhase++;
            break;
        case 4:
            *dPSGFrequencyReg[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency;
            break;
        case 5:
            envelopeVol = SoundEngineGetPSGEnvelope(channel);
            psgChannel->adsrLength = 0;
            releaseVol = (255 - psgChannel->release) >> 5;
            if ((releaseVol == 0) || (envelopeVol == 0)) {
                *dPSGVolumeReg[channel] = 0;
                psgChannel->adsrPhase = 0;
                break;
            }
            *dPSGVolumeReg[channel] = psgChannel->adsrVol = (envelopeVol << 4) | releaseVol;
            *dPSGFrequencyReg[channel] = SOUND_INFO_PTR->psgChannels[0].frequency | 0x8000;
            psgChannel->adsrPhase++;
            break;
        case 6:
            envelopeVol = SoundEngineGetPSGEnvelope(channel);
            if (envelopeVol != 0) {
                *dPSGFrequencyReg[channel] = SOUND_INFO_PTR->psgChannels[channel].frequency;
                break;
            }
            *dPSGVolumeReg[channel] = psgChannel->adsrVol = 0;
            psgChannel->adsrPhase = 0;
            break;
    }
}

// clang-format off
const u8 dPSGWaveVolume[] = {
    0x60, 0x40, 0x80, 0x20
};
// clang-format on

void SoundEngineUpdateWave(void) {
    struct PSGChannel* psgChannel;

    psgChannel = &SOUND_INFO_PTR->psgChannels[2];
    switch (psgChannel->adsrPhase) {
        case 0:
            break;
        case 1:
            REG_SOUND3CNT_X = psgChannel->frequency | 0x8000;
            REG_SOUND3CNT_H = dPSGWaveVolume[psgChannel->volume >> 2] << 8;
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

void SoundEnginePSGHandler(void) {
    SoundEngineUpdatePSG(0);
    SoundEngineUpdatePSG(1);
    SoundEngineUpdateWave();
    SoundEngineUpdatePSG(3);
}

void MutedFunc(struct TrackData* trackData) {
    return;
}

void SoundEngineInit(struct SoundInfo* soundInfo) {
    s32 track;
    s32 slot;

    SOUND_INFO_PTR = soundInfo;
    SoundEngineResetPSG();
    SOUND_INFO_PTR->eventCurrent = SOUND_INFO_PTR->eventIndex = 0;
    SOUND_INFO_PTR->slotFlags[0] = 1;
    SOUND_INFO_PTR->slotFlags[1] = 0;
    SOUND_INFO_PTR->slotFlags[2] = 0;
    SOUND_INFO_PTR->field_4A4[0] = 75;

    for (slot = 0; slot < SLOT_COUNT; slot++) {
        SOUND_INFO_PTR->slotVolume[slot] = 0xFFFF;
        for (track = 0; track < TRACK_COUNT; track++) {
            SOUND_INFO_PTR->slotTracks[slot][track].flags = 0;
            SOUND_INFO_PTR->slotTracks[slot][track].track = track;
            SOUND_INFO_PTR->slotTracks[slot][track].slot = slot;
        }
    }
}

void SoundEnginePlayTrack(struct TrackData* trackData, void* start) {
    trackData->flags = (TRACK_FLAGS_ACTIVE | TRACK_FLAGS_INIT | TRACK_FLAGS_PLAYING);
    trackData->trackStart = start;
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

void SoundEngineResetTrack(s32 track, struct TrackData* trackData) {
    if (!(trackData->flags & TRACK_FLAGS_INIT)) {
        if (trackData->flags & TRACK_FLAGS_PLAYING) {
            TrackFunc[trackData->track][CHANNEL_SET_EXTEND](trackData);
        }
        trackData->flags |= TRACK_FLAGS_INIT;
    }
}

void EventStopBgm(s32 slot) {
    s32 track;
    struct TrackData* trackData;

    track = 0;
    trackData = &SOUND_INFO_PTR->slotTracks[slot][0];
    while (track < TRACK_COUNT) {
        if (trackData->flags & TRACK_FLAGS_ACTIVE) {
            SoundEngineResetTrack(track, trackData);
        }
        track++;
        trackData++;
    }
    SOUND_INFO_PTR->slotFlags[slot] &= ~1;
}

void sub_819B0F8(s32 slot, s32 arg1) {
    SOUND_INFO_PTR->field_4A4[slot] = arg1;
}

void EventPlayBgm(s32 slot, s32 songId) {
    u16 trackBit;
    s32 track;
    struct TrackData* trackData;
    const void* songOffset;
    const u16* trackOffset;

    EventStopBgm(slot);
    sub_819B0F8(slot, 75);
    SOUND_INFO_PTR->slotFlags[slot] |= 1;
    SOUND_INFO_PTR->slotFlags[slot] &= ~2;
    trackOffset = dSongs[songId];
    songOffset = dSongs[songId];
    trackData = &SOUND_INFO_PTR->slotTracks[slot][0];
    trackBit = *trackOffset++;
    track = 0;
    while (track < TRACK_COUNT) {
        if (trackBit & 1) {
            SoundEnginePlayTrack(trackData, (void*)songOffset + *trackOffset++);
        } else {
            trackData->flags = 0;
        }
        trackData++;
        trackBit >>= 1;
        track++;
    }
}

void EventResumeBgm(s32 slot) {
    SOUND_INFO_PTR->slotFlags[slot] |= 1;
}

void EventSetSlotVolume(s32 slot, s32 volume) {
    s32 track;
    struct TrackData* trackData;

    SOUND_INFO_PTR->slotVolume[slot] = volume * 257;
    if (SOUND_INFO_PTR->slotFlags[slot] & 1) {
        for (track = 0; track < TRACK_COUNT; track++) {
            trackData = &SOUND_INFO_PTR->slotTracks[slot][track];
            if ((trackData->flags & TRACK_FLAGS_ACTIVE) && !(trackData->flags & TRACK_FLAGS_INIT)) {
                TrackFunc[track][CHANNEL_SET_VOLUME](trackData);
            }
        }
    }
}

void EventPlaySfx(s32 sfxId) {
    u16 trackBits;
    s32 track;
    struct TrackData* trackData;
    const void* sfxOffset;
    const u16* trackOffset;

    trackOffset = dSoundEffects[sfxId];
    sfxOffset = dSoundEffects[sfxId];
    trackBits = *trackOffset++;
    trackData = &SOUND_INFO_PTR->slotTracks[0][0];
    track = 0;
    while (track < TRACK_COUNT) {
        if (trackBits & 1) {
            SoundEnginePlayTrack(trackData, (void*)sfxOffset + *trackOffset++);
            SOUND_INFO_PTR->trackSequence[track] = sfxId;
        }
        track++;
        trackData++;
        trackBits >>= 1;
    }
}

void EventStopSfx(s32 sfxId) {
    s32 track;
    struct TrackData* trackData;

    track = 0;
    trackData = &SOUND_INFO_PTR->slotTracks[0][0];
    while (track < TRACK_COUNT) {
        if ((trackData->flags & TRACK_FLAGS_ACTIVE)
            && (SOUND_INFO_PTR->trackSequence[track] == sfxId)) {
            SoundEngineResetTrack(track, trackData);
            trackData->flags &= ~TRACK_FLAGS_ACTIVE;
        }
        track++;
        trackData++;
    }
}

void EventStopAllSfx(void) {
    s32 track;
    struct TrackData* trackData;

    track = 0;
    trackData = &SOUND_INFO_PTR->slotTracks[0][0];
    while (track < TRACK_COUNT) {
        if (trackData->flags & TRACK_FLAGS_ACTIVE) {
            SoundEngineResetTrack(track, trackData);
            trackData->flags &= ~TRACK_FLAGS_ACTIVE;
        }
        track++;
        trackData++;
    }
}

void SoundEngineEventHandler(void) {
    while (SOUND_INFO_PTR->eventCurrent != SOUND_INFO_PTR->eventIndex) {
        u16 event = SOUND_INFO_PTR->eventQueue[SOUND_INFO_PTR->eventCurrent];
        SOUND_INFO_PTR->eventCurrent = (SOUND_INFO_PTR->eventCurrent + 1) & 7;
        switch (event >> 12) {
            case EVENT_PLAY_BGM:
                EventPlayBgm((event >> 8) & 0xF, event & 0xFF);
                break;
            case EVENT_STOP_BGM:
                EventStopBgm((event >> 8) & 0xF);
                break;
            case EVENT_RESUME_BGM:
                EventResumeBgm((event >> 8) & 0xF);
                break;
            case EVENT_SET_SLOT_VOLUME:
                EventSetSlotVolume((event >> 8) & 0xF, event & 0xFF);
                break;
            case EVENT_PLAY_SFX:
                EventPlaySfx(event & 0xFFF);
                break;
            case EVENT_STOP_SFX:
                EventStopSfx(event & 0xFFF);
                break;
            case EVENT_STOP_ALL_SFX:
                EventStopAllSfx();
                break;
            case EVENT_UNKNOWN_8:
                sub_819B0F8((event >> 8) & 0xF, event & 0xFF);
                break;
        }
    }
}

s32 SoundEngineQueueEvent(u16 event) {
    SOUND_INFO_PTR->eventQueue[SOUND_INFO_PTR->eventIndex] = event;
    SOUND_INFO_PTR->eventIndex = (SOUND_INFO_PTR->eventIndex + 1) & 7;
    return 0;
}

// fakematches: https://decomp.me/scratch/XOXbl
// TODO: arg2 / field_4A4 seems to always be 75?
// higher values slow the song down, while lower values speed the song up
// trackData->field_3 seems to be some sort of related counter
// maybe ticks?
void SoundEngineParse(struct TrackData* trackData, void (*const* trackFunc)(struct TrackData*),
                      s32 arg2) {
    s32 var_r1;
    s32 var_r8;
    u8 noteByte;
    u8 command;

    if (trackData->flags & TRACK_FLAGS_PLAYING) {
        if (trackData->flags & TRACK_FLAGS_UNK0100) {
            sub_819A72C(trackData, trackFunc);
        }
        if (trackData->flags & TRACK_FLAGS_UNK0800) {
            sub_819A6A8(trackData, trackFunc);
        }
    }

    var_r1 = trackData->field_3 + trackData->bpm;
    var_r8 = 0;
    while (var_r1 > arg2) {
        var_r8++;
        var_r1 -= arg2;
    }
    trackData->field_3 = var_r1;
    if (var_r8 == 0) {
        return;
    }

process_rest:
    var_r8 -= trackData->rest;
    if (var_r8 < 0) {
        trackData->rest = -var_r8;
        return;
    }

process_flags:
    if ((trackData->flags & (TRACK_FLAGS_EXTEND | TRACK_FLAGS_PLAYING)) == TRACK_FLAGS_PLAYING) {
        trackData->flags &= ~(TRACK_FLAGS_EXTEND | TRACK_FLAGS_PLAYING);
        trackFunc[CHANNEL_SET_EXTEND](trackData);
        if (trackData->flags & TRACK_FLAGS_UNK0020) {
            trackData->rest = trackData->trackStart[trackData->trackOffset++];
            goto process_rest;
        }
    }

process_command:
    command = trackData->trackStart[trackData->trackOffset++];
    switch (command) {
        default: // play note
            noteByte = trackData->trackStart[trackData->trackOffset++];
            trackData->note = noteByte & 0x7F;
            if (trackData->flags & TRACK_FLAGS_EXTEND) {
                trackFunc[CHANNEL_SET_PITCH](trackData);
                trackData->flags &= ~TRACK_FLAGS_EXTEND;
            } else {
                if (trackData->flags & TRACK_FLAGS_UNK0800) {
                    sub_819A694(trackData);
                }
                if (trackData->flags & TRACK_FLAGS_UNK0100) {
                    sub_819A718(trackData);
                }
                trackFunc[CHANNEL_SET_PITCH](trackData);
                trackFunc[CHANNEL_SET_INSTRUMENT](trackData);
                trackData->flags |= TRACK_FLAGS_PLAYING;
            }

            if (command == 0) {
                trackData->flags |= TRACK_FLAGS_EXTEND;
                if (!(noteByte & 0x80)) {
                    goto process_command;
                }
                trackData->rest = trackData->trackStart[trackData->trackOffset++];
            } else {
                if (noteByte & 0x80) {
                    trackData->flags |= TRACK_FLAGS_UNK0020;
                }
                trackData->rest = command;
            }
            goto process_rest;
        case 0xE0: // unused?
            trackData->field_18 = trackData->trackStart[trackData->trackOffset++];
            trackData->field_19 = trackData->trackStart[trackData->trackOffset++];
            trackData->field_1A = trackData->trackStart[trackData->trackOffset++];
            goto process_command;
        case 0xE1: // unused?
            trackData->flags |= TRACK_FLAGS_UNK0100;
            goto process_command;
        case 0xE2: // unused?
            trackData->flags &= ~TRACK_FLAGS_UNK0100;
            goto process_command;
        case 0xE3: // unused?
            trackData->field_14 = trackData->trackStart[trackData->trackOffset++];
            trackData->field_15 = trackData->trackStart[trackData->trackOffset++];
            trackData->field_16 = trackData->trackStart[trackData->trackOffset++];
            goto process_command;
        case 0xE4: // unused?
            trackData->flags |= TRACK_FLAGS_UNK0800;
            goto process_command;
        case 0xE5: // unused?
            trackData->flags &= ~TRACK_FLAGS_UNK0800;
            goto process_command;
        case 0xF0: // set instrument
            trackData->instrument = trackData->trackStart[trackData->trackOffset++];
            goto process_command;
        case 0xF9: // set bpm
            trackData->bpm = trackData->trackStart[trackData->trackOffset++];
            goto process_command;
        case 0xF1: // set volume
            trackData->volume = trackData->trackStart[trackData->trackOffset++];
            trackFunc[CHANNEL_SET_VOLUME](trackData);
            goto process_command;
        case 0xF2: // set pan
            trackData->pan = trackData->trackStart[trackData->trackOffset++];
            trackFunc[CHANNEL_SET_PAN](trackData);
            goto process_command;
        case 0xF3: // unused?
            trackData->field_11 = trackData->trackStart[trackData->trackOffset++];
            goto process_command;
        case 0xF4: // set pitch range
            trackData->pitchRange = trackData->trackStart[trackData->trackOffset++];
            trackFunc[CHANNEL_SET_PITCH](trackData);
            goto process_command;
        case 0xF5: // set pitch
            trackData->pitch = trackData->trackStart[trackData->trackOffset++];
            trackFunc[CHANNEL_SET_PITCH](trackData);
            goto process_command;
        case 0xF6: // rest
            trackData->rest = trackData->trackStart[trackData->trackOffset++];
            goto process_rest;
        case 0xF7: // unused?
            // TODO: is the goto fake?
            goto process_flags;
            if ((trackData->flags & (TRACK_FLAGS_EXTEND | TRACK_FLAGS_PLAYING))
                == TRACK_FLAGS_PLAYING) {
                trackData->flags &= ~(TRACK_FLAGS_EXTEND | TRACK_FLAGS_PLAYING);
                trackFunc[CHANNEL_SET_EXTEND](trackData);
                if (trackData->flags & TRACK_FLAGS_UNK0020) {
                    trackData->rest = trackData->trackStart[trackData->trackOffset++];
                    goto process_rest;
                }
            }
            goto process_command;
        case 0xF8: // jump
            trackData->trackOffset += (trackData->trackStart[trackData->trackOffset++]
                                       | (trackData->trackStart[trackData->trackOffset++] << 8));
            goto process_command;
        case 0xE8: // unused?
        case 0xE9:
        case 0xEA:
        case 0xEB: {
            s32 var2 = trackData->trackStart[trackData->trackOffset++];
            s32 var = trackData->trackStart[trackData->trackOffset++]
                      | (trackData->trackStart[trackData->trackOffset++] << 8);
            trackData->field_1C[command & 3] += 1;
            if (var2 < trackData->field_1C[command & 3]) {
                trackData->trackOffset += var;
            } else {
                trackData->field_1C[command & 3] = 0;
            }
        }
            goto process_command;
        case 0xEC: // unused?
        case 0xED:
        case 0xEE:
        case 0xEF: {
            s32 var2 = trackData->trackStart[trackData->trackOffset++];
            s32 var = trackData->trackStart[trackData->trackOffset++]
                      | (trackData->trackStart[trackData->trackOffset++] << 8);
            trackData->field_1C[command & 3] += 1;
            if (var2 >= trackData->field_1C[command & 3]) {
                trackData->trackOffset += var;
                trackData->field_1C[command & 3] = 0;
            }
        }
            goto process_command;
        case 0xFF: // end
            if (trackData->flags & TRACK_FLAGS_PLAYING) {
                trackFunc[CHANNEL_SET_EXTEND](trackData);
            }
            trackData->flags = 0;
            return;
    }
}

// clang-format off
void (*const dChannelFuncMuted[CHANNEL_FUNC_COUNT])(struct TrackData*) = {
    MutedFunc,
    MutedFunc,
    MutedFunc,
    MutedFunc,
    MutedFunc,
    MutedFunc,
    NULL,
};
// clang-format on

void SoundEngineTrackHandler(void) {
    void (*const* trackFunc)(struct TrackData*);
    s32 slot;
    s32 track;
    u32 trackBits;
    struct TrackData* trackData;

    trackBits = 0;
    for (slot = 0; slot < SLOT_COUNT; slot++) {
        if (SOUND_INFO_PTR->slotFlags[slot] & 1) {
            for (track = 0; track < TRACK_COUNT; track++) {
                trackData = &SOUND_INFO_PTR->slotTracks[slot][track];
                if (trackData->flags & TRACK_FLAGS_ACTIVE) {
                    if (trackBits & (1 << track)) {
                        // don't output sound if track is playing in earlier slot
                        trackData->flags |= TRACK_FLAGS_INIT;
                        SoundEngineParse(trackData, dChannelFuncMuted, SOUND_INFO_PTR->field_4A4[slot]);
                    } else {
                        trackBits |= (1 << track);
                        trackFunc = TrackFunc[track];
                        if (trackData->flags & TRACK_FLAGS_INIT) {
                            trackData->flags &= ~TRACK_FLAGS_INIT;
                            trackFunc[CHANNEL_SET_MAIN](trackData);
                            if (trackData->flags & TRACK_FLAGS_PLAYING) {
                                trackFunc[CHANNEL_SET_INSTRUMENT](trackData);
                            }
                        }
                        SoundEngineParse(trackData, trackFunc, SOUND_INFO_PTR->field_4A4[slot]);
                    }
                }
            }
        }
    }
}

void SoundEngineUpdate(void) {
    SoundEngineEventHandler();
    SoundEngineTrackHandler();
    SoundEnginePSGHandler();
}

s32 SoundEnginePlayBgm(s32 slot, s32 songId) {
    return SoundEngineQueueEvent((slot << 8) | (EVENT_PLAY_BGM << 12) | songId);
}

s32 SoundEngineStopBgm(s32 slot) {
    return SoundEngineQueueEvent((slot << 8) | (EVENT_STOP_BGM << 12));
}

s32 SoundEngineResumeBgm(s32 slot) {
    return SoundEngineQueueEvent((slot << 8) | (EVENT_RESUME_BGM << 12));
}

s32 SoundEngineSetSlotVolume(s32 slot, s32 volume) {
    return SoundEngineQueueEvent((slot << 8) | (EVENT_SET_SLOT_VOLUME << 12) | volume);
}

s32 SoundEnginePlaySfx(s32 sfxId) {
    return SoundEngineQueueEvent(sfxId | (EVENT_PLAY_SFX << 12));
}

s32 SoundEngineStopSfx(s32 sfxId) {
    return SoundEngineQueueEvent(sfxId | (EVENT_STOP_SFX << 12));
}

s32 SoundEngineStopAllSfx(void) {
    return SoundEngineQueueEvent((EVENT_STOP_ALL_SFX << 12));
}

s32 sub_819BA10(s32 slot, s32 arg1) {
    return SoundEngineQueueEvent((slot << 8) | (EVENT_UNKNOWN_8 << 12) | arg1);
}

s32 SoundEngineSlotsActive(void) {
    s32 slot;
    s32 track;
    s32 slotBits;

    slotBits = 0;
    for (slot = 0; slot < SLOT_COUNT; slot++) {
        if (SOUND_INFO_PTR->slotFlags[slot] & 1) {
            for (track = 0; track < TRACK_COUNT; track++) {
                if (SOUND_INFO_PTR->slotTracks[slot][track].flags & TRACK_FLAGS_ACTIVE) {
                    slotBits |= 1 << slot;
                    break;
                }
            }
        }
    }
    return slotBits;
}

s32 SoundEngineTracksActive(s32 seqId) {
    s32 track;
    s32 trackBits;

    trackBits = 0;
    if (SOUND_INFO_PTR->slotFlags[0] & 1) {
        for (track = 0; track < TRACK_COUNT; track++) {
            if (SOUND_INFO_PTR->slotTracks[0][track].flags & TRACK_FLAGS_ACTIVE) {
                if (SOUND_INFO_PTR->trackSequence[track] != seqId) {
                    break;
                }
                trackBits |= 1 << track;
            }
        }
    }
    return trackBits;
}
