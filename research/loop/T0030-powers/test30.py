"""T0030 3x+d test: which positive cycles of U_d (d > 0) have an exponent word that is, cyclically,
a product w_0^{e_0} w_1^{e_1} w_2^{e_2} (r <= 3 blocks, 1 <= |w_i| <= 10, e_i >= 1)?
Every word of length <= 30 is such a product (e_i = 1), so the class is nonempty for 3x+d; the Lean
theorem no_three_powers_syr_cycle needs d = 1 (through hX and Lemma M).  This script reports the
members with u > 30 (nontrivial exponents) and checks for each the counting bound of brkc_le
(breaks of the block shift function <= sum |w_i|) on the decomposition found.
Exhaustive over rotations and decompositions for u <= UMAX (no filtering below UMAX).
Input: 'd u n x0 a_0 .. a_{u-1}' (research/loop/T0020-luca/cyc5001.txt).
Usage: python3 -I test30.py FILE [UMAX]"""
import sys
UMAX = int(sys.argv[2]) if len(sys.argv) > 2 else 400
LMAX, RMAX = 10, 3

def decompose(W):
    """min sum of periods over decompositions of the linear word W into <= RMAX powers, or None."""
    u = len(W); INF = 10 ** 9
    best = [[INF] * (u + 1) for _ in range(RMAX + 1)]; arg = {}
    best[0][0] = 0
    for b in range(RMAX):
        for i in range(u):
            if best[b][i] >= INF: continue
            for l in range(1, LMAX + 1):
                if i + l > u: break
                j = i + l
                while True:                      # block W[i:j], j - i multiple of l, l-periodic
                    if best[b][i] + l < best[b + 1][j]:
                        best[b + 1][j] = best[b][i] + l; arg[(b + 1, j)] = (i, l)
                    if j + l > u or W[j:j + l] != W[i:i + l]: break
                    j += l
    c = min(best[b][u] for b in range(1, RMAX + 1))
    if c >= INF: return None
    b = min(range(1, RMAX + 1), key=lambda t: best[t][u]); j = u; blocks = []
    while b > 0:
        i, l = arg[(b, j)]; blocks.append((i, j, l)); j = i; b -= 1
    return c, blocks[::-1]

ncyc = nmem = nlong = viol = 0; longest = None; examples = []
for line in open(sys.argv[1]):
    f = line.split(); d, u, n, x0 = map(int, f[:4]); w = list(map(int, f[4:]))
    if d <= 0 or x0 <= 0 or u > UMAX: continue
    ncyc += 1
    found = None
    for r in range(u):
        W = w[r:] + w[:r]
        res = decompose(W)
        if res and (found is None or res[0] < found[0]): found = (res[0], res[1], r)
    if found is None: continue
    nmem += 1
    c, blocks, r = found
    W = w[r:] + w[:r]
    hs = [0] * u
    for i, j, l in blocks:
        for k in range(i, j): hs[k] = l
    br = sum(1 for k in range(u) if W[k] != W[(k + hs[k]) % u] or hs[(k + 1) % u] != hs[k])
    if br > c: viol += 1
    if u > 30:
        nlong += 1
        if longest is None or u > longest[1]: longest = (d, u, c, [(j - i, l) for i, j, l in blocks], br)
        if len(examples) < 5: examples.append((d, u, x0, c, [(j - i, l) for i, j, l in blocks]))
print("positive cycles with u <= %d: %d; members of the class (r <= 3, |w_i| <= 10): %d; with u > 30: %d"
      % (UMAX, ncyc, nmem, nlong))
print("violations of breaks <= sum|w_i| on the found decompositions: %d" % viol)
print("longest member (d, u, sum|w_i|, [(block length, period)], breaks):", longest)
print("first members with u > 30 (d, u, x0, sum|w_i|, blocks):")
for ex in examples: print("  ", ex)
