#!/usr/bin/env bash
# Round 2 · K · coverage test of the two-bin filter of E (rises.cpp, commit 95ce15c), three rises.
#
# A claim "every start with total >= b is simulated" is tested by comparing SETS of starts, not maxima:
# the program is patched so that `test` prints every simulated start whose first three rises have
# total >= b (instead of aborting on total > b). For 6 <= N <= 20 the sets are compared with a complete
# enumeration (brute.py); for N = 325 and 845 the sets of the mutants are compared with the original.
# Usage: research/round2/K-lean/filter/coverage.sh [OUTFILE]
set -uo pipefail
E=95ce15c3412a0d4ea2d479e3e66aba1f0beb6784
HERE=$(cd "$(dirname "$0")" && pwd)
REPO=$(git -C "$HERE" rev-parse --show-toplevel)
OUT=${1:-/dev/stdout}
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
git -C "$REPO" show "$E:research/astra-review/05-peer-review/rises.cpp" > "$TMP/rises.cpp"
# threshold mode: list starts with total >= b, never abort on large totals
HIT='s/require\(total<=b\);/if(total>=b) std::cout<<"H "<<lo(residue,n).get_str(16)<<"\\n";/; s/require\(record==b\);//'

variant() {
  local name=$1 prog=$2
  cp "$TMP/rises.cpp" "$TMP/$name.cpp"
  sed -i -E "$HIT" "$TMP/$name.cpp"
  if [ -n "$prog" ]; then
    cp "$TMP/$name.cpp" "$TMP/$name.pre"
    sed -i -E "$prog" "$TMP/$name.cpp"
    cmp -s "$TMP/$name.pre" "$TMP/$name.cpp" && { echo "mutation $name did not apply" >&2; exit 2; }
  fi
  g++ -std=c++17 -O3 -w "$TMP/$name.cpp" -lgmpxx -lgmp -o "$TMP/$name" || exit 2
}
hits() { "$TMP/$1" 3 "$2" "$3" | awk '$1=="H"{print $2}' | sort -u; }

VARIANTS="original one_bin no_endpoint edge_shift no_gap_test drop_t1 duplicate"
{
echo "rises.cpp from $E (threshold mode). Columns: N b, count of starts with total >= b."
variant original ''
variant one_bin 's/for\(int bucket:\{key,\(key\+1\)%int\(first.size\(\)\)\}\)/for(int bucket:{key})/'
variant no_endpoint 's/for\(int t=1;t<=n\+w-i;\+\+t\)/for(int t=1;t<n+w-i;++t)/'
variant edge_shift 's/if\(e.i<=H \|\| e.i\+g>=n\) continue;/if(e.i<=H || e.i+g>=n-1) continue;/'
variant no_gap_test 's/test\(A\);  \/\/ gap reaching bit n/\/\/ test(A) removed/'
variant drop_t1 's/rows.push_back\(\{uint16_t\(i\),uint16_t\(t\),first\[key\]\}\);/if(t==1) continue; rows.push_back({uint16_t(i),uint16_t(t),first[key]});/'
variant duplicate 's/first\[key\]=int\(rows.size\(\)\)-1;/first[key]=int(rows.size())-1; rows.push_back({uint16_t(i),uint16_t(t),first[key]}); first[key]=int(rows.size())-1;/'

echo "== small N against complete enumeration (every b with N <= b <= max)"
for N in $(seq 6 20); do
  python3 -I "$HERE/brute.py" "$N" > "$TMP/brute_$N"   # lines: total hex_start
  maxb=$(sort -n "$TMP/brute_$N" | tail -1 | cut -d' ' -f1)
  for b in $(seq "$N" "$maxb"); do
    awk -v b="$b" '$1>=b{print $2}' "$TMP/brute_$N" | sort -u > "$TMP/want"
    line="N=$N b=$b want=$(wc -l < "$TMP/want")"
    for v in $VARIANTS; do
      hits "$v" "$N" "$b" > "$TMP/got"
      miss=$(comm -23 "$TMP/want" "$TMP/got" | wc -l)
      line="$line $v:$([ "$miss" = 0 ] && echo ok || echo "MISS$miss")"
    done
    echo "$line"
  done
done

echo "== N = 325, 845: mutants against the original, b from B-4 to B"
for N_B in "325 340" "845 866"; do
  set -- $N_B
  for b in $(seq $(( $2 - 4 )) "$2"); do
    hits original "$1" "$b" > "$TMP/want"
    line="N=$1 b=$b original=$(wc -l < "$TMP/want")"
    for v in $VARIANTS; do
      [ "$v" = original ] && continue
      hits "$v" "$1" "$b" > "$TMP/got"
      miss=$(comm -23 "$TMP/want" "$TMP/got" | wc -l)
      extra=$(comm -13 "$TMP/want" "$TMP/got" | wc -l)
      line="$line $v:miss=$miss,extra=$extra"
    done
    echo "$line"
  done
done
} > "$OUT" 2>&1
