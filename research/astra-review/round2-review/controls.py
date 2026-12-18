"""Small independent falsification tests for Q, standard library, Python >= 3.10.
Run without -O. No claims about asymptotic thresholds.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import lcm, prod

if not __debug__:
    raise RuntimeError("Run without -O")


def val(x, p=2):
    assert x
    e = 0
    while x % p == 0:
        x //= p
        e += 1
    return e


def T(x):
    return (3*x+1)//2 if x % 2 else x//2


def U(x):
    assert x % 2
    return (3*x+1) >> val(3*x+1)


def path(x, length):
    out = [x]
    for _ in range(length):
        out.append(T(out[-1]))
    return out


def affine(word):
    r = 0
    for i, bit in enumerate(word):
        r = 3**bit*r+bit*2**i
    return r


def ref(word):
    return F(affine(word), 2**len(word)-3**sum(word))


def rotations():
    stats = Counter()
    # Period smaller than a piece, or a prescribed longer period.
    for x in range(1, 2049):
        states = path(x, 11)
        bits = [v % 2 for v in states[:-1]]
        for cut in (3, 5, 8):
            cuts = [0, cut, 9, 11]
            parts = [bits[i:j] for i, j in zip(cuts, cuts[1:])]
            for free in (0, 1, 2):
                anchor, ends = [], []
                for i, w in enumerate(parts):
                    if i == free:
                        anchor.append(F(0))
                        ends.append(F(0))
                        assert affine(w) <= 2**(len(w)-sum(w))*(3**sum(w)-2**sum(w))
                        continue
                    p = next(j for j in range(1, len(w)+1) if w[j:] == w[:-j])
                    template = w[:p] if x % 2 else w+[1, 0]
                    anchor.append(ref(template))
                    phase = len(w) % len(template)
                    end = ref(template[phase:]+template[:phase])
                    assert 2**len(w)*end == 3**sum(w)*anchor[-1]+affine(w)
                    ends.append(end)
                anchor.append(F(0))
                P = lcm(*(r.denominator for r in anchor+ends))
                assert P % 2
                if any(states[s] == r for s, r in zip(cuts, anchor)):
                    stats["excluded"] += 1
                    continue
                total = 3**sum(bits)*P*(x-anchor[0])
                for i, w in enumerate(parts):
                    lo, hi = cuts[i:i+2]
                    assert total == 3**sum(bits[lo:])*2**lo*P*(states[lo]-anchor[i]) != 0
                    c = 3**sum(w)*anchor[i]+affine(w)-2**len(w)*anchor[i+1]
                    jump = 3**sum(bits[hi:])*2**lo*P*c
                    assert jump.denominator == 1
                    shift = lo if i == free else hi
                    assert total % 2**shift == jump % 2**shift == 0
                    total += jump
                    stats["prefixes"] += 1
                    if not jump:
                        stats["zero"] += 1
                assert total == 2**11*P*states[-1]
    assert stats["zero"] and stats["excluded"]
    assert ref([1, 0]) == 1 and path(1, 20)[-1] == 1
    assert ref([0, 1]) == 2
    w = [1]+[0]*80+[1]+[0]*75
    assert affine(w) == 3+2**81
    assert sum([1, -1, 2**100]) == 2**100 and sum([1, -1]) == 0
    # Q1: exact exponentials of the maximum suffix excess.
    for length in range(1, 12):
        for w in product((0, 1), repeat=length):
            excess = max(F(3**sum(w[j:]), 2**(length-j)) for j in range(length+1))
            assert affine(w) <= length * 2**length * excess
            assert 1 <= excess <= F(3, 2)**sum(w)
            if w == (1, 0)*(length//2):
                assert excess == 1
    # R2: a full-period shift really must be excluded.
    assert U(1) == 1
    for l in range(1, 50):
        assert val(3*((2**(2*l)-1)//3)+1) == 2*l
    print("R", dict(stats))


def heights():
    # Finite paths count occurrences, with both boundary corrections.
    count = neg = errors = 0
    for x in range(1, 160):
        states = path(x, 13)
        for t in (F(1), F(3, 2), F(9, 2), F(21), F(81), F(239, 2)):
            f = sum(v <= t for v in states)
            ev = sum(v % 2 == 0 and v <= 2*t for v in states)
            od = sum(v % 2 == 1 and 3*v <= 2*t for v in states)
            correction = sum(v % 2 and 3*v <= 2*t < 3*v+1 for v in states)
            naive = ev+od-correction+(x <= t)
            assert f == naive-(T(states[-1]) <= t)
            neg += naive != f
            errors += correction > 0
            count += 1
    assert neg and errors

    # Rational analog of two Bernoulli laws. The ternary marginal is
    # computed by summing the geometric number of trailing zeros exactly.
    p, q = F(5, 7), F(3, 7)
    ternary = {0: F(1)}
    for k in range(1, 4):
        m = 3**k
        order = 2*3**(k-1)
        new = Counter()
        for v, mass in ternary.items():
            for j in range(order):
                y = (3*v+1)*pow(2, -1-j, m) % m
                new[y] += mass*q*(1-q)**j/(1-(1-q)**order)
        projection = Counter()
        for y, mass in new.items():
            projection[y % (m//3)] += mass
        assert projection == ternary and sum(new.values()) == 1
        ternary = new
    assert sum(w for y, w in ternary.items() if y % 3 == 2) == 1/(2-q)
    for k in range(1, 5):
        mod = 2**k*m*5
        target, actual, wrong = Counter(), Counter(), Counter()
        for x in range(2*mod):
            bits = [y % 2 for y in path(x, k+1)[:-1]]
            mass = prod(p if bit else 1-p for bit in bits)*ternary.get(x % m, 0)/5
            target[x % mod] += mass
            actual[T(x) % mod] += mass*(q/p if x % 2 else (1-q)/(1-p))
            wrong[T(x) % mod] += mass
        assert sum(target.values()) == 1 and target == actual and target != wrong
    print("H", count, "finite cuts,", neg, "missing-endpoint failures,",
          errors, "rounding corrections, CRT through", mod)


def meetings():
    # Exact untruncated offset distribution, summing exponent progressions.
    previous = {0: F(1)}
    for m in range(1, 5):
        mod = 3**m
        period = 2*mod//3
        law, projection = Counter(), Counter()
        for prev, w in previous.items():
            for a in range(1, period+1):
                y = (1+3*prev)*pow(2, -a, mod) % mod
                law[y] += w*F(1, 2**a)/(1-F(1, 2**period))
        for y, w in law.items():
            projection[y % (mod//3)] += w
        assert projection == previous and sum(law.values()) == 1
        assert all(y % 3 for y in law)
        assert sum((mod*law[y] for y in range(mod)), F(0)) == mod
        assert sum((mod*law[y] for y in law), F(0))/(2*mod//3) == F(3, 2)
        previous = law
    paths, letters = {}, {}
    for q in range(1, 320, 2):
        vs, aa, w = [q], [], F(1)
        for j in range(1, 10):
            v = vs[-1]
            aa.append(val(3*v+1))
            w *= F(3*v, 3*v+1)
            vs.append(U(v))
            assert w/q == F(3**j, 2**sum(aa)*vs[-1])
            assert F(2**sum(aa)*vs[-1], 3**j) == q/w
        paths[q], letters[q] = vs, aa
    met = 0
    for q, r in product(paths, repeat=2):
        t = next((i for i in range(10) if paths[q][i] == paths[r][i]), None)
        if t:
            assert letters[q][t-1] != letters[r][t-1]
            assert letters[q][t:] == letters[r][t:]
            start = 0
            for i in range(t):
                if letters[q][i] == letters[r][i]:
                    continue
                diff = paths[q][start]-paths[r][start]
                assert diff and diff % 2**sum(letters[q][start:i]) == 0
                assert 2**i <= (max(q, r)+1)*3**start
                start = i+1
            assert start == t
            assert sum(letters[r][:t]) <= r.bit_length()+2*t
            met += 1
    assert paths[1].count(1) == 10 and paths[5].count(5) == 1
    assert paths[5][1] == paths[1][1] == 1 and letters[5][0] != letters[1][0]
    # Abstract delayed layers t=N+1,...,M with q=2t+1, mass 1/q.
    # For N=3m the cut exp(lambda*N)=(4/3)**N counts delayed layers as well.
    for N in (30, 60, 120):
        last = ((4**N // 3**N)-1)//2
        k = (last+1).bit_length()-1
        # Each full dyadic range [2**j,2**(j+1)) weighs at least 1/4.
        assert k >= N//3 and last > N
    print("M", met, "positive first meetings, mod", mod, "full mean 1, unit mean 3/2")


def meeting_graphs():
    # Q3. Exhaust deterministic maps with <= 5 labelled vertices.
    # Use uniform source weights, paths may arrive at different times.
    maps = overlaps = 0
    for n in range(1, 6):
        for successor in product(range(n), repeat=n):
            visits = [set() for _ in successor]
            periodic = set()
            for q in range(n):
                x = q
                while q not in visits[x]:
                    visits[x].add(q)
                    x = successor[x]
                if x == q:
                    periodic.add(q)
            groups = [set(), set(), set()]
            majorant = [0, 0, 0]
            for u, v in product(range(n), repeat=2):
                if u == v or successor[u] != successor[v]:
                    continue
                a, b = u in periodic, v in periodic
                assert not (a and b)
                group = int(a)+2*int(b)
                # Replace a periodic parent's probability by 1, as in Q3a.
                rectangle = set(product(range(n) if a else visits[u],
                                        range(n) if b else visits[v]))
                assert not groups[group].intersection(rectangle)
                groups[group].update(rectangle)
                majorant[group] += len(rectangle)
            assert max(majorant) <= n*n and sum(majorant) <= 3*n*n
            overlaps += bool(groups[1] & groups[2])
            maps += 1
    # Actual rectangles need not be disjoint across the two cyclic classes:
    # 0 <-> 1, 2 -> 0, 3 -> 1. The source pair (2,3) visits (2,1) and (0,3).
    graph = (1, 0, 0, 1)
    assert graph[2] == graph[1] and graph[0] == graph[3]
    assert maps == 3413 and overlaps > 0
    print("Q3", maps, "functional graphs, overlaps after cyclic enlargement", overlaps)


def prime_waves():
    events = Counter()
    for n in range(1, 800):
        seen, prev = set(), {}
        x, i = n, 0
        while x not in seen and i < 80:
            seen.add(x)
            if x % 2 == 0:
                x = T(x)
                i += 1
                continue
            mu, start = x, i
            while x % 2:
                x = T(x)
                i += 1
            k = i-start
            while not x % 2:
                x //= 2
                i += 1
            g, nu = i-start-k, x
            if k < 2:
                continue
            assert k == val(mu+1) and g >= 1
            assert 2**g*nu+1 == 3**k*((mu+1)//2**k)
            assert val(mu**2-1) >= k and val((2**g*nu)**2-1, 3) >= k
            assert nu % 3
            events["waves"] += 1
            events["nu=1"] += nu == 1
            events["strict"] += val(2**g*nu+1, 3) > k
            for side, w, time, base in ((0, mu, start, 2), (1, nu, i, 3)):
                if w == 1:
                    continue
                u = 1
                keep = 1
                for p in (3, 5, 7, 11):
                    power = p**val(w, p)
                    u *= power
                    if power**16 < w:
                        continue
                    keep *= power
                    den = 1
                    while power**(2*den) <= w:
                        den *= 2
                    assert power**den <= w < power**(2*den)
                    key = (side, p, den)
                    if key in prev:
                        t0, w0, pow0 = prev[key]
                        d = time-t0
                        assert d > 0
                        walk = path(w0, d)
                        bits = [v % 2 for v in walk[:-1]]
                        rem = 2**d*w-3**sum(bits)*w0
                        assert walk[-1] == w and rem == affine(bits)
                        assert 0 < rem < 3**d and rem % min(pow0, power) == 0
                        assert power <= 18**d
                        events["same bin"] += 1
                    prev[key] = time, w, power
                if u*u >= w:
                    assert keep**4 >= w
                coeff = u*(2**g if side else 1)
                b = w//u
                assert b % base**k == -pow(coeff, -1, base**k) % base**k
                if b < base**k:
                    assert b == -pow(coeff, -1, base**k) % base**k
    assert all(events[key] for key in ("same bin", "strict", "nu=1"))
    # Forgetting g changes the class already for mu=3, nu=1, g=3.
    assert 2**3 % 9 == 8 and 1 % 9 != 8
    print("P", dict(events))


def survival():
    # Odd-to-odd map of the absolute values on the negative side.
    loss, hit = F(0), 0
    for b in range(7, 2001, 2):
        v, seen, t = b, set(), 0
        while v != 5 and v not in seen:
            seen.add(v)
            e = val(3*v-1)
            v = (3*v-1) >> e
            t += e
        a = len(seen)
        if v == 5 and a % 2 == 0:
            d = t-3*a//2
            assert d > 0 and b <= 5*2**d
            loss += (0, F(3, 4), 3)[-b % 3]*F(1, 4**d)
            hit += 1
    assert loss == F(894465, 4194304)
    left = 1-F(3, 4)-loss-F(75, 4000)
    assert left > F(1, 64)
    assert (1-F(3, 2048))/192-F(1, 1024) > F(1, 384)
    assert 3**6309 < 2**10000
    # c < 0.631 and entropy decreases to the right of 1/2.
    assert 3**631 > 2**1000
    assert 1000**1000 > 2**949 * 631**631 * 369**369
    assert 10000**10000 < 2**9500 * 6309**6309 * 3691**3691
    assert F(9, 8)**5 < 2 < F(9, 8)**6
    assert F(9, 8)**25 > 2**4
    assert F(63, 100)*F(1, 100)*F(4, 25)-F(37, 100)*F(1, 1000) > F(1, 2000)
    assert F(1)+F(17, 5000) < F(1088, 1000)*F(949, 1000)

    def legal(y, bits):
        for bit in bits:
            if bit:
                if (2*y-1) % 3:
                    return False
                y = (2*y-1)//3
            else:
                y *= 2
        return True

    cases = 0
    for h in range(1, 9):
        for word in product((0, 1), repeat=h):
            Q = 3**sum(word)
            ok = [v for v in range(Q) if legal(v, word)]
            assert len(ok) == 1
            y = ok[0]
            assert legal(y+Q, word)
            if Q > 1:
                assert not legal(y+Q//3, word)
            cases += 1
    for d in range(4):
        cost = [F(0)]*3
        for h in range(1, 13):
            for word in product((0, 1), repeat=h):
                a = sum(word)
                if 3**a <= 2**(h+d):
                    continue
                if any(3**sum(word[:i]) > 2**(i+d) for i in range(1, h)):
                    continue
                assert 2*3**a <= 3*2**(h+d)
                need = 2*pow(2, -word.index(1), 3) % 3
                cost[need] += F(1, 3**(a-1))
        assert all(c*4**d <= cap for c, cap in zip(cost, (0, F(3, 4), 3)))
    for r in range(2, 8):
        for v in range(3, 48, 3):
            y = 8**r*v-5
            p = (4*y-1)//3
            assert U(p) == y and val(3*p+1) == 2
            w = y
            for i in range(r-1):
                assert val(3*w+1) == 1 and U(w) > p
                assert val(3*U(w)+1) == 2
                w = U(U(w))
            assert val(3*w+1) == 1 and path(w, 3)[-1] == 9**r*v-5
    # Omitting the spare block leaves a smaller eligible endpoint at U-time zero.
    assert U(57) == 43 and U(U(43)) == 49 < 57 and val(3*49+1) == 2
    assert path(-5, 3) == [-5, -7, -10, -5]
    # Exact ballot boundary S_i>=-1 iff 3**(q_i+1)>=2**i.
    for k in range(1, 14):
        ways = Counter({0: 1})
        for i in range(1, k+1):
            ways = Counter({a: ways[a]+ways[a-1] for a in range(i+1)
                            if 3**(a+1) >= 2**i})
        direct = Counter()
        for x in range(1, 2**k+1):
            word = [z % 2 for z in path(x, k)[:-1]]
            if all(3**(1+sum(word[:i])) >= 2**i for i in range(1, k+1)):
                direct[sum(word)] += 1
        assert ways == direct
    # Positive common bit word determines v in a half-open interval of length 2**j.
    for j in range(1, 10):
        ys = [9**3*v-5 for v in range(3, 3+2**j)]
        codes = [tuple(z % 2 for z in path(y, j)[:-1]) for y in ys]
        assert len(set(codes)) == 2**j
        assert tuple(z % 2 for z in path(ys[0]+9**3*2**j, j)[:-1]) == codes[0]
    print("S", hit, "even-count hits, loss", loss, "left", left,
          "words", cases, "one-digit truncations rejected")


if __name__ == "__main__":
    rotations()
    heights()
    meetings()
    meeting_graphs()
    prime_waves()
    survival()
