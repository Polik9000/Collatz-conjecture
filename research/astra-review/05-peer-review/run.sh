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
if [[ "${1:-}" == "--extended" ]]; then
    {
        "$work/rises" 3 2228 2246
        "$work/rises" 4 201 221
        "$work/rises" 4 326 349
    } > "$work/extended.txt"
    diff -u extended.txt "$work/extended.txt"
fi
python3 -B cuts.py > "$work/cuts.txt"
diff -u cuts.txt "$work/cuts.txt"
echo "All selected comparisons matched."
