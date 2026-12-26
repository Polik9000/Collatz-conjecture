import sys; sys.path.insert(0, __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
from systems import *
from loopfinder import find_loop
starts = [encode(n) for n in (5,7,10,17,25,34,37,41,55,61,68,82,91,136)]
for d in (+1,-1):
    T = dyn_T(d)+AUX
    print(f"--- d={d:+d}: T minus one rule")
    for rule in T:
        sub = [x for x in T if x != rule]
        L = find_loop(sub, starts, max_depth=60, max_states=100000)
        print(f"without {rule[0]}->{rule[1]}: ", "LOOP from n=%d, length %d" % (value(L[0]), len(L[1])-1) if L else "no loop found")
    for k in (2,3):
        dm = dyn_mod(d,k)
        print(f"--- d={d:+d}: mod {2**k} systems (aux + all classes except r)")
        for r in range(2**k):
            sub = AUX + [dm[c] for c in dm if c != r]
            L = find_loop(sub, starts, max_depth=60, max_states=100000)
            print(f"avoid class {r} mod {2**k}: ", "LOOP from n=%d, length %d" % (value(L[0]), len(L[1])-1) if L else "no loop found")
