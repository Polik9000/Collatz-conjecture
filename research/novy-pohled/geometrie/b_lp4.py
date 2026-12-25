import sys; sys.argv=['x']
src=open('b_base6.py').read().split('print("d  k  L')[0]
src=src.replace("plt.savefig('B_base6_spacetime.png',dpi=150)","pass")
exec(src)
for k in [3,10]:
    for d,ex in [(1,False),(-1,True)]:
        v,nn,fail,t=lp(d,k,4,3000,ex); print(d,k,4,ex,v,nn,round(fail,3),round(t,1),flush=True)
