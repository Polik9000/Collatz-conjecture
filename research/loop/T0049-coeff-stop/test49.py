"""T0049 red team for Cycles/CoeffStop.lean (exact integers).

T_d(n) = n/2 (n even), (3n+d)/2 (n odd).  kappa(n) = least k >= 1 with 3^{a_k} < 2^k,
sigma(n) = least k with T^k(n) < n; rho_k from 2^k T^k(n) = 3^{a_k} n + rho_k.
1. rho_bound: 3 rho_j <= a_j 3^{a_j} for every j <= kappa(n), n in [1, 2^16] (d = 1).
2. bigOK(2300, 583014) as in Lean: for a <= 2300 and j = bitlength(3^a) (so 2^{j-1} <= 3^a < 2^j):
   a 3^a < 3 * 583015 * (2^j - 3^a); 2^3646 <= 3^2301 < 2^3647 (so a <= 2300 covers j <= 3646);
   the check FAILS for a = 2301 (j = 3647): 3646 is the honest limit for N = 583014.
   (Earlier version: bigOK(970, 99729), j <= 1538; also rechecked.)
3. smallOK: sigma(n) = kappa(n) for 2 <= n <= 590001 (the 59 Lean blocks) with kappa <= 300
   (Lean fuel), max kappa reported.
4. Test 3x+d, d = 5: the same argument gives T^j n < n when a 3^a d < 3 n (2^j - 3^a); every n in
   [2, 20000] with kappa != sigma (e.g. minima of cycles of T_5) violates that condition, i.e. d = 1
   enters only through the finite check of small n.
Nothing is filtered silently.  Usage: python3 -I test49.py
"""
import sys

def T(n, d): return (3 * n + d) // 2 if n % 2 else n // 2

def kappa_data(n, d, cap=5000):
    x, a, j, rho = n, 0, 0, 0
    hist = []
    while not 3 ** a < 2 ** j:
        hist.append((j, a, rho))
        if x % 2: rho = 3 * rho + d * 2 ** j; a += 1
        x = T(x, d); j += 1
        if j > cap: return None
    hist.append((j, a, rho))
    return j, a, rho, x, hist

def sigma(n, d, cap=5000):
    y = n
    for i in range(1, cap):
        y = T(y, d)
        if y < n: return i
    return None

def main():
    bad = 0
    for n in range(1, 2 ** 16 + 1):
        j, a, rho, x, hist = kappa_data(n, 1)
        for (jj, aa, rr) in hist:
            if 3 * rr > aa * 3 ** aa: bad += 1; print("RHO FAIL", n, jj)
        if 2 ** j * x != 3 ** a * n + rho: bad += 1; print("AFFINE FAIL", n)
    print("1. rho_bound and affine form on [1, 2^16]: ok" if bad == 0 else "1. FAIL")
    def bigok(A, N):
        for a in range(A + 1):
            j = (3 ** a).bit_length()
            assert 2 ** (j - 1) <= 3 ** a < 2 ** j
            if not a * 3 ** a < 3 * (N + 1) * (2 ** j - 3 ** a):
                return False, a, j
        return True, None, None
    for (A, N, J) in ((970, 99729, 1538), (2300, 583014, 3646)):
        okA = bigok(A, N); okA1 = bigok(A + 1, N)
        pw = 2 ** J <= 3 ** (A + 1) < 2 ** (J + 1)
        print(f"2. bigOK({A}, {N}):", okA, f" bigOK({A + 1}, {N}):", okA1,
              f" 2^{J} <= 3^{A + 1} < 2^{J + 1}:", pw)
        if not okA[0] or okA1[0] or not pw: bad += 1
    for N in (590001,):
        mk = 0; fails = 0
        for n in range(2, N + 1):
            j, a, rho, x, _ = kappa_data(n, 1)
            mk = max(mk, j)
            if sigma(n, 1) != j or j > 300: fails += 1
        print(f"3. sigma = kappa on [2, {N}]: failures {fails}, max kappa {mk}")
        bad += fails
    d = 5; nf = 0; viol = 0; ex = []
    for n in range(2, 20001):
        kd = kappa_data(n, d)
        s = sigma(n, d)
        if kd is None: continue
        j, a, rho, x, _ = kd
        if s != j:
            nf += 1
            if len(ex) < 4: ex.append((n, j, s))
            if a * 3 ** a * d < 3 * n * (2 ** j - 3 ** a): viol += 1
    print(f"4. 3x+5 on [2, 20000]: {nf} n with kappa != sigma (e.g. {ex}); of these violating the "
          f"large-n condition: {viol} (must be 0)")
    bad += viol
    if nf == 0: bad += 1
    print("failures:", bad)
    return 0 if bad == 0 else 1

sys.exit(main())
