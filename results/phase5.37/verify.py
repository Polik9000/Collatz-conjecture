"""Exact bounded-lag cylinders on an initial exponent-one run."""
from fractions import Fraction


def step(x):
    y = 3*x + 1
    return y // (y & -y)


def forward(x, length):
    for _ in range(length):
        x = step(x)
    return x


def rules(limit):
    # Reverse the incoming word. While shadowing -1, keep its magnitude q.
    def finish(i, d, j, excess, q, word):
        if j == d:
            p = 2**(d + excess)
            modulus = 3**d
            residue = (q * pow(p, -1, modulus) - 1) % modulus
            yield i, d, p, q, residue, word
            return
        for b in range(1, d - excess + 1):
            yield from finish(i, d, j+1, excess+b-1, 2**b*q + 3**j,
                              word + (b,))

    def shadow(i, d, j, excess, q, word):
        if j == i:
            yield from finish(i, d, 0, excess, q, word)
            return
        for b in range(3 if j == 0 else 1, d - excess + 1):
            numerator = 2**b*q + 1
            if numerator % 3 == 0:
                yield from shadow(i, d, j+1, excess+b-1, numerator//3,
                                  word + (b,))

    for d in range(1, limit+1):
        yield from finish(0, d, 0, 0, 1, ())
        i = 1
        while 3 * 9**(i-1) <= 2**(d-1) * 7**(i-1):
            yield from shadow(i, d, 0, 0, 1, ())
            i += 1


def census(limit):
    modulus = 3**limit
    found = set()
    cutoff = 1
    count = 0
    for i, d, p, q, r, word in rules(limit):
        count += 1
        den = 3**d
        if p > den:
            cutoff = max(cutoff, (q-p)//(p-den))
        else:
            cutoff = max(cutoff, (p-q)//(den-p))
            found.update(range(r, modulus, den))
        # One positive binary/ternary lift per rule, replay both sides.
        binary = 2**(i+1)
        n = r + den * ((-1-r)*pow(den, -1, binary) % binary)
        n += binary*den*(1+q//(binary*den))
        m, rem = divmod(p*(n+1)-q, den)
        assert rem == 0 and m > 0 and m % 2
        y = m
        for b in reversed(word):
            assert (3*y+1) & -(3*y+1) == 2**b
            y = step(y)
        assert y == forward(n, i)
    print(limit, count, len(found), modulus, cutoff, 'zero covered:', 0 in found)
    return found, cutoff


def check_progressions():
    for t in (*range(100), 10**80):
        for n, m, word in (
            (324*t+283, 256*t+223, (1, 1, 1, 1, 3)),
            (2916*t+1731, 2048*t+1215, (1, 1, 1, 1, 1, 2, 3)),
        ):
            assert 0 < m < n < step(n)
            y = m
            for b in word:
                assert 3*y+1 == (1 << b)*step(y)
                y = step(y)
            assert y == step(n)
    # Sum h*r^h from h=3, with r=1/27.
    r = Fraction(1, 27)
    assert 2187*r**3*(3-2*r)/(1-r)**2 < Fraction(36, 100)


def check_obstruction():
    # Build small incoming orbits by forward evaluation alone.
    earliest = {}
    for n in range(1, 2000, 2):
        limit, quotient = 0, n
        while quotient % 3 == 0:
            limit += 1
            quotient //= 3
        i, y = 0, n
        while True:
            if y in earliest:
                assert earliest[y] - i > limit
            if 2*step(y) != 3*y+1:
                break
            i, y = i+1, step(y)
        y = n
        for k in range(20):
            earliest[y] = min(k, earliest.get(y, k))
            y = step(y)
    assert step(1) == 1


def check_exits():
    for s in range(2, 12):
        for depth in (1, 4, 8):
            ternary = 3**depth
            for drop in (False, True):
                horizon = 13
                binary = 2**(2*s+1 if drop else horizon+2)
                rhs = 1 + binary//2 if drop else -1
                u = rhs*pow(3**s, -1, binary) % binary
                u += binary * ((pow(2**s, -1, ternary)-u)
                               *pow(binary, -1, ternary) % ternary)
                n = 2**s*u-1
                y = forward(n, s)
                assert n % ternary == 0 and (y < n) == drop
                if not drop:
                    assert y % 3 == 1
                    assert (forward(y, horizon)+1)*2**horizon == (y+1)*3**horizon


if __name__ == '__main__':
    check_progressions()
    check_obstruction()
    check_exits()
    for limit, expected in enumerate((1, 4, 12, 37, 111, 337, 1028), 1):
        residues, cutoff = census(limit)
        assert len(residues) == expected and 0 not in residues
