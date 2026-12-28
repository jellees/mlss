#pragma implementation "field_event_script.h"

#include "global.h"
#include "common.h"
#include "heap.h"
#include "sprite.h"
#include "field/field.h"
#include "field/field_object.h"
#include "field/field_block.h"
#include "field/field_monster.h"
#include "event/event.h"
#include "event/text080E9D50.h"
#include "event/field_event_script.h"
#include "event/message_window.h"
#include "random.h"
#include "text080575C8.h"

struc_3000FC8* dword_3000FC8;
struc_3000FCC* dword_3000FCC;
MapEventInfo* dword_3000FD0;
BEVS* dword_3000FD4; // Set by BEVS's constructor

inline bool FieldEventScript::sub_80F1E44(FieldObject* object, FieldObjectEvent* script) {
    s32 arguments[13];

    if (!(script->flags & 1)) {
        return false;
    }
    while (sub_80EB838(object, script) == 0) {
        CommonEvent::readCommand(script, arguments, CommonEvent::instance,
                                 dword_3000FD0->engineRegisters,
                                 CommonEvent::instance->fieldEngineFlags, 0);
        if (!executeNextCommand(object, script, arguments)) {
            break;
        }
    }
    return true;
}

inline void FieldEventScript::sub_80F1E1C(FieldObject* object, EventThread* script) {
    if (!((FieldManager*)parentProcess)->sub_8028E70()) {
        script->flags ^= 0x100;
    }
}

inline void FieldEventScript::sub_80F1DF8(FieldObject* object, EventThread* script) {
    if (!object->sub_8047B78()) {
        script->flags ^= 2;
    }
}

inline void FieldEventScript::sub_80F1DD4(FieldObject* object, EventThread* script) {
    if (!object->sub_8047AF4()) {
        script->flags ^= 0x40;
    }
}

inline void FieldEventScript::sub_80F1D94(EventThread* script) {
    if (script->nextPosition != NULL && !(script->flags & 1)) {
        startScript(script, script->nextPosition, script->nextEndPosition, script->nextFlags,
                    script->nextParentIndex);
    }
}

inline bool FieldEventScript::sub_80F1D34(FieldObject* object) {
    if (!object->field_2B5_0) {
        return false;
    }

    if (object->field_2B6_6 && object->field_24_3) {
        return false;
    }

    if (object->field_2B6_7 && object->field_24_11) {
        return false;
    }

    return true;
}

// Runs the script of every field object.
void FieldEventScript::sub_80EB248() {
    s16 count = ((FieldManager*)parentProcess)->objectCount;
    FieldObject** objects;
    FieldObjectEvent* script;
    s16 i;

    for (i = 0, objects = ((FieldManager*)parentProcess)->objects; i < count; i++, objects++) {
        if (!(*objects)->field_214_21) {
            script = &(*objects)->script;

            if (!(script->flags & 0x1B6)) {
                CommonEvent::setVariable(dword_3000FD0->engineRegisters, script->registers,
                                         CommonEvent::instance->fieldEngineFlags, 0, 0x33, i);
                sub_80F1E44(*objects, script);
            }
        }
    }

    for (i = ((FieldManager*)parentProcess)->objectCount,
        objects = ((FieldManager*)parentProcess)->objects;
         i > 0; i--, objects++) {
        script = &(*objects)->script;

        (*objects)->sub_8046D18();
        if ((script->flags & 0x42) && !(script->flags & 0x84)) {
            if (!(*objects)->field_214_21) {
                (*objects)->sub_80461B4(((FieldManager*)parentProcess)->objects);
            }
        } else if ((script->flags & 0x484) == 0x400) {
            FieldObject* object = *objects;

            if (object->field_20C_0
                && (!object->field_214_21
                    || (object->type == FIELD_OBJECT_TYPE_FMON
                        && ((FieldMonster*)object)->field_344 != NULL
                        && ((FieldMonster*)object)->field_344->field_20C_0))
                && (object->type != FIELD_OBJECT_TYPE_FMON
                    || (((FieldMonster*)object)->field_33C_0 == 1
                        && ((FieldMonster*)object)->field_33C_1 == 0))) {
                object->script.behavior((FieldManager*)parentProcess, object);
            }
        } else if (script->flags & 0x100) {
            if (!(*objects)->field_214_21) {
                ((FieldManager*)parentProcess)->sub_8028C40();
            }
        }
    }
}

void FieldEventScript::sub_80EB490(FieldObject* object, FieldObjectEvent* script) {
    if (object->sprite->animationEndAction != ANIMATION_END_STOP) {
        object->sprite->animationEndAction = ANIMATION_END_STOP;
    }

    if (object->sprite->animationComplete) {
        if (--script->waitFrames == 0) {
            if (script->flags & 0x200) {
                object->field_214_0 = 0;
                script->flags &= ~0x220;
                return;
            }

            object->sub_80474D0();
            script->flags ^= 0x20;
        }

        object->sprite->animationEndAction = ANIMATION_END_LOOP;
    }
}

// Starts the script arg in the object's script (type 4) or in one of the four script slots of
// MapEventInfo (types 0-3), but only if that thread isn't running (flags bit 0). Any other
// type picks the first free one in the order object, slot 1, slot 2, slot 3, slot 0.
void FieldEventScript::sub_80EB524(FieldObject* object, u8 type, int arg) {
    EventThread* slot;

    switch (type) {
        case 4:
            if (object != NULL && !(object->script.flags & 1)) {
                startScript(&object->script, (u8*)arg, NULL, 1, 0xFF);
            }
            break;
        case 2:
            slot = &dword_3000FD0->scripts[1];
            if (!(slot->flags & 1)) {
                startScript(slot, (u8*)arg, NULL, 1, 0xFF);
                FieldManager* fieldManager = (FieldManager*)parentProcess;
                if (fieldManager->objects[0]->collidesWithObjects) {
                    dword_3000FD0->field_55A_6 &= ~1;
                    fieldManager->objects[0]->collidesWithObjects = 0;
                }
                if (fieldManager->objects[1]->collidesWithObjects) {
                    dword_3000FD0->field_55A_6 &= ~2;
                    fieldManager->objects[1]->collidesWithObjects = 0;
                }
                if (!dword_3000FD0->field_55A_1) {
                    ((FieldManager*)parentProcess)->sub_8028D6C(0x3FF);
                }
                break;
            }
            // fallthrough
        case 3:
            slot = &dword_3000FD0->scripts[2];
            if (!(slot->flags & 1) && dword_3000FD0->field_55A_0) {
                startScript(slot, (u8*)arg, NULL, 1, 0xFF);
            }
            break;
        case 0:
            slot = &dword_3000FD0->scripts[0];
            if (!(slot->flags & 1)) {
                startScript(slot, (u8*)arg, NULL, 1, 0xFF);
            }
            break;
        case 1:
            slot = &dword_3000FD0->scripts[3];
            if (!(slot->flags & 1)) {
                startScript(slot, (u8*)arg, NULL, 1, 0xFF);
            }
            break;
        default:
            if (object != NULL && !(object->script.flags & 1)) {
                startScript(&object->script, (u8*)arg, NULL, 1, 0xFF);
                break;
            }
            slot = &dword_3000FD0->scripts[1];
            if (!(slot->flags & 1)) {
                startScript(slot, (u8*)arg, NULL, 1, 0xFF);
                FieldManager* fieldManager = (FieldManager*)parentProcess;
                if (fieldManager->objects[0]->collidesWithObjects) {
                    dword_3000FD0->field_55A_6 &= ~1;
                    fieldManager->objects[0]->collidesWithObjects = 0;
                }
                if (fieldManager->objects[1]->collidesWithObjects) {
                    dword_3000FD0->field_55A_6 &= ~2;
                    fieldManager->objects[1]->collidesWithObjects = 0;
                }
                if (!dword_3000FD0->field_55A_1) {
                    ((FieldManager*)parentProcess)->sub_8028D6C(0x3FF);
                }
                break;
            }
            slot = &dword_3000FD0->scripts[2];
            if (!(slot->flags & 1) && dword_3000FD0->field_55A_0) {
                startScript(slot, (u8*)arg, NULL, 1, 0xFF);
                break;
            }
            slot = &dword_3000FD0->scripts[3];
            if (!(slot->flags & 1)) {
                startScript(slot, (u8*)arg, NULL, 1, 0xFF);
                break;
            }
            slot = &dword_3000FD0->scripts[0];
            if (!(slot->flags & 1)) {
                startScript(slot, (u8*)arg, NULL, 1, 0xFF);
            }
            break;
    }
}

// Checked before each command of a script (sub_80F1E44 stops when it returns true). Returns false
// while the script hasn't reached endPosition, or after starting the next script (nextPosition).
// With flag 8 set it clears flag 4 of the parent script (parentIndex: a slot of MapEventInfo
// for 0-3, field object index + 4 otherwise).
bool FieldEventScript::sub_80EB838(FieldObject* object, FieldObjectEvent* script) {
    if (script->position != script->endPosition) {
        return false;
    }

    if (script->flags & 8) {
        u8 index = script->parentIndex;
        EventThread* other;

        if (index <= 3) {
            other = &dword_3000FD0->scripts[index];
        } else {
            // Pointer arithmetic, not objects[index - 4]: g++ only folds the offset for a pointer.
            other = &(*(((FieldManager*)parentProcess)->objects + index - 4))->script;
        }
        other->flags &= ~4;
        script->flags &= ~8;
    }

    if (object == NULL) {
        struct MapEventInfo* p = dword_3000FD0;
        u16 index = p->field_548 - 1;

        if (p->field_550 & (1 << index)) {
            p->field_550 &= ~(1 << index);
            FieldObject* fieldObject = *(((FieldManager*)parentProcess)->objects + p->field_544[index]);
            fieldObject->script.flags &= ~0x80;
            fieldObject->previousAngle = p->field_546[index];
            fieldObject->angle = p->field_546[index];
            if (fieldObject->field_20C_4 || fieldObject->field_214_0 == 3
                || fieldObject->field_214_0 == 4) {
                fieldObject->direction = dword_3000FD0->field_546[index] >> 5;
            }
        }
    }

    if (script->flags & ~0x403) {
        return true;
    }

    if (script->nextPosition != 0) {
        script->position = script->nextPosition;
        script->endPosition = script->nextEndPosition;
        script->flags = script->nextFlags;
        script->parentIndex = script->nextParentIndex;
        script->nextEndPosition = 0;
        script->nextPosition = 0;
        script->nextFlags = 0;
        script->nextParentIndex = 0;
        return false;
    }

    script->flags &= ~1;
    if (object == NULL) {
        if (dword_3000FD0->field_548 == 1) {
            FieldManager* fieldManager = (FieldManager*)parentProcess;
            fieldManager->objects[0]->collidesWithObjects |= ~dword_3000FD0->field_55A_6 & 1;
            fieldManager->objects[1]->collidesWithObjects |= ~(dword_3000FD0->field_55A_6 >> 1) & 1;
        }
        if (!dword_3000FD0->field_55A_1) {
            if (dword_3000FD0->field_548 == 1) {
                ((FieldManager*)parentProcess)->sub_8028D6C(0);
            }
        } else if (!dword_3000FD0->field_55A_2
                   && dword_3000FD0->field_55A_3 == dword_3000FD0->field_548) {
            ((FieldManager*)parentProcess)->sub_8028D6C(dword_3000FD0->field_554[0]);
            dword_3000FD0->field_55A_1 = dword_3000FD0->field_55A_2 = dword_3000FD0->field_554[0] != 0;
            dword_3000FD0->field_55A_3 = 0;
        }
    }
    return true;
}

// Executes the command that readCommand read (the opcode is script->currentOpcode, its arguments
// are in arguments). Returns the result of the command handler; commands without one return true.
s8 FieldEventScript::executeNextCommand(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    switch (script->currentOpcode) {
        case 0:
            return commandEnd(script);
        case 1:
            return commandReturn(script);
        case 2:
            return commandCall(script, arguments);
        case 3:
            return commandWaitFrames(script, arguments);
        case 4:
            return sub_80EC970(object, script, arguments, dword_3000FD0->field_548);
        case 5:
            return sub_80F1CF8(script, arguments);
        case 6:
            return sub_80F1C7C(object, script, arguments, dword_3000FD0->field_548,
                               ((FieldManager*)parentProcess)->objectCount);
        case 7:
            return sub_80F1C34(script, arguments);
        case 8:
            return sub_80F1C0C(script, arguments);
        case 9:
            return sub_80ECB20(script, arguments);
        case 10:
            return sub_80ECCB0(script, arguments);
        case 11:
            return sub_80F1BA4(script, arguments);
        case 12:
            return sub_80F1B14(script, arguments, dword_3000FD0->engineRegisters);
        case 13:
            return sub_80F131C(object, script, arguments);
        case 14:
            return sub_80F12C8(object, script, arguments);
        case 15:
            return sub_80F11D0(object, script, arguments);
        case 16:
            return sub_80F18C4(object, script, arguments);
        case 17:
            return sub_80F1858(object, script, arguments);
        case 18:
            return sub_80F1648(script, arguments);
        case 19:
            return sub_80F15DC(script, arguments);
        case 20:
            return sub_80ED750(script, arguments);
        case 21:
            return sub_80EB11C(dword_3000FCC, script, arguments);
        case 23:
            return script_cmd_start_dialogue(script, arguments);
        case 22:
            return sub_80E9D50(dword_3000FCC, script, arguments);
        case 24:
            return commandWaitForUserInput(dword_3000FCC, script, arguments);
        case 25:
            return sub_80EB09C(dword_3000FCC, script, arguments);
        case 26:
            return sub_80EB05C(dword_3000FCC, script, arguments);
        case 31:
            return sub_80EB048(dword_3000FCC, arguments);
        case 27:
            dword_3000FCC->sub_80E71D0(arguments[0], arguments[1], arguments[2], arguments[3]);
            break;
        case 35:
            return sub_80EAFB4(script, arguments);
        case 36:
            return sub_80EAF4C(script, arguments);
        case 37:
            return commandSoundEffect(script, arguments);
        case 38:
            return sub_80EAEE0(script, arguments);
        case 28:
            return sub_80EAEBC(dword_3000FCC, script, arguments);
        case 29:
            return sub_80EAE9C(script, arguments);
        case 30:
            return sub_80EAE70(script, arguments, dword_3000FD0->engineRegisters);
        case 32:
            return sub_80EAE30(dword_3000FC8, script, arguments);
        case 33:
            return script_cmd_show_reaction_bubble(script, arguments);
        case 34:
            return sub_80EADEC(dword_3000FC8, script, arguments);
        case 39:
            return sub_80EADC4(script, arguments);
        case 40:
            return sub_80EAD98(script, arguments);
        case 41:
            return sub_80EAD7C(script, arguments);
        case 42:
            return sub_80E9E10(script, arguments);
        case 43:
            return sub_80EACDC(script, arguments, dword_3000FD0->engineRegisters);
        case 44:
            return sub_80F0A30(script, arguments);
        case 45:
            return sub_80F09E8(script, arguments);
        case 46:
            return sub_80F09A8(script, arguments);
        case 47:
            return sub_80F0984(script);
        case 48:
            return sub_80F095C(script, arguments);
        case 49:
            return sub_80E9EE0(script, arguments);
        case 50:
            return sub_80EA064(script, arguments);
        case 51:
            return sub_80EAC78(script, arguments, dword_3000FD0->engineRegisters);
        case 52:
            return sub_80EA144(script, arguments, dword_3000FD0->engineRegisters);
        case 53:
            return sub_80EA358(script, arguments, dword_3000FD0->engineRegisters);
        case 54:
            return commandCalculate(script, arguments, dword_3000FD0->engineRegisters,
                                    CommonEvent::instance->fieldEngineFlags, NULL);
        case 55:
            return sub_80EAB20(script, arguments);
        case 57:
            return sub_80EAA84(script, arguments, dword_3000FD0->engineRegisters);
        case 58:
            return sub_80EAA5C(script, arguments, dword_3000FD0->engineRegisters);
        case 59:
            return sub_80EAA04(script, arguments);
        case 60:
            return sub_80EA9B8(script, arguments);
        case 56:
            return sub_80EAB00(script, arguments);
        case 61:
            return sub_80EA9A8(script, arguments);
        case 63:
            return commandConditionalJump(script, arguments);
        case 65:
            return sub_80EA968(script, arguments, dword_3000FD0->engineRegisters);
        case 66:
            return sub_80EA940(script, arguments);
        case 67:
            return sub_80EA928(script, arguments);
        case 70:
            return commandSetCompareValue(script, arguments);
        case 68:
            return sub_80EA904(script);
        case 69:
            return sub_80EA478(script, arguments);
        case 71:
            return commandCompareJump(script, arguments);
        case 72:
            return sub_80EA8A4(script, arguments);
        case 73:
            return sub_80EA88C(script, arguments);
        case 74:
            return sub_80EA854(script, arguments, dword_3000FD0->engineRegisters);
        case 75:
            return sub_80F1AEC(script, arguments);
        case 76:
            return sub_80F1AE4(script, arguments);
        case 80:
            return sub_80ECDA4(object, script, arguments);
        case 81:
            return sub_80ED17C(object, script, arguments);
        case 82:
            return sub_80ED304(script, arguments);
        case 83:
            return sub_80ED4EC(script, arguments);
        case 84:
            return sub_80F1AA4(object, script, arguments);
        case 88:
            return sub_80F1A7C(object, script, arguments);
        case 89:
            return sub_80F1A3C(object, script, arguments);
        case 90:
            object->sub_804173C(arguments[0], arguments[1], arguments[3], arguments[2]);
            break;
        case 91:
            return sub_80F1A1C(object, script, arguments);
        case 92:
            ((FieldManager*)parentProcess)
                ->showItemPopOutAbove(((FieldManager*)parentProcess)->objects[arguments[0]],
                                      arguments[1], arguments[2] != 0, arguments[3], false);
            break;
        case 85:
            object->sub_80477A8(arguments[0], arguments[1]);
            break;
        case 86:
            object->sub_8047784();
            break;
        case 87:
            ((FieldManager*)parentProcess)->sub_8028E14(0, arguments[0], arguments[1]);
            break;
        case 109:
            object->sub_80473DC();
            break;
        case 110:
            object->sub_8047364(arguments[0]);
            break;
        case 111:
            return sub_80F17F4(script, arguments);
        case 112:
            return sub_80ED6A8(script, arguments);
        case 105:
            return sub_80F1998(object, script, arguments);
        case 106:
            return sub_80F1934(object, script, arguments);
        case 107:
            return sub_80F1738(script, arguments);
        case 108:
            return sub_80F16C0(script, arguments);
        case 113:
            return sub_80F17DC(script, arguments);
        case 114:
            return script_cmd_80F17C4(script, arguments);
        case 115:
            return sub_80F155C(object, script, arguments);
        case 116:
            return sub_80F14D4(script, arguments);
        case 117:
            return sub_80ED7D4(object, script, arguments);
        case 118:
            return sub_80ED86C(script, arguments);
        case 119:
            return sub_80ED90C(script, arguments);
        case 120:
            return sub_80F14C4(object, script, arguments);
        case 121:
            return sub_80F1490(object, script, arguments);
        case 122:
            return sub_80F1478(script, arguments);
        case 123:
            return sub_80F143C(script, arguments);
        case 124:
            return sub_80ED9A4(object, script, arguments);
        case 125:
            return sub_80EDAB0(script, arguments);
        case 93:
            return sub_80F13A4(object, script, arguments);
        case 94:
            return sub_80EDBC4(object, script, arguments);
        case 95:
            return sub_80EDD48(object, script, arguments);
        case 96:
            return sub_80F1230(object, script, arguments);
        case 97:
            return sub_80F1170(object, script, arguments);
        case 98:
            return sub_80F112C(object, script, arguments);
        case 99:
            return sub_80F110C(object, script, arguments);
        case 100:
            return sub_80F10E0(script, arguments);
        case 101:
            return sub_80EDEB4(object, script, arguments);
        case 102:
            return sub_80F1088(object, script, arguments);
        case 103:
            return sub_80F1054(object, script, arguments);
        case 104:
            return sub_80F0FA0(object, script, arguments);
        case 126:
            return sub_80EDF90(object, script, arguments);
        case 127:
            return sub_80EE028(object, script, arguments);
        case 128:
            return sub_80F0F60(object, script, arguments);
        case 129:
            return sub_80EE140(object, script, arguments);
        case 130:
            return sub_80EE1A4(object, script, arguments);
        case 131:
            return sub_80EE26C(object, script, arguments);
        case 132:
            return sub_80F0EEC(object, script, arguments);
        case 133:
            return sub_80EE440(object, script, arguments);
        case 134:
            return sub_80EE4CC(object, script, arguments);
        case 135:
            return sub_80F0E80(script, arguments);
        case 136:
            return sub_80F0E18(script, arguments);
        case 137:
            return sub_80F0DA0(script, arguments);
        case 138:
            return sub_80EE594(script, arguments);
        case 139:
            return sub_80F0D38(script, arguments);
        case 140:
            return sub_80F0CC4(script, arguments);
        case 141:
            return sub_80EE624(object, script, arguments);
        case 142:
            return sub_80F0C08(object, script);
        case 143:
            return sub_80F0BF0(script, arguments);
        case 144:
            return sub_80F0BD8(script, arguments);
        case 145:
            return sub_80F0BC0(script, arguments);
        case 146:
            return sub_80F0BA4(script, arguments);
        case 147:
            return sub_80EE73C(script, arguments);
        case 148:
            return sub_80F0B80(script, arguments);
        case 149:
            return sub_80F0B4C(script, arguments);
        case 150:
            return sub_80F0B0C(script, arguments);
        case 151:
            return sub_80F0AE0(script, arguments);
        case 152:
            ((FieldManager*)parentProcess)
                ->setBattleParameters(arguments[0],
                                      arguments[1] == 0x3F ? (u8)dword_3000FD0->engineRegisters[31]
                                                           : arguments[1],
                                      0, arguments[2], arguments[3], arguments[4], arguments[5] & 1,
                                      (arguments[5] >> 1) & 1, (arguments[5] >> 2) & 1, arguments[6]);
            return 0;
        case 153:
            ((FieldManager*)parentProcess)->sub_8029024(arguments[0]);
            return 0;
        case 156:
            ((FieldManager*)parentProcess)->requestViewingSign();
            return 0;
        case 154:
            return sub_80F0938(script, arguments);
        case 157:
            return sub_80F0914(script, arguments);
        case 158:
            return sub_80F08C0(script, arguments);
        case 155:
            ((FieldManager*)parentProcess)->sub_8029030(arguments[0], arguments[1]);
            return 0;
        case 159:
            return sub_80F08A0(script, arguments);
        case 160:
            return sub_80EEC18(script, arguments);
        case 161:
            return sub_80F087C(script, arguments);
        case 163:
            return sub_80F0814(script, arguments);
        case 164:
            return sub_80F0794(script, arguments);
        case 165:
            return sub_80F0780(script, arguments);
        case 78:
        case 166:
            return sub_80EECD0(script, arguments);
        case 167:
            return sub_80F0744(script, arguments);
        case 168:
            return sub_80F0724(script);
        case 169:
            return sub_80EEE08(script, arguments);
        case 170:
            ((FieldManager*)parentProcess)->sub_802C428(arguments[0], arguments[1]);
            break;
        case 162:
            ((FieldManager*)parentProcess)->field_20A_7 = arguments[0];
            break;
        case 171:
            ((FieldManager*)parentProcess)->sub_802FAE4(arguments[0], 0);
            break;
        case 172:
            ((FieldManager*)parentProcess)->sub_803C538(arguments[0]);
            break;
        case 173:
            return sub_80F0704(script);
        case 174:
            return sub_80EEECC(script, arguments);
        case 175:
            return sub_80F06EC(script, arguments);
        case 176:
            BUFFER_REG_BLDALPHA = (arguments[1] << 8) | arguments[0];
            // return instead of break: decides which of cases 162 and 176 keeps the shared tail.
            return true;
        case 177: {
            int value = (arguments[1] << 8) | arguments[0];

            if (arguments[1] != 16 && arguments[0] != 16) {
                value |= 0x40;
            }
            BUFFER_REG_BLDCNT = value;
        } break;
        case 178:
            return sub_80EEF54(script, arguments, dword_3000FD0->engineRegisters);
        case 179:
            return sub_80EF0B0(script, arguments, dword_3000FD0->engineRegisters);
        case 180:
            return sub_80F0678(script, arguments, dword_3000FD0->engineRegisters);
        case 181:
            return sub_80F0618(script, arguments, dword_3000FD0->engineRegisters);
        case 182:
            return sub_80F05DC(script, arguments, dword_3000FD0->engineRegisters);
        case 183:
            return sub_80F056C(script, arguments);
        case 184:
            return sub_80EF220(script, arguments);
        case 185:
            return sub_80EF27C(script, arguments);
        case 186:
            return sub_80EF2EC(object, script, arguments);
        case 187:
            return sub_80F0540(object, script, arguments);
        case 188:
            return sub_80F04F8(object, script, arguments);
    }

    return true;
}

// Called by sub_80EC970 before it starts a new script on target: calls a FieldObject method for each
// of flags 2, 0x40 and 0x20 of the target's script.
static inline void sub_80EC970_prepare(FieldObject* target, FieldObjectEvent* targetScript) {
    if (targetScript->flags & 2) {
        target->sub_8046980();
    }
    if (targetScript->flags & 0x40) {
        target->sub_8046A10();
    }
    if (targetScript->flags & 0x20) {
        target->sub_80473DC();
    }
}

// Script command 4: starts the script at arguments[2] on the object arguments[1]. arguments[0] bit 0
// makes this script wait for it (flag 4); modes 2-3 and 6-7 don't pass this script's position, and
// modes 4-7 use replaceNextScript instead if the target's script is already running. Returns false
// while waiting.
s8 FieldEventScript::sub_80EC970(FieldObject* object, FieldObjectEvent* script, s32* arguments,
                                 u8 index) {
    FieldObject* target = *(((FieldManager*)parentProcess)->objects + arguments[1]);
    FieldObjectEvent* targetScript = &target->script;
    int flags = 1;

    if (object != NULL) {
        index = object->objectIndex + 4;
    }
    if (arguments[0] & flags) {
        script->flags |= 4;
        flags = 9;
    }

    switch (arguments[0]) {
        case 0:
        case 1:
            sub_80EC970_prepare(target, targetScript);
            startScript(targetScript, script->position, (u8*)arguments[2], flags, index);
            script->position = (u8*)arguments[2];
            break;
        case 2:
        case 3:
            sub_80EC970_prepare(target, targetScript);
            startScript(targetScript, (u8*)arguments[2], NULL, flags, index);
            break;
        case 4:
        case 5:
            if (!(targetScript->flags & 1)) {
                sub_80EC970_prepare(target, targetScript);
                startScript(targetScript, script->position, (u8*)arguments[2], flags, index);
            } else {
                replaceNextScript(targetScript, script->position, (u8*)arguments[2], flags, index);
            }
            script->position = (u8*)arguments[2];
            break;
        case 6:
        case 7:
            if (!(targetScript->flags & 1)) {
                sub_80EC970_prepare(target, targetScript);
                startScript(targetScript, (u8*)arguments[2], NULL, flags, index);
            } else {
                replaceNextScript(targetScript, (u8*)arguments[2], NULL, flags, index);
            }
            break;
    }
    return !(script->flags & 4);
}

// Script command 9: starts the script at arguments[1] in slot arguments[0] of MapEventInfo (0 = slot
// 0, 1 = slot 3, 2 = slot 1, 3 = slot 2). Slots 0 and 3 are restarted unconditionally; slots 1 and 2
// only if they aren't running, like FieldEventScript::sub_80EB524 types 2 and 3.
s8 FieldEventScript::sub_80ECB20(FieldObjectEvent* script, s32* arguments) {
    EventThread* slot;
    int type = *arguments++;

    switch (type) {
        case 0:
            slot = &dword_3000FD0->scripts[0];
            startScript(slot, (u8*)*arguments, NULL, 1, 0xFF);
            break;
        case 1:
            slot = &dword_3000FD0->scripts[3];
            startScript(slot, (u8*)*arguments, NULL, 1, 0xFF);
            break;
        case 2:
            slot = &dword_3000FD0->scripts[1];
            if (!(slot->flags & 1)) {
                startScript(slot, (u8*)*arguments, NULL, 1, 0xFF);
                FieldManager* fieldManager = (FieldManager*)parentProcess;
                if (fieldManager->objects[0]->collidesWithObjects) {
                    dword_3000FD0->field_55A_6 &= ~1;
                    fieldManager->objects[0]->collidesWithObjects = 0;
                }
                if (fieldManager->objects[1]->collidesWithObjects) {
                    dword_3000FD0->field_55A_6 &= ~2;
                    fieldManager->objects[1]->collidesWithObjects = 0;
                }
                if (!dword_3000FD0->field_55A_1) {
                    ((FieldManager*)parentProcess)->sub_8028D6C(0x3FF);
                }
                break;
            }
            // fallthrough
        case 3: {
            // Its own variable (not the shared slot): the original keeps it in another register.
            EventThread* slot = &dword_3000FD0->scripts[2];
            if (!(slot->flags & 1) && dword_3000FD0->field_55A_0) {
                startScript(slot, (u8*)*arguments, NULL, 1, 0xFF);
            }
            break;
        }
    }
    return true;
}

// Script command 10: ends the script in slot arguments[0] of MapEventInfo (0 = slot 0, 1 = slot 3,
// 2 = slot 1, 3 = slot 2; any other value ends this script), and the scripts of the slots and objects
// that are attached to that slot (parentIndex).
s8 FieldEventScript::sub_80ECCB0(FieldObjectEvent* script, s32* arguments) {
    EventThread* slot = script;
    //! \bug Only set for arguments[0] 0-3: when this script is ended, the loops below compare the
    //! uninitialized index.
    u8 index;

    switch (arguments[0]) {
        case 0:
            index = 0;
            slot = &dword_3000FD0->scripts[0];
            break;
        case 1:
            index = 3;
            slot = &dword_3000FD0->scripts[3];
            break;
        case 2:
            index = 1;
            slot = &dword_3000FD0->scripts[1];
            break;
        case 3:
            index = 2;
            slot = &dword_3000FD0->scripts[2];
            break;
    }
    slot->endPosition = slot->position;
    slot->flags = 1;

    s16 count;
    EventThread* other = dword_3000FD0->scripts;
    for (count = 4; count > 0; other++, count--) {
        if (other->parentIndex == index && other->endPosition != 0) {
            other->endPosition = other->position;
        }
    }

    FieldManager* fieldManager = (FieldManager*)parentProcess;
    count = fieldManager->objectCount;
    FieldObject** objects = fieldManager->objects;
    for (; count > 0; count--, objects++) {
        other = &(*objects)->script;

        if (other->parentIndex == index) {
            other->parentIndex = 0xFF;
            other->flags &= ~8;
        }
    }
    return true;
}

// Script command 80: sets a property of the object to arguments[1], chosen by arguments[0]. Type 4
// turns the collision flags off, or back to the values in the object's record; types 4 and 5 also mark
// a brother in field_55A_6 (sub_80EB838 turns collidesWithObjects back on for unmarked brothers).
s8 FieldEventScript::sub_80ECDA4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    switch (*arguments++) {
        case 1:
            object->sub_804776C(*arguments);
            // fallthrough
        case 0:
            object->setSpriteActive(*arguments);
            break;
        case 2:
            object->field_20C_11 = *arguments;
            break;
        case 3:
            switch (*arguments) {
                case 0:
                    object->field_214_13 = 14;
                    break;
                case 1:
                    object->sub_80472D0(NULL, false);
                    break;
                case 2:
                    object->sub_80472D0(NULL, true);
                    break;
            }
            break;
        case 4: {
            // Pointer arithmetic, not dword_83D6C58[...]: the array form loads the table address
            // earlier.
            u8* header = *(dword_83D6C58 + ((FieldManager*)parentProcess)->field_126);
            u8* record = header - ((header[7] << 8) | header[6]) + object->objectIndex * 0x14;

            if (object->objectIndex <= 1) {
                dword_3000FD0->field_55A_6 |= 1 << object->objectIndex;
                object->blocksBrothers = 0;
                object->collidesWithBrothers = 0;
                object->field_20C_7 = 0;
            } else {
                object->blocksBrothers = *arguments ? (record[0x10] >> 5) & 1 : 0;
                object->collidesWithBrothers = *arguments ? (record[0x10] >> 6) & 1 : 0;
                object->field_20C_7 = *arguments ? (record[0x10] >> 7) & 1 : 0;
            }
            object->collidesWithObjects = *arguments ? record[0x11] & 1 : 0;
            object->blocksObjects = *arguments ? (record[0x11] >> 1) & 1 : 0;
            break;
        }
        case 5:
            if (object->objectIndex <= 1) {
                dword_3000FD0->field_55A_6 |= 1 << object->objectIndex;
            }
            object->collidesWithBrothers = *arguments;
            object->field_20C_7 = *arguments;
            object->collidesWithObjects = *arguments;
            object->blocksObjects = *arguments;
            break;
        case 6:
            object->field_20C_24 = *arguments;
            break;
        case 7:
            object->field_20C_14 = *arguments;
            break;
        case 8:
            object->field_20C_13 = *arguments;
            break;
        case 9:
            object->field_20C_26 = *arguments;
            break;
        case 10:
            object->field_20C_18 = *arguments;
            break;
        case 11:
            object->sub_804776C(*arguments);
            break;
        case 12:
            object->sprite->field_11_2 = *arguments;
            break;
        case 13:
            object->field_210_0 = *arguments;
            break;
        case 14:
            object->field_210_4 = *arguments;
            break;
        case 15:
            object->field_20C_4 = *arguments;
            break;
        case 16:
            object->field_210_3 = *arguments;
            break;
        case 17:
            object->field_211_0 = *arguments;
            break;
        case 18:
            if (*arguments) {
                ((FieldMonster*)object)->field_33D_4 |= 1;
            } else {
                ((FieldMonster*)object)->field_33D_4 &= ~1;
            }
            break;
    }
    return true;
}

// Script command 81, chosen by arguments[0]: 0 calls sub_80472D0 with the field object arguments[2];
// 1 calls sub_804790C or sub_804794C with a value decoded from arguments[2]; 2 sets the collision
// flags selected by the mask arguments[2] to arguments[1] (like sub_80ECDA4 type 5, marking a brother);
// 3 sets field_20C_1 and 4 sets field_270 to arguments[1].
s8 FieldEventScript::sub_80ED17C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    s32 value = arguments[2];

    switch (*arguments++) {
        case 0:
            object->sub_80472D0(*(((FieldManager*)parentProcess)->objects + value), *arguments);
            break;
        case 1:
            if (*arguments++) {
                if (arguments[0] & 0x40) {
                    object->sub_804790C(arguments[0] & 0xF);
                } else {
                    object->sub_804790C(arguments[0] << 4);
                }
            } else {
                if (arguments[0] & 0x40) {
                    object->sub_804794C((arguments[0] & 0xF) << 4);
                } else {
                    object->sub_804794C(arguments[0] << 8);
                }
            }
            break;
        case 2:
            if (object->objectIndex <= 1) {
                dword_3000FD0->field_55A_6 |= 1 << object->objectIndex;
            }

            if ((value >> 4) & 1) {
                object->blocksBrothers = *arguments;
            }

            if ((value >> 3) & 1) {
                object->collidesWithBrothers = *arguments;
            }

            if ((value >> 2) & 1) {
                object->field_20C_7 = *arguments;
            }

            if ((value >> 1) & 1) {
                object->collidesWithObjects = *arguments;
            }

            if (value & 1) {
                object->blocksObjects = *arguments;
            }
            break;
        case 3:
            object->field_20C_1 = value;
            break;
        case 4:
            object->field_270 = value;
            break;
    }

    return true;
}

// Script command 82: sets a property of the object arguments[0] to arguments[2], chosen by arguments[1]
// (like sub_80ECDA4).
s8 FieldEventScript::sub_80ED304(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + *arguments++);

    switch (*arguments++) {
        case 0:
            object->setSpriteActive(*arguments);
            break;
        case 1:
            object->field_20C_18 = *arguments;
            break;
        case 2:
            object->field_20C_4 = *arguments;
            break;
        case 3: {
            // Pointer arithmetic, not dword_83D6C58[...]: the array form loads the table address
            // earlier.
            u8* header = *(dword_83D6C58 + ((FieldManager*)parentProcess)->field_126);
            u8* record = header - ((header[7] << 8) | header[6]) + object->objectIndex * 0x14;

            if (object->objectIndex <= 1) {
                dword_3000FD0->field_55A_6 |= 1 << object->objectIndex;
                object->blocksBrothers = 0;
                object->collidesWithBrothers = 0;
                object->field_20C_7 = 0;
            } else {
                object->blocksBrothers = *arguments ? (record[0x10] >> 5) & 1 : 0;
                object->collidesWithBrothers = *arguments ? (record[0x10] >> 6) & 1 : 0;
                object->field_20C_7 = *arguments ? (record[0x10] >> 7) & 1 : 0;
            }
            object->collidesWithObjects = *arguments ? record[0x11] & 1 : 0;
            object->blocksObjects = *arguments ? (record[0x11] >> 1) & 1 : 0;
            break;
        }
        case 4:
            if (*arguments) {
                ((FieldMonster*)object)->field_33D_4 |= 1;
            } else {
                ((FieldMonster*)object)->field_33D_4 &= ~1;
            }
            break;
    }
    return true;
}

// Script command 83: like sub_80ED304, for other properties. Type 4 sets the collision flags selected
// by the low bits of arguments[2] to its bit 15.
s8 FieldEventScript::sub_80ED4EC(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object;

    switch (*arguments++) {
        case 0:
            if (*arguments & 0x40) {
                object = *(((FieldManager*)parentProcess)->objects
                           + ((FieldManager*)parentProcess)->leadingBrother);
            } else {
                object = *(((FieldManager*)parentProcess)->objects + *arguments);
            }
            if (arguments[1] & 0x40) {
                object->sub_804794C((arguments[1] & 0xF) << 4);
            } else {
                object->sub_804794C((s8)arguments[1] << 8);
            }
            break;
        case 1:
            object = *(((FieldManager*)parentProcess)->objects + *arguments++);
            object->sprite->field_11_2 = *arguments;
            break;
        case 2:
            object = *(((FieldManager*)parentProcess)->objects + *arguments++);
            object->field_20C_1 = *arguments;
            break;
        case 3:
            object = *(((FieldManager*)parentProcess)->objects + *arguments++);
            object->field_270 = *arguments;
            break;
        case 4: {
            int value;

            object = *(((FieldManager*)parentProcess)->objects + *arguments++);
            value = (*arguments >> 15) & 1;
            if (object->objectIndex <= 1) {
                dword_3000FD0->field_55A_6 |= 1 << object->objectIndex;
            }
            if ((*arguments >> 4) & 1) {
                object->blocksBrothers = value;
            }
            if ((*arguments >> 3) & 1) {
                object->collidesWithBrothers = value;
            }
            if ((*arguments >> 2) & 1) {
                object->field_20C_7 = value;
            }
            if ((*arguments >> 1) & 1) {
                object->collidesWithObjects = value;
            }
            if (*arguments & 1) {
                object->blocksObjects = value;
            }
            break;
        }
    }
    return true;
}

s8 FieldEventScript::sub_80ED6A8(FieldObjectEvent* script, s32* arguments) {
    if (arguments[0] != 0xFF) {
        ((FieldManager*)parentProcess)->field_FA_5 = arguments[0];
        ((FieldManager*)parentProcess)->sub_8028EE8();
    } else {
        ((FieldManager*)parentProcess)->field_FA_5 = ((FieldManager*)parentProcess)->leadingBrother;
        ((FieldManager*)parentProcess)->field_F8_6 = arguments[1];
    }
    if (((FieldManager*)parentProcess)->field_F8_6) {
        ((FieldManager*)parentProcess)->sub_80284B0(((FieldManager*)parentProcess)->field_FA_5, 0);
    }
    dword_3000FD0->engineRegisters[32] = ((FieldManager*)parentProcess)->field_FA_5;
    return true;
}

s8 FieldEventScript::sub_80ED750(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_8047364(0);
    sprite_set_animation(object->sprite, object->sprite->animation, arguments[1]);
    object->field_214_7 = 0;
    object->field_214_9 = 0;
    object->sprite->animationEndAction = ANIMATION_END_LOOP;
    object->sprite->hFlip ^= arguments[2];
    return true;
}

u8 FieldEventScript::sub_80ED7D4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    object->sub_8047364(1);
    object->sub_8047258(arguments[3]);
    if (arguments[3]) {
        object->field_21C = object->field_218;
        object->field_214_8 = 1;
    }
    object->method18(arguments[0]);
    object->sub_8047154(arguments[1], 0);
    script->flags |= 0x200;
    return sub_80EA60C(script, object->sprite, arguments[3], arguments[2]);
}

u8 FieldEventScript::sub_80ED86C(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_8047364(1);
    object->sub_8047258(0);
    if (arguments[4]) {
        object->field_21C = object->field_218;
        object->field_214_8 = 1;
    }
    object->method18(arguments[1]);
    object->sub_8047154(arguments[2], 0);
    object->script.flags |= 0x200;
    return sub_80EA60C(&object->script, object->sprite, arguments[4], arguments[3]);
}

s8 FieldEventScript::sub_80ED90C(FieldObjectEvent* script, s32* arguments) {
    LoadMenuItem* item = dword_3000FF8 + *arguments++;
    u8* header = *(dword_83D6C58 + ((FieldManager*)parentProcess)->field_126);
    u8 animation;
    u8 flip;

    header -= (header[3] << 8) | header[2];
    item->id = *((u16*)header + *arguments++);
    animation = *arguments++;
    sub_803FDBC((item->id >> 12) - 1, item->id & 0xFFF, animation, &animation, &flip);
    item->field_2 = animation;
    item->field_3 = *arguments++;
    item->field_4 = *arguments++;
    item->field_5_0 = *arguments ^ flip;
    item->field_5_1 = 0;
    return true;
}

s8 FieldEventScript::sub_80ED9A4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    s32 index = arguments[1];

    dword_3000FD0->field_554[index] = arguments[0];
    if (arguments[0]) {
        ((FieldManager*)parentProcess)->sub_8028D6C(arguments[0]);
        if (index == 1) {
            if (object) {
                dword_3000FD0->field_55A_3 = object->objectIndex + 4;
            } else {
                dword_3000FD0->field_55A_3 = dword_3000FD0->field_548;
            }
        }
        dword_3000FD0->field_55A_2 = index == 0;
        dword_3000FD0->field_55A_1 = 1;
    } else {
        ((FieldManager*)parentProcess)->sub_8028D6C(dword_3000FD0->field_554[0]);
        dword_3000FD0->field_55A_1 = dword_3000FD0->field_554[0] != 0;
        dword_3000FD0->field_55A_3 = dword_3000FD0->field_554[0] != 0;
    }
    return true;
}

// Script command: jumps to arguments[2] if a property of the object arguments[0] equals bit 0 of
// arguments[1]; the property is chosen by arguments[1] >> 1: 0 spriteActive, 1 the object's script
// running (flags bit 0), 2 field_24_3 or field_24_7, 3 field_24_11, 4 the object is the leader's or
// follower's field_33C_0, 5 field_20C_0.
s8 FieldEventScript::sub_80EDAB0(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + *arguments++);
    FieldObjectEvent* objectScript = &object->script;
    u8 result;

    switch (arguments[0] >> 1) {
        case 0:
            result = (arguments[0] & 1) == object->spriteActive;
            break;
        case 1:
            result = (objectScript->flags & 1) ? arguments[0] & 1 : !(arguments[0] & 1);
            break;
        case 2:
            result = (object->field_24_3 | object->field_24_7) ? arguments[0] & 1 : !(arguments[0] & 1);
            break;
        case 3:
            result = object->field_24_11 ? arguments[0] & 1 : !(arguments[0] & 1);
            break;
        case 4:
            result = (((FieldManager*)parentProcess)->leader->field_33C_0 == object->objectIndex
                      || ((FieldManager*)parentProcess)->follower->field_33C_0 == object->objectIndex)
                         ? arguments[0] & 1
                         : !(arguments[0] & 1);
            break;
        case 5:
            result = (arguments[0] & 1) == object->field_20C_0;
            break;
    }

    if (result) {
        script->position = (u8*)arguments[1];
    }

    return true;
}

s8 FieldEventScript::sub_80EDBC4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    int centerX;
    int centerY;
    int centerZ;
    int moveX;
    int moveY;
    int moveZ;

    if ((arguments[0] >> 4) & 1) {
        arguments[2] <<= 4;
        arguments[3] <<= 4;
    }
    switch (arguments[1]) {
        case 0:
            if (!((arguments[0] >> 1) & 1)) {
                centerX = object->x / 256;
            } else {
                centerX = 0;
            }
            centerY = arguments[2];
            centerZ = arguments[3];
            moveX = 1;
            moveY = 0;
            moveZ = 0;
            break;
        case 1:
            centerX = arguments[2];
            if (!((arguments[0] >> 1) & 1)) {
                centerY = object->y / 256;
            } else {
                centerY = 0;
            }
            centerZ = arguments[3];
            moveX = 0;
            moveY = 1;
            moveZ = 0;
            break;
        case 2:
            centerX = arguments[2];
            centerY = arguments[3];
            if (!((arguments[0] >> 1) & 1)) {
                centerZ = (object->z + object->height) / 256;
            } else {
                centerZ = 0;
            }
            moveX = 0;
            moveY = 0;
            moveZ = 1;
            break;
    }
    if (((arguments[0] >> 2) & 3) == 0) {
        if (arguments[5] & 0x40) {
            arguments[5] = (arguments[5] & 0xF) << 4;
        } else {
            arguments[5] <<= 8;
        }
        if (arguments[5]) {
            object->sub_804794C(arguments[5]);
        }
    }
    if (object->sub_8045F04(((arguments[0] >> 2) & 3) + 3, (arguments[0] >> 1) & 1, centerX, centerY,
                            centerZ, moveX << 8, moveY << 8, moveZ << 8, 0x100, 0x100, 0x100,
                            arguments[4], arguments[5], arguments[0] & 1 ? 1 : -1, -1)) {
        script_enable_flag_2(object, script, NULL);
        return false;
    }
    return true;
}

// Like sub_80EDBC4, around the object arguments[2]: the axis chosen by arguments[1] takes the center
// from this object, the other two from arguments[2].
s8 FieldEventScript::sub_80EDD48(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObject* other = *(((FieldManager*)parentProcess)->objects + arguments[2]);
    int centerX;
    int centerY;
    int centerZ;
    int moveX;
    int moveY;
    int moveZ;

    switch (arguments[1]) {
        case 0:
            centerX = object->x / 256;
            centerY = other->y / 256;
            centerZ = (other->z + other->height) / 256;
            moveX = 1;
            moveY = 0;
            moveZ = 0;
            break;
        case 1:
            centerX = other->x / 256;
            centerY = object->y / 256;
            centerZ = (other->z + other->height) / 256;
            moveX = 0;
            moveY = 1;
            moveZ = 0;
            break;
        case 2:
            centerX = other->x / 256;
            centerY = other->y / 256;
            centerZ = (object->z + object->height) / 256;
            moveX = 0;
            moveY = 0;
            moveZ = 1;
            break;
    }
    if (((arguments[0] >> 1) & 3) == 0) {
        if (arguments[4] & 0x40) {
            arguments[4] = (arguments[4] & 0xF) << 4;
        } else {
            arguments[4] <<= 8;
        }
        if (arguments[4]) {
            //! \bug Passes the object index arguments[2] instead of the speed arguments[4].
            object->sub_804794C(arguments[2]);
        }
    }
    if (object->sub_8045F04(((arguments[0] >> 1) & 3) + 3, 0, centerX, centerY, centerZ, moveX << 8,
                            moveY << 8, moveZ << 8, 0x100, 0x100, 0x100, arguments[3], arguments[4],
                            arguments[0] & 1 ? 1 : -1, arguments[2])) {
        script_enable_flag_2(object, script, NULL);
        return false;
    }
    return true;
}

// Turns the object to a direction chosen by arguments[0]: 0 the direction arguments[1], 1 its direction
// plus arguments[1], 2 towards the object arguments[1] (-1: the leader), 3 a random direction.
s8 FieldEventScript::sub_80EDEB4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    u8 direction;

    if (script->flags & 2) {
        object->sub_8046980();
        script->flags &= ~2;
    }
    if (script->flags & 0x40) {
        object->sub_8046A10();
        script->flags &= ~0x40;
    }
    switch (*arguments++) {
        case 0:
            direction = *arguments;
            break;
        case 1:
            direction = (object->direction + *arguments) & 7;
            break;
        case 2: {
            FieldObject* other;

            if (*arguments == -1) {
                *arguments = ((FieldManager*)parentProcess)->leadingBrother;
            }
            other = *(((FieldManager*)parentProcess)->objects + *arguments);
            direction = sub_80EA670(object->x, object->y, other->x, other->y);
            break;
        }
        case 3:
            direction = sub_81DD77C(8, genrand_int32());
            break;
    }
    object->sub_80478AC(direction);
    return true;
}

//! Possible fake match (permuter): identity helper. Passing x through an inline function keeps it out
//! of a promoted local, so it's sign-extended at its uses instead of zero-extended where it's set.
static inline s16 sub_80EDFDC(s32 value) {
    return value;
}

// Sets two x and two y coordinates of the object's script (field_A8.work[28-31]) to
// arguments[1] and arguments[3] (x) and arguments[2] and arguments[4] (y). arguments[0] bit 0: the
// arguments are in 16-pixel tiles (pointing at the tile centers), bit 1: they are relative to the
// object.
s8 FieldEventScript::sub_80EDF90(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    s16* work = object->script.field_A8.work;
    s16 scale = arguments[0] & 1 ? 16 : 1;
    s16 offset = arguments[0] & 1 ? 8 : 0;
    s16 y = (arguments[0] & 2 ? object->y / 256 : 0) + offset;
    s16 x = sub_80EDFDC(offset + (*arguments++ & 2 ? object->x / 256 : 0));

    work[30] = x + *arguments++ * scale;
    work[28] = y + *arguments++ * scale;
    work[31] = x + *arguments++ * scale;
    work[29] = y + *arguments * scale;
    return TRUE;
}

static inline void sub_80EE07C(FieldObjectEventA8::Points* points, s16 index, s32* arguments) {
    arguments[2] += points->x[index];
    arguments[3] += points->y[index];
    arguments[4] = arguments[4] != 0x8000 ? arguments[4] + points->z[index] : arguments[4];
}

static inline void sub_80EE0FE(FieldObject* object, FieldObjectEventA8::Points* points, s16 index,
                               s32* arguments) {
    points->x[index] = arguments[2];
    points->y[index] = arguments[3];
    points->z[index] = arguments[4] != 0x8000 ? arguments[4] : (object->z + object->height) / 256;
}

// Sets point arguments[1] of the object's script (field_A8.points) to x arguments[2], y arguments[3]
// and z arguments[4] (0x8000: the object's height, z + height). arguments[0] bit 0: the coordinates are
// in 16-pixel tiles; arguments[0] >> 1 == 1: they are relative to the previous point (to the object for
// point 0).
s8 FieldEventScript::sub_80EE028(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObjectEventA8::Points* points = &object->script.field_A8.points;
    s32 mode;

    if (arguments[0] & 1) {
        arguments[2] <<= 4;
        arguments[3] <<= 4;
        arguments[4] = arguments[4] != 0x8000 ? arguments[4] << 4 : arguments[4];
    }
    mode = arguments[0] >> 1;
    if (mode == 1) {
        if (arguments[1]) {
            sub_80EE07C(points, arguments[1] - 1, arguments);
        } else {
            arguments[2] += object->x / 256;
            arguments[3] += object->y / 256;
            arguments[4] = arguments[4] != 0x8000 ? arguments[4] + (object->z + object->height) / 256
                                                  : arguments[4];
        }
    }
    sub_80EE0FE(object, points, arguments[1], arguments);
    return TRUE;
}

// Sets 8 values of the object's script (field_A8.work[35-42]) to arguments[1-8].
// arguments[0] bit 1: sets them on the object's FMCH (FieldMonster::field_344) instead.
s8 FieldEventScript::sub_80EE140(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (*arguments++ & 2) {
        object = ((FieldMonster*)object)->field_344;
    }
    object->script.field_A8.work[35] = *arguments++;
    object->script.field_A8.work[36] = *arguments++;
    object->script.field_A8.work[37] = *arguments++;
    object->script.field_A8.work[38] = *arguments++;
    object->script.field_A8.work[39] = *arguments++;
    object->script.field_A8.work[40] = *arguments++;
    object->script.field_A8.work[41] = *arguments++;
    object->script.field_A8.work[42] = *arguments;
    return TRUE;
}

// Sets a field of the object chosen by arguments[1] (0-7) to arguments[2]. arguments[0] != 0: sets it
// on the object's FMCH (FieldMonster::field_344) instead.
s8 FieldEventScript::sub_80EE1A4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (*arguments++) {
        object = ((FieldMonster*)object)->field_344;
    }
    switch (*arguments++) {
        case 0:
            object->script.field_A8.values_80EE1A4.field_31 = *arguments;
            break;
        case 1:
            object->field_2F4 = *arguments;
            break;
        case 2:
            object->field_2F8 = *arguments;
            break;
        case 3:
            object->script.field_A8.values_80EE1A4.field_36 = *arguments;
            break;
        case 4:
            object->script.field_A8.values_80EE1A4.field_37_0 = *arguments;
            break;
        case 5:
            object->script.field_A8.values_80EE1A4.field_30_0 = *arguments;
            break;
        case 6:
            object->script.field_A8.values_80EE1A4.field_30_2 = *arguments;
            break;
        case 7:
            object->script.field_A8.values_80EE1A4.field_34 = *arguments;
            break;
    }
    return TRUE;
}

// Sets 4 values of the object's script (field_A8.parameters or field_A8.values_80EE26C) chosen by
// arguments[1] to arguments[2-5]. Cases 0 and 1 convert each value (bit 0x40 set: the low 4 bits
// scaled by 1 or 16, else scaled by 16 or 256), case 3 multiplies them by 16. arguments[0] != 0: sets
// them on the object's FMCH (FieldMonster::field_344) instead.
s8 FieldEventScript::sub_80EE26C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObjectEventA8::Parameters* parameters;
    FieldObjectEventA8::Values80EE26C* values;

    if (*arguments++) {
        object = ((FieldMonster*)object)->field_344;
    }
    parameters = &object->script.field_A8.parameters;
    values = &object->script.field_A8.values_80EE26C;
    switch (*arguments++) {
        case 0:
            if (*arguments & 0x40) {
                parameters->field_8[0] = *arguments & 0xF;
            } else {
                parameters->field_8[0] = *arguments << 4;
            }
            arguments++;
            if (*arguments & 0x40) {
                parameters->field_8[1] = *arguments & 0xF;
            } else {
                parameters->field_8[1] = *arguments << 4;
            }
            arguments++;
            if (*arguments & 0x40) {
                parameters->field_8[2] = *arguments & 0xF;
            } else {
                parameters->field_8[2] = *arguments << 4;
            }
            arguments++;
            if (*arguments & 0x40) {
                parameters->field_8[3] = *arguments & 0xF;
            } else {
                parameters->field_8[3] = *arguments << 4;
            }
            break;
        case 1:
            if (*arguments & 0x40) {
                parameters->field_0[0] = (*arguments & 0xF) << 4;
            } else {
                parameters->field_0[0] = *arguments << 8;
            }
            arguments++;
            if (*arguments & 0x40) {
                parameters->field_0[1] = (*arguments & 0xF) << 4;
            } else {
                parameters->field_0[1] = *arguments << 8;
            }
            arguments++;
            if (*arguments & 0x40) {
                parameters->field_0[2] = (*arguments & 0xF) << 4;
            } else {
                parameters->field_0[2] = *arguments << 8;
            }
            arguments++;
            if (*arguments & 0x40) {
                parameters->field_0[3] = (*arguments & 0xF) << 4;
            } else {
                parameters->field_0[3] = *arguments << 8;
            }
            break;
        case 2:
            parameters->field_28[0] = *arguments++;
            parameters->field_28[1] = *arguments++;
            parameters->field_28[2] = *arguments++;
            parameters->field_28[3] = *arguments;
            break;
        case 3:
            arguments[0] <<= 4;
            arguments[1] <<= 4;
            arguments[2] <<= 4;
            arguments[3] <<= 4;
        case 4:
            parameters->field_20[0] = *arguments++;
            parameters->field_20[1] = *arguments++;
            parameters->field_20[2] = *arguments++;
            parameters->field_20[3] = *arguments;
            break;
        case 5:
            parameters->field_10[0] = *arguments++;
            parameters->field_10[1] = *arguments++;
            parameters->field_10[2] = *arguments++;
            parameters->field_10[3] = *arguments;
            break;
        case 6:
            parameters->field_18[0] = *arguments++;
            parameters->field_18[1] = *arguments++;
            parameters->field_18[2] = *arguments++;
            parameters->field_18[3] = *arguments;
            break;
        case 7:
            values->field_3E[0] = *arguments++;
            values->field_3E[1] = *arguments++;
            values->field_3E[2] = *arguments++;
            values->field_3E[3] = *arguments;
            break;
        case 8:
            values->field_36[0] = *arguments++;
            values->field_36[1] = *arguments++;
            values->field_36[2] = *arguments++;
            values->field_36[3] = *arguments;
            break;
        case 9:
            parameters->field_8[0] = *arguments++;
            parameters->field_8[1] = *arguments++;
            parameters->field_8[2] = *arguments++;
            parameters->field_8[3] = *arguments;
            break;
        case 10:
            parameters->field_0[0] = *arguments++;
            parameters->field_0[1] = *arguments++;
            parameters->field_0[2] = *arguments++;
            parameters->field_0[3] = *arguments;
            break;
    }
    return TRUE;
}

// Installs callback arguments[0] (< 0x34) of off_83C9FC0 as the object's behavior (script.behavior,
// enabled by flag 0x400); a larger value disables it. Also sets field_2B6_7, and field_2B6_6 to 1 for
// callback 0 and to 0 for callback 1.
s8 FieldEventScript::sub_80EE440(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObjectEvent* objectScript = &object->script;

    object->field_2B6_7 = 1;
    switch (arguments[0]) {
        case 0:
            object->field_2B6_6 = 1;
            break;
        case 1:
            object->field_2B6_6 = 0;
            break;
    }
    if (arguments[0] < 0x34) {
        objectScript->behavior = off_83C9FC0[arguments[0]];
        objectScript->flags |= 0x400;
        objectScript->field_17E_1 = 0;
        objectScript->field_17E_0 = 0;
    } else {
        objectScript->flags &= ~0x400;
    }
    return TRUE;
}

// Same as sub_80EE440, then sets the script's field_158[0] and field_158[1] to arguments[1] and
// arguments[2] (copied to the object's FMCH, FieldMonster::field_344, if it has one).
s8 FieldEventScript::sub_80EE4CC(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObjectEvent* objectScript = &object->script;
    FieldObject* monster;

    object->field_2B6_7 = 1;
    switch (arguments[0]) {
        case 0:
            object->field_2B6_6 = 1;
            break;
        case 1:
            object->field_2B6_6 = 0;
            break;
    }
    if (arguments[0] < 0x34) {
        objectScript->behavior = off_83C9FC0[arguments[0]];
        objectScript->flags |= 0x400;
        objectScript->field_17E_1 = 0;
        objectScript->field_17E_0 = 0;
    } else {
        objectScript->flags &= ~0x400;
    }
    arguments++;
    objectScript->field_158[0] = *arguments++;
    objectScript->field_158[1] = *arguments;
    monster = ((FieldMonster*)object)->field_344;
    if (monster) {
        monster->script.field_158[0] = objectScript->field_158[0];
        monster->script.field_158[1] = objectScript->field_158[1];
    }
    return TRUE;
}

// Moves the camera (FieldManager::sub_8028AFC, mode (arguments[0] >> 1) & 3) to the screen position of
// object arguments[1] offset by arguments[2] (x) and arguments[3] (y), so that the point ends up at the
// screen center. arguments[0] bit 0: the offsets are in 16-pixel tiles. arguments[4]: speed (mode 1;
// bit 0x40 set: the low 4 bits times 16, else times 256). Sets script flag 0x100 and stops the script
// for this frame.
s8 FieldEventScript::sub_80EE594(FieldObjectEvent* script, s32* arguments) {
    int x;
    int y;

    if (arguments[0] & 1) {
        arguments[2] <<= 4;
        arguments[3] <<= 4;
    }
    if (((arguments[0] >> 1) & 3) == 1) {
        if (arguments[4] & 0x40) {
            arguments[4] = (arguments[4] & 0xF) << 4;
        } else {
            arguments[4] <<= 8;
        }
    }
    ((FieldManager*)parentProcess)->get_fobj_screen_pos(arguments[1], &x, &y);
    ((FieldManager*)parentProcess)
        ->sub_8028AFC((arguments[0] >> 1) & 3, 1, x + arguments[2] - 120, y + arguments[3] - 112,
                      arguments[4]);
    script->flags |= 0x100;
    return FALSE;
}

// Sets up MapEventInfo::field_2A0[arguments[0]] (and marks it in field_55A_9) to move by the negated
// offsets arguments[2] (x) and arguments[3] (y). arguments[1] bit 0: the offsets are in 16-pixel tiles;
// (arguments[1] >> 1) & 3 == 1: arguments[4] is a speed (bit 0x40 set: the low 4 bits times 4, else
// times 64) and the velocity points along the offsets, else arguments[4] is a frame count.
s8 FieldEventScript::sub_80EE624(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    MapEventInfoEntry* entry = &dword_3000FD0->field_2A0[*arguments];
    int length;

    dword_3000FD0->field_55A_9 |= 1 << *arguments++;
    arguments[1] = -arguments[1];
    arguments[2] = -arguments[2];
    if (arguments[0] & 1) {
        arguments[1] <<= 4;
        arguments[2] <<= 4;
    }
    if (((arguments[0] >> 1) & 3) == 1) {
        length = ((int (*)(int))dword_3001038)(
            (arguments[1] * arguments[1] + arguments[2] * arguments[2]) << 4);
        if (arguments[3] & 0x40) {
            arguments[3] = (arguments[3] & 0xF) << 2;
        } else {
            arguments[3] <<= 6;
        }
        entry->field_14 = (arguments[3] * arguments[1] << 4) / length;
        entry->field_18 = (arguments[3] * arguments[2] << 4) / length;
    } else {
        entry->field_14 = (arguments[1] << 8) / arguments[3];
        entry->field_18 = (arguments[2] << 8) / arguments[3];
    }
    entry->field_0 = entry->field_4 = entry->field_8 = entry->field_C = 0;
    entry->field_1C = object ? object->objectIndex + 4 : dword_3000FD0->field_548;
    entry->field_10 = arguments[1];
    entry->field_12 = arguments[2];
    return TRUE;
}

// Sets MapEventInfo::field_55E_15, field_55E_6, field_55D and field_55E_0 to arguments[0-3] and
// field_55E_13 to 2 (read by sub_80EFB18 and sub_80EFE7C).
s8 FieldEventScript::sub_80EE73C(FieldObjectEvent* script, s32* arguments) {
    dword_3000FD0->field_55E_15 = *arguments++;
    dword_3000FD0->field_55E_6 = *arguments++;
    dword_3000FD0->field_55D = *arguments++;
    dword_3000FD0->field_55E_0 = *arguments;
    dword_3000FD0->field_55E_13 = 2;
    return TRUE;
}

// Opens a dialogue box (sub_80E5BCC) for object arguments[1] with the text arguments[5]. arguments[2]:
// the height index (low byte, word_83BA4B4) and width (next byte, 0 = the text's own width).
// arguments[3]: flags (bits 0-1 the box style, then the tail and position bits). Unless the flags fix
// the position, the box goes above or below the speaker depending on where the leader is, and it's kept
// on the 240x160 screen with the tail (tailX) pointing at the speaker.
s8 FieldEventScript::script_cmd_start_dialogue(FieldObjectEvent* script, s32* arguments) {
    FieldObject* speaker = ((FieldManager*)parentProcess)->objects[arguments[1]];
    int x;
    int y;
    int leaderX;
    int leaderY;
    s16 tailX;
    u8 height;
    u16 flags;
    u16 columns;
    u8 width;
    s16 tailOffset;

    ((FieldManager*)parentProcess)->get_fobj_screen_pos(arguments[1], &x, &y);
    tailX = x;
    height = word_83BA4B4[(u8)arguments[2]];
    flags = (arguments[3] & 0x1F) | ((arguments[3] << 1) & 0x3C0) | ((arguments[3] << 2) & 0x800);
    if ((flags & 3) == 2) {
        if (height <= 3) {
            height = 4;
        } else {
            height = (height + 1) & ~1;
        }
    }

    if ((flags & 0x300) == 0) {
        FieldObject* leader =
            *(((FieldManager*)parentProcess)->objects + ((FieldManager*)parentProcess)->leadingBrother);
        u8 side;

        ((FieldManager*)parentProcess)
            ->get_fobj_screen_pos(((FieldManager*)parentProcess)->leadingBrother, &leaderX, &leaderY);
        if ((speaker->field_283 >> 1) + 80 < y) {
            side = 2;
            if (y - speaker->field_283 + leader->field_283 > leaderY) {
                side = 0x82;
                if (160 - y > (height + 3) * 8) {
                    side = 1;
                }
            }
        } else {
            side = 1;
            if (y < leaderY) {
                side = 0x81;
                if (y - speaker->field_283 > (height + 3) * 8) {
                    side = 2;
                }
            }
        }

        if (side & 0x80) {
            int dx = leaderX - x;

            if (dx >= 0) {
                if (dx < 16) {
                    flags |= 0xC0;
                    tailX -= 24;
                }
            } else if (dx > -16) {
                flags |= 0x40;
                tailX += 24;
            }
        }

        flags |= (side << 8) & 0x300;
    } else if (flags & 0x40) {
        s16 dx = (flags & 0x80) ? -24 : 24;

        tailX += dx;
    }

    if ((flags & 0x300) == 0x200) {
        y -= (height + 2) * 8 + speaker->field_283 + 13;
    } else {
        y -= 2;
    }

    if (y < 0) {
        y = 0;
        if (flags & 0x100) {
            y = 16;
            flags |= 0x40;
        }
    } else if (y + height * 8 + 20 >= 160) {
        y = 144 - height * 8;
        if (flags & 0x200) {
            y -= 16;
            flags |= 0x40;
        }
    }

    columns = (arguments[2] >> 8) & 0xFF;
    if (columns == 0) {
        columns = (dword_3000FCC->sub_80E9310((u8**)arguments[5]) >> 16) & 0xFF;
    }

    if ((flags & 3) == 2) {
        columns = (columns + 2) / 3 * 3;
        if (columns & 1) {
            x += 4;
        }
    }

    width = columns;
    if (width == 0) {
        width = columns = 2;
    }

    if (x < 0) {
        tailX = 32;
        flags = (flags & ~0x80) | 0x40;
    } else if (x >= 240) {
        tailX = 208;
        flags |= 0xC0;
    }

    x -= columns * 4 + 16;
    if (x + 24 > tailX) {
        x = tailX - 24;
    } else if (x + columns * 8 + 8 < tailX) {
        x = tailX - (columns * 8 + 8);
    }

    if (tailX < 24) {
        if (flags & 0x80 && flags & 0x40) {
            tailX += 48;
        } else {
            tailX = 24;
        }

        x = 0;
        flags = (flags & ~0x80) | 0x40;
        if (x < tailX - columns * 2 - 24) {
            x = tailX - columns * 2 - 24;
        }
    } else if (tailX >= 216) {
        if (!(flags & 0x80) && flags & 0x40) {
            tailX -= 48;
        } else {
            tailX = 200;
        }

        x = 208 - columns * 8;
        flags |= 0xC0;
        if (x > tailX - 24) {
            x = tailX - 24;
        }
    }

    if (x < 0) {
        x = (flags & 3) == 2 ? tailX % 8 : 0;
    } else if (x + columns * 8 + 32 > 240) {
        x = 208 - columns * 8 + ((flags & 3) == 2 ? tailX % 8 - 8 : 0);
    }

    tailOffset = tailX - x;
    flags -= 0x100;
    dword_3000FCC->sub_80E5BCC(arguments[0], x, y, width, height, tailOffset, flags, arguments[4],
                               arguments[5]);

    return TRUE;
}

// Shows reaction bubble arguments[1] (sub_80E8878) over object arguments[0]. arguments[2] != 0: at the
// object's screen position, raised by its height (field_283). arguments[3]/[4] are passed through, and
// arguments[5] = 0xFF takes the bubble's default from byte_83B950C.
s8 FieldEventScript::script_cmd_show_reaction_bubble(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);
    int x;
    int y;
    u8 index;

    x = y = 0;
    if (arguments[2]) {
        ((FieldManager*)parentProcess)->get_fobj_screen_pos(arguments[0], &x, &y);
        y -= object->field_283;
    }
    if (arguments[5] == 0xFF) {
        arguments[5] = byte_83B950C[arguments[1]];
    }
    index = dword_3000FC8->sub_80E8878(arguments[0], arguments[1], arguments[2], arguments[3],
                                       arguments[4], arguments[5]);
    //! \bug sub_80E8878 returns 0xFF when all bubbles are in use, so this check never fails and
    //! entry 0xFF (past the 4 entries) gets written.
    if (index != 0x3F) {
        struc_3000FC8Entry* entry = &dword_3000FC8->entries[index];

        entry->field_8 = x;
        entry->field_A = y;
        dword_3000FC8->sub_80E8E78(index);
    }
    return TRUE;
}

// Separates the brothers (field modes 3-5 retry the command next frame): arguments[0] 0-3 call
// sub_802E754 with bits 0 and 1, 4 and 7 call sub_802E4C8(0) and (1), 5 and 6 clear brothersTogether
// and set field_208_3 to arguments[0] - 5.
s8 FieldEventScript::sub_80EEC18(FieldObjectEvent* script, s32* arguments) {
    if (((FieldManager*)parentProcess)->fieldMode >= FIELD_MODE_REGROUP
        && ((FieldManager*)parentProcess)->fieldMode <= FIELD_MODE_PUMP_FORM) {
        script->position = script->commandPosition;
        return FALSE;
    }

    switch (arguments[0]) {
        case 0:
        case 1:
        case 2:
        case 3:
            ((FieldManager*)parentProcess)->sub_802E754(arguments[0] & 1, (arguments[0] >> 1) & 1, 0);
            break;
        case 4:
            ((FieldManager*)parentProcess)->sub_802E4C8(0);
            break;
        case 5:
            ((FieldManager*)parentProcess)->brothersTogether = FALSE;
        case 6:
            ((FieldManager*)parentProcess)->field_208_3 = arguments[0] - 5;
            break;
        case 7:
            ((FieldManager*)parentProcess)->sub_802E4C8(1);
            break;
    }

    return TRUE;
}

// Jumps to arguments[1] if the condition arguments[0] holds:
// - 0-4: sub_80316FC (0: none, 1: Pump Mario form, 2: jet, 3: bubble, 4: other shot bullet) is not 0,
//   greater than 1, 2, 4 or 3
// - 5: a brother is in ACTION_MODE_BARREL_LUIGI
// - 6: field_F8_1 is set (and clears it)
// - 7: field_2B8_6 is set
// - 8, 9: sub_803C440 / sub_803C4D8
// - 10, 11: field_F8_2 is set / clear
s8 FieldEventScript::sub_80EECD0(FieldObjectEvent* script, s32* arguments) {
    switch (*arguments++) {
        case 0:
            if (((FieldManager*)parentProcess)->sub_80316FC() != 0) {
                script->position = (u8*)*arguments;
            }
            break;
        case 1:
            if (((FieldManager*)parentProcess)->sub_80316FC() > 1) {
                script->position = (u8*)*arguments;
            }
            break;
        case 2:
            if (((FieldManager*)parentProcess)->sub_80316FC() == 2) {
                script->position = (u8*)*arguments;
            }
            break;
        case 3:
            if (((FieldManager*)parentProcess)->sub_80316FC() == 4) {
                script->position = (u8*)*arguments;
            }
            break;
        case 4:
            if (((FieldManager*)parentProcess)->sub_80316FC() == 3) {
                script->position = (u8*)*arguments;
            }
            break;
        case 5:
            if (((FieldManager*)parentProcess)->leader->field_368->actionMode
                    == ACTION_MODE_BARREL_LUIGI
                || ((FieldManager*)parentProcess)->follower->field_368->actionMode
                       == ACTION_MODE_BARREL_LUIGI) {
                script->position = (u8*)*arguments;
            }
            break;
        case 6:
            if (((FieldManager*)parentProcess)->field_F8_1) {
                script->position = (u8*)*arguments;
            }
            ((FieldManager*)parentProcess)->field_F8_1 = 0;
            break;
        case 7:
            if (((FieldManager*)parentProcess)->field_2B8_6) {
                script->position = (u8*)*arguments;
            }
            break;
        case 8:
            if (((FieldManager*)parentProcess)->sub_803C440()) {
                script->position = (u8*)*arguments;
            }
            break;
        case 9:
            if (((FieldManager*)parentProcess)->sub_803C4D8()) {
                script->position = (u8*)*arguments;
            }
            break;
        case 10:
            if (((FieldManager*)parentProcess)->field_F8_2) {
                script->position = (u8*)*arguments;
            }
            break;
        case 11:
            if (!((FieldManager*)parentProcess)->field_F8_2) {
                script->position = (u8*)*arguments;
            }
            break;
    }
    return TRUE;
}

// Sets the flag (0x960 + the record's flag index) of object arguments[1] of room arguments[0] to
// arguments[2], if its record (20 bytes, from the room's object list) has type 3. Room 0x3FF instead
// sets (arguments[2] != 0) or clears all object flags (savedFlags[75-138]) at once.
s8 FieldEventScript::sub_80EEE08(FieldObjectEvent* script, s32* arguments) {
    if (arguments[0] != 0x3FF) {
        RoomHeader* room = &stru_83A78D4[*arguments++];
        u8* header = *(dword_83D6C58 + room->objectsIndex);
        u8* record = header - ((header[7] << 8) | header[6]) + *arguments++ * 0x14;

        if (((record[0x12] >> 3) & 7) == 3) {
            CommonEvent::setFlag(
                NULL, NULL,
                ((u32)(record[0xF] << 24 | record[0xE] << 16 | record[0xD] << 8 | record[0xC]) >> 10)
                    + 0x960,
                *arguments);
        }
    } else {
        u32* flags = &CommonEvent::instance->savedFlags[0x960 / 32];

        *flags = arguments[0] = arguments[2] ? -1 : 0;
        flags++;
        dword_3001034(arguments[0], flags, 0xFC);
        flags += 62;
        *flags = arguments[0];
    }

    return TRUE;
}

// Inline setter (int parameter: the argument is loaded as a full word, a plain assignment loads a
// byte). Probably a FieldPlayerCharacter member; inlined in sub_80EEECC.
static inline void sub_80EEEF6(FieldPlayerCharacter* player, int value) {
    player->field_350_15 = value;
}

// Sets a flag to arguments[2], chosen by arguments[1]: 0 the field_350_15 of brother arguments[0],
// 1-3 FieldManager::field_209_6, field_20B_5 and field_26A_6.
s8 FieldEventScript::sub_80EEECC(FieldObjectEvent* script, s32* arguments) {
    FieldPlayerCharacter* player =
        (FieldPlayerCharacter*)((FieldManager*)parentProcess)->objects[*arguments++];

    switch (*arguments++) {
        case 0:
            sub_80EEEF6(player, *arguments);
            break;
        case 1:
            ((FieldManager*)parentProcess)->field_209_6 = *arguments;
            break;
        case 2:
            ((FieldManager*)parentProcess)->field_20B_5 = *arguments;
            break;
        case 3:
            ((FieldManager*)parentProcess)->field_26A_6 = *arguments;
            break;
    }
    return TRUE;
}

// Stores a FieldManager value in variable arguments[0], chosen by arguments[1]: 0 roomId, 1 field_27E,
// 2 field_280, 3 shotBulletIndex, 4 field_26E.
s8 FieldEventScript::sub_80EEF54(FieldObjectEvent* script, s32* arguments, u32* engineRegisters) {
    switch (arguments[1]) {
        case 0:
            CommonEvent::setVariable(dword_3000FD0->engineRegisters, script->registers,
                                     CommonEvent::instance->fieldEngineFlags, 0, arguments[0],
                                     ((FieldManager*)parentProcess)->roomId);
            break;
        case 1:
            CommonEvent::setVariable(dword_3000FD0->engineRegisters, script->registers,
                                     CommonEvent::instance->fieldEngineFlags, 0, arguments[0],
                                     ((FieldManager*)parentProcess)->field_27E);
            break;
        case 2:
            CommonEvent::setVariable(dword_3000FD0->engineRegisters, script->registers,
                                     CommonEvent::instance->fieldEngineFlags, 0, arguments[0],
                                     ((FieldManager*)parentProcess)->field_280);
            break;
        case 3:
            CommonEvent::setVariable(dword_3000FD0->engineRegisters, script->registers,
                                     CommonEvent::instance->fieldEngineFlags, 0, arguments[0],
                                     ((FieldManager*)parentProcess)->shotBulletIndex);
            break;
        case 4:
            CommonEvent::setVariable(dword_3000FD0->engineRegisters, script->registers,
                                     CommonEvent::instance->fieldEngineFlags, 0, arguments[0],
                                     ((FieldManager*)parentProcess)->field_26E);
            break;
    }
    return TRUE;
}

// Stores a property of the object arguments[2] in variable arguments[0], chosen by arguments[1]: 0 x,
// 1 y, 2 z + height (in pixels), 3 direction, 4 the objectIndex of the brother whose field_33C_0 is
// the object (0xFF if none), 5 field_0, 6 from field_23E, 7-8 the screen x and y, 9 the sprite's frame,
// 10 FieldManager::sub_803C66C, 11 FieldManager::sub_8025C04.
s8 FieldEventScript::sub_80EF0B0(FieldObjectEvent* script, s32* arguments, u32* engineRegisters) {
    FieldObject* object = ((FieldManager*)parentProcess)->objects[arguments[2]];
    int value;
    int other;

    switch (arguments[1]) {
        case 0:
            value = object->x / 256;
            break;
        case 1:
            value = object->y / 256;
            break;
        case 2:
            value = (object->z + object->height) / 256;
            break;
        case 3:
            value = object->direction;
            break;
        case 4: {
            FieldPlayerCharacter* leader = ((FieldManager*)parentProcess)->leader;
            FieldPlayerCharacter* follower = ((FieldManager*)parentProcess)->follower;

            if (leader->field_33C_0 == arguments[2]) {
                value = leader->objectIndex;
            } else if (follower->field_33C_0 == arguments[2]) {
                value = follower->objectIndex;
            } else {
                value = 0xFF;
            }
        } break;
        case 5:
            value = (u8)object->field_0;
            break;
        case 6:
            value = (s16)object->field_23E >> 8;
            if (value == 0) {
                value = (((s16)object->field_23E >> 4) & 0xC) | 0x40;
            }
            break;
        case 7:
            ((FieldManager*)parentProcess)->get_fobj_screen_pos(arguments[2], &value, &other);
            break;
        case 8:
            ((FieldManager*)parentProcess)->get_fobj_screen_pos(arguments[2], &other, &value);
            break;
        case 9:
            value = object->sprite->frame;
            break;
        case 10:
            value = ((FieldManager*)parentProcess)->sub_803C66C(arguments[2]);
            break;
        case 11:
            value = ((FieldManager*)parentProcess)->sub_8025C04(arguments[2]);
            break;
    }
    CommonEvent::setVariable(engineRegisters, script->registers,
                             CommonEvent::instance->fieldEngineFlags, 0, arguments[0], value);
    return TRUE;
}

// Sets field_0, field_6, field_2 and field_4 of part arguments[1] & 1 of
// MapEventInfo::field_320[arguments[0]] to arguments[2-5], multiplied by 16 if arguments[1] & 2.
s8 FieldEventScript::sub_80EF220(FieldObjectEvent* script, s32* arguments) {
    MapEventInfoEntry320* entry = &dword_3000FD0->field_320[*arguments++];
    s32 flags = *arguments++;
    MapEventInfoEntry320Part* part = &entry->parts[flags & 1];

    if (flags & 2) {
        arguments[0] <<= 4;
        arguments[1] <<= 4;
        arguments[2] <<= 4;
        arguments[3] <<= 4;
    }
    part->field_0 = *arguments++;
    part->field_6 = *arguments++;
    part->field_2 = *arguments++;
    part->field_4 = *arguments;
    return TRUE;
}

// Sets field_0, field_6, field_8, field_2, field_4 and field_A of part arguments[1] & 1 of
// MapEventInfo::field_320[arguments[0]] to arguments[2-7], multiplied by 16 if arguments[1] & 2.
s8 FieldEventScript::sub_80EF27C(FieldObjectEvent* script, s32* arguments) {
    MapEventInfoEntry320* entry = &dword_3000FD0->field_320[*arguments++];
    s32 flags = *arguments++;
    MapEventInfoEntry320Part* part = &entry->parts[flags & 1];

    if (flags & 2) {
        arguments[0] <<= 4;
        arguments[1] <<= 4;
        arguments[2] <<= 4;
        arguments[3] <<= 4;
        arguments[4] <<= 4;
        arguments[5] <<= 4;
    }
    part->field_0 = *arguments++;
    part->field_6 = *arguments++;
    part->field_8 = *arguments++;
    part->field_2 = *arguments++;
    part->field_4 = *arguments++;
    part->field_A = *arguments;
    return TRUE;
}

// Sets up MapEventInfo::field_320[arguments[0]] (marking it in field_54A): field_9, field_A, field_B_0,
// field_8 and field_4 from arguments[1-5], and the object if there is one.
s8 FieldEventScript::sub_80EF2EC(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    MapEventInfoEntry320* entry;

    dword_3000FD0->field_54A |= 1 << *arguments;
    entry = &dword_3000FD0->field_320[*arguments++];
    entry->field_9 = *arguments++;
    entry->field_A = *arguments++;
    entry->field_B_0 = *arguments++;
    entry->field_8 = *arguments++;
    entry->field_4 = *arguments;
    if (object != NULL) {
        entry->object = object;
    }
    return TRUE;
}

// Runs MapEventInfo::scripts[3] (through the sub_80F1E44 inline) after sub_80F03C8 and setting
// field_548 to 3, unless its flags have 0x14 set; with flags bit 8 set, calls
// FieldManager::sub_8028C40 instead.
void BEVS::update() {
    EventThread* script;
    u8* field_548 = &dword_3000FD0->field_548;

    sub_80F03C8();
    *field_548 = 3;
    script = &dword_3000FD0->scripts[3];
    if (script->flags & 0x100) {
        ((FieldManager*)parentProcess)->sub_8028C40();
    } else if (!(script->flags & 0x14)) {
        sub_80F1E44(NULL, (FieldObjectEvent*)script);
    }
}

// Allocates MapEventInfo, installs the field script command tables and clears the
// struc_3000FCC/struc_3000FC8 instances.
EVTS::EVTS(u8 priority, char* label) : FieldEventScript(priority, label) {
    dword_3000FD0 = (MapEventInfo*)heap_alloc(1, sizeof(MapEventInfo), "MEVI");
    dword_3001034(0, dword_3000FD0, sizeof(MapEventInfo));
    CommonEvent::instance->hasResultVariable = off_83B9704[0];
    CommonEvent::instance->argumentCount = off_83B98C4[0];
    CommonEvent::instance->argumentSizes = off_83B9D00[0];
    CommonEvent::instance->argumentSigns = off_83BA13C[0];
    CommonEvent::instance->argumentPropertyIndex = off_83BA4A8[0];
    dword_3000FCC = NULL;
    dword_3000FC8 = NULL;
    dword_3000D44->field_26 = dword_3000D44->field_27 = 0;
}

// Runs the three global scripts MapEventInfo::scripts[0-2] (field_548 is the index of the running
// one) like BEVS::update, then the field objects' scripts (sub_80EB248) and the windows.
void EVTS::update() {
    EventThread* script;
    u8* field_548 = &dword_3000FD0->field_548;

    sub_80EFC08();
    for (*field_548 = 0, script = dword_3000FD0->scripts; *field_548 < 3; (*field_548)++, script++) {
        if (script->flags & 0x100) {
            ((FieldManager*)parentProcess)->sub_8028C40();
        } else if (!(script->flags & 0x14)) {
            sub_80F1E44(NULL, (FieldObjectEvent*)script);
        }
    }
    sub_80EB248();
    sub_80EFE7C();
    sub_80F0000();
    if (dword_3000FCC->field_4->field_1B2) {
        dword_3000FCC->field_4->field_1B2 = dword_3000FCC->sub_80E635C();
        dword_3000FCC->sub_80E7438();
    }
}

// Opens a window (sub_80E5FB0) for text at y, centred horizontally and kept on screen like
// EventBase::sub_80E9D50; a width of 0 is the text's own width. Loads one of the word_83B8F24
// palettes, chosen by gGameState.isGameBoyPlayer.
void EVTS::sub_80EF618(u16 y, u8* text, u16 width) {
    s32 top = y;
    u16 height = word_83BA4B4[0];
    s32 x;
    u16* palette;

    if (width == 0) {
        width = (((dword_3000FCC->sub_80E92AC(text, 0) >> 16) & 0xFF) + 7) >> 3;
    }
    x = 0x70 - (width + 2) * 4;
    if (x < 0) {
        x = 10;
    } else if (x > 0xE8 - width * 8) {
        x = 0xE8 - width * 8;
    }
    if (top < 0) {
        top = 10;
    } else if (top > 0x94 - height * 8) {
        top = 0x94 - height * 8;
    }
    palette = word_83B8F24;
    if (gGameState.isGameBoyPlayer) {
        palette += 16;
    }
    CpuFastSet(palette, (void*)0x02000260, 8);
    gGameState.field_2 |= 0x8000;
    dword_3000FCC->sub_80E5FB0(4, x, top, width, height, 0, 0x803, 0, text - 2);
}

// Updates the struc_3000FC8 entries that are in use (sub_80E8EA0): an entry with field_E set follows
// the screen position of object field_C (field_283 above it).
void EVTS::sub_80EF70C() {
    s16 i;
    struc_3000FC8Entry* entry;

    for (i = 0, entry = dword_3000FC8->entries; i < 4; i++, entry++) {
        if (dword_3000FC8->sub_80E8EA0(i)) {
            if (entry->field_E) {
                FieldObject* object = ((FieldManager*)parentProcess)->objects[entry->field_C];
                int x;
                int y;

                ((FieldManager*)parentProcess)->get_fobj_screen_pos(entry->field_C, &x, &y);
                y -= object->field_283;
                entry->field_8 = x;
                entry->field_A = y;
            }
            dword_3000FC8->sub_80E8E78(i);
        }
    }
}

// Starts the scripts of the map: resets the MapEventInfo state, starts every field object's script
// (startScript), updates once and starts script in MapEventInfo::scripts[0].
void EVTS::sub_80EF79C(u8* script) {
    s16 i;
    FieldObject** objects;

    dword_3000FD0->field_55A_1 = 0;
    dword_3000FD0->field_55A_3 = 0;
    dword_3000FD0->field_554[0] = dword_3000FD0->field_554[1] = dword_3000FD0->field_558 = 0;
    dword_3000FD0->field_549 = 0x10;
    ((FieldManager*)parentProcess)->sub_8028D6C(0);
    for (i = ((FieldManager*)parentProcess)->objectCount,
        objects = ((FieldManager*)parentProcess)->objects;
         i > 0; i--, objects++) {
        startScript(&(*objects)->script, (u8*)(*objects)->startScript, NULL, 1, 0xFF);
    }
    update();
    startScript(&dword_3000FD0->scripts[0], script, NULL, 1, 0xFF);
}

// Starts script (with script command 9 type 2, in MapEventInfo::scripts[1]) for object objectIndex:
// records the object and its angle in slot 0 of field_544/field_546 (slot 1 if scripts[1] is
// running, which needs field_55A_0 and scripts[2] not running), stops it and sets register 0x31 to
// arg4 + 7, or to direction (turning the object if arg5 and its field_20C_4 are set), and register
// 0x2F to objectIndex.
void EVTS::sub_80EF874(u8 objectIndex, u32 script, u8 direction, u8 arg4, u8 arg5, u16 arg6) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + objectIndex);
    s32 arguments[2];
    int slot;
    MapEventInfo* info;

    arguments[0] = 2;
    arguments[1] = script;
    info = dword_3000FD0;
    slot = 0;
    if (info->scripts[1].flags & 1) {
        if (info->scripts[2].flags & 1) {
            return;
        }
        if (!info->field_55A_0) {
            return;
        }
        slot = 1;
    }
    dword_3000FD0->field_550 |= 1 << slot;
    dword_3000FD0->field_544[slot] = objectIndex;
    dword_3000FD0->field_546[slot] = object->angle;
    object->script.flags |= 0x80;
    object->velocityX = object->velocityY = 0;
    if (arg4) {
        CommonEvent::setVariable(dword_3000FD0->engineRegisters, NULL,
                                 CommonEvent::instance->fieldEngineFlags, 0, 0x31, arg4 + 7);
    } else {
        if (object->field_20C_4 & arg5) {
            object->sub_80478AC(direction);
        }
        CommonEvent::setVariable(dword_3000FD0->engineRegisters, NULL,
                                 CommonEvent::instance->fieldEngineFlags, 0, 0x31, direction);
    }
    CommonEvent::setVariable(dword_3000FD0->engineRegisters, NULL,
                             CommonEvent::instance->fieldEngineFlags, 0, 0x2F, objectIndex);
    sub_80ECB20((FieldObjectEvent*)&dword_3000FD0->scripts[1], arguments);
    dword_3000FD0->field_54C = arg6;
}

// Sets up BG0 for the windows (tile map at VRAM + screenBase, tiles at VRAM + charBase): creates
// struc_3000FCC ("AFMW") and MapEventInfo::field_4AC ("AMSW", a 0x800-byte copy of the
// tile map), and clears the tile map and the first tile.
void EVTS::sub_80EFA14(u16 screenBase, u16 charBase) {
    MapEventInfo* info = dword_3000FD0;
    int zero;

    BUFFER_REG_BG0HOFS = zero = 0;
    BUFFER_REG_BG0VOFS = zero;
    BUFFER_REG_BG0CNT = ((screenBase >> 11) << 8) | ((charBase >> 14) << 2);
    dword_3000FCC = new (0, "AFMW", 0) struc_3000FCC((void*)(0x06000020 + charBase), 0x4AE0, 6);
    dword_3001034(0x01800180, (void*)(0x06000000 + screenBase), 0x800);
    dword_3001034(0, (void*)(0x06000000 + charBase), 0x20);
    dword_3000FD0->field_4AC = (u16*)heap_alloc(1, 0x800, "AMSW");
    dword_3001034(0x01800180, dword_3000FD0->field_4AC, 0x800);
    dword_3000FCC->sub_80E5AA0(0, 0xF, dword_3000FD0->field_4AC, 2, 0x180, &info->engineRegisters[36],
                               &info->engineRegisters[34], &info->engineRegisters[30]);
}

// Resets the script state for a new room: clears the global scripts except scripts[3] (BEVS's), the
// field engine flags, the temporary byte variables and parts of MapEventInfo.
void EVTS::sub_80EFB18() {
    s16 i;
    EventThread* script;

    for (script = dword_3000FD0->scripts, i = 0; i < 4; script++, i++) {
        if (i != 3) {
            dword_3001034(0, script, sizeof(EventThread));
        }
    }
    CpuFill16(0, dword_3000FD0->field_544, sizeof(dword_3000FD0->field_544));
    dword_3001034(0, CommonEvent::instance->fieldEngineFlags,
                  sizeof(CommonEvent::instance->fieldEngineFlags));
    CpuFill16(0, CommonEvent::instance->temporaryByteVariables,
              sizeof(CommonEvent::instance->temporaryByteVariables));
    dword_3000FD0->field_55A_0 = 0;
    dword_3000FD0->field_55A_6 = 0;
    dword_3000FD0->field_550 = 0;
    dword_3000FD0->field_54A = 0;
    dword_3000FD0->field_549 = 0;
    dword_3000FD0->field_55A_13 = 0;
    dword_3000FD0->field_55E_13 = 0;
}

void EVTS::sub_80EFC08() {
    s16 i;
    EventThread* thread;
    FieldObject** objects;
    MapEventInfoEntry320* entry;
    u16 mask;

    for (i = 3, thread = dword_3000FD0->scripts; i > 0; i--, thread++) {
        if (thread->flags & 0x100) {
            sub_80F1E1C(NULL, thread);
        }
        if (thread->flags & 0x10) {
            sub_80EA778(thread);
        }
    }
    for (i = ((FieldManager*)parentProcess)->objectCount,
        objects = ((FieldManager*)parentProcess)->objects;
         i > 0; i--, objects++) {
        FieldObject* object = *objects;
        FieldObjectEvent* script = &object->script;

        if (object->script.flags & 0x84) {
            continue;
        }
        if (object->script.flags & 2) {
            sub_80F1DF8(object, &object->script);
        }
        if (script->flags & 0x40) {
            sub_80F1DD4(*objects, script);
        }
        if (script->flags & 0x20) {
            sub_80EB490(*objects, script);
        }
        if (script->flags & 0x100) {
            sub_80F1E1C(*objects, script);
        }
        if (script->flags & 0x10) {
            sub_80EA778(script);
        }
    }
    if (dword_3000FD0->field_549 != 0) {
        dword_3000FD0->field_549--;
        return;
    }
    for (entry = dword_3000FD0->field_320, mask = dword_3000FD0->field_54A, i = 0; mask != 0;
         mask >>= 1, entry++, i++) {
        if (mask & 1) {
            MapEventInfoEntry320& current = *entry;
            FieldObject* object = current.object;

            if (object != NULL && object->type == FIELD_OBJECT_TYPE_FMON
                && !(((FieldMonster*)object)->field_33C_0
                     && ((FieldMonster*)object)->field_33C_1 == 0)) {
                continue;
            }
            if (current.field_8 != 0) {
                current.field_8--;
                continue;
            }
            if (off_83BA4BC[current.field_9]((FieldManager*)parentProcess, entry)
                != current.field_B_0) {
                continue;
            }
            if (object != NULL && (object->script.field_17E_1 || !object->field_20C_0)) {
                continue;
            }
            sub_80EB524(object, current.field_A, current.field_4);
            dword_3000FD0->field_54A &= ~(1 << i);
            object->script.flags &= ~0xC00;
        }
    }
}

void EVTS::sub_80EFE7C() {
    s16* offset;
    s16 value;
    s16 limit;

    if (dword_3000FD0->field_55E_0 || dword_3000FD0->field_55E_13) {
        if (dword_3000FD0->field_55E_15) {
            offset = &((FieldManager*)parentProcess)->field_130;
        } else {
            offset = &((FieldManager*)parentProcess)->field_12E;
        }

        *offset += dword_3000FD0->field_55D;

        if (*offset >= 0) {
            value = *offset;
            limit = dword_3000FD0->field_55E_6;
        } else {
            value = -*offset;
            limit = -dword_3000FD0->field_55E_6;
        }

        if (value >= dword_3000FD0->field_55E_6) {
            if (dword_3000FD0->field_55E_0 && --dword_3000FD0->field_55E_0 == 0) {
                dword_3000FD0->field_55E_13 = 1;
            }
            *offset = limit;
            dword_3000FD0->field_55D *= -1;
        }

        if (dword_3000FD0->field_55E_13 == 1) {
            limit = dword_3000FD0->field_55D;
            value = *offset;

            if (value < 0) {
                value = -value;
                if (limit < 0) {
                    limit = -limit;
                }
            } else if (limit < 0) {
                limit = -limit;
            }

            if (value - limit <= 0) {
                ((FieldManager*)parentProcess)->field_130 = 0;
                ((FieldManager*)parentProcess)->field_12E = 0;
                dword_3000FD0->field_55E_13 = 0;
            }
        }
    }
}

void EVTS::sub_80F0000() {
    MapEventInfoEntry* entry;
    int i;

    for (entry = dword_3000FD0->field_2A0, i = 0; i < 4; entry++, i++) {
        if (dword_3000FD0->field_55A_9 >> i & 1) {
            s16 finished = 0;

            if (entry->field_14 >= 0) {
                if (entry->field_0 - entry->field_8 >= 0x100) {
                    entry->field_8 = entry->field_0 & ~0xFF;
                }

                entry->field_0 += entry->field_14;

                if (entry->field_10 << 8 <= entry->field_0) {
                    entry->field_0 = entry->field_10 << 8;
                    finished = 1;
                }
            } else {
                if (entry->field_8 - entry->field_0 >= 0x100) {
                    entry->field_8 = entry->field_0 & ~0xFF;
                }

                entry->field_0 += entry->field_14;

                if (entry->field_10 << 8 >= entry->field_0) {
                    entry->field_0 = entry->field_10 << 8;
                    finished = 1;
                }
            }

            if (entry->field_18 >= 0) {
                if (entry->field_4 - entry->field_C >= 0x100) {
                    entry->field_C = entry->field_4 & ~0xFF;
                }

                entry->field_4 += entry->field_18;

                if (entry->field_12 << 8 <= entry->field_4) {
                    entry->field_4 = entry->field_12 << 8;
                    finished |= 2;
                }
            } else {
                if (entry->field_C - entry->field_4 >= 0x100) {
                    entry->field_C = entry->field_4 & ~0xFF;
                }

                entry->field_4 += entry->field_18;

                if (entry->field_12 << 8 >= entry->field_4) {
                    entry->field_4 = entry->field_12 << 8;
                    finished |= 2;
                }
            }

            switch (i) {
                case 1:
                case 2:
                    ((FieldManager*)parentProcess)
                        ->field_304->sub_8057F60(i - 1, (entry->field_0 - entry->field_8) / 256,
                                                 (entry->field_4 - entry->field_C) / 256);
                    break;
            }

            if (finished == 3) {
                dword_3000FD0->field_55A_9 &= ~(1 << i);
            }
        }
    }
}

void EVTS::sub_80F0184() {
    heap_free(dword_3000FD0->field_4AC);
    dword_3000FD0->field_4AC = NULL;

    if (dword_3000FCC != NULL) {
        delete dword_3000FCC;
        dword_3000FCC = NULL;
    }

    if (dword_3000FC8 != NULL) {
        delete dword_3000FC8;
        dword_3000FC8 = NULL;
    }
}

void EVTS::sub_80F01D4(u16 arg0, u8 arg1) {
    dword_3000D44->field_20 = arg0;
    dword_3000D44->field_28_2 = arg1;
    dword_3000FC8 = new (0, "AFBW", 0) struc_3000FC8;
}

void EVTS::sub_80F0218(u8 objectIndex, u8* position) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + objectIndex);
    FieldObjectEvent* script = &object->script;

    if (script->flags & 2) {
        object->sub_8046980();
    }

    if (script->flags & 0x40) {
        object->sub_8046A10();
    }

    if (script->flags & 0x20) {
        object->sub_80473DC();
    }

    startScript(script, position, NULL, 1, 0xFF);
}

void EVTS::sub_80F028C(u32 script, u8 objectIndex, u16 arg2) {
    s32 arguments[2];

    if (dword_3000FD0->scripts[1].flags & 1) {
        if (dword_3000FD0->scripts[2].flags & 1 || !dword_3000FD0->field_55A_0) {
            return;
        }
    }

    arguments[0] = 2;
    arguments[1] = script;
    CommonEvent::setVariable(dword_3000FD0->engineRegisters, NULL,
                             CommonEvent::instance->fieldEngineFlags, 0, 0x2F, objectIndex);
    sub_80ECB20((FieldObjectEvent*)&dword_3000FD0->scripts[1], arguments);
    dword_3000FD0->field_54C = arg2;
}

void EVTS::sub_80F032C() {
    dword_3000FCC->sub_80E6FB8(4);
    dword_3000FCC->sub_80E7118(0x10);
}

EVTS::~EVTS() {
    sub_80E8DC0();
    heap_free(dword_3000FD0);
}

void BEVS::sub_80F03C8() {
    EventThread* script = &dword_3000FD0->scripts[3];

    if (script->flags & 0x100) {
        sub_80F1E1C(NULL, script);
    }

    if (script->flags & 0x10) {
        sub_80EA778(script);
    }
}

BEVS::~BEVS() {
}

BEVS::BEVS(u8 priority, char* label) : FieldEventScript(priority, label) {
    dword_3000FD4 = this;
}

void FieldEventScript::script_enable_flag_2(FieldObject* object, FieldObjectEvent* script,
                                            s32* arguments) {
    script->flags |= 2;
}

s8 FieldEventScript::sub_80F04F8(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    MapEventInfoEntry320* entry = &dword_3000FD0->field_320[8];

    if (object != NULL) {
        entry->object = object;
    }

    if (off_83BA4BC[arguments[0]]((FieldManager*)parentProcess, entry) == arguments[1]) {
        script->position = (u8*)arguments[2];
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0540(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (*arguments++ == 0) {
        dword_3000FD0->field_54A &= ~(1 << *arguments);
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F056C(FieldObjectEvent* script, s32* arguments) {
    MapEventInfoEntry320* entry = &dword_3000FD0->field_320[*arguments++];
    s32 flags = *arguments++;
    MapEventInfoEntry320Part* part = &entry->parts[flags & 1];

    if (flags & 2) {
        if (*arguments >= ((FieldManager*)parentProcess)->objectCount) {
            entry->field_B_1 = *arguments & 1;
            part->field_C = 0xFF;
        } else {
            part->field_C = *arguments;
        }
    } else {
        entry->object = *(((FieldManager*)parentProcess)->objects + *arguments);
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F05DC(FieldObjectEvent* script, s32* arguments, u32* engineRegisters) {
    CommonEvent::setVariable(engineRegisters, script->registers,
                             CommonEvent::instance->fieldEngineFlags, 0, arguments[0],
                             ((FieldManager*)parentProcess)->field_11E);

    return TRUE;
}

s8 FieldEventScript::sub_80F0618(FieldObjectEvent* script, s32* arguments, u32* engineRegisters) {
    if (arguments[1]) {
        arguments[2] >>= 4;
        arguments[3] >>= 4;
    }

    CommonEvent::setVariable(engineRegisters, script->registers,
                             CommonEvent::instance->fieldEngineFlags, 0, arguments[0],
                             (u32)((FieldManager*)parentProcess)
                                 ->field_304->get_coldef_ptr_by_xz(arguments[2], arguments[3]));

    return TRUE;
}

s8 FieldEventScript::sub_80F0678(FieldObjectEvent* script, s32* arguments, u32* engineRegisters) {
    FieldObject* first = ((FieldManager*)parentProcess)->objects[arguments[2]];
    FieldObject* second = ((FieldManager*)parentProcess)->objects[arguments[3]];
    u8 value;

    if (arguments[1] == 0) {
        value = sub_80EA670(first->x, first->y, second->x, second->y);
    }

    CommonEvent::setVariable(engineRegisters, script->registers,
                             CommonEvent::instance->fieldEngineFlags, 0, arguments[0], value);

    return TRUE;
}

s8 FieldEventScript::sub_80F06EC(FieldObjectEvent* script, s32* arguments) {
    if (arguments[0] == 0) {
        ((FieldManager*)parentProcess)->sub_8029380();
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0704(FieldObjectEvent* script) {
    if (((FieldManager*)parentProcess)->sub_803C508()) {
        script->position = script->commandPosition;
        return FALSE;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0724(FieldObjectEvent* script) {
    if (((FieldManager*)parentProcess)->isBattleTransitionActive()) {
        script->position = script->commandPosition;
        return FALSE;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0744(FieldObjectEvent* script, s32* arguments) {
    switch (*arguments++) {
        case 0:
            ((FieldManager*)parentProcess)->startBattleTransition(*arguments, false);
            break;
        case 1:
            ((FieldManager*)parentProcess)->sub_80297D8(0);
            break;
        case 2:
            ((FieldManager*)parentProcess)->sub_8029788();
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0780(FieldObjectEvent* script, s32* arguments) {
    if (arguments[0] != 5) {
        ((FieldManager*)parentProcess)->sub_803C898(arguments[0]);
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0794(FieldObjectEvent* script, s32* arguments) {
    switch (arguments[0]) {
        case 5:
            ((FieldManager*)parentProcess)->sub_803AC8C();
            break;
        case 6:
            ((FieldManager*)parentProcess)->sub_803AAE4();
            break;
        case 7:
            ((FieldManager*)parentProcess)->sub_803AE38();
            break;
        case 8:
            ((FieldManager*)parentProcess)->sub_803ADA8(true);
            break;
        case 9:
            ((FieldManager*)parentProcess)->sub_802F834();
            break;
        case 10:
            ((FieldManager*)parentProcess)->sub_803C638();
            break;
        case 11:
            ((FieldManager*)parentProcess)->sub_803C424();
            break;
        default:
            ((FieldManager*)parentProcess)->changeBrotherForm(arguments[0], FALSE);
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0814(FieldObjectEvent* script, s32* arguments) {
    switch ((arguments[0] >> 1) & 0xF) {
        case 0:
            switch (arguments[0] & 1) {
                case 0:
                    ((FieldManager*)parentProcess)->sub_80326F4();
                    break;
                case 1:
                    if (((FieldManager*)parentProcess)->sub_803C4A0()) {
                        script->position = script->commandPosition;
                        return FALSE;
                    }
                    break;
            }
            break;
        case 1:
            switch (arguments[0] & 1) {
                case 0:
                    ((FieldManager*)parentProcess)->sub_80328B4();
                    break;
                case 1:
                    if (((FieldManager*)parentProcess)->sub_803C468()) {
                        script->position = script->commandPosition;
                        return FALSE;
                    }
                    break;
            }
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F087C(FieldObjectEvent* script, s32* arguments) {
    if (!((FieldManager*)parentProcess)->brothersTogether) {
        script->position = script->commandPosition;
        return FALSE;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F08A0(FieldObjectEvent* script, s32* arguments) {
    ((FieldManager*)parentProcess)->field_208_0 = arguments[0];
    return TRUE;
}

s8 FieldEventScript::sub_80F08C0(FieldObjectEvent* script, s32* arguments) {
    u8 count = sub_8116B48(NULL, 3, 0);

    if (count == 0) {
        count = sub_811795C(0, NULL, 1);
    }

    if (count == 0) {
        count = sub_811795C(1, NULL, 1);
    }

    if ((count == 0) == *arguments++) {
        script->position = (u8*)*arguments;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0914(FieldObjectEvent* script, s32* arguments) {
    switch (arguments[0]) {
        case 0:
            ((FieldManager*)parentProcess)->sub_8028F40();
            break;
        case 1:
            ((FieldManager*)parentProcess)->sub_8028F2C();
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0938(FieldObjectEvent* script, s32* arguments) {
    if (arguments[0] != -32) {
        ((FieldManager*)parentProcess)->sub_80290CC(arguments[0]);
    } else {
        ((FieldManager*)parentProcess)->sub_8029070();
    }

    return FALSE;
}

s8 FieldEventScript::sub_80F095C(FieldObjectEvent* script, s32* arguments) {
    switch (arguments[0]) {
        case 0:
        case 1:
            ((FieldManager*)parentProcess)->sub_8029170(arguments[0]);
            break;
        case 2:
            ((FieldManager*)parentProcess)->sub_80291C8();
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0984(FieldObjectEvent* script) {
    if (((FieldManager*)parentProcess)->sub_8027378() == 1) {
        script->position = script->commandPosition;
        return FALSE;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F09A8(FieldObjectEvent* script, s32* arguments) {
    ((FieldManager*)parentProcess)
        ->sub_8027030(arguments[0] ? 2 : 1, arguments[1], RGB(arguments[2], arguments[3], arguments[4]),
                      arguments[5], arguments[6]);
    return TRUE;
}

s8 FieldEventScript::sub_80F09E8(FieldObjectEvent* script, s32* arguments) {
    u16 color = arguments[0] & 2 ? RGB_WHITE : RGB_BLACK;

    ((FieldManager*)parentProcess)
        ->sub_8027030(arguments[0] & 1 ? 2 : 1, arguments[1], color, arguments[2], arguments[3]);
    return TRUE;
}

s8 FieldEventScript::sub_80F0A30(FieldObjectEvent* script, s32* arguments) {
    u16 mode = 0;
    u16 color;
    int x;
    int y;

    switch (*arguments++) {
        case 0:
            mode = 1;
            color = 0;
            break;
        case 1:
            mode = 2;
            color = 0;
            break;
        case 2:
            mode = 1;
            color = 0xFFFF;
            break;
        case 3:
            mode = 2;
            color = 0xFFFF;
            break;
        case 5:
            mode = 1;
        case 4:
            ((FieldManager*)parentProcess)
                ->get_fobj_screen_pos(((FieldManager*)parentProcess)->leader->objectIndex, &x, &y);
            ((FieldManager*)parentProcess)->sub_8027168(mode + 6, arguments[0], x, y - 16);
            return TRUE;
        default:
            mode = arguments[0];
            break;
    }

    ((FieldManager*)parentProcess)->sub_8027030(mode, arguments[0], color, 0xFFFF, 0xFFFF);
    return TRUE;
}

s8 FieldEventScript::sub_80F0AE0(FieldObjectEvent* script, s32* arguments) {
    if (((arguments[0] >> 1) & 1) == 0) {
        ((FieldManager*)parentProcess)->field_F9_2 = arguments[0] & 1;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0B0C(FieldObjectEvent* script, s32* arguments) {
    CommonEvent::setFlag(
        NULL, NULL, stru_83B7108[stru_3000DD0.tileModsIndex].field_0[arguments[0]].field_10_0 + 0x720,
        arguments[1]);
    return TRUE;
}

s8 FieldEventScript::sub_80F0B4C(FieldObjectEvent* script, s32* arguments) {
    if (dword_3000FD0->field_55E_0 || dword_3000FD0->field_55E_13) {
        script->position = script->commandPosition;
        return FALSE;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0B80(FieldObjectEvent* script, s32* arguments) {
    dword_3000FD0->field_55E_13 = 1;
    return TRUE;
}

s8 FieldEventScript::sub_80F0BA4(FieldObjectEvent* script, s32* arguments) {
    ((FieldManager*)parentProcess)->field_304->sub_805C78C(arguments[0], arguments[1]);
    return TRUE;
}

s8 FieldEventScript::sub_80F0BC0(FieldObjectEvent* script, s32* arguments) {
    ((FieldManager*)parentProcess)->field_304->sub_805C7B4(arguments[0]);
    return TRUE;
}

s8 FieldEventScript::sub_80F0BD8(FieldObjectEvent* script, s32* arguments) {
    ((FieldManager*)parentProcess)->field_304->sub_805B490(arguments[0]);
    return FALSE;
}

s8 FieldEventScript::sub_80F0BF0(FieldObjectEvent* script, s32* arguments) {
    ((FieldManager*)parentProcess)->field_304->sub_805B618(arguments[0]);
    return FALSE;
}

s8 FieldEventScript::sub_80F0C08(FieldObject* object, FieldObjectEvent* script) {
    MapEventInfoEntry* entry;
    int i;

    for (entry = dword_3000FD0->field_2A0, i = 0; i < 4; entry++, i++) {
        if (dword_3000FD0->field_55A_9 >> i & 1) {
            if (object != NULL) {
                if (object->objectIndex + 4 == entry->field_1C) {
                    script->position = script->commandPosition;
                    return FALSE;
                }
            } else if (dword_3000FD0->field_548 == entry->field_1C) {
                script->position = script->commandPosition;
                return FALSE;
            }
        }
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0CC4(FieldObjectEvent* script, s32* arguments) {
    int x;
    int y;

    if (arguments[0] == 0) {
        if (arguments[1] & 0x40) {
            arguments[1] = (arguments[1] & 0xF) << 4;
        } else {
            arguments[1] <<= 8;
        }
    }

    ((FieldManager*)parentProcess)
        ->get_fobj_screen_pos(((FieldManager*)parentProcess)->leadingBrother, &x, &y);
    ((FieldManager*)parentProcess)->sub_8028AFC(arguments[0] + 1, 1, x - 120, y - 100, arguments[1]);
    script->flags |= 0x100;
    return FALSE;
}

s8 FieldEventScript::sub_80F0D38(FieldObjectEvent* script, s32* arguments) {
    int layer0Rate = arguments[1];
    int layer1Rate;

    if (layer0Rate & 0x40) {
        layer0Rate &= 0x3F;
        layer0Rate = (u32)layer0Rate >> 2;
    } else {
        layer0Rate = layer0Rate > 1 ? 3 : 0;
    }

    layer1Rate = arguments[2];

    if (layer1Rate & 0x40) {
        layer1Rate &= 0x3F;
        layer1Rate = (u32)layer1Rate >> 2;
    } else {
        layer1Rate = layer1Rate > 1 ? 3 : 0;
    }

    ((FieldManager*)parentProcess)->field_D4->layerScroll =
        0xE000 | (layer0Rate << 8) | (layer1Rate << 6) | (arguments[0] << 3) | arguments[0];
    return FALSE;
}

s8 FieldEventScript::sub_80F0DA0(FieldObjectEvent* script, s32* arguments) {
    if (arguments[0]) {
        arguments[2] <<= 4;
        arguments[3] <<= 4;
    }

    if (((arguments[1] >> 1) & 3) == 1) {
        if (arguments[4] & 0x40) {
            arguments[4] = (arguments[4] & 0xF) << 4;
        } else {
            arguments[4] <<= 8;
        }
    }

    ((FieldManager*)parentProcess)
        ->sub_8028AFC((arguments[1] >> 1) & 3, arguments[1] & 1, arguments[2], arguments[3],
                      arguments[4]);
    script->flags |= 0x100;
    return FALSE;
}

s8 FieldEventScript::sub_80F0E18(FieldObjectEvent* script, s32* arguments) {
    arguments[3] <<= 8;
    arguments[4] <<= 8;
    arguments[5] <<= 8;

    if (arguments[7] == -1) {
        arguments[7] = 0;
    }

    ((FieldManager*)parentProcess)
        ->sub_8027E90(arguments[0], arguments[1] & 1, arguments[2], arguments[3], arguments[4],
                      arguments[5], 0, arguments[7], arguments[6], (arguments[1] >> 1) & 1);
    return FALSE;
}

s8 FieldEventScript::sub_80F0E80(FieldObjectEvent* script, s32* arguments) {
    arguments[3] <<= 12;
    arguments[4] <<= 12;
    arguments[5] = (arguments[5] << 11) / 5;

    if (arguments[7] == -1) {
        arguments[7] = 0;
    }

    ((FieldManager*)parentProcess)
        ->sub_8027E90(arguments[0], arguments[1] & 1, arguments[2], arguments[3], arguments[4],
                      arguments[5], 0, arguments[7], arguments[6], (arguments[1] >> 1) & 1);
    return FALSE;
}

s8 FieldEventScript::sub_80F0EEC(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (*arguments++) {
        object = ((FieldMonster*)object)->field_344;
    }

    if (*arguments & 1) {
        arguments[1] <<= 4;
        arguments[2] <<= 4;
        arguments[3] <<= 4;
    }

    switch (*arguments++) {
        case 0:
        case 1:
            object->field_2BC = *arguments++;
            object->field_2C0 = *arguments++;
            object->field_2C8 = *arguments;
            break;
        case 2:
        case 3:
            object->field_2CC = *arguments++;
            object->field_2D0 = *arguments;
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F0F60(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObjectEventA8::Parameters* parameters;
    s16 scale;

    if (*arguments & 2) {
        object = ((FieldMonster*)object)->field_344;
    }

    scale = *arguments++ & 1 ? 16 : 1;
    parameters = &object->script.field_A8.parameters;
    parameters->field_30 = *arguments++ * scale;
    parameters->field_32 = *arguments * scale;
    return TRUE;
}

s8 FieldEventScript::sub_80F0FA0(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    switch (arguments[0]) {
        case 6:
            object->sub_8047994();
            // fallthrough
        case 2:
            object->sub_80479A8();
            break;
        case 4:
            object->sub_8047994();
            break;
        case 16:
            object->sub_8047958();
            break;
        case 7:
            if (!object->sub_8047A1C()) {
                break;
            }
            // fallthrough
        case 3:
            if (object->sub_8047A3C()) {
                script->position = script->commandPosition;
                return FALSE;
            }
            break;
        case 5:
            if (object->sub_8047A1C()) {
                script->position = script->commandPosition;
                return FALSE;
            }
            break;
        case 17:
            if (object->sub_80479BC()) {
                script->position = script->commandPosition;
                return FALSE;
            }
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F1054(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    object->sub_8047A5C(((arguments[0] >> 1) & 1) + 1, arguments[1], arguments[0] & 1 ? -1 : 1,
                        arguments[2]);
    return TRUE;
}

s8 FieldEventScript::sub_80F1088(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (arguments[0] & 4) {
        object->sub_8046A90(((arguments[0] >> 1) & 1) + 1, arguments[0] & 1, arguments[1],
                            arguments[2]);
    }

    if (arguments[0] & 8) {
        object->sub_8046B30(((arguments[0] >> 1) & 1) + 1, arguments[0] & 1, arguments[1],
                            arguments[2]);
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F10E0(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + *arguments++);

    if ((object->airFrames >= 0) == *arguments++) {
        script->position = (u8*)*arguments;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F110C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if ((object->airFrames >= 0) == *arguments++) {
        script->position = (u8*)*arguments;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F112C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    int type = *arguments++;

    if (!(type & 2)) {
        object->sub_8047B08(type, *arguments);
        script->flags |= 0x42;
    } else if (type == 2) {
        object->sub_8047B5C(*arguments);
    } else {
        object->sub_8046A10();
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F1170(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObject* target = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    if (object->sub_8045A94(2, 0, (target->x >> 8) + arguments[1], (target->y >> 8) + arguments[2],
                            (target->z >> 8) + arguments[3], 1)) {
        script_enable_flag_2(object, script, NULL);
        return FALSE;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F11D0(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObject* target = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_8047F60(target->x, target->y, target->z + target->height, 1, 0);

    if (((FieldManager*)parentProcess)->field_F8_6
        && ((FieldManager*)parentProcess)->field_FA_5 == object->objectIndex) {
        ((FieldManager*)parentProcess)->sub_80284B0(((FieldManager*)parentProcess)->field_FA_5, 0);
    }

    return FALSE;
}

s8 FieldEventScript::sub_80F1230(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    bool isFollowed;

    if (arguments[0]) {
        arguments[1] <<= 4;
        arguments[2] <<= 4;
        arguments[3] <<= 4;

        if ((arguments[0] & 0xF) == 0) {
            arguments[1] += 8;
            arguments[2] += 8;
        }
    }

    object->sub_8047F60(arguments[1] << 8, arguments[2] << 8, arguments[3] << 8, arguments[5],
                        arguments[6]);
    isFollowed = ((FieldManager*)parentProcess)->field_F8_6
                 && ((FieldManager*)parentProcess)->field_FA_5 == object->objectIndex;

    if (isFollowed & arguments[5]) {
        ((FieldManager*)parentProcess)->sub_80284B0(object->objectIndex, 0);
    }

    return FALSE;
}

s8 FieldEventScript::sub_80F12C8(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    FieldObject* target = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    if (object->sub_8045A94(1, 0, target->x >> 8, target->y >> 8, target->z >> 8, 0)) {
        script_enable_flag_2(object, script, NULL);
        return FALSE;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F131C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    int x;
    int y;
    int z;
    int mode;

    sub_80EA6D4(arguments, &x, &y, &z);
    arguments += 3;
    mode = *arguments++;

    if ((mode & 3) == 1) {
        if (*arguments & 0x40) {
            *arguments = (*arguments & 0xF) << 4;
        } else {
            *arguments <<= 8;
        }

        if (*arguments) {
            object->sub_804794C(*arguments);
        }
    }

    object->sub_8045A94(mode & 3, 1, x, y, z, *arguments);
    script_enable_flag_2(object, script, NULL);
    return FALSE;
}

s8 FieldEventScript::sub_80F13A4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (arguments[0]) {
        arguments[2] <<= 4;
        arguments[3] <<= 4;
        arguments[4] <<= 4;
    }

    if (((arguments[1] >> 1) & 3) == 1) {
        if (arguments[5] & 0x40) {
            arguments[5] = (arguments[5] & 0xF) << 4;
        } else {
            arguments[5] <<= 8;
        }

        if (arguments[5]) {
            object->sub_804794C(arguments[5]);
        }
    }

    if (object->sub_8045A94((arguments[1] >> 1) & 3, arguments[1] & 1, arguments[2], arguments[3],
                            arguments[4], arguments[5])) {
        script_enable_flag_2(object, script, NULL);
        return FALSE;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F143C(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + *arguments++);

    switch (*arguments) {
        case 0:
            object->sub_8047D84(1);
            break;
        case 1:
            object->sub_8047D64();
            break;
        case 2:
            object->sub_8047D44();
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F1478(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + *arguments++);

    object->sub_8047E50(*arguments);
    return TRUE;
}

s8 FieldEventScript::sub_80F1490(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    switch (arguments[0]) {
        case 0:
            object->sub_8047D84(1);
            break;
        case 1:
            object->sub_8047D64();
            break;
        case 2:
            object->sub_8047D44();
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F14C4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    object->sub_8047E50(arguments[0]);
    return TRUE;
}

u8 FieldEventScript::sub_80F14D4(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_8047364(1);
    object->sub_8047258(arguments[3]);
    object->sub_8047154(arguments[1], 0);

    if (arguments[3]) {
        object->field_214_8 = 0;
    } else {
        object->field_214_7 = 0;
    }

    object->script.flags |= 0x200;
    return sub_80EA60C(&object->script, object->sprite, arguments[3], arguments[2]);
}

u8 FieldEventScript::sub_80F155C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    object->sub_8047364(1);
    object->sub_8047258(arguments[2]);
    object->sub_8047154(arguments[0], 0);

    if (arguments[2]) {
        object->field_214_8 = 0;
    } else {
        object->field_214_7 = 0;
    }

    script->flags |= 0x200;
    return sub_80EA60C(script, object->sprite, arguments[2], arguments[1]);
}

s8 FieldEventScript::sub_80F15DC(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_8047364(0);
    object->sub_8047258(0);
    object->sub_8047154(arguments[1], arguments[2]);
    object->field_214_7 = 0;
    object->sprite->animationEndAction = ANIMATION_END_LOOP;
    object->sprite->hFlip ^= arguments[3];
    return TRUE;
}

u8 FieldEventScript::sub_80F1648(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_8047364(1);
    object->sub_8047258(arguments[3]);
    object->sub_8047154(arguments[1], 0);

    if (arguments[3]) {
        object->field_214_8 = 0;
    } else {
        object->field_214_7 = 0;
    }

    return sub_80EA60C(&object->script, object->sprite, arguments[3], arguments[2]);
}

s8 FieldEventScript::sub_80F16C0(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_8047364(0);
    object->sub_8047258(0);
    object->method18(arguments[1]);
    object->sub_8047154(arguments[2], arguments[3]);
    object->sprite->animationEndAction = ANIMATION_END_LOOP;
    object->sprite->hFlip ^= arguments[4];
    return TRUE;
}

u8 FieldEventScript::sub_80F1738(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_8047364(1);
    object->sub_8047258(0);

    if (arguments[4]) {
        object->method19(arguments[1]);
    } else {
        object->method18(arguments[1]);
    }

    object->sub_8047154(arguments[2], 0);
    return sub_80EA60C(&object->script, object->sprite, arguments[4], arguments[3]);
}

s8 FieldEventScript::script_cmd_80F17C4(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + *arguments++);

    object->sub_8047364(*arguments);
    return TRUE;
}

s8 FieldEventScript::sub_80F17DC(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[0]);

    object->sub_80473DC();
    return TRUE;
}

s8 FieldEventScript::sub_80F17F4(FieldObjectEvent* script, s32* arguments) {
    int brother;

    if (arguments[0] != 0xFF) {
        if (((FieldManager*)parentProcess)->leadingBrother != arguments[0]) {
            if (((FieldManager*)parentProcess)->brothersTogether) {
                ((FieldManager*)parentProcess)->sub_802E854(arguments[1]);
            } else {
                ((FieldManager*)parentProcess)->sub_802EC64(arguments[1]);
            }
        }

        brother = arguments[0];
        ((FieldManager*)parentProcess)->sub_8029830();
    } else {
        brother = 0xFF;
        ((FieldManager*)parentProcess)->sub_8029804();
    }

    dword_3000FD0->engineRegisters[30] = brother;
    return FALSE;
}

s8 FieldEventScript::sub_80F1858(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    object->sub_8047364(0);

    if (arguments[0] == 0xFF) {
        arguments[0] = object->sprite->animation;
    }

    object->sub_8047258(0);
    object->sub_8047154(arguments[0], arguments[1]);
    object->field_214_7 = 0;
    object->sprite->hFlip ^= arguments[2];
    return TRUE;
}

u8 FieldEventScript::sub_80F18C4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    object->sub_8047364(1);
    object->sub_8047258(arguments[2]);
    object->sub_8047154(arguments[0], 0);

    if (arguments[2]) {
        object->field_214_8 = 0;
    } else {
        object->field_214_7 = 0;
    }

    return sub_80EA60C(script, object->sprite, arguments[2], arguments[1]);
}

s8 FieldEventScript::sub_80F1934(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    object->sub_8047364(0);
    object->sub_8047258(0);
    object->method18(arguments[0]);
    object->sub_8047154(arguments[1], arguments[2]);
    object->sprite->hFlip ^= arguments[3];
    return TRUE;
}

u8 FieldEventScript::sub_80F1998(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    object->sub_8047364(1);
    object->sub_8047258(arguments[3]);

    if (arguments[3]) {
        object->method19(arguments[0]);
    } else {
        object->method18(arguments[0]);
    }

    object->sub_8047154(arguments[1], 0);
    return sub_80EA60C(script, object->sprite, arguments[3], arguments[2]);
}

s8 FieldEventScript::sub_80F1A1C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    switch (arguments[0]) {
        case 0:
            ((FieldBlock*)object)->setEmpty();
            break;
        case 1:
            ((FieldBlock*)object)->reset();
            break;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F1A3C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (*arguments != 0x3F) {
        object = *(((FieldManager*)parentProcess)->objects + *arguments++);
    } else {
        arguments++;
    }

    object->sprite->hFlip ^= *arguments;
    return TRUE;
}

s8 FieldEventScript::sub_80F1A7C(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (*arguments != 0x3F) {
        object = *(((FieldManager*)parentProcess)->objects + *arguments++);
    } else {
        arguments++;
    }

    object->sub_80475A0(*arguments);
    return TRUE;
}

s8 FieldEventScript::sub_80F1AA4(FieldObject* object, FieldObjectEvent* script, s32* arguments) {
    if (*arguments++) {
        object->field_2B6_7 = *arguments;
    } else {
        object->field_2B6_6 = *arguments;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F1AE4(FieldObjectEvent* script, s32* arguments) {
    script->position = (u8*)arguments[0];
    return TRUE;
}

s8 FieldEventScript::sub_80F1AEC(FieldObjectEvent* script, s32* arguments) {
    if (dword_3000FD0->field_54C == *arguments++) {
        script->position = (u8*)*arguments;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F1B14(FieldObjectEvent* script, s32* arguments, u32* engineRegisters) {
    EventThread* thread;

    switch (arguments[1]) {
        case 0:
            thread = &dword_3000FD0->scripts[0];
            break;
        case 1:
            thread = &dword_3000FD0->scripts[3];
            break;
        case 2:
            thread = &dword_3000FD0->scripts[1];
            break;
        case 3:
            thread = &dword_3000FD0->scripts[2];
            break;
    }

    CommonEvent::setVariable(engineRegisters, script->registers,
                             CommonEvent::instance->fieldEngineFlags, NULL, arguments[0],
                             thread->flags & 1);
    return TRUE;
}

s8 FieldEventScript::sub_80F1BA4(FieldObjectEvent* script, s32* arguments) {
    EventThread* thread;

    switch (*arguments++) {
        case 0:
            thread = &dword_3000FD0->scripts[0];
            break;
        case 1:
            thread = &dword_3000FD0->scripts[3];
            break;
        case 2:
            thread = &dword_3000FD0->scripts[1];
            break;
        case 3:
            thread = &dword_3000FD0->scripts[2];
            break;
    }

    if (thread->flags & 1) {
        script->position = (u8*)*arguments;
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F1C0C(FieldObjectEvent* script, s32* arguments) {
    dword_3000FD0->field_55A_0 = arguments[0];
    return TRUE;
}

s8 FieldEventScript::sub_80F1C34(FieldObjectEvent* script, s32* arguments) {
    FieldObject** object = ((FieldManager*)parentProcess)->objects + arguments[0];
    FieldObjectEvent* target = &(*object)->script;

    if (target->flags & 2) {
        (*object)->sub_8046980();
    }

    if (target->flags & 0x40) {
        (*object)->sub_8046A10();
    }

    target->flags = 0;
    target->position = target->endPosition;
    target->returnPosition = NULL;
    return TRUE;
}

s8 FieldEventScript::sub_80F1C7C(FieldObject* object, FieldObjectEvent* script, s32* arguments,
                                 u8 index, s16 count) {
    FieldObject** objects = ((FieldManager*)parentProcess)->objects;
    s16 i;

    if (object != NULL) {
        index = object->objectIndex + 4;
    }

    if (arguments[0] == 0) {
        objects += arguments[1];
        count = 1;
    }

    for (i = count; i > 0; i--, objects++) {
        FieldObjectEvent* target = &(*objects)->script;

        if (target->flags & 1 && target->parentIndex == index) {
            script->position = script->commandPosition;
            return FALSE;
        }
    }

    return TRUE;
}

s8 FieldEventScript::sub_80F1CF8(FieldObjectEvent* script, s32* arguments) {
    FieldObject* object = *(((FieldManager*)parentProcess)->objects + arguments[1]);

    switch (arguments[0]) {
        case 0:
            object->script.flags |= 4;
            break;
        case 1:
            object->script.flags &= ~4;
            break;
    }

    return TRUE;
}
