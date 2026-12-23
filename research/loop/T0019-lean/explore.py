# brute-force sanity of the two-run reduction (case b = 1 < a)
from fractions import Fraction as F
import math
viol=0; surv=[]; worst=0
for u in range(2, 70):
    for p in range(1, u):
        q = u-p
        for a in range(2, q+40):
            n = a*p+q; N = 2**n - 3**u; M = 3**u
            if N <= 0: continue
            T = (2**a-3)*N <= (2**a-2)*(2**(a*p)-3**p)
            S = N <= (2**a-2)*(3**q-2**q)
            if T and S:
                r = F(N*N*2**u, M*M)
                if N >= M: viol += 1; print("N>=M", a,p,q)
                if r >= 32: viol += 1; print("ratio", a,p,q, float(r))
                worst = max(worst, float(r))
                if a > q+2: print("a too big", a,p,q)
                dS = ((2**a-2)*(3**q-2**q)) % N == 0
                dT = ((2**a-2)*(2**(a*p)-3**p)) % ((2**a-3)*N) == 0
                if dS and dT: surv.append((a,p,q))
print("violations", viol, "max N^2 2^u/M^2", worst, "divisibility survivors", surv)
