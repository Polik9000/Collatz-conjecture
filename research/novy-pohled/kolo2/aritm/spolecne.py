"""Spolecne funkce pro vypocty ve slozce aritm.

Konvence (stejna jako v zadani):
  slovo w = (w_0, ..., w_{k-1}) z {0,1}, u = pocet jednicek,
  jednicky na pozicich a_0 < a_1 < ... < a_{u-1},
  S(w) = sum_i 3^(u-1-i) * 2^(a_i),   D = 2^k - 3^u.
  Pro mapu T_d(n) = n/2 (n sude), (3n+d)/2 (n liche) je
  n_w = d*S(w)/D jediny (2-adicky) periodicky bod se slovem w.
  Celociselny cyklus 3x+d  <=>  n_w je cele cislo.

Slovo kodujeme celym cislem x: bit a cisla x je w_a.
Vsechno je presna celociselna aritmetika (Python int nebo numpy int64,
kde je zaruceno, ze se nic nepretece).
"""
from math import comb, gcd
import numpy as np


def S_of_positions(pos, u=None):
    """S(w) pro seznam pozic jednicek (rostouci)."""
    u = len(pos)
    return sum(3 ** (u - 1 - i) * 2 ** a for i, a in enumerate(pos))


def S_of_word(bits):
    """bits: retezec nebo seznam 0/1 delky k."""
    pos = [i for i, b in enumerate(bits) if int(b) == 1]
    return S_of_positions(pos)


def D_of(k, u):
    return 2 ** k - 3 ** u


def mobius(n):
    if n == 1:
        return 1
    res, p, m = 1, 2, n
    while p * p <= m:
        if m % p == 0:
            m //= p
            if m % p == 0:
                return 0
            res = -res
        p += 1
    if m > 1:
        res = -res
    return res


def divisors(n):
    n = abs(n)
    small, large = [], []
    i = 1
    while i * i <= n:
        if n % i == 0:
            small.append(i)
            if i * i != n:
                large.append(n // i)
        i += 1
    return small + large[::-1]


def primitive_necklaces(k, u):
    """Pocet primitivnich nahrdelniku delky k s u jednickami
    (= pocet moznych primitivnich cyklu tvaru (k,u))."""
    g = gcd(k, u)
    tot = 0
    for f in divisors(g):
        tot += mobius(f) * comb(k // f, u // f)
    assert tot % k == 0
    return tot // k


def half_tables(h):
    """Pro vsechna slova delky h (x v [0, 2^h)) spocti
    pocet jednicek a S(x) (jako Python int pole objektu, pokud by
    hrozilo preteceni; pro h <= 39 staci int64: S < 3^h < 2^63)."""
    assert h <= 39
    N = 1 << h
    x = np.arange(N, dtype=np.int64)
    S = np.zeros(N, dtype=np.int64)
    t = np.zeros(N, dtype=np.int64)  # pocet jednicek nad pozici a
    pow3 = np.array([3 ** i for i in range(h + 1)], dtype=np.int64)
    for a in range(h - 1, -1, -1):
        bit = (x >> a) & 1
        S += bit * pow3[t] * (1 << a)
        t += bit
    return t, S


_half_cache = {}


def grouped_half(h):
    """slovnik u -> pole S (int64) pro slova delky h s u jednickami."""
    if h in _half_cache:
        return _half_cache[h]
    t, S = half_tables(h)
    res = {}
    for uu in range(h + 1):
        res[uu] = S[t == uu]
    _half_cache[h] = res
    return res


def count_divisible(k, u, m, split=None):
    """Presny pocet slov w delky k s u jednickami, pro ktera m | S(w).
    Meet-in-the-middle: w = L R, |L| = h, S(w) = 3^{u_R} S(L) + 2^h S(R)."""
    m = abs(m)
    if m == 1:
        return comb(k, u)
    h = split if split is not None else k // 2
    r = k - h
    GL = grouped_half(h)
    GR = grouped_half(r)
    total = 0
    for uL in range(max(0, u - r), min(u, h) + 1):
        uR = u - uL
        A = GL[uL]
        B = GR[uR]
        if len(A) == 0 or len(B) == 0:
            continue
        cA = pow(3, uR, m)
        cB = (-pow(2, h, m)) % m
        if m < (1 << 31):
            X = (A % m) * cA % m
            Y = (B % m) * cB % m
        else:
            # velky modul: pocitej v Python int (pomalejsi, ale presne)
            X = np.array([(int(a) * cA) % m for a in A], dtype=object)
            Y = np.array([(int(b) * cB) % m for b in B], dtype=object)
            X = np.array([int(v) for v in X], dtype=np.uint64)
            Y = np.array([int(v) for v in Y], dtype=np.uint64)
        Y = np.sort(Y)
        lo = np.searchsorted(Y, X, side="left")
        hi = np.searchsorted(Y, X, side="right")
        total += int((hi - lo).sum())
    return total


def residue_distribution(k, u, m, dtype=np.int64):
    """Presne rozdeleni S(w) mod m pres vsechna slova (k,u): pole delky m.
    DP zprava doleva, stav = (pocet jednicek napravo, zbytek)."""
    m = abs(m)
    cur = {0: np.zeros(m, dtype=dtype)}
    cur[0][0] = 1
    for j in range(k - 1, -1, -1):
        new = {}
        # po zpracovani pozic j..k-1: t jednicek, musi platit u - t <= j
        for t, arr in cur.items():
            # nula na pozici j
            if u - t <= j:
                new[t] = new.get(t, 0) + arr if t in new else arr.copy()
            # jednicka na pozici j
            if t + 1 <= u:
                c = (pow(3, t, m) * pow(2, j, m)) % m
                rolled = np.roll(arr, c)
                if t + 1 in new:
                    new[t + 1] = new[t + 1] + rolled
                else:
                    new[t + 1] = rolled
        cur = new
    return cur[u]


def rotations_S(k, u, words):
    """Pro pole slov (int64 bitove masky) vrat matici S pro vsechny rotace.
    Rotace: posledni pismeno jde na zacatek.
      posledni = 0:  S' = 2 S
      posledni = 1:  S' = 3^(u-1) + (2/3)(S - 2^(k-1))
    Vraci pole tvaru (k, N) jako Python int objekty, kdyz by hrozilo
    preteceni; pro k <= 38 staci int64."""
    assert k <= 38
    N = len(words)
    x = words.copy()
    t = np.zeros(N, dtype=np.int64)
    S = np.zeros(N, dtype=np.int64)
    pow3 = np.array([3 ** i for i in range(k + 1)], dtype=np.int64)
    for a in range(k - 1, -1, -1):
        bit = (x >> a) & 1
        S += bit * pow3[t] * (1 << a)
        t += bit
    out = np.empty((k, N), dtype=np.int64)
    mask = (1 << k) - 1
    for j in range(k):
        out[j] = S
        last = (x >> (k - 1)) & 1
        S_new = np.where(last == 0, 2 * S,
                         pow3[u - 1] + (2 * (S - (1 << (k - 1)))) // 3)
        x = ((x << 1) & mask) | last
        S = S_new
    return out


def random_words(k, u, N, rng):
    """N nahodnych slov delky k s u jednickami (bitove masky int64)."""
    idx = np.argsort(rng.random((N, k)), axis=1)[:, :u]
    w = np.zeros(N, dtype=np.int64)
    for c in range(u):
        w |= (np.int64(1) << idx[:, c].astype(np.int64))
    return w


def all_words(k, u):
    """Vsechna slova delky k s u jednickami jako int64 bitove masky."""
    from itertools import combinations
    return np.array([sum(1 << a for a in c) for c in combinations(range(k), u)],
                    dtype=np.int64)


def selftest():
    # (2,1): w = 10 -> S = 1, D = 1, n = 1
    assert S_of_word("10") == 1 and D_of(2, 1) == 1
    # 3n-1: (3,2) w = 110 -> S = 5, D = -1, n = d*S/D = 5
    assert S_of_word("110") == 5 and D_of(3, 2) == -1
    # cyklus 3n-1 pres 17: slovo 11110111000
    w = "11110111000"
    S = S_of_word(w)
    assert (-1) * S % D_of(11, 7) == 0 and (-1) * S // D_of(11, 7) == 17
    # meet in the middle proti hrube sile
    for k in range(1, 13):
        for u in range(0, k + 1):
            for m in (1, 5, 7, 13, abs(D_of(k, u)) or 1):
                brute = sum(1 for wd in all_words(k, u)
                            if S_of_positions([a for a in range(k) if (wd >> a) & 1]) % m == 0)
                assert brute == count_divisible(k, u, m), (k, u, m)
    # DP rozdeleni proti hrube sile
    for (k, u, m) in [(8, 5, 13), (7, 4, 11), (11, 7, 139)]:
        dist = residue_distribution(k, u, m)
        brute = np.zeros(m, dtype=np.int64)
        for wd in all_words(k, u):
            brute[S_of_positions([a for a in range(k) if (wd >> a) & 1]) % m] += 1
        assert (dist == brute).all()
    # rotace
    k, u = 11, 7
    W = all_words(k, u)
    R = rotations_S(k, u, W)
    for col in range(0, len(W), 37):
        wd = int(W[col])
        bits = [(wd >> a) & 1 for a in range(k)]
        for j in range(k):
            rb = bits[k - j:] + bits[:k - j]
            assert S_of_word(rb) == R[j, col]
    print("selftest OK")


if __name__ == "__main__":
    selftest()
