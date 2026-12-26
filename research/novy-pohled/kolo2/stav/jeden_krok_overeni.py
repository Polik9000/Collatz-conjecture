"""OVERENI (oponent): prime srovnani 3n+1 a 3n-1 pro system T bez f.->. v JEDNOM kole odstranovani.
Pro kazdou tridu interpretaci (prirozene / arkticke, rozmer D, mez prvku V) se pta SAT resice:
existuje interpretace, ktera vsechna pravidla slabe a aspon jedno ostre orientuje?
SAT = ano (vypise odstranena pravidla), UNSAT = v teto tride neexistuje (odpoved SAT resice, bez certifikatu).
Prover z prepis_scripts (cteni). Beh: PORTFOLIO=1 nice python3 jeden_krok_overeni.py
"""
import sys, os, time
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "prepis_scripts"))
from systems import AUX, dyn_T
import matrix_prover
from matrix_prover import one_step
matrix_prover.PORTFOLIO = int(os.environ.get('PORTFOLIO', '1'))
for kind, D, V in (("nat", 2, 3), ("nat", 3, 3), ("arc", 2, 4), ("arc", 3, 4)):
    for d in (+1, -1):
        sub = [x for x in dyn_T(d) + AUX if x != ("f.", ".")]
        t0 = time.time()
        removed, info = one_step(sub, [], kind, D, V, 300000)
        dt = time.time() - t0
        res = f"SAT, odstrani {removed}" if removed else info.upper()
        print(f"{kind} D={D} V={V}  d={d:+d}  T bez f.->.: {res}  ({dt:.0f} s)", flush=True)
