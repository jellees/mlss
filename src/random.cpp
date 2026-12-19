#include "global.h"
#include "common.h"
#include "random.h"

// implementation taken from
// https://www.math.sci.hiroshima-u.ac.jp/m-mat/MT/MT2002/CODES/MTARCOK/mt19937ar-cok.c

/*
   Copyright (C) 1997 - 2002, Makoto Matsumoto and Takuji Nishimura,
   All rights reserved.

   Redistribution and use in source and binary forms, with or without
   modification, are permitted provided that the following conditions
   are met:

     1. Redistributions of source code must retain the above copyright
        notice, this list of conditions and the following disclaimer.

     2. Redistributions in binary form must reproduce the above copyright
        notice, this list of conditions and the following disclaimer in the
        documentation and/or other materials provided with the distribution.

     3. The names of its contributors may not be used to endorse or promote
        products derived from this software without specific prior written
        permission.

   THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
   "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
   LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR
   A PARTICULAR PURPOSE ARE DISCLAIMED.  IN NO EVENT SHALL THE COPYRIGHT OWNER OR
   CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
   EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO,
   PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR
   PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
   LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING
   NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
   SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
*/

/* generates a random number on [0,0xffffffff]-interval */
unsigned long genrand_int32(void) {
    unsigned long y;

    if (--gRandom->left == 0) {
        unsigned long* p = gRandom->state;
        int j;

        gRandom->left = RANDOM_N;
        gRandom->next = gRandom->state;

        for (j = RANDOM_N - RANDOM_M + 1; --j; p++)
            *p = p[RANDOM_M] ^ RANDOM_TWIST(p[0], p[1]);

        for (j = RANDOM_M; --j; p++)
            *p = p[RANDOM_M - RANDOM_N] ^ RANDOM_TWIST(p[0], p[1]);

        *p = p[RANDOM_M - RANDOM_N] ^ RANDOM_TWIST(p[0], gRandom->state[0]);
    }
    y = *gRandom->next++;

    /* Tempering */
    y ^= (y >> 11);
    y ^= (y << 7) & 0x9d2c5680UL;
    y ^= (y << 15) & 0xefc60000UL;
    y ^= (y >> 18);

    return y;
}

/* initializes state[N] with a seed */
void init_genrand(struct Random* random, unsigned long seed) {
    int j;
    gRandom = random;
    gRandom->state[0] = seed & 0xffffffffUL;
    for (j = 1; j < RANDOM_N; j++) {
        gRandom->state[j] =
            (1812433253UL * (gRandom->state[j - 1] ^ (gRandom->state[j - 1] >> 30)) + j);
        /* See Knuth TAOCP Vol2. 3rd Ed. P.106 for multiplier. */
        /* In the previous versions, MSBs of the seed affect   */
        /* only MSBs of the array state[].                        */
        /* 2002/01/09 modified by Makoto Matsumoto             */
        gRandom->state[j] &= 0xffffffffUL; /* for >32 bit machines */
    }
    gRandom->left = 1;
}
