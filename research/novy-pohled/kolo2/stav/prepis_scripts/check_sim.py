import sys; sys.path.insert(0, __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
from systems import *
def T(n,d): return n//2 if n%2==0 else (3*n+d)//2
for d in (+1,-1):
    R = AUX + dyn_T(d)
    dyn = set(dyn_T(d))
    bad = 0
    for n in range(2, 10000):
        s = encode(n); assert value(s)==n
        # follow innermost/leftmost strategy until a dynamic step happens; check value
        # and check every aux step preserves value
        for _ in range(3):  # three Collatz steps from n
            m = value(s)
            while True:
                succ = []
                for l,r in R:
                    i = s.find(l)
                    if i!=-1: succ.append(((l,r), s[:i]+r+s[i+len(l):]))
                if not succ: break
                # prefer aux rules first; dynamic only when no aux applicable
                aux = [x for x in succ if x[0] not in dyn]
                (rule, s2) = aux[0] if aux else succ[0]
                if rule in dyn:
                    if value(s2) != T(m,d): bad += 1
                    s = s2; break
                else:
                    if value(s2) != m: bad += 1
                    s = s2
            if value(s) <= 1: break
    # check all aux rules preserve value / dynamic rules compute T on random contexts
    import random
    for _ in range(20000):
        w = "/" + "".join(random.choice("ft012") for _ in range(random.randint(0,8)))
        for l,r in R:
            for suff in ["."]:
                pass
        for l,r in AUX:
            if l[0]=="/":
                a, b = l+"".join(random.choice("ft") for _ in range(3))+".", r
            ctx_pre = w if l[0]!="/" else ""
            ctx_suf = "".join(random.choice("ft012") for _ in range(3))+"."
            if l[0]=="/": s1, s2 = l+ctx_suf, r+ctx_suf
            else: s1, s2 = ctx_pre+l+ctx_suf, ctx_pre+r+ctx_suf
            if value(s1)!=value(s2): bad += 1
        for l,r in dyn_T(d):
            s1, s2 = w+l, w+r
            if value(s2) != T(value(s1),d): bad += 1
    for k in (2,3):
        for rr,(l,r) in dyn_mod(d,k).items():
            for _ in range(200):
                w = "/" + "".join(random.choice("ft012") for _ in range(random.randint(0,8)))
                n1, n2 = value(w+l), value(w+r)
                if n1 % 2**k != rr or n2 != T(n1,d): bad += 1
    print("d=%+d  mismatches=%d" % (d, bad))
    print(" mod4 rules:", dyn_mod(d,2))
# 3n-1 cycle in string system
R = AUX + list(dyn_mod(-1,2).values())
s = encode(5); seen=[]
for _ in range(20):
    succ = step_any(s, R)
    s = succ[0]; seen.append(s)
print("3n-1 trace from 5 (mod-4 system):", [x for x in seen][:12])
