"""Run from repository root with Python >=3.10, assertions enabled."""
from collections import Counter
import csv
from math import comb
from fractions import Fraction
from pathlib import Path
import tempfile
import subprocess
import sys
import shutil
import hashlib

if not __debug__:
    raise RuntimeError("Enable assertions")


def U(x):
    y = 3*x+1
    return y//(y & -y)


def a(x):
    y = 3*x+1
    return (y & -y).bit_length()-1


def census():
    groups = Counter()
    result = set()
    stop = Counter()
    least = Fraction(1)
    for n in range(2, 1000001):
        x, j, q, power, den = n, 0, 0, 1, 1
        crossed = False
        while x != 1:
            j += 1
            assert j < 2000
            den *= 2
            if x % 2:
                x = (3*x+1)//2
                q += 1
                power *= 3
            else:
                x //= 2
            if not crossed:
                assert (power < den) == (x < n)
                if x < n:
                    crossed = True
                    stop[j] += 1
            if power < den and x >= n and n > 2:
                result.add((n,j,q))
                groups[j,q] += 1
        assert crossed
    assert max(stop)==176 and stop[176]==1
    assert len(result)==593 and len({n for n,j,q in result})==550
    assert max(n for n,j,q in result)==4614
    print("Census",sorted(groups.items()), "Terras",max(stop),sum(stop.values()))
    few = set()
    for n,j,q in result:
        x = n
        last = runs = 0
        for _ in range(j):
            b = x%2
            runs += b > last
            last = b
            x = (3*x+1)//2 if b else x//2
        if runs<=7:
            few.add((n,j,q))
        count = sum(comb(q-1,k-1)*comb(j-q+1,k) for k in range(1,runs+1))
        least = min(least,Fraction(count,comb(j,q)))
    print("<=7 within census",len(few),"min run CDF",least,float(least))
    for file,want in [('phase2/parity_word_pruned_J80.csv',{v for v in result if v[1]<=80}),
                      ('phase3/known_sequences_diagnostics.csv',result),
                      ('phase3/paradoxical_at_most_7_runs.csv',few)]:
        with open('results/'+file) as f:
            got = [tuple(int(r[k]) for k in ('n','j','q')) for r in csv.DictReader(f)]
        assert set(got)==want and len(got)==len(want)
        print("matched",file,len(got))


def entropy():
    p=6309
    assert 3**p < 2**10000
    assert 10000**10000 < 2**9500 * p**p * (10000-p)**(10000-p)
    assert p**2 < 3*(10000-p)**2
    assert 7**20 < 4**20 * 2**19
    assert Fraction(19,20)*(Fraction(21,20)+Fraction(1,1024)) < Fraction(999,1000)
    for m in range(4,401):
        lo=p*m//10000-2
        assert 3**lo*2**m+3**m <= 2**(2*m-1)
        high=sum(comb(m,k) for k in range(lo+1,m+1))
        assert high**20 <= 3**20*2**(19*m)
    print("entropy rational certificates and m=4..400 OK")


def shorter_modulus():
    # Build the class from the forward affines, independently of verify.py.
    cases=0
    for d,h in [(2,1),(3,1),(4,1),(6,1),(10,2),(21,5),(71,10),(147,20),(276,32)]:
        for J in [1,2,4,10]:
            ell=d
            while 3**(ell+J+1)*2**d < 2**(ell+2*J+2)*3**d:
                ell+=1
            W=[1]*ell+[2]*J
            R=S=0
            for b in W:
                R=3*R+2**S
                S+=b
            M=2**(S+1)
            y0=((2**S-R)*pow(3**len(W),-1,M)) % M
            t=3**(d-h)
            y=y0+M*((1-y0)*pow(M,-1,t)%t)
            assert y>1 and (y-1)%t==0
            p=(4*y-1)//3
            assert a(p)==2 and U(p)==y
            x=y
            for i,b in enumerate(W+[None]):
                if d<=6:
                    # Exhaust every inverse path with endpoint below p.
                    front={x}
                    for r in range(d+1):
                        assert not any(m<p and a(m) in (2,3) for m in front)
                        if r==d:
                            break
                        nxt=set()
                        for v in front:
                            num=2*v
                            # Each reverse step shrinks (v+1) by at most factor 2/3.
                            while (num+2)*2**(d-r-1) < 3**(d-r)*(p+1):
                                if num%3==1:
                                    nxt.add((num-1)//3)
                                num*=2
                        front=nxt
                if b is not None:
                    assert a(x)==b
                    x=U(x)
            cases+=1
    print("shortened CRT",cases,"including exhaustive inverse checks",16)


def cuts():
    count=0
    pairs=set()
    with open('results/phase5.3/phase53_midpoint_cuts.csv') as f:
        for row in csv.DictReader(f):
            n,j,q,k=[int(row[key]) for key in ('n','j','q','k')]
            trajectory=[n]
            for _ in range(j):
                x=trajectory[-1]
                trajectory.append((3*x+1)//2 if x%2 else x//2)
            w=''.join(str(t%2) for t in trajectory[:-1])
            assert w==row['parity_word'] and trajectory[-1]==n+1
            assert w.count('1')==q
            odd=w[:k].count('1')
            x=trajectory[k]
            rp=(x<<k)-3**odd*n
            rs=((n+1)<<(j-k))-3**(q-odd)*x
            M=3**odd*2**(j-k)
            B=((3**q-2**q)*2**(j-q)-2**j)//(2**j-3**q)
            exact=Fraction(3**odd*B+rp,2**k)
            ext=Fraction(3**odd*B,2**k)+Fraction(3,2)**odd-1
            assert 0<x<=M and x<=exact<=ext
            assert [int(row[t]) for t in list(row)[5:]]==[odd,rp,rs,M,x,x,B,exact.numerator,
                exact.denominator,ext.numerator,ext.denominator,0]
            count+=1
            pairs.add((n,j,k))
    assert count==len(pairs)==842
    print("cuts",count)


def return_map(p):
    x=U(p)
    while a(x)==1:
        x=U(x)
    while a(x)>=4:
        x=(x-1)//4
    return x


def lag():
    assert return_map(97)==73 and return_map(73)==125 and return_map(13)==1
    # Integral rational thresholds for the extension in LAG.md.
    for h in [1,2,3,4,5,8,10,12,16,20,24,28,30,32]:
        R = Fraction(8,3)*Fraction(3,2)**h
        Z = (R.numerator-1)//R.denominator-1
        T = 0
        for z in range(1,Z+1,2):
            x,t = z,0
            while x!=1:
                x=U(x)
                t+=1
                assert t<10000
            T=max(t,T)
        L=0
        while 4**L*2**h < 2*3**(L+h):
            L+=1
        print("h,Z,T,L,D",h,Z,T,L,T+L)
    # Exhaust forward paths, recording the least P-source at each depth.
    bound,depth=200000,18
    first=[{} for _ in range(depth+1)]
    checked=0
    best=None
    for m in range(3,bound,2):
        if a(m) not in (2,3):
            continue
        y=U(m)
        if a(m)==2:
            D,f=0,y-1
            while f and f%3==0:
                D+=1
                f//=3
            x=y
            i=0
            while True:
                for r in range(1,depth+1):
                    checked+=1
                    if x in first[r]:
                        assert r-i>D+1,(m,y,x,r,i,D,first[r][x])
                        best=min(best or 10**9,r-i-D)
                if a(x)!=1:
                    break
                x=U(x)
                i+=1
        x=m
        for r in range(1,depth+1):
            x=U(x)
            first[r].setdefault(x,m)
    print("lag comparisons (m>=3)",checked,"least surplus",best)
    assert best==2 and U(U(U(121)))==U(137)==103 and a(121)==2
    assert U(13)==5 and a(5)==4 and U(5)==1
    assert U(41)==31 and U(9)==7


def recover():
    # Run a temporary copy with only the profiler lookup redirected.
    base=Path('results/phase5.47')
    with tempfile.TemporaryDirectory() as td:
        folder=Path(td)/'phase5.47'
        folder.mkdir()
        (folder.parent/'phase5.45').mkdir()
        shutil.copy('results/phase5.45/bench.json',folder.parent/'phase5.45')
        for name in ['ledger.jsonl','measurements.json']:
            shutil.copy(base/name,folder)
        code=(base/'model.py').read_text()
        start,end=code.index('def kernel('),code.index('cpu = lambda')
        (folder/'model.py').write_text(code[:start]+'def kernel(label): return kern(label)\n'+code[end:])
        subprocess.run([sys.executable,str(folder/'model.py')],check=True,capture_output=True)
        got=(folder/'model_out.json').read_bytes()
        assert got==(base/'model_out.json').read_bytes()
        print("recovered 5.47",hashlib.sha256(got).hexdigest())


if __name__ == '__main__':
    entropy()
    shorter_modulus()
    cuts()
    recover()
    lag()
    census()
