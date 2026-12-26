#!/bin/bash
# Spusti hledani cyklu s omezenym prenosem pro B = 32 bitu (minimum cyklu < 2^32).
# Binarka: gcc -O2 -o prenos prenos.c
BIN=${BIN:-./prenos}
B=${B:-32}
for c in "$@"; do
  for d in 1 -1; do
    nice -n 15 $BIN $c $d $B > vystupy_prenos/c${c}_d${d}_B${B}.txt
  done
done
