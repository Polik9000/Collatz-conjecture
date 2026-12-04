"""Finite integer checks for the repeated-wave theorem. Run with assertions enabled."""

from itertools import combinations, product


def trace(n, steps):
    states = [n]
    for _ in range(steps):
        x = states[-1]
        states.append((3 * x + 1) // 2 if x % 2 else x // 2)
    return states


def canonical_source(k, m):
    a, b = 3**k, 2**(k + 1)
    c = a - 2**k
    modulus = b**m
    return 1 + ((-c * pow(a - b, -1, modulus) - 1) % modulus)


def valuation(x, p):
    assert x > 0
    depth = 0
    while x % p == 0:
        depth += 1
        x //= p
    return depth


def check_returns(k, m, lift, primes):
    a, b = 3**k, 2**(k + 1)
    c, difference = a - 2**k, a - b
    n = canonical_source(k, m) + lift * b**m
    xs = trace(n, m * (k + 1))
    assert [x % 2 for x in xs[:-1]] == ([1] * k + [0]) * m
    starts = xs[::k + 1]
    assert (difference * n + c) % b**m == 0
    for i, z in enumerate(starts):
        assert b**i * (difference * z + c) == a**i * (difference * n + c)
        if i < m:
            assert valuation(z + 1, 2) == k
        if i:
            assert z % 3
    for p in primes:
        depths = [valuation(z, p) for z in starts[:-1]]
        constant = valuation(c, p) + valuation(a**(p - 1) - b**(p - 1), p)
        for i, j in combinations(range(m), 2):
            distance = j - i
            assert b**distance * starts[j] - a**distance * starts[i] == (
                c * (a**distance - b**distance) // difference
            )
            assert min(depths[i], depths[j]) <= constant + valuation(distance, p)
    return xs


def check_clocks(xs, selected):
    """Compare direct time labels with interval counting at all aligned cutoffs."""
    bits = [x % 2 for x in xs[:-1]]
    starts = [i for i in range(len(bits))
              if xs[i] % 2 and xs[i + 1] % 2 and (i == 0 or bits[i - 1] == 0)]
    intervals = [(a, a + valuation(xs[a] + 1, 2)) for a in starts if a in selected]
    # Label inputs by scanning parity, independently of v_2.
    labels = []
    begin = 0
    for i, bit in enumerate(bits):
        if i == 0 or bits[i - 1] == 0:
            begin = i
        labels.append(bool(bit and begin in selected))
    for end in range(0, len(bits) + 1, 3):
        mass = sum(max(0, min(stop, end) - a) for a, stop in intervals)
        whole = sum(max(0, min(stop, end) // 3 - (a + 2) // 3)
                    for a, stop in intervals)
        assert mass == sum(labels[:end])
        assert whole == sum(all(labels[j:j + 3]) for j in range(0, end, 3))
        assert 0 <= mass - 3 * whole <= 4 * sum(a < end for a, _ in intervals)


def check_threshold(k, m, pool):
    primes = [p for p in pool if p >= 5]
    assert m >= 8 and 3**(4 * sum(primes)) * m**(2 * len(primes)) < 2**m
    xs = trace(canonical_source(k, m), m * (k + 1))
    candidates = 0
    for z in xs[:-1:k + 1]:
        assert z >= 55  # log(z) > 4
        part = 1
        for p in pool:
            part *= p**valuation(z, p)
        # Eligibility implies part >= sqrt(z). Count even this larger class.
        candidates += part**2 >= z
    assert candidates <= len(set(pool) - {2})


def verify():
    cases = 0
    for k, m, lift in product((2, 3, 4, 5, 8, 11, 20), (1, 2, 4, 7, 12), (0, 1, 7)):
        xs = check_returns(k, m, lift, (5, 7, 11, 13, 17, 19))
        for mask in (set(), {0}, set(range(0, m * (k + 1), k + 1)),
                     set(range(0, m * (k + 1), 2 * (k + 1)))):
            check_clocks(xs, mask)
        if (k + 1) % 3 == 0:
            triples = [tuple(x % 2 for x in xs[j:j + 3]) for j in range(0, len(xs) - 1, 3)]
            assert triples.count((1, 1, 1)) == m * (k // 3)
            assert triples.count((1, 1, 0)) == m
        cases += 1
    for k in (2, 5, 8):
        for pool in ((), (2,), (3,), (2, 3, 5, 7)):
            check_threshold(k, 128, pool)
    return cases


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions must be enabled')
    print(verify(), 'repeated-wave prefixes checked, plus 12 threshold cases')
