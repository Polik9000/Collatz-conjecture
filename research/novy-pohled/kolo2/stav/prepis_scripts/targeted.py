import sys, time; sys.path.insert(0, __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
from systems import AUX, dyn_T
from matrix_prover import prove, verify_nat_log, verify_arc_log
from dp_prover import prove_dp
cases = [(+1,("t2","2t")),(+1,("/2","/ft")),(-1,("f.",".")),(-1,("/2","/ft"))]
mode = sys.argv[1]
for d, rule in cases:
    sub = [x for x in dyn_T(d)+AUX if x != rule]
    t0 = time.time()
    if mode == "arc":
        ok, log, rest = prove(sub, [("arc",2,4),("arc",3,4),("nat",3,3),("arc",4,4),("nat",4,3),("nat",4,4),("nat",5,3)], timeout_ms=60000)
        if ok: verify_nat_log(sub, log)
        if ok: verify_arc_log(sub, log)
        info = [(l['kind'],l['D'],l['V'],len(l['removed'])) for l in log]
    elif mode == "nat":
        ok, log, rest = prove(sub, [("nat",3,3),("nat",4,3),("nat",4,4),("nat",5,3)], timeout_ms=120000)
        if ok: verify_nat_log(sub, log)
        info = [(l['kind'],l['D'],l['V'],len(l['removed'])) for l in log]
    else:
        ok, log, rest = prove_dp(sub, [("nat",1,3),("nat",2,3),("nat",3,3),("nat",4,3)], timeout_ms=60000)
        info = [(k,D,V,len(r)) for k,D,V,r,t in log]
    print(f"[{mode}] d={d:+d} without {rule[0]}->{rule[1]}: {'PROVED' if ok else 'FAILED'} {info} left={len(rest)} {time.time()-t0:.0f}s", flush=True)
