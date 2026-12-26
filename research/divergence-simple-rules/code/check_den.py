"""Check: max t-degree of the terms of Q(z_k), P(z_k) (z=t^k, nu=1) equals
D(L,M,k)=max(M(L+1+k), L(L+1)/2+M(M+1)/2+kL) for M<=L+1 (bound used in REPORT)."""
import sympy as sp
t=sp.symbols('t')
def qbin(M,j):
    return sp.cancel(sp.prod([1-t**(M-i) for i in range(j)])/sp.prod([1-t**(i+1) for i in range(j)]))
bad=0
for L in range(1,9):
  for M in range(1,L+2):
    for k in range(0,8):
      Qc=[sp.expand((-1)**j*qbin(M,j)*t**(j*(L+1))) for j in range(M+1)]
      Pc=[sp.expand(sum(Qc[j]*t**((m-j)*(m-j+1)//2) for j in range(min(m,M)+1))) for m in range(L+1)]
      d=max([sp.degree(Qc[j],t)+k*j for j in range(M+1)]+[sp.degree(Pc[m],t)+k*m for m in range(L+1) if Pc[m]!=0])
      D=max(M*(L+1+k), L*(L+1)//2+M*(M+1)//2+k*L)
      if d!=D: bad+=1; print(L,M,k,d,D)
print('mismatches:',bad)
