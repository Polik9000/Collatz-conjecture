"""Finite exact checks for the cofactor count, compatible anchors and sparse clock."""
from itertools import product

from collatz_research.core import v2
from collatz_research.parity_words import iterate_shortcut, parity_word_of, word_remainder


def check_cofactor_cell(smooth, length):
    """Enumerate the entire exceptional interval, allowing noncoprime cofactors."""
    modulus = 1 << length
    root = -pow(smooth, -1, modulus) % modulus
    candidates = [b for b in range(1, modulus) if v2(smooth * b + 1) >= length]
    assert candidates == [root]
    return root


def source_matches(source, word, times, depths, prime):
    """Test the deepest source class and the local consistency conditions."""
    h = max(range(len(times)), key=depths.__getitem__)
    pivot = times[h]
    prefix = word[:pivot]
    modulus = prime ** depths[h]
    if (3 ** prefix.count("1") * source + word_remainder(prefix)) % modulus:
        return False
    for time, depth in zip(times, depths):
        first, last = sorted((time, pivot))
        if word_remainder(word[first:last]) % prime**depth:
            return False
    return True


def check_anchors(source, length):
    word = parity_word_of(source, length)
    times = [t for t in range(length - 1) if word[t:t+2] == "11"
             and (t == 0 or word[t-1] == "0")][:3]
    if not times:
        return 0
    checks = 0
    for n in (source, source + (1 << length)):
        values = [iterate_shortcut(n, t) for t in times]
        assert parity_word_of(n, length) == word
        for p in (5, 7, 11):
            for depths in product(range(3), repeat=len(times)):
                expected = all(x % p**e == 0 for x, e in zip(values, depths))
                assert source_matches(n, word, times, depths, p) == expected
                checks += 1
    return checks


def sparse_masses(horizon):
    """Count eligible starts and their full and clipped weights for S={11}."""
    start = 7 * 2**4
    hits = clipped = 0
    while start < horizon:
        hits += 1
        clipped += min(2, horizon - start)
        start *= 2
    return hits, 2 * hits, clipped


def check_schedule(periods):
    word = "1101110" * periods
    marks = {7 * 2**i for i in range(4, periods.bit_length()) if 2**i < periods}
    hits = full = clipped = 0
    for t, bit in enumerate(word):
        if t in marks:
            i = (t // 7).bit_length() - 1
            label = 11 ** (2*i + 1)
            k = v2(label + 1)
            assert word[t-1:t+k+1] == "0" + "1" * k + "0"
            hits += 1
            full += k
        if t in marks or t - 1 in marks:
            assert bit == "1"
            clipped += 1
        assert sparse_masses(t + 1) == (hits, full, clipped)
    for t in range(0, len(word) - 20, 21):
        assert sum(word[j:j+3] != "110" for j in range(t, t+21, 3)) == 5


if __name__ == "__main__":
    for smooth in range(1, 150, 2):
        for length in range(2, 11):
            check_cofactor_cell(smooth, length)
    checks = sum(check_anchors(n, 30) for n in range(1, 257))
    check_schedule(257)
    print(f"675 cofactor cells, {checks} source-class checks, 1799 sparse horizons")
