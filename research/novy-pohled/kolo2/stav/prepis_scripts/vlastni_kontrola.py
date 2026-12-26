"""Treti, na obou predchozich nezavisla kontrola certifikatu ukonceni (kolo 2, slozka stav).

Proc: matrix_prover.verify_nat_log a overeni_certifikatu.py psal tentyz autor. Tady je jina implementace:
  * prirozene interpretace jako ROZSIRENE (D+1)x(D+1) matice [[M, v], [0, 1]] (ne skladani afinnich map),
    porovnani podle Endrullis-Waldmann-Zantema: rozdil [l]-[r] nezaporny v radcich 0..D-1,
    ostre: prvek (0, D) (absolutni clen 1. slozky) aspon 1; monotonie: M_a[0][0] >= 1, vse >= 0;
  * arkticke interpretace s float('-inf') misto None, max-plus soucin napsany znovu,
    ostre ">>": x > y nebo x = y = -inf; [a]_{11} konecne a >= 0, prvky v N u {-inf}.
  * logika odstranovani pravidel: kazde kolo slabe pro vsechna zbyvajici, ostre pro odstranena,
    na konci nesmi zbyt zadne pravidlo.
Navic: nahodne pokazene certifikaty se posoudi obema overovaci (bez empirickeho testu) a porovna se verdikt.
Beh: nice python3 vlastni_kontrola.py   (par sekund)
"""
import json, os, re, ast, random, copy, sys

HERE = os.path.dirname(os.path.abspath(__file__))
NINF = float('-inf')


def parse(step):
    """vrati slovnik pismeno -> data; parser psany znovu (regularni vyraz na cely radek)"""
    D = step['D']; out = {}
    for line in step['interp'].strip().splitlines():
        line = line.strip()
        a = line[1]; assert line[0] == '[' and line[2] == ']'
        rest = line[line.index('=') + 1:].strip()
        if step['kind'] == 'nat':
            Mtxt, vtxt = rest[1:].split(' v ')          # "M [[..]] v [..]"
            M = ast.literal_eval(Mtxt.strip()); v = ast.literal_eval(vtxt.strip())
            assert len(M) == D and all(len(r) == D for r in M) and len(v) == D
            aug = [list(M[i]) + [v[i]] for i in range(D)] + [[0] * D + [1]]
            out[a] = aug
        else:
            rows = ast.literal_eval(rest.replace("'-inf'", "None"))
            assert len(rows) == D and all(len(r) == D for r in rows)
            out[a] = [[NINF if x is None else x for x in r] for r in rows]
    return out


def mul(A, B):
    n, m, p = len(A), len(B), len(B[0])
    return [[sum(A[i][k] * B[k][j] for k in range(m)) for j in range(p)] for i in range(n)]


def amul(A, B):
    n = len(A)
    return [[max(A[i][k] + B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
    # pozn.: -inf + x = -inf a max(-inf, ...) funguje v Pythonu primo


def word(I, w, kind, D):
    if kind == 'nat':
        X = [[int(i == j) for j in range(D + 1)] for i in range(D + 1)]
        for a in w: X = mul(X, I[a])
    else:
        X = [[0 if i == j else NINF for j in range(D)] for i in range(D)]
        for a in w: X = amul(X, I[a])
    return X


def check_round(step, remaining, removed):
    D, kind = step['D'], step['kind']; I = parse(step)
    letters = set(''.join(l + r for l, r in remaining))
    assert letters <= set(I), ("chybi interpretace pismene", letters - set(I))
    for a in letters:
        X = I[a]
        if kind == 'nat':
            assert all(x >= 0 for row in X for x in row) and X[0][0] >= 1, ("monotonie", a)
            assert X[D] == [0] * D + [1]
        else:
            assert X[0][0] != NINF and X[0][0] >= 0, ("[a]11", a)
            assert all(x == NINF or (x >= 0 and x == int(x)) for row in X for x in row)
    for l, r in remaining:
        L, R = word(I, l, kind, D), word(I, r, kind, D)
        if kind == 'nat':
            ok = all(L[i][j] >= R[i][j] for i in range(D) for j in range(D + 1))
            strict = ok and L[0][D] > R[0][D]
        else:
            ok = all(L[i][j] >= R[i][j] for i in range(D) for j in range(D))   # -inf >= -inf je True
            strict = all(L[i][j] > R[i][j] or (L[i][j] == NINF and R[i][j] == NINF)
                         for i in range(D) for j in range(D))
        assert ok, ("slabe", l, r)
        if [l, r] in removed or (l, r) in removed: assert strict, ("ostre", l, r)


def check(cert):
    remaining = [tuple(x) for x in cert['system']]
    for step in cert['log']:
        removed = [tuple(x) for x in step['removed']]
        assert removed and all(x in remaining for x in removed), "odstranuje neexistujici pravidlo"
        check_round(step, remaining, removed)
        remaining = [x for x in remaining if x not in removed]
    assert not remaining, ("zbyla", remaining)
    return True


if __name__ == '__main__':
    certs = {}
    for fn in ('certifikaty_plus.json', 'certifikaty_minus.json', 'certifikaty_modk.json'):
        for k, v in json.load(open(os.path.join(HERE, fn))).items():
            if v['ok']: certs[fn + ': ' + k] = v
    for name, c in certs.items():
        try:
            check(c); print(f"{name}: PLATNY (vlastni kontrola)")
        except AssertionError as e:
            print(f"{name}: NEPLATNY {e}")
    # porovnani s overeni_certifikatu.py na pokazenych certifikatech (bez empirickeho testu)
    sys.path.insert(0, HERE)
    import overeni_certifikatu as OC
    OC.empirical = lambda *a, **k: None
    rng = random.Random(11); agree = disagree = total = rejected = 0
    for name, c in certs.items():
        for trial in range(60):
            bad = copy.deepcopy(c); mode = rng.choice(['num', 'num', 'drop', 'swap'])
            if mode == 'num':
                st = rng.choice(bad['log'])
                nums = [(m.start(), m.end()) for m in re.finditer(r"\d+", st['interp'])]
                a, b = rng.choice(nums); old = int(st['interp'][a:b])
                new = old - 1 if old > 0 and rng.random() < 0.5 else old + 1
                st['interp'] = st['interp'][:a] + str(new) + st['interp'][b:]
            elif mode == 'drop':
                if len(bad['log']) < 2: continue
                del bad['log'][rng.randrange(len(bad['log']))]
            else:   # prohodime levou a pravou stranu jednoho pravidla (obraceny smer musi selhat)
                i = rng.randrange(len(bad['system'])); l, r = bad['system'][i]
                bad['system'][i] = [r, l]
                for st in bad['log']:
                    st['removed'] = [[r, l] if x == [l, r] else x for x in st['removed']]
            total += 1
            try: check(bad); mine = True
            except (AssertionError, KeyError, ValueError, IndexError): mine = False
            try: OC.check_certificate(bad['system'], bad['log']); theirs = True
            except (AssertionError, KeyError, ValueError, IndexError): theirs = False
            rejected += (not mine)
            if mine == theirs: agree += 1
            else:
                disagree += 1; print("NESHODA:", name, mode, "vlastni:", mine, "overeni_certifikatu:", theirs)
    print(f"pokazene certifikaty: {total}, vlastni kontrola odmitla {rejected}, "
          f"shoda obou overovacu {agree}/{total}, neshod {disagree}")
