"""Phase 5.46 checks (standard library only).

    python3 results/phase5.46/verify.py           # all checks, about 2.5 min (regenerates the benchmark in memory)
    python3 results/phase5.46/verify.py --quick   # skip the regeneration (about 1 s)

1. (full only) `gen_bench.py --check`: the Lean files lean/dev/SMJ46_*.lean and expected.json are exactly what the
   generator produces, and every expected value agrees between the Python transliteration of the Lean definitions
   and independent reference code (sorted(), pow(), phase5.45 smj.validate_S / smj.range_test).
2. parse_log.py on the saved CI log reproduces ci_results.json; 18 theorems carry a `#print axioms` line, no
   `error` line is in the saved log, and the negative control vP_106_W845_neg is among the checked ones.
3. model.py runs and its Join3 / variant-K ratio interval at N = 845 lies below 1.0 at the upper end (no measured
   or modelled speed-up there) -- the statement made in the report.
"""
import json
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))


def run(*args):
    return subprocess.run([sys.executable, *args], check=True, capture_output=True, text=True).stdout


def main():
    if "--quick" not in sys.argv:
        out = run(os.path.join(HERE, "gen_bench.py"), "--check")
        assert "reproduced" in out, out
        print(out.strip())
    before = open(os.path.join(HERE, "ci_results.json")).read()
    run(os.path.join(HERE, "parse_log.py"))
    after = open(os.path.join(HERE, "ci_results.json")).read()
    assert before == after, "ci_results.json is not reproduced by parse_log.py"
    res = json.loads(after)
    ok = [t["name"] for t in res["theorems"] if t["kernel_s"] is not None]
    assert len(ok) == 18, ok
    assert "vP_106_W845_neg" in ok
    assert all(not f["errors"] for f in res["files"].values())
    print("parse_log: %d of %d theorems kernel-checked in the log, no error lines" % (len(ok), len(res["theorems"])))
    sys.path.insert(0, HERE)
    import model
    _, rs = model.rows()
    r845 = [r for r in rs if r["N"] == 845 and r["wext"] == 0][0]
    assert r845["join3"] / r845["K"][0] < 1.0
    print("model: N = 845, Join3 / variant K = %.2f .. %.2f" % (r845["join3"] / r845["K"][1], r845["join3"] / r845["K"][0]))
    print("all checks passed")


if __name__ == "__main__":
    main()
