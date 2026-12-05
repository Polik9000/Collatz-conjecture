"""Finite integer and rational checks for the varying-junction identities."""
from fractions import Fraction
from math import gcd


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def valuation(x, p):
    if x <= 0 or p < 2:
        raise ValueError("positive input and base at least two required")
    e = 0
    while x % p == 0:
        e += 1
        x //= p
    return e


def check_run(x):
    length = valuation(x + x % 2, 2)
    y = x
    for _ in range(length):
        assert y % 2 == x % 2
        y = step(y)
    assert y % 2 != x % 2
    return length, y


def check_pair(mu, q, c, pool, p):
    """Check all valuation cases against the actual affine numerator."""
    a = 3**q * mu
    depth = valuation(a + c, p)
    va, vc = valuation(a, p), valuation(c, p)
    if va != vc:
        assert depth == min(va, vc)
        return
    if a == c:
        assert depth == vc + valuation(2, p)
        return

    b = mu
    fixed = Fraction(1)
    for prime in pool:
        exponent = valuation(b, prime)
        b //= prime**exponent
        if prime != p:
            fixed *= prime**exponent
    if p != 3:
        fixed *= 3**q
    moving = Fraction(b // p**valuation(b, p), c // p**vc)
    ratio = fixed * moving
    assert ratio == Fraction(a, c)
    assert ratio.denominator % p and ratio.numerator % p
    assert depth == vc + valuation((ratio + 1).numerator, p)
    assert depth <= vc + valuation(abs((ratio**2 - 1).numerator), p)


def check_trace(mu, steps, pool):
    x = mu
    offsets = []
    for t in range(steps + 1):
        q = len(offsets)
        r = sum(2**a * 3**(q - i - 1) for i, a in enumerate(offsets))
        assert 2**t * x == 3**q * mu + r
        assert gcd(mu, x) == gcd(mu, r)  # odd anchor
        check_run(x)
        for u in (0, 1):
            c = r + u * 2**t
            if not c:
                assert (t, u) == (0, 0)
                continue
            assert c <= 3**t
            for p in (2, 3, 5, 7):
                check_pair(mu, q, c, pool, p)
        if x % 2:
            offsets.append(t)
        x = step(x)


if __name__ == "__main__":
    for n in range(1, 1024, 2):
        check_trace(n, 16, (3, 5, 11))
    print("512 odd sources, 8704 prefix endpoints, 67584 shifted prime checks")
