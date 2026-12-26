"""
Kontrola vzorce Behajaina-Paran (Finite Fields Appl. 91 (2023); arXiv 2312.00390, Thm 2.12)
pro pocet cyklu zobrazeni Collatzova typu nad F_q[x]:

    T(f) = f/x                  kdyz f(0) = 0,
    T(f) = ((x+1) f - f(0))/x   kdyz f(0) != 0        (zkracena forma: jeden lichy krok)

Behajaina-Paran pocitaji nezkracenou formu f -> (x+1)f - f(0), f -> f/x.  Jejich cykly:
  q-1 cyklu delky 2 (a, ax)                       = v zkracene forme pevne body a (konstanty),
  ((q-1)^(p^k) - (q-1)^(p^(k-1))) / p^k cyklu delky 2 p^k  = v zkracene forme cykly delky p^k,
kde p = charakteristika.  Periodicky polynom stupne d ma k = 1 + floor(log_p d).

Pro q = 2 je pocet netrivialnich cyklu 0 (Hicks-Mullen-Yucas-Zavislak; Snapp-Tracy).
Kontrolujeme i q = 4 (charakteristika 2, tedy -1 = +1, ale F_4^* ma 3 prvky).

Vypis: pro kazde q a kazdy stupen d pocet cyklu podle delky, vyctem vsech polynomu.
"""
from itertools import product
from collections import Counter

# ---------- aritmetika v F_q (q prvocislo nebo q = 4) ----------
def make_field(q):
    if q == 4:
        # prvky 0,1,2,3 = 0, 1, t, t+1 nad F2, t^2 = t + 1
        add = lambda a, b: a ^ b
        def mul(a, b):
            r = 0
            # polynomialni nasobeni nad F2 a redukce t^2 = t+1
            for i in range(2):
                if (b >> i) & 1:
                    r ^= a << i
            if r & 4:
                r ^= 0b111
            return r
        neg = lambda a: a
        p = 2
    else:
        add = lambda a, b: (a + b) % q
        mul = lambda a, b: (a * b) % q
        neg = lambda a: (-a) % q
        p = q
    return add, mul, neg, p


def T(f, q, F):
    """f = tuple koeficientu (a_0, ..., a_d), a_d != 0"""
    add, mul, neg, p = F
    if f[0] == 0:
        return f[1:]
    # (x+1) f - f(0) : koeficienty b_i = a_{i-1} + a_i, b_0 = a_0 - a_0 = 0, b_{d+1} = a_d
    d = len(f) - 1
    g = [0] * (d + 2)
    for i in range(d + 1):
        g[i] = add(g[i], f[i])
        g[i + 1] = add(g[i + 1], f[i])
    g[0] = add(g[0], neg(f[0]))
    assert g[0] == 0
    return tuple(g[1:])


def cycles_of_degree(q, d):
    F = make_field(q)
    # mnozina polynomu stupne presne d s f(0) != 0; cyklus musi zustat ve stupni d
    res = Counter()
    seen = set()
    for lead in range(1, q):
        for mid in product(range(q), repeat=max(d - 1, 0)):
            for c0 in range(1, q):
                if d == 0:
                    f = (lead,)
                    if c0 != 1:
                        continue
                else:
                    f = (c0,) + mid + (lead,)
                if f in seen:
                    continue
                # iteruj, dokud stupen zustava d a nevrati se
                orbit = [f]
                g = f
                ok = False
                for _ in range(10 * q ** 3 * (d + 1) + 10):
                    g = T(g, q, F)
                    if len(g) != d + 1 or g[0] == 0:
                        break
                    if g == f:
                        ok = True
                        break
                    orbit.append(g)
                if ok:
                    for h in orbit:
                        seen.add(h)
                    res[len(orbit)] += 1
    return res


def bp_formula(q, p, k):
    return ((q - 1) ** (p ** k) - (q - 1) ** (p ** (k - 1))) // p ** k


for q, D in [(2, 15), (3, 8), (4, 7), (5, 4)]:
    p = 2 if q == 4 else q
    print(f"=== q = {q} (charakteristika {p}), stupne 0..{D} ===")
    tot = Counter()
    for d in range(0, D + 1):
        c = cycles_of_degree(q, d)
        tot.update(c)
        print(f"  stupen {d}: cykly (delka: pocet) {dict(sorted(c.items()))}")
    print(f"  celkem: {dict(sorted(tot.items()))}")
    k = 0
    while p ** k <= D + 1:
        if k == 0:
            print(f"  BP: pevne body (konstanty) = {q-1}")
        else:
            print(f"  BP: cykly delky p^{k} = {p**k}: {bp_formula(q, p, k)}"
                  f"  (vyctem: {tot.get(p**k, 0)}; uplne jen kdyz D >= p^k - 1 = {p**k-1})")
        k += 1
