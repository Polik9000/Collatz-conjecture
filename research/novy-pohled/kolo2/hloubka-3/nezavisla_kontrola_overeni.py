#!/usr/bin/env python3
"""Nezávislá kontrola zprávy hloubka-3 (oponent). Nepoužívá kód z overeni_sde.py.

Přesná celočíselná aritmetika (Python int). Christoffelova slova se tu berou z floor
definice (dolní mechanické slovo), ne ze stromu, a S se počítá přímo ze vzorce
S(w) = sum_j p^(u-1-j) 2^(a_j), ne rekurzí.

A. gcd(S(rot), D) = 1 pro všechny rotace všech Christoffelových slov délky k <= KMAX.
B. Celočíselné body racionálních Christoffelových cyklů 3x+d pro d = +1, -1:
   x = d*S/D je celé jen pro (k,u) z {(1,0),(1,1),(2,1),(3,2)}; kladné body.
C. Obecné liché d (|d| <= 51): celý bod existuje, právě když D | d; každý celý bod
   iterací T_d opravdu dá cyklus s tím slovem.
D. E-invariant na stromu: E(A, B) = -2^(|B|-1) * 3^(u(A)) (explicitní tvar).
E. Identity pro rotaci: S(0w) = 2 S(w0), 3 S(1w) - 2 S(w1) = -D(1w), náhodná slova.
F. Symetrie T_{-1}(n) = -T_{+1}(-n) pro Td z Leanu (celočíselné dělení je přesné).
G. Test 5x+1 (stejné jádro s 5 místo 3): gcd = 1 pro Christoffelova slova, kladné
   cykly 5x+1 (1, 13, 17) nejsou Christoffelovy.
Spuštění: nice python3 nezavisla_kontrola_overeni.py
"""
import random
from math import gcd

KMAX = 100


def mech(u, k):
    """Dolní mechanické slovo sklonu u/k: písmeno j = floor((j+1)u/k) - floor(j u/k)."""
    return tuple(((j + 1) * u) // k - (j * u) // k for j in range(k))


def S_p(w, p=3):
    pos = [i for i, b in enumerate(w) if b]
    u = len(pos)
    return sum(p ** (u - 1 - j) * 2 ** a for j, a in enumerate(pos))


def D_p(w, p=3):
    return 2 ** len(w) - p ** sum(w)


def rots(w):
    return [w[r:] + w[:r] for r in range(len(w))]


def T(d, n, p=3):
    return n // 2 if n % 2 == 0 else (p * n + d) // 2


def word(d, n, k, p=3):
    w = []
    for _ in range(k):
        w.append(n % 2)
        n = T(d, n, p)
    return tuple(w), n


def christoffel_classes(kmax):
    yield (1, 0), (0,)
    yield (1, 1), (1,)
    for k in range(2, kmax + 1):
        for u in range(1, k):
            if gcd(u, k) == 1:
                yield (k, u), mech(u, k)


def main():
    out = []
    p = out.append

    # A
    cnt = 0
    for (k, u), c in christoffel_classes(KMAX):
        D = D_p(c)
        for w in rots(c):
            assert gcd(S_p(w), D) == 1, (k, u, w)
            cnt += 1
    p(f"A. gcd(S, D) = 1: OK pro {cnt} rotací všech Christoffelových slov s k <= {KMAX}")

    # B
    for d in (1, -1):
        hits = []
        for (k, u), c in christoffel_classes(KMAX):
            D = D_p(c)
            for w in rots(c):
                if (d * S_p(w)) % D == 0:
                    x = d * S_p(w) // D
                    hits.append(((k, u), x))
        ku = sorted({h[0] for h in hits})
        pos = sorted({h[1] for h in hits if h[1] > 0})
        allx = sorted({h[1] for h in hits})
        p(f"B. d = {d:+d}: celé body jen pro (k,u) = {ku}; všechny body {allx}; kladné {pos}")
        if d == 1:
            assert pos == [1, 2]
        else:
            assert pos == [1, 5, 7, 10]
        assert set(ku) <= {(1, 0), (1, 1), (2, 1), (3, 2)}

    # C
    bad = 0
    ncyc = 0
    for d in range(-51, 52, 2):
        for (k, u), c in christoffel_classes(40):
            D = D_p(c)
            integral = [(d * S_p(w)) % D == 0 for w in rots(c)]
            if d % D == 0:
                if not all(integral):
                    bad += 1
            else:
                if any(integral):
                    bad += 1
            for w, ok in zip(rots(c), integral):
                if ok:
                    x = d * S_p(w) // D
                    ww, last = word(d, x, k)
                    assert ww == w and last == x, (d, k, u, w, x)
                    ncyc += 1
    p(f"C. liché |d| <= 51, k <= 40: celý bod <=> D | d, chyb {bad}; "
      f"{ncyc} celých bodů ověřeno iterací T_d (slovo i návrat sedí)")
    assert bad == 0

    # D
    nodes = 0
    stack = [((0,), (1,))]
    while stack:
        A, B = stack.pop()
        if len(A) + len(B) > 30:
            continue
        E = S_p(A) * D_p(B) - S_p(B) * D_p(A)
        assert E == -(2 ** (len(B) - 1)) * 3 ** sum(A), (A, B, E)
        nodes += 1
        stack += [(A, A + B), (A + B, B)]
    p(f"D. E(A,B) = -2^(|B|-1) 3^(u(A)) na všech {nodes} uzlech stromu s |AB| <= 30")

    # E
    rng = random.Random(1)
    for _ in range(3000):
        w = tuple(rng.randint(0, 1) for _ in range(rng.randint(0, 25)))
        assert S_p((0,) + w) == 2 * S_p(w + (0,))
        assert 3 * S_p((1,) + w) - 2 * S_p(w + (1,)) == -D_p((1,) + w)
    p("E. S(0w) = 2S(w0) a 3S(1w) - 2S(w1) = -D(1w): OK na 3000 náhodných slovech")

    # F
    for n in range(-5000, 5001):
        assert T(-1, n) == -T(1, -n)
    p("F. T_{-1}(n) = -T_{+1}(-n): OK pro |n| <= 5000")

    # G: 5x+1
    cnt5 = 0
    for (k, u), c in christoffel_classes(60):
        D = D_p(c, 5)
        for w in rots(c):
            assert gcd(S_p(w, 5), D) == 1, (k, u)
            cnt5 += 1
    rows = []
    for n0 in (1, 13, 17):
        n, k = T(1, n0, 5), 1
        while n != n0:
            n, k = T(1, n, 5), k + 1
        w, _ = word(1, n0, k, 5)
        u = sum(w)
        isch = gcd(u, k) == 1 and mech(u, k) in rots(w) or k == 1
        rows.append(f"{n0}: k={k}, u={u}, D={D_p(w, 5)}, gcd(S,D)={gcd(S_p(w, 5), D_p(w, 5))}, "
                    f"Christoffel={isch}")
        assert not isch
    p(f"G. 5x+1: gcd(S_5, D_5) = 1 pro {cnt5} rotací Christoffelových slov k <= 60; "
      f"kladné cykly: " + "; ".join(rows))

    print("\n".join(out))


if __name__ == "__main__":
    main()
