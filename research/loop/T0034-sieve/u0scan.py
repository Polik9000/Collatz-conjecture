from mpmath import mp, mpf, log, floor, ceil
mp.dps = 60
l2, l3 = log(2), log(3)
alpha = l3/l2
# For each K find smallest u with some A: 0 < A l2 - u l3 <= u/(3*2^K)
# Only A = ceil(u alpha) matters (smallest positive Lambda).
def lam(u):
    A = int(ceil(u*alpha))
    return A*l2 - u*l3
# candidates: record minima of lam(u)*... scan via best approximations: Lambda small only near convergents/semiconvergents
# brute force up to 10^7, then use semiconvergents beyond
import math
best = []
cur = mpf(10)
cands = []
for u in range(1, 2*10**6):
    L = lam(u)
    if L < cur:
        cur = L; cands.append((u, L))
# extend with semiconvergents of alpha
from fractions import Fraction
def cf(x, n):
    a = []
    for _ in range(n):
        q = int(floor(x)); a.append(q); x = 1/(x-q)
    return a
a = cf(alpha, 40)
p0,q0,p1,q1 = 1,0,a[0],1
conv = [(p1,q1)]
for k in range(1,len(a)):
    for t in range(1, a[k]+1):
        p, q = t*p1+p0, t*q1+q0
        if q > 2*10**6 and p*l2 - q*l3 > 0: cands.append((q, p*l2 - q*l3))
    p0,q0,p1,q1 = p1,q1,a[k]*p1+p0,a[k]*q1+q0
cands.sort()
for K in [20,24,26,28,30,32,34,36,40,50,60,68,71]:
    for (u, L) in cands:
        if 3*2**K*L <= u:
            print(K, u, float(L)); break
