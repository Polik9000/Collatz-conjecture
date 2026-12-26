#!/usr/bin/env python3
"""T0034 survey: residue sieve mod 2^j for the Collatz map T (Terras).
A class r mod 2^i is closed at depth i if 3^c < 2^i (c odd steps among the first i, determined by r) and
T^i(r) - r < 2^i - 3^c (so T^i(n) < n for every n = r + 2^i m, m >= 1). Survivors at depth K are the
classes never closed. Prints counts, tree size and the stopping times of the numbers that need a
direct check (survivors r < 2^K and closed classes whose own representative r does not drop)."""
import sys
K = int(sys.argv[1])
def T(n): return (3*n+1)//2 if n & 1 else n//2
# state per class: (r, i, Ti(r), c)
level = [(0, 0, 0, 0)]  # residue 0 mod 1
nodes = 0; closed = 0; direct = []
for i in range(K):
    nxt = []
    for (r, d, t, c) in level:
        for bit in (0, 1):
            r2 = r + bit * 2**d
            # T^d(r2) = t + 3^c * bit  (n = r + 2^d m with m = bit)
            t2 = t + 3**c * bit
            # one more step
            if t2 & 1: t3, c3 = (3*t2+1)//2, c+1
            else: t3, c3 = t2//2, c
            d3 = d+1
            nodes += 1
            if 3**c3 < 2**d3 and t3 - r2 < 2**d3 - 3**c3:
                closed += 1
                if not (t3 < r2) and r2 > 1:
                    direct.append(r2)
            else:
                nxt.append((r2, d3, t3, c3))
    level = nxt
surv = [r for (r, d, t, c) in level]
def stop(n):
    m, s = n, 0
    while m >= n:
        m = T(m); s += 1
        if s > 100000: return None
    return s
need = [r for r in surv if r > 1] + direct
st = [stop(n) for n in need]
print(f"K={K}: tree nodes {nodes}, closed {closed}, survivors {len(surv)}, direct (closed, own rep. not dropping) {len(direct)}")
print(f"  direct checks {len(need)}, stopping times: max {max(st)}, sum {sum(st)}, avg {sum(st)/len(st):.1f}")
