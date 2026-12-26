"""Jako modk.py (zbytkove tridy), ale pro vybrane pripady a s ULOZENIM certifikatu.
Pouziti:  STYLE=full  python3 modk_vyber.py 2 -1 1      (k=2 tj. mod 4, d=-1, trida 1)
          STYLE=paper python3 modk_vyber.py 3 +1 6      (mod 8, verze z clanku)
"""
import sys, os, time, json
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from systems import AUX, dyn_mod, encode, value, paper_split
import matrix_prover
from matrix_prover import prove, verify_nat_log, verify_arc_log
from loopfinder import find_loop
matrix_prover.PORTFOLIO = int(os.environ.get('PORTFOLIO', '1'))
k, d, r = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
tmo = int(sys.argv[4]) if len(sys.argv) > 4 else 30000
STYLE = os.environ.get('STYLE', 'paper')
cfg = [("nat",2,3),("arc",2,4),("nat",3,3),("arc",3,4),("nat",4,3),("arc",4,4),("nat",4,4),("nat",5,3)]
starts = [encode(n) for n in (5,7,10,17,25,34,37,41,55,61,68,82,91,136)]
dm = dyn_mod(d, k)
sub = paper_split(d, k, r) if STYLE == 'paper' else AUX + [dm[c] for c in dm if c != r]
t0 = time.time()
L = find_loop(sub, starts, max_depth=80, max_states=100000)
name = f"{STYLE} d={d:+d} avoid {r} mod {2**k}"
if L:
    print(f"{name}: NONTERMINATING (loop from n={value(L[0])}, {len(L[1])-1} steps)"); sys.exit()
ok, log, rest = prove(sub, cfg, timeout_ms=tmo)
if ok:
    verify_nat_log(sub, log); verify_arc_log(sub, log)
print(f"{name}: {'PROVED (verify_* OK)' if ok else 'no proof'} "
      f"rounds={[(s['kind'], s['D'], s['V'], len(s['removed'])) for s in log]} time={time.time()-t0:.0f}s", flush=True)
fn = os.path.join(HERE, "certifikaty_modk.json")
old = json.load(open(fn)) if os.path.exists(fn) else {}
old[name] = dict(system=sub, ok=ok, log=[dict(kind=s['kind'], D=s['D'], V=s['V'], removed=s['removed'],
                                               interp=s['interp']) for s in log])
json.dump(old, open(fn, "w"), indent=1)
