"""OVERENI (oponent): druhy, delsi pokus o certifikat pro 3n-1 bez f.->. s jedinou velkou konfiguraci.
Pouziti:  PORTFOLIO=1 nice python3 asymetrie2_overeni.py nat 3 4 1000
          PORTFOLIO=1 nice python3 asymetrie2_overeni.py arc 3 4 1000
Konfigurace: nejdriv male (rychle), potom zadana s dlouhym limitem (sekundy). Certifikat (kdyz se najde)
uklada do certifikat_asymetrie_overeni.json. Vystup na stdout.
"""
import sys, os, time, json
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "prepis_scripts"))
from systems import AUX, dyn_T
import matrix_prover
from matrix_prover import prove, verify_nat_log, verify_arc_log
matrix_prover.PORTFOLIO = int(os.environ.get('PORTFOLIO', '1'))
kind, D, V, tmo = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
d = -1; spec = "f.->."
cfg = [("nat", 1, 3), ("nat", 2, 3), ("arc", 2, 4), (kind, D, V)]
T = dyn_T(d) + AUX
l, r = spec.split("->"); sub = [x for x in T if x != (l, r)]
t0 = time.time()
ok, log, rest = prove(sub, cfg, timeout_ms=tmo * 1000, verbose=True)
dt = time.time() - t0
if ok:
    verify_nat_log(sub, log); verify_arc_log(sub, log)
print(f"d={d:+d} bez {spec}, konfigurace {cfg}, limit {tmo} s: {'DOKAZANO (verify OK)' if ok else 'NEDOKAZANO'}; "
      f"kol={len(log)}; zbyva {len(rest)} pravidel; cas {dt:.0f} s", flush=True)
if ok:
    fn = os.path.join(HERE, "certifikat_asymetrie_overeni.json")
    old = json.load(open(fn)) if os.path.exists(fn) else {}
    old[f"{d:+d} bez {spec}"] = dict(system=sub, ok=ok, time=round(dt, 1),
                                      log=[dict(kind=s['kind'], D=s['D'], V=s['V'], removed=s['removed'],
                                                interp=s['interp']) for s in log])
    json.dump(old, open(fn, "w"), indent=1)
    print("ulozeno do", fn)
