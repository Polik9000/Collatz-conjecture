"""Souhrnna tabulka z vystupy_prenos/*.txt (vystup programu prenos.c)."""
import re, glob, os
from prenos_lib import T

ZCYC = {1: [{1, 2}], -1: [{1}, {5, 7, 10}, {17, 25, 37, 55, 82, 41, 61, 91, 136, 68, 34}]}
rows = {}
for fn in glob.glob(os.path.join(os.path.dirname(__file__) or ".", "vystupy_prenos", "*.txt")):
    m = re.search(r"c(-?\d+)_d(-?\d+)_B(\d+)", fn)
    c, d, B = map(int, m.groups())
    txt = open(fn).read()
    summ = re.search(r"souhrn.*cyklu=(\d+).*uniky?l?y? nad 2\^120: (\d+).*", txt)
    done = "# souhrn" in txt
    cyc = re.findall(r"cyklus min=(\d+) delka=(\d+) lichych=(\d+) max=(\d+)", txt)
    esc = re.search(r"unikly nad 2\^120: (\d+)", txt)
    genuine, spurious = [], []
    for mn, ln, od, mx in cyc:
        mn = int(mn)
        # je to pravy celociselny cyklus?
        x, ok = mn, True
        orbit = []
        for _ in range(int(ln)):
            orbit.append(x); x = T(x, -1, d)
        ok = (x == mn) and all(T(y, c, d) == T(y, -1, d) for y in orbit)
        (genuine if ok else spurious).append((mn, int(ln), int(od), int(mx)))
    rows[(c, d)] = (B, done, genuine, spurious, int(esc.group(1)) if esc else None)

def ckey(c):
    return 10**6 if c < 0 else c

print("| c | d | B | hotovo | prave cykly Z (minima) | falesne cykly: pocet, nejmensi minima (delka) | starty s unikem nad 2^120 |")
print("|---|---|---|---|---|---|---|")
for (c, d) in sorted(rows, key=lambda t: (ckey(t[0]), -t[1])):
    B, done, g, s, esc = rows[(c, d)]
    cs = "nekonecno" if c < 0 else str(c)
    gs = ", ".join(str(x[0]) for x in g) or "-"
    ss = f"{len(s)}: " + ", ".join(f"{x[0]} ({x[1]})" for x in s[:4]) + (" ..." if len(s) > 4 else "") if s else "0"
    print(f"| {cs} | {d:+d} | {B} | {'ano' if done else 'NE'} | {gs} | {ss} | {esc if esc is not None else '?'} |")
