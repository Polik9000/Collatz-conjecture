"""Phase 5.47: quick regression tests (no Lean needed) of the packed-certificate mirrors, the measurements file and the model."""
import json, os, random, re, subprocess, sys, unittest
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
P547 = os.path.join(ROOT, "results", "phase5.47"); sys.path.insert(0, os.path.join(ROOT, "results", "phase5.46"))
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


if __name__ == "__main__":
    unittest.main()
