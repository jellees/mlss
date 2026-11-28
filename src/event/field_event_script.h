#ifndef FIELD_EVENT_SCRIPT_H
#define FIELD_EVENT_SCRIPT_H

#include "process.h"
#include "event/event.h"
#include "event/text080E9D50.h"

class FieldObject;
struct FieldObjectEvent;

// Event script processes of the field. Implemented in src/field_event_script.cpp and
// asm/field_event_script.s (0x080EB248-0x080F1EE8), whose data holds the vtables of EVTS
// (_vt.4EVTS.16FieldEventScript, 0x08CDC2F8) and BEVS (_vt.4BEVS.16FieldEventScript, 0x08CDC308).
// Interface-only, so that no file emits them.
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
    void sub_80EB248();
    void sub_80EB490(FieldObject* object, FieldObjectEvent* script);
    s8 executeNextCommand(FieldObject* object, FieldObjectEvent* script, s32* arguments);
    s8 sub_80EC970(FieldObject* object, FieldObjectEvent* script, s32* arguments, u8 index);
    void sub_80EC970_prepare(FieldObject* target,
                             FieldObjectEvent* targetScript); // inline, in the .cpp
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
    bool sub_80EB838(FieldObject* object, FieldObjectEvent* script);
    void sub_80EB524(FieldObject* object, u8 type, int arg);
    bool sub_80F1E44(FieldObject* object, FieldObjectEvent* script); // inline, in the .cpp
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
};

// "BEVS". Created by FieldManager's constructor (FieldManager::bevs).
class BEVS : virtual public FieldEventScript {
  public:
    static BEVS* instance; // Set by the constructor

    BEVS(u8 priority, char* label); // 0x080F048C
    ~BEVS();                        // 0x080F0420
    virtual void update();          // 0x080EF34C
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
    u8 pad_C[0x4];
};

// A 0x2C-byte entry of MapEventInfo::field_320.
struct MapEventInfoEntry320 {
    struct FieldObject* object; // Set by sub_80EF2EC when it's called for a field object
    s32 field_4;
    u8 field_8;
    u8 field_9;
    u8 field_A;
    u8 field_B_0 : 1;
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
    u8 field_549;  // Set to 0x10 by EVTS::sub_80EF79C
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
    u8 field_55D; // field_55D-field_55E are set by sub_80EE73C
    u16 field_55E_0 : 6;
    u16 field_55E_6 : 7;
    u16 field_55E_13 : 2;
    u16 field_55E_15 : 1;

    static MapEventInfo* instance;
};

// The pointers of field_event_script.o's .bss (0x03000FC8-0x03000FD7) are static members, which agbcp
// emits in reverse class-declaration order: keep BEVS, MapEventInfo, struc_3000FCC, struc_3000FC8 in
// this order.

// A 0x4C-byte entry of struc_3000FCC::field_4 (windows? see sub_80E9D50)
struct struc_3000FCCEntry {
    u8 pad_0[0x42];
    u8 field_42_0 : 2;
    u8 field_42_2 : 1; // sub_80EB05C waits until it is set
    u8 pad_43[0x9];
};

struct struc_3000FCCData {
    struct struc_3000FCCEntry entries[5]; // Count unknown (at least the ones before field_1B2)
    u8 pad_17C[0x36];
    u8 field_1B2; // Flags tested by sub_80EAEBC
    u8 field_1B3; // Passed to sub_80E7118 by sub_80EB09C
    u8 field_1B4; // Flags: commandWaitForUserInput waits while one is set
};

class struc_3000FCC {
  public:
    u32 field_0;
    struct struc_3000FCCData* field_4;

    struc_3000FCC(void* tiles, int arg2, int arg3); // 0x080E588C
    void sub_80E5AA0(int arg1, int arg2, u16* arg3, int arg4, int arg5, u32* arg6, u32* arg7,
                     u32* arg8);
    void sub_80E5BCC(u8 arg1, s16 x, s16 y, u8 width, u8 height, u16 arg6, u16 flags, u8 arg8,
                     s32 text);
    void sub_80E5FB0(u8 arg1, s16 x, s16 y, u8 width, u8 height, u16 arg6, u16 flags, u8 arg8,
                     u8* text);
    u8 sub_80E635C();
    void sub_80E6E68();
    void sub_80E6FB8(u16 arg1);
    void sub_80E7118(u8 arg1);
    void sub_80E71D0(u8 arg1, s16 arg2, s16 arg3, s16 arg4);
    void sub_80E7438();
    u32 sub_80E92AC(u8* text, int arg2);
    u32 sub_80E9310(u8** texts);
    void sub_80E9330(u16 arg1);

    static struc_3000FCC* instance;
};

// An entry of struc_3000FC8 (4 of them, 16 bytes each)
struct struc_3000FC8Entry {
    struct Sprite* sprite;
    u16 field_4; // sub_80E8E78 puts the sprite at field_4/6 + field_8/A
    u16 field_6;
    u16 field_8; // Screen position (script_cmd_show_reaction_bubble)
    u16 field_A;
    u8 field_C; // Id (sub_80EADEC, sub_80EAE30); EVTS::sub_80EF70C uses it as an object index
    u8 pad_D;
    u8 field_E; // EVTS::sub_80EF70C keeps field_8/A at the screen position of object field_C
    u8 field_F; // Active
};

struct struc_3000FC8 {
    struct struc_3000FC8Entry* entries;

    static struc_3000FC8* instance;
};

#endif
