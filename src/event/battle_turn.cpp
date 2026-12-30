#include "global.h"
#include "common.h"
#include "random.h"
#include "game_boy_player.h"
#include "sprite.h"
#include "music_player.h"
#include "event/battle_ai_1.h"
#include "event/battle_ai_2.h"
#include "event/battle_ai_4.h"

// State of the battle turn functions in this file.
struct BattleStateHandler {
    void* field_0;
    void (*field_4)(BattleStateHandler* handler); // Current function
    void (*field_8)(BattleStateHandler* handler); // Function to run next
    u8 pad_C[4];
    u16 field_10; // Timer
    s16 field_12; // HP to restore
    s16 field_14; // BP to restore
    u8 pad_16[2];
    s16 field_18; // 1: restore field_12, 2: restore field_14
};

extern "C" {
void nullsub_4(void);
void sub_807CFB8(s32, s32, s32, s32, u32);
void sub_807D77C(Battler*);
void sub_807F47C(Battler* battler);
void sub_80813A0(void);
void sub_8082994(void);
s32 sub_8082B00(void);
void sub_8083C74(void);
s32 sub_8083E78(BattleActor* actor);
void sub_80844C4(void* arg);
void sub_8087318(Battler* battler, int, int);
u8 sub_8087CE4(Battler*);
void sub_808842C(Battler*, s32, s32);
void sub_808843C(Battler*, s32, s32, s32, s32);
u8 sub_80E3CF4(void* handler);
void sub_80FC9A4(BattleStateHandler* handler);
void sub_80FCB9C(BattleStateHandler* handler);
void sub_80FCC78(BattleStateHandler* handler);
void sub_80FCD68(BattleStateHandler* handler);
void sub_80FD09C(BattleStateHandler* handler);
void sub_80FD1AC(BattleStateHandler* handler);
void sub_80FD244(BattleStateHandler* handler);
void sub_80FD39C(BattleStateHandler* handler);
void sub_80FD44C(BattleStateHandler* handler);
void sub_80FD6D4(BattleStateHandler* handler);
void sub_80FD828(BattleStateHandler* handler);
void sub_80FD8BC(BattleStateHandler* handler);
void sub_80FD960(BattleStateHandler* handler);
void sub_80FDA34(BattleStateHandler* handler);
void sub_80FDAFC(BattleStateHandler* handler);
void sub_80FDBB0(BattleStateHandler* handler);
void sub_80FDC3C(BattleStateHandler* handler);
void sub_8101470(BattleStateHandler* handler);
void sub_8106F34(BattleStateHandler* handler);
void sub_8106F8C(BattleStateHandler* handler);
void sub_8106FFC(BattleStateHandler* handler);
void sub_8107040(BattleStateHandler* handler);
void sub_810707C(BattleStateHandler* handler);
void sub_81070B8(BattleStateHandler* handler);
void sub_8107118(BattleStateHandler* handler);
void sub_81071B8(BattleStateHandler* handler);
void sub_81083EC(BattleActor* actor, int);
void sub_81084B4(BattleActor* actor, int);
void sub_8108928(BattleActor* actor);
void sub_81089A4(BattleActor*);
void sub_8108CD0(BattleActor*);
void sub_810C950(void);
void sub_810DEB8(Battler*);

void sub_80FC9A4(BattleStateHandler* handler) {
    int count;
    u8* items;
    u8* held;
    BattleActor* brother;

    startGameBoyPlayerSerial();
    for (int i = 0; i < 8; i++) {
        BattleActor* actor = dword_3000FD8->actors[i];

        if (actor->hp != 0) {
            actor->battler.field_38 = actor->battler.position.x = actor->homeX;
            actor->battler.field_3C = actor->battler.position.y = actor->homeY;
            actor->battler.field_40 = actor->battler.position.z = actor->homeZ;
        }
        actor->field_10E = 0;
    }
    if (dword_3000FD8->brothers[1] != NULL) {
        brother = dword_3000FD8->brothers[1];
        if (brother->field_12B == 8) {
            sub_810857C(brother, 384, 200);
        }
        if (brother->field_12C == 22) {
            sub_81086B4(brother, 384, 200);
        }
        dword_3000FD8->field_2C0_bits.field_2C0_6 =
            brother->field_12C == 12 ? 1 : brother->field_12C == 13 ? 2 : 0;
    }
    brother = dword_3000FD8->brothers[0];
    if (brother->field_12B == 8) {
        sub_810857C(brother, 384, 200);
    }
    if (brother->field_12C == 22) {
        sub_81086B4(brother, 384, 200);
    }
    count = 0;
    items = dword_3000FD8->items;
    held = dword_3000FF4->field_8A;
    for (int i = 0; i < 18; i++) {
        if (held[i] != 0xFF && held[i] != 0) {
            items[count++] = i;
        }
    }
    dword_3000FD8->itemCount = count;
    dword_3000FD8->field_2BB = 1;
    handler->field_4 = sub_80FCB9C;
}

void sub_80FCB9C(BattleStateHandler* handler) {
    u8 result = sub_80E3CF4(handler);
    if (result == 0) {
        sub_80844C4(dword_3000FD8->field_250);
        sub_8105790(0);
        for (int i = 0; i < 3; i++) {
            dword_3000FD8->field_34A[i * 2] = 0xFF;
        }
        dword_3000FD8->field_350 = 0x80;
        for (int i = 0; i < 3; i++) {
            dword_3000FD8->field_34A[i * 2 + 1] = 0xFF;
        }
        dword_3000FD8->field_351 = 0x80;
        // Possible fake match: with dword_3001034 the pointer is loaded before the second loop
        (*(void (**)(int, void*, int))0x03001034)(0x33333333, (void*)0x6017600, 512);
        dword_3000FD8->field_A_0 = 2;
        sub_80F75D8(1);
        dword_3000FD8->field_2D8->field_A = result;
        handler->field_4 = sub_80FCC78;
    }
}

static inline void resetBattleActorSprite(BattleActor* actor) {
    sub_807F47C(&actor->battler);
    actor->battler.field_AE = 0;
    actor->battler.field_B0 = 0;
    actor->battler.field_B2 = 0;
    actor->battler.field_76_7 = 0;
    actor->battler.paused = 0;
    actor->battler.field_6C = 0;
    actor->battler.field_68 = NULL;
    actor->battler.field_54 = 0;
}

void sub_80FCC78(BattleStateHandler* handler) {
    for (int i = 0; i < 8; i++) {
        BattleActor* actor = dword_3000FD8->actors[i];
        if (actor->battler.field_68 != NULL) {
            actor->battler.field_68(&actor->battler);
        }
        if (actor->battler.sprite != NULL) {
            resetBattleActorSprite(actor);
        }
    }
    sub_8082994();
    handler->field_4 = (dword_3000FD8->field_4 == 0 || dword_3000FD8->field_5 == 0)
        ? sub_8101470
        : sub_80FCD68;
}

void sub_80FCD68(BattleStateHandler* handler) {
    BattleActor* best = NULL;
    s32 bestValue = 0;
    int count = 0;
    bool flag = false;
    BattleActor* actor;

    if (dword_3000FD8->field_2C0_bits.field_2C0_6) {
        actor = dword_3000FD8->brothers[0];
        flag = false;
        if (actor->battler.field_76_1 == 1
            && ~(actor->status & 0x300)
            && !dword_3000FD8->brothers[1]->field_110_bits.field_110_7) {
            flag = true;
        }
    }
    for (int i = 0; i < 8; i++) {
        actor = dword_3000FD8->actors[i];

        if ((actor->battler.field_76_1 == 1 || actor->battler.field_76_1 == 2)
            && !actor->field_110_bits.field_110_7
            && (actor->field_EC != -2 || !flag
                || dword_3000FD8->brothers[0]->field_110_bits.field_110_7)) {
            s32 value;

            if (actor->field_12C != 14) {
                value = actor->field_106 * actor->field_11C / 256;
            } else {
                value = 0x7FFFFFFF;
            }
            // Possible fake match: count is set inside the condition
            if ((value == bestValue && sub_81368C4(++count) == 0)
                || (value > bestValue && (count = 1))) {
                best = actor;
                bestValue = value;
            }
        }
    }
    if (best == NULL) {
        for (int i = 0; i < 8; i++) {
            actor = dword_3000FD8->actors[i];

            if (actor->battler.field_76_1 != 3) {
                actor->field_110_bits.field_110_7 = 0;
            }
        }
        dword_3000FD8->field_2BB++;
        return;
    }
    if (flag) {
        BattleActor* brother = dword_3000FD8->brothers[1];

        if (brother->battler.field_76_1 == 1) {
            switch (dword_3000FD8->field_2C0_bits.field_2C0_6) {
                case 1:
                    if (dword_3000FD8->brothers[0]->field_110_bits.field_110_7) {
                        best = brother;
                    }
                    break;
                case 2:
                    if (best->field_EC == -1) {
                        best = brother;
                    }
                    break;
            }
        }
    }
    if (best->field_12C == 21) {
        switch (sub_81368C4(3)) {
            case 0:
                best->status &= 0xF3FF;
                break;
            case 1:
                sub_81084B4(best, 200);
                break;
            case 2:
                sub_81083EC(best, 200);
                break;
        }
        best->field_120 &= 0xFFFC7FFF;
    }
    dword_3000FD8->currentActor = best;
    best->field_110_bits.field_110_7 = 1;
    best->field_10E++;
    handler->field_4 = sub_80FD09C;
    sub_810CBC8();
    handler->field_18 = 0;
    if (best->field_EC < 0) {
        sub_810C950();
        if (best->field_12C == 11) {
            handler->field_18 = 1;
        }
        if (best->field_12B == 3) {
            handler->field_18 |= 2;
        }
    }
}

void sub_80FD09C(BattleStateHandler* handler) {
    BattleActor* actor = dword_3000FD8->currentActor;
    sub_80813A0();
    handler->field_4 = handler->field_18 != 0 ? sub_80FD1AC : sub_80FD39C;
    actor->field_120_bits.field_122_5 = 0;
    if (actor->status & 0x100) {
        s32 value = actor->field_120_bits.field_121_4 - 1;
        actor->field_120_bits.field_121_4 = value;
        if ((value & 7) == 0) {
            sub_8108928(actor);
            dword_3000FDC->field_8E58 = handler->field_4;
            handler->field_4 = sub_810707C;
        }
    } else if (actor->status & 0x200) {
        s32 value = actor->field_120_bits.field_121_4 - 1;
        actor->field_120_bits.field_121_4 = value;
        if ((value & 7) == 0) {
            sub_8087318(&actor->battler, 16, 1280);
            dword_3000FDC->field_8E58 = handler->field_4;
            handler->field_4 = sub_8107040;
            actor->status &= 0xFCFF;
        }
    }
}

void sub_80FD1AC(BattleStateHandler* handler) {
    BattleActor* actor = dword_3000FD8->currentActor;
    if (actor->field_EC < 0 && dword_3000FD8->field_C_7) {
        if (((dword_3000FD8->brothers[0]->status
              | dword_3000FD8->brothers[1]->status) & 0x100) == 0) {
            dword_3000FDC->field_8E58 = handler->field_4;
            handler->field_4 = sub_80FDA34;
            return;
        }
    }
    handler->field_12 = 2;
    handler->field_14 = 2;
    handler->field_4 = sub_81071B8;
    dword_3000FDC->field_8E58 = sub_80FD39C;
    sub_81071B8(handler);
}

void sub_80FD244(BattleStateHandler* handler) {
    if (dword_3000FD8->field_40 == 0) {
        BattleActor* actor = dword_3000FD8->currentActor;
        Battler* battler = &actor->battler;
        switch (handler->field_18) {
            case 1:
                sub_807CFB8(handler->field_12, battler->field_38 / 256,
                            battler->field_3C / 256, sub_8083E78(actor), 1);
                break;
            case 2:
                sub_807CFB8(handler->field_14, battler->field_38 / 256,
                            battler->field_3C / 256, sub_8083E78(actor), 1);
                break;
            case 3:
                sub_807CFB8(handler->field_12, battler->field_38 / 256 + 12,
                            battler->field_3C / 256 + 4, sub_8083E78(actor), 1);
                sub_807CFB8(handler->field_14, battler->field_38 / 256 - 12,
                            battler->field_3C / 256 - 4, sub_8083E78(actor), 1);
                break;
        }
        if (handler->field_18 & 1) {
            actor->hp += handler->field_12;
            if ((s16)actor->hp > (s16)actor->maxHp) {
                actor->hp = actor->maxHp;
            }
        }
        if (handler->field_18 & 2) {
            actor->field_FC += handler->field_14;
            if ((s16)actor->field_FC > (s16)actor->field_FE) {
                actor->field_FC = actor->field_FE;
            }
        }
        handler->field_4 = sub_8107118;
    }
}

void sub_80FD39C(BattleStateHandler* handler) {
    BattleActor* actor = dword_3000FD8->currentActor;

    if (actor->field_EC < 0 && dword_3000FD8->field_C_7
        && ((dword_3000FD8->brothers[0]->status
             | dword_3000FD8->brothers[1]->status) & 0x100) == 0) {
        dword_3000FDC->field_8E58 = (void*)handler->field_4;
        handler->field_4 = sub_80FDA34;
        return;
    }
    sub_80813A0();
    if ((actor->status & 3) != 0 && actor->field_120_3bit.field_120_0 != 1) {
        sub_810DEB8(&actor->battler);
        sub_807D77C(&actor->battler);
        handler->field_4 = sub_81070B8;
    } else {
        handler->field_4 = sub_80FD44C;
    }
}

void sub_80FD44C(BattleStateHandler* handler) {
    BattleActor* actor = dword_3000FD8->currentActor;

    if (dword_3000FD8->field_2C0_bits.field_2C0_0 != 1 || dword_3000FD8->field_C_7
        || ((dword_3000FD8->brothers[0]->status
             | dword_3000FD8->brothers[1]->status) & 0x300) != 0) {
        handler->field_4 = sub_80FD6D4;
    } else {
        handler->field_4 = sub_80FD828;
    }
    if ((actor->field_120_bytes.field_122 & 0x1C) != 0) {
        if (--actor->field_120_3bit.field_120_18 == 0) {
            actor->status &= 0xFFF;
        }
    }
    if ((actor->status & 0xC) != 0) {
        if (--actor->field_120_3bit.field_120_3 == 0) {
            actor->status &= 0xFFF3;
            actor->field_10A = 256;
        }
    }
    if ((actor->status & 0x30) != 0) {
        if (--actor->field_120_3bit.field_120_6 == 0) {
            actor->status &= 0xFFCF;
            actor->field_10C = 256;
        }
    }
    if ((actor->status & 0xC0) != 0) {
        if (--actor->field_120_3bit.field_120_9 == 0) {
            actor->status &= 0xFF3F;
            actor->field_11C = 256;
        }
    }
    if ((actor->status & 1) != 0) {
        if (--actor->field_120_3bit.field_120_0 == 0) {
            if ((actor->status & 0x300) == 0) {
                dword_3000FDC->field_8E58 = (void*)handler->field_4;
                handler->field_4 = sub_810707C;
                actor->field_120_flags.field_122_5 = 0;
            } else {
                actor->field_120_flags.field_122_5 = 1;
            }
            sub_8108CD0(actor);
        }
    }
    if ((actor->field_120 & 0x38000) != 0) {
        if (--actor->field_120_3bit.field_120_15 == 0) {
            actor->field_120_3bit.field_120_15 = 1;
            sub_81089A4(actor);
        }
    }
    if ((actor->status & 0x300) != 0) {
        handler->field_4 = sub_80FCD68;
    }
}

void sub_80FD6D4(BattleStateHandler* handler) {
    BattleActor* actor = dword_3000FD8->currentActor;
    u8 value = (u8)sub_8082B00();

    if (value == 0 && actor->battler.field_76_1 == 2) {
        if (actor->field_E8 != 0) {
            BattleActor* brother0 = dword_3000FD8->brothers[0];
            BattleActor* brother1 = dword_3000FD8->brothers[1];

            if (brother0 != NULL && brother0->battler.field_76_1 == 1) {
                brother0->battler.field_6C = value;
            }
            if (brother1 != NULL && brother1->battler.field_76_1 == 1) {
                brother1->battler.field_6C = 0;
            }
            dword_3000FD8->field_2C0_bits.field_2C0_4 = 0;
            nullsub_4();
            dword_3000FDC->field_8E58 = (void*)sub_8106F34;
            handler->field_4 = sub_8106F34;
            {
                int i;
                for (i = 0; i < 8; i++) {
                    dword_3000FD8->actors[i]->field_120_3bit.field_120_22 = 0;
                }
            }
            dword_3000FD8->field_2C0_bits.field_2C0_3 = 1;
        } else {
            handler->field_4 = sub_80FCC78;
        }
    } else if (value == 0) {
        sub_8083C74();
        handler->field_4 = sub_80FDC3C;
        handler->field_4(handler);
    }
}

void sub_80FD828(BattleStateHandler* handler) {
    Battler* battler;
    int sfx;
    int id;

    if ((u8)sub_8082B00() != 0) {
        return;
    }
    if (dword_3000FD8->field_B_2) {
        return;
    }
    if (dword_3000FD8->field_2C0_bits.field_2C0_2) {
        sfx = 3;
    } else {
        sfx = 21;
    }
    MusicPlayerPlaySfx(sfx, -1);
    battler = &dword_3000FD8->brothers[dword_3000FD8->field_2C0_bits.field_2C0_2 ^ 1]->battler;
    id = dword_3000FD8->field_2C0_bits.field_2C0_2 ? 0x2039 : 0x2068;
    sub_8082E1C(battler, 2, id, NULL);
    dword_3000FD8->field_2C0_bits.field_2C0_0 = 2;
    handler->field_4 = sub_8106FFC;
}

void sub_80FD8BC(BattleStateHandler* handler) {
    Battler* battler;
    int x;
    int y;
    int id;

    if (dword_3000FD8->field_B_2) {
        return;
    }
    sub_810C950();
    if (dword_3000FD8->field_2C0_bits.field_2C0_2) {
        battler = &dword_3000FD8->brothers[0]->battler;
        x = 40;
        y = 124;
        id = 0x2039;
    } else {
        battler = &dword_3000FD8->brothers[1]->battler;
        x = 54;
        y = 92;
        id = 0x2068;
    }
    sub_8082E1C(battler, 3, id, NULL);
    sub_808843C(battler, x, y, 0, 256);
    sub_808842C(battler, 0x400, 32);
    handler->field_4 = sub_8106F8C;
    handler->field_4(handler);
    MusicPlayerPlaySfx(43, -1);
}

void sub_80FD960(BattleStateHandler* handler) {
    Battler* first =
        &dword_3000FD8->brothers[dword_3000FD8->field_2C0_bits.field_2C0_2 ^ 1]->battler;
    Battler* second = &dword_3000FD8->brothers[dword_3000FD8->field_2C0_bits.field_2C0_2]->battler;
    int id;

    if (first->sprite->frame != 0) {
        first->field_75 = second->field_75 + 1;
    }
    if (first->sprite->animationComplete) {
        dword_3000FD8->field_C_7 = 1;
        id = dword_3000FD8->field_2C0_bits.field_2C0_2 ? 0x203A : 0x2069;
        sub_8082E1C(first, 0, id, NULL);
        id = dword_3000FD8->field_2C0_bits.field_2C0_2 ? 0x206A : 0x203B;
        sub_8082E1C(second, 0, id, NULL);
        first->actor->homeX = first->position.x;
        first->actor->homeY = first->position.y;
        first->actor->homeZ = first->position.z;
        handler->field_4 = handler->field_8;
    }
}

void sub_80FDA34(BattleStateHandler* handler) {
    Battler* first =
        &dword_3000FD8->brothers[dword_3000FD8->field_2C0_bits.field_2C0_2 ^ 1]->battler;
    Battler* second = &dword_3000FD8->brothers[dword_3000FD8->field_2C0_bits.field_2C0_2]->battler;
    int id;

    dword_3000FD8->field_C_7 = 0;
    id = dword_3000FD8->field_2C0_bits.field_2C0_2 ? 0x2039 : 0x2068;
    sub_8082E1C(first, 5, id, NULL);
    id = dword_3000FD8->field_2C0_bits.field_2C0_2 ? 0x2068 : 0x2039;
    sub_8082E1C(second, 10, id, NULL);
    {
        Sprite* firstSprite = first->sprite;
        Sprite* secondSprite = second->sprite;

        secondSprite->animationEndAction = 1;
        firstSprite->animationEndAction = 1;
    }
    second->position.x -= 0x1600;
    handler->field_4 = sub_80FDAFC;
}

void sub_80FDAFC(BattleStateHandler* handler) {
    Battler* first =
        &dword_3000FD8->brothers[dword_3000FD8->field_2C0_bits.field_2C0_2 ^ 1]->battler;

    if (first->sprite->animationComplete) {
        Battler* second =
            &dword_3000FD8->brothers[dword_3000FD8->field_2C0_bits.field_2C0_2]->battler;
        int x;
        int y;

        sub_8082E1C(first, 6, 0, NULL);
        sub_8082E1C(second, 1, 0, NULL);
        x = dword_3000FD8->field_2C0_bits.field_2C0_2 ? 54 : 40;
        y = dword_3000FD8->field_2C0_bits.field_2C0_2 ? 92 : 124;
        sub_808843C(first, x, y, 0, 256);
        sub_808842C(first, 0x400, 32);
        handler->field_4 = sub_80FDBB0;
        handler->field_4(handler);
        MusicPlayerPlaySfx(43, -1);
    }
}

void sub_80FDBB0(BattleStateHandler* handler) {
    Battler* battler =
        &dword_3000FD8->brothers[dword_3000FD8->field_2C0_bits.field_2C0_2 ^ 1]->battler;

    if (sub_8087CE4(battler) == 0) {
        sub_8082E1C(battler, 0, -1, NULL);
        battler->actor->homeX = battler->position.x;
        battler->actor->homeY = battler->position.y;
        battler->actor->homeZ = battler->position.z;
        dword_3000FD8->field_2C0_bits.field_2C0_0 = 2;
        handler->field_4 = (void (*)(BattleStateHandler*))dword_3000FDC->field_8E58;
        handler->field_10 = 10;
    }
}

} // extern "C"
