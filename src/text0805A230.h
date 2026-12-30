#ifndef TEXT0805A230_H
#define TEXT0805A230_H

#include "process.h"

// File at 0x0805A230-0x0805CCDF (name unknown).
#pragma interface

// Process with vtable 0x08CDC2B8 (name unknown): vertical gradient of the backdrop color, shown by
// sub_805C700. Nothing creates it; FieldManager::field_308 would hold it.
class struc_8CDC2B8 : public Process {
  public:
    u8 field_1C; // Whether the room has a gradient

    struc_8CDC2B8(u8 priority, char* label, u16 roomId);
    ~struc_8CDC2B8();
    virtual void update();
};

class struc_8CDC2A8 : public Process {
  public:
    s16 field_1C;
    u16 field_1E;
    u16 field_20;
    u16 field_22;
    u16 field_24;
    u16 field_26;
    s16 field_28;
    s16 field_2A;
    u8 field_2C;
    u8 field_2D;
    u8 field_2E;
    u8 pad2F;
    s16 field_30;
    s16 field_32;
    s16 field_34;
    s16 field_36;
    u8* bbmw;
    u8* bbmd;
    u8* bbcm;
    u8* bbcl;
    struct MapAnimation mapAnimations[4];
    struct TileAnimation tileAnimations[16];
    Process* panm;           // 0x768, the PANM process that runs the palette animations
    u8 paletteAnimations[4]; // Ids given by sub_8114C1C
    u8 field_770;            // Nonzero pauses the tile animations

    struc_8CDC2A8(u8 priority, char* label, u16 arg3, u16 arg4, u16 arg5, Process* panm);
    ~struc_8CDC2A8();
    virtual void update();
    void sub_805A618();
    void sub_805A6EC();
    void sub_805A7C0();
    void sub_805A900();
    void sub_805A868(u16 layer, s16 x, s16 y, u16 tile);
    void sub_805A954(s16 x, s16 y);
    void sub_805A95C();
    void sub_805A9E8();
    void sub_805AB24();
    void sub_805ABE8(u16 layer, u16* mod);
    void sub_805AC98();
    void sub_805AEC8();
    void sub_805B074();
    void sub_805B120(u16 tile, u8 tileCount, u16 file);
};

// "S_FX": screen transition drawn on BG0, owned by the FieldManager (field_1FC).
class S_FX {
  public:
    u16* mape; // "MAPE"
    u8* mapc;  // "MAPC"
    u16 frame;
    u8 field_A; // Set while the transition runs
    u8 type;    // Index into stru_83A7894

    S_FX();
    ~S_FX();
    bool sub_805C9DC(u8 type);
    bool sub_805CB54();
    void sub_805CC7C();
};

#endif
