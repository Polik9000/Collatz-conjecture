"""T0028 red team (VÝPOČET): Theorem B and its combinatorial core on real cycles of
T_d(x) = x/2 (x even), (3x+d)/2 (x odd), d odd, 3 ∤ d (input: T0027 cycB.txt, `d u n xmin a_1..a_u`).
For every rotation of the parity word and every decomposition w = φ(C) with C a lower mechanical
word of length m >= 3 (r = 0 suffices: rotations of C are rotations of w), check
 (core)  max_j Z_j >= 2^{(m-2) μ}           (blocks_le with M = m-3; d-independent)
 (B_d)   (m-2) μ log 2 + log(3Λ) <= log(d x) + λ log 6 + Λ   (Theorem B; d enters via Lemma M)
with μ = min(|X|,|Y|), λ = max(|X|,|Y|), Λ = k log 2 - x log 3. No case is filtered: every
decomposition found is checked and counted."""
import sys, math
path = sys.argv[1]; KMAX = int(sys.argv[2]) if len(sys.argv) > 2 else 60

def cl(A, m, j):
    return ((j + 1) * A) // m - (j * A) // m

ncyc = ndec = core_bad = B_bad = 0
worst_core = None; worst_B = None
for line in open(path):
    f = line.split()
    d, u, n, xmin = map(int, f[:4]); a = list(map(int, f[4:]))
    if n > KMAX:
        continue
    ncyc += 1
    w = []
    for ai in a:
        w += [1] + [0] * (ai - 1)
    assert len(w) == n
    X = [xmin]
    for t in range(n - 1):
        y = X[-1]
        X.append(y // 2 if y % 2 == 0 else (3 * y + d) // 2)
    y = X[-1]; assert (y // 2 if y % 2 == 0 else (3 * y + d) // 2) == xmin
    assert all(X[t] % 2 == w[t] for t in range(n)) and len(set(X)) == n
    k, x = n, u
    Lam = k * math.log(2) - x * math.log(3)
    for s in range(k):
        ws = w[s:] + w[:s]; Xs = X[s:] + X[:s]
        for m in range(3, k + 1):
            for A in range(0, m + 1):
                C = [cl(A, m, j) for j in range(m)]
                for lx in range(1, k + 1):
                    rest = k - A * lx
                    if A == m:
                        if rest != 0:
                            continue
                        lys = [lx]
                    else:
                        if rest <= 0 or rest % (m - A):
                            continue
                        lys = [rest // (m - A)]
                    for ly in lys:
                        if A == 0 and lx != ly:
                            continue  # X unused: count it once (lx = ly)
                        P = [0]
                        for j in range(m):
                            P.append(P[-1] + (lx if C[j] else ly))
                        Xw = Yw = None; ok = True
                        for j in range(m):
                            blk = tuple(ws[P[j]:P[j + 1]])
                            if C[j]:
                                if Xw is None: Xw = blk
                                elif Xw != blk: ok = False; break
                            else:
                                if Yw is None: Yw = blk
                                elif Yw != blk: ok = False; break
                        if not ok:
                            continue
                        ndec += 1
                        mu, lam = min(lx, ly), max(lx, ly)
                        Zmax = max(Xs[P[j]] for j in range(m))
                        core = math.log2(Zmax) - (m - 2) * mu
                        if Zmax < 2 ** ((m - 2) * mu):
                            core_bad += 1
                        lhs = (m - 2) * mu * math.log(2) + math.log(3 * Lam)
                        rhs = math.log(d * x) + lam * math.log(6) + Lam
                        if lhs > rhs + 1e-9:
                            B_bad += 1
                        if worst_core is None or core < worst_core[0]:
                            worst_core = (core, d, n, xmin, s, m, A, lx, ly)
                        if worst_B is None or rhs - lhs < worst_B[0]:
                            worst_B = (rhs - lhs, d, n, xmin, s, m, A, lx, ly)
print(f"cycles with k <= {KMAX}: {ncyc}; decompositions w = phi(C), m >= 3: {ndec}")
print(f"core violations (Zmax < 2^((m-2)mu)): {core_bad}; tightest log2(Zmax) - (m-2)mu = {worst_core}")
print(f"Theorem B_d violations: {B_bad}; tightest slack (rhs - lhs) = {worst_B}")
