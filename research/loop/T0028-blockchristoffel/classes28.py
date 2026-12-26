"""T0028 sanity check (VÝPOČET): the Lean class `cl A m r` (rotated lower mechanical words)
equals the set of primitive balanced cyclic binary words, for every length m <= MMAX.
Also checks the Lean counting lemma: cyclic factors of length M+1 take at most M+2 values,
and the invariant inv M j determines the factor."""
import sys
from math import gcd
MMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 16

def cl(A, m, r, j):
    return ((j + r + 1) * A) // m - ((j + r) * A) // m

def mech(A, m, r):
    return tuple(cl(A, m, r, j) for j in range(m))

def rotations(w):
    return {w[i:] + w[:i] for i in range(len(w))}

def balanced(w):
    m = len(w); ww = w + w
    for L in range(1, m + 1):
        cnt = {sum(ww[i:i + L]) for i in range(m)}
        if max(cnt) - min(cnt) > 1:
            return False
    return True

def primitive(w):
    m = len(w)
    return all(w != w[d:] + w[:d] for d in range(1, m) if m % d == 0)

bad = 0; total = 0
for m in range(1, MMAX + 1):
    lean = set()
    for A in range(0, m + 1):
        for r in range(m):
            w = mech(A, m, r)
            lean.add(w)
            # Lean counting lemma: factors of length M+1 (cyclic, via cl on all j) <= M+2,
            # and inv determines the factor
            for M in range(0, 2 * m):
                facs = {}
                for j in range(m):
                    f = tuple(cl(A, m, r, j + i) for i in range(M + 1))
                    s = ((j + r) * A) % m
                    inv = sum((s + (i + 1) * A) // m for i in range(M + 1))
                    if inv in facs and facs[inv] != f:
                        bad += 1
                    facs[inv] = f
                if len(set(facs.values())) > M + 2:
                    bad += 1
    allw = set()
    for x in range(2 ** m):
        w = tuple((x >> i) & 1 for i in range(m))
        if primitive(w) and balanced(w):
            allw.add(w)
    prim_lean = {w for w in lean if primitive(w)}
    total += len(allw)
    ok = (allw == prim_lean) and all(balanced(w) for w in lean)
    if not ok:
        bad += 1
    print(f"m={m:2d}: primitive balanced words {len(allw):5d}, Lean class (primitive) {len(prim_lean):5d}, equal={allw == prim_lean}")
print(f"TOTAL primitive balanced words {total}, failures {bad}")
