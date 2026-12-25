# View B: base-6 picture (Kari / Sterin-Woods) + LP search for local digit-window potentials
import numpy as np, itertools, time, matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt
from scipy.optimize import linprog
from scipy.sparse import lil_matrix, csr_matrix
def T(n,d): return n//2 if n%2==0 else (3*n+d)//2
def b6(n):
    s=[]
    while n: s.append(n%6); n//=6
    return s[::-1] or [0]
# --- check: halving an even number is a radius-1 local rule on base-6 digits
def half_local(n):
    D=b6(n)[::-1]+[0]           # least significant first
    out=[(3*D[i+1])%6+(3*D[i])//6 for i in range(len(D)-1)]
    return sum(x*6**i for i,x in enumerate(out))
assert all(half_local(n)==n//2 for n in range(0,200000,2)); print("halving = local base-6 rule: OK")
# --- space-time diagrams
def diagram(n,d,steps):
    rows=[]; x=n
    for _ in range(steps): rows.append(b6(x)); x=T(x,d)
    W=max(map(len,rows)); M=np.full((steps,W),-1)
    for i,r in enumerate(rows): M[i,W-len(r):]=r
    return M
fig,axs=plt.subplots(1,2,figsize=(8,4.2))
start=6**18+123456789011
for ax,d in zip(axs,[1,-1]):
    M=diagram(start,d,170); cm=plt.get_cmap('viridis',6).copy(); cm.set_under('white')
    ax.imshow(M,cmap=cm,vmin=-0.0001,vmax=5,aspect='auto',interpolation='nearest')
    ax.set_title(f"3n{'+' if d>0 else '-'}1, start {start}\n(rows = steps, columns = base-6 digits)",fontsize=8)
    ax.set_xlabel('digit position'); ax.set_ylabel('step')
plt.tight_layout(); plt.savefig('B_base6_spacetime.png',dpi=150); plt.close()
# --- LP: V(n) = sum_w weight[w] * (# occurrences of window w in '##'+digits+'##'), windows of length 1..L
def feats(n,L,idx):
    s=[6,6]+b6(n)+[6,6]; v={}
    for l in range(1,L+1):
        for i in range(len(s)-l+1):
            j=idx[tuple(s[i:i+l])]; v[j]=v.get(j,0)+1
    return v
CYC={1:{1,2},-1:{1,5,7,10,17,25,37,55,82,41,61,91,136,68,34}}
def lp(d,k,L,N,exclude_cycles):
    keys=[w for l in range(1,L+1) for w in itertools.product(range(7),repeat=l)]; idx={w:i for i,w in enumerate(keys)}
    ns=[n for n in range(3,N) if not (exclude_cycles and n in CYC[d])]
    A=lil_matrix((len(ns),len(keys)+len(ns)))
    for r,n in enumerate(ns):
        m=n
        for _ in range(k): m=T(m,d)
        for j,c in feats(m,L,idx).items(): A[r,j]+=c
        for j,c in feats(n,L,idx).items(): A[r,j]-=c
        A[r,len(keys)+r]=-1                       # slack s_n >= 0: V(T^k n)-V(n) <= -1 + s_n
    c=np.r_[np.zeros(len(keys)),np.ones(len(ns))] # minimise total slack (0 => feasible)
    bounds=[(-100,100)]*len(keys)+[(0,None)]*len(ns)
    t=time.time(); r=linprog(c,A_ub=csr_matrix(A),b_ub=-np.ones(len(ns)),bounds=bounds,method='highs')
    w=r.x[:len(keys)]; viol=int((r.x[len(keys):]>1e-7).sum())
    # out-of-sample test on [N,4N)
    bad=0; tot=0
    for n in range(N,4*N):
        if n in CYC[d]: continue
        m=n
        for _ in range(k): m=T(m,d)
        fn=feats(n,L,idx); fm=feats(m,L,idx)
        dv=sum(w[j]*c for j,c in fm.items())-sum(w[j]*c for j,c in fn.items())
        tot+=1; bad+= dv>=0
    return viol,len(ns),bad/tot,time.time()-t
print("d  k  L  excl  #violated_in_train/#train  fraction_failing_on[N,4N)")
N=3000
for L in [1,2,3]:
    for k in [1,3,6,10]:
        for d,ex in [(1,False),(-1,False),(-1,True)]:
            v,nn,fail,t=lp(d,k,L,N,ex)
            print(f"{d:+d} {k:2d} {L}  {ex!s:5}  {v:4d}/{nn}   {fail:.3f}   ({t:.1f}s)",flush=True)
