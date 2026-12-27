#ifndef MUSIC_PLAYER_H
#define MUSIC_PLAYER_H

#ifdef __cplusplus
extern "C" {
#endif

void MusicPlayerInit(void);
void sub_8018E88(s32 arg0, s32 vCount);
void MusicPlayerUpdateVolume(void);
void MusicPlayerPlayBgm(s32 slot, s32 songId, s32 volume);
void MusicPlayerSetBgmVolume(s32 slot, u8 volume, u8 fadeDuration);
void sub_8019460(s32 arg0, u8 arg1, u8 arg2);
void MusicPlayerSetSfxVolume(u8 volume, u8 fadeDuration);
bool MusicPlayerSfxPlaying(s32 arg0);
void MusicPlayerStopAllSfx(void);
void MusicPlayerStopSfx(s32 sfxId);
void MusicPlayerPlaySfx(s32 sfxId, s32 volume);
bool MusicPlayerBgmPlaying(s32 slot);
s32 MusicPlayerGetBgmSongId(s32 slot);
void MusicPlayerStopBgm(s32 slot);
void MusicPlayerResumeBgm(s32 slot, s32 volume, u8 fadeDuration);
void MusicPlayerVBlank(void);
void MusicPlayerVCount(void);
void MusicPlayerDisableAudio(void);
void sub_08019744(void);

#ifdef __cplusplus
}
#endif

#endif
