#include "global.h"
#include "common.h"
#include "text08199424.h"

void (*dword_3001034)(int, void*, int);
int (*dword_3001038)(...);

void* copy_callarm_fill_memory(void* buffer) {
    if (buffer == NULL) {
        dword_3001034 = (void (*)(int, void*, int))loc_81980D8;
        return NULL;
    }

    u8* dest = (u8*)(((u32)buffer + 3) & ~3);
    u8* src = loc_81980D8;
    u32 size = (u8*)&loc_8198220_2 - src;

    CpuCopy16(src, dest, size);
    dword_3001034 = (void (*)(int, void*, int))dest;
    return dest + size;
}

u8 sub_8199470(vu8* dest) {
    *dest = REG_VCOUNT;
    return *dest;
}

s32 sub_8199480(s32 x, s32 y) {
    return ArcTan2(x, y) >> 8;
}

void* sub_8199498(void* buffer) {
    if (buffer == NULL) {
        dword_3001038 = loc_8198220;
        return NULL;
    }

    u8* dest = (u8*)(((u32)buffer + 3) & ~3);
    u8* src = (u8*)&loc_8198220;
    u32 size = (u8*)word_8198504 - src;

    CpuCopy32(src, dest, size);
    dword_3001038 = (int (*)(...))dest;
    return dest + size;
}
