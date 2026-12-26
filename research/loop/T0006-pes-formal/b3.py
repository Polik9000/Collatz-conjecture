import sys
def T(n): return (3*n+1)//2 if n%2 else n//2
def orun(n):
    t=0
    while n%2==1: n=T(n); t+=1
    return t
def nextMin(n):
    # blen = orun + erun ; erun = first s>0 after orun with odd (or n==0)
    t=0
    while n%2==1: n=T(n); t+=1
    n=T(n)
    while n%2==0 and n>0: n=T(n)
    return n
def B3(N):
    best=0
    for n in range(1, 1<<N, 2):
        a=orun(n); m=nextMin(n); b=orun(m); m2=nextMin(m); c=orun(m2)
        best=max(best,a+b+c)
    return best
for N in range(2,int(sys.argv[1])+1):
    print(N, B3(N), flush=True)
