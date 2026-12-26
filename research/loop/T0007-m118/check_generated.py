#!/usr/bin/env python3
"""Whitelist check of generated PESF modules (research loop T0007).

Every token of every generated file must be on a fixed list (keywords, the checker's and the proof
library's names, the generated names pc<i>/nc<i>/qc<r>/qn<r>/p1_<i>/p2_<r>/pa<i>/cv<i>/qa<i>, numerals and
punctuation). Doc comments /-- ... -/ are dropped first (they cannot contain `-/`). So no command
(run_cmd, elab, macro, #eval, attribute, axiom, ...), no option but the three resource options, and
no tactic but `decide +kernel` can occur. A grep for the forbidden constructs runs as well, and every
finding is printed.

usage: check_generated.py DIR [DIR ...]   (exit 1 on any violation)"""
import re, sys, os

FORBIDDEN = re.compile(r"\bsorry\b|native_decide|ofReduceBool|implemented_by|\baxiom\b|\bunsafe\b|\bextern\b|"
                       r"skipKernelTC|\brun_cmd\b|\baddDecl\b|\brun_elab\b|\bdebug\.")
WORDS = {
    "import", "set_option", "namespace", "end", "open", "def", "theorem", "by", "decide", "kernel", "rfl",
    "true", "false", "List", "Nat", "Prm", "prm", "pass1", "pass2", "col", "PM", "NM", "nat_lit",
    "Nat.lor", "Nat.shiftLeft", "maxRecDepth", "maxHeartbeats", "Elab.async", "MCycles.PESF",
    "MCycles.Join3", "Collatz.ThreeRise", "MCycles.PESF.Check", "MCycles.PESF.Glue",
    "PAll", "PAll.zero", "CovR", "QAll", "QAll.zero", "chunk_pieces", "chunk_cov", "q2_of", "q2_ofT",
    "MCycles.PESF.Tr", "tr", "eqLL", "nthL", "QC", "QN", "hT", "hTN", "prm.b", "p", "r",
    "hok", "hlen", "hN", "prm.ok", "prm.N", "prm.B", "NM.length", "PM.length", "RangeCond3",
    "rangeOK3_sound", "Collatz.TwoRise.powMod", "Collatz.ThreeRiseBound", "pesf_final",
    "N", "B", "E1", "W", "i3", "k", "c0", "cnt", "c", "#print", "axioms",
}
PATS = [re.compile(p) for p in [
    r"(pc|nc|qc|qn|p1_|p2_|pa|cv|qa)\d+(\.succ|\.trans)?", r"threeRiseBound_\d+_\d+",
    r"PESF\.N\d+B\d+(\.threeRiseBound_\d+_\d+)?", r"MCycles\.PESF\.N\d+B\d+\.(Prm|Mat|All|T|QD|C\d+|D\d+|Q\d+)",
]]
TOK = re.compile(r"\s+|#print|\+kernel|:=|[A-Za-z_][A-Za-z0-9_'.]*|\d+|[()\[\],:=⟨⟩+\-*/^<>.]")

def ok_word(w):
    return w in WORDS or any(p.fullmatch(w) for p in PATS)

def check(path):
    bad = []
    src = open(path, encoding="utf-8").read()
    for i, line in enumerate(src.splitlines(), 1):
        if FORBIDDEN.search(line):
            bad.append(f"{path}:{i}: forbidden construct: {line.strip()[:120]}")
    body = re.sub(r"/--(?:(?!-/).)*-/", " ", src, flags=re.S)
    if "/-" in body or "--" in body:
        bad.append(f"{path}: comment other than a doc comment")
    pos = 0
    while pos < len(body):
        m = TOK.match(body, pos)
        if not m:
            bad.append(f"{path}: unexpected character {body[pos]!r} at offset {pos}"); break
        t = m.group(0); pos = m.end()
        if t.isspace() or t.isdigit() or t in ("#print", "+kernel") or not (t[0].isalpha() or t[0] == "_"):
            continue
        if not ok_word(t):
            bad.append(f"{path}: token not on the whitelist: {t}")
    return bad

files = sorted(os.path.join(d, f) for d in sys.argv[1:] for f in os.listdir(d) if f.endswith(".lean"))
bad = [b for f in files for b in check(f)]
for b in bad[:200]:
    print(b)
print(f"checked {len(files)} generated files: {'OK' if not bad else f'{len(bad)} violations'}")
sys.exit(1 if bad else 0)
