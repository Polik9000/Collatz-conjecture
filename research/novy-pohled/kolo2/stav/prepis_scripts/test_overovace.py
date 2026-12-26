"""Kontrola, ze overeni_certifikatu.py umi certifikat i ODMITNOUT (jinak by 'PLATNY' nic neznamenalo).
Bere platne certifikaty a kazdy nahodne pokazi (zmeni jedno cislo, vynecha kolo, prohodi pravidlo)."""
import json, random, copy, re, os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
from overeni_certifikatu import check_certificate
rng = random.Random(3)
data = {}
for fn in ("certifikaty_plus.json", "certifikaty_minus.json", "certifikaty_modk.json"):
    p = os.path.join(HERE, fn)
    if os.path.exists(p): data.update({fn + ":" + k: v for k, v in json.load(open(p)).items() if v['ok']})
caught = total = 0
for name, c in data.items():
    assert check_certificate(c['system'], c['log'])
    for trial in range(40):
        bad = copy.deepcopy(c)
        mode = rng.choice(["num", "drop", "sys"])
        if mode == "num":
            st = rng.choice(bad['log'])
            nums = [(m.start(), m.end()) for m in re.finditer(r"\d+", st['interp'])]
            a, b = rng.choice(nums); old = int(st['interp'][a:b])
            new = old - 1 if old > 0 and rng.random() < 0.5 else old + 1
            st['interp'] = st['interp'][:a] + str(new) + st['interp'][b:]
        elif mode == "drop":
            if len(bad['log']) < 2: continue
            del bad['log'][rng.randrange(len(bad['log']))]
        else:   # pridame do systemu pravidlo l -> l r (prodlouzeni), ktere certifikat nepokryva
            l, r = rng.choice(bad['system']); bad['system'] = bad['system'] + [[l, r + r[-1]]]
        total += 1
        try:
            check_certificate(bad['system'], bad['log']); ok = True
        except (AssertionError, KeyError):
            ok = False
        # zmena cisla muze certifikat nechat platnym (napr. zvyseni nepouzite vahy) -- to neni chyba
        if not ok: caught += 1
print(f"pokazenych certifikatu: {total}, odmitnuto: {caught}")
# jeden cileny priklad: pravidlo f0->0f v kole 3 certifikatu 't.->2.' (d=+1) prestane ostre klesat
c = copy.deepcopy(data["certifikaty_plus.json:t.->2."])
c['log'][2]['interp'] = c['log'][2]['interp'].replace("[0] = M [[1]] v [1]", "[0] = M [[1]] v [0]")
try:
    check_certificate(c['system'], c['log']); print("cileny test: NEODHALENO (chyba overovace!)")
except AssertionError as e:
    print("cileny test: odhaleno", e)
