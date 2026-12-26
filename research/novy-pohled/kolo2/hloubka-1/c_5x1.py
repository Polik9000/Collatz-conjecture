"""Cast D(1): multiplikator p = 5.  T(n) = n/2 (sude), (5n+d)/2 (liche).

(a) 5x+1: vsechny cykly ze startu |n| <= N1 (implicitne 10^6), mez uniku 10^12.
    Pamet: bytearray pro |n| <= M (stav 1 = unikne, 2 = dojde do cyklu).
(b) Veta K_5 pro 5x+d, d nesoudelne s 10, |d| <= 30, starty |n| <= 10^4:
    kazdy Christoffeluv cyklus ma (2^k - 5^u) | d; kazde (k,u) s |D| | d dava cyklus.
Spusteni: nice python3 c_5x1.py > c_5x1_vystup.txt
"""
import sys
from math import gcd
from spolecne import christ, S_of, D_of, canon, is_primitive, is_christoffel_class, wstr, T

P = 5
N1 = int(sys.argv[1]) if len(sys.argv) > 1 else 10 ** 6
ESC = 10 ** 12
M = 4 * N1


def cycles_with_memo(d, N, esc, M):
    st = bytearray(2 * M + 1)       # index n + M
    cycles = []
    n_esc = 0
    for n0 in range(-N, N + 1):
        if n0 == 0 or st[n0 + M]:
            continue
        path = []
        pos = {}
        n = n0
        outcome = None
        while True:
            if -M <= n <= M and st[n + M]:
                outcome = st[n + M]
                break
            if n in pos:
                cycles.append(path[pos[n]:])
                outcome = 2
                break
            if abs(n) > esc:
                outcome = 1
                break
            pos[n] = len(path)
            path.append(n)
            n = T(n, d, P)
        if outcome == 1:
            n_esc += 1
        for m in path:
            if -M <= m <= M:
                st[m + M] = outcome
    return cycles, n_esc


# (a)
cyc, n_esc = cycles_with_memo(1, N1, ESC, M)
print(f"(a) 5x+1, starty |n| <= {N1}, mez uniku {ESC}: nalezeno {len(cyc)} cyklu; "
      f"startu (s vlastni drahou), ktere prekrocily mez: {n_esc}")
for c in sorted(cyc, key=lambda c: (len(c), min(c))):
    w = tuple(m % 2 for m in c)
    k, u = len(w), sum(w)
    D = D_of(w, P)
    S = S_of(w, P)
    assert c[0] * D == S
    print(f"   cyklus {sorted(c)}: k={k}, u={u}, D=2^k-5^u={D}, slovo {wstr(canon(w))}, "
          f"Christoffel: {is_christoffel_class(w)}, Christoffel c(k,u) = "
          f"{wstr(christ(k,u)) if gcd(k,u)==1 else '-'}")
print("   Veta K_5 pro d=1: Christoffeluv cyklus jen pri |2^k - 5^u| = 1, tj. (k,u) = (2,1), D = -1,"
      " n = -S(c): cyklus {-1,-2}; kladne Christoffelovy cykly 5x+1 neexistuji.")
pairs = [(k, u, 2 ** k - 5 ** u) for k in range(1, 400) for u in range(1, k + 1)
         if gcd(k, u) == 1 and abs(2 ** k - 5 ** u) <= 1]
print("   kontrola |2^k - 5^u| = 1 pro k < 400:", pairs)

# (b)
print("\n(b) Veta K_5 pro 5x+d, |d| <= 30, gcd(d,10)=1, starty |n| <= 10^4, mez uniku 10^10")
pred = [(k, u) for k in range(1, 200) for u in range(1, k + 1)
        if gcd(k, u) == 1 and abs(2 ** k - 5 ** u) <= 30]
print("   body s |2^k - 5^u| <= 30:", [(k, u, 2 ** k - 5 ** u) for (k, u) in pred])
bad = 0
for d in [d for d in range(1, 31) if gcd(d, 10) == 1]:
    cyc, n_esc = cycles_with_memo(d, 10 ** 4, 10 ** 10, 4 * 10 ** 4)
    found = {}
    for c in cyc:
        w = tuple(m % 2 for m in c)
        k, u = len(w), sum(w)
        D = D_of(w, P)
        assert c[0] * D == d * S_of(w, P)
        ch = is_christoffel_class(w)
        found[frozenset(c)] = (min(c, key=abs), k, u, D, ch)
        if ch and d % D:
            print("   CHYBA: Christoffeluv cyklus s D nedeli d", d, c)
            bad += 1
    missing = []
    for (k, u) in pred:
        D = 2 ** k - 5 ** u
        if d % D:
            continue
        n = d * S_of(christ(k, u), P) // D
        xs = [n]
        m = T(n, d, P)
        while m != n:
            xs.append(m)
            m = T(m, d, P)
        if frozenset(xs) not in found and any(abs(x) <= 10 ** 4 for x in xs):
            missing.append((k, u))
            bad += 1
    chr_list = sorted((v[0], v[1], v[2], v[3]) for v in found.values() if v[4])
    print(f"   5x+{d}: cyklu {len(cyc)} (uniku {n_esc}); Christoffelovy (min|.|,k,u,D): {chr_list}"
          + (f"; CHYBI {missing}" if missing else ""))
print("   chyb:", bad)
