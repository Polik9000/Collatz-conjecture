"""NEZAVISLE overeni certifikatu ukonceni (nepouziva matrix_prover.py ani jeho verify_*).

Vstup: certifikaty_*.json (z table1_vyber.py nebo modk_vyber.py).
Kontroluje jinou cestou nez verify_nat_log:

 PRIROZENE interpretace: pismeno a -> afinni zobrazeni x |-> M_a x + v_a na N^D.
   Slovo a1 a2 ... an -> slozeni [a1]o[a2]o...o[an]; pocitame (M, v) primo jako slozeni
   zobrazeni (M = M1...Mn, v = v1 + M1 v2 + M1 M2 v3 + ...), ne pres rozsirene matice.
   Podminky (Endrullis-Waldmann-Zantema):
     (i)   vsechny prvky >= 0, M_a[0][0] >= 1           (monotonie, i ostra v 1. slozce)
     (ii)  slabe:  M_l >= M_r a v_l >= v_r po slozkach   (pro vsechna pravidla zbyla v kole)
     (iii) ostre: navic v_l[0] > v_r[0]                  (pro odstranena pravidla)
 ARKTICKE (max,+): pismeno -> DxD matice nad {-inf} u N, [a]_{11} konecne;
     slabe: [l] >= [r] po prvcich; ostre: [l] >> [r] (x > y nebo x = y = -inf).
 Logika odstranovani pravidel: kola musi postupne odstranit VSECHNA pravidla systemu,
 v kazdem kole se slaba podminka kontroluje pro vsechna pravidla, ktera v nem jeste zbyvaji.

Navic EMPIRICKY TEST teorie: pro nahodna slova u, v a kazde pravidlo l->r spocte miru
 mu(w) = [w](0) (prirozene; porovnani po slozkach) resp. [w]_{11} (arkticke)
 a overi mu(u l v) >= mu(u r v), u odstranenych pravidel ostre v 1. slozce.
"""
import json, sys, re, ast, random
from fractions import Fraction

NEG = None

def parse_nat(interp, D):
    mats = {}
    for line in interp.splitlines():
        m = re.match(r"\s*\[(.)\] = M (.*) v (.*)", line)
        a = m.group(1); M = ast.literal_eval(m.group(2)); v = ast.literal_eval(m.group(3))
        assert len(M) == D and all(len(row) == D for row in M) and len(v) == D
        mats[a] = (M, v)
    return mats

def parse_arc(interp, D):
    mats = {}
    for line in interp.splitlines():
        m = re.match(r"\s*\[(.)\] = (.*)", line)
        rows = ast.literal_eval(m.group(2).replace("'-inf'", "None"))
        assert len(rows) == D
        mats[m.group(1)] = rows
    return mats

# ---------- prirozene: skladani afinnich zobrazeni ----------
def matvec(M, x): return [sum(M[i][k] * x[k] for k in range(len(x))) for i in range(len(M))]
def matmat(A, B): return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]

def compose_nat(mats, w, D):
    """vrati (M, v) zobrazeni [w] = [w0] o [w1] o ... ; prazdne slovo = identita"""
    M = [[int(i == j) for j in range(D)] for i in range(D)]
    v = [0] * D
    for a in w:              # [prefix] o [a]:  x -> M (M_a x + v_a) + v
        Ma, va = mats[a]
        v = [v[i] + matvec(M, va)[i] for i in range(D)]
        M = matmat(M, Ma)
    return M, v

def check_nat_step(mats, D, remaining, removed):
    for a, (M, v) in mats.items():
        assert all(x >= 0 for row in M for x in row) and all(x >= 0 for x in v), a
        assert M[0][0] >= 1, ("monotonie", a)
    for l, r in remaining:
        Ml, vl = compose_nat(mats, l, D); Mr, vr = compose_nat(mats, r, D)
        assert all(Ml[i][j] >= Mr[i][j] for i in range(D) for j in range(D)), ("slabe M", l, r)
        assert all(vl[i] >= vr[i] for i in range(D)), ("slabe v", l, r)
    for l, r in removed:
        Ml, vl = compose_nat(mats, l, D); Mr, vr = compose_nat(mats, r, D)
        assert vl[0] > vr[0], ("ostre", l, r)

# ---------- arkticke ----------
def amul(A, B):
    n = len(A); C = [[NEG] * n for _ in range(n)]
    for i in range(n):
        for j in range(n):
            vals = [A[i][k] + B[k][j] for k in range(n) if A[i][k] is not NEG and B[k][j] is not NEG]
            C[i][j] = max(vals) if vals else NEG
    return C

def compose_arc(mats, w, D):
    X = [[0 if i == j else NEG for j in range(D)] for i in range(D)]
    for a in w: X = amul(X, mats[a])
    return X

def ge(x, y): return y is NEG or (x is not NEG and x >= y)
def gg(x, y): return (x is NEG and y is NEG) or (x is not NEG and (y is NEG or x > y))

def check_arc_step(mats, D, remaining, removed):
    for a, M in mats.items():
        assert M[0][0] is not NEG and M[0][0] >= 0, ("[a]_11 konecne", a)
        assert all(x is NEG or x >= 0 for row in M for x in row)
    for l, r in remaining:
        L = compose_arc(mats, l, D); R = compose_arc(mats, r, D)
        assert all(ge(L[i][j], R[i][j]) for i in range(D) for j in range(D)), ("slabe", l, r)
    for l, r in removed:
        L = compose_arc(mats, l, D); R = compose_arc(mats, r, D)
        assert all(gg(L[i][j], R[i][j]) for i in range(D) for j in range(D)), ("ostre", l, r)

# ---------- empiricky test na nahodnych kontextech ----------
def empirical(kind, mats, D, remaining, removed, alphabet, trials=300, rng=random.Random(7)):
    # pismena, ktera v kole nemaji interpretaci, dostanou identitu (smi stat jen v kontextu)
    for _ in range(trials):
        u = "".join(rng.choice(alphabet) for _ in range(rng.randint(0, 6)))
        v = "".join(rng.choice(alphabet) for _ in range(rng.randint(0, 6)))
        for (l, r) in remaining:
            if kind == "nat":
                def mu(w):
                    M, vv = compose_nat({**{a: ([[int(i == j) for j in range(D)] for i in range(D)], [0]*D) for a in alphabet}, **mats}, w, D)
                    return vv      # [w](0)
                A, B = mu(u + l + v), mu(u + r + v)
                assert all(A[i] >= B[i] for i in range(D)), ("emp slabe", u, l, r, v)
                if (l, r) in removed: assert A[0] > B[0], ("emp ostre", u, l, r, v)
            else:
                full = {**{a: [[0 if i == j else NEG for j in range(D)] for i in range(D)] for a in alphabet}, **mats}
                A, B = compose_arc(full, u + l + v, D)[0][0], compose_arc(full, u + r + v, D)[0][0]
                assert A is not NEG and B is not NEG and A >= B, ("emp slabe", u, l, r, v)
                if (l, r) in removed: assert A > B, ("emp ostre", u, l, r, v)

def check_certificate(system, log):
    system = [tuple(x) for x in system]
    remaining = list(system)
    alphabet = sorted(set("".join(l + r for l, r in system)))
    for step in log:
        removed = [tuple(x) for x in step['removed']]
        assert removed and all(x in remaining for x in removed)
        if step['kind'] == 'nat':
            mats = parse_nat(step['interp'], step['D'])
            check_nat_step(mats, step['D'], remaining, removed)
        else:
            mats = parse_arc(step['interp'], step['D'])
            check_arc_step(mats, step['D'], remaining, removed)
        empirical(step['kind'], mats, step['D'], remaining, removed, alphabet)
        remaining = [x for x in remaining if x not in removed]
    assert remaining == [], ("zbyla pravidla", remaining)
    return True

if __name__ == "__main__":
    for fn in sys.argv[1:]:
        data = json.load(open(fn))
        for name, c in data.items():
            if not c['ok']:
                print(f"{fn}: {name}: (bez certifikatu)"); continue
            try:
                check_certificate(c['system'], c['log'])
                kinds = [(s['kind'], s['D']) for s in c['log']]
                print(f"{fn}: {name}: CERTIFIKAT PLATNY  kola={kinds}")
            except AssertionError as e:
                print(f"{fn}: {name}: CERTIFIKAT NEPLATNY {e}")
