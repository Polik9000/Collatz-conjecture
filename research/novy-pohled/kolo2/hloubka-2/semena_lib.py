"""Spolecna knihovna pro hloubka-2 (semenny invariant, presna celociselna aritmetika).

Slovo = retezec z '0' a '1'. '1' = lichy krok T(n) = (3n+d)/2, '0' = sudy krok T(n) = n/2.
  S(w) = sum_i 3^(u-1-i) 2^(a_i)   (a_i = pozice i-te jednicky, od 0)
  D(w) = 2^|w| - 3^u
  h(w) = |w| + (log2 3 - 1) u      ("vyska", 2^h(w) = 2^(|w|-u) 3^u)
  E(X,Y) = S(X)D(Y) - S(Y)D(X) = S(YX) - S(XY)
Cyklus 3x+d se slovem w a startem n:  n * D(w) = d * S(w).
"""
from math import gcd, log2

ALPHA = log2(3)


def S(w):
    u = w.count('1')
    s = 0
    i = 0
    for pos, ch in enumerate(w):
        if ch == '1':
            s += 3 ** (u - 1 - i) * 2 ** pos
            i += 1
    return s


def D(w):
    return 2 ** len(w) - 3 ** w.count('1')


def E(X, Y):
    return S(X) * D(Y) - S(Y) * D(X)


def h(w):
    return len(w) + (ALPHA - 1) * w.count('1')


def strip23(x):
    """E* : |x| bez faktoru 2 a 3 (pro x = 0 vraci 0)."""
    x = abs(x)
    if x == 0:
        return 0
    while x % 2 == 0:
        x //= 2
    while x % 3 == 0:
        x //= 3
    return x


def christ(a, b):
    """Dolni Christoffelovo slovo s a nulami a b jednickami (gcd(a,b)=1)."""
    k = a + b
    return ''.join(str((i + 1) * b // k - i * b // k) for i in range(k))


def phi(C, X, Y):
    return ''.join(X if c == '0' else Y for c in C)


def rotations(w):
    return [w[r:] + w[:r] for r in range(len(w))]


def canon_rot(w):
    return min(rotations(w))


def is_primitive(w):
    k = len(w)
    return (w + w).find(w, 1) == k


def christoffel_pairs(maxlen):
    """Vsechny Christoffelovy dvojice (C1, C2) s |C1 C2| <= maxlen, strom z (0,1).
    Vraci seznam (C1, C2); C1 C2 je dolni Christoffelovo slovo."""
    out = []
    stack = [('0', '1')]
    while stack:
        u, v = stack.pop()
        if len(u) + len(v) > maxlen:
            continue
        out.append((u, v))
        stack.append((u, u + v))
        stack.append((u + v, v))
    return out


def T(n, d):
    return n // 2 if n % 2 == 0 else (3 * n + d) // 2


def cycle_word(n0, d):
    """Paritni slovo cyklu 3x+d zacinajiciho v n0 (predpoklada, ze n0 lezi na cyklu)."""
    w = []
    n = n0
    while True:
        w.append('1' if n % 2 else '0')
        n = T(n, d)
        if n == n0:
            return ''.join(w)


def cycle_start(w, d):
    """Start n = d S(w)/D(w), pokud je cely, jinak None."""
    num = d * S(w)
    den = D(w)
    if num % den:
        return None
    return num // den


def representations(w):
    """Vsechny reprezentace rotace slova w jako phi(C), C dolni Christoffelovo slovo, |C| >= 3.

    Pro kazdou rotaci r a kazde rozdeleni s (Z1 = w_r[:s], Z2 = w_r[s:]) jde po strome
    Christoffelovych dvojic nahoru (inverzni kroky (U,UV)->(U,V), (UV,V)->(U,V); nanejvys jeden
    je mozny). Kazdy uzel po >= 1 kroku je semeno (X, Y) s poctem bloku (a, b).
    Vraci seznam (r, X, Y, a, b)."""
    K = len(w)
    w2 = w + w
    out = []
    for r in range(K):
        base = r
        for s in range(1, K):
            l1, l2 = s, K - s
            # pocty bloku: Z1 = (al1 X, be1 Y), Z2 = (al2 X, be2 Y) vzhledem k aktualnimu semenu
            al1, be1, al2, be2 = 1, 0, 0, 1
            while True:
                z1s = base                 # Z1 = w2[z1s : z1s+l1]
                z2s = base + K - l2        # Z2 = w2[z2s : z2s+l2]
                if l1 < l2 and w2[z2s:z2s + l1] == w2[z1s:z1s + l1]:
                    # (U, UV) -> (U, V): stare Y = X'Y'
                    l2 -= l1
                    al1, al2 = al1 + be1, al2 + be2
                elif l1 > l2 and w2[z1s + l1 - l2:z1s + l1] == w2[z2s:z2s + l2]:
                    # (UV, V) -> (U, V): stare X = X'Y'
                    l1 -= l2
                    be1, be2 = be1 + al1, be2 + al2
                else:
                    break
                X = w2[base:base + l1]
                Y = w2[base + K - l2:base + K]
                out.append((r, X, Y, al1 + al2, be1 + be2))
    return out


def word_from_syracuse(a):
    """Syrakusske exponenty a_i -> slovo T (1 0^{a_i-1})."""
    return ''.join('1' + '0' * (ai - 1) for ai in a)
