#!/bin/bash
# build.sh SRC_DIR NAME PAR [QPAR] : copy generated modules to lean/MCycles/PESF/NAME and compile them in order
# (Prm; chunk groups C* and column data D* in parallel; Mat; QD; T (transpose check); bucket groups Q* in
# parallel; All).  Run from lean/.
set -u
SRC=$1; NAME=$2; PAR=${3:-2}; QPAR=${4:-$PAR}
export LEAN_NAT_MAX_SIZE=${LEAN_NAT_MAX_SIZE:-2147483648}
D=MCycles/PESF/$NAME; OUT=.lake/build/lib/lean/$D; LOG=${LOGDIR:-logs/$NAME}
[ -n "$NAME" ] || { echo "empty NAME" >&2; exit 1; }
mkdir -p "$D" "$OUT" "$LOG"; rm -f "${D:?}"/*.lean; cp "$SRC"/*.lean "$D"/
one() {
  m=$1
  if [ "${RESUME:-0}" = 1 ] && grep -qs 'rc=0' $LOG/$m.time; then cat $LOG/$m.time; return; fi
  python3 - "$m" "$D" "$OUT" "$LOG" <<'PY'
import sys, subprocess, time, resource
m, D, OUT, LOG = sys.argv[1:]
t = time.time()
with open(f"{LOG}/{m}.log", "w") as f:
    rc = subprocess.call(["lake", "env", "lean", "-o", f"{OUT}/{m}.olean", "-i", f"{OUT}/{m}.ilean", f"{D}/{m}.lean"],
                         stdout=f, stderr=subprocess.STDOUT)
ru = resource.getrusage(resource.RUSAGE_CHILDREN)
line = f"{m} rc={rc} wall={time.time()-t:.2f}s user={ru.ru_utime:.2f}s sys={ru.ru_stime:.2f}s maxrss={ru.ru_maxrss}kB"
open(f"{LOG}/{m}.time", "w").write(line + "\n"); print(line, flush=True)
PY
}
export -f one; export D OUT LOG
# a fresh build drops the timings and the oleans of an earlier build of NAME (a stale olean of a module that
# now fails would otherwise be imported)
[ "${RESUME:-0}" = 1 ] || rm -f "${LOG:?}"/*.time "${OUT:?}"/*.olean "${OUT:?}"/*.ilean
one Prm
grep -E '^[CD][0-9]+$' $SRC/modules.txt | xargs -P $PAR -I{} bash -c 'one {}'
one Mat
if grep -qx QD $SRC/modules.txt; then one QD; one T; fi
grep -E '^Q[0-9]+$' $SRC/modules.txt | xargs -P $QPAR -I{} bash -c 'one {}'
one All; grep -A3 "axioms" $LOG/All.log
fail=$(grep -L 'rc=0' $LOG/*.time | wc -l); echo "failed: $fail"
