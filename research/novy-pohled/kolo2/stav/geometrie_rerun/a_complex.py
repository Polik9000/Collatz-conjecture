# View A: entire extension f_d(z) = z/2 cos^2(pi z/2) + (3z+d)/2 sin^2(pi z/2)
import numpy as np, matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt
from fractions import Fraction
def f(z,d): s2=np.sin(np.pi*z/2)**2; return z/2+(z+d/2)*s2
def fp(z,d): return 0.5+np.sin(np.pi*z/2)**2+(z+d/2)*np.pi/2*np.sin(np.pi*z)
def T(n,d): return n//2 if n%2==0 else (3*n+d)//2
# 1) multipliers of integer cycles: numeric derivative vs 3^u/2^k
def cyc(n,d):
    c=[n]; m=T(n,d)
    while m!=n: c.append(m); m=T(m,d)
    return c
print("cycle, k, u, exact 3^u/2^k, numeric prod f'")
for d,starts in [(1,[1,-1,-5,-17]),(-1,[1,5,17])]:
    for s in starts:
        c=cyc(s,d); u=sum(x%2 for x in c); k=len(c)
        num=np.prod([fp(complex(x),d) for x in c])
        print(d,c[:4],k,u,Fraction(3**u,2**k),float(3**u/2**k),num.real)
# 2) real critical points of f_{+1} in [0,60]: where do they go?
xs=np.linspace(0.001,60,600001); v=fp(xs,1); idx=np.where(np.sign(v[:-1])!=np.sign(v[1:]))[0]
crit=[]
for i in idx:
    a,b=xs[i],xs[i+1]
    for _ in range(60):
        m=(a+b)/2
        if np.sign(fp(m,1))==np.sign(fp(a,1)): a=m
        else: b=m
    crit.append((a+b)/2)
res={}
for c in crit:
    z=c
    for _ in range(3000):
        z=f(z,1)
        if abs(z)>1e12: break
    key='escape' if abs(z)>1e12 else ('->{1,2}' if min(abs(z-1),abs(z-2))<1e-6 else 'other %.4f'%z)
    if abs(z)<=1e12 and key.startswith('other'):
        # check other attracting cycle on real line near 0 (f has fixed pt 0? f(0)=0, f'(0)=1/2 attracting)
        key='->0' if abs(z)<1e-6 else key
    res[key]=res.get(key,0)+1
print("real critical points of f_{+1} in (0,60]:",len(crit),res)
# 3) escape-time pictures for d=+1 and d=-1
def pic(d,ax):
    from matplotlib.colors import ListedColormap
    X,Y=np.meshgrid(np.linspace(-12,12,1600),np.linspace(-0.6,0.6,200)); Z=X+1j*Y
    alive=np.ones(Z.shape,bool)
    with np.errstate(all='ignore'):
        for it in range(300):
            Z[alive]=f(Z[alive],d)
            alive&=np.isfinite(Z)&(np.abs(Z)<1e6)
    cat=np.zeros(Z.shape)                     # 0 escapes
    with np.errstate(all='ignore'):
        A=alive; s=1 if d>0 else -1
        cat[A]=4                              # bounded, other
        cat[A&(abs(Z)<1e-3)]=1                # -> fixed point 0
        cat[A&(np.minimum(abs(Z-s*1),abs(Z-s*2))<1e-2)]=2      # -> integer cycle {1,2} (resp. {-1,-2})
        cat[A&(np.minimum(abs(Z-s*1.19253),abs(Z-s*2.13866))<1e-2)]=3   # -> non-integer 2-cycle
    cm=ListedColormap(['#d9d9d9','#2a9d8f','#1d3557','#e9c46a','#9b5de5'])
    ax.imshow(cat,extent=[-12,12,-.6,.6],cmap=cm,vmin=0,vmax=4,origin='lower',aspect='auto',interpolation='nearest')
    rep={1:[-1,-5,-7,-10],-1:[1,5,7,10]}[d]
    for x in rep: ax.plot(x,0,'o',ms=4,color='red')
    for x in ([1,2] if d>0 else [-1,-2]): ax.plot(x,0,'o',ms=4,color='white',mec='k')
    ax.set_title(("$f_{+1}$ (3n+1)" if d>0 else "$f_{-1}$ (3n-1)")+": grey escapes, teal -> 0, navy -> integer cycle {±1,±2}, yellow -> non-integer 2-cycle, purple -> other attractor; red = repelling integer cycles",fontsize=7)
fig,axs=plt.subplots(2,1,figsize=(9,3.6))
pic(1,axs[0]); pic(-1,axs[1]); axs[1].set_xlabel('Re z'); plt.tight_layout(); plt.savefig('A_complex_escape.png',dpi=150)
