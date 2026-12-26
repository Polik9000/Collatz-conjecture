"""Spolecne funkce pro slozku hloubka-1 (presna celociselna aritmetika).

Znaceni (stejne jako v README.md):
  slovo w = posloupnost 0/1 delky k, u jednicek na pozicich a_0 < ... < a_{u-1};
  1 = lichy krok T(n) = (p*n + d)/2, 0 = sudy krok T(n) = n/2;
  S(w) = sum_i p^{u-1-i} 2^{a_i},  D(w) = 2^k - p^u;
  cyklus p*x+d se slovem w a prvnim clenem n splnuje n*D(w) = d*S(w);
  E(X, Y) = S(X) D(Y) - S(Y) D(X).
"""
from math import gcd


def christ(k, u):
    """Dolni Christoffelovo slovo: c_i = floor((i+1)u/k) - floor(iu/k)."""
    return tuple((i + 1) * u // k - i * u // k for i in range(k))


def S_of(w, p=3):
    u = sum(w)
    S = 0
    i = 0
    for pos, b in enumerate(w):
        if b:
            S += p ** (u - 1 - i) * 2 ** pos
            i += 1
    return S


def D_of(w, p=3):
    return 2 ** len(w) - p ** sum(w)


def E(X, Y, p=3):
    return S_of(X, p) * D_of(Y, p) - S_of(Y, p) * D_of(X, p)


def rot(w, r):
    w = tuple(w)
    r %= len(w)
    return w[r:] + w[:r]


def rotations(w):
    return [rot(w, r) for r in range(len(w))]


def canon(w):
    """Kanonicky reprezentant tridy rotaci (lexikograficky nejmensi)."""
    return min(rotations(w))


def is_primitive(w):
    k = len(w)
    for p_ in range(1, k):
        if k % p_ == 0 and tuple(w) == tuple(w[p_:]) + tuple(w[:p_]):
            return False
    return True


def strip(x, primes=(2, 3)):
    """|x| bez prvocinitelu z primes (pro x != 0)."""
    x = abs(x)
    for q in primes:
        while x and x % q == 0:
            x //= q
    return x


def is_unit(x, primes=(2, 3)):
    """x = +-(soucin mocnin prvocisel z primes)?"""
    return x != 0 and strip(x, primes) == 1


def wstr(w):
    return ''.join(map(str, w))


def T(n, d, p=3):
    return n // 2 if n % 2 == 0 else (p * n + d) // 2


def cycle_from(n, d, p=3):
    """Vrati (clenove, slovo) cyklu, ktery zacina v n (predpoklad: n je na cyklu)."""
    xs = [n]
    w = [n % 2]
    m = T(n, d, p)
    while m != n:
        xs.append(m)
        w.append(m % 2)
        m = T(m, d, p)
    return xs, tuple(w)


def is_christoffel_class(w):
    """Je cyklicke slovo w rotaci nejakeho Christoffelova slova c(k,u), gcd(k,u)=1?"""
    k, u = len(w), sum(w)
    if gcd(k, u) != 1:
        return False
    return canon(christ(k, u)) == canon(w)


def farey_parents(k, u):
    """Fareyovi rodice (k1,u1),(k2,u2): k1+k2=k, u1+u2=u, k1*u2-k2*u1=1 (pro gcd(k,u)=1, 0<u<k)."""
    for k1 in range(1, k):
        if (k1 * u - 1) % k == 0:
            u1 = (k1 * u - 1) // k
            return (k1, u1), (k - k1, u - u1)
    return None
