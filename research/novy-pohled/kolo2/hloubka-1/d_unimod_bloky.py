"""Doplnek D(2): pocet behu (bloku jednicek) u unimodularnich ne-Christoffelovych trid; kruhy 0^a 1^b.
Spusteni: nice python3 d_unimod_bloky.py > d_unimod_bloky_vystup.txt
"""
from collections import Counter
from math import gcd
from spolecne import S_of, D_of, is_unit, is_christoffel_class, wstr
from d_unimod_trideni import lyndon_words, utype

def runs_of_ones(w):
    k = len(w)
    return sum(1 for i in range(k) if w[i] == 1 and w[i - 1] == 0)

for k in (16, 20, 22):
    cnt = Counter()
    for w in lyndon_words(k):
        if is_christoffel_class(w):
            continue
        t, _ = utype(w)
        if t:
            cnt[(t, runs_of_ones(w))] += 1
    print(f"k={k}: (typ, pocet bloku jednicek) -> pocet trid:", dict(sorted(cnt.items())))

print("\nKruhy 0^a 1^b (a,b >= 1, k = a+b <= 40): unimodularni? gcd(S,D)?")
tab = []
for k in range(3, 41):
    for b in range(1, k):
        a = k - b
        w = (0,) * a + (1,) * b
        if gcd(a, b) == 1 and (a == 1 or b == 1):
            continue   # Christoffel
        t, _ = utype(w)
        g = gcd(S_of(w), abs(D_of(w)))
        tab.append((a, b, t, g))
uni = [(a, b) for a, b, t, g in tab if t]
print("  pocet kruhu (ne-Christoffel):", len(tab), " unimodularnich:", len(uni))
print("  unimodularni (a,b):", uni[:60])
print("  kruhy s gcd(S,D) > 1 (a,b,gcd):", [(a, b, g) for a, b, t, g in tab if g > 1][:30])
