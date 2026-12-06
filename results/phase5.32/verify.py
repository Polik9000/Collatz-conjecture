"""Finite exact regressions for the changed-word and central-slice estimates."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import comb
from pathlib import Path
from runpy import run_path

prior = run_path(str(Path(__file__).resolve().parents[1] / "phase5.31/verify.py"))
trajectory, reverse, remainder, weight = (
    prior[name] for name in ("trajectory", "preceding", "remainder", "correction")
)


def signature(anchor, word, r):
    modulus = 3 ** (len(word) + r)
    return ((3 ** len(word) * anchor + remainder(word))
            * pow(2, -sum(word), modulus)) % modulus


def distances(a, b):
    changes = [v-u for u, v in zip(a, b)]
    prefixes = [sum(changes[:i]) for i in range(len(a)+1)]
    return sum(v != 0 for v in changes), sum(map(abs, changes)), max(map(abs, prefixes))


def check_shifts():
    for y in range(1, 50, 2):
        if y % 3 == 0:
            continue
        path, a = trajectory(y, 5)
        for t, old in enumerate(a):
            suffix = a[t+1:]
            s, c, rem = len(suffix), sum(suffix), remainder(suffix)
            for f in {1, 2, 4, old+2*3**5, 1024, 4097} - {old}:
                b = a[:t]+[f]+suffix
                for r in range(3):
                    p = 3**(len(a)+r)
                    least = signature(y, b, r)
                    expected = ((1 << old)-(1 << f))*3**s*path[t+1]
                    assert ((least-path[-1])*(1 << (f+c))-expected) % p == 0
                    for w in (least, least+p, least+2*p):
                        if w % 2 == 0:
                            continue
                        z = reverse(w, b)
                        assert z and (z-y) % 3**r == 0
                        assert trajectory(z, len(a))[1] == b
                        assert ((1 << f)*((w << c)-rem)-3**s*(3*path[t]+1)) % p == 0
                        assert ((w << (f+c))-(path[-1] << (old+c))
                                -((1 << f)-(1 << old))*rem) % p == 0
    assert signature(7, [1, 1, 1, 3, 4], 1) == 19
    assert reverse(19, [1, 1, 1, 3, 4]) % 3 == 7 % 3
    assert signature(1, [1, 1, 3], 0) == signature(1, [1, 2, 1], 0) == 20
    assert all(signature(1, b, 0) != 20 for b in ([1, 2, 3], [1, 1, 1]))
    assert distances([1, 2]*10, [2, 1]*10) == (20, 20, 1)


def compositions(total, length):
    for cuts in combinations(range(1, total), length-1):
        stops = (0, *cuts, total)
        yield [v-u for u, v in zip(stops, stops[1:])]


def check_entries():
    # An initial segment ending before the first cycle, with explicitly
    # tested first-hit chronology. Both enumerations use the same cutoffs.
    y = 31
    path, ref = trajectory(y, 9)
    spine = set(path)
    forward, backward = defaultdict(Fraction), defaultdict(Fraction)
    delays = set()
    occurrences = Counter()
    for d, r, j in ((0, 0, 3), (1, 0, 2), (0, 1, 2)):
        n = d+r+j
        for q in range(1, 1024, 2):
            states, letters = trajectory(q, n+4)
            tau = next((i for i, v in enumerate(states) if v in spine), None)
            if tau is None or tau <= n or sum(letters[:n]) > 12:
                continue
            if reverse(y, letters[d:d+r]) is None:
                continue
            h = distances(ref[:j], letters[d+r:n])[0]
            key = d, r, j, tau-n, h
            forward[key] += weight(states[:tau])/q
            delays.add(tau-n)
            occurrences[q] += 1
            z = states[d+r]
            for u in range(j):
                m = 0
                while u+m < j and ref[u+m] == letters[d+r+u+m]:
                    m += 1
                assert (states[d+r+u]-path[u]) % (2 << sum(ref[u:u+m])) == 0
            assert (1 << j) <= (2*max(y+1, z+1))**(2**(h+1)-1)
        # Bound w via monotone forward growth from the source ceiling.
        words = [b for s in range(n, 13) for b in compositions(s, n)]
        for w in range(1, (1025*3**n)//2**n+1, 2):
            states, _ = trajectory(w, 4)
            delay = next((i for i, v in enumerate(states) if v in spine), None)
            if not delay:
                continue
            for b in words:
                q = reverse(w, b)
                if q is None or q >= 1024 or reverse(y, b[d:d+r]) is None:
                    continue
                pre, _ = trajectory(q, n)
                if spine.intersection(pre[:-1]):
                    continue
                changed = b[d+r:]
                assert w % 3**(j+r) == signature(y, changed, r)
                h = distances(ref[:j], changed)[0]
                backward[d, r, j, delay, h] += (
                    Fraction(3**n, w << sum(b))*weight(states[:delay]))
    assert forward == backward and len(delays) >= 2 and max(occurrences.values()) >= 2
    return len(forward)


def check_slices():
    for j in range(1, 5):
        for total in range(j+1, 14):
            words = list(compositions(total, j+1))
            for y in (5, 7, 13):
                ref = trajectory(y, j)[1]
                for h in range(j+1):
                    legal = [b for b in words if distances(ref, b[:j])[0] <= h
                             and reverse(y, b) is not None]
                    upper = sum(comb(j, i)*comb(total, i+1) for i in range(h+1))
                    assert len(legal) <= upper
                    for b in legal:
                        q = reverse(y, b)
                        states, exp = trajectory(q, j+1)
                        assert exp == b and weight(states[:-1])/q == Fraction(3**(j+1), y << total)
    for n in range(1, 10):
        m = (n+1)//2
        dist = Counter()
        for bits in product(range(2), repeat=2*m):
            word = [2]*n
            word[::2] = [1+a+b for a, b in zip(bits[::2], bits[1::2])]
            assert sum(v != 1 for v in word) >= n//2
            dist[sum(word)] += 1
        assert dist == {2*n-m+i: comb(2*m, i) for i in range(2*m+1)}


if __name__ == "__main__":
    check_shifts()
    bins = check_entries()
    check_slices()
    print(f"Shifted cylinders, cancellation, {bins} first-entry bins, central counts and surrogate floors passed.")
