"""m = 112, 113 (and, with NEW3 in the environment, m >= 114): Marshall's gen111 chain + one new B3 point (845, 866) proved by MCycles.Join3.
Output: Lean modules for the MCycles project (imports renamed, grid3_112)."""
import os, sys, glob, threading, re
# Marshall's modules call sys.setrecursionlimit(100000) when they are first imported (inside plan_m), which
# overrides the larger limit set below.  The recursive Farey walk of m = 114 is deeper than 100000, so the
# generator would stop with RecursionError.  Make setrecursionlimit only ever raise the limit.
_LIM = int(os.environ.get("RECLIMIT", "3000000"))
_orig_setrec = sys.setrecursionlimit
sys.setrecursionlimit = lambda n: _orig_setrec(max(n, _LIM))
MR = os.environ.get("MARSHALL", os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".lake", "packages", "collatz"))
sys.path.insert(0, os.path.join(MR, "research/scripts/lean127"))
import gen111 as G1
G = G1.G
M = int(os.environ.get("M", "112"))
OUT = sys.argv[1]
NEW = {112: [(845, 866)],
       113: [(731, 747), (767, 785), (845, 866), (1185, 1203), (1244, 1268), (1371, 1390)]}.get(M, [])
if os.environ.get("NEW3"):      # Phase 5.43: m >= 114, extra three-rise points as "N:B,N:B,..."
    NEW = [tuple(int(t) for t in x.split(":")) for x in os.environ["NEW3"].split(",")]
G.GRID3 = G.GRID3 + NEW
G.GRID3.sort()
G.B2NEW[M] = G.B2NEW[111]

def right_nest(s):
    """Marshall's gen105 states `shapes<m>_split : shapes<m> = s_0 ++ s_1 ++ ...` (left-nested, since
    `++` is infixl). The kernel's evaluation of a left-nested append re-copies every prefix, so time
    and memory grow with (chunks x shapes): MCycle111Shapes took 779 s and about 12 GB (run
    48214635812), which does not scale to 5896 (m = 112) or 9290 (m = 113) shapes. Right-nested
    parentheses make the check linear. `Data` gets `Bool.true_and` for the right-nested `&&`."""
    m = re.search(r"(theorem shapes(\d+)_split : shapes\d+ = )([^\n]*?)( := by)", s)
    if m:
        parts = [x.strip() for x in m.group(3).split("++")]
        if len(parts) > 1 and "(" not in m.group(3):
            nest = parts[-1]
            for x in reversed(parts[:-1]):
                nest = f"{x} ++ ({nest})"
            s = s[:m.start(3)] + nest + s[m.end(3):]
    # Data: Marshall's `simp only [certsOK3D_append, certs<m>_0, ...]` ran out of heartbeats on 1858
    # right-nested chunks (lean-dev run 48261769968). Use an explicit term instead: a nested chain of
    # `ok_app`, whose elaboration is linear in the number of chunks.
    d = re.search(r"\n  simp only \[certsOK3D_append, ((?:certs\d+_\d+, )+)Bool.and_self[^\]]*\]", s)
    if d:
        names = [x.strip() for x in d.group(1).split(",") if x.strip()]
        term = names[-1]
        for x in reversed(names[:-1]):
            term = f"ok_app {x} ({term})"
        s = s[:d.start()] + "\n  exact " + term + s[d.end():]
        helper = (
            "/-- Two chunks that pass `certsOK3D` give their concatenation. -/\n"
            "private theorem ok_app {m S : ℕ} {g2 g3 : List (ℕ × ℕ)} {certs : List ShapeCert}\n"
            "    {a b : List (ℕ × ℕ)} (ha : certsOK3D m S g2 g3 certs a = true)\n"
            "    (hb : certsOK3D m S g2 g3 certs b = true) : certsOK3D m S g2 g3 certs (a ++ b) = true := by\n"
            "  simp only [certsOK3D_append, ha, hb, Bool.and_self]\n\n")
        k = s.index("/-- The certificate check of all listed shapes")
        s = s[:k] + helper + s[k:]
        s = s.replace("set_option maxRecDepth 100000", "set_option maxRecDepth 400000")
    return s

# Heartbeat rule (Phase 5.44, BLOCKED 11).  The default `maxHeartbeats 200000` is a per-declaration
# resource limit of the elaborator (it is not a logical assumption: no axiom is added).  For m >= 114
# the generated modules below need `set_option maxHeartbeats 2000000`; it goes on its own line directly
# after the first `set_option maxRecDepth 400000` line of the module:
#   * every Shapes, Certs and Data module;
#   * the Walk modules listed in HB_WALKS: Walk157 (an isDefEq timeout, Phase 5.43 run 3) and every
#     Walk >= 460 (the runs failed from there on).  Walk 1..459 except 157 built with the default.
# These sets are exactly the modules that were patched by hand in Phase 5.43 (commits 9151899,
# 47300ab, 490473d), so regeneration reproduces the verified tree byte for byte.
HB_MIN_M = 114
HB_LINE = "set_option maxHeartbeats 2000000\n"
def needs_heartbeats(path):
    if M < HB_MIN_M:
        return False
    b = os.path.basename(path)[len(f"MCycle{M}"):-len(".lean")]
    if b.startswith("Walk"):
        n = int(b[4:])
        return n == 157 or n >= 460
    return b.startswith(("Shapes", "Certs", "Data"))

def add_heartbeats(path, s):
    key = "set_option maxRecDepth 400000\n"
    if not needs_heartbeats(path) or "maxHeartbeats" in s:
        return s
    i = s.index(key) + len(key)     # raises if the module has no such line: then the rule must be revisited
    return s[:i] + HB_LINE + s[i:]

def post():
    for p in glob.glob(os.path.join(OUT, f"MCycle{M}*.lean")):
        s = open(p, encoding="utf-8").read()
        for a, b in [("import Collatz.MCycleChain3\n", "import Collatz.MCycleChain3D\n"),
                     (f"import Collatz.MCycleGrid{M}\n", "import Collatz.MCycleGrid111\n"),
                     ("import Collatz.MCycleGrid3_107\n", f"import MCycles.Grid3_{M}Def\n"),
                     (f"import Collatz.MCycle{M}", f"import MCycles.M{M}.MCycle{M}"),
                     ("grid3_107", f"grid3_{M}"), (f"grid{M}", "grid111"),
                     ("certsOK3", "certsOK3D"), ("mOK3", "mOK3D")]:
            s = s.replace(a, b)
        s = s.replace("certsOK3DD", "certsOK3D").replace("mOK3DD", "mOK3D")
        # m = 113 has 9290 listed shapes; a list literal that long needs more than Marshall's
        # maxRecDepth 100000 in the elaborator (stage 1 of run 48188320581 failed in MCycle113Def).
        if M >= 113:
            s = s.replace("set_option maxRecDepth 100000", "set_option maxRecDepth 400000")
        s = right_nest(s)
        s = add_heartbeats(p, s)
        s = s.replace("Generated by `research/scripts/mcycle105/gen105.py`", "Generated by `lean/scripts/gen_m.py` (wrapping Marshall's gen105/gen109/gen111)")
        open(p, "w", encoding="utf-8").write(s)

def main():
    sys.argv = [sys.argv[0], OUT, str(M)]
    G._main()
    post()

if __name__ == "__main__":
    sys.setrecursionlimit(int(os.environ.get("RECLIMIT", "3000000"))); threading.stack_size(250 * 2 ** 20)
    th = threading.Thread(target=main); th.start(); th.join()
