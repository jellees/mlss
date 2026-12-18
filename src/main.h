#ifndef MAIN_H
#define MAIN_H

void AgbMain(void);
void sub_8017E34(void);
void VBlankIntrMain(void);
void sub_8018170(void);
int sub_8018218(void* src, void* dest, size_t size, int bits, int mode);
int sub_80183A4(int value, void* dest, size_t size, int bits, int mode);
int sub_80184F4(void* dest);
void sub_801859C(void);
void sub_80187A8(void);
void sub_8018818(void);
void sub_8018920(u16 keys, u32 index);
void reset_game_80189C4(void);
void nullsub_17(void);
void sub_8018A4C(u32 playTime);
void sub_8018A68(void);
void sub_8018AEC(void);
void InterruptStub(void);
void runtime_install_interrupt_callback(s32 intrIdx, void (*intrFunc)(void));

#endif
