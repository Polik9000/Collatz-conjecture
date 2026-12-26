#!/bin/bash
# Compile generated Join3 modules lean/MCycles/J<N>/<m>.lean one by one with the kernel (lake env lean -o),
# PAR at a time, logging wall/CPU/max RSS per module.  usage: build_mods.sh N PAR m1 m2 ...  (run from lean/)
set -u
N=$1; PAR=$2; shift 2
OUT=.lake/build/lib/lean/MCycles/J$N
export LEAN_NAT_MAX_SIZE=${LEAN_NAT_MAX_SIZE:-2147483648}
mkdir -p $OUT logs
one() {
  m=$1
  python3 - "$m" lake env lean -o $OUT/$m.olean -i $OUT/$m.ilean MCycles/J$N/$m.lean <<'PY'
import resource, subprocess, sys, time
m = sys.argv[1]; t = time.time()
with open(f'logs/{m}.log', 'w') as f:
    rc = subprocess.run(sys.argv[2:], stdout=f, stderr=subprocess.STDOUT).returncode
r = resource.getrusage(resource.RUSAGE_CHILDREN)
line = f"{m} rc={rc} wall={time.time() - t:.2f}s user={r.ru_utime:.2f}s sys={r.ru_stime:.2f}s maxrss={r.ru_maxrss}kB"
open(f'logs/{m}.time', 'w').write(line + '\n'); print(line, flush=True)
PY
}
export -f one; export N OUT
printf '%s\n' "$@" | xargs -P $PAR -I{} bash -c 'one {}'
bad=$(grep -L 'rc=0' $(printf 'logs/%s.time ' "$@") 2>/dev/null)
if [ -n "$bad" ]; then echo "FAILED: $bad" >&2; for f in $bad; do tail -20 ${f%.time}.log; done; exit 1; fi
