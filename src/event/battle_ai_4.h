#ifndef BATTLE_AI_4_H
#define BATTLE_AI_4_H

#include "event/battle_ai_2.h"

// Battle code called by battle_ai_4.cpp that is still assembly. The methods and structs are in
// battle_ai_1.h.

extern "C" {
s32 sub_80F7804(void* script, s32 value);
s32 sub_80F7868(void* script, s32 value);
s32 sub_80F78C4(void* script, s32 value);
void sub_81054D4();
void sub_8105790(int);
void sub_810CAD0(void);
void sub_810CBC8(void);
void sub_810CDB4(void);
void sub_810CE88(void*);
void sub_810CF04(void);
}

#endif
