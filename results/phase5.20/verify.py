"""Finite exact checks by direct shortcut iteration. Run with assertions enabled."""
from fractions import Fraction
from itertools import groupby
from math import prod


def step(x):
    return (3*x + 1 if x % 2 else x) // 2


def depth(x, p):
    e = 0
    while x % p == 0:
        e += 1
        x //= p
    return e


def trace(n, end):
    xs = [n]
    raw = [Fraction(n)]
    for _ in range(end):
        x = xs[-1]
        xs.append(step(x))
        raw.append(raw[-1] * Fraction(3 if x % 2 else 1, 2))
    return xs, raw


def lifted(word, pool):
    # Choose the unique next bit by actual simulation, independently of affine transport.
    n = 1
    for j, bit in enumerate(word):
        if trace(n, j)[0][-1] % 2 != int(bit):
            n += 2**j
    xs, _ = trace(n, len(word))
    period = 2**len(word) * prod(p**(1 + max(depth(x, p) for x in xs)) for p in pool)
    big = n + period * (3*len(word))**8
    ys, _ = trace(big, len(word))
    assert ''.join(str(x % 2) for x in ys[:-1]) == word
    assert all(depth(x, p) == depth(y, p) for x, y in zip(xs, ys) for p in pool)
    return big


def check(n, N, pool):
    xs, raw = trace(n, 4*(N+n.bit_length()+2))
    adjusted = [l / prod(p**depth(x, p) for p in pool) for x, l in zip(xs, raw)]
    blocks = [list(times) for odd, times in groupby(range(len(xs)), lambda t: xs[t] % 2)
              if odd]
    starts = [run[0] for run in blocks]
    waves = [run[0] for run in blocks if len(run) >= 2]
    owner = {}
    floors = {}
    for run, dest in zip(blocks, starts[1:]):
        a, k = run[0], len(run)
        if a >= N or k < 2:
            continue
        assert depth(xs[a]+1, 2) == k
        floors[a] = min(adjusted[a], adjusted[dest])
        for d, t in enumerate(run):
            if t >= N:
                break
            owner[t] = a, k
            for K in range(1, k+1):
                j = min(d, K)
                assert (xs[t]+1) % (2**(K-j)*3**j) == 0

    for h in range(N):
        # Rational exponentials of test caps decouple boundary checks from tiny asymptotic eta.
        for cap in (Fraction(0), Fraction(3*N)):
            good = {t for t, (a, _) in owner.items() if t < N-h and floors[a] > cap
                    and min(adjusted[t:t+h+1]) > cap/2}
            for selected in (starts, waves):
                observed = {t: [a for a in selected if t < a <= t+h] for t in good}
                for r in (1, 2, 3, 5):
                    few = {t for t in good if len(observed[t]) < r}
                    formula = set()
                    for j, a in enumerate(selected):
                        if a >= N:
                            break
                        if a not in floors:
                            continue
                        bound = selected[j+r] if j+r < len(selected) else N+h
                        end = min(a+owner[a][1], N-h, bound-h)
                        formula.update(good.intersection(range(a, end)))
                    assert few == formula
                    for K in (1, 2, 4, 8):
                        short = sum(owner[t][1] <= K for t in few)
                        assert short <= r*K*(N//((h+r)//r))
                    if selected is waves and r >= 2:
                        many = [t for t in good if len(observed[t]) >= r]
                        certified = {a for t in many for a in observed[t][:r-1]}
                        assert len(certified)*h >= (r-1)*len(many)
                        assert all(floors[a] > cap/2 for a in certified)
            for run in blocks[1:]:
                a, k = run[0], len(run)
                offsets = [d for d in range(k) if a+d in good]
                if not offsets:
                    continue
                primes = [p for p in pool if p >= 5]
                removed = set()
                prime_budget = 1
                for p in primes:
                    depths = [depth(xs[t], p) for t in run]
                    peak = depths.index(max(depths))
                    removed.add(peak)
                    order = next(i for i in range(1,p) if pow(3,i,p) == pow(2,i,p))
                    base = depth(3**order-2**order, p)
                    total = sum(depths)-max(depths)
                    assert total <= Fraction(k-1,order)*(base + Fraction(1,p-1))
                    prime_budget *= p**total
                b = max(0, len(offsets)-len(primes))
                assert sum(d for d in offsets if d not in removed) >= b*(b-1)//2
                gain = prod(max(1, adjusted[a+d]/floors[a]) for d in offsets)
                assert gain*prime_budget >= Fraction(3,2)**(b*(b-1)//2)


def check_uncertified_end(h):
    word = ('1'*h+'0')*2+'1'
    # Build the binary cell first, then impose an independent endpoint depth.
    seed = lifted(word, ())
    v = len(word)-1
    binary = 2**len(word)
    seed = seed % binary or binary
    last = trace(seed, v)[0][-1]
    slope = (binary >> v)*3**(2*h)
    for e in (20, 50, 100):
        modulus = 7**e
        j = -last*pow(slope, -1, modulus) % modulus
        n = seed + j*binary
        xs, raw = trace(n, v)
        adjusted = [l / 7**depth(x, 7) for x, l in zip(xs, raw)]
        assert xs[v] % modulus == 0 and adjusted[v] <= 3**len(word)
        assert [x % 2 for x in xs] == list(map(int, word))
        if e == 100:
            assert min(adjusted[:2*h+1]) > 3**(2*len(word))


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    count = 0
    for n in range(1, 49):
        for N in (2, 9, 17):
            for pool in ((), (2, 3, 5, 7)):
                check(n, N, pool)
                count += 1
    for word in ('1'*30+'01', '11'+'0'*24+'1', '110'+'10'*12+'1',
                 ('1'*9+'0'*18)*3+'1'):
        for pool in ((), (2,3,7)):
            n = lifted(word, pool)
            N = len(word)-1
            check(n, N, pool)
            xs, raw = trace(n, N)
            assert all(l/prod(p**depth(x,p) for p in pool) > 3*N
                       for x, l in zip(xs,raw))
            if word.startswith('111') and not pool and word.count('0') > 1:
                assert all(raw[t+27]/raw[t] == Fraction(3**9,2**27)
                           for t in (0,27,54))
            count += 1
    for h in (3, 5, 9, 15):
        check_uncertified_end(h)
    print(f"{count} source/horizon/pool cases passed, including 8 lifted words, plus 12 endpoint CRT cases.")


if __name__ == "__main__":
    main()
