/* T0015: every integer 2 <= n < 2^K has an iterate below n under T(x) = x/2 or (3x+1)/2.
   Hence a nontrivial positive cycle of 3x+1 has minimum >= 2^K.
   Even n: T(n) = n/2 < n.  Odd n: iterate with unsigned __int128 (overflow is checked and aborts).
   Usage: ./minbound K   (OpenMP over 4 threads)                                                   */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
int main(int argc, char **argv) {
    int K = atoi(argv[1]);
    uint64_t N = (uint64_t)1 << K;
    const u128 LIM = ((u128)1) << 120;
    uint64_t maxsteps = 0, argmax = 0; int bad = 0;
    unsigned long long peakbits = 0;
    #pragma omp parallel for schedule(dynamic, 1<<16) reduction(|:bad)
    for (uint64_t n = 3; n < N; n += 2) {
        u128 x = n; uint64_t s = 0; u128 peak = n;
        while (x >= n) {
            if (x & 1) { if (x > LIM) { bad = 1; break; } x = (3*x + 1) >> 1; }
            else x >>= 1;
            if (x > peak) peak = x;
            s++;
        }
        if (s > maxsteps) {
            #pragma omp critical
            { if (s > maxsteps) { maxsteps = s; argmax = n; } }
        }
        unsigned long long pb = 0; u128 t = peak; while (t) { pb++; t >>= 1; }
        if (pb > peakbits) {
            #pragma omp critical
            { if (pb > peakbits) peakbits = pb; }
        }
    }
    if (bad) { printf("overflow guard hit: result invalid\n"); return 1; }
    printf("K=%d: every 2 <= n < 2^%d has an iterate < n (T steps until below n: max %llu at n=%llu; "
           "largest value seen has %llu bits)\n", K, K, (unsigned long long)maxsteps,
           (unsigned long long)argmax, peakbits);
    return 0;
}
