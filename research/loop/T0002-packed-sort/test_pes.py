"""exhaustive completeness test of PES (packed mirror + join + side branches) against brute force"""
import sys
import pes, psj_ref

def pes_found(N, B, w, b=2, cb=6):
    best, viol, st, P = pes.run(N, B, w, b=b, cb=cb)
    found = set()
    # recompute n for join violations
    for (k0, l0, K, l1, s) in viol:
        A = N - k0; Pp = A - 1; k1 = K - k0; L = N + w - 1 - K; l1e = min(l1, L)
        c0, c = int(P.c[k0]), int(P.c[K]); m = 1 << (Pp + w)
        ahat = ((((c0 >> l0) - c0) % m) - ((c * ((1 << l1e) - 1)) % m << k1)) % m
        found.add((((c0 % (1 << l0)) + (ahat << l0)) << k0) - 1)
    # side branches
    def side(a, k0):
        if a % 2 == 1 and (a << k0) <= (1 << N):
            n = (a << k0) - 1
            if sum(psj_ref.rises(n)) > B: found.add(n)
    side(1, N)
    for k0 in range(1, N):
        A = N - k0; c0 = int(P.c[k0])
        for l0 in range(1, P.hi[k0]):
            x = c0 * ((1 << P.W) + 1 - (1 << l0)) % (1 << P.W)
            t = pes.low_scan(x >> A)
            if A + t - l0 >= A:
                side(x % (1 << A), k0)
    return found, st

bad = cases = viol = 0
for N in range(4, int(sys.argv[1]) + 1):
    sums = {n: sum(psj_ref.rises(n)) for n in range(1, 2**N, 2)}
    b3 = max(sums.values())
    for B in range(max(N - 2, 1), b3 + 3):
        truth = {n for n, s in sums.items() if s > B}
        for w in sorted(set([1, 2, 3, B + 3 - N])):
            if w < 1 or w > B + 3 - N: continue
            for b in (1, 2):
                if b > w: continue
                found, st = pes_found(N, B, w, b=b)
                cases += 1; viol += len(truth)
                if found != truth:
                    bad += 1; print('MISMATCH', N, B, w, b, sorted(truth - found)[:5], sorted(found - truth)[:5])
print('cases', cases, 'violating instances', viol, 'mismatches', bad)
