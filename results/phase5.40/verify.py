"""Phase 5.40 verifier: Collatz m-cycles, reconstruction of Simons-de Weger
(m <= 68) and Hercher (m <= 91), and the bottleneck of Hercher's method.

Run:  python3 results/phase5.40/verify.py          (do not pass -O)

Sections match docs/phase5.40-report.md.  No float is used in any certified
inequality.  Real numbers (log 2, log 3, delta = log 3 / log 2, exp, log) are
enclosed in intervals with Fraction endpoints, rounded outward to the dyadic
grid 2^-PREC after every operation.  Floats appear only to *guess* a
threshold, which is then certified with intervals (guess-then-certify).

Edge cases are run, not filtered: m = 1, the start K = 1 of the iteration,
small odd n (including n = 1 and n = 3) in the trajectory lemmas, the trivial
cycle {1, 2} and the negative cycles of the 3n+1 map.

Notation (Hercher, JIS 26 (2023) Article 23.3.5, numbering of the JIS
version): C(n) = n/2 or (3n+1)/2, K odd and L even members of an m-cycle,
delta = log 3/log 2, X0 = a number such that every n <= X0 reaches 1, so
every member of a nontrivial cycle exceeds X0.
"""
import math
import random
import sys
from fractions import Fraction as Fr

if not __debug__:
    raise SystemExit("run without -O: the checks are assert statements")

PREC = 320
SCALE = 1 << PREC


# ------------------------------------------------- §0 rigorous interval reals

def rd(x):
    return Fr(math.floor(x * SCALE), SCALE)


def ru(x):
    return Fr(-math.floor(-x * SCALE), SCALE)


class Iv:
    """Closed interval [lo, hi] with Fraction endpoints."""
    __slots__ = ("lo", "hi")

    def __init__(self, lo, hi=None):
        lo = Fr(lo)
        hi = lo if hi is None else Fr(hi)
        assert lo <= hi
        self.lo, self.hi = lo, hi

    @staticmethod
    def out(lo, hi):
        return Iv(rd(lo), ru(hi))

    def __add__(self, o):
        o = iv(o)
        return Iv.out(self.lo + o.lo, self.hi + o.hi)

    __radd__ = __add__

    def __sub__(self, o):
        o = iv(o)
        return Iv.out(self.lo - o.hi, self.hi - o.lo)

    def __rsub__(self, o):
        return iv(o) - self

    def __neg__(self):
        return Iv(-self.hi, -self.lo)

    def __mul__(self, o):
        o = iv(o)
        p = (self.lo * o.lo, self.lo * o.hi, self.hi * o.lo, self.hi * o.hi)
        return Iv.out(min(p), max(p))

    __rmul__ = __mul__

    def inv(self):
        assert self.lo > 0 or self.hi < 0, "division by an interval containing 0"
        return Iv.out(1 / self.hi, 1 / self.lo)

    def __truediv__(self, o):
        return self * iv(o).inv()

    def __rtruediv__(self, o):
        return iv(o) * self.inv()

    def __pow__(self, k):
        assert isinstance(k, int) and k >= 0 and self.lo >= 0
        r = Iv(1)
        for _ in range(k):
            r = r * self
        return r

    def mid(self):
        return float((self.lo + self.hi) / 2)

    def __repr__(self):
        return "[%.12g, %.12g]" % (float(self.lo), float(self.hi))


def iv(x):
    return x if isinstance(x, Iv) else Iv(x)


def lt(a, b):
    """Certified a < b."""
    return iv(a).hi < iv(b).lo


def atanh_iv(z):
    """atanh(z) for a Fraction 0 <= z <= 1/2, by the odd power series with a
    geometric tail bound sum_{j>=k} z^(2j+1)/(2j+1) <= z^(2k+1)/((2k+1)(1-z^2))."""
    assert 0 <= z <= Fr(1, 2)
    z2 = z * z
    plo = phi = z               # enclosure of z^(2k+1)
    lo = hi = Fr(0)
    k = 0
    eps = Fr(1, SCALE >> 8)
    while True:
        lo += rd(plo / (2 * k + 1))
        hi += ru(phi / (2 * k + 1))
        plo, phi = rd(plo * z2), ru(phi * z2)
        k += 1
        tail = ru(phi / ((2 * k + 1) * (1 - z2)))
        if tail < eps:
            return Iv(lo, hi + tail)


LN2 = 2 * atanh_iv(Fr(1, 3))                  # log 2 = 2 atanh(1/3)
LN3 = LN2 + 2 * atanh_iv(Fr(1, 5))            # log(3/2) = 2 atanh(1/5)
DELTA = LN3 / LN2


def ln_fr(q):
    """Enclosure of log q for a Fraction q > 0."""
    q = Fr(q)
    assert q > 0
    e = q.numerator.bit_length() - q.denominator.bit_length()
    r = q / Fr(2) ** e
    while r >= 2:
        r /= 2
        e += 1
    while r < 1:
        r *= 2
        e -= 1
    if r > Fr(3, 2):            # keep z <= 1/5 for speed
        r /= 2
        e += 1
    z = (r - 1) / (r + 1)
    s = 2 * atanh_iv(abs(z))
    if z < 0:
        s = -s
    return e * LN2 + s


def ln_iv(x):
    x = iv(x)
    return Iv(ln_fr(x.lo).lo, ln_fr(x.hi).hi)


def exp_fr(x):
    """Enclosure of exp(x) for a Fraction x: halve until |y| <= 1/2, Taylor
    series with remainder 2 y^(N+1)/(N+1)!, then square back."""
    x = Fr(x)
    if x < 0:
        return exp_fr(-x).inv()
    j = 0
    while x / Fr(2) ** j > Fr(1, 2):
        j += 1
    ylo, yhi = rd(x / Fr(2) ** j), ru(x / Fr(2) ** j)

    def taylor(y, up):
        s, t, k = Fr(1), Fr(1), 0
        while True:
            k += 1
            t = (ru if up else rd)(t * y / k)
            s += t
            if t < Fr(1, SCALE >> 8):
                break
        if up:
            s += ru(2 * t * y / (k + 1))
        return s

    r = Iv(taylor(ylo, False), taylor(yhi, True))
    for _ in range(j):
        r = r * r
    return r


def exp_iv(x):
    x = iv(x)
    return Iv(exp_fr(x.lo).lo, exp_fr(x.hi).hi)


def check_reals():
    # Independent rational bounds: 2^1000 < 3^631 < 2^1001 etc. pin delta.
    for k in (5, 41, 306, 665, 15601):
        lo = math.floor(k * DELTA.lo)
        hi = math.floor(k * DELTA.hi)
        assert lo == hi
        assert 2 ** lo < 3 ** k < 2 ** (lo + 1)       # exact integer check
    assert lt(Fr(3, 2), DELTA) and lt(DELTA, Fr(8, 5))
    # exp/log consistency on a few rationals
    for q in (Fr(1, 3), Fr(7), Fr(10) ** 21, Fr(162, 97) * 695 * 2 ** 60):
        e = exp_iv(ln_fr(q))
        assert e.lo <= q <= e.hi and e.hi - e.lo < q * Fr(1, 2 ** 250)
    assert DELTA.hi - DELTA.lo < Fr(1, 2 ** 300)
    print("§0 reals: log2, log3, delta enclosed to width < 2^-300; "
          "exp(log q) contains q; 2^floor(k delta) < 3^k checked exactly")


# --------------------------------------------- §1 continued fraction of delta

def cf_of_interval(lo, hi):
    a = []
    while True:
        fl, fh = math.floor(lo), math.floor(hi)
        if fl != fh:
            return a
        a.append(fl)
        lo, hi = lo - fl, hi - fl
        if lo == 0:
            return a
        lo, hi = 1 / hi, 1 / lo


CF = cf_of_interval(DELTA.lo, DELTA.hi)
PQ = []                         # (p_n, q_n), n = 0, 1, ...
_p2, _q2, _p1, _q1 = 0, 1, 1, 0
for _a in CF:
    _p, _q = _a * _p1 + _p2, _a * _q1 + _q2
    PQ.append((_p, _q))
    _p2, _q2, _p1, _q1 = _p1, _q1, _p, _q


def above(n):
    """+1 if p_n/q_n > delta, -1 if below (certified)."""
    p, q = PQ[n]
    d = p - q * DELTA
    assert d.lo > 0 or d.hi < 0
    return 1 if d.lo > 0 else -1


def simplest(lo, hi):
    """Fraction with the least denominator in the open interval (lo, hi),
    0 <= lo < hi, hi = None meaning +infinity (Stern-Brocot descent)."""
    n = math.floor(lo) + 1
    if hi is None or n < hi:
        return Fr(n)
    f = math.floor(lo)
    inner = simplest(1 / (hi - f), None if lo == f else 1 / (lo - f))
    return f + 1 / inner


def check_cf():
    assert len(CF) >= 80 and PQ[-1][1] > 10 ** 40
    assert CF[:15] == [1, 1, 1, 2, 2, 3, 1, 5, 2, 23, 2, 2, 1, 1, 55]    # SW §1.3
    assert PQ[19][1] == 397573379 and PQ[20][1] == 6189245291 \
        and PQ[21][1] == 6586818670                                    # SW Cor. 2
    for n in range(len(PQ) - 1):
        assert above(n) == (1 if n % 2 else -1)                        # SW L.9(d)
        p, q = PQ[n]
        q1 = PQ[n + 1][1]
        e = (p - q * DELTA) * above(n)
        assert lt(Fr(1, q + q1), e) and lt(e, Fr(1, q1))               # SW L.9(b)
    # Lemma 22 (Hercher): brute force on random small intervals
    rng = random.Random(540)
    for _ in range(3000):
        a = Fr(rng.randrange(1, 4000), rng.randrange(1, 400))
        b = a + Fr(rng.randrange(1, 300), rng.randrange(1, 9000))
        s = simplest(a, b)
        assert a < s < b
        q = 1
        while not any(a < Fr(p, q) < b for p in range(math.floor(a * q), math.floor(b * q) + 1)):
            q += 1
        assert q == s.denominator
    print("§1 continued fraction: %d partial quotients of delta; a_0..a_14 and "
          "q_19..q_21 match Simons-de Weger; Lemma 9(b),(d) on all convergents; "
          "least-denominator routine = brute force on 3000 intervals" % len(CF))


# ---------------------------------- §2 structural lemmas (finite computation)

def C(n):
    return n // 2 if n % 2 == 0 else (3 * n + 1) // 2


def climb(n):
    """For odd n: k (exact o-steps), the peak C^k(n), l (exact e-steps), next
    local minimum, and T(n) = sum_{t<k} 1/C^t(n)."""
    k, x, T = 0, n, Fr(0)
    while x % 2:
        T += Fr(1, x)
        x = C(x)
        k += 1
    peak, l = x, 0
    while x % 2 == 0:
        x //= 2
        l += 1
    return k, peak, l, x, T


def check_structural(N=1 << 14):
    lemma20_fail = []
    for n in range(1, N, 2):
        k, peak, l, nxt, T = climb(n)
        # Lemma 8: n = a 2^k - 1, a odd, and C^k(n) = a 3^k - 1
        a = (n + 1) >> k
        assert (n + 1) % (1 << k) == 0 and a % 2 == 1 and peak == a * 3 ** k - 1
        assert n >= 2 ** k - 1
        # Remark 7: T(n) < 3/n
        assert T < Fr(3, n)
        # Lemma 9: if l >= 2 then C^(k+2)(n) = C^(k+1)((n-1)/2)
        if l >= 2:
            x, y = n, (n - 1) // 2
            for _ in range(k + 2):
                x = C(x)
            for _ in range(k + 1):
                y = C(y)
            assert x == y
        # Lemma 20 core: next minimum <= (n+1)^delta / 2, and < n^delta for n > 3
        assert 2 * nxt <= peak
        assert 2 * nxt < (n + 1) * 3 ** k // 2 ** k + 1       # a 3^k = (n+1)(3/2)^k
        if nxt * nxt >= n ** 3:                                 # n^delta > n^1.5
            if not lt(ln_fr(nxt), DELTA * ln_fr(n)):
                lemma20_fail.append(n)
    assert lemma20_fail == [1], lemma20_fail    # n = 1: next min 1 = 1^delta; X0 > 3 needed
    # residue identities used in Corollary 13 (k=3, l=1) and Lemma 26
    for a in range(0, 200):
        n = 16 * a + 7
        k, peak, l, nxt, _ = climb(n)
        assert k == 3 and peak == 54 * a + 26
        assert (l == 1) == (a % 2 == 0)          # l = 1 forces a even
        if l == 1:
            assert nxt == 27 * a + 13
    print("§2 trajectory lemmas for all odd n < %d: Lemma 8, Remark 7, Lemma 9 "
          "(merger), Lemma 20 (fails only at n = 1, which needs X0 > 3)" % N)


def check_hercher_constants():
    """Exact rational steps of Lemma 11, Lemma 12, Corollary 13, Theorem 14."""
    f = Fr
    assert f(5, 3) < f(35, 18) and 3 + 3 * f(8, 27) == f(35, 9) and f(3, 2) < f(35, 18)
    assert f(3) + (2 - 1) * f(35, 18) == f(35 * 2 + 19, 18)
    # Corollary 13
    c = f(97, 54)
    assert f(5, 3) < c and f(3, 2) < c
    assert 3 + 3 * f(16, 81) == f(97, 27) == 2 * c
    assert 1 + f(2, 3) + f(4, 9) == f(19, 9) and f(19, 9) * f(27, 32) == f(57, 32) < c
    assert f(32 * 1 - 160 + 189, 27) > 0      # n_i >= (32 X0 + 29)/27 > 32 X0/27
    assert f(5, 3) * f(16, 27) == f(80, 81) < 1 and f(19, 9) + 1 == f(28, 9) < 2 * c
    assert f(35, 9) * f(16, 27) == f(560, 243)
    assert f(19, 9) + f(560, 243) == f(1073, 243) < 3 * c
    # Theorem 14: tails of length 0, 1, 2
    for m1 in range(2, 50):
        assert c * m1 <= (97 * m1 + 73) * f(1, 54)
        assert c * (m1 - 1) + 3 == f(97 * m1 + 65, 54)
        assert c * (m1 - 2) + f(89, 18) == f(97 * m1 + 73, 54)
    assert f(35 * 2 + 19, 18) == f(89, 18)
    print("§2 Hercher Lemma 11, 12, Corollary 13, Theorem 14: every rational "
          "inequality in the proofs re-checked exactly")


def check_cycle_identity():
    """Theorem 16 identity 2^(K+L) = prod_{odd n}(3 + 1/n) on actual cycles of
    the 3n+1 map (the trivial cycle and the three negative cycles), and the
    inequality chain of Theorem 16 on the positive one."""
    for start in (1, -1, -5, -17):
        cyc, x = [], start
        while True:
            cyc.append(x)
            x = C(x)
            if x == start:
                break
        odd = [n for n in cyc if n % 2]
        K, L = len(odd), len(cyc) - len(odd)
        prod = Fr(1)
        for n in odd:
            prod *= 3 + Fr(1, n)
        assert prod == 2 ** (K + L), (start, cyc)
        if start == 1:
            assert (K, L) == (1, 1)
            mu = sum(Fr(1, n) for n in odd) / K
            r = Fr(K + L, K)
            assert lt(DELTA, r) and lt(r, DELTA + mu / (3 * LN2))
    print("§2 Theorem 16 identity on the cycles through 1, -1, -5, -17; "
          "the trivial cycle satisfies the chain and is excluded only by n_i > X0")


def check_corrigendum_heuristic():
    """Heuristic sanity check (sampling, floats): on the polytope of the
    corrigendum, S = sum 3/(2^x_i - 1) never exceeds 3/(2^v-1)+3(m2-1)/(2^(dv)-1)."""
    d = float(DELTA.lo)
    rng = random.Random(5)
    worst = 0.0
    for m2 in range(1, 7):
        for _ in range(4000):
            s = rng.uniform(1.2, 3.0) * (d ** m2 - 1) / (d - 1) + 1
            x = [rng.uniform(1, 6)]
            for _ in range(m2 - 1):
                x.append(rng.uniform(1, d * x[-1]))
            if m2 > 1 and x[0] > d * x[-1]:
                continue
            t = sum(x)
            if t < s:
                x = [xi * s / t for xi in x]
            v = s * (d - 1) / (d ** m2 - 1)
            S = sum(3 / (2 ** xi - 1) for xi in x)
            B = 3 / (2 ** v - 1) + 3 * (m2 - 1) / (2 ** (d * v) - 1)
            worst = max(worst, S / B)
    assert worst <= 1 + 1e-9, worst
    print("§2 corrigendum vertex claim: 24000 random feasible points, max S/bound "
          "= %.4f (heuristic sanity check only)" % worst)


# ---------------------------------- §3 Simons-de Weger upper bound for K

def float_root(fun, x0):
    """Largest x >= x0 with fun(x) >= 0 for a function concave in log-space;
    floats, used only as a guess."""
    lo, hi = x0, x0
    while fun(hi) >= 0:
        hi *= 2
    for _ in range(200):
        mid = (lo + hi) / 2
        if fun(mid) >= 0:
            lo = mid
        else:
            hi = mid
    return hi


def certify_threshold(lnA, alpha, c_log, c_const, guess):
    """Find an integer X >= guess-ish with
         h(X) = lnA - alpha*ln2*X + c_log*ln X + c_const < 0  and
         h'(X) = -alpha*ln2 + c_log/X < 0,
    both certified; h is concave, so h < 0 on [X, inf)."""
    X = int(guess * (1 + 1e-9)) + 2
    for _ in range(200):
        h = lnA - alpha * LN2 * X + c_log * ln_fr(X) + c_const
        hp = c_log / iv(X) - alpha * LN2
        if h.hi < 0 and hp.hi < 0:
            return X
        X = int(X * (1 + 1e-6)) + 1
    raise AssertionError("threshold not certified")


RHIN_C = Fr(133, 10)            # SW Lemma 12 (Rhin 1987): Lambda > exp(-13.3(0.46057+log K))
RHIN_D = Fr(46057, 100000)


def sw_upper(m, X0, info=None):
    """Certified integer U(m, X0) with K < U for every nontrivial m-cycle whose
    minimum exceeds X0 (SW 2010, Lemma 7 + Lemma 12 (Rhin) + Lemma 16).
    Returns min(K1-type bound, K2-type bound)."""
    D = DELTA
    Dm = D ** m
    alpha = (D - 1) / (Dm - 1) if m > 1 else Iv(1)
    l1 = ln_fr(1 + Fr(1, X0))
    # c_m = ((1+1/X0)^m b^E)^alpha, b = (1+1/X0) 2^(-1/delta),
    # E = delta/(delta-1) * ((delta^m-1)/(delta-1) - m)    (re-derived in report §3)
    if m == 1:
        lncm = l1
    else:
        expo_b = D / (D - 1) - m * D / (Dm - 1)
        lncm = m * alpha * l1 + expo_b * (l1 - LN2 / D)
    lnA = ln_fr(m) + lncm
    am, Am = alpha.mid(), lnA.mid()
    ln2f = math.log(2)
    # K1: Lemma 7 vs Lemma 12 (Rhin)
    g1 = float_root(lambda x: Am - am * ln2f * x + 13.3 * (0.46057 + math.log(x)), 2.0)
    X1 = certify_threshold(lnA, alpha, Iv(RHIN_C), RHIN_C * RHIN_D, g1)
    # A(m) = max a_{n+1} over convergents above delta with q_n < X1
    assert PQ[-1][1] > X1, "continued fraction too short"
    A = max(CF[n + 1] for n in range(len(PQ) - 1) if PQ[n][1] < X1 and above(n) > 0)
    # K2: m c_m 2^(-alpha K) K < log2/(A+2)  (SW Lemma 16 with Lemma 9(a),(b))
    lnc = -ln_iv(LN2 / (A + 2))
    g2 = float_root(lambda x: Am - am * ln2f * x + math.log(x) - math.log(ln2f / (A + 2)), 2.0)
    X2 = certify_threshold(lnA, alpha, Iv(1), lnc, g2)
    if info is not None:
        info.update(K1=X1, A=A, K2=X2, cm=exp_iv(lncm))
    return min(X1, X2)


def sw_lower(m, X0):
    """SW Lemma 10: the largest n with q_n + q_{n+1} <= log2 * X0/m gives
    K > q_n.  Returns (n, q_n)."""
    best = None
    for n in range(4, len(PQ) - 1):
        if (PQ[n][1] + PQ[n + 1][1]) * m <= LN2.lo * X0:
            best = (n, PQ[n][1])
    return best


X0_SW = 5 * 2 ** 60


def check_simons_de_weger():
    info = {}
    sw_upper(2, X0_SW, info)
    c2 = info["cm"]
    assert abs(c2.mid() - 0.76479) < 1e-5                       # SW §3.4
    table = {68: 4.2776e15, 90: 1.3388e20, 91: 2.1408e20, 100: 1.4582e22, 64: 6.4742e14, 67: 2.6686e15}
    for m, k2 in table.items():
        info = {}
        sw_upper(m, X0_SW, info)
        assert info["A"] == 55
        assert k2 * 0.9999 < info["K2"] < k2 * 1.0001, (m, info["K2"], k2)
    # SW Corollary 11 rows (the boundaries of each row)
    rows = [(1, 6, 34), (7, 10, 33), (11, 29, 32), (30, 333, 31), (334, 640, 30),
            (641, 4367, 29), (4368, 8262, 28), (8263, 62412, 27)]
    for a, b, n in rows:
        assert sw_lower(a, X0_SW)[0] == n and sw_lower(b, X0_SW)[0] == n, (a, b, n)
    assert PQ[31][1] > 5.7509e15 and PQ[34][1] > 2.6711e17
    # SW Lemmas 15 and 17: no m-cycle for 1 <= m <= 68 (K2 < q_n < K); m = 69 fails
    ok = []
    for m in range(1, 70):
        U = sw_upper(m, X0_SW)
        n, q = sw_lower(m, X0_SW)
        ok.append(U - 1 <= q)          # K > q_n and K < U impossible
    assert all(ok[:68]) and not ok[68]
    print("§3 Simons-de Weger 2010 with X0 = 5*2^60: c_2 = %.5f, K2(68), K2(90), "
          "K2(91), K2(100) within 1e-4 of their table, Corollary 11 rows match; "
          "reproduced: no m-cycle for 1 <= m <= 68, method fails at m = 69" % c2.mid())


# ------------------------------------------ §4 Hercher's iteration (Thm 23)

class Ctx:
    def __init__(self, X0):
        self.X0 = X0
        self.log2X = ln_fr(Fr(162, 97) * X0) / LN2          # log2(162/97 X0)
        self.G = [None, Iv(1)]                               # G[j] = (delta^j-1)/(delta-1)
        p = Iv(1)
        for _ in range(2, 400):
            p = p * DELTA
            self.G.append(self.G[-1] + p)


def eps_bound(m, m2, K, ctx):
    """Upper bound (Fraction) for (K+L)/K - delta given K >= K, from
    Corollary 17 (m2 = 0) or Theorem 21 with the corrigendum (m2 >= 1);
    None if m2 is not admissible for this K."""
    X0 = ctx.X0
    if m2 == 0:
        S = Fr(97 * m, 54 * X0)
    else:
        G = ctx.G[m2]
        if not G.hi * ctx.log2X.hi <= Fr(m2 * K, m):
            return None
        v = min(rd(Fr(m2 * K, m) / G.hi), Fr(4096))    # v >= this (capped: 2^v only shrinks the bound)
        fv = math.floor(v)
        B = Fr(2) ** fv * (1 + (v - fv) * LN2.lo) - 1    # 2^v - 1 >= B  (e^t >= 1+t)
        assert B >= 1
        s = math.isqrt(math.floor(B))
        tail = 3 / B + Fr(3 * (m2 - 1)) / (B * s)        # (2^v-1)^delta >= B^(3/2) >= B s
        r = m - m2
        first = Fr(0) if r == 0 else (Fr(3, X0) if r == 1 else Fr(97 * r + 73, 54 * X0))
        S = first + tail
    return ru(S / (3 * K * LN2.lo))


def hercher_run(m, X0, K0=1, upper=None, trace=None):
    """Iterate Theorem 21 + Lemma 22 from the lower bound K >= K0.
    Returns the final lower bound (K >= value)."""
    ctx = X0 if isinstance(X0, Ctx) else Ctx(X0)
    K = K0
    while True:
        best = None
        for m2 in range(0, m + 1):
            e = eps_bound(m, m2, K, ctx)
            if e is not None and (best is None or e <= best[0]):
                best = (e, m2)
        e, m2 = best
        q = simplest(DELTA.lo, DELTA.hi + e).denominator     # K >= q (Lemma 22)
        if trace is not None:
            trace.append((K, m2, e, q))
        if q <= K or (upper is not None and q >= upper):
            return max(K, q)
        K = q


def proves(m, X0, U=None):
    ctx = Ctx(X0)
    if U is None:
        U = sw_upper(m, X0)
    Kf = hercher_run(m, ctx, upper=U)
    return Kf >= U, Kf, U


X0_JIS = 695 * 2 ** 60          # Hercher, JIS version, Definition 4
X0_ARXIV = 704 * 2 ** 60        # Hercher, arXiv v3
X0_SW_UPPER = X0_SW             # SW's Theorem 3(d) bound used by Hercher


def check_hercher():
    # trace from Hercher's own start K > 7e11 (SW Thm 3(d)), m = 91
    tr = []
    hercher_run(91, X0_JIS, K0=7 * 10 ** 11, trace=tr)
    print("§4 Hercher Theorem 23 trace, m = 91, X0 = 695*2^60, start K > 7e11:")
    for K, m2, e, q in tr:
        print("    K >= %.3e   m2 = %2d   eps <= %.2e   ->  K >= %.3e" % (K, m2, e, q))
    m2seq = [t[1] for t in tr]
    assert m2seq[:7] == [47, 67, 77, 82, 86, 88, 91], m2seq   # Hercher's printed sequence
    assert tr[6][3] > 7.94e21
    # bootstrap from K = 1 instead of SW's 7e11: same conclusion
    results = {}
    for X0, name in ((X0_JIS, "695*2^60"), (X0_ARXIV, "704*2^60")):
        bad = [m for m in range(1, 92) if not proves(m, X0)[0]]
        assert bad == [], bad
        ok92, K92, U92 = proves(92, X0)
        results[name] = (ok92, K92, U92)
        print("§4 reproduced with X0 = %s from K >= 1: no m-cycle for 1 <= m <= 91; "
              "m = 92: K >= %.3e vs K < %.3e -> %s"
              % (name, K92, U92, "excluded" if ok92 else "NOT excluded"))
        assert not ok92
    # Hercher's comparison bound K < 2.2e20 at m = 91 (SW 1.4784 m delta^m)
    assert sw_upper(91, X0_SW) < 2.2e20
    return results


# ------------------------------------------- §5 bottleneck and thresholds

def min_x0(m, unit=2 ** 60, guess=1, kmax=2 ** 40):
    """Least k (on the grid k*unit) for which the method excludes m-cycles,
    found by a bracket search started at guess; certified: success at k and
    failure at k-1 are both re-checked."""
    step = 1024
    if proves(m, guess * unit)[0]:
        hi = guess
        lo = max(guess - step, 0)
        while lo > 0 and proves(m, lo * unit)[0]:
            hi, lo, step = lo, max(lo - 2 * step, 0), 2 * step
    else:
        lo = guess
        hi = guess + step
        while not proves(m, hi * unit)[0]:
            lo, hi, step = hi, hi + 2 * step, 2 * step
            assert hi <= kmax
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if proves(m, mid * unit)[0]:
            hi = mid
        else:
            lo = mid
    assert proves(m, hi * unit)[0] and (hi == 1 or not proves(m, (hi - 1) * unit)[0])
    return hi


def stall(m, X0):
    """Where the iteration stops: final K, the best m2, and what m2 = m needs."""
    ctx = Ctx(X0)
    U = sw_upper(m, X0)
    tr = []
    Kf = hercher_run(m, ctx, upper=U, trace=tr)
    need_full = math.ceil(ctx.G[m].hi * ctx.log2X.hi)      # K needed for m2 = m
    m2max = max(j for j in range(1, m + 1) if ctx.G[j].hi * ctx.log2X.hi <= Fr(j * Kf, m)) \
        if ctx.G[1].hi * ctx.log2X.hi <= Fr(Kf, m) else 0
    return Kf, U, tr[-1][1], m2max, need_full


def best_eps(m, K, ctx):
    b = None
    for m2 in range(m + 1):
        e = eps_bound(m, m2, K, ctx)
        if e is not None and (b is None or e < b[0]):
            b = (e, m2)
    return b


def candidates(m, X0):
    """All (K, L) with K_low <= K < U whose ratio (K+L)/K lies in
    (delta, delta + eps(K)): the pairs the method cannot exclude.  Every
    fraction with denominator < U in (delta, delta + eps(K_low)) is visited
    by recursive least-denominator splitting (Lemma 22)."""
    ctx = Ctx(X0)
    U = sw_upper(m, X0)
    Kl = hercher_run(m, ctx, upper=U)
    if Kl >= U:
        return Kl, U, []
    out = []

    def rec(lo, hi):
        f = simplest(lo, hi)
        q = f.denominator
        if q >= U:
            return
        assert f > DELTA.hi            # nothing with a small denominator below delta
        for t in range(-(-Kl // q), (U - 1) // q + 1):
            K = t * q
            e, m2 = best_eps(m, K, ctx)
            if f - DELTA.hi < e:       # not certified excluded
                out.append((K, t * f.numerator - K, m2))
        rec(lo, f)
        rec(f, hi)

    rec(DELTA.lo, DELTA.hi + best_eps(m, Kl, ctx)[0])
    return Kl, U, sorted(out)


X0_BARINA = 2 ** 71 - 1         # Barina 2025: every n < 2^71 converges


def check_barina():
    p43, q43 = PQ[43]
    assert q43 == 205632218873398596256 and CF[44] == 37 and above(43) > 0
    gap = p43 / Fr(q43) - DELTA
    print("§5 input X0 = 2^71 - 1 (Barina 2025), Hercher's method unchanged:")
    for X0 in (X0_BARINA, 2 ** 71):
        bad = [m for m in range(1, 92) if not proves(m, X0)[0]]
        assert bad == []
        ok, K, U = proves(92, X0)
        assert not ok and K == q43
    print("   m <= 91 still excluded; m = 92 NOT excluded: the iteration stops at "
          "K >= q_43 = %d, SW bound K < %.4e" % (q43, U))
    ctx = Ctx(X0_BARINA)
    e, m2 = best_eps(92, q43, ctx)
    print("   bottleneck: p_43/q_43 - delta in %s, a_44 = 37; at K = q_43 the best "
          "eps is %.4e (m2 = %d); m2 = 92 needs K >= %.4e"
          % (gap, e, m2, ctx.G[92].hi * ctx.log2X.hi))
    assert m2 == 91 and lt(gap, e) and lt(q43, ctx.G[92].lo * ctx.log2X.lo)
    # what is left: for m <= 98 only multiples of q_43
    for m in range(92, 99):
        Kl, U, c = candidates(m, X0_BARINA)
        assert c and all(K % q43 == 0 and K + L == (K // q43) * p43 for K, L, _ in c)
        if m == 92:
            assert c == [(q43, p43 - q43, 91)]
        print("   m = %d: %d surviving (K, L), all K = t*q_43 with t <= %d"
              % (m, len(c), max(K // q43 for K, _, _ in c)))


def check_bottleneck(mmax):
    print("§5 Hercher's method, least X0 = k*2^60 that excludes m-cycles "
          "(certified: k works, k-1 fails):")
    print("     m      k   X0 ~ 2^e   X0/2^71   final K       SW bound U")
    out = {}
    k = 15000
    for m in range(92, mmax + 1):
        k = min_x0(m, guess=k + 5000)
        out[m] = k
        Kf, U, m2, m2max, need = stall(m, k * 2 ** 60)
        print("   %3d %7d   2^%.3f   %6.2f   %.3e    %.3e"
              % (m, k, 60 + math.log2(k), k / 2048, Kf, U))
    assert out[92] == 15905 and all(out[m] < out[m + 1] for m in range(92, mmax))
    # a range statement needs every smaller m at the same X0
    assert all(proves(m, out[92] * 2 ** 60)[0] for m in range(1, 93))
    if mmax >= 100:
        assert out[100] == 62740
        assert all(proves(m, out[100] * 2 ** 60)[0] for m in range(1, 101))
        print("   every m <= 92 is excluded at X0 = 15905*2^60 and every m <= 100 "
              "at X0 = 62740*2^60")
    return out


def check_stall_examples():
    print("§5 stall of the iteration at the original input X0 = 695*2^60:")
    for m in (92, 95):
        Kf, U, m2, m2max, need = stall(m, X0_JIS)
        print("   m = %d: iteration fixed point K >= %.3e, best m2 = %d (largest "
              "admissible %d), SW bound K < %.3e; m2 = m would need K >= %.3e"
              % (m, Kf, m2, m2max, U, need))
        assert Kf < U


if __name__ == "__main__":
    mmax = int(sys.argv[1]) if len(sys.argv) > 1 else 100
    check_reals()
    check_cf()
    check_structural()
    check_hercher_constants()
    check_cycle_identity()
    check_corrigendum_heuristic()
    check_simons_de_weger()
    check_hercher()
    check_stall_examples()
    check_barina()
    check_bottleneck(mmax)
    print("all checks passed")
