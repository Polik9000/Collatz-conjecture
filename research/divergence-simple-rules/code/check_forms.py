"""Exact check of the 2-adic rational approximations to Theta built from Pade forms.
Theta = sum_m nu^m mu^{m(m+1)/2}, mu=2^n/3^q, nu=2^a/3^b (2-adic).
For k and L=M: q_k = D*Q(z_k), p_k = D*(Q(z_k)S_k + c_k P(z_k)), z_k=nu mu^k, c_k=nu^k mu^{k(k+1)/2}.
Report log2 H_k (H=max|p|,|q| archimedean), v_2(q_k Theta - p_k), and
log2 eps_k = log2 H_k - v_2(...). Irrationality follows if eps_k -> 0 (i.e. log2 eps_k -> -inf)."""
from fractions import Fraction as Fr
import math, sys
def qbin_coeffs(M,j,t):
    num=Fr(1);den=Fr(1)
    for i in range(j): num*=1-t**(M-i); den*=1-t**(i+1)
    return num/den
def run(n,q,a,b,k,L,M,P=None):
    mu=Fr(2**n,3**q); nu=Fr(2**a,3**b); t=mu
    z=nu*mu**k; c=nu**k*mu**(k*(k+1)//2)
    Qc=[(-1)**j*qbin_coeffs(M,j,t)*t**(j*(L+1)) for j in range(M+1)]
    fc=lambda m: t**(m*(m+1)//2)
    Pc=[sum(Qc[j]*fc(m-j) for j in range(min(m,M)+1)) for m in range(L+1)]
    Qz=sum(Qc[j]*z**j for j in range(M+1)); Pz=sum(Pc[m]*z**m for m in range(L+1))
    S=sum(nu**m*mu**(m*(m+1)//2) for m in range(k))
    qk=Qz; pk=Qz*S+c*Pz
    D=math.lcm(qk.denominator,pk.denominator)
    qi=int(qk*D); pi=int(pk*D)
    g=math.gcd(qi,pi); qi//=g; pi//=g
    H=max(abs(qi),abs(pi))
    # 2-adic Theta mod 2^P
    if P is None: P=int(math.log2(H))*2+200
    mod=1<<P; th=0; m=0
    while True:
        e2=a*m+n*m*(m+1)//2
        if e2>=P: break
        e3=b*m+q*m*(m+1)//2
        th=(th+pow(2,e2,mod)*pow(pow(3,e3,mod),-1,mod))%mod; m+=1
    r=(qi*th-pi)%mod
    v=(r & -r).bit_length()-1 if r else P
    # predicted v2 of c_k R(z_k): leading term m=L+M+1
    mm=L+M+1; e=mm*(mm+1)//2-M*(M+1)//2
    pred=n*(k*(k+1)//2 + e + k*mm) + a*(k+mm)
    return math.log2(H), v, pred, math.log2(H)-v
if __name__=='__main__':
    n,q,a,b=map(int,sys.argv[1:5]); theta=float(sys.argv[5])
    rho=n*math.log(2)/(q*math.log(3))
    print(f'n={n} q={q} a={a} b={b} rho={rho:.5f}  L=M=round(theta*k), theta={theta}')
    for k in range(2,int(sys.argv[6])+1,int(sys.argv[7]) if len(sys.argv)>7 else 2):
        L=max(1,round(theta*k))
        lh,v,pred,le=run(n,q,a,b,k,L,L)
        print(f'k={k:3d} L=M={L:3d} log2H={lh:10.1f} v2={v:8d} (pred {pred:8d}) log2 eps={le:10.1f}  per k^2: {le/k/k:+.4f}')
