"""Integer and rational checks for SURVIVAL.md. Python 3.10+, no dependencies.
The signed graph here is the magnitude graph for negative T-inputs.
There is no time cutoff in the test for a first hit of 5.
"""
from fractions import Fraction as F


def first_hit(b):
    x = b
    seen = set()
    k = a = 0
    while x != 5:
        if x in seen:
            return None
        seen.add(x)
        a += x % 2
        x = (3*x - 1)//2 if x % 2 else x//2
        k += 1
    return k, a


def check_windows():
    # Independent finite check of the change of order and the zero-clock case.
    # The theorem about arbitrarily late arrivals is analytic.
    def step(n):
        return (3*n + 1)//2 if n % 2 else n//2

    def valuation(n):
        return (n & -n).bit_length() - 1

    def odd_step(n):
        v = 3*n + 1
        return v >> valuation(v)

    for j in range(1, 17):
        r = j + 1
        for h in range(1, 8):
            y = 8**r * (3*h) - 5
            assert y % 3 == 1
            p = (4*y - 1)//3
            assert p % 2 and valuation(3*p + 1) == 2 and odd_step(p) == y
            t = y
            states = []
            for block in range(r):
                assert t % 8 == 3
                u = step(t)
                assert valuation(3*t + 1) == 1 and odd_step(t) == u > p
                assert valuation(3*u + 1) >= 2
                states.extend([t, u])
                t = step(step(u))
                # Final parity after the extra block is unconstrained.
                if block < j:
                    assert t == odd_step(u)
            assert t == 9**r * (3*h) - 5
            assert all(v >= p or valuation(3*v + 1) not in (2, 3)
                       for v in states[:2*j+1])
    print("Window and zero-clock checks passed for 112 examples.")


def check():
    if not __debug__:
        raise SystemExit("Run without -O")
    check_windows()
    assert first_hit(1) is None and first_hit(3) is None
    assert first_hit(5) == (0, 0) and first_hit(7) == (2, 1)
    assert F(21, 20)**2 < F(9, 8)
    w = (F(0), F(3, 4), F(3))
    loss = F(0)
    histogram = {}
    for b in range(7, 2001, 2):
        hit = first_hit(b)
        if hit is None:
            continue
        k, a = hit
        if a % 2:
            continue
        d = k - 3*(a//2)
        assert d >= 1 and b <= 5*2**d
        j = (-b) % 3
        loss += w[j] / 4**d
        histogram[d, j] = histogram.get((d, j), 0) + 1
    assert loss == sum(count*w[j]/4**d for (d, j), count in histogram.items())
    assert loss == F(894465, 4194304)
    tail = F(75, 4000)
    retained = 1 - F(3, 4) - loss - tail
    assert retained > F(1, 64)
    print("Nonprincipal loss through 1999:", loss)
    print("Remaining loss at most:", tail, "retained at least:", retained)
    # Exponents for windows growing with L.
    assert 3**61 < 2**97
    assert 100**100 < 2**97 * 61**61 * 39**39
    assert F(9, 8)**5 < 2
    assert 3**5 < 2**8
    assert F(4, 5) + F(3, 256) < 1
    assert 1 + F(1, 1280) - F(3, 200) < 1 - F(3, 256)
    print("Entropy, gain and counting inequalities passed.")


if __name__ == "__main__":
    check()
