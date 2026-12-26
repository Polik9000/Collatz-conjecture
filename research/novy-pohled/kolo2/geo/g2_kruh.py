# G2: liche cleny cyklu na kruznici log2(n) mod 1.
# Vета (dukaz v README): theta_j = log2 m_j (m_j = j-ty lichy clen v dynamickem poradi) splnuje
#   theta_j = theta_0 + j*k/u + E_j  (mod 1),   |E_j| <= delta2 = |k - u log2 3|.
# Tedy liche cleny lezi u vrcholu pravidelneho u-uhelniku (pokud gcd(k,u)=1), jinak ve shlucich po g=gcd(k,u).
# Dale: W = log2(max m / min m) < 1  =>  syrakusske slovo (v_j) je vyvazene (Christoffelovo).
#       obecne: soucty v okne delky L lezi v otevrenem intervalu delky 2W, tj. nabyvaji < 2W+1 hodnot.
import math
from common import *
import matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt

out = open("g2_results.txt", "w")
def pr(*a):
    print(*a); print(*a, file=out)

def odd_data(cyc, d):
    k = len(cyc)
    odd_idx = [j for j in range(k) if cyc[j] % 2]
    ms = [cyc[j] for j in odd_idx]
    u = len(ms)
    v = [(odd_idx[(i + 1) % u] - odd_idx[i]) % k or k for i in range(u)]  # T-kroku mezi lichymi = 1 + pocet sudych
    # syrakusske exponenty: (3m+d)/2^{v} ; v_i = pocet T-kroku od m_i k dalsimu lichemu
    return ms, v

def balance(v):
    """max rozdil souctu cyklickych oken stejne delky (1 = vyvazene)"""
    u = len(v); worst = 0
    for L in range(1, u):
        sums = [sum(v[(i + t) % u] for t in range(L)) for i in range(u)]
        worst = max(worst, max(sums) - min(sums))
    return worst

small_d2 = [0, 0]
rows = []; viol = 0; viol_bal = 0; order_ok = 0; order_bad = []
for d in [x for x in range(-299, 300) if x % 2 and x % 3]:
    for cyc in find_cycles(d, 3000):
        ms, v = odd_data(cyc, d)
        k, u = len(cyc), len(ms)
        if u < 2: continue
        assert sum(v) == k
        d2 = abs(k - u * math.log2(3))
        th = [math.log2(m) for m in ms]
        E = [((th[j] - th[0] - j * k / u + 0.5) % 1) - 0.5 for j in range(u)]
        maxE = max(abs(e) for e in E)
        if maxE > d2 + 1e-12: viol += 1
        W = math.log2(max(ms) / min(ms))
        b = balance(v)
        # tvrzeni: rozptyl okennich souctu < 2W  => b <= ceil(2W)-1 pro necele 2W
        # okenni soucty lezi v intervalu delky 2W + delta2 (kolisani W a souctu eta v okne)
        bound = math.floor(2 * W + d2 + 1e-12)
        if b > bound: viol_bal += 1
        g = math.gcd(k, u)
        # poradi na kruznici = poradi rotace o k/u ?
        frac = [t % 1 for t in th]
        if g == 1:
            pred = sorted(range(u), key=lambda j: ((th[0] + j * k / u) % 1))
            real = sorted(range(u), key=lambda j: frac[j])
            # porovnej cyklicky
            def cyc_eq(a, b):
                n = len(a); return any(a[i:] + a[:i] == b for i in range(n))
            if cyc_eq(pred, real): order_ok += 1
            else: order_bad.append((d, cyc[0], k, u, round(d2, 4), round(1 / (2 * u), 4)))
            if d2 < 1 / (2 * u):
                small_d2[0] += 1
                if not cyc_eq(pred, real): small_d2[1] += 1
        rows.append((d, cyc[0], k, u, g, d2, maxE, W, b))

pr("pocet cyklu s u>=2 (|d|<=299):", len(rows))
pr("poruseni meze |E_j| <= delta2:", viol)
pr("poruseni 'nevyvazenost <= floor(2W + delta2)':", viol_bal)
pr("gcd(k,u)=1: poradi na kruznici = poradi rotace k/u u", order_ok, "cyklu; jinak u", len(order_bad))
pr("  (vyjimky: d, min, k, u, delta2, 1/(2u)):", order_bad[:15])
pr("  z toho cyklu s delta2 < 1/(2u):", small_d2[0], " poruseni poradi mezi nimi:", small_d2[1])
pr("\nvybrane cykly: d, min, k, u, gcd, delta2, max|E|, W=log2(max/min lichych), max rozdil okennich souctu")
for r in rows:
    if r[0] in (-1, 5, -5, 7, 11, 13, 17, 29) or (r[2] >= 60 and abs(r[0]) < 130):
        pr("  d=%4d min=%6d k=%3d u=%3d g=%d delta2=%.4f max|E|=%.2e W=%.3f nevyvazenost=%d" % r)
pr("\nVyvazene (Christoffelovy) cykly, nevyvazenost 1, u>=2, jen 'primitivni' (gcd(min,d)=1), |d|<=150:")
cnt = 0
for r in rows:
    if r[8] <= 1 and math.gcd(r[1], r[0]) == 1 and abs(r[0]) <= 150:
        pr("  d=%d min=%d k=%d u=%d W=%.3f" % (r[0], r[1], r[2], r[3], r[7])); cnt += 1
pr("  celkem:", cnt, "; vsechny maji W < 1?", all(r[7] < 1 for r in rows if r[8] <= 1))

# obrazek: kruznice pro 3n-1 (17) a 3n+5 (187) a 3x+13 (131)
fig, axs = plt.subplots(1, 3, figsize=(11, 4.4))
for ax, (d, m0) in zip(axs, [(-1, 17), (5, 187), (13, 131)]):
    cyc = [c for c in find_cycles(d, 400) if c[0] == m0][0]
    ms, v = odd_data(cyc, d); k, u = len(cyc), len(ms)
    t = [2 * math.pi * x / 360 for x in range(361)]
    ax.plot([math.cos(a) for a in t], [math.sin(a) for a in t], color='#cccccc', lw=1)
    th0 = math.log2(ms[0])
    for j in range(u):
        a = 2 * math.pi * ((th0 + j * k / u) % 1)
        ax.plot([0.9 * math.cos(a), 1.1 * math.cos(a)], [0.9 * math.sin(a), 1.1 * math.sin(a)], color='#999999', lw=1)
    for j, m in enumerate(ms):
        a = 2 * math.pi * (math.log2(m) % 1)
        ax.plot(math.cos(a), math.sin(a), 'o', color='#e76f51' if d < 0 else '#1d3557', ms=5)
        if u <= 8: ax.annotate(str(m), (1.18 * math.cos(a), 1.18 * math.sin(a)), fontsize=7, ha='center', va='center')
    ax.set_aspect('equal'); ax.axis('off'); ax.set_xlim(-1.4, 1.4); ax.set_ylim(-1.4, 1.4)
    ax.set_title(f"3x{'+' if d>0 else ''}{d}: cyklus pres {m0}\nk={k}, u={u}, gcd={math.gcd(k,u)}, delta2={abs(k-u*math.log2(3)):.3f}", fontsize=9, pad=14)
plt.tight_layout(rect=(0, 0, 1, 0.93)); plt.savefig("G2_kruh.png", dpi=130)
pr("obrazek G2_kruh.png ulozen")
