"""Exact bounded checks, no density or divergence oracle.

Run with PYTHONPATH=src, 256 MiB and 30 seconds. Depth <= 5, total <= 13,
direct source scan q < 2**15. Unbounded tilted fans use geometric series.
"""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import accumulate, combinations
from math import comb, prod

from collatz_research.core import accelerated_step


def words(depth, total):
    for cuts in combinations(range(1, total), depth - 1):
        stops = (0,) + cuts + (total,)
        yield tuple(b - a for a, b in zip(stops, stops[1:]))


def trajectory(q, depth):
    vertices = [q]
    exponents = []
    for _ in range(depth):
        v, e = accelerated_step(vertices[-1])
        vertices.append(v)
        exponents.append(e)
    return vertices, exponents


@lru_cache(None)
def joint_count(k, total, y):
    if k == 0:
        return int(total == 0)
    count = 0
    for e in range(1, total - k + 2):
        numerator = (y << e) - 1
        if numerator % 3 == 0:
            count += joint_count(k - 1, total - e, numerator // 3 % 3**(k - 1))
    return count


def check_bins():
    for k in range(1, 6):
        modulus = 3**k
        for total in range(k, 14):
            counts = Counter()
            remainders = []
            for word in words(k, total):
                remainder = 0
                used = 0
                for e in word:
                    remainder = 3 * remainder + (1 << used)
                    used += e
                remainders.append(remainder)
                counts[remainder * pow(2, -total, modulus) % modulus] += 1
            minimum = modulus - 2**k
            leading = 3**(k - 1)
            assert min(remainders) == minimum
            assert max(remainders) == leading + 2**(total-k) * (minimum-leading)
            assert sum(counts.values()) == comb(total - 1, k - 1)
            for y in range(modulus):
                assert joint_count(k, total, y) == counts[y]


def check_sources():
    for k in range(1, 5):
        for y in (1, 3, 5, 13, 53):
            cap = 10
            limit = (y << cap) // 3**k
            assert limit < 2**15
            bins = Counter()
            low = Counter()
            high_min = Counter()
            m = min(2, k)
            cutoff = 2 * m - 1
            probability = sum(F(comb(a - 1, m - 1), 2**a)
                              for a in range(m, cutoff + 1))
            for q in range(1, limit + 1, 2):
                path, exps = trajectory(q, k)
                total = sum(exps)
                if total > cap or path[-1] != y:
                    continue
                bins[total] += 1
                low[total] += sum(exps[:m]) <= cutoff
                high_min[total] += min(path[:-1]) >= 7
                weight = prod(F(3*v, 3*v+1) for v in path[:-1]) / q
                assert weight == F(3**k, y << total)
                prefix = list(accumulate(exps, initial=0))
                for j, v in enumerate(path):
                    correction = prod(F(3*u, 3*u+1) for u in path[:j])
                    assert v * correction * 2**prefix[j] == q * 3**j
                    assert total == prefix[j] + sum(exps[j:])
                if q % 3 == 0:
                    other, letters = trajectory(4*q+1, k)
                    assert (4*q+1) % 3 and other[1:] == path[1:]
                    assert letters == [exps[0]+2] + exps[1:]
                    assert prod(F(3*v, 3*v+1) for v in other[:-1]) / other[0] == weight / 4
            for total in range(k, cap + 1):
                assert bins[total] == joint_count(k, total, y % 3**k)
                size = F(y << total, 3**k)
                factor = (1 + 2**(cutoff+1) / size) / 2
                assert low[total]/size <= factor * probability
                assert (bins[total]-low[total])/size <= factor * (1-probability)
                assert high_min[total]/size <= F(k, 42) + F(1, 7)


def check_tilt():
    # z=exp(s)=1/2. Sum each exponent class to infinity on the quotient.
    ratio = F(1, 4)
    layer = [F(1)]
    for k in range(1, 5):
        modulus = 3**k
        period = 2 * len(layer)
        forward = [F(0)] * modulus
        reverse = [F(0)] * modulus
        for e in range(1, period+1):
            coefficient = 3 * ratio**e / (1 - ratio**period)
            for r, value in enumerate(layer):
                forward[(1+3*r)*pow(2, -e, modulus) % modulus] += coefficient * value
            for y in range(modulus):
                numerator = (y << e) - 1
                if numerator % 3 == 0:
                    reverse[y] += coefficient * layer[numerator//3 % len(layer)]
        assert forward == reverse
        assert sum(forward)/modulus == (ratio/(1-ratio))**k
        for y, value in enumerate(forward):
            truncated = sum(3**k * ratio**a * joint_count(k, a, y)
                            for a in range(k, 14))
            # Markov after doubling the geometric ratio, without routing.
            assert 0 <= value-truncated <= F(3**k, 2**14)
        layer = forward


def check_witnesses():
    for K in (8, 16, 32):
        i = K//2
        q = 5
        for j in range(i):
            first = 4*K if j == i-1 else 1
            e = next(e for e in range(first, first+6) if ((q << e)-1) % 9 in (3, 6))
            q = ((q << e)-1)//3
        path, exps = trajectory(q, i+1)
        assert path[-2:] == [5, 1] and sum(exps[:-1]) > 4*K
    for start in (13, 53):
        assert trajectory(start, 2)[0][-2:] == [5, 1]
    for k in range(1, 6):
        assert joint_count(k, k, 3**k-1) == 1


if __name__ == "__main__":
    check_bins()
    check_sources()
    check_tilt()
    check_witnesses()
    print("Exact joint bins through depth 5 and total 13, source and sieve "
          "comparisons, four tilted layers and convergent counterexamples passed.")
