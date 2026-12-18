"""Alternative proof of the finite step. Reads the proposed neighbor pairs only."""
from pathlib import Path
import ast
import json

if not __debug__:
    raise RuntimeError("run without -O")

def log_interval(k):
    # -log(1-1/k) with termwise integer rounding, remaining geometric tail
    terms=650
    lower=sum(P//(i*k**i) for i in range(1,terms+1))
    return lower,lower+terms+P//((k-1)*k**terms)+1

P=10**242
a,A=log_interval(3)  # log(3/2)
b,B=log_interval(4)  # log(4/3)
l,L=a+b,A+B
h,H=l+a,L+A
assert 10**6*H<1584963*l
scale=10**12
D=584963

def cap(m,threshold,points):
    # Max cumulative odd steps from a single small minimum, no rounding to logs.
    s=[0]
    for j in range(m):
        def height(i):
            return (threshold-i)*scale+i+D*s[i]*10**6
        bound=s[j]+height(j)//scale
        for r,n,u in points:
            i=j+1-r
            if i>=0 and height(i)<=n*scale:
                bound=min(bound,s[i]+u)
        s.append(bound)
    return s

def partition(s,t):
    # Max over every positive composition of exactly m into t segments.
    m=len(s)-1
    best=s.copy()
    for c in range(2,t+1):
        best=[0]*c+[max(best[i-j]+s[j] for j in range(1,i-c+2)) for i in range(c,m+1)]
    return max(best[t:])

root=Path(__file__).parent
rows=[line for line in (root/'check.txt').read_text().splitlines() if line.startswith('K >=')]
starts=[1,4640282259296926456,27444133206411171953,77692117359936589403,
        205632218873398596256,7941964418702608664581,10**30,10**100]
jobs=[[],[(20,88)],[(13,88)],[(7,88)],[(1,74),(2,75),(3,88)],[(1,120)],[(1,400)]]
assert len(rows)>=7
for M in [117,118,119,135]:
    grid=json.loads((root/'tables.json').read_text())[str(117 if M in (118,119) else M)]
    if M in (118,119):
        grid.append([3,3499,3539])
    if M==119:
        grid.append([3,5582,5622])
    for j,line in enumerate(rows[:7]):
        k=starts[j]
        (p,q),(u,v)=ast.literal_eval(line.split('neighbors ')[1].replace(') (','),('))
        assert min(p,q,u,v)>0 and p*v-u*q==1 and p*l>q*H and u*L<v*h
        assert q+v>=starts[j+1]
        rhs=sum(1<<(400-max([71]+[x for t,x in jobs[j] if t<=i])) for i in range(1,M+1))
        assert (p*l-q*H)*2**400 > P*rhs
        for t,x in jobs[j]:
            s=cap(M,x,grid)
            c=partition(s,t)
            print(M,k,t,x,c)
            assert c<k
print('independent finite check passed')
