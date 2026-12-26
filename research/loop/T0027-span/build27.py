"""T0027: can a rational ("virtual") cycle of 3x+1 satisfy, besides the Theorem L inequalities, ALL pairwise
2-adic size conditions that an integer cycle satisfies, and still have u >= kappa B (B = Theorem L bound)?
Conditions checked exactly on x_j = N_j / D (D = 2^n - 3^u):
  (min)  x_0 is the cycle minimum, a_0 = 1, a_{u-1} >= 2;  (L2s) 2^{r+1} <= x_s + 1 at every run start;
  (P)    pairs: common prefix of letter-sum m at positions i != j  =>  2^{m+1} <= |x_i - x_j|  (pair27.analyse);
  (A)    partners: every rotation of every primitive word v over {1..4} of length <= 3, and the cycles -5/-7 and
         -17 of 3x+1: common prefix with v^infinity of letter-sum m => |x_i - rho_v| >= 2^{m+1} / q_v
         (rho_v = p_v / q_v in lowest terms; for integer x_i the numerator x_i q_v - p_v is a nonzero multiple of 2^{m+1}).
Construction: front 1^{r_1} g_1 1^{r_2} g_2 ... 1^{r_c} with r_j = floor(zeta_j) and DISTINCT gaps g_j over {2,3};
descent X 2^{l_1} s_1 2^{l_2} s_2 ... with l_i <= (z_i - marg)/2 (room for partner rho = 1) and distinct separators s_i;
X in {5..9} and the length of the top run tune delta = n - u alpha.
Usage: python3 -I build27.py C1 C2"""
import sys, os, math, itertools
sys.set_int_max_str_digits(0)
from fractions import Fraction
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pair27 import analyse, lg2
from strong27 import strong
AL = math.log2(3)
def cost(g): return sum(a - AL for a in g)
def words(alpha, maxlen, first_last_min=None):
    out = []
    for L in range(1, maxlen + 1):
        for t in itertools.product(alpha, repeat=L):
            if first_last_min and (t[0] < first_last_min or t[-1] < first_last_min): continue
            out.append(list(t))
    return sorted(out, key=lambda g: (cost(g), g))
# 3-adic parity rule: a letter a gives x = 2^{-a} mod 3.  A run start x_s (partner -1) should have 3 !| x_s + 1, so the
# gap before it ends with an even letter; a run of 2's (partner 1) should start at x with 3 !| x - 1, so the separator
# before it ends with an odd letter; the cycle minimum is preceded by an even letter F in {2, 4}.
GAPS = [g for g in words([2, 3], 6) if g[-1] == 2]
SEPS = [s for s in words([2, 3, 4], 6, first_last_min=3) if s[-1] == 3]
def skeleton(c, zeta1, marg, zstop, gaps=None, seps=None, slack=0):
    gaps = gaps or GAPS; seps = seps or SEPS
    front = []; z = zeta1; rs = []
    for j in range(c):
        r = int(math.floor(z)) - (slack if j < 2 else 0); rs.append(r); front += [1] * r; z += r * (AL - 1)
        if j < c - 1: g = gaps[j]; front += g; z -= cost(g)
    runs = []; i = 0
    while True:
        l = int((z - marg) // 2)
        if l < 1 or z < zstop: break
        s = seps[i]; runs.append((l, s)); z -= l * (2 - AL) + cost(s); i += 1
    return front, runs, rs
def assemble(front, X, runs, j, F=2):
    w = list(front) + [X]
    for k, (l, s) in enumerate(runs): w += [2] * (l - (j if k == 0 else 0)) + s
    return w + [F]
def cycle(w):
    u, n = len(w), sum(w); Dn = (1 << n) - 3 ** u
    if Dn <= 0: return None
    S = 0; A = 0
    for a in w: S = 3 * S + (1 << A); A += a
    nums = [S]; N = S
    for a in w[:-1]: N = (3 * N + Dn) >> a; nums.append(N)
    return Dn, nums
def check_L(w, Dn, nums):
    if min(nums) != nums[0] or w[0] != 1 or w[-1] < 2: return False
    u = len(w)
    for i in range(u):
        if w[i] == 1 and w[i - 1] >= 2:
            r = 0
            while w[(i + r) % u] == 1: r += 1
            if (1 << (r + 1)) * Dn > nums[i] + Dn: return False
    return True
def partners():
    vs = []
    for L in range(1, 4):
        for t in itertools.product([1, 2, 3, 4], repeat=L):
            if any(t == t[k:] + t[:k] for k in range(1, L)): continue          # not primitive
            vs.append(list(t))
    vs += [[1, 2], [1, 1, 1, 2, 1, 1, 4]]
    out = []
    for v in vs:
        for k in range(len(v)):
            vv = v[k:] + v[:k]; Dv = (1 << sum(vv)) - 3 ** len(vv)
            if Dv == 0: continue
            S = 0; A = 0
            for a in vv: S = 3 * S + (1 << A); A += a
            out.append((vv, Fraction(S, Dv)))
    return out
PART = partners()
def check_A(w, Dn, nums):
    u = len(w); worst = -1e9; nviol = 0
    for vv, rho in PART:
        p, q = rho.numerator, rho.denominator; L = len(vv)
        for i in range(u):
            m = 0; k = 0
            while w[(i + k) % u] == vv[k % L]:
                m += w[(i + k) % u]; k += 1
                if k > 4 * u: break
            if m == 0: continue
            num = abs(nums[i] * q - p * Dn)                    # |x_i - rho| = num / (q Dn)
            ok = num >= (1 << (m + 1)) * Dn
            if not ok: nviol += 1
            worst = max(worst, m + 1 - (lg2(num) - lg2(Dn)) if num else 1e9)
    return nviol, worst
quiet = False
SUMS = os.environ.get('T27_SUMS') == '1'
def report(c, w, Dn, nums, tag):
    u, n = len(w), sum(w); Lam = n * math.log(2) - u * math.log(3)
    x0 = 2 ** (lg2(nums[0]) - lg2(Dn)); L = math.log2(x0 * math.exp(Lam) + 1)
    B = L * (AL ** c - 1) / ((AL - 1) * (2 - AL)) + Lam / ((2 - AL) * math.log(2))
    worstP, nvP, _ = analyse(w, nums, Dn)
    nvA, worstA = check_A(w, Dn, nums)
    if not quiet or (nvP == 0 and nvA == 0): print("c=%2d %s u=%5d n=%5d delta=%.4f x0=%.1f L=%.2f u/B=%.3f | (P) violations %d worst %.2f | (A) violations %d worst %.2f"
          % (c, tag, u, n, Lam / math.log(2), x0, L, u / B, nvP, worstP[0], nvA, worstA), flush=True)
    return nvP == 0 and nvA == 0, u / B
if __name__ == "__main__":
    quiet = True
    if os.environ.get('T27_SEED'):          # randomised variant: shuffle the cheapest gap and separator words
        import random
        rng = random.Random(int(os.environ['T27_SEED']))
        g = GAPS[:10]; rng.shuffle(g); GAPS[:10] = g
        sp_ = SEPS[:10]; rng.shuffle(sp_); SEPS[:10] = sp_
    for c in range(int(sys.argv[1]), int(sys.argv[2]) + 1):
        best = None; tried = [0]
        for gk in range(0, 6):
            gaps = GAPS[gk:] + GAPS[:gk]
            for sk in range(0, 4):
                seps = SEPS[sk:] + SEPS[:sk]
                for zeta1, slack in itertools.product((5.0, 4.5, 4.0, 5.5), (0, 1)):
                    for marg in (2, 4):
                        front, runs, rs = skeleton(c, zeta1, marg, zeta1 + 3, gaps, seps, slack)
                        if not runs: continue
                        seen = set()
                        for X, F in itertools.product((5, 7, 9, 11), (2, 4)):
                            for j in range(0, min(runs[0][0], 200)):
                                w = assemble(front, X, runs, j, F); d = sum(w) - AL * len(w)
                                if not (0.003 < d < 0.12) or (len(w), sum(w)) in seen: continue
                                seen.add((len(w), sum(w)))
                                cy = cycle(w)
                                if cy is None or not check_L(w, *cy): continue
                                tried[0] += 1
                                ok, ratio = report(c, w, *cy, "gk=%d sk=%d zeta1=%.1f slack=%d marg=%d X=%d F=%d j=%d" % (gk, sk, zeta1, slack, marg, X, F, j))
                                if ok:
                                    sb, sp_ = strong(cy[1], cy[0], set(r for _, r in PART), early=True, sums=SUMS)
                                    print("   strong exact check: pair violations %d, partner violations %d" % (sb, sp_), flush=True)
                                    ok = (sb == 0 and sp_ == 0)
                                if ok and (best is None or ratio > best[0]): best = (ratio, gk, sk, (zeta1, slack), marg, (X, F), j, w, cy)
                    if best: break
                if best: break
            if best: break
        if best is None: print("c=%d: no candidate satisfies all conditions (%d candidates passing min/L2s tried)" % (c, tried[0]), flush=True); continue
        ratio, gk, sk, zeta1, marg, X, j, w, (Dn, nums) = best
        from math import gcd
        q = Dn // gcd(nums[0], Dn); sp = [p for p in range(5, 100000, 2) if q % p == 0 and all(p % t for t in range(3, int(p ** 0.5) + 1, 2))]
        S = nums[0]; L1 = S <= 2 * c * (1 << sum(w))
        print("SUMMARY c=%2d u=%6d u/B=%.3f L1=%s gcd(q,6)=%d small primes of q (<1e5): %s  [params gk=%d sk=%d (zeta1,slack)=%s marg=%d (X,F)=%s j=%d; %d candidates tried]"
              % (c, len(w), ratio, L1, gcd(q, 6), sp[:5], gk, sk, zeta1, marg, X, j, tried[0]), flush=True)
        if len(sys.argv) > 3: open(sys.argv[3] + "_c%d.txt" % c, "w").write("1 %d %d %d/%d %s\n" % (len(w), sum(w), nums[0], Dn, " ".join(map(str, w))))
