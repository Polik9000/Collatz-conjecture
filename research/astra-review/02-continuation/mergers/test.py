"""Test nonmeeting Syracuse pairs with bounded Hamming distance."""
from collections import Counter

def word(x,j):
    path=[x]
    ex=[]
    for _ in range(j):
        a=3*x+1
        e=(a&-a).bit_length()-1
        ex.append(e)
        x=a>>e
        path.append(x)
    return path,ex

def run():
    assert __debug__
    stats=Counter()
    for y in (1,7,27,97,871):
        X,a=word(y,24)
        for z in range(1,8192,2):
            Z,b=word(z,24)
            h=A=B=F=0
            d=z-y
            if not d:
                continue
            for i,(p,q) in enumerate(zip(a,b)):
                F=3*F+(2**p-2**q)*X[i+1]*2**B
                A+=p
                B+=q
                h+=p!=q
                j=i+1
                assert (Z[j]-X[j])<<B == 3**j*d+F
                if Z[j]==X[j]:
                    stats['coalesced']+=1
                    break
                stats['prefixes']+=1
                if h<=2:
                    stats['near']+=1
                    # Recompute directly from the independent affine remainders.
                    def R(t):
                        return sum(3**(j-k-1)*2**sum(t[:k]) for k in range(j))
                    assert 3**j*d+F == 3**j*z+R(b)-2**B*X[j]
                    assert 3**j*y+R(a)==2**A*X[j]
                    if abs(d)<2**A:
                        stats['below_naive']+=1
    print(dict(stats))
    assert word(5,1)[0][-1]==word(1,1)[0][-1]==1
    print('coalescing control 5 and 1, just one changed exponent forever')
    # Nonmeeting control: matched valuations imply separation >=2^(A+1).
    for j in range(1,151):
        z=1+2**(2*j+1)
        assert word(z,j)[1]==[2]*j and word(z,j)[0][-1]==1+2*3**j
    print('150 exact near-threshold controls with anchor 1')

if __name__=='__main__':
    run()
