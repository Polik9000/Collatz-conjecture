"""Brute-force check: rewriting encode(n) with T (any strategy: here leftmost rule applications in random order)
reaches '/.' (=1) for 3n+1, and the number of dynamic steps equals the number of T-steps to reach 1."""
import sys, random; sys.path.insert(0, __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
from systems import *
random.seed(1)
def T(n,d): return n//2 if n%2==0 else (3*n+d)//2
R = AUX + dyn_T(1); dyn = set(dyn_T(1))
bad = 0
for n in range(2, 10000):
    s = encode(n); steps = 0; vals = [n]
    while True:
        cand = [(l,r,i) for l,r in R for i in [s.find(l)] if i != -1]
        if not cand: break
        l,r,i = random.choice(cand)
        s = s[:i]+r+s[i+len(l):]
        if (l,r) in dyn:
            steps += 1; vals.append(value(s))
            if vals[-1] != T(vals[-2],1): bad += 1
        elif value(s) != vals[-1]: bad += 1
    m, k = n, 0
    while m != 1: m = T(m,1); k += 1
    if s != "/." or steps != k: bad += 1
print("n<10^4, 3n+1, random rewriting strategy: mismatches =", bad)
