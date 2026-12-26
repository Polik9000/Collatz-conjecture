import sympy as sp
t,z=sp.symbols('t z')
def pade(L):
    N=2*L+1
    c=[t**(m*(m+1)//2) for m in range(N+5)]
    q=sp.symbols('q0:%d'%(L+1))
    # Q f - P = O(z^{2L+1}) -> coefficients L+1..2L of Q*f vanish
    eqs=[sum(q[j]*c[i-j] for j in range(L+1) if i-j>=0) for i in range(L+1,2*L+1)]
    sol=sp.solve(eqs+[q[0]-1],q,dict=True)[0]
    Q=[sp.factor(sol[qq]) for qq in q]
    return Q
for L in range(1,6):
    print(L,pade(L))
