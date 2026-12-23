/* T0013: predecessor densities P(a)(N)/N for all targets a <= A under the ordinary Collatz map C(n) = n/2, 3n+1.
   For every 1 <= n < N: first value v <= A of the orbit of n (n itself if n <= A); all orbits below N reach 1 (N < 2^68),
   so v exists.  cache[m] = first entry of m for m < n (orbit values below n reuse it).  Then n reaches a <= A iff a lies
   in the orbit of v (values <= A before v do not exist), so P(a)(N) = sum over v with a in orbit(v) of cnt[v].
   Output: one line per a <= A with 3 not dividing a: a, P(a)(N), a*P(a)(N)/N.  Usage: ./pred A N */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
int main(int argc, char **argv) {
    long A = atol(argv[1]); long N = atol(argv[2]);
    uint16_t *cache = calloc(N, sizeof(uint16_t));
    long *cnt = calloc(A + 1, sizeof(long));
    if (!cache || !cnt || A > 65535) { fprintf(stderr, "alloc/A\n"); return 1; }
    for (long n = 1; n < N; n++) {
        unsigned __int128 x = n; long v = -1;
        while (1) {
            if (x <= (unsigned __int128)A) { v = (long)x; break; }
            if (x < (unsigned __int128)n) { v = cache[(long)x]; break; }
            if (x & 1) x = 3*x + 1; else x >>= 1;
            if (x >> 120) { fprintf(stderr, "overflow at %ld\n", n); return 1; }
        }
        cache[n] = (uint16_t)v; cnt[v]++;
    }
    /* orbit sets of v <= A */
    char *in = calloc((size_t)(A + 1) * (A + 1), 1);
    for (long v = 1; v <= A; v++) {
        unsigned __int128 x = v; long steps = 0;
        while (1) {
            if (x <= (unsigned __int128)A) in[(size_t)v * (A + 1) + (long)x] = 1;
            if (x == 1) break;
            if (x & 1) x = 3*x + 1; else x >>= 1;
            if (++steps > 100000) { fprintf(stderr, "no 1 from %ld\n", v); return 1; }
        }
        /* the cycle 1 -> 4 -> 2 -> 1 */
        if (A >= 4) in[(size_t)v*(A+1) + 4] = 1;
        if (A >= 2) in[(size_t)v*(A+1) + 2] = 1;
    }
    for (long a = 1; a <= A; a++) {
        if (a % 3 == 0) continue;
        long P = 0;
        for (long v = 1; v <= A; v++) if (in[(size_t)v*(A+1) + a]) P += cnt[v];
        printf("%ld %ld %.6f\n", a, P, (double)a * P / (double)(N - 1));
    }
    return 0;
}
