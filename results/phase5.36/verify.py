"""Independent finite tests of the fixed-origin, side-certificate and CRT formulas."""

from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import comb


def step(x):
    v = 3*x + 1
    e = (v & -v).bit_length() - 1
    return v >> e, e


def forward(x, length):
    states = [x]
    letters = []
    for _ in range(length):
        x, e = step(x)
        states.append(x)
        letters.append(e)
    return states, tuple(letters)


def reverse(y, word):
    for e in reversed(word):
        v = (y << e) - 1
        if v % 3:
            return None
        y = v // 3
    return y


def coefficients(word):
    rows = [(0, 0)]
    for e in word:
        total, rem = rows[-1]
        rows.append((total+e, 3*rem + (1 << total)))
    return rows


def cylinder(word, observations):
    rows = coefficients(word)
    total, rem = rows[-1]
    binary = 2 << total
    b = ((2**total-rem) * pow(3, -len(word), binary)) % binary
    ternary, residue = 1, 0
    for i, d, r in observations:
        total, rem = rows[i]
        value = (r << total)-rem
        divisor = 3**min(i, d)
        if value % divisor:
            return None
        modulus = 3**d // divisor
        pulled = value // divisor
        if (pulled-residue) % min(ternary, modulus):
            return None
        if modulus > ternary:
            ternary, residue = modulus, pulled % modulus
    j = (residue-b) * pow(binary, -1, ternary) % ternary
    return b+binary*j, binary*ternary


def schedules():
    height = 301
    scanned = {x: forward(x, 3) for x in range(1, height+1, 2)}
    cases = 0
    for word in product(range(1, 4), repeat=3):
        pure, _ = cylinder(word, [])
        states, actual = forward(pure, 3)
        assert actual == word
        for i, j in product(range(4), repeat=2):
            for d, f in ((0, 0), (i, j), (i+2, j+1), (i+1, j+3)):
                for shift in (0, 1, 3**j):
                    obs = [(i, d, states[i]), (j, f, states[j]+shift)]
                    answer = cylinder(word, obs)
                    assert answer == cylinder(word, obs[::-1]+obs)
                    exact = []
                    if answer:
                        least, mod = answer
                        assert mod == (2 << sum(word))*3**max(0, d-i, f-j)
                        lifted, lifted_word = forward(least, 3)
                        assert lifted_word == word and reverse(lifted[-1], word) == least
                        assert all((lifted[k]-r) % 3**D == 0 for k, D, r in obs)
                        exact = list(range(least, height+1, mod))
                    brute = [x for x, (s, w) in scanned.items() if w == word
                             and all((s[k]-r) % 3**D == 0 for k, D, r in obs)]
                    assert exact == brute
                    cases += 1
    # Existential/adaptive site: first post-start state below the origin.
    # Enumerate candidate schedules separately and take their union.
    family = set()
    for word in {w for _, w in scanned.values()}:
        for i in range(1, 4):
            answer = cylinder(word, [(i, i+1, 1)])
            if answer:
                for x in range(answer[0], height+1, answer[1]):
                    states, _ = scanned[x]
                    if states[i] < x and all(v >= x for v in states[1:i]):
                        family.add(x)
    brute = set()
    for x, (s, _) in scanned.items():
        first = next((i for i in range(1, 4) if s[i] < x), None)
        if first and s[first] % 3**(first+1) == 1:
            brute.add(x)
    assert family == brute and 5 in family
    for x in (1, 3, 7, 27, 97):
        states, word = forward(x, 50)
        assert cylinder(word, [(i, 2*i, y) for i, y in enumerate(states)])[0] == x
    assert cylinder((), []) == (1, 2)
    assert cylinder((), [(0, 2, 0)]) == (9, 18)
    print(f"{cases} exact schedule comparisons; adaptive union {sorted(family)}")


def words(n, total):
    for cuts in combinations(range(1, total), n-1):
        positions = (0, *cuts, total)
        yield tuple(b-a for a, b in zip(positions, positions[1:]))


def multiplicity():
    for n in range(1, 7):
        total = 2*n
        modulus = 3**n
        hist = Counter()
        cut = Counter()
        for w in words(n, total):
            rem = coefficients(w)[-1][1]
            r = rem*pow(2, -total, modulus) % modulus
            hist[r] += 1
            if rem <= 2**total:
                cut[r] += 1
            lift = r if r % 2 else r+modulus
            x = reverse(lift, w)
            assert x
            states, actual = forward(x, n)
            assert actual == w and states[-1] == lift
        assert sum(hist.values()) == comb(total-1, n-1)
        assert all(r % 3 for r in hist) and all(cut[r] <= hist[r] for r in cut)
        # Exact projection identity, retaining only words avoiding exponent one.
        for d in range(1, n):
            coarse = 3**d
            direct = Counter()
            projected = Counter()
            for w in words(n, total):
                if w[-1] != 1:
                    rem = coefficients(w)[-1][1]
                    direct[rem*pow(2, -total, coarse) % coarse] += 1
            for suffix_sum in range(d, total-(n-d)+1):
                for suffix in words(d, suffix_sum):
                    if suffix[-1] != 1:
                        rem = coefficients(suffix)[-1][1]
                        residue = rem*pow(2, -suffix_sum, coarse) % coarse
                        projected[residue] += comb(total-suffix_sum-1, n-d-1)
            assert projected == direct
        # Compare actual reverse and forward fresh trees at the nonreturning site 5,
        # with predecessor 3 (the subsequent orbit is 5,1,1,...).
        actual = set()
        for w in words(n, total):
            q = reverse(5, w)
            if q is None or w[-1] == 1:
                continue
            actual.add(q)
            if n >= 2 and q % 3 == 0:
                sibling = (w[0]+2, *w[1:])
                assert reverse(5, sibling) == 4*q+1 and sibling[-1] == w[-1]
        # At 3 the exponent is one, so U(3)=5.
        brute = set()
        for q in range(1, 5*2**total//modulus+1, 2):
            path, w = forward(q, n)
            if path[-1] == 5 and not set(path[:-1]) & {3, 5, 1} and sum(w) == total:
                brute.add(q)
        assert actual == brute
        if n == 6:
            print(f"Central n=6: {len(hist)} occupied unit classes, {len(cut)} with offset <=1")


def steering():
    for d in range(1, 5):
        mod, period = 3**d, 2*3**(d-1)
        for r in range(1, mod):
            if r % 3 == 0:
                continue
            hits = [e for e in range(1, 2*period+1) if ((r << e)+2) % mod == 0]
            assert len(hits) == 2 and hits[1]-hits[0] == period
            excluded, e = hits
            L = d+2*e
            fine = 3**(L+2)
            y = -2*pow(2, -e, fine) % fine
            if y % 2 == 0:
                y += fine
            w = (1,)*L + (e,)
            v = reverse(y, w)
            assert e != excluded and y % mod == r and v % 3 == 2
            assert forward(v, len(w))[1] == w and (y << e)+2 >= 3**(L+1)
            assert Fraction(3**len(w), 2**sum(w)) > 1

    # Compare exhaustive positive first representatives of the near-level segment
    # class to CRT and the exact binary run cost.
    best = None
    for L, e in product(range(1, 7), range(2, 9)):
        w = (1,)*L+(e,)
        least, period = cylinder(w, [])
        assert least >= (2 << L)-1
        for z in range(least, 12001, period):
            y = forward(z, len(w))[0][-1]
            assert 2**L*((y << e)+2) == 3**(L+1)*(z+1)
            if z < y and 5*y <= 6*z:
                best = z if best is None else min(z, best)
    brute = []
    for z in range(1, 12001, 2):
        s, w = forward(z, 7)
        L = next((j for j, a in enumerate(w) if a > 1), 7)
        if 1 <= L <= 6 and w[L] <= 8 and z < s[L+1] and 5*s[L+1] <= 6*z:
            brute.append(z)
    assert brute and min(brute) == best
    print(f"Least start in finite 20% increasing steering search: {best}")


def certificates():
    # Fixed positive orbit 7 -> 11 -> 17 -> 13 -> 5 -> 1.
    # Compute optimum with finite depth/alphabet by stop-or-split recursion,
    # then compare all antichains independently in a smaller tree.
    def score(y, depth, bound, blocked=None):
        if depth == 0:
            return Fraction()
        total = Fraction()
        for e in range(1, bound+1):
            v = reverse(y, (e,))
            if e != blocked and v and v % 3:
                total += Fraction(3, 2**e)*max(1, score(v, depth-1, bound))
        return total

    for y, a in ((11, 1), (17, 1), (13, 2), (5, 3)):
        candidates = []
        for n in (1, 2, 3):
            for w in product(range(1, 5), repeat=n):
                q = reverse(y, w)
                if q and q % 3 and w[-1] != a:
                    candidates.append((w[::-1], Fraction(3**n, 2**sum(w))))
        maximum = Fraction()
        for size in range(len(candidates)+1):
            for selected in combinations(candidates, size):
                if all(w[:len(u)] != u and u[:len(w)] != w
                       for (w, _), (u, _) in combinations(selected, 2)):
                    maximum = max(maximum, sum(s for _, s in selected))
        assert maximum == score(y, 3, 4, a)
    # Force two simultaneous high-gain suffixes with a prescribed outgoing word.
    w = (3, 1)
    obs = []
    suffixes = []
    for i in (1, 2):
        b, mod = cylinder(w, obs)
        y = forward(b, i)[0][-1]
        t = 0
        while mod % 3 == 0:
            mod //= 3
            t += 1
        coarse = 3**(i+t)
        e = next(e for e in range(1, 2*coarse+1)
                 if e != w[i-1] and ((y << e)+2) % coarse == 0)
        L = max(3, i+t, 2*e+3)
        suffixes.append((1,)*L+(e,))
        fine = 3**(L+2)
        obs.append((i, L+2, -2*pow(2, -e, fine) % fine))
        start, _ = cylinder(w, obs)
        terminal = forward(start, i)[0][-1]
        assert reverse(terminal, (1,)*L+(e,)) % 3 == 2
    start, _ = cylinder(w, obs)
    states, actual = forward(start, 2)
    assert actual == w and all((states[i]-r) % 3**d == 0 for i, d, r in obs)
    for i, suffix in enumerate(suffixes, 1):
        seed = reverse(states[i], suffix)
        assert seed and seed % 3 == 2 and suffix[-1] != w[i-1]
        assert 3**len(suffix) > 4*2**sum(suffix)
        assert forward(seed, len(suffix))[0][-1] == states[i]

    # Small convergent terminal lift constructed independently of the CRT minimum.
    prefix = (1, 2, 1)
    b, _ = cylinder(prefix, [(0, 2, 5)])
    target = forward(b, 3)[0][-1]
    modulus = 3**(2+len(prefix))
    exponent = next(j for j in range(2, 6*modulus+1, 2)
                    if pow(2, j, 3*modulus) == (3*target+1) % (3*modulus))
    z = (2**(exponent+2*modulus)-1)//3
    x = reverse(z, prefix)
    states, actual = forward(x, 3)
    assert x % 9 == 5 and actual == prefix and states[-1] == z
    assert min(states) > 1 and len(set(states)) == 4 and step(z)[0] == 1


if __name__ == "__main__":
    schedules()
    multiplicity()
    steering()
    certificates()
    print("Phase 5.36 exact checks passed")
