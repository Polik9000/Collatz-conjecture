"""Finite integer and rational checks for the incoming-weight estimates."""

from collections import Counter
from fractions import Fraction
from itertools import product

from collatz_research.core import v2
from collatz_research.parity_words import (
    canonical_residue, iterate_shortcut, parity_word_of, word_remainder,
)


def pool_part(x, pool):
    part = 1
    for p in pool:
        while x % p == 0:
            x //= p
            part *= p
    return part


def check_prefix(n, horizon, pool, threshold):
    """Compare edge and marked-time sums, exponentiating levels exactly."""
    t = v2(n)
    x = n >> t
    raw = Fraction(x)
    incoming, outgoing = Counter(), Counter()
    marks = set()
    masses = [0, 0, 0]
    moments = [Fraction(1) for _ in masses]
    direct = Fraction(1)
    while t < horizon:
        k = v2(x + 1)
        even = 3**k * ((x + 1) >> k) - 1
        g = v2(even)
        y = even >> g
        end = t + k + g
        next_raw = raw * Fraction(3**k, 2**(k+g))
        assert iterate_shortcut(x, k+g) == y
        assert y % 2 and y % 3
        if k >= 2:
            a, b = pool_part(x, pool), pool_part(y, pool)
            outgoing[t] = incoming[end] = k
            for time, part in ((t, a), (end, b)):
                if part > threshold:
                    marks.add(time)
            category = int(a > threshold) + int(b > threshold)
            masses[category] += k
            level = min(raw/a, next_raw/b)
            moments[category] *= level**k
            ratio = min(raw, next_raw)/level
            assert ratio == max(a * min(1, next_raw/raw),
                                b * min(1, raw/next_raw))
            direct *= level**k
        t, x, raw = end, y, next_raw
    assert sum(incoming[t]+outgoing[t] for t in marks) == masses[1]+2*masses[2]
    assert moments[0]*moments[1]*moments[2] == direct
    return masses


def check_cells():
    for k, smooth, g in product(range(2, 6), (1, 5, 7, 25), range(1, 5)):
        for modulus, coefficient in ((2**k, smooth), (3**k, 2**g*smooth)):
            residue = -pow(coefficient, -1, modulus) % modulus
            for bound in (modulus-1, modulus, 3*modulus+residue):
                hits = [b for b in range(1, bound+1) if (coefficient*b+1) % modulus == 0]
                assert hits == list(range(residue, bound+1, modulus))
                assert len(hits) <= 1+bound//modulus


def check_two_waves(k):
    word = ('1'*k + '0')*2 + '10'
    binary = 2**len(word)
    start = canonical_residue(word)
    prefix = word[:k+1]
    modulus = 5**(k+1)
    # Force the middle value to be 5**k modulo 5**(k+1).
    target = (2**(k+1)*5**k - word_remainder(prefix))*pow(3**k, -1, modulus)
    n = start + binary*((target-start)*pow(binary, -1, modulus) % modulus)
    for source in (n, n+binary*modulus):
        assert parity_word_of(source, len(word)) == word
        middle = iterate_shortcut(source, k+1)
        last = iterate_shortcut(middle, k+1)
        assert middle % modulus == 5**k
        assert source % 5 and last % 5 and v2(last+1) == 1
        assert check_prefix(source, 2*k+2, (5,), 3*(2*k+2)) == [0, 2*k, 0]
        assert check_prefix(source, k+1, (5,), 3*(2*k+2)) == [0, k, 0]


def check_different_primes(k):
    prefix = '1'*k + '0'
    word = prefix + '10'
    n = canonical_residue(word)
    period = 2**len(word)
    # Choose the exact depth k at departure for 5, at arrival for 7.
    for prime in (5, 7):
        modulus = prime**(k+1)
        target = prime**k
        if prime == 7:
            target = ((2**(k+1)*target - word_remainder(prefix))
                      * pow(3**k, -1, modulus))
        n += period*((target-n)*pow(period, -1, modulus) % modulus)
        period *= modulus
    for source in (n, n+period):
        assert parity_word_of(source, len(word)) == word
        y = iterate_shortcut(source, k+1)
        assert pool_part(source, (5, 7)) == 5**k
        assert pool_part(y, (5, 7)) == 7**k
        assert check_prefix(source, k, (5, 7), 3*k) == [0, 0, k]


def check_common_powers():
    for prime in (5, 7, 11, 13):
        order = next(h for h in range(1, prime) if (3**h-2**h) % prime == 0)
        base_part = pool_part(3**order-2**order, (prime,))
        for k in range(2, 200):
            common = pool_part(3**k-2**k, (prime,))
            if k % order:
                assert common == 1
            else:
                assert common == base_part*pool_part(k//order, (prime,))
                assert k*base_part >= order*common


def verify():
    check_cells()
    check_common_powers()
    for k in (7, 19, 61):
        check_different_primes(k)
    for k in (3, 5, 11, 33, 99):
        check_two_waves(k)
    for n, horizon, pool in product(range(1, 97), (2, 4, 9, 20),
                                    ((), (2,), (3,), (5,), (3, 5, 7))):
        check_prefix(n, horizon, pool, 2)
    # 35 -> 5, both divisible by five, destination a singleton.
    assert check_prefix(35, 2, (5,), 2) == [0, 0, 2]
    assert check_prefix(31, 5, (11,), 2) == [0, 5, 0]
    assert check_prefix(32, 2, (3,), 2) == [0, 0, 0]


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    verify()
    print("Endpoint incidence, capture, residue cells and exact CRT families passed.")
