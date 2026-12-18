"""Independent finite controls for B, C, E3 and the corrections. No PR imports."""
from collections import Counter
from itertools import product
from math import gcd

if not __debug__:
    raise RuntimeError("Enable assertions")


def T(v):
    return (3*v+1)//2 if v % 2 else v//2


def e(v):
    w = 3*v+1
    return (w & -w).bit_length()-1


def U(v):
    return (3*v+1) >> e(v)


def F(v):
    x=U(v)
    while e(x)==1:
        x=U(x)
    while e(x)>3:
        x=(x-1)//4
    return x


def mutations():
    # Keep coefficients normalized only by the current power of 3.
    # Check every prefix, not merely the terminal difference.
    counts=Counter()
    for y in (1,7,27,97,871):
        for z in range(1,8192,2):
            if y==z:
                continue
            x,v=y,z
            A=B=0
            coords=[z-y]
            for t in range(24):
                a,b=e(x),e(v)
                xx,vv=U(x),U(v)
                coords=[3*w for w in coords]
                if a!=b:
                    d=B+min(a,b)
                    assert sum(coords) % (1 << (d+1)) == 1 << d
                    coords.append(((1<<a)-(1<<b))*xx*(1<<B))
                    assert coords[-1] % (1 << (d+1)) == 1 << d
                A+=a
                B+=b
                x,v=xx,vv
                assert sum(coords)==(v-x)*(1<<B)
                if x==v:
                    counts['coalesced']+=1
                    break
                counts['prefixes']+=1
                if len(coords)<=3:
                    counts['near']+=1
                    counts['below']+=int(abs(z-y)<1<<A)
    assert counts==dict(prefixes=446545,near=76391,below=1619,coalesced=4073)
    print("nonmeeting controls",dict(counts))
    assert U(5)==U(1)==1 and e(5)!=e(1)
    # Dropping the nonzero-prefix condition can leave only the last term.
    for k in range(1,101):
        assert sum((1,-1,1<<k))==1<<k


def rotations():
    # Synthesize primitive rational cycles by solving the affine equation
    # backwards from the last bit and test every cyclic displacement.
    words=shifts=half=0
    for n in range(2,13):
        for w in product((0,1),repeat=n):
            d=(1<<n)-3**sum(w)
            if d<=0 or any(w[k:]+w[:k]==w for k in range(1,n) if n%k==0):
                continue
            num=sum(bit*2**i*3**sum(w[i+1:]) for i,bit in enumerate(w))
            f=gcd(num,d)
            q=d//f
            current=num//f
            z=[]
            for b in w:
                z.append(current)
                assert current%2==b
                current=(3**b*current+b*q)//2
            assert current==z[0] and len(set(z))==n
            words+=1
            j=z.index(min(z))
            for h in range(1,n):
                cost=sum(w[i]!=w[(i+h)%n] for i in range(n))
                assert cost%2==0 and cost>=2
                small=min(z[(j+h)%n],z[(j-h)%n])
                assert small**4 * 3**(2*sum(w)) <= z[j]**4 * 3**cost * 4**n
                shifts+=1
                if h*2==n:
                    assert 2*sum(w[i]!=w[i+h] for i in range(h))==cost
                    half+=1
                for i in range(n):
                    r=0
                    while w[(i+r)%n]==w[(i+h+r)%n]:
                        r+=1
                    assert (z[i]-z[(i+h)%n])%(1<<r)==0
    assert (words,shifts,half)==(6315,63382,4326)
    print("primitive words, shifts, half turns",words,shifts,half)


def delays():
    # Same ranges as C4 but a streaming scan, with no affine estimates.
    for m,expected in [(8,(14,15)),(12,(129,175)),(16,(1444,1741))]:
        good=corrected=0
        rank=lambda v: v.bit_length()+v%5
        for y in range(1<<m,2<<m):
            u=y
            a=b=True
            for _ in range((5*m+5)//4):
                u=T(u)
                a=a and u>=y
                b=b and rank(u)>=rank(y)
                if not (a or b):
                    break
            good+=a
            corrected+=b
        assert (good,corrected)==expected
        print("first drops",m,good,corrected)
    for d in range(5,15):
        m,=[v for v in range(1<<(d-2),1<<(d-1)) if pow(3,v,1<<d)==(1<<d)-7]
        H=(3**(m+d-3)).bit_length()-1
        x=y=(1<<m)-1
        for _ in range(H):
            x=T(x)
            assert x>=y
    assert (m,H)==(5294,8408)
    print("endpoint",m,H)


def lag():
    assert F(13)==1 and e(13)==3 and e(F(13))==2 and e(U(13))==4
    assert F(97)==73 and F(73)==125
    assert e(17)==2 and U(17)==13 and e(13)==3
    for m,y,r,D in [(57,49,3,1),(121,103,3,1),(265,253,5,2)]:
        v=m
        for _ in range(r):
            v=U(v)
        assert v==y and (y-1)%3**D==0 and (y-1)%3**(D+1)
        assert e(m) in (2,3) and 3*m<4*y-1 and r==D+2+(D>=2)
    # Memoized stopping times for the two largest finite amplification tests.
    cache={1:0}
    last=0
    for n in range(1,1150506,2):
        x=n
        path=[]
        while x not in cache:
            path.append(x)
            assert len(path)<10000
            x=U(x)
        t=cache[x]
        for x in reversed(path):
            t+=1
            cache[x]=t
        last=max(last,cache[n])
        if n in (639169,1150505):
            assert last==(189 if n==639169 else 196)
            print("largest odd tested, max U time",n,last)


if __name__=="__main__":
    mutations()
    rotations()
    delays()
    lag()
