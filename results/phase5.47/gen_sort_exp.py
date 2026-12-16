#!/usr/bin/env python3
"""Phase 5.47: sort/gen scaling at n = 3000, 30000 (Phase 5.46 files with changed n; checksums by the Phase 5.46 Python mirror)."""
import re, os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(HERE, '..', 'phase5.46'))
import gen_bench as G
D = os.path.join(HERE, '..', '..', 'lean', 'dev'); out = os.path.join(HERE, 'exp_range'); os.makedirs(out, exist_ok=True)
sortsrc = open(os.path.join(D, 'SMJ46s_08_sort_10000.lean')).read()
gensrc = open(os.path.join(D, 'SMJ46s_03_gen_10000.lean')).read()
for n, lev in ((3000, 12), (30000, 15)):
    h = G.mirror_hash(G.mirror_msort(n, lev, G.gen(n)))
    s = re.sub(r'theorem sort_10000 : hchk \(msort 10000 14 \(gen 10000\)\) 0 \d+ = true',
               f'theorem sort_{n} : hchk (msort {n} {lev} (gen {n})) 0 {h} = true', sortsrc)
    s = s.replace('#print axioms sort_10000', f'#print axioms sort_{n}'); assert f'sort_{n}' in s
    open(os.path.join(out, f'S_sort_{n}.lean'), 'w').write(s)
    if n != 30000: continue          # gen_3000 was never run; only gen_30000 is used (subtracted from sort_30000)
    h2 = G.mirror_hash(G.gen(n))
    g = re.sub(r'theorem gen_10000 : hchk \(gen 10000\) 0 \d+ = true', f'theorem gen_{n} : hchk (gen {n}) 0 {h2} = true', gensrc)
    g = g.replace('#print axioms gen_10000', f'#print axioms gen_{n}'); assert f'gen_{n}' in g
    open(os.path.join(out, f'S_gen_{n}.lean'), 'w').write(g)
print('ok')
