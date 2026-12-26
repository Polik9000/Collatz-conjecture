#!/usr/bin/env python3
"""Nezavisla kontrola cisel ze zpravy f2x-lean (oponent).

Jina implementace nez f2x_check.py:
  A. maximum doby zastaveni zkraceneho T po stupnich d (numpy, vektorove), az do MAXD;
     lokalni exponent  log(M(d)/M(d')) / log(d/d')  (je rust linearni?).
  B. klasifikace cyklu T_d pro deg d <= 10: periodicke body jinak nez prochazenim
     (obraz T^N mnoziny {deg <= deg d}), rozklad d pres sympy (GF(2)).
  C. primitivni cykly: gcd pres sympy.
  D. bonus p (deg 2 a 3): citlivost poctu "utekla" na hranici stupne a pocet kroku.

Polynom nad F2 = cele cislo, bit i = koeficient u X^i.
Spusteni:  nice python3 nezavisla_kontrola_overeni.py [MAXD]
"""
import sys
import math
import numpy as np
import sympy
from sympy import Poly, GF
from sympy.abc import x


# ---------- A. maximum doby zastaveni ----------
def max_stop_degree(d, chunk=1 << 22):
    """Vrati (max kroku zkraceneho T, max kroku nezkraceneho = k + pocet lichych,
    pocet f s maximem) pres vsechna f stupne presne d."""
    lo, hi = 1 << d, 1 << (d + 1)
    best = bestfull = -1
    cnt = 0
    for start in range(lo, hi, chunk):
        f = np.arange(start, min(start + chunk, hi), dtype=np.uint64)
        k = np.zeros(f.shape, dtype=np.int32)
        u = np.zeros(f.shape, dtype=np.int32)
        idx = np.arange(f.size)
        resk = np.zeros(f.shape, dtype=np.int32)
        resu = np.zeros(f.shape, dtype=np.int32)
        one = np.uint64(1)
        while f.size:
            done = f == one
            if done.any():
                resk[idx[done]] = k[done]
                resu[idx[done]] = u[done]
                keep = ~done
                f, k, u, idx = f[keep], k[keep], u[keep], idx[keep]
                if not f.size:
                    break
            odd = (f & one).astype(bool)
            # lichy: ((X+1) f + 1) / X  =  ((f << 1) ^ f ^ 1) >> 1 ; sudy: f >> 1
            g = np.where(odd, ((f << one) ^ f ^ one) >> one, f >> one)
            u += odd
            k += 1
            f = g
        m = resk.max()
        if m > best:
            best, cnt = int(m), int((resk == m).sum())
        elif m == best:
            cnt += int((resk == m).sum())
        bestfull = max(bestfull, int((resk + resu).max()))
    return best, bestfull, cnt


def partA(maxd):
    print("== A. max doba zastaveni zkraceneho T (numpy, nezavisle) ==")
    print(" d | max k | max k+u (nezkr.) | #f s max | M(d)/d | lok. exponent (d-4 -> d)")
    M = {}
    for d in range(1, maxd + 1):
        b, bf, c = max_stop_degree(d)
        M[d] = b
        le = ""
        if d - 4 in M and M[d - 4] > 0:
            le = f"{math.log(b / M[d - 4]) / math.log(d / (d - 4)):.3f}"
        print(f"{d:2d} | {b:5d} | {bf:16d} | {c:8d} | {b / d:6.3f} | {le}", flush=True)
        assert 2 * b <= d * (d + 3)
    return M


# ---------- spolecne ----------
def clmul(a, b):
    r = 0
    while b:
        if b & 1:
            r ^= a
        a <<= 1
        b >>= 1
    return r


def Td(f, d, p=3):
    if f & 1 == 0:
        return f >> 1
    g = clmul(f, p) ^ d   # smycka pres bity p (rychle)
    assert g & 1 == 0
    return g >> 1


def to_poly(f):
    return Poly(sum(x ** i for i in range(f.bit_length()) if f >> i & 1), x, modulus=2)


def periodic_points(d):
    """Periodicke body T_d v {deg <= deg d}: S, T(S), T(T(S)), ... az se ustali."""
    e = d.bit_length() - 1
    S = set(range(0, 1 << (e + 1)))
    while True:
        S2 = {Td(f, d) for f in S}
        if S2 == S:
            return S
        S = S2


# ---------- B. klasifikace ----------
def partB(maxdeg):
    print("\n== B. klasifikace T_d (periodicke body obrazem, rozklad sympy) ==")
    bad = 0
    tot = 0
    for d in range(1, 1 << (maxdeg + 1), 2):
        per = periodic_points(d)
        only_triv = per <= {0, d}
        fac = to_poly(d).factor_list()[1]
        is_pow = all(q.as_expr() == x + 1 for q, _ in fac)
        tot += 1
        if only_triv != is_pow:
            bad += 1
            print("  NESOUHLAS:", bin(d), only_triv, is_pow)
    print(f"  overeno {tot} hodnot d (d(0)=1, deg d <= {maxdeg}); nesouhlasu: {bad}")


# ---------- C. primitivni cykly ----------
def partC(maxdeg):
    print("\n== C. primitivni cykly (prvky nesoudelne s d), d nesoudelne s X(X+1) ==")
    cnt = 0
    for d in range(1, 1 << (maxdeg + 1), 2):
        D = to_poly(d)
        if D.eval(1) % 2 == 0:
            continue
        per = periodic_points(d)
        # cykly rozdelit
        cyc = []
        left = set(per)
        while left:
            s = left.pop()
            c = [s]
            g = Td(s, d)
            while g != s:
                c.append(g)
                left.discard(g)
                g = Td(g, d)
            cyc.append(c)
        prim = [c for c in cyc if all(sympy.gcd(to_poly(f), D).degree() == 0 and f != 0 for f in c)]
        assert prim, d
        cnt += 1
    print(f"  kazde z {cnt} takovych d (deg <= {maxdeg}) ma primitivni cyklus")


# ---------- D. bonus: citlivost na parametry ----------
def run_bonus(p, maxdeg_start, maxsteps, cap):
    cycles = set()
    esc = unf = 0
    for f0 in range(1, 1 << (maxdeg_start + 1)):
        g = f0
        seen = {}
        for s in range(maxsteps):
            if g in seen:
                c = [g]
                h = Td(g, 1, p)
                while h != g:
                    c.append(h)
                    h = Td(h, 1, p)
                cycles.add(min(c))
                break
            seen[g] = s
            if g.bit_length() - 1 > cap:
                esc += 1
                break
            g = Td(g, 1, p)
        else:
            unf += 1
    return len(cycles), esc, unf


def partD():
    print("\n== D. bonus p: citlivost na hranici (cap) a pocet kroku ==")
    for p in (0b111, 0b101, 0b1011, 0b1101):
        for maxsteps, cap in ((5000, 300), (20000, 1000)):
            nc, esc, unf = run_bonus(p, 10, maxsteps, cap)
            print(f"  p={bin(p)}: kroku {maxsteps}, cap {cap}: cyklu {nc}, utekla {esc}, bez vysledku {unf}",
                  flush=True)


if __name__ == "__main__":
    maxd = int(sys.argv[1]) if len(sys.argv) > 1 else 24
    partA(maxd)
    partB(10)
    partC(10)
    partD()
