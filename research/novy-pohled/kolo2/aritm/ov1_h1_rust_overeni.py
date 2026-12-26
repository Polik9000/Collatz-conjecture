"""Overeni (oponent): jak rychle roste soucet heuristik H1 a H2 na strane D > 0.

README 1.2 tvrdi, ze soucet H1 = C(k-1,u-1)/|D| diverguje "harmonicky
(prispevek jednoho k je zhruba 1/k)". Vypocet ukazuje: prispevek H1 za jedno k
je ~1/2 (soucet roste linearne, ~k/2); harmonicky (k*prispevek ~ 1) roste H2 = P/|D|.
Spusteni: nice python3 ov1_h1_rust_overeni.py   (par sekund)
"""
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from math import comb
from spolecne import primitive_necklaces

for k in (10, 20, 36, 50, 100, 200, 400):
    h1 = h2 = 0.0
    for u in range(1, k + 1):
        D = 2 ** k - 3 ** u
        if D > 1:  # strana D > 0 bez vynuceneho |D| = 1
            h1 += comb(k - 1, u - 1) / D
            h2 += primitive_necklaces(k, u) / D
    print(f"k={k:4d}: prispevek H1(+) = {h1:.4f}   prispevek H2(+) = {h2:.5f}   k*H2 = {k * h2:.3f}")
