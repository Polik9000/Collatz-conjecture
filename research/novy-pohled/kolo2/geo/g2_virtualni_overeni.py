# OVERENI (oponent): G2 na vsech virtualnich cyklech.
# README tvrdi, ze meze G2 plati i pro vsech 2537 virtualnich cyklu, ale g5_teziste.py (g2_checks) testuje jen
# vetu 2.1 (|E_j| <= delta2), ne vetu 2.3 (nevyvazenost <= floor(2W + delta2)).  Tady testujeme obe,
# pro vsechna primitivni slova do delky KMAX, a navic zesilenou verzi dusledku (i):
#   staci delta2 < 1/u (ne 1/(2u)), protoze |E_a - E_b| <= delta2 pro vsechna a, b.
import math, sys
from fractions import Fraction

def S_rot_all(w):
    k = len(w); u = sum(w); D = 2 ** k - 3 ** u
    s = 0; i = 0
    for a, b in enumerate(w):
        if b: s += 3 ** (u - 1 - i) * 2 ** a; i += 1
    out = [s]
    for j in range(k - 1):
        s = out[-1]; out.append(s // 2 if w[j] == 0 else (3 * s + D) // 2)
    return out, D

def primitive_necklaces(k):
    seen = set()
    for m in range(1, 1 << k):
        w = tuple((m >> j) & 1 for j in range(k))
        c = min(w[j:] + w[:j] for j in range(k))
        if c in seen: continue
        if any(k % p == 0 and c == c[p:] + c[:p] for p in range(1, k)): continue
        seen.add(c)
        if 2 ** k == 3 ** sum(c): continue
        yield list(c)

def balance(v):
    u = len(v); worst = 0
    for L in range(1, u):
        sums = [sum(v[(i + t) % u] for t in range(L)) for i in range(u)]
        worst = max(worst, max(sums) - min(sums))
    return worst

def cyc_eq(a, b):
    n = len(a); return any(a[i:] + a[:i] == b for i in range(n))

KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 16
out = open("g2_virtualni_overeni.txt", "w")
def pr(*x):
    print(*x); print(*x, file=out)

tot = 0; v21 = 0; v23 = 0; tight = 0; rot_tested = 0; rot_bad = 0; rot_tested_half = 0
maxpair = 0.0
for k in range(2, KMAX + 1):
    for w in primitive_necklaces(k):
        u = sum(w)
        if u < 2: continue
        S, D = S_rot_all(w)
        idx = [j for j in range(k) if w[j]]
        ms = [S[j] / abs(D) for j in idx]          # liche cleny virtualniho cyklu (kladne zlomky, zde float)
        v = [(idx[(i + 1) % u] - idx[i]) % k or k for i in range(u)]
        d2 = abs(k - u * math.log2(3))
        th = [math.log2(m) for m in ms]
        E = [((th[j] - th[0] - j * k / u + 0.5) % 1) - 0.5 for j in range(u)]
        tot += 1
        if max(abs(e) for e in E) > d2 + 1e-9: v21 += 1
        # |E_a - E_b| (bez redukce mod 1, pres skutecne soucty eta) -- zesilena mez
        eta = [math.log2(1 + (1 if D > 0 else -1) / (3 * m)) for m in ms]
        P = [0.0]
        for e in eta: P.append(P[-1] + e)
        Eraw = [P[j] - j / u * P[u] for j in range(u)]
        maxpair = max(maxpair, (max(Eraw) - min(Eraw)) / d2)
        W = math.log2(max(ms) / min(ms))
        b = balance(v); bound = math.floor(2 * W + d2 + 1e-12)
        if b > bound: v23 += 1
        if b == bound: tight += 1
        if math.gcd(k, u) == 1 and d2 < 1 / u:
            rot_tested += 1
            if d2 < 1 / (2 * u): rot_tested_half += 1
            frac = [t % 1 for t in th]
            pred = sorted(range(u), key=lambda j: ((th[0] + j * k / u) % 1))
            real = sorted(range(u), key=lambda j: frac[j])
            if not cyc_eq(pred, real): rot_bad += 1
pr(f"primitivni slova do delky {KMAX} s u >= 2 (virtualni cykly): {tot}")
pr(f"  poruseni vety 2.1 (|E_j| <= delta2): {v21}")
pr(f"  poruseni vety 2.3 (nevyvazenost <= floor(2W + delta2)): {v23};  mez dosazena s rovnosti u {tight} slov")
pr(f"  max (max E - min E)/delta2 = {maxpair:.6f}  (<= 1 potvrzuje |E_a - E_b| <= delta2)")
pr(f"  gcd = 1 a delta2 < 1/u: {rot_tested} slov (z toho {rot_tested_half} s delta2 < 1/(2u)); poradi neni rotacni u {rot_bad}")
