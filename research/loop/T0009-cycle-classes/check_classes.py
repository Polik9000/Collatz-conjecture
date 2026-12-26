#!/usr/bin/env python3
"""T0009 checks, exact integer arithmetic only (Python ints and Fractions).

Map T_d(x) = (3x+d)/2 for odd x, x/2 for even x (d odd, 3 does not divide d).
A parity word w = w_0..w_{j-1} (w_i = parity of x_i) has q ones and
  2^j T_d^j(x) = 3^q x + d R(w),  R(w) = sum_{i: w_i=1} 3^{#ones after i} 2^i.

Check 1 (realizability, Lagarias 1990): for EVERY word w with 2^j > 3^q and
  d = 2^j - 3^q, the integer x_0 = R(w) is a cycle of T_d with parity word w.
  So any argument that excludes a class of words for d = 1 must use d = 1.
  All words of length 1..L1 are checked, none is skipped (q = 0 included:
  then 2^j > 1 = 3^0 and R = 0, x_0 = 0 is the fixed point 0 of T_d; it is
  reported separately because 0 is not positive).
Check 2 (power words): w = v^k gives the same rational cycle point as v
  for d = 1 (y = R/(2^j-3^q)), so "the cycle word is periodic" is no restriction.
Check 3 (balanced words, d = 1): for every coprime (j,q) with 2^j > 3^q and
  j <= L3, the lower Christoffel word of slope q/j gives a rational cycle;
  report whether any rotation is a positive integer (only (2,1): 1 -> 2 -> 1).
Check 4 (extremality, d = 1): for j <= L4 and every q with 2^j > 3^q, among all
  words with q ones, which words maximise x_min = min over rotations of
  R(rot w)/(2^j-3^q)? Compare with the balanced word.
"""
import sys, itertools
from fractions import Fraction
from math import gcd

def R(w):
    r, ones_after = 0, 0
    # iterate from the end so the power of 3 counts ones after position i
    for i in range(len(w) - 1, -1, -1):
        if w[i]:
            r += 3**ones_after * 2**i
            ones_after += 1
    return r

def run(x, d, j):
    word = []
    for _ in range(j):
        if x % 2:
            word.append(1); x = (3*x + d)//2
        else:
            word.append(0); x //= 2
    return x, tuple(word)

def check1(L):
    n = zero = 0
    for j in range(1, L+1):
        for w in itertools.product((0, 1), repeat=j):
            q = sum(w)
            D = 2**j - 3**q
            if D <= 0:
                continue
            x0 = R(w)
            xe, wo = run(x0, D, j)
            assert xe == x0 and wo == w, (w, D, x0, xe, wo)
            n += 1
            if x0 == 0:
                zero += 1
    print(f"check1: {n} words with 2^j>3^q, j<=1..{L}, each realised as a T_d cycle "
          f"with d=2^j-3^q (x0=0 only for the {zero} all-zero words)")

def ycycle(w):
    j, q = len(w), sum(w)
    return Fraction(R(w), 2**j - 3**q)

def check2(Lv, K):
    n = 0
    for lv in range(1, Lv+1):
        for v in itertools.product((0, 1), repeat=lv):
            if 2**lv <= 3**sum(v):
                continue
            for k in range(2, K+1):
                assert ycycle(v*k) == ycycle(v)
                n += 1
    print(f"check2: {n} pairs (v, v^k), |v|<={Lv}, k<={K}: same cycle point")

def christoffel(j, q):
    return tuple((i+1)*q//j - i*q//j for i in range(j))

def rotations(w):
    return [w[r:] + w[:r] for r in range(len(w))]

def check3(L):
    found, n = [], 0
    for j in range(1, L+1):
        for q in range(1, j):
            if gcd(j, q) != 1 or 2**j <= 3**q:
                continue
            w = christoffel(j, q)
            D = 2**j - 3**q
            n += 1
            ints = [R(u)//D for u in rotations(w) if R(u) % D == 0]
            if ints:
                found.append((j, q, sorted(set(ints))))
    print(f"check3: {n} coprime (j,q), j<={L}: integer balanced cycles: {found}")

def check4(L):
    bad = []
    for j in range(2, L+1):
        for q in range(1, j):
            D = 2**j - 3**q
            if D <= 0:
                continue
            best, arg = None, []
            seen = set()
            for pos in itertools.combinations(range(j), q):
                w = tuple(1 if i in pos else 0 for i in range(j))
                key = min(rotations(w))
                if key in seen:
                    continue
                seen.add(key)
                m = min(Fraction(R(u), D) for u in rotations(w))
                if best is None or m > best:
                    best, arg = m, [key]
                elif m == best:
                    arg.append(key)
            g = gcd(j, q)
            bal = christoffel(j//g, q//g) * g
            mb = min(Fraction(R(u), D) for u in rotations(bal))
            if mb != best:
                bad.append((j, q, float(mb), float(best), arg[:2]))
    print(f"check4: j<=1..{L}: (j,q) where the balanced word does NOT maximise x_min: "
          f"{len(bad)}")
    for b in bad[:20]:
        print("   ", b)

if __name__ == "__main__":
    L1 = int(sys.argv[1]) if len(sys.argv) > 1 else 16
    check1(L1)
    check2(8, 4)
    check3(int(sys.argv[2]) if len(sys.argv) > 2 else 400)
    check4(int(sys.argv[3]) if len(sys.argv) > 3 else 18)
