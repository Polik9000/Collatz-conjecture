#!/usr/bin/env python3
"""tm.py LABEL CMD... : run CMD (stdout+stderr -> logs/LABEL.log), append wall/user/sys/maxrss to ledger.jsonl.
Optional env TM_CPU=n pins to one core with taskset. Stand-in for /usr/bin/time -v (absent here)."""
import sys, os, time, json, resource, subprocess
label, cmd = sys.argv[1], sys.argv[2:]
here = os.path.dirname(os.path.abspath(__file__))
os.makedirs(os.path.join(here, 'logs'), exist_ok=True)
if os.environ.get('TM_CPU'): cmd = ['taskset', '-c', os.environ['TM_CPU']] + cmd
r0 = resource.getrusage(resource.RUSAGE_CHILDREN); t0 = time.time()
with open(os.path.join(here, 'logs', label + '.log'), 'w') as f:
    p = subprocess.run(cmd, stdout=f, stderr=subprocess.STDOUT)
wall = time.time() - t0; r1 = resource.getrusage(resource.RUSAGE_CHILDREN)
rec = dict(label=label, cmd=' '.join(cmd), rc=p.returncode, wall_s=round(wall, 3),
           user_s=round(r1.ru_utime - r0.ru_utime, 3), sys_s=round(r1.ru_stime - r0.ru_stime, 3),
           maxrss_kb=r1.ru_maxrss, ts=time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime()))
open(os.path.join(here, 'ledger.jsonl'), 'a').write(json.dumps(rec) + '\n')
print(json.dumps(rec))
