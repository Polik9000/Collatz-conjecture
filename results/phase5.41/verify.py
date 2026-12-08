"""Phase 5.41 verifier: independent check of the "two-rise bound + chain"
argument with which the public Lean proof (justinalick/collatz-m-cycles-101-lean,
commit d18959450f9acb5c0fa8c54310bc799a636d7db4) excludes the residual
Collatz m-cycle shapes that Hercher's method leaves at X0 = 2^71.

Run:  python3 results/phase5.41/verify.py          (do not pass -O)

No Lean and no code from the audited repository is used.  The only
imported code is our own Phase 5.40 verifier (rigorous interval reals,
continued fraction of delta = log 3 / log 2, Hercher's iteration and the
list of surviving (K, L) pairs).  The two-rise bounds are recomputed here
with our own 2-adic algorithm and checked against brute force.

Sections (see docs/phase5.41-report.md, section 5):
  §1  structural lemmas on all odd n < 2^14 (exact integers / fractions)
  §2  two-rise bound B(N): own algorithm = brute force for N <= 14, and
      equal to all 35 values of the Lean table gridLo
  §3  m = 92: the only residual pair (q43, p43 - q43); least-element bound
      n0 < U_b from Theorem 21 (two-element form); the chain of minima;
      sum < K, so the pair is excluded.  Without the two-rise bound the same
      chain exceeds K (this is the 5.40 obstruction)
  §4  m = 93 .. 96: every residual pair t*q43 from Phase 5.40, same check
      (the Lean proof switches to a larger table gridHi for m >= 97; with
      the gridLo values alone the chain does not close at m = 97, which is
      also checked)

Optional, not run in CI:  python3 results/phase5.41/verify.py --grid-hi NMAX
recomputes the entries of the Lean table gridHi with N <= NMAX (cost grows
like N^2; NMAX = 2500 takes a few minutes).
"""
import importlib.util
import math
import os
import sys
from fractions import Fraction as Fr

if not __debug__:
    raise SystemExit("run without -O: the checks are assert statements")

HERE = os.path.dirname(os.path.abspath(__file__))
_spec = importlib.util.spec_from_file_location(
    "phase540", os.path.join(HERE, "..", "phase5.40", "verify.py"))
v = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(v)          # defines intervals and the CF; main is guarded

LN2, LN3, DELTA, PQ = v.LN2, v.LN3, v.DELTA, v.PQ
P43, Q43 = PQ[43]
DU = v.ru(DELTA.hi)                  # rational upper bound for delta
X0 = 2 ** 71                         # every n <= 2^71 reaches 1 (Barina 2025)


# ------------------------------------------------------- §1 structural lemmas

def orun(n):
    """(k, T^k(n)) for odd n: k = length of the run of odd values."""
    k = 0
    while n % 2:
        n = (3 * n + 1) // 2
        k += 1
    return k, n


def next_min(n):
    """(k, l, n') for odd n: odd run k, even run l, next local minimum n'."""
    k, m = orun(n)
    l = 0
    while m % 2 == 0:
        m //= 2
        l += 1
    return k, l, m


def check_structural(N=1 << 14):
    for n in range(1, N, 2):
        k, l, n1 = next_min(n)
        a = (n + 1) >> k
        assert a % 2 == 1 and (n + 1) == a << k          # n + 1 = 2^k a
        assert 3 ** k * a == (n1 << l) + 1 and l >= 1    # 3^k a = 2^l n' + 1
        # one step: n' + 1 <= (3^k a + 1)/2 and 2^k <= n + 1, so x' <= delta x
        assert 2 * (n1 + 1) <= 3 ** k * a + 1 and (1 << k) <= n + 1
        # two steps: 4 * 2^s (n'' + 1) <= 3^s (n + 4), s = k + k'
        k1, _, n2 = next_min(n1)
        s = k + k1
        assert 4 * (1 << s) * (n2 + 1) <= 3 ** s * (n + 4)
        # contribution of one rise to Lambda: sum over its odd members of
        # 1/(3x) < 1/n  (log(1 + u) < u gives Lambda < sum over minima of 1/n)
        if n < 1 << 11:
            x, tot = n, Fr(0)
            for _ in range(k):
                tot += Fr(1, 3 * x)
                x = (3 * x + 1) // 2
            assert tot < Fr(1, n)
    print("§1 lemmas on every odd n < 2^14: block identity, one step x' <= delta x, "
          "two steps 4*2^s(n''+1) <= 3^s(n+4), rise sum of 1/(3x) < 1/n")


# ----------------------------------------------------------- §2 two-rise bound

def two_rise_bound(N):
    """Upper bound for orun(n) + orun(nextMin n) over odd n < 2^N.

    Write n + 1 = 2^k a (a odd, a < 2^A with A = N - k, or A = 1 if k = N),
    3^k a = 2^l n' + 1 and n' + 1 = 2^k' a'.  Then
    3^k a = 1 - 2^l  (mod 2^(l + k')), i.e. a = g mod 2^(l + k') with
    g = 3^(-k) (1 - 2^l) (2-adic).  The least positive solution is
    g mod 2^(l + k'), and it is < 2^A iff the bits A, ..., l + k' - 1 of g
    vanish (only a condition if l + k' > A).  With z = number of zero bits
    of g from bit A on, this gives k + k' <= max(N, k + A - l + z).  For
    l larger than the lowest set bit s >= A of 3^(-k), z < l - A, so only
    l <= max(A, s) matters.  Every bound is exact 2-adic arithmetic mod 2^W.
    """
    W = 2 * N + 64
    mod = 1 << W
    inv3 = pow(3, -1, mod)
    c = 1
    best = N
    for k in range(1, N + 1):
        c = c * inv3 % mod
        A = N - k if k < N else 1
        hi = c >> A
        assert hi
        s = A + (hi & -hi).bit_length() - 1
        for l in range(1, max(A, s) + 1):
            h = ((c - (c << l)) % mod) >> A
            assert h
            z = (h & -h).bit_length() - 1
            assert A + z < W - 2                    # the window was wide enough
            best = max(best, k + A - l + z)
    return best


def two_rise_brute(N):
    best = 0
    for n in range(1, 1 << N, 2):
        k, _, n1 = next_min(n)
        best = max(best, k + orun(n1)[0])
    return best


# the table gridLo of the audited repository (Collatz/MCycleGridLo.lean), (N, B)
GRID_LO = [(72, 84), (73, 84), (74, 84), (75, 84), (76, 84), (114, 120), (115, 120),
           (116, 120), (117, 124), (118, 124), (119, 124), (120, 125), (121, 127),
           (122, 128), (123, 128), (187, 194), (188, 196), (189, 196), (190, 196),
           (191, 196), (193, 197), (194, 199), (195, 200), (196, 206), (301, 308),
           (304, 310), (306, 313), (310, 318), (314, 321), (315, 322), (483, 491),
           (487, 495), (501, 512), (775, 782), (799, 805)]


def check_two_rise():
    for N in range(1, 15):
        assert two_rise_bound(N) == two_rise_brute(N), N
    grid = []
    for N, B in GRID_LO:
        b = two_rise_bound(N)
        assert b == B, (N, b, B)
        grid.append((N, b))
    print("§2 two-rise bound: own 2-adic algorithm = brute force for N <= 14; "
          "equal to all %d values of the Lean table (e.g. B(74) = %d, B(799) = %d)"
          % (len(grid), grid[2][1], grid[-1][1]))
    return grid


# ------------------------------------------------- §3 least element and chain

def geom_hi(j):
    """Upper bound for G(j) = sum_{d<j} delta^d."""
    s, p = Fr(0), Fr(1)
    for _ in range(j):
        s += p
        p = v.ru(p * DU)
    return s


def least_bound(m, K, P):
    """Upper bound U_b for the least element y of an m-cycle with K odd
    elements and period P, from Theorem 21 in two-element form:
      Lambda < (m - m2)/y + 1/(2^N - 1) + (m2 - 1)/(2^M - 1)
    for 1 <= m2 <= m, N <= m2 K/(m G(m2)), M <= m2 K/(m (1 + G(m2 - 1))).
    Lambda = P log 2 - K log 3 is enclosed by intervals."""
    lam = LN2 * P - LN3 * K
    assert lam.lo > 0
    best = None
    for m2 in range(1, m + 1):
        N = math.floor(Fr(m2 * K, m) / geom_hi(m2))
        M = math.floor(Fr(m2 * K, m) / (1 + geom_hi(m2 - 1)))
        if N < 1 or M < 1:
            continue
        N, M = min(N, 4000), min(M, 4000)         # smaller N, M only weaken the bound
        room = lam.lo - Fr(1, 2 ** N - 1) - Fr(m2 - 1, 2 ** M - 1)
        if room <= 0:
            continue
        ub = Fr(m - m2) / room
        if best is None or ub < best[0]:
            best = (ub, m2, N, M)
    assert best is not None
    return best


def log2_up(ub, Q=64):
    """Rational e/Q >= log2(ceil(ub)), with e minimal."""
    U = math.ceil(ub)
    e = (U ** Q).bit_length()
    if U ** Q == 1 << (e - 1):
        e -= 1
    return Fr(e, Q)


def chain(m, x0, grid):
    """Upper bounds y_t >= x_t = log2(n_t + 1) for the minima n_0 (least
    element), n_1, ... in cyclic order:
      x_{t+1} <= delta x_t,
      x_{t+2} <= x_t + (delta - 1) B(N) - 2 + 6/(n_t + 1)  if x_t <= N,
    with n_t > 2^71."""
    small = Fr(6, X0 + 1)
    ys = [x0, v.ru(DU * x0)]
    while len(ys) < m:
        yp, yc = ys[-2], ys[-1]
        nxt = v.ru(DU * yc)
        for N, B in grid:
            if yp <= N:
                nxt = min(nxt, v.ru(yp + (DU - 1) * B - 2 + small))
                break
        ys.append(nxt)
    return ys


def exclude(m, K, L, grid):
    ub, m2, N, M = least_bound(m, K, K + L)
    x0 = log2_up(ub)
    s = sum(chain(m, x0, grid))
    return s / K, ub, m2, N, M, x0


def check_m92(grid):
    Kl, U, cands = v.candidates(92, X0)
    assert cands == [(Q43, P43 - Q43, 91)]
    print("§3 m = 92 at X0 = 2^71: Hercher + SW leave only (K, L) = (q43, p43 - q43), "
          "q43 = %d" % Q43)
    r, ub, m2, N, M, x0 = exclude(92, Q43, P43 - Q43, grid)
    # the Lean certificate: m2 = 90, N = 117, M = 185, U_b = 22470003712282620694381
    assert (m2, N, M) == (90, 117, 185) and ub <= 22470003712282620694381
    assert 2 ** 74 < ub < 2 ** 75
    print("   least element n0 < U_b = %.6e = 2^%.4f (m2 = %d, N = %d, M = %d; "
          "same as the Lean certificate)" % (ub, math.log2(ub), m2, N, M))
    assert r < 1
    r0 = sum(chain(92, x0, [])) / Q43
    assert r0 > 1
    print("   chain of 92 minima from x0 <= %.4f: sum x_t <= %.4f K < K, so the shape "
          "is excluded" % (x0, r))
    print("   without the two-rise bound the same chain gives %.4f K > K "
          "(the Phase 5.40 obstruction)" % r0)
    return float(r)


def check_m93_96(grid):
    worst = {}
    for m in range(93, 97):
        Kl, U, cands = v.candidates(m, X0)
        assert cands and all(K % Q43 == 0 for K, _, _ in cands)
        rs = []
        for K, L, _ in cands:
            assert K + L == (K // Q43) * P43
            rs.append(exclude(m, K, L, grid)[0])
        worst[m] = max(rs)
        assert worst[m] < 1, (m, float(worst[m]))
        print("§4 m = %d: %d residual pairs K = t*q43 (t <= %d), all excluded; "
              "largest chain sum %.4f K" % (m, len(cands), max(K // Q43 for K, _, _ in cands),
                                            worst[m]))
    # gridLo stops at N = 799; for m = 97 the chain needs more (Lean: gridHi)
    Kl, U, cands = v.candidates(97, X0)
    r97 = max(exclude(97, K, L, grid)[0] for K, L, _ in cands)
    assert r97 > 1
    print("   m = 97 with gridLo only: chain sum %.4f K > K, so m >= 97 needs the "
          "larger table gridHi (not recomputed here)" % r97)
    return worst


# the table gridHi of the audited repository (Collatz/MCycleGridHi.lean)
GRID_HI = [(70, 76), (72, 84), (73, 84), (74, 84), (75, 84), (76, 84), (77, 84), (85, 91),
           (94, 99), (103, 107), (113, 120), (114, 120), (115, 120), (116, 120), (117, 124),
           (118, 124), (119, 124), (120, 125), (121, 127), (122, 128), (123, 128), (125, 130),
           (137, 143), (151, 158), (166, 174), (182, 186), (187, 194), (188, 196), (189, 196),
           (190, 196), (191, 196), (193, 197), (194, 199), (195, 200), (196, 206), (200, 206),
           (220, 224), (242, 249), (266, 274), (293, 299), (301, 308), (304, 310), (306, 313),
           (310, 318), (314, 321), (315, 322), (322, 328), (354, 362), (390, 398), (429, 435),
           (471, 478), (483, 491), (487, 495), (501, 512), (519, 526), (570, 577), (627, 634),
           (690, 699), (759, 766), (775, 782), (799, 805), (835, 842), (918, 929), (1010, 1018),
           (1111, 1120), (1222, 1231), (1344, 1352), (1478, 1486), (1626, 1634), (1789, 1798),
           (1968, 1976), (2164, 2174), (2381, 2392), (2619, 2629), (2881, 2895), (3169, 3178),
           (3485, 3494), (3834, 3843), (4217, 4228), (4639, 4651), (5103, 5113), (5613, 5626),
           (6174, 6183), (6792, 6806), (7471, 7483), (8218, 8231), (9040, 9054), (9944, 9959),
           (10938, 10952), (12032, 12043), (13235, 13248), (14558, 14573), (16014, 16028),
           (17615, 17627), (19377, 19395), (21314, 21327), (23446, 23458)]


def check_grid_hi(nmax):
    n = 0
    for N, B in GRID_HI:
        if N <= nmax:
            b = two_rise_bound(N)
            assert b <= B, (N, b, B)
            print("   gridHi N = %d: own bound %d, Lean %d" % (N, b, B))
            n += 1
    print("gridHi: %d entries with N <= %d recomputed, none exceeds the Lean value"
          % (n, nmax))


if __name__ == "__main__":
    if len(sys.argv) == 3 and sys.argv[1] == "--grid-hi":
        check_grid_hi(int(sys.argv[2]))
        sys.exit(0)
    check_structural()
    grid = check_two_rise()
    check_m92(grid)
    check_m93_96(grid)
    print("all checks passed")
