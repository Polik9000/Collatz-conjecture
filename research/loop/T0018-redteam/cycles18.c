/* T0018: independent enumeration of cycles of U_d(x) = (3x+d)/2^{v2(3x+d)} on odd integers, for odd d with 3 !| d,
   |d| <= DMAX, from all odd starts |y| <= Y.  Brent cycle detection, values capped at |x| < 2^61 (orbits that exceed
   the cap are counted and reported, never silently dropped).  Output: one line per distinct cycle:
   d u n xmin a_0 ... a_{u-1}   (word read from the element of least |x|, ties -> the negative one).
   Usage: ./cycles18 DMAX Y > cycles.txt */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef long long ll;
static const ll CAP = (1LL<<61);
static int step(ll x, ll d, ll *out, int *a) {          /* x odd; returns 0 on overflow */
    __int128 t = (__int128)3*x + d;
    if (t == 0) return 0;
    int e = 0; while ((t & 1) == 0) { t >>= 1; e++; }
    if (t >= CAP || t <= -CAP) return 0;
    *out = (ll)t; *a = e; return 1;
}
#define HS (1<<20)
static ll seen[HS]; static int seenu[HS]; static ll seend[HS];
static int insert(ll key, ll d) {                      /* 1 if new */
    unsigned long long h = ((unsigned long long)key*0x9E3779B97F4A7C15ULL ^ (unsigned long long)d*0xC2B2AE3D27D4EB4FULL) >> 44;
    while (seenu[h]) { if (seen[h] == key && seend[h] == d) return 0; h = (h+1) & (HS-1); }
    seenu[h] = 1; seen[h] = key; seend[h] = d; return 1;
}
int main(int argc, char **argv) {
    ll DMAX = atoll(argv[1]), Y = atoll(argv[2]);
    long overflow = 0, ncyc = 0, longorbit = 0;
    for (ll d = -DMAX; d <= DMAX; d += 2) {
        if (d % 3 == 0) continue;
        for (ll y0 = -Y | 1; y0 <= Y; y0 += 2) {
            if (3*y0 + d == 0) continue;                 /* 3x+d = 0: no step defined */
            /* Brent */
            ll power = 1, lam = 1, tort = y0, hare; int a; int ok = step(y0, d, &hare, &a);
            long steps = 0;
            while (ok && tort != hare) {
                if (power == lam) { tort = hare; power *= 2; lam = 0; }
                ok = step(hare, d, &hare, &a); lam++;
                if (++steps > 5000000) { ok = 0; longorbit++; break; }
            }
            if (!ok) { overflow++; continue; }
            /* hare is on the cycle, cycle length lam; find element of least |x| */
            ll x = hare, best = hare;
            for (ll i = 0; i < lam; i++) { int aa; step(x, d, &x, &aa);
                ll ax = x < 0 ? -x : x, ab = best < 0 ? -best : best;
                if (ax < ab || (ax == ab && x < best)) best = x; }
            if (!insert(best, d)) continue;
            ncyc++;
            ll n = 0; x = best;
            int *w = malloc(sizeof(int)*lam);
            for (ll i = 0; i < lam; i++) { step(x, d, &x, &w[i]); n += w[i]; }
            printf("%lld %lld %lld %lld", d, lam, n, best);
            for (ll i = 0; i < lam; i++) printf(" %d", w[i]);
            printf("\n"); free(w);
        }
    }
    fprintf(stderr, "cycles %ld, starts with overflow/cap %ld (of which >5e6 steps %ld)\n", ncyc, overflow, longorbit);
    return 0;
}
