# Spolecne funkce pro modely G1-G7 (presna celociselna aritmetika, kde to jde).
# T_d(n) = n/2 pro sude n, (3n+d)/2 pro liche n  (d liche).
from fractions import Fraction
import math

LN2, LN3 = math.log(2), math.log(3)

def T(n, d):
    return n // 2 if n % 2 == 0 else (3 * n + d) // 2

def find_cycles(d, nmax=20000, cap=10**12):
    """Vsechny cykly T_d, ktere potka nejaka draha startujici v 1..nmax.
    Vraci seznam cyklu, kazdy jako seznam clenu zacinajici nejmensim."""
    seen_cycle_min = set(); cycles = []
    for n0 in range(1, nmax + 1):
        x = n0; path = {}
        i = 0
        while x not in path and 0 < x < cap:
            path[x] = i; x = T(x, d); i += 1
        if not (0 < x < cap):
            continue
        # x je na cyklu
        cyc = [x]; y = T(x, d)
        while y != x:
            cyc.append(y); y = T(y, d)
        m = min(cyc)
        if m in seen_cycle_min:
            continue
        seen_cycle_min.add(m)
        j = cyc.index(m); cyc = cyc[j:] + cyc[:j]
        cycles.append(cyc)
    cycles.sort(key=lambda c: c[0])
    return cycles

def word_of(cyc):
    return [x % 2 for x in cyc]

def S_of(word):
    """S(w) = sum_i 3^{u-1-i} 2^{a_i}, a_i pozice jednicek."""
    u = sum(word); s = 0; i = 0
    for a, b in enumerate(word):
        if b:
            s += 3 ** (u - 1 - i) * 2 ** a; i += 1
    return s

def virtual_cycle(word, d=1):
    """Racionalni (virtualni) cyklus 3x+d se slovem word: n_j = d*S(rot_j w)/(2^k-3^u)."""
    k = len(word); u = sum(word); D = 2 ** k - 3 ** u
    pts = []
    for j in range(k):
        w = word[j:] + word[:j]
        pts.append(Fraction(d * S_of(w), D))
    return pts

def check_cycle_rational(pts, d):
    k = len(pts)
    for j in range(k):
        x = pts[j]; y = pts[(j + 1) % k]
        # parita racionalniho cisla s lichym jmenovatelem: parita citatele*jmenovatele^{-1} mod 2 = parita citatele
        par = x.numerator % 2
        if par == 0:
            if y != x / 2: return False
        else:
            if y != (3 * x + d) / 2: return False
    return True

def all_words(k):
    for m in range(1 << k):
        yield [(m >> j) & 1 for j in range(k)]

def is_primitive(word):
    k = len(word)
    for p in range(1, k):
        if k % p == 0 and word == word[p:] + word[:p]:
            return False
    return True

def canonical(word):
    k = len(word)
    return min(tuple(word[j:] + word[:j]) for j in range(k))
