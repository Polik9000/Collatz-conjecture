"""Independent exact checks of first meetings and transfers. Standard library only."""
import sys
from collections import defaultdict
from fractions import Fraction as F
from itertools import product

if not __debug__:
    raise SystemExit("Run without -O. These tests require assertions.")


def step(x):
    y = 3*x + 1
    e = (y & -y).bit_length() - 1
    return y >> e, e


def orbit(q, k):
    xs, es, ws = [q], [], [F(1)]
    for _ in range(k):
        x = xs[-1]
        y, e = step(x)
        short = x
        for _ in range(e):
            short = (3*short+1)//2 if short % 2 else short//2
        assert short == y and y % 2
        xs.append(y)
        es.append(e)
        ws.append(ws[-1]*F(3*x, 3*x+1))
        assert ws[-1]/q == F(3**len(es), y << sum(es))
    return xs, es, ws


def allowed(y, k):
    xs = orbit(y, k)[0]
    return y < 3**k and y not in xs[1:]


def half_bits(old, power=1):
    """Solve f(y)=2^-power f(2y)+b(y) on permutation cycles, including y=0."""
    m = 3*len(old)
    a = F(1, 2**power)
    b = [F(3, 2)**power * old[((2*y-1)//3) % len(old)]
         if (2*y-1) % 3 == 0 else F(0) for y in range(m)]
    out = [None]*m
    for start in range(m):
        if out[start] is not None:
            continue
        cycle = [start]
        while 2*cycle[-1] % m != start:
            cycle.append(2*cycle[-1] % m)
        val = sum(a**j * b[v] for j, v in enumerate(cycle))/(1-a**len(cycle))
        for v in reversed(cycle):
            val = a*val + b[v]
            out[v] = val
    assert all(out[y] == b[y] + a*out[2*y % m] for y in range(m))
    return out


def rho_vectors(depth):
    rows = [[F(1)]]
    for _ in range(depth):
        row = half_bits(rows[-1])
        assert sum(row) == len(row)
        assert not any(row[::3])
        m = len(row)//3
        assert all(sum(row[y::m]) == 3*old for y, old in enumerate(rows[-1]))
        rows.append(row)
    assert rows[1] == [0, 1, 2] and rows[2][5] == F(4, 7)
    return rows


def fan(old, power):
    """Complete exponent sum by periodicity, independent of the bit equations."""
    n = len(old)
    period = 2*n
    m = 3*n
    out = [F(0)]*m
    for x, val in enumerate(old):
        num = 1 + 3*x
        for e in range(1, period+1):
            y = num * pow(2, -e, m) % m
            out[y] += val*F(3, 2**e)**power
    return [v/(1-F(1, 2**(period*power))) for v in out]


def full_fibres(rows):
    for k in range(1, 5):
        assert fan(rows[k-1], 1) == rows[k]
        head = [y for y in range(1, 3**k, 2) if allowed(y, k)]
        by_time, cum = [], []
        for t in range(k+1):
            sq = [a*a for a in rows[t]]
            same = fan([a*a for a in rows[t-1]], 2) if t else [F(0)]
            first = [x-y for x, y in zip(sq, same)]
            assert min(first) >= 0
            for _ in range(k-t):
                first = fan(first, 2)
                sq = half_bits(sq, 2)
            by_time.append(sum((first[y]/(y*y) for y in head), F(0)))
            cum.append(sum((sq[y]/(y*y) for y in head), F(0)))
        assert by_time == [b-a for a, b in zip([F(0)] + cum, cum)]
        assert sum(by_time) == sum(rows[k][y]**2/(y*y) for y in head)
        if k == 2:
            assert by_time[-1] > 0 and by_time[0] != cum[-1]
        print(f"full K={k} mask={len(head)} nonempty_times={sum(x>0 for x in by_time)}")
    assert rows[1][1]-F(3, 4)*rows[0][0] == F(1, 4)
    assert orbit(13, 1)[:2] == ([13, 5], [3])
    assert orbit(53, 1)[:2] == ([53, 5], [5])
    assert not allowed(1, 1) and not allowed(5, 1) and allowed(5, 2)


def brute_pairs(rows):
    """Forward scan vs grouping by the final two incoming edges of the join."""
    pop = {q: orbit(q, 7) for q in range(1, 258, 2)}
    checked = 0
    for k in range(1, 8):
        costs = defaultdict(F)
        branches = defaultdict(lambda: defaultdict(F))
        for q, (xs, es, ws) in pop.items():
            for t in range(k+1):
                branches[t, xs[t]][xs[t-1] if t else q] += ws[t]/q
            for r, (ys, gs, vs) in pop.items():
                if xs[k] != ys[k]:
                    continue
                t = next(i for i in range(k+1) if xs[i] == ys[i])
                assert (q == r) == (t == 0)
                assert es[t:k] == gs[t:k]
                if t:
                    assert es[t-1] != gs[t-1]
                if not allowed(xs[k], k):
                    continue
                assert len(set(xs[:k+1])) == k+1
                costs[t, xs[t]] += ws[k]*vs[k]/(q*r)
                checked += 1
        via = {}
        for (t, z), amounts in branches.items():
            xs, _, ws = orbit(z, k-t)
            if not allowed(xs[-1], k):
                continue
            phi = sum(amounts.values())**2
            if t:
                phi -= sum(u*u for u in amounts.values())
            if phi:
                via[t, z] = phi * ws[-1]**2
        assert via == costs
        if k <= 4:
            assert sum(costs.values()) <= sum(
                rows[k][y]**2/(y*y) for y in range(1, 3**k, 2) if allowed(y, k))
    assert checked > 0
    print(f"finite q,r odd <=257 K=1..7 ordered_masked_occurrences={checked}")


def rectangles():
    """All maps on 1..4 vertices. Clip at the first cyclic vertex, including it."""
    count = 0
    for n in range(1, 5):
        for f in product(range(n), repeat=n):
            def clip(i):
                seen = []
                while i not in seen:
                    seen.append(i)
                    i = f[i]
                return seen[:seen.index(i)+1]
            paths = [clip(i) for i in range(n)]
            cyc = {p[-1] for p in paths}
            boxes, entries = set(), set()
            visitors = [{i for i, p in enumerate(paths) if u in p} for u in range(n)]
            for u, v in product(range(n), repeat=2):
                if u == v or f[u] != f[v]:
                    continue
                if u in cyc:
                    assert v not in cyc and not entries.intersection(visitors[v])
                    entries.update(visitors[v])
                elif v not in cyc:
                    box = set(product(visitors[u], visitors[v]))
                    assert not boxes.intersection(box)
                    boxes.update(box)
            assert len(boxes)+2*n*len(entries) <= 3*n*n
            count += 1
    print(f"Q3 disjoint rectangles, all maps n=1..4: {count}")


def projection(rows):
    # Positive projection to the last j edges, before taking the absolute norm.
    # Check via complete residues vs explicit successive parent words.
    trials = 0
    for d in range(1, 4):
        for r in range(d):
            for j in range(1, 5-d):
                err = [a-rows[r][x % (3**r)] for x, a in enumerate(rows[d])]
                diff = [abs(e) for e in err]
                for _ in range(j):
                    diff = half_bits(diff)
                def literal(z, depth):
                    if not depth:
                        return abs(err[z % len(err)])/z
                    # Powers in the tail preserve the residual input modulo
                    # 3^(d+depth-1), and the rest of the path has that period.
                    period = 2*3**(d+depth-1)
                    total = F(0)
                    for e in range(1, period+1):
                        a, rem = divmod((z << e)-1, 3)
                        if not rem:
                            total += F(3*a, 3*a+1)*literal(a, depth-1)
                    return total/(1-F(1, 2**period))
                for z in (1, 3, 5, 13, 53):
                    dist = literal(z, j)
                    assert dist == diff[z % len(diff)]/z
                    assert dist >= abs(rows[j+d][z % (3**(j+d))]
                                       - rows[j+r][z % (3**(j+r))])/z
                    trials += 1
    print(f"projected L1 on complete fibres: {trials} comparisons")


def selection():
    # The good-word bound is tested as an operator, one column per residue.
    families = 0
    for p in (1, 2, 3):
        m = 3**p
        for d in range(1, 5):
            kernel = defaultdict(F)
            rejected = defaultdict(F)
            totals, used = set(), set()
            B = F(0)
            omega = F(0)
            for w in product(range(1, 5), repeat=d):
                b, a = 0, 0
                for e in w:
                    b = (b << e) + 3**a
                    a += 1
                S = sum(w)
                assert (S, b) not in used
                used.add((S, b))
                gain = F(3**d, 2**S)
                beta = F(b, 2**S)
                good = 19*d <= 10*S <= 21*d and beta <= d*d
                if good:
                    totals.add(S)
                    B, omega = max(B, beta), max(omega, gain)
                target = kernel if good else rejected
                for x in range(m):
                    y = (b+3**d*x)*pow(2, -S, m*3**d) % (m*3**d)
                    target[x, y] += gain
                    # Recover the *same* input residue by stripping the word.
                    v = y
                    for e in w:
                        v, rem = divmod((v << e)-1, 3)
                        assert not rem
                    assert v % m == x
            assert m*max(kernel.values()) <= len(totals)*(B+m*omega)
            assert (sum(kernel.values())+sum(rejected.values()))/(m*3**d) == F(15, 16)**d
            families += 1
    for p in range(1, 6):
        m = 3**p
        for start in range(m):
            visited = set()
            x = start
            for _ in range(m):
                visited.add(x)
                x = (4*x+1) % m
            assert x == start and len(visited) == m
    assert 3**10*(3**20)**10 < 2**380  # 3^p*(3/2^1.9)^(20p)<1
    print(f"selection operator: {families} families, sibling cycles mod 3^p p=1..5")


def reject_transfer():
    # A finite alphabet to check the order of three successive blocks.
    # Blocks are processed from source toward target. Each affine word
    # itself is evaluated from the target toward its predecessors.
    letters = (1, 2, 3)
    lengths = (1, 2, 2)
    start = [F(3), F(0), F(5)]
    def keep(w):
        return sum(w) == 2*len(w)
    def transfer(g, d, choice):
        prev = len(g)
        n = prev*3**d
        out = [F(0)]*n
        for word in product(letters, repeat=d):
            if choice is not None and keep(word) != choice:
                continue
            for x, val in enumerate(g):
                if not val:
                    continue
                y = x
                for a in word:
                    y = ((3*y+1) * pow(2, -a, n)) % n
                out[y] += val*F(3**d, 2**sum(word))
        return out
    def channel(i):
        g = start
        for pos, d in enumerate(lengths):
            g = transfer(g, d, False if pos < i else True if pos == i else None)
        return g
    channels = [channel(i) for i in range(len(lengths)+1)]
    n = len(channels[0])
    oracle = [[F(0)]*n for _ in channels]
    for w in product(letters, repeat=sum(lengths)):
        parts = (w[:1], w[1:3], w[3:])
        first = next((i for i, block in enumerate(parts) if keep(block)), 3)
        multiple, rem = 1, 0
        for a in w:
            rem = 3*rem + multiple
            multiple <<= a
        for x, val in enumerate(start):
            y = ((3**len(w)*x+rem)*pow(multiple, -1, n)) % n
            oracle[first][y] += F(3**len(w), multiple)*val
    assert oracle == channels and all(sum(row) > 0 for row in channels)
    assert sum(map(sum, channels))/n == sum(start)/3*F(7, 8)**5
    print(f"first accepted block or all rejected: 4 channels, {n} residues each")


def windows():
    # Test the inclusion underlying (16), with the original integer endpoints.
    tried = 0
    for t in range(10, 161):
        for s in range(1, t//10+1):
            wide = {n for n in range(t+1) if 2*n >= t+8*s}
            late = {n for n in range(t+1) if 50*n >= 50*t-s}
            upper = {n for n in range(t+1) if 2*n >= t+16*s}
            shifted = {n-j for n in upper for j in (s, 2*s)}
            assert shifted <= wide and late <= wide and not (late & shifted)
            assert all(t+12*s <= 2*n and n <= t-s for n in shifted)
            tried += 1
    print(f"shifted window inclusions t=10..160, 1<=S<=t/10: {tried}")


def failures():
    # Scalar convergence is not uniform tightness. Weak time convergence
    # alone does not give a pointwise time law.
    for k in (64, 128, 256):
        assert sum(t > 7 for t in range(1, k+1)) == k-7
        alternating = [2*(t % 2) for t in range(1, k+1)]
        assert sum(alternating) == k and max(abs(x-1) for x in alternating) == 1
        assert max(abs(sum(alternating[:j])-j) for j in range(k+1)) == 1
    print("negative controls: escaping labels, alternating time masses")


if __name__ == "__main__":
    data = rho_vectors(4)
    full_fibres(data)
    brute_pairs(data)
    rectangles()
    projection(data)
    selection()
    reject_transfer()
    windows()
    failures()
    print("OK")
