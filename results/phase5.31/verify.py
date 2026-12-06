"""Finite exact regressions. Run from the repository root with PYTHONPATH=src.

Depth at most 5 for full geometric layers, total at most 16 for word scans.
The site cutoff and the source cutoff below define finite tests, not tail fits.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product
from math import prod
from pathlib import Path
from runpy import run_path

from collatz_research.core import accelerated_step

RESULTS = Path(__file__).resolve().parents[1]
atom_layers = run_path(str(RESULTS / "phase5.27/verify.py"))["atom_layers"]
trajectory = run_path(str(RESULTS / "phase5.30/verify.py"))["trajectory"]


def remainder(word):
    used = value = 0
    for exponent in word:
        value = 3 * value + (1 << used)
        used += exponent
    return value


def preceding(root, word):
    for exponent in reversed(word):
        numerator = (root << exponent) - 1
        if numerator % 3:
            return None
        root = numerator // 3
    return root


def correction(states):
    return prod((F(3*x, 3*x+1) for x in states), start=F(1))


def check_paths():
    for q in range(1, 150, 2):
        states, letters = trajectory(q, 9)
        for m in range(1, 5):
            y = states[m]
            incoming = letters[:m]
            B = sum(incoming)
            assert (y << B) == 3**m*q + remainder(incoming)
            for n in range(1, 6):
                outgoing = letters[m:m+n]
                A = sum(outgoing)
                endpoint = states[m+n]
                assert (endpoint << A) == 3**n*y + remainder(outgoing)
                assert (endpoint << (A+B)) == (3**(m+n)*q +
                    3**n*remainder(incoming) + (remainder(outgoing) << B))
                # Exponentiated interval identity, with the correction sign.
                assert F(endpoint, y)*correction(states[m:m+n]) == F(3**n, 2**A)
                assert 2*(m+n)-sum(letters[:m+n]) == 2*m-B + 2*n-A
                assert correction(states[:m+n])/q == (
                    correction(states[:m])/q * correction(states[m:m+n]))
    for length in (1, 2, 3):
        for word in product(range(1, 5), repeat=length):
            total = sum(word)
            period = 2**(total+1)
            start = ((2**total-remainder(word))*pow(3**length, -1, period)) % period
            for q in (start, start+period):
                states, letters = trajectory(q, length)
                assert tuple(letters) == word and preceding(states[-1], word) == q
            root_class = remainder(word)*pow(2, -total, 3**length) % 3**length
            for root in range(1, 4*3**length, 2):
                assert (preceding(root, word) is not None) == (root % 3**length == root_class)


def check_side_entries():
    # A finite, certified convergent spine. Exclude the cycle endpoint so
    # every side parent has a unique first-entry site outside this segment.
    states, _ = trajectory(31, 100)
    spine = states[:states.index(1)]
    sites = set(spine[1:])
    parents = {v for v in range(1, 1500, 2)
               if v not in spine and accelerated_step(v)[0] in sites}
    full = atom_layers(5)
    assert all(max(row) <= (2*t+3)*F(3, 2)**t for t, row in enumerate(full))
    # Forward oracle enumerates bounded-total sources by their actual words.
    # Since a source can exceed 2**16, restrict the independent reverse scan
    # to the same height interval when comparing the two dictionaries.
    observed = defaultdict(F)
    q_limit = 2048
    for q in range(1, q_limit, 2):
        path, exps = trajectory(q, 4)
        for j, r, d in ((1, 0, 1), (2, 1, 0), (1, 1, 2), (0, 2, 1)):
            depth = j+r+d
            v = path[depth]
            if v not in parents or sum(exps[:depth]) > 16:
                continue
            tail = trajectory(spine[0], j)[1]
            if exps[d+r:depth] == tail and preceding(spine[0], exps[d:d+r]) is not None:
                observed[j, r, d, v] += correction(path[:depth])/q

    expected = defaultdict(F)
    matched = free_matches = 0
    inverse = run_path(str(RESULTS / "phase5.28/verify.py"))["inverse"]
    for j, r, d in ((1, 0, 1), (2, 1, 0), (1, 1, 2), (0, 2, 1)):
        k = j+r
        y = spine[0]
        x = spine[j]
        word = trajectory(y, j)[1]
        A = sum(word)
        aggregate = F(0)
        reciprocal = F(0)
        modulus = 3**k
        for v in parents:
            if (v-x) % modulus:
                continue
            matched += 1
            lifted = preceding(v, word)
            assert lifted == y + (2**A*(v-x))//3**j
            assert lifted % 3**r == y % 3**r
            scale = F(3**j, 2**A*v)
            exact = scale * full[r+d][lifted % 3**(r+d)]
            assert exact <= scale * full[r][y % 3**r] * max(full[d])
            aggregate += exact
            reciprocal += F(1, v)
            for path, used in inverse(lifted, r+d, 17-A):
                q = path[0]
                if q < q_limit:
                    expected[j, r, d, v] += F(3**(k+d), (2**(used+A))*v)
                    free_matches += int(d > 0 and r > 0)
        bound = F(3**j, 2**A)*full[r][y % 3**r]*max(full[d])*reciprocal
        assert aggregate <= bound
        if d == 0:
            assert aggregate == bound and aggregate > 0
        # Independently check the finite progression bound beyond the
        # original representative. Earlier smaller representatives can exist.
        upper = sum((F(1, modulus*l) for l in range(1, 1500//modulus+1)), F(0))
        assert sum((F(1, v) for v in parents if v > x and (v-x) % modulus == 0), F(0)) <= upper
    assert observed == expected and free_matches > 0
    return matched, len(expected)


def check_terminal_replacements():
    # Literal forward paths versus the ternary numerator test with free f.
    # Include both a smaller and a larger exponent than the reference.
    spine, letters = trajectory(65, 8)
    sites = set(spine[1:])
    found_changes = set()
    observed = defaultdict(F)
    expected = defaultdict(F)
    q_limit = 12000
    j, r, d = 2, 1, 1
    k = j+r
    depth = k+d
    numerator = 3*spine[j-1]+1
    for q in range(1, q_limit, 2):
        states, actual = trajectory(q, depth+1)
        v = states[depth]
        if v in spine or states[-1] not in sites or sum(actual[:depth]) > 17:
            continue
        if actual[d+r:depth-1] != letters[:j-1] or preceding(spine[0], actual[d:d+r]) is None:
            continue
        f = actual[depth-1]
        observed[v, f] += correction(states[:depth])/q
        found_changes.add((f > letters[j-1]) - (f < letters[j-1]))
    inverse = run_path(str(RESULTS / "phase5.28/verify.py"))["inverse"]
    # Generate every potentially eligible parent via its own last edge.
    # U^depth(q)+1 <= (3/2)^depth * (q+1) gives a complete height cutoff.
    parents = set()
    vmax = (3**depth*(q_limit+1))//2**depth
    for site in sites:
        for exponent in range(1, (3*vmax+1).bit_length()+1):
            value = (site << exponent)-1
            if value % 3 == 0 and value//3 <= vmax and value//3 not in spine:
                parents.add(value//3)
    for v in parents:
        for f in range(1, 18):
            if ((v << f)-numerator) % 3**k:
                continue
            assert (v << f) != numerator
            used = sum(letters[:j-1])+f
            if used+r+d > 17:
                continue
            lifted = preceding(v, letters[:j-1]+[f])
            assert lifted is not None and (lifted-spine[0]) % 3**r == 0
            for path, earlier in inverse(lifted, r+d, 18-used):
                if path[0] < q_limit:
                    expected[v, f] += F(3**depth, v*2**(used+earlier))
    assert observed == expected and found_changes >= {-1, 1}
    # Infinite geometric lift sum on a finite set of actual side parents.
    # Choose k independently large enough that the small-numerator bound applies.
    P = 3**5
    period = 2*3**4
    assert numerator < P
    exact = F(0)
    for f in range(1, period+1):
        for v in parents:
            if ((v << f)-numerator) % P == 0 and v < P:
                assert v*(1 << f) >= P
                exact += F(1 << (period-f), ((1 << period)-1)*v)
    assert exact <= F(P.bit_length()+2, P)
    return len(expected)


def check_first_entries():
    spine, letters = trajectory(65, 8)
    sites = set(spine)
    j, r, d, limit = 1, 1, 1, 5
    k = j+r
    depth = k+d
    base = spine[0]
    totals = defaultdict(F)
    first_hits = defaultdict(F)
    visited = set()
    for q in range(1, 4000, 2):
        path, exps = trajectory(q, depth+limit)
        w = path[depth]
        if w in sites or exps[d+r:depth] != letters[:j]:
            continue
        if preceding(base, exps[d:d+r]) is None:
            continue
        delay = next((t for t in range(1, limit+1) if path[depth+t] in sites), None)
        if delay is None:
            continue
        assert (w-spine[j]) % 3**k == 0
        assert not sites.intersection(path[:depth+delay])
        visited.add(w)
        totals[w] += correction(path[:depth])/q
        first_hits[delay] += correction(path[:depth+delay])/q
    assert visited and len(first_hits) > 1
    transported = F(0)
    for w in visited:
        path, _ = trajectory(w, limit)
        delay = next(t for t, v in enumerate(path) if v in sites)
        transported += totals[w]*correction(path[:delay])
    assert transported == sum(first_hits.values()) <= sum(totals.values())
    row = atom_layers(r+d)[-1]
    mass_cap = F(3**j, 2**sum(letters[:j]))*max(row)
    assert transported <= mass_cap*sum(F(1, w) for w in visited)
    return len(visited)


def check_overlap():
    source_sets = []
    for m in range(4):
        sources = {q for q in range(1, 512, 2) if trajectory(q, m)[0][-1] == 5}
        assert all(not (sources & previous) for previous in source_sets)
        source_sets.append(sources)
    q = 13
    base = correction([q])/q
    path, _ = trajectory(5, 6)
    repeated = sum((correction([q]+path[:n])/q for n in range(7)), F(0))
    assert repeated == base*sum((correction(path[:n]) for n in range(7)), F(0))
    assert repeated > base
    for length in range(1, 29):
        y = next((2**(length+1)*t-1) for t in (1, 3, 5)
                 if (2**(length+1)*t-1) % 3)
        assert trajectory(y, length)[1] == [1]*length
    assert trajectory(5, 1) == ([5, 1], [4])
    assert (3*(-1)+1)//2 == -1


if __name__ == "__main__":
    check_paths()
    matches, bins = check_side_entries()
    entries = check_first_entries()
    changed = check_terminal_replacements()
    check_overlap()
    print(f"Two-sided paths, CRT, transport, {matches} matched site/word-length "
          f"cases and {bins} nonempty bounded-source bins, {changed} terminal-replacement bins and {entries} first-entry states passed.")
