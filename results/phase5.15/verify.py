"""Finite integer checks of the all-run cocycle and outside-factor split."""

from fractions import Fraction
from math import gcd

from collatz_research.core import v2
from collatz_research.parity_words import iterate_shortcut


def direct_edge(x):
    """Read both maximal runs from the shortcut map, including the 1-cycle."""
    y = x
    k = g = 0
    while y % 2:
        k += 1
        y = iterate_shortcut(y, 1)
    while y % 2 == 0:
        g += 1
        y = iterate_shortcut(y, 1)
    return k, g, y


def depth(x, p):
    e = 0
    while x % p == 0:
        e += 1
        x //= p
    return e


def outside(x, pool):
    for p in pool:
        x //= p ** depth(x, p)
    return x


def check_prefix(n, horizon, pool):
    time = v2(n)
    x = n >> time
    initial = x
    growth = Fraction(1)
    linear = Fraction(x)
    projected_product = local_product = Fraction(1)
    mass = 0
    cost_product = split_product = 1
    while time < horizon:
        k, g, y = direct_edge(x)
        w = (x + 1) >> k
        j = v2(y + 1)
        next_w = (y + 1) >> j
        assert k == v2(x + 1)
        assert 2 ** (g + j) * next_w == 3**k * w + 2**g - 1
        correction = Fraction(2**g - 1, 3**k * w)
        assert 0 < correction < Fraction(1, y)
        growth *= Fraction(3**k, 2 ** (k + g)) * (1 + correction)
        assert growth == Fraction(y + 1, initial + 1)
        d = 3**k - 2**k
        assert gcd(x, y) == gcd(x, d) == gcd(y, d)
        for p in (5, 7, 11):
            e, f, a = (depth(z, p) for z in (x, y, d))
            assert min(e, f) == min(e, a) == min(f, a)
            if e != a:
                assert f == min(e, a)
        next_linear = linear * Fraction(3**k, 2 ** (k + g))
        assert Fraction(x, linear) <= Fraction(y, next_linear)
        if k >= 2:
            b, c = outside(x, pool), outside(y, pool)
            mass += k
            linear_end_cofactor = x * Fraction(3**k, 2 ** (k + g)) * c / y
            local_product *= min(b, linear_end_cofactor) ** k
            projected_product *= min(linear * b / x, next_linear * c / y) ** k
            common = gcd(b, c)
            cost_product *= min(b, c) ** k
            split_product *= common**k * min(b // common, c // common) ** k
        linear = next_linear
        time += k + g
        x = y
    assert projected_product <= cost_product == split_product
    assert cost_product <= projected_product * (Fraction(x) / linear) ** mass
    assert local_product <= cost_product


def check_sparsity_split():
    for m in range(1, 11):
        words = set()
        for start in range(1, 2**m + 1):
            x = start
            word = 0
            for j in range(m):
                word |= (x % 2) << j
                x = iterate_shortcut(x, 1)
            assert word not in words
            words.add(word)
            q = word.bit_count()
            remainder = 2**m * x - 3**q * start
            assert 0 <= remainder <= 3**m - 2**m
            if 5 * q <= 3 * m:
                assert 2**m * x <= 2**m * 3 ** (3 * m // 5) + 3**m
        assert len(words) == 2**m


def check_lifts():
    pool = (2, 3, 5, 7, 31)
    for k in range(2, 13):
        w = 3 if k % 2 == 0 else 1
        x, y = 2**k * w - 1, (3**k * w - 1) // 2
        step = 4
        for p in pool[1:]:
            step *= p ** (1 + max(depth(x, p), depth(y, p)))
        for j in (0, 1, 10**35):
            start = 2**k * (w + j * step) - 1
            length, gap, end = direct_edge(start)
            assert (length, gap) == (k, 1)
            for base, lifted in ((x, start), (y, end)):
                assert base // outside(base, pool) == lifted // outside(lifted, pool)
    anchors = (31, 121, 91, 103)
    h = 12  # includes the odd input at the last anchor (time 11)
    step = 2**h
    for p in pool[1:]:
        step *= p ** (1 + max(depth(x, p) for x in anchors))
    for j in (0, 1, 10**35):
        x = anchors[0] + j * step
        for a, shape in zip(anchors, ((5, 1), (1, 1), (2, 1), None)):
            assert x // outside(x, pool) == a // outside(a, pool)
            if shape:
                k, g, x = direct_edge(x)
                assert (k, g) == shape
    for j in (0, 5, 5 * 10**40):
        x = 11 + 16 * j
        assert direct_edge(x) == (2, 1, 13 + 18 * j)
        assert gcd(x, 13 + 18 * j) == 1
    for m in (3, 7, 83):
        x = 3**m
        k, g, y = direct_edge(x)
        assert (k, g, outside(x, (3,)), outside(y, (3,))) == (2, 1, 1, y)
    for start, expected in ((151, 1), (2**32 - 1, 7238360112703)):
        _, _, end = direct_edge(start)
        assert (end + 1) >> v2(end + 1) == expected
    for g in (9, 27, 189):
        x = (2 ** (g + 2) - 5) // 9
        assert direct_edge(x) == (2, g, 1) and x % 3 == 2


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    for n in range(1, 257):
        for horizon in (1, 2, 3, 7, 16, 48):
            for pool in ((), (2,), (3,), (2, 3, 5, 7)):
                check_prefix(n, horizon, pool)
    check_sparsity_split()
    check_lifts()
    print("6144 source/horizon/pool checks and exact lift families passed")
