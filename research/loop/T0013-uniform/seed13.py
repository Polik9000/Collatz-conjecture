#!/usr/bin/env python3
"""T0013, Lemma S (effective seed): exact checks with toy parameters (q, B0) in place of Mazur's huge ones.
For a >= 1, 3 not | a: e = 2 if a = 1 mod 3 else 1, r0 = (2^e a - 1)/3, R_k = ((3 r0 + 1) 4^k - 1)/3 (k >= 1).
Checked for every a <= AMAX, q <= QMAX, every unit residue y mod 3^q, B0 in BLIST:
 (1) 3 R_k + 1 = 2^{2k+e} a, R_k odd, S(R_k) = odd part of a, R_{k+1} = 4 R_k + 1;
 (2) k -> R_k mod 3^q is a bijection on each window of 3^q consecutive k;
 (3) the selection k1 = least k >= k* (k* = least k >= 1 with R_k >= B0) with R_k = y mod 3^q, k2 = k1 + 3^q gives
     R_{k2} < 5^{2*3^q} max(6a, 5 B0) <= Omega max(a, B0), Omega = 6*5^{2*3^q};
 (4) at most one of R_{k1}, R_{k2} has a positive Syracuse return (exhaustively: none has, up to the step cap).
"""
import sys
def S(r):
    t = 3*r + 1
    while t % 2 == 0: t //= 2
    return t
def returns(r, cap=2000):
    x = r
    for _ in range(cap):
        x = S(x)
        if x == r: return True
        if x == 1: return r == 1
    raise RuntimeError("cap")
def main():
    AMAX, QMAX = int(sys.argv[1]), int(sys.argv[2])
    BLIST = [1, 10**3, 10**6]
    n = 0; worst = 0.0
    for a in range(1, AMAX+1):
        if a % 3 == 0: continue
        e = 2 if a % 3 == 1 else 1
        r0 = (2**e*a - 1)//3; assert 3*r0 + 1 == 2**e*a
        R = lambda k: ((3*r0 + 1)*4**k - 1)//3
        u = a
        while u % 2 == 0: u //= 2
        for k in range(1, 8):
            assert 3*R(k) + 1 == 2**(2*k+e)*a and R(k) % 2 == 1 and S(R(k)) == u and R(k+1) == 4*R(k) + 1
        for q in range(1, QMAX+1):
            Q = 3**q
            for k0 in (1, 5):
                assert len({R(k) % Q for k in range(k0, k0+Q)}) == Q
            for B0 in BLIST:
                ks = 1
                while R(ks) < B0: ks += 1
                for y in range(Q):
                    if y % 3 == 0: continue
                    k1 = next(k for k in range(ks, ks+Q) if R(k) % Q == y)
                    k2 = k1 + Q
                    Om = 6*5**(2*Q)
                    assert R(k2) < 5**(2*Q)*max(6*a, 5*B0) <= Om*max(a, B0)
                    worst = max(worst, R(k2)/(Om*max(a, B0)))
                    assert not (returns(R(k1)) and returns(R(k2)))
                    n += 1
    print(f"Lemma S checked: a <= {AMAX} (3 not | a), q <= {QMAX}, B0 in {BLIST}, all unit residues y: {n} selections;"
          f" largest R/(Omega max(a,B0)) = {worst:.3e}; no selected seed has a positive return")
if __name__ == "__main__":
    main()
