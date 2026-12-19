"""Finite tests for periodic pieces, height counts and adaptive descent."""
from collections import Counter
from itertools import product
from math import comb, prod
from fractions import Fraction
from cycles import chart


def step(x):
    return (3*x+1)//2 if x%2 else x//2


def orbit(x, count):
    xs = [x]
    for _ in range(count):
        xs.append(step(xs[-1]))
    return xs


def controls_pieces():
    # Direct integer trajectories, not produced with the rational charts.
    stats = Counter()
    for x in range(1,4097):
        xs = orbit(x,12)
        w = [y%2 for y in xs[:-1]]
        pieces = []
        for j in (0,4,8):
            part = w[j:j+4]
            d = next(k for k in range(1,5) if part[k:] == part[:-k])
            pieces.append(part[:d])
        anchors = []
        for part in pieces:
            R,D = chart(part)
            u = Fraction(R,D)
            seq = [u]
            for i in range(4):
                b = part[i%len(part)]
                assert u.numerator%2 == b
                u = (3**b*u+b)/2
                seq.append(u)
            anchors.append(seq)
        D = prod(chart(v)[1] for v in pieces)
        total = D*(x-anchors[0][0])
        assert total.denominator == 1
        stats['words'] += 1
        if any(xs[4*k] == a[0] for k,a in enumerate(anchors)):
            stats['hits_at_piece_entry'] += 1
        for i,b in enumerate(w):
            total *= 3**b
            k,j = divmod(i,4)
            end = anchors[k][j+1]
            if j == 3 and k < 2:
                jump = D*(end-anchors[k+1][0])
                assert jump.denominator == 1
                stats['zero_jumps'] += int(jump == 0)
                total += 2**(i+1)*jump
                end = anchors[k+1][0]
            assert total == 2**(i+1)*D*(xs[i+1]-end)
            assert total.numerator % 2**(i+1) == 0
            stats['prefix_checks'] += 1
        if x == 1:
            assert total == 0
    for m in range(2,257):
        a,b = 2**m-1,3**m-1
        assert orbit(a,m)[-1] == b
        assert all(y%2 for y in orbit(a,m-1))
        stats['sharp_one_piece_examples'] += 1
    return dict(stats)


def height_counts():
    # The finite boundary term matters when the endpoint has not escaped.
    checks = Counter()
    for x in range(1,8193):
        xs = [x]
        seen = set()
        while xs[-1] != 1:
            assert xs[-1] not in seen and len(xs) < 2000
            seen.add(xs[-1])
            xs.append(step(xs[-1]))
        start, end = xs[0], xs[-1]
        a = xs[:-1]
        checks['prefixes'] += 1
        checks['max_shortcut_steps'] = max(checks['max_shortcut_steps'],len(a))
        for Y in (1,2,3,7,10,31,100,255,1000,4096,10000,100000):
            F = sum(v<=Y for v in a)
            E = sum(v%2==0 and v<=2*Y for v in a)
            O = sum(v%2 and 3*v+1<=2*Y for v in a)
            assert F == E+O+(start<=Y)-(end<=Y)
            checks['cut_checks'] += 1
            checks['wrong_if_endpoint_dropped'] += int(F != E+O+(start<=Y))
    # Exact iterated odd recurrence with the affine rounding retained.
    for x in (3,27,97,871,6171,77031,837799):
        a = [x]
        while a[-1]!=1:
            assert len(a)<2000
            a.append(step(a[-1]))
        a.pop()
        for Y in range(1,3001):
            y, total = Y, 0
            while y:
                total += sum(y//2 < v <= y for v in a)+(x<=y//2)-(1<=y//2)
                y = (2*(y//2)-1)//3 if y>1 else 0
            assert total == sum(v<=Y and v%2 for v in a)
            checks['iterated_counts'] += 1
    # Algebraic models for the limiting equations, not integer orbits.
    # Use p=3/4 and exponent 1 only as an algebraic boundary control.
    p = Fraction(3,4)
    assert (1-p)*2+p*Fraction(2,3) == 1
    # A finite prefix can also end above the cut. In that case the
    # endpoint correction vanishes and it would be wrong to subtract one.
    for x in range(2,8192):
        a = orbit(x,7)
        Y = x
        lhs = sum(v<=Y for v in a[:-1])
        rhs = sum(step(v)<=Y for v in a[:-1])+1-int(a[-1]<=Y)
        assert lhs == rhs
        checks['above_cut'] += int(a[-1]>Y)
    assert 0 < checks['above_cut'] < 8190
    return dict(checks)


def V(x):
    return x.bit_length()-1 + (x%5)-2


def timed():
    rows = []
    for m in (8,12,16):
        # tau >= floor(1.25*(m+1))+1 checked by direct iteration.
        H = 5*(m+1)//4
        raw = corrected = 0
        for x in range(2**m,2**(m+1)):
            a = orbit(x,H)[1:]
            raw += int(min(a)>=x)
            corrected += int(min(map(V,a))>=V(x))
        rows.append(dict(m=m,horizon=H,starts=2**m,raw=raw,corrected=corrected))
    # Every balanced block concatenation is represented among the starts.
    # All starts with three ones per quartet, not just one residue per weight.
    m = 16
    xs = []
    for x in range(2**m,2**(m+1)):
        a = orbit(x,m)
        if all(sum(v%2 for v in a[i:i+4])==3 for i in range(0,m,4)):
            xs.append(a)
    assert len(xs) == comb(4,3)**4
    pivots = [min(range(m+1),key=lambda j:V(a[j])) for a in xs]
    # Explicit extra delay: 3^m = -7 (mod 2^d).
    family = []
    for d in range(5,15):
        period = 2**(d-2)
        m = next(j for j in range(period,2*period) if pow(3,j,2**d)==2**d-7)
        x = 2**m-1
        y = 3**m-1
        tail = orbit(y,d)
        assert tail[0]%8 == 0 and all(t%2 for t in tail[3:-1])
        assert tail[-1]+1 == (3**m+7)//(2**d)*3**(d-3)
        # Exact safe horizon via odd count and T^t(x)>=3^q x/2^t.
        H = (3**(m+d-3)).bit_length()-1
        assert H>=m+d
        assert min(tail)>=x
        assert tail[-1] >= x*2**(H-m-d)
        family.append(dict(d=d,m=m,raw_safe_through=H))
    return dict(scans=rows,block_words=len(xs),latest_pivot=max(pivots),
                distinct_pivot_states=len(set(a[i] for a,i in zip(xs,pivots))),
                mersenne=family)
