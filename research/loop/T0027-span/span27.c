/* T0027: positive cycles of U_d(x) = (3x+d)/2^{v2(3x+d)}, odd d in [1, DMAX] with 3 !| d, from all odd starts
   1 <= y <= Y.  Brent cycle detection, values capped at 2^61 (counted and reported, never silently dropped).
   Output: d u n xmin a_0 ... a_{u-1} (word read from the least element).  Usage: ./span27 DMAX Y */
#include <stdio.h>
#include <stdlib.h>
typedef long long ll;
static const ll CAP = (1LL << 61);
static int step(ll x, ll d, ll *out, int *a) {
    __int128 t = (__int128)3 * x + d; int e = 0;
    while ((t & 1) == 0) { t >>= 1; e++; }
    if (t >= CAP) return 0;
    *out = (ll)t; *a = e; return 1;
}
#define HS (1 << 22)
static ll seen[HS]; static ll seend[HS]; static char used[HS];
static int insert(ll key, ll d) {
    unsigned long long h = ((unsigned long long)key * 0x9E3779B97F4A7C15ULL ^ (unsigned long long)d * 0xC2B2AE3D27D4EB4FULL) >> 42;
    while (used[h]) { if (seen[h] == key && seend[h] == d) return 0; h = (h + 1) & (HS - 1); }
    used[h] = 1; seen[h] = key; seend[h] = d; return 1;
}
int main(int argc, char **argv) {
    ll DMAX = atoll(argv[1]), Y = atoll(argv[2]); long overflow = 0, ncyc = 0;
    for (ll d = 1; d <= DMAX; d += 2) {
        if (d % 3 == 0) continue;
        for (ll y0 = 1; y0 <= Y; y0 += 2) {
            ll power = 1, lam = 1, tort = y0, hare; int a; int ok = step(y0, d, &hare, &a); long steps = 0;
            while (ok && tort != hare) {
                if (power == lam) { tort = hare; power *= 2; lam = 0; }
                ok = step(hare, d, &hare, &a); lam++;
                if (++steps > 5000000) { ok = 0; break; }
            }
            if (!ok) { overflow++; continue; }
            ll x = hare, best = hare;
            for (ll i = 0; i < lam; i++) { int aa; step(x, d, &x, &aa); if (x < best) best = x; }
            if (!insert(best, d)) continue;
            ncyc++; ll n = 0; x = best; int *w = malloc(sizeof(int) * lam);
            for (ll i = 0; i < lam; i++) { step(x, d, &x, &w[i]); n += w[i]; }
            printf("%lld %lld %lld %lld", d, lam, n, best);
            for (ll i = 0; i < lam; i++) printf(" %d", w[i]);
            printf("\n"); free(w);
        }
    }
    fprintf(stderr, "cycles %ld, starts with overflow/cap/long %ld\n", ncyc, overflow);
    return 0;
}
