"""exhaustive completeness test of the reference method: every violating n < 2^N is found"""
import psj_ref as P, sys
bad = 0; cases = 0; viol = 0
for N in range(3, int(sys.argv[1]) + 1):
    sums = {n: sum(P.rises(n)) for n in range(1, 2**N, 2)}
    b3 = max(sums.values())
    for B in range(max(N - 2, 1), b3 + 3):
        truth = {n for n, s in sums.items() if s > B}
        for w in sorted(set([1, 2, 3, B + 3 - N])):
            if w < 1 or w > B + 3 - N: continue
            ok, best, st = P.check(N, B, w)
            cases += 1; viol += len(truth)
            if st['found'] != truth or ok != (not truth):
                bad += 1; print('MISMATCH', N, B, w, b3, sorted(truth - st['found'])[:5], sorted(st['found'] - truth)[:5])
print('cases', cases, 'violating instances', viol, 'mismatches', bad)
