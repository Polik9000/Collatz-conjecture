"""Exact final comparison of PAIRS.md. Standard library only, no float decisions."""
from fractions import Fraction as F
from functools import lru_cache

from potential import FILE, check
import json

BITS = 120
DEN = 10**100
THRESHOLD = 11
A, BETA = F(1585, 1000), F(1502, 1000)
GAIN = F(2800*854, 10**6)


def require(condition, what):
    if not condition:
        raise ValueError(what)


def log_bounds(t, terms=190):
    """Integer endpoints in units 10^-100 for ln((t+1)/(t-1))."""
    series = sum(F(2, (2*i+1)*t**(2*i+1)) for i in range(terms))
    tail = F(2, (2*terms+1)*t**(2*terms+1)) * F(t*t, t*t-1)
    return int(DEN*series), int(DEN*(series + tail))+1


@lru_cache(None)
def records():
    a, b = log_bounds(3)
    c, d = log_bounds(2)
    require(a*2 > DEN and c > DEN, "natural logs")
    require(158496*b < 100000*c and 1000000*d < 1584963*a, "log2(3)")
    # Lower p/q and upper n/u. Record the lower bound for n ln 2 - u ln 3.
    p, q, n, u = 1, 1, 2, 1
    result = []
    while u < 2**BITS:
        result.append((u, n*a - u*d))
        while True:
            require(n*q - p*u == 1 and p*b < q*c and n*a > u*d, "bracket")
            s, v = n+p, u+q
            if s*a > v*d:
                n, u = s, v
                break
            require(s*b < v*c, "ambiguous mediant")
            p, q = s, v
    return tuple(result)


@lru_cache(None)
def budget(c):
    require(c >= 1, "empty rise segment")
    if c == 1:
        return F(1)
    return 1 + A + GAIN*(BETA**(c-2)-1)/(BETA-1)


def height(w, gap):
    """Upper bound in quarter bits, using ceil(log2(z^4)) with integer z^4 bound."""
    z = F(1, 2) + w*(1 + F(DEN, gap))
    t = z**4
    return F((t.numerator // t.denominator).bit_length(), 4)


def exclude(e, C):
    require(e >= 33 and 1 <= C <= 101, "range")
    X = 2**e
    # Tail, base of the doubling argument, using all c with no subdivision.
    require((2-A)*2**BITS > budget(C)*(40+14*(BITS+1))+1, "tail")
    worst = None
    short = long = 0
    for k in range(1, C+1):
        w = k + F(C-k, 2**THRESHOLD)
        cap = 2*w/(X-2*w)
        require(0 < cap < F(1, 2), "Lambda cap")
        coeff = budget(C-k+1)+k-1
        for u, gap in records():
            if gap > DEN*cap:
                short += 1
                continue
            long += 1
            H = height(w, gap)
            R = coeff*(H + (THRESHOLD if k > 1 else 0))
            ratio = (2-A)*u/(R+1)
            require(ratio > 1, f"unresolved X=2^{e}, C={C}, k={k}, u={u}")
            candidate = (ratio, k, u, H)
            if worst is None or candidate < worst:
                worst = candidate
    return short, long, worst


def main():
    print("verified potential inequalities", check(json.loads(FILE.read_text())))
    print("upper records below 2^120", len(records()))
    for e, C in ((33, 36), (71, 100)):
        short, long, (ratio, k, u, H) = exclude(e, C)
        print(f"X=2^{e} C={C}: {short} by gap, {long} by length, tail OK")
        print(f"minimum ratio >= {int(10**6*ratio)}/10^6 at k={k}, u={u}, H<={H}")


if __name__ == "__main__":
    main()
