#ifndef FIELD_OBJECT_H
#define FIELD_OBJECT_H

// Objects on the field (Mario, Luigi, NPCs, ...). FieldObject is implemented in src/field_object.cpp
// (0x0803FEB8-0x08048064), which has `#pragma implementation` for this header: it emits the vtable
// (0x08CDBDE8) and the out-of-line copies of the inline members at the end of its .text. g++ emits
// those in reverse order of definition: the inline members defined in field_object.cpp (sub_8047DC8
// first, showSprite last), then the ones defined in this class (~FieldObject).
#pragma interface

class S_MP;

// FieldObject::state. The base class only sets the generic values below (sub_804034C, from the
// physics); subclasses use higher values for their own actions (FieldPlayerCharacter: 4, 5 = hammer, 7
// = hammer hits, 10, ...). method6 re-applies the animation when it changes.
enum FieldObjectState {
    FIELD_OBJECT_STATE_IDLE,
    FIELD_OBJECT_STATE_MOVING,
    FIELD_OBJECT_STATE_ASCENDING,
    FIELD_OBJECT_STATE_DESCENDING,
};

// FieldObject::type: the type of the object's record in the room's object list (record byte 0x12 bits
// 3-5, get_field_object_type), named after the heap labels make_field_objects_80267C0 gives them.
enum FieldObjectType {
    FIELD_OBJECT_TYPE_FPC,  // The brothers (FieldPlayerCharacter)
    FIELD_OBJECT_TYPE_FCHR, // NPCs
    FIELD_OBJECT_TYPE_FBRD,
    FIELD_OBJECT_TYPE_FMON, // FieldMonster
    FIELD_OBJECT_TYPE_FBRL, // Barrels
    FIELD_OBJECT_TYPE_FRCK, // Breakable rocks
    FIELD_OBJECT_TYPE_FSPL, // FieldSpriteLayout
    FIELD_OBJECT_TYPE_FBLK, // FieldBlock
};

// FieldObject::flickerMode (startFlicker/updateFlicker): blinks the sprite on and off using the span
// lengths in byte_83A061C.
enum FieldObjectFlickerMode {
    FIELD_OBJECT_FLICKER_NONE,
    // Walks the table backwards: visible spans grow (2 -> 8 frames) and the object ends visible.
    FIELD_OBJECT_FLICKER_IN,
    // Walks the table forwards: visible spans shrink (8 -> 2 frames) and the object ends hidden.
    FIELD_OBJECT_FLICKER_OUT,
};

struct FieldManager;
struct FieldObjectBehaviorHandlers;

// A step of a behavior that runs as a sequence of handlers (behavior 2, sub_8139A04: sub_813B380 calls
// FieldObjectEvent::handlers.field_0). Each step gets the handlers and installs the next one.
typedef void (*FieldObjectBehaviorHandler)(FieldManager* fieldManager, class FieldObject* object,
                                           FieldObjectBehaviorHandlers* handlers);

struct FieldObjectBehaviorHandlers {
    FieldObjectBehaviorHandler field_0; // Called each frame
    FieldObjectBehaviorHandler field_4;
    FieldObjectBehaviorHandler field_8;
    FieldObjectBehaviorHandler field_C; // Set by sub_8136C3C, sub_8139758 and sub_805155C
};

// Behavior parameters and work area of an object's script (FieldObjectEvent::field_A8). The callbacks
// installed by sub_80EE440 (off_83C9FC0) are behaviors: each sets up handler pointers from behavior
// on and uses this block. The parameters at 0x00-0x41 are the ones sub_8139AA0 loads from the ROM
// record at field_158 and script command 131 (sub_80EE26C) sets. The rest is a work area each behavior
// uses in its own way, so script commands write it as an array (work) or through their own view
// (points, values_80EE26C, values_80EE1A4).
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
    // x, y and z of the points set by sub_80EE028
    struct Points {
        u8 pad_0[0x32];
        s16 x[16];
        s16 y[16];
        s16 z[16];
        s8 field_92; // Point the object is moving to (sub_81368AC)
        s8 field_93; // Point counter, stepped forwards or backwards (sub_81368AC)
    } points;
    // Set by sub_80EE26C
    struct Values80EE26C {
        u8 pad_0[0x36];
        s16 field_36[4];
        s16 field_3E[4];
    } values_80EE26C;
    // Bytes and bitfields set by sub_80EE1A4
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
    // Used by sub_81370C4
    struct Values81370C4 {
        u8 pad_0[0x30];
        s16 field_30[2]; // Distances, one picked at random
        u8 pad_34[0x2];
        u8 field_36; // Bit 0: keep the move inside field_38-field_3E
        u8 pad_37;
        s16 field_38; // Smallest y
        s16 field_3A; // Largest y
        s16 field_3C; // Smallest x
        s16 field_3E; // Largest x
        s8 field_40;
        s8 field_41;
    } values_81370C4;
    // Used by sub_8138A78
    struct Values8138A78 {
        u8 pad_0[0x38];
        s16 field_38[2];
        s16 field_3C[2];
    } values_8138A78;
    // Used by sub_813774C
    struct Values813774C {
        u8 pad_0[0x46];
        s16 field_46[8]; // Weights of the 8 directions around the other object
    } values_813774C;
};

// Script state of an object (FieldObject::script). The field event script code
// (src/field_event_script.cpp) runs a script per object (sub_80EB248) with readCommand /
// FieldEventScript::executeNextCommand.
struct FieldObjectEvent : EventThread {
    union FieldObjectEventA8 field_A8; // Size 0x94
    u8 pad_13C[0x4];
    void (*behavior)(FieldManager* fieldManager, class FieldObject* object);
    void (*field_144)(FieldManager* fieldManager, class FieldObject* object);
    struct FieldObjectBehaviorHandlers handlers;

    s32 field_158[2]; // Set by sub_80EE4CC
    s16 field_160;    // Target x, y and z in pixels (sub_81368AC)
    s16 field_162;
    s16 field_164;
    s16 field_166;
    s32 field_168;
    s16 field_16C; // Start x, y and z in pixels (sub_81378CC); x and y copied to field_160 /
                   // field_162 by sub_8136EFC
    s16 field_16E;
    s16 field_170; // z of the start position (sub_81378CC)
    u8 pad_172[0x2];
    s32 field_174; // Move distance (sub_81378CC); sub_8137440 sets one of the values_81370C4.field_30
                   // distances << 8
    u16 field_178; // Index of the parameters picked by sub_81368AC
    u16 field_17A; // parameters.field_28 entry picked by sub_8136A84
    u16 field_17C;
    u8 field_17E_0 : 1; // Cleared by sub_80EE440
    u8 field_17E_1 : 1;
    u8 field_17E_2 : 1;
    u8 field_17E_3 : 1;
    u8 field_17E_4 : 1;
    u8 field_17E_5 : 1;
    u8 pad_17F[1];
    bool field_180_0 : 1;
    bool field_180_1 : 1;
    u8 field_180_2 : 1; // Cleared by sub_814B92C / sub_814BB24; bits 0 and 1 tested by sub_814BB80
    u8 field_180_3 : 1;
    u8 field_180_4 : 1;
    u8 field_180_5 : 1;
    u8 field_180_6 : 1;
    u8 field_180_7 : 1;
    u8 pad_181[3];
    s32 field_184; // x, y, z and height saved when a move starts (sub_813B224, sub_813E7CC)
    s32 field_188;
    s32 field_18C;
    s32 field_190;
};

class FieldObject {
  public:
    s8 field_0;
    u8 field_1;
    u8 angle; // Facing angle 0-255 (direction = angle / 32)
    u8 field_3;
    s16 state; // enum FieldObjectState
    s16 field_6;
    s16 field_8;
    s16 field_A;
    s32 x;
    s32 y;
    s32 z;                 // Height of the floor the object is on
    s32 height;            // Height above that floor (the vertical position is z + height)
    s32 field_1C;          // Sort key (sub_8047C18): z plus the height of the object below (method14)
    struct Coldef* coldef; // Collision cell the object stands on (method15)
    u32 direction : 3;     // Facing direction 0-7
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
    u8 previousAngle; // method5's copy of angle (0x28 bytes later)
    u8 pad_2B;
    s16 previousState; // method5's copy of state (0x28 bytes later)
    u8 pad_2E[0x6];
    s32 previousX; // method5 copies the first 0x28 bytes here
    s32 previousY;
    s32 previousZ;
    s32 previousHeight;
    u8 pad_44[0x8];
    u32 previousDirection : 3; // method5's copy of direction (0x28 bytes later)
    u32 field_4C_3 : 4;
    u32 field_4C_7 : 2;
    u32 field_4C_9 : 2;
    u32 field_4C_11 : 4;
    u32 field_4C_15 : 1;
    u32 field_4E_0 : 2;
    u32 field_4E_2 : 2;
    u32 field_4E_4 : 2;
    u32 field_4E_6 : 2;
    u32 pad_4F : 8;
    s16 field_50;
    s16 field_52;
    u8 objectIndex;      // Slot in FieldManager::objects (0 = Mario, 1 = Luigi)
    u8 initialDirection; // Starting direction, used by createSprite
    u8 pad_56[0x2];
    struct FieldObjectEvent script;
    u8 field_1EC[0x20];
    u32 field_20C_0 : 1;
    u32 field_20C_1 : 3;
    u32 field_20C_4 : 1;
    // Collision flags from the object's record (byte 0x10 bits 5-6, byte 0x11 bits 0-1). Every push
    // test in method12 pairs one object's collidesWith* bit with the other object's blocks* bit.
    u32 blocksBrothers : 1;       // The brothers bump into it
    u32 collidesWithBrothers : 1; // Bumps into the brothers
    u32 field_20C_7 : 1;
    // Bumps into objects other than the brothers (without it, method12 only checks objects 0-1)
    u32 collidesWithObjects : 1;
    u32 blocksObjects : 1; // Objects other than the brothers bump into it
    u32 field_20C_10 : 1;
    u32 field_20C_11 : 1;
    u32 field_20C_12 : 1;
    u32 field_20C_13 : 1;
    u32 field_20C_14 : 1;
    u32 field_20C_15 : 3;
    u32 field_20C_18 : 1;
    u32 type : 3; // enum FieldObjectType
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
    u32 flickerMode : 2; // enum FieldObjectFlickerMode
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
    struct Coldef* field_224; // Last wall cell hit (method13)
    u32 startScript; // Record +8, run in the object's own script on room load (EVTS::sub_80EF79C)
    u32 field_22C_0 : 10;
    u32 field_22C_10 : 12;
    u32 field_22C_22 : 10;
    s32 field_230;
    s32 field_234;
    s8 field_238;
    s8 field_239; // Sprite animation speed (sprite->speed, sub_804790C)
    s8 field_23A;
    s8 spriteYOffset; // In pixels, negative = up. Only moves the sprite, not the object
    u8 field_23C;
    u8 shadowType; // Shadow drawn by method10 (index into stru_83A065C + 1), 0 = none
    u16 field_23E;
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
    u16 field_260;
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
    s32 field_284; // Collision box left, top and bottom (FieldPlayerCharacter::sub_804B028)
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
    u32 field_2B7_3 : 5;
    u32 field_2B8_0 : 3;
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
    // Four sprite value animations: xScale, yScale, field_8, field_A (sub_8046A90 ...).
    s16 field_2FA[4]; // start
    s16 field_302[4]; // target
    s16 field_30A[4]; // step per frame
    u16 field_312[4]; // frame counter
    u16 field_31A[4]; // duration
    // Fifth animation, of sprite->field_C through a 32-bit offset.
    s16 field_322; // base
    s16 field_324; // step per frame
    u8 pad_326[0x2];
    s32 field_328; // target offset
    s32 field_32C; // current offset
    u16 field_330; // frame counter
    u16 field_332; // duration
    void* field_334;
    // The vtable pointer follows at 0x338.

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
    virtual ~FieldObject() {
    }
    virtual void createSprite(u16* arg1, u16* arg2, void* arg3); // 0x080403C4
    virtual void saveSpriteState();                              // 0x080409F4
    virtual void showSprite();      // 0x08047FDC, inline in field_object.cpp
    virtual void method5();         // 0x08040020
    virtual void method6(int arg);  // 0x08040AE0
    virtual void method7(u8 force); // 0x08040C50
    virtual void method8(s16 cameraX, s16 cameraY, FieldObject** objects);        // 0x08040CF4
    virtual void method9();                                                       // 0x08040FA0
    virtual struct OamNode* method10(struct OamNode* oam, FieldObject** objects); // 0x08041368
    virtual void method11();                                                      // 0x08047CE8
    virtual void method12(FieldObject** others, int count, u8 flag);              // 0x08041A2C
    virtual int method13();                                                       // 0x08041FFC
    virtual void method14(FieldObject** objects, u8 arg);                         // 0x08047C68
    virtual void method15(u8 arg);                                                // 0x08044630
    virtual void startFlicker(FieldObjectFlickerMode mode);                       // 0x08047B98
    virtual void updateFlicker();                                                 // 0x080459C0
    virtual void method18(u8 index);                                              // 0x08047858
    virtual void method19(u8 index);                                              // 0x08047804
};

#endif
