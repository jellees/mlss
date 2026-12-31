#ifndef FIELD_OBJECT_H
#define FIELD_OBJECT_H

#pragma interface

class S_MP;

enum FieldObjectState {
    FIELD_OBJECT_STATE_IDLE,
    FIELD_OBJECT_STATE_MOVING,
    FIELD_OBJECT_STATE_ASCENDING,
    FIELD_OBJECT_STATE_DESCENDING,
};

enum FieldObjectType {
    FIELD_OBJECT_TYPE_FPC,
    FIELD_OBJECT_TYPE_FCHR,
    FIELD_OBJECT_TYPE_FBRD,
    FIELD_OBJECT_TYPE_FMON,
    FIELD_OBJECT_TYPE_FBRL,
    FIELD_OBJECT_TYPE_FRCK,
    FIELD_OBJECT_TYPE_FSPL,
    FIELD_OBJECT_TYPE_FBLK,
};

enum FieldObjectFlickerMode {
    FIELD_OBJECT_FLICKER_NONE,
    FIELD_OBJECT_FLICKER_IN,
    FIELD_OBJECT_FLICKER_OUT,
};

struct FieldManager;
struct FieldObjectBehaviorHandlers;

typedef void (*FieldObjectBehaviorHandler)(FieldManager* fieldManager, class FieldObject* object,
                                           FieldObjectBehaviorHandlers* handlers);

struct FieldObjectBehaviorHandlers {
    FieldObjectBehaviorHandler field_0;
    FieldObjectBehaviorHandler field_4;
    FieldObjectBehaviorHandler field_8;
    FieldObjectBehaviorHandler field_C;
};

union FieldObjectEventA8 {
    struct Parameters {
        s16 field_0[4];
        s16 field_8[4];
        s16 field_10[4];
        s16 field_18[4];
        s16 field_20[4];
        s16 field_28[4];
        s16 field_30;
        s16 field_32;
        u16 field_34;
        u8 pad_36[0xA];
        s8 field_40[2];
    } parameters;
    s16 work[0x4A];
    struct Points {
        u8 pad_0[0x32];
        s16 x[16];
        s16 y[16];
        s16 z[16];
        s8 field_92;
        s8 field_93;
    } points;
    struct Values80EE26C {
        u8 pad_0[0x36];
        s16 field_36[4];
        s16 field_3E[4];
    } values_80EE26C;
    struct Values80EE1A4 {
        u8 pad_0[0x30];
        u8 field_30_0 : 2;
        u8 field_30_2 : 1;
        u8 field_30_3 : 1;
        u8 pad_30_4 : 4;
        s8 field_31;
        u8 pad_32[0x2];
        s16 field_34;
        u8 field_36;
        u8 field_37_0 : 3;
    } values_80EE1A4;
    struct Values81370C4 {
        u8 pad_0[0x30];
        s16 field_30[2];
        u8 pad_34[0x2];
        u8 field_36;
        u8 pad_37;
        s16 field_38;
        s16 field_3A;
        s16 field_3C;
        s16 field_3E;
        s8 field_40;
        s8 field_41;
    } values_81370C4;
    struct Values8138A78 {
        u8 pad_0[0x38];
        s16 field_38[2];
        s16 field_3C[2];
    } values_8138A78;
    struct Values813774C {
        u8 pad_0[0x46];
        s16 field_46[8];
    } values_813774C;
};

struct FieldObjectEvent : EventThread {
    union FieldObjectEventA8 field_A8;
    u8 pad_13C[0x4];
    void (*behavior)(FieldManager* fieldManager, class FieldObject* object);
    void (*field_144)(FieldManager* fieldManager, class FieldObject* object);
    struct FieldObjectBehaviorHandlers handlers;

    s32 field_158[2];
    s16 field_160;
    s16 field_162;
    s16 field_164;
    s16 field_166;
    s32 field_168;
    s16 field_16C;
    s16 field_16E;
    s16 field_170;
    u8 pad_172[0x2];
    s32 field_174;
    u16 field_178;
    u16 field_17A;
    u16 field_17C;
    u8 field_17E_0 : 1;
    u8 field_17E_1 : 1;
    u8 field_17E_2 : 1;
    u8 field_17E_3 : 1;
    u8 field_17E_4 : 1;
    u8 field_17E_5 : 1;
    u8 pad_17F[0x5];
    s32 field_184;
    s32 field_188;
    s32 field_18C;
    s32 field_190;
};

class FieldObject {
  public:
    s8 field_0;
    u8 field_1;
    u8 angle;
    u8 field_3;
    s16 state;
    s16 field_6;
    s16 field_8;
    s16 field_A;
    s32 x;
    s32 y;
    s32 z;
    s32 height;
    s32 field_1C;
    struct Coldef* coldef;
    u32 direction : 3;
    u32 field_24_3 : 4;
    u32 field_24_7 : 2;
    u32 field_24_9 : 1;
    u32 field_24_10 : 1;
    u32 field_24_11 : 4;
    u32 field_24_15 : 2;
    u32 field_26_1 : 1;
    u32 field_26_2 : 2;
    u32 field_26_4 : 2;
    u32 field_26_6 : 2;
    u32 pad_27 : 8;
    u8 field_28;
    s8 field_29;
    u8 previousAngle;
    u8 pad_2B;
    s16 previousState;
    u8 pad_2E[0x6];
    s32 previousX;
    s32 previousY;
    s32 previousZ;
    s32 previousHeight;
    u8 pad_44[0x8];
    u32 previousDirection : 3;
    u32 field_4C_3 : 4;
    u32 field_4C_7 : 2;
    u32 field_4C_9 : 7;
    u32 field_4E_0 : 2;
    u32 field_4E_2 : 2;
    u32 field_4E_4 : 2;
    u32 field_4E_6 : 2;
    u32 pad_4F : 8;
    s16 field_50;
    s16 field_52;
    u8 objectIndex;
    u8 initialDirection;
    u8 pad_56[0x2];
    struct FieldObjectEvent script;
    u8 field_1EC[0x20];
    u32 field_20C_0 : 1;
    u32 field_20C_1 : 3;
    u32 field_20C_4 : 1;
    u32 blocksBrothers : 1;
    u32 collidesWithBrothers : 1;
    u32 field_20C_7 : 1;
    u32 collidesWithObjects : 1;
    u32 blocksObjects : 1;
    u32 field_20C_10 : 1;
    u32 field_20C_11 : 1;
    u32 field_20C_12 : 1;
    u32 field_20C_13 : 1;
    u32 field_20C_14 : 1;
    u32 field_20C_15 : 3;
    u32 field_20C_18 : 1;
    u32 type : 3;
    u32 field_20C_22 : 1;
    u32 field_20C_23 : 1;
    u32 field_20C_24 : 1;
    u32 spriteActive : 1;
    u32 field_20C_26 : 1;
    u32 field_20C_27 : 5;
    u32 field_210_0 : 1;
    u32 field_210_1 : 1;
    u32 field_210_2 : 1;
    u32 field_210_3 : 1;
    u32 field_210_4 : 1;
    u32 field_210_5 : 1;
    u32 field_210_6 : 1;
    u32 field_210_7 : 1;
    u32 field_211_0 : 1;
    u32 field_211_1 : 7;
    u32 field_212_0 : 5;
    u32 field_212_5 : 1;
    u32 field_212_6 : 1;
    u32 flickerMode : 2;
    u32 field_212_9 : 4;
    u32 field_212_13 : 1;
    u32 field_212_14 : 2;
    u32 field_214_0 : 3;
    u32 field_214_3 : 3;
    u32 field_214_6 : 1;
    u32 field_214_7 : 1;
    u32 field_214_8 : 1;
    u32 field_214_9 : 1;
    u32 field_214_10 : 1;
    u32 field_214_11 : 1;
    u32 field_214_12 : 1;
    u32 field_214_13 : 4;
    u32 field_214_17 : 1;
    u32 field_214_18 : 2;
    u32 field_214_20 : 1;
    u32 field_214_21 : 1;
    u32 field_214_22 : 1;
    u32 field_214_23 : 1; // Is true when walking, jumping or special jump sprite (confirm in game?)
    u32 field_214_24 : 1;
    u32 field_214_25 : 7;
    u16 field_218;
    u16 field_21A;
    u16 field_21C;
    u16 field_21E;
    u8 field_220;
    u8 field_221;
    u8 field_222;
    u8 field_223;
    struct Coldef* field_224;
    u32 startScript;
    u32 field_22C;
    s32 field_230;
    s32 field_234;
    s8 field_238;
    s8 field_239;
    s8 field_23A;
    s8 spriteYOffset;
    u8 field_23C;
    u8 shadowType;
    s16 field_23E;
    u16 field_240;
    s16 velocityX;
    s16 velocityY;
    u8 pad_246[0x2];
    s32 gravity;
    // The absolute height you become airborne at.
    s32 airStartZ;
    // The height from the floor you become airborne at.
    s32 airStartHeight;
    s32 jumpVelocity;
    s32 velocityZ;
    s32 airFrames;
    s16 field_260;
    u16 field_262;
    s16 defaultJumpVelocity;
    s16 defaultGravity;
    s16 savedDefaultGravity;
    u8 pad_26A[0x2];
    u16 field_26C;
    u8 field_26E;
    u8 pad_26F;
    s16 field_270;
    u16 field_272;
    u16 field_274;
    u16 field_276;
    u16 field_278;
    u16 field_27A;
    u16 field_27C;
    u16 field_27E;
    u16 field_280;
    u8 field_282;
    u8 field_283;
    s32 field_284;
    s32 field_288;
    s32 field_28C;
    S_MP* field_290;
    struct Sprite* sprite;
    u32 spriteStateSaved : 1;
    u32 savedHFlip : 1;
    u32 savedPriority0 : 2;
    u32 savedPriority1 : 2;
    u32 savedAnimationEndAction : 2;
    u32 savedAnimationComplete : 1;
    u32 savedPaused : 1;
    u32 field_299_2 : 6;
    u32 pad_29A : 8;
    u32 savedAnimation : 8;
    u8 savedFrame;
    u16 savedFrameTicksLeft;
    u16 savedAnimationTicks;
    u16 savedXScale;
    u16 savedYScale;
    u8 pad_2A6[0x2];
    u16* field_2A8;
    u16* field_2AC;
    u8* flickerDurations;
    s32 flickerTimer : 8;
    u32 field_2B5_0 : 3;
    u32 field_2B5_3 : 1;
    u32 field_2B5_4 : 2;
    u32 field_2B5_6 : 2;
    u32 field_2B6_0 : 2;
    u32 field_2B6_2 : 2;
    u32 field_2B6_4 : 2;
    u32 field_2B6_6 : 1;
    u32 field_2B6_7 : 1;
    u32 field_2B7_0 : 3;
    s32 field_2B7_3 : 8;
    u32 field_2B8_3 : 5;
    u32 field_2B8_8 : 24;
    s32 field_2BC;
    s32 field_2C0;
    s32 field_2C4;
    s32 field_2C8;
    s32 field_2CC;
    s32 field_2D0;
    s32 field_2D4;
    s16 field_2D8;
    s16 field_2DA;
    s16 field_2DC;
    u16 field_2DE;
    u16 field_2E0;
    u8 pad_2E2[0x2];
    s32 field_2E4;
    s32 field_2E8;
    s32 field_2EC;
    s32 field_2F0;
    s32 field_2F4;
    s16 field_2F8;
    s16 field_2FA[4];
    s16 field_302[4];
    s16 field_30A[4];
    u16 field_312[4];
    u16 field_31A[4];
    s16 field_322;
    s16 field_324;
    u8 pad_326[0x2];
    s32 field_328;
    s32 field_32C;
    u16 field_330;
    u16 field_332;
    void* field_334;

    FieldObject(int roomId, int index);
    void jumpToHeight(int jumpHeight = -1, int gravity = -1, int arg3 = -1);
    void startAirborne(int jumpVelocity = -1, int gravity = -1, int arg3 = -1);
    void updateAirborne();
    void sub_804034C();
    void sub_80415A0();
    void sub_804173C(int set, u8 size1, u8 size2, u8 size3);
    void sub_80418E8(FieldObject** objects);
    struct Coldef* sub_80457E8(int cellX, int cellY, int* floor, int* ceiling, int* top);
    bool sub_80458B0();
    bool sub_8045A94(int mode, int relative, int targetX, int targetY, int targetZ, u16 speed);
    bool sub_8045F04(int mode, int relative, int centerX, int centerY, int centerZ, int arg6, int arg7,
                     int arg8, u16 arg9, u16 arg10, u16 arg11, u16 angle, u16 speed, int direction,
                     int flags);
    void sub_80461B4(FieldObject** objects);
    void sub_80465D8();
    void sub_8046980();
    void sub_8046A10();
    int sub_8046A90(int mode, int relative, s16 target, u16 speed);
    int sub_8046B30(int mode, int relative, s16 target, u16 speed);
    int sub_8046BC8(int mode, int relative, s16 target, u16 speed);
    int sub_8046C78(int mode, int relative, s16 target, u16 speed);
    void sub_8046D18();
    void sub_8047154(int animation, int arg2);
    void sub_8047258(int slot);
    void sub_80472D0(FieldObject* other, bool32 above);
    void sub_8047364(u8 type);
    void sub_80473DC();
    void sub_80474D0();
    void sub_80475A0(int slot);
    void setSpriteActive(bool32 enable);
    void sub_8047DC8(u8 arg);
    void sub_804776C(int value);
    void sub_8047784();
    void sub_80477A8(int a, int b);
    void sub_80478AC(u8 newDirection);
    void sub_804790C(s8 value);
    void sub_8047928();
    void sub_804794C(s16 value);
    void sub_8047958();
    void sub_804796C();
    void sub_8047980();
    void sub_8047994();
    void sub_80479A8();
    bool sub_80479BC();
    bool sub_80479DC();
    bool sub_80479FC();
    bool sub_8047A1C();
    bool sub_8047A3C();
    int sub_8047A5C(int mode, u16 distance, int sign, u16 speed);
    bool sub_8047AF4();

    void sub_8047E50(u16 value);
    int sub_8047E7C();
    void land();
    void sub_8047EFC(u16 speed, u16 arg2, s16 arg3, s16 arg4);
    void sub_8047F60(int newX, int newY, int newHeight, int savePrevious, int relative);
    void sub_8047B08(int mode, int velocityOrHeight);
    void sub_8047B5C(s16 value);
    bool sub_8047B78();
    int sub_8047C18(FieldObject* other);
    void sub_8047D44();
    void sub_8047D64();
    void sub_8047D84(u8 arg);
    void sub_8040790();
    void sub_8040804(bool mode, int animation, int flag);
    u16 sub_813A1C2();
    u16 sub_813A23A();
    virtual ~FieldObject() {
    }
    virtual void createSprite(u16* arg1, u16* arg2, void* arg3);
    virtual void saveSpriteState();
    virtual void showSprite();
    virtual void method5();
    virtual void method6(int arg);
    virtual void method7(u8 force);
    virtual void method8(s16 cameraX, s16 cameraY, FieldObject** objects);
    virtual void method9();
    virtual struct OamNode* method10(struct OamNode* oam, FieldObject** objects);
    virtual void method11();
    virtual void method12(FieldObject** others, int count, u8 flag);
    virtual int method13();
    virtual void method14(FieldObject** objects, u8 arg);
    virtual void method15(u8 arg);
    virtual void startFlicker(FieldObjectFlickerMode mode);
    virtual void updateFlicker();
    virtual void method18(u8 index);
    virtual void method19(u8 index);
};

#endif
