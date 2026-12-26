#!/usr/bin/env python3
"""Rozier-Terracol (arXiv 2502.00948) 'paradoxical sequences': n > 2, j >= 1 with
   C_j(n) = 3^q/2^j < 1 and T^j(n) >= n  (q = number of odd terms among n..T^{j-1}(n)).
Reproduce their count for n <= 4614 (they report 593 sequences, 550 starting integers), and
show that for 3x-1 none can exist: T^j(n) = C n + E with E <= 0, so C < 1 forces T^j(n) < n.
Exact arithmetic: compare 3^q < 2^j as integers."""
def T(n, d): return n // 2 if n % 2 == 0 else (3 * n + d) // 2
def count(d, N):
    seqs, starts = 0, set()
    for n in range(3, N + 1):
        x, q, j = n, 0, 0
        while True:
            if x % 2: q += 1
            x = T(x, d); j += 1
            if 3 ** q < 2 ** j and x >= n:
                seqs += 1; starts.add(n)
            if (d == 1 and x == 1) or j > 2000:
                break
            if d == -1 and x in (1, 5, 17) and j > 200:
                break
    return seqs, len(starts)
print("d=+1, n<=4614:", count(1, 4614))
print("d=-1, n<=4614:", count(-1, 4614))
