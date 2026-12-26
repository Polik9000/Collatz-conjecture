"""Overeni (oponent): vynucene cykly (|2^k - 3^u| = 1) a jejich znamenko; 3x+5 a obraceni slova.

README 4.1 tvrdi "presne symetricke: dva vynucene cykly na kazde strane". Bod (1,0) ma
ale u = 0 a dava cyklus {0}, ktery je pevnym bodem OBOU map a neni kladny. Pro u >= 1:
strana D = +1 ma jen (2,1) -> {1,2}; strana D = -1 ma (1,1) -> {1} a (3,2) -> {5,7,10}.
Dale: cykly 3x+5 pres 187 a 347 (tvar (27,17)) nejsou navzajem obracenim slova.
Spusteni: python3 ov4_vynucene_cykly_overeni.py
"""


def T(n, d):
    return n // 2 if n % 2 == 0 else (3 * n + d) // 2


def cyc(n, d):
    c = [n]
    x = T(n, d)
    while x != n:
        c.append(x)
        x = T(x, d)
    return c


def word(c):
    return "".join('1' if x % 2 else '0' for x in c)


def canon(w):
    return min(w[i:] + w[:i] for i in range(len(w)))


print("Vynucene body |2^k - 3^u| = 1 (k <= 200) a jejich cykly pro d = +1 a d = -1:")
for k in range(1, 201):
    for u in range(0, k + 1):
        D = 2 ** k - 3 ** u
        if abs(D) == 1:
            for d in (1, -1):
                # vsechna slova (k,u) jsou cykly; vypis cykly (n = d*S/D) pro vsechna slova
                from itertools import combinations
                cyc_set = set()
                for pos in combinations(range(k), u):
                    S = sum(3 ** (u - 1 - i) * 2 ** a for i, a in enumerate(pos))
                    n = d * S // D
                    cyc_set.add(tuple(sorted(cyc(n, d))))
                print(f"  (k,u)=({k},{u}) D={D:+d}  d={d:+d}: cykly {sorted(cyc_set)}")

a, b = word(cyc(187, 5)), word(cyc(347, 5))
print("\n3x+5:", len(a), a.count('1'), "|", len(b), b.count('1'))
print("  slovo(347) = obraceni slova(187) az na rotaci:", canon(b) == canon(a[::-1]))
