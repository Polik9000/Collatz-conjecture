"""Overeni (oponent): minimalni velikost reseni soucinove relaxace (README 3.2)
plati pro VSECHNY meze prvku, ne jen pro N <= 3000 z ILP.

Realna rovnost: prod (1 + d/(3 m_i)) = 2^E / 3^u.
 d = +1, prvky m >= 5: kazdy cinitel je v (1, 16/15]  =>  1 < 2^E/3^u <= (16/15)^u.
 d = -1, bez 5 a 7 (nejmensi povoleny prvek 11): cinitel v [32/33, 1)
                                               =>  (32/33)^u <= 2^E/3^u < 1.
Pro d = +1 propusti nerovnost jen (u,E) = (3,5); ten vyloucime uplnym vyctem.
Spusteni: python3 ov3_relaxace_meze_overeni.py
"""
from fractions import Fraction as F

print("d = +1, prvky >= 5:")
for u in range(1, 6):
    ok = [E for E in range(1, 4 * u + 2) if 1 < F(2 ** E, 3 ** u) <= F(16, 15) ** u]
    print(f"  u = {u}: pripustna E podle realne nerovnosti: {ok}")
# (u,E) = (3,5): (3+1/m1)(3+1/m2)(3+1/m3) = 32, m liche, >= 5, nedelitelne 3.
allowed = [m for m in range(5, 400, 2) if m % 3]
sol = []
for i, a in enumerate(allowed):
    fa = 3 + F(1, a)
    if fa * F(16, 5) ** 2 < 32:   # i se dvema nejvetsimi ciniteli uz 32 nedosahneme
        break
    for b in allowed[i:]:
        fb = 3 + F(1, b)
        if fa * fb * F(16, 5) < 32:
            break
        r = F(32) / (fa * fb) - 3   # = 1/m3
        if r > 0 and r.numerator == 1:
            c = r.denominator
            if c >= b and c % 2 == 1 and c % 3 and c >= 5:
                sol.append((a, b, c))
print(f"  (u,E) = (3,5): reseni trojic: {sol}  (prazdne => u <= 4 nemozne, minimum je 5)")

print("d = -1, bez 5 a 7 (nejmensi prvek 11):")
for u in range(1, 8):
    ok = [E for E in range(1, 2 * u + 2) if F(32, 33) ** u <= F(2 ** E, 3 ** u) < 1]
    print(f"  u = {u}: pripustna E: {ok}")
