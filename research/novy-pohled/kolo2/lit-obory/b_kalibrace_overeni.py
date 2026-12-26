#!/usr/bin/env python3
"""
b_kalibrace_overeni.py -- nezavisla kontrola b_kalibrace.py (oponent, kolo 2).

Ciste Python int (zadne numpy), jina logika nez puvodni skript.

A. Hruba sila: vsechny kladne cykly T_d (T(n) = n/2 sude, (3n+d)/2 liche) s delkou k <= K
   pro vsech 66 hodnot d (|d| <= 97, gcd(d,6) = 1).  Pro liche n <= B(d,K) iteruj nejvys K kroku,
   zastav, kdyz x < n (n neni minimum), zaznamenej navrat x == n.
   Porovnani s radky b_kalibrace_vystup.txt (vynucene / nahodne) a s agregaci pres prvocisla.

B. Nahodny model pro d = +1 a d = -1, k <= K, nezavisle:
   - k <= KE: presny vycet slov; minimum S pres rotace pocitam rekurenci
       S_{j+1} = S_j/2 (pismeno 0),  S_{j+1} = (3 S_j + D)/2 (pismeno 1),
     ktera plati pro citatele racionalniho cyklu x_j = d*S_j/D (nezavisi na d).
   - KE < k <= K: pas 3^u - 2^u >= |D| presne (P(k,u)/|D|), mimo pas Monte Carlo
     (jen strana D > 0; pevne seminko).  Pro D > 0 a u < k/2 je prispevek presne 0
     (Veta: kladny racionalni cyklus 3x+1 se vsemi cleny >= 1 ma u >= k/2, viz OVERENI.md);
     v casti k <= KE to kontroluji i vyctem.

Spusteni: nice python3 b_kalibrace_overeni.py [K=40] [KE=20] [NS=3000]
"""
import sys, math, random, re, os
from math import gcd, comb, log
from itertools import combinations

K = int(sys.argv[1]) if len(sys.argv) > 1 else 40
KE = int(sys.argv[2]) if len(sys.argv) > 2 else 20
NS = int(sys.argv[3]) if len(sys.argv) > 3 else 3000
LN2, LN3 = log(2), log(3)
HERE = os.path.dirname(os.path.abspath(__file__))


def T(n, d):
    return n >> 1 if n % 2 == 0 else (3 * n + d) // 2


def bound_B(d, K):
    # stejna dokazana mez jako v README oddil 13, s 1% rezervou navic
    B = 1.0
    for k in range(1, K + 1):
        for u in range(1, k + 1):
            lam = k * LN2 - u * LN3
            if d > 0 and lam > 0:
                B = max(B, u * d / (3 * lam))
            if d < 0 and lam < 0:
                B = max(B, abs(d) * (u + abs(lam)) / (3 * abs(lam)))
    return int(B * 1.01) + 3


def cycles(d, K):
    out = []
    for n in range(1, bound_B(d, K) + 1, 2):
        x, u = n, 0
        for step in range(1, K + 1):
            if x & 1:
                u += 1
            x = T(x, d)
            if x == n:
                out.append((n, step, u))
                break
            if x < n:
                break
    return out


def forced_points(d, K):
    pts = set()
    for k in range(1, K + 1):
        for u in range(1, k + 1):
            D = 2 ** k - 3 ** u
            if D != 0 and (D > 0) == (d > 0) and d % D == 0:
                pts.add((k, u))
    return pts


def isprime(m):
    return m > 1 and all(m % q for q in range(2, int(m ** 0.5) + 1))


# ---------- A ----------
print(f"## A. Hruba sila, k <= {K}, vsech 66 hodnot d")
ref = {}
with open(os.path.join(HERE, "b_kalibrace_vystup.txt")) as f:
    for line in f:
        m = re.match(r"\s*(-?\d+) \|\s*(\d+) \|\s*(\d+) /\s*(\d+) \|\s*([\d.]+) \|\s*([\d.]+) \|\s*(\d+) \|", line)
        if m:
            d = int(m.group(1))
            ref[d] = (int(m.group(4)), int(m.group(7)))   # nalezeno vynucenych, nalezeno nahodnych
ds = [s * m for s in (1, -1) for m in range(1, 98, 2) if m % 3]
res = {}
mism = 0
for d in ds:
    cyc = cycles(d, K)
    fp = forced_points(d, K)
    nf = sum(1 for (n, k, u) in cyc if (k, u) in fp)
    nr = len(cyc) - nf
    res[d] = (nf, nr, cyc)
    if ref.get(d) != (nf, nr):
        mism += 1
        print(f"   NESHODA d = {d}: moje {(nf, nr)}, b_kalibrace {ref.get(d)}")
print(f"   pocet d: {len(ds)}, neshod s b_kalibrace_vystup.txt: {mism}")
for d in (1, -1, 5, 13):
    print(f"   d = {d:3d}: {sorted(res[d][2])}")
for sgn in (1, -1):
    tot = sum(res[d][1] - res[sgn][1] for d in ds if d * sgn > 0 and abs(d) >= 5 and isprime(abs(d)))
    cnt = sum(1 for d in ds if d * sgn > 0 and abs(d) >= 5 and isprime(abs(d)))
    print(f"   prvocisla, znamenko {sgn:+d}: {cnt} hodnot d, primitivnich nahodnych cyklu = {tot}")


# ---------- B ----------
def lyndon(k, u):
    def mob(n):
        r, p = 1, 2
        while p * p <= n:
            if n % p == 0:
                n //= p
                if n % p == 0:
                    return 0
                r = -r
            p += 1
        return -r if n > 1 else r
    g = gcd(k, u)
    return sum(mob(j) * comb(k // j, u // j) for j in range(1, g + 1) if g % j == 0) // k


def S_of(bits):
    S = 0
    for j, b in enumerate(bits):
        if b:
            S = 3 * S + (1 << j)
    return S


def min_rot_S(bits, D):
    S = S_of(bits)
    m = S
    for b in bits:
        S = (3 * S + D) // 2 if b else S // 2
        if S < m:
            m = S
    return m, S


def primitive(bits):
    k = len(bits)
    for p in range(1, k):
        if k % p == 0 and bits[p:] + bits[:p] == bits:
            return False
    return True


print(f"\n## B. Model pro d = +-1, presne pro k <= {KE}, pas + Monte Carlo pro {KE} < k <= {K} (NS = {NS})")
rng = random.Random(2026)
for d in (1, -1):
    Eex = 0.0
    E_small_u = 0.0
    contrib = []
    for k in range(1, KE + 1):
        for u in range(1, k + 1):
            D = 2 ** k - 3 ** u
            if D == 0 or (D > 0) != (d > 0) or abs(D) == 1:
                continue
            M = abs(D)
            cnt = 0
            for pos in combinations(range(k), u):
                bits = [0] * k
                for p in pos:
                    bits[p] = 1
                if not primitive(bits):
                    continue
                m, Sback = min_rot_S(bits, D)
                assert Sback == S_of(bits)          # rekurence se vrati na zacatek
                if m >= M:
                    cnt += 1
            e = cnt / (k * M)
            Eex += e
            if d > 0 and 2 * u < k:
                E_small_u += e
            contrib.append((e, k, u))
    Eband = 0.0
    Eoff = 0.0
    var = 0.0
    Eoff_ub = 0.0
    for k in range(KE + 1, K + 1):
        for u in range(1, k + 1):
            D = 2 ** k - 3 ** u
            if (D > 0) != (d > 0) or abs(D) == 1:
                continue
            M = abs(D)
            L = lyndon(k, u)
            if 3 ** u - 2 ** u >= M:
                Eband += L / M
                continue
            if 2 ** (k - u) * (3 ** u - 2 ** u) < M:
                continue
            Eoff_ub += L / M
            if 2 * u < k:          # presne 0 (Veta), nevzorkuji
                continue
            hit = 0
            for _ in range(NS):
                pos = rng.sample(range(k), u)
                bits = [0] * k
                for p in pos:
                    bits[p] = 1
                m, _s = min_rot_S(bits, D)
                hit += (m >= M)
            pr = hit / NS
            Eoff += pr * L / M
            var += (L / M) ** 2 * pr * (1 - pr) / NS
    contrib.sort(reverse=True)
    print(f"  d = {d:+d}: presne (k <= {KE}) E = {Eex:.4f}  [z toho u < k/2: {E_small_u:.6f}]")
    print(f"          pas {KE}<k<={K}: {Eband:.4f};  mimo pas: horni odhad (vsechna u) {Eoff_ub:.4f}, "
          f"MC (u >= k/2) {Eoff:.4f} +- {math.sqrt(var):.4f}")
    print(f"          celkem E(k <= {K}) ~ {Eex + Eband + Eoff:.4f}")
    print("          nejvetsi prispevky:", ", ".join(f"({k},{u}) {e:.3f}" for e, k, u in contrib[:4]))
