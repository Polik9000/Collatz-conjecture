"""Reproduce the greedy sufficient subsets. Outputs JSON on stdout."""
import sys
import json
from pathlib import Path
import sources
import check

limits=check.brackets()
out={}
for m,g in sources.pools(Path(sys.argv[1])).items():
    assert check.verify(m,g,limits)
    for row in sorted(g, key=lambda a:(a[0],a[1]),reverse=True):
        trial=[i for i in g if i!=row]
        if check.verify(m,trial,limits):
            g=trial
    out[m]=g
print(json.dumps(out))
