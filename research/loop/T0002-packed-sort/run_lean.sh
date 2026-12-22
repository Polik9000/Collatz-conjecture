#!/bin/bash
# build a generated certificate directory module by module; prints per-module wall/CPU/maxrss
# usage: run_lean.sh dir [parallel]   (RESUME=1: keep modules whose log says rc=0)
set -e
D=$1; J=${2:-1}
HERE=$(cd $(dirname $0) && pwd)
export PATH=$HOME/.elan/bin:$PATH LEAN_NAT_MAX_SIZE=2147483648
cd $D
[ -n "$RESUME" ] && [ -f PES.olean ] || { cp $HERE/lean/PES.lean . && lean -o PES.olean PES.lean; }
build() { m=$1; if [ -n "$RESUME" ] && grep -q "rc=0" $m.log 2>/dev/null && [ -f $m.olean ]; then echo "$m $(tail -1 $m.log)"; return; fi; /usr/bin/env python3 $HERE/tm.py env LEAN_PATH=. lean -o $m.olean $m.lean > $m.log 2>&1; echo "$m $(tail -1 $m.log)"; }
export -f build; export HERE RESUME
for m in $(grep -E "^(D|Ci)" manifest.txt); do build $m; done
grep -vE "^(D|Ci)" manifest.txt | xargs -P $J -I{} bash -c 'build {}'
