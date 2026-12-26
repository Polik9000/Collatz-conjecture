"""OVERENI (oponent): kontroly tvrzeni ze zpravy stav/README.md, ktere jdou overit vypoctem.
Presna aritmetika (int, Fraction, sympy). Beh: nice python3 kontrola_overeni.py  (asi 1-2 minuty)

O1. Komplexni rozsireni: multiplikator celociselneho cyklu zavisi na volbe rozsireni.
O2. Dvojkova nelokalita ukazana na dvou LICHYCH cislech (stav pouzil n a n-1, kde n-1 je sude).
O3. Sestkova soustava: cislice T(n) zavisi na parite n (tj. na posledni cislici) -> ani tam to neni bunecny automat.
O4. Zbytkove tridy: proc smycka 'avoid 6 mod 8' (3n-1) zacina v 17 a ne v 5.
O5. Parovani tvrzeni o zbytkovych tridach pres konjugaci n -> -n (r <-> -r mod 2^k).
O6. F2[t], m = t^2+t+1: nezavisly pocet cyklu (jiny kod nez kontrola_literatury.py).
O7. Cykly 3n+1, 3n-1, 3n+5 s minimem <= 2*10^5 nezavislym algoritmem (Brent + pamet).
"""
import random, collections
from fractions import Fraction
import sympy as sp

def T(n, d): return n // 2 if n % 2 == 0 else (3 * n + d) // 2

print("=== O1. Rozsireni f(z) a 'stejna konstrukce' s kritickymi body v celych cislech")
z = sp.symbols('z')
for d in (1, -1):
    f = z / 2 * sp.cos(sp.pi * z / 2)**2 + (3 * z + d) / 2 * sp.sin(sp.pi * z / 2)**2
    g = f + (sp.Rational(1, 2) - sp.cos(sp.pi * z)) * sp.sin(sp.pi * z) / sp.pi
    fp, gp = sp.diff(f, z), sp.diff(g, z)
    okf = all(sp.nsimplify(f.subs(z, n)) == T(n, d) for n in range(-20, 21))
    okg = all(sp.nsimplify(g.subs(z, n)) == T(n, d) for n in range(-20, 21))
    df = sorted({sp.nsimplify(fp.subs(z, n)) for n in range(-20, 21)})
    dg = sorted({sp.nsimplify(gp.subs(z, n)) for n in range(-20, 21)})
    print(f"  d={d:+d}: f(n)=T(n): {okf}, f'(n) in {df};  g = f + (1/2 - cos pi z) sin(pi z)/pi: g(n)=T(n): {okg}, g'(n) in {dg}")
print("  => u g jsou VSECHNY celociselne cykly (obe znamenka, kladne i zaporne) superpritahujici (multiplikator 0).")
print("     'Pritahuje / odpuzuje' je vlastnost zvoleneho vzorce f, ne Collatzova zobrazeni. Invariant je jen 3^u/2^k.")

print("\n=== O2. Dvojkova nelokalita na dvou lichych cislech")
for L in (5, 10, 20):
    n = (4**L - 1) // 3; m = n - 4             # obe licha, lisi se jen v bitu 2
    assert n % 2 == 1 and m % 2 == 1 and bin(n ^ m).count('1') == 1
    a, b = T(n, 1), T(m, 1); diff = a ^ b
    print(f"  L={L}: n a n-4 (licha, lisi se v 1 bitu na pozici 2): T se lisi v {bin(diff).count('1')} bitech, nejvyssi na pozici {diff.bit_length()-1}")

print("\n=== O3. Sestkova soustava: zavisi cislice i vysledku T(n) jen na sousedech, nebo i na parite?")
def b6(n):
    s = []
    while n: s.append(n % 6); n //= 6
    return s
rng = random.Random(7); cnt = 0; tot = 0
for _ in range(20000):
    n = rng.getrandbits(40) | (1 << 40)
    D = b6(n)
    if D[0] == 5: continue
    m = n + 1                       # zmeni se JEN posledni cislice (D[0] -> D[0]+1), parita se otoci
    E = b6(m); assert E[1:] == D[1:]
    A, B = b6(T(n, 1)), b6(T(m, 1))
    i = len(A) - 3                  # vysoky rad, daleko od posledni cislice
    if i >= 5 and i < len(B):
        tot += 1; cnt += A[i] != B[i]
print(f"  zmena jen posledni cislice (otoceni parity): cislice o >= 5 radu vys se zmenila v {cnt} z {tot} pripadu")
n1, n2 = 2 * 6**5 + 1, 2 * 6**5 + 2
print(f"  priklad: n = {n1} (cislice {b6(n1)[::-1]}) -> T = {b6(T(n1,1))[::-1]};  n+1 -> T = {b6(T(n2,1))[::-1]}")
print("  => puleni (a nasobeni 3/2) je v sestkove soustave lokalni, ale T potrebuje paritu z posledni cislice.")

print("\n=== O4. Proc smycka 'avoid 6 mod 8' u 3n-1 zacina v 17, ne v 5")
c5 = [5, 7, 10]
print(f"  T-cyklus 5: zbytky mod 8 = {[x % 8 for x in c5]} (tride 6 se take vyhyba)")
print(f"  slovo pro 5 je '/ft.' (2 dvojkove cislice); pravidla mod 8 potrebuji 3 dvojkove cislice pred '.',")
print(f"  pomocna pravidla na '/ft.' nejdou pouzit -> 5 je normalni tvar, cyklus 5 v systemu mod 8 neni smycka.")

print("\n=== O5. Parovani zbytkovych trid pres n -> -n (T_{-1}(n) = -T_{+1}(-n))")
print("  'drahy 3n-1 na kladnych cislech se vyhnou tride r' <=> 'drahy 3n+1 na zapornych cislech se vyhnou tride -r'.")
for k in (2, 3):
    print(f"  mod {2**k}: r -> -r: " + ", ".join(f"{r}->{(-r) % 2**k}" for r in range(2**k)))
# zbytky malych zapornych cyklu 3n+1 (= kladnych cyklu 3n-1 se zmenenym znamenkem)
for s in (-1, -5, -17):
    c = [s]; x = T(s, 1)
    while x != s: c.append(x); x = T(x, 1)
    print(f"  3n+1 cyklus pres {s}: zbytky mod 4 {sorted({x % 4 for x in c})}, mod 8 {sorted({x % 8 for x in c})}")

print("\n=== O6. F2[t], m = t^2+t+1: cykly dosazitelne z polynomu stupne <= 12 (vlastni kod)")
def Tm(f):          # m = t^2+t+1 = 0b111; (m*f + 1)/t pro lichy f
    if f & 1 == 0: return f >> 1
    g = f ^ (f << 1) ^ (f << 2)                 # (t^2+t+1) f nad F2
    return (g ^ 1) >> 1
CAP = 20000
state = {}            # polynom -> id cyklu, nebo 'esc'
cycles = {}
for f0 in range(1, 1 << 13):
    if f0 in state: continue
    order = {}; path = []; f = f0
    while f not in state and f not in order and len(path) < CAP:
        order[f] = len(path); path.append(f); f = Tm(f)
    if f in order:
        cyc = path[order[f]:]; key = min(cyc); cycles[key] = len(cyc); lab = key
        for x in cyc: state[x] = key
    elif f in state: lab = state[f]
    else: lab = 'esc'
    for x in path:
        state.setdefault(x, lab)
cnt = collections.Counter(cycles.values())
print(f"  ruznych cyklu: {len(cycles)}; podle delky: {sorted(cnt.items())}")
print(f"  cyklus pres 1: delka {cycles.get(1)}")

print("\n=== O7. Cykly 3n+d s minimem <= 2*10^5 (Brent, pamet 'dosahne znameho')")
for d in (1, -1, 5):
    known = set(); mins = []
    N = 2 * 10**5
    for n0 in range(1, N + 1):
        if n0 in known: continue
        # Brent: najdi cyklus, do ktereho draha spadne (draha je kratka, kontrolujeme limit)
        power = lam = 1; tort = n0; hare = T(n0, d); steps = 0
        while tort != hare and steps < 10**6:
            if power == lam: tort = hare; power *= 2; lam = 0
            hare = T(hare, d); lam += 1; steps += 1
        assert steps < 10**6
        x = hare; cyc = [x]; y = T(x, d)
        while y != x: cyc.append(y); y = T(y, d)
        mn = min(cyc)
        if mn not in known:
            known.update(cyc)
            if mn <= N: mins.append(mn)
        known.add(n0)
    print(f"  d={d:+d}: minima cyklu <= {N}: {sorted(set(mins))}")
