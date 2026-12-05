"""Finite exact checks for Phase 5.23 (2-adic empirical measures). Run with PYTHONPATH=src.

Everything is integer arithmetic.  Python integers include negative integers,
which are 2-adic integers, so the shortcut map below is the restriction of the
2-adic map T to Z.  Asymptotic statements are proved in the report, not here.
"""
from math import isqrt

from collatz_research.parity_words import canonical_residue


def T(x):
    return x // 2 if x % 2 == 0 else (3*x + 1) // 2


def v2(x):
    assert x != 0
    e = 0
    while x % 2 == 0:
        x //= 2
        e += 1
    return e


def orbit(x, steps):
    xs = [x]
    for _ in range(steps):
        xs.append(T(xs[-1]))
    return xs


def parities(x, length):
    return ''.join(str(y % 2) for y in orbit(x, length - 1)) if length else ''


def in_U(x, D):  # U_D = -1 + 2^D Z_2
    return (x + 1) % (1 << D) == 0


def in_E(x, D):  # E_D = -2 + 2^(D+1) Z_2: even inputs whose half lies in U_D
    return (x + 2) % (1 << (D + 1)) == 0


def ones_tail(x):  # v_2(x+1), with the value None for x = -1
    return None if x == -1 else v2(x + 1)


def check_continuity():
    cases = 0
    for D in range(1, 11):
        mod_in, mod_out = 1 << (D + 1), 1 << D
        for r in range(mod_in):
            image = T(r) % mod_out
            for m in range(-3, 4):
                assert T(r + m*mod_in) % mod_out == image
                cases += 1
            # Same parity: the difference of images is exactly half or 3/2 times the input difference.
            for m in (1, -1, 5):
                diff = T(r + m*mod_in) - T(r)
                assert diff*2 == (3 if r % 2 else 1) * m * mod_in
        # Sharpness: congruence mod 2^(D+1) does not give congruence of images mod 2^(D+1).
        assert (T(mod_in) - T(0)) % mod_in != 0
        # Preimage structure modulo 2^(D+1): T^{-1}(U_D) = U_{D+1} disjoint union E_D.
        pre = {r for r in range(mod_in) if in_U(T(r), D)}
        assert pre == {mod_in - 1, mod_in - 2}
        assert in_U(mod_in - 1, D + 1) and in_E(mod_in - 2, D)
        # T(U_D) = U_{D-1} with T(x)+1 = 3(x+1)/2 on odd inputs.
        for r in range(mod_out - 1, 4*mod_out, mod_out):
            assert 2*(T(r) + 1) == 3*(r + 1) and in_U(T(r), D - 1)
    assert T(-1) == -1 and T(-2) == -1
    return cases


def run_lengths(xs, N):
    """Full and clipped odd-run lengths for each time t < N (0 at even times).

    The full length looks beyond N via v_2; the clipped length is min(k, N - start)."""
    full, clipped = [0]*N, [0]*N
    t = 0
    while t < N:
        if xs[t] % 2 == 0:
            t += 1
            continue
        e = ones_tail(xs[t])
        assert e is not None
        back = 0
        while t - back - 1 >= 0 and xs[t - back - 1] % 2 == 1:
            back += 1
        start, k = t - back, back + e
        for s in range(t, min(N, t + e)):
            full[s], clipped[s] = k, min(k, N - start)
        t += e
    return full, clipped


def check_orbit_identities(x0, N):
    xs = orbit(x0, N + 1)
    cases = 0
    # Exact finite invariance: #{t<N: x_t in T^{-1}C} = #{1<=t<=N: x_t in C} for classes C mod 2^D.
    for D in range(1, 7):
        mod = 1 << D
        for a in range(mod):
            left = sum(1 for t in range(N) if T(xs[t]) % mod == a)
            pre = {r for r in range(2*mod) if T(r) % mod == a}
            assert left == sum(1 for t in range(N) if xs[t] % (2*mod) in pre)
            assert left == sum(1 for t in range(1, N + 1) if xs[t] % mod == a)
            cases += 1
    full, clipped = run_lengths(xs, N)
    e0, eN = ones_tail(xs[0]), ones_tail(xs[N])
    for D in range(1, 40):
        H = sum(1 for t in range(N) if in_U(xs[t], D))
        H1 = sum(1 for t in range(N) if in_U(xs[t], D + 1))
        ED = sum(1 for t in range(N) if in_E(xs[t], D))
        # Flux identity.
        assert H - H1 == ED + in_U(xs[0], D) - in_U(xs[N], D)
        # Layer-cake identity (finite sum: depths beyond the largest valuation vanish).
        top = max(D, max((ones_tail(x) or 0) for x in xs) + 2)
        entries = sum(sum(1 for t in range(N) if in_E(xs[t], j)) for j in range(D, top + 1))
        assert H == entries + max(0, e0 - D + 1) - max(0, eN - D + 1)
        # Physical equivalence with time in runs of full length >= E.
        for E in range(D, 45):
            R = sum(1 for t in range(N) if full[t] >= E)
            Rc = sum(1 for t in range(N) if clipped[t] >= E)
            if E == D:
                assert H <= R and H <= Rc + D - 1
            assert H*E >= R*(E - D + 1) and H*E >= Rc*(E - D + 1)
            assert 0 <= R - Rc <= E - 1
        # Marked times are exactly the times with D future odd parities.
        word = parities(x0, N + D)
        assert H == sum(1 for t in range(N) if word[t:t+D] == '1'*D)
        cases += 1
    return cases


def check_all_ones():
    cases = 0
    for m in range(2, 40):
        n = (1 << m) - 1
        xs = orbit(n, m + 2)
        for D in range(1, m + 1):
            Ns = [N for N in range(1, m + 2) if all(in_U(x, D) for x in xs[:N])]
            assert max(Ns) == m - D + 1
            cases += 1
    return cases


def check_haar_bijection():
    for j in range(1, 13):
        words = [parities(r, j) for r in range(1 << j)]
        assert len(set(words)) == 1 << j
        for D in range(1, j + 1):
            hits = [r for r, w in enumerate(words) if w.startswith('1'*D)]
            assert len(hits) == 1 << (j - D)
            assert all(in_U(r, D) for r in hits)
    return 12


def check_realizability():
    """The first N+D parities and the counts H_D(M), M <= N, of a 2-adic orbit are shared by a positive integer."""
    cases = 0
    for x in (-1, -3, -5, -7, -17, -1000003, 7, 27):
        for N in (5, 20, 60):
            for D in (1, 3, 8):
                word = parities(x, N + D)
                n = canonical_residue(word)
                assert n > 0 and parities(n, N + D) == word
                assert (n - x) % (1 << (N + D)) == 0
                for M in range(N + 1):
                    a = sum(1 for y in orbit(x, M)[:M] if in_U(y, D))
                    b = sum(1 for y in orbit(n, M)[:M] if in_U(y, D))
                    assert a == b
                cases += 1
    return cases


def integer_sources():
    yield 0
    i = 1
    while True:
        yield i
        yield -i
        i += 1


def diagonal_schedule(lengths, stages):
    """Odd runs of the given lengths, gaps 1 or 2, diagonalized against integer sources."""
    word = ''
    killed = []
    src = integer_sources()
    for i in range(stages):
        word += '1'*lengths(i) + '0'
        s = next(src)
        # The input after the first even one decides gap 1 (bit 1) or gap 2 (bit 0);
        # the next run always starts with 1, so choose the bit disagreeing with s if s matches.
        target = parities(s, len(word) + 1)
        if target[:-1] == word:
            if target[-1] == '1':
                word += '0'
        elif i % 2:
            word += '0'
        # Disagreement is certified by the next input, the first bit of the next run.
        killed.append((s, len(word) + 1))
    word += '1'*lengths(stages)
    for s, j in killed:
        assert parities(s, j) != word[:j]
    return word, killed


def formal_H(word, N, D):
    return sum(1 for t in range(N) if word[t:t+D] == '1'*D)


def check_diagonal(lengths, stages, Ds):
    word, killed = diagonal_schedule(lengths, stages)
    runs = word.count('01') + (word[0] == '1')
    cases = 0
    # The least positive representatives never return to a killed source.
    reps = [canonical_residue(word[:j]) for j in range(1, len(word) + 1)]
    for s, j in killed:
        if s > 0:
            assert all(r != s for r in reps[j - 1:])
    # Growth: once every source 1..B is killed, all later least representatives exceed B.
    stage = {s: j for s, j in killed}
    B = 1
    while B in stage:
        start = max(stage[s] for s in range(1, B + 1))
        assert all(r > B for r in reps[start - 1:])
        B += 1
    assert B > stages // 3
    # Per-run length bound: the run starting at time t has index i <= t.
    t = 0
    while t < len(word):
        if word[t] == '1' and (t == 0 or word[t-1] == '0'):
            k = len(word[t:]) - len(word[t:].lstrip('1'))
            i = sum(1 for u in range(t) if word[u] == '1' and (u == 0 or word[u-1] == '0'))
            assert k == lengths(i) and i <= t
        t += 1
    for D in Ds:
        N = len(word) - D
        H = formal_H(word, N, D)
        assert H >= N - (D + 2)*runs - sum(lengths(i) for i in range(stages + 1) if lengths(i) < D)
        # A positive integer reproduces these parities and this marked count exactly (source depends on N).
        n = canonical_residue(word)
        xs = orbit(n, N)
        assert sum(1 for y in xs[:N] if in_U(y, D)) == H
        cases += 1
    return word, cases


def check_cofactors(word, D):
    n = canonical_residue(word)
    N = len(word) - D
    xs = orbit(n, len(word) + 2*n.bit_length() + 8)
    pairs = []
    for t in range(1, N):
        if xs[t] % 2 and xs[t-1] % 2 == 0:
            k = v2(xs[t] + 1)
            w = (xs[t] + 1) >> k
            end = xs[t + k]
            g = v2(end)
            if t + k + g < N and in_U(xs[t + k + g], D):
                pairs.append((w, g))
    assert len(pairs) == len(set(pairs)) and len(pairs) >= 10
    return len(pairs)


def check_nowhere_dense():
    """F_M = {x : nu_N(U_1) >= 1/2 for all N >= M} misses a whole class inside every class."""
    cases = 0
    for j in range(0, 9):
        for r in range(1 << j):
            for M in (1, 5, 17):
                N = 2*j + M + 1
                word = parities(r, j) + '0'*(N - j)
                y = canonical_residue(word)
                assert parities(y, N) == word and (y - r) % (1 << j) == 0
                assert 2*word.count('1') < N and N >= M
                cases += 1
    return cases


def runs_of(word):
    """Start, length of each maximal run of ones in a formal parity word."""
    out, t = [], 0
    while t < len(word):
        if word[t] == '1':
            u = t
            while u < len(word) and word[u] == '1':
                u += 1
            out.append((t, u - t))
            t = u
        else:
            t += 1
    return out


def check_tight_not_ui(stages=6):
    """W = prod_j (110)^(4^j) 1^(2^j) 0: tails <= 2/(3E) at every N, but M_E(N_j) >= 1/5."""
    word, ends = '', []
    for j in range(1, stages + 1):
        word += '110'*4**j + '1'*2**j + '0'
        ends.append((j, len(word)))
    assert ends[-1][1] == sum(3*4**i + 2**i + 1 for i in range(1, stages + 1))
    runs = runs_of(word)
    longs = [k for _, k in runs if k != 2]
    assert longs == [1 << j for j in range(2, stages + 1)]  # runs of length >= 3 are the long runs
    cases = 0
    for E in (3, 4, 8, 16):
        active = [(s, k) for s, k in runs if k >= E]
        for N in range(1, len(word) + 1):
            tail = sum(min(k, N - s) for s, k in active if s < N and min(k, N - s) >= E)
            assert 3*E*tail <= 2*N
            cases += 1
    for j, Nj in ends:
        if j >= 2:
            assert Nj <= 5*4**j
            for E in (3, 4):
                if 2**j >= E:
                    M = sum(min(k, Nj - s)**2 for s, k in runs if s < Nj and min(k, Nj - s) >= E)
                    assert 5*M >= Nj
                    cases += 1
    # Example 1: clipped versus full first moments of the single terminal run.
    for m in range(2, 30):
        n = (1 << m) - 1
        for N in range(1, m + 1):
            full, clipped = run_lengths(orbit(n, N + 1), N)
            assert sum(clipped) == N*N and sum(full) == N*m
            cases += 1
    return cases


def check_cycles():
    # Integer periodic points of T on Z_2 found by direct iteration; exact drift sign.
    cycles = {}
    for x in range(-300, 301):
        y = x
        for _ in range(400):
            y = T(y)
        cyc = [y]
        while T(cyc[-1]) != y:
            cyc.append(T(cyc[-1]))
        cycles[min(cyc)] = cyc
    assert set(cycles) == {-136, -10, -1, 0, 1}
    contracting = {}
    for key, cyc in cycles.items():
        p, q = len(cyc), sum(c % 2 for c in cyc)
        contracting[key] = 2**p > 3**q
    assert contracting == {-136: False, -10: False, -1: False, 0: True, 1: True}
    # Atom bound on {1,2}: log(9/4)/log 3 = 1 - c because (9/4)*(4/3) = 3 exactly.
    assert 9*4 == 4*3*3
    return len(cycles)


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    c1 = check_continuity()
    c2 = 0
    for x0 in (1, 3, 7, 27, 255, 703, 6171, 837799, 2**20 - 1, 3*2**15 - 1, -5, -17, -12345):
        c2 += check_orbit_identities(x0, 120)
    assert all(in_U(y, 60) for y in orbit(-1, 50))  # the fixed point: H_D(N) = N
    c3 = check_all_ones()
    c4 = check_haar_bijection()
    c5 = check_realizability()
    dispersed, c6 = check_diagonal(lambda i: i + 2, 24, (1, 2, 4, 8))
    slow, c7 = check_diagonal(lambda i: 2 + isqrt((i + 2).bit_length()), 150, (1, 2, 3))
    assert max(len(r) for r in slow.split('0')) <= 2 + isqrt((152).bit_length())
    c8 = check_cofactors(dispersed, 3)
    c9 = check_cycles()
    c10 = check_nowhere_dense()
    c11 = check_tight_not_ui()
    print(f"{c1} continuity cases, {c2} orbit identity cases, {c3} all-ones cases, "
          f"{c4} Terras levels, {c5} realizations, {c6 + c7} diagonal cases, "
          f"{c8} distinct successor cofactors, {c9} cycles reached from |x| <= 300, "
          f"{c10} nowhere-density cases and {c11} tightness/moment cases passed.")


if __name__ == "__main__":
    main()
