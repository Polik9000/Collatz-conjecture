#!/bin/bash
# Compile generated Join3 modules lean/MCycles/J<N>/<m>.lean one by one with the kernel (lake env lean -o),
# PAR at a time, logging wall/CPU/max RSS per module.  usage: build_mods.sh N PAR m1 m2 ...  (run from lean/)
set -u
N=$1; PAR=$2; shift 2
OUT=.lake/build/lib/lean/MCycles/J$N
mkdir -p $OUT logs
one() {
  m=$1
  /usr/bin/time -f "$m rc=%x wall=%es user=%Us sys=%Ss maxrss=%MkB" -o logs/$m.time \
    lake env lean -o $OUT/$m.olean -i $OUT/$m.ilean MCycles/J$N/$m.lean > logs/$m.log 2>&1
  cat logs/$m.time
}
export -f one; export N OUT
printf '%s\n' "$@" | xargs -P $PAR -I{} bash -c 'one {}'
bad=$(grep -L 'rc=0' $(printf 'logs/%s.time ' "$@") 2>/dev/null)
if [ -n "$bad" ]; then echo "FAILED: $bad" >&2; for f in $bad; do tail -20 ${f%.time}.log; done; exit 1; fi
