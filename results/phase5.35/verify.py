"""Finite exact cross-checks for the affine remainder and first-entry obstructions."""

from collections import Counter
from fractions import Fraction
from itertools import accumulate, combinations, pairwise
from math import comb


def words(n, total):
    for cuts in combinations(range(1, total), n - 1):
        yield tuple(b - a for a, b in pairwise((0, *cuts, total)))


def rem(word):
    total = value = 0
    for exponent in word:
        value = 3 * value + (1 << total)
        total += exponent
    return value


def step(q):
    v = 3 * q + 1
    e = (v & -v).bit_length() - 1
    return v >> e, e


def forward(q, n):
    path = [q]
    exponents = []
    for _ in range(n):
        q, e = step(q)
        path.append(q)
        exponents.append(e)
    return path, tuple(exponents)


def reverse(y, word):
    for e in reversed(word):
        numerator = (y << e) - 1
        if numerator % 3:
            return None
        y = numerator // 3
    return y


def enumeration():
    bins = 0
    for n in range(1, 7):
        mod = 3**n
        for total in range(n, 2*n+3):
            hist = Counter()
            seen = set()
            by_root = {}
            small = 0
            for w in words(n, total):
                value = rem(w)
                assert value not in seen
                seen.add(value)
                positions = tuple(accumulate((0, *w[:-1])))
                residual = value
                for j, pos in enumerate(positions):
                    assert residual & -residual == 1 << pos
                    residual -= 3**(n-1-j) << pos
                assert residual == 0
                root = value * pow(2, -total, mod) % mod
                y = root if root % 2 else root + mod
                q = reverse(y, w)
                assert q and forward(q, n)[1] == w
                assert (y << total) - mod*q == value
                assert (mod*q + value) % (2 << total) == 1 << total
                assert reverse(y + 2, w) is None
                for cut in range(n+1):
                    assert value == 3**(n-cut)*rem(w[:cut]) + (rem(w[cut:]) << sum(w[:cut]))
                if 2*value <= 1 << total:
                    small += 1
                    hist[root] += 1
                by_root.setdefault(root, set()).add(q)
            assert len(seen) == comb(total-1, n-1)
            assert sum(hist.values()) == small
            # Independently scan every source below the ceiling at small lifts.
            for y in (1, 5, 7, 11, 13):
                actual = set()
                for q in range(1, (y << total)//mod + 1, 2):
                    states, exps = forward(q, n)
                    if states[-1] == y and sum(exps) == total:
                        actual.add(q)
                r = y % mod
                first = r if r % 2 else r + mod
                predicted = {q + ((y-first)//mod << total) for q in by_root.get(r, ())}
                assert actual == predicted
                tight = [q for q in actual if 2*((y << total)-mod*q) <= 1 << total]
                assert len(tight) == hist[r]
                assert len(tight) <= 1 + Fraction(1 << total, 4*mod)
            bins += 1
    return bins


def convergent_spine(start):
    path = []
    while start != 1:
        assert start not in path
        path.append(start)
        start = step(start)[0]
    return (*path, 1)


def fresh_checks():
    # Exhaustive first-hit scan against independent reverse last-parent exclusion.
    checked = 0
    for start in (27, 53, 145):
        spine = convergent_spine(start)
        for i, y in enumerate(spine[1:5], 1):
            if y == 1:
                continue
            for n in range(1, 5):
                total = 2*n+1
                backward = {q for w in words(n, total) if w[-1] != step(spine[i-1])[1]
                            and (q := reverse(y, w)) is not None}
                direct = set()
                for q in range(1, (y << total)//3**n+1, 2):
                    states, exps = forward(q, n)
                    if states[-1] == y and sum(exps) == total and set(states[:-1]).isdisjoint(spine):
                        direct.add(q)
                assert direct == backward
                checked += 1
    return checked


def collisions():
    # Search all small central words for an adjacent pair whose final letters differ.
    found = False
    for n in range(2, 6):
        wset = {rem(w): w for w in words(n, 2*n)}
        for v, w in wset.items():
            neighbor = wset.get(v - 2*3**n)
            if neighbor and neighbor[-1] != w[-1]:
                found = True
    assert found
    for k in (0, 1, 2, 5, 20):
        for extra in (0, 1, 8):
            a = (1, 3, 2, 1, 3)*k + (2, 3, 2, 1+extra)
            b = (5, 1, 1, 1, 2)*k + (1, 3, 1, 3+extra)
            n, total = len(a), sum(a)
            mod = 3**n
            assert rem(a)-rem(b) == 2*mod
            assert max(rem(a), rem(b)) << extra <= 3 << total
            r = rem(a)*pow(2, -total, mod) % mod
            period = 1 << (2*n+1)
            y = period * ((r+1)*pow(period, -1, mod) % mod + mod) - 1
            q = reverse(y, a)
            assert reverse(y, b) == q+2
            left, aw = forward(q, n)
            right, bw = forward(q+2, n)
            assert aw == a and bw == b and left[-1] == right[-1] == y
            assert all(x != z for x, z in zip(left[:-1], right[:-1]))
            assert sum(x != z for x, z in zip(a, b)) == 4*k+3
            tail, ones = forward(y, 2*n)
            assert set(ones) == {1}
            assert set(tail[:n+1]).isdisjoint(left[:-1]+right[:-1])


def steering():
    # Two actual steering segments ending at a direct predecessor of 1.
    commands = (1, 1, 4, 1, 1, 5)
    modulus = 3**(2+len(commands))
    z = 5
    targets = []
    for e in commands:
        z = (3*z+1)*pow(2, -e, modulus) % modulus
        if e > 1:
            targets.append(z % 9)
    b = next(b for b in range(2, 6*modulus+1, 2) if pow(2, b, 3*modulus) == 3*z+1)
    terminal = ((1 << b)-1)//3
    source = reverse(terminal, commands)
    states, actual = forward(source, len(commands))
    assert actual == commands and [states[j] % 9 for j in (3, 6)] == targets
    assert step(terminal)[0] == 1
    for j in (3, 6):
        for w in words(2, 3):
            leaf = reverse(states[j], w)
            if leaf is not None:
                ancestors, _ = forward(leaf, 2)
                assert set(ancestors[:-1]).isdisjoint([*states, 1])


if __name__ == "__main__":
    print(f"{enumeration()} bin enumerations and {fresh_checks()} independent first-entry scans")
    collisions()
    steering()
    print("Exact collision families, offset cuts and simultaneous convergent steering passed.")
