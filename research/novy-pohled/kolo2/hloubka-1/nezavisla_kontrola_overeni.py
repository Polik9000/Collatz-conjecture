"""Nezavisla kontrola zpravy hloubka-1 (oponent).  NEPOUZIVA spolecne.py.

Vse presnou celociselnou aritmetikou (Python int, Fraction).
Spusteni (ze slozky hloubka-1):
    nice python3 nezavisla_kontrola_overeni.py > nezavisla_kontrola_overeni_vystup.txt

Co se kontroluje jinou cestou nez v puvodnich skriptech:
 (1) Christoffelova slova generuji Sternovym-Brocotovym stromem (dvojice (c1,c2) -> (c1, c1c2), (c1c2, c2))
     a exponent ve Vete F sleduji rekurzivne; srovnani s vzorcem floor((i+1)u/k) - floor(iu/k).
 (2) NSD(S(c), D(c)) = 1 pro k <= 400 a vsechny rotace pro k <= 80; p = 3, 5, 7, 9 (p = 9 slozene).
 (3) Vycet cyklu 3x+d pro VSECHNA licha d, |d| <= 51, vcetne d delitelnych 3 (zprava je vynechala),
     Brentovou metodou bez pameti cele drahy; Christoffelovost testuji vyvazenosti (balanced),
     ne porovnanim s c(k,u).  Kontrola: vyvazeny primitivni cyklus => (2^k - 3^u) | d.
 (4) 3n-1 (= zrcadlo 3x+1), 3x+5, 5x+1: vyvazenost slov konkretnich cyklu.
 (5) Vzdalenost slova cyklu 17 (3n-1) od tridy c(11,7): BFS po linearnich slovech (ne kanonickych).
 (6) Poloha x_c v racionalnim cyklu (max/min) pro k <= 100 a Veta M pro k <= 70.
 (7) Rust poctu unimodularnich trid (z ulozeneho vystupu d_unimod_vystup.txt): odhad exponentu.
"""
from fractions import Fraction
from math import gcd, log
import re
import os


def S(w, p=3):
    u = sum(w)
    s, i = 0, 0
    for a, b in enumerate(w):
        if b:
            s += p ** (u - 1 - i) << a
            i += 1
    return s


def D(w, p=3):
    return (1 << len(w)) - p ** sum(w)


def E(X, Y, p=3):
    return S(X, p) * D(Y, p) - S(Y, p) * D(X, p)


def floor_christ(k, u):
    return tuple((i + 1) * u // k - i * u // k for i in range(k))


# ---------------------------------------------------------------- (1)
print("(1) Sternuv-Brocotuv strom: c(k,u) jako zretezeni rodicu, Veta F s rekurzivne sledovanym exponentem")
KMAX = 130
# uzel: (k1,u1,c1, k2,u2,c2, a, b) kde E(c1,c2) = -2^a 3^b (ocekavano a = k2-1, b = u1)
stack = [((1, 0, (0,)), (1, 1, (1,)), 0, 0)]
nodes = 0
bad_word = bad_E = bad_exp = 0
while stack:
    (k1, u1, c1), (k2, u2, c2), a, b = stack.pop()
    for p in (3, 5):
        e = E(c1, c2, p)
        if e != -(2 ** a) * p ** b:
            bad_E += 1
    if (a, b) != (k2 - 1, u1):
        bad_exp += 1
    k, u = k1 + k2, u1 + u2
    if k > KMAX:
        continue
    c = c1 + c2
    nodes += 1
    if c != floor_christ(k, u):
        bad_word += 1
    # levy potomek (c1, c): E(c1, c1 c2) = 2^{k1} E  ;  pravy potomek (c, c2): E(c1c2, c2) = 3^{u2} E
    stack.append(((k1, u1, c1), (k, u, c), a + k1, b))
    stack.append(((k, u, c), (k2, u2, c2), a, b + u2))
print(f"    uzlu (k <= {KMAX}): {nodes}; c1c2 != floor-vzorec: {bad_word}; "
      f"E(c1,c2) != -2^a p^b (p=3,5): {bad_E}; (a,b) != (k2-1,u1): {bad_exp}")

# ---------------------------------------------------------------- (2)
print("(2) NSD(S(c), D(c)) = 1")
for p, K, Krot in ((3, 400, 80), (5, 200, 50), (7, 150, 40), (9, 120, 30)):
    cnt = bad = badrot = 0
    for k in range(1, K + 1):
        for u in range(1, k + 1):
            if gcd(k, u) != 1:
                continue
            c = floor_christ(k, u)
            d_ = abs(D(c, p))
            cnt += 1
            if gcd(S(c, p), d_) != 1:
                bad += 1
            if k <= Krot:
                for r in range(k):
                    if gcd(S(c[r:] + c[:r], p), d_) != 1:
                        badrot += 1
    print(f"    p={p}: {cnt} dvojic (k <= {K}), NSD != 1: {bad}; rotace (k <= {Krot}) NSD != 1: {badrot}")


# ---------------------------------------------------------------- (3)
def T(n, d, p=3):
    return n >> 1 if n % 2 == 0 else (p * n + d) >> 1


def balanced_cyclic(w):
    """Cyklicky vyvazene: kazde dva cyklicke faktory stejne delky maji pocet jednicek lisici se nejvys o 1."""
    k = len(w)
    ww = w + w
    for L in range(1, k):
        cnts = {sum(ww[i:i + L]) for i in range(k)}
        if max(cnts) - min(cnts) > 1:
            return False
    return True


def primitive(w):
    k = len(w)
    return all(w != w[q:] + w[:q] for q in range(1, k) if k % q == 0)


def christoffel_class(w):
    """Primitivni + cyklicky vyvazene <=> rotace c(k,u), gcd(k,u)=1 (klasicka charakterizace)."""
    return primitive(w) and balanced_cyclic(w)


def find_cycle_brent(n, d, p=3, lim=10 ** 15, maxsteps=10 ** 6):
    """Brentuv algoritmus: vrati nejmensi prvek cyklu, do ktereho draha z n spadne (nebo None)."""
    power = lam = 1
    tort = n
    hare = T(n, d, p)
    steps = 0
    while tort != hare:
        if power == lam:
            tort = hare
            power *= 2
            lam = 0
        hare = T(hare, d, p)
        lam += 1
        steps += 1
        if abs(hare) > lim or steps > maxsteps:
            return None
    # hare je na cyklu delky lam
    xs = [hare]
    m = T(hare, d, p)
    while m != hare:
        xs.append(m)
        m = T(m, d, p)
    return min(xs)


def cycle_members(m, d, p=3):
    xs = [m]
    x = T(m, d, p)
    while x != m:
        xs.append(x)
        x = T(x, d, p)
    return xs


print("(3) Vycet cyklu 3x+d, d liche, 1 <= d <= 51 (zaporna d = zrcadlo), starty |n| <= 20000, Brent")
NST = 20000
tot_bad = 0
tot_chr = 0
lines = []
for d in range(1, 52, 2):
    mins = set()
    lost = 0
    for n in range(-NST, NST + 1):
        if n == 0:
            continue
        r = find_cycle_brent(n, d)
        if r is None:
            lost += 1
        else:
            mins.add(r)
    nchr = 0
    for m in sorted(mins):
        xs = cycle_members(m, d)
        w = tuple(x & 1 for x in xs)
        k, u = len(w), sum(w)
        Dw = D(w)
        assert xs[0] * Dw == d * S(w), (d, xs[:3])
        if u == 0:
            continue
        if christoffel_class(w):
            nchr += 1
            if d % Dw != 0:
                tot_bad += 1
                print("    CHYBA: vyvazeny cyklus s D nedelicim d", d, m, k, u, Dw)
    # opacny smer: kazde (k,u), gcd = 1, |D| | d  => cyklus se spravnym znamenkem
    for k in range(1, 60):
        for u in range(1, k + 1):
            if gcd(k, u) != 1:
                continue
            Dw = 2 ** k - 3 ** u
            if d % Dw:
                continue
            c = floor_christ(k, u)
            n = d * S(c) // Dw
            if (n > 0) != (d * Dw > 0):
                tot_bad += 1
            xs = cycle_members(n, d)
            if len(xs) != k or min(xs) not in mins and min(abs(x) for x in xs) <= NST:
                tot_bad += 1
                print("    CHYBA opacny smer", d, k, u)
    tot_chr += nchr
    lines.append(f"d={d:2d}: cyklu {len(mins):2d}, vyvazenych (Christoffel) {nchr}, ztracenych drah {lost}")
for ln in lines:
    print("    " + ln)
print(f"    celkem vyvazenych cyklu: {tot_chr}; chyb: {tot_bad}")

# ---------------------------------------------------------------- (4)
print("(4) Konkretni cykly")
for d, starts in ((1, (-1, 1, -5, -17)), (5, (1, 5, 19, 23, 187, 347, -85))):
    for n in starts:
        xs = cycle_members(n, d)
        w = tuple(x & 1 for x in xs)
        k, u = len(w), sum(w)
        print(f"    3x+{d}, cyklus pres {n}: k={k}, u={u}, D={D(w)}, vyvazeny={christoffel_class(w)}, "
              f"D|d: {d % D(w) == 0}")
print("    (3n-1 na kladnych = zrcadlo 3x+1 na zapornych: {1}, {5,7,10}, 17)")
for n in (1, 5, 17):
    xs = []
    m = n
    while True:
        xs.append(m)
        m = (3 * m - 1) // 2 if m % 2 else m // 2
        if m == n:
            break
    w = tuple(x & 1 for x in xs)
    print(f"    3n-1, cyklus pres {n}: {sorted(xs)}, k={len(w)}, u={sum(w)}, D={D(w)}, vyvazeny={christoffel_class(w)}")
for n in (-1, 1, 13, 17):
    xs = cycle_members(n, 1, 5)
    w = tuple(x & 1 for x in xs)
    print(f"    5x+1, cyklus pres {n}: k={len(w)}, u={sum(w)}, D=2^k-5^u={D(w, 5)}, vyvazeny={christoffel_class(w)}")
sol = [(k, u) for k in range(1, 300) for u in range(1, k + 1) if abs(2 ** k - 5 ** u) == 1]
print(f"    |2^k - 5^u| = 1 pro k < 300, u >= 1: {sol}")
sol3 = [(k, u, 2 ** k - 3 ** u) for k in range(1, 300) for u in range(1, k + 1) if abs(2 ** k - 3 ** u) == 1]
print(f"    |2^k - 3^u| = 1 pro k < 300, u >= 1: {sol3}")


# ---------------------------------------------------------------- (5)
def lin_neighbors(w):
    k = len(w)
    for q in range(k):
        r = (q + 1) % k
        if w[q] != w[r]:
            v = list(w)
            v[q], v[r] = v[r], v[q]
            yield tuple(v)


def rots(w):
    return {w[r:] + w[:r] for r in range(len(w))}


w17 = []
m = 17
while True:
    w17.append(m & 1)
    m = (3 * m - 1) // 2 if m & 1 else m // 2
    if m == 17:
        break
w17 = tuple(w17)
target = rots(w17)
start = floor_christ(11, 7)
dist = {start: 0}
front = [start]
found = None
while front and found is None:
    nxt = []
    for w in front:
        for v in lin_neighbors(w):
            if v not in dist:
                dist[v] = dist[w] + 1
                if v in target:
                    found = dist[v]
                nxt.append(v)
    front = nxt
print(f"(5) cyklus 17 (3n-1): slovo {''.join(map(str, w17))}; nejmensi pocet cyklickych sousednich vymen "
      f"od c(11,7) do nektere rotace: {found}")

# ---------------------------------------------------------------- (6)
st = {"D>0: x_c max": 0, "D>0: jinak": 0, "D<0: x_c min": 0, "D<0: jinak": 0}
for k in range(2, 101):
    for u in range(1, k):
        if gcd(k, u) != 1:
            continue
        c = floor_christ(k, u)
        Ss = [S(c[r:] + c[:r]) for r in range(k)]
        if D(c) > 0:
            st["D>0: x_c max" if Ss[0] == max(Ss) else "D>0: jinak"] += 1
        else:
            st["D<0: x_c min" if Ss[0] == max(Ss) else "D<0: jinak"] += 1
print(f"(6) poloha x_c = S(c)/D(c) v racionalnim cyklu, k <= 100: {st}")
L32 = log(2) / log(3)
for side in (1, -1):
    pts = sorted((Fraction(u, k), k, u) for k in range(1, 71) for u in range(0, k + 1)
                 if gcd(k, u) == 1 and side * (2 ** k - 3 ** u) > 0)
    xs = [Fraction(S(floor_christ(k, u)), D(floor_christ(k, u))) for _, k, u in pts]
    dec = sum(1 for a, b in zip(xs, xs[1:]) if not b > a)
    print(f"    Veta M, strana D {'>' if side > 0 else '<'} 0, k <= 70: {len(pts)} bodu, poruseni monotonie: {dec}")

# ---------------------------------------------------------------- (7)
fn = os.path.join(os.path.dirname(os.path.abspath(__file__)), "d_unimod_vystup.txt")
if os.path.exists(fn):
    data = {}
    for line in open(fn):
        mm = re.match(r"\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+([\d.]+)\s+([\d.]+)", line)
        if mm:
            data[int(mm.group(1))] = int(mm.group(3))
    print("(7) pocet unimodularnich trid U(k) a lokalni exponent log(U(k)/U(k-4))/log(k/(k-4)):")
    for k in range(10, 23):
        if k in data and k - 4 in data:
            print(f"    k={k}: U={data[k]}, exponent ~ {log(data[k] / data[k - 4]) / log(k / (k - 4)):.2f}")
