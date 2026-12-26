# View D: cycles as lattice points (k = #steps, u = #odd steps) near the line u = k/log2(3)
import numpy as np, math, matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt
# 1) every periodic parity word w (length k, u ones) has exactly one 2-adic periodic point
#    x_w = N_w / (2^k - 3^u)  (for 3n+1),  and  -x_w  for 3n-1.  Integer cycles = divisibility.
KMAX=20; found={1:set(),-1:set()}
for k in range(1,KMAX+1):
    W=np.arange(1<<k,dtype=np.int64); N=np.zeros_like(W); U=np.zeros_like(W)
    for j in range(k):
        b=(W>>j)&1; N=np.where(b==1,3*N+(1<<j),N); U+=b
    for u in range(0,k+1):
        den=(1<<k)-3**u; sel=(U==u)
        if den==0: continue
        Ns=N[sel]; ok=Ns%abs(den)==0
        for x in set((Ns[ok]//den).tolist()):
            if x>0: found[1].add((k,u,x))          # positive cycle of 3n+1
            elif x<0: found[-1].add((k,u,-x))      # positive cycle of 3n-1
print("positive integer cycle points, 3n+1 (k<=20):",sorted({(k,u) for k,u,x in found[1]}),sorted({x for *_,x in found[1]})[:20])
print("positive integer cycle points, 3n-1 (k<=20):",sorted({(k,u) for k,u,x in found[-1]}),sorted({x for *_,x in found[-1]})[:40])
# 2) the exact cycle identity: prod over odd members (1 + d/(3n)) = 2^k/3^u
#    => 3n+1: 2^k > 3^u (below the line);  3n-1: 2^k < 3^u (above).  Distance to line < u/(3*min)
L2=math.log2(3)
fig,axs=plt.subplots(1,2,figsize=(9,3.8))
ax=axs[0]; ks=np.arange(0,23)
for k in range(1,23):
    for u in range(0,15):
        if abs(k-u*L2)<1.2: ax.plot(k,u,'.',color='#bbbbbb',ms=4)
ax.plot(ks,ks/L2,'k-',lw=.8,label='u = k / log2 3')
for d,c,m in [(1,'#1d3557','s'),(-1,'#e76f51','o')]:
    best={}
    for k,u,x in found[d]: best[x]=min(best.get(x,(99,0)),(k,u))
    pts=set(best.values())   # primitive cycles only (no repeated laps)
    ax.plot([p[0] for p in pts],[p[1] for p in pts],m,color=c,ms=7,mfc='none',mew=1.5,label=('3n+1 cycle (below line)' if d>0 else '3n-1 cycles (above line)'))
ax.set_xlabel('k = length of cycle'); ax.set_ylabel('u = odd steps'); ax.legend(fontsize=7); ax.set_title('integer cycles found for k<=20',fontsize=9)
# 3) best approximation from each side: delta = |k*ln2 - u*ln3|.
#    3n+1: delta = sum ln(1+1/(3n_i)) <= u/(3H)  => min <= H <= u/(3 delta)
#    3n-1: delta = -sum ln(1-1/(3n_i)) <= u/(2H) => min <= H <= u/(2 delta)   (H = harmonic mean of odd members)
ax=axs[1]; K=np.arange(1,200)
below=[]; above=[]; ub=[]; ua=[]
for k in K:
    u0=int(k/L2); below.append(k*math.log(2)-u0*math.log(3)); ub.append(u0)      # 2^k>3^u
    u1=u0+1; above.append(u1*math.log(3)-k*math.log(2)); ua.append(u1)           # 3^u>2^k
below=np.array(below); above=np.array(above)
ax.semilogy(K,np.array(ub)/(3*below),'.',color='#1d3557',ms=3,label='3n+1 (below line)')
ax.semilogy(K,np.array(ua)/(2*above),'.',color='#e76f51',ms=3,label='3n-1 (above line)')
for k,m in [(1,1),(3,5),(11,17)]: ax.plot(k,m,'*',color='#e76f51',ms=10)
ax.plot(2,1,'*',color='#1d3557',ms=10)
ax.axhline(2**68,color='gray',ls='--',lw=.8); ax.text(5,2**68*3,'3n+1: no cycle with members below 2^68 (verified)',fontsize=7)
ax.set_xlabel('k'); ax.set_ylabel('upper bound for smallest cycle member'); ax.legend(fontsize=7)
ax.set_title('closeness to the line caps the cycle size (stars = real cycles)',fontsize=9)
plt.tight_layout(); plt.savefig('D_lattice.png',dpi=150)
# which side do the continued-fraction convergents of log2(3) fall on?
from fractions import Fraction
x=Fraction(int(L2*10**30),10**30); a=[]; y=x
for _ in range(14): q=int(y); a.append(q); y=1/(y-q)
print("CF of log2 3:",a)
h,hp,kk,kp=1,0,0,1
for t in a:
    h,hp=t*h+hp,h; kk,kp=t*kk+kp,kk
    side='2^k>3^u (3n+1 side)' if 2**h>3**kk else '3^u>2^k (3n-1 side)'
    print(f"k={h:6d} u={kk:6d}  {side}")
