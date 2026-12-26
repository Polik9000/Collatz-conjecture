"""Spolecne pomocne funkce (presna celociselna aritmetika)."""
from fractions import Fraction


def T(n, d=1, a=3):
    """Zkracene zobrazeni: n/2 pro sude, (a n + d)/2 pro liche."""
    if n % 2 == 0:
        return n // 2
    return (a * n + d) // 2


def find_cycles(d=1, a=3, nmax=10 ** 5, big=10 ** 30, maxsteps=10 ** 5):
    """Vsechny cykly zobrazeni T_{a,d} s nejmensim prvkem <= nmax (kladna cisla).
    Vraci seznam cyklu (seznam prvku, zacina minimem)."""
    cycles = {}
    good = set()
    for n0 in range(1, nmax + 1):
        if n0 in good:
            continue
        seen = {}
        path = []
        n = n0
        for _ in range(maxsteps):
            if n in good or n > big:
                break
            if n in seen:
                cyc = path[seen[n]:]
                m = min(cyc)
                i = cyc.index(m)
                cyc = cyc[i:] + cyc[:i]
                cycles[m] = cyc
                break
            seen[n] = len(path)
            path.append(n)
            n = T(n, d, a)
        if n is not None and n <= big:
            good.update(path)
    return [cycles[m] for m in sorted(cycles)]


def word_of_cycle(cyc):
    return [x % 2 for x in cyc]


def S_of_word(w, a=3):
    """S(w) = sum_i a^{u-1-i} 2^{p_i}, p_i = pozice i-te jednicky."""
    u = sum(w)
    s = 0
    i = 0
    for pos, b in enumerate(w):
        if b:
            s += a ** (u - 1 - i) * 2 ** pos
            i += 1
    return s


def cycle_point(w, d=1, a=3):
    """Racionalni periodicky bod slova w pro T_{a,d}: n = d S / (2^k - a^u)."""
    k, u = len(w), sum(w)
    return Fraction(d * S_of_word(w, a), 2 ** k - a ** u)


def v_p(x, p):
    """p-adicka valuace racionalniho cisla (x != 0)."""
    x = Fraction(x)
    if x == 0:
        return 10 ** 9
    num, den = x.numerator, x.denominator
    v = 0
    while num % p == 0:
        num //= p
        v += 1
    while den % p == 0:
        den //= p
        v -= 1
    return v
