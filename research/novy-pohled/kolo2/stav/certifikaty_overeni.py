"""OVERENI (oponent): ctvrta, na vsech predchozich nezavisla kontrola 22 certifikatu ukonceni.

Nic z prepis_scripts/ se neimportuje. Jine cesty nez u predchozich tri kontrol:
  1. Pravidla systemu se odvodi znovu z definice hodnot pismen (ne ze systems.py):
     '/' = 1, 'f': x->2x, 't': x->2x+1, 'c' in 012: x->3x+c, '.' konec.
     Pomocne pravidlo bc -> c'b' resi 3b+c = 2c'+b'; pravidlo /c -> / + dvojkovy zapis (3+c) bez uvodni 1.
     Kazde odvozene pravidlo se navic prekontroluje na nahodnych slovech (hodnota se zachova / spocita T).
  2. Prirozene kola: SYMBOLICKY pres sympy. [w](x) = [a1]([a2](...[an](x))), x = (x0..x_{D-1}) symboly;
     rozdil [l](x) - [r](x) musi mit vsechny koeficienty (i absolutni clen) >= 0, pro odstranena pravidla
     absolutni clen 1. slozky >= 1. Monotonie: vsechny prvky >= 0 (cela cisla), M[0][0] >= 1.
  3. Arkticke kola: matice slova se NEpocita nasobenim matic, ale aplikaci max-plus zobrazeni na
     jednotkove vektory e_j (sloupec po sloupci), -inf = None. Kriterium Koprowski-Waldmann:
     [a]_{11} konecne a >= 0, prvky v N u {-inf}; slabe: >= po prvcich; ostre: > po prvcich nebo oba -inf.
  4. Logika odstranovani: odstranena pravidla jsou v systemu, kazde kolo neco odstrani, nakonec nic nezbude.
Beh: nice python3 certifikaty_overeni.py   (asi 1 minuta)
"""
import json, os, re, random, sys
import sympy as sp

HERE = os.path.dirname(os.path.abspath(__file__))
P = os.path.join(HERE, "prepis_scripts")
rng = random.Random(2026)


# ---------- 1. pravidla z definice ----------
def val(word, start=1):
    v = start
    for ch in word:
        if ch == '/': v = 1
        elif ch == 'f': v = 2 * v
        elif ch == 't': v = 2 * v + 1
        elif ch in '012': v = 3 * v + int(ch)
        elif ch == '.': pass
        else: raise ValueError(ch)
    return v


def Tmap(n, d): return n // 2 if n % 2 == 0 else (3 * n + d) // 2


def binw(x, k):          # k dvojkovych cislic (f/t), nejvyssi rad vlevo
    return ''.join('t' if (x >> (k - 1 - i)) & 1 else 'f' for i in range(k))


def aux_rules():
    R = []
    for b, B in ((0, 'f'), (1, 't')):
        for c in (0, 1, 2):
            s = 3 * b + c; R.append((B + str(c), str(s // 2) + ('t' if s % 2 else 'f')))
    for c in (0, 1, 2):
        R.append(('/' + str(c), '/' + bin(3 + c)[3:].replace('0', 'f').replace('1', 't')))
    return R


def dyn_rules(d): return [('f.', '.'), ('t.', str((3 + d) // 2) + '.')]


def mod_rules(d, k):
    out = {}
    for r in range(2 ** k):
        if r % 2 == 0: out[r] = (binw(r, k) + '.', binw(r // 2, k - 1) + '.')
        else:
            q, b = divmod((3 * r + d) // 2, 2 ** (k - 1)); assert 0 <= q <= 2
            out[r] = (binw(r, k) + '.', str(q) + binw(b, k - 1) + '.')
    return out


def paper_rules(d, k, r):
    m = mod_rules(d, k)
    if r % 2 == 0:
        dyn = [m[c] for c in m if c % 2 == 0 and c != r] + [('t.', str((3 + d) // 2) + 'f.')]
    else:
        dyn = [m[c] for c in m if c % 2 == 1 and c != r] + [('f.', '.')]
    return aux_rules() + dyn


AUX = aux_rules()
print("pomocna pravidla odvozena z definice:", AUX)
# semanticka kontrola odvozenych pravidel
bad = 0
for d in (1, -1):
    allr = [(l, r, 'aux') for l, r in AUX] + [(l, r, 'dyn') for l, r in dyn_rules(d)]
    for k in (2, 3):
        allr += [(l, r, ('mod', k, c)) for c, (l, r) in mod_rules(d, k).items()]
    allr += [('t.', str((3 + d) // 2) + 'f.', 'C')]
    for _ in range(3000):
        pre = '/' + ''.join(rng.choice('ft012') for _ in range(rng.randint(0, 7)))
        suf = ''.join(rng.choice('ft012') for _ in range(rng.randint(0, 4))) + '.'
        for l, r, kind in allr:
            if kind == 'aux':
                w1, w2 = (l + suf, r + suf) if l[0] == '/' else (pre + l + suf, pre + r + suf)
                bad += val(w1) != val(w2)
            elif kind == 'dyn':
                bad += val(pre + r) != Tmap(val(pre + l), d)
            elif kind == 'C':
                bad += val(pre + r) != 3 * val(pre + l) + d
            else:
                _, k, c = kind; n = val(pre + l)
                bad += (n % 2 ** k != c) or val(pre + r) != Tmap(n, d)
print("semanticka kontrola pravidel (nahodna slova, obe znamenka): chyb =", bad)


def expected_system(fn, name):
    if fn != 'certifikaty_modk.json':
        d = 1 if 'plus' in fn else -1
        l, r = name.split('->'); full = dyn_rules(d) + AUX
        assert (l, r) in full, name
        return [x for x in full if x != (l, r)]
    style, dd, _, r, _, mod = name.split()
    d = int(dd[2:]); r = int(r); k = int(mod).bit_length() - 1
    if style == 'paper': return paper_rules(d, k, r)
    m = mod_rules(d, k)
    return AUX + [m[c] for c in m if c != r]


# ---------- 2.-4. kontrola certifikatu ----------
def parse_interp(text, kind, D):
    I = {}
    for line in text.strip().split('\n'):
        mm = re.fullmatch(r"\s*\[(.)\]\s*=\s*(.*)", line)
        a, rest = mm.group(1), mm.group(2)
        if kind == 'nat':
            mm2 = re.fullmatch(r"M\s*(\[.*\])\s*v\s*(\[.*\])", rest.strip())
            M = json.loads(mm2.group(1)); v = json.loads(mm2.group(2))
            assert len(M) == D and all(len(row) == D for row in M) and len(v) == D
            assert all(isinstance(x, int) and x >= 0 for row in M for x in row) and all(isinstance(x, int) and x >= 0 for x in v)
            I[a] = (sp.Matrix(M), sp.Matrix(v))
        else:
            rows = json.loads(rest.strip().replace("'-inf'", "null"))
            assert len(rows) == D and all(len(row) == D for row in rows)
            assert all(x is None or (isinstance(x, int) and x >= 0) for row in rows for x in row)
            I[a] = rows
    return I


def nat_round(I, D, remaining, removed):
    xs = sp.Matrix(sp.symbols(f'x0:{D}'))
    for a, (M, v) in I.items():
        assert M[0, 0] >= 1, ("monotonie", a)
    def ev(w):
        y = xs
        for a in reversed(w):
            M, v = I[a]; y = M * y + v
        return y
    for l, r in remaining:
        diff = (ev(l) - ev(r)).applyfunc(sp.expand)
        for i in range(D):
            poly = sp.Poly(diff[i], *xs)
            coeffs = [poly.coeff_monomial(x) for x in list(xs)] + [poly.coeff_monomial(1)]
            assert all(c >= 0 for c in coeffs), ("slabe", l, r, i)
            assert poly.total_degree() <= 1
        if (l, r) in removed:
            assert sp.Poly(diff[0], *xs).coeff_monomial(1) >= 1, ("ostre", l, r)


def arc_round(I, D, remaining, removed):
    for a, A in I.items():
        assert A[0][0] is not None and A[0][0] >= 0, ("[a]11", a)
    def apply(A, x):
        y = []
        for i in range(D):
            best = None
            for j in range(D):
                if A[i][j] is not None and x[j] is not None:
                    s = A[i][j] + x[j]
                    if best is None or s > best: best = s
            y.append(best)
        return y
    def matrix_of(w):
        cols = []
        for j in range(D):
            x = [0 if i == j else None for i in range(D)]
            for a in reversed(w): x = apply(I[a], x)
            cols.append(x)
        return [[cols[j][i] for j in range(D)] for i in range(D)]
    def ge(x, y): return y is None or (x is not None and x >= y)
    def gt(x, y): return y is None or (x is not None and x > y)
    for l, r in remaining:
        L, R = matrix_of(l), matrix_of(r)
        assert all(ge(L[i][j], R[i][j]) for i in range(D) for j in range(D)), ("slabe", l, r)
        if (l, r) in removed:
            assert all(gt(L[i][j], R[i][j]) for i in range(D) for j in range(D)), ("ostre", l, r)


def check_cert(cert):
    remaining = [tuple(x) for x in cert['system']]
    assert len(set(remaining)) == len(remaining)
    for st in cert['log']:
        removed = [tuple(x) for x in st['removed']]
        assert removed and all(x in remaining for x in removed)
        I = parse_interp(st['interp'], st['kind'], st['D'])
        letters = set(''.join(l + r for l, r in remaining))
        assert letters <= set(I), ("chybi pismeno", letters - set(I))
        (nat_round if st['kind'] == 'nat' else arc_round)(I, st['D'], remaining, removed)
        remaining = [x for x in remaining if x not in removed]
    assert not remaining, ("zbyla pravidla", remaining)


files = ['certifikaty_plus.json', 'certifikaty_minus.json', 'certifikaty_modk.json']
# nove certifikaty z tohoto overeni (kdyz existuji): T bez pravidla, resp. zbytkova trida
extra = [os.path.join(HERE, x) for x in ('certifikat_asymetrie_overeni.json', 'certifikat_modk_overeni.json')
         if os.path.exists(os.path.join(HERE, x))]
ok_all = 0; n_all = 0
for fn in files + extra:
    path = fn if os.path.isabs(fn) else os.path.join(P, fn)
    for name, cert in json.load(open(path)).items():
        n_all += 1
        if fn.endswith('certifikat_asymetrie_overeni.json'):
            d = int(name.split()[0]); l, r = name.split()[2].split('->')
            want = [x for x in dyn_rules(d) + AUX if x != (l, r)]
        elif fn.endswith('certifikat_modk_overeni.json'):
            want = expected_system('certifikaty_modk.json', name)
        else:
            want = expected_system(fn, name)
        same = sorted(map(tuple, cert['system'])) == sorted(want) and len(cert['system']) == len(want)
        try:
            check_cert(cert); verdict = "PLATNY"
        except AssertionError as e:
            verdict = f"NEPLATNY {e}"
        ok_all += same and verdict == "PLATNY"
        rounds = [(s['kind'], s['D']) for s in cert['log']]
        print(f"{os.path.basename(fn)}: {name}: system = ocekavany: {same}; certifikat {verdict}; kola {rounds}")
print(f"celkem {ok_all}/{n_all} certifikatu: spravny system a platny certifikat")

# kontrola, ze overovac neprijme nesmysl: cilene pokazeni (oslabene ostre pravidlo, chybejici kolo, obracene pravidlo)
c = json.load(open(os.path.join(P, 'certifikaty_plus.json')))['t.->2.']
import copy
tests = []
b1 = copy.deepcopy(c); b1['log'][2]['interp'] = b1['log'][2]['interp'].replace('[1] = M [[1]] v [2]', '[1] = M [[1]] v [1]'); tests.append(('t1 uz neni ostre', b1))
b2 = copy.deepcopy(c); del b2['log'][1]; tests.append(('vynechane kolo', b2))
b3 = copy.deepcopy(c); b3['system'] = [list(x) if x != ['f.', '.'] else ['.', 'f.'] for x in b3['system']]
for st in b3['log']: st['removed'] = [['.', 'f.'] if x == ['f.', '.'] else x for x in st['removed']]
tests.append(('obracene pravidlo f.->.', b3))
b4 = copy.deepcopy(c); b4['log'][0]['interp'] = b4['log'][0]['interp'].replace('[/] = M [[1]] v [0]', '[/] = M [[0]] v [0]'); tests.append(('M00 = 0 (nemonotonni)', b4))
for name, b in tests:
    try: check_cert(b); print("POKAZENY CERTIFIKAT PRIJAT (chyba overovace):", name)
    except AssertionError as e: print("pokazeny certifikat odmitnut:", name, "->", e)
