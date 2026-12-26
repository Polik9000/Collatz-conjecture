"""Verify the explicit Pade approximants of f(z)=sum t^{m(m+1)/2} z^m (symbolic t).
Q_{L,M}(z)=sum_{j<=M} (-1)^j [M,j]_t t^{j(L+1)} z^j ;  coefficient of z^m in Q f is
t^{m(m+1)/2} (t^{L+1-m};t)_M  for m>=M  (vanishes for L+1<=m<=L+M)."""
import sympy as sp
t=sp.symbols('t')
def qbin(M,j):
    num=sp.prod([1-t**(M-i) for i in range(j)]); den=sp.prod([1-t**(i+1) for i in range(j)])
    return sp.cancel(num/den)
def qpoch(a,M): return sp.prod([1-a*t**i for i in range(M)])
ok=True
for L in range(0,6):
  for M in range(0,min(6,L+2)):
    Q=[(-1)**j*qbin(M,j)*t**(j*(L+1)) for j in range(M+1)]
    for m in range(0,L+M+6):
        cm=sp.expand(sum(Q[j]*t**((m-j)*(m-j+1)//2) for j in range(min(m,M)+1)))
        if L+1<=m<=L+M and cm!=0: ok=False;print('fail vanish',L,M,m)
        if m>=M:
            pred=sp.expand(t**sp.Rational(m*(m+1),2)*qpoch(t**(L+1-m),M))
            if sp.simplify(cm-pred)!=0: ok=False;print('fail formula',L,M,m)
print('Pade identity + remainder formula verified for L<=5, M<=L+1:',ok)
