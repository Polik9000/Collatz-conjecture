"""Independent checks for SURVIVAL.md. All decisions use integers or fractions."""
from fractions import Fraction as Q
from collections import Counter

if not __debug__:
    raise RuntimeError("Enable assertions")


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def odd(x):
    v = 3*x+1
    return v // (v & -v)


def peak(x):
    return (3*x+1) % 4 == 0 and (3*x+1) % 16 != 0


def negative_cost():
    # Explore the signed graph on negative integers. Collapse paths at a
    # known endpoint, with exact odd count and length to the FIRST -5.
    known = {-5: (0, 0)}
    weights = (0, Q(3, 4), 3)
    bins = Counter()
    for b in range(1, 2001, 2):
        v, path, seen = -b, [], set()
        while v not in known and v not in seen:
            path.append(v)
            seen.add(v)
            v = step(v)
        tail = known.get(v)
        for x in reversed(path):
            if tail is not None:
                length, ones = tail
                tail = length+1, ones+(x & 1)
            known[x] = tail
        if b == 5 or tail is None:
            continue
        length, ones = tail
        assert b >= 7 and 2*length >= 3*ones
        if ones % 2:
            continue
        d = length-3*ones//2
        assert d >= 1 and 5*(1 << d) >= b
        bins[-b % 3, d] += 1
    loss = sum(weights[j]*Q(count, 4**d) for (j, d), count in bins.items())
    rest = Q(1, 4)-loss-Q(75, 4000)
    assert loss == Q(894465, 4194304) and rest > Q(1, 64)
    print("first-hit bins (class, d), multiplicity", sorted(bins.items()))
    print("loss", loss, "retained >=", rest)
    assert Q(21, 20)**2 < Q(9, 8)
    # Strict inequalities for source count and for target contraction.
    assert 3**6309 < 2**10000
    assert 10000**10000 < 2**9500 * 6309**6309 * 3691**3691
    assert 3**5 < 2**8 and 9**5 < 2*8**5
    assert (1+Q(1,300)) - (1-Q(8,5)*Q(57,100))*Q(19,20) < Q(19,20)
    assert 100**100 < 2**99 * 57**57 * 43**43
    print("source entropy < 19/20, target entropy < 99/100")


def short_words():
    # Every binary competitor, not just paths of a bounded inverse tree.
    # Check its cut by tracking the signed preimage and the two slopes.
    counts = Counter()
    for k in range(1, 17):
        for code in range(1, 1 << k, 2):  # time 0 is the low bit
            q = code.bit_count()
            for r in range(1, 5):
                if 3**q * 8**r < 2**k * 9**r:
                    continue
                x, a, t = -5, 0, 0
                while a < 2*r and t < k:
                    bit = (code >> (k-1-t)) & 1
                    if bit and (2*x-1) % 3:
                        break
                    x = (2*x-1)//3 if bit else 2*x
                    t += 1
                    a += bit
                else:
                    if t == k:
                        assert x == -5 and k == 3*r and q == 2*r
                        counts['same'] += 1
                        continue
                    d = t-3*r
                    assert x & 1 and d >= 0 and 5*(1 << d) >= -x
                    assert 3**(q-a) > 2**(k-t+d)
                    # First strict crossing in reverse order.
                    g = 1
                    for j in range(1, k-t+1):
                        if (code >> (k-t-j)) & 1:
                            g *= 3
                        if g > 2**(j+d):
                            assert 2*g <= 3*2**(k-3*r)
                            break
                    else:
                        raise AssertionError(code)
                    counts['other' if d else 'principal'] += 1
                    continue
                counts['illegal'] += 1
    print("reverse cuts k<=16, r=1..4", dict(counts))
    assert min(counts[name] for name in ('same','other','principal','illegal')) > 0


def windows():
    # All smaller positive starts, followed to the known cycle or a marked
    # tail. No depth cap. Count protected y and compare with P order.
    seen, seen_p = set(), set()
    rows = Counter()
    for y in range(1, 1 << 17):
        if y >= 1 << 10 and y % 3 == 1:
            for r in (2, 3, 4, 5):
                if (y+5) % 8**r:
                    continue
                p = (4*y-1)//3
                assert peak(p) and odd(p) == y
                z = y
                for _ in range(3*r):
                    z = step(z)
                assert z+5 == 9**r*((y+5)//8**r)
                rows[r, 'all'] += 1
                if z in seen:
                    continue
                rows[r, 'protected'] += 1
                # P-sources below p have first image < y. Check time zero
                # separately and include the right endpoint of W_(r-1).
                v = y
                for j in range(2*r-1):
                    assert v not in seen
                    assert not (v < p and peak(v))
                    assert (3*v+1) % 4 == (2 if j % 2 == 0 else 0)
                    v = odd(v)
                assert (p, r) not in seen_p
                seen_p.add((p, r))
        x = y
        while x not in seen:
            seen.add(x)
            x = step(x)
    print("1024 <= y < 131072", sorted(rows.items()))
    assert rows[2, 'protected'] > 0


if __name__ == "__main__":
    negative_cost()
    short_words()
    windows()
