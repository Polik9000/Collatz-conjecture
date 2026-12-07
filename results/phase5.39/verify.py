"""Phase 5.39 verifier: rules whose depth or window grows with p.

Run:  python3 results/phase5.39/verify.py [census_limit]   (do not pass -O)
Exact integer arithmetic only.  Sections match docs/phase5.39-report.md.
The default census limit is 10**6 (about five seconds in total).  The
report's census table was produced with limits 10**7 and 10**8.

Edge cases are tested, not filtered: r = 0 entries (a window state that is
itself a member of P below p), climbs of length zero, the start p = 1, and
multiples of three (they have no odd predecessor).
"""
import math
import random
import sys

# ---------------------------------------------------------------- §0 checker
# Independent forward checker: plain division loops only.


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
    q = ck_U(p)
    while ck_exp(q) < 2:
        q = ck_U(q)
    return ck_c(q)


def in_P(m):
    return m % 2 == 1 and ck_exp(m) in (2, 3)


def ck_window(p, J):
    """States U^s(y), 0 <= s <= T_J, with y = U(p).  Each state carries its
    label min{j : s <= T_j}: j at rho_j itself, j+1 inside segment j."""
    states = []
    v = ck_U(p)
    j = 0
    start = True               # v = rho_j
    while True:
        states.append((v, j if start else j + 1))
        if start and j == J:
            return states          # v = rho_J, the J-th return state
        if ck_exp(v) >= 2:
            j += 1
            start = True
        else:
            start = False
        v = ck_U(v)


def ck_jstar(p):
    f, j = p, 0
    while f >= p:
        f = ck_F(f)
        j += 1
    return j


def ck_entries(p, J):
    """Brute force: for every m in P with m < p, walk the whole orbit to 1
    and record the least depth r >= 0 at which it meets each window state.
    Returns a list over the window: (return index, least depth or None)."""
    win = ck_window(p, J)
    pos = {}
    for s, (val, j) in enumerate(win):
        pos.setdefault(val, []).append(s)
    best = [None] * len(win)
    for m in range(1, p, 2):
        if not in_P(m):
            continue
        z, r = m, 0
        while True:
            for s in pos.get(z, ()):
                if best[s] is None or r < best[s]:
                    best[s] = r
            if z == 1:
                break
            z = ck_U(z)
            r += 1
    return [(j, best[s]) for s, (val, j) in enumerate(win)]


def ck_entries_exact(p, J, r0):
    """Return indices of window states met by some m in P, m < p, after
    exactly r0 steps (brute force)."""
    win = ck_window(p, J)
    hit = []
    for s, (val, j) in enumerate(win):
        for m in range(1, p, 2):
            if not in_P(m):
                continue
            z = m
            for _ in range(r0):
                z = ck_U(z)
            if z == val:
                hit.append((j, s))
                break
    return hit


def first_entry(e, D=None):
    """(return index, depth) of the first window state with an entry of
    depth <= D (any depth if D is None)."""
    for j, r in e:
        if r is not None and (D is None or r <= D):
            return j, r
    return None


def v(n, b):
    c = 0
    while n % b == 0:
        n //= b
        c += 1
    return c


def kappa(w):
    assert w % 2 == 1 and w % 3 != 0
    return (4 if w % 3 == 1 else 8) * w


def section0():
    # p = 1 is excluded from the induction: its window is {1} and 1 in P.
    assert in_P(1) and ck_U(1) == 1 and ck_F(1) == 1
    # multiples of three have no odd predecessor: (2^b w - 1)/3 never integral
    for w in range(3, 3000, 6):
        assert all((2**b * w - 1) % 3 for b in range(1, 12))
    # the worked chain of 5.38
    assert (ck_F(9), ck_F(17), ck_F(13)) == (17, 13, 1)
    print("§0 checker: ok")


# ------------------------------------------- §1 depth-one entries are only F

def section1():
    """Lemma E1: for odd w with 3 not dividing w, the only m in P with
    U(m) = w is (kappa(w)-1)/3.  Hence depth-one entries first occur at
    the j*-th return, and J_1(p) = min(j*(p), J_0(p))."""
    for w in range(1, 20001, 2):
        preds = []
        for m in range(1, 8 * w + 1, 2):     # U(m) = w forces 3m+1 <= 8w
            if in_P(m) and ck_U(m) == w:
                preds.append(m)
        if w % 3 == 0:
            assert preds == []
        else:
            assert preds == [(kappa(w) - 1) // 3], (w, preds)
        if w > 3000:
            break
    # climb sites i >= 1 are 2 mod 3, so the depth-one entry there is 8x_i
    checked = 0
    for p in range(3, 1500, 2):
        if not in_P(p):
            continue
        js = ck_jstar(p)
        e = ck_entries(p, js)
        # entries of depth exactly one first occur at the j*-th return ...
        exact1 = [j for j, r in ck_entries_exact(p, js, 1)]
        assert exact1 and exact1[0] == js, (p, exact1)
        # ... but r = 0 can come first: then J_1 < j* (e.g. p = 17, y = 13)
        f0 = first_entry(e, 0)
        assert first_entry(e, 1)[0] == min(js, f0[0] if f0 else js)
        checked += 1
    print("§1 Lemma E1 (depth one = F), J_1 = j* by brute force: ok "
          "(%d starts)" % checked)


# -------------------------------- §2 Theorem C: the CRT family, optimized

LAM = math.log(4 / 3) / math.log(3 / 2)        # 0.7095...


def a_min(D, J):
    """Least a with (3/2)^a (3/4)^J (2/3)^D >= 4/3, exactly:
    3^(a+J+1) * 2^D >= 2^(a+2J+2) * 3^D."""
    a = 0
    while 3**(a + J + 1) * 2**D < 2**(a + 2 * J + 2) * 3**D:
        a += 1
    return a


def word_C(D, J):
    return [1] * a_min(D, J) + [2] * J


def realize(word, D, extra=0):
    """Least y (beyond `extra` lifts) with U-exponent word `word` and
    y = 1 mod 3^D; the lifts differ by 2^(S+1) 3^D."""
    n, S = len(word), sum(word)
    R, s = 0, 0
    for b in word:
        R = 3 * R + 2**s
        s += b
    mod = 3**(n + D)
    z = (R + 3**n) * pow(2, -S, mod) % mod
    if z % 2 == 0:
        z += mod
    z += 2 * mod * extra
    assert (2**S * z - R) % 3**n == 0
    return (2**S * z - R) // 3**n


def u_word(x, steps):
    w = []
    for _ in range(steps):
        w.append(ck_exp(x))
        x = ck_U(x)
    return w


def growth_ok(word, D):
    """min over post-climb prefixes of G_s = 3^s/2^(S_s) >= (4/3)(3/2)^D."""
    ell = 0
    while ell < len(word) and word[ell] == 1:
        ell += 1
    S = 0
    for s, b in enumerate(word, 1):
        S += b
        if s > ell and 3**(s + 1) * 2**D < 4 * 2**S * 3**D:
            return False
    return True


def entries_below(p, sites, maxr):
    """All m in P with m < p and U^r(m) = a site, 0 <= r <= maxr.
    r = 0 is reported too (a site that is itself in P below p).
    Exact inverse DFS; prunes with P_b(v)+1 >= (2/3)(v+1)."""
    out = [(x, 0, x) for x in sites if in_P(x) and x < p]
    for x in sites:
        stack = [(x, 0)]
        while stack:
            val, r = stack.pop()
            if r == maxr or val % 3 == 0:
                continue
            rem = maxr - r - 1
            b = 0
            while True:
                b += 1
                num = 2**b * val - 1
                if num % 3:
                    continue
                w = num // 3
                if b >= 2 and (w + 1) * 2**rem >= (p + 1) * 3**rem:
                    break
                if b in (2, 3) and w < p:
                    out.append((w, r + 1, x))
                stack.append((w, r + 1))
    return out


def check_C(word, D):
    J = sum(1 for b in word if b >= 2)
    assert growth_ok(word, D)
    for extra in (0, 1):
        y = realize(word, D, extra)
        assert y > 1 and y % 2 == 1 and v(y - 1, 3) >= D
        assert u_word(y, len(word)) == word
        p = (4 * y - 1) // 3
        assert in_P(p) and ck_exp(p) == 2 and ck_U(p) == y
        f = p
        for _ in range(J):
            f = ck_F(f)
            assert f > p
        states = [y]
        for _ in range(len(word)):
            states.append(ck_U(states[-1]))
        # window ends at the J-th return
        assert [s for s, (vv, jj) in enumerate(ck_window(p, J))] == \
            list(range(len(word) + 1))
        bad = entries_below(p, states, D)
        assert not bad, bad[:3]
        if extra == 0:
            p0 = p
    return p0


def section2():
    # 2a: the closed form of a_min and the minimality of S among 1/2 words
    for D in range(0, 12):
        for J in range(1, 12):
            a = a_min(D, J)
            assert growth_ok(word_C(D, J), D)
            assert a == 0 or not growth_ok([1] * (a - 1) + [2] * J, D)
            # any valid word with J letters >= 2 has S >= a + 2J
            # (G at the end is at most 3^(S-J)/2^S; we check the bound)
            lo = math.ceil(D + (J + 1) * LAM - 1e-9)
            assert a == lo and a >= D + 2      # a = ceil(D + (J+1) lambda)
    # exhaustive minimality of S for small (D, J) over all words in {1,2,3}
    from itertools import product
    for D in (0, 1, 2):
        for J in (1, 2):
            best = None
            for n in range(1, a_min(D, J) + J + 1):
                for w in product((1, 2, 3), repeat=n):
                    w = list(w)
                    if w[0] != 1 or w[-1] < 2:
                        continue
                    if sum(1 for b in w if b >= 2) != J or not growth_ok(w, D):
                        continue
                    S = sum(w)
                    best = S if best is None else min(best, S)
            assert best == a_min(D, J) + 2 * J, (D, J, best)
    # 2b: explicit survivors, exhaustive inverse search including r = 0
    rows = []
    for (D, J) in [(1, 1), (1, 4), (2, 3), (3, 3), (4, 2), (5, 2), (6, 1),
                   (8, 2), (10, 1)]:
        w = word_C(D, J)
        p = check_C(w, D)
        S = sum(w)
        bound = (4 * 2**(S + 1) * 3**D - 1) // 3
        assert p <= bound
        rows.append((D, J, len(w), S, p))
    # 5.38's word is also covered by the growth condition
    w538 = [1] * 5 + [2] + [1, 2] * 2
    assert growth_ok(w538, 3)
    for D, J, n, S, p in rows:
        print("   D=%d J=%d n=%d S=%d  p=%d  ln p=%.2f" %
              (D, J, n, S, p, math.log(p)))
    # 2c: the slope region: survivors with D >= c_D ln p and J >= c_J ln p
    # whenever c_D ln 6 + c_J (2+LAM) ln 2 < 1 (checked along a ray)
    for D in (20, 40, 80):
        J = D // 2
        y = realize(word_C(D, J), D)
        p = (4 * y - 1) // 3
        S = sum(word_C(D, J))
        assert math.log(p) <= (S + 1) * math.log(2) + D * math.log(3) + 1
        assert y % 3**D == 1 and u_word(y, len(word_C(D, J))) == word_C(D, J)
        print("   ray J=D/2: D=%d ln p=%.1f  D/ln p=%.3f J/ln p=%.3f" %
              (D, math.log(p), D / math.log(p), J / math.log(p)))
    print("§2 Theorem C survivors (any depth <= D, r = 0 included): ok")


# ------------------------------------------------ §3 the fast census

def census(X, DS=(0, 1, 2, 3, 4, 6, 8, 12, 16), sink=None):
    """Shared-tail census.  Members m of P are processed in increasing
    order; best[v] is the least depth r >= 0 with U^r(m) = v over processed
    m.  Before p is inserted its window is scanned, so the data refer to
    members below p only.  Returns per-p records."""
    best = {}
    INF = None
    out = {}
    R0 = [0, 0, 0]
    for m in range(1, X, 2):
        t = 3 * m + 1
        e = (t & -t).bit_length() - 1
        if e not in (2, 3):
            continue
        if m > 1:
            lim = t
            val = t >> e
            j = 0
            jstar = INF
            JD = {}
            jtrue = INF
            depth_first = None
            peak = False
            first = True           # val = rho_0 = y
            y = val
            if e == 2 and m % 2 == 1:
                by = best.get(y)
                R0[2] += 1
                # Theorem A at site 0.  by = 0 is the excluded case r = 0
                # (y itself in P, y < p); then deeper entries are not tested.
                if by == 0:
                    assert ck_exp(y) in (2, 3)
                    R0[0] += 1
                elif by is not None:
                    assert by >= v(y - 1, 3) + 1, (m, by)
                    R0[1] += 1
            while True:
                if peak:
                    j += 1
                    if jstar is None and kappa(val) < lim:
                        jstar = j
                b = best.get(val)
                if b is not None:
                    lab = j if (peak or first) else j + 1
                    if jtrue is None:
                        jtrue, depth_first = lab, b
                    for D in DS:
                        if D not in JD and b <= D:
                            JD[D] = lab
                if jstar is not None and len(JD) == len(DS):
                    break
                tt = 3 * val + 1
                ee = (tt & -tt).bit_length() - 1
                peak = ee >= 2
                first = False
                val = tt >> ee
            assert JD[1] == min(jstar, JD[0])        # Lemma E1, r = 0
            assert jtrue <= JD[0] and jtrue <= jstar
            if sink is None:
                out[m] = (jstar, jtrue, depth_first, JD)
            else:
                sink(m, jstar, jtrue, depth_first, JD)
        # insert m with depth 0 and propagate improvements forward
        val, d = m, 0
        while True:
            b = best.get(val)
            if b is not None:
                while b is not None and d < b:
                    best[val] = d
                    t = 3 * val + 1
                    val = t >> ((t & -t).bit_length() - 1)
                    d += 1
                    b = best.get(val)
                break
            best[val] = d
            t = 3 * val + 1
            val = t >> ((t & -t).bit_length() - 1)
            d += 1
    out["R0"] = R0
    return out


def section3(limit):
    # 3a: the census agrees with brute force on small p, every depth
    small = census(1500)
    small.pop("R0")
    for p, (jstar, jtrue, dfirst, JD) in small.items():
        assert jstar == ck_jstar(p)
        e = ck_entries(p, max(JD.values()))
        assert first_entry(e) == (jtrue, dfirst), (p, e, jtrue)
        for D, jd in JD.items():
            assert first_entry(e, D)[0] == jd, (p, D)
    # 3b: the full census, streamed (records only)
    recF, recT = [], []
    st = {"mF": 0, "mT": 0, "deep": (0, None), "recD": {}}
    pstar = {}

    def sink(p, jstar, jtrue, dfirst, JD):
        if jstar > st["mF"]:
            st["mF"] = jstar
            recF.append((p, jstar))
        if jtrue > st["mT"]:
            st["mT"] = jtrue
            recT.append((p, jtrue, dfirst))
        if dfirst > st["deep"][0]:
            st["deep"] = (dfirst, p)
        for D, jd in list(JD.items()) + [("inf", jtrue)]:
            if jd > st["recD"].get(D, (0,))[0]:
                for J in range(st["recD"].get(D, (0,))[0], jd):
                    pstar.setdefault((D, J), p)
                st["recD"][D] = (jd, p)

    res = census(limit, sink=sink)
    R0 = res.pop("R0")
    maxdepth = st["deep"]
    print("§3 census below %d (Theorem A at site 0 and Lemma E1 checked "
          "on every start)" % limit)
    print("   Theorem A, i = 0: of %d starts with a(p) = 2, %d have an entry "
          "at y, all of lag > D; %d have r = 0 (y in P); %d have none"
          % (R0[2], R0[1], R0[0], R0[2] - R0[0] - R0[1]))
    print("   F-delay records (p, j*):", recF)
    print("   true-delay records (p, J_true, depth):", recT)
    print("   ratios at the last records: j*/ln p = %.3f, J_true/ln p = %.3f"
          % (recF[-1][1] / math.log(recF[-1][0]),
             recT[-1][1] / math.log(recT[-1][0])))
    print("   deepest first entry: depth %d at p=%d" % maxdepth)
    for D in (1, 2, 4, 8, 16, "inf"):
        print("   max J_%s = %d at p=%d;  p*(%s,J) for J=1,3,5,10,20,30,40:"
              % (D, st["recD"][D][0], st["recD"][D][1], D),
              [pstar.get((D, J)) for J in (1, 3, 5, 10, 20, 30, 40)])
    return pstar


# ------------------------------- §4 depth-free certificates, by brute force

def section4(pstar):
    """p*(inf, J): no member of P below p meets the J-window at any depth.
    Re-checked by walking every smaller member of P all the way to 1."""
    done = []
    for J in range(1, 15):
        p = pstar.get(("inf", J))
        if p is None or p > 1000:
            continue
        e = ck_entries(p, J)
        assert first_entry(e) is None, (J, p, e)
        assert ck_jstar(p) > J
        done.append((J, p))
    # p = 41 survives every depth for 14 returns: ln 41 = 3.71
    assert first_entry(ck_entries(41, 14)) is None and ck_jstar(41) == 15
    print("§4 depth-free survivors by brute force:", done)


if __name__ == "__main__":
    try:
        assert False
        sys.exit("run with assertions enabled")
    except AssertionError:
        pass
    lim = int(sys.argv[1]) if len(sys.argv) > 1 else 10**6
    section0()
    section1()
    section2()
    ps = section3(lim)
    section4(ps)
    print("all checks passed")
