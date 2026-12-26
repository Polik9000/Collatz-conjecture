#!/bin/bash
# sweep_small.sh N B OUT : generate + kernel-check PESF for two parameter sets; print one verdict line each.
# Run from lean/.  All N = 2..20 with B = B3(N) and B3(N) - 1 (b3.py):
#   awk '{print $1, $2; print $1, $2-1}' b3.txt | xargs -P 3 -L 1 bash sweep_small.sh   (OUT defaults to /tmp/sw)
N=$1; B=$2; SW=${3:-/tmp/sw}; mkdir -p $SW
GEN=$(cd "$(dirname "$0")" && pwd)
MIR=.lake/packages/collatz/research/scripts/mcycle105
wmax=$((B + 3 - N))
for ps in "$wmax 3 $([ $wmax -ge 4 ] && echo 2 || echo 1)" "3 1 1"; do
  set -- $ps; w=$1; e=$2; b=$3
  out=$SW/N${N}B${B}_w${w}e${e}b${b}
  python3 $GEN/pesf.py $MIR $N $B $w $e 5 $b 64 $out > $out.gen 2>&1 || { echo "N=$N B=$B w=$w e=$e b=$b GENFAIL"; continue; }
  LOGDIR=$out.logs bash $GEN/build.sh $out N${N}B${B} 1 > $out.build 2>&1
  ax=$(grep -h "depends on axioms" $out.logs/All.log 2>/dev/null | head -1)
  f=$(grep -l "rc=[^0]" $out.logs/*.time 2>/dev/null | xargs -n1 basename 2>/dev/null | tr '\n' ' ')
  pt=$(grep -o "pair tests: [0-9]* failing" $out.gen)
  echo "N=$N B=$B w=$w e=$e b=$b | ${pt} | failed: [${f}] | ${ax:-NO THEOREM}"
done
