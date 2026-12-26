# Independent check: Pade by linear algebra (not the closed formula), exact.
from fractions import Fraction as Fr
import math,sys
def solve(A,b):
    n=len(A);M=[row[:]+[b[i]] for i,row in enumerate(A)]
    for c in range(n):
        p=next(r for r in range(c,n) if M[r][c]!=0); M[c],M[p]=M[p],M[c]
        iv=1/M[c][c]; M[c]=[x*iv for x in M[c]]
        for r in range(n):
            if r!=c and M[r][c]!=0:
                f=M[r][c]; M[r]=[x-f*y for x,y in zip(M[r],M[c])]
    return [M[i][n] for i in range(n)]
def pade(t,L,M):
    f=[t**(m*(m+1)//2) for m in range(L+M+2)]
    # Q=1+sum_{j=1}^M Q_j z^j ; coeff of z^m in Qf =0 for m=L+1..L+M
    A=[[f[m-j] if m-j>=0 else 0 for j in range(1,M+1)] for m in range(L+1,L+M+1)]
    b=[-f[m] for m in range(L+1,L+M+1)]
    Qs=[Fr(1)]+solve(A,b) if M>0 else [Fr(1)]
    P=[sum(Qs[j]*f[m-j] for j in range(min(m,M)+1)) for m in range(L+1)]
    return Qs,P
def run(n,q,a,b,k,L,M):
    mu=Fr(2**n,3**q);nu=Fr(2**a,3**b)
    Qs,P=pade(mu,L,M); z=nu*mu**k
    Qz=sum(c*z**j for j,c in enumerate(Qs)); Pz=sum(c*z**j for j,c in enumerate(P))
    S=sum(nu**m*mu**(m*(m+1)//2) for m in range(k)); c=nu**k*mu**(k*(k+1)//2)
    qk=Qz; pk=Qz*S+c*Pz
    D=math.lcm(qk.denominator,pk.denominator); qi=int(qk*D);pi=int(pk*D)
    g=math.gcd(qi,pi);qi//=g;pi//=g
    assert D%2==1
    H=max(abs(qi),abs(pi)); Pp=int(math.log2(H))*2+300; mod=1<<Pp
    th=0;m=0
    while a*m+n*m*(m+1)//2<Pp:
        th=(th+pow(2,a*m+n*m*(m+1)//2,mod)*pow(3**(b*m+q*m*(m+1)//2),-1,mod))%mod;m+=1
    r=(qi*th-pi)%mod; v=(r&-r).bit_length()-1
    assert 0<v<Pp-10
    return math.log2(H),v
n,q,a,b=map(int,sys.argv[1:5]); th=float(sys.argv[5])
for k in map(int,sys.argv[6].split(',')):
    L=round(th*k); lh,v=run(n,q,a,b,k,L,L)
    print(k,L,round(lh,1),v,round(lh-v,1),round((lh-v)/k/k,4),flush=True)
