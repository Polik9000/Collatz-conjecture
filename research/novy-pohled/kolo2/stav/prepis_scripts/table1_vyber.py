"""Vybrane radky tabulky 1 (system T bez jednoho pravidla) s ULOZENIM certifikatu.
Stejna konfigurace jako puvodni table1.py (prirozene matice), ale:
  * spousti jen zadane radky,
  * uklada cely log vcetne matic do certifikaty_<d>.json, aby sel overit nezavisle
    (puvodni table1.py psal JSON do /home/claude/prepis, ktery v repu neni).
Pouziti:  python3 table1_vyber.py +1 "t.->2." "f1->0t" "/0->/t"
"""
import sys, os, time, json
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from systems import AUX, dyn_T
import matrix_prover
from matrix_prover import prove, verify_nat_log, verify_arc_log
# jen 1 jadro (puvodne portfolio 3 paralelnich CaDiCaLu); lze zmenit PORTFOLIO=3
matrix_prover.PORTFOLIO = int(os.environ.get('PORTFOLIO', '1'))

d = int(sys.argv[1])
wanted = sys.argv[2:]
cfg = [("nat",1,2),("nat",1,3),("nat",2,2),("nat",2,3),("nat",3,3),("nat",3,4),
       ("nat",4,2),("nat",4,3),("nat",4,4),("nat",5,2),("nat",5,3)]
if os.environ.get('CFG') == 'arc':   # konfigurace z targeted.py (arkticke + prirozene), napr. pro t2->2t
    cfg = [("arc",2,4),("arc",3,4),("nat",3,3),("arc",4,4),("nat",4,3),("nat",4,4),("nat",5,3)]
T = dyn_T(d) + AUX
out = {}
for spec in wanted:
    l, r = spec.split("->")
    rule = (l, r)
    assert rule in T, spec
    sub = [x for x in T if x != rule]
    t0 = time.time()
    ok, log, rest = prove(sub, cfg, timeout_ms=30000)
    dt = time.time() - t0
    if ok:
        verify_nat_log(sub, log); verify_arc_log(sub, log)
    maxD = max(s['D'] for s in log) if log else 0
    print(f"d={d:+d} without {l}->{r}: {'PROVED (verify_*_log OK)' if ok else 'FAILED'} "
          f"rounds={len(log)} maxD={maxD} time={dt:.1f}s", flush=True)
    out[spec] = dict(system=sub, ok=ok, time=round(dt, 1),
                     log=[dict(kind=s['kind'], D=s['D'], V=s['V'], removed=s['removed'],
                               interp=s['interp']) for s in log])
fn = os.path.join(HERE, f"certifikaty_{'plus' if d > 0 else 'minus'}.json")
old = json.load(open(fn)) if os.path.exists(fn) else {}
old.update(out)
json.dump(old, open(fn, "w"), indent=1)
print("ulozeno do", fn)
