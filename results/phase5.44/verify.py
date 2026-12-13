"""Phase 5.44 verifier (standard library only, about 10 s; do not pass -O).

Checks that every number printed in docs/preprint/main.tex agrees with the data in lean/ and results/, and that
the generator rule for `set_option maxHeartbeats` (lean/scripts/gen_m.py) describes exactly the files in lean/MCycles/M114.
The numbers in the preprint are the LaTeX macros between `% BEGIN VERIFIED MACROS` and `% END VERIFIED MACROS`
(`\\newcommand{\\vName}{value}`); this file recomputes every one of them from lean/ or results/ and compares.

Run:  python3 results/phase5.44/verify.py
Exact identity / finite computation: the counts, the Kceil values (read from the generated Lean data), the exact
ceilOK check (imported from results/phase5.43/verify.py) and the witness (exact integer arithmetic).
Heuristic: the cost table of part D (results/phase5.44/estimate.py); only its arithmetic is checked here.
"""
import glob
import importlib.util
import os
import re
import sys

if not __debug__:
    raise SystemExit("run without -O: the checks are assert statements")

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..")
LEAN = os.path.join(ROOT, "lean")
MC = os.path.join(LEAN, "MCycles")


def read(path):
    with open(os.path.join(ROOT, path), encoding="utf-8") as f:
        return f.read()


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, os.path.join(ROOT, path))
    mod = importlib.util.module_from_spec(spec)
    sys.modules[name] = mod
    spec.loader.exec_module(mod)
    return mod


def macros():
    tex = read("docs/preprint/main.tex")
    block = tex.split("% BEGIN VERIFIED MACROS")[1].split("% END VERIFIED MACROS")[0]
    d = dict(re.findall(r"\\newcommand\{\\v(\w+)\}\{([^}]*)\}", block))
    assert d, "no verified macros found"
    return tex, d


def main():
    tex, mac = macros()
    used = set()

    def check(name, value):
        got = mac[name]
        assert got == str(value), f"macro v{name} = {got!r} in main.tex, data say {value!r}"
        used.add(name)

    # --- Kceil of m = 112, 113, 114 (read from the generated data) and the exact ceilOK check of Phase 5.43
    v543 = load("v543", "results/phase5.43/verify.py")
    for m, nm in ((112, "KceilCXII"), (113, "KceilCXIII"), (114, "KceilCXIV")):
        kc = int(re.search(r"Kceil := (\d+)", read(f"lean/MCycles/M{m}/MCycle{m}Def.lean")).group(1))
        check(nm, kc)
        assert v543.ceil_ok(m, kc), f"ceilOK {m} must hold"
        assert not v543.ceil_ok(m, 10 ** 20)
    check("FareySegments", len(v543.SEGS))

    # --- shapes, nodes, modules of m = 114 (and 112, 113)
    for m in (112, 113, 114):
        d = read(f"lean/MCycles/M{m}/MCycle{m}Def.lean")
        shapes = int(re.search(r"(\d+) listed shape", d).group(1))
        nodes = int(re.search(r"Farey walk \((\d+) nodes\)", d).group(1))
        walks = len(glob.glob(os.path.join(MC, f"M{m}", f"MCycle{m}Walk*.lean")))
        certs = len(glob.glob(os.path.join(MC, f"M{m}", f"MCycle{m}Certs*.lean")))
        roman = {112: "CXII", 113: "CXIII", 114: "CXIV"}[m]
        check("Shapes" + roman, shapes)
        check("WalkMods" + roman, walks)
        check("CertMods" + roman, certs)
        if m == 114:
            check("NodesCXIV", nodes)
            dd = read("lean/MCycles/M114/MCycle114Data.lean")
            assert f"MCycle114Certs1..{certs}" in dd and f"MCycle114Walk1..{walks}" in dd
    check("FilesCXIV", len(glob.glob(os.path.join(MC, "M114", "*.lean"))))

    # --- the shape that forces the new point; the three-rise grid
    d = read("lean/MCycles/M114/MCycle114Def.lean")
    check("Kfail", 27444133206411171953)
    assert "27444133206411171953" in read("lean/MCycles/M114/MCycle114Shapes.lean")
    check("Pfail", 43497921996957973433)
    assert "43497921996957973433" in read("lean/MCycles/M114/MCycle114Shapes.lean")
    g114 = read("lean/MCycles/Grid3_114Def.lean")
    assert "grid3_113 ++ [(2141, 2159)]" in g114
    g113 = read("lean/MCycles/Grid3_113Def.lean")
    pts = re.findall(r"\((\d+), (\d+)\)", g113.split("def grid3_113")[1])
    assert [tuple(map(int, p)) for p in pts] == [(731, 747), (767, 785), (845, 866), (1185, 1203), (1244, 1268), (1371, 1390)]
    check("NewPoints", len(pts) + 1)
    check("Nnew", 2141)
    check("Bnew", 2159)

    # --- sharpness: the witness of results/phase5.43 (2159 passes by the Lean proof, 2158 fails by this witness)
    wit = [l for l in open(os.path.join(ROOT, "results", "phase5.43", "witness_2141_2159.txt")) if not l.startswith("#")]
    n = int(wit[0])
    assert n % 2 == 1 and n < 2 ** 2141
    ks = []
    x = n
    for _ in range(3):
        k = ((x + 1) & -(x + 1)).bit_length() - 1
        ks.append(k)
        x = 3 ** k * ((x + 1) >> k) - 1
        x >>= ((x & -x).bit_length() - 1)
    assert ks == [1240, 707, 212] and sum(ks) == 2159, ks
    check("RiseA", ks[0])
    check("RiseB", ks[1])
    check("RiseC", ks[2])

    # --- J2141 certificate modules
    j = glob.glob(os.path.join(MC, "J2141", "*.lean"))
    cm = len([p for p in j if re.search(r"/C\d+\.lean$", p)])
    ym = len([p for p in j if re.search(r"/Y\d+\.lean$", p)])
    check("JCmods", cm)
    check("JYmods", ym)
    check("JFiles", len(j))
    check("JBytesMB", round(sum(os.path.getsize(p) for p in j) / 1e6))

    # --- pinned dependency
    lake = read("lean/lakefile.toml")
    commit = re.search(r'rev = "([0-9a-f]{40})"', lake).group(1)
    assert commit in read("lean/lake-manifest.json")
    check("MarshallCommit", commit)
    check("MarshallShort", commit[:7])
    check("AlickCommit", "d18959450f9acb5c0fa8c54310bc799a636d7db4")
    assert "d18959450f9acb5c0fa8c54310bc799a636d7db4" in lake

    # --- the heartbeat rule of gen_m.py describes exactly the files of lean/MCycles/M114
    gm = read("lean/scripts/gen_m.py")
    assert "set_option maxHeartbeats 2000000" in gm
    nhb = 0
    for p in glob.glob(os.path.join(MC, "M114", "*.lean")):
        b = os.path.basename(p)[len("MCycle114"):-5]
        s = open(p, encoding="utf-8").read()
        want = (b.startswith("Walk") and (int(b[4:]) == 157 or int(b[4:]) >= 460)) or b.startswith(("Shapes", "Certs", "Data"))
        has = "set_option maxHeartbeats 2000000\n" in s
        assert want == has, (b, want, has)
        nhb += has
    check("HeartbeatFiles", nhb)

    # --- cost figures quoted from the Phase 5.43 report (text of the report is the source)
    r543 = read("docs/phase5.43-report.md")
    for needle in ("run 49115383035", "about 74 runner-hours", "about 17 h wall", "2 h 53 min wall"):
        assert needle in r543, needle
    check("OldRun", 49115383035)
    check("OldRunnerH", 74)

    # --- part D (heuristic): arithmetic of the table and its use in the preprint
    est = load("est", "results/phase5.44/estimate.py")
    rows = est.table()
    assert [r["m"] for r in rows] == list(range(115, 122))
    for r in rows:
        assert abs(r["low_h"] - (r["gen_h"] + r["lean_h"] + r["walk_cert_h"])) < 1e-6 * r["low_h"]
        assert r["high_h"] >= r["low_h"]
    byn = {r["m"]: r for r in rows}
    check("NeedCXV", byn[115]["N"])
    check("NeedCXXI", byn[121]["N"])
    check("CostCXVlow", int(round(byn[115]["low_h"], -1)))
    check("CostCXVhigh", int(round(byn[115]["high_h"], -1)))
    check("ShapesCXXI", byn[121]["shapes"])
    assert est.KNOWN_NEED[114] == 2141 and est.KNOWN_NEED[113] == 1371

    # --- the table of part D in main.tex is exactly the output of estimate.py
    table = tex.split("% BEGIN TABLE\n")[1].split("\n% END TABLE")[0]
    assert table == est.latex_rows(), "table of main.tex differs from estimate.py"

    # --- every macro of main.tex must be used by a check (no dead numbers) and the CLEAN build numbers
    #     (if present) are read from docs/phase5.44-report.md
    unused = set(mac) - used - set(OPTIONAL)
    assert not unused, f"macros not checked: {sorted(unused)}"
    # numbers of the clean build, filled in after the run; they must equal those of the report
    rep = read("docs/phase5.44-report.md")
    for name in OPTIONAL:
        if name in mac:
            assert re.search(r"\b" + re.escape(mac[name]) + r"\b", rep), f"v{name}={mac[name]} not found in the report"
    # all macros are used in main.tex at least once outside the definition block
    body = tex.split("% END VERIFIED MACROS")[1]
    for name in mac:
        assert "\\v" + name in body, f"macro v{name} never used"
    print("all checks passed")


OPTIONAL = ("CleanWallH", "CleanRunnerH", "CleanCpuH", "CleanPeakGB", "CleanStages", "CleanRun")

if __name__ == "__main__":
    main()
