"""Python 3.9+. Run with assertions enabled. --records PATH writes gzip CSV."""
import argparse
import csv
import gzip
from collections import Counter
from functools import lru_cache

TABLE = {"000": (1, 0, 35), "001": (3, 4, 29), "010": (3, 2, 27),
         "011": (9, 10, 5), "100": (3, 1, 26), "101": (9, 7, 2),
         "110": (9, 5, 0), "111": (27, 19, -76)}
GOOD = "110"


@lru_cache(None)
def triple(x):
    start = x
    bits = []
    for _ in range(3):
        bits.append(str(x % 2))
        x = (3*x + 1 if x % 2 else x)//2
    word = "".join(bits)
    a, r, d = TABLE[word]
    assert 8*x == a*start + r
    assert 8*(x+5) == a*(start+5) + d
    return word, x


def valuation(x):
    return (x & -x).bit_length() - 1


def scan(writer):
    horizons = (4, 8, 16, 32, 64, 128)
    best = {}
    types = Counter()
    longest = (-1, None)
    for n in range(1, 8193):
        x = n
        y_start = n+5
        h = e = 0
        for j in range(128):
            word, next_x = triple(x)
            if word == GOOD:
                h += 1
                if h > longest[0]:
                    longest = h, (n, j-h+1)
            else:
                u, rem = divmod(y_start, 8**h)
                assert rem == 0 and u % 8 and x+5 == 9**h*u
                a, _, d = TABLE[word]
                numerator = a*9**h*u + d
                h_next = valuation(next_x+5)//3
                u_next = numerator // 8**(h_next+1)
                assert numerator == 8**(h_next+1)*u_next and u_next % 8
                if writer:
                    writer.writerow((n, j, word, h, u, h_next, u_next))
                e += 1
                types[word] += 1
                h = 0
                y_start = next_x+5
            x = next_x
            if j+1 in horizons and (j+1 not in best or e < best[j+1][0]):
                best[j+1] = e, n
    print("minimum (E, first n)", sorted(best.items()))
    print("longest (h, (n, start))", longest, "defect counts", sorted(types.items()))


def stress():
    # Build unique source class modulo 8**L, then iterate independently.
    words = []
    defect = 20
    a = 1
    r = 0
    modulus = 1
    for j in range(512):
        word = GOOD
        if j == defect:
            word = "111"
            defect += (defect+19)//20
        words.append(word)
        p, rem, _ = TABLE[word]
        r = p*r + modulus*rem
        a *= p
        modulus *= 8
        if len(words) in (32, 64, 128, 256, 512):
            n = 1 + (-r*pow(a, -1, modulus)-1) % modulus
            x = n
            for w in words:
                observed, x = triple(x)
                assert observed == w
            print("extremal L,E,canonical bit length", len(words),
                  sum(w != GOOD for w in words), n.bit_length())
    for h in (0, 1, 4, 17):
        for word, (a, _, d) in TABLE.items():
            if word == GOOD:
                continue
            for hp in (0, 1, 6, 32):
                # Force reduced outgoing quotient to be 1 modulo eight.
                m = 8**(hp+2)
                u = ((8**(hp+1)-d)*pow(a*9**h, -1, m)) % m + m
                x = 8**h*u - 5
                for expected in [GOOD]*h + [word] + [GOOD]*hp:
                    actual, x = triple(x)
                    assert actual == expected
                assert triple(x)[0] != GOOD


if __name__ == "__main__":
    assert __debug__
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--records")
    args = parser.parse_args()
    if args.records:
        with gzip.open(args.records, "wt", newline="") as out:
            writer = csv.writer(out)
            writer.writerow(("n", "j", "v", "h", "u", "next_h", "next_u"))
            scan(writer)
    else:
        scan(None)
    stress()
