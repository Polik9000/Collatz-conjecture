"""
OVERENI (oponent): nezavisla kontrola vysledku o omezenem prenosu (oddil 3c README).

Nepouziva prenos_lib.py ani prenos.c. Presna aritmetika (Python int).

1. ADD_c jinym algoritmem: bit po bitu, kazdy prenos si nese svuj "vek" (kolik pozic uz urazil).
   Prenos vznikly v pozici i (a_i = b_i = 1) se zpracuje na pozicich i+1, ..., i+c; kdyz tam
   narazi na 0, zustane (bit = 1), kdyz na 1, bit vynuluje a pokracuje; po c pozicich zmizi.
   Na jedne pozici se prenosy zpracuji v poradi podle veku (nejmladsi = nejblizsi puvod prvni).
   Test: shoda s iteraci (s, k) <- (s ^ k, (s & k) << 1) na nahodnych vstupech.
2. Kazdy cyklus z vystupy_prenos/*.txt prepocitan bitovym algoritmem (je to cyklus T_c,
   minimum, delka, pocet lichych).
3. Uplnost pro minimum < 2^B0 (B0 = 18): vlastni hledani cyklu (slovnik misto Brenta),
   porovnani s minimy z vystupu programu v C.
4. Dlouha draha 65 pri c = 2, d = -1 (bitova delka po 10 000 krocich, podil lichych kroku).
5. Citlivost na volbu rozkladu: jine prirozene rozklady 3n+1 = (n+1) + 2n a 3n-1 = n + (2n-1).
   (Vysledek: falesne cykly i uniky se meni, tj. porovnani +1 a -1 pri konecnem c neni kanonicke.)
6. (volitelne, argument "alt") kontrola cyklu z vystupy_prenos_rozklad_overeni/ (B = 32, rozklad n + (2n-1)).
Pouziti: nice python3 prenos_overeni.py        (asi 5 min)
         nice python3 prenos_overeni.py alt    (jen bod 6)
"""
import os, re, random, glob, sys
from collections import Counter

HERE = os.path.dirname(os.path.abspath(__file__))


def add_iter(a, b, c):
    """definice z README (iterace), napsana znovu"""
    s, k = a ^ b, (a & b) << 1
    t = 0
    while k and (c < 0 or t < c):
        s, k = s ^ k, (s & k) << 1
        t += 1
    return s


def add_bitwise(a, b, c):
    """jiny algoritmus: bit po bitu s vekem prenosu"""
    L = max(a.bit_length(), b.bit_length()) + (c if c >= 0 else max(a.bit_length(), b.bit_length())) + 2
    res = 0
    incoming = []           # seznam (vek) prenosu, ktere se maji zpracovat na aktualni pozici
    for j in range(L):
        aj, bj = (a >> j) & 1, (b >> j) & 1
        bit = aj ^ bj
        nxt = []
        # zpracuj prenosy podle veku (vek = kolikata pozice od vzniku, 1 = prvni)
        for age in sorted(incoming):
            if bit == 0:
                bit = 1                     # prenos se usadi
            else:
                bit = 0                     # prenos projde dal
                if c < 0 or age + 1 <= c:
                    nxt.append(age + 1)
        if aj & bj and (c < 0 or c >= 1):
            nxt.append(1)                   # novy prenos, zpracuje se na pozici j+1
        res |= bit << j
        incoming = nxt
    return res


def T(n, c, d, add=add_iter, mode=0):
    if n % 2 == 0:
        return n >> 1
    if mode == 0:                       # rozklad z README
        if d > 0:
            return add(n, 2 * n + 1, c) >> 1          # n + (2n+1)
        return add(n - 1, 2 * n, c) >> 1              # (n-1) + 2n
    else:                               # jiny rozklad
        if d > 0:
            return add(n + 1, 2 * n, c) >> 1          # (n+1) + 2n
        return add(n, 2 * n - 1, c) >> 1              # n + (2n-1)


def check_equivalence():
    rnd = random.Random(12345)
    for _ in range(20000):
        a = rnd.getrandbits(rnd.randint(1, 70))
        b = rnd.getrandbits(rnd.randint(1, 70))
        for c in (0, 1, 2, 3, 4, 5, 8, -1):
            assert add_iter(a, b, c) == add_bitwise(a, b, c), (a, b, c)
    for a in range(256):
        for b in range(256):
            for c in (0, 1, 2, 3, -1):
                assert add_iter(a, b, c) == add_bitwise(a, b, c)
            assert add_iter(a, b, -1) == a + b
    print("1. ok: bitovy algoritmus = iterace (20 000 nahodnych dvojic do 70 bitu + vsechny dvojice < 256)")


def check_listed_cycles():
    n_cyc = 0
    for fn in sorted(glob.glob(os.path.join(HERE, "vystupy_prenos", "*.txt"))):
        c, d, B = map(int, re.search(r"c(-?\d+)_d(-?\d+)_B(\d+)", fn).groups())
        for mn, ln, od, mx in re.findall(r"cyklus min=(\d+) delka=(\d+) lichych=(\d+) max=(\d+)", open(fn).read()):
            mn, ln, od, mx = map(int, (mn, ln, od, mx))
            x, orbit = mn, []
            for _ in range(ln):
                orbit.append(x)
                x = T(x, c, d, add=add_bitwise)
            assert x == mn and min(orbit) == mn and max(orbit) == mx, (fn, mn)
            assert len(set(orbit)) == ln and sum(y & 1 for y in orbit) == od, (fn, mn)
            n_cyc += 1
    print(f"2. ok: vsech {n_cyc} cyklu z vystupy_prenos prepocitano bitovym algoritmem")


def find_cycles(c, d, B, mode=0, BIG=1 << 120, CAP=100000):
    """vsechny cykly s minimem < 2^B (krome {0}); vrati (seznam (min, delka), pocet uniku)"""
    cycles, esc = [], 0
    for n in range(1, 1 << B, 2):
        x, steps, seen = n, 0, None
        while True:
            x = T(x, c, d, mode=mode)
            steps += 1
            if x < n:
                break
            if x == n:
                L, y = 1, T(n, c, d, mode=mode)
                while y != n:
                    y = T(y, c, d, mode=mode); L += 1
                cycles.append((n, L))
                break
            if x >= BIG:
                esc += 1
                break
            if steps > CAP:
                # slovnikova detekce cyklu (jiny postup nez Brent v prenos.c)
                seen = {}
                while x not in seen and x < BIG:
                    seen[x] = 1
                    x = T(x, c, d, mode=mode)
                if x >= BIG:
                    esc += 1
                break
    return cycles, esc


def c_output_minima(c, d, B):
    fn = os.path.join(HERE, "vystupy_prenos", f"c{c}_d{d}_B32.txt")
    txt = open(fn).read()
    out = [(int(m), int(l)) for m, l in re.findall(r"cyklus min=(\d+) delka=(\d+)", txt)]
    return [t for t in out if t[0] < (1 << B)]


def check_completeness(B0=18):
    for c in list(range(0, 9)) + [-1]:
        for d in (1, -1):
            cyc, esc = find_cycles(c, d, B0)
            ref = c_output_minima(c, d, B0)
            assert sorted(cyc) == sorted(ref), (c, d, cyc, ref)
            print(f"   c={c if c >= 0 else 'inf'} d={d:+d}: cykly s min < 2^{B0}: {sorted(cyc)[:6]}"
                  f"{' ...' if len(cyc) > 6 else ''} (pocet {len(cyc)}), uniky nad 2^120: {esc}", flush=True)
    print(f"3. ok: seznamy cyklu s minimem < 2^{B0} se shoduji s vystupem programu v C (c = 0..8, inf)")


def check_orbit65():
    x, odd = 65, 0
    for i in range(1, 10001):
        odd += x & 1
        x = T(x, 2, -1)
    print(f"4. draha 65 (c=2, d=-1): po 10 000 krocich {x.bit_length()} bitu, podil lichych kroku {odd/10000:.4f}")


def sensitivity(B0=16):
    print(f"5. citlivost na rozklad (cykly s minimem < 2^{B0}; mode 0 = README, mode 1 = (n+1)+2n resp. n+(2n-1)):")
    for c in range(0, 7):
        row = []
        for d in (1, -1):
            for mode in (0, 1):
                cyc, esc = find_cycles(c, d, B0, mode=mode, BIG=1 << 100, CAP=20000)
                row.append(f"d={d:+d} mode{mode}: {len(cyc)} cyklu {[m for m, _ in cyc][:5]}, uniku {esc}")
        print(f"   c={c}: " + " | ".join(row), flush=True)


def check_alt_outputs():
    """cykly z vystupy_prenos_rozklad_overeni/ (program prenos_rozklad_overeni.c, rozklad 3n-1 = n + (2n-1))"""
    n_cyc = 0
    for fn in sorted(glob.glob(os.path.join(HERE, "vystupy_prenos_rozklad_overeni", "*.txt"))):
        c, d = map(int, re.search(r"c(-?\d+)_d(-?\d+)", fn).groups())
        txt = open(fn).read()
        for mn, ln, od, mx in re.findall(r"cyklus min=(\d+) delka=(\d+) lichych=(\d+) max=(\d+)", txt):
            mn, ln, od, mx = map(int, (mn, ln, od, mx))
            x, orbit = mn, []
            for _ in range(ln):
                orbit.append(x)
                x = T(x, c, d, add=add_bitwise, mode=1)
            assert x == mn and min(orbit) == mn and max(orbit) == mx and len(set(orbit)) == ln, (fn, mn)
            n_cyc += 1
        esc = re.search(r"unikly nad 2\^120: (\d+)", txt)
        print(f"   {os.path.basename(fn)}: cyklu {len(re.findall('cyklus min', txt))}, uniku {esc.group(1) if esc else '?'}")
    print(f"6. ok: vsech {n_cyc} cyklu jineho rozkladu prepocitano bitovym algoritmem")


if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "alt":
        check_alt_outputs()
        sys.exit(0)
    check_equivalence()
    check_listed_cycles()
    check_orbit65()
    check_completeness()
    sensitivity()
