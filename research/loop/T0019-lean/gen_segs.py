"""Stern-Brocot path of alpha = log2 3: all Farey pairs (a/b < alpha < c/d, cb - ad = 1); greedy chain of segments
[L, b+d) with the check  32 <= (0.6931471803 * L * (c/d - dHi))^2 * 2^min(L,1024),  up to 10^36.
dLo/dHi: Marshall's 80-digit enclosure (deltaLo80, deltaHi80), read from LogTwoThreeBounds80.lean."""
import re, sys
from fractions import Fraction as F
src = open(sys.argv[1]).read()
def grab(name):
    m = re.search(name + r"\s*:\s*ℚ\s*:=\s*([0-9]+)\s*/\s*10\s*\^\s*([0-9]+)", src)
    return F(int(m.group(1)), 10**int(m.group(2)))
dLo, dHi = grab("deltaLo80"), grab("deltaHi80")
assert dLo < dHi and dHi - dLo == F(1, 10**80)
# Stern-Brocot descent towards alpha, using the enclosure (valid while the mediant is outside [dLo, dHi])
a, b, c, d = 1, 1, 2, 1
pairs = [(a, b, c, d)]
while b + d < 10**37:
    m1, m2 = a + c, b + d
    fm = F(m1, m2)
    if fm < dLo: a, b = m1, m2
    elif fm > dHi: c, d = m1, m2
    else: raise SystemExit("enclosure too coarse")
    pairs.append((a, b, c, d))
print("path length", len(pairs), file=sys.stderr)
def ok(L, s):
    a, b, c, d = s
    g = F(c, d) - dHi
    return g > 0 and F(a, b) < dLo and c*b - a*d == 1 and 32 <= (F(6931471803, 10**10) * L * g)**2 * 2**min(L, 1024)
def chain_from(L0):
    L = L0; out = []
    while L < 10**36:
        cands = [s for s in pairs if s[1] + s[3] > L and ok(L, s)]
        if not cands: return None
        s = max(cands, key=lambda s: s[1] + s[3])
        out.append(s); L = s[1] + s[3]
    return out
for L0 in range(1, 40):
    ch = chain_from(L0)
    if ch is not None:
        print("L0 =", L0, "segments", len(ch), file=sys.stderr); break
with open(sys.argv[2], "w") as f:
    f.write(f"-- L0 = {L0}\n")
    for s in ch: f.write("  ⟨%d, %d, %d, %d⟩,\n" % s)
print(L0)
