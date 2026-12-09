"""Phase 5.43 verifier: finite checks of the lemmas behind the near-smooth
weighted wave-time estimate (docs/phase5.43-report.md).

Run: python3 results/phase5.43/verify.py        (do not pass -O; about 1 min)

Nothing here proves the asymptotic theorem.  It checks, by exact integer
arithmetic on distinct-input prefixes of ordinary orbits (large starts run
until they reach 1), the exact lemmas that the proof uses:
  L1  odd-run count:  (#odd inputs beyond the first of each odd run) >= 2q-N-1
  L2  wave height:    a wave start mu has k = v2(mu+1) odd inputs, the next input is even
  L3  return gap:     for same-colour starts x, y = T^d(x):  2^d y = 3^q x + R,
                      0 < R <= 3^d - 2^d, and, with colours defined by
                      p^v >= mu^(1/(2s)), log y < d (log 2 + 2 s log 3)
  L4  sum of log mu over near-smooth starts <= C N with the explicit C of the report
  L5  the constructed 3,5-pool wave of height 15 (b = 6493)
"""
import math
import random

if not __debug__:
    raise SystemExit("run without -O: the checks are assert statements")


def T(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def v(p, m):
    c = 0
    while m % p == 0:
        m //= p
        c += 1
    return c


def orbit(n):
    xs = [n]
    while xs[-1] != 1:
        xs.append(T(xs[-1]))
    return xs[:-1]  # distinct inputs before the cycle 1 -> 2 -> 1


def waves(xs):
    out = []
    for t, x in enumerate(xs):
        if x & 1 and (t == 0 or not xs[t - 1] & 1):
            k = v(2, x + 1)
            if k >= 2:
                out.append((t, x, k))
    return out


def smooth_part(mu, S):
    sm = 1
    for p in S:
        sm *= p ** v(p, mu)
    return sm


def main():
    rng = random.Random(543)
    pools = [(3,), (3, 5), (3, 5, 7), (5, 7, 11)]
    starts = [rng.getrandbits(bits) | 1 for bits in (200, 600, 1500, 2500)] + [2**257 - 1, 2**500 - 1, 27]
    checked = {"L1": 0, "L2": 0, "L3": 0, "starts_in_class": 0}
    worst = 0.0
    worst4 = 0.0
    for n in starts:
        xs = orbit(n)
        N = len(xs)
        q = sum(x & 1 for x in xs)
        beyond = sum(1 for t in range(1, N) if xs[t] & 1 and xs[t - 1] & 1)
        assert beyond >= 2 * q - N - 1, (n, beyond, q, N)
        checked["L1"] += 1
        ws = waves(xs)
        for t, mu, k in ws:
            if t + k < N:
                assert all(xs[t + j] & 1 for j in range(k)) and xs[t + k] % 2 == 0
            checked["L2"] += 1
        for S in pools:
            s = len(S)
            last = {}
            tot = 0.0
            for t, mu, k in ws:
                sm = smooth_part(mu, S)
                lb = math.log(mu // sm) if mu // sm > 1 else 0.0
                if math.log(mu) < 4 or lb > math.sqrt(math.log(mu)):
                    continue
                assert sm * sm >= mu  # [mu]_S >= sqrt(mu) once log mu >= 4
                col = max(S, key=lambda p: p ** v(p, mu))
                assert (col ** v(col, mu)) ** (2 * s) >= mu  # colour has p^v >= mu^(1/(2s))
                checked["starts_in_class"] += 1
                tot += math.log(mu)
                if col in last:
                    t0, x = last[col]
                    d = t - t0
                    cur, qq = x, 0
                    for _ in range(d):
                        qq += cur & 1
                        cur = T(cur)
                    assert cur == mu
                    R = 2**d * mu - 3**qq * x
                    assert 0 < R <= 3**d - 2**d, (n, S, d)
                    assert R % (col ** min(v(col, x), v(col, mu))) == 0
                    lhs = math.log(mu)
                    rhs = d * (math.log(2) + 2 * s * math.log(3))
                    assert lhs < rhs
                    worst = max(worst, lhs / rhs)
                    checked["L3"] += 1
                last[col] = (t, mu)
            # L4: sum of gaps <= N per colour, plus the first start of each colour (log mu <= log n + N log 2)
            C = s * (math.log(2) + 2 * s * math.log(3)) + s * (math.log(2) + math.log(n) / N)
            assert tot <= C * N, (n, S, tot, C * N)
            worst4 = max(worst4, tot / (C * N))
    # L3 on the raw lemma, for many pairs (the near-smooth class is rare on random orbits):
    # for odd x_t, y = x_t' (t < t'), R = 2^d y - 3^q x satisfies 0 < R <= 3^d - 2^d and
    # p^min(v_p(x), v_p(y)) | R, hence p^min < 3^d.
    pairs = 0
    for n in starts[:6]:
        xs = orbit(n)
        N = len(xs)
        pref = [0]
        for x in xs:
            pref.append(pref[-1] + (x & 1))
        for _ in range(4000):
            t = rng.randrange(N - 1)
            t2 = rng.randrange(t + 1, min(N, t + 400))
            x, y = xs[t], xs[t2]
            if not x & 1:
                continue
            d, qq = t2 - t, pref[t2] - pref[t]
            R = 2**d * y - 3**qq * x
            assert 0 < R <= 3**d - 2**d
            for p in (3, 5, 7, 11):
                g = p ** min(v(p, x), v(p, y))
                assert R % g == 0 and g < 3**d
            pairs += 1
    checked["L3_raw_pairs"] = pairs
    print("checked", checked)
    print("max log y / (d(log2+2s log3)) =", round(worst, 3), "; max L4 ratio =", round(worst4, 4))
    b = 6493
    mu = 3 * 5**b
    assert (mu + 1) % 2**15 == 0
    x = mu
    for _ in range(15):
        assert x & 1
        x = T(x)
    assert [(x, k) for _, x, k in waves(orbit(27))[:3]] == [(27, 2), (31, 5), (91, 2)]
    assert waves(orbit(2**257 - 1))[0][2] == 257
    print("L5 ok; all checks passed")


if __name__ == "__main__":
    main()
