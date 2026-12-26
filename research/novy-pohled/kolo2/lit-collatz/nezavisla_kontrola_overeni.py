#!/usr/bin/env python3
"""
Nezavisla kontrola tvrzeni ve zprave lit-collatz (oponentura, soubor OVERENI.md).

Nepouziva kod puvodnich skriptu; cte jen jejich textove vystupy (*_results.txt).
Presna aritmetika (Python int, Fraction).

 A. Certifikaty z semigroup_certificates_results.txt: kazdy soucin prepocitam znovu
    (vcetne kontroly, ze jmenovatel generatoru je opravdu T_d(n)).
 B. Analog Lemmatu 2.1 pro d = -1 (tabulka ze semigroup_descent_results.txt):
    SYMBOLICKA kontrola (ne vzorkovani): pro tridu s mod 2^k spocitam afinni zobrazeni
    y = (A x + B)/2^t, overim, ze parita je v kazdem kroku urcena tridou, ze B <= 0
    a A/2^t <= 127/129; dale ze tridy tvori prefixovy kod pokryvajici vse krome 1 mod 4096.
 C. Zrcadleni: tabulku pro d = +1 (stejny soubor, multiplikatory AL: 5,7,11,13,23,29,43)
    prevedu s -> -s mod 2^k a overim, ze plati pro d = -1 se stejnymi cestami.
    Tedy analog Lemmatu 2.1 pro 3x-1 plyne primo z AL tabulky (pomer = nejvetsi
    asymptoticky koeficient), bez noveho hledani.
 D. Analog Lemmatu 2.2: T_-^j(m x) = x + (x-1)/2^j pro m = (2^j+1)/3, x = 1 mod 2^k, j <= k.
 E. Baze Lemmatu 3.2 pro d = -1: prvocisla 13 <= q < 400 znovu, nezavisle.
 F. Je 1/2 v S_- i bez generatoru z cyklu 5 a 17?  (MILP, pak presna kontrola.)
 G. Rozier-Terracol: kazdy netrivialni cyklus 3n+1 by byl paradoxni posloupnosti
    (jen ilustrace na cyklech 3x+5, ktere maji C < 1), a cykly 3n-1 maji C > 1.
"""
import re
import random
from fractions import Fraction
from math import prod

HERE = __file__.rsplit("/", 1)[0]


def T(n, d):
    return n // 2 if n % 2 == 0 else (3 * n + d) // 2


# ---------------------------------------------------------------- A
def check_certificates():
    txt = open(f"{HERE}/semigroup_certificates_results.txt").read()
    blocks = re.split(r"=== d = ([+-]\d+) ===", txt)
    out, nbad, ntot = [], 0, 0
    for i in range(1, len(blocks), 2):
        d = int(blocks[i])
        for line in blocks[i + 1].splitlines():
            m = re.match(r"\s*(\S+): = (.*)\* \(power of 2 correction (\S+)\)", line)
            if not m:
                continue
            target = Fraction(m.group(1))
            corr = Fraction(m.group(3))
            val = Fraction(1)
            ok = True
            for num, den, e in re.findall(r"\[(\d+)/(\d+)\](?:\^(\d+))?", m.group(2)):
                num, den, e = int(num), int(den), int(e or 1)
                if num % 2 == 0 or T(num, d) != den:
                    ok = False
                val *= Fraction(num, den) ** e
            # korekce musi byt kladna mocnina 2 (dodana generatorem 2) a soucin = cil
            c_ok = corr.denominator == 1 and corr.numerator & (corr.numerator - 1) == 0
            ok = ok and c_ok and val * corr == target
            ntot += 1
            nbad += (not ok)
            if not ok:
                out.append(f"  CHYBA d={d:+d} cil {target}")
    out.append(f"A. certifikaty: {ntot} zkontrolovano, chybnych {nbad}")
    # 1/2 v S_-: (5/7)(7/10)
    assert Fraction(5, T(5, -1)) * Fraction(7, T(7, -1)) == Fraction(1, 2)
    out.append("   1/2 = (5/7)(7/10) v S_- : OK")
    return out


# ---------------------------------------------------------------- B, C
def parse_descent(dsign):
    txt = open(f"{HERE}/semigroup_descent_results.txt").read()
    sections = re.split(r"^=== d = ([+-]\d+),.*===$", txt, flags=re.M)
    part = next(sections[i + 1] for i in range(1, len(sections), 2) if int(sections[i]) == dsign)
    rows = []
    for line in part.splitlines():
        m = re.match(r"\s*(\d+) mod 2\^(\d+)\s*: (.*)$", line)
        if m:
            rows.append((int(m.group(1)), int(m.group(2)), m.group(3).split()))
    return rows


def affine(s, k, path, d):
    """Symbolicky: x = s (mod 2^k). Vrati (A, B, t) s y = (A x + B)/2^t, nebo None, kdyz parita neni urcena."""
    A, B, t = 1, 0, 0
    for op in path:
        if op.startswith("*"):
            mlt = int(op[1:])
            A, B = A * mlt, B * mlt
            continue
        if t >= k:
            return None  # parita by uz nebyla urcena tridou
        num = A * s + B
        if num % (1 << t):
            return None
        par = (num >> t) & 1  # pro x = s + 2^k z: pridava se A 2^(k-t) z, sude pro t < k
        if op == "/2":
            if par != 0:
                return None
            t += 1
        elif op == "T":
            if par != 1:
                return None
            A, B, t = 3 * A, 3 * B + d * (1 << t), t + 1
        else:
            return None
    return A, B, t


def check_prefix_code(rows, KMAX, open_class):
    """Tridy (s, k) + open_class mod 2^KMAX musi pokryt kazdy zbytek mod 2^KMAX prave jednou."""
    cnt = [0] * (1 << KMAX)
    for s, k, _ in rows:
        for r in range(s % (1 << k), 1 << KMAX, 1 << k):
            cnt[r] += 1
    cnt[open_class] += 1
    return all(c == 1 for c in cnt)


def check_descent_minus(rows, H, rho, label):
    out = []
    worst = Fraction(0)
    for s, k, path in rows:
        r = affine(s, k, path, -1)
        assert r is not None, (label, s, k, path)
        A, B, t = r
        assert B <= 0, (s, k, path)
        c = Fraction(A, 1 << t)
        assert c <= rho, (s, k, path, c)
        assert all(int(o[1:]) in H for o in path if o.startswith("*"))
        worst = max(worst, c)
        # numericka kontrola navic na nahodnych velkych x ve tride (vcetne kladnosti a celociselnosti)
        for _ in range(50):
            x = s + (random.randrange(1, 10**30) << k)
            y = x
            for op in path:
                if op.startswith("*"):
                    y *= int(op[1:])
                elif op == "/2":
                    assert y % 2 == 0
                    y //= 2
                else:
                    assert y % 2 == 1
                    y = (3 * y - 1) // 2
            assert y >= 1 and y * (1 << t) == A * x + B and Fraction(y, x) <= rho
    pc = check_prefix_code(rows, 12, 1)
    out.append(f"   {label}: {len(rows)} trid, prefixovy kod pokryva vse krome 1 mod 4096: {pc}; "
               f"nejhorsi koeficient {worst} = {float(worst):.4f} <= {rho}")
    return out


def check_B_C():
    out = []
    rows_m = parse_descent(-1)
    assert len(rows_m) == 28
    out.append("B. analog Lemmatu 2.1 pro d = -1 (tabulka ze skriptu):")
    out += check_descent_minus(rows_m, {5, 11, 13, 23, 25, 29, 35, 43}, Fraction(127, 129), "tabulka d=-1")
    rows_p = parse_descent(+1)
    assert len(rows_p) == 33
    # nejdriv over, ze tabulka d=+1 je sama korektni (symbolicky, d(s) >= 0, nejhorsi pripad na nejmensim x>=2)
    for s, k, path in rows_p:
        A, B, t = affine(s, k, path, +1)
        x0 = s if s >= 2 else s + (1 << k)
        assert B >= 0 and Fraction(A * x0 + B, 1 << t) <= Fraction(76, 79) * x0
    assert check_prefix_code(rows_p, 12, 4095)
    mirrored = [((-s) % (1 << k), k, path) for s, k, path in rows_p]
    out.append("C. zrcadleni tabulky d=+1 (H_AL = {5,7,11,13,23,29,43}) na d=-1:")
    out += check_descent_minus(mirrored, {5, 7, 11, 13, 23, 29, 43, 25, 35}, Fraction(127, 129), "zrcadlena tabulka")
    return out


# ---------------------------------------------------------------- D
def check_D():
    for _ in range(2000):
        k = random.randrange(12, 200)
        j = random.choice([j for j in range(1, k + 1) if j % 6 == 1])
        x = 1 + (random.randrange(1, 10**20) << k)
        m = (2 ** j + 1) // 3
        assert 3 * m == 2 ** j + 1 and m % 3 != 0
        y = m * x
        for _ in range(j):
            y = T(y, -1)
        assert y * 2 ** j == 2 ** j * x + (x - 1)
    return ["D. T_-^j(m x) = x + (x-1)/2^j pro m=(2^j+1)/3, j=1 mod 6, j<=k: OK (2000 nahodnych pripadu)"]


# ---------------------------------------------------------------- E
def factor_small(n):
    f, p = {}, 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f


def primes_upto(N):
    s = bytearray([1]) * (N + 1)
    s[0] = s[1] = 0
    for i in range(2, int(N ** .5) + 1):
        if s[i]:
            s[i * i::i] = bytearray(len(s[i * i::i]))
    return [i for i in range(N + 1) if s[i]]


def check_E():
    # slaba 3n-1 domnenka do 10^5 (vsechny orbity dojdou do cyklu 1, 5 nebo 17)
    good = {1, 5, 7, 10, 17, 25, 37, 55, 82, 41, 61, 91, 136, 68, 34}
    for n in range(1, 100001):
        path, x = [], n
        while x not in good:
            path.append(x)
            x = T(x, -1)
        good.update(path)
    bad = []
    maxn = 0
    for q in [p for p in primes_upto(399) if p >= 13]:
        a = next(a for a in range(1, 9) if a * q % 9 == 1)
        r = (2 * a * q + 1) // 3
        k = next(k for k in range(6 * q) if all(p < q for p in factor_small(6 * q * k + r)))
        n = 9 * k + a
        m2 = 6 * q * k + r
        l = (n * q - 1) // 3
        # n q = [(3l+1)/(2l+1)] (2l+1) a (2l+1)/(3l+1) = (2l+1)/T_-(2l+1) je generator S_-
        ok = (n * q == 3 * l + 1 and 2 * l + 1 == m2 and T(m2, -1) == 3 * l + 1
              and m2 % 6 in (1, 5) and n <= 100000)
        maxn = max(maxn, n)
        if not ok:
            bad.append(q)
    return [f"E. baze Lemmatu 3.2 (d=-1), prvocisla 13..397: chyby {bad}, nejvetsi n = {maxn} (<= 10^5)"]


# ---------------------------------------------------------------- F
def check_F():
    import numpy as np
    from scipy.optimize import milp, LinearConstraint, Bounds
    cyc = {5, 7, 17, 25, 37, 55, 41, 61, 91}  # liche prvky cyklu 5 a 17
    primes = primes_upto(60)[1:]  # liche prvocisla 3..59
    pidx = {p: i for i, p in enumerate(primes)}
    cols, ns, v2 = [], [], []
    for n in range(3, 20000, 2):
        if n in cyc:
            continue
        m = T(n, -1)
        fn, fm = factor_small(n), factor_small(m)
        if any(p != 2 and p not in pidx for p in list(fn) + list(fm)):
            continue
        v = np.zeros(len(primes))
        for p, e in fn.items():
            v[pidx[p]] += e
        for p, e in fm.items():
            if p != 2:
                v[pidx[p]] -= e
        cols.append(v)
        ns.append(n)
        v2.append(-fm.get(2, 0))
    A = np.array(cols).T
    nv = A.shape[1]
    cons = [LinearConstraint(A, 0, 0), LinearConstraint(np.array([v2]), -np.inf, -1)]
    res = milp(c=np.ones(nv), constraints=cons, integrality=np.ones(nv), bounds=Bounds(0, 30),
               options={"time_limit": 300})
    if res.x is None:
        return ["F. 1/2 bez cyklu 5 a 17: MILP reseni nenasel (to nic nedokazuje)"]
    sol = {ns[i]: int(round(res.x[i])) for i in range(nv) if round(res.x[i]) > 0}
    val = prod((Fraction(n, T(n, -1)) ** c for n, c in sol.items()), start=Fraction(1))
    assert val.numerator == 1 and val.denominator & (val.denominator - 1) == 0 and val < 1
    assert not (set(sol) & cyc)
    gens = " ".join(f"[{n}/{T(n,-1)}]" + (f"^{c}" if c > 1 else "") for n, c in sorted(sol.items()))
    return [f"F. 1/2 v S_- i BEZ generatoru z cyklu 5 a 17: {gens} = {val}; krat 2^e dava 1/2"]


# ---------------------------------------------------------------- G
def check_G():
    out = []
    for d, starts in ((5, (19, 23, 187, 347)), (-1, (5, 17))):
        for n0 in starts:
            x, q, j = n0, 0, 0
            while True:
                q += x % 2
                x = T(x, d)
                j += 1
                if x == n0:
                    break
            out.append(f"   d={d:+d}, cyklus pres {n0}: delka {j}, lichych {q}, C = 3^q/2^j "
                       f"{'< 1 (cyklus = paradox pri kazdem opakovani)' if 3**q < 2**j else '> 1'}")
    return ["G. cykly a koeficient C (Rozier-Terracol):"] + out


if __name__ == "__main__":
    random.seed(1)
    lines = []
    lines += check_certificates()
    lines += check_B_C()
    lines += check_D()
    lines += check_E()
    lines += check_F()
    lines += check_G()
    txt = "\n".join(lines)
    print(txt)
    with open(__file__.replace(".py", "_results.txt"), "w") as f:
        f.write(txt + "\n")
