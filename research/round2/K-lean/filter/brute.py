"""Complete enumeration for small N: every odd 0 < n < 2^N with the total length of its first
three rises (T-map, a rise = a maximal run of odd inputs). Prints `total hex_start` per start.
Independent of rises.cpp: plain step-by-step iteration of T(x) = (3x+1)/2 or x/2."""
import sys

N = int(sys.argv[1])
for n in range(1, 2 ** N, 2):
    x, total = n, 0
    for _ in range(3):
        while x % 2 == 1:
            x = (3 * x + 1) // 2
            total += 1
        while x % 2 == 0:
            x //= 2
    print(total, format(n, "x"))
