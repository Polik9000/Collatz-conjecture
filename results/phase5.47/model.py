#!/usr/bin/env python3
"""Phase 5.47 cost model: SMJ variants K / C' against Join3, with constants MEASURED ON ONE MACHINE (this container,
logs/ + ledger.jsonl).  HEURISTIC extrapolation (counts from results/phase5.45/bench.json).  Standard library only.
    python3 results/phase5.47/model.py        -> prints a table, writes model_out.json
Join3 anchors: N = 325 measured completely here (sequential, pinned, 8 modules); N = 845 measured here as Data + Y0-Y8 + YAll
+ 2 of 32 chunks (C0, C15) -> estimate with a range from the two chunks; N = 1371 only the Phase 5.42 figure from another runner."""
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
c0, c15 = cpu('join3_845_r1_C0'), cpu('join3_845_r1_C15')
j845 = (ydata845 + 32 * min(c0, c15), ydata845 + 32 * (c0 + c15) / 2, ydata845 + 32 * max(c0, c15))
J1371_CI = 9297.0     # Phase 5.42: sum of 100 module times on another runner (not measured here)
# ---- SMJ constants (seconds per item, this machine)
sort_lo = (kernel('smj46_sort_10000_b') - kernel('exp_gen_30000_a') / 3) / (1e4 * 14)   # run b, gen(1e4) ~ gen(3e4)/3
sort_hi = max((kernel('smj46_sort_10000_a')) / (1e4 * 14), kernel('exp_sort_30000_a') / (3e4 * 15))
sort_30k = (kernel('exp_sort_30000_a') - kernel('exp_gen_30000_a')) / (3e4 * 15)
merge_lo = kernel('smj46_merge_10000_a') / 16666 if True else 0
merge_lo = min(kernel('smj46_merge_10000_a'), kernel('smj46_merge_10000_b')) / 16666   # per iteration (Nat keys)
valid_vP = kernel('smj46_vP_1078_W845_a') / 1078
valid_T2_1078, valid_T2_9016 = kernel('exp_vT2_1078_a') / 1078, kernel('exp_pk2_9016_a') / 9016   # vT2 literal / packed+decode
range_chunk = kernel('exp_chunk9_spaced_9000_a') / 9000          # N = 325, 9 x 1000, literal list
range_845 = kernel('smj46_range_845_1000_a') / 1000
bench = {(r['N'], r['wext']): r for r in json.load(open(os.path.join(H, '..', 'phase5.45', 'bench.json')))}
tok_ms = 1.2e-3
out = {'join3_N325_cpu': j325, 'join3_N845_cpu_est(min,mid,max)': j845, 'join3_N1371_CI': J1371_CI,
       'const': dict(sort_per_elem_level=(sort_lo, sort_hi), sort_30000=sort_30k, merge_per_iter=merge_lo, valid_vP_per_entry=valid_vP,
                     valid_T2_literal_1078=valid_T2_1078, valid_T2_packed_9016=valid_T2_9016, range_per_pair_325_chunked=range_chunk,
                     range_per_pair_845=range_845), 'rows': []}
def row(N, join3, shared):
    b = bench[(N, 0)]; E = b['F'] + 2 * b['Q']; lev = math.ceil(math.log2(E))
    mg = b['merge_steps'] + b['raw_pairs']; pairs = b['pairs']
    rng = (range_chunk * (1 if N == 325 else 1.5), range_845 * (1 if N == 845 else 1.4)) if N != 325 else (range_chunk, range_chunk * 1.2)
    dec_pair = 0.2e-3
    K = [E * lev * sort_lo + E * 0.03e-3 + mg * merge_lo + pairs * rng[0], E * lev * sort_hi + E * 0.07e-3 + mg * 105e-6 + pairs * rng[1]]
    C = [E * valid_T2_9016 + mg * merge_lo + pairs * (rng[0] + dec_pair), E * 0.8e-3 + mg * 105e-6 + pairs * (rng[1] + dec_pair)]
    C = [C[0] + shared, C[1] + shared]; K = [K[0] + shared, K[1] + shared]
    d = dict(N=N, E=E, levels=lev, merge_steps_plus_raw=mg, pairs=pairs, K_total=K, Cprime_total=C, join3=join3,
             ratio_join3_over_K=[join3[0] / K[1], join3[2] / K[0]] if isinstance(join3, tuple) else [join3 / K[1], join3 / K[0]],
             ratio_join3_over_Cprime=[join3[0] / C[1], join3[2] / C[0]] if isinstance(join3, tuple) else [join3 / C[1], join3 / C[0]],
             ratio_join3_over_Cprime_mid=(join3[1] / C[1], join3[1] / C[0]) if isinstance(join3, tuple) else None,
             sort_alone=[E * lev * sort_lo, E * lev * sort_hi], mem_GB_kernel_sort=E * 176e3 / 1e9)
    out['rows'].append(d)
row(325, (j325, j325, j325), ydata845 * 0 + 0.0 + 8.0)          # shared: Y/Data analogue measured in the Join3 N=325 run (~8 s)
row(845, j845, ydata845 + bench[(845, 0)]['tok'] * tok_ms)
row(1371, (J1371_CI, J1371_CI, J1371_CI), ydata845 * (1371 / 845) ** 3 + bench[(1371, 0)]['tok'] * tok_ms)
json.dump(out, open(os.path.join(H, 'model_out.json'), 'w'), indent=1)
print('constants (s):', {k: (tuple(round(x, 6) for x in v) if isinstance(v, tuple) else round(v, 6)) for k, v in out['const'].items()})
print('Join3 CPU s: N325 %.0f | N845 est %.0f / %.0f / %.0f | N1371 (CI, other runner) %.0f' % (j325, *j845, J1371_CI))
for d in out['rows']:
    print(d['N'], 'E=%d lev=%d' % (d['E'], d['levels']), 'K %.0f-%.0f s' % tuple(d['K_total']), '(sort alone %.0f-%.0f s, kernel sort memory %.0f GB)' % (*d['sort_alone'], d['mem_GB_kernel_sort']),
          "| C' %.0f-%.0f s" % tuple(d['Cprime_total']), '| Join3/K %.2f-%.2f' % tuple(d['ratio_join3_over_K']), "| Join3/C' %.2f-%.2f" % tuple(d['ratio_join3_over_Cprime']))
