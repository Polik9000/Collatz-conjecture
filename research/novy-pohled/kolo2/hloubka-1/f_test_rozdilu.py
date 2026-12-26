"""Doplnek: "test maleho rozdilu".

Pro cyklicke slovo W s D = 2^k - 3^u a rotacemi R_0..R_{k-1} oznac
   mu(W) = min_{i<j} strip6(S(R_j) - S(R_i))     (strip6 = odstran prvocinitele 2 a 3).
Protoze g = gcd(S(W), D) deli kazde S(R_i) (Lemma R), deli i kazdy rozdil, a g je nesoudelne s 6,
takze g | mu(W).  Cyklus 3x+d se slovem W vyzaduje |D|/gcd(D,d) | g.  Pro d = +-1 tedy:
   mu(W) < |D|   =>   W neni cyklem 3x+1 ani 3x-1.
Christoffelova a unimodularni slova maji mu = 1.  Kolik slov tento test vyloucuje?
Spusteni: nice python3 f_test_rozdilu.py > f_test_rozdilu_vystup.txt
"""
from math import gcd
from spolecne import S_of, D_of, strip
from d_unimod_trideni import lyndon_words

print("k, pasmo 1/2 < 3^u/2^k < 2: pocet primitivnich trid, z toho mu(W) < |D| (vylouceno testem), podil")
for k in range(4, 21):
    tot = excl = 0
    for w in lyndon_words(k):
        u = sum(w)
        if not (2 ** (k - 1) < 3 ** u < 2 ** (k + 1)):
            continue
        D = abs(D_of(w))
        Ss = sorted(S_of(w[r:] + w[:r]) for r in range(k))
        mu = min(strip(b - a) for i, a in enumerate(Ss) for b in Ss[i + 1:])
        tot += 1
        if mu < D:
            excl += 1
            assert gcd(S_of(w), D) < D
    print(f"{k:3d} {tot:7d} {excl:7d}   {excl / tot:.4f}")
