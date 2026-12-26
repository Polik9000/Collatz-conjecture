"""Cast A: kontrola Lemmatu E, Vety F, Lemmatu R, Vety G (gcd) a Knightovy identity.

Spusteni: nice python3 a_vety.py  > a_vety_vystup.txt   (asi 1-2 min)
Vse presnou celociselnou aritmetikou.
"""
import random
from math import gcd
from spolecne import christ, S_of, D_of, E, rot, farey_parents, wstr

random.seed(2026)


def rand_word(maxlen=30):
    return tuple(random.randint(0, 1) for _ in range(random.randint(1, maxlen)))


# 1. Lemma E (pro p = 3, 5, 7)
for p in (3, 5, 7):
    bad = 0
    for _ in range(20000):
        X, Y = rand_word(), rand_word()
        XY, YX = X + Y, Y + X
        uX, uY = sum(X), sum(Y)
        # v(XY) = p^{u(Y)} v(X) + 2^{|X|} v(Y)
        ok1 = S_of(XY, p) == p ** uY * S_of(X, p) + 2 ** len(X) * S_of(Y, p)
        ok2 = D_of(XY, p) == p ** uY * D_of(X, p) + 2 ** len(X) * D_of(Y, p)
        ok3 = E(X, XY, p) == 2 ** len(X) * E(X, Y, p)
        ok4 = E(XY, Y, p) == p ** uY * E(X, Y, p)
        ok5 = E(X, Y, p) == S_of(YX, p) - S_of(XY, p)      # komutatorovy tvar
        ok6 = E(X, YX, p) == p ** uX * E(X, Y, p)             # dalsi dva tahy
        ok7 = E(YX, Y, p) == 2 ** len(Y) * E(X, Y, p)
        if not (ok1 and ok2 and ok3 and ok4 and ok5 and ok6 and ok7):
            bad += 1
    print(f"Lemma E, p={p}: 20000 nahodnych dvojic, chyb: {bad};  E(0,1) = {E((0,), (1,), p)}")

# 2. Lemma R (rotace), p = 3, 5
for p in (3, 5):
    bad = 0
    for _ in range(20000):
        w = rand_word()
        D = D_of(w + (0,), p)
        ok0 = S_of((0,) + w, p) == 2 * S_of(w + (0,), p)
        D1 = D_of(w + (1,), p)
        ok1 = p * S_of((1,) + w, p) - 2 * S_of(w + (1,), p) == -D1
        if not (ok0 and ok1):
            bad += 1
    print(f"Lemma R, p={p}: 20000 nahodnych slov, chyb: {bad}")

# 3. Veta F: Fareyovi sousede (k1,u1),(k2,u2), k1*u2 - k2*u1 = 1, k = k1+k2 <= K
for p, K in ((3, 150), (5, 100), (7, 80)):
    tot = bad_cat = bad_E = 0
    for k in range(2, K + 1):
        for u in range(1, k):
            if gcd(k, u) != 1:
                continue
            (k1, u1), (k2, u2) = farey_parents(k, u)
            c1, c2 = christ(k1, u1), christ(k2, u2)
            tot += 1
            if christ(k, u) != c1 + c2:
                bad_cat += 1
            if E(c1, c2, p) != -(2 ** (k2 - 1)) * p ** u1:
                bad_E += 1
    print(f"Veta F, p={p}, k<={K}: {tot} dvojic sousedu; c(k,u)!=c1c2: {bad_cat}; "
          f"E(c1,c2) != -2^(k2-1) p^u1: {bad_E}")
# poznamka: dvojice (0/1, 1/1) = koren: E(0,1) = -1 = -2^0 p^0

# 4. Veta G: gcd(S(c), D(c)) = 1
for p, K, Krot in ((3, 200, 60), (5, 120, 40), (7, 100, 30)):
    cnt = bad = badrot = 0
    for k in range(1, K + 1):
        for u in range(1, k + 1):
            if gcd(k, u) != 1:
                continue
            c = christ(k, u)
            D = D_of(c, p)
            cnt += 1
            if gcd(S_of(c, p), abs(D)) != 1:
                bad += 1
            if k <= Krot:
                for r in range(k):
                    if gcd(S_of(rot(c, r), p), abs(D)) != 1:
                        badrot += 1
    print(f"Veta G, p={p}: {cnt} nesoudelnych (k,u), k<={K}: gcd(S,D)!=1: {bad}; "
          f"rotace pro k<={Krot}: gcd!=1: {badrot}")

# 5. Kongruence z Vety F: S(c)*D1 = 2^{k-1} 3^{u1} (mod D), presne: S*D1 - S1*D = 2^{k-1} 3^{u1}
bad = tot = 0
for k in range(2, 151):
    for u in range(1, k):
        if gcd(k, u) != 1:
            continue
        (k1, u1), _ = farey_parents(k, u)
        c, c1 = christ(k, u), christ(k1, u1)
        tot += 1
        if S_of(c) * D_of(c1) - S_of(c1) * D_of(c) != 2 ** (k - 1) * 3 ** u1:
            bad += 1
print(f"Identita S(c)D1 - S1 D = 2^(k-1) 3^u1: {tot} pripadu, chyb {bad}")

# 6. Knightova identita (HAL 2023, Thm 5.4): horni Christoffelovo slovo v = 1m0, obraceni 0m1,
#    3 S(1m0) - S(0m1) + D = 2^{k-1}.  Horni slovo = obracene dolni.
bad = tot = 0
for k in range(2, 151):
    for u in range(1, k):
        if gcd(k, u) != 1:
            continue
        c = christ(k, u)           # dolni = 0 m 1
        up = tuple(reversed(c))     # horni = 1 m 0
        assert c[0] == 0 and c[-1] == 1 and up == (1,) + c[1:-1] + (0,)
        tot += 1
        if 3 * S_of(up) - S_of(c) + D_of(c) != 2 ** (k - 1):
            bad += 1
        # horni slovo je rotaci dolniho (Cohn / Berstel a kol.)
        if up not in [rot(c, r) for r in range(k)]:
            bad += 1
print(f"Knightova identita 3S(1m0) - S(0m1) + D = 2^(k-1) a 1m0 ~ 0m1: {tot} pripadu, chyb {bad}")

# 7. ukazka: maly strom
print("\nUkazka Fareyovych sousedu (k<=8):")
for k in range(2, 9):
    for u in range(1, k):
        if gcd(k, u) != 1:
            continue
        (k1, u1), (k2, u2) = farey_parents(k, u)
        c1, c2 = christ(k1, u1), christ(k2, u2)
        print(f"  c({k},{u}) = {wstr(christ(k,u))} = {wstr(c1)}|{wstr(c2)}  "
              f"S={S_of(christ(k,u))}, D={D_of(christ(k,u))}, E(c1,c2)={E(c1,c2)} = -2^{k2-1}*3^{u1}")
