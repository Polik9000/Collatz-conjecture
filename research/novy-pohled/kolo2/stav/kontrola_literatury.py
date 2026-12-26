"""Kontrola tvrzeni z literatura.md (a README ostatnich slozek), ktera jdou overit vypoctem.
Presna celociselna aritmetika. Beh: nice python3 kontrola_literatury.py  (cca 1-3 minuty)."""
import sys, itertools
from fractions import Fraction

def T(n, d):            # zkracene zobrazeni: n/2 nebo (3n+d)/2
    return n // 2 if n % 2 == 0 else (3 * n + d) // 2

def cycles_upto(d, N, cap=10**4):
    """vsechny cykly T_d, jejichz nejmensi clen je <= N (kladna cisla).
    Pro kazde n iterujeme, dokud hodnota neklesne pod n (pak je n v povodi mensiho cisla)
    nebo se nevrati na n (pak n je minimum cyklu). cap = ochrana proti divergenci."""
    found = []; suspicious = []
    for n in range(1, N + 1):
        m = T(n, d); steps = 1
        while m > n and steps < cap:
            m = T(m, d); steps += 1
        if m == n:
            c = [n]; x = T(n, d)
            while x != n: c.append(x); x = T(x, d)
            found.append(c)
        elif m > n:
            suspicious.append(n)
    return found, suspicious

print("=== 1. Cykly 3n+d (zkracene T), nejmensi clen <= N")
for d, N in [(1, 10**6), (-1, 10**6), (5, 10**6)]:
    cyc, sus = cycles_upto(d, N)
    print(f"d={d:+d}, N={N}: {len(cyc)} cyklu; minima {[c[0] for c in cyc]}; "
          f"delky (k) {[len(c) for c in cyc]}; liche kroky (u) {[sum(x % 2 for x in c) for c in cyc]}; "
          f"nedobehlo (cap) {len(sus)}")
    for c in cyc:
        if len(c) <= 12: print("    ", c)

# cyklus pres 17 u 3n-1 presne jak ho uvadi literatura.md
c17 = [17]; x = T(17, -1)
while x != 17: c17.append(x); x = T(x, -1)
assert c17 == [17, 25, 37, 55, 82, 41, 61, 91, 136, 68, 34], c17
print("3n-1: cyklus pres 17 =", c17, "delka", len(c17), "(literatura.md OK; prepis/README.md pise 'delky 17' = CHYBA)")
# v nezkracene verzi (3n-1 bez deleni): delka k+u
full = len(c17) + sum(x % 2 for x in c17)
print("   v nezkracene verzi (3n-1, n/2) ma delku", full)

print("\n=== 2. Multiplikator 3^u/2^k a identita 2^k/3^u = prod(1 + d/(3n)) pres liche cleny")
for d, starts in [(1, [1]), (-1, [1, 5, 17]), (5, [1, 5, 19, 23, 187, 347])]:
    for s in starts:
        c = [s]; x = T(s, d)
        while x != s: c.append(x); x = T(x, d)
        k, u = len(c), sum(x % 2 for x in c)
        prod = Fraction(1)
        for n in c:
            if n % 2: prod *= Fraction(3 * n + d, 3 * n)
        assert prod == Fraction(2**k, 3**u)
        print(f"d={d:+d} cyklus od {s}: k={k}, u={u}, 3^u/2^k = {Fraction(3**u, 2**k)} = {float(Fraction(3**u,2**k)):.6f}  "
              f"({'pritahuje' if 3**u < 2**k else 'odpuzuje'})")

print("\n=== 3. F2[t]: T(f) = f/t pro t|f, jinak (m f + 1)/t")
def clmul(a, b):
    r = 0
    while b:
        if b & 1: r ^= a
        a <<= 1; b >>= 1
    return r
def Tm(f, m):
    return f >> 1 if f & 1 == 0 else (clmul(m, f) ^ 1) >> 1
def pstr(f):
    if f == 0: return "0"
    terms = []
    for i in range(f.bit_length() - 1, -1, -1):
        if (f >> i) & 1: terms.append("1" if i == 0 else ("t" if i == 1 else f"t^{i}"))
    return "+".join(terms)

def all_cycles(m, maxdeg, cap=10**5):
    """cykly dosazitelne z polynomu stupne <= maxdeg (f != 0); vraci set frozenset cyklu a pocet
    polynomu, jejichz draha prekrocila cap kroku (kandidati na divergenci)"""
    color = {}; cycles = set(); escaped = 0
    for f0 in range(1, 1 << (maxdeg + 1)):
        if f0 in color: continue
        path = []; pos = {}; f = f0; steps = 0
        while f not in color and f not in pos and steps < cap:
            pos[f] = len(path); path.append(f); f = Tm(f, m); steps += 1
        if steps >= cap:
            escaped += 1; tag = "esc"
        elif f in pos:
            cyc = path[pos[f]:]; mn = min(cyc)
            i = cyc.index(mn); cyc = tuple(cyc[i:] + cyc[:i]); cycles.add(cyc); tag = cyc
        else:
            tag = color[f]
        for g in path: color[g] = tag
    return cycles, escaped

m1 = 0b11            # t + 1
cyc, esc = all_cycles(m1, 18)
print("m = t+1, vsechny f != 0 stupne <= 18:", "cykly:", [[pstr(x) for x in c] for c in cyc], " unikle:", esc)
# stupen nikdy neroste a lichy krok ho zachova
for f in range(1, 1 << 14):
    g = Tm(f, m1)
    assert g.bit_length() == f.bit_length() - (1 if f & 1 == 0 else 0)
print("m = t+1: deg T(f) = deg f - [f sude] pro vsechna f stupne < 14: OK")

m2 = 0b111           # t^2 + t + 1
# (puvodne stupen <= 16 a cap 10^5: bezelo pres 15 minut a vypisovalo stovky dlouhych cyklu -> zmenseno)
import collections
cyc, esc = all_cycles(m2, 12, cap=2 * 10**4)
print("m = t^2+t+1, vsechny f != 0 stupne <= 12: pocet ruznych cyklu", len(cyc),
      " drah neuzavrenych do 2*10^4 kroku:", esc)
print("   pocty cyklu podle delky:", sorted(collections.Counter(len(c) for c in cyc).items()))
for c in sorted(cyc, key=len)[:3]:
    print(f"   delka {len(c)}: {[pstr(x) for x in c]}")

# bijekce paritnich slov: pro polynomy stupne < n je prvnich n parit bijekce na {0,1}^n
for m, n in [(m1, 12), (m2, 12), (0b1011, 12)]:
    seen = set()
    for f in range(1 << n):
        w = 0; g = f
        for j in range(n):
            w |= (g & 1) << j; g = Tm(g, m)
        seen.add(w)
    print(f"m = {pstr(m)}: prvnich {n} parit polynomu stupne < {n}: {len(seen)} ruznych z {1<<n} "
          f"({'bijekce' if len(seen) == 1 << n else 'NENI bijekce'})")

# stupen 3: rostou drahy? (heuristika k tvrzeni 'deg m > 3 ... nekonecna doba zastaveni')
import random
rng = random.Random(1)
for m in [0b1011, 0b1101, 0b10011]:
    grew = 0
    for _ in range(200):
        f = rng.getrandbits(20) | (1 << 20)
        for _ in range(2000): f = Tm(f, m)
        grew += f.bit_length() > 200
    print(f"m = {pstr(m)} (stupen {m.bit_length()-1}): z 200 nahodnych f stupne 20 ma po 2000 krocich stupen > 200: {grew}")
