"""Finite audit of the arithmetic in E5. No asymptotic threshold is tested."""
from collections import Counter
if not __debug__:
    raise RuntimeError("Enable assertions")


def v(x,p):
    assert x>0
    e=0
    while x%p==0:
        e+=1
        x//=p
    return e


def T(x):
    return (3*x+1)//2 if x%2 else x//2


def check(n,N,S,total):
    x=n
    prev=0
    seen=set()
    rows=[]
    H=4*(N+n.bit_length()+1)
    for a in range(N):
        if x in seen:
            break
        seen.add(x)
        if prev%2==0 and x%4==3:
            y=x
            k=g=0
            while y%2:
                k+=1
                y=T(y)
            while y%2==0:
                g+=1
                y=T(y)
            assert k==v(x+1,2) and k>=2 and y%3
            assert 2**g*y+1==3**k*((x+1)//2**k)
            assert k<=v(2**g*y+1,3)
            assert a+k+g<H
            rows.append((a,x,k,g,y))
        prev,x=x,T(x)
    N=len(seen)
    H=4*(N+n.bit_length()+1)
    assert sum(k+g for a,x,k,g,y in rows)<=H
    assert sum(a+k+g>=N for a,x,k,g,y in rows)<=1
    assert max(Counter(row[4] for row in rows).values(),default=0)<=2
    total["waves"]+=len(rows)
    total["outside"]+=sum(a+k+g>=N for a,x,k,g,y in rows)
    total["one"]+=sum(y==1 for a,x,k,g,y in rows)
    total["strict"]+=sum(k<v(2**g*y+1,3) for a,x,k,g,y in rows)
    for ell in (2,3):
        last={}
        for a,x,k,g,y in rows:
            w,time=(x,a) if ell==2 else (y,a+k+g)
            assert time<H
            u=1
            color=None
            for p in S:
                part=p**v(w,p)
                u*=part
                if color is None and part**(2*len(S))>=w:
                    color=p
            b=w//u
            if w>1 and u*u>=w:
                assert color is not None
                if color in last:
                    t0,w0=last[color]
                    d=time-t0
                    assert d>0 and w<2**d * 3**(2*len(S)*d)
                    assert 3**d>color**min(v(w,color),v(w0,color))
                    total["pairs"]+=1
                last[color]=time,w
            mod=ell**k
            if b<mod:
                coeff=u if ell==2 else (u<<g)
                assert b==(-pow(coeff,-1,mod))%mod
                total["unique"+str(ell)]+=1


if __name__=="__main__":
    total=Counter()
    for n in list(range(1,8193))+[(1<<k)-1 for k in (64,127,512,1024)]:
        for i,S in enumerate(((),(3,),(5,7,11),(3,5,7,11,13,17,19))):
            check(n,(1,7,32,2000)[i],S,total)
    for name in ("waves","outside","one","strict","pairs","unique2","unique3"):
        assert total[name]>0
        print(name,total[name])
