#!/usr/bin/env python3
"""T0011: a quasi-orbit of the shortcut map T with logarithmically many breaks.

T(x) = (3x+1)/2 for odd x, x/2 for even x.

Construction (k_0 >= 2 given):
  run s starts at x = 2^{k_s} - 1. Since T(x)+1 = 3(x+1)/2 for odd x, the next
  k_s states are 3^i 2^{k_s-i} - 1 (i = 0..k_s); the last one, 3^{k_s} - 1, is even.
  Break: instead of T(3^{k_s}-1) = (3^{k_s}-1)/2 the sequence jumps to
  2^{k_{s+1}} - 1 with k_{s+1} = floor(log2((3^{k_s}+1)/2)), so that
  2^{k_{s+1}} - 1 <= T(3^{k_s}-1).

Checks (exact integers, nothing is filtered):
  (a) x_{t+1} = T(x_t) for every t that is not a break, and x_{t+1} <= T(x_t) always;
  (b) all states x_0..x_{N-1} are distinct positive integers;
  (c) number of breaks before N;
  (d) fraction of t < N with 2^D | x_t + 1 ("marked") for several D = D(N).
"""
import sys, math

def T(x):
    return (3*x + 1)//2 if x & 1 else x//2

def v2(n):
    return (n & -n).bit_length() - 1

def quasi(N, k0):
    xs, breaks = [], []
    k = k0
    while len(xs) < N:
        x = (1 << k) - 1
        for i in range(k + 1):
            if len(xs) >= N:
                break
            xs.append(x)
            if i < k:
                x = T(x)
        if len(xs) >= N:
            break
        # x = 3^k - 1 now (the last appended state); break to the next run
        assert x == 3**k - 1
        knew = ((3**k + 1)//2).bit_length() - 1   # floor(log2((3^k+1)/2))
        breaks.append(len(xs) - 1)                  # x_t -> x_{t+1} is not a T-step
        k = knew
    return xs, breaks

def main():
    N = int(sys.argv[1]) if len(sys.argv) > 1 else 20000
    k0 = int(sys.argv[2]) if len(sys.argv) > 2 else 2
    xs, breaks = quasi(N, k0)
    bset = set(breaks)
    nT = nle = 0
    for t in range(N - 1):
        tx = T(xs[t])
        assert xs[t+1] <= tx, t
        nle += 1
        if t in bset:
            assert xs[t+1] != tx
        else:
            assert xs[t+1] == tx, t
            nT += 1
    assert all(x > 0 for x in xs)
    assert len(set(xs)) == N, "states not distinct"
    print(f"N={N} k0={k0}: T-steps {nT}, breaks {len(breaks)} "
          f"(log_{{log2 3}} N = {math.log(N)/math.log(math.log2(3)):.1f}), "
          f"all {nle} steps satisfy x_(t+1) <= T(x_t), {N} distinct states, "
          f"max bits {xs[-1].bit_length()}")
    vs = [v2(x + 1) for x in xs]
    for name, D in [("ceil(log2 N)", math.ceil(math.log2(N))),
                    ("ceil(sqrt N)", math.ceil(math.sqrt(N))),
                    ("N/100", N//100)]:
        m = sum(1 for v in vs if v >= D)
        print(f"   D={D:>6} ({name}): marked {m}/{N} = {m/N:.5f}")
    # the minimum of the future: min over t >= T0 of x_t grows (escaping)
    tail_min = []
    cur = None
    for x in reversed(xs):
        cur = x if cur is None or x < cur else cur
        tail_min.append(cur)
    tail_min.reverse()
    pts = [0, N//10, N//4, N//2, (3*N)//4]
    print("   bits of min_{u>=t} x_u at t =", pts, ":", [tail_min[t].bit_length() for t in pts])

if __name__ == "__main__":
    main()
