#!/usr/bin/env python3
"""
Steiner / Simons-de Weger type m-cycles for T_d(n) = n/2, (3n+d)/2, d in {+1, -1, +5}.

An m-cycle has parity word v = 1^{a1} 0^{b1} ... 1^{am} 0^{bm} (a_i >= 1, b_i >= 1; for m = 1 we
also allow b1 = 0, the fixed point word "1").  By Boehm-Sontacchi / Lagarias (1990, Thm 2.1)
the unique periodic point with parity word v is

    x_d(v) = d * N(v) / (2^n - 3^u),   N(v) = sum_j v_j 3^{v_{j+1}+...+v_{n-1}} 2^j,

and v gives an integer cycle of T_d on the positive integers iff x_d(v) is a positive integer.
(sign: for d > 0 we need 2^n > 3^u, for d < 0 we need 3^u > 2^n.)

We enumerate exhaustively:
  m = 1 : a <= A1 (all b), exact big-integer test  (Steiner's circuits)
  m = 2 : n <= K2
  m = 3 : n <= K3
and report all cycles found (up to rotation).  Exact integer arithmetic only.
"""
import sys
from itertools import product

A1, K2, K3 = 2000, 90, 36


def N_of(v):
    s, ones_after = 0, 0
    # N(v) = sum_j v_j 3^{#ones after j} 2^j ; compute from the right
    n = len(v)
    tot = 0
    p3 = 1
    for j in range(n - 1, -1, -1):
        if v[j]:
            tot += p3 << j
            p3 *= 3
    return tot


def orbit(x, d, n):
    out = []
    for _ in range(n):
        out.append(x)
        x = x // 2 if x % 2 == 0 else (3 * x + d) // 2
    return out


def canon(v):
    n = len(v)
    return min(tuple(v[i:] + v[:i]) for i in range(n))


def primitive(v):
    n = len(v)
    return all(tuple(v[i:] + v[:i]) != tuple(v) for i in range(1, n) if n % i == 0)


def check(v, d, found):
    n, u = len(v), sum(v)
    D = (1 << n) - 3 ** u
    if D == 0 or (D > 0) != (d > 0):
        return
    num = d * N_of(v)
    if num % D:
        return
    x = num // D
    if x <= 0 or not primitive(list(v)):
        return
    key = canon(list(v))
    if key not in found:
        orb = orbit(x, d, n)
        assert orb[0] == x and orbit(x, d, n + 1)[-1] == x
        found[key] = (min(orb), n, u)


def run(d):
    found = {}
    # m = 1 (closed form N = 3^a - 2^a, Steiner's circuits)
    for a in range(1, A1 + 1):
        p3, Na = 3 ** a, 3 ** a - 2 ** a
        nlo = a
        nhi = (abs(d) + 1) * p3
        for n in range(a, nhi.bit_length() + 1):
            D = (1 << n) - p3
            if D == 0 or (D > 0) != (d > 0) or abs(D) > abs(d) * Na:
                continue
            if (d * Na) % D == 0:
                check([1] * a + [0] * (n - a), d, found)
    m1 = dict(found)
    # m = 2
    for n in range(4, K2 + 1):
        for a1 in range(1, n):
            for b1 in range(1, n - a1):
                for a2 in range(1, n - a1 - b1):
                    b2 = n - a1 - b1 - a2
                    if b2 < 1:
                        continue
                    check([1] * a1 + [0] * b1 + [1] * a2 + [0] * b2, d, found)
    m2 = {k: v for k, v in found.items() if k not in m1}
    # m = 3
    for n in range(6, K3 + 1):
        for a1 in range(1, n):
            for b1 in range(1, n - a1):
                for a2 in range(1, n - a1 - b1):
                    for b2 in range(1, n - a1 - b1 - a2):
                        for a3 in range(1, n - a1 - b1 - a2 - b2):
                            b3 = n - a1 - b1 - a2 - b2 - a3
                            if b3 < 1:
                                continue
                            check([1] * a1 + [0] * b1 + [1] * a2 + [0] * b2 + [1] * a3 + [0] * b3, d, found)
    m3 = {k: v for k, v in found.items() if k not in m1 and k not in m2}
    return m1, m2, m3


if __name__ == "__main__":
    lines = [f"exhaustive search: m=1 with a<={A1}; m=2 with length<={K2}; m=3 with length<={K3}"]
    for d in (+1, -1, +5):
        m1, m2, m3 = run(d)
        lines.append(f"=== d = {d:+d} ===")
        for name, dct in (("m=1", m1), ("m=2", m2), ("m=3", m3)):
            items = sorted(dct.values())
            lines.append(f"  {name}: " + ("; ".join(f"min {x}, length {n}, odd {u}" for x, n, u in items) if items else "none"))
    txt = "\n".join(lines)
    print(txt)
    with open(__file__.replace(".py", "_results.txt"), "w") as f:
        f.write(txt + "\n")
