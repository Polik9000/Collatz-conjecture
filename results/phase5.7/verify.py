"""Python 3.9+, standard library. Run with assertions enabled."""
from collections import Counter
from functools import lru_cache
from math import prod

S = (2, 3, 5, 7)
U = 1 << 48


def trace(n, length):
    xs = [n]
    for _ in range(length):
        x = xs[-1]
        xs.append((3*x + 1 if x % 2 else x)//2)
    return xs


def part(x):
    b = x
    for p in S:
        while b % p == 0:
            b //= p
    return x//b


def log_unit(a, b):
    # log(a/b), 1 <= a/b <= 2. Atanh series with z=(a-b)/(a+b).
    v, w = a-b, a+b
    low = sum(2*U*v**j//(j*w**j) for j in range(1, 36, 2))
    # 18 roundings. Tail <= (9/4)*3^-37/37 < 1/U.
    return low, low+19


@lru_cache(None)
def log_bounds(x):
    k = x.bit_length()-1
    lo, hi = log_unit(x, 1 << k)
    base, top = log_unit(2, 1)
    return lo+k*base, hi+k*top


@lru_cache(None)
def eligible(x):
    b = x//part(x)
    if b == 1:
        return True
    lo, hi = log_bounds(x)
    left, right = log_bounds(b)
    if right**2 <= U*lo:
        return True
    assert left**2 > U*hi, ('undecided', x)
    return False


def metrics(xs, N):
    result = [0, 0, 0]  # all clipped, eligible clipped, eligible full
    marks = []
    for a, x in enumerate(xs[:N]):
        if x % 4 != 3 or (a and xs[a-1] % 2):
            continue
        z = x+1
        k = (z & -z).bit_length()-1
        marks.append(a)
        result[0] += min(N-a, k)
        if eligible(x):
            result[1] += min(N-a, k)
            result[2] += k
    return marks, result


def affine(word):
    power, rem = 1, 0
    for i, bit in enumerate(word):
        if bit:
            power *= 3
            rem = 3*rem + (1 << i)
    return power, rem


def canonical(word):
    p, r = affine(word)
    d = 1 << len(word)
    return 1+(-r*pow(p, -1, d)-1) % d


def crt_data(marks, xs, L):
    mods, residues, bound = [3], [next(t for t in range(3) if (xs[0]+(1 << L)*t) % 3)], 1
    for p in (5, 7):
        modulus = p
        while modulus <= len(marks):
            modulus *= p
        slopes = [3**sum(x % 2 for x in xs[:a])*(1 << (L-a)) for a in marks]
        bad = {-xs[a]*pow(c, -1, modulus) % modulus for a, c in zip(marks, slopes)}
        mods.append(modulus)
        residues.append(next(t for t in range(modulus) if t not in bad))
        bound *= modulus//p
    D = prod(mods)
    t0 = sum(v*(D//h)*pow(D//h, -1, h) for h, v in zip(mods,residues)) % D
    return D, t0, bound


def run():
    counts, hist = Counter(), Counter()
    for L in range(2, 13):
        N = L-1  # final input bit is available for certification
        for n in range(1, (1 << L)+1):
            xs = trace(n,L)
            bits = tuple(x % 2 for x in xs[:-1])
            assert canonical(bits) == n
            marks, (total, W, F) = metrics(xs,N)
            counts.update(words=1, marked=bool(marks), canonical_W=W, canonical_F=F,
                          all_W=total, canonical_nonzero=bool(W))
            D, t0, H = crt_data(marks,xs,L)
            slopes = [3**sum(bits[:a])*(1 << (L-a)) for a in marks]
            tmin = next(t for t in range(t0+1) if all(part(xs[a]+c*t)<=H for a,c in zip(marks,slopes)))
            assert tmin < D
            if marks:
                hist[tmin] += 1
            t = t0+D*(1+16*H*H//D)
            ys = trace(n+(1 << L)*t,L)
            marks2, (total2,W2,F2) = metrics(ys,N)
            assert tuple(y%2 for y in ys[:-1]) == bits
            assert marks2 == marks and total2 == total and W2 == F2 == 0
            assert all(part(ys[a])<=H for a in marks)
            if L>=2 and bits[:2]==(1,1):
                assert n >= 3
    print('exhaustive', sorted(counts.items()), 'least t on marked words', sorted(hist.items()))
    for n in (1,2,3,7,27,64,97):
        bits = [x%2 for x in trace(n,16)[:-1]]
        vals = [canonical(bits[:L]) for L in range(17)]
        assert vals == [1+(n-1)%(1 << L) for L in range(17)]
        print('stabilization',n,vals[:(n-1).bit_length()+2])
    for m in range(1,101):
        n = 8**m-5
        xs = trace(n,3*m)
        bits = tuple(x%2 for x in xs[:-1])
        assert bits == (1,1,0)*m and canonical(bits) == n
        assert len(set(xs[:-1])) == 3*m
        assert xs[::3] == [9**i*8**(m-i)-5 for i in range(m+1)]
        marks,(total,W,F) = metrics(xs,3*m)
        assert total == 2*m and W == F
        if W or m<=12:
            print('repetition',m,W)
    for d in range(1,7):
        for r in range(1,2**d+1):
            v = tuple(x%2 for x in trace(r,d)[:-1]); p, R = affine(v)
            for h in range(1,8):
                n = canonical(v*h); A = 2**d-p
                assert (A*n-R) % 2**(d*h) == 0
                assert n == 1+(R*pow(A,-1,2**(d*h))-1)%2**(d*h)
    for N in (10,20,30,40,50,60,80,100):
        for n in range(1,10000):
            xs = trace(n,N)
            if len(set(xs[:N])) != N:
                continue
            marks,(total,W,F) = metrics(xs,N)
            if 2*total >= N and W == 0:
                print('least rich zero',N,n,total,len(marks))
                break
        else:
            raise AssertionError('No witness up to cutoff')
    for n in (1,3,7,27,64,97,703,8**9-5):
        xs = trace(n,3*100)
        bad = 0
        for j in range(100):
            y = xs[3*j]+5
            assert y*8**j <= (n+5)*9**j*3**bad
            word = tuple(x%2 for x in xs[3*j:3*j+3])
            power,R = affine(word)
            assert 8*(xs[3*j+3]+5) == power*y+R+40-5*power
            bad += word != (1,1,0)
    xs = trace(27,40)
    print('source 27, N=30', metrics(xs,30), 'distinct',len(set(xs[:30]))==30)


if __name__ == '__main__':
    assert __debug__
    run()
