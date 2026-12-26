"""Reproduce Table 1 of Yolcu-Aaronson-Heule: T minus one rule, for d=+1 (3n+1) and d=-1 (3n-1)."""
import sys, time, json; sys.path.insert(0, __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
from systems import AUX, dyn_T
from matrix_prover import prove, verify_nat_log
kinds = sys.argv[1] if len(sys.argv) > 1 else "nat"
if kinds == "nat":
    cfg = [("nat",1,2),("nat",1,3),("nat",2,2),("nat",2,3),("nat",3,3),("nat",3,4),("nat",4,2),("nat",4,3),("nat",4,4),("nat",5,2),("nat",5,3)]
else:
    cfg = [("arc",1,3),("arc",1,4),("arc",2,3),("arc",2,4),("arc",3,3),("arc",3,4),("arc",3,5),("arc",4,3),("arc",4,4)]
results = {}
for d in (+1, -1):
    T = dyn_T(d) + AUX
    for rule in T:
        sub = [x for x in T if x != rule]
        t0 = time.time()
        # strategy: in each rule-removal round try configs in increasing size
        ok, log, rest = prove(sub, cfg, timeout_ms=30000)
        dt = time.time() - t0
        if ok and kinds == "nat": verify_nat_log(sub, log)
        maxD = max(l['D'] for l in log) if log else 0
        maxV = max(l['V'] for l in log) if log else 0
        print(f"d={d:+d} without {rule[0]}->{rule[1]}: {'PROVED' if ok else 'FAILED'} rounds={len(log)} maxD={maxD} maxV={maxV} time={dt:.1f}s", flush=True)
        results[f"{d:+d} {rule[0]}->{rule[1]}"] = dict(ok=ok, rounds=[(l['kind'],l['D'],l['V'],l['removed']) for l in log], time=round(dt,1))
json.dump(results, open(__import__("os").path.join(__import__("os").path.dirname(__import__("os").path.abspath(__file__)), f"table1_{kinds}.json"),"w"), indent=1)
