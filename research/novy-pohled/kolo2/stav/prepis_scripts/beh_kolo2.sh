#!/bin/bash
# Dalsi radky tabulky 1 (3n+1) a nekolik zbytkovych trid, s ulozenim certifikatu. 1 jadro, nice.
cd "$(dirname "$0")"
export PORTFOLIO=1
nice python3 table1_vyber.py +1 "f2->1f" "t0->1t" "t1->2f" "/1->/ff" "f0->0f" > table1_vyber_plus2_out.txt 2>&1
CFG=arc nice python3 table1_vyber.py +1 "t2->2t" > table1_vyber_plus_arc_out.txt 2>&1
for a in "full 2 +1 1" "full 2 +1 2" "full 2 -1 2" "paper 2 -1 3" "paper 2 +1 3"; do
  set -- $a
  STYLE=$1 nice python3 modk_vyber.py $2 $3 $4 >> modk_vyber2_out.txt 2>&1
done
echo HOTOVO >> modk_vyber2_out.txt
