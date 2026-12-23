"""T0022: Farey chain for the exclusion of cycles with <= C runs of the letter 1 (Theorem L, d = 1),
given x_min > 2^XB.  Segment [L, b+d) with Farey pair a/b < alpha < c/d (cb - ad = 1) is OK if, with
  lam = 0.6931471803 * L * (c/d - dHi)           (lower bound for Lambda on the segment)
either  lam >= LmaxQ  ("empty")  or  2^k * lam >= C1  and  L * gLo > k * l2Hi * GHi + LmaxQ  ("excluded").
dLo/dHi: Marshall's 80-digit enclosure of log2 3 (read from LogTwoThreeBounds80.lean)."""
import re, sys
from fractions import Fraction as F
src = open(sys.argv[1]).read()
C = int(sys.argv[2]); XB = int(sys.argv[3])
def grab(name):
    m = re.search(name + r"\s*:\s*ℚ\s*:=\s*([0-9]+)\s*/\s*10\s*\^\s*([0-9]+)", src)
    return F(int(m.group(1)), 10**int(m.group(2)))
dLo, dHi = grab("deltaLo80"), grab("deltaHi80")
l2Lo, l2Hi = F(6931471803, 10**10), F(6931471808, 10**10)
aHi = F(158497, 100000)            # coarse upper bound for alpha used in G
assert dHi < aHi
GHi_exact = sum(aHi**j for j in range(C))
GHi = F(int(GHi_exact) + 1)        # integer upper bound
gLo = l2Lo * (2 - dHi)
LmaxQ = F(2 * C, 2**XB - 2 * C)
Emax = 1 + LmaxQ
C1 = 2 * C * Emax**2 + LmaxQ
C1 = F(int(C1) + 1)
print("GHi", GHi, "gLo", float(gLo), "LmaxQ", float(LmaxQ), "C1", C1, file=sys.stderr)
a, b, c, d = 1, 1, 2, 1
pairs = [(a, b, c, d)]
while b + d < 10**37:
    m1, m2 = a + c, b + d
    fm = F(m1, m2)
    if fm < dLo: a, b = m1, m2
    elif fm > dHi: c, d = m1, m2
    else: raise SystemExit("enclosure too coarse")
    pairs.append((a, b, c, d))
def kfor(lam):
    k = 0
    while 2**k * lam < C1: k += 1
    return k
def ok(L, s):
    a, b, c, d = s
    g = F(c, d) - dHi
    if not (g > 0 and F(a, b) < dLo and c*b - a*d == 1): return None
    lam = l2Lo * L * g
    if lam >= LmaxQ: return 0
    k = kfor(lam)
    if L * gLo > k * l2Hi * GHi + LmaxQ: return k
    return None
L = 1; out = []
while L < 10**36:
    best = None
    for s in pairs:
        if s[1] + s[3] > L:
            k = ok(L, s)
            if k is not None and (best is None or s[1] + s[3] > best[0][1] + best[0][3]): best = (s, k)
    if best is None: raise SystemExit("chain fails at L = %d" % L)
    out.append(best); L = best[0][1] + best[0][3]
print("segments", len(out), file=sys.stderr)
for s, k in out:
    print("  ⟨⟨%d, %d, %d, %d⟩, %d⟩," % (s + (k,)))
print("-- GHi", GHi, "C1", C1)
