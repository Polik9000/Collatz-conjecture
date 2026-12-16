"""Phase 5.47: quick regression tests (no Lean needed) of the packed-certificate mirrors, the measurements file and the model."""
import json, os, random, re, subprocess, sys, unittest
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
P547 = os.path.join(ROOT, "results", "phase5.47"); sys.path.insert(0, os.path.join(ROOT, "results", "phase5.46"))
sys.path.insert(0, P547)
import evidence  # noqa: E402
import gen_bench as G  # noqa: E402


class Phase547(unittest.TestCase):
    def test_verify_quick(self):
        r = subprocess.run([sys.executable, os.path.join(P547, "verify.py"), "--quick"], capture_output=True, text=True)
        self.assertEqual(r.returncode, 0, r.stdout + r.stderr)

    def test_brev32_equals_rev(self):
        rnd = random.Random(5)
        for w in range(1, 33):
            for _ in range(20):
                x = rnd.getrandbits(w)
                self.assertEqual(int(format(x, "032b")[::-1], 2) >> (32 - w), G.rev(x, w))

    def test_negative_controls_are_theorems_about_false(self):
        for f in ("R_pack9_neg_spaced_9000", "V_pk2neg_9016", "V_vT2neg_1078", "V_vT2neg_9016"):
            t = open(os.path.join(P547, "exp_range", f + ".lean")).read()
            self.assertRegex(t, r"theorem \w+ : .* = false := by")

    def test_measurements_have_no_failed_run(self):
        for r in json.load(open(os.path.join(P547, "measurements.json"))):
            self.assertEqual(r.get("rc", 0), 0, r["label"])

    def test_model_output_consistent(self):
        m = json.load(open(os.path.join(P547, "model_out.json")))
        for d in m["rows"]:
            for basis in ("kernel_basis", "cpu_basis"):
                x = d[basis]
                self.assertLess(x["Cprime"][0], x["Cprime"][1])
                self.assertLess(x["K"][0], x["K"][1])
                self.assertGreater(x["K"][0], x["Cprime"][0])   # kernel sorting is never cheaper than the validated certificate
        r845 = [d for d in m["rows"] if d["N"] == 845][0]
        self.assertLess(r845["cpu_basis"]["ratio_mid"][0], r845["cpu_basis"]["ratio_mid"][1])


def good(label="exp_x_a", **kw):
    r = dict(label=label, rc=0, wall_s=1.0, user_s=1.0, sys_s=0.1, maxrss_kb=10, kind="lean", profile_s={"type checking": 0.5},
             kernel_s=0.5, error_lines=0, axioms=["does not depend on any axioms"])
    r.update(kw); return r


class EvidenceRules(unittest.TestCase):
    def probs(self, recs, expected=False):
        return evidence.check(recs, None, expected=expected)

    def test_good_record_and_setup_record(self):
        self.assertEqual(self.probs([good(), dict(label="build_Join3", rc=0, kind="setup")]), [])

    def test_missing_return_code(self):
        r = good(); del r["rc"]
        self.assertTrue(any("missing return code" in p for p in self.probs([r])))

    def test_nonzero_return_code(self):
        self.assertTrue(any("rc 1" in p for p in self.probs([good(rc=1)])))

    def test_missing_log(self):
        self.assertTrue(any("log missing" in p for p in self.probs([good(log_missing=True)])))

    def test_missing_profiler_evidence(self):
        self.assertTrue(any("no profiler" in p for p in self.probs([good(profile_s={}, kernel_s=None)])))

    def test_missing_axioms_line_for_theorem_but_not_for_join3_module(self):
        self.assertTrue(any("axioms" in p for p in self.probs([good(axioms=[])])))
        self.assertEqual(self.probs([good("join3_325_r1_Data", axioms=[])]), [])

    def test_forbidden_axiom(self):
        self.assertTrue(any("axioms" in p for p in self.probs([good(axioms=["depends on axioms: [sorryAx]"])])))

    def test_duplicate_label(self):
        self.assertTrue(any("duplicate" in p for p in self.probs([good(), good()])))

    def test_missing_expected_module(self):
        recs = [good("join3_325_r1_" + m) for m in evidence.J325[:-1]]
        self.assertTrue(any("join3_325_r1_All" in p for p in self.probs(recs, expected=True)))

    def test_error_lines(self):
        self.assertTrue(any("error" in p for p in self.probs([good(error_lines=2)])))

    def test_saved_measurements_are_complete(self):
        recs = json.load(open(os.path.join(P547, "measurements.json")))
        self.assertEqual(evidence.check(recs, os.path.join(P547, "exp_range")), [])

    def test_collect_exit_code_on_missing_log(self):
        import tempfile, shutil
        d = tempfile.mkdtemp()
        try:
            for f in ("collect.py", "evidence.py"): shutil.copy(os.path.join(P547, f), d)
            open(os.path.join(d, "ledger.jsonl"), "w").write(json.dumps(dict(label="exp_x_a", rc=0, wall_s=1, user_s=1, sys_s=0, maxrss_kb=1)) + "\n")
            r = subprocess.run([sys.executable, os.path.join(d, "collect.py")], capture_output=True, text=True)
            self.assertNotEqual(r.returncode, 0); self.assertIn("log missing", r.stdout)
        finally:
            shutil.rmtree(d)


if __name__ == "__main__":
    unittest.main()
