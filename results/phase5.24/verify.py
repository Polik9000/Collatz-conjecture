"""Finite exact checks for the fixed-source arithmetic report."""
from fractions import Fraction
from itertools import product
from math import comb, isqrt


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def orbit(n, length):
    states = [n]
    for _ in range(length):
        states.append(step(states[-1]))
    return states


def affine(word):
    odds = remainder = 0
    for j, bit in enumerate(word):
        odds += bit
        remainder = 3**bit * remainder + bit * 2**j
    return odds, remainder


def representative(word):
    modulus = 2 ** len(word)
    odds, remainder = affine(word)
    return 1 + (-remainder * pow(3**odds, -1, modulus) - 1) % modulus


def prepend(y, target):
    """Use at least enough inverse odd branches to make 3**q >= target."""
    value, length, power = y, 0, 1
    while power < target:
        e = next(e for e in range(1, 5) if 2**e * value % 9 in (4, 7))
        parent = (2**e * value - 1) // 3
        assert parent > 0 and parent % 2 and parent % 3
        assert orbit(parent, e)[-1] == value
        value = parent
        length += e
        power *= 3
    return value, length


def check_words():
    cases = 0
    for length in range(12):
        for word in product((0, 1), repeat=length):
            n = representative(word)
            states = orbit(n, length)
            assert tuple(x % 2 for x in states[:-1]) == word
            q, remainder = affine(word)
            assert remainder == sum(bit * 2**i * 3**sum(word[i+1:])
                                    for i, bit in enumerate(word))
            assert 2**length * states[-1] == 3**q * n + remainder
            assert 0 <= remainder <= 3**length - 2**length
            for t in range(length + 1):
                prefix = representative(word[:t])
                terminal = orbit(prefix, t)[-1]
                rest = word[t:]
                modulus = 2**len(rest)
                lift = ((representative(rest) - terminal)
                        * pow(3**sum(word[:t]), -1, modulus)) % modulus
                assert n == prefix + 2**t * lift
                if rest:
                    assert lift % 2 == (rest[0] - terminal) % 2
            y = n if n % 3 else n + 2**length
            reserve = 5
            source, t = prepend(y, 2**(length + 1 + reserve))
            assert source * 2**reserve <= 2**t
            trace = orbit(source, t + length)
            assert trace[t] == y
            assert tuple(x % 2 for x in trace[t:-1]) == word
            assert representative(tuple(x % 2 for x in trace[:t-reserve])) == source
            cases += 1
    return cases


def check_dense_blocks():
    for k in range(1, 162, 2):
        a = isqrt(k)
        n, t = prepend(2**k - 1, 2**(k+a))
        assert n * 2**a <= 2**t
        states = orbit(n, t+k)
        for depth in {1, k, k+1, max(1, (t+k).bit_length())}:
            marks = sum((x+1) % 2**depth == 0 for x in states[t:-1])
            assert marks == max(0, k-depth+1)
        assert states[-1] == 3**k - 1


def check_schedules():
    for slow in [False, True]:
        word = []
        for i in range(1, 41):
            k = 2 + (isqrt((i+2).bit_length()) if slow else i)
            word.extend([1]*k + [0]*(1 + i % 2))
        length = len(word)
        y = representative(word)
        if y % 3 == 0:
            y += 2**length
        reserve = isqrt(length)
        n, t = prepend(y, 2**(length+1+reserve))
        trace = orbit(n, t+length)
        assert trace[t] == y and n * 2**reserve <= 2**t
        for d in [1, 3, 10, 20]:
            hits = sum((x+1) % 2**d == 0 for x in trace[t:-1])
            expected = sum(all(word[i:i+d]) for i in range(length-d+1))
            assert hits == expected  # final zero closes the last run


def check_returns():
    pairs = 0
    for n in [1, 27, 55, 155, -1, -5, -17, 2**21-1]:
        states = orbit(n, 60)
        for d in range(1, 11):
            marked = [t for t, x in enumerate(states) if (x+1) % 2**d == 0]
            for i, t in enumerate(marked):
                for v in marked[i+1:]:
                    u, w = (states[t]+1)//2**d, (states[v]+1)//2**d
                    q, rem = affine([x % 2 for x in states[t:v]])
                    factor = 2**(v-t)
                    rhs = rem + factor - 3**q
                    assert rhs == 2**d * (factor*w-3**q*u)
                    assert (factor*w-rhs//2**d) % 3**q == 0
                    assert (3**q*u+rhs//2**d) % factor == 0
                    pairs += 1
    return pairs


def check_sparse():
    # Certificates for H_2(31/50), H_2(3/5) and log_2(3).
    assert 50**1000 < 2**959 * (31**31 * 19**19)**20
    assert 3125**5 > 2**24 * 108**5
    assert 3125**50 < 2**243 * 108**50
    assert 3**80 < 2**127
    scale = Fraction(25, 24)
    alpha = Fraction(243, 250)
    assert max(scale * Fraction(959, 1000),
               Fraction(1, 1024) + alpha*scale*Fraction(31, 50)*Fraction(127, 80),
               alpha*scale*Fraction(47, 80)) < Fraction(999, 1000)
    cases = 0
    for n in list(range(1, 301)) + [2**k-1 for k in range(12, 31)]:
        states, seen = [], set()
        x = n
        while x not in seen:
            states.append(x)
            seen.add(x)
            x = step(x)
            if len(states) == 200:
                break
        for d in range(1, 8):
            for Y in [1, 3, 8, 17, 64, 257]:
                j = (Y-1).bit_length()
                low, high = set(), set()
                selected = 0
                for t in range(len(states)-d-j):
                    x = states[t]
                    if (x+1) % 2**d or x+1 > 2**d * Y:
                        continue
                    selected += 1
                    assert states[t+d]+1 == 3**d * ((x+1)//2**d)
                    word = tuple(y % 2 for y in states[t+d:t+d+j])
                    if 50*sum(word) > 31*j:
                        high.add(word)
                    else:
                        target = states[t+d+j]
                        assert target <= 3**(d+(31*j)//50) + Fraction(3, 2)**j
                        low.add(target)
                assert selected == len(high) + len(low)
                assert len(high) <= sum(comb(j, q) for q in range(j+1) if 50*q > 31*j)
                cases += 1
    return cases


def check_height_flux():
    # Integral of an interval indicator against the signed log edge length
    # equals the log ratio of clipped endpoints. Compare the products exactly.
    cases = 0
    for n in [1, 5, 27, 97, 2**61-1]:
        states = orbit(n, 128)
        correction = Fraction(1)
        for i, (x, y) in enumerate(zip(states, states[1:]), 1):
            if x % 2:
                correction *= Fraction(3*x+1, 3*x)
            q = sum(v % 2 for v in states[:i])
            assert Fraction(y*2**i, n*3**q) == correction
        for lo, hi in [(1, 2), (3, 17), (8, 256), (10**6, 10**12)]:
            clipped = [min(hi, max(x, lo)) for x in states]
            flux = Fraction(1)
            for x, y in zip(clipped, clipped[1:]):
                flux *= Fraction(y, x)
            assert flux == Fraction(clipped[-1], clipped[0])
            cases += 1
    return cases


if __name__ == "__main__":
    words = check_words()
    check_dense_blocks()
    check_schedules()
    print(f"{words} words and stabilized embeddings, 81 dense blocks, "
          f"{check_returns()} return pairs, {check_sparse()} sparse partitions, "
          f"{check_height_flux()} height flux cases passed.")
