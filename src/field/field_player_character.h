#ifndef FIELD_PLAYER_CHARACTER_H
#define FIELD_PLAYER_CHARACTER_H

#include "field/field_object.h"

struct Warp;

#pragma interface

enum Brother {
    BROTHER_MARIO = 0,
    BROTHER_LUIGI = 1,
};

enum BrothersForm {
    BROTHERS_FORM_NORMAL = 0,
    BROTHERS_FORM_PUMP_MARIO = 1,
    BROTHERS_FORM_MINI_MARIO = 2,
    BROTHERS_FORM_MOLE_LUIGI = 3,
    BROTHERS_FORM_BARREL_LUIGI = 4,
    BROTHERS_FORM_FIRE_DASH = 5,
    BROTHERS_FORM_THUNDER_TICKLE = 6,
    BROTHERS_FORM_SURFBOARD_LUIGI = 7,
};

enum PlayerActionMode {
    ACTION_MODE_NORMAL = 0,
    ACTION_MODE_TALK = 1,
    ACTION_MODE_INTERACT = 2,
    ACTION_MODE_HIGH_JUMP = 3,
    ACTION_MODE_SPIN_JUMP = 4,
    ACTION_MODE_PUMP_MARIO = 5,
    ACTION_MODE_MOLE_LUIGI = 6,
    ACTION_MODE_7 = 7,
    ACTION_MODE_BARREL_LUIGI = 9,
    ACTION_MODE_MARIO_ON_BARREL = 10,
    ACTION_MODE_MINI_MARIO = 11,
    ACTION_MODE_FIRE_DASH = 12,
    ACTION_MODE_THUNDER_TICKLE = 13,
    ACTION_MODE_14 = 14,
    ACTION_MODE_15 = 15,
    ACTION_MODE_FIRE_DASH_LUIGI_ANGRY = 16,      // When fire dash is not yet unlocked.
    ACTION_MODE_THUNDER_TICKLE_MARIO_ANGRY = 17, // When thunder tickle is not yet unlocked.
    ACTION_MODE_18 = 18,
    ACTION_MODE_SURFBOARD_LUIGI = 19,
};

enum PlayerActionType {
    ACTION_JUMP = 0,
    ACTION_HAMMER = 1,
    ACTION_HAND = 2,
    ACTION_SPIN_JUMP = 3,
    ACTION_HIGH_JUMP = 4,
    ACTION_TALK = 5,
    ACTION_INTERACT = 6,
    ACTION_JUMP_ON_BARREL = 7,
    ACTION_DIG_OUT = 8,
    ACTION_JUMP_OFF_BARREL = 9,
    ACTION_BREAK_BARREL = 10,
    ACTION_SURFBOARD_11 = 11,
    ACTION_SURFBOARD_JUMP = 12,
    ACTION_DISABLED = 13,
};

struct PlayerAction {
    u8 actionMode;
    u8 field_1;
    u8 selectedAction;
    u8 pad_3;
    u16 actionButton;
    u16 switchButton;
    s8** field_8[2];
    u8 field_10[2];
    s8 field_12 : 8;
    s8 field_13 : 8;
    s8 field_14 : 8;
    s8 field_15 : 8;
    u8 field_16_0 : 7;
    u8 field_16_7 : 1;
    u8 field_17_0 : 7;
    u8 field_17_7 : 1;
};

class FieldPlayerCharacter : public FieldObject {
  public:
    s8 field_33C_0 : 7;
    u8 field_33C_7 : 1;
    u16 field_33D_0 : 7;
    u16 field_33D_7 : 1;
    s8 field_33E;
    s8 field_33F;
    u8 field_340;
    u8 field_341;
    u8 field_342;
    s8 field_343;
    s8 field_344;
    s8 field_345;
    u8 field_346;
    u8 field_347;
    s32 field_348;
    s32 field_34C;
    u16 field_350_0 : 4;
    u16 field_350_4 : 2;
    u16 field_350_6 : 1;
    u16 field_350_7 : 4;
    u16 field_350_11 : 2;
    u16 field_350_13 : 1;
    u16 field_350_14 : 1;
    u16 field_350_15 : 1;
    u32 field_352_0 : 1;
    u32 field_352_1 : 1;
    u32 field_352_2 : 1;
    u32 field_352_3 : 1;
    u32 field_352_4 : 1;
    u32 field_352_5 : 1;
    u32 field_352_6 : 1;
    u32 field_352_7 : 1;
    u32 field_353_0 : 1;
    u32 field_353_1 : 1;
    u32 field_353_2 : 1;
    u32 field_353_3 : 1;
    u32 field_353_4 : 2;
    u32 field_353_6 : 1;
    u32 field_353_7 : 1;
    s8 field_354;
    s8 field_355;
    u16 field_356;
    u16 field_358_0 : 3;
    u16 field_358_3 : 1;
    u16 field_358_4 : 8;
    u16 field_358_12 : 1;
    u16 field_358_13 : 3;
    u16 field_35A_0 : 1;
    u32 field_35A_1 : 1;
    u16 field_35A_2 : 1;
    u16 field_35A_3 : 8;
    u16 isMini : 1;
    u16 isMole : 1;
    u16 isPump : 1;
    u16 isBarrel : 1;
    u16 field_35A_15 : 1;
    s32 field_35C;
    u8 pad_360[0x2];
    s16 field_362;
    s16 field_364;
    u8 pad_366[0x2];
    struct PlayerAction* field_368;
    struct Sprite* field_36C;
    u16 field_370;
    s8 field_372;
    s8 field_373;
    s8 field_374;
    u8 pad_375[0x3];
    u8 field_378_0 : 1;
    u8 field_378_1 : 1;
    u8 field_378_2 : 2;
    u8 field_378_4 : 2;
    u8 field_378_6 : 2;
    u8 field_379_0 : 1;
    u8 field_379_1 : 1;
    u8 field_379_2 : 6;
    u8 field_37A;
    u8 field_37B;
    u8 field_37C;
    u8 pad_37D;
    u16 field_37E;
    u16 field_380;
    u16 field_382;
    u16 field_384;
    u8 pad_386[0x2];
    FieldPlayerCharacter* otherBrother;

    FieldPlayerCharacter(int roomId, int index);
    void sub_8048174(int form);
    void sub_8049000(u16 spriteId);
    void sub_80490CC(bool arg);
    void sub_8049224();
    void sub_80492DC();
    void startHammer(bool arg);
    void startHandPower();
    void stopHandPower();
    void showHandPowerSprite(int type);
    void showBarrelBreakingSprite();
    void sub_80497A8();
    void showExclamationBalloon();
    void sub_80499B8();
    void sub_8049AB4(int mode, int animation);
    void sub_8049BD8(int value);
    void sub_8049C38(FieldObject** objects, int count);
    u8 sub_804B028(FieldObject* other);
    bool sub_804B25C(FieldObject* other);
    void sub_804B360(u8 arg1, u8 arg2);
    bool sub_804D0EC();
    bool sub_804D18C();
    int sub_804D2CC();
    bool sub_804D734(int mode, FieldObject** objects, int count);
    bool sub_804DBD0(int mode);
    void sub_804DDF4(FieldObject** objects, int count);
    int sub_804FB3C();
    void sub_804FB64(FieldObject** objects, u8 arg1, bool arg2);
    void sub_804FC30();
    void sub_804FC90();
    void sub_804FD3C();
    u8* sub_8049FF4(u8* data);
    struct Warp* findWarp(struct Warp* warps, int* outX, int* outY, bool grounded, bool filtered);
    void sub_804FCD4();

    virtual void createSprite(u16* arg1, u16* arg2, void* arg3);
    virtual void saveSpriteState();
    virtual void method5();
    virtual void method7(u8 force);
    virtual void method8(s16 cameraX, s16 cameraY, FieldObject** objects);
    virtual void method11();
    virtual void method12(FieldObject** others, int count, u8 flag);
    virtual int method13();
    virtual void method18(u8 index) {
        u32 savedField = field_214_0;
        u32 savedDirection = direction;

        if (state >= 5 && state <= 9) {
            sub_804FCD4();
        } else if (state >= 10 && state <= 12) {
            stopHandPower();
        }
        field_214_0 = savedField;
        direction = savedDirection;
        FieldObject::method18(index);
    }
    virtual void method19(u8 index) {
        u32 savedField = field_214_0;
        u32 savedDirection = direction;

        if (state >= 5 && state <= 9) {
            sub_804FCD4();
        } else if (state >= 10 && state <= 12) {
            stopHandPower();
        }
        field_214_0 = savedField;
        direction = savedDirection;
        FieldObject::method19(index);
    }
};

enum FieldPlayerShotBulletType {
    FIELD_PLAYER_SHOT_BULLET_JET = 2,
    FIELD_PLAYER_SHOT_BULLET_BUBBLE = 3,
    FIELD_PLAYER_SHOT_BULLET_SPIT = 4,
};

class FieldPlayerShotBullet {
  public:
    u32 index : 3;
    u32 type : 3;
    u32 active : 1;
    u32 layer : 4;
    u32 direction : 3;
    u32 onTop : 1;
    u32 pushes : 1;
    u32 sides : 4;
    u32 wallSides : 4;
    u32 field_3 : 8;
    u8 pad_4[0x4];
    s32 x;
    s32 y;
    s32 z;
    s32 height;
    s32 previousX;
    s32 previousY;
    s32 previousZ;
    s32 previousHeight;
    s16 speed;
    s16 velocityX;
    s16 velocityY;
    u16 timer;
    u16 duration;
    u16 boxWidth;
    u16 boxHeight;
    u16 boxDepth;
    u16 hitWidth;
    u16 hitHeight;
    u16 hitDepth;
    s8 frame;
    S_MP* map;
    struct Sprite* sprite;
    FieldObject* owner;

    FieldPlayerShotBullet(int index);
    void sub_804DFE8();
    void sub_804E0D8(int type, FieldObject* owner, int frame);
    void sub_804E33C(FieldObject** objects, int count);
    void sub_804E450();
    u8* sub_804E5C4(u8* data);
    void sub_804E6E0(FieldObject** objects, int count);
    u8 sub_804EA68();
    void sub_804F904();
    struct Coldef* sub_804FA30(int cellX, int cellY, int* floor, int* ceiling, int* top);
    void sub_804FA94(s16 cameraX, s16 cameraY);
    void sub_804FAF8();
    void sub_804FB14();
};

#endif
