# OVERENI (oponent): test hypotezy z G1  <Xbar>_eps <= <Xbar>  (tj. znamenko plochy A = -znamenko d).
# Puvodni g1_prostor.py pocita ve float a testuje jen slova do delky 14 (max vyslo +3e-16, tedy "nula" je jen
# zaokrouhleni).  Tady:
#  (1) vsechna primitivni slova do delky KMAX (virtualni cykly, obe strany primky), gap pocitany ve float,
#      podezrele male hodnoty prepocitane v mpmath na 60 cislic;
#  (2) Christoffelova slova (dolni i horni) pro vsechny (k,u) u primky do k = 400 a pro sblizene zlomky log2 3;
#  (3) nahodna slova u primky pro k az 200.
# Pozn.: celociselny cyklus 3x+D se slovem w ma cleny S(rot_j w), tedy presne virtualni cyklus nasobeny |D|;
# vahy eps_j = ln(1 + D/(3 S_j)) jsou stejne.  Test na virtualnich cyklech tedy pokryva vsechny cykly 3x+d s d = D.
import math, random, sys
from fractions import Fraction
import mpmath as mp
mp.mp.dps = 60

def S_rot_all(w):
    """S(rot_j w) pro vsechna j presne (Horner: S(rot_{j+1}) z S(rot_j))."""
    k = len(w); u = sum(w); D = 2 ** k - 3 ** u
    def S_of(word):
        s = 0; i = 0
        for a, b in enumerate(word):
            if b: s += 3 ** (u - 1 - i) * 2 ** a; i += 1
        return s
    out = [S_of(w)]
    # x_{j+1} = T(x_j):  S_{j+1} = S_j/2 (w_j = 0) nebo (3 S_j + D)/2 (w_j = 1)   [d = sign(D), x = S/|D|]
    for j in range(k - 1):
        s = out[-1]
        out.append(s // 2 if w[j] == 0 else (3 * s + D) // 2)
    return out, D

def gap(w, prec=False):
    k = len(w); u = sum(w)
    S, D = S_rot_all(w)
    if prec:
        ln2, ln3 = mp.log(2), mp.log(3)
        log1p = lambda t: mp.log(1 + t)
        cv = lambda q: mp.mpf(q.numerator) / q.denominator
    else:
        ln2, ln3 = math.log(2), math.log(3)
        log1p = math.log1p
        cv = float
    hk = u * ln3 - k * ln2
    X = []; o = 0
    for j in range(k + 1):
        X.append(o * ln3 - j * ln2 - cv(Fraction(j, k)) * hk)
        if j < k: o += w[j]
    Xb = [(X[j] + X[j + 1]) / 2 for j in range(k)]
    # eps_j = ln(1 + D/(3 S_j))  (d = sign D, x_j = S_j/|D|  ->  d/(3x_j) = D/(3 S_j))
    eps = [log1p(cv(Fraction(D, 3 * S[j]))) if w[j] else 0 for j in range(k)]
    ge = sum(eps)
    return sum(e * x for e, x in zip(eps, Xb)) / ge - sum(Xb) / k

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

KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 18
out = open("g1_hypoteza_overeni.txt", "w")
def pr(*a):
    print(*a); print(*a, file=out); out.flush()

pr(f"(1) vsechna primitivni slova do delky {KMAX}")
worst = (-1e9, None); worstN = (-1e9, None); nsmall = 0; nprim = 0; nonneg = []
L = math.log2(3)
for k in range(2, KMAX + 1):
    for w in primitive_necklaces(k):
        if sum(w) <= 1: continue           # u = 1: plocha presne 0 (body na primce), viz OVERENI.md
        nprim += 1
        g = gap(w)
        if g > -1e-9:
            nsmall += 1
            gp = gap(w, prec=True)
            if gp >= 0: nonneg.append((k, sum(w), ''.join(map(str, w)), mp.nstr(gp, 8)))
            g = float(gp)
        if g > worst[0]: worst = (g, (k, sum(w), ''.join(map(str, w))))
        if abs(k - sum(w) * L) < 1 and g > worstN[0]: worstN = (g, (k, sum(w), ''.join(map(str, w))))
pr(f"   slov s u>=2: {nprim}, s |gap| < 1e-9 (prepocteno v mpmath): {nsmall}")
pr(f"   nejvetsi (nejmene zaporny) gap: {worst[0]:.6e} u slova {worst[1]}")
pr(f"   jen slova u primky (|k - u log2 3| < 1): nejvetsi gap {worstN[0]:.6e} u {worstN[1]}")
pr(f"   protipriklady (gap >= 0): {nonneg[:20]} (celkem {len(nonneg)})")

def christoffel(k, u, upper=False):
    if not upper:
        return [((j + 1) * u) // k - (j * u) // k for j in range(k)]
    return [-((-(j + 1) * u) // k) + ((-j * u) // k) for j in range(k)]

pr("\n(2) Christoffelova slova pro (k,u) u primky, gcd(k,u) = 1, k <= 400")
L = math.log2(3); worst2 = (-1e9, None); cnt = 0; bad2 = []
for k in range(3, 401):
    for u in (math.floor(k / L), math.ceil(k / L)):
        if u < 2 or 2 ** k == 3 ** u or math.gcd(k, u) > 1: continue   # gcd > 1: mocnina kratsiho slova
        for up in (False, True):
            w = christoffel(k, u, up)
            if sum(w) != u: continue
            cnt += 1
            g = gap(w) if k < 120 else float(gap(w, prec=True))
            if g > worst2[0]: worst2 = (g, (k, u, 'horni' if up else 'dolni'))
            if g >= 0: bad2.append((k, u, up, g))
pr(f"   testovano {cnt} slov; nejvetsi gap {worst2[0]:.6e} u {worst2[1]}; protipriklady: {bad2[:10]}")

pr("\n(3) nahodna slova u primky (k = 20..200, 300 slov pro kazde k po krocich 20)")
random.seed(1)
worst3 = (-1e9, None); bad3 = []
for k in range(20, 201, 20):
    for u in (math.floor(k / L), math.ceil(k / L)):
        for t in range(300):
            pos = set(random.sample(range(k), u)); w = [1 if j in pos else 0 for j in range(k)]
            g = gap(w) if k <= 60 else float(gap(w, prec=True))
            if g > worst3[0]: worst3 = (g, (k, u))
            if g >= 0: bad3.append((k, u, ''.join(map(str, w)), g))
pr(f"   nejvetsi gap {worst3[0]:.6e} u {worst3[1]}; protipriklady: {len(bad3)}")
for b in bad3[:5]: pr("     ", b)
