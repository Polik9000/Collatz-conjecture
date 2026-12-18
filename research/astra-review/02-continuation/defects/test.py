"""Controls for the compressed affine representation and a finite B_r census."""
from fractions import Fraction as Q
from itertools import product

def T(x):
    return x//2 if x%2==0 else (3*x+1)//2

def affine(word):
    d=q=0
    for i,odd in enumerate(word):
        if odd:
            d=3*d+2**i
            q+=1
    return q,d

def check(pieces):
    w=sum((u*c for u,c in pieces),())
    q,d=affine(w)
    x=(-d*pow(3**q,-1,2**len(w)))%(2**len(w)) or 2**len(w)
    s=x
    starts=[]
    for u,c in pieces:
        a,b=affine(u)
        f=Q(b,2**len(u)-3**a)
        starts.append((s,f))
        for bit in u*c:
            assert s%2==bit
            s=T(s)
    rhs=3**q*(x-starts[0][1])
    shift=0
    for i,(u,c) in enumerate(pieces[:-1]):
        shift+=len(u)*c
        q-=sum(u)*c
        rhs+=2**shift*3**q*(starts[i][1]-starts[i+1][1])
    assert rhs==2**len(w)*(s-starts[-1][1])
    return rhs==0

if __name__=='__main__':
    assert __debug__
    library=[w for j in range(1,4) for w in product((0,1),repeat=j)]
    count=zero=0
    for a,b,c in product(library,repeat=3):
        for u,v,w in [(1,2,3),(3,1,1),(4,5,7)]:
            zero+=check([(a,u),(b,v),(c,w)])
            count+=1
    assert check([((1,0),30)])
    print('compressed identities',count,'zero outputs',zero)
    print('N  B1 B2 B3 B4')
    for n in (4,8,12,16,20):
        best=[0]*4
        for x in range(1,2**n,2):
            s=0
            for i in range(4):
                while x%2:
                    s+=1
                    x=T(x)
                while x%2==0:
                    x=T(x)
                best[i]=max(best[i],s)
        assert best[0]==n
        print(n,*best)
