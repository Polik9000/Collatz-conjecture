"""Independent arithmetic layer. Bounds on rises are inputs, replayed separately.
Run with standard Python 3.10+ and assertions enabled."""
from fractions import Fraction as Q
from pathlib import Path
import json

if not __debug__:
    raise RuntimeError("Run without -O")
ROOT = Path(__file__).resolve().parent
tables = json.loads((ROOT / "grids.json").read_text())
intervals = (
    (1, 350, []),
    (4640282259296926456, 63, [(88, 20)]),
    (27444133206411171953, 8, [(88, 8)]),
    (205632218873398596256, Q(21, 100), [(74, 1), (75, 2), (88, 3)]),
    (7941964418702608664581, Q(1, 10**7), [(120, 1)]),
    (10**25, Q(1, 10**82), [(400, 1)]),
)


def log_bounds(x):
    # log(x) = 2 atanh((x-1)/(x+1)). Rational lower and upper.
    v = Q(x-1, x+1)
    n = 380
    lo = 2*sum(v**(2*i+1)/(2*i+1) for i in range(n))
    return lo, lo + 2*v**(2*n+1)/((2*n+1)*(1-v*v))


def farey(tests=intervals):
    l, L = log_bounds(2)
    m, M = log_bounds(3)
    assert l > Q(69, 100) and M < l*Q(1584963, 10**6)
    # Naive mediants, no continued-fraction proposals needed.
    a,b,c,e = 2,1,1,1
    for (_,bound,_), limit in zip(tests, [w[0] for w in tests[1:]]+[10**100]):
        while b+e < limit:
            p,k = a+c,b+e
            if p*l > k*M:
                a,b = p,k
            else:
                assert p*L < k*m
                c,e = p,k
        assert a*e-b*c == 1 and a*l>b*M and c*L<e*m and b+e >= limit
        assert (a*l-b*M)*2**71 > bound
        print("limit",limit,"lower",bound,"bracket",c,e,a,b)
    for count,cap in [(118,Q(57,100)*2**80),(135,10**28)]:
        assert sum(Q(317,200)**j for j in range(count)) < cap


def arc(m,b,grid):
    # Derive from the END of each possible last block.
    S = [0]
    h = [b*10**6]
    for j in range(1,m+1):
        cand = [S[j-1] + h[j-1]//10**6]
        for r,n,cap in grid:
            if j>=r and h[j-r] <= n*10**6:
                cand.append(S[j-r]+cap)
        S.append(min(cand))
        h.append((b-j)*10**6 + j + 584963*S[j])
    return S


def check(m,grid,show=False,tests=intervals):
    for K,lower,ranks in tests:
        costs = [Q(1)]*m
        for b,t in ranks:
            s = arc(m,b,grid)
            bound = max(s[1:m-t+2])+(t-1)*max(s[1:m//2+1])
            if bound>=K:
                return False
            if show:
                print("  rank",t,"bits",b,"odd upper",bound)
            for i in range(t-1,m):
                costs[i]=min(costs[i],Q(1,2**(b-71)))
        if sum(costs)>=lower:
            return False
        if show:
            print("  scaled upper",sum(costs))
    return True


def witness():
    grid = tables["122"]
    lines = (ROOT / 'replay.txt').read_text().splitlines()
    assert len(lines)==len(grid)==len({(r,n) for r,n,b in grid})==22
    played = 0
    for row,line in zip(grid,lines):
        fields = line.split()
        assert list(map(int,fields[:3]))==row
        r,n,b = row
        kv = dict(u.split('=') for u in fields[3:])
        if r==2:
            assert int(kv['max_tested'])==b
        else:
            x = int(kv['start_hex'],16)
            assert x%2 and 0<x<2**n
            score = 0
            for _ in range(r):
                while x%2:
                    score+=1
                    x=(3*x+1)//2
                while x%2==0:
                    x//=2
            assert score==b
        played += int(kv['played'])
    print("replay",len(grid),"rows, including",len([r for r,n,b in grid if r>2]),
          "direct witnesses, simulations",played)


def main():
    farey()
    witness()
    g = tables["117"]
    h = [[3,3499,3539],[3,5582,5622]]
    j = [row for row in tables["122"] if row[0]==4 and row[1]<=123]
    for m,grid in [(117,g),(118,g+h[:1]),(118,g+j),(119,g+h),
                   (120,g+h+j),(121,[w for w in tables["122"] if w[1]!=326]+
                                    [w for w in g if w not in tables["122"]]),
                   (122,tables["122"]),(135,tables["135"])]:
        print("M",m,"inputs",len(grid))
        assert check(m,grid,show=m==122)
    assert not check(117,[row for row in g if row[1]!=2141])
    assert not check(123,tables["122"])
    assert not check(136,tables["135"])
    for m in (117,122):
        grid=tables[str(m)]
        print("removable individually",m,[row for row in grid if check(m,[v for v in grid if v!=row])])
    print("directly tested intersection with T",len([r for r in tables['135'] if r in tables['122']]))
    print("lean-oriented variant")
    # Three height recursions. Closed geometric estimate at the last cut.
    reduced = [(a,lo,[(112 if b in (88,120) else b,t) for b,t in tests])
               for a,lo,tests in intervals[:-1]]
    reduced[-1] = (intervals[-2][0],Q(1,10**10),[(112,1)])
    final = (10**30,Q(1,10**82),[])
    farey(reduced+[final])
    assert 400*sum(Q(317,200)**j for j in range(135)) < final[0]
    assert Q(135,2**329) < final[1]
    for m in (117,122):
        print("reduced variant",m)
        assert check(m,tables[str(m)],show=True,tests=reduced)
    print("all arithmetic assertions passed")


if __name__=="__main__":
    main()
