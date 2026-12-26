"""OVERENI (oponent): podsystem T bez pravidla f.->. pro 3n-1.

Puvodni beh (prepis/logs/table1_nat.log): 3n+1 bez f.->. dokazano (3x3, 11 s), 3n-1 bez f.->. FAILED (222 s).
Smycka pro 3n-1 bez f.->. neexistuje (rucni dukaz v OVERENI.md: bez puleni muze kazdy segment udelat jen
konecne mnoho dynamickych kroku), takze kdyby prover selhal, je to asymetrie, ktera NENI zpusobena cyklem.

Zkousi znovu najit certifikat s delsim casem na konfiguraci. Pouziva prover a overovace ze slozky
prepis_scripts (cteni), certifikat (kdyz se najde) uklada do certifikat_asymetrie_overeni.json vedle tohoto skriptu.
Beh:  PORTFOLIO=1 nice python3 asymetrie_overeni.py -1 "f.->." 90
"""
import sys, os, time, json
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "prepis_scripts"))
from systems import AUX, dyn_T
import matrix_prover
from matrix_prover import prove, verify_nat_log, verify_arc_log
matrix_prover.PORTFOLIO = int(os.environ.get('PORTFOLIO', '1'))

d = int(sys.argv[1]); spec = sys.argv[2]; tmo = int(sys.argv[3]) if len(sys.argv) > 3 else 90
cfg = [("nat", 1, 2), ("nat", 1, 3), ("nat", 2, 2), ("nat", 2, 3), ("arc", 2, 4), ("nat", 3, 3), ("nat", 3, 4),
       ("arc", 3, 4), ("nat", 4, 3), ("nat", 4, 4), ("arc", 4, 4), ("nat", 5, 3)]
T = dyn_T(d) + AUX
l, r = spec.split("->"); assert (l, r) in T
sub = [x for x in T if x != (l, r)]
t0 = time.time()
ok, log, rest = prove(sub, cfg, timeout_ms=tmo * 1000, verbose=True)
dt = time.time() - t0
if ok:
    verify_nat_log(sub, log); verify_arc_log(sub, log)
print(f"d={d:+d} bez {spec}: {'DOKAZANO (verify OK)' if ok else 'NEDOKAZANO'}; kol={len(log)}; "
      f"zbyva {rest}; cas {dt:.0f} s; timeout/konfiguraci {tmo} s", flush=True)
if ok:
    fn = os.path.join(HERE, "certifikat_asymetrie_overeni.json")
    old = json.load(open(fn)) if os.path.exists(fn) else {}
    old[f"{d:+d} bez {spec}"] = dict(system=sub, ok=ok, time=round(dt, 1),
                                      log=[dict(kind=s['kind'], D=s['D'], V=s['V'], removed=s['removed'],
                                                interp=s['interp']) for s in log])
    json.dump(old, open(fn, "w"), indent=1)
    print("ulozeno do", fn)
