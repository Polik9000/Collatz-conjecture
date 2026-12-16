#!/bin/bash
# smj46_run.sh TAG name... : run lean/dev/SMJ46s_<name>.lean (Phase 5.46 files, Init only) pinned, profiler on.
TAG=$1; shift; CPU=${CPU:-2}
export PATH=$HOME/.elan/bin:$PATH LEAN_NAT_MAX_SIZE=2147483648
HERE=$(cd $(dirname $0) && pwd); cd $HERE/../../lean
for n in "$@"; do f=$(ls dev/SMJ46s_*_$n.lean); TM_CPU=$CPU $HERE/tm.py smj46_${n}_$TAG lean -Dprofiler=true -Dprofiler.threshold=50 $f >/dev/null; done
