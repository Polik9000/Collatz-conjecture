#!/usr/bin/env python3
"""
Analogue of Applegate-Lagarias Lemma 2.1 for the 3x+d semigroup, d = -1 (and d = +1 as a check).

AL (J. Number Theory 117 (2006)), Lemma 2.1: with H = {5,7,11,13,23,29,43} in W, every x > 1,
x != -1 (mod 4096) admits s in W with s*x an integer and s*x <= (76/79) x.

For d = -1 the obstruction class is +1 (mod 2^k) (fixed point 1 of 3x-1, coefficient 3/2 > 1),
by the same argument as AL p.4-5 with the inequality reversed.

Search: a residue class s (mod 2^k) is "closed" if there is a path of at most k steps
(each step: halve if even, (3y+d)/2 if odd; before any step one may multiply by an
element of H) whose final affine map y = (A x + B)/2^t has A/2^t <= RHO and, for d=+1,
the smallest element x0 >= 2 of the class also satisfies y(x0) <= RHO * x0 (B >= 0 there);
for d = -1, B <= 0, so the asymptotic ratio A/2^t is the worst case.
Unclosed classes are split mod 2^(k+1), up to k = KMAX.

Output: a prefix code of closed classes and the list of unclosed ones.
"""
from fractions import Fraction
import sys

KMAX = 12


def search(s, k, d, H, RHO, maxmul=3):
    """DFS. state: y = (A*x + B) / 2^t for x = s (mod 2^k); returns path or None."""
    best = [None]

    def parity(A, B, t):
        # value for x = s + 2^k z: (A s + B)/2^t + A 2^(k-t) z ; parity defined if t < k
        num = A * s + B
        assert num % (1 << t) == 0
        return (num >> t) & 1

    def rec(A, B, t, nmul, path):
        c = Fraction(A, 1 << t)
        if t > 0 and c <= RHO:
            x0 = s if s >= 2 else s + (1 << k)
            val = Fraction(A * x0 + B, 1 << t)
            if d < 0 or val <= RHO * x0:
                best[0] = list(path)
                return True
        if t >= k:
            return False
        # pruning: even with all remaining steps halvings, c * 2^-(k-t) must be <= RHO
        if c / (1 << (k - t)) > RHO:
            return False
        # option: step without multiplication
        p = parity(A, B, t)
        if p == 0:
            if rec(A, B, t + 1, nmul, path + ["/2"]):
                return True
        else:
            if rec(3 * A, 3 * B + d * (1 << t), t + 1, nmul, path + ["T"]):
                return True
        if nmul < maxmul:
            for m in H:
                A2, B2 = m * A, m * B
                num = A2 * s + B2
                p = ((num) >> t) & 1
                if p == 1:
                    if rec(3 * A2, 3 * B2 + d * (1 << t), t + 1, nmul + 1, path + [f"*{m}", "T"]):
                        return True
                else:
                    if rec(A2, B2, t + 1, nmul + 1, path + [f"*{m}", "/2"]):
                        return True
        return False

    rec(1, 0, 0, 0, [])
    return best[0]


def run(d, H, RHO, KMAX=12, maxmul=3):
    todo = [(0, 1), (1, 1)]
    closed, open_ = [], []
    while todo:
        s, k = todo.pop()
        path = search(s, k, d, H, RHO, maxmul)
        if path is not None:
            closed.append((s, k, path))
        elif k < KMAX:
            todo.append((s, k + 1))
            todo.append((s + (1 << k), k + 1))
        else:
            open_.append((s, k))
    return closed, open_


def verify(closed, d, RHO, H, samples=200):
    """Exact numeric re-check of each path on many members of each class."""
    for s, k, path in closed:
        for z in range(samples):
            x = s + (z << k)
            if x <= 1:
                continue
            y = x
            for op in path:
                if op.startswith("*"):
                    y *= int(op[1:])
                elif op == "/2":
                    assert y % 2 == 0, (s, k, path, x)
                    y //= 2
                else:
                    assert y % 2 == 1, (s, k, path, x)
                    y = (3 * y + d) // 2
            assert y >= 1 and Fraction(y, x) <= RHO, (s, k, path, x, y)
    return True


if __name__ == "__main__":
    lines = []
    for d, H, RHO in [(+1, [5, 7, 11, 13, 23, 29, 43], Fraction(76, 79)),
                      (-1, [5, 7, 11, 13, 17, 19, 23, 25, 29, 31, 35, 37, 41, 43, 47], Fraction(127, 129))]:
        closed, open_ = run(d, H, RHO, KMAX)
        verify(closed, d, RHO, H)
        lines.append(f"=== d = {d:+d}, H = {H}, RHO = {RHO} ===")
        lines.append(f"closed classes: {len(closed)}; unclosed classes mod 2^{KMAX}: {open_}")
        used = sorted({int(op[1:]) for _, _, p in closed for op in p if op.startswith('*')})
        lines.append(f"multipliers actually used: {used}")
        worst = max(closed, key=lambda c: Fraction(3 ** sum(1 for o in c[2] if o == 'T') *
                                                     __import__('math').prod(int(o[1:]) for o in c[2] if o.startswith('*')),
                                                     2 ** sum(1 for o in c[2] if o in ('T', '/2'))))
        for s, k, p in sorted(closed, key=lambda c: (c[1], c[0])):
            lines.append(f"  {s:5d} mod 2^{k:<2d}: {' '.join(p)}")
        lines.append("")
    txt = "\n".join(lines)
    print(txt)
    with open(__file__.replace(".py", "_results.txt"), "w") as f:
        f.write(txt + "\n")
