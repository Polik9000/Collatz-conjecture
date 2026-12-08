"""Rewrite the imports of the generated MCycle<m> modules so that independent modules build in parallel.
usage: par.py DIR M"""
import os, re, sys, glob
D, M = sys.argv[1], int(sys.argv[2])
P = f"MCycles.M{M}."
walk = sorted(glob.glob(os.path.join(D, f"MCycle{M}Walk*.lean")), key=lambda p: int(re.findall(r"Walk(\d+)", p)[0]))
certs = sorted(glob.glob(os.path.join(D, f"MCycle{M}Certs*.lean")), key=lambda p: int(re.findall(r"Certs(\d+)", p)[0]))
name = lambda p: os.path.basename(p)[:-5]
defs, refs, body = {}, {}, {}
pat_def = re.compile(rf"^theorem (w{M}_\d+) ", re.M)
pat_ref = re.compile(rf"\b(w{M}_\d+)\b")
for p in walk:
    s = open(p, encoding="utf-8").read()
    body[p] = s
    for t in pat_def.findall(s):
        defs[t] = name(p)
for p in walk:
    s = body[p]
    own = set(pat_def.findall(s))
    need = sorted({defs[t] for t in pat_ref.findall(s) if t not in own}, key=lambda n: int(n.split("Walk")[1]))
    refs[name(p)] = need
    imps = [P + f"MCycle{M}Def"] + [P + n for n in need]
    s = re.sub(r"\A(import [^\n]*\n)+", "".join(f"import {i}\n" for i in imps), s)
    open(p, "w", encoding="utf-8").write(s)
# critical path
depth = {}
for p in walk:
    n = name(p); depth[n] = 1 + max([depth[r] for r in refs[n]], default=0)
sh = os.path.join(D, f"MCycle{M}Shapes.lean")
s = open(sh, encoding="utf-8").read()
root = re.search(rf":= (w{M}_\d+)\n", s).group(1)
s = re.sub(r"\A(import [^\n]*\n)+", f"import {P}{defs[root]}\n", s)
open(sh, "w", encoding="utf-8").write(s)
for p in certs:
    s = open(p, encoding="utf-8").read()
    s = re.sub(r"\A(import [^\n]*\n)+", f"import {P}MCycle{M}Shapes\nimport Collatz.MCycleGrid111\nimport MCycles.Grid3_{M}Def\n", s)
    open(p, "w", encoding="utf-8").write(s)
dp = os.path.join(D, f"MCycle{M}Data.lean")
s = open(dp, encoding="utf-8").read()
s = re.sub(r"\A(import [^\n]*\n)+", f"import MCycles.Grid3_{M}\n" + "".join(f"import {P}{name(p)}\n" for p in certs), s)
open(dp, "w", encoding="utf-8").write(s)
print("walk modules", len(walk), "critical path", max(depth.values()), "root in", defs[root])
