import numpy as np, matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt
rows=[l.split() for l in open('b_lp_results.txt') if l[:2] in ('+1','-1') and '/' in l]
lab=[];p=[];m=[]
for r in rows:
    d,k,L,ex,frac=r[0],int(r[1]),int(r[2]),r[3],float(r[5])
    if d=='+1': lab.append(f"L={L},k={k}"); p.append(frac)
    elif ex=='True': m.append(frac)
L4=[l.split() for l in open('b_lp_results.txt') if l.split()[:3] in (['1','3','4'],['1','10','4'],['-1','3','4'],['-1','10','4'])]
for kk in ['3','10']:
    lab.append(f"L=4,k={kk}"); p.append(float([r for r in L4 if r[0]=='1' and r[1]==kk][0][6])); m.append(float([r for r in L4 if r[0]=='-1' and r[1]==kk][0][6]))
x=np.arange(len(lab)); fig,ax=plt.subplots(figsize=(8,3))
ax.bar(x-0.2,p,0.4,label='3n+1',color='#1d3557'); ax.bar(x+0.2,m,0.4,label='3n-1 (cycle points removed)',color='#e76f51')
ax.set_xticks(x); ax.set_xticklabels(lab,rotation=60,fontsize=7); ax.set_ylabel('share of n in [3000,12000)\nwhere V does NOT decrease',fontsize=8)
ax.set_title('Best local base-6 potential (LP fit on n<3000): failure rate on new numbers',fontsize=9); ax.legend(fontsize=8)
plt.tight_layout(); plt.savefig('B_lp_potentials.png',dpi=150)
