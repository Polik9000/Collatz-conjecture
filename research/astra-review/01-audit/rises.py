"""Independent integer interval search. No project imports. See REPORT.md for proof."""
import sys
from pathlib import Path
if not __debug__:
    raise RuntimeError("Enable assertions")


def valuation(x):
    assert x > 0
    return (x & -x).bit_length() - 1


def direct(n):
    ks = []
    for _ in range(3):
        k = 0
        while n % 2:
            k += 1
            n = (3*n+1)//2
        ks.append(k)
        while n % 2 == 0:
            n //= 2
    return ks


def search(N, B):
    """Return n witnessing sum > B, or None after exhaustive exclusion."""
    w = B + 3 - N
    assert w >= 1
    mask = (1 << w)-1
    inv = [1]
    power = [1]
    modulus = 1 << (2*N+w+2)
    third = pow(3, -1, modulus)
    for _ in range(N):
        inv.append((inv[-1]*third) % modulus)
        power.append(power[-1]*3)

    # Store floor of negative second contribution, reduced modulo 2^w.
    # This sign allows query by floor(first) or its predecessor.
    index = {}
    for K in range(2, N):
        d = N-K-1
        c = inv[K] & ((1 << (d+w))-1)
        for t in range(1, d+w+1):
            key = (((c << t)-c) >> d) & mask
            index.setdefault(key, []).append((K,t))

    for k in range(1, N+1):
        A = N-k
        c = inv[k]
        cap = (1 << A)-1
        # Boundary l>=A, or k1>=A. Each l gives just one candidate.
        for l in range(1, max(1, A)+1):
            a = (c-(c << l)) & cap if A else 1
            z = power[k]*a-1
            u = valuation(z)
            if u < A and u != l:
                continue
            b = (z >> u)+1
            j = valuation(b)
            if u >= A or j >= A:
                y = power[j]*(b >> j)-1 if j <= N else 3**j*(b >> j)-1
                if k+j+valuation((y >> valuation(y))+1) > B:
                    return (a << k)-1

        for l in range(1, A):
            x = c-(c << l)
            h = (x >> (l+A-1)) & mask
            for key in (h, (h-1)&mask):
                for K,t in index.get(key, ()):
                    if K <= k:
                        continue
                    j = K-k
                    # A necessary residue for a modulo 2^(l+A-1+w).
                    # Clamping t preserves this entire residue.
                    a = (x + ((inv[K]-(inv[K] << t)) << (l+j))) & ((1 << (l+A-1+w))-1)
                    if a > cap:
                        continue
                    z = power[k]*a-1
                    if valuation(z) != l:
                        continue
                    b = (z >> l)+1
                    if valuation(b) != j:
                        continue
                    y = power[j]*(b >> j)-1
                    if K+valuation((y >> valuation(y))+1) > B:
                        return (a << k)-1
    return None


if __name__ == '__main__':
    for N in range(3, 17):
        b = max(sum(direct(n)) for n in range(1, 1 << N, 2))
        assert search(N, b) is None
        assert sum(direct(search(N, b-1))) == b
    print("Both sides vs brute force for N=3..16 OK", flush=True)
    for N,B in [(731,747),(767,785),(845,866),(1185,1203),(1244,1268),(1371,1390),(2141,2159)]:
        if len(sys.argv)>1 and str(N) not in sys.argv[1:]:
            continue
        assert search(N,B) is None
        n = search(N,B-1)
        assert 0 < n < 1 << N and sum(direct(n)) == B
        print(N,B,direct(n), "witness",n,flush=True)
        if N == 2141:
            other = int(next(s for s in Path("results/phase5.43/witness_2141_2159.txt").read_text().splitlines() if s.isdigit()))
            assert direct(other) == [1240,707,212] and 0 < other < 1 << N
            print("same as stored witness:", n == other)
