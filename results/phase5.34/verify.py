"""Exact finite tests for first-entry flux. No asymptotic analytic input is assumed."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from math import isqrt
from pathlib import Path
from runpy import run_path

previous = run_path(str(Path(__file__).resolve().parents[1] / "phase5.33/verify.py"))
orbit, leaves, product = (previous[k] for k in ("orbit", "leaves", "weight"))


def scale(y, n, s):
    return Q(y << s, 3**n)


def entry(path, index):
    return next((index[x], k) for k, x in enumerate(path) if x in index)


def fresh(spine, i, n, s):
    if n < 0 or s < n:
        return set()
    index = {x: j for j, x in enumerate(spine)}
    return {q for q in leaves(spine[i], n, s)
            if entry(orbit(q, n)[0], index) == (i, n)}


def unit_sides(y, excluded):
    sides = []
    for e in range(1, 7):
        num = (y << e) - 1
        if num % 3 == 0 and num % 9 and num // 3 != excluded:
            sides.append((num // 3, e))
    return sides


def check_bins(spine):
    index = {x: j for j, x in enumerate(spine)}
    sums = [sum(orbit(spine[0], j)[1]) for j in range(len(spine))]
    products = [product(spine[:j + 1]) for j in range(len(spine))]
    forward = defaultdict(set)
    # Independent exhaustive enumeration for every tested bin of scale <= 2048.
    for q in range(1, 2049, 2):
        path, word = orbit(q, 4)
        for n, x in enumerate(path):
            if x in index:
                forward[index[x], n, sum(word[:n])].add(q)
    occupied = nonunit = 0
    for i, y in enumerate(spine):
        for n in range(5):
            for s in range(n, 2*n + 8):
                X = scale(y, n, s)
                if X > 2048:
                    continue
                qs = set(leaves(y, n, s))
                assert qs == forward[i, n, s]
                pieces = set()
                mass = Q(0)
                for j in range(max(0, i-n), i+1):
                    m, b = n-i+j, s-sums[i]+sums[j]
                    fs = fresh(spine, j, m, b)
                    assert not pieces & fs
                    pieces.update(fs)
                    if fs:
                        mass += len(fs)/scale(spine[j], m, b)*products[i]/products[j]
                assert qs == pieces and mass == len(qs)/X
                f = fresh(spine, i, n, s)
                if i and n:
                    e = sums[i]-sums[i-1]
                    old = set(leaves(spine[i-1], n-1, s-e)) if s >= e else set()
                    assert old == qs-f
                    assert mass == len(f)/X + len(old)/X
                    if s >= e:
                        assert len(old)/X/products[i] == (
                            len(old)/scale(spine[i-1], n-1, s-e)/products[i-1])
                    for v, a in unit_sides(y, spine[i-1]):
                        if s < a:
                            continue
                        sub = set(leaves(v, n-1, s-a))
                        assert sub <= f
                        assert len(sub)/X == Q(3*v, 3*v+1)*len(sub)/scale(v, n-1, s-a)
                        for t in range(n):
                            paths = Counter(orbit(q, t)[0][-1] for q in sub)
                            for z, count in paths.items():
                                suffix_sum = sum(orbit(z, n-1-t)[1])
                                assert count == len(leaves(z, t, s-a-suffix_sum))
                            residues = Counter()
                            for z, count in paths.items():
                                residues[z % 9] += count
                            assert sum(v*v for v in residues.values()) >= sum(
                                v*v for v in paths.values())
                for q in qs:
                    path, word = orbit(q, n)
                    j, m = entry(path, index)
                    assert q/X == product(path) == product(path[:m+1])*products[i]/products[j]
                    if j < i:
                        assert q/X <= products[i]/products[j]
                occupied += bool(f)
                nonunit += sum(q % 3 == 0 for q in f)
    assert occupied and nonunit
    return occupied


@lru_cache(None)
def rho(y, depth):
    if depth == 0:
        return Q(1)
    period = 2*3**(depth-1)
    factor = 1/(1-Q(1, 2**period))
    return sum(Q(3, 2**e)*factor*rho((((y << e)-1)//3) % 3**(depth-1), depth-1)
               for e in range(1, period+1) if ((y << e)-1) % 3 == 0)


def marginal(spine):
    for i in range(1, len(spine)):
        x, y = spine[i-1:i+1]
        a = orbit(x, 1)[1][0]
        for n in range(1, 4):
            period = 2*3**(n-1)
            side = Q(0)
            for e in range(1, period+1):
                num = (y << e)-1
                if num % 3:
                    continue
                # Sum the complete geometric progression, omitting only the true edge.
                coeff = Q(1, 2**e)/(1-Q(1, 2**period))
                if (a-e) % period == 0:
                    coeff -= Q(1, 2**a)
                side += 3*coeff*rho((num//3) % 3**(n-1), n-1)/y
            assert rho(y, n)/y == side + Q(3*x, 3*x+1)*rho(x, n-1)/x


def common_scale(spine, X, width=Q(1)):
    upper = (1+width)*X
    by_site = defaultdict(set)
    dyadic = defaultdict(Counter)
    ratios = {}
    count = 0
    mass = Q(0)
    for i, y in enumerate(spine[1:], 1):
        for n in range(1, 10):
            s = 0
            while scale(y, n, s) < X:
                s += 1
            ceiling = scale(y, n, s)
            if ceiling >= upper or (s-2*n)**2 > 4*n:
                continue
            fs = fresh(spine, i, n, s)
            if not fs:
                continue
            assert not fs & by_site[i]
            by_site[i].update(fs)
            count += len(fs)
            mass += len(fs)/ceiling
            for q in fs:
                path = orbit(q, n)[0]
                ratio = product(path)
                assert ratio == q/ceiling
                ratios[i] = min(ratios.get(i, Q(1)), ratio)
                hist = Counter(v.bit_length()-1 for v in path[:-1])
                dyadic[i] |= hist
                assert 1-ratio <= sum(Q(k, 3*(1 << j)) for j, k in hist.items())
                if n > 1:
                    # All intermediate representatives also obey prefix/suffix bounds.
                    mid = n//2
                    z = path[mid]
                    suffix_total = sum(orbit(z, n-mid)[1])
                    Z = scale(y, n-mid, suffix_total)
                    assert ratio <= z/Z <= 1
                    P = scale(z, mid, s-suffix_total)
                    assert ratio <= q/P <= 1
    all_q = set.union(set(), *by_site.values())
    assert count == len(all_q)
    if width == 1:
        assert len(by_site) >= 2
    if not count:
        return 0
    assert count/upper <= mass <= Q(count, X)
    lo = min(ratios.values())*X
    assert min(all_q) >= lo and max(all_q) < upper
    assert count <= sum(lo <= q < upper for q in range(1, 2*X, 2))
    for j in set().union(*(h.keys() for h in dyadic.values())):
        assert sum(h[j] for h in dyadic.values()) <= 2**j
    return count


def adversarial():
    # A positive old source is seen repeatedly, while each new site's budget is summable.
    gain = sum(Q(1, 2**i) for i in range(1, 41))
    assert gain == 1-Q(1, 2**40)
    path, _ = orbit(27, 20)
    weights = [product(path[:i+1])/27 for i in range(21)]
    assert sum(weights) >= 21*weights[-1] > weights[0]
    assert all(w/product(path[:i+1]) == Q(1, 27) for i, w in enumerate(weights))
    assert path[1]*weights[1] != path[0]*weights[0]
    for k in range(3, 12):
        assert orbit(2**k-1, k-1)[1] == [1]*(k-1)
        # sqrt(n) bins each requiring 1/sqrt(n) of a site gain.
        n = k*k
        assert sum(Q(1, k*2**k) for _ in range(k)) == Q(1, 2**k)
        assert n < 2**n  # fixed-site onset 2**i is missed at the moving site i=n.
    # Explicit model recurrence on one depth diagonal. Shift old totals by one.
    row = Counter({8: Q(1, 4)})
    reference = row[8]
    last_nonzero = None
    for i in range(1, 51):
        n = 4+i
        row = Counter({b+1: w for b, w in row.items()})
        radius = isqrt(n)
        fresh_bin = Q(1, 2**(i+2)*(2*radius+1))
        for b in range(2*n-radius, 2*n+radius+1):
            row[b] += fresh_bin
        if row[8+i] > reference:
            last_nonzero = i
        assert row[8+i] >= reference
        assert sum(row.values()) == Q(1, 4)+sum(Q(1, 2**(j+2)) for j in range(1, i+1))
        reference = row[8+i]
    assert last_nonzero == 2
    assert orbit(1, 4)[0] == [1]*5
    assert product([1]*5) == Q(3, 4)**4
    for y in range(1, 300, 2):
        if y % 3:
            for v, _ in unit_sides(y, None):
                assert unit_sides(y, v)
                assert all(orbit(w, 1) == ([w, y], [e]) for w, e in unit_sides(y, v))


if __name__ == "__main__":
    spines = [(13, 5), tuple(orbit(27, 7)[0])]
    occupied = sum(check_bins(spine) for spine in spines)
    for spine in spines:
        marginal(spine)
    counts = [common_scale(spines[1], X) for X in (128, 256, 512)]
    for X, full in zip((128, 256, 512), counts):
        thin = [common_scale(spines[1], X, Q(1, d)) for d in (8, 4, 2)]
        assert 0 < thin[0] <= thin[1] <= thin[2] <= full
    adversarial()
    print(f"{occupied} occupied fresh bins; exact marginal fans; common-scale counts {counts}")
