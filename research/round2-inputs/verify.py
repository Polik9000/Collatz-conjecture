#!/usr/bin/env python3
"""Konečné kontroly směru 23. Python 3.10+, standardní knihovna, bez sítě."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import comb, lcm
from sys import flags

if flags.optimize:
    raise SystemExit("Spusťte bez -O a -OO. Kontroly používají assert.")

ROOTS = (5, 13, 53, 1)
DEPTH = 6
MAX_A = 19
SOURCE_MAX = 2**14


def short(x):
    return (3*x + 1)//2 if x % 2 else x//2


def ordinary(x):
    return 3*x + 1 if x % 2 else x//2


def odd_step(q):
    assert q > 0 and q % 2
    n = 3*q + 1
    a = (n & -n).bit_length() - 1
    return n >> a, a


def path(q, length):
    states, exps = [q], []
    for _ in range(length):
        q, a = odd_step(q)
        states.append(q)
        exps.append(a)
    return states, exps


def check_clocks(q, z, t, first):
    """Tři časové stupnice a dva výpočty váhy na jedné cestě."""
    states, exps = path(q, t)
    assert states[-1] == z
    A = sum(exps)
    x, odd, w = q, 0, F(1)
    for _ in range(A):
        assert not first or x != z
        if x % 2:
            odd += 1
            w *= F(3*x, 3*x + 1)
        x = short(x)
    assert (x, odd) == (z, t)
    x = q
    for _ in range(A + t):
        assert not first or x != z
        x = ordinary(x)
    assert x == z
    assert w/q == F(3**t, z * 2**A)
    return A, w/q


def forward_levels(depth):
    """Nová náhodná afinní větev. Na každé úrovni jediný jmenovatel."""
    levels = [[F(1)]]
    numerators, den = [1], 1
    for k in range(1, depth+1):
        m, period = 3**k, 2 * 3**(k-1)
        assert pow(2, period, m) == 1
        assert len({pow(2, j, m) for j in range(period)}) == period
        row = [0]*m
        for x, weight in enumerate(numerators):
            if not weight:
                continue
            y = 3*x + 1
            for a in range(1, period+1):
                y = (y + (y % 2)*m)//2
                row[y] += weight << (period-a)
        den *= (1 << period)-1
        numerators = row
        assert sum(row) == den
        rho = [F(m*w, den) for w in row]
        assert sum(rho) == m
        assert sum(F(2, 3)*v for v in rho) == period
        assert all((v > 0) == (y % 3 != 0) for y, v in enumerate(rho))
        old = levels[-1]
        for x in range(m//3):
            assert sum(rho[x::m//3]) == 3*old[x]
        levels.append(rho)
    return levels


def pullback(row):
    """Inverze, přesná nekonečná řada přes rodiče a → a + 2."""
    n = len(row)
    den = lcm(*(v.denominator for v in row))
    nums = [v.numerator*(den//v.denominator) for v in row]
    result = [F(0)]*(3*n)
    for residue in range(1, 3*n):
        if residue % 3 == 0:
            continue
        a = 1 if residue % 3 == 2 else 2
        y = (2**a * residue - 1)//3
        acc = 0
        for _ in range(n):
            acc = 4*acc + nums[y % n]
            y = (4*y + 1) % n
        result[residue] = F(12*acc, den * 2**a * (4**n-1))
    return result


def density(levels, z, k):
    return levels[k][z % 3**k]/z


def test_levels(levels):
    assert levels[1] == [0, 1, 2]
    for k in range(1, len(levels)):
        cur = levels[k]
        assert pullback(levels[k-1]) == cur
        for l in range(1, k+1):
            # T14, jen rovnost dvou vyjádření levé strany (nikoli rychlost).
            lifted = [levels[l][x % 3**l] for x in range(3**k)]
            norm = sum(abs(a-b) for a, b in zip(cur, lifted))/3**k
            probs = [x/3**k for x in cur]
            coarse = [sum(probs[x::3**l]) for x in range(3**l)]
            osc = sum(abs(p-coarse[x % 3**l]/3**(k-l))
                      for x, p in enumerate(probs))
            assert osc == norm
        for d in range(1, k):
            row = levels[k-d]
            for _ in range(d):
                row = pullback(row)
            assert row == cur  # (1) i s rozdělením slova
    assert density(levels, 5, 1) == F(2, 5)
    assert density(levels, 5, 1) != F(2, 3)*F(2, 5)
    omitted = sum(F(3, 5*2**a) for a in (3, 5)) / (1 - F(1, 64))
    assert density(levels, 5, 1) - omitted == check_clocks(3, 5, 1, True)[1]/(1-F(1, 64))
    # U(13) = U(53) = 5 je první rovnost, ale po dalším kroku selže maska.
    assert path(13, 2)[0] == [13, 5, 1] and path(53, 2)[0] == [53, 5, 1]
    assert 5 not in path(5, 3)[0][1:] and 1 in path(1, 3)[0][1:]
    assert path(13, 1)[1] != path(53, 1)[1]
    assert check_clocks(13, 5, 1, True)[0] == 3
    assert check_clocks(53, 5, 1, True)[0] == 5
    assert check_clocks(5, 1, 1, True)[0] == 4
    for z in ROOTS:
        h = [density(levels, z, k) for k in range(len(levels))]
        first = [h[0]] + [h[k] - (F(3, 4)*h[k-1] if z == 1 else 0)
                          for k in range(1, len(h))]
        for k in range(len(h)):
            assert first[k] >= 0
            renewal = sum(F(3, 4)**j * sum(first[:k+1-j]) for j in range(k+1))
            if z == 1:
                assert sum(h[:k+1]) == renewal
                assert (sum(h[:k+1]) == sum(first[:k+1])) == (k == 0)
        if z == 1:
            assert h[1] == 1 and first[1] == F(1, 4)
        print(f"z={z:2}  h[0..2]={','.join(map(str, h[:3]))}  "
              f"h[{DEPTH}]≈{float(h[-1]):.10f}  H*({DEPTH})≈{float(sum(first)):.10f}")
    for k in range(1, DEPTH+1):
        mass = sum(density(levels, y, k) for y in range(1, 3**k, 2))
        assert mass <= 5*(k+1)


def reverse_counts(z, k, limit):
    """Všechny skutečné inverzní cesty při omezeném součtu exponentů."""
    counts = Counter()
    seen = set()

    def visit(y, length, A):
        if length == k:
            assert y not in seen
            seen.add(y)
            states, exps = path(y, k)
            assert (states[-1], sum(exps)) == (z, A)
            first = z not in states[:-1]
            assert check_clocks(y, z, k, first)[0] == A
            counts[A, first] += 1
            return
        for a in range(1, limit-A-(k-length-1)+1):
            v, rem = divmod(2**a*y-1, 3)
            if rem == 0:
                assert odd_step(v) == (y, a)
                visit(v, length+1, A+a)

    visit(z, 0, 0)
    return counts


def joint_counts(k, limit):
    # Přímé počítání všech slov podle (ternární zbytek, celkový exponent).
    dp = Counter({(0, 0): 1})
    for j in range(1, k+1):
        nxt = Counter()
        for (x, B), count in dp.items():
            for a in range(1, limit-B-(k-j)+1):
                y = (3*x+1)*pow(2, -a, 3**j) % 3**j
                nxt[y, B+a] += count
        dp = nxt
    for A in range(k, limit+1):
        assert sum(v for (_, a), v in dp.items() if a == A) == comb(A-1, k-1)
    return dp


def test_joint(levels):
    checked = 0
    for k in range(1, DEPTH+1):
        dp = joint_counts(k, MAX_A)
        for z in ROOTS:
            counts = reverse_counts(z, k, MAX_A)
            partial = F(0)
            for A in range(k, MAX_A+1):
                n = counts[A, True] + counts[A, False]
                assert dp[z % 3**k, A] == n
                if z != 1:
                    assert not counts[A, False]
                checked += n
                partial += n*F(3**k, z*2**A)
            tail = 1-sum(F(comb(a-1, k-1), 2**a) for a in range(k, MAX_A+1))
            assert 0 <= density(levels, z, k)-partial <= 3**k*tail/z
    assert joint_counts(1, 3)[1, 1] == 0 and levels[1][1] > 0
    print(f"Inverzní cesty se součtem ≤ {MAX_A}: {checked}")


def test_cuts(levels):
    # Při neuzavření dráhy je to chyba testu, nikdy výrok o divergenci.
    hits = {z: [] for z in ROOTS}
    for q in range(1, SOURCE_MAX+1, 2):
        x, A, t = q, 0, 0
        while True:
            if x in hits:
                hits[x].append((q, t, F(3**t, x*2**A)))
            if x == 1:
                break
            assert t < 1000, (q, x)
            x, a = odd_step(x)
            A, t = A+a, t+1
    for z, data in hits.items():
        assert any(q == z and t == 0 and w == F(1, z) for q, t, w in data)
        counts = [0, 0]
        if z in (5, 13, 53):
            # Čas nula nemusí mít v B(0) svůj protějšek.
            assert sum(w for q, _, w in data if q <= 1) == 0
        for N in range(33):
            assert 4**N <= SOURCE_MAX*3**N
            B, H, late, early = F(0), F(0), F(0), F(0)
            for q, t, w in data:
                low, soon = q*3**N <= 4**N, t <= N
                if low:
                    B += w
                if soon:
                    H += w
                if low and not soon:
                    late += w
                if soon and not low:
                    early += w
            # H je zde omezené zdroji, B je úplné.
            assert B-H == late-early
            counts[0] += late > 0
            counts[1] += early > 0
            if N <= DEPTH:
                total = sum(density(levels, z, j) for j in range(N+1))
                if z == 1:
                    total -= F(3, 4)*sum(density(levels, z, j) for j in range(N))
                assert H <= total
        assert all(counts)
        print(f"z={z:2}  počet řezů s pozdními/brzkými zdroji do {SOURCE_MAX}: "
              f"{counts[0]}/{counts[1]}")


def test_meetings():
    cases = 0
    for K in range(1, 7):
        groups = defaultdict(list)
        for q in range(1, 514, 2):
            states, exps = path(q, K)
            y = states[-1]
            if y < 3**K and y not in path(y, K)[0][1:]:
                groups[y].append((states, F(3**K, y*2**sum(exps))))
        if K == 1:
            assert 1 not in groups
        direct, by_flux = Counter(), Counter()
        for group in groups.values():
            for (p, wp), (r, wr) in product(group, repeat=2):
                k = next(i for i in range(K+1) if p[i] == r[i])
                assert p[k:] == r[k:]
                direct[k, p[k]] += wp*wr
                cases += 1
            for k in range(K+1):
                rows = defaultdict(Counter)
                for p, w in group:
                    rows[p[k]][p[k-1] if k else None] += w
                for z, row in rows.items():
                    val = sum(row.values())**2
                    if k:
                        val -= sum(w*w for w in row.values())
                    by_flux[k, z] += val
        assert direct == by_flux
        assert sum(direct.values()) == sum(sum(w for _, w in g)**2 for g in groups.values())
    assert cases > 0
    print(f"Uspořádané dvojice na konečné masce včetně diagonály: {cases}")


def test_common_suffix(levels):
    # Obě strany (31) jsou úplné i přes nekonečně mnoho předků.
    # Po složení operátoru je vnější argument z = 1, 5, 13 nebo 53.
    comparisons = 0
    strict = 0
    for m in range(2, DEPTH+1):
        for d in range(1, m):
            lower = levels[d]
            hi = levels[m]
            lo = [lower[v % 3**d] for v in range(3**m)]
            diff = [abs(a-b) for a, b in zip(hi, lo)]
            for ell in range(DEPTH-m+1):
                for z in ROOTS:
                    a = hi[z % len(hi)]/z
                    b = lo[z % len(lo)]/z
                    tv = diff[z % len(diff)]/z
                    assert (a, b) == (density(levels, z, m+ell), density(levels, z, d+ell))
                    assert abs(a-b) <= tv <= a+b
                    strict += tv > abs(a-b)
                    comparisons += 1
                if m+ell < DEPTH:
                    hi, lo, diff = map(pullback, (hi, lo, diff))
    assert strict
    print(f"Společný zbytek: {comparisons} srovnání, {strict} ostrých prvních nerovností")


def test_maximal(levels):
    # Podmíněné průměry na ternární filtraci a slabá maximální nerovnost.
    for d in range(1, DEPTH//3+1):
        n = 3*d
        vals = [r-levels[d][i % 3**d] for i, r in enumerate(levels[n])]
        maxima = [F(0)]*len(vals)
        for k in range(d, n+1):
            step = 3**k
            means = [sum(vals[x::step])/3**(n-k) for x in range(step)]
            assert means == [r-levels[d][x % 3**d] for x, r in enumerate(levels[k])]
            maxima = [max(h, abs(means[i % step])) for i, h in enumerate(maxima)]
        total = sum(map(abs, vals))
        for j, b in enumerate(sorted(maxima, reverse=True), 1):
            assert b*j <= total
        assert sum(maxima) >= total


def test_joint_transport():
    # Přímá kongruence, odříznutí na hrubou přesnost a konvoluce
    # při přesném celkovém exponentu, včetně neproveditelných případů.
    depth, limit = 5, 15
    tables = [Counter({(0, 0): 1})]+[joint_counts(i, limit) for i in range(1, depth+1)]

    def ways(length, total):
        if not length:
            return int(not total)
        return comb(total-1, length-1) if total >= length else 0

    for n in range(1, depth+1):
        for k in range(n+1):
            proj = Counter()
            for (x, s), count in tables[n].items():
                proj[x % 3**k, s] += count
            for s in range(limit+1):
                for x in range(3**k):
                    expected = sum(tables[k][x, a]*ways(n-k, s-a) for a in range(s+1))
                    assert proj[x, s] == expected
        # (J0) kontrolujeme jen dvěma ekvivalentními výrazy oscilace.
        for s in range(n, limit+1):
            v = [F(tables[n][x, s], 2**s) for x in range(3**n)]
            for k in range(1, n+1):
                step = 3**k
                raw = [sum(v[x::step]) for x in range(step)]
                osc = sum(abs(p-raw[x % step]/3**(n-k)) for x, p in enumerate(v))
                avg = sum(abs(3**n*p-3**k*raw[x % step]) for x, p in enumerate(v))/3**n
                assert osc == avg <= 2*F(ways(n, s), 2**s)
    # Obě marginální rozdělení jsou rovnoměrná, vazba je deterministická.
    # Hrubě jsou součty i polohy správné, společná dolní mez chybí.
    joint = [[F(int(i == j), 3) for j in range(3)] for i in range(3)]
    assert list(map(sum, joint)) == list(map(sum, zip(*joint))) == [F(1, 3)]*3
    assert min(map(min, joint)) == 0


def test_lags(levels):
    # Stejná výšková i časová maska pro oba činitele v (36).
    # Dva nezávislé výpočty jen na konečné množině lichých zdrojů.
    def admit(y, K, k, successors):
        assert len(successors) >= k >= K
        return y < 3**K and y not in successors[:k]

    horizon = 2*DEPTH
    rows = []
    heads = [Counter() for _ in range(horizon+1)]
    for q in range(1, 258, 2):
        states, exps = path(q, horizon)
        A = 0
        weights = []
        for t, y in enumerate(states):
            weights.append(F(3**t, y*2**A))
            heads[t][y] += weights[-1]
            if t < horizon:
                A += exps[t]
        rows.append((states, weights))
    comparisons = 0
    witnesses = 0
    for K in range(1, DEPTH+1):
        for lag in range(horizon-K+1):
            k = K+lag
            mask = {y for y in heads[K] if admit(y, K, k, path(y, k)[0][1:])}
            assert 1 not in mask
            by_head = sum(heads[K][y]*heads[k][y] for y in mask)
            by_pairs = F(0)
            for x, w in rows:
                if x[K] not in mask:
                    continue
                for y, v in rows:
                    if x[K] == y[k]:
                        i = next(i for i in range(K+1) if x[i] == y[i+lag])
                        assert x[i:K+1] == y[i+lag:k+1]
                        by_pairs += w[K]*v[k]
            assert by_head == by_pairs
            if k <= DEPTH:
                full = sum(density(levels, y, K)*density(levels, y, k)
                           for y in range(1, 3**K, 2) if y not in path(y, k)[0][1:])
                assert by_head <= full
            if lag > K and by_head:
                witnesses += 1
            comparisons += 1
    assert witnesses
    # Syntetický cyklus délky 3 projde kratší maskou do 2, delší už ne.
    cycle = (7, 11, 5)
    assert admit(5, 2, 2, cycle) and not admit(5, 2, 3, cycle)
    assert not admit(5, 1, 2, cycle)  # zůstává řez 3**K
    print(f"Společná maska: {comparisons} dvojic hloubek, {witnesses} "
          "nenulových případů při s > K")


def test_moments():
    # Bloky mají délku 2^(2^j), započtené algebraicky.
    n = s = square = 0
    trace = []
    for j in range(9):
        length = 2**(2**j)
        pair = (1, 1) if j % 2 == 0 else (0, 2)
        assert abs(s + pair[0] - (n+1)) <= 1
        n += length
        s += (length//2)*sum(pair)
        square += (length//2)*sum(x*x for x in pair)
        assert s == n
        trace.append(F(square, n))
    assert trace[-1] < F(101, 100) and trace[-2] > F(199, 100)
    # Na indexech j^3 přidáme k jedničce j. Test chybějící omezenosti.
    for J in (10, 100, 1000):
        N = J**3
        abs_mean = F(J*(J+1), 2*N)
        square_mean = 1+2*abs_mean + F(J*(J+1)*(2*J+1), 6*N)
        assert abs_mean <= F(1, J) and square_mean >= F(4, 3)
    print("Záporné kontroly momentů: OK")


def test_constants():
    # Jen algebraické rezervy, bez odhadu asymptotických konstant T14.
    assert 4**20 > 3**20*4*2**6
    assert 2**9 * 3**100 < 4**100  # 3 ln 2 / 100 < lambda / 3
    assert 3**128 < F(4, 3)**1000  # ln 3 / 1000 < lambda / 128
    assert 2**18 < F(4, 3)**75    # 18 ln 2 / 10000 < .0075 lambda
    assert 2**19 > 3**10
    assert 3**256 < F(4, 3)**6000
    assert F(1, 256)+F(75, 20000) < (1-F(2, 20000))/128
    assert 9*(1+20*F(1001, 1000)) < 10*20
    assert 2**190 > 3**103     # 100*c1 > 3*ln(3)
    assert 2**1900 > 3**1023   # 1000*c1 > 23*ln(3)
    # Menší hloubky v (19) a meze pro přenos mezi pásy.
    assert F(1, 128)+F(75, 10000) < (1-F(2, 10000))/64
    assert 2 < F(4, 3)**3 and F(5+3, 1000) < F(1, 2)
    for t in range(1, 1001):
        S = 1
        while 10*S <= t:
            assert t-2*S <= t-S < F(t)-F(S, 50)
            assert F(t, 2)+4*S <= t-F(S, 50)
            S *= 2


if __name__ == "__main__":
    test_constants()
    rho = forward_levels(DEPTH)
    test_levels(rho)
    test_joint(rho)
    test_cuts(rho)
    test_meetings()
    test_common_suffix(rho)
    test_maximal(rho)
    test_joint_transport()
    test_lags(rho)
    test_moments()
    print("Všechny konečné kontroly prošly.")
