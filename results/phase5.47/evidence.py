"""Evidence rules for Phase 5.47 measurements (used by collect.py, verify.py and tests/test_phase547.py).
A record is one run of tm.py.  kind 'setup' (cache download, base build, generator) is not a Lean benchmark; every other record is a Lean
benchmark run and must have: unique label, an integer rc, wall/user/sys/maxrss, a log with a profiler summary (kernel time), no error lines;
and, if it proves a theorem (labels smj46_* and exp_*), at least one axioms line.  Join3 modules print no axioms line (no `#print axioms`)."""
import os, re
SETUP = {'lake_exe_cache_get', 'build_Join3', 'gen_J325'}
J325 = ['Data', 'Y0', 'YAll', 'C0', 'C1', 'C2', 'C3', 'All']
J845 = ['Data'] + ['Y%d' % i for i in range(9)] + ['YAll'] + ['C%d' % i for i in range(32)] + ['All']
SMJ46 = ['gen_10000_a', 'imp_base_a', 'merge_10000_a', 'merge_10000_b', 'range_325_1000_a', 'range_325_1000_b', 'range_325_9000_a', 'range_325_9000_b',
         'range_845_1000_a', 'sort_10000_a', 'sort_10000_b', 'sort_1000_a', 'sort_1000_b', 'vP_1078_W845_a', 'vP_1078_W845_b']
def kind(label): return 'setup' if label in SETUP else 'lean'
def has_theorem(label): return label.startswith(('smj46_', 'exp_')) and label != 'smj46_imp_base_a'
def expected_labels(exp_dir):
    L = ['join3_325_r1_' + m for m in J325] + ['join3_845_r1_' + m for m in J845] + ['smj46_' + m for m in SMJ46]
    if exp_dir and os.path.isdir(exp_dir):
        L += ['exp_' + f[2:-5] + '_a' for f in sorted(os.listdir(exp_dir)) if f.endswith('.lean')]   # R_/V_/S_ prefix
    return L
def check(records, exp_dir=None, expected=True):
    """-> list of problems (empty = evidence complete)."""
    P, seen = [], {}
    for r in records:
        l = r.get('label'); seen[l] = seen.get(l, 0) + 1
    P += ['duplicate label %s' % l for l, n in seen.items() if n > 1]
    for r in records:
        l = r.get('label', '?')
        if not isinstance(r.get('rc'), int): P.append('%s: missing return code' % l); continue
        if r['rc'] != 0: P.append('%s: rc %s' % (l, r['rc']))
        if kind(l) == 'setup': continue
        if r.get('log_missing'): P.append('%s: log missing' % l); continue
        if not r.get('profile_s'): P.append('%s: no profiler summary' % l)
        if r.get('kernel_s') is None: P.append('%s: no kernel time' % l)
        if r.get('error_lines', 0): P.append('%s: error lines in log' % l)
        for k in ('wall_s', 'user_s', 'sys_s', 'maxrss_kb'):
            if not isinstance(r.get(k), (int, float)): P.append('%s: missing %s' % (l, k))
        ax = r.get('axioms') or []
        if has_theorem(l) and not ax: P.append('%s: no axioms line for a benchmark theorem' % l)
        for a in ax:
            if not (a == 'does not depend on any axioms' or re.fullmatch(r'depends on axioms: \[(propext)?\]', a)): P.append('%s: axioms %s' % (l, a))
    if expected:
        P += ['missing expected run %s' % l for l in expected_labels(exp_dir) if l not in seen]
    return P
