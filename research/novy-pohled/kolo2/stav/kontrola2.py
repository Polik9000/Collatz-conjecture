"""Druha sada kontrol (kolo 2, slozka stav): tvrzeni z literatura.md, geometrie/README.md a prepis/README.md,
ktera jdou overit vypoctem a ktera nepokryva kontrola_literatury.py.
Presna aritmetika (int, Fraction), mpmath jen pro realne logaritmy s 60 platnymi ciframi.
Beh: nice python3 kontrola2.py   (do 1 minuty)"""
import os, sys, json, random
from fractions import Fraction
import mpmath
mpmath.mp.dps = 60
HERE = os.path.dirname(os.path.abspath(__file__))


def T(n, d):
    return n // 2 if n % 2 == 0 else (3 * n + d) // 2


def cycle_from(n, d):
    c = [n]; x = T(n, d)
    while x != n: c.append(x); x = T(x, d)
    return c


print("=== K1. 3n+5: starty <= 10^6, ktere neklesly pod sebe (kontrola_literatury je hlasi jako 'nedobehlo')")
cyc5 = {min(cycle_from(s, 5)): set(cycle_from(s, 5)) for s in (1, 5, 19, 23, 187, 347)}
sus = []
for n in range(1, 10**6 + 1):
    m = T(n, 5); st = 1
    while m > n and st < 10**4: m = T(m, 5); st += 1
    if m > n: sus.append(n)
for n in sus:
    x = n; seen = set()
    while x not in seen: seen.add(x); x = T(x, 5)
    target = [k for k, c in cyc5.items() if x in c]
    print(f"   n={n}: draha skonci v cyklu s minimem {target} (cyklus ma vsechny cleny > n, proto 'neklesne')")

print("\n=== K2. literatura.md par. 2: je 3n+1 ve DVOJKOVE soustave lokalni pravidlo (bunecny automat)?")
for L in (5, 10, 20):
    n = (4**L - 1) // 3          # 0101...01 (L dvojic)
    a, b = 3 * n + 1, 3 * (n - 1) + 1   # n a n-1 se lisi jen v nejnizsim bitu
    diff = a ^ b
    print(f"   n = (4^{L}-1)/3 = {bin(n)}: 3n+1 = {bin(a)}, 3(n-1)+1 = {bin(b)}; "
          f"vysledky se lisi v {bin(diff).count('1')} bitech, nejvyssi rozdilny bit na pozici {diff.bit_length()-1}")
print("   => prenos je nejvys 1, ale muze dobehnout libovolne daleko: ve dvojkove soustave to NENI bunecny automat")
print("      (proto 'kvazi-bunecny automat'). V sestkove soustave je T lokalni (geometrie/b_base6.py overuje pulku).")
# lokalita v sestkove soustave pro cele T (nejen pro puleni): nova cislice i zavisi jen na starych i-1, i, i+1?
def b6(n):
    s = []
    while n: s.append(n % 6); n //= 6
    return s or [0]          # nejnizsi rad prvni
dep_ok = True
rng = random.Random(5)
for _ in range(20000):
    n = rng.getrandbits(40) | 1
    D = b6(n); i = rng.randrange(1, len(D) - 1) if len(D) > 3 else 1
    # zmenime cislici daleko od pozice i (o 3 rady vys nebo niz) a overime, ze cislice i vysledku se nezmeni
    for j in (i + 3, i - 3):
        if 0 <= j < len(D) - 1:
            E = list(D); E[j] = (E[j] + 2) % 6        # +2 zachova paritu cisla (6^j sude krome j=0)
            m = sum(x * 6**k for k, x in enumerate(E))
            if (m % 2) != (n % 2): continue
            A, B = b6(T(n, 1)), b6(T(m, 1))
            if i < min(len(A), len(B)) and A[i] != B[i]: dep_ok = False
print(f"   sestkova soustava, cele T pro 3n+1: zmena cislice o 3 rady dal nezmeni cislici i vysledku: {dep_ok}")
# orientace v geometrie/README.md B: nova cislice i = (3 d_{i+1} mod 6) + floor(3 d_i / 6)
print("   geometrie/README B: vzorec v kodu je nova_i = (3*d_(i+1) mod 6) + floor(3*d_i/6), kde d_(i+1) je VYSSI rad,"
      " tj. soused VLEVO v obvyklem zapisu (README pise 'soused vpravo').")

print("\n=== K3. literatura.md par. 1: multiplikatory celociselnych cyklu rozsireni f(z) (f'(n) = 1/2 nebo 3/2)")
for d, starts in ((1, (1, -1, -5, -17)), (-1, (1, 5, 17))):
    for s in starts:
        c = cycle_from(s, d); k = len(c); u = sum(x % 2 for x in c)
        mult = Fraction(3**u, 2**k)
        print(f"   3n{'+' if d > 0 else '-'}1, cyklus pres {s:4d}: multiplikator 3^{u}/2^{k} = {float(mult):.6f} -> "
              f"{'PRITAHUJE (Fatouova mnozina)' if mult < 1 else 'ODPUZUJE (Juliova mnozina, zadna panev)'}")
print("   => tvrzeni 'cykly pres 5 a 17 maji u 3n-1 vlastni pritahujici panve' je CHYBNE (odpuzuji).")
print("   => 'cela cisla lezi ve Fatouove mnozine' nemuze platit pro zaporna cela cisla -1, -5, -17 u 3n+1.")

print("\n=== K4. Zbytkove tridy, ktere navstevuji cykly 3n-1: verze T (zkracena) a verze C (lichy krok 3n-1 bez deleni)")
def orbit_C(n, d):
    out = [n]; x = n
    while True:
        x = x // 2 if x % 2 == 0 else 3 * x + d
        if x == n: return out
        out.append(x)
for s in (5, 17):
    cT = cycle_from(s, -1); cC = orbit_C(s, -1)
    for mod in (4, 8):
        print(f"   cyklus pres {s}, mod {mod}: T-verze navstivi {sorted({x % mod for x in cT})}, "
              f"C-verze navstivi {sorted({x % mod for x in cC})}")
print("   => T-verze: cyklus pres 17 se vyhyba tride 6 mod 8 (proto smycka v loops_minus 'avoid 6 mod 8' od 17)."
      "\n      C-verze (clanek): oba cykly tridu 6 mod 8 i tridu 0 mod 4 navstivi; souhlasi s prepis/README.")

print("\n=== K5. geometrie D: horni mez nejmensiho clenu cyklu pro k < 200 (u/(3 delta) resp. u/(2 delta))")
ln2, ln3 = mpmath.log(2), mpmath.log(3)
best_p = (0, None); best_m = (0, None)
for k in range(1, 200):
    u0 = int(mpmath.floor(k * ln2 / ln3))                     # 3^u0 < 2^k
    assert 3**u0 < 2**k < 3**(u0 + 1)
    if u0 >= 1:
        b = u0 / (3 * (k * ln2 - u0 * ln3)); best_p = max(best_p, (b, (k, u0)))
    u1 = u0 + 1
    b = u1 / (2 * (u1 * ln3 - k * ln2)); best_m = max(best_m, (b, (k, u1)))
print(f"   3n+1: max meze {mpmath.nstr(best_p[0], 6)} pri (k,u) = {best_p[1]};  3n-1: max meze {mpmath.nstr(best_m[0], 6)} pri (k,u) = {best_m[1]}")
print("   (README: 'nejvys asi 3 300 pro 3n+1 a 12 700 pro 3n-1')")

print("\n=== K6. Retezovy zlomek log2 3 (60 cifer) a strany sblizenych zlomku (presne porovnani 2^k s 3^u)")
x = ln3 / ln2; a = []; y = x
for _ in range(16):
    q = int(mpmath.floor(y)); a.append(q); y = 1 / (y - q)
print("   log2 3 =", a)
h, hp, kk, kp = 1, 0, 0, 1; conv = []
for t in a:
    h, hp = t * h + hp, h; kk, kp = t * kk + kp, kk
    conv.append((h, kk, '3n+1 strana (2^k>3^u)' if 2**h > 3**kk else '3n-1 strana (3^u>2^k)'))
for c in conv[:10]: print("  ", c)
# 11/7 je mezilehly zlomek mezi 3/2 a 19/12
print("   11/7 =", "mezilehly zlomek (3+8)/(2+5)" if (3 + 8, 2 + 5) == (11, 7) else "?", "; 2^11 < 3^7:", 2**11 < 3**7)

print("\n=== K7. F2[t]: m = t^2+t+1 a vzorec pro stupen")
def clmul(a, b):
    r = 0
    while b:
        if b & 1: r ^= a
        a <<= 1; b >>= 1
    return r
def Tm(f, m): return f >> 1 if f & 1 == 0 else (clmul(m, f) ^ 1) >> 1
def pstr(f):
    t = [("1" if i == 0 else "t" if i == 1 else f"t^{i}") for i in range(f.bit_length() - 1, -1, -1) if (f >> i) & 1]
    return "+".join(t) or "0"
m2 = 0b111
cycles = set()
for f0 in range(1, 1 << 11):
    f = f0; seen = {}
    for st in range(5000):
        if f in seen: break
        seen[f] = st; f = Tm(f, m2)
    else:
        continue
    c = [f]; g = Tm(f, m2)
    while g != f: c.append(g); g = Tm(g, m2)
    i = c.index(min(c)); cycles.add(tuple(c[i:] + c[:i]))
import collections
print(f"   polynomy stupne <= 10, 5000 kroku: {len(cycles)} ruznych cyklu, podle delky:",
      sorted(collections.Counter(len(c) for c in cycles).items()))
for c in sorted(cycles, key=len)[:2]:
    print(f"   cyklus delky {len(c)}: {[pstr(x) for x in c]}")
print("   => literatura.md ('existuje cyklus delky 8') je pravda, ale neuplna: je tam i cyklus delky 4 pres 1"
      " a mnoho dalsich cyklu.")
ok = True
for m in (0b11, 0b111, 0b1011, 0b10011):
    dm = m.bit_length() - 1
    for _ in range(300):
        f = rng.getrandbits(30) | (1 << 30); deg0 = f.bit_length() - 1; u = 0; N = 0
        for _ in range(50):
            u += f & 1; f = Tm(f, m); N += 1
        ok &= (f.bit_length() - 1 == deg0 - N + dm * u)
print(f"   deg T^N(f) = deg f - N + deg(m)*u pro m stupne 1,2,3,4 (nahodne testy): {ok}")
print("   drift stupne pri nahodnych paritach = (deg m - 2)/2: stupen 1: -1/2, 2: 0, 3: +1/2, 4: +1"
      " (literatura.md pise 'pro deg m > 3' -- podle driftu by hranice mela byt uz deg m >= 3; neovereno)")

print("\n=== K8. Shoduji se systemy v certifikatech s tim, co tvrdi nazev? (prepis_scripts/certifikaty_*.json)")
sys.path.insert(0, os.path.join(HERE, "prepis_scripts"))
from systems import AUX, dyn_T, dyn_mod, paper_split
for fn, d in (("certifikaty_plus.json", 1), ("certifikaty_minus.json", -1)):
    p = os.path.join(HERE, "prepis_scripts", fn)
    for name, c in json.load(open(p)).items():
        l, r = name.split("->"); full = dyn_T(d) + AUX
        want = [list(x) for x in full if x != (l, r)]
        print(f"   {fn}: bez {name}: system sedi = {c['system'] == want}, pravidlo v nem chybi = {[l, r] not in c['system']}")
p = os.path.join(HERE, "prepis_scripts", "certifikaty_modk.json")
for name, c in json.load(open(p)).items():
    style, dd, _, r, _, mod = name.split()
    d = int(dd[2:]); r = int(r); k = int(mod).bit_length() - 1
    dm = dyn_mod(d, k)
    want = paper_split(d, k, r) if style == "paper" else AUX + [dm[x] for x in dm if x != r]
    print(f"   certifikaty_modk.json: {name}: system sedi = {c['system'] == [list(x) for x in want]}")

print("\n=== K9. Bonus 5n+1 (T(n) = (5n+1)/2 pro liche): roste draha 7? (jen heuristika, ne dukaz)")
x = 7; marks = {1000, 10000, 50000}
for st in range(1, 50001):
    x = x // 2 if x % 2 == 0 else (5 * x + 1) // 2
    if st in marks: print(f"   po {st} krocich ma cislo {x.bit_length()} bitu (ocekavany drift (log2 5 - 2)/2 = 0.161 bitu/krok)")

print("\n=== K7b. Nezavisla kontrola nekolika cyklu pro m = t^2+t+1 pres sympy Poly nad GF(2)")
from sympy import Poly, symbols, GF
tt = symbols('t')
M = Poly(tt**2 + tt + 1, tt, modulus=2)
def T_sym(f):
    if f.eval(0) % 2 == 0:
        q, r = f.div(Poly(tt, tt, modulus=2)); assert r.is_zero; return q
    g = M * f + Poly(1, tt, modulus=2)
    q, r = g.div(Poly(tt, tt, modulus=2)); assert r.is_zero; return q
def to_sym(f):
    return Poly(sum(tt**i for i in range(f.bit_length()) if (f >> i) & 1), tt, modulus=2)
for L in (4, 8, 16, 32, 64):
    c = next(c for c in sorted(cycles, key=len) if len(c) == L)
    f0 = to_sym(c[0]); f = f0
    for _ in range(L): f = T_sym(f)
    # nejmensi perioda: zadny mensi delitel L nevraci f0
    g = f0; per = None
    for s in range(1, L + 1):
        g = T_sym(g)
        if g == f0: per = s; break
    print(f"   cyklus delky {L} od {pstr(c[0])}: T^{L}(f) = f: {f == f0}, nejmensi perioda (sympy) = {per}")
