from test import U
# Conservative finite delay for any odd u bounded by (10/3)(3/2)^e.
for e in [1,2,3,5,10,15,20,25,30]:
    bound=10*3**e//(3*2**e)
    def delay(u):
        j=0
        while u!=1 and j<10000:
            u=U(u)
            j+=1
        assert u==1
        return j
    T=max(delay(u) for u in range(1,bound+1,2))
    t=0
    while 4**t*2**e*3 < 5*3**(e+t):
        t+=1
    print(e,bound,T,t,T+t)
