"""Independent, bounded exact rise checks. No external packages or network.
Optional argument is the unmodified replay.txt at X. Validate witnesses only.
"""
import hashlib
from functools import lru_cache
from itertools import combinations
from math import comb
from pathlib import Path
import sys

from cycles_independent import GRID

if not __debug__:
    raise RuntimeError("Run without -O")


def score(x, r):
    assert x > 0 and x & 1
    total = 0
    for _ in range(r):
        v = x+1
        k = (v & -v).bit_length()-1
        total += k
        y = (v >> k)*3**k-1
        x = y//(y & -y)
    return total


def slow(x, r):
    count = 0
    for _ in range(r):
        while x % 2:
            x = (3*x+1)//2
            count += 1
        while x % 2 == 0:
            x //= 2
    return count


@lru_cache(None)
def maximum(N, r):
    # A score >= N has not finished its r-th run before the last
    # input bit. Enumerate all N-bit words beginning with 1 and
    # having <= 2r-2 changes. This superset needs no search threshold.
    mod = 2**N
    scale = [pow(2, k, mod)*pow(3, -k, mod) % mod for k in range(N+1)]
    count, best, source = 0, 0, 0
    for changes in range(min(2*r-2, N-1)+1):
        for cuts in combinations(range(1, N), changes):
            hi = N
            x = 0
            one = changes % 2 == 0
            for lo in reversed((0,)+cuts):
                k = hi-lo
                if one:
                    x = (scale[k]*(x+1)-1) % mod
                else:
                    x = (x << k) % mod
                hi, one = lo, not one
            count += 1
            if (value := score(x, r)) > best:
                best, source = value, x
    assert count == sum(comb(N-1, j) for j in range(2*r-1))
    assert best >= N and slow(source, r) == best
    return best, source, count


def witnesses(file):
    raw = Path(file).read_bytes()
    blob = hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()
    assert blob == "ac694043b5826997b6992950a99ccdb23c44d360"
    lines = raw.decode("ascii").splitlines()
    assert len(lines) == len(GRID[122])
    checked, played = 0, 0
    for line, row in zip(lines, GRID[122], strict=True):
        a, b, c, *fields = line.split()
        assert tuple(map(int, (a, b, c))) == row
        kv = dict(x.split("=") for x in fields)
        r, N, L = row
        played += int(kv["played"])
        if r >= 3:
            x = int(kv["start_hex"], 16)
            assert x % 2 and 0 < x < 2**N
            assert score(x, r) == L == slow(x, r)
            checked += 1
        else:
            assert int(kv["max_tested"]) == L and "start_hex" not in kv
    assert checked == 11 and played == 565211933
    print("X replay: witnesses checked", checked, "sum of reported counts", played)


def main():
    for N in range(2, 15):
        for r in range(2, 5):
            best, _, _ = maximum(N, r)
            assert best == max(slow(x, r) for x in range(1, 2**N, 2))
    print("39 small maxima match complete enumeration")
    for r, N, bound in ((2, 123, 128), (3, 79, 88)):
        assert (r, N, bound) in GRID[117]
        best, x, count = maximum(N, r)
        assert best == bound and slow(x, r) > bound-1
        print(f"B_{r}({N}) = {best}, witness = {x}, words = {count}")
    if len(sys.argv) > 1:
        witnesses(sys.argv[1])


if __name__ == "__main__":
    main()
