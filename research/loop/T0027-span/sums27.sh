#!/bin/bash
# T0027: randomised search for virtual cycles that also satisfy the sum conditions (T27_SUMS=1), c = 6..10.
cd "$(dirname "$0")"
for c in 6 7 8 9 10; do
  for seed in 1 2 3 4 5 6 7 8; do
    out=$(T27_SUMS=1 T27_SEED=$seed python3 -I build27.py $c $c words27s/virt_s$seed 2>&1 | grep -E "SUMMARY|no candidate")
    echo "seed=$seed $out"
    case "$out" in *SUMMARY*) break;; esac
  done
done
