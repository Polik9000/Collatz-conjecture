"""Dlouhy beh orbit, ktere pri c = 2, d = -1 unikly nad 2^120 (presne, Python int).
Vypisuje bitovou delku po kazdych 'krok' krocich a podil lichych kroku."""
import sys
from prenos_lib import T
c, d = 2, -1
for n in [65, 97, 129]:
    x = n; odd = 0
    line = []
    for i in range(1, 60001):
        if x & 1: odd += 1
        x = T(x, c, d)
        if i % 10000 == 0:
            line.append(f"{i}:{x.bit_length()}b")
    print(f"n={n}: bitova delka po krocich " + ", ".join(line) + f"; podil lichych kroku {odd/60000:.4f}")
    sys.stdout.flush()
