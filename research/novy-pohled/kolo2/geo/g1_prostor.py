# G1: cyklus jako prostorova lomena cara P_j = (j, o_j, ln n_j) a "Collatzova rovina".
# (1) Presny test (celociselne): vyska H_j = ln n_j + j ln2 - o_j ln3 - ln n_0 je monotonni se znamenkem d.
#     H_j > H_i  <=>  2^j n_j 3^{o_i} > 2^i n_i 3^{o_j}   (porovnani celych cisel).
# (2) Prumet podel vektoru (k,u,0) uzavira mnohouhelnik; spocitame jeho orientovanou plochu A.
# (3) Totez pro racionalni virtualni cykly vsech primitivnich slov do delky KMAX.
import math, sys
from fractions import Fraction
from common import *
import matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt

out = open("g1_results.txt", "w")
def pr(*a):
    print(*a); print(*a, file=out)

def monotone_check(cyc, d):
    """vrati +1 pokud H neklesa, -1 pokud neroste, 0 jinak; presne."""
    k = len(cyc); o = 0; vals = []  # (2^j n_j, 3^{o_j})
    for j in range(k + 1):
        n = cyc[j % k]
        vals.append((2 ** j * n, 3 ** o))
        if j < k and n % 2: o += 1
    inc = all(vals[j + 1][0] * vals[j][1] >= vals[j][0] * vals[j + 1][1] for j in range(k))
    dec = all(vals[j + 1][0] * vals[j][1] <= vals[j][0] * vals[j + 1][1] for j in range(k))
    return 1 if inc and not dec else (-1 if dec and not inc else 0)

def area(cyc_vals, word):
    """orientovana plocha prumetu: X_j = h_j - (j/k) h_k, Y_j = ln n_j"""
    k = len(word); u = sum(word); hk = u * LN3 - k * LN2
    X = []; Y = []; o = 0
    for j in range(k):
        X.append(o * LN3 - j * LN2 - j / k * hk)
        Y.append(math.log(cyc_vals[j]))
        o += word[j]
    A = 0.5 * sum(X[j] * Y[(j + 1) % k] - X[(j + 1) % k] * Y[j] for j in range(k))
    return A, hk

def weighted_gap(vals, word, d):
    """<Xbar>_eps - <Xbar>_all, kde eps_j = ln(1+d/(3n_j)) na lichych krocich (vahy |eps|).
    Plati A = g_k * (tato hodnota) presne; znamenko A = znamenko d * znamenko teto hodnoty."""
    k = len(word); u = sum(word); hk = u * LN3 - k * LN2
    X = []; o = 0
    for j in range(k + 1):
        X.append(o * LN3 - j * LN2 - j / k * hk)
        if j < k: o += word[j]
    Xb = [(X[j] + X[j + 1]) / 2 for j in range(k)]
    eps = [math.log(1 + d / (3 * vals[j])) if word[j] else 0.0 for j in range(k)]
    G = [0.0]
    for j in range(k): G.append(G[-1] + eps[j] - sum(eps) / k)
    gk = sum(eps)
    we = sum(e * x for e, x in zip(eps, Xb)) / gk
    return we - sum(Xb) / k

pr("== (1)+(2) skutecne celociselne cykly 3x+d, |d|<=199, d nesoudelne s 6 ==")
stats = {}
rows = []
gaps = []
for d in [x for x in range(-199, 200) if x % 2 and x % 3]:
    for cyc in find_cycles(d, 3000):
        w = word_of(cyc)
        if sum(w) == 0: continue
        mono = monotone_check(cyc, d)
        A, hk = area(cyc, w)
        wg = weighted_gap(cyc, w, d)
        gaps.append(wg)
        side = "pod" if hk < 0 else "nad"
        key = (d > 0, side, mono, 0 if abs(A) < 1e-12 else (1 if A > 0 else -1))
        stats[key] = stats.get(key, 0) + 1
        rows.append((d, cyc[0], len(cyc), sum(w), side, mono, A))
for d, m, k, u, side, mono, A in rows:
    if d in (1, -1, 5, -5, 7, 13) or (k > 20 and abs(d) < 60):
        pr(f"d={d:4d} min={m:6d} k={k:3d} u={u:3d} strana={side} monotonie H={mono:+d} plocha A={A:+.3e}")
pr("souhrn (d>0, strana primky, monotonie H, znamenko A; 0 = |A|<1e-12, degenerovany cyklus): pocet cyklu")
for key in sorted(stats): pr("  ", key, stats[key])
pr("d-nezavisla velicina <Xbar>_eps - <Xbar>_all: maximum pres vsechny cykly =", max(gaps), "(zaporne = plati u vsech)")

pr("\n== (3) racionalni virtualni cykly (vsechna primitivni slova delky <= 14) ==")
KMAX = 14
vs = {}
vgaps = []
for k in range(1, KMAX + 1):
    seen = set()
    for w in all_words(k):
        u = sum(w)
        if u == 0 or not is_primitive(w): continue
        c = canonical(w)
        if c in seen: continue
        seen.add(c)
        D = 2 ** k - 3 ** u
        d = 1 if D > 0 else -1          # strana primky urcuje, pro ktere d je virtualni cyklus kladny
        pts = virtual_cycle(list(c), d)
        assert all(p > 0 for p in pts) and check_cycle_rational(pts, d)
        mono = monotone_check_r = None
        # monotonie H pro racionalni body: stejne porovnani s Fraction
        o = 0; vals = []
        for j in range(k + 1):
            n = pts[j % k]; vals.append(2 ** j * n / 3 ** o)
            if j < k and list(c)[j]: o += 1
        inc = all(vals[j + 1] >= vals[j] for j in range(k)); dec = all(vals[j + 1] <= vals[j] for j in range(k))
        mono = 1 if inc and not dec else (-1 if dec and not inc else 0)
        A, hk = area([float(p) for p in pts], list(c))
        vgaps.append(weighted_gap([float(p) for p in pts], list(c), d))
        key = (d, mono, 0 if abs(A) < 1e-12 else (1 if A > 0 else -1))
        vs[key] = vs.get(key, 0) + 1
pr("souhrn (d, monotonie H, znamenko A): pocet primitivnich slov (az na rotaci)")
for key in sorted(vs): pr("  ", key, vs[key])
pr("virtualni cykly: maximum <Xbar>_eps - <Xbar>_all =", max(vgaps))

# obrazek: (vlevo) vyska H_j nad Collatzovou rovinou; (vpravo) prumet cyklu podel (k,u,0) v souradnicich (X_j, G_j)
c17 = [c for c in find_cycles(-1, 100) if c[0] == 17][0]
c187 = [c for c in find_cycles(5, 400) if c[0] == 187][0]
fig, axs = plt.subplots(1, 2, figsize=(11, 4.2))
def Hpath(a, d, n0, J):
    n = n0; H = 0.0; hs = [0.0]
    for j in range(J):
        if n % 2: H += math.log1p(d / (a * n)); n = (a * n + d) // 2
        else: n //= 2
        hs.append(H)
    return hs
for (a, d, n0, lab, col) in [(3, 1, 27, '3n+1, start 27 (spadne do cyklu 1-2)', '#1d3557'),
                             (3, -1, 17, '3n-1, cyklus pres 17', '#e76f51'),
                             (3, 5, 187, '3n+5, cyklus pres 187', '#2a9d8f'),
                             (5, 1, 7, '5n+1, start 7 (asi diverguje)', '#8d5fd3')]:
    axs[0].plot(Hpath(a, d, n0, 300), label=lab, color=col, lw=1.3)
axs[0].axhline(0, color='k', lw=0.6)
axs[0].set_xlabel('krok j'); axs[0].set_ylabel('H_j = vyska nad rovinou')
axs[0].set_ylim(-3, 8); axs[0].legend(fontsize=7, loc='upper left')
axs[0].set_title('H roste pro d>0, klesa pro d<0; u divergence se ustali', fontsize=9)
def XG(cyc, d):
    w = word_of(cyc); k = len(w); u = sum(w); hk = u * LN3 - k * LN2
    X = []; G = []; o = 0; g = 0.0
    eps_tot = sum(math.log1p(d / (3 * cyc[j])) for j in range(k) if w[j])
    for j in range(k + 1):
        X.append(o * LN3 - j * LN2 - j / k * hk); G.append(g - j / k * eps_tot)
        if j < k and w[j]: g += math.log1p(d / (3 * cyc[j]))
        if j < k: o += w[j]
    return X, G
for cyc, d, col, lab in [(c17, -1, '#e76f51', '3n-1 (17): A>0, obeh proti smeru hodin'),
                         (c187, 5, '#2a9d8f', '3n+5 (187): A<0, obeh po smeru hodin')]:
    X, G = XG(cyc, d)
    axs[1].plot(X, G, '-o', ms=2.5, color=col, lw=1, label=lab)
    for j in range(0, len(X) - 1, 3):
        axs[1].annotate('', xy=(X[j + 1], G[j + 1]), xytext=(X[j], G[j]), arrowprops=dict(arrowstyle='->', color=col, lw=0.8))
axs[1].axhline(0, color='k', lw=0.5)
axs[1].set_xlabel('X_j (vyska cesty po odecteni sklonu)'); axs[1].set_ylabel('G_j (oprava po odecteni sklonu)')
axs[1].legend(fontsize=7); axs[1].set_title('prumet cyklu podel (k,u,0): uzavreny mnohouhelnik', fontsize=9)
plt.tight_layout(); plt.savefig("G1_prostor.png", dpi=130)
pr("obrazek G1_prostor.png ulozen")

# (4) bonus - divergence: H_J = ln n_J + J ln2 - o_J ln a - ln n_0 = sum_{liche kroky} ln(1 + d/(a n)) pro T(n) = (a n + d)/2.
# Konverguje-li draha k cyklu, roste H linearne (o delta na obeh).  Diverguje-li draha exponencialne, H konverguje
# (soucet 1/n je konecny): lomena cara utika podel roviny v omezene vysce.
pr("\n== (4) divergence: vyska H_J nad rovinou pro T(n) = (a n + d)/2 ==")
def Hseq(a, d, n0, J):
    n = n0; o = 0; H = 0.0; out_ = []
    for j in range(J):
        if n % 2:
            H += math.log1p(d / (a * n)); n = (a * n + d) // 2; o += 1
        else:
            n //= 2
        if j + 1 in (100, 200, 500, 1000, 2000, 4000): out_.append((j + 1, round(H, 6), n.bit_length()))
    return out_
for a, d, n0 in [(3, 1, 27), (3, -1, 17), (5, 1, 7), (5, 1, 13), (5, -1, 7), (3, 5, 187)]:
    pr(f"  T(n)=({a}n{d:+d})/2, start {n0}: (J, H_J, pocet bitu n_J) =", Hseq(a, d, n0, 4000))
