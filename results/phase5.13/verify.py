"""Finite integer checks of Phase 5.13's anchor and lift constructions."""

from math import gcd


def trace(source, steps):
    values = [source]
    for _ in range(steps):
        x = values[-1]
        values.append((3 * x + 1) // 2 if x % 2 else x // 2)
    return values


def wave_starts(values, horizon):
    """The state at the start determines full length even across the horizon."""
    starts = {}
    for a in range(horizon):
        x = values[a]
        if x % 4 == 3 and (a == 0 or values[a - 1] % 2 == 0):
            starts[a] = ((x + 1) & -(x + 1)).bit_length() - 1
    return starts


def repeated_source(modulus, gaps):
    if modulus <= 1 or gcd(modulus, 6) != 1 or gaps < 0:
        raise ValueError("use a modulus > 1 coprime to 6 and nonnegative gaps")
    ratio = 9 * pow(8, -1, modulus) % modulus
    order, power = 1, ratio
    while power != 1:
        power = power * ratio % modulus
        order += 1
    cells = gaps * order + 1
    scale = 8**cells
    lift = (5 * pow(scale, -1, modulus)) % modulus or modulus
    return scale * lift - 5, order


def valuation(x, p):
    depth = 0
    while x % p == 0:
        x //= p
        depth += 1
    return depth


def lift_stride(values, marks, pool):
    stride = 1 << (len(values) - 1)
    for p in pool:
        if p != 2:
            stride *= p ** (1 + max(valuation(values[a], p) for a in marks))
    return stride


def verify():
    anchor_count = lift_count = 0
    for modulus in (5, 7, 11, 25, 35, 49, 55, 125):
        for gaps in range(5):
            n, order = repeated_source(modulus, gaps)
            last = 3 * gaps * order
            values = trace(n, last + 3)
            starts = wave_starts(values, last + 1)
            assert all(starts[a] == 2 and values[a] % modulus == 0
                       for a in range(0, last + 1, 3 * order))
            assert starts[last] == 2 and last not in wave_starts(values, last)
            anchor_count += gaps + 1
    pool = (2, 3, 5, 7, 11)
    for n in range(1, 257):
        values = trace(n, 30)
        starts = wave_starts(values, 30)
        if not starts:
            continue
        stride = lift_stride(values, starts, pool)
        for j in (1, 7):
            lifted = trace(n + j * stride, 30)
            assert [x % 2 for x in lifted[:-1]] == [x % 2 for x in values[:-1]]
            # The last run can extend beyond the observed word. Only compare
            # full lengths when the terminating even input was observed.
            for a, k in starts.items():
                if a + k < 30:
                    assert wave_starts(lifted, a + 1)[a] == k
                for p in pool:
                    assert valuation(lifted[a], p) == valuation(values[a], p)
                assert lifted[a] > values[a]
                lift_count += 1
    return anchor_count, lift_count


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    anchors, lifts = verify()
    print(f"{anchors} prescribed anchors and {lifts} lifted marks passed")
