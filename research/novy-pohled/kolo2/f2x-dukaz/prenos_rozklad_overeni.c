/*
 * OVERENI (oponent): kopie prenos.c, jediny rozdil: pro d = -1 rozklad 3n-1 = n + (2n-1)
 * (oba scitance opet vzniknou bez prenosu: 2n-1 se od 2n lisi jen v bitech 0 a 1).
 * Collatz s omezenym prenosem.  Presne celociselne (unsigned __int128).
 *
 * ADD_c(a,b): soucet a+b, ale prenos smi urazit nejvys c pozic:
 *     s = a^b; k = (a&b)<<1;  opakuj c-krat: (s, k) = (s^k, (s&k)<<1);  vysledek s (zbytek k se zahodi)
 * c = 0: XOR (scitani v F2[x]);  c = -1 znamena c = nekonecno (obycejne scitani).
 * Invariant: s + k = a + b a k je delitelne 2^(t+1) po t kolech, tedy ADD_c(a,b) = a+b (mod 2^(c+1))
 * a ADD_c(a,b) <= a+b.
 *
 * Krok pro liche n (obe varianty jsou soucet dvou cisel vytvorenych bez prenosu):
 *     d = +1:  3n+1 = n + (2n+1)       ->  T(n) = ADD_c(n, 2n|1) >> 1
 *     d = -1:  3n-1 = (n-1) + 2n       ->  T(n) = ADD_c(n^1, 2n) >> 1
 * Pro sude n: T(n) = n >> 1.  Pri c = 0 jsou obe varianty rovny f -> f XOR (f>>1), tj. F2[x].
 *
 * Rezim "cykly":  pro kazde liche n < 2^B iteruje T, dokud hodnota neklesne pod n (n neni minimem
 * cyklu), nebo se nevrati na n (nalezen cyklus s minimem n), nebo neprekroci 2^120 / CAP kroku
 * (vypise se jako "nerozhodnuto").  Minimum kazdeho cyklu (krome {0}) je liche, takze se najdou
 * vsechny cykly s minimem < 2^B.
 * Pouziti: ./prenos c d B
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>

typedef unsigned __int128 u128;

static int C, D;

static inline u128 addc(u128 a, u128 b) {
    u128 s = a ^ b, k = (a & b) << 1;
    for (int t = 0; (C < 0 || t < C) && k; t++) {
        u128 s2 = s ^ k;
        k = (s & k) << 1;
        s = s2;
    }
    return s;
}

static inline u128 T(u128 n) {
    if (!(n & 1)) return n >> 1;
    if (D > 0) return addc(n, (n << 1) | 1) >> 1;
    return addc(n, (n << 1) - 1) >> 1;   /* OVERENI: jiny bezprenosovy rozklad 3n-1 = n + (2n-1) */
}

static void print128(u128 x) {
    char buf[64]; int i = 63; buf[i] = 0;
    if (x == 0) { printf("0"); return; }
    while (x) { buf[--i] = '0' + (int)(x % 10); x /= 10; }
    printf("%s", buf + i);
}

int main(int argc, char **argv) {
    if (argc < 4) { fprintf(stderr, "pouziti: %s c d B\n", argv[0]); return 1; }
    C = atoi(argv[1]); D = atoi(argv[2]); int B = atoi(argv[3]);
    const long CAP = 20000;               /* potom Brentova detekce cyklu */
    const u128 BIG = ((u128)1) << 120;    /* "unik": hodnota >= 2^120 */
    uint64_t N = ((uint64_t)1) << B;
    long ncyc = 0, nesc = 0, nhigher = 0;
    u128 globalmax = 0;
    printf("# c=%d d=%+d B=%d\n", C, D, B);
    for (uint64_t n0 = 1; n0 < N; n0 += 2) {
        u128 n = n0, x = n;
        long steps = 0;
        int status = 0;
        while (1) {
            x = T(x); steps++;
            if (x < n) { status = 0; break; }
            if (x == n) { status = 1; break; }
            if (x >= BIG) { status = 2; break; }
            if (x > globalmax) globalmax = x;
            if (steps > CAP) { status = 3; break; }
        }
        if (status == 3) {
            /* Brent: najdi cyklus, do ktereho orbita vstoupi (nebo unik) */
            u128 tort = x, hare = T(x); long power = 1, lam = 1; int esc = 0;
            while (tort != hare) {
                if (power == lam) { tort = hare; power *= 2; lam = 0; }
                hare = T(hare); lam++;
                if (hare >= BIG) { esc = 1; break; }
            }
            if (esc) status = 2;
            else {
                u128 mn = hare, y = hare;
                do { y = T(y); if (y < mn) mn = y; } while (y != hare);
                if (mn < n) status = 0;          /* cyklus s mensim minimem uz byl nalezen */
                else if (mn > n) { status = 4; nhigher++; }
                else status = 1;
            }
        }
        if (status == 1) {
            long len = 0, odd = 0; u128 mx = n, y = n;
            do { if (y & 1) odd++; y = T(y); len++; if (y > mx) mx = y; } while (y != n);
            printf("cyklus min="); print128(n);
            printf(" delka=%ld lichych=%ld max=", len, odd); print128(mx);
            int bits = 0; u128 t = mx; while (t) { bits++; t >>= 1; }
            printf(" (bitu max=%d) prvky:", bits);
            y = n; int shown = 0;
            do { if (shown < 30) { printf(" "); print128(y); } shown++; y = T(y); } while (y != n);
            if (shown > 30) printf(" ...");
            printf("\n"); fflush(stdout);
            ncyc++;
        } else if (status == 2) {
            if (nesc < 10) { printf("unik nad 2^120: n="); print128(n); printf("\n"); }
            nesc++;
        }
    }
    printf("# souhrn c=%d d=%+d B=%d: cyklu=%ld (bez {0}), unikly nad 2^120: %ld lichych startu, "
           "vstup do cyklu s vetsim minimem: %ld, max navstivena hodnota < 2^120 (pred zastavenim)=", C, D, B, ncyc, nesc, nhigher);
    print128(globalmax); printf("\n");
    return 0;
}
