#!/usr/bin/env python3
"""Phase 5.47 cost model: SMJ variants K / C' against Join3, with constants MEASURED ON ONE MACHINE (this container,
logs/ + ledger.jsonl).  HEURISTIC extrapolation (counts from results/phase5.45/bench.json).  Standard library only.
    python3 results/phase5.47/model.py        -> prints a table, writes model_out.json
Join3 anchors: N = 325 and N = 845 measured completely here (sequential, pinned); N = 1371 only the Phase 5.42 figure from another runner,
scaled by the ratio of the two N = 845 measurements (this machine / Phase 5.42 runner = 0.805)."""
import json, re, os, math
H = os.path.dirname(os.path.abspath(__file__))
led = {}
for l in open(os.path.join(H, 'ledger.jsonl')):
    r = json.loads(l); led[r['label']] = r
def kernel(label):   # cumulative 'type checking' of the profiler summary, seconds
    t = open(os.path.join(H, 'logs', label + '.log')).read()
    m = re.search(r'^\s+type checking ([\d.]+)(ms|s)$', t, re.M); return float(m.group(1)) * (1e-3 if m.group(2) == 'ms' else 1)
cpu = lambda lab: led[lab]['user_s'] + led[lab]['sys_s']
# ---- Join3 anchors (CPU seconds, this machine)
j325 = sum(cpu(k) for k in led if k.startswith('join3_325_r1_'))
ydata845 = sum(cpu(k) for k in led if k.startswith('join3_845_r1_') and not re.search(r'_C\d+$', k))
# N = 845: complete (Data, Y0-Y8, YAll, C0-C31, All; the last 30 chunks + All were run in a second step, same settings)
j845_all = sum(cpu(k) for k in led if k.startswith('join3_845_r1_'))
j845 = (j845_all,) * 3
J1371_CI = 9297.0     # Phase 5.42: sum of 100 module times on another runner (not measured here)
# ---- measurements.json gives the kernel seconds of every run
meas = {r['label']: r for r in json.load(open(os.path.join(H, 'measurements.json')))}
kern = lambda lab: meas[lab]['kernel_s']
kj325 = sum(kern(k) for k in meas if k.startswith('join3_325_r1_'))
kj845 = (sum(kern(k) for k in meas if k.startswith('join3_845_r1_')),) * 3
# ---- SMJ constants (seconds per item, this machine).  Kernel basis = profiler "type checking"; CPU basis = user+sys of the whole
# process minus 0.45 s (start-up + import + preamble; measured: imp_base 0.24 s CPU, packed files 0.27-0.42 s elaboration).
BASE = 0.45
sort_lo = (kernel('smj46_sort_10000_b') - kernel('exp_gen_30000_a') / 3) / (1e4 * 14)
sort_hi = max(kernel('smj46_sort_10000_a') / (1e4 * 14), kernel('exp_sort_30000_a') / (3e4 * 15))
# Phase 5.46 review: mcnt on genD 2 n / genD 3 n at n = 10^4 does 16,666 iterations, consumes 20,000 elements, has 3,334 equal pairs.
# Phase 5.45's `merge_steps` counts CONSUMED ELEMENTS, `raw_pairs` the EMITTED pairs (before the K > k0 filter); `pairs` the range-tested ones.
# So the merge term is per consumed element (kernel time / 20,000), not per iteration; emitting a pair is not measured separately and is
# charged at the same per-element constant (assumption, small: raw_pairs is 28 % of merge_steps at N = 845).
CONSUMED_10K, ITER_10K = 20000, 16666
merge_lo = min(kernel('smj46_merge_10000_a'), kernel('smj46_merge_10000_b')) / CONSUMED_10K   # per consumed element, Nat keys (CPU within 0.14 s of kernel)
merge_iter_lo = min(kernel('smj46_merge_10000_a'), kernel('smj46_merge_10000_b')) / ITER_10K  # the earlier (Phase 5.47 draft) constant, kept for the comparison
merge_hi = 105e-6                                                                          # tuple keys: assumption (sort constant)
val_k = kernel('exp_pk2p_9016_a') / 9016                       # packed + decode, kernel
val_c = (cpu('exp_pk2p_9016_a') - BASE) / 9016                  # same, CPU
rng_k = kernel('exp_pack9p_spaced_9000_a') / 9000               # N = 325, packed, kernel
rng_c = (cpu('exp_pack9p_spaced_9000_a') - BASE) / 9000
rng845 = kernel('smj46_range_845_1000_a') / kernel('smj46_range_325_1000_a')   # N = 845 / N = 325 per pair, same 1,000-pair files
GROW = 1.6    # allowance for per-item growth beyond the measured sizes (CI saw 1.7x for validation 1k -> 9k; here none)
bench = {(r['N'], r['wext']): r for r in json.load(open(os.path.join(H, '..', 'phase5.45', 'bench.json')))}
FILE = 0.7    # CPU s per certificate file (start-up, import, preamble); entries per file <= 9,000 (memory ~117 KB per entry)
out = {'join3_cpu': dict(N325=j325, N845=j845, N1371_other_runner=J1371_CI), 'join3_kernel': dict(N325=kj325, N845=kj845),
       'const': dict(sort_per_elem_level=(sort_lo, sort_hi), merge_per_consumed_element=(merge_lo, merge_hi), merge_per_iteration_old=merge_iter_lo, valid_kernel=val_k, valid_cpu=val_c,
                     range325_kernel=rng_k, range325_cpu=rng_c, range845_over_325=rng845, per_file_cpu=FILE), 'rows': []}
def smj(N, basis):
    b = bench[(N, 0)]; E = b['F'] + 2 * b['Q']; lev = math.ceil(math.log2(E)); mg = b['merge_steps'] + b['raw_pairs']; pairs = b['pairs']
    v, r = (val_k, rng_k) if basis == 'kernel' else (val_c, rng_c)
    f = 1 if N == 325 else rng845 if N == 845 else rng845 * 1.4          # N = 1,371 per pair: 1.4x the N = 845 factor (Phase 5.46: 0.72 vs 0.68 ms; generous)
    nfiles = math.ceil((E + b['raw_pairs']) / 9000) if basis == 'cpu' else 0
    C = [E * v + mg * merge_lo + pairs * r * f + nfiles * FILE, E * v * GROW + mg * merge_hi + pairs * r * f * GROW + nfiles * FILE]
    K = [E * lev * sort_lo + mg * merge_lo + pairs * r * f, E * lev * sort_hi + mg * merge_hi + pairs * r * f * GROW]
    return dict(E=E, levels=lev, Cprime=C, K=K, sort_alone=[E * lev * sort_lo, E * lev * sort_hi], nfiles=nfiles)
def rowfor(N):
    d = dict(N=N, kernel_basis=smj(N, 'kernel'), cpu_basis=smj(N, 'cpu'))
    jc = (j325,) * 3 if N == 325 else j845 if N == 845 else (J1371_CI * j845_all / 1689.0,) * 3   # N = 1,371: Phase 5.42 figure scaled by (N = 845 here / N = 845 there)
    jk = (kj325,) * 3 if N == 325 else kj845 if N == 845 else None
    d['join3_cpu'], d['join3_kernel'] = jc, jk
    for basis, J in (('cpu_basis', jc), ('kernel_basis', jk)):
        if J is None: continue
        C = d[basis]['Cprime']; d[basis]['ratio_mid'] = [J[1] / C[1], J[1] / C[0]]; d[basis]['ratio_full'] = [J[0] / C[1], J[2] / C[0]]
        d[basis]['ratio_mid_K'] = [J[1] / d[basis]['K'][1], J[1] / d[basis]['K'][0]]
    out['rows'].append(d)
for N in (325, 845, 1371): rowfor(N)
json.dump(out, open(os.path.join(H, 'model_out.json'), 'w'), indent=1)
print('Join3 CPU s: N325 %.0f | N845 %.0f (complete) | N1371 (Phase 5.42 figure %.0f, scaled by %.3f)' % (j325, j845_all, J1371_CI, j845_all / 1689.0))
print('Join3 kernel s: N325 %.0f | N845 %.0f' % (kj325, kj845[0]))
print('constants:', {k: (tuple(round(x, 6) for x in v) if isinstance(v, tuple) else round(v, 6)) for k, v in out['const'].items()})
for d in out['rows']:
    for basis in ('kernel_basis', 'cpu_basis'):
        x = d[basis]
        print(d['N'], basis, "C' %.0f-%.0f s" % tuple(x['Cprime']), '| K %.0f-%.0f s' % tuple(x['K']),
              '| Join3/C\' mid %s full %s' % ([round(t, 2) for t in x.get('ratio_mid', [])], [round(t, 2) for t in x.get('ratio_full', [])]))
