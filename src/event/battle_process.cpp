#include "global.h"
#include "common.h"
#include "gba/io_reg.h"
#include "gba/macro.h"
#include "gba/syscall.h"
#include "field/field.h"
#include "event/battle_ai_1.h"
#include "event/battle_process.h"
#include "event/event.h"
#include "menu/save.h"
#include "main.h"
#include "music_player.h"
#include "process.h"
#include "random.h"
#include "sprite.h"
#include "heap.h"

struct StrucFC91C {
    u8 pad_0[0x4];
    u32 field_4;
};

extern void (*dword_3000FE0)(void);

extern BattleEncounterData stru_850300C[];
extern u8 byte_8200205[];

extern "C" {
void sub_810CDB4(void);
void sub_807C298(struct BattleActor* actor);
void sub_80802DC(void);
void sub_8082B20(void*);
void sub_808539C(void*);
void sub_807A698(void);
void sub_807FFFC(void*);
void sub_807AF64(void);
void sub_807C3E8(void);
void sub_8109C08(void);
void sub_8107380(void);
u16* sub_807C6D0(void*);
void sub_807AD2C(void);
void sub_807E084(void);
void sub_8082584(u8);
void sub_8199470(u8*);
u8 sub_80E3CF4(void*);
void sub_80E2EDC(void*, int);
void sub_80854F8(void*, int);
void sub_8082D60(void*, int);

void btl_80FC438(void);
void btl_80FC5C0(void);
void btl_80FC8A4(void);

void sub_80FC198(void) {
    SaveSlot* slot = &gSaveData->slots[stru_3000D40.slot];

    DmaCopy32(3, slot->data.savedFlags, CommonEvent::instance->savedFlags, 0x36C);
    CpuSet(slot->data.variables, CommonEvent::instance->halfwordVariables,
           sizeof(slot->data.variables) / 2);
}

void sub_80FC1F8(void) {
    SaveSlot* slot = &gSaveData->slots[stru_3000D40.slot];

    DmaCopy32(3, CommonEvent::instance->savedFlags, slot->data.savedFlags, 0x36C);
    CpuSet(CommonEvent::instance->halfwordVariables, slot->data.variables,
           sizeof(slot->data.variables) / 2);
}

} // extern "C"

BattleProcess::BattleProcess(u8 priority, char* label, BattleParameters* parameters)
    : Process(priority, label) {
    dword_3000FDC = (struc_3000FDC*)parameters;
    init_genrand(gGameState.random, gGameState.randomSeed);
    gGameState.enabledKeys = 0x3FF;
    gGameState.field_78_10 = 0;
    gGameState.field_78_12 = 0;
    gGameState.field_78_13 = 0;
    gGameState.input.repeatDelay = 10;
    gGameState.input.repeatInterval = 8;
    dword_3000FE0 = btl_80FC438;
    if (parameters->field_2 <= 0) {
        parameters->field_2 = stru_850300C[parameters->encounter].field_3;
        if (parameters->field_2 <= 0) {
            parameters->field_2 = byte_8200205[((FieldManager*)parentProcess)->roomId];
        }
    }
}

BattleProcess::~BattleProcess() {
    gGameState.input.repeatDelay = 10;
    gGameState.input.repeatInterval = 2;
    if (dword_3000FD8 != NULL) {
        sub_810CDB4();
        runtime_install_interrupt_callback(2, (void (*)(void))dword_3000FD8->field_25C);
        {
            BattleActor* actor = (BattleActor*)dword_3000FD8->field_78;

            while (actor != NULL) {
                sub_807C298(actor);
                actor = (BattleActor*)actor->field_0;
            }
        }
        delete dword_3000FD8->script;
        if (dword_3000FD8->map != NULL) {
            sub_8082D60(dword_3000FD8->map, 3);
        }
        if (dword_3000FD8->field_248 != NULL) {
            sub_81166AC((struct Process*)dword_3000FD8->field_248, 3);
        }
        if (dword_3000FD8->field_250 != NULL) {
            sub_80854F8(dword_3000FD8->field_250, 3);
        }
        if (dword_3000FD8->field_2F0 != NULL) {
            sub_80E2EDC(dword_3000FD8->field_2F0, 3);
        }
        {
            u16* words = (u16*)0x02000010;

            *words++ = 0;
            *words++ = 0;
            *words++ = 0;
            *words++ = 0;
            *words++ = 0;
            *words++ = 0;
            *words++ = 0;
            *words++ = 0;
        }
        heap_free(dword_3000FD8);
        dword_3000FD8 = NULL;
        sprite_context_release();
    }
    if (dword_3000FDC != NULL) {
        heap_free(dword_3000FDC);
        dword_3000FDC = NULL;
    }
    parentProcess->enable();
    gGameState.field_78_14 = 0;
}

extern "C" {

void btl_80FC438(void) {
    dword_3000FD8 =
        (struc_3000FD8*)heap_alloc(0, sizeof(struc_3000FD8), (char*)0x82001F8);
    dword_3001034(0, dword_3000FD8, sizeof(struc_3000FD8));
    dword_3000FD8->field_2D8 = (struc_3000FD8_2D8*)dword_3000FDC;
    dword_3000FDC = (struc_3000FDC*)heap_alloc(1, 0x8E5C, (char*)0x8200200);
    dword_3001034(0, dword_3000FDC, 0x8E5C);
    dword_3000FD8->field_2D8->field_6 = 0xFFFE;
    dword_3000FD8->field_1F0 = (void*)((u32)&dword_3000FDC->field_3AF0[0x199F] & -32);
    {
        int i;

        for (i = 0; i < BATTLE_ACTOR_COUNT; i++) {
            dword_3000FD8->actors[i] = &((BattleActor*)dword_3000FDC)[i];
        }
    }
    dword_3000FD8->field_24 = sub_80802DC;
    dword_3000FE0 = btl_80FC8A4;
    {
        struc_3000FD8_2D8* header = dword_3000FD8->field_2D8;

        dword_3000FD8->encounterIndex = header->field_0;
        dword_3000FD8->field_2B9 = header->field_5_2;
        dword_3000FD8->field_2B8 = header->field_2;
        dword_3000FD8->field_2BA = header->field_4;
        dword_3000FD8->field_2BE_0 = header->field_5_4;
    }
    sprite_context_init(1024, 0, 0, 170);
    gSpriteContext.field_0_0 = 1;
    gSpriteContext.field_0_1 = 1;
}

void btl_80FC5C0(void) {
    u8 flag;

    sub_8199470(&flag);
    sub_8018818();
    gGameState.field_78_14 = 1;
    if ((gGameState.rawInput.pressed & dword_3000FD8->field_2B4) != 0) {
        MusicPlayerPlaySfx(0x15F, -1);
    }
    if ((dword_3000FD8->field_2C1_3 == 0) && (gGameState.rawInput.pressed & 0xC) != 0) {
        MusicPlayerPlaySfx(0x15F, -1);
    }
    dword_3000FD8->field_7_0 = 0x1F;
    if (gGameState.field_884 != 0 && dword_3000FD8->field_10 != 0) {
        dword_3000FD8->field_10--;
        if (dword_3000FD8->field_10 == 0) {
            gGameState.field_888_4 = 0;
        } else if (gGameState.field_888_4) {
            return;
        }
    }
    if (dword_3000FD8->map != NULL) {
        sub_8082B20(dword_3000FD8->map);
    }
    if (dword_3000FD8->field_250 != NULL) {
        sub_808539C(dword_3000FD8->field_250);
    }
    sub_807A698();
    sub_807FFFC(&dword_3000FD8->field_40);
    sub_807AF64();
    sprites_draw();
    sub_807FFFC(&dword_3000FD8->field_44);
    sub_807FFFC(&dword_3000FD8->field_48);
    sub_807C3E8();
    if (dword_3000D74->field_2 != 0) {
        gOamNodesSort(dword_3000D74->oamNodes, dword_3000D74->field_38);
    }
    sub_8109C08();
    sub_8107380();
    if (dword_3000D74->field_2 != 0) {
        OamNode* previous = dword_3000D74->field_38->previous;

        previous->next = NULL;
        gGameState.oamCursor = gOamNodesCopy(gSpriteContext.oamNodes, gGameState.oamCursor);
        previous->next = dword_3000D74->field_38;
    }
    gGameState.oamCursor = sub_807C6D0(gGameState.oamCursor);
    sprites_update();
    sub_807AD2C();
    if (dword_3000FD8->field_2F8 == 0) {
        {
            u8 bit = gGameState.input.pressed & 1;

            dword_3000FD8->field_2BE_6 = bit;
            dword_3000FD8->field_2BE_7 = (gGameState.input.pressed >> 1) & 1;
        }
        if ((s16)dword_3000FD8->currentActor->field_EC == -2) {
            u8 temp = dword_3000FD8->field_2BE_6;

            dword_3000FD8->field_2BE_6 = dword_3000FD8->field_2BE_7;
            dword_3000FD8->field_2BE_7 = temp;
        }
        {
            BattleActor** actor = dword_3000FD8->actors;
            int i;

            for (i = 0; i < BATTLE_ACTOR_COUNT; i++) {
                if (actor[i] != NULL && actor[i]->battler.sprite != NULL) {
                    actor[i]->battler.sprite->field_A = 256;
                }
            }
        }
        ((void (*)(void*))dword_3000FD8->field_24)(&dword_3000FD8->field_20);
        sub_807E084();
        dword_3000FD8->field_2B0++;
    }
    sub_807FFFC(&dword_3000FD8->field_4C);
    sub_8082584(flag);
    if (dword_3000FD8->field_24 == NULL) {
        runtime_install_interrupt_callback(3, NULL);
        dword_3000FE0 = NULL;
    }
}

void btl_80FC8A4(void) {
    u8 flag;

    sub_8199470(&flag);
    ((void (*)(void*))dword_3000FD8->field_24)(&dword_3000FD8->field_20);
    sub_807FFFC(&dword_3000FD8->field_4C);
    sub_8082584(flag);
    if (dword_3000FD8->map != NULL) {
        dword_3000FE0 = btl_80FC5C0;
    }
}

} // extern "C"

void BattleProcess::update() {
    dword_3000FE0();
    if (dword_3000FE0 == NULL) {
        delete this;
    }
}

extern "C" {

// State handler: waits for sub_80E3CF4, then starts the battle music.
void sub_80FC91C(StrucFC91C* state) {
    if (sub_80E3CF4(state) != 0) {
        return;
    }
    if (dword_3000FD8->field_2D8->field_3 > 0) {
        MusicPlayerPlayBgm(1, dword_3000FD8->field_2D8->field_3, -1);
    } else if (dword_3000FD8->field_2D8->field_3 == -1
               || ((u8)(dword_3000FD8->field_2D8->field_3 + 3) <= 1
                   && MusicPlayerGetBgmSongId(1) != 10)) {
        MusicPlayerPlayBgm(1, 10, -1);
    } else if (dword_3000FD8->field_2D8->field_3 == 0) {
        MusicPlayerStopBgm(1);
    }
    state->field_4 = 0;
}

} // extern "C"
