"""
Overeni vety nad F2[x] pro vsechny nenulove polynomy stupne <= D (D = 20).

Polynom f = sum b_i x^i  <->  cele cislo (bitova maska) sum b_i 2^i.
  x | f            <->  bit 0 je 0
  f / x            <->  f >> 1
  ((x+1) f + 1)/x  <->  f ^ (f >> 1)      (pro f s bitem 0 = 1; je to Grayuv kod)

Kontroluje:
  (a) kazda trajektorie dojde do 1,
  (b) pocet kroku <= d(d+3)/2  (mez z dukazu, d = deg f),
  (c) pocet sudych kroku je presne d,
  (d) lichy krok nemeni stupen (pro deg >= 1),
  (e) delka behu lichych kroku z f je presne m = ord_x(f+1) a
      T^m(f) + 1 = (x+1)^m (f+1) / x^m   (kontrola na vsech lichych f stupne <= 16).
Presna aritmetika (cela cisla / bitove masky), numpy jen pro rychlost.
"""
import sys
import numpy as np

D = int(sys.argv[1]) if len(sys.argv) > 1 else 20
N = 1 << (D + 1)                       # vsechny masky 0 .. 2^(D+1)-1, tj. stupen <= D

idx = np.arange(N, dtype=np.int64)
T = np.where(idx & 1, idx ^ (idx >> 1), idx >> 1)
T[0] = 0

def deg_arr(a):
    d = np.full(a.shape, -1, dtype=np.int64)
    x = a.copy()
    while np.any(x):
        nz = x > 0
        d[nz] += 1
        x >>= 1
    return d

deg = deg_arr(idx)
odd = (idx & 1) == 1

# (d) lichy krok nemeni stupen pro deg >= 1
mask = odd & (deg >= 1)
assert np.all(deg[T[mask]] == deg[mask]), "lichy krok zmenil stupen"
# sudy krok snizi stupen presne o 1 (pro f != 0)
mask = (~odd) & (idx > 0)
assert np.all(deg[T[mask]] == deg[mask] - 1)

# (a),(b),(c): iterujeme vsechny naraz
cur = idx.copy()
steps = np.zeros(N, dtype=np.int64)
evens = np.zeros(N, dtype=np.int64)
active = idx > 1
it = 0
while np.any(active):
    it += 1
    c = cur[active]
    evens[active] += (c & 1) == 0
    cur[active] = T[c]
    steps[active] += 1
    active = cur > 1
    if it > 10 * D * D + 100:
        raise SystemExit("nekonverguje - chyba")
assert np.all(cur[1:] == 1), "nektera trajektorie neskoncila v 1"
assert np.all(evens[1:] == deg[1:]), "pocet sudych kroku neni roven stupni"
bound = deg * (deg + 3) // 2
assert np.all(steps[1:] <= bound[1:]), "mez d(d+3)/2 porusena"

print(f"Overeno pro vsech {N-1} nenulovych polynomu stupne <= {D}.")
print(" d | max kroku | mez d(d+3)/2 | max lichych | prumer kroku | priklad s max kroky")
for d in range(0, D + 1):
    sel = deg == d
    st = steps[sel]
    mx = int(st.max())
    ex = int(idx[sel][np.argmax(st)])
    print(f"{d:2d} | {mx:9d} | {d*(d+3)//2:12d} | {mx-d:11d} | {st.mean():12.3f} | {bin(ex)[2:]}")

# (e) formule pro beh lichych kroku (pro f liche, f != 1, deg <= 16)
def clmul(a, b):
    r = 0
    while b:
        if b & 1:
            r ^= a
        a <<= 1
        b >>= 1
    return r

def Tpy(f):
    return f ^ (f >> 1) if f & 1 else f >> 1

for f in range(3, 1 << 17, 2):
    g = f ^ 1                           # f + 1
    m = (g & -g).bit_length() - 1       # ord_x(f+1)
    h = f
    for i in range(m):
        assert h & 1, "beh lichych kroku je kratsi nez ord_x(f+1)"
        h = Tpy(h)
    assert (h & 1) == 0, "beh lichych kroku je delsi nez ord_x(f+1)"
    p = 1
    for i in range(m):
        p = clmul(p, 3)                 # (x+1)^m
    assert h ^ 1 == clmul(p, g >> m), "formule T^m(f)+1 = (x+1)^m (f+1)/x^m neplati"
print("Formule pro beh lichych kroku overena pro vsechna licha f != 1 stupne <= 16.")
