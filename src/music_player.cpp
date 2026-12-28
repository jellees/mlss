#include "global.h"
#include "common.h"
#include "main.h"
#include "music_player.h"

struct SoundInfo;

void MusicPlayerInit(void) {
    gGameState.sfxVol = 0xFF00;
    gGameState.bgmVol[0] = 0xFF00;
    gGameState.bgmVol[1] = 0xFF00;

    gGameState.field_8A4[0] = 0x4B00;
    gGameState.field_8A4[1] = 0x4B00;

    sub_819A43C();
    SoundEngineInit((struct SoundInfo*)BUFFER_SOUND_INFO);
    gGameState.field_88C_1 = 3;
    sub_8018E88(0, 100);
}

void sub_8018E88(s32 arg0, s32 vCount) {
    if ((arg0 != gGameState.field_88C_1)
        || ((arg0 == 1) && (gGameState.field_88C_1 == 1) && (vCount != gGameState.vCount))) {
        DmaStop(1);
        DmaStop(2);

        if (gGameState.field_88C_1 == 1) {
            REG_IME = 0;
            BUFFER_REG_DISPSTAT &= ~DISPSTAT_VCOUNT_INTR;
            REG_IE &= ~INTR_FLAG_VCOUNT;
            REG_IF |= INTR_FLAG_VCOUNT;
            REG_IME = 1;
        }
        gGameState.field_88C_1 = arg0;

        if (arg0 == 1) {
            runtime_install_interrupt_callback(INTERRUPT_VCOUNT, MusicPlayerVCount);
            REG_IME = 0;
            BUFFER_REG_DISPSTAT &= 0xFF;
            BUFFER_REG_DISPSTAT |= (vCount << 8) | DISPSTAT_VCOUNT_INTR;
            REG_IE |= INTR_FLAG_VCOUNT;
            REG_IF |= INTR_FLAG_VCOUNT;
            REG_IME = 1;
            gGameState.vCount = vCount;
        }
    }

    gGameState.soundEnabled = 1;
}

static inline s32 StepVolumeFade(s16 step, s32 target, s32 duration, u16* pVolume, u8* pElapsed) {
    // TODO: is it more accurate to say elapsed/duration in in frames or just number of steps?
    if (++(*pElapsed) == duration) {
        *pVolume = target;
        return 0;
    } else {
        s32 volume = *pVolume;
        volume += step;
        if (step > 0) {
            if (volume > target) {
                volume = target;
            }
        } else if (step < 0) {
            if (volume < target) {
                volume = target;
            }
        }
        *pVolume = volume;
        return 1;
    }
}

void MusicPlayerUpdateVolume(void) {
    if (gGameState.sfxFadeActive) {
        gGameState.sfxFadeActive = StepVolumeFade(
            gGameState.sfxVolFadeStep, gGameState.sfxVolFadeTarget, gGameState.sfxVolFadeDuration,
            &gGameState.sfxVol, &gGameState.sfxVolFadeElapsed);
        SoundEngineSetPlayerVolume(0, gGameState.sfxVol >> 8);
    }

    if (gGameState.bgm0FadeActive) {
        gGameState.bgm0FadeActive = StepVolumeFade(
            gGameState.bgmVolFadeStep[0], gGameState.bgmVolFadeTarget[0],
            gGameState.bgmVolFadeDuration[0], &gGameState.bgmVol[0], &gGameState.bgmVolFadeElapsed[0]);
        SoundEngineSetPlayerVolume(1, gGameState.bgmVol[0] >> 8);
        gGameState.bgmSavedVol[0] = gGameState.bgmVol[0];
        if (!gGameState.bgm0FadeActive && (gGameState.bgmVol[0] == 0)) {
            MusicPlayerStopBgm(0);
        }
    }

    if (gGameState.bgm1FadeActive) {
        gGameState.bgm1FadeActive = StepVolumeFade(
            gGameState.bgmVolFadeStep[1], gGameState.bgmVolFadeTarget[1],
            gGameState.bgmVolFadeDuration[1], &gGameState.bgmVol[1], &gGameState.bgmVolFadeElapsed[1]);
        SoundEngineSetPlayerVolume(2, gGameState.bgmVol[1] >> 8);
        gGameState.bgmSavedVol[1] = gGameState.bgmVol[1];
        if (!gGameState.bgm1FadeActive && (gGameState.bgmVol[1] == 0)) {
            MusicPlayerStopBgm(1);
        }
    }

    if (gGameState.field_88D_5) {
        gGameState.field_88D_5 =
            StepVolumeFade(gGameState.field_8BC[0], gGameState.field_8B8[0], gGameState.field_8B4[0],
                           &gGameState.field_8A4[0], &gGameState.field_8B6[0]);
        SoundEngineSetDivisor(1, gGameState.field_8A4[0] >> 8);
    }

    if (gGameState.field_88D_6) {
        gGameState.field_88D_6 =
            StepVolumeFade(gGameState.field_8BC[1], gGameState.field_8B8[1], gGameState.field_8B4[1],
                           &gGameState.field_8A4[1], &gGameState.field_8B6[1]);
        SoundEngineSetDivisor(2, gGameState.field_8A4[1] >> 8);
    }
}

void MusicPlayerPlayBgm(s32 player, s32 songId, s32 volume) {
    if (songId == 0) {
        MusicPlayerStopBgm(player);
    } else {
        if ((MusicPlayerBgmPlaying(player) == 0) || (gGameState.bgmSongId[player] != songId)) {
            SoundEnginePlayBgm(player + 1, songId);
            if (volume == -1) {
                if (gGameState.bgmSavedVol[player] == 0) {
                    MusicPlayerSetBgmVolume(player, 0xFF, 0);
                } else {
                    gGameState.bgmVol[player] = gGameState.bgmSavedVol[player];
                }
            } else {
                MusicPlayerSetBgmVolume(player, volume, 0);
            }
            gGameState.field_8A4[player] = 0x4B00;
        }
    }
    gGameState.bgmSongId[player] = songId;
}

void MusicPlayerSetBgmVolume(s32 player, u8 volume, u8 fadeDuration) {
    s32 targetVol;

    // If no fade, set volume directly
    if (fadeDuration == 0) {
        gGameState.bgmVol[player] = gGameState.bgmSavedVol[player] = volume << 8;
        SoundEngineSetPlayerVolume(player + 1, volume);
        return;
    }

    targetVol = volume << 8;
    gGameState.bgmVolFadeTarget[player] = targetVol;
    gGameState.bgmVolFadeDuration[player] = fadeDuration;
    gGameState.bgmVolFadeElapsed[player] = 0;
    gGameState.bgmVolFadeStep[player] = (targetVol - gGameState.bgmVol[player]) / fadeDuration;
    if (player == 0) {
        gGameState.bgm0FadeActive = 1;
    } else {
        gGameState.bgm1FadeActive = 1;
    }
}

void sub_8019460(s32 arg0, u8 arg1, u8 arg2) {
    s32 temp_r0;

    if (arg2 == 0) {
        gGameState.field_8A4[arg0] = arg1 << 8;
        SoundEngineSetDivisor(arg0 + 1, arg1);
        return;
    }

    temp_r0 = arg1 << 8;
    gGameState.field_8B8[arg0] = temp_r0;
    gGameState.field_8B4[arg0] = arg2;
    gGameState.field_8B6[arg0] = 0;
    gGameState.field_8BC[arg0] = (temp_r0 - (gGameState.field_8A4[arg0] << 8)) / arg2;
    if (arg0 == 0) {
        gGameState.field_88D_5 = 1;
    } else {
        gGameState.field_88D_6 = 1;
    }
}

void MusicPlayerSetSfxVolume(u8 volume, u8 fadeDuration) {
    s32 targetVol;

    // If no fade, set volume directly
    if (fadeDuration == 0) {
        gGameState.sfxVol = volume << 8;
        SoundEngineSetPlayerVolume(0, volume);
        return;
    }

    targetVol = volume << 8;
    gGameState.sfxVolFadeTarget = targetVol;
    gGameState.sfxVolFadeDuration = fadeDuration;
    gGameState.sfxVolFadeElapsed = 0;
    gGameState.sfxFadeActive = 1;
    // BUG: sfxVol is already shifted, so this equation does not work as intended
    gGameState.sfxVolFadeStep = (targetVol - (gGameState.sfxVol << 8)) / fadeDuration;
}

bool sub_8019588(s32 arg0) {
    return SoundEngineGetSFXTracks(arg0) != 0;
}

void MusicPlayerStopAllSfx(void) {
    SoundEngineStopAllSfx();
}

void MusicPlayerStopSfx(s32 arg0) {
    SoundEngineStopSfx(arg0);
}

void MusicPlayerPlaySfx(s32 arg0, s32 volume) {
    SoundEnginePlaySfx(arg0);
    if ((volume != -1) || (gGameState.sfxVol == 0)) {
        if (gGameState.sfxVol == 0) {
            volume = 0xFF;
        }
        MusicPlayerSetSfxVolume(volume, 0);
    }
}

bool MusicPlayerBgmPlaying(s32 player) {
    u32 var = SoundEngineGetPlayersActive() >> (player + 1);
    return var & 1;
}

s32 MusicPlayerGetBgmSongId(s32 player) {
    return gGameState.bgmSongId[player];
}

void MusicPlayerStopBgm(s32 player) {
    SoundEngineStopBgm(player + 1);
    gGameState.bgmVol[player] = 0;
}

void MusicPlayerResumeBgm(s32 player, s32 volume, u8 fadeDuration) {
    SoundEngineResumeBgm(player + 1);
    if (volume == -1) {
        volume = gGameState.bgmSavedVol[player] >> 8;
        if (volume == 0) {
            volume = 0xFF;
        }
    }
    MusicPlayerSetBgmVolume(player, volume, fadeDuration);
}

void MusicPlayerVBlank(void) {
    if (gGameState.soundEnabled) {
        SoundEngineUpdate();
        sub_819A600();
    }
}

void MusicPlayerVCount(void) {
    // TODO: depending on what sub_819A5D2 does, this may be just more than a VCount routine
    if (gGameState.soundEnabled) {
        sub_819A5D2();
    }
}

void MusicPlayerDisableAudio(void) {
    REG_TM0CNT_H &= ~TIMER_ENABLE;
    REG_SOUNDCNT_H = 0x80 | SOUND_B_MIX_FULL;

    REG_DMA1CNT = (REG_DMA1CNT & ((DMA_INTR_ENABLE | DMA_SRC_FIXED | DMA_SRC_DEC) << 16))
                  | ((DMA_ENABLE | DMA_START_NOW | DMA_32BIT | DMA_SRC_INC | DMA_DEST_FIXED) << 16) | 4;
    asm("nop");
    asm("nop");
    asm("nop");
    asm("nop");
    REG_DMA1CNT &= ~(DMA_ENABLE << 16);

    REG_DMA2CNT = (REG_DMA2CNT & ((DMA_INTR_ENABLE | DMA_SRC_FIXED | DMA_SRC_DEC) << 16))
                  | ((DMA_ENABLE | DMA_START_NOW | DMA_32BIT | DMA_SRC_INC | DMA_DEST_FIXED) << 16) | 4;
    asm("nop");
    asm("nop");
    asm("nop");
    asm("nop");
    REG_DMA2CNT &= ~(DMA_ENABLE << 16);
}

void sub_08019744(void) {
    SoundEngineStopBgm(0);
    SoundEngineStopBgm(1);
    SoundEngineStopAllSfx();
    MusicPlayerDisableAudio();
    gGameState.soundEnabled = 0;
}
