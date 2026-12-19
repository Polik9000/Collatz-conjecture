"""Independent check of K1 implications, Python >= 3.10, standard library.
Rows below are hypotheses from X/grids.json (Git blob b81ef0f00cd9e49b473f4c7ddaa204b5ecdb8428).
No large rise enumeration. Run without -O.
"""
from fractions import Fraction as F
from itertools import combinations

if not __debug__:
    raise RuntimeError("Run without -O")

GRID = {
    117: (
        (2, 123, 128),
        (2, 3485, 3494),
        (2, 5613, 5626),
        (2, 9040, 9054),
        (2, 14558, 14573),
        (2, 23446, 23458),
        (2, 37763, 37775),
        (2, 60821, 60836),
        (2, 97951, 97965),
        (2, 151960, 151978),
        (2, 247533, 247549),
        (2, 403213, 403231),
        (2, 647476, 647493),
        (3, 79, 88),
        (3, 122, 135),
        (3, 203, 216),
        (3, 325, 340),
        (3, 522, 539),
        (3, 845, 866),
        (3, 1371, 1390),
        (3, 2141, 2159),
    ),
    122: (
        (2, 123, 128),
        (2, 9040, 9054),
        (2, 14558, 14573),
        (2, 23446, 23458),
        (2, 37763, 37775),
        (2, 60821, 60836),
        (2, 97951, 97965),
        (2, 151960, 151978),
        (2, 247533, 247549),
        (2, 403213, 403231),
        (2, 647476, 647493),
        (3, 522, 539),
        (3, 845, 866),
        (3, 1371, 1390),
        (3, 3499, 3519),
        (3, 5582, 5604),
        (4, 74, 89),
        (4, 76, 91),
        (4, 123, 144),
        (3, 2228, 2246),
        (4, 201, 221),
        (4, 326, 349),
    ),
}
# Half-open intervals and strict lower bounds for 2**71 * Lambda
CUT = (1, 4640282259296926456, 27444133206411171953,
       205632218873398596256, 7941964418702608664581, 10**30, 10**100)
FLOOR = (350, 63, 8, F(21, 100), F(1, 10**10), F(1, 10**82))
TESTS = ((), ((112, 20),), ((112, 8),), ((74, 1), (75, 2), (112, 3)),
         ((112, 1),), ())
X = 2**71


def log_plus(d):
    # Alternating series for ln(1+1/d). Even partial sum is below.
    lo = sum(F((-1)**(k+1), k*d**k) for k in range(1, 851))
    return lo, lo + F(1, 851*d**851)


a, A = log_plus(2)
b, B = log_plus(3)
l2, u2, l3, u3 = a+b, A+B, 2*a+b, 2*A+B
assert F(69, 100) < l2 < u2 < F(7, 10)
assert u3/l2 - 1 < F(584963, 10**6)
assert F(1, X)/l2 < F(1, 10**6)


def bounds(p, q):
    return p*l2-q*u3, p*u2-q*l3


def neighbors(stop):
    # Rational proposal only. The certificate below must work even
    # without trusting limit_denominator or the quality of this guess.
    cap = stop - 1
    r = ((l3+u3)/(l2+u2)).limit_denominator(cap)
    p, q = r.numerator, r.denominator
    if bounds(p, q)[0] > 0:
        t = pow(p, -1, q)
        t += (cap-t)//q*q
        return p, q, (p*t-1)//q, t
    t = (-pow(p, -1, q)) % q
    t += (cap-t)//q*q
    return (p*t+1)//q, t, p, q


def certified(pair, stop, threshold):
    p, q, r, s = pair
    return (min(pair) > 0 and p*s-r*q == 1 and q+s >= stop
            and bounds(r, s)[1] < 0 and X*bounds(p, q)[0] > threshold)


def rise_prefix(M, initial, rows, strict=False):
    # Relax all outgoing bounds once the prefix has been fixed.
    best = [0] + [None]*M
    for i in range(M):
        H = initial-i+F(i+584963*best[i], 10**6)
        for r, N, L in ((1, H, H//1), *rows):
            if i+r > M or H > N or (strict and r > 1 and H == N):
                continue
            offer = best[i]+L
            if best[i+r] is None or offer < best[i+r]:
                best[i+r] = offer
    return best


def arcs(S, count):
    # Max over ALL ordered positive compositions with sum <= M.
    # After the first arc, unused length is permitted.
    M = len(S)-1
    best = [0]*(M+1)
    for t in range(1, count+1):
        best = [None]*t + [
            max(best[n-i]+S[i] for i in range(1, n-t+2))
            for n in range(t, M+1)
        ]
    return best[M]


def crude(S, t):
    M = len(S)-1
    return max(S[:M-t+2])+(t-1)*max(S[:M//2+1])


def G(m):
    return (F(317, 200)**m-1)/F(117, 200)


def statistics(M, rows, verbose=False, strict=False):
    profiles = {b: rise_prefix(M, b, rows, strict) for b in (74, 75, 112)}
    errors = []
    for i, tests in enumerate(TESTS):
        bits = [71]*M if i < 5 else [400]*M
        for b, t in tests:
            S = profiles[b]
            upper = crude(S, t)
            if verbose:
                exact = arcs(S, t)
                assert exact <= upper
                print(f"  b={b} t={t} maxDP={exact} coarse={upper} < {CUT[i]}")
            if upper >= CUT[i]:
                errors.append((i, b, t))
                continue
            for j in range(t-1, M):
                bits[j] = max(bits[j], b)
        cost = sum(F(X, 2**b) for b in bits)
        if cost >= FLOOR[i]:
            errors.append((i, "cost", cost))
        if verbose:
            print(f"interval {i+1}: cost={cost} < {FLOOR[i]}")
    return errors


def small():
    # The DP must not assume monotone or convex upper bounds.
    for S in ([0, 8, 2, 1, 13, 1, 12], [0, 1, 3, 5, 6, 10, 4]):
        for t in range(1, len(S)):
            oracle = max(sum(S[b-a] for a, b in zip((0,)+cuts, cuts))
                         for cuts in combinations(range(1, len(S)), t))
            assert oracle == arcs(S, t) <= crude(S, t)
    # Exact height equality is reachable at the Mersenne start.
    assert rise_prefix(4, 74, GRID[122])[4] == 89
    assert rise_prefix(4, 74, GRID[122], strict=True)[4] > 89
    # Replacing a floor by an integral bound one unit smaller is unsafe.
    n = 2**74-1
    assert rise_prefix(1, 74, ())[1] == ((n+1) & -(n+1)).bit_length()-1 == 74
    assert 2**73 <= n < 2**74 and n+1 == 2**74
    assert F(122, 2**40) > FLOOR[4] > F(122, 2**41)
    assert F(135, 2**329) < FLOOR[5]
    assert 2*135 < 2**9
    assert G(118) < F(57, 100)*2**80
    assert (l2/G(118)-F(1, 2**80))*CUT[-1] > 9*u2
    assert G(135) < 10**28 and 400*G(135) < CUT[5]
    assert l2*CUT[-1]/G(135) > 10**70
    # ln(270)<9 ln(2), ln(10)<4 ln(2), sufficient also for the derivative.
    assert 9*u2+F(133, 10)*(F(46057, 100000)+400*u2) < 4000


def main():
    small()
    for stop, floor in zip(CUT[1:], FLOOR):
        pair = neighbors(stop)
        assert certified(pair, stop, floor)
        p, q, r, s = pair
        assert not certified((r, s, p, q), stop, floor)
        assert not certified((p+1, q, r, s), stop, floor)
        assert not certified(pair, q+s+1, floor)
        # Equality q+s is permitted as an EXCLUSIVE upper cut.
        assert certified(pair, q+s, floor)
        assert bounds(p+r, q+s)[1] < bounds(p, q)[0]
        print(f"stop={stop}, lower>{floor}, (A,B,C,D)={pair}, slack={q+s-stop}")
    for M, rows in GRID.items():
        print(f"M={M}, rows={len(rows)}")
        assert not statistics(M, rows, verbose=True)
        removable = [row for i, row in enumerate(rows)
                     if not statistics(M, rows[:i]+rows[i+1:])]
        assert not removable
        print("single omissions passing K1 coarse test:", removable)
        print("strict eligibility errors:", statistics(M, rows, strict=True))
        print("one more minimum, first failure:", statistics(M+1, rows)[:1])
    assert statistics(123, GRID[122])
    assert statistics(122, GRID[122], strict=True)
    assert CUT[5] == 10**30 and CUT[6] == 10**100
    print("OK: implications only. Large grid rows and hX assumed.")


if __name__ == "__main__":
    main()
