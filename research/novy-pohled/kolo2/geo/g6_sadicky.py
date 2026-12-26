# G6: S-adicky prostor  X = R x Z_2 x Q_3  (a Z_p pro p >= 5).
# Obe vetve T jsou afinni s multiplikatorem 1/2 a 3/2.  Pro Haarovu miru na R x Q_2 x Q_3 je jakobian
#   |lambda|_inf * |lambda|_2 * |lambda|_3 = 1  (formule soucinu), tj. obe vetve ZACHOVAVAJI OBJEM.
# Cyklus se slovem w: A_w(x) = lambda x + c,  lambda = 3^u/2^k,  c = d S/2^k.  V kazdem smeru (R, Q_2, Q_3)
# je pevny bod pritahujici nebo odpuzujici; znamenko d se projevi JEN ve smeru R (fakt 5).
# Pro p >= 5, p | D: A_w je izometrie Z_p, "skoro posunuti" (lambda = 1 mod p^e, e = v_p(D)); pevny bod lezi v Z_p
# prave kdyz v_p(S) >= e.  Cyklus <=> tato lokalni podminka plati pro VSECHNA p | D (lokalne-globalni obraz).
# Merime: frekvence lokalnich podminek a jejich (ne)zavislost, na obou stranach primky.
import math
from fractions import Fraction as Fr
from sympy import factorint
from common import *

out = open("g6_results.txt", "w")
def pr(*a):
    print(*a); print(*a, file=out)

def absp(q, p):
    q = Fr(q)
    if q == 0: return 0
    v = 0; a, b = q.numerator, q.denominator
    while a % p == 0: a //= p; v += 1
    while b % p == 0: b //= p; v -= 1
    return Fr(p) ** (-v) if v >= 0 else Fr(p ** (-v))

for lam in (Fr(1, 2), Fr(3, 2)):
    pr(f"vetev lambda={lam}: |.|_inf={float(abs(lam))}, |.|_2={absp(lam,2)}, |.|_3={absp(lam,3)}, soucin={abs(lam)*absp(lam,2)*absp(lam,3)}")

sig = {}
for d in [x for x in range(-299, 300) if x % 2 and x % 3]:
    for cyc in find_cycles(d, 3000):
        w = word_of(cyc); k = len(w); u = sum(w)
        if u == 0: continue
        lam = Fr(3 ** u, 2 ** k)
        s = ('R:stahuje' if abs(lam) < 1 else 'R:roztahuje', 'Q2:roztahuje' if absp(lam, 2) > 1 else 'Q2:stahuje',
             'Q3:stahuje' if absp(lam, 3) < 1 else 'Q3:roztahuje')
        sig[(d > 0, s)] = sig.get((d > 0, s), 0) + 1
pr("signatura pevnych bodu celociselnych cyklu (d>0?, (R, Q2, Q3)): pocet")
for kk, vv in sorted(sig.items()): pr("  ", kk, vv)

pr("\nlokalni podminky v_p(S) >= v_p(D) pro p | D, p >= 5; slova s u nejblize primce, k = 8..20")
pr("k u strana D=rozklad | pro kazde p: pozorovana frekvence / p^-e | vsechna p soucasne: pozorovano / soucin marginal / 1/|D|")
L = math.log2(3)
for k in range(8, 21):
    for u in (math.floor(k / L), math.ceil(k / L)):
        D = 2 ** k - 3 ** u; Dm = abs(D)
        if abs(k - u * L) > 1 or Dm == 1: continue
        f = factorint(Dm)
        if len(f) < 2: continue
        tot = 0; cnt = {p: 0 for p in f}; both = 0
        # vsechna slova s danym (k,u): pres kombinace pozic
        from itertools import combinations
        for pos in combinations(range(k), u):
            S = 0
            for i, a in enumerate(pos): S += 3 ** (u - 1 - i) * 2 ** a
            tot += 1; allok = True
            for p, e in f.items():
                if S % p ** e == 0: cnt[p] += 1
                else: allok = False
            both += allok
        marg = 1.0
        parts = []
        for p, e in f.items():
            parts.append(f"p={p}^{e}: {cnt[p]/tot:.4f}/{p**-e:.4f}"); marg *= cnt[p] / tot
        pr(f"{k:2d} {u:2d} {'pod' if D>0 else 'nad'} D={Dm}={dict(f)} | " + "; ".join(parts) +
           f" | {both/tot:.2e} / {marg:.2e} / {1/Dm:.2e}  ({both} slov)")
