"""Finite exact checks for residual steps, caps, ascent blocks and lifts."""
from fractions import Fraction
from itertools import product
from math import prod

from collatz_research.core import v2
from collatz_research.parity_words import canonical_residue, iterate_shortcut, parity_word_of


def valuation(x, p):
    depth = 0
    while x % p == 0:
        x //= p
        depth += 1
    return depth


def part(x, pool):
    return prod(p ** valuation(x, p) for p in pool)


def orbit(n, steps):
    values = [n]
    levels = [Fraction(n)]
    for _ in range(steps):
        x = values[-1]
        values.append(iterate_shortcut(x, 1))
        levels.append(levels[-1] * Fraction(3 if x % 2 else 1, 2))
    return values, levels


def edges(n, horizon):
    t = v2(n)
    x = n >> t
    cells = []
    while t < horizon:
        k = v2(x + 1)
        even = 3**k * ((x + 1) >> k) - 1
        g = v2(even)
        cells.append((t, t+k+g, k, g))
        x = even >> g
        t += k + g
    return cells


def check_prefix(n, horizon, pool):
    cells = edges(n, horizon)
    end = cells[-1][1] if cells else horizon
    values, raw = orbit(n, end)
    smooth = [part(x, pool) for x in values]
    adjusted = [level / a for level, a in zip(raw, smooth)]
    for t, (x, y) in enumerate(zip(values, values[1:])):
        if x % 2:
            ratio = Fraction(3, 2) * smooth[t] * (2 if 2 in pool else 1)
            ratio /= part(3*x+1, pool)
            assert y % 3 and valuation(y, 2) == valuation(3*x+1, 2)-1
            for p in pool:
                if p >= 5:
                    for e in (1, 2, 3):
                        modulus = p**e
                        assert (y % modulus == 0) == ((x + pow(3, -1, modulus)) % modulus == 0)
        else:
            ratio = Fraction(1, 1 if 2 in pool else 2)
        assert adjusted[t+1] == adjusted[t] * ratio

    cap = 3*horizon
    moment = excess = deficit = Fraction(1)
    mass = 0
    for a, b, k, g in cells:
        assert values[a] % 2 and values[b] % 2
        assert parity_word_of(values[a], b-a) == '1'*k + '0'*g
        level = min(adjusted[a], adjusted[b])
        if k >= 2:
            mass += k
            moment *= level**k
            excess *= max(Fraction(1), level/cap)**k
            deficit *= max(Fraction(1), cap/level)**k
    assert moment * deficit == cap**mass * excess

    for first in range(len(cells)):
        block = cells[first:]
        weights = [(i+2) % 4 for i in range(len(block))]
        suffix = sum(weights)
        result = raw[block[0][0]]**suffix
        direct = Fraction(1)
        for (a, b, k, g), weight in zip(block, weights):
            suffix -= weight
            drift = Fraction(3**k, 2**(k+g))
            result *= drift**suffix / max(Fraction(smooth[a]), smooth[b]/drift)**weight
            direct *= min(adjusted[a], adjusted[b])**weight
        assert direct == result
        odd = sum(k for a, b, k, g in block)
        elapsed = block[-1][1]-block[0][0]
        wave = sum(k for a, b, k, g in block if k >= 2)
        assert wave >= 2*odd-elapsed
        # Test the local count-to-weight step on a prescribed length ceiling.
        marks = {t for a, b, k, g in block for t in (a, b) if smooth[t] > 4}
        short = [k for a, b, k, g in block if 2 <= k <= 5 and (a in marks or b in marks)]
        assert sum(short) <= 10*len(marks)
        assert sum(short)**2 <= len(short)*sum(k*k for k in short)


def check_peak_blocks():
    """Check half-level crossings and the complete-block charges without logs."""
    tested = set()
    for n in (3, 7, 27, 31, 703, 9663):
        cells = edges(n, 180)
        values, raw = orbit(n, cells[-1][1])
        # Translate the entry log level to zero to exercise both crossing cases.
        raw = [value / raw[0] for value in raw]
        starts = [a for a, _, _, _ in cells] + [cells[-1][1]]
        for j, end in enumerate(starts):
            peak = raw[end]
            if peak <= 1:
                continue
            earlier = [i for i in range(j) if raw[starts[i]]**2 <= peak]
            if not earlier:
                continue
            i = earlier[-1]
            a, b, k, _ = cells[i]
            if raw[b]**4 > peak**3:
                assert Fraction(3, 2)**(4*k) > peak
                tested.add("single")
                continue
            block = cells[i+1:j]
            h = end-b
            assert raw[end]**4 >= peak * raw[b]**4
            assert Fraction(3, 2)**(4*h) >= peak
            assert all(raw[t]**2 > peak for t in starts[i+1:j+1])
            q = sum(k for _, _, k, _ in block)
            assert 3**q > 2**h
            for pool in ((), (3, 5, 7, 11)):
                marked = {t for t in starts[i+1:j+1] if part(values[t], pool)**4 > peak}
                deep = [k for a, b, k, g in block if k >= 2 and (a in marked or b in marked)]
                assert len(deep) <= 2*len(marked)
                assert sum(deep)**2 <= len(deep)*sum(k*k for k in deep)
                for a, b, k, _ in block:
                    if a not in marked and b not in marked:
                        assert min(raw[t]/part(values[t], pool) for t in (a, b))**4 > peak
            tested.add("block")
    assert tested == {"single", "block"}


def check_lift(k, pool):
    word = ('1'*k+'0')*2+'10'
    length = len(word)
    n = canonical_residue(word)
    values, raw = orbit(n, length)
    period = 2**length * prod(p**(1+max(valuation(x, p) for x in values)) for p in pool)
    lifted = n + period*(3*length)**8
    later, levels = orbit(lifted, length)
    assert parity_word_of(lifted, length) == word
    q = 0
    for t, (x, y) in enumerate(zip(values, later)):
        assert (y-x)*2**t == 3**q*(lifted-n)
        assert part(x, pool) == part(y, pool)
        assert levels[t]/part(y, pool) == raw[t]/part(x, pool)*Fraction(lifted, n)
        q += x % 2
    horizon = 2*k+2
    sample = edges(lifted, horizon)
    assert sample == [(0, k+1, k, 1), (k+1, horizon, k, 1)]
    assert v2(later[horizon]+1) == 1
    assert edges(lifted, 2) == sample[:1]
    for a, b, _, _ in sample:
        assert min(levels[t]/part(later[t], pool) for t in (a, b)) > 3*horizon


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    for n, horizon, pool in product(range(1, 97), (2, 5, 17, 40),
                                     ((), (2,), (3,), (5, 7), (2, 3, 5, 7))):
        check_prefix(n, horizon, pool)
    check_peak_blocks()
    for k, pool in product((3, 11, 65, 129), ((), (2, 3, 5, 7))):
        check_lift(k, pool)
    print("1920 prefixes and 8 lifted two-wave families passed.")
