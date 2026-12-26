"""Asymptotic exponent g(lambda,theta;rho): log|N|_inf+log|N|_2 = q log3 * g * k^2 + O(k),
L=lambda k, M=theta k, theta<=lambda+1.  Den(t-degree)/k^2 -> max(theta(lambda+1), lambda^2/2+theta^2/2+lambda);
2-adic gain/k^2 -> lambda^2/2+lambda*theta+lambda+theta; S_k/c_k cost (1-rho)/2."""
import numpy as np
def g(l,th,rho):
    den=max(th*(l+1), l*l/2+th*th/2+l)
    return den+(1-rho)/2-rho*(l*l/2+l*th+l+th)
def best(rho,R=40,n=801):
    G=np.linspace(0,R,n); b=(1e9,None)
    for l in G:
        for th in G:
            if th<=l+1:
                v=g(l,th,rho)
                if v<b[0]: b=(v,(l,th))
    return b
lo,hi=0.5,0.7
for _ in range(25):
    m=(lo+hi)/2
    if best(m,R=12,n=241)[0]<-1e-12: hi=m
    else: lo=m
print('numerical threshold',hi,' (sqrt5-1)/2=',(5**.5-1)/2)
for rho in [0.6309,0.9990]:
    print(rho,'g(2,2)=',g(2,2,rho),' closed form at X=1/(1-rho):',(1-rho-rho*rho)/(2*(1-rho)**2), g(1/(1-rho)-1,rho/(1-rho),rho))
