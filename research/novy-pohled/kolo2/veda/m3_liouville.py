#!/usr/bin/env python3
"""Model 3 (fyzika): Liouvilleova veta pro rodinu "znamenkovych pravidel".

Pravidlo e: liche zbytky mod 2^j -> {+1, -1}.
    T_e(n) = n/2                 pro sude n
    T_e(n) = (3n + e(n mod 2^j))/2   pro liche n
e = +1 vsude je 3n+1, e = -1 vsude je 3n-1.

Pocitame pro kazde pravidlo:
  (1) zda zobrazeni liche vetve r -> (3r+e(r))/2 mod 2^(j-1) je bijekce
      (to je presne podminka zachovani Haarovy miry na Z_2, viz README);
  (2) stacionarni frekvenci lichych kroku p (Markovuv retezec na zbytcich
      mod 2^j, presne zlomky pres sympy) a drift p*ln3 - ln2;
  (3) "certifikat poklesu": prohledavani 2-adickych trid do hloubky K,
      zda kazda trida ma koeficientovy stopping time (3^u < 2^t);
  (4) cykly mezi kladnymi cisly <= NMAX a pocet drah, ktere prerostou 10^40.
Symetrie: T_e(-n) = -T_e'(n), kde e'(r) = -e(-r mod 2^j).

Spusteni:  nice python3 m3_liouville.py   (asi 2-4 minuty)
"""
import itertools
import sys
from fractions import Fraction
import sympy

NMAX = 20000          # kladna startovni cisla pro hledani cyklu
BIG = 10 ** 40        # prah "divergence"
STEPS = 20000         # max kroku na jednu drahu
KMAX = 26             # max hloubka 2-adickeho certifikatu


def make_T(j, e):
    M = 1 << j

    def T(n):
        if n % 2 == 0:
            return n // 2
        return (3 * n + e[n % M]) // 2
    return T


def is_bijective(j, e):
    M2 = 1 << (j - 1)
    img = set()
    for r in range(1, 1 << j, 2):
        img.add(((3 * r + e[r]) // 2) % M2)
    return len(img) == M2


def stationary_odd_freq(j, e):
    """Markovuv retezec na zbytcich mod 2^j pro Haarovsky nahodne x.
    Z r jde s pr. 1/2 do f(r) a f(r)+2^(j-1), kde f(r) = T(r) mod 2^(j-1).
    Vrati Cesarovu limitu frekvence lichych stavu ze stejnomerneho startu."""
    M = 1 << j
    M2 = M >> 1
    P = sympy.zeros(M, M)
    for r in range(M):
        if r % 2 == 0:
            f = (r // 2) % M2
        else:
            f = ((3 * r + e[r]) // 2) % M2
        P[r, f] += sympy.Rational(1, 2)
        P[r, f + M2] += sympy.Rational(1, 2)
    # Cesarova limita: najdeme vsechny stacionarni rozdeleni a promitneme
    # stejnomerny start. Jednodussi: iterujeme presne dost dlouho a
    # zprumerujeme (retezec je konecny, perioda deli M!) -> pouzijeme
    # resolventu: limita (1/N) sum v P^k = v * Pi, Pi = projekce na jadro (I-P).
    # Pro male M staci numericky s vysokou presnosti a pak overime presne.
    import numpy as np
    Pn = np.array(P.tolist(), dtype=float)
    v = np.full(M, 1.0 / M)
    acc = np.zeros(M)
    N = 4000
    for _ in range(N):
        acc += v
        v = v @ Pn
    acc /= N
    p_num = acc[1::2].sum()
    # presne: najdi stacionarni rozdeleni (levy vlastni vektor pro 1)
    ns = (P.T - sympy.eye(M)).nullspace()
    exact = None
    if len(ns) == 1:
        w = ns[0]
        w = w / sum(w)
        exact = sum(w[r] for r in range(1, M, 2))
    return p_num, exact, len(ns)


def certificate(j, e, kmax=KMAX):
    """BFS pres 2-adicke tridy (r mod 2^m). Pro tridu sledujeme T^t(x) =
    (A x + B)/2^t. Trida je 'certifikovana', kdyz A < 2^t. Vrati
    (hloubka, kdy vse certifikovano, max prah) nebo (None, pocet prezivsich)."""
    M = 1 << j
    # stav: (r, m, A, B, t, y_r)  kde y_r = T^t(r) presne (cele cislo)
    # Pouzijeme reprezentanta r v [0,2^m); y mod 2^j je platne, kdyz m >= t+j.
    frontier = [(r, j, 1, 0, 0) for r in range(M)]
    maxthr = Fraction(0)
    for depth in range(j, kmax + 1):
        new = []
        for (r, m, A, B, t) in frontier:
            # posouvej, dokud muzeme urcit dalsi krok
            ok = False
            while m >= t + j:
                y = (A * r + B) >> t  # presne deleni (A r + B je delitelne 2^t)
                assert (A * r + B) % (1 << t) == 0
                if y % 2 == 0:
                    # y/2: (A x + B)/2^(t+1)
                    t += 1
                else:
                    ee = e[y % M]
                    # (3y+ee)/2 = (3(Ax+B)/2^t + ee)/2 = (3A x + 3B + ee 2^t)/2^(t+1)
                    A, B, t = 3 * A, 3 * B + ee * (1 << t), t + 1
                if A < (1 << t):
                    thr = Fraction(B, (1 << t) - A)
                    if thr > maxthr:
                        maxthr = thr
                    ok = True
                    break
            if not ok:
                if m + 1 > kmax:
                    new.append((r, m, A, B, t))
                else:
                    new.append((r, m + 1, A, B, t))
                    new.append((r + (1 << m), m + 1, A, B, t))
        frontier = new
        if not frontier:
            return depth, maxthr, 0
        if all(m > kmax for (_, m, _, _, _) in frontier):
            break
        # zastav, kdyz by frontier byl prilis velky
        if len(frontier) > 400000:
            return None, None, len(frontier)
    return None, None, len(frontier)


def orbit_scan(j, e, nmax=NMAX):
    T = make_T(j, e)
    cycles = {}
    div = 0
    known_good = set()   # cisla, o kterych vime, ze dojdou do znameho cyklu
    for n0 in range(1, nmax + 1):
        seen = {}
        n = n0
        path = []
        status = None
        for step in range(STEPS):
            if n in known_good:
                status = 'known'
                break
            if n in seen:
                # novy cyklus
                i = seen[n]
                cyc = path[i:]
                mn = min(cyc)
                if mn not in cycles:
                    cycles[mn] = len(cyc)
                status = 'cycle'
                break
            if n > BIG:
                status = 'div'
                break
            seen[n] = len(path)
            path.append(n)
            n = T(n)
        if status == 'div' or status is None:
            div += 1
        else:
            known_good.update(path)
    return cycles, div


def rule_str(j, e):
    return ''.join('+' if e[r] == 1 else '-' for r in range(1, 1 << j, 2))


def mirror(j, e):
    M = 1 << j
    return {r: -e[(-r) % M] for r in range(1, M, 2)}


def main():
    out = []
    def P(*a):
        s = ' '.join(str(x) for x in a)
        print(s)
        out.append(s)
        sys.stdout.flush()

    import math
    crit = math.log(2) / math.log(3)
    P('Model 3: znamenkova pravidla e(n mod 2^j) in {+1,-1}')
    P('kriticka frekvence lichych kroku log_3 2 =', round(crit, 6))
    for j in (2, 3, 4):
        P()
        P('=' * 70)
        P(f'j = {j}: pravidla na lichych zbytcich mod {1 << j} (poradi zbytku 1,3,5,...)')
        P('pravidlo | bijekce | p (presne) | drift | certifikat (hloubka, prah) | cykly min:delka (n<=%d) | div' % NMAX)
        odd = list(range(1, 1 << j, 2))
        rows = []
        for signs in itertools.product((1, -1), repeat=len(odd)):
            e = dict(zip(odd, signs))
            bij = is_bijective(j, e)
            pnum, pex, nker = stationary_odd_freq(j, e)
            drift = pnum * math.log(3) - math.log(2)
            dep, thr, surv = certificate(j, e, KMAX if j < 4 else 22)
            if dep is not None:
                cert = f'ano ({dep}, {float(thr):.3g})'
            else:
                cert = f'ne do K (prezivsich {surv})'
            cyc, div = orbit_scan(j, e)
            cs = ' '.join(f'{m}:{L}' for m, L in sorted(cyc.items())[:8])
            if len(cyc) > 8:
                cs += f' ...(+{len(cyc) - 8})'
            pstr = str(pex) if pex is not None else f'~{pnum:.4f} (jadro dim {nker})'
            rows.append((rule_str(j, e), bij, pstr, drift, cert, cs, div))
            P(f'{rule_str(j, e)} | {"ANO" if bij else "ne"} | {pstr} | {drift:+.4f} | {cert} | {cs} | {div}')
        nb = sum(1 for r in rows if r[1])
        P(f'pocet bijektivnich (Haar zachovavajicich) pravidel: {nb} z {len(rows)}')
    P()
    P('Overeni lemmatu pro j = 2..8 (vycet vsech pravidel jen pro j<=5, jinak nahodne):')
    import random
    random.seed(1)
    for j in range(2, 9):
        odd = list(range(1, 1 << j, 2))
        cnt = 0
        tot = 0
        if j <= 5:
            it = itertools.product((1, -1), repeat=len(odd))
        else:
            it = (tuple(random.choice((1, -1)) for _ in odd) for _ in range(20000))
        for signs in it:
            e = dict(zip(odd, signs))
            tot += 1
            if is_bijective(j, e):
                cnt += 1
                assert len(set(signs)) == 1, signs
        P(f'  j={j}: testovano {tot} pravidel, bijektivnich {cnt} (vzdy jen konstantni)')
    with open(__file__.replace('.py', '_results.txt'), 'w') as f:
        f.write('\n'.join(out) + '\n')


if __name__ == '__main__':
    main()
