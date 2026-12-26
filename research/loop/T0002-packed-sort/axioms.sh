#!/bin/bash
# usage: axioms.sh OUTDIR PES.N<N>B<B>  -> runs "#print axioms" on every theorem of a built certificate
# directory and prints the distinct answers with counts (expected: only [propext])
cd $1 && export PATH=$HOME/.elan/bin:$PATH LEAN_NAT_MAX_SIZE=2147483648
python3 - "$2" <<'PY'
import re, sys
ns = sys.argv[1]
mods = [l.strip() for l in open('manifest.txt') if l.strip()]
thms = []
for m in mods:
    if m.startswith('D') or m == 'Ci': continue
    thms += re.findall(r'^theorem (\S+) :', open(m + '.lean').read(), re.M)
open('Axioms.lean', 'w').write("\n".join(f"import {m}" for m in mods) + f"\nopen {ns}\n" + "\n".join(f"#print axioms {t}" for t in thms) + "\n")
print(len(thms), 'theorems')
PY
LEAN_PATH=. lean Axioms.lean > axioms.out 2>&1; sed "s/'$2\.[A-Za-z0-9_]*'/THM/" axioms.out | sort | uniq -c
