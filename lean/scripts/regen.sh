#!/usr/bin/env bash
# Regenerate the generated Lean modules of one m from Marshall's generators and compare them with the
# files in lean/MCycles/M<m>/.   usage: lean/scripts/regen.sh M [MARSHALL_CHECKOUT]
#   M = 112, 113 or 114.  MARSHALL_CHECKOUT = a checkout of LeeMarshall1113/collatz-m-cycles at the pinned
#   commit 4c5dfafd793e408578ef41d1608aee876587e40d (default: lean/.lake/packages/collatz, i.e. after `lake update`).
# Needs Python >= 3.12 and nothing else (standard library).  Takes about 5 (m = 112), 8 (113) and 25 minutes
# (114) on one core and up to about 3 GB of RAM.  Prints "identical" when `diff -r` finds no difference.
set -euo pipefail
M="${1:?usage: regen.sh M [marshall_checkout]}"
HERE="$(cd "$(dirname "$0")" && pwd)"
export MARSHALL="${2:-$HERE/../.lake/packages/collatz}"
export M
if [ "$(git -C "$MARSHALL" rev-parse HEAD)" != "4c5dfafd793e408578ef41d1608aee876587e40d" ]; then
  echo "warning: $MARSHALL is not at the pinned commit 4c5dfafd793e408578ef41d1608aee876587e40d" >&2
fi
# the three-rise points added to Marshall's grid3_111: for m = 112 and 113 gen_m.py has them built in,
# for m = 114 they are passed in NEW3 (grid3_114 = grid3_113 ++ [(2141, 2159)])
if [ "$M" = 114 ]; then
  export NEW3="731:747,767:785,845:866,1185:1203,1244:1268,1371:1390,2141:2159"
  export RECLIMIT=20000000     # Python recursion limit of the recursive Farey walk (the run that was compared used this value)
fi
OUT="$(mktemp -d)"
python3 "$HERE/gen_m.py" "$OUT"
python3 "$HERE/par_imports.py" "$OUT" "$M"
if diff -rq "$OUT" "$HERE/../MCycles/M$M"; then echo "identical ($(ls "$OUT" | wc -l) files)"; else echo "DIFFERENT, output kept in $OUT"; exit 1; fi
rm -rf "$OUT"
