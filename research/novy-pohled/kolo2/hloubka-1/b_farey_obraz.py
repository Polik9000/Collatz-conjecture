"""Cast B: Fareyuv obraz racionalnich cyklu x_c = S(c)/D(c).

(1) Pro kazde dve Fareyovy sousedky u1/k1 < u2/k2 v [0,1] (k1 u2 - k2 u1 = 1):
    x_{c1} - x_{c2} = E/(D1 D2), E = -2^{k2-1} 3^{u1}  (jednotka okruhu Z[1/6]);
    pro nesousedy (k1 u2 - k2 u1 = m > 1) zjisti, zda je E jednotka.
(2) Vazena mediantova formule a "mezi": x_c lezi mezi x_{c1}, x_{c2}, prave kdyz D1 D2 > 0.
(3) Usporadani: je x_c monotonni ve smernici u/k na kazde strane primky u/k = log_3 2?
    Ktery prvek racionalniho cyklu je x_c (nejvetsi/nejmensi)?
(4) Srovnani s tvrzenim (Halbeisen-Hungerbuhler 1997; Fernandez-Ibanez, arXiv 2607.24844):
    Christoffelova slova (az na rotaci) jednoznacne maximalizuji C_min(w) = min_rot S
    mezi vsemi slovy delky k s u jednickami.
Spusteni: nice python3 b_farey_obraz.py > b_farey_obraz_vystup.txt
"""
from fractions import Fraction
from math import gcd, log
from itertools import combinations
from spolecne import christ, S_of, D_of, E, rot, rotations, canon, farey_parents, is_unit, wstr

L3 = log(2) / log(3)   # log_3 2: smernice u/k, kde D meni znamenko

# (1) sousede a nesousede
K = 60
pairs_nb = pairs_non = unit_non = 0
examples_non_unit = []
fr = [(k, u) for k in range(1, K + 1) for u in range(0, k + 1) if gcd(k, u) == 1]
for (k1, u1) in fr:
    for (k2, u2) in fr:
        m = k1 * u2 - k2 * u1
        if m <= 0 or k1 + k2 > K:
            continue
        c1, c2 = christ(k1, u1), christ(k2, u2)
        e = E(c1, c2)
        x1, x2 = Fraction(S_of(c1), D_of(c1)), Fraction(S_of(c2), D_of(c2))
        assert x1 - x2 == Fraction(e, D_of(c1) * D_of(c2))
        if m == 1:
            pairs_nb += 1
            assert e == -(2 ** (k2 - 1)) * 3 ** u1
        else:
            pairs_non += 1
            if is_unit(e):
                unit_non += 1
                if len(examples_non_unit) < 10:
                    examples_non_unit.append(((k1, u1), (k2, u2), m, e))
print(f"(1) k1+k2 <= {K}: Fareyovych sousedu {pairs_nb} (vsichni: E = -2^(k2-1) 3^u1, jednotka Z[1/6]);")
print(f"    nesousedu (m = k1 u2 - k2 u1 > 1): {pairs_non}, z toho E jednotka: {unit_non}; priklady: {examples_non_unit}")

# (2) vazeny median a 'mezi'
bad = 0
cnt_same = cnt_opp = between_same = between_opp = 0
for k in range(2, 121):
    for u in range(1, k):
        if gcd(k, u) != 1:
            continue
        (k1, u1), (k2, u2) = farey_parents(k, u)
        c1, c2, c = christ(k1, u1), christ(k2, u2), christ(k, u)
        S1, D1, S2, D2 = S_of(c1), D_of(c1), S_of(c2), D_of(c2)
        if (S_of(c), D_of(c)) != (3 ** u2 * S1 + 2 ** k1 * S2, 3 ** u2 * D1 + 2 ** k1 * D2):
            bad += 1
        x, x1, x2 = Fraction(S_of(c), D_of(c)), Fraction(S1, D1), Fraction(S2, D2)
        betw = min(x1, x2) < x < max(x1, x2)
        if D1 * D2 > 0:
            cnt_same += 1
            between_same += betw
        else:
            cnt_opp += 1
            between_opp += betw
print(f"(2) k <= 120: vazeny median (S,D)(c) = 3^u2 (S,D)(c1) + 2^k1 (S,D)(c2): chyb {bad}")
print(f"    D1 D2 > 0: {cnt_same} pripadu, x_c mezi x_c1 a x_c2: {between_same}")
print(f"    D1 D2 < 0: {cnt_opp} pripadu, x_c mezi x_c1 a x_c2: {between_opp}")

# (3) usporadani podle smernice
for side, cond in (("D>0 (u/k < log_3 2)", lambda k, u: 2 ** k > 3 ** u),
                   ("D<0 (u/k > log_3 2)", lambda k, u: 2 ** k < 3 ** u)):
    for KK in (20, 40, 80):
        pts = sorted([(Fraction(u, k), k, u) for k in range(1, KK + 1) for u in range(1, k + 1)
                      if gcd(k, u) == 1 and cond(k, u)])
        xs = [Fraction(S_of(christ(k, u)), D_of(christ(k, u))) for (_, k, u) in pts]
        inc = sum(1 for a, b in zip(xs, xs[1:]) if b > a)
        dec = sum(1 for a, b in zip(xs, xs[1:]) if b < a)
        print(f"(3) {side}, k <= {KK}: {len(pts)} bodu; sousedni dvojice podle smernice: x roste {inc}x, klesa {dec}x")
    if side.startswith("D>0"):
        pts = sorted([(Fraction(u, k), k, u) for k in range(1, 21) for u in range(1, k + 1)
                      if gcd(k, u) == 1 and cond(k, u)])
        print("    prvnich par bodu (u/k, x_c):",
              [(f"{u}/{k}", round(float(Fraction(S_of(christ(k, u)), D_of(christ(k, u)))), 3)) for (_, k, u) in pts[-12:]])

# ktery prvek cyklu je x_c?
stat = {"D>0 max": 0, "D>0 min": 0, "D>0 jiny": 0, "D<0 max": 0, "D<0 min": 0, "D<0 jiny": 0}
for k in range(2, 61):
    for u in range(1, k):
        if gcd(k, u) != 1:
            continue
        c = christ(k, u)
        D = D_of(c)
        vals = [Fraction(S_of(r), D) for r in rotations(c)]
        x = vals[0]
        sgn = "D>0" if D > 0 else "D<0"
        if x == max(vals):
            stat[sgn + " max"] += 1
        elif x == min(vals):
            stat[sgn + " min"] += 1
        else:
            stat[sgn + " jiny"] += 1
        # horni Christoffelovo slovo = obracene dolni; S je tam nejmensi
        up = tuple(reversed(c))
        assert S_of(up) == min(S_of(r) for r in rotations(c)), (k, u)
        assert S_of(c) == max(S_of(r) for r in rotations(c)), (k, u)
print(f"(3') k <= 60: dolni slovo c(k,u) ma mezi rotacemi nejvetsi S a horni (obracene) nejmensi S -- overeno;"
      f" poloha x_c v cyklu: {stat}")

# (4) extremalita: max_w min_rot S(w) nad vsemi slovy s (k,u)
bad = tot = 0
for k in range(2, 19):
    for u in range(1, k):
        g = gcd(k, u)
        best = None
        arg = set()
        for ones in combinations(range(k), u):
            w = tuple(1 if i in ones else 0 for i in range(k))
            if w != canon(w):
                continue
            m = min(S_of(r) for r in rotations(w))
            if best is None or m > best:
                best, arg = m, {w}
            elif m == best:
                arg.add(w)
        cc = christ(k // g, u // g) * g     # Christoffelovo slovo parametru (k,u)
        tot += 1
        if arg != {canon(cc)}:
            bad += 1
            print("   (4) PROTIPRIKLAD", k, u, [wstr(a) for a in arg], wstr(canon(cc)))
print(f"(4) k <= 18, vsechna u: max_w min_rot S(w) dosazeno jen tridou Christoffelova slova: "
      f"{tot - bad} z {tot} pripadu (protiprikladu {bad})")
