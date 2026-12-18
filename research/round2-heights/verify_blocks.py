"""Exact finite checks for D1-D5. No finite test of the Subspace threshold."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import product
from math import lcm, prod

if not __debug__:
    raise RuntimeError("Run without -O")


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def word(x, length):
    result = []
    for _ in range(length):
        result.append(x % 2)
        x = step(x)
    return tuple(result), x


def numerator(bits):
    r = 0
    for i, bit in enumerate(bits):
        if bit:
            r = 3*r + 2**i
    return r


def entropy_below(p, level):
    # Check H_2(p) < level for rational p and level.
    a, n = p.numerator, p.denominator
    b = n-a
    u, v = level.numerator, level.denominator
    return n**(n*v) < (a**a*b**b)**v * 2**(n*u)


def constants():
    # c, lambda, beta and L. H_2 decreases past 1/2.
    assert 3**6309 < 2**10000 and 3**631 > 2**1000
    assert 3**200 < 2**317
    assert entropy_below(Q(6309, 10000), Q(95, 100))
    assert 6309**100 > 2**77 * 3691**100
    assert 631**100 < 2**78 * 369**100
    # ln 2 by 2 atanh(1/3), with a geometric remainder.
    lo = 2*sum(Q(1, (2*i+1)*3**(2*i+1)) for i in range(6))
    hi = lo + 2*Q(1, 13*3**13)*Q(9, 8)
    assert Q(".693") < lo and Q("2.88") < 2/hi < 2/lo < Q("2.89")
    d = Q(".262")
    assert 4*(1+2*d+3*d*d) < 7
    assert 1-d**4-Q(".95") > Q(".04528")
    z = Q(".0065")
    assert 2*Q(1, 400)/Q(".77") < z
    assert 4+14/Q("2.88") < Q("8.87")
    assert Q("1.585")-Q(".77")+8*d**3 < Q(".96")
    assert Q("1.585")-(7*Q(".693")/2-1)*Q(".77") < Q(".5")
    assert Q(".96")+2*(Q("2.89")+7)*z < Q("1.09")
    upper = Q("8.87")/400+z/2+Q("1.09")**2/(4*(3*Q("2.88")+7))
    assert upper < Q(".0445") < Q(".04528")
    # D6: fixed linear barrier, both signs of a and z.
    assert 3**100 > 2**158
    assert Q("1.58")-(7/Q("2.88")-1)*Q(".78") > 0
    assert Q(".0445")+(3*Q("1.585")+2*Q(".78"))/10000 < Q(".04528")
    assert Q("1.58")*20000/10000 > 3
    assert Q(".585")*3 < 2-Q("1.585")/10000
    print("D5-6: exact upper bound", upper, "and linear barrier pass")


def finite_pairs():
    """Forward computations on translated intervals, including both carries."""
    total = recover = compare = two = equal_image = 0
    for m in range(1, 7):
        M = 2**m
        for offset in (0, 3*M+2, 10**32+7):
            groups = defaultdict(list)
            for x in range(offset+1, offset+M*M+1):
                A, v = word(x, m)
                B, y = word(v, m)
                r, s = sum(A), sum(B)
                assert M*M*y == 3**(r+s)*x+3**s*numerator(A)+M*numerator(B)
                groups[r, s].append((A, B, x, y))
            for (r, s), rows in groups.items():
                by_B = defaultdict(list)
                by_AY = {}
                reference = {}
                options = defaultdict(set)
                for A, B, x, y in rows:
                    by_B[B].append((A, x, y))
                    earlier = by_AY.setdefault((A, y % M), (B, x, y))
                    B0, x0, y0 = earlier
                    if x0 != x:
                        assert (x-x0) % M == 0
                        u, v = (y-y0)//M, (x-x0)//M
                        assert numerator(B)-numerator(B0) == M*M*u-3**(r+s)*v != 0
                        recover += 1
                for pairs in by_B.values():
                    for (A, x, y), (Ap, xp, yp) in product(pairs, repeat=2):
                        delta = numerator(A)-numerator(Ap)
                        dx, dy = x-xp, y-yp
                        assert M*M*dy == 3**(r+s)*dx+3**s*delta and dy % 3**s == 0
                        assert dx % (M*M) == -delta*pow(3, -r, M*M) % (M*M)
                        options[A, Ap].add(dy % M)
                        d0, u0, v0 = reference.setdefault(dy % M, (delta, dy, dx))
                        assert (dy-u0) % (M*3**s) == 0
                        u, v = (dy-u0)//(M*3**s), dx-v0
                        assert delta-d0 == M**3*u-3**r*v
                        if 3**(r+s) >= M*M:
                            assert M*abs(u) <= 4*3**r and abs(v) <= 2*M*M
                        total += 1
                        compare += delta != d0
                        equal_image += dy == 0 and dx != 0
                assert all(len(val) <= 2 for val in options.values())
                two += sum(len(val) == 2 for val in options.values())
    assert recover and compare and two and equal_image
    print("D3-4: pairs, differing deltas, B collisions, two carries, equal images",
          total, compare, recover, two, equal_image)


def triangular():
    # The current numerator bit can be complemented, even at fixed weight.
    forced = {}
    complements = set()
    for m in range(1, 11):
        for w in product((0, 1), repeat=m):
            r = sum(w)
            R = numerator(w)
            assert R <= 3**m-2**m
            x = (-R*pow(3, -r, 2**m)-1) % 2**m+1
            assert word(x, m)[0] == w
            for i, bit in enumerate(w):
                flip = bit ^ ((R >> i) & 1)
                assert forced.setdefault((m, r, w[:i]), flip) == flip
                complements.add(flip)
    assert complements == {0, 1}
    print("D2: triangular contexts", len(forced))


def dependent_pairs():
    """Exact (12)-(13) before the asymptotic error estimates in (9)."""
    tested = dependent = failed_shortcuts = 0
    for m in range(2, 5):
        M = 2**m
        for offset, select in product((0, 7, 10**32+7), (False, True)):
            groups = defaultdict(lambda: defaultdict(list))
            for x in range(offset+1, offset+M*M+1):
                a, v = word(x, m)
                b, y = word(v, m)
                if select and (y % 3 == x % 3 or x % 7 == 1):
                    continue
                groups[sum(a), sum(b)][b].append((a, y % M))
            for (r, s), by_b in groups.items():
                # P(A,B) uniform, A'|B a fresh copy. A common denominator
                # makes all entropies comparable by integer products.
                multiple = lcm(*(len(g) for g in by_b.values()))
                data = []
                for b, group in by_b.items():
                    for (a, y), (ap, yp) in product(group, repeat=2):
                        record = dict(A=a, P=ap, B=b, Y=y, Z=yp, D=(y-yp) % M,
                                      R=numerator(a)-numerator(ap))
                        data.append((record, multiple//len(group)))
                size = sum(w for _, w in data)

                def exp_h(fields):
                    # Return 2^(size * H(fields)), exactly.
                    counts = Counter()
                    for row, w in data:
                        counts[tuple(row[k] for k in fields)] += w
                    return Q(size**size, prod(n**n for n in counts.values()))

                def cond(fields, known):
                    return exp_h(fields+known)/exp_h(known)

                assert exp_h("Y") == exp_h("Z")
                dependent += exp_h("AB") < exp_h("A")*exp_h("B")
                assert cond("B", "AP") >= exp_h("AB")**2/(exp_h("B")*exp_h("A")**2)
                assert cond("D", "AP") <= 2**size
                shortcut_fails = cond("Y", "D") < cond("Y", "AP")
                failed_shortcuts += shortcut_fails
                if (m, offset, select, r, s) == (3, 0, False, 1, 1):
                    assert size == 27 and shortcut_fails
                    assert cond("Y", "AP")/cond("Y", "D") == Q(136048896, 9765625)
                assert exp_h("Y")**2 >= exp_h("YZ") == exp_h("DY")
                assert exp_h("DY") >= (exp_h("R")*cond("B", "AP")
                                      / (cond("R", "D")*cond("B", "YAP")*2**size))
                tested += 1
    assert dependent and failed_shortcuts
    print("D4: laws, dependent laws, invalid shortcuts", tested, dependent, failed_shortcuts)


def joint_labels():
    # Finite check of the decomposition at a common time, including
    # collisions of integer endpoints with different odd-count labels.
    tests = collisions = 0
    for width, offset in product((4, 16, 64, 256), (0, 57, 10**20+37)):
        domain = range(offset+1, offset+width+1)
        for t in (3, 8, 15):
            outcomes = {(y, sum(bits)) for x in domain for bits, y in (word(x, t),)}
            collisions += len({y for y, _ in outcomes}) < len(outcomes)
            for i in range(t+1):
                parts = defaultdict(set)
                for x in domain:
                    bits, mid = word(x, i)
                    parts[sum(bits)].add(mid)
                represented = set()
                for q, mids in parts.items():
                    assert (max(mids)-min(mids))*2**i <= 3**q*width+3**i-2**i
                    for y in mids:
                        bits, end = word(y, t-i)
                        represented.add((end, q+sum(bits)))
                assert outcomes == represented
                tests += 1
    assert collisions
    print("D6: time cuts, cases requiring odd-count labels", tests, collisions)


if __name__ == "__main__":
    constants()
    triangular()
    finite_pairs()
    dependent_pairs()
    joint_labels()
