#!/usr/bin/env python3
"""collect.py : logs/*.log + ledger.jsonl -> measurements.json (machine-readable evidence, one record per run).
Per run: wall/user/sys/maxrss (tm.py), profiler categories (cumulative block), kernel time ('type checking'), axioms line,
number of error lines, and for theorems the Lean theorem status.  Raw logs are not committed (33 MB); logs_tail/ keeps the last
40 lines of each log."""
import json, os, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import evidence
H = os.path.dirname(os.path.abspath(__file__))
UNIT = {'ms': 1e-3, 's': 1.0}
def prof(text):
    d, on = {}, False
    for l in text.splitlines():
        if 'cumulative profiling times' in l: on = True; continue
        m = on and re.match(r'\s+([\w\.\- ]+?) ([\d\.]+)(ms|s)$', l.rstrip())
        if m: d[m.group(1)] = float(m.group(2)) * UNIT[m.group(3)]
    return d
rows = []
os.makedirs(os.path.join(H, 'logs_tail'), exist_ok=True)
for l in open(os.path.join(H, 'ledger.jsonl')):
    r = json.loads(l); p = os.path.join(H, 'logs', r['label'] + '.log')
    r['kind'] = evidence.kind(r['label'])
    if not os.path.exists(p) and r['kind'] != 'setup': r['log_missing'] = True
    if os.path.exists(p):
        t = open(p, errors='replace').read(); r['profile_s'] = prof(t)
        r['kernel_s'] = r['profile_s'].get('type checking')
        r['axioms'] = re.findall(r"'[\w\.]+' (does not depend on any axioms|depends on axioms: \[[^\]]*\])", t)
        r['error_lines'] = len(re.findall(r'(^|:)\s*error', t, re.M))
        open(os.path.join(H, 'logs_tail', r['label'] + '.txt'), 'w').write('\n'.join(t.splitlines()[-40:]) + '\n')
    rows.append(r)
json.dump(rows, open(os.path.join(H, 'measurements.json'), 'w'), indent=1)
probs = evidence.check(rows, os.path.join(H, 'exp_range'))
print(len(rows), 'records;', len(probs), 'evidence problems')
for x in probs: print('  PROBLEM', x)
sys.exit(1 if probs else 0)
