#!/usr/bin/env python3
"""T0012: exact check of the finite algebra in the proof of R1 (ROTATIONS.md).

T-clock: T(x) = (3x+1)/2 (x odd), x/2 (x even).  A segment of an actual orbit is cut
into pieces; a regular piece is a prefix of v^infinity for a binary word v (reference
r = rational fixed point of v), a free piece has reference 0, the end has reference 0.
For every instance we check exactly (Fractions / big ints), nothing filtered:
  (1) actual states follow the pieces' parity words;
  (2) y_i = P(x_i - r_i) and P*C_i are integers, P odd;
  (3) 2^{l_i} y_{i+1} = 3^{q_i} y_i + P C_i for every piece;
  (4) the telescoped sum  w_0 + ... + w_k = F = 2^L P x_end;
  (5) every prefix sum before a term equals 3^{Q_{>=i}} 2^{t_i} y_i and is nonzero
      (a zero prefix = entry exactly at the fixed point; reported, never skipped);
  (6) 2^{d_i} divides the term and the prefix sum, d_i = t_i + l_i (regular), t_i (free);
  (7) all costs c_i >= 0, and the cost bounds used in the proof;
then print the E3 slack  sum(c_i) - v2(F)  (E3 claims >= -o(L)).
Instances: (a) random realisable parity words with designed pieces, (b) actual orbits
of small x split greedily into maximal periodic runs, (c) edge cases."""
from fractions import Fraction as Fr
import random, math, sys

ALPHA = math.log2(3)

def T(x): return (3*x+1)//2 if x & 1 else x//2

def apply_word(r, s):
    for b in s:
        r = (3*r+1)/2 if b else r/2
    return r

def fixed_point(v):
    # F_v(x) = (3^q x + R)/2^l ; fixed point R/(2^l - 3^q)
    l, q = len(v), sum(v)
    R = apply_word(Fr(0), v) * 2**l
    return R / (2**l - 3**q)

def v2(n):
    n = abs(n); return (n & -n).bit_length() - 1

def free3(n):
    n = abs(n)
    while n % 3 == 0: n //= 3
    return n

def realise(word):
    """least x >= 0 whose first len(word) T-parities are `word` (bit lifting)."""
    x, k = 0, 0
    for _ in word:
        k += 1
        for cand in (x, x + (1 << (k-1))):
            y, ok = cand, True
            for j in range(k):
                if (y & 1) != word[j]: ok = False; break
                y = T(y)
            if ok: x = cand; break
        else:
            raise AssertionError("lifting failed")
    return x

def check(x0, pieces, tag, stats):
    """pieces: list of (kind, word_of_piece, v or None)."""
    L = sum(len(s) for _, s, _ in pieces)
    xs, x = [x0], x0
    for kind, s, v in pieces:
        for b in s:
            assert (x & 1) == b, (tag, "parity mismatch")
            x = T(x)
        xs.append(x)
    refs = [fixed_point(v) if kind == 'reg' else Fr(0) for kind, _, v in pieces] + [Fr(0)]
    imgs = [apply_word(refs[i], pieces[i][1]) for i in range(len(pieces))]
    P = 1
    for r in refs + imgs:
        dd = r.denominator
        while dd % 2 == 0: dd //= 2          # 2^{l_i} * image is clear of powers of 2
        P = P * dd // math.gcd(P, dd)
    assert P % 2 == 1
    ys = [P*(xs[i]-refs[i]) for i in range(len(xs))]
    assert all(y.denominator == 1 for y in ys)
    ys = [int(y) for y in ys]
    ts, t = [], 0
    for _, s, _ in pieces: ts.append(t); t += len(s)
    qs = [sum(s) for _, s, _ in pieces]
    Q = sum(qs)
    terms, ds, kinds = [3**Q * ys[0]], [0], ['first']
    for i, (kind, s, v) in enumerate(pieces):
        l = len(s)
        C = 2**l * (imgs[i] - refs[i+1])
        PC = P*C; assert PC.denominator == 1; PC = int(PC)
        assert 2**l * ys[i+1] == 3**qs[i]*ys[i] + PC, (tag, "piece identity")
        Qgt = sum(qs[i+1:])
        terms.append(3**Qgt * 2**ts[i] * PC)
        ds.append(ts[i] + l if kind == 'reg' else ts[i]); kinds.append(kind)
    F = 2**L * P * xs[-1]
    assert sum(terms) == F, (tag, "telescoping")
    zero_prefix = 0
    pref = 0
    for k, w in enumerate(terms):
        if k > 0:
            i = k-1
            assert pref == 3**sum(qs[i:]) * 2**ts[i] * ys[i], (tag, "prefix formula")
            if pref == 0: zero_prefix += 1
            assert pref % 2**ds[k] == 0, (tag, "prefix divisibility")
        if w != 0: assert w % 2**ds[k] == 0, (tag, "term divisibility")
        pref += w
    stats['instances'] += 1
    if zero_prefix:
        stats['zero_prefix'] += 1
        return
    costs = []
    for k, w in enumerate(terms):
        if w == 0: costs.append(0.0); continue      # zero terms are omitted in E3
        c = math.log2(free3(w)) - ds[k]
        assert c > -1e-9, (tag, "negative cost")
        costs.append(c)
    # the cost bounds used in the proof
    pb = math.log2(P)
    for k in range(1, len(terms)):
        i = k-1; kind, s, _ = pieces[i]
        if terms[k] == 0: continue
        hb = max(1.0, math.log2(abs(refs[i+1].numerator)+1)) + math.log2(refs[i+1].denominator)
        if kind == 'free':
            assert costs[k] <= len(s) + ALPHA*qs[i] + pb + hb + math.log2(len(s)+1) + 2, (tag, "free cost bound")
        else:
            hb2 = math.log2(abs(P*(imgs[i]-refs[i+1]))+1)
            assert costs[k] <= hb2 + 1e-9, (tag, "regular cost bound")
    slack = sum(costs) - v2(F)
    stats['min_slack_over_L'] = min(stats['min_slack_over_L'], slack / L)
    stats.setdefault('rows', []).append((L, len(terms), slack))
    D = sum(len(s) for kind, s, _ in pieces if kind == 'free')
    qf = sum(sum(s) for kind, s, _ in pieces if kind == 'free')
    lhs, rhs = L - D, math.log2(x0+1) + ALPHA*qf
    stats['max_r1_excess_over_L'] = max(stats['max_r1_excess_over_L'], (lhs - rhs) / L)
    stats['rows'][-1] += (lhs - rhs,)

def random_instance(rng):
    pieces, word = [], []
    for _ in range(rng.randint(1, 6)):
        if rng.random() < 0.5:
            P = rng.randint(1, 6)
            v = [rng.randint(0, 1) for _ in range(P)]
            l = rng.randint(1, 60)
            s = [v[j % P] for j in range(l)]
            pieces.append(('reg', s, v))
        else:
            l = rng.randint(1, 40)
            s = [rng.randint(0, 1) for _ in range(l)]
            pieces.append(('free', s, None))
        word += pieces[-1][1]
    x = realise(word) + (rng.randint(0, 3) << len(word))
    return x, pieces

def greedy_orbit(x0, L, hmax, minrun):
    """split the first L parities of the actual orbit of x0: maximal runs that are
    prefixes of v^inf with |v| <= hmax and length >= minrun are regular, rest free."""
    par, x = [], x0
    for _ in range(L):                 # stop before the trivial cycle {1, 2}
        if x == 1: break
        par.append(x & 1); x = T(x)
    L = len(par)
    pieces, i, free = [], 0, []
    while i < L:
        best = None
        for p in range(1, hmax+1):
            j = i + p
            while j < L and par[j] == par[j-p]: j += 1
            if j - i >= minrun and (best is None or j - i > best[0]): best = (j-i, p)
        if best:
            if free: pieces.append(('free', free, None)); free = []
            l, p = best
            pieces.append(('reg', par[i:i+l], par[i:i+p])); i += l
        else:
            free.append(par[i]); i += 1
    if free: pieces.append(('free', free, None))
    return pieces

def main():
    ntr = int(sys.argv[1]) if len(sys.argv) > 1 else 3000
    rng = random.Random(20261223)
    for name in ['random', 'orbits', 'edge']:
        st = dict(instances=0, zero_prefix=0, min_slack_over_L=float('inf'), max_r1_excess_over_L=-float('inf'))
        if name == 'random':
            for _ in range(ntr):
                x, pcs = random_instance(rng); check(x, pcs, 'random', st)
        elif name == 'orbits':
            for x0 in list(range(1, 2001)) + [27, 703, 77671, 2**40-1, 3**20, 2**61-1]:
                for hmax, minrun in [(1, 4), (3, 8), (6, 12)]:
                    pcs = greedy_orbit(x0, 120, hmax, minrun)
                    if pcs: check(x0, pcs, 'orbit', st)
        else:
            # x = 2^k - 1: one regular piece v = (1), reference -1, tight case
            for k in range(1, 40):
                check(2**k-1, [('reg', [1]*k, [1])], 'ones', st)
            # entry exactly at the fixed point: x = 1 with v = (1,0) (trivial cycle)
            check(1, [('reg', [1, 0]*5, [1, 0])], 'fixed', st)
            # single-letter pieces, empty-ish segments, v = (0) (reference 0)
            check(8, [('reg', [0, 0, 0], [0])], 'zeros', st)
            check(3, [('free', [1], None)], 'one-step', st)
        rows = st.pop('rows', [])
        print(name, st)
        # E3 slack sum(c)-v2(F) and R1 excess (L-D)-(log2(x+1)+alpha q) by segment length L
        for lo, hi in [(1, 20), (20, 80), (80, 10**9)]:
            sel = [r for r in rows if lo <= r[0] < hi]
            if not sel: continue
            ms = min(sel, key=lambda r: r[2]); mx = max(sel, key=lambda r: r[3])
            print(f"   L in [{lo},{hi}): {len(sel)} instances; worst E3 slack {ms[2]:.2f} bits "
                  f"(L={ms[0]}, {ms[1]} terms); worst R1 excess {mx[3]:.2f} bits (L={mx[0]}, {mx[1]} terms)")

if __name__ == "__main__":
    main()
