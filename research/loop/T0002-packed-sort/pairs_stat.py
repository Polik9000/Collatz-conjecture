import sys, collections
import pes
N, B, w = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
P = pes.Params(N, B, w)
ent = pes.build(P)
flat = sorted(s for k in ent for s in ent[k])
vals = [s >> P.TB for s in flat]
E = len(flat); mask = (1 << w) - 1
pairs = []
for i in range(E):
    vi, ki, ji = P.decode(flat[i])
    m = 1
    while i + m < E and vals[i + m] - vals[i] <= 2:
        vj, kj, jj = P.decode(flat[i + m])
        for (vq, kq, jq), (vf, kf, jf) in (((vi, ki, ji), (vj, kj, jj)), ((vj, kj, jj), (vi, ki, ji))):
            if jq >= N - kq and jf < N - kf - 1 and kf > kq:
                pairs.append((kq, jq - (N - kq - 1), kf, (N - kf - 1) - jf, (vf - vq) % (1 << w)))
        m += 1
print('pairs', len(pairs))
C = collections.Counter
print('K-k0', C(p[2] - p[0] for p in pairs).most_common(8))
print('l0', C(p[1] for p in pairs).most_common(8))
print('l1', C(p[3] for p in pairs).most_common(8))
print('diff', C(p[4] for p in pairs).most_common(5))
print('l1 - L', C(p[3] - (N + w - 1 - p[2]) for p in pairs).most_common(8))
print('l0 vs A', C(p[1] - (N - p[0]) for p in pairs).most_common(8))
print('sample', pairs[:10])
print('K', C(p[2] for p in pairs).most_common(12))
print('k0', C(p[0] for p in pairs).most_common(12))
big = [p for p in pairs if p[2] > 8]
print('pairs with K>8:', len(big), 'K-k0', C(p[2]-p[0] for p in big).most_common(6))
print('distinct (k0,l0,K) among K>8:', len(set(p[:3] for p in big)), ' distinct (k0,l0,K) all:', len(set(p[:3] for p in pairs)))
