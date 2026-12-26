from fractions import Fraction as F
def r_of(word):  # T^{len}(x) = (3^q x + r)/2^len
    q=0;r=0;n=0
    for b in word:
        if b=='1': r=3*r+2**n; q+=1   # careful: build via composition
        n+=1
    return q,r
def comp(word):
    # compose T steps: x -> (a x + b)/2^n  ; track a=3^q, b
    a,b,n=1,0,0
    for ch in word:
        if ch=='1': a,b=3*a,3*b+2**n
        n+=1
    return a,b,n   # T^n x = (a x + b)/2^n
def x_mod(word):
    a,b,n=comp(word); M=2**n
    return (-b*pow(a,-1,M))%M, n
def par(x,N):
    s=''
    for _ in range(N):
        s+='1' if x%2 else '0'; x=(3*x+1)//2 if x%2 else x//2
    return s
u,v='0','1'
w=''.join(u+v*k for k in range(1,25))
xm,N=x_mod(w)
assert par(xm,N)==w
# formula
a,b,n=comp(v); zv=F(-b,a-2**n)   # (a z + b)/2^n = z
au,bu,nu=comp(u)
nu_=F(2**nu,au); rho=F(-bu,au)  # F_u(y)=(2^nu y - bu)/au
mu=F(2**n,a)
c=nu_*zv+rho-zv
K=30
Th=sum(nu_**m*mu**(m*(m+1)//2) for m in range(K))
X=zv+c*Th
M=2**N
print(N, (X.numerator*pow(X.denominator,-1,M))%M==xm, float(c), zv)
print(bin(xm)[2:][:80])
