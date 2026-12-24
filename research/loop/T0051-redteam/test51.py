"""T0051 follow-up: constant-run cycles of 3x+d (Cycles/TwoRunsConst.lean), exact integers.
For odd d < 200, 3 does not divide d, and a in [1, 12]: every y in [1, 10^5] with
3y + d = 2^a y' iterated (y' integer) that returns to y within 200 steps is a fixed point
y = d/(2^a - 3).  For d = 1 the only one is y = 1, a = 2.  Usage: python3 -I test51.py
"""
import sys
bad = 0; found = []
for d in range(1, 200, 2):
    if d % 3 == 0: continue
    for a in range(1, 13):
        for y0 in range(1, 10 ** 5 + 1):
            y = y0; ok = False
            for _ in range(200):
                if (3 * y + d) % 2 ** a: break
                y = (3 * y + d) // 2 ** a
                if y == y0: ok = True; break
            if ok:
                found.append((d, a, y0))
                if y0 * (2 ** a - 3) != d: bad += 1; print("NOT A FIXED POINT", d, a, y0)
print("constant-run cycles found:", len(found), "e.g.", found[:6])
print("d = 1:", [f for f in found if f[0] == 1])
if [f for f in found if f[0] == 1] != [(1, 2, 1)]: bad += 1
print("failures:", bad)
sys.exit(0 if bad == 0 else 1)
