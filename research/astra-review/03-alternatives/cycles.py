"""Exact bounds and exhaustive small controls. No floating-point tests."""
from fractions import Fraction as F
from itertools import product
from math import gcd


def log_bounds(n, terms=60):
    # log n = 2 atanh(z), geometric bound on the positive remainder
    z = F(n-1, n+1)
    lo = 2*sum(z**(2*i+1)/(2*i+1) for i in range(terms))
    return lo, lo + 2*z**(2*terms+1)/((2*terms+1)*(1-z*z))


def certificate():
    l2, u2 = log_bounds(2)
    l3, u3 = log_bounds(3)
    a = F(317, 200)
    assert l2 > F(2, 3) and l3 > 1
    assert F(158496, 100000) < l3/u2 < u3/l2 < a
    p, q, r, s = 1193652440098, 753110839881, 6186238995107, 3903082244717
    assert r*q-p*s == 1 and q+s > 2**42
    assert F(p,q) < l3/u2 and F(r,s)-u3/l2 > F(1,2**83)
    n0 = 137500000000 * 158496 // 100000
    assert 1536 * 2**60 < 2**71
    assert F(2**42, 3 * 2**71) < 1

    def cap(B, e):
        return (B+1+a*e/4)*sum(a**j for j in range(e+1))

    out = []
    for threshold, B, e in [(n0,85,44), (2**42,10+15*42,46),
                            (2**100,10+15*100,132)]:
        upper = cap(B, e)
        assert upper < threshold
        out.append(dict(threshold=threshold, excluded_cost_through=e,
                        floor_of_strict_upper_bound=int(upper)))
    half = []
    for threshold, B, k in [(n0,85,42), (2**42,10+15*42,45),
                            (2**100,10+15*100,130)]:
        upper = (B+1+a*k/2)*sum(a**j for j in range(k+1))
        assert upper < threshold//2
        half.append(dict(threshold=threshold, minimum_full_distance=2*(k+1),
                         floor_of_half_upper_bound=int(upper)))
    return dict(general=out, half_period=half)


def chart(bits):
    R = q = 0
    for i, b in enumerate(bits):
        R = 3**b*R + (b << i)
        q += b
    return R, 2**len(bits)-3**q


def walks(n, h, gaps):
    # Each matching diagonal uses both symbols. A gap uses one.
    def grow(i, j, path):
        if i == n and j == n:
            yield path
            return
        for a,b in ([(1,1),(1,0),(0,1)] if gaps else [(1,1)]):
            if i+a <= n and j+b <= n and (h+j+b-i-a) % n:
                yield from grow(i+a,j+b,path+[(i,(j+h)%n,a,b)])
    for path in grow(0,0,[]):
        yield [(i%n,j,a,b) for i,j,a,b in path]


def check_alignment(path, z, w, den):
    n = len(w)
    charged = [int(a != b or w[i] != w[j]) for i,j,a,b in path]
    e, rows = sum(charged), len(path)
    assert e
    m = min(z)
    # Choose the better oriented cut, via the actual states.
    pivot = min((max(z[i],z[j]), t) for t,(i,j,_,_) in enumerate(path)
                if min(z[i],z[j]) == m)
    x, start = pivot
    assert x**4 * 3**(2*sum(w)) <= m**4 * 3**e * 2**(2*n)
    # Check every geometric step with exact powers, including first/last runs.
    t = 0
    while t < rows:
        i,j,_,_ = path[(start+t)%rows]
        r = 0
        while t+r < rows and not charged[(start+t+r)%rows]:
            r += 1
        assert z[i] != z[j] and (z[i]-z[j]) % (1 << r) == 0
        assert (1 << (r+t)) < (x+den)*3**t
        t += r+1
    return e


def compare_odd(z, w, q):
    n = len(w)
    at = [i for i in range(n) if w[i]]
    u = len(at)
    gaps = [(at[(i+1)%u]-at[i])%n for i in range(u)]
    for h in range(1,u):
        path = []
        for i in range(u):
            j = (i+h)%u
            a,b = gaps[i],gaps[j]
            for k in range(max(a,b)):
                left = (at[i]+min(k,a))%n
                right = (at[j]+min(k,b))%n
                assert left != right
                path.append((left,right,int(k<a),int(k<b)))
        cost = sum(abs(a-b) for a,b in zip(gaps,gaps[h:]+gaps[:h]))
        assert cost%2 == 0 and check_alignment(path,z,w,q) == cost
        if h*2 == u:
            half = len(path)//2
            assert [(j,i,b,a) for i,j,a,b in path[:half]] == path[half:]
    return u-1


def controls():
    counts = dict(primitive_positive_words=0, shifts=0, gapped_paths=0,
                  paths_with_odd_cost=0, integer_words=0, half_periods=0, arc_pivots=0, odd_rotations=0)
    for n in range(2,13):
        paths = [path for h in range(1,n) for path in walks(n,h,True)
                 if len(path)>n] if n <= 6 else []
        for w in product(range(2),repeat=n):
            R,D = chart(w)
            if D <= 0 or R == 0 or any(w == w[h:]+w[:h] for h in range(1,n)):
                continue
            g = gcd(R,D)
            q, v = D//g, R//g
            z = []
            for b in w:
                assert v%2 == b
                z.append(v)
                v = (3**b*v+b*q)//2
            assert v == z[0] and len(set(z)) == n
            counts['odd_rotations'] += compare_odd(z,w,q)
            counts['primitive_positive_words'] += 1
            counts['integer_words'] += int(q == 1)
            for h in range(1,n):
                path = next(walks(n,h,False))
                e = check_alignment(path,z,w,q)
                assert e%2 == 0
                i0 = z.index(min(z))
                if h*2 == n:
                    assert 2*sum(w[i]!=w[i+h] for i in range(h)) == e
                    counts['half_periods'] += 1
                # A fixed shift has mean zero log ratio. Check its
                # uniform variation bound, squared to remove square roots.
                for i in range(n):
                    assert (z[(i+h)%n] * 3**sum(w))**2 <= z[i]**2 * 3**e * 2**(2*n)
                m = n//gcd(h,n)
                cuts = sorted((i0+k*h)%n for k in range(m))
                assert len(set(cuts)) == m
                assert all((cuts[(j+1)%m]-cuts[j])%n == n//m for j in range(m))
                counts['arc_pivots'] += m
                counts['shifts'] += 1
            for path in paths:
                e = check_alignment(path,z,w,q)
                counts['gapped_paths'] += 1
                counts['paths_with_odd_cost'] += e%2
    assert counts['integer_words'] == 2 and counts['paths_with_odd_cost'] > 0
    return counts


if __name__ == '__main__':
    print(certificate(), controls())
