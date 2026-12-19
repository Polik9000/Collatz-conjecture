#!/usr/bin/env bash
# Optional full replay. Requires the original Git commits locally, g++ and GMP.
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
B=14e1d9ef31a07bca58053071023b9fa5926fb99a
E=95ce15c3412a0d4ea2d479e3e66aba1f0beb6784
git show "$B:research/astra-review/02-continuation/cycles/rises.cpp" > "$work/B.cpp"
git show "$E:research/astra-review/05-peer-review/rises.cpp" > "$work/E.cpp"
for kind in B E; do
    g++ -O3 -Wall -Wextra -std=c++17 "$work/$kind.cpp" -lgmpxx -lgmp -o "$work/$kind"
done
python3 -c 'import json
for r,n,b in json.load(open("grids.json"))["122"]:
    print("B" if r==2 else "E",r,n,b)' > "$work/jobs"
while read -r kind r n b; do
    "$work/$kind" "$r" "$n" "$b"
done < "$work/jobs" > "$work/runs"
diff -u replay.txt "$work/runs"
python3 -B cycles.py > "$work/cycles"
diff -u cycles.txt "$work/cycles"
