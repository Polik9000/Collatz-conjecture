"""Phase 5.46: tests of results/phase5.46/parse_log.py (evidence rules) and of the mcnt operation counts."""
import json
import os
import sys
import tempfile
import unittest

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
P546 = os.path.join(ROOT, "results", "phase5.46")
sys.path.insert(0, P546)

import parse_log  # noqa: E402

EXPECTED = {"theorems": [
    dict(name="a_1", file="F1.lean", file_split="S00_a_1.lean", kind="x"),
    dict(name="b_2", file="F1.lean", file_split="S01_b_2.lean", kind="x"),
]}

STAT = '"4242 (lean) R 1 2 3 4 5 6 7 8 9 10 1234 56 0 0 20 0 1 0 100 1000 200"'


def block(name, kernel="12.5ms", axioms="depends on axioms: [propext]"):
    return ["typeclass inference of Decidable took 0.1ms", "type checking took %s" % kernel,
            "tactic execution of Lean.Parser.Tactic.decide took 0.25ms", "type checking took 0.06ms",
            "process pre-definitions took 0.09ms", "'SMJ46.%s' %s" % (name, axioms)]


def tail(wall="0:01.50"):
    return ["cumulative profiling times:", "\ttype checking 13ms", "\tCommand being timed: \"lake env lean f\"",
            "\tElapsed (wall clock) time (h:mm:ss or m:ss): %s" % wall,
            "\tMaximum resident set size (kbytes): 846000"]


def run2_log(a=None, b=None):
    a = block("a_1") if a is None else a
    b = block("b_2", axioms="does not depend on any axioms") if b is None else b
    return "\n".join(["=== dev/S00_a_1.lean"] + a + [STAT] + tail() +
                     ["=== dev/S01_b_2.lean"] + b + [STAT] + tail()) + "\n"


class ParseLogTest(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.exp = os.path.join(self.tmp.name, "expected.json")
        json.dump(EXPECTED, open(self.exp, "w"))

    def tearDown(self):
        self.tmp.cleanup()

    def go(self, text, layout="run2"):
        log = os.path.join(self.tmp.name, "dev.log")
        open(log, "w").write(text)
        return parse_log.run(log, layout, None, self.exp)

    def status(self, out):
        return {r["name"]: r["status"] for r in out["theorems"]}

    def test_good_log(self):
        out = self.go(run2_log())
        self.assertEqual(self.status(out), {"a_1": parse_log.OK, "b_2": parse_log.OK})
        self.assertAlmostEqual(out["theorems"][0]["kernel_s"], 0.0125)
        f = out["files"]["S00_a_1.lean"]
        self.assertEqual(f["wall"], 1.5)
        self.assertEqual(f["cpu"], dict(user_s=12.34, sys_s=0.56, cpu_s=12.9))

    def test_missing_log(self):
        with self.assertRaises(parse_log.LogError):
            parse_log.run(os.path.join(self.tmp.name, "nope.log"), "run2", None, self.exp)
        self.assertEqual(parse_log.main(["--layout", "run2", os.path.join(self.tmp.name, "nope.log"),
                                         os.path.join(self.tmp.name, "o.json")]), 2)
        self.assertFalse(os.path.exists(os.path.join(self.tmp.name, "o.json")))

    def test_empty_or_garbage_log(self):
        for text in ("", "   \n", "<html>404</html>\n"):
            with self.assertRaises(parse_log.LogError):
                self.go(text)

    def test_truncated_log(self):
        out = self.go("=== dev/S00_a_1.lean\n" + "\n".join(block("a_1")[:3]) + "\n")
        self.assertEqual(self.status(out), {"a_1": "not in log", "b_2": "not in log"})
        self.assertIsNone(out["files"]["S00_a_1.lean"]["wall"])

    def test_bad_axiom(self):
        out = self.go(run2_log(a=block("a_1", axioms="depends on axioms: [propext, sorryAx]")))
        self.assertEqual(self.status(out)["a_1"], "axiom not allowed")
        out = self.go(run2_log(a=block("a_1", axioms="depends on axioms: [Lean.ofReduceBool]")))
        self.assertEqual(self.status(out)["a_1"], "axiom not allowed")

    def test_duplicate_and_wrong_file(self):
        out = self.go(run2_log(b=block("a_1")))
        st = self.status(out)
        self.assertEqual(st["a_1"], "duplicate")
        self.assertEqual(st["b_2"], "not in log")
        out = self.go(run2_log(a=block("b_2"), b=block("a_1")))
        self.assertEqual(self.status(out), {"a_1": "wrong file", "b_2": "wrong file"})

    def test_layout_run1_file_membership(self):
        text = "\n".join(["=== dev/F1.lean"] + block("a_1") + block("b_2") + tail()) + "\n"
        self.assertEqual(self.status(self.go(text, "run1")), {"a_1": parse_log.OK, "b_2": parse_log.OK})
        self.assertEqual(self.status(self.go(text, "run2")), {"a_1": "wrong file", "b_2": "wrong file"})

    def test_no_kernel_time(self):
        a = [l for l in block("a_1") if not l.startswith("tactic execution")]
        self.assertEqual(self.status(self.go(run2_log(a=a)))["a_1"], "no kernel time")

    def test_time_not_borrowed_from_previous_theorem(self):
        b = [l for l in block("b_2") if not l.startswith("tactic execution")]
        text = "\n".join(["=== dev/F1.lean"] + block("a_1") + b + tail()) + "\n"
        st = self.status(self.go(text, "run1"))
        self.assertEqual(st, {"a_1": parse_log.OK, "b_2": "no kernel time"})

    def test_error_line(self):
        a = block("a_1") + ["dev/S00_a_1.lean:120:0: error: unknown identifier 'IO.FS.readFile'"]
        self.assertEqual(self.status(self.go(run2_log(a=a)))["a_1"], "file has errors")

    def test_unexpected_name(self):
        out = self.go(run2_log(b=block("b_2") + block("zz_9")))
        self.assertEqual(out["unexpected"], ["zz_9"])

    def test_saved_run1_log(self):
        out = parse_log.run(os.path.join(P546, "ci_run_49535065544_dev.log"), "run1", None)
        ok = {r["name"] for r in out["theorems"] if r["status"] == parse_log.OK}
        self.assertEqual(len(ok), 18)
        self.assertEqual(out["summary"]["by_status"], {parse_log.OK: 18, "not in log": 18})
        self.assertIn("vP_106_W845_neg", ok)
        self.assertEqual(out["unexpected"], [])

    def test_saved_run2_log(self):
        out = parse_log.run(os.path.join(P546, "ci_run_49542716006_dev.log"), "run2", None)
        self.assertEqual(out["summary"]["by_status"], {parse_log.OK: 36})
        self.assertEqual(out["unexpected"], [])
        cpu = out["files"]["SMJ46s_00_imp_base.lean"]["cpu"]
        self.assertEqual(cpu, dict(user_s=0.1, sys_s=0.09, cpu_s=0.19))
        # the same log read with the run-1 file assignment must not count as evidence
        self.assertEqual(parse_log.run(os.path.join(P546, "ci_run_49542716006_dev.log"), "run1", None)
                         ["summary"]["by_status"], {"wrong file": 36})


class McntCountTest(unittest.TestCase):
    def test_counts(self):
        exp = json.load(open(os.path.join(P546, "expected.json")))
        ops = {t["name"]: t["ops"] for t in exp["theorems"] if t["name"].startswith("merge_")}
        self.assertEqual(ops["merge_1000"]["iterations"], 1666)
        self.assertEqual(ops["merge_10000"]["iterations"], 16666)
        self.assertEqual(ops["merge_1000"]["consumed"], 2000)
        self.assertEqual(ops["merge_1000"]["comparisons"], 2998)
        self.assertEqual(ops["merge_10000"]["terminal"], 1)

    def test_independent_simulation(self):
        # independent of gen_bench.mcnt_trace: merge the two key sets top-down
        for n in (1, 2, 5, 100, 1000, 10000):
            a, b = set(range(0, 2 * n, 2)), set(range(0, 3 * n, 3))
            xs, ys = sorted(a, reverse=True), sorted(b, reverse=True)
            it = i = j = 0
            while i < len(xs) and j < len(ys):
                it += 1
                if xs[i] == ys[j]:
                    i += 1; j += 1
                elif ys[j] < xs[i]:
                    i += 1
                else:
                    j += 1
            self.assertEqual(it, len(a | b))
            self.assertEqual(it, 2 * n - ((2 * (n - 1)) // 6 + 1))


if __name__ == "__main__":
    unittest.main()
