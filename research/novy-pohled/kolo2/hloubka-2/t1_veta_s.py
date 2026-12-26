"""t1: presna kontrola vsech identit a Vety S (cast A). Spusteni: nice python3 t1_veta_s.py

Kontroluje (vsechno celociselne):
 1. E(X,Y) = S(X)D(Y) - S(Y)D(X) = S(YX) - S(XY)                  (vycerpavajici, |X|,|Y| <= 6)
 2. 2^|U| E(U,V) = S(U) D(UV) - D(U) S(UV)                          (vycerpavajici, |UV| <= 12)
 3. gcd(S,D) je stejny pro vsechny rotace slova (u >= 1)            (vycerpavajici, |w| <= 14)
 4. E(X,Y) = 0  <=>  XY = YX                                        (vycerpavajici, |X|,|Y| <= 7)
 5. |E(X,Y)| <= (2^(k-u) - 1)(3^u - 2^u) < 2^(k-u) 3^u, k=|XY|, u=u(XY)   (vycerp. |XY|<=14 + nahodne)
 6. Lemma E: E(X,XY)=2^|X| E, E(XY,Y)=3^u(Y) E, E(X,YX)=3^u(X) E, E(YX,Y)=2^|Y| E   (nahodne)
 7. Christoffelovy dvojice (C1,C2): C1C2 = christ(a,b) a C2C1 se lisi jen prohozenim '01'->'10'
    na jednom miste                                                 (vsechny dvojice, |C| <= 60)
 8. Veta S: E(phi C1, phi C2) = 2^|phi(p)| 3^u(phi(s)) E(X,Y) a gcd(S,D)(rotace phi(C)) | E*(X,Y)
                                                                    (vsechna semena |X|,|Y| <= 4, |C| <= 21,
                                                                     + nahodna semena do delky 30)
 9. representations(): kazda nalezena reprezentace sedi a nahodne phi(C) se najdou
"""
import random
from itertools import product
from math import gcd
from semena_lib import S, D, E, strip23, christ, phi, rotations, christoffel_pairs, representations

random.seed(20261226)


def words(maxlen, minlen=1):
    for L in range(minlen, maxlen + 1):
        for t in product('01', repeat=L):
            yield ''.join(t)


fails = 0


def check(cond, msg):
    global fails
    if not cond:
        fails += 1
        if fails < 20:
            print('FAIL', msg)


# 1
n1 = 0
W6 = list(words(6))
for X in W6:
    for Y in W6:
        check(E(X, Y) == S(Y + X) - S(X + Y), ('1', X, Y))
        n1 += 1
print(f'1. E = S(YX) - S(XY): {n1} dvojic')

# 2
n2 = 0
for w in words(12, 2):
    for s in range(1, len(w)):
        U, V = w[:s], w[s:]
        check(2 ** len(U) * E(U, V) == S(U) * D(w) - D(U) * S(w), ('2', U, V))
        n2 += 1
print(f'2. rozdelovaci identita: {n2} rozdeleni')

# 3
n3 = 0
for w in words(14):
    if '1' not in w:
        continue
    g = gcd(S(w), abs(D(w)))
    r = w[1:] + w[0]
    check(gcd(S(r), abs(D(r))) == g, ('3', w))
    n3 += 1
print(f'3. gcd(S,D) invariantni vuci rotaci: {n3} slov')

# 4
n4 = 0
z4 = 0
W7 = list(words(7))
for X in W7:
    for Y in W7:
        e0 = (E(X, Y) == 0)
        check(e0 == (X + Y == Y + X), ('4', X, Y))
        z4 += e0
        n4 += 1
print(f'4. E=0 <=> XY=YX: {n4} dvojic, z toho {z4} s E=0')

# 5
n5 = 0
worst = 0.0
from math import log2
for w in words(14, 2):
    for s in range(1, len(w)):
        X, Y = w[:s], w[s:]
        k, u = len(w), w.count('1')
        e = abs(E(X, Y))
        check(e <= (2 ** (k - u) - 1) * (3 ** u - 2 ** u), ('5', X, Y))
        check(e < 2 ** (k - u) * 3 ** u, ('5b', X, Y))
        n5 += 1
for t in range(20000):
    X = ''.join(random.choice('01') for _ in range(random.randint(1, 40)))
    Y = ''.join(random.choice('01') for _ in range(random.randint(1, 40)))
    w = X + Y
    k, u = len(w), w.count('1')
    e = abs(E(X, Y))
    check(e <= (2 ** (k - u) - 1) * (3 ** u - 2 ** u), ('5r', X, Y))
    if e:
        worst = max(worst, log2(e) - ((k - u) + u * log2(3)))
    n5 += 1
print(f'5. |E| < 2^(h(X)+h(Y)): {n5} dvojic, max(log2|E| - h) = {worst:.4f} (musi byt < 0)')

# 6
n6 = 0
for t in range(5000):
    X = ''.join(random.choice('01') for _ in range(random.randint(1, 15)))
    Y = ''.join(random.choice('01') for _ in range(random.randint(1, 15)))
    e = E(X, Y)
    uX, uY = X.count('1'), Y.count('1')
    check(E(X, X + Y) == 2 ** len(X) * e, ('6a', X, Y))
    check(E(X + Y, Y) == 3 ** uY * e, ('6b', X, Y))
    check(E(X, Y + X) == 3 ** uX * e, ('6c', X, Y))
    check(E(Y + X, Y) == 2 ** len(Y) * e, ('6d', X, Y))
    n6 += 1
print(f'6. Lemma E (4 tahy): {n6} nahodnych dvojic')

# 7
pairs = christoffel_pairs(60)
n7 = 0
for C1, C2 in pairs:
    C = C1 + C2
    a, b = C.count('0'), C.count('1')
    check(gcd(a, b) == 1 and C == christ(a, b), ('7a', C1, C2))
    C21 = C2 + C1
    diff = [i for i in range(len(C)) if C[i] != C21[i]]
    check(len(diff) == 2 and diff[1] == diff[0] + 1 and C[diff[0]:diff[0] + 2] == '01', ('7b', C1, C2))
    n7 += 1
print(f'7. Christoffelovy dvojice a prohozeni 01->10: {n7} dvojic (|C| <= 60)')

# 8
pairs21 = [p for p in christoffel_pairs(21)]
n8 = 0
n8rot = 0
seeds = [(X, Y) for X in words(4) for Y in words(4)]
for (X, Y) in seeds:
    e = E(X, Y)
    es = strip23(e)
    for C1, C2 in pairs21:
        C = C1 + C2
        C21 = C2 + C1
        i = [j for j in range(len(C)) if C[j] != C21[j]][0]
        p, s = C[:i], C[i + 2:]
        P1, P2 = phi(C1, X, Y), phi(C2, X, Y)
        alpha = len(phi(p, X, Y))
        beta = phi(s, X, Y).count('1')
        check(E(P1, P2) == 2 ** alpha * 3 ** beta * e, ('8a', X, Y, C1, C2))
        W = P1 + P2
        if '1' not in W:
            continue
        g = gcd(S(W), abs(D(W)))
        if e != 0:
            check(es % g == 0, ('8b', X, Y, C1, C2))
        n8 += 1
        if len(W) <= 30:
            for Wr in rotations(W):
                check((gcd(S(Wr), abs(D(Wr))) == g), ('8c', X, Y, C))
                n8rot += 1
for t in range(3000):
    X = ''.join(random.choice('01') for _ in range(random.randint(1, 30)))
    Y = ''.join(random.choice('01') for _ in range(random.randint(1, 30)))
    es = strip23(E(X, Y))
    if es == 0:
        continue
    C1, C2 = random.choice(pairs)
    W = phi(C1 + C2, X, Y)
    r = random.randrange(len(W))
    Wr = W[r:] + W[:r]
    if '1' not in W:
        continue
    g = gcd(S(Wr), abs(D(Wr)))
    check(es % g == 0, ('8r', X, Y, C1, C2, r))
    n8 += 1
print(f'8. Veta S: {n8} slov phi(C) (+ {n8rot} rotaci); gcd(S,D) | E*(X,Y) bez vyjimky' if fails == 0 else '8. CHYBA')

# 9
n9 = 0
for t in range(300):
    X = ''.join(random.choice('01') for _ in range(random.randint(1, 6)))
    Y = ''.join(random.choice('01') for _ in range(random.randint(1, 6)))
    if X + Y == Y + X:
        continue
    C1, C2 = random.choice([p for p in christoffel_pairs(9) if len(p[0] + p[1]) >= 3])
    C = C1 + C2
    W = phi(C, X, Y)
    r0 = random.randrange(len(W))
    Wr = W[r0:] + W[:r0]
    reps = representations(Wr)
    for (r, Xs, Ys, a, b) in reps:
        Wrr = Wr[r:] + Wr[:r]
        check(Wrr == phi(christ(a, b), Xs, Ys), ('9a', Wr, r, Xs, Ys, a, b))
    a0, b0 = C.count('0'), C.count('1')
    found = any(Xs == X and Ys == Y and a == a0 and b == b0 for (_, Xs, Ys, a, b) in reps)
    check(found, ('9b', X, Y, C))
    n9 += 1
print(f'9. representations(): {n9} nahodnych phi(C), vsechny reprezentace sedi a puvodni nalezena')

print('CHYB CELKEM:', fails)
