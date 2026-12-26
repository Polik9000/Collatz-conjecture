# OVERENI (oponent): numericka kontrola vety 1.2  A = delta_s * (<Xbar>_eps - <Xbar>).
# Puvodni g1_prostor.py pocita A i <Xbar>_eps - <Xbar> zvlast, ale nikde je neporovna.
# Tady obe strany porovname pro vsechny nalezene cykly 3x+d, |d| <= 199 (stejny vyber jako g1_prostor.py).
import math
from common import find_cycles, word_of, LN2, LN3

def area(cyc, w):
    k = len(w); u = sum(w); hk = u * LN3 - k * LN2
    X = []; Y = []; o = 0
    for j in range(k):
        X.append(o * LN3 - j * LN2 - j / k * hk); Y.append(math.log(cyc[j])); o += w[j]
    return 0.5 * sum(X[j] * Y[(j + 1) % k] - X[(j + 1) % k] * Y[j] for j in range(k))

def gap(cyc, w, d):
    k = len(w); u = sum(w); hk = u * LN3 - k * LN2
    X = []; o = 0
    for j in range(k + 1):
        X.append(o * LN3 - j * LN2 - j / k * hk)
        if j < k: o += w[j]
    Xb = [(X[j] + X[j + 1]) / 2 for j in range(k)]
    eps = [math.log1p(d / (3 * cyc[j])) if w[j] else 0.0 for j in range(k)]
    return sum(e * x for e, x in zip(eps, Xb)) / sum(eps) - sum(Xb) / k

worst = 0.0; n = 0
for d in [x for x in range(-199, 200) if x % 2 and x % 3]:
    for cyc in find_cycles(d, 3000):
        w = word_of(cyc); k = len(w); u = sum(w)
        if u == 0: continue
        ds = k * LN2 - u * LN3
        worst = max(worst, abs(area(cyc, w) - ds * gap(cyc, w, d))); n += 1
print(f"cyklu: {n}; max |A - delta_s*(<Xbar>_eps - <Xbar>)| = {worst:.3e}")
