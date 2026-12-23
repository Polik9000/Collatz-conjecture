"""Red team of the proof of Theorem N (T0025): on the exact cycles built by t25.py's landing rule (c = 9..C),
check the identity (P2)  delta ln2 = sum_{a_j>=2} ln(1 + (2^a_j - 2)/(3 w_j))  at 60 digits, and the two
bounds used in (P3), (P4): phi(w*) <= delta ln2 <= psi(w*). Rebuilds the word independently from the statement
in NOTES.md (runs r = 5,7,11,17,26,41,..., single 2 between runs, descent 3^t 2^(D-t), D from D_max - 275 by +5/+41).
Usage: python3 -I check25.py C"""
import sys
from mpmath import mp, mpf, log, floor
mp.dps = 60
C = int(sys.argv[1]); al = log(3) / log(2); l2 = log(2)
eta5 = 8 - 5 * al; eta41 = 65 - 41 * al; DLO = mpf("0.02"); DHI = DLO + eta41; K = 10
zeta = [None, mpf(5)]; r = [None]
for j in range(1, 40):
    r.append(int(floor(zeta[j]))); zeta.append(zeta[j] + r[j] * (al - 1) - (2 - al))
G = sum(mpf(2) ** (-zeta[j] - (2 - al)) / 3 for j in range(2, 40))
def phi(w): return sum(log(1 + mpf(2) / (3 * (2 + (mpf(4) / 3) ** k * (w - 2)))) for k in range(1, K + 1))
def psi(w):
    s2 = sum((mpf(2) / 3) / (2 + (mpf(4) / 3) ** k * (w - 2)) for k in range(1, 900))
    Wt = 2 + (mpf(4) / 3) ** K * (w - 2)
    s3 = sum(mpf(2) / (mpf(6) / 5 + (mpf(8) / 3) ** i * (Wt - mpf(6) / 5)) for i in range(1, 300))
    return s2 + s3 + G
for c in range(9, C + 1):
    front = []
    for j in range(1, c + 1):
        front += [1] * r[j] + ([2] if j < c else [])
    uf, nf = len(front), sum(front); H = uf * al - nf
    D = int(floor(H / (2 - al))) - 275
    f = lambda D: (D * (2 - al) - H) % 1
    while not ((f(D) - DLO + eta5) % 1 < eta5): D += 5
    while not (DLO <= f(D) < DHI): D += 41
    t = int(floor(H - D * (2 - al) + f(D) + mpf("0.5")))
    word = front + [3] * t + [2] * (D - t)
    u, n = len(word), sum(word); Dn = 2 ** n - 3 ** u
    S = 0; A = 0
    for a in word: S = 3 * S + 2 ** A; A += a
    Nn = S; rhs = mpf(0)
    for a in word:
        if a >= 2: rhs += log(1 + mpf(2 ** a - 2) * Dn / (3 * (Nn + Dn)))
        Nn = (3 * Nn + Dn) >> a
    assert Nn == S
    lhs = (n - u * al) * l2; ws = mpf(S + Dn) / Dn
    print("c = %2d  u = %6d  |identity error| = %.1e  phi(w*) = %.6f <= delta ln2 = %.6f <= psi(w*) = %.6f : %s"
          % (c, u, float(abs(lhs - rhs)), float(phi(ws)), float(lhs), float(psi(ws)), phi(ws) <= lhs <= psi(ws)))
