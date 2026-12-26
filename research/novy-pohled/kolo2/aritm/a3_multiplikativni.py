"""Napad (3a): "soucinova relaxace" cyklu.

Pro cyklus 3x+d s lichymi cleny m_1..m_u plati presne
    prod (3 m_i + d) = 2^E * prod m_i ,   E = pocet sudych kroku = k - u... (zde E = sum v2(3m+d))
coz je totez jako  prod f(m_i) = prod m_i,  kde f(m) = lichá cast (3m+d).
Z teto rovnosti plyne realna rovnost prod (3 + d/m_i) = 2^E, tedy pro d=+1
nutne 2^E > 3^u (znamenko D!). Relaxace R_d: hledame konecnou mnozinu
(nebo multimnozinu) M lichych cisel >= 5 se stejnou vlastnosti
prod_{m in M} f(m) = prod_{m in M} m, ale BEZ pozadavku, aby f permutovalo M.

Kazdy cyklus je resenim R_d. Kdyby R_{+1} nemela netrivialni reseni,
3n+1 by nemelo netrivialni cykly. Tady hledame protipriklady (ILP).

Vystup: a3_vystup.txt
"""
import sys
import numpy as np
from math import log
from scipy.optimize import milp, LinearConstraint, Bounds
from sympy import factorint

out = open("a3_vystup.txt", "w")


def P(*a):
    print(*a)
    print(*a, file=out)
    out.flush()


def oddpart(x):
    while x % 2 == 0:
        x //= 2
    return x


def f(m, d):
    return oddpart(3 * m + d)


def v2(x):
    e = 0
    while x % 2 == 0:
        x //= 2
        e += 1
    return e


def check_solution(M, d):
    num = 1
    den = 1
    for m in M:
        num *= f(m, d)
        den *= m
    E = sum(v2(3 * m + d) for m in M)
    u = len(M)
    return num == den, E, u


def solve(d, N, distinct, exclude=(), maxsize=None, extra_cuts=()):
    cand = [m for m in range(5, N + 1, 2) if m % 3 != 0 and 3 * m + d > 0
            and m not in exclude]
    # vyhod pevne body f(m) = m (trivialni) -- pro d = 1 zadne nad 1, pro
    # d = -1 take zadne nad 1, pro d = 5 m = 5 (5 -> 20 -> 5)
    cand = [m for m in cand if f(m, d) != m]
    primes = set()
    fac_m = {}
    fac_f = {}
    for m in cand:
        fac_m[m] = factorint(m)
        fac_f[m] = factorint(f(m, d))
        primes |= set(fac_m[m]) | set(fac_f[m])
    primes = sorted(p for p in primes if p not in (2, 3))
    pidx = {p: i for i, p in enumerate(primes)}
    nv = len(cand)
    A = np.zeros((len(primes), nv))
    for j, m in enumerate(cand):
        for p, e in fac_f[m].items():
            if p in pidx:
                A[pidx[p], j] += e
        for p, e in fac_m[m].items():
            A[pidx[p], j] -= e
    cons = [LinearConstraint(A, 0, 0), LinearConstraint(np.ones((1, nv)), 1, np.inf)]
    if maxsize:
        cons.append(LinearConstraint(np.ones((1, nv)), 1, maxsize))
    for cut in extra_cuts:
        row = np.zeros((1, nv))
        for m in cut:
            if m in cand:
                row[0, cand.index(m)] = 1
        cons.append(LinearConstraint(row, -np.inf, len(cut) - 1))
    ub = 1 if distinct else 50
    res = milp(c=np.ones(nv), constraints=cons, integrality=np.ones(nv),
               bounds=Bounds(0, ub), options={"time_limit": 600})
    if res.status != 0 or res.x is None:
        return None, res.status
    x = np.round(res.x).astype(int)
    M = []
    for j, m in enumerate(cand):
        M += [m] * x[j]
    return M, res.status


def describe(M, d):
    ok, E, u = check_solution(M, d)
    D = 2 ** E - 3 ** u
    is_cycle = sorted(f(m, d) for m in M) == sorted(M)
    return (f"M = {M}\n    prod f(M) = prod M: {ok};  u = |M| = {u}, E = {E}, "
            f"D = 2^E - 3^u = {D} ({'>0' if D > 0 else '<0'}); "
            f"f permutuje M (skutecny cyklus): {is_cycle}\n"
            f"    f na M: " + ", ".join(f"{m}->{f(m, d)}" for m in sorted(set(M))))


P("Soucinova relaxace R_d: prod f(m) = prod m, prvky >= 5, bez permutace.\n")
# rucne nalezeny priklad pro d = +1
M0 = [7, 7, 11, 11, 13, 17, 17, 65]
P("Rucni priklad, d = +1 (multimnozina):")
P("  " + describe(M0, 1))
P("")

for d in (1, -1, 5):
    for distinct in (False, True):
        for N in (200, 1000):
            M, st = solve(d, N, distinct)
            P(f"d = {d:+d}, prvky v [5,{N}], {'mnozina' if distinct else 'multimnozina'}: "
              + ("zadne reseni" if M is None else ""))
            if M is not None:
                P("  " + describe(M, d))
    P("")

# vice ruznych reseni (mnoziny) pro d = +1: postupne zakazuj nalezena
P("Dalsi reseni pro d = +1 (mnoziny, prvky <= 1000), postupne s 'no-good' rezy:")
cuts = []
for it in range(6):
    M, st = solve(1, 1000, True, extra_cuts=cuts)
    if M is None:
        P("  dalsi nenalezeno")
        break
    P(f"  #{it+1}: " + describe(M, 1))
    cuts.append(list(set(M)))

# d = -1 bez prvku skutecnych cyklu {5,7} a {17,25,37,55,41,61,91}
P("")
P("d = -1, ale bez lichych clenu skutecnych cyklu 3n-1 (5,7 a 17,25,37,41,55,61,91):")
excl = (5, 7, 17, 25, 37, 41, 55, 61, 91)
for distinct in (False, True):
    for N in (200, 1000, 3000):
        M, st = solve(-1, N, distinct, exclude=excl)
        P(f"  prvky v [5,{N}], {'mnozina' if distinct else 'multimnozina'}: "
          + ("zadne reseni" if M is None else ""))
        if M is not None:
            P("    " + describe(M, -1))

# d = +1: nejmensi velikost reseni (mnoziny) podle horni meze prvku
P("")
P("Nejmensi |M| (mnozina) podle meze N, d = +1 a d = -1 (bez skutecnych cyklu):")
for N in (50, 100, 150, 200, 300, 500):
    r = []
    for d, ex in ((1, ()), (-1, excl)):
        M, st = solve(d, N, True, exclude=ex)
        r.append("-" if M is None else f"{len(M)} {sorted(M)}")
    P(f"  N = {N:4d}:  d=+1: {r[0]:40s}  d=-1: {r[1]}")
