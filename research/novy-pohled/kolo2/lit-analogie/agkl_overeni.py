"""
Overeni a vypis dlouhych cyklu v otevrenych pripadech AGKL (explicitni vzorec):
  pripad A (AGKL (-1,1,1,1)):  x(n+1) = (x(n) - x(n-1))/2  [x(n-1)+x(n) sude],  x(n-1)+x(n)  [liche]
  pripad B (AGKL (-1,1,-1,-1)): x(n+1) = (x(n) - x(n-1))/2 [sude],  -x(n-1)-x(n)  [liche]
(v agkl_znamenka.py jde o volby s = (1,-1,1,1) a (1,-1,-1,-1)).
Kontrola: 10-cyklus (2,5,7,1,-3,-2,-5,-7,-1,3) je cyklem pripadu A; 33-cyklus ze Zeilbergerova
textu je cyklem pripadu B.  Pak hleda cykly pro |a|,|b| <= N a kazdy dlouhy cyklus primo overi.
"""
import sys
from agkl_znamenka import run, step

def is_cycle(seq, s):
    k = len(seq)
    for i in range(k):
        u, v = seq[i], seq[(i + 1) % k]
        if step(u, v, s)[1] != seq[(i + 2) % k]:
            return False
    return True

A = (1, -1, 1, 1)
B = (1, -1, -1, -1)
print("10-cyklus je cyklem A:", is_cycle([2, 5, 7, 1, -3, -2, -5, -7, -1, 3], A))
z33 = [79, -31, -55, -12, 67, -55, -61, -3, 29, 16, -45, 29, 37, 4, -41, 37, 39, 1, -19, -10, 29, -19,
       -24, 43, -19, -31, -6, 37, -31, -34, 65, -31, -48]
print("33-cyklus (Zeilberger) je cyklem B:", is_cycle(z33, B))
N = int(sys.argv[1]) if len(sys.argv) > 1 else 500
for name, s in (("A", A), ("B", B)):
    cycles, esc = run(s, N)
    print(f"pripad {name} {s}, N = {N}: {len(cycles)} cyklu, delky {sorted(len(c) for c in cycles)}, utekle: {esc}")
    for c in sorted(cycles, key=len):
        if len(c) > 10:
            print(f"   delka {len(c)}: overeno {is_cycle(list(c), s)}, max|x| = {max(abs(t) for t in c)}, "
                  f"min|x|>0 = {min(abs(t) for t in c if t)}; zacatek {c[:12]} ...")
