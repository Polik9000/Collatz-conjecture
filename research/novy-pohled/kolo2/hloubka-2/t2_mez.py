"""t2: delkova mez pro tridu phi(C) s min(a,b) >= 2 (cast B). Spusteni: nice python3 t2_mez.py

Veta (README, Dusledek B): je-li W (slovo cyklu 3x+d, n v Z) rotace phi(C), C Christoffelovo
s a, b >= 2 a E(X,Y) != 0, pak
      (*)   D(W)^2 < d^2 * 2^(K-U) * 3^U ,     coz implikuje  |Lambda| < |d| * 2^(-U/2),
kde K = |W|, U = u(W), Lambda = K ln 2 - U ln 3.

Skript:
 1. spocita retezovy zlomek log2 3 intervalovou aritmetikou (mpmath.iv, 2000 bitu) az za q > 10^40;
 2. pro kazde |d| odvodi z nejlepsich aproximaci (Lagrange: pro 0 < q < q_{n+1} je
    |q alpha - p| >= |q_n alpha - p_n|) horni mez U < Ubound(d) platnou pro U < 10^36;
    pro U >= 10^36 pouzije Marshallovu EffMeasure (|Lambda| > exp(-U/2^80)), ktera je v repu v Leanu;
 3. pro U < max(Ubound, 3000) projde presne (cela cisla) vsechna (K,U) splnujici (*);
 4. pro d = +-1 projde VSECHNA slova s pripustnymi (K,U), najde vsechny celociselne cykly
    (n v Z, obe znamenka) a overi, ze zadny nema reprezentaci phi(C) s min(a,b) >= 2;
 5. hruba verze jen z formalnich mezi repa (T0022: Lambda >= 2^-163 pro Lambda > 0, U < 10^36).
"""
from itertools import combinations
from math import gcd, log2, ceil
from mpmath import iv, mpf, mp, floor
from semena_lib import S, D, E, representations, strip23, is_primitive, canon_rot

iv.prec = 2000
mp.prec = 2000

# ---------- 1. retezovy zlomek log2 3 ----------
alpha = iv.log(3) / iv.log(2)
x = alpha
pq = []           # (a_n, p_n, q_n)
p_2, p_1, q_2, q_1 = 0, 1, 1, 0
while True:
    a_lo = int(floor(mpf(x.a)))
    a_hi = int(floor(mpf(x.b)))
    if a_lo != a_hi:
        raise SystemExit('nedostatecna presnost')
    a = a_lo
    p, q = a * p_1 + p_2, a * q_1 + q_2
    pq.append((a, p, q))
    p_2, p_1, q_2, q_1 = p_1, p, q_1, q
    if q > 10 ** 40:
        break
    x = 1 / (x - a)
cf = [t[0] for t in pq]
print('retezovy zlomek log2 3 (prvnich 40 clenu):', cf[:40])
print('pocet clenu do q > 10^40:', len(pq), ' nejvetsi clen:', max(cf))

# kontrola prvnich sblizenych zlomku celociselne: p/q strida strany alpha
ok_side = all(((2 ** p > 3 ** q) == (i % 2 == 1)) for i, (a, p, q) in enumerate(pq) if q < 10 ** 5)
print('kontrola stran 2^p vs 3^q pro sblizene zlomky s q < 10^5 (lichy index nad):', ok_side)

deltas = []
for (a, p, q) in pq:
    dl = abs(q * alpha - p)
    deltas.append(dl)
LN2 = iv.log(2)


def ubound(dabs, Umin=3000):
    """Nejvetsi U v [Umin, 10^36), ktere nejlepsi aproximace NEvylouci (0 = zadne)."""
    best = 0
    for n in range(1, len(pq) - 1):
        qn, qn1 = pq[n][2], pq[n + 1][2]
        if qn1 <= Umin:
            continue
        if qn > 10 ** 36:
            break
        dn = deltas[n]
        # pro U v [max(qn,Umin), qn1): nutne |d| 2^(-U/2)/ln2 > dn  =>  U < 2 log2(|d|/(dn ln2))
        lim = 2 * iv.log(iv.mpf(dabs) / (dn * LN2)) / LN2
        limhi = int(floor(mpf(lim.b))) + 1
        if limhi >= max(qn, Umin):          # rozsah [max(qn,Umin), qn1) neni prazdny
            best = max(best, min(qn1 - 1, limhi))
    return best


def admissible(K, U, d):
    Dv = 2 ** K - 3 ** U
    return Dv != 0 and Dv * Dv < d * d * 2 ** (K - U) * 3 ** U


def admissible_pairs(dabs, Umax):
    out = []
    for U in range(1, Umax + 1):
        kf = (3 ** U).bit_length() - 1        # floor(U log2 3)
        m = int(ceil(dabs * 2 ** (-U / 2) / 0.69314718 + 1))
        for K in range(max(U, kf - m), kf + m + 2):
            if admissible(K, U, dabs):
                out.append((K, U))
    return out


print()
print('2-3. pripustne (K,U) pro tridu min(a,b) >= 2; sloupec ocas(CF) = nejvetsi U v [3000, 10^36), ktere')
print('     retezove zlomky nevylouci (0 = zadne); U < 3000 se prochazi presne celymi cisly')
print(f"{'|d|':>5} {'ocas(CF)':>10} {'U0':>4} {'K0':>4} {'U0(D>0)':>8} {'K0(D>0)':>8} {'U0(D<0)':>8} {'K0(D<0)':>8}  pripustne (K,U)")
table = {}
for dabs in [1, 5, 7, 11, 13, 17, 19, 23, 25, 29, 31, 35, 37, 41, 43, 47, 49, 53, 55, 59, 61, 65, 67, 71, 73,
             77, 79, 83, 85, 89, 91, 95, 97, 101, 1001, 5001]:
    ub = ubound(dabs)
    Umax = max(ub, 3000)
    pairs = admissible_pairs(dabs, Umax)
    pos = [(K, U) for (K, U) in pairs if 2 ** K > 3 ** U]
    neg = [(K, U) for (K, U) in pairs if 2 ** K < 3 ** U]
    U0 = max(U for K, U in pairs)
    K0 = max(K for K, U in pairs)
    U0p = max([U for K, U in pos], default=0)
    K0p = max([K for K, U in pos], default=0)
    U0n = max([U for K, U in neg], default=0)
    K0n = max([K for K, U in neg], default=0)
    table[dabs] = pairs
    shown = pairs if len(pairs) <= 14 else pairs[:6] + ['...'] + pairs[-4:]
    print(f'{dabs:>5} {ub:>10} {U0:>4} {K0:>4} {U0p:>8} {K0p:>8} {U0n:>8} {K0n:>8}  {shown}')

# ---------- 5. hruba verze z formalnich mezi repa ----------
print()
print('5. hruba verze (d = 1, Lambda > 0): T0022 dava Lambda >= 2^-163 pro U < 10^36,')
print('   z |Lambda| < 2^(-U/2) plyne U < 326; presne projiti U <= 325, K = ceil(U log2 3):')
crude = [(K, U) for (K, U) in admissible_pairs(1, 325) if 2 ** K > 3 ** U]
print('   pripustne (K,U) s D > 0:', crude)

# ---------- 4. d = +-1: vsechny cykly s pripustnymi (K,U) ----------
print()
print('4. d = +-1: vycerpavajici hledani cyklu (n v Z) se vsemi pripustnymi (K,U):')
allc = {}
nwords = 0
for (K, U) in table[1]:
    Dv = 2 ** K - 3 ** U
    for ones in combinations(range(K), U):
        w = ['0'] * K
        for i in ones:
            w[i] = '1'
        w = ''.join(w)
        nwords += 1
        s = S(w)
        if s % Dv == 0:
            n = s // Dv          # cyklus 3x+1 se startem n (a cyklus 3x-1 se startem -n)
            allc.setdefault(canon_rot(w), set()).add(n)
print(f'   prohledano {nwords} slov; ruznych cyklickych slov s celym n: {len(allc)}')
bad = 0
for w, ns in sorted(allc.items(), key=lambda t: (len(t[0]), t[0])):
    reps = representations(w)
    cls2 = [(r, X, Y, a, b) for (r, X, Y, a, b) in reps if min(a, b) >= 2 and E(X, Y) != 0]
    prim = is_primitive(w)
    print(f'   slovo {w} (K={len(w)}, U={w.count("1")}, primitivni={prim}), n pro 3x+1: {sorted(ns)}'
          f'  reprezentaci |C|>=3: {len(reps)}, z toho min(a,b)>=2 a E!=0: {len(cls2)}')
    bad += len(cls2)
print('   CELKEM reprezentaci ve vylucovane tride:', bad, '(ocekavano 0)')
