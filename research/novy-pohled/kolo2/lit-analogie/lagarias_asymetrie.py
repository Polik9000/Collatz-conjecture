"""
Numericka kontrola Lagariasovy vety 3.5 (Acta Arith. 56, 1990) a "velikostniho filtru".

Racionalni cyklus 3x+1 s paritnim slovem v = (v_0..v_{n-1}) (v_j = 1 lichy krok,
T(x) = (3x+1)/2, v_j = 0 sudy krok T(x) = x/2) ma pocatecni bod
    x(v) = N(v) / D(v),   D(v) = 2^n - 3^l,  l = pocet jednicek,
    N(v) = sum_j v_j 2^j 3^(v_{j+1}+...+v_{n-1})          (Lagarias (2.1)).
Cela cisla v cyklech 3x+k odpovidaji bodum x(v) se jmenovatelem k (po zkraceni).
Zaporne body x(v) < 0 odpovidaji kladnym cyklum 3x-k (zrcadleni n -> -n).

Veta 3.5 (Lagarias): je-li x(v) < 0, pak x(v) <= -1, rovnost jen pro v = 1^n.
Tedy kazdy prvek kladneho cyklu 3x-k je >= k.  Pro 3x+k nic takoveho neplati.

Skript overi vetu pro vsechna slova delky n <= NMAX a spocita, jaky podil
cyklickych slov (nahrdelniku) "projde velikostnim filtrem": vsechny rotace maji
|x| >= 1 (nutna podminka pro cyklus kladnych celych cisel 3x+1, resp. 3x-1).
Presna aritmetika: Fraction.
"""
from fractions import Fraction
from itertools import product

NMAX = 16


def x_of(v):
    n, l = len(v), sum(v)
    N = 0
    suffix = 0  # pocet jednicek za pozici j
    for j in range(n - 1, -1, -1):
        if v[j]:
            N += 2 ** j * 3 ** suffix
            suffix += 1
    D = 2 ** n - 3 ** l
    return Fraction(N, D) if D != 0 else None


def check_T(x, v):
    """kontrola: iterace T z x(v) ma paritni slovo v a vrati se do x(v)"""
    y = x
    for b in v:
        num = y.numerator
        if (num % 2 == 1) != bool(b):
            return False
        y = (3 * y + 1) / 2 if b else y / 2
    return y == x


def rotations(v):
    return [v[i:] + v[:i] for i in range(len(v))]


print("n | slov | zap. x<0: min x, # x=-1 | kladna slova: podil x>=1 | nahrdelniky kladne: vsechny rotace x>=1 / vsechny | zaporne: vsechny rotace |x|>=1 / vsechny")
for n in range(1, NMAX + 1):
    neg_min = None
    neg_eq = 0
    pos_tot = pos_big = 0
    seen = set()
    neck_pos = neck_pos_ok = neck_neg = neck_neg_ok = 0
    bad = 0
    for v in product((0, 1), repeat=n):
        if sum(v) == 0:
            continue
        x = x_of(v)
        if x is None:
            continue
        if n <= 10 and not check_T(x, v):
            bad += 1
        if x < 0:
            if neg_min is None or x > neg_min:
                neg_min = x  # nejblizsi k nule
            if x == -1:
                neg_eq += 1
            if x > -1:
                bad += 1  # porušeni vety 3.5
        else:
            pos_tot += 1
            if x >= 1:
                pos_big += 1
        # nahrdelniky
        key = min(rotations(v))
        if key in seen:
            continue
        seen.add(key)
        xs = [x_of(r) for r in rotations(v)]
        if xs[0] > 0:
            neck_pos += 1
            if all(t >= 1 for t in xs):
                neck_pos_ok += 1
        else:
            neck_neg += 1
            if all(t <= -1 for t in xs):
                neck_neg_ok += 1
    print(f"{n:2d} | {2**n-1:6d} | max x<0 = {str(neg_min):>8s}, #(x=-1) = {neg_eq} | "
          f"{pos_big}/{pos_tot} = {pos_big/pos_tot if pos_tot else 0:.4f} | "
          f"{neck_pos_ok}/{neck_pos} | {neck_neg_ok}/{neck_neg} | chyby: {bad}")

# celociselne cykly (D | N) pro n <= NMAX: kladne = cykly 3x+1, zaporne = cykly 3x-1 (po zrcadleni)
print()
print("Celociselne body x(v) (jmenovatel 1) pro n <=", NMAX)
ints = {}
for n in range(1, NMAX + 1):
    for v in product((0, 1), repeat=n):
        if sum(v) == 0:
            continue
        x = x_of(v)
        if x is not None and x.denominator == 1:
            ints.setdefault(int(x), set()).add(n)
print(sorted(ints))
print("Zaporne celociselne body = kladne cykly 3x-1 (po zmene znamenka):",
      sorted(-a for a in ints if a < 0))
