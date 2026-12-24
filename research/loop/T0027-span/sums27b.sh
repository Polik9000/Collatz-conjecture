#!/bin/bash
# T0027: more seeds for the sum-conditions search (all successes kept), c = 9..12.
cd "$(dirname "$0")"
for c in 9 10 11 12; do
  for seed in 5 6 7 8 9 10 11 12 13 14 15 16; do
    out=$(T27_SUMS=1 T27_SEED=$seed python3 -I build27.py $c $c words27s/virt_s$seed 2>&1 | grep -E "SUMMARY|no candidate")
    echo "seed=$seed $out"
  done
done
