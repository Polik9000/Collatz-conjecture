/* T0005: brute-force attempt to refute the lemmas behind M1.
 *
 * U(x) = (3x+1)/2^{a(x)} on odd x >= 1, a(x) = v2(3x+1).
 * For every ordered pair of odd q < r < 2^K (all of them, nothing filtered:
 * pairs containing 1, pairs entering the trivial cycle, t = 1) compute
 *   tau = first t >= 0 with U^t q = U^t r     (finite here because all q < 2^K reach 1;
 *                                              this is checked, not assumed)
 *   D   = #{ i < tau : a(U^i q) != a(U^i r) }.
 * Checks (all exact integer arithmetic except (S), which is a float comparison
 * whose margin is printed):
 *  (L) the last step before the meeting is a change (tau >= 1 since q != r);
 *  (R) for every maximal agreement run [i, i+l) before tau, with exponent sum A,
 *      2^{A+1} divides x_i - y_i  (hence |x_i - y_i| >= 2^{l+1});
 *  (S) separation:  tau < H (alpha^D - 1)/(alpha - 1),  H = log2(r+1), alpha = log2 3;
 *  (B) exponent sums: sum of the tau exponents of r is <= 2 tau + floor(log2 r), same for q;
 *  (C) count: for fixed q, layer k (2^k <= r < 2^{k+1}), tau = t, D = d:
 *      #{r} <= C(t,d) * C(k+1+2t, d)        (checked exactly, big counts in double);
 *  (Z) 3-adic remark: if the agreement run just before the final change has length l,
 *      then 2*3^l divides |a(x_{t-1}) - a(y_{t-1})|.
 * Output: layer sums S[t][d][k] = sum over ordered pairs of 1/(qr) on complete layers,
 * compared with the layer bound 2(1+(k+1)ln2) 2^{-k} C(t,d) C(k+1+2t,d).
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <string.h>

#define MAXT 1200
typedef unsigned long long u64;

static int K;
static int nodd;
static u64 **X;      /* X[j][i] = U^i q_j for i <= dep[j] */
static unsigned char **E; /* E[j][i] = a(U^i q_j) for i < dep[j] */
static int *dep;     /* steps to reach 1 */

static double lgamma_binom(double n, double k) {
  if (k < 0 || k > n) return -INFINITY;
  return lgamma(n + 1) - lgamma(k + 1) - lgamma(n - k + 1);
}

static inline u64 val(int j, int i) { return i <= dep[j] ? X[j][i] : 1ULL; }
static inline int ex(int j, int i) { return i < dep[j] ? E[j][i] : 2; }

#define TMAX 400
#define DMAX 64
static double S[TMAX][DMAX][40];
static long long NP[TMAX][DMAX];
static double minH[TMAX][DMAX];

int main(int argc, char **argv) {
  K = argc > 1 ? atoi(argv[1]) : 13;
  nodd = 1 << (K - 1);
  X = malloc(sizeof(u64 *) * nodd); E = malloc(sizeof(unsigned char *) * nodd);
  dep = malloc(sizeof(int) * nodd);
  const double alpha = log2(3.0);
  u64 maxval = 0; int maxdep = 0;
  for (int j = 0; j < nodd; j++) {
    u64 q = 2ULL * j + 1, x = q; int n = 0;
    u64 buf[MAXT]; unsigned char eb[MAXT];
    while (x != 1) {
      if (n >= MAXT - 1) { fprintf(stderr, "depth cap hit at q=%llu\n", q); return 2; }
      u64 y = 3 * x + 1; int a = __builtin_ctzll(y);
      if (y < x) { fprintf(stderr, "overflow\n"); return 2; }
      buf[n] = x; eb[n] = (unsigned char)a; n++; x = y >> a;
      if (x > maxval) maxval = x;
    }
    buf[n] = 1;
    dep[j] = n; if (n > maxdep) maxdep = n;
    X[j] = malloc(sizeof(u64) * (n + 1)); memcpy(X[j], buf, sizeof(u64) * (n + 1));
    E[j] = malloc(n ? n : 1); memcpy(E[j], eb, n);
  }
  for (int t = 0; t < TMAX; t++) for (int d = 0; d < DMAX; d++) minH[t][d] = 1e300;
  long long npairs = 0, nZ = 0, nZnontriv = 0; double worstS = 0; u64 wq = 0, wr = 0; int wt = 0, wd = 0;
  double worstC = -1e300; int cq = 0;
  static int touched[1 << 20][3]; int ntouch = 0;
  /* per-q counting buffer for (C) */
  static int cnt[TMAX][DMAX][40];
  for (int jq = 0; jq < nodd; jq++) {
    ntouch = 0;
    u64 q = 2ULL * jq + 1;
    for (int jr = jq + 1; jr < nodd; jr++) {
      u64 r = 2ULL * jr + 1;
      int t = 0;
      int lim = (dep[jq] > dep[jr] ? dep[jq] : dep[jr]);
      while (t <= lim && val(jq, t) != val(jr, t)) t++;
      if (t > lim) { fprintf(stderr, "no meeting?\n"); return 2; }
      if (t == 0) { fprintf(stderr, "q!=r but tau=0\n"); return 2; }
      /* (L) */
      if (ex(jq, t - 1) == ex(jr, t - 1)) { fprintf(stderr, "(L) fails q=%llu r=%llu\n", q, r); return 1; }
      int d = 0, runstart = 0, A = 0, lastrun = 0;
      int Bq = 0, Br = 0;
      for (int i = 0; i < t; i++) {
        int a = ex(jq, i), b = ex(jr, i);
        Bq += a; Br += b;
        if (a == b) { A += a; continue; }
        /* change at i: run [runstart, i) with exponent sum A */
        u64 xi = val(jq, runstart), yi = val(jr, runstart);
        u64 diff = xi > yi ? xi - yi : yi - xi;
        if (diff == 0) { fprintf(stderr, "zero diff before tau\n"); return 2; }
        if (A + 1 < 64 && (diff & ((1ULL << (A + 1)) - 1)) != 0) {
          fprintf(stderr, "(R) fails q=%llu r=%llu run %d len %d A=%d\n", q, r, runstart, i - runstart, A); return 1; }
        if (A + 1 >= 64) { fprintf(stderr, "(R) A too large to check\n"); return 2; }
        lastrun = i - runstart;
        d++; runstart = i + 1; A = 0;
      }
      if (runstart != t) { fprintf(stderr, "last step not a change\n"); return 1; }
      /* (B) */
      int lr = 63 - __builtin_clzll(r), lq = 63 - __builtin_clzll(q);
      if (Br > 2 * t + lr || Bq > 2 * t + lq) { fprintf(stderr, "(B) fails q=%llu r=%llu\n", q, r); return 1; }
      /* (S) */
      double H = log2((double)r + 1.0);
      double ratio = (double)t * (alpha - 1.0) / (H * (pow(alpha, d) - 1.0));
      if (ratio >= 1.0) { fprintf(stderr, "(S) fails q=%llu r=%llu t=%d d=%d\n", q, r, t, d); return 1; }
      if (ratio > worstS) { worstS = ratio; wq = q; wr = r; wt = t; wd = d; }
      /* (Z) */
      {
        int a = ex(jq, t - 1), b = ex(jr, t - 1); int g = a > b ? a - b : b - a;
        long long m = 2; for (int s = 0; s < lastrun && m < (1LL << 40); s++) m *= 3;
        if (g % m != 0) { fprintf(stderr, "(Z) fails q=%llu r=%llu l=%d gap=%d\n", q, r, lastrun, g); return 1; }
        nZ++; if (lastrun >= 1) nZnontriv++;
      }
      int k = lr;
      if (t < TMAX && d < DMAX) {
        S[t][d][k] += 2.0 / ((double)q * (double)r);
        NP[t][d] += 2;
        if (H < minH[t][d]) minH[t][d] = H;
        if (cnt[t][d][k]++ == 0 && ntouch < (1 << 20)) { touched[ntouch][0] = t; touched[ntouch][1] = d; touched[ntouch][2] = k; ntouch++; }
      }
      npairs++;
    }
    for (int z = 0; z < ntouch; z++) {
      int t = touched[z][0], d = touched[z][1], k = touched[z][2];
      int c = cnt[t][d][k]; cnt[t][d][k] = 0;
      if (ntouch >= (1 << 20)) { fprintf(stderr, "touched overflow\n"); return 2; }
      double lb = lgamma_binom(t, d) + lgamma_binom(k + 1 + 2 * t, d);
      double ratio = log((double)c) - lb;
      if (ratio > 0) { fprintf(stderr, "(C) fails q=%llu t=%d d=%d k=%d count=%d\n", q, t, d, k, c); return 1; }
      if (ratio > worstC) { worstC = ratio; cq = (int)q; }
    }
  }
  printf("K=%d: all %lld unordered pairs of odd q<r<2^%d (max value on orbits %llu, max depth %d)\n",
         K, npairs, K, maxval, maxdep);
  printf("(L),(R),(B),(C),(Z) hold for every pair; (Z) nontrivial (last run >= 1) in %lld of %lld pairs\n", nZnontriv, nZ);
  printf("(S) worst ratio tau(alpha-1)/(H(alpha^D-1)) = %.6f at q=%llu r=%llu tau=%d D=%d\n", worstS, wq, wr, wt, wd);
  printf("(C) worst log(count/bound) = %.3f (q=%d)\n", worstC, cq);
  /* layer bound comparison on complete layers k <= K-1 */
  double worstLayer = -1e9; int lt = 0, ld = 0, lk = 0;
  for (int t = 1; t < TMAX; t++) for (int d = 1; d < DMAX; d++) for (int k = 0; k < K; k++) {
    if (S[t][d][k] == 0) continue;
    double bound = 2 * (1 + (k + 1) * log(2.0)) * pow(2.0, -k) * exp(lgamma_binom(t, d) + lgamma_binom(k + 1 + 2 * t, d));
    double rr = log(S[t][d][k] / bound);
    if (rr > 0) { fprintf(stderr, "layer bound fails t=%d d=%d k=%d\n", t, d, k); return 1; }
    if (rr > worstLayer) { worstLayer = rr; lt = t; ld = d; lk = k; }
  }
  printf("layer bound: worst log(S/bound) = %.3f at t=%d d=%d k=%d\n", worstLayer, lt, ld, lk);
  printf("\nmin H = log2(max+1) seen, vs separation lower bound (alpha-1)t/(alpha^d-1), small d:\n");
  printf("  t  d  pairs(ordered)  minH   bound   S(t,d) on layers k<%d\n", K);
  for (int t = 1; t <= 40; t++) for (int d = 1; d <= 4; d++) {
    if (!NP[t][d]) continue;
    double s = 0; for (int k = 0; k < K; k++) s += S[t][d][k];
    printf(" %2d %2d %10lld   %6.2f  %6.2f   %.3e\n", t, d, NP[t][d], minH[t][d], (alpha - 1) * t / (pow(alpha, d) - 1), s);
  }
  return 0;
}
