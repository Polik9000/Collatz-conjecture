"""Kontrola Vety K proti uplnemu vyctu cyklu 3x+d, |d| <= 50, gcd(d,6) = 1.

Pro d > 0 projdu vsechny starty n z [-N, N] \\ {0} (N = 10^5 implicitne). Cykly 3x-d jsou
presne zaporne vzaty cykly 3x+d, protoze T_{-d}(n) = -T_d(-n). Vycet tedy pokryva oba znaky d.
Detekce cyklu: pamet (slovnik) navstivenych hodnot; cesta se ukonci pri navratu do sebe
(novy cyklus), pri zasahu do uz znamych hodnot, nebo pri |n| > MEZ (unik; nenastal).

Kontroly:
  (K1) kazdy nalezeny Christoffeluv cyklus ma (2^k - 3^u) | d;
  (K2) kazde nesoudelne (k,u), k <= 200, s |D| | d dava cyklus n = d*S(c)/D se spravnym znamenkem
       a tento cyklus je ve vyctu (ma prvek v [-N, N]);
  (K3) rovnice n*D = d*S pro vsechny nalezene cykly.
Spusteni: nice python3 b_cykly_vycet.py [N]  > b_cykly_vycet_vystup.txt
"""
import sys
from math import gcd
from spolecne import christ, S_of, D_of, canon, is_primitive, is_christoffel_class, wstr, T

N = int(sys.argv[1]) if len(sys.argv) > 1 else 10 ** 5
MEZ = 10 ** 18


def all_cycles(d):
    memo = {}
    cycles = []
    escaped = 0
    for n0 in range(-N, N + 1):
        if n0 == 0 or n0 in memo:
            continue
        path = []
        pos = {}
        n = n0
        while True:
            if n in memo:
                break
            if n in pos:
                cyc = path[pos[n]:]
                cycles.append(cyc)
                break
            if abs(n) > MEZ:
                escaped += 1
                break
            pos[n] = len(path)
            path.append(n)
            n = T(n, d)
        for m in path:
            memo[m] = 1
    return cycles, escaped


def word_of(cyc):
    # zacni v nejmensim prvku v absolutni hodnote? -> zacni v prvnim prvku cyklu
    return tuple(m % 2 for m in cyc)


ds = [d for d in range(1, 51) if gcd(d, 6) == 1]
# predpovedi z Vety K: (k,u) nesoudelne, k <= 200, |D| | d
pred_pairs = [(k, u) for k in range(1, 201) for u in range(1, k + 1)
              if gcd(k, u) == 1 and abs(2 ** k - 3 ** u) <= 50]
print("Body (k,u) s |2^k-3^u| <= 50 (k<=200, gcd=1):",
      [(k, u, 2 ** k - 3 ** u) for (k, u) in pred_pairs])
print(f"Starty |n| <= {N}, mez uniku {MEZ}\n")

total_bad = 0
summary = []
for d in ds:
    cycles, esc = all_cycles(d)
    found = {}
    for cyc in cycles:
        w = word_of(cyc)
        k, u = len(w), sum(w)
        D = D_of(w)
        S = S_of(w)
        if cyc[0] * D != d * S:          # (K3)
            print("CHYBA rovnice cyklu", d, cyc)
            total_bad += 1
        chris = is_christoffel_class(w)
        found[frozenset(cyc)] = (min(cyc, key=abs), k, u, D, chris, w)
        if chris and d % D != 0:          # (K1)
            print("CHYBA K1:", d, cyc)
            total_bad += 1
    # (K2)
    k2_ok = []
    for (k, u) in pred_pairs:
        D = 2 ** k - 3 ** u
        if d % D:
            continue
        c = christ(k, u)
        n = d * S_of(c) // D
        # cyklus z n
        xs = [n]
        m = T(n, d)
        while m != n:
            xs.append(m)
            m = T(m, d)
        key = frozenset(xs)
        inrange = any(abs(x) <= N for x in xs)
        present = key in found
        if inrange and not present:
            print("CHYBA K2: chybi cyklus", d, (k, u), n)
            total_bad += 1
        k2_ok.append(((k, u), D, min(xs, key=abs), present))
    # vypis
    print(f"=== 3x+{d} (a zrcadlove 3x-{d}): {len(cycles)} cyklu, uniku {esc}")
    for key, (mn, k, u, D, chris, w) in sorted(found.items(), key=lambda t: (t[1][1], abs(t[1][0]))):
        tag = "CHRISTOFFEL" if chris else ""
        prim = "" if is_primitive(w) else " (neprimitivni slovo)"
        forced = "D|d" if d % D == 0 else ""
        print(f"   min|.|={mn:>8}  k={k:>3} u={u:>3} D={D:>12}  {forced:4} {tag}{prim}"
              + (f"  slovo {wstr(canon(w))}" if k <= 30 else ""))
    print("   predpovez Vety K (body s |D| | d):",
          [(f"(k,u)={ku}", f"D={D}", f"n_min={mn}", "nalezen" if pr else "MIMO ROZSAH/CHYBI")
           for (ku, D, mn, pr) in k2_ok])
    nchr = sum(1 for v in found.values() if v[4])
    summary.append((d, len(cycles), nchr, sum(1 for v in found.values() if d % v[3] == 0)))

print("\nSouhrn: d, pocet cyklu (obe znamenka n), z toho Christoffelovych, z toho s D | d")
for s in summary:
    print("  ", s)
print("Celkem chyb:", total_bad)
