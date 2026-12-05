"""Exact finite checks for the two endpoints of a full-length wave."""

from collections import Counter
from itertools import product

from collatz_research.core import v2
from collatz_research.parity_words import iterate_shortcut


def junction(mu):
    """Return original full length, following even length and next odd input."""
    k = v2(mu + 1)
    if k < 2:
        raise ValueError("the input must start a run of at least two odd inputs")
    even = 3**k * ((mu + 1) >> k) - 1
    g = v2(even)
    return k, g, even >> g


def prefix_edges(n, horizon):
    """Full junctions from a distinct prefix, including the last crossing."""
    seen = set()
    edges = []
    x = n
    previous_even = True
    for a in range(horizon):
        if x in seen:
            raise ValueError("repeated input inside the prefix")
        seen.add(x)
        if previous_even and x % 4 == 3:
            k, g, nu = junction(x)
            edges.append((a, x, k, g, nu))
        previous_even = x % 2 == 0
        x = iterate_shortcut(x, 1)
    return edges


def outside(x, pool):
    for p in pool:
        while x % p == 0:
            x //= p
    return x


def check_prefix(n, horizon):
    edges = prefix_edges(n, horizon)
    bound = 4 * (horizon + n.bit_length() + 1)
    arrivals = Counter()
    cells = set()
    pool = (3, 5, 7)
    for a, mu, k, g, nu in edges:
        assert a + k + g < bound
        assert iterate_shortcut(mu, k + g) == nu
        assert 2**g * nu + 1 == 3**k * ((mu + 1) >> k)
        assert nu % 3 and nu % 2
        arrivals[nu] += 1
        b = outside(nu, pool)
        u = nu // b
        if b < 3**k:
            assert b == -pow(2**g * u, -1, 3**k) % 3**k
            cell = (u, g, k)
            # Only the last destination can repeat an earlier value.
            if a + k + g < horizon:
                assert cell not in cells
            cells.add(cell)
    assert sum(count - 1 for count in arrivals.values()) <= 1
    assert sum(g for _, _, _, g, _ in edges) < bound
    return len(edges)


def verify():
    count = prefixes = 0
    for n in range(1, 257):
        for horizon in (2, 4, 8, 16, 32):
            # Independently determine whether the inputs are distinct.
            values = [iterate_shortcut(n, i) for i in range(horizon)]
            if len(set(values)) == horizon:
                count += check_prefix(n, horizon)
                prefixes += 1
    cells = 0
    for u, g, k in product((1, 5, 7, 25, 35), range(1, 7), range(2, 6)):
        modulus = 3**k
        hits = [b for b in range(1, modulus) if (2**g*u*b + 1) % modulus == 0]
        assert hits == [-pow(2**g*u, -1, modulus) % modulus]
        cells += 1
    return prefixes, count, cells


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    print("%d distinct prefixes, %d wave observations, %d ternary cells" % verify())
