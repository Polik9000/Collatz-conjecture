"""'A nonconvergent trajectory cannot avoid residue class r mod 2^k' for 3n+1 (d=+1) and 3n-1 (d=-1):
system = AUX + dynamic rules of all classes except r. Termination => statement.
First a loop search (non-termination certificate), then the matrix prover."""
import sys, time, json; sys.path.insert(0, __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
from systems import AUX, dyn_mod, encode, value, paper_split
from matrix_prover import prove, verify_nat_log, verify_arc_log
from loopfinder import find_loop
k = int(sys.argv[1]); tmo = int(sys.argv[2]) if len(sys.argv) > 2 else 30000
ds = [int(x) for x in sys.argv[3].split(",")] if len(sys.argv) > 3 else [1, -1]
classes = [int(x) for x in sys.argv[4].split(",")] if len(sys.argv) > 4 else range(2**k)
import os
STYLE = os.environ.get('STYLE', 'paper')
cfg = [("nat",2,3),("arc",2,4),("nat",3,3),("arc",3,4),("nat",4,3),("arc",4,4),("nat",4,4),("nat",5,3)]
starts = [encode(n) for n in (5,7,10,17,25,34,37,41,55,61,68,82,91,136)]
for d in ds:
    dm = dyn_mod(d, k)
    for r in classes:
        sub = paper_split(d, k, r) if STYLE == 'paper' else AUX + [dm[c] for c in dm if c != r]
        t0 = time.time()
        L = find_loop(sub, starts, max_depth=80, max_states=100000)
        if L:
            print(f"d={d:+d} avoid {r} mod {2**k}: NONTERMINATING (loop from n={value(L[0])}, {len(L[1])-1} steps)", flush=True)
            continue
        ok, log, rest = prove(sub, cfg, timeout_ms=tmo)
        if ok: verify_nat_log(sub, log); verify_arc_log(sub, log)
        dt = time.time()-t0
        print(f"d={d:+d} avoid {r} mod {2**k}: {'PROVED (verified)' if ok else 'no proof'} rounds={[(l['kind'],l['D'],l['V'],len(l['removed'])) for l in log]} left={rest} time={dt:.0f}s", flush=True)
