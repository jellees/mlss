#ifndef RANDOM_H
#define RANDOM_H

/* Period parameters */
#define RANDOM_N             624
#define RANDOM_M             397
#define RANDOM_MATRIX_A      0x9908b0dfUL /* constant vector a */
#define RANDOM_UMASK         0x80000000UL /* most significant w-r bits */
#define RANDOM_LMASK         0x7fffffffUL /* least significant r bits */
#define RANDOM_MIXBITS(u, v) (((u) & RANDOM_UMASK) | ((v) & RANDOM_LMASK))
#define RANDOM_TWIST(u, v)   ((RANDOM_MIXBITS(u, v) >> 1) ^ ((v) & 1UL ? RANDOM_MATRIX_A : 0UL))

struct Random {
    unsigned long state[RANDOM_N]; /* the array for the state vector  */
    int left;
    unsigned long* next;
};
extern struct Random* gRandom;

unsigned long genrand_int32(void);
void init_genrand(struct Random* random, unsigned long seed);

static inline u32 sub_81368C4(u32 max) {
    return sub_81DD77C(max, genrand_int32());
}

#endif
