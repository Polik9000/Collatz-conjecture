"""exhaustive test of the kernel-mirror checker: every violating n < 2^N is among the tested candidates,
and the check fails iff B < B3(N)"""
import sys, psj_ref, pescert
bad = cases = viol = 0
for N in range(6, int(sys.argv[1]) + 1):
    sums = {n: sum(psj_ref.rises(n)) for n in range(1, 2**N, 2)}
    b3 = max(sums.values())
    for B in range(max(N - 2, 1), b3 + 3):
        truth = {n for n, s in sums.items() if s > B}
        for w in sorted(set([3, 4, B + 3 - N])):
            if w < 3 or w > B + 3 - N: continue
            for b in (1, 2):
              for e in (0, 1, 3):
                if w - b < 2: continue
                ok, cands, st = pescert.check(N, B, w, b, 5, e)
                cases += 1; viol += len(truth)
                if not truth <= cands or ok != (not truth):
                    bad += 1; print('MISMATCH', N, B, w, b, e, sorted(truth - cands)[:5], ok)
print('cases', cases, 'violating instances', viol, 'mismatches', bad)
