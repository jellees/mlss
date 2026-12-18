#ifndef RANDOM_H
#define RANDOM_H

/* Period parameters */
#define N             624
#define M             397
#define MATRIX_A      0x9908b0dfUL /* constant vector a */
#define UMASK         0x80000000UL /* most significant w-r bits */
#define LMASK         0x7fffffffUL /* least significant r bits */
#define MIXBITS(u, v) (((u) & UMASK) | ((v) & LMASK))
#define TWIST(u, v)   ((MIXBITS(u, v) >> 1) ^ ((v) & 1UL ? MATRIX_A : 0UL))

struct Random {
    unsigned long state[N]; /* the array for the state vector  */
    int left;
    unsigned long* next;
};
extern struct Random* gRandom;

unsigned long genrand_int32(void);
void init_genrand(struct Random* random, unsigned long s);

#endif
