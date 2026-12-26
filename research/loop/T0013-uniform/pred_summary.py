#!/usr/bin/env python3
"""T0013: summary of ./pred A N output (lines: a, P(a)(N), a*P(a)(N)/(N-1)).  Usage: python3 pred_summary.py FILE N"""
import sys
fn, N = sys.argv[1], float(sys.argv[2])
rows = [tuple(map(float, l.split())) for l in open(fn)]
print(f"{fn}: {len(rows)} targets a (3 not | a), N = {N:.0e}")
for lo, hi in ((1, 10), (10, 100), (100, 1000), (1000, 3000), (3000, 10001)):
    sel = [r for r in rows if lo <= r[0] < hi]
    ad = sorted(r[2] for r in sel); mn = min(sel, key=lambda r: r[2])
    print(f"  a in [{lo},{hi}): min a*d = {mn[2]:.4f} (a = {int(mn[0])}, P = {int(mn[1])}), median {ad[len(ad)//2]:.4f}, max {ad[-1]:.4f}")
for par in (1, 0):
    out = []
    for r9 in range(9):
        sel = [r[2] for r in rows if r[0] >= 1000 and int(r[0]) % 9 == r9 and int(r[0]) % 2 == par]
        if sel: out.append(f"{r9}:{sum(sel)/len(sel):.3f}")
    print("  a >= 1000,", "odd " if par else "even", "mean a*d by a mod 9:", " ".join(out))
lows = sorted(rows, key=lambda r: r[2])[:8]
print("  8 smallest a*d:", ", ".join(f"a={int(r[0])}:{r[2]:.3f}" for r in lows))
