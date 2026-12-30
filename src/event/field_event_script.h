#ifndef FIELD_EVENT_SCRIPT_H
#define FIELD_EVENT_SCRIPT_H

#include "process.h"
#include "event/event.h"
#include "event/text080E9D50.h"

class FieldManager;
class FieldObject;
struct FieldObjectEvent;

// Event script processes of the field (0x080EB248-0x080F1EE8). Their vtables are emitted by
// src/event/field_event_script.cpp, in reverse declaration order.
#pragma interface

// Common base of EVTS and BEVS, which derive from it virtually: their offset 0 is the pointer to
// this subobject (at +4), and their constructors take g++'s hidden __in_chrg argument. It doesn't
// override anything, so g++ reuses Process's vtable for it (the constructors store _vt.7Process
// after constructing it). EventBase is an empty second base at +0x1C (sizeof 1 without
// -fnew-abi), so the command handlers get this + 0x1C.
class FieldEventScript : public Process, public EventBase {
  public:
    FieldEventScript(u8 priority, char* label) : Process(priority, label) {
    }
    ~FieldEventScript() {
    }
    void sub_80EB248();
    void sub_80EB490(FieldObject* object, FieldObjectEvent* script);
    s8 executeNextCommand(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80EC970(FieldObject* object, FieldObjectEvent* script, s32* arguments, u8 index);
    s8 sub_80ECB20(FieldObjectEvent* script, s32* arguments);
    s8 sub_80ECCB0(FieldObjectEvent* script, s32* arguments);
    s8 sub_80ECDA4(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80ED17C(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80ED304(FieldObjectEvent* script, s32* arguments);
    s8 sub_80ED4EC(FieldObjectEvent* script, s32* arguments);
    s8 sub_80ED6A8(FieldObjectEvent* script, s32* arguments);
    s8 sub_80ED750(FieldObjectEvent* script, s32* arguments);
    u8 sub_80ED7D4(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    u8 sub_80ED86C(FieldObjectEvent* script, s32* arguments);
    s8 sub_80ED90C(FieldObjectEvent* script, s32* arguments);
    s8 sub_80ED9A4(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80EDAB0(FieldObjectEvent* script, s32* arguments);
    s8 sub_80EDBC4(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80EDD48(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80EDEB4(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80EDF90(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80EE028(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80EE140(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80EE1A4(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80EE26C(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80EE440(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80EE4CC(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80EE594(FieldObjectEvent* script, s32* arguments);
    s8 sub_80EE624(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80EE73C(FieldObjectEvent* script, s32* arguments);
    s8 script_cmd_show_reaction_bubble(FieldObjectEvent* script, s32* arguments);
    s8 sub_80EEC18(FieldObjectEvent* script, s32* arguments);
    s8 sub_80EECD0(FieldObjectEvent* script, s32* arguments);
    s8 sub_80EEE08(FieldObjectEvent* script, s32* arguments);
    s8 sub_80EEECC(FieldObjectEvent* script, s32* arguments);
    s8 sub_80EEF54(FieldObjectEvent* script, s32* arguments, u32* engineRegisters);
    s8 sub_80EF0B0(FieldObjectEvent* script, s32* arguments, u32* engineRegisters);
    s8 sub_80EF220(FieldObjectEvent* script, s32* arguments);
    s8 sub_80EF27C(FieldObjectEvent* script, s32* arguments);
    s8 sub_80EF2EC(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 script_cmd_start_dialogue(FieldObjectEvent* script, s32* arguments);
    void script_enable_flag_2(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F04F8(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0540(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F056C(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F05DC(FieldObjectEvent* script, s32* arguments, u32* engineRegisters);
    s8 sub_80F0618(FieldObjectEvent* script, s32* arguments, u32* engineRegisters);
    s8 sub_80F0678(FieldObjectEvent* script, s32* arguments, u32* engineRegisters);
    s8 sub_80F06EC(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0704(FieldObjectEvent* script);
    s8 sub_80F0724(FieldObjectEvent* script);
    s8 sub_80F0744(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0780(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0794(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0814(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F087C(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F08A0(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F08C0(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0914(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0938(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F095C(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0984(FieldObjectEvent* script);
    s8 sub_80F09A8(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F09E8(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0A30(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0AE0(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0B0C(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0B4C(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0B80(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0BA4(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0BC0(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0BD8(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0BF0(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0C08(FieldObject* object, FieldObjectEvent* script);
    s8 sub_80F0CC4(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0D38(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0DA0(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0E18(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0E80(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0EEC(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0F60(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F0FA0(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1054(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1088(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F10E0(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F110C(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F112C(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1170(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F11D0(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1230(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F12C8(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F131C(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F13A4(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F143C(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1478(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1490(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F14C4(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    u8 sub_80F14D4(FieldObjectEvent* script, s32* arguments);
    u8 sub_80F155C(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F15DC(FieldObjectEvent* script, s32* arguments);
    u8 sub_80F1648(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F16C0(FieldObjectEvent* script, s32* arguments);
    u8 sub_80F1738(FieldObjectEvent* script, s32* arguments);
    s8 script_cmd_80F17C4(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F17DC(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F17F4(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1858(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    u8 sub_80F18C4(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1934(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    u8 sub_80F1998(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1A1C(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1A3C(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1A7C(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1AA4(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1AE4(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1AEC(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1B14(FieldObjectEvent* script, s32* arguments, u32* engineRegisters);
    s8 sub_80F1BA4(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1C0C(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1C34(FieldObjectEvent* script, s32* arguments);
    s8 sub_80F1C7C(FieldObject* object, FieldObjectEvent* script, s32* arguments, u8 index, s16 count);
    s8 sub_80F1CF8(FieldObjectEvent* script, s32* arguments);
    bool sub_80EB838(FieldObject* object, FieldObjectEvent* script);
    void sub_80EB524(FieldObject* object, u8 type, int arg);
    // Inline, in the .cpp
    bool sub_80F1E44(FieldObject* object, FieldObjectEvent* script);
    void sub_80F1E1C(FieldObject* object, EventThread* script);
    void sub_80F1DF8(FieldObject* object, EventThread* script);
    void sub_80F1DD4(FieldObject* object, EventThread* script);
    void sub_80F1D94(EventThread* script);
    bool sub_80F1D34(FieldObject* object);
};

// "BEVS". Created by FieldManager's constructor (FieldManager::bevs).
class BEVS : virtual public FieldEventScript {
  public:
    BEVS(u8 priority, char* label); // 0x080F048C
    ~BEVS();                        // 0x080F0420
    virtual void update();          // 0x080EF34C
    void sub_80F03C8();
};

// "EVTS": runs the scripts of the field objects. Created by FieldManager's constructor
// (FieldManager::evts).
class EVTS : virtual public FieldEventScript {
  public:
    EVTS(u8 priority, char* label); // 0x080EF3FC
    ~EVTS();                        // 0x080F034C
    virtual void update();          // 0x080EF500
    void sub_80EF618(u16 y, u8* text, u16 width);
    void sub_80EF70C();
    void sub_80EF79C(u8* script);
    void sub_80EF874(u8 objectIndex, u32 script, u8 direction, u8 arg4, u8 arg5, u16 arg6);
    void sub_80EFA14(u16 screenBase, u16 charBase);
    void sub_80EFB18();
    void sub_80EFC08();
    void sub_80EFE7C();
    void sub_80F0000();
    void sub_80F0184();
    void sub_80F01D4(u16 arg0, u8 arg1);
    void sub_80F0218(u8 objectIndex, u8* position);
    void sub_80F028C(u32 script, u8 objectIndex, u16 arg2);
    void sub_80F032C();
};

// A 0x20-byte entry of MapEventInfo::field_2A0, set up by sub_80EE624: a velocity (field_14/18,
// 24.8 per frame) from the script's offsets (field_10/12) and accumulators (field_0-C).
struct MapEventInfoEntry {
    s32 field_0;
    s32 field_4;
    s32 field_8;
    s32 field_C;
    s16 field_10;
    s16 field_12;
    s32 field_14;
    s32 field_18;
    u8 field_1C; // Script that set it up: slot 0-3 or field object index + 4
    u8 pad_1D[0x3];
};

// One of the two 0x10-byte parts of a MapEventInfoEntry320 (set by sub_80EF220 and sub_80EF27C,
// whose script arguments are optionally scaled by 16).
struct MapEventInfoEntry320Part {
    s16 field_0;
    s16 field_2;
    s16 field_4;
    s16 field_6;
    s16 field_8;
    s16 field_A;
    s8 field_C; // Object index, -1: a brother (see MapEventInfoEntry320::field_B_1)
    u8 pad_D[0x3];
};

// A 0x2C-byte entry of MapEventInfo::field_320.
struct MapEventInfoEntry320 {
    struct FieldObject* object; // Set by sub_80EF2EC when it's called for a field object
    s32 field_4;
    u8 field_8;
    u8 field_9;
    u8 field_A;
    u8 field_B_0 : 1;
    u8 field_B_1 : 1; // Part field_C = -1: the leader if set, else any brother (sub_80FBD44)
    struct MapEventInfoEntry320Part parts[2];
};

// Event state of the map ("MEVI", 0x560 bytes): the four global script threads and field state.
// Allocated by the EVTS constructor (0x080EF3FC).
struct MapEventInfo {
    struct EventThread scripts[4];
    struct MapEventInfoEntry field_2A0[4];
    struct MapEventInfoEntry320 field_320[9];
    u16* field_4AC; // "AMSW", 0x800 bytes, allocated by EVTS::sub_80EFA14
    // Script registers 16-52 (see CommonEvent::getRegister). [30] = Luigi leads, [31] (read as u8)
    // = battle parameter used when opcode 152's argument is 0x3F, [32] = FieldManager::field_FA_5
    u32 engineRegisters[ENGINE_REGISTER_COUNT];
    u8 field_544[2]; // Object indices, one per entry of field_550
    u8 field_546[2]; // Angles
    u8 field_548;
    s8 field_549;  // Set to 0x10 by EVTS::sub_80EF79C
    u16 field_54A; // Bit mask of the field_320 entries set up by sub_80EF2EC
    u16 field_54C; // Set by EVTS::sub_80EF874
    u8 pad_54E[0x2];
    u32 field_550; // Bit mask
    u16 field_554[2];
    u16 field_558;
    u16 field_55A_0 : 1;
    u16 field_55A_1 : 1;
    u16 field_55A_2 : 1;
    u16 field_55A_3 : 3;
    u16 field_55A_6 : 2;
    u16 field_55A_8 : 1;
    u16 field_55A_9 : 4; // Bit mask of the field_2A0 entries in use (set by sub_80EE624)
    u16 field_55A_13 : 2;
    u8 pad_55C;
    s8 field_55D; // field_55D-field_55E are set by sub_80EE73C
    u16 field_55E_0 : 6;
    u16 field_55E_6 : 7;
    u16 field_55E_13 : 2;
    u16 field_55E_15 : 1;
};

// Script command tables, indexed by engine (0 field, 1 battle, 2 menu).
extern u8* off_83B9704[];  // CommonEvent::hasResultVariable
extern u8* off_83B98C4[];  // CommonEvent::argumentCount
extern u8* off_83B9D00[];  // CommonEvent::argumentSizes
extern u8* off_83BA13C[];  // CommonEvent::argumentSigns
extern u16* off_83BA4A8[]; // CommonEvent::argumentPropertyIndex
extern u16 word_83BA4B4[]; // Text window heights

#endif
