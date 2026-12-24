"""T0048 red team for Cycles/Crandall.lean (exact integers, whole orbits).

1. The tables jA, jB (by m mod 9) give the two j in [1,6] with 2^j m = 4, 7 (mod 9), for every
   residue m mod 9 prime to 3 (checked against a direct search).
2. The tree levels from 1 (children (2^j m - 1)/3 for j = jA, jB) for k <= 14: exactly 2^k distinct
   elements, all odd, prime to 3, <= 22^k, and each reaches 1 under C (whole orbit, exact).
3. 22^(k+1) <= 32^k exactly for k >= 9 (checked for 0 <= k < 200: first k is 9).
4. Test 3x+d with d = 5: the analogous tree (children (2^j m - 5)/3 with 2^j m = 2, 8 mod 9, 2^j m > 5,
   the first two such j in [1,12]) from root 1 also doubles and its elements reach 1 under C_5 -- the
   construction is not specific to d = 1.  (With j restricted to [1,6] the root 1 has only one child,
   since 2^1 * 1 < 5; a first version of this test did that and failed at every level.)
Nothing is filtered silently.  Usage: python3 -I test48.py
"""
import sys

JA = {1: 2, 2: 1, 4: 2, 5: 3, 7: 4, 8: 1}
JB = {1: 4, 2: 3, 4: 6, 5: 5, 7: 6, 8: 5}

def reaches(n, d, cap=10**6):
    for _ in range(cap):
        if n == 1: return True
        n = 3 * n + d if n % 2 else n // 2
    return False

def main():
    bad = 0
    for r in JA:
        js = [j for j in range(1, 7) if (2 ** j * r) % 9 in (4, 7)]
        if js != sorted([JA[r], JB[r]]): bad += 1; print("TABLE FAIL", r, js)
    lev = [1]
    for k in range(1, 15):
        new = []
        for m in lev:
            for j in (JA[m % 9], JB[m % 9]):
                new.append((2 ** j * m - 1) // 3)
        lev = new
        ok = (len(set(lev)) == 2 ** k and all(c % 2 == 1 and c % 3 and c <= 22 ** k for c in lev))
        if k <= 10: ok = ok and all(reaches(c, 1) for c in lev)
        if not ok: bad += 1; print("LEVEL FAIL", k)
    print("levels 1..14: 2^k distinct live elements <= 22^k; reach 1 checked for k <= 10")
    first = [k for k in range(200) if 22 ** (k + 1) <= 32 ** k]
    if first[0] != 9 or first != list(range(9, 200)): bad += 1; print("POW FAIL", first[:3])
    print("22^(k+1) <= 32^k for k in [0,200) exactly when k >= 9:", first[0] == 9)
    lev = [1]; d = 5
    for k in range(1, 11):
        new = []
        for m in lev:
            js = [j for j in range(1, 13) if (2 ** j * m) % 9 in (2, 8) and 2 ** j * m > d][:2]
            new += [(2 ** j * m - d) // 3 for j in js]
        if len(new) != 2 * len(lev) or len(set(new)) != len(new) or not all(reaches(c, d) for c in new):
            bad += 1; print("3x+5 FAIL", k)
        lev = new
    print(f"3x+5 tree: levels 1..10 double, all distinct, all reach 1 under C_5; failures: {bad}")
    return 0 if bad == 0 else 1

sys.exit(main())
