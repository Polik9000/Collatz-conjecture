"""Finite checks for Phase 5.19 using direct iteration and rational levels."""
from fractions import Fraction
from itertools import groupby
from math import prod


def trajectory(n, end):
    states = [n]
    levels = [Fraction(n)]
    while len(states) <= end:
        x = states[-1]
        states.append((3*x + 1 if x % 2 else x) // 2)
        levels.append(levels[-1] * Fraction(3 if x % 2 else 1, 2))
    return states, levels


def power(x, p):
    result = 1
    while x % p == 0:
        result *= p
        x //= p
    return result


def check_trimmed(xs, raw, adjusted, run, level, pool):
    length = len(run)
    removed = set()
    for p in pool:
        if p < 5:
            continue
        powers = [power(xs[t], p) for t in run]
        peak = powers.index(max(powers))
        removed.add(run[peak])
        order = next(d for d in range(1, p) if (3**d - 2**d) % p == 0)
        base_power = power(3**order - 2**order, p)
        base_depth = 0
        while base_power > 1:
            base_depth += 1
            base_power //= p
        modulus = p
        depth = total = 0
        while modulus <= max(powers):
            depth += 1
            spacing = order * p**max(0, depth-base_depth)
            hits = [j for j, value in enumerate(powers) if value >= modulus]
            assert all((b-a) % spacing == 0 for a, b in zip(hits, hits[1:]))
            survivors = sum(j != peak for j in hits)
            assert survivors <= (length-1)//spacing
            total += survivors
            modulus *= p
        assert total <= Fraction(length-1, order)*(base_depth + Fraction(1, p-1))
    # Exponentiate the positive-part losses and compare with the retained
    # smooth product. The per-prime checks above bound that product's log.
    loss = smooth_product = Fraction(1)
    for r, t in enumerate(run):
        assert xs[t] % 2 and xs[t] % 3
        if t not in removed:
            loss *= max(1, level * Fraction(3, 2)**r / adjusted[t])
            smooth_product *= raw[t]/adjusted[t]
    assert loss <= smooth_product


def check(n, size, pool, cutoff):
    # Complete the last edge by direct iteration for the inherited J.
    xs, raw = trajectory(n, 4*(size + n.bit_length() + 2))
    odd_primes = sorted(set(pool) - {2})
    odd_part = [prod(power(x, p) for p in odd_primes) for x in xs]
    smooth = [a*(power(x, 2) if 2 in pool else 1) for x, a in zip(xs, odd_part)]
    adjusted = [a/s for a, s in zip(raw, smooth)]
    runs = [list(times) for odd, times in groupby(range(len(xs)), lambda t: xs[t] % 2)
            if odd]
    edge_at = {}
    endpoints = []
    for run, following in zip(runs, runs[1:]):
        start, dest = run[0], following[0]
        if start >= size:
            break
        level = min(adjusted[start], adjusted[dest])
        drift = Fraction(3**len(run), 2**(dest-start)) * Fraction(smooth[start], smooth[dest])
        endpoints.append((level, drift))
        assert all(value >= level for value in adjusted[run[-1]+1:dest])
        check_trimmed(xs, raw, adjusted, following, level, pool)
        previous_loss = {}
        for r, t in enumerate(following):
            if adjusted[t]**2 >= level**2 * Fraction(3, 2)**r:
                continue
            assert r > 0
            p = next(p for p in odd_primes
                     if power(xs[t], p)**(2*len(odd_primes)) > Fraction(3, 2)**r)
            if p in previous_loss:
                prior = previous_loss[p]
                distance = r-prior
                remainder = 3**distance - 2**distance
                assert remainder % min(power(xs[t], p), power(xs[dest+prior], p)) == 0
                assert 3**(2*len(odd_primes)*distance) > Fraction(3, 2)**prior
            previous_loss[p] = r
        if len(run) >= 2:
            edge_at.update((t, level) for t in run if t < size)
    for (level, drift), (next_level, next_drift) in zip(endpoints, endpoints[1:]):
        assert next_level == level * max(1, drift) * min(1, next_drift)

    odd_marks = [t for t in range(size) if xs[t] % 2 and odd_part[t] > cutoff]
    entries = [t for t in range(1, size) if xs[t-1] % 2 and not xs[t] % 2]
    first_even = [t for t in entries if odd_part[t] > cutoff]
    long_gaps = [t for t in entries if 2 in pool and power(xs[t], 2) > cutoff]
    for marks in (odd_marks, first_even):
        previous = {}
        for t in marks:
            p = next(p for p in odd_primes if power(xs[t], p)**len(odd_primes) > cutoff)
            if p in previous:
                start = previous[p]
                d = t-start
                q = sum(x % 2 for x in xs[start:t])
                remainder = 2**d * xs[t] - 3**q * xs[start]
                assert 0 < remainder <= 3**d - 2**d
                assert remainder % min(power(xs[t], p), power(xs[start], p)) == 0
                assert 3**(d*len(odd_primes)) > cutoff
            previous[p] = t
    completed = [(t, power(xs[t], 2).bit_length()-1) for t in long_gaps]
    assert sum(g for t, g in completed if t+g <= size) <= size
    assert sum(t+g > size for t, g in completed) <= 1

    marks = set(odd_marks + first_even + long_gaps)
    for h in range(size):
        exposed = {t for v in marks for t in range(max(0, v-h), min(size-h, v+1))
                   if xs[t] % 2}
        assert len(exposed) <= (h+1)*len(marks)
        for t in range(size-h):
            if not xs[t] % 2:
                continue
            window = slice(t, t+h+1)
            if max(smooth[window]) > cutoff**2:
                assert t in exposed
            if t not in exposed:
                minimum = min(adjusted[window])
                assert minimum * 2**h * cutoff**2 >= raw[t]
                if t in edge_at:
                    assert minimum * 2**h * cutoff**2 >= edge_at[t]


def check_losses():
    # Get the binary cell independently by scanning the seven parity bits.
    residue, = [n for n in range(1, 129)
                if [x % 2 for x in trajectory(n, 6)[0]] == [1, 1, 0, 1, 1, 0, 1]]
    for e in range(1, 25):
        modulus = 7**e
        target = -85 * pow(81, -1, modulus)
        offset = (target - residue) * pow(128, -1, modulus) % modulus
        n = residue + 128*(offset + modulus)
        xs, raw = trajectory(n, 6)
        assert [x % 2 for x in xs] == [1, 1, 0, 1, 1, 0, 1]
        x, y, w = xs[::3]
        assert x % 7 and y % 7 and w % modulus == 0
        a, b, c = [raw[t]/power(xs[t], 7) for t in (0, 3, 6)]
        assert min(a, b) == n
        assert min(b, c) * modulus <= n * Fraction(81, 64)
        target = -23 * pow(27, -1, modulus)
        offset = (target - residue) * pow(128, -1, modulus) % modulus
        n = residue + 128*(offset + modulus)
        xs, raw = trajectory(n, 6)
        assert xs[0] % 7 and xs[3] % 7 and xs[4] % modulus == 0
        level = min(raw[t]/power(xs[t], 7) for t in (0, 3))
        loss = level * Fraction(3, 2) / (raw[4]/power(xs[4], 7))
        assert level == n and loss >= modulus * Fraction(8, 9)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    count = 0
    for n in [*range(1, 65), 2**19, 2**17-1, (2**18*7**4-1)//3, 27, 703]:
        for size in (2, 9, 25):
            for pool in ((), (2,), (7,), (2, 3, 5, 7)):
                for cutoff in (2, 8):
                    check(n, size, pool, cutoff)
                    count += 1
    # A long successor with repeated depth at 5 and a large range of offsets.
    k = 48
    w = next(w for w in range(1, 91, 2)
             if (2**k*w-1) % 9 == 4 and (2**k*w-1) % 5 == 3)
    y = 2**k*w-1
    n = (8*y-5)//9
    xs, _ = trajectory(n, k+4)
    assert xs[3] == y and xs[4] % 5 == xs[6] % 5 == 0
    assert all(x % 2 for x in xs[3:k+3]) and xs[k+3] % 2 == 0
    check(n, k+4, (2, 3, 5, 7, 11), 4)
    check_losses()
    print(f"{count} prefix/pool/cutoff cases plus a long successor and 24 loss depths passed.")
