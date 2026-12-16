#!/usr/bin/env python3
"""Phase 5.47 verification (no Lean needed): 1 evidence (measurements.json: every run rc 0, no error lines, axioms only propext/none,
negative controls compiled as `= false`), 2 regeneration (gen_range_exp.py / gen_valid_exp.py / gen_sort_exp.py outputs are byte-identical to
the committed exp_range files), 3 forbidden constructs absent from every Lean file, 4 Python mirrors (packed decode round trip, brev32 = rev, corrupted
certificate changes the checksum), 5 model.py reproduces model_out.json.   python3 results/phase5.47/verify.py [--quick]"""
import json, os, re, sys, subprocess, hashlib, random
H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, H); sys.path.insert(0, os.path.join(H, '..', 'phase5.46'))
quick = '--quick' in sys.argv; bad = []
def check(c, msg):
    print(('ok   ' if c else 'FAIL ') + msg); (not c) and bad.append(msg)
M = json.load(open(os.path.join(H, 'measurements.json'))); by = {r['label']: r for r in M}
check(all(r.get('rc', 0) == 0 for r in M), 'all %d recorded runs have rc 0' % len(M))
check(all(r.get('error_lines', 0) == 0 for r in M), 'no error lines in any log')
ax = [a for r in M for a in r.get('axioms', [])]
check(all(a == 'does not depend on any axioms' or re.fullmatch(r'depends on axioms: \[(propext)?\]', a) for a in ax), 'axioms: none or propext only (%d lines)' % len(ax))
for lab in ('exp_pack9_neg_spaced_9000_a', 'exp_pk2neg_9016_a', 'exp_vT2neg_1078_a', 'exp_vT2neg_9016_a', 'exp_pack9pneg_spaced_9000_a', 'exp_pk2pneg_9016_a'):
    src = {'exp_pack9_neg_spaced_9000_a': 'R_pack9_neg_spaced_9000', 'exp_pk2neg_9016_a': 'V_pk2neg_9016', 'exp_vT2neg_1078_a': 'V_vT2neg_1078', 'exp_vT2neg_9016_a': 'V_vT2neg_9016', 'exp_pack9pneg_spaced_9000_a': 'R_pack9pneg_spaced_9000', 'exp_pk2pneg_9016_a': 'V_pk2pneg_9016'}[lab]
    t = open(os.path.join(H, 'exp_range', src + '.lean')).read()
    check(lab in by and re.search(r'theorem \w+ : .* = false := by', t) is not None, 'negative control %s: theorem is `= false` and the run compiled (rc 0)' % lab)
# forbidden constructs (same list as lean-dev.yml)
FORB = re.compile(r'\bsorry\b|native_decide|ofReduceBool|implemented_by|^\s*(private\s+|noncomputable\s+)?axiom\b|\bunsafe\b|\bextern\b|skipKernelTC|\brun_cmd\b|\baddDecl', re.M)
fs = [f for f in os.listdir(os.path.join(H, 'exp_range')) if f.endswith('.lean')]
check(all(not FORB.search(open(os.path.join(H, 'exp_range', f)).read()) for f in fs), 'no forbidden construct in %d Lean files' % len(fs))
# packed decode / brev / corruption (Python mirrors)
import gen_bench as G
random.seed(1)
for w in range(1, 33):
    x = random.getrandbits(w)
    b32 = int(format(x, '032b')[::-1], 2)
    assert (b32 >> (32 - w)) == G.rev(x, w), w
check(True, 'brev32 >> (32-w) == rev(x, w) for w = 1..32 (Python mirror of revB)')
xs = [(random.randrange(512), random.randrange(512), random.randrange(512), random.randrange(512)) for _ in range(200)]
code = 0
for i, x in enumerate(xs): code |= (x[0] | x[1] << 9 | x[2] << 18 | x[3] << 27) << (36 * i)
dec = [((code >> 36 * i) & 511, (code >> (36 * i + 9)) & 511, (code >> (36 * i + 18)) & 511, (code >> (36 * i + 27)) & 511) for i in range(200)]
check(dec == xs, 'packed 4x9-bit certificate round trip (200 random pairs)')
bad_code = code ^ (1 << (36 * 77 + 27)); dec2 = [((bad_code >> 36 * i) & 511, (bad_code >> (36 * i + 9)) & 511, (bad_code >> (36 * i + 18)) & 511, (bad_code >> (36 * i + 27)) & 511) for i in range(200)]
check(G.mirror_rloop(lambda x: True, xs) != G.mirror_rloop(lambda x: True, dec2), 'one flipped bit changes the checksum (negative control is sound)')
if not quick:
    ed = os.path.join(H, 'exp_range')
    sha = lambda: {f: hashlib.sha256(open(os.path.join(ed, f), 'rb').read()).hexdigest() for f in sorted(os.listdir(ed)) if f.endswith('.lean')}
    before = sha()
    for cmd in (['gen_range_exp.py', 'ALL'], ['gen_valid_exp.py'], ['gen_sort_exp.py']):
        subprocess.run([sys.executable, os.path.join(H, cmd[0])] + cmd[1:], capture_output=True, check=True)
    check(before == sha(), 'regenerating all %d Lean files from the generators gives byte-identical files' % len(before))
    old = open(os.path.join(H, 'model_out.json')).read()
    subprocess.run([sys.executable, os.path.join(H, 'model.py')], capture_output=True, check=True)
    check(open(os.path.join(H, 'model_out.json')).read() == old, 'model.py reproduces model_out.json')
print('FAILED: %s' % bad if bad else 'ALL CHECKS PASSED'); sys.exit(1 if bad else 0)
