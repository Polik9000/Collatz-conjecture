"""Integer checker for the moving linear potential in PAIRS.md.

A row v stands for v.x <= 0 on the nonnegative orthant.
No optimizer, numerical tolerance or nonstandard dependency for verification.
"""
import json
from itertools import product
from pathlib import Path


class Row(tuple):
    def __add__(self, other):
        return Row(a + b for a, b in zip(self, other, strict=True))

    def __sub__(self, other):
        return self + (-1) * other

    def __rmul__(self, k):
        return Row(k * a for a in self)


def inequalities(n):
    dim = 4*n - 2
    vec = [Row(int(i == j) for j in range(dim)) for i in range(dim)]
    H, r, L, m = vec[:n], vec[n:2*n], vec[2*n:3*n-1], vec[3*n-1:]
    R = [r[i] + m[i] for i in range(n-1)]
    t = [L[i] + r[i+1] for i in range(n-1)]
    h = [H[i] - r[i] for i in range(n)]
    # Phi multiplied by 1000
    phi = [1000*H[i] + 699*H[i+1] + 146*H[i+2]
           + 18*r[i] + 151*r[i+1] + 37*r[i+2] for i in range(n-2)]

    S, lo, hi = 100000, 158496, 158500
    base = [(-S)*v for v in h]
    for i in range(n-1):
        gap = S*(H[i+1] - h[i] + L[i])
        base += [S*(2*m[i] - L[i]), gap - hi*R[i], lo*R[i] - gap]

    options = []
    for i in range(n-2):
        j = i + 1
        # E != 0, later height at least the previous one
        cases = [[S*(t[a] - H[i+2] - L[i] - L[j]) + lo*R[b]]
                 for a, b in product((i, j), repeat=2)]
        cases += [[S*(H[i+2] - H[i+1])]]
        # E = 0. No division by a possible zero determinant.
        cases += [[S*(t[i] - t[j]), S*(t[j] - t[i]),
                   lo*R[i] - hi*R[j] + S*(h[i] - h[j] - L[i]),
                   lo*R[j] - hi*R[i] + S*(h[j] - h[i] - L[j])]]
        options.append(cases)
    if n == 3:
        goals = {"in": 1000*(phi[0] - 2800*H[0]),
                 "out": 1000000*r[2] - 854*phi[0]}
    else:
        goals = {"step": 1000*phi[1] - 1502*phi[0]}
    for label, goal in goals.items():
        for ids in product(range(6), repeat=n-2):
            rows = base + [row for i, j in enumerate(ids) for row in options[i][j]]
            yield label + "".join(map(str, ids)), rows, goal


def problems():
    yield from inequalities(3)
    yield from inequalities(4)


FILE = Path(__file__).with_name("multipliers.json")
SCALE = 10**9


def check(cert):
    names = set()
    for key, rows, goal in problems():
        names.add(key)
        weights = cert[key]
        if (len(weights) != len(rows)
                or any(type(w) is not int or w < 0 for w in weights)):
            raise ValueError(f"{key} invalid weights")
        for j, target in enumerate(goal):
            lhs = sum(w*row[j] for w, row in zip(weights, rows, strict=True))
            if lhs < SCALE*target:
                raise ValueError(f"{key} coefficient {j} too small")
    if set(cert) != names or len(names) != 48:
        raise ValueError("coverage")
    return len(names)


def generate():
    # Optional discovery only. Accept results only after the integer check.
    import numpy as np
    from scipy.optimize import linprog
    cert = {}
    for key, rows, goal in problems():
        res = linprog(np.ones(len(rows)), A_ub=-np.array(rows).T/100000,
                      b_ub=-np.array(goal)/100000 - 1e-5, bounds=(0, None))
        if not res.success:
            raise ValueError(key)
        cert[key] = [round(w*SCALE) for w in res.x]
    check(cert)
    return cert


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--regenerate", action="store_true")
    if parser.parse_args().regenerate:
        FILE.write_text("{\n" + ",\n".join(
            f'  "{k}": {v}' for k, v in generate().items()) + "\n}\n")
    print("verified potential inequalities", check(json.loads(FILE.read_text())))
