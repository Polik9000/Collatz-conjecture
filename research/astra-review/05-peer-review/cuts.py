"""Independent finite implications. No external files beyond the three data files.
For the optional comparison provide the Marshall checkout and both PR folders.
"""
from pathlib import Path
from fractions import Fraction as F
import ast
import json
import re
import sys

if not __debug__:
    raise RuntimeError("Enable assertions")

HERE = Path(__file__).resolve().parent
tables = json.loads((HERE/'grids.json').read_text())
core, high = (list(map(tuple,tables[k])) for k in ('117','135'))
loose = [(3,3499,3539),(3,5582,5622)]
extra = [(4,74,89),(4,76,91),(4,123,144)]
tight = [(3,3499,3519),(3,5582,5604)]
additional = [(3,2228,2246),(4,201,221),(4,326,349)]
# Starts, strict lower bound on 2^71 Lambda, and (threshold, rank) pairs.
windows = [
    (1, 350, []),
    (4640282259296926456, 63, [(88,20)]),
    (27444133206411171953, 8, [(88,8)]),
    (205632218873398596256, F(21,100), [(74,1),(75,2),(88,3)]),
    (7941964418702608664581, F(1,10**7), [(120,1)]),
    (10**25, F(1,10**82), [(400,1)]),
]


def logarithms():
    # log 2 = 2 log(4/3) + log(9/8), log 3 = 3 log(4/3) + 2 log(9/8).
    # All positive terms. Tail times scale is < 1.
    scale = 10**225
    def series(v):
        assert scale < v**400
        return sum(scale//(i*v**i) for i in range(1,401))
    a,b = series(4),series(9)
    l2,l3 = 2*a+b,3*a+2*b
    u2,u3 = l2+3*401,l3+5*401
    assert 100*l2>69*scale and 10**6*u3<1584963*l2
    # Euclidean algorithm proposes candidates. A posteriori tests only.
    old,now = (0,1),(1,0)
    p,q = l3,l2
    proposals = []
    while q:
        d,p,q = p//q,q,p%q
        old,now = now,(old[0]+d*now[0],old[1]+d*now[1])
        if old[1]*now[1]:
            a,b,c,e = (*old,*now) if old[0]*now[1]>old[1]*now[0] else (*now,*old)
            proposals.append((a,b,c,e))
        if now[1]>10**101:
            break
    for (_,lower,_),end in zip(windows,[w[0] for w in windows[1:]]+[10**100]):
        for a,b,c,e in proposals:
            if b+e>=end and a*l2>b*u3 and c*u2<e*l3:
                assert a*e-b*c==1 and min(a,b,c,e)>0
                assert (a*l2-b*u3)*2**71>lower*scale
                print("K <",end,"scaled gap >",lower,"neighbors",a,b,c,e)
                break
        else:
            raise ValueError(end)
    # Independent exact check of C1 on both clocks.
    p,q,r,s=1193652440098,753110839881,6186238995107,3903082244717
    assert p*u2<q*l3 and (r*l2-s*u3)*2**83>s*l2
    assert r*q-p*s==1 and q+s>2**42
    assert 10**5*l3>158496*u2 and l3>scale
    assert 137500000000*158496//10**5==217932000000
    for n,z,d,h in [(217932000000,85,44,42),(2**42,640,46,45),(2**100,1510,132,130)]:
        for cost,parts in [(d,1),(h,2)]:
            # Closed form instead of summing powers.
            u,v = 317,200
            left=(4*v*(1+z)+u*cost*parts)*(u**(cost+1)-v**(cost+1))
            right=4*v*(u-v)*v**cost*(n//parts)
            assert left<right
            print("rotation",n,parts,cost,left*(n//parts)//right)
    G=lambda m: (F(317,200)**m-1)*F(200,117)
    assert G(117)<F(36,100)*2**80 and G(118)<F(57,100)*2**80
    assert G(135)<10**28


def arc(m,b,grid):
    # Bound cumulative rises on a forward arc. Jump r edges at a time.
    S = 10**6
    best = [0]+[None]*m
    for i in range(m):
        height = (b-i)*S+i+584963*best[i]
        for r,v in [(1,height//S)]+[(r,c) for r,n,c in grid if height<=n*S]:
            if i+r>m:
                continue
            new=best[i]+v
            if best[i+r] is None or new<best[i+r]:
                best[i+r]=new
    return best


def certificate(m,grid,show=False):
    for K,lower,tests in windows:
        floors=[71]*m
        for b,t in tests:
            s=arc(m,b,grid)
            # At most one arc is longer than floor(m/2).
            cap=max(s[:m-t+2])+(t-1)*max(s[:m//2+1])
            if cap>=K:
                return False
            floors[t-1:]=[max(b,a) for a in floors[t-1:]]
            if show:
                print("   b t cap",b,t,cap)
        total=sum(F(1,1<<(a-71)) for a in floors)
        if total>=lower:
            return False
        if show:
            print("   scaled upper",total)
    return True


def witness_check():
    triples=set()
    rows=(HERE/'rises.txt').read_text().splitlines()
    rows+=(HERE/'extended.txt').read_text().splitlines()
    for line in rows:
        a,b,c,_,_,hexfield=line.split()
        r,n,m=map(int,(a,b,c))
        x=int(hexfield.split('=')[1],16)
        assert 0<x<1<<n and x%2
        k=0
        for _ in range(r):
            while x%2:
                x=(3*x+1)//2
                k+=1
            while x%2==0:
                x//=2
        assert k==m
        triples.add((r,n,m))
    assert len(triples)==len(rows)==63
    assert set(extra+tight+additional+[(3,2141,2159)])<=triples
    assert set(extra+tight+additional)<=set(high)
    print(len(rows),"positive witnesses checked by shortcut iteration")


def provenance(marshall,B,D):
    # Parse literal declarations without executing code in another PR.
    grids={}
    for node in ast.parse((D/'verify_restart.py').read_text()).body:
        if isinstance(node,ast.Assign) and isinstance(node.targets[0],ast.Name):
            key=node.targets[0].id
            if key in ['B2','B3']:
                grids[int(key[-1])]=list(ast.literal_eval(node.value))
    assert json.loads((B/'cycles/tables.json').read_text())==tables
    for r,files in [(2,[marshall/'Collatz'/f'MCycleGrid{a}.lean' for a in (103,108,109,110,111)]),
                    (3,[marshall/'Collatz/MCycleGrid3_111.lean']+
                     [HERE.parents[2]/'lean/MCycles'/f'Grid3_{a}Def.lean' for a in (113,114)])]:
        data=[]
        for path in files:
            literal=path.read_text().split('\ndef grid')[1].split(':=',1)[1].split('\n\n')[0]
            data.extend((int(a),int(b)) for a,b in re.findall(r'\((\d+),\s*(\d+)\)',literal))
        assert data==grids[r] and len(set(data))==len(data)
        print("matched grid",r,len(data))
    complete=[(r,n,b) for r in grids for n,b in grids[r]]
    assert set(core)<=set(complete) and certificate(117,complete)
    assert not certificate(118,complete)


if __name__=="__main__":
    if len(sys.argv)>1:
        provenance(*map(Path,sys.argv[1:]))
    else:
        logarithms()
        witness_check()
        for m,g in [(117,core),(118,core+loose[:1]),(118,core+extra),
                    (119,core+loose),(120,core+loose+extra),
                    (121,core+tight+extra+additional[:2]),
                    (122,core+tight+extra+additional),(135,high)]:
            print("M",m,"inputs",len(g))
            assert certificate(m,g,True)
            assert not certificate(m+1,g)
        # Sparse 122 variant. Test sufficiency, not uniqueness or minimum size.
        short=[row for row in core if (row[0]==2 and (row[1]==123 or row[1]>=9040))
               or (row[0]==3 and row[1] in (522,845,1371))]+tight+extra+additional
        assert len(short)==22 and certificate(122,short) and not certificate(123,short)
        print("compact 122, 22 rows",short)
        assert not certificate(117,[row for row in core if row[1]!=2141])
        print("all finite implications and negative controls passed")
