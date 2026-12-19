"""Doplňkové přesné zkoušky. Python 3.10+, standardní knihovna, bez sítě."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import product
from math import floor, isqrt, prod

from verify_blocks import entropy_below, numerator, step, word

if not __debug__:
    raise RuntimeError("Run without -O")


def capacities():
    # Compare (2) against every feasible integer vector for these small bands.
    checked = rounding = empty = 0
    for M, X in product((1, 2, 3, 4, 6, 9, 12), (Q(1, 4), Q(5, 2), 5, 7, 9)):
        caps = [floor((2*X-i)/Q(M))-floor((X-i)/Q(M)) for i in range(M)]
        raw = Counter(x % M for x in range(floor(X)+1, floor(2*X)+1))
        assert caps == [raw[i] for i in range(M)]
        assert all(v <= 1+X/Q(M) for v in caps)
        if not sum(caps):
            empty += 1
            continue
        mu = [Q(2*i+1, M*M) for i in range(M)]
        best = defaultdict(lambda: Q(2))
        for vector in product(*(range(v+1) for v in caps)):
            B = sum(vector)
            if B:
                dist = sum(abs(Q(n, B)-p) for n, p in zip(vector, mu))/2
                best[B] = min(best[B], dist)
        for B, exact in best.items():
            w = [B*p for p in mu]
            b = [min(v, floor(t)) for v, t in zip(caps, w)]
            R = B-sum(b)
            f = sorted((t-floor(t) for t, n, v in zip(w, b, caps) if n < v),
                       reverse=True)
            L = sum(max(Q(0), t-v) for t, v in zip(w, caps))
            assert B*exact == R-sum(f[:R]) >= L
            rounding += B*exact > L
            checked += 1
    assert empty and rounding
    # (4) at s=9/10. 2^(-s)<.537, 3^(-s)>.37.
    assert 2**9*Q(".537")**10 > 1 and 3**9*Q(".37")**10 < 1
    assert Q(".463")/Q(".63") > Q(".73")
    assert entropy_below(Q(".73"), Q(".85"))
    print("K1-2: minima, strict rounding losses, empty bands", checked, rounding, empty)


def mixed():
    # Stationary laws for the two individual 3-adic maps. Directly test the
    # mixed push-forward and both projections. Only (3/4,1/2) uses s=1.
    checks = failures = 0
    for p, q in ((Q(3, 4), Q(1, 2)), (Q(7, 10), Q(3, 5))):
        laws = {}
        ternary = [Q(1)]
        for k in range(4):
            n = 3**k
            if k:
                prev = ternary
                ternary = [Q(0)]*n
                # Last one followed by a geometrically distributed zero tail.
                period = 2*n//3
                for a in range(1, period+1):
                    weight = q*(1-q)**(a-1)/(1-(1-q)**period)
                    for x, mass in enumerate(prev):
                        ternary[(3*x+1)*pow(2, -a, n) % n] += mass*weight
                assert sum(ternary[2::3]) == 1/(2-q)
            assert sum(ternary) == 1
            for h in range(6):
                M = n*2**h
                law = []
                for i in range(M):
                    bits, _ = word(i, h)
                    law.append(ternary[i % n]*p**sum(bits)*(1-p)**(h-sum(bits)))
                laws[h, k] = law
                assert sum(law) == 1
                if k:
                    assert [sum(law[i::M//3]) for i in range(M//3)] == laws[h, k-1]
                if not h:
                    continue
                prev = laws[h-1, k]
                assert [law[i]+law[i+M//2] for i in range(M//2)] == prev
                push, wrong = [Q(0)]*(M//2), [Q(0)]*(M//2)
                for x, mass in enumerate(law):
                    j = step(x) % (M//2)
                    push[j] += mass*(q/p if x % 2 else (1-q)/(1-p))
                    wrong[j] += mass
                assert push == prev
                if k:
                    assert wrong != prev
                    assert sum(wrong[2::3])-sum(prev[2::3]) == (p-q)/(2-q)
                    failures += 1
                checks += M//2
    print("K2: exact residues, rejected unweighted laws", checks, failures)


def actual_residue_bands():
    cases = corrections = negative = 0
    for start in range(1, 257):
        x = start
        path = []
        while x not in path:
            path.append(x)
            x = step(x)
        # Inputs are distinct, terminal image may be a repeat.
        for M in (6, 12, 18, 36):
            for X in (Q(1, 4), Q(3, 2), 3, 10, Q(3*start, 2), 100):
                left = Counter(v % M for v in path if X < v <= 2*X)
                exact = Counter(step(v) % M for v in path if X < step(v) <= 2*X)
                rounded = Counter()
                for v in path:
                    scaled = 3*v if v % 2 else v
                    if 2*X < scaled <= 4*X:
                        rounded[step(v % (2*M)) % M] += 1
                exact[start % M] += int(X < start <= 2*X)
                exact[x % M] -= int(X < x <= 2*X)
                assert all(exact[i] == left[i] for i in range(M))
                rounded[start % M] += int(X < start <= 2*X)
                rounded[x % M] -= int(X < x <= 2*X)
                diff = sum(abs(left[i]-rounded[i]) for i in range(M))
                assert diff <= 2
                corrections += diff > 0
                cases += 1
            negative += step(1) % M != step(1+M) % M
    assert corrections and negative
    print("K2: path bands, rounding needed, failed same-modulus lifts",
          cases, corrections, negative)


def cut(path, X):
    # Exponentiate (16) and (18). All integration is by rational products.
    X = Q(X)
    x0, xn = path[0], path[-1]
    inputs = path[:-1]
    F = sum(x <= X for x in inputs)
    over = sum(3*x <= 2*X < 3*x+1 for x in inputs if x % 2)
    raw = sum((3*x if x % 2 else x) <= 2*X for x in inputs)
    assert F == raw-over+(x0 <= X)-(xn <= X)
    top = prod(min(Q(3, 2), max(1, X/x)) for x in inputs if x % 2)
    bottom = prod(min(Q(2), max(1, 2*X/x)) for x in inputs if not x % 2)
    correction = prod(min(Q(3*x+1, 3*x), max(1, 2*X/(3*x)))
                      for x in inputs if x % 2)
    assert Q(top, bottom)*correction == Q(max(1, X/x0), max(1, X/xn))
    drift = loss = Q(1)
    for x, y in zip(inputs, path[1:]):
        if x <= X:
            drift *= Q(y, x)
        if x <= X < y:
            loss *= y/X
        if y <= X < x:
            loss *= X/y
    assert drift == Q(min(X, xn), min(X, x0))*loss
    return F, raw-over+(x0 <= X), over


def endpoints():
    cases = missing = over = empty = wrong_empty = 0
    for n in range(1, 129):
        path = [n]
        for j in range(17):
            if j in (0, 1, 3, 7, 16):
                for X in (Q(1, 4), 1, 3, 11, 64, Q(3*n, 2), Q(3*n+1, 2), 10000):
                    left, right = cut(path, X), cut(path, 2*X)
                    count = right[0]-left[0]
                    uncorrected = right[1]-left[1]
                    assert uncorrected-count == (X < path[-1] <= 2*X)
                    missing += uncorrected != count
                    empty += count == 0
                    wrong_empty += count == 0 and uncorrected != 0
                    over += left[2] > 0
                    cases += 1
            path.append(step(path[-1]))
    assert missing and wrong_empty and over
    print("O1: bands, wrong if endpoint dropped, empty, wrong empty, odd corrections",
          cases, missing, empty, wrong_empty, over)


def extremes():
    # p=1 on finite prefixes and odd fraction approaching c from above.
    for j in range(1, 129):
        bits, y = word(2**j-1, j)
        assert sum(bits) == j and y == 3**j-1
        q = next(q for q in range(j+1) if 3**q > 2**j)
        assert 3**(q-1) < 2**j < 3**q  # 0 < q/j-c < 1/j
        w = (1,)*q+(0,)*(j-q)
        # Exact realization in a translated binary class.
        x = (-numerator(w)*pow(3, -q, 2**j) % (2**j)) + 2**(j+4)
        assert word(x, j)[0] == w
        if j in (3, 8, 32, 128):
            for source in (x, 2**j-1):
                path = [source]
                for _ in range(j):
                    path.append(step(path[-1]))
                assert cut(path, max(path))[0] == j
    assert Q(".25")**2*Q(".69")**2/(2*Q("1.10")*400) > Q(".000033")
    assert Q(".000023")/Q(".12") > Q(1, 6000)
    print("O2-5: tested finite extremal families through length 128")

def ln_bounds(x):
    """Enclose ln(x) for 1/3 <= x <= 3 with rational bounds."""
    x = Q(x)
    assert Q(1, 3) <= x <= 3
    if x < 1:
        lo, hi = ln_bounds(1/x)
        return -hi, -lo
    r = (x-1)/(x+1)
    n = 36
    lo = 2*sum(r**(2*i+1)/(2*i+1) for i in range(n))
    err = 2*r**(2*n+1)/((2*n+1)*(1-r*r))
    scale = 10**18
    return Q(floor(lo*scale), scale), Q(floor((lo+err)*scale)+1, scale)


def exp_neg(x):
    # Alternating tail after the first term decreases for x < 2.
    assert 0 < x < 2
    total = term = Q(1)
    for i in range(1, 25):
        term *= -x/i
        total += term
    return total-term*x/25, total


def entropy_bounds(lo, hi, a, b):
    # 1/2 < lo <= p <= hi < 2/3, a <= ln 2 <= b.
    assert Q(1, 2) < lo <= hi < Q(2, 3)
    lower = (-hi*ln_bounds(hi)[1]-(1-hi)*ln_bounds(1-hi)[1])/b
    upper = (-lo*ln_bounds(lo)[0]-(1-lo)*ln_bounds(1-lo)[0])/a
    return lower, upper


def certified_values():
    a, b = ln_bounds(2)
    l, u = ln_bounds(3)
    clo, chi = a/u, b/l
    low, high = entropy_bounds(clo, chi, a, b)
    assert Q(".94995552") < low < high < Q(".94995553")
    slo, shi = low-Q(1, 400), high-Q(1, 400)
    pmin = (1-exp_neg(a*slo)[1])/(1-exp_neg(u*shi)[0])
    pmax = (1-exp_neg(b*shi)[0])/(1-exp_neg(l*slo)[1])
    assert Q(".74429543") < pmin < pmax < Q(".74429544")
    assert slo*Q("1.06001") > 1
    # Certify floors even at N=3^k without allocating N. Monotonicity
    # reduces them to endpoint computations on rigorous log intervals.
    al, ah = entropy_bounds(Q(3, 5), Q(3, 5), a, b)
    values = []
    for m, r in ((0, 2), (2, 3)):
        for k in (1, 10**9, 10**12):
            def get(c, alpha, ln2, ln3, ln2high, ln3high, logN):
                cw = 2*c-1
                u0 = (1/alpha-1)/4
                delta = cw*u0/(64*(1+m*m)*ln3high)
                eps = min(u0, delta*ln2/2)
                b0 = 4*m*m*ln3high+2*ln2high
                eta = min(eps/(4*ln2high), cw*eps/(32*b0))
                h = floor(eta*(ln3+logN))
                K = floor(cw*(h+1)/(8*r*r))
                return h, K, (K+1)//2
            left = get(clo, ah, a, l, b, u, k*l)
            right = get(chi, al, b, u, a, l, k*u)
            assert left == right
            values.append(left[-1])
    assert min(values) == 0 and max(values) > 1
    print("O3, N1: enclosures pass, exact depths", values)
    assert 3125**5 > 108**5 * 2**24
    assert Q(".27")**2/(64**2*16*4) < Q(".00001")
    assert 631**50 * 2**33 < 1000**50
    A, tau, xi = Q("1.06001"), Q(".0001"), Q("1.0552")
    assert A*Q(".585") < xi and tau+Q(".9475")*xi == Q(".999902")
    bound = (Q(".95")-(1-tau)/A+Q(".78")*Q(".631")*(1-xi/A))/(Q(".9")*Q(".66"))
    assert bound < Q(".0151") < Q(".2618")/16-Q(1, 800)
    assert Q(".9475")*Q("1.05501") < Q(".9997")
    print("N2-3: rational upper bound", bound, "< 0.0151")


def greedy_coverage():
    cases = 0
    for hits in product((False, True), repeat=9):
        for J in range(1, 11):
            for lag in range(J):
                chosen = []
                for i, hit in enumerate(hits):
                    if hit and (not chosen or i >= chosen[-1]+J-lag):
                        chosen.append(i)
                covered = {t for i in chosen for t in range(i, i+J)}
                goal = {t for t in range(len(hits)) if any(hits[max(0, t-lag):t+1])}
                assert goal <= covered
                assert len(chosen) <= 1+Q(len(hits), J-lag)
                pieces = sum(i-1 not in goal for i in goal)
                assert pieces <= 1+Q(len(hits), lag+1)
                assert len(goal ^ {i+1 for i in goal}) == 2*pieces
                cases += 1
    # Negative control: hits 0,3 with J=4 and lag 1. Stride 4 loses time 4.
    hits = (0, 3)
    nonoverlap = {t for i in hits if i == 0 or i >= 4 for t in range(i, i+4)}
    need = {t for i in hits for t in range(i, i+2)}
    assert need-nonoverlap == {4}
    print("N2: greedy coverage", cases)


def masks():
    checked = 0
    for J in range(1, 10):
        for D in (1, 2, 4, J+3):
            mass = defaultdict(Q)
            seen = set()
            p = Q(63, 100)
            for w in product((0, 1), repeat=J):
                for left, right in product((0, D), repeat=2):
                    whole = (1,)*left+w+(1,)*right
                    mask = [False]*len(whole)
                    start = 0
                    for i, bit in enumerate(whole+(0,)):
                        if not bit:
                            if i-start >= D:
                                mask[start:i] = [True]*(i-start)
                            start = i+1
                    mask = tuple(mask[left:left+J])
                    runs = sum(bit and (i == 0 or not mask[i-1])
                               for i, bit in enumerate(mask))
                    assert runs <= J//D+2 and all(not v or b for v, b in zip(mask, w))
                    if (mask, w) not in seen:
                        seen.add((mask, w))
                        mass[mask] += p**(sum(w)-sum(mask))*(1-p)**(J-sum(w))
                    checked += 1
            assert all(value <= 1 for value in mass.values())
    print("N2: window masks including clipped ends", checked)


def varying_sources():
    cases = 0
    for k in range(31, 258, 2):
        y = 2**k-1
        q = 0
        while 3**q < 2**(k+isqrt(k)):
            q += 1
        x, t = y, 0
        for _ in range(q):
            e = next(e for e in range(1, 5) if (x*2**e) % 9 in (4, 7))
            x = (x*2**e-1)//3
            t += e
        assert t <= 4*q and x <= 2**(t-isqrt(k)) and (x+1)*3**q >= 2**(q+k)
        path = [x]
        for _ in range(t+k//4):
            path.append(step(path[-1]))
        assert path[t] == y and len(path) == len(set(path))
        assert all(path[i+1]-path[i] >= 2**(k-1) for i in range(t, len(path)-1))
        assert all((path[t+j]+1) % 2**(k-j) == 0 for j in range(k//4))
        cases += 1
    print("N5: distinct stabilized prefixes", cases)


def smoothed_heights():
    # Isolate the deterministic calculation in N7 on rational test paths.
    # Heights are on the half-integer grid. Each step has magnitude <= 1.
    # Even gaps in grid units ensure that every midpoint is on the grid.
    checks = failed = 0
    for B in ((0,), (-3, 1), (-4, -2, 0, 4)):
        for w in (1, 2, 5):
            def f(i):
                return max(Q(0), 1-Q(min(abs(i-b) for b in B), 2*w))

            G = {-16: Q(0)}
            for i in range(-16, 16):
                G[i+1] = G[i]+(f(i)+f(i+1))/4
            assert G[16] <= 2*w*len(B)
            for i, d in product(range(-12, 13), (-2, -1, 0, 1, 2)):
                dx = Q(d, 2)
                err = G[i+d]-G[i]-dx*f(i)
                assert abs(err) <= dx**2/(2*w)
                assert abs(f(i+d)-f(i)) <= abs(dx)/w
                checks += 1
            # Test the endpoint and weight terms against all signs of the
            # observable simultaneously by taking a sum of absolute values.
            for steps in product((-2, 1), repeat=6):
                y = [0]
                for d in steps:
                    y.append(y[-1]+d)
                weights = [f(i) for i in y[:-1]]
                tv = weights[0]+weights[-1]+sum(abs(u-v)
                      for u, v in zip(weights, weights[1:]))
                assert tv <= 2+Q(len(steps), w)
                total = sum(v*Q(d, 2) for v, d in zip(weights, steps))
                assert abs(total-(G[y[-1]]-G[0])) <= Q(len(steps), 2*w)
                checks += 1
                if y[-1] == 0:
                    failed += sum(d for i, d in zip(y, steps) if i in B) != 0
    assert failed
    print("N6-7: smoothing tests, failures of sharp selection on loops", checks, failed)


if __name__ == "__main__":
    capacities()
    mixed()
    actual_residue_bands()
    endpoints()
    extremes()
    certified_values()
    greedy_coverage()
    masks()
    varying_sources()
    smoothed_heights()
