#ifndef TEXT08199424_H
#define TEXT08199424_H

#include "global.h"

extern "C" {
extern void (*dword_3001034)(int, void*, int);
extern int (*dword_3001038)(...);

void* copy_callarm_fill_memory(void* buffer);
u8 sub_8199470(vu8* dest);
s32 sub_8199480(s32 x, s32 y);
void* sub_8199498(void* buffer);
}

#define IWRAM_ROUTINE(type, block, start, routine)                                                     \
    ((type)((u8*)(block) + ((u8*)&(routine) - (u8*)&(start))))

#define IWRAM_FILL(value, dest, size)                                                                  \
    (IWRAM_ROUTINE(void (*)(int, void*, int), dword_3001034, loc_81980D8, loc_81980D8)(value, dest,    \
                                                                                       size))
#define IWRAM_COPY(src, dest, size)                                                                    \
    (IWRAM_ROUTINE(void (*)(void*, void*, int), dword_3001034, loc_81980D8, loc_8198154)(src, dest,    \
                                                                                         size))
#define IWRAM_SQRT(x) (IWRAM_ROUTINE(int (*)(int), dword_3001038, loc_8198220, loc_8198220)(x))
#define IWRAM_DIV(a, b)                                                                                \
    (IWRAM_ROUTINE(int (*)(int, int), dword_3001038, loc_8198220, loc_819832C)(a, b))
#define IWRAM_MOD(a, b)                                                                                \
    (IWRAM_ROUTINE(int (*)(int, int), dword_3001038, loc_8198220, loc_8198350)(a, b))

#endif
