"""Finite exact checks for Phase 5.9. Run with assertions enabled."""
from collections import Counter
from itertools import product


def step(x):
    return (3*x + 1 if x % 2 else x)//2


def val(x, p):
    assert x > 0
    k = 0
    while x % p == 0:
        k += 1
        x //= p
    return k


def trace(n, length):
    xs = [n]
    for _ in range(length):
        xs.append(step(xs[-1]))
    return xs


def candidates(xs, j):
    a = 3*j
    x = xs[a]
    word = ''.join(str(z % 2) for z in xs[a:a+3])
    if word in ('110', '111') and (a == 0 or xs[a-1] % 2 == 0):
        return [(a, x)]
    if word == '011':
        return [(a+1, x//2)]
    if xs[a+3] % 2:
        if word == '001':
            return [(a+2, x//4)]
        if word == '101':
            return [(a+2, (3*x+1)//4)]
    return []


def full_checks():
    counts = Counter()
    for n in range(1, 8193):
        xs = trace(n, 13)
        for J in range(5):
            N = 3*J
            marks = [(a, x) for a, x in enumerate(xs[:N])
                     if x % 4 == 3 and (not a or xs[a-1] % 2 == 0)]
            derived = [mark for j in range(J) for mark in candidates(xs, j)]
            assert derived == marks
            good = {3*j for j in range(J) if xs[3*j] % 8 == 3}
            defects = J-len(good)
            clean = {a for a in good if not a or xs[a-1] % 2 == 0}
            residual = 0
            for a, x in marks:
                weight = min(val(x+1, 2), N-a)
                direct = 0
                while a+direct < N and xs[a+direct] % 2:
                    direct += 1
                assert direct == weight
                if a in clean:
                    assert weight == 2
                else:
                    residual += weight
            assert residual <= 5*defects
            counts.update(horizons=1, starts=len(marks))
    assert candidates(trace(31, 7), 0) == [(0, 31)] and val(32, 2) == 5
    assert trace(59, 6)[::3][:2] == [59, 67]
    return counts


def transitions():
    shifts = {'000': 35, '001': 29, '010': 27, '011': 5,
              '100': 26, '101': 2, '111': -76}
    count = 0
    for v, w in product(shifts, repeat=2):
        for h, g, k in product((0, 1, 3), repeat=3):
            word = '110'*h + v + '110'*g + w + '110'*k + '000'
            power, rem = 1, 0
            for i, bit in enumerate(word):
                if bit == '1':
                    power *= 3
                    rem = 3*rem + 2**i
            modulus = 2**len(word)
            n = modulus + (-rem*pow(power, -1, modulus)) % modulus
            xs = trace(n, len(word))
            assert word == ''.join(str(x % 2) for x in xs[:-1])
            u = (n+5)//8**h
            mid = (xs[3*(h+1)]+5)//8**g
            end = (xs[3*(h+g+2)]+5)//8**k
            A, B = 3**(2*h+v.count('1')), 3**(2*g+w.count('1'))
            assert 8**(g+k+2)*end == B*A*u+B*shifts[v]+8**(g+1)*shifts[w]
            for p in (3, 5, 7, 13, 19, 29):
                t, s = val(A*u, p), val(abs(shifts[v]), p)
                assert val(mid, p) >= min(t, s)
                if t != s:
                    assert val(mid, p) == min(t, s)
            count += 1
    return count


def collisions():
    count = 0
    for h in range(2, 10):
        for u in range(1, 101):
            if u % 8 == 0:
                continue
            xs = trace(8**h*u-5, 3*h)[::3]
            for i in range(h):
                for j in range(i+1, h):
                    for p in (5, 7, 11, 13, 19):
                        loss = int(p == 5)
                        depth = min(val(xs[i], p), val(xs[j], p))-loss
                        if depth > 0:
                            assert (9**(j-i)-8**(j-i)) % p**depth == 0
                        count += 1
    return count


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions must be enabled')
    print(dict(full_checks()), 'two-defect schedules', transitions(),
          'paired valuation checks', collisions())
