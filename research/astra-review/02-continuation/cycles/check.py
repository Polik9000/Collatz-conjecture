"""Finite implications. No logarithms or floating-point decisions."""
import json
from pathlib import Path
from fractions import Fraction as Q

if not __debug__:
    raise RuntimeError("run without -O")

HERE = Path(__file__).resolve().parent
S = 10**6
X = 2**71
# (upper convergent index, minimum required K, (b,t) tests)
Q37 = 4640282259296926456
Q39 = 27444133206411171953
Q41 = 77692117359936589403
Q43 = 205632218873398596256
END = 7941964418702608664581
TESTS = [(35, 1, []), (37, Q37, [(88,20)]), (39, Q39, [(88,13)]),
         (41, Q41, [(88,7)]), (43, Q43, [(74,1),(75,2),(88,3)]),
         (61, END, [(120,1)]), (None, 10**30, [(400,1)])]


def logs(z, n=460):
    # ln((z+1)/(z-1)), truncate the atanh series outwards
    lo = 2*sum(Q(1,(2*i+1)*z**(2*i+1)) for i in range(n))
    return lo, lo + Q(2, (2*n+1)*z**(2*n+1)) / (1-Q(1,z*z))


def brackets():
    l,L = logs(3)
    h,H = logs(2)
    assert 100*l > 69 and H/l < Q(317,200)
    lo, hi = h/L, H/l
    a,b,c,d = 0,1,1,0
    cf = []
    while len(cf)<64 or cf[-1][1] < 10**100:
        t = lo.numerator//lo.denominator
        assert t < lo <= hi < t+1
        lo,hi = 1/(hi-t),1/(lo-t)
        a,b,c,d = b,t*b+a,d,t*d+c
        cf.append((b,d))
    limits = []
    for pos,(idx,start,_) in enumerate(TESTS):
        if idx is None:
            idx = len(cf)-2 if len(cf)%2 else len(cf)-3
            # choose an odd index, followed by an even index
            if idx%2 == 0:
                idx -= 1
            if cf[idx][1]+cf[idx+1][1]<10**100:
                # The last convergent is an upper bound. Use the preceding lower one.
                idx = len(cf)-1
        a,b = cf[idx]
        c,d = cf[idx+1 if idx+1<len(cf) else idx-1]
        end = TESTS[pos+1][1] if pos+1<len(TESTS) else 10**100
        assert start < end <= b+d and a*d-b*c == 1
        assert c*L-d*h < 0 < a*l-b*H
        limits.append((a,b,c,d,(a*l-b*H)*X))
    return limits


def load(m):
    if m in (118,119):
        return load(117)+[(3,n,n+40) for n in (3499,5582)[:m-117]]
    return [tuple(row) for row in json.loads((HERE/'tables.json').read_text())[str(m)]]


def envelope(b, m, table):
    y = [b*S]
    for j in range(1,m):
        # x_j = log2(n_j+1). All heights rounded upwards in millionths.
        z = (317*y[-1]+199)//200 - S + 1
        for r,n,u in table:
            if j>=r and y[j-r]<=n*S:
                z = min(z, y[j-r]+585000*u-r*S+1)
        y.append(z)
    from itertools import accumulate
    return list(accumulate(y,max))


def count_bound(y,b,t):
    return (t-1)*b*S + sum(y[:len(y)-t+1])


def verify(m,table,limits,verbose=False):
    yy = {b:envelope(b,m,table) for b in (74,75,88,120,400)}
    for (_,k,tests), (a,b,c,d,floor) in zip(TESTS,limits):
        cost = [count_bound(yy[h],h,t) for h,t in tests]
        if any(z>=S*k for z in cost):
            return False
        # sorted minima. Default floor 2^71 for each.
        charge = sum(Q(X,2**max([71]+[h for h,t in tests if t<=i])) for i in range(1,m+1))
        if charge >= floor:
            return False
        if verbose:
            print('K >=', k,'upper/lower neighbors', (a,b),(c,d))
            print('  caps (ceil)',[(z+S-1)//S for z in cost],
                  'X*Lambda <',charge,'vs >',float(floor))
    return True


def tail():
    # K >= 10^100. Core via EffMeasure100, extension via SW Lemma 12.
    g = lambda m: sum(Q(317,200)**j for j in range(m))
    assert 100*g(117)<36*2**80
    assert 100*g(118)<57*2**80
    assert g(135)<10**28
    assert 3**200<2**317


if __name__ == '__main__':
    ls = brackets()
    tail()
    for m in (117,118,119,135):
        grid = load(m)
        assert len(set(grid))==len(grid)
        assert all(2<=r<= (3 if m<135 else 4) and 1<=n<=u for r,n,u in grid)
        print('M',m,'assumed points',len(grid))
        assert verify(m,grid,ls,True)
        assert not verify(m+1,grid,ls)
        print('one more minimum, same tests:',verify(m+1,grid,ls))
    print('finite implications passed')
