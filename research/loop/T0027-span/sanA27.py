"""T0027 sanity check of the partner condition (A) on integer cycles of U_d: for integer x_i and the periodic point
d*rho_v of U_d (rho_v = p/q periodic point of U_1 with word v), a common prefix of letter-sum m forces
|x_i q - d p| >= 2^{m+1}.  Must give 0 violations.  Usage: python3 -I sanA27.py FILE"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from build27 import PART
from pair27 import lg2
viol = 0; worst = -1e9; npairs = 0
for line in open(sys.argv[1]):
    f = line.split(); d, u, n, x0 = map(int, f[:4]); w = list(map(int, f[4:]))
    nums = [x0]
    for a in w[:-1]: nums.append((3 * nums[-1] + d) >> a)
    for vv, rho in PART:
        p, q = rho.numerator, rho.denominator; L = len(vv)
        for i in range(u):
            m = 0; k = 0
            while w[(i + k) % u] == vv[k % L]:
                m += w[(i + k) % u]; k += 1
                if k > 4 * u: break
            if m == 0: continue
            num = abs(nums[i] * q - d * p); npairs += 1
            if num == 0: continue          # x_i on the partner cycle itself (only possible if the word is v-periodic)
            if num < (1 << (m + 1)): viol += 1
            worst = max(worst, m + 1 - lg2(num))
print("pairs (position, partner) with m > 0: %d, violations %d, worst (m+1) - log2|numerator| = %.3f" % (npairs, viol, worst))
