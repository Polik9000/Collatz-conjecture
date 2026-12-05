"""Finite exact checks for the Phase 5.25 report. Run with PYTHONPATH=src."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import isqrt

from collatz_research.parity_words import canonical_residue, word_remainder


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def valuation(x, p):
    assert x
    depth = 0
    while x % p == 0:
        depth += 1
        x //= p
    return depth


def check_block(runs, next_length):
    word = ''.join('1' * k + '0' * g for k, g in runs)
    source = canonical_residue(word + '1' * next_length + '0')
    x = source
    remainder = cofactor_remainder = length = odds = 0
    correction = Fraction(1)
    for i, (k, g) in enumerate(runs):
        successor_k = runs[i + 1][0] if i + 1 < len(runs) else next_length
        w = (x + 1) >> k
        assert w % 2 and valuation(x + 1, 2) == k
        for bit in '1' * k + '0' * g:
            assert x % 2 == int(bit)
            if x % 2:
                correction *= Fraction(3*x + 1, 3*x)
            x = step(x)
        assert valuation(x + 1, 2) == successor_k
        assert (x << g) + 1 == 3**k * w
        assert valuation((x << g) + 1, 3) == k + valuation(w, 3)
        successor_w = (x + 1) >> successor_k
        gap_offset = 2**g - 1
        assert (successor_w << (g + successor_k)) == 3**k * w + gap_offset
        assert valuation(gap_offset, 3) == (0 if g % 2 else 1 + valuation(g // 2, 3))
        remainder = 3**k * remainder + ((3**k - 2**k) << length)
        cofactor_remainder = (3**k * cofactor_remainder
                              + (gap_offset << (length + k - runs[0][0])))
        length += k + g
        odds += k
    power = 3**odds
    assert correction == Fraction(power * source + remainder, power * source)
    assert remainder == word_remainder(word)
    assert (x << length) == power * source + remainder
    assert remainder % 2 and remainder % 3
    assert (cofactor_remainder << runs[0][0]) == remainder + 2**length - power
    assert cofactor_remainder % 2
    assert (successor_w << (length + next_length - runs[0][0])) == (
        power * ((source + 1) >> runs[0][0]) + cofactor_remainder)
    residue = remainder * pow(2**length, -1, power) % power
    assert x % power == residue
    for exact in (False, True):
        u = ((residue + 1) * pow(2**next_length, -1, power) - 1) % power + 1
        if exact and u % 2 == 0:
            u += power
        first = (u << next_length) - 1
        period = power << (next_length + int(exact))
        assert 0 < first <= period and (x - first) % period == 0
        for bound in (first - 1, first, first + period, first + 2 * period):
            expected = max(0, 1 + (bound - first) // period)
            if bound < 1500:
                observed = sum(y % power == residue and
                               (valuation(y + 1, 2) == next_length if exact else
                                (y + 1) % 2**next_length == 0)
                               for y in range(1, bound + 1))
                assert observed == expected
        for y in (first, first + period, first + 2 * period):
            start = y
            for k, g in reversed(runs):
                num = (start << g) + 1
                w, rem = divmod(num, 3**k)
                assert rem == 0 and w % 2
                start = (w << k) - 1
            assert start >= 1
            for bit in word:
                assert start % 2 == int(bit)
                start = step(start)
            assert start == y


def predecessors(y, k):
    period = 2 * 3**(k - 1)
    assert pow(2, period, 3**k) == 1
    assert valuation(2**period - 1, 3) == k
    choices = []
    admissible = 0
    for g in range(1, 3 * period + 1):
        w, rem = divmod((y << g) + 1, 3**k)
        if rem == 0:
            admissible += 1
            x = (w << k) - 1
            assert valuation(x + 1, 2) == k and valuation(3**k * w - 1, 2) == g
            if x % 3:
                choices.append((x, g))
    assert admissible == 3 and len(choices) == 2
    return choices


def check_collisions(m):
    y = (3**(m // 8) << m) - 1
    layer = [(y, 0)]
    for _ in range(m):
        layer = [(x, elapsed + g + 1) for dest, elapsed in layer
                 for x, g in predecessors(dest, 1)]
    assert len({x for x, _ in layer}) == 2**m
    clocks = Counter(t for _, t in layer)
    assert max(clocks.values()) * (5 * m + 1) >= 2**m
    assert y < 6**m and (y + 1) % 2**m == 0
    for n, t in layer:
        assert 2*m <= t <= 7*m and y < n < 2**(t - m // 4)
        x = n
        trace = []
        for j in range(t + m - 1):
            if j == t:
                assert x == y
            trace.append(x)
            x = step(x)
        assert len(trace) == len(set(trace))
        for d in (1, 2, m // 2, m):
            marks = sum((x + 1) % 2**d == 0 for x in trace[t:])
            assert marks == min(m - 1, m - d + 1)
        assert all(x + 1 >= y + 1 for x in trace[t:])
        horizon = len(trace)
        assert (y + 1)**24 > 2**(24 * (m // 2)) * horizon**25 or m < 12
        even = step(x)  # x is the single remaining odd input of the terminal run
        exponent = m + m // 8
        assert even == 3**exponent - 1
        successor = even >> valuation(even, 2)
        assert successor * (4 * exponent) >= even
        for h in (0, 1, m // 2):
            assert sum(t <= j and j + h < horizon for j in range(horizon)) == m - 1 - h
    return len(layer)


def check_mixed(word):
    b = Fraction(1)
    modulus = 3**17
    binary = canonical_residue(word)
    n = binary + (2**len(word) *
                  ((1 - binary) * pow(2**len(word), -1, modulus) % modulus))
    disagreement = False
    for bit in word:
        e = int(bit)
        assert n % 2 == e
        assert (n * b.denominator - b.numerator) % modulus == 0
        den = b.denominator
        if den == 1 and b.numerator % 2 != e:
            disagreement = True
        b = (3**e * b + e) / 2
        n = step(n)
        assert b > 0
        if disagreement:
            assert b.denominator == den * 2
    assert disagreement


def main():
    blocks = 0
    for size in (1, 2, 3):
        for runs in product(((1, 1), (2, 1), (1, 3), (3, 2)), repeat=size):
            for d in (1, 2, 5):
                check_block(runs, d)
                blocks += 1
    for size in (4, 12, 32, 75):
        runs = [(1 + i % 11, 1 + i*i % 29) for i in range(size)]
        check_block(runs, 19)
        blocks += 1
    for y in (1, 5, 7, 17, 2**37 - 1):
        for k in range(1, 7):
            predecessors(y, k)
    histories = sum(check_collisions(m) for m in (8, 10, 12))
    for k in (2, 3, 7):
        word = ('1' * k + '0') * 8 + '10'
        x = canonical_residue(word) + (2**len(word) * 12345)
        cofactors = []
        for _ in range(8):
            assert valuation(x + 1, 2) == k
            cofactors.append((x + 1) >> k)
            for _ in range(k + 1):
                x = step(x)
        assert len(set(cofactors)) == 8 and min(cofactors) > 12345
    for m in (8, 32, 128):
        x = 2**m - 1
        for j in range(m):
            assert valuation(x + 1, 2) == m - j
            x = step(x)
        assert x == 3**m - 1
    assert [step(x) for x in (-5, -7, -10, -1, 1, 2)] == [-7, -10, -5, -1, 2, 1]
    for slow in (False, True):
        word = ''
        for i in range(48):
            k = 2 + (isqrt((i + 2).bit_length()) if slow else i)
            word += '1' * k + '0'
            # Make the next bit disagree with integer i if it still matches.
            y = i
            for bit in word:
                if y % 2 != int(bit):
                    break
                y = step(y)
            else:
                if y % 2:
                    word += '0'
        check_mixed(word)
    print(f'{blocks} block fibers, 30 inverse-gap tables, {histories} positive histories, '
          'two mixed schedules and signed/large-cofactor examples passed.')


if __name__ == '__main__':
    main()
