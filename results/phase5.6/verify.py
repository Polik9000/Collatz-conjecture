"""Reproduce the Phase 5.6 finite checks. Run with assertions enabled."""
from collections import Counter
from itertools import product
from math import prod


def trace(source, length):
    states = [source]
    for _ in range(length):
        value = states[-1]
        states.append((3 * value + 1) // 2 if value % 2 else value // 2)
    return states


def affine(word):
    ones = [i for i, bit in enumerate(word) if bit]
    remainder = sum(2**i * 3**j for j, i in enumerate(reversed(ones)))
    return 3**len(ones), remainder


def verify(word, counts):
    length = len(word)
    stride = 2**length
    power, remainder = affine(word)
    source = (-remainder * pow(power, -1, stride) - 1) % stride + 1
    base = trace(source, length)
    marks = [i for i in range(length - 1)
             if word[i:i+2] == (1, 1) and (i == 0 or word[i-1] == 0)]
    slopes = [3**sum(word[:i]) * 2**(length-i) for i in range(length + 1)]
    moduli = [3]
    residues = [next(t for t in range(3) if (source + stride*t) % 3)]
    bound = 1
    for prime in (5, 7, 11):
        modulus = prime
        while modulus <= len(marks):
            modulus *= prime
        forbidden = {(-base[i] * pow(slopes[i], -1, modulus)) % modulus
                     for i in marks}
        allowed = [t for t in range(modulus)
                   if all((base[i] + t*slopes[i]) % modulus for i in marks)]
        assert set(allowed) == set(range(modulus)) - forbidden
        assert len(allowed) >= modulus - len(marks)
        moduli.append(modulus)
        residues.append(min(allowed))
        bound *= modulus // prime

    period = prod(moduli)
    parameter = sum(r * (period//h) * pow(period//h, -1, h)
                    for r, h in zip(residues, moduli)) % period
    for shift in (1, 2):
        t = parameter + (2**(length+2) + shift) * period
        states = trace(source + stride*t, length)
        assert len(set(states)) == length + 1 and min(states) > 0
        assert tuple(x % 2 for x in states[:-1]) == word
        assert marks == [i for i, x in enumerate(states[:-2])
                         if x % 4 == 3 and (i == 0 or states[i-1] % 2 == 0)]
        ordinary = states[0]
        steps = 0
        for end in range(1, length + 1):
            if ordinary % 2:
                ordinary = 3*ordinary + 1
                steps += 1
            assert ordinary % 2 == 0
            ordinary //= 2
            steps += 1
            power, remainder = affine(word[:end])
            assert ordinary == states[end] == base[end] + t*slopes[end]
            assert 2**end * ordinary == power * states[0] + remainder
            assert 0 <= remainder <= 3**end - 2**end
        assert steps == length + sum(word)
        for i in marks:
            outside = states[i]
            for prime in (2, 3, 5, 7, 11):
                while outside % prime == 0:
                    outside //= prime
            assert states[i] // outside <= bound
        for left, right in zip(marks, marks[1:]):
            power, remainder = affine(word[left:right])
            assert 2**(right-left)*states[right] == power*states[left] + remainder
            assert remainder > 0
        counts.update(paths=1, steps=length, marks=len(marks),
                      pairs=max(0, len(marks)-1))


def main():
    if not __debug__:
        raise RuntimeError("Run without -O so that all checks execute")
    exhaustive = Counter()
    for length in range(13):
        for word in product((0, 1), repeat=length):
            verify(word, exhaustive)
    example = tuple(map(int, "1110111011101101011"))
    base = trace(418535, 19)
    assert example == tuple(x % 2 for x in base[:-1])
    offsets = (0, 4, 8, 12, 17)
    assert [(-base[i] * pow(3**sum(example[:i])*2**(19-i), -1, 5)) % 5
            for i in offsets] == [0, 1, 4, 3, 2]
    extra = Counter()
    for word in (example, (1, 1, 0)*26):
        verify(word, extra)
    for name, result in (("exhaustive", exhaustive), ("additional", extra)):
        print(name, dict(result))


if __name__ == "__main__":
    main()
