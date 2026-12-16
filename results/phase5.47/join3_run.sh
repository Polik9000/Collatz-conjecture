#!/bin/bash
# join3_run.sh N GENDIR OUTDIR TAG : compile the Join3 certificate modules of J<N> one by one (pinned to core $CPU),
# writing oleans to OUTDIR, profiler on. Per-module wall/user/sys/rss go to ledger.jsonl (label join3_<N>_<TAG>_<module>).
set -e
N=$1; GEN=$2; OUT=$3; TAG=$4; CPU=${CPU:-1}
HERE=$(cd $(dirname $0) && pwd); LEAN=$HERE/../../lean
export PATH=$HOME/.elan/bin:$PATH LEAN_NAT_MAX_SIZE=2147483648
cd $LEAN
mkdir -p $OUT/MCycles/J$N
export LEAN_PATH=$(lake env printenv LEAN_PATH):$OUT
mods=$(ls $GEN/MCycles/J$N | sed 's/.lean//' | python3 -c "
import sys,re
m=[l.strip() for l in sys.stdin]
def key(x):
    if x=='Data': return (0,0)
    if re.fullmatch(r'Y\d+',x): return (1,int(x[1:]))
    if x=='YAll': return (2,0)
    if re.fullmatch(r'C\d+',x): return (3,int(x[1:]))
    return (4,0)
print(' '.join(sorted(m,key=key)))")
mods=${MODS:-$mods}
for m in $mods; do
  TM_CPU=$CPU $HERE/tm.py join3_${N}_${TAG}_$m lean --root=$GEN -Dprofiler=true -Dprofiler.threshold=50 \
     -o $OUT/MCycles/J$N/$m.olean $GEN/MCycles/J$N/$m.lean > /dev/null
done
