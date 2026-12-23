"""T0027: exclusion table from the shift-mismatch theorem (paper version, same inputs as Corollary A3 of the preprint):
u <= Q (alpha^{s+1}-1)/(alpha-1), Q = log2(u (1 + 1/Lambda)/3) + 3 Lambda/ln2 + (alpha-1) h + alpha,
1/Lambda <= 1092.3 n^13.3 (Rhin via Lagarias 2006 Lemma 2.2(1)), n <= 2u, Lambda <= 1 (so 3 Lambda/ln 2 <= 4.33).
The right side over u decreases for u >= 3, so exclusion for all u >= U0 holds iff it holds at U0."""
import math
AL = math.log2(3)
def rhs(u, h, s):
    lam_inv = 1092.3 * (2 * u) ** 13.3
    Q = math.log2(u * (1 + lam_inv) / 3) + 4.33 + (AL - 1) * h + AL
    return Q * (AL ** (s + 1) - 1) / (AL - 1)
paper = {2: (13755, 9961377276), 5: (2269, 1673222226), 10: (161, 152080790), 13: (3, 37909260), 20: (0, 1505002), 40: (0, 52)}
print(" s   H'(s) own (u>=190537)   paper own   H'(s) external (u>1.375e11)   paper external")
for s in [1, 2, 3, 5, 8, 10, 13, 15, 20, 25, 30, 40, 50]:
    out = []
    for U0 in (190537, 1.375e11):
        lo, hi = -1, 10 ** 13
        while hi - lo > 1:
            mid = (lo + hi) // 2
            if U0 > rhs(U0, mid, s): lo = mid
            else: hi = mid
        out.append(lo)
    p = paper.get(s, ("-", "-"))
    print("%2d %14s %14s %22s %18s" % (s, out[0] if out[0] >= 1 else "none", p[0], out[1] if out[1] >= 1 else "none", p[1]))
