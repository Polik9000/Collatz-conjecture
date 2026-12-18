"""Small-source search and an independent reverse-word check of the lag lemma."""
from collections import defaultdict

def val(n,p):
    c=0
    while n%p==0:
        n//=p
        c+=1
    return c

def U(x):
    v=3*x+1
    return v>>val(v,2)

def trial(limit=150000,depth=11):
    targets=defaultdict(list)
    for y in range(7,limit,6):
        p=(4*y-1)//3
        d=val(y-1,3)
        x=y
        for i in range(val(y+1,2)):
            targets[x].append((y,p,d,i))
            x=U(x)
    best={}
    total=0
    for m in range(1,4*limit//3,2):
        if val(3*m+1,2) not in [2,3]:
            continue
        x=m
        for r in range(1,depth+1):
            x=U(x)
            for y,p,d,i in targets.get(x,()):
                if m<p:
                    total+=1
                    extra=r-i-d
                    assert extra>=2+(d>=2)
                    best[d]=min(best.get(d,(100,)),(extra,y,p,m,i,r))
    print('strict hits',total,'best (extra,y,p,m,i,r)',sorted(best.items()))
    return best

def reverse(x,cap,r):
    if r==0:
        yield x
        return
    b=1
    while ((x<<b)-1)//3+1 <= (cap+1)*3**(r-1)//2**(r-1):
        a,rem=divmod((x<<b)-1,3)
        if rem==0 and (r!=1 or b in (2,3)):
            yield from reverse(a,cap,r-1)
        b+=1

if __name__=='__main__':
    assert __debug__
    best=trial()
    assert best[1][0]==2
    checks=0
    for y in range(7,1200,6):
        p=(4*y-1)//3
        d=val(y-1,3)
        for i in range(min(4,val(y+1,2))):
            x=(y+1)*3**i//2**i-1
            for r in range(1,min(9,i+d+2+(d>=2))):
                assert all(m>=p for m in reverse(x,p-1,r))
                checks+=1
    print('reverse checks',checks)
