"""Small independent controls, Python 3.10+ standard library. No network."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product

if not __debug__:
    raise RuntimeError("Run without -O")


def T(x):
    return (3*x+1)//2 if x%2 else x//2


def U(x):
    assert x>0 and x%2
    t=3*x+1
    a=(t & -t).bit_length()-1
    return t>>a,a


def survival():
    # Direct, uncached magnitude paths of the negative map up to first hit.
    loss=Q(0)
    for start in range(7,2001,2):
        v=start
        seen=set()
        ones=0
        while v!=5 and v not in seen:
            seen.add(v)
            ones+=v%2
            v=(3*v-1)//2 if v%2 else v//2
        if v==5 and ones%2==0:
            d=len(seen)-3*ones//2
            assert d>0 and start<=5*(1<<d)
            loss += (0,Q(3,4),3)[-start%3]*Q(1,4**d)
    kept=Q(1,4)-loss-Q(75,4000)
    assert loss==Q(894465,4194304) and kept==Q(377339,20971520)>Q(1,64)
    assert (1-Q(3,2048))/192-Q(1,1024)>Q(1,384)
    assert 1+Q(17,5000)<Q(1088,1000)*Q(949,1000)
    # First strict crossing. Enumerate legal input classes directly.
    tests=0
    for d in range(4):
        for h in range(1,11):
            for word in product((0,1), repeat=h):
                a=0
                for l,bit in enumerate(word,1):
                    a+=bit
                    if 3**a>1<<(l+d):
                        break
                if l!=h or 3**a<=1<<(l+d):
                    continue
                assert word[-1]==1 and 2*3**a <= 3*(1<<(h+d))
                def legal(v):
                    for bit in word:
                        if bit:
                            if (2*v-1)%3:
                                return False
                            v=(2*v-1)//3
                        else:
                            v*=2
                    return True
                mod=3**a
                valid=[v for v in range(mod) if legal(v)]
                assert len(valid)==1
                v=valid[0]
                assert legal(v+mod) and not legal(v+mod//3)
                tests+=1
    # Compare exact ballot DP (constant slack 1) with enumeration.
    # q-c*i >= -1 iff 3**(q+1) >= 2**i.
    counts=Counter({0:1})
    out=[]
    for i in range(1,257):
        counts=Counter({q:counts[q]+counts[q-1] for q in range(i+1) if 3**(q+1)>=2**i})
        if i<=13:
            direct=sum(all(3**(sum(w[:l])+1)>=2**l for l in range(1,i+1))
                       for w in product((0,1),repeat=i))
            assert direct==sum(counts.values())
        if i in (16,32,64,128,256):
            out.append((i,sum(counts.values())))
    near=0
    for r in range(4,21):
        for v in range(2,70):
            z=9**r*v-5
            w=z
            for d in range(1,r+1):
                w=T(w)
                if (w+5)%9**r==0 and w+5<2*(z+5):
                    assert d%3==0 and d<=15
                    near+=1
    assert near
    print("S1, E1: loss, retained, crossings, close pairs",loss,kept,tests,near)
    print("ballot counts",out)


def mixed_residues():
    # The transfer identity holds for any rational future/past Bernoulli
    # parameters with weights defined by their Radon-Nikodym ratios.
    # (3/4,1/2) is the s=1 boundary test, not a claimed orbit exponent.
    total=0
    for p,q in [(Q(3,4),Q(1,2)),(Q(5,7),Q(4,7)),(Q(7,10),Q(3,5))]:
        dist=[Q(1)]
        for r in range(1,5):
            n=3**r
            order=2*3**(r-1)
            new=[Q(0)]*n
            for prev,prob in enumerate(dist):
                for a in range(1,order+1):
                    k=(3*prev+1)*pow(2,-a,n)%n
                    new[k]+=prob*q*(1-q)**(a-1)/(1-(1-q)**order)
            dist=new
            assert sum(dist)==1 and sum(dist[2::3])==1/(2-q)
            for k in (0,1,3):
                M=n*2**k*5
                left=Counter()
                push=Counter()
                wrong=Counter()
                for x in range(2*M):
                    w=dist[x%n]/5
                    y=x
                    for _ in range(k+1):
                        w*=p if y%2 else 1-p
                        y=T(y)
                    left[x%M]+=w
                    push[T(x)%M]+=w*(q/p if x%2 else (1-q)/(1-p))
                    wrong[T(x)%M]+=w
                assert sum(left.values())==1 and left==push and left!=wrong
                total+=M
    print("H2: tested residue equations incl. CRT",total)


def modular_transport():
    # Exact transfer rho_m and projections by summing the infinite
    # geometric progression in each exponent class.
    dist=[Q(1)]
    for m in range(1,6):
        N=3**m
        order=2*N//3
        new=[Q(0)]*N
        for y in range(N):
            for a in range(1,order+1):
                t=(1<<a)*y-1
                if t%3==0:
                    new[y]+=dist[(t//3)%(N//3)]*Q(2**(order-a),2**order-1)
        assert all(sum(new[i::N//3])==v for i,v in enumerate(dist))
        assert sum(new)==1
        dist=new
    # Exact weighted decomposition into first meetings at a nonperiodic
    # target. Truncate each incoming exponent at 8, not the source height.
    z=5
    paths=[(z,(),(z,))]
    checked=0
    for t in range(1,6):
        paths=[((y*(1<<a)-1)//3,(a,)+word,((y*(1<<a)-1)//3,)+states)
               for y,word,states in paths for a in range(1,9) if (y*(1<<a)-1)%3==0]
        weights=[]
        for x,word,states in paths:
            w=Q(1,x)
            for a,v in zip(word,states):
                assert x==v
                w*=Q(3*x,3*x+1)
                x,b=U(x)
                assert a==b
            assert x==z and w==Q(3**t,(1<<sum(word))*z)
            weights.append(w)
        common=Counter()
        first=Counter()
        for i,(x,word,states) in enumerate(paths):
            for j,(y,other,vs) in enumerate(paths):
                tau=next(a for a in range(t+1) if states[a]==vs[a])
                changes=[k for k,(a,b) in enumerate(zip(word,other)) if a!=b]
                assert (max(changes)+1 if changes else 0)==tau
                # dyadic separation on every run before the first hit
                last=0
                for k in changes:
                    assert states[last]!=vs[last]
                    assert (states[last]-vs[last])%(1<<(1+sum(word[last:k])))==0
                    last=k+1
                first[tau]+=weights[i]*weights[j]
                checked+=1
        for step in range(t+1):
            branches=Counter()
            for (_,_,states),weight in zip(paths,weights):
                branches[states[step]]+=weight
            common[step]=sum(w*w for w in branches.values())
            assert first[step]==common[step]-common[step-1]
        assert sum(first.values())==sum(weights)**2
    # Enumerate binary classes (two roles combined by exact counts).
    g=Counter()
    for x in range(1,2**13,2):
        _,a=U(x)
        g[min(13,a)]+=1
    assert all(g[a]==2**(12-a) for a in range(1,13))
    diff=sum(g[a]*g[b] for a in g for b in g if a!=b)
    absolute=sum(abs(a-b)*g[a]*g[b] for a in g for b in g)
    assert Q(diff,2**24)==Q(2,3)*(1-Q(1,4**12))
    assert Q(absolute,2**24)==2*sum(Q(1,2**i)-Q(1,4**i) for i in range(1,13))
    print("M1-M3: exact truncated pairs, mismatch, abs",checked,Q(diff,2**24),Q(absolute,2**24))


def prime_and_change():
    num=returns=0
    for x in range(1,4097):
        states=[]
        seen=set()
        while x not in seen:
            seen.add(x)
            states.append(x)
            x=T(x)
        last={}
        for i,w in enumerate(states):
            if w<=1 or not w%2:
                continue
            for p in (3,5,7,11,13,17,19):
                v=w
                while v%p==0:
                    v//=p
                power=w//v
                if power**28<w:
                    continue
                # l/L in (f/2, f], integer comparisons.
                k=1
                while power**(2*k)<=w:
                    k*=2
                assert power**k<=w<power**(2*k)
                num+=1
                if (p,k) in last:
                    t,u=last[p,k]
                    d=i-t
                    assert min(u,power)<3**d and power<=18**d
                    returns+=1
                last[p,k]=i,power
    assert returns
    # E4, solve v3-free counterexample by exhaustive residue classes.
    for j in range(3,11):
        P=1<<(2*j-4)
        match=[m for m in range(P,2*P) if (15*pow(9,m,8*P)+1)%(8*P)==0]
        assert len(match)==1
        z=1+10*9**match[0]
        for i in range(j):
            z,a=U(z)
            assert a==(1 if i==0 else 2) and z>1
    print("P1: charged pairs, returns",num,returns,"E4 direct through j=10")


def mixed_pieces():
    # R1: actual regular/irregular/regular pieces, reference changes.
    tested=huge=0
    for x in list(range(3,4096))+[(2**k-1)//3 for k in range(12,82,2)]:
        path=[x]
        for _ in range(20):
            path.append(T(path[-1]))
        for cut in (1,4,8):
            cuts=(0,cut,15,20)
            # use full short period on the two outside segments
            triples=[]
            for l,r in zip(cuts,cuts[1:]):
                q=sum(v%2 for v in path[l:r])
                R=2**(r-l)*path[r]-3**q*path[l]
                triples.append((r-l,q,R))
            refs=[Q(R,2**length-3**q) if i!=1 else Q(0)
                  for i,(length,q,R) in enumerate(triples)]+[Q(0)]
            if any(path[l]==ref for l,ref in zip(cuts,refs)):
                continue
            P=1
            for ref in refs:
                P*=ref.denominator
            total=sum(q for length,q,R in triples)
            F=P*3**total*(x-refs[0])
            for i,(length,q,R) in enumerate(triples):
                l,r=cuts[i:i+2]
                total-=q
                term=P*3**total*2**l*(3**q*refs[i]+R-2**length*refs[i+1])
                d=l if i==1 else r
                assert F and F%2**d==0 and term%2**d==0
                F+=term
                assert F==P*3**total*2**r*(path[r]-refs[i+1])
                if i==1 and q==0:
                    huge+=1
            assert F==P*2**20*path[-1]
            tested+=1
    assert huge
    print("R1: mixed transports, all-zero free segments",tested,huge)


def extra_controls():
    # Finite forms of H3: induction split and barrier, with c=log_3(2).
    checked=good=0
    for j in (9,12,15):
        for x in range(1,2**j+1):
            v=x
            q=0
            ok=True
            for i in range(j+1):
                d=3+((1+min(i,j-i))**2-1).bit_length()
                if v*(1<<d)<=1<<j:
                    ok=False
                    break
                assert (3**(q+1))*(1<<d)>=1<<i
                q+=v%2
                v=T(v)
            good+=ok
            checked+=1
    assert 0<good<checked
    # S2 uses c>.63 and log2(9/8)>.16.
    assert 3**63<2**100 and 9**25>8**25*16
    assert Q(63,100)*Q(16,10000)-Q(37,100000)>Q(5,10000)
    # M4: compare the two different orderings on a common finite measure.
    # Do not impose a time cap on the height side of a comparison.
    z=5
    start=[]
    for q in range(1,4096,2):
        v=q
        w=Q(1,q)
        t=0
        while v!=1 and v!=z:
            w*=Q(3*v,3*v+1)
            v,_=U(v)
            t+=1
        if v==z:
            start.append((q,t,w))
    left=right=0
    for N in range(1,33):
        B=H=late=fast=Q(0)
        for q,t,w in start:
            by_height=q*3**N<=4**N
            by_time=t<=N
            B+=w*by_height
            H+=w*by_time
            late+=w*(by_height and not by_time)
            fast+=w*(by_time and not by_height)
        assert B-H==late-fast
        left+=late>0
        right+=fast>0
    assert left and right
    print("H3: finite splits, retained",checked,good,
          "M4: sources, nonempty late, fast",len(start),left,right)


if __name__=="__main__":
    survival()
    mixed_residues()
    modular_transport()
    prime_and_change()
    mixed_pieces()
    extra_controls()
