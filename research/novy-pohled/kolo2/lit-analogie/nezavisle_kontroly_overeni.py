"""
Nezavisle kontroly (oponent) k README slozky lit-analogie.
(a) F_4[x]: pocty cyklu zkracene mapy T(f) = ((x+1) f - f(0))/x, jina implementace
    (polynom jako cislo v soustave o zakladu 4, funkcionalni graf na polynomech stupne d).
(b) Velikostni filtr (Lagarias Veta 3.5) pro n = 12..16: nahrdelniky, vse presne (Fraction).
(c) F_2[x]: varianta s konstantou 1+x (obdoba 3n-1 = 3n+1-2, "2" ~ x):
    T'(f) = f/x pro f(0)=0, jinak ((x+1) f + 1 + x)/x = (x+1)(f+1)/x.  Hledame cykly.
(d) F_2[x], HMYZ: prumerna doba do 1 pro polynomy stupne presne n (kontrola tvrzeni ~2n).
"""
from fractions import Fraction
from collections import Counter
from itertools import product

# ---------- (a) F_4 ----------
ADD = [[a ^ b for b in range(4)] for a in range(4)]
def mul4(a, b):
    r = 0
    for i in range(2):
        if (b >> i) & 1:
            r ^= a << i
    if r & 4:
        r ^= 0b111
    return r

def T4(coeffs):
    # coeffs: list a_0..a_d (a_d != 0); vrati novy seznam nebo None, kdyz stupen klesne
    if coeffs[0] == 0:
        return None  # sudy krok snizi stupen -> mimo cyklus daneho stupne
    d = len(coeffs) - 1
    g = [0] * (d + 2)
    for i, a in enumerate(coeffs):
        g[i] ^= a
        g[i + 1] ^= a
    g[0] ^= coeffs[0]   # minus f(0) = plus f(0) v char 2
    assert g[0] == 0
    return g[1:]

def enc(c):
    return sum(a * 4 ** i for i, a in enumerate(c))

def cycles_F4(d):
    nodes = []
    for tail in product(range(4), repeat=d):
        for lead in range(1, 4):
            nodes.append(list(tail) + [lead])
    succ = {}
    for c in nodes:
        t = T4(c)
        succ[enc(c)] = enc(t) if t is not None and len(t) == d + 1 else None
    color = {}
    cnt = Counter()
    for v0 in succ:
        if v0 in color:
            continue
        path = []
        v = v0
        while v is not None and v not in color:
            color[v] = 1
            path.append(v)
            v = succ[v]
        if v is not None and color.get(v) == 1 and v in path:
            i = path.index(v)
            cnt[len(path) - i] += 1
        for w in path:
            color[w] = 2
    return cnt

tot = Counter()
for d in range(0, 8):
    c = cycles_F4(d)
    tot.update(c)
print("(a) F_4, stupne 0..7, cykly (delka: pocet):", dict(sorted(tot.items())))

# ---------- (b) velikostni filtr ----------
def xv(v):
    n, l = len(v), sum(v)
    N = 0
    after = 0
    for j in range(n - 1, -1, -1):
        if v[j]:
            N += 2 ** j * 3 ** after
            after += 1
    return Fraction(N, 2 ** n - 3 ** l)

for n in range(12, 17):
    seen = set()
    pos = posok = neg = negok = 0
    for v in product((0, 1), repeat=n):
        if not any(v):
            continue
        rots = [v[i:] + v[:i] for i in range(n)]
        key = min(rots)
        if key in seen:
            continue
        seen.add(key)
        xs = [xv(r) for r in rots]
        if xs[0] > 0:
            pos += 1
            posok += all(t >= 1 for t in xs)
        else:
            neg += 1
            negok += all(t <= -1 for t in xs)
    print(f"(b) n={n}: kladne nahrdelniky s |x|>=1 u vsech rotaci {posok}/{pos}, zaporne {negok}/{neg}")

# ---------- (c) F_2[x] s konstantou 1+x ----------
def Tp(f):  # f jako int, bity = koeficienty
    if f & 1 == 0:
        return f >> 1
    g = (f ^ (f << 1)) ^ 0b11    # (x+1) f + 1 + x
    assert g & 1 == 0
    return g >> 1

cyc = set()
for D in range(0, 15):
    for f in range(1 << D, 1 << (D + 1)):
        seen = {}
        g = f
        i = 0
        while g not in seen:
            seen[g] = i
            g = Tp(g)
            i += 1
        # cyklus obsahuje g
        c = [g]
        h = Tp(g)
        while h != g:
            c.append(h)
            h = Tp(h)
        cyc.add(min(c) if len(c) > 0 else g)
cyc_list = sorted(cyc)
print("(c) F_2[x], T'(f)=(x+1)(f+1)/x: cykly (nejmensi prvek jako cislo f(2)) pro starty stupne <=14:",
      [(m, bin(m)) for m in cyc_list])

# ---------- (d) prumerna doba HMYZ ----------
def H(f):
    if f & 1 == 0:
        return f >> 1
    return ((f ^ (f << 1)) ^ 1) >> 1

for n in (8, 12, 16, 18):
    s = 0
    for f in range(1 << n, 1 << (n + 1)):
        g = f
        t = 0
        while g != 1:
            g = H(g)
            t += 1
        s += t
    avg = s / (1 << n)
    print(f"(d) HMYZ: stupen {n}: prumerna doba do 1 = {avg:.3f}, pomer k n = {avg / n:.3f}")
