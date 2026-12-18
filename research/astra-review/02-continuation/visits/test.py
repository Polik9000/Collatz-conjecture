"""Finite tests for distinct intervals. No assumption of infinite escape."""
from math import comb
if not __debug__:
    raise RuntimeError()

def T(x):
    return x//2 if not x%2 else (3*x+1)//2

# Strict log and entropy comparisons by powering.
assert 3**10000<2**15850
assert 3**6300<2**10000
assert 5**100 > 2**96 * 3**60 * 2**40
assert 100**1000 < 2**951*63**630*37**370
# H(log_3 2) < H(.6309) < .950
assert 3**6309 < 2**10000
assert 10000**10000 < 2**9500*6309**6309*3691**3691
assert 951*21 < 999*20
assert 21*950*63*1585*1024 + 20*950*100000 < 999*20*100000*1024

for j in range(1,17):
    seen=set()
    for x in range(1,2**j+1):
        a=x
        word=0
        for _ in range(j):
            word=2*word+a%2
            a=T(a)
        assert word not in seen
        seen.add(word)
        R=(a<<j)-3**word.bit_count()*x
        assert 0<=R<=3**j-2**j
print("checked parity bijections and affine bounds j=1..16")
tests=0
for n in range(1,3001):
    orbit=[]
    used=set()
    while n not in used:
        orbit.append(n)
        used.add(n)
        n=T(n)
    for j in (3,6,9,12):
        if len(orbit)<=j+4:
            continue
        for D in (0,1,4):
            high=set()
            low=set()
            for i in range(len(orbit)-D-j):
                x=orbit[i]
                if (x+1)%(2**D) or x+1>2**(j+D):
                    continue
                assert orbit[i+D]==3**D*((x+1)>>D)-1
                word=tuple(z%2 for z in orbit[i+D:i+D+j])
                if sum(word)>63*j//100:
                    assert word not in high
                    high.add(word)
                else:
                    z=orbit[i+D+j]
                    assert z not in low and z<=3**(D+63*j//100)+(3**j//2**j)
                    low.add(z)
            assert len(high)<=sum(comb(j,k) for k in range(63*j//100+1,j+1))
            tests+=1
print('distinct-prefix splits',tests)
# The stronger unqualified V=o(N) on every orbit is false at fixed D=1.
assert T(T(1))==1 and (1+1)%2==0
print('periodic control: 1 hits D=1 every second step')
