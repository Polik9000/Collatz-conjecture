"""
Maly experiment (oponent) k navrhu "dalsi krok" u napadu Z[sqrt2] (Kionke 2015).
C(z) = z/sqrt2, kdyz sqrt2 | z, jinak (3z+1)/sqrt2, na z = x + y*sqrt2.
sqrt2 | z  <=>  x sude.  C(x, y) = (y, x/2) pro x sude, (3y, (3x+1)/2) pro x liche.
Negace: C_{+1}(-z) = -C_{-1}(z), tedy C na 3. kvadrantu = obdoba (3z-1)/sqrt2 na 1. kvadrantu.
Projdeme starty v otevrenem 1. a 3. kvadrantu (|x|,|y| <= B), hledame cykly a uniky (|.| > 10^40).
Cykly delime na ty, ktere lezi na ose (x*y = 0 nekde v cyklu), a ty ciste uvnitr.
"""
import sys
B = int(sys.argv[1]) if len(sys.argv) > 1 else 200
LIM = 10 ** 40

def C(p):
    x, y = p
    if x % 2 == 0:
        return (y, x // 2)
    return (3 * y, (3 * x + 1) // 2)

def run(sign):
    memo = {}
    cycles = []
    esc = 0
    for a in range(1, B + 1):
        for b in range(1, B + 1):
            st = (sign * a, sign * b)
            path = []
            loc = {}
            res = None
            while True:
                if st in memo:
                    res = memo[st]; break
                if st in loc:
                    cyc = path[loc[st]:]
                    cycles.append(cyc)
                    res = len(cycles) - 1
                    for s in cyc:
                        memo[s] = res
                    break
                if abs(st[0]) > LIM or abs(st[1]) > LIM or len(path) > 200000:
                    res = -1; break
                loc[st] = len(path)
                path.append(st)
                st = C(st)
            if res == -1:
                esc += 1
            for s in path:
                memo.setdefault(s, res)
    return cycles, esc

for sign, name in ((1, "1. kvadrant (obdoba 3z+1 na kladnych)"), (-1, "3. kvadrant (obdoba 3z-1 na kladnych)")):
    cycles, esc = run(sign)
    print(f"{name}, B = {B}: uniklych startu {esc} z {B*B}")
    for c in cycles:
        axis = any(x == 0 or y == 0 for x, y in c)
        print(f"   cyklus delky {len(c)}, na ose: {axis}, max|.| = {max(max(abs(x), abs(y)) for x, y in c)}, "
              f"prvni stavy {c[:4]}")
