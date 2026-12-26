"""Overeni (oponent): z jakych bodu (k,u) se skladaji pocty "u primky"
(delta = |u ln3 - k ln2| < 0.3) v souboru map 3x+d z a5_ansambl.py.

Stejna metoda jako a5 (meet-in-the-middle + Mobius + odecteni neprimitivnich),
K = 32, d <= 3000, jen nevynucene (|D| > d). Vysledek: 100 ze 101 cyklu na strane
D > 0 pochazi ze 4 bodu (13,8), (16,10), (27,17), (32,20) a 236 z 243 na strane
D < 0 ze 2 bodu (19,12), (22,14); prevazne s malym modulem M = |D|/d.
Spusteni: nice python3 ov2_a5_slozeni_overeni.py   (asi 10 s)
"""
import math
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from math import gcd
from sympy import factorint, totient, divisors as sdivisors
from spolecne import count_divisible, primitive_necklaces, mobius

K, DMAX = 32, 3000


def rad_divisors(d):
    res = [1]
    for p in factorint(d):
        res += [r * p for r in res]
    return res


Pc = {}
per = {}
for k in range(1, K + 1):
    for u in range(1, k + 1):
        D = 2 ** k - 3 ** u
        m = abs(D)
        dl = abs(u * math.log(3) - k * math.log(2))
        Pn = primitive_necklaces(k, u)
        for d in [d for d in sdivisors(m) if d <= DMAX]:
            M = m // d
            tot = sum(mobius(e) * count_divisible(k, u, M * e) for e in rad_divisors(d))
            rest = tot
            for f in sdivisors(gcd(k, u)):
                if f > 1:
                    rest -= (k // f) * Pc.get((k // f, u // f, d), 0)
            Pc[(k, u, d)] = rest // k
            if dl < 0.3 and m != d:  # u primky je A = 1 (D <= 3^u - 2^u), takze E = P*phi(d)/|D|
                key = (k, u, '+' if D > 0 else '-')
                o, e, ms = per.get(key, (0, 0.0, []))
                per[key] = (o + rest // k, e + Pn * int(totient(d)) / m, ms + [(M, rest // k)])
print("(k,u,strana)  obs  exp   [(M = |D|/d, pocet cyklu)]")
for key in sorted(per, key=lambda t: (t[2], t[0])):
    o, e, ms = per[key]
    print(key, f"obs {o:4d}  exp {e:7.2f}  ", [x for x in ms if x[1] > 0 or x[0] < 10 ** 5])
for s in '+-':
    O = sum(v[0] for kk, v in per.items() if kk[2] == s)
    E = sum(v[1] for kk, v in per.items() if kk[2] == s)
    print(f"strana {s}: obs {O}, exp {E:.2f}")
