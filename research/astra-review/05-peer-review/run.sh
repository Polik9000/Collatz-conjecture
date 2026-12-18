#!/bin/bash
# Run from any working directory using bash. Requires Python 3, g++ and GMP.
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
work="$(mktemp -d)"
trap 'rm -rf -- "$work"' EXIT
for job in survival controls counterexample junctions; do
    python3 -B "$job.py" > "$work/$job.txt"
    diff -u "$job.txt" "$work/$job.txt"
done
g++ -std=c++17 -O3 -Wall -Wextra rises.cpp -lgmpxx -lgmp -o "$work/rises"
"$work/rises" > "$work/rises.txt"
diff -u rises.txt "$work/rises.txt"
python3 -B cuts.py > "$work/cuts.txt"
diff -u cuts.txt "$work/cuts.txt"
echo "All six independent checks matched."
