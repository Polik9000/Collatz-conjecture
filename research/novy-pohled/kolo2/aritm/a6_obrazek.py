"""Obrazek pro README: cte a1_vystup.txt a a5_vystup.txt.
(a) kumulativni heuristicke ocekavani nevynucenych cyklu podle k, obe strany,
    a skutecny pocet;
(b) soubor map 3x+d: pomer pozorovano/ocekavano podle vzdalenosti od primky.
Vystup: obrazek_heuristika.png
"""
import re
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

BLUE, ORANGE = "#257de0", "#f47230"   # validovane sloty 1 a 2 (dataviz palette)
TXT, TXT2, GRID = "#191919", "#666666", "#e6e6e6"

# --- (a)
ks, hp, hm = [], [], []
sec = False
for line in open("a1_vystup.txt"):
    if line.startswith("Prispevky po k"):
        sec = True
        continue
    if sec:
        p = line.split()
        if len(p) == 5 and p[0].isdigit():
            ks.append(int(p[0]))
            hp.append(float(p[2]))
            hm.append(float(p[4]))
        elif ks:
            break
ks = np.array(ks)
cp, cm = np.cumsum(hp), np.cumsum(hm)
obs_m = (ks >= 11).astype(int)          # cyklus 3n-1 pres 17 ma k = 11
obs_p = np.zeros_like(ks)

# --- (b)
bins, rp, rm = [], [], []
sec = False
for line in open("a5_vystup.txt"):
    if line.startswith("Nevynucene, podle |log"):
        sec = True
        continue
    if sec:
        m = re.match(r"\s*\[([\d.]+), ([\d.]+)\)\s+D>0:\s+(\d+)/\s*([\d.]+)\s+D<0:\s+(\d+)/\s*([\d.]+)", line)
        if m:
            bins.append(f"{m.group(1)}–{m.group(2)}" if float(m.group(2)) < 50 else f"≥ {m.group(1)}")
            rp.append((int(m.group(3)), float(m.group(4))))
            rm.append((int(m.group(5)), float(m.group(6))))

fig, ax = plt.subplots(1, 2, figsize=(12, 4.6), dpi=130)
for a in ax:
    a.set_facecolor("white")
    for s in ("top", "right"):
        a.spines[s].set_visible(False)
    for s in ("left", "bottom"):
        a.spines[s].set_color(TXT2)
    a.tick_params(colors=TXT2)
    a.grid(axis="y", color=GRID, lw=0.8)
    a.set_axisbelow(True)

a = ax[0]
a.plot(ks, cp, color=BLUE, lw=2)
a.plot(ks, cm, color=ORANGE, lw=2)
a.step(ks, obs_m, where="post", color=ORANGE, lw=1.5, ls="--")
a.step(ks, obs_p, where="post", color=BLUE, lw=1.5, ls="--")
a.text(ks[-1] + 0.4, cp[-1], "3n+1, očekávání", color=TXT, va="center", fontsize=9)
a.text(ks[-1] + 0.4, cm[-1], "3n−1, očekávání", color=TXT, va="center", fontsize=9)
a.text(ks[-1] + 0.4, 1.0, "3n−1, skutečně", color=TXT, va="center", fontsize=9)
a.text(ks[-1] + 0.4, 0.0, "3n+1, skutečně", color=TXT, va="center", fontsize=9)
a.set_xlim(1, ks[-1] + 9)
a.set_ylim(-0.05, 2.0)
a.set_xlabel("délka cyklu k (do k)", color=TXT)
a.set_ylabel("počet nevynucených cyklů", color=TXT)
a.set_title("(a) heuristika s opravou na velikost vs. skutečnost", color=TXT, fontsize=10, loc="left")

a = ax[1]
x = np.arange(len(bins))
for off, data, col, lab in ((-0.12, rp, BLUE, "D > 0 (kladné cykly 3x+d)"),
                            (0.12, rm, ORANGE, "D < 0 (záporné cykly 3x+d)")):
    r = np.array([o / e if e > 0 else np.nan for o, e in data])
    err = np.array([np.sqrt(e) / e if e > 0 else np.nan for o, e in data])
    a.errorbar(x + off, r, yerr=err, fmt="o", ms=7, color=col, ecolor=col, elinewidth=1.5,
               capsize=3, label=lab, markeredgecolor="white", markeredgewidth=1.5)
a.axhline(1.0, color=TXT2, lw=1)
a.set_xticks(x)
a.set_xticklabels(bins)
a.set_xlabel("vzdálenost od přímky |u·ln3 − k·ln2|", color=TXT)
a.set_ylabel("pozorováno / očekáváno", color=TXT)
a.set_ylim(0.4, 1.6)
a.legend(frameon=False, fontsize=9, loc="upper right")
a.set_title("(b) 3x+d, d ≤ 3000, k ≤ 32: kalibrace heuristiky", color=TXT, fontsize=10, loc="left")
fig.tight_layout()
fig.savefig("obrazek_heuristika.png", facecolor="white")
print("ulozeno obrazek_heuristika.png", len(ks), bins)
