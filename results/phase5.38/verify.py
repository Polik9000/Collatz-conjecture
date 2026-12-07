"""Phase 5.38 verifier: peaks, the return map F and a P-domain lag bound.

Run:  python3 results/phase5.38/verify.py [census_limit]   (do not pass -O)
Exact integer arithmetic only.  Sections match docs/phase5.38-report.md.
"""
import random
import sys

# ---------------------------------------------------------------- §0 checker
# Independent forward checker: plain division loops, no bit tricks and no
# closed formulas.  Everything else below is compared against it.


def ck_exp(x):
    t = 3 * x + 1
    e = 0
    while t % 2 == 0:
        t //= 2
        e += 1
    return e


def ck_U(x):
    t = 3 * x + 1
    while t % 2 == 0:
        t //= 2
    return t


def ck_c(q):
    while ck_exp(q) >= 4:
        q = (q - 1) // 4
    return q


def ck_F(p):
    """Walk the genuine orbit to the next peak q, then reduce it."""
    q = ck_U(p)
    while ck_exp(q) < 2:
        q = ck_U(q)
    return ck_c(q)


# ------------------------------------------------------------ closed formulas

def v(n, b):
    c = 0
    while n % b == 0:
        n //= b
        c += 1
    return c


def kappa(w):
    """3p+1 for the unique p in P with U(p)=w (w odd, 3 does not divide w)."""
    assert w % 2 == 1 and w % 3 != 0
    return (4 if w % 3 == 1 else 8) * w


def run_edge(rho):
    """5.15 run cocycle: rho -> (k, g, u, rho')."""
    k = v(rho + 1, 2)
    u = (rho + 1) >> k
    t = 3**k * u - 1
    g = v(t, 2)
    return k, g, u, t >> g


def F_closed(p):
    """F(p) = (2(3^k u-1)/4^h - 1)/3 with h = floor((g-1)/2)."""
    rho = ck_U(p)
    k, g, u, _ = run_edge(rho)
    h = (g - 1) // 2
    num = 2 * (3**k * u - 1)
    assert num % 4**h == 0
    val = num // 4**h - 1
    assert val % 3 == 0
    return val // 3


def section0():
    assert (ck_F(9), ck_F(17), ck_F(13)) == (17, 13, 1)
    # raw peak of the last transition is 5
    q = ck_U(13)
    while ck_exp(q) < 2:
        q = ck_U(q)
    assert q == 5 and ck_c(5) == 1 and ck_exp(1) == 2
    n = 0
    for p in range(1, 200001, 2):
        if ck_exp(p) not in (2, 3):
            continue
        n += 1
        assert kappa(ck_U(p)) == 3 * p + 1
        f = ck_F(p)
        assert f == F_closed(p) and ck_exp(f) in (2, 3)
        assert ck_U(f) == run_edge(ck_U(p))[3]
    # domain of c: a(q)>=4 forces q = 5 mod 16, so (q-1)/4 is a positive odd peak
    for q in range(1, 100001, 2):
        if ck_exp(q) >= 4:
            assert q % 16 == 5
            r = (q - 1) // 4
            assert r % 2 == 1 and r >= 1 and ck_U(r) == ck_U(q)
            assert ck_exp(r) == ck_exp(q) - 2
    print("§0 checker, F = run successor in the kappa order: ok (%d peaks)" % n)


# ------------------------------------------------------ §1 telescoping block

def u_word(x, steps):
    """Exponents and remainder: U^steps(x) = (3^steps x + R)/2^S."""
    R, S, word = 0, 0, []
    for _ in range(steps):
        e = ck_exp(x)
        R = 3 * R + 2**S
        S += e
        word.append(e)
        x = ck_U(x)
    return word, S, R, x


def section1():
    rng = random.Random(538)
    checked = 0
    for _ in range(3000):
        p = rng.randrange(1, 10**12, 2)
        if ck_exp(p) not in (2, 3):
            continue
        a0 = ck_exp(p)
        rho0 = ck_U(p)
        rho, K = rho0, 0
        cur = p
        for j in range(1, 7):
            k, g, u, nxt = run_edge(rho)
            # compatibility: a(next) is fixed by the parity of g
            a_next = 2 if g % 2 == 1 else 3
            assert nxt % 3 == (1 if g % 2 else 2)
            h = (g - 1) // 2
            assert g == 2 * h - 1 + a_next
            K += k
            rho = nxt
            cur = ck_F(cur)
            assert ck_exp(cur) == a_next and ck_U(cur) == rho
            word, S, R, end = u_word(rho0, K)
            assert end == rho
            # 3F^j(p)+1 = 2^(a_j) rho_j and the exact test
            assert 3 * cur + 1 == 2**a_next * (3**K * rho0 + R) // 2**S
            lhs = 2**a_next * (3**K * rho0 + R) < 2**(S + a0) * rho0
            assert lhs == (cur < p)
            # trimming only shifts powers of two: compare with rho_j < rho_0
            assert (cur < p) == (2**a_next * rho < 2**a0 * rho0)
            checked += 1
    print("§1 block test and endpoint telescoping: ok (%d returns)" % checked)


# ------------------------------------------- §2 Theorem A (P-domain lag bound)

def climb(y):
    xs = [y]
    while ck_exp(xs[-1]) == 1:
        xs.append(ck_U(xs[-1]))
    return xs          # x_0..x_l, the last one is the peak q


def entries_below(y, p, sites, max_depth_of_site, first_one_skip=True):
    """All m in P, m < p, m != p, with U^r(m) = sites[i], r <= bound(i).

    Exact inverse DFS on positive integers.  Prunes with
    P_b(v)+1 >= (2/3)(v+1).  Returns list of (m, r, i)."""
    out = []
    for i, x in enumerate(sites):
        maxr = max_depth_of_site(i)
        stack = [(x, 0)]
        while stack:
            val, r = stack.pop()
            if r == maxr or val % 3 == 0:
                continue     # multiples of three have no odd predecessor
            rem = maxr - r - 1
            b = 0
            while True:
                b += 1
                if first_one_skip and r == 0 and i >= 1 and b == 1:
                    continue     # that edge is the climb itself (site i-1)
                num = 2**b * val - 1
                if num % 3:
                    continue
                w = num // 3
                # every leaf below w is >= (2/3)^rem (w+1) - 1
                if b >= 2 and (w + 1) * 2**rem >= (p + 1) * 3**rem:
                    break
                if b in (2, 3) and w < p:
                    out.append((w, r + 1, i))
                stack.append((w, r + 1))
    return out


def section2():
    # (a) brute force forward: every m in P below p, forward D+l steps
    P = [m for m in range(1, 140001, 2) if ck_exp(m) in (2, 3)]
    tested = 0
    for y in range(7, 100000, 6):          # y = 1 mod 6
        if v(y + 1, 2) < 2:
            continue
        D = v(y - 1, 3)
        p = (4 * y - 1) // 3
        xs = climb(y)
        where = {x: i for i, x in enumerate(xs)}
        for m in P:
            if m >= p:
                break
            z = m
            for r in range(1, D + len(xs) + 1):
                z = ck_U(z)
                if z in where:
                    assert r - where[z] > D, (y, m, r)
                    break
        tested += 1
        if tested == 250:
            break
    # (a') climbs of length zero (y = 1 mod 4): proper branches, r >= 1
    tested0 = 0
    for y in range(13, 100000, 12):        # y = 1 mod 12
        D = v(y - 1, 3)
        p = (4 * y - 1) // 3
        for m in P:
            if m >= p:
                break
            z = m
            for r in range(1, D + 1):
                z = ck_U(z)
                assert z != y, (y, m, r)
        tested0 += 1
        if tested0 == 250:
            break
    # r = 0 is excluded in Theorem A: y itself can lie in P below p
    assert ck_exp(13) == 3 and (4 * 13 - 1) // 3 == 17 and ck_U(17) == 13
    # (b) inverse search at larger D, lag up to D (+0) at every climb site
    rng = random.Random(5)
    big = 0
    for D in range(1, 9):
        for _ in range(12):
            while True:
                y = 1 + 3**D * rng.randrange(2, 10**9, 2)
                if v(y - 1, 3) == D and v(y + 1, 2) >= 2:
                    break
            p = (4 * y - 1) // 3
            xs = climb(y)
            bad = entries_below(y, p, xs, lambda i: i + D)
            assert not bad, (y, bad[:3])
            big += 1
    # (c) sharpness check of the hypothesis: y = 1 mod 3 is needed; at
    # y = 2 mod 3 the depth-two branch below p exists unless y = 5 mod 9.
    seen = 0
    for y in range(5, 20000, 6):
        x1 = (2 * y - 1) // 3
        p = (8 * y - 1) // 3
        assert ck_exp(p) == 3 and ck_U(p) == y
        if x1 % 3:
            c = 2 if x1 % 3 == 1 else 3
            m = (2**c * x1 - 1) // 3
            assert ck_exp(m) == c and ck_U(ck_U(m)) == y and m < p
            seen += 1
        else:
            assert y % 9 == 5
    print("§2 Theorem A: brute force %d+%d starts, inverse search %d starts; "
          "a(p)=3 side branch %d: ok" % (tested, tested0, big, seen))


# ----------------------------------------------- §3 Theorem B (CRT families)

def realize(word, D, extra=0):
    """Least y (beyond `extra` lifts) with U-exponent word `word` and
    y = 1 mod 3^D.  Built backward from the endpoint z."""
    n = len(word)
    S = sum(word)
    # reverse remainder: y = (2^S z - R)/3^n
    R = 0
    s = 0
    for b in word:          # forward remainder, as in u_word
        R = 3 * R + 2**s
        s += b
    mod = 3**(n + D)
    z = (R + 3**n) * pow(2, -S, mod) % mod
    if z % 2 == 0:
        z += mod
    z += 2 * mod * extra
    y = (2**S * z - R) // 3**n
    assert (2**S * z - R) % 3**n == 0
    return y


def survivor(D, J, ell, k1, extra=0):
    word = [1] * ell + [2]
    for _ in range(J - 1):
        word += [1] * (k1 - 1) + [2]
    y = realize(word, D, extra)
    assert u_word(y, len(word))[0] == word
    assert v(y - 1, 3) >= D
    p = (4 * y - 1) // 3
    return p, y, len(word)


def check_survivor(p, y, T, D, J):
    assert ck_exp(p) == 2 and ck_U(p) == y
    f = p
    for _ in range(J):
        f = ck_F(f)
        assert f > p
    states = [y]
    for _ in range(T):
        states.append(ck_U(states[-1]))
    bad = entries_below(y, p, states, lambda i: D, first_one_skip=False)
    assert not bad, bad[:3]
    return states


def section3():
    rows = []
    for (D, J, ell, k1) in [(1, 2, 3, 2), (2, 3, 4, 3), (3, 3, 5, 2),
                            (4, 2, 6, 4), (5, 2, 7, 2), (6, 2, 8, 3),
                            (8, 2, 10, 2)]:
        for extra in (1, 0):
            p, y, T = survivor(D, J, ell, k1, extra)
            check_survivor(p, y, T, D, J)
        rows.append((D, J, ell, p))
    # it is only a finite delay: the fixed survivor eventually descends
    p, y, T = survivor(3, 3, 5, 2)
    f, j = p, 0
    while f >= p:
        f = ck_F(f)
        j += 1
    for D, J, ell, pp in rows:
        print("   D=%d J=%d l=%d  p=%d" % (D, J, ell, pp))
    print("§3 Theorem B survivors verified exactly; e.g. p=%d descends "
          "first at F^%d = %d" % (p, j, f))
    return p


# ----------------------------------------- §4 loops of the relaxed graph

def section4():
    # (k,g) = (2,1) is the run edge of -5: -5 -> -7 -> -5
    assert run_edge_signed(-5) == (2, 1, -5)
    for J in (5, 20, 60):
        word = [1, 2] * J
        extra = 0
        while realize(word, 0, extra) % 3 == 0:
            extra += 1
        rho = realize(word, 0, extra)
        p = (kappa(rho) - 1) // 3
        f, prev = p, p
        for _ in range(J):
            f = ck_F(f)
            assert run_edge(ck_U(prev))[:2] == (2, 1)
            prev = f
        kap = [3 * p + 1]
        r = rho
        for _ in range(J):
            r = run_edge(r)[3]
            kap.append(kappa(r))
        # g = 1 is odd, so a_j = 2 for j >= 1 and kappa grows by about 9/8;
        # only the first comparison can lose the endpoint factor 2^(a_0-2)
        assert all(kap[i + 1] > kap[i] for i in range(1, J))
        assert all(r % 3 == 1 for r in [run_edge(rho)[3]])
        # 2-adic convergence of the realizers to -5 along the word
        assert (rho + 5) % 2**(3 * J) == 0
    print("§4 (2,1)^J realized by positive starts, 2-adic limit -5: ok")


def run_edge_signed(rho):
    k = v(rho + 1, 2)
    u = (rho + 1) // 2**k
    t = 3**k * u - 1
    g = v(t, 2)
    return k, g, t // 2**g


# ------------------------------------------------------- §5 small census

def section5(limit):
    worst = (0, None)
    hist = {}
    rescued = None
    for p in range(3, limit, 2):
        if ck_exp(p) not in (2, 3):
            continue
        f, j = p, 0
        while f >= p:
            f = ck_F(f)
            j += 1
        hist[j] = hist.get(j, 0) + 1
        if j > worst[0]:
            worst = (j, p)
        if rescued is None and ck_exp(p) == 3 and j >= 3:
            y = ck_U(p)
            x1 = (2 * y - 1) // 3
            if x1 % 3:
                c = 2 if x1 % 3 == 1 else 3
                rescued = (p, j, (2**c * x1 - 1) // 3)
    print("§5 P-order delay census below %d: max j=%d at p=%d; "
          "histogram %s" % (limit, worst[0], worst[1],
                            sorted(hist.items())[:8]))
    print("   side branch beats F: p=%d needs j=%d, branch member %d" % rescued)
    return worst


if __name__ == "__main__":
    try:
        assert False
        sys.exit("run with assertions enabled")
    except AssertionError:
        pass
    section0()
    section1()
    section2()
    section3()
    section4()
    lim = int(sys.argv[1]) if len(sys.argv) > 1 else 200000
    section5(lim)
    print("all checks passed")
