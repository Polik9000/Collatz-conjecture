# exact B3(N) via the PES mirror: with B = Bt, every odd n < 2^N with rise3(n) >= Bt+1 is among the
# tested candidates (completeness, NOTES §3, mirrored by pescert.check); print the maximum and the witnesses
import sys, time
sys.path.insert(0, sys.argv[1])
import pescert
N, Bt, b, d1, e = map(int, sys.argv[2:7])
w = Bt + 3 - N
t = time.time()
ok, cands, st = pescert.check(N, Bt, w, b, d1, e)
vals = sorted(((pescert.rise3(n), n) for n in cands), reverse=True)
best = vals[0][0]
print('N', N, 'Bt', Bt, 'w', w, 'stats', st, 'candidates', len(cands), 'time', round(time.time() - t, 1), 's', flush=True)
print('max rise3 over candidates', best, 'violations of Bt', sum(1 for v, _ in vals if v > Bt))
for v, n in vals[:5]:
    print(v, n.bit_length(), n)
