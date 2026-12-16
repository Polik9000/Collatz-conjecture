#!/bin/bash
# exp_run.sh TAG spec... : run exp_range/R_<spec>.lean (Init only), pinned to core $CPU, profiler on.
TAG=$1; shift; CPU=${CPU:-2}
export PATH=$HOME/.elan/bin:$PATH LEAN_NAT_MAX_SIZE=2147483648
HERE=$(cd $(dirname $0) && pwd); cd $HERE/../../lean
for s in "$@"; do TM_CPU=$CPU $HERE/tm.py exp_${s}_${TAG} lean -Dprofiler=true -Dprofiler.threshold=50 $HERE/exp_range/${PFX:-R}_$s.lean >/dev/null; done
