#ifndef TEXT080575C8_H
#define TEXT080575C8_H

#include "process.h"
#include "text0805A230.h"

#pragma interface

class struc_8CDC298 : public Process {
  public:
    u8 pad1C[4];
    S_FX fx;

    struc_8CDC298(u8 priority, char* label) : Process(priority, label) {
    }
    ~struc_8CDC298() {
    }
    virtual void update();
};

class S_MP : public Process {
  public:
    s16 field_1C;
    u16 roomId;
    u16 field_20;
    s16 scrollX;
    s16 scrollY;
    u16 field_26;
    u16 field_28;
    u16 field_2A[3];
    u16 field_30[3];
    u16 width[3];
    u16 height[3];
    u16 field_42[3];
    u16 field_48[3];
    s16 layerX[3];
    s16 layerY[3];
    s16 field_5A[3];
    s16 field_60[3];
    s16 field_66[3];
    s16 field_6C[3];
    s16 offsetX[3];
    s16 offsetY[3];
    s16 rateX[3];
    s16 rateY[3];
    u8 layerFlags[3];
    u8 field_8D[3];
    u8 field_90[3];
    u8* mapw;
    u8* mpdw;
    u8* mids;
    u8* midt;
    u8* cmpw;
    u8* mpcl;
    struct TileAnimation tileAnimations[16]; // 0xAC
    u8 blendState;                           // 0x56C: 0x80 | mode while blending
    u8 blendTurns; // Mode 1: times the direction changed (odd: backwards)
    u8 blendStep;
    u16 blendControl; // 0x570: BLDCNT
    u16 blendTimer;
    struct BlendingStep* blendSteps;
    u8 field_578;
    u8 field_579;
    u8 pad57A[2];
    Process* panm;
    u8 paletteAnimations[4]; // Ids given by sub_8114C1C
    u8 field_584; // Set while a layer is wavy (sub_805C6B8 has something to clean up)
    u8 waveLayer;
    u8 waveFirstLine;
    u8 waveLastLine;
    u8 waveSpeedX;
    u16 waveFrequencyX;
    u16 waveAmplitudeX;
    u16 wavePhaseX;
    u16 waveFrequencyY;
    u16 waveAmplitudeY;
    u16 wavePhaseY;
    u8 waveSpeedY;
    u8 waveMode; // 0: x, 1: y, 2: x and y above y = 152, 3: like 2, growing over time
    u8 waveTimer;
    u8 field_599;
    u8 pad59A[2];

    S_MP(u8 priority, char* label, u16 roomId, s16 scrollX, s16 scrollY, Process* panm);
    ~S_MP();
    virtual void update();
    void sub_8059EC8(u16 roomId);
    void sub_8057FCC();
    void sub_8058148();
    void sub_8059F24();
    void sub_8059F80();
    void sub_8059FE4();
    void sub_805A00C();
    void load_col_set_to_dest();
    void sub_805A0EC(u16 layer, u16* layerWidth, u16* layerHeight);
    struct Coldef* get_coldef_ptr_by_idx(u8 index);
    struct Coldef* get_coldef_ptr_by_xz(s16 x, s16 z);
    u8 sub_805A16C(s16 x, s16 z);
    void sub_805A188(u16 layer, s16* x, s16* y);
    void sub_805A1A8();
    void sub_805B154();
    void sub_805B31C();
    void sub_805B490(u16 index);
    void sub_805B590();
    void sub_805B618(u16 index);
    void sub_805B6C4(u16 layer, u16* mod);
    void sub_805B7F0();
    void sub_805B8BC();
    void sub_805B9D4();
    void sub_805BDB4();
    void sub_805BED8();
    void sub_805BFF0();
    void sub_805C14C();
    void sub_805C78C(u8 index, u8 arg2);
    void sub_805C7B4(u8 index);
    void sub_805C824(u8* mod);
    void sub_805C8A4(u16 collisionId);
    void sub_805C908(u16 playerId);
    void sub_805C96C(u16 cell, u16 count, u16* data);
    void sub_805C9A4(u16 tile, u8 tileCount, u16 file);
    void sub_8057BE4();
    void sub_8057F60(u8 layer, s16 x, s16 y);
    void sub_8058944(u16 layer, s16 x, s16 y);
    void sub_8058ED0(u16 layer, s16 x, s16 y);
    void sub_805905C(u16 layer, s16 x, s16 y);
    void sub_8059190(u16 layer, s16 x, s16 y, s16 screenX, s16 screenY);
    void sub_80592C8(u16 layer, s16 x, s16 y, s16 screenX, s16 screenY);
    void sub_80593FC(u8 field, u16 value);
    void sub_805952C(u16 x, u16 y);
    void sub_8058278();
    void sub_80582DC();
    void sub_80584F8();
    void sub_80587BC(int arg1);
    void sub_8058898(u16 layer, s16 x, s16 y, u16 tile);
    u8 sub_8057C9C(s16 x, s16 y);
    void sub_805C6B8();
};

class Tmap : public Process {
  public:
    s16 field_1C;
    u16 roomId;
    u16 field_20;
    s16 scrollX;
    s16 scrollY;
    u16 field_26;
    u16 field_28;
    u16 field_2A[3];
    u16 field_30[3];
    u16 width[3];
    u16 height[3];
    u16 field_42[3];
    u16 field_48[3];
    s16 layerX[3];
    s16 layerY[3];
    s16 field_5A[3];
    s16 field_60[3];
    u8 pad66[2];
    u8* mmmw;
    u8* mmpd;
    u8* mmcp;
    u8* mmcl;
    u8* mmpl;
    u16 field_7C;

    Tmap(u8 priority, char* label, u16 roomId, u16 arg4);
    ~Tmap();
    virtual void update();
    void sub_8059D8C();
    void sub_8059DDC();
    void sub_8059924();
    void sub_8059AF4();
    void sub_8059D04(int arg1);
    void sub_8059A8C(u16 layer, s16 x, s16 y, u16 tile);
    u8 sub_8059E98(u16 roomId);
    u8 sub_8059EB0(u16 roomId);
};

struct Warp* sub_8059EF0(u16 roomId);
u16 sub_8059F00();

#endif
