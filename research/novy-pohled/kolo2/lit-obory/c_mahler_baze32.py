#!/usr/bin/env python3
"""
c_mahler_baze32.py -- kontrola tri tvrzeni z oddilu o Mahlerovi a soustave o zakladu 3/2.

(1) Mahleruv problem v celych cislech (Mahler 1968): Z-cislo v [g, g+1) existuje, prave kdyz
    posloupnost g_0 = g, g_{n+1} = ceil(3 g_n / 2) nikdy nepadne do tridy 3 mod 4.
    Kontrolujeme: zobrazeni M(g) = ceil(3g/2) komutuje se zrcadlenim g -> -1-g, ktere
    prevadi tridu 3 mod 4 na tridu 0 mod 4. "Zaporny Mahleruv problem" (zlomkove casti v (1/2,1))
    je tedy presne zrcadlo, stejne jako 3n-1 je zrcadlo 3n+1 na zapornych cislech.
    Pocitame i pocty g <= X, ktera vydrzi N kroku bez tridy 3 mod 4 (dolni strana)
    a bez tridy 0 mod 4 (horni strana), abychom videli, ze se statistika neda rozlisit.
(2) Soustava o zakladu 3/2 (Akiyama-Frougny-Sakarovitch 2008): <n> = <(2n-a)/3> a, a = 2n mod 3.
    Eliahou a Verger-Gaugry (2025): pro liche n je <T(n)> = <n>1.
    Kontrola + analog pro 3n-1: pro liche n je <(3n-1)/2> = <n-1>2.
(3) Mahleruv nutny krok: ma-li g_n lichou hodnotu, musi byt g_n = 1 mod 4 (jinak spor),
    overeno na skutecnych Z-podobnych prefixech (vypocet zlomkovych casti presne, Fraction).
"""
from fractions import Fraction

def M(g):
    return -((-3 * g) // 2)  # ceil(3g/2) i pro zaporna g

# (1a) zrcadlo
assert all(M(-1 - g) == -1 - M(g) for g in range(-10**5, 10**5))
print("(1a) M(-1-g) = -1-M(g) pro |g| < 10^5: OK")

def survivors(X, N, bad):
    cnt = []
    alive = list(range(1, X + 1))
    for n in range(N + 1):
        alive = [g for g in alive if g % 4 != bad]
        cnt.append(len(alive))
        alive = [M(g) for g in alive]
    return cnt

X, N = 200000, 40
low = survivors(X, N, 3)
print(f"(1b) pocet g <= {X}, ktera vydrzi n kroku bez 3 mod 4 (Mahler, zlomky v [0,1/2)):")
print("     ", [low[i] for i in (0, 5, 10, 20, 30, 40)])
# horni strana: g <= -2 zrcadlem; ekvivalentne g >= 1 a zakazana trida 0 mod 4 po zrcadleni
up = survivors(X, N, 0)
print(f"     bez 0 mod 4 (zrcadlo, zlomky v (1/2,1)):")
print("     ", [up[i] for i in (0, 5, 10, 20, 30, 40)])

# (2) zaklad 3/2
def rep32(n):
    s = []
    while n > 0:
        a = (2 * n) % 3
        s.append(a)
        n = (2 * n - a) // 3
    return "".join(map(str, reversed(s)))

def val32(w):
    v = Fraction(0)
    for ch in w:
        v = (3 * v + int(ch)) / 2
    return v

assert all(val32(rep32(n)) == n for n in range(0, 5000))
ok1 = all(rep32((3 * n + 1) // 2) == rep32(n) + "1" for n in range(1, 10**5, 2))
ok2 = all(rep32((3 * n - 1) // 2) == rep32(n - 1) + "2" for n in range(1, 10**5, 2))
print("(2) <T_{+1}(n)> = <n>1 pro liche n < 10^5:", ok1, "; <T_{-1}(n)> = <n-1>2:", ok2)
print("    priklady: <7> =", rep32(7), " <11> =", rep32(11), " <17> =", rep32(17), " <25> =", rep32(25))

# (3) Mahleruv nutny krok, presne: pro xi s {xi (3/2)^n} < 1/2 pro n <= N
#     hledame xi v [g, g+1) intervalovym zuzovanim (presne zlomky)
def z_prefix(g, N):
    lo, hi = Fraction(g), Fraction(g + 1)
    for n in range(N + 1):
        # podminka {xi*(3/2)^n} < 1/2  <=> xi*(3/2)^n in [m, m+1/2) pro nejake m
        f = Fraction(3, 2) ** n
        a, b = lo * f, hi * f
        m = a.numerator // a.denominator
        # vezmi prvni pripustny interval [m, m+1/2) protinajici [a,b)
        while True:
            L, R = max(a, Fraction(m)), min(b, Fraction(m) + Fraction(1, 2))
            if L < R:
                break
            m += 1
            if m > b:
                return None
        lo, hi = L / f, R / f
    return lo, hi

bad = 0
for g in range(1, 400):
    pre = z_prefix(g, 12)
    if pre is None:
        continue
    lo, hi = pre
    xi = (lo + hi) / 2
    for n in range(11):  # pro g_n potrebujeme podminku i v krocich n+1, n+2 <= 12
        gn = int(xi * Fraction(3, 2) ** n)
        if gn % 4 == 3:
            bad += 1
print("(3) prefixy Z-cisel (podminka pro n <= 12), g < 400, kontrola g_n != 3 mod 4 pro n <= 10; poruseni:", bad)
