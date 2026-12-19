#!/usr/bin/env bash
# Round 2 · K · audit of the two-bin rise filter of E (rises.cpp, commit 95ce15c) at N = 325 and 845.
#
# The filter itself is taken byte-for-byte from the Git object; mutants are made by `sed` on a copy.
# Each variant is run with the exact maximum B (must pass: no total > B, record == B) and with the
# lowered claim B - 1 (must FAIL: a start with total B exists, so `require(total <= b)` throws).
# A mutant that does not fail with B - 1 has lost coverage: that part of the filter is necessary.
# Requires: git with commit 95ce15c3412a0d4ea2d479e3e66aba1f0beb6784, g++, libgmp-dev.
# Usage: research/round2/K-lean/filter/audit.sh [OUTFILE]
set -uo pipefail
E=95ce15c3412a0d4ea2d479e3e66aba1f0beb6784
REPO=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
OUT=${1:-/dev/stdout}
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
git -C "$REPO" show "$E:research/astra-review/05-peer-review/rises.cpp" > "$TMP/rises.cpp"
sha=$(sha256sum "$TMP/rises.cpp" | cut -c1-16)

variant() {  # name, sed program (empty = original)
  local name=$1 prog=$2
  cp "$TMP/rises.cpp" "$TMP/$name.cpp"
  if [ -n "$prog" ]; then sed -i -E "$prog" "$TMP/$name.cpp"; fi
  if cmp -s "$TMP/rises.cpp" "$TMP/$name.cpp" && [ -n "$prog" ]; then
    echo "mutation $name did not apply" >&2; exit 2
  fi
  g++ -std=c++17 -O3 -w "$TMP/$name.cpp" -lgmpxx -lgmp -o "$TMP/$name" || exit 2
}

run() {  # name N B
  local start end rc line
  start=$(date +%s.%N)
  line=$("$TMP/$1" 3 "$2" "$3" 2>/dev/null)
  rc=$?
  end=$(date +%s.%N)
  printf '%-14s N=%-4s B=%-4s exit=%-3s time=%6.2fs %s\n' "$1" "$2" "$3" "$rc" \
    "$(echo "$end - $start" | bc)" "$(echo "$line" | cut -d' ' -f4-5)"
}

{
echo "rises.cpp from $E, sha256 prefix $sha"
variant original ''
# the second bin (borrow into the window) is dropped
variant one_bin 's/for\(int bucket:\{key,\(key\+1\)%int\(first.size\(\)\)\}\)/for(int bucket:{key})/'
# the last table row per i (t = n + w - i, the endpoint representing all longer gaps) is dropped
variant no_endpoint 's/for\(int t=1;t<=n\+w-i;\+\+t\)/for(int t=1;t<n+w-i;++t)/'
# boundary of the last odd count moved by one
variant edge_shift 's/if\(e.i<=H \|\| e.i\+g>=n\) continue;/if(e.i<=H || e.i+g>=n-1) continue;/'
# the direct test of a gap reaching bit n is dropped
variant no_gap_test 's/test\(A\);  \/\/ gap reaching bit n/\/\/ test(A) removed/'
# rows with t = 1 are removed from the table
variant drop_t1 's/rows.push_back\(\{uint16_t\(i\),uint16_t\(t\),first\[key\]\}\);/if(t==1) continue; rows.push_back({uint16_t(i),uint16_t(t),first[key]});/'
# every row is inserted twice (duplication: results must not change)
variant duplicate 's/first\[key\]=int\(rows.size\(\)\)-1;/first[key]=int(rows.size())-1; rows.push_back({uint16_t(i),uint16_t(t),first[key]}); first[key]=int(rows.size())-1;/'
# window width 1 instead of up to 24 (coarser filter: must stay complete, only slower)
variant narrow_w 's/w\(std::min\(24,b\+1-n\)\)/w(std::min(1,b+1-n))/'
for N_B in "325 340" "845 866"; do
  set -- $N_B
  for v in original one_bin no_endpoint edge_shift no_gap_test drop_t1 duplicate narrow_w; do
    run "$v" "$1" "$2"
    run "$v" "$1" "$(( $2 - 1 ))"
  done
done
} > "$OUT" 2>&1
