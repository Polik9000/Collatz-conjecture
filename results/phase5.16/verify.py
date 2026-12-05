"""Finite integer and rational checks for Phase 5.16."""

from fractions import Fraction
from itertools import combinations
from math import gcd, prod

from collatz_research.parity_words import iterate_shortcut


def runs(source, horizon):
    time, x = 0, source
    while x % 2 == 0:
        time, x = time + 1, x // 2
    edges = []
    while time < horizon:
        start, first = time, x
        while x % 2:
            time, x = time + 1, iterate_shortcut(x, 1)
        length = time - start
        while x % 2 == 0:
            time, x = time + 1, x // 2
        edges.append((start, first, length, time, x))
    return edges


def part(x, pool):
    value = 1
    for p in pool:
        while x % p == 0:
            value *= p
            x //= p
    return value


def check_block(edges, source, pool, limit):
    if not edges:
        return
    first_time = edges[0][0]
    odd_count = sum(iterate_shortcut(source, t) % 2 for t in range(first_time))
    level = Fraction(source * 3**odd_count, 2**first_time)
    weights = [k if 2 <= k <= limit else 0 for _, _, k, _, _ in edges]
    remaining = sum(weights)
    expanded = level**remaining
    direct = Fraction(1)
    marks = {}
    # Exponentials of a height cap and a pool-depth threshold.
    cap, threshold = 16, 3
    capped_empty = capped_pool = Fraction(1)
    deep_mass = deficit_mass = 0
    correction = Fraction(1)
    for (start, x, k, end, y), weight in zip(edges, weights):
        marks.update(((start, x), (end, y)))
        growth = Fraction(3**k, 2**(end - start))
        remaining -= weight
        expanded *= growth**remaining
        expanded /= max(part(x, pool), Fraction(part(y, pool), growth))**weight
        direct *= min(level / part(x, pool), level * growth / part(y, pool))**weight
        next_level = level * growth
        correction = max(correction, x / level, y / next_level)
        empty = min(level, next_level, cap)
        captured = min(level / part(x, pool), next_level / part(y, pool), cap)
        capped_empty *= empty**weight
        capped_pool *= captured**weight
        deep_mass += weight * (max(part(x, pool), part(y, pool)) > threshold)
        deficit_mass += weight * (captured < cap)
        level = next_level
    assert direct == expanded
    deep_marks = sum(part(x, pool) > threshold for x in marks.values())
    small_marks = sum(x < cap * threshold * correction for x in marks.values())
    assert deep_mass <= 2 * limit * deep_marks
    assert deficit_mass <= 2 * limit * (deep_marks + small_marks)
    gain = capped_empty / capped_pool
    assert 1 <= gain <= threshold**(sum(weights) - deep_mass) * (cap * correction)**deep_mass
    for p in pool:
        for power in (p, p**2, p**3):
            hits = [t for t, x in marks.items() if x % power == 0]
            for a, b in zip(hits, hits[1:]):
                assert power < 3**(b - a)
            bad = sum(w for (_, x, _, _, y), w in zip(edges, weights)
                      if x % power == 0 or y % power == 0)
            assert bad <= 2 * limit * len(hits)


def check_chains():
    for m in range(1, 13):
        pool = (2, 3, 5, 7, 11)
        h = 2 * 25 * prod(pool) * prod(9**d - 8**d for d in range(1, m + 1))
        for multiplier in (1, 7, 10**20):
            marks = [9**i * 8**(m-i) * h * multiplier - 5 for i in range(m + 1)]
            edges = runs(marks[0], 3*m)
            assert [(t, x, k, end, y) for t, x, k, end, y in edges] == [
                (3*i, marks[i], 2, 3*i+3, marks[i+1]) for i in range(m)]
            assert all(part(x, pool) == 5 for x in marks)
            assert all(gcd(x, y) == 5 for x, y in combinations(marks, 2))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    for n in range(1, 97):
        for horizon in (1, 3, 6, 11, 24):
            edges = runs(n, horizon)
            for block in (edges, edges[1:-1]):
                for pool in ((), (2,), (3, 5, 7)):
                    for limit in (2, 5, 100):
                        check_block(block, n, pool, limit)
    check_chains()
    print("Block products, return gaps, weighted incidences and 36 lifted chains passed")
