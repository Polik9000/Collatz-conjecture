"""Phase 5.46 checks (standard library only).

    python3 results/phase5.46/verify.py           # all checks, about 3 min (regenerates the benchmark in memory)
    python3 results/phase5.46/verify.py --quick   # skip the regeneration (about 1 s)

1. (full only) `gen_bench.py --check`: the run-1 layout regenerated in memory has the sha256 of the 11 files of
   revision 95cb2e5 (what run 49535065544 checked out); the 36 run-2 files in lean/dev and expected.json are exactly
   what the generator produces; every expected value agrees between the Python transliteration of the Lean
   definitions and independent reference code.
2. Run 1: parse_log.py on the saved log reproduces ci_results.json; exactly the 18 theorems listed in RUN1_OK are
   evidenced (axioms line in the right file, whitelisted axioms, kernel time), the other 18 are "not in log", no
   error line, no unexpected name.  The saved log equals the dev step of the full job log (timestamps cut).
3. Run 2 (if its log is saved): parse_log.py --layout run2 reproduces ci_results_run2.json, and the summary
   equals RUN2_SUMMARY (the statement made in the report); otherwise the run is reported as pending.
4. The merge-step operation counts in expected.json equal the closed form (1666 / 16666 iterations, ...).
5. model.py runs; its Join3 / variant-K ratio interval contains 1.0 at N = 845 and at N = 1,371 (wext = 0): the
   model can neither show a gain nor a loss against Join3 -- the statement made in the report.
"""
import json
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

RUN1_LOG = "ci_run_49535065544_dev.log"
RUN1_FULL = "ci_job_152509089872_full.log"
RUN1_OK = ["imp_base", "gen_1000", "sort_1000", "gen_10000", "sort_10000", "merge_1000", "merge_10000",
           "vP_106_W845_neg", "vG_106_W845", "vP_1078_W845", "vG_1078_W845", "vP_1078_W1371", "vG_1078_W1371",
           "vP_9016_W845", "vG_9016_W845", "range_325_1000", "range_325_9000", "range_1371_1000"]
RUN2_LOG = "ci_run_49542716006_dev.log"
RUN2_FULL = "ci_job_152535865259_full.log"
RUN2_SUMMARY = {"expected": 36, "checked": 36, "by_status": {"kernel-checked (log)": 36}}


def run(*args):
    return subprocess.run([sys.executable, *args], check=True, capture_output=True, text=True).stdout


def dev_step(full_log):
    """The 'Run lean/dev/*.lean' step of a full job log, GitHub timestamps cut."""
    full = open(full_log).read().splitlines()
    k = next(i for i, l in enumerate(full) if re.search(r"Z === dev/", l))
    end = next(i for i, l in enumerate(full) if l.endswith("Post job cleanup."))
    return [re.sub(r"^\d{4}-\d\d-\d\dT[\d:.]+Z ?", "", l) for l in full[k:end]]


def main():
    import parse_log
    if "--quick" not in sys.argv:
        out = run(os.path.join(HERE, "gen_bench.py"), "--check")
        assert "reproduced" in out, out
        print(out.strip())

    # 2. run 1
    assert dev_step(os.path.join(HERE, RUN1_FULL)) == open(os.path.join(HERE, RUN1_LOG)).read().splitlines(), \
        "saved run-1 log != dev step of the job log"
    before = open(os.path.join(HERE, "ci_results.json")).read()
    run(os.path.join(HERE, "parse_log.py"))
    after = open(os.path.join(HERE, "ci_results.json")).read()
    assert before == after, "ci_results.json is not reproduced by parse_log.py"
    res = json.loads(after)
    ok = [t["name"] for t in res["theorems"] if t["status"] == parse_log.OK]
    assert ok == RUN1_OK, ok
    assert res["summary"]["by_status"] == {parse_log.OK: 18, "not in log": 18}, res["summary"]
    assert not res["unexpected"] and all(not f["errors"] for f in res["files"].values())
    print("run 1 (49535065544): %d of %d theorems evidenced in the log, 18 not in log, no error lines"
          % (len(ok), len(res["theorems"])))

    # 3. run 2
    if RUN2_LOG:
        out2 = os.path.join(HERE, "ci_results_run2.json")
        assert dev_step(os.path.join(HERE, RUN2_FULL)) == open(os.path.join(HERE, RUN2_LOG)).read().splitlines(), \
            "saved run-2 log != dev step of the job log"
        before = open(out2).read()
        run(os.path.join(HERE, "parse_log.py"), "--layout", "run2", os.path.join(HERE, RUN2_LOG), out2)
        after = open(out2).read()
        assert before == after, "ci_results_run2.json is not reproduced by parse_log.py"
        res2 = json.loads(after)
        s = res2["summary"]
        assert s == RUN2_SUMMARY, s
        assert not res2["unexpected"] and all(not f["errors"] for f in res2["files"].values())
        assert all(f["cpu"] is not None for k, f in res2["files"].items() if k.startswith("SMJ46s_"))
        print("run 2 (49542716006): %d of %d theorems evidenced in the log, no error lines, CPU line in every file"
              % (s["checked"], s["expected"]))
    else:
        print("run 2: log not saved yet (pending)")

    # 4. mcnt counts
    import gen_bench
    exp = json.load(open(os.path.join(HERE, "expected.json")))
    for t in exp["theorems"]:
        if t["name"].startswith("merge_"):
            assert t["ops"] == gen_bench.mcnt_closed_form(t["n"]), t["name"]
    m = {t["name"]: t["ops"]["iterations"] for t in exp["theorems"] if t["name"] in ("merge_1000", "merge_10000")}
    assert m == {"merge_1000": 1666, "merge_10000": 16666}, m
    print("mcnt: 1666 / 16666 iterations (2000 / 20000 consumed elements) for n = 1000 / 10000")

    # 5. model
    import model
    _, rs = model.rows()
    for N in (845, 1371):
        r = [x for x in rs if x["N"] == N and x["wext"] == 0][0]
        lo, hi = r["join3"] / r["K"][1], r["join3"] / r["K"][0]
        assert lo < 1.0 < hi, (N, lo, hi)
        print("model: N = %d, Join3 / variant K = %.2f .. %.2f (contains 1)" % (N, lo, hi))
    print("all checks passed")


if __name__ == "__main__":
    main()
