"""Finite exact checks for the moving binary visit bound. Run with PYTHONPATH=src."""
from itertools import groupby
from math import comb
from pathlib import Path
from runpy import run_path

from collatz_research.parity_words import canonical_residue, word_remainder

previous = run_path(str(Path(__file__).resolve().parents[1] / "phase5.20" / "verify.py"))
trace, depth = previous["trace"], previous["depth"]


def check_run(k, w):
    n = (1 << k) * w - 1
    xs, _ = trace(n, k + 1)
    for j in range(k + 1):
        assert xs[j] + 1 == (1 << (k - j)) * 3**j * w
    for d in range(1, k + 3):
        marks = [(x + 1) % (1 << d) == 0 for x in xs[:k]]
        count = 0
        for length in range(k + 1):
            if length:
                count += marks[length - 1]
            assert count == min(length, max(0, k - d + 1))
            if 2*d <= k:
                assert 2*count >= length


def check_floors():
    # c*(h+1) >= 8*r*r*K iff 4**(h+1) >= 3**(h+1+8*r*r*K).
    # Track consecutive exact cutoff changes and test the minimal qualifying run.
    for r in (2, 3, 5):
        K = 0
        seen = set()
        for h in range(4001):
            left = 4**(h + 1)
            exponent = h + 1 + 8*r*r*K
            if left >= 3**(exponent + 8*r*r):
                K += 1
            assert 3**(h + 1 + 8*r*r*K) <= left < 3**(h + 1 + 8*r*r*(K + 1))
            d = (K + 1)//2
            assert 2*d <= K + 1 < 2*(d + 1)
            if K >= 1:
                assert d >= 1 and 2*(K + 2 - d) >= K + 1
            seen.add(K)
        assert {0, 1, 2, 3, 4} <= seen


def check_returns(n, horizon):
    xs, _ = trace(n, horizon + n.bit_length() + 80)
    word = ''.join(str(x % 2) for x in xs)
    for d in (1, 2, 3, 5, 8, 12):
        modulus = 1 << d
        marks = []
        for t, x in enumerate(xs[:horizon]):
            marked = (x + 1) % modulus == 0
            assert marked == (word[t:t+d] == '1'*d)
            before = word[:t]
            numerator = 3**before.count('1')*n + word_remainder(before) + (1 << t)
            assert marked == (numerator % (modulus << t) == 0)
            if not marked:
                continue
            marks.append(t)
            e = depth(x + 1, 2)
            g = depth(3**e*((x + 1) >> e) - 1, 2)
            assert 1 << e <= x + 1
            end = t + e - d
            assert all((y + 1) % modulus == 0 for y in xs[t:end+1])
            following = t + e + g
            assert following < len(xs)
            assert all((y + 1) % modulus for y in xs[end+1:following])
            assert ((xs[following] + 1) % modulus == 0) == (depth(xs[following] + 1, 2) >= d)
        for t, u in zip(marks, marks[1:]):
            if xs[t] != xs[u]:
                lag = u - t
                change = abs(xs[u] - xs[t])
                assert change >= modulus
                assert change * 2**lag <= (3**lag - 2**lag) * (xs[t] + 1)
        clusters = [list(group) for _, group in groupby(enumerate(marks), lambda pair: pair[1]-pair[0])]
        assert all(right[0][1] - left[-1][1] > d for left, right in zip(clusters, clusters[1:]))


def check_successor_classes():
    cases = 0
    for g in range(1, 7):
        for d in range(1, 8):
            modulus = 1 << (g + d)
            order = 2 if modulus == 4 else modulus // 4
            for first in (1, 2, 5):
                w = ((1 - 2**g) * pow(3**first, -1, modulus)) % modulus
                lengths = []
                for k in range(1, first + 2*order + 1):
                    hits = (pow(3, k, modulus)*w - 1 + 2**g) % modulus == 0
                    assert hits == ((k - first) % order == 0)
                    if hits:
                        even = 3**k*w - 1
                        assert depth(even, 2) == g and (even // 2**g + 1) % (2**d) == 0
                        lengths.append(k)
                count = len(lengths)
                assert count + order*count*(count-1)//2 <= sum(lengths)
                cases += 1
    return cases


def check_sparse(n, horizon):
    xs, _ = trace(n, horizon + 40)
    # Certify distinctness through every look-ahead used below. Merely
    # discarding repeated starts would not justify injectivity of the images.
    seen = set()
    for stop, x in enumerate(xs):
        if x in seen:
            break
        seen.add(x)
    else:
        stop = len(xs)
    cases = 0
    for d in (1, 2, 3, 6, 12):
        for Y in (0, 1, 2, 3, 7, 8, 9, 127, 256, 1025, 100000):
            j = (Y-1).bit_length() if Y else 0
            end = max(0, min(horizon, stop - d - j))
            high_words = set()
            low_images = set()
            for t, x in enumerate(xs[:end]):
                if (x + 1) % 2**d or x + 1 > Y * 2**d:
                    continue
                v = (x + 1) >> d
                u = xs[t+d]
                assert u == 3**d*v - 1
                word = ''.join(str(y % 2) for y in xs[t+d:t+d+j])
                q = word.count('1')
                image = xs[t+d+j]
                assert image << j == 3**q*u + word_remainder(word)
                assert word_remainder(word) <= 3**j - 2**j
                if 5*q > 3*j:
                    assert word not in high_words
                    high_words.add(word)
                else:
                    assert image not in low_images
                    low_images.add(image)
                    # Compare image <= 3**d * 3**(3*j/5) + (3/2)**j.
                    difference = max(0, (image << j) - 3**j)
                    assert difference**5 <= (2**j * 3**d)**5 * 3**(3*j)
            high_limit = sum(comb(j, q) for q in range(j+1) if 5*q > 3*j)
            assert len(high_words) <= high_limit
            assert high_limit**5 * 108**j <= 3125**j
            cases += 1
    return cases


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    check_floors()
    successor_cases = check_successor_classes()
    for k in range(1, 49):
        for w in (1, 3, 5, 17):
            check_run(k, w)
    sources = [*range(1, 129), 2**42, 2**48-1, 6171, 837799]
    schedule = ''
    for i in range(16):
        schedule += '1'*(i+2) + '0'*(1+i%2)
        seed = canonical_residue(schedule)
        assert seed % (1 << (len(schedule)-1)) == canonical_residue(schedule[:-1]) % (1 << (len(schedule)-1))
        sources.append(seed)
    cases = 0
    for n in sources:
        check_returns(n, 60)
        cases += check_sparse(n, 90)
    for horizon in (2, 19, 53):
        for d in (1, 4, 17):
            xs, _ = trace(2**(horizon+d)-1, horizon)
            assert all((x+1) % 2**d == 0 for x in xs[:horizon])
    print(f"192 full runs with every clip, 12003 window/crossing pairs, "
          f"{len(sources)} return traces, {successor_cases} successor classes and {cases} sparse-count cases passed.")


if __name__ == "__main__":
    main()
