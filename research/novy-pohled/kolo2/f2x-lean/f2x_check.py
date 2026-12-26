#!/usr/bin/env python3
"""Kontrolni vypocty k Lean dukazu Collatzova analogu nad F2[x].

Polynom nad F2 = cele cislo >= 0, bit i = koeficient u X^i.
Vse je presna celociselna aritmetika (XOR, posuny).

Spusteni:  nice python3 f2x_check.py [MAXDEG]
"""
import sys
from collections import Counter


def deg(f):
    return f.bit_length() - 1  # deg 0 = -1


def clmul(a, b):
    """Nasobeni v F2[x] (bez prenosu)."""
    r = 0
    while b:
        if b & 1:
            r ^= a
        a <<= 1
        b >>= 1
    return r


def pmod(a, b):
    db = deg(b)
    while a and deg(a) >= db:
        a ^= b << (deg(a) - db)
    return a


def pgcd(a, b):
    while b:
        a, b = b, pmod(a, b)
    return a


def T(f, d=1, p=3):
    """Zkracene zobrazeni: f/X pro sude f, jinak (p*f + d)/X.  p = 3 je X+1."""
    if f & 1 == 0:
        return f >> 1
    g = clmul(p, f) ^ d
    assert g & 1 == 0
    return g >> 1


def stop(f):
    """(pocet kroku zkraceneho T do 1, z toho lichych)."""
    k = odd = 0
    while f != 1:
        if f & 1:
            odd += 1
        f = T(f)
        k += 1
    return k, odd


def pstr(f):
    if f == 0:
        return "0"
    t = []
    for i in range(deg(f), -1, -1):
        if f >> i & 1:
            t.append("1" if i == 0 else ("X" if i == 1 else f"X^{i}"))
    return "+".join(t)


def part1(maxdeg):
    print("== 1. Doba zastaveni zkraceneho T, maximum pres vsechna f stupne d ==")
    print(" d | max k (zkr.) | d(d+3)/2 (Lean) | max k+u (nezkr.) | d^2+2d (HMYZ) | (2d)^1.5+d (ABP) | pocet f s max k")
    for d in range(0, maxdeg + 1):
        best = bestfull = -1
        cnt = 0
        for f in range(1 << d, 1 << (d + 1)):
            k, u = stop(f)
            assert 2 * k <= d * (d + 3), (f, k)
            if k > best:
                best, cnt = k, 1
            elif k == best:
                cnt += 1
            bestfull = max(bestfull, k + u)
        print(f"{d:2d} | {best:12d} | {d*(d+3)//2:15d} | {bestfull:16d} | {d*d+2*d:13d} | {(2*d)**1.5+d:16.1f} | {cnt}")


def part2(maxdeg):
    print("\n== 2. Kontrola klicoveho kroku: f + 1 = X^a m  =>  T^a f = 1 + (X+1)^a m, pak sudy krok ==")
    checked = 0
    for f in range(3, 1 << (maxdeg + 1), 2):  # liche f != 1
        g = f ^ 1
        a = (g & -g).bit_length() - 1
        m = g >> a
        h = f
        for _ in range(a):
            assert h & 1
            h = T(h)
        assert h == 1 ^ clmul(clmul_pow(3, a), m)
        assert deg(h) == deg(f) and h & 1 == 0
        checked += 1
    print(f"overeno pro vsech {checked} lichych f != 1 stupne <= {maxdeg}")


def clmul_pow(p, a):
    r = 1
    for _ in range(a):
        r = clmul(r, p)
    return r


def cycles_Td(d, maxdeg_start):
    """Cykly T_d (f liche -> ((X+1)f + d)/X) a kontrola, ze vse spadne do deg <= deg d."""
    e = deg(d)
    # invariance mnoziny {deg <= e}
    for f in range(0, 1 << (e + 1)):
        assert deg(T(f, d)) <= e
    # kazde f stupne <= maxdeg_start spadne do deg <= e
    for f in range(0, 1 << (maxdeg_start + 1)):
        g = f
        steps = 0
        while deg(g) > e:
            g = T(g, d)
            steps += 1
            assert steps < 10 ** 6
    # cykly uvnitr {deg <= e}: funkcionalni graf na konecne mnozine
    seen = {}
    cyc = []
    for f in range(0, 1 << (e + 1)):
        path = []
        g = f
        while g not in seen:
            seen[g] = f
            path.append(g)
            g = T(g, d)
        if seen[g] == f and g in path:  # novy cyklus
            i = path.index(g)
            cyc.append(path[i:])
    return cyc


def part3(maxd, maxdeg_start):
    print("\n== 3. Zobecneni T_d: f liche -> ((X+1) f + d)/X, d(0) = 1 ==")
    print("Kazda draha spadne do {deg <= deg d}; tam jsou vsechny cykly.")
    stat = Counter()
    only_trivial = {}
    for d in range(1, 1 << (maxd + 1), 2):
        cyc = cycles_Td(d, min(maxdeg_start, deg(d) + 4))
        assert [d] in cyc  # d je pevny bod
        nontriv = [c for c in cyc if c != [0] and c != [d]]
        stat[(deg(d), len(nontriv))] += 1
        if not nontriv:
            only_trivial.setdefault(deg(d), []).append(d)
        if deg(d) <= 3:
            desc = "; ".join("{" + ", ".join(pstr(x) for x in c) + "}" for c in cyc)
            print(f"  d = {pstr(d):16s}: cykly {desc}")
    print("  souhrn (deg d, pocet cyklu krome {0} a {d}) -> pocet d:")
    for key in sorted(stat):
        print(f"    {key}: {stat[key]}")
    print("  primitivni cykly (vsechny prvky nesoudelne s d) pro d nesoudelne s X(X+1), deg d <= %d:" % maxd)
    prim_stat = Counter()
    for d in range(1, 1 << (maxd + 1), 2):
        if bin(d).count("1") % 2 == 0:  # d(1) = 0, tj. (X+1) | d
            continue
        cyc = cycles_Td(d, deg(d))
        prim = [c for c in cyc if all(pgcd(x, d) == 1 for x in c)]
        assert prim, d
        prim_stat[deg(d)] += 1
    print("    kazde takove d ma primitivni cyklus; pocty overenych d podle stupne:", dict(sorted(prim_stat.items())))
    print("  d bez dalsich cyklu (jen {0} a {d}); porovnani s (X+1)^e:")
    for e in sorted(only_trivial):
        ds = only_trivial[e]
        print(f"    e = {e}: {[pstr(x) for x in ds]}  == [(X+1)^e]: {ds == [clmul_pow(3, e)]}")


def part4(maxdeg_start, maxsteps, cap):
    print("\n== 4. Bonus: vetsi nasobitel p (analog 5x+1): f liche -> (p f + 1)/X ==")
    print(f"   start: vsechna nenulova f stupne <= {maxdeg_start}; nejvys {maxsteps} kroku; 'utekla' = stupen > {cap}")
    for p in (0b111, 0b101, 0b1011, 0b1101):
        cycles = set()
        escaped = unfinished = 0
        for f in range(1, 1 << (maxdeg_start + 1)):
            g = f
            seen = set()
            for s in range(maxsteps):
                if g in seen:
                    c = [g]
                    h = T(g, 1, p)
                    while h != g:
                        c.append(h)
                        h = T(h, 1, p)
                    cycles.add(min(c))
                    break
                seen.add(g)
                if deg(g) > cap:
                    escaped += 1
                    break
                g = T(g, 1, p)
            else:
                unfinished += 1
        cl = sorted(cycles)
        print(f"  p = {pstr(p):10s}: {len(cl)} ruznych cyklu, nejmensi: {[pstr(c) for c in cl[:4]]}; "
              f"utekla: {escaped}; bez vysledku: {unfinished}")


if __name__ == "__main__":
    maxdeg = int(sys.argv[1]) if len(sys.argv) > 1 else 18
    part1(maxdeg)
    part2(min(maxdeg, 16))
    part3(10, 12)
    part4(10, 5000, 300)
