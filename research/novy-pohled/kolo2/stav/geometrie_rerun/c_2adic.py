# View C: the map on the 2-adic integers, drawn with the Monna map rho(x)=sum b_i 2^-(i+1)
import numpy as np, matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt
K=13; M=1<<K
def T(n,d): return n//2 if n%2==0 else (3*n+d)//2
def rho(x,bits):   # bit-reversed binary fraction of x mod 2^bits
    x%=1<<bits; r=0.0
    for i in range(bits): r+=((x>>i)&1)*2.0**-(i+1)
    return r
def Phi(x,d,bits):  # Lagarias parity-vector map: bit j = parity of T^j(x)
    v=0
    for j in range(bits): v|=(x&1)<<j; x=T(x,d)
    return v
xs=np.arange(M)
fig,axs=plt.subplots(2,2,figsize=(7.5,7))
for col,d in enumerate([1,-1]):
    a=[rho(int(x),K) for x in xs]; b=[rho(T(int(x),d),K-1) for x in xs]
    axs[0,col].plot(a,b,',',color='#1d3557'); axs[0,col].set_title(f"T for 3n{'+' if d>0 else '-'}1 on $\\mathbb{{Z}}_2$\n(x, T(x)) via Monna map",fontsize=8)
    p=[rho(Phi(int(x),d,K),K) for x in xs]
    axs[1,col].plot(a,p,',',color='#e76f51'); axs[1,col].set_title(f"conjugacy $\\Phi$ (parity vector), 3n{'+' if d>0 else '-'}1",fontsize=8)
    # positivity: positive integers = finite binary words = rho near dyadics with zero tail; mark 1..30 and -1..-30
    for n in [1,2,5,7,10,17]:
        for s,c in [(1,'green'),(-1,'red')]:
            axs[0,col].plot(rho(s*n,K),rho(T(s*n,d),K-1),'o',ms=3,color=c)
    for ax in axs[:,col]: ax.set_xlim(0,1); ax.set_ylim(0,1); ax.set_aspect('equal'); ax.tick_params(labelsize=6)
fig.text(0.5,0.005,"green = +1,+2,+5,+7,+10,+17 ; red = their negatives.  Right column = left column reflected by x -> -x.",ha='center',fontsize=8)
plt.tight_layout(rect=(0,0.02,1,1)); plt.savefig('C_2adic.png',dpi=150)
# exact check of the symmetry  T_{-1}(x) = -T_{+1}(-x),  Phi_{-1}(x) = Phi_{+1}(-x) mod 2^K
assert all(T(x,-1)==-T(-x,1) for x in range(-5000,5000))
assert all(Phi(x,-1,K)==Phi(-x,1,K)%M for x in range(M)); print("symmetry checks OK")
