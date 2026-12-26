"""
Kontrola nutne podminky pro cykly rodiny A_d nad F_p[x] (viz README, Veta 6):
  cyklus stupne n >= 1, delky k, p nedeli k  ==>  n <= p-2,
  sum_i r_i^(-t) = 0 pro t = 1..n   a   sum_i r_i^(-(n+1)) = (n+1) k / (l d^n)   (vse v F_p),
kde r_i jsou zbytky f(0) podel cyklu a l je vedouci koeficient.
Zaroven overi, ze cykly ve stupni n zavisi jen na tride l/d v F_p^*/(F_p^*)^(n+1).
"""
from fp_obdoby import cycles_layer
from collections import Counter

def inv(a, p):
    return pow(a, p - 2, p)

checked = 0
for p, N in ((3, 7), (5, 5), (7, 4), (11, 3), (13, 3)):
    for n in range(1, N + 1):
        sig = {}
        for d in range(1, p):
            for l in range(1, p):
                cyc = cycles_layer(p, n, l, lambda r, d=d: (-d * inv(r, p)) % p)
                cls = (l * inv(d, p)) % p
                key = tuple(sorted(Counter(len(c) for c in cyc).items()))
                H = {pow(a, n + 1, p) for a in range(1, p)}
                rep = min((cls * h) % p for h in H)
                sig.setdefault(rep, set()).add(key)
                for c in cyc:
                    k = len(c)
                    if k % p == 0:
                        continue
                    assert n <= p - 2, (p, n, k)
                    s = [inv(f[0], p) for f in c]
                    for t in range(1, n + 1):
                        assert sum(pow(x, t, p) for x in s) % p == 0
                    lhs = sum(pow(x, n + 1, p) for x in s) % p
                    rhs = ((n + 1) * k * inv(l * pow(d, n, p) % p, p)) % p
                    assert lhs == rhs, (p, n, l, d)
                    checked += 1
        for rep, keys in sig.items():
            assert len(keys) == 1, (p, n, rep, keys)
print(f"ok: podminka overena na {checked} cyklech s p nedelicim delku; "
      f"cykly zavisi jen na tride l/d (p = 3, 5, 7, 11, 13)")
