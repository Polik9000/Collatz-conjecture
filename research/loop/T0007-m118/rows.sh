#!/usr/bin/env bash
# rows.sh OUT QPAR "N B w e g b [G2]" ... : generate and kernel-check PESF certificates (from lean/), check each
# final theorem's axioms, and pack sources + oleans into OUT.tar for the final job of t0007-m118.yml.
set -euo pipefail
OUT=$1; QPAR=$2; shift 2
MIR=.lake/packages/collatz/research/scripts/mcycle105
G=../research/loop/T0006-pes-formal
paths=()
for cfg in "$@"; do
  set -- $cfg
  name=N$1B$2; d=$RUNNER_TEMP/src$name; logs=$RUNNER_TEMP/logs$name
  PESF_G2=${7:-16} /usr/bin/time -f "gen $name: %e s wall, %U+%S s CPU, %M kB" python3 $G/pesf.py $MIR $1 $2 $3 $4 $5 $6 16384 $d
  LOGDIR=$logs bash $G/build.sh $d $name 2 $QPAR > $d.run
  tail -3 $d.run
  if grep -v 'rc=0' $d.run | grep -q 'rc='; then grep -v 'rc=0' $d.run; echo "$name FAILED" >&2; exit 1; fi
  grep -q "threeRiseBound_$1_$2' depends on axioms: \[propext, Classical.choice, Quot.sound\]" $logs/All.log || {
    echo "$name: final theorem or axioms not as expected" >&2; exit 1; }
  echo "$name modules: $(grep -c 'rc=0' $d.run), CPU s: $(sed 's/.*user=\([0-9.]*\)s sys=\([0-9.]*\)s.*/\1+\2/' $logs/*.time | paste -sd+ | bc), max RSS kB: $(sed 's/.*maxrss=\([0-9]*\)kB.*/\1/' $logs/*.time | sort -n | tail -1)"
  paths+=(MCycles/PESF/$name .lake/build/lib/lean/MCycles/PESF/$name)
done
tar cf $OUT "${paths[@]}"
ls -la $OUT
