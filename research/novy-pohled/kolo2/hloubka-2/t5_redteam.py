"""t5: red team Vety S a meze (*) na seznamu cyklu repa (T0020-luca/cyc5001.txt, |d| <= 5001).

Spusteni: git -C <repo> show origin/research/loop:research/loop/T0020-luca/cyc5001.txt > cyc5001.txt
          nice python3 t5_redteam.py cyc5001.txt [KMAX=100]
Format radku: d u n x0 a_1 ... a_u (syrakusske exponenty; slovo T je 1 0^(a_i - 1)).
Pro kazdy cyklus s K <= KMAX: vsechny reprezentace phi(C) (|C| >= 3); overi
  (i)  D(W) | d E*(X,Y)                        (Veta S)
  (ii) pro min(a,b) >= 2: D^2 < d^2 2^(K-U) 3^U (Dusledek B), tj. U <= U0(|d|) z t2
"""
import sys
from collections import Counter
from semena_lib import S, D, E, strip23, representations, word_from_syracuse

path = sys.argv[1]
KMAX = int(sys.argv[2]) if len(sys.argv) > 2 else 100
ncyc = nskip = nrep = n2 = vS = vB = 0
c2_by_U = Counter()
examples = []
for line in open(path):
    f = list(map(int, line.split()))
    d, u, K, x0 = f[:4]
    w = word_from_syracuse(f[4:])
    assert len(w) == K and w.count('1') == u
    assert x0 * D(w) == d * S(w), line[:40]
    if K > KMAX:
        nskip += 1
        continue
    ncyc += 1
    Dv = D(w)
    for (r, X, Y, a, b) in representations(w):
        e = E(X, Y)
        if e == 0:
            continue
        nrep += 1
        if (d * strip23(e)) % Dv:
            vS += 1
            print('PORUSENI VETY S', d, x0, X, Y, a, b)
        if min(a, b) >= 2:
            n2 += 1
            c2_by_U[(abs(d).bit_length(), u)] += 1
            if not (Dv * Dv < d * d * 2 ** (K - u) * 3 ** u):
                vB += 1
                print('PORUSENI MEZE', d, x0, X, Y, a, b)
            if len(examples) < 12:
                examples.append((d, x0, K, u, X, Y, a, b))
print(f'cyklu s K <= {KMAX}: {ncyc} (preskoceno {nskip}); reprezentaci s E != 0: {nrep}; s min(a,b) >= 2: {n2}')
print(f'poruseni Vety S: {vS}; poruseni meze (*): {vB}')
print('reprezentace s min(a,b) >= 2 podle (bitova delka |d|, U):', sorted(c2_by_U.items()))
print('priklady:', examples)
