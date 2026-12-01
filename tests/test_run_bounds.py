"""Tests for Phase 3 run-growth bounds (docs/run-growth-bounds.md)."""
import csv
import math
import unittest
from fractions import Fraction
from itertools import product
from pathlib import Path

from collatz_research import run_bounds as rb
from collatz_research.parity_words import odd_runs, parity_word_of

CENSUS = Path(__file__).resolve().parents[1] / "results" / "phase2" / "parity_word_pruned_J80.csv"


def census():
    with CENSUS.open(encoding="utf-8") as f:
        return [(int(r["n"]), int(r["j"])) for r in csv.DictReader(f)]


def brute_paradoxical(j_max):
    """All paradoxical (n, j), j <= j_max, by direct scan of n < 2^j (Thm 2.1)."""
    out = []
    for j in range(1, j_max + 1):
        for n in range(3, 1 << j):
            w = parity_word_of(n, j)
            q = w.count("1")
            if 3**q < (1 << j) and rb.orbit(n, j)[-1] >= n:
                out.append((n, j))
    return out


class WordStructureTests(unittest.TestCase):
    def test_runs(self):
        self.assertEqual(rb.one_runs("0110100111"), [(1, 2), (4, 1), (7, 3)])
        self.assertEqual(rb.zero_runs("0110100111"), [(0, 1), (3, 1), (5, 2)])
        for bits in product("01", repeat=10):
            w = "".join(bits)
            self.assertEqual(len(rb.one_runs(w)), odd_runs(w))
            self.assertLessEqual(len(rb.zero_runs(w)), len(rb.one_runs(w)) + 1)


class ShiftedDynamicsTests(unittest.TestCase):
    """PO-0 on actual orbits."""

    def test_po0_runs_and_zero_steps(self):
        for n in range(1, 3000):
            j = 40
            xs = rb.orbit(n, j)
            w = "".join("1" if x & 1 else "0" for x in xs[:j])
            for t, beta in rb.one_runs(w):
                z = xs[t] + 1
                self.assertEqual(z % (1 << beta), 0)  # 2^beta | z_t
                self.assertEqual(xs[t + beta] + 1, 3**beta * z >> beta)
                self.assertLessEqual(beta, rb.B(z))
                self.assertLessEqual(xs[t + beta] + 1, rb.phi(z))
                # real form z_{t+beta} <= z_t^theta, via the certified upper theta
                self.assertLessEqual(math.log2(xs[t + beta] + 1), float(rb.THETA[1]) * math.log2(z) + 1e-9)
            for t in range(j):
                if w[t] == "0":
                    self.assertLessEqual(xs[t + 1] + 1, xs[t] + 1)


class GainLemmaTests(unittest.TestCase):
    """PO-1(b) exactly on all orbits, PO-1(c)/PO-2 on paradoxical data."""

    def test_zero_run_bound_exact(self):
        for n in range(1, 2000):
            j = 30
            xs = rb.orbit(n, j)
            w = "".join("1" if x & 1 else "0" for x in xs[:j])
            for u, c in rb.zero_runs(w):
                s = sum(Fraction(1, xs[t] + 1) for t in range(u, u + c))
                self.assertLess(s, Fraction(1, xs[u + c]))
                for t in range(u, u + c + 1):  # z_t - 1 = 2^{end-t}(w-1)
                    self.assertEqual(xs[t], (1 << (u + c - t)) * xs[u + c])

    def _check_sequence(self, n, j):
        d = rb.sequence_diagnostics(n, j)
        self.assertTrue(d["x_s_le_X"], d)
        self.assertTrue(d["q_le_Q"], d)
        self.assertTrue(d["n_plus_1_le_start_bound"], d)
        self.assertTrue(d["int_lambda_lt_k_plus_1"], d)
        self.assertLessEqual(d["zero_runs"], d["runs"] + 1)
        # certified Lambda < sum_r 1/x_{eps_r}: compare an upper bound of Lambda
        word = parity_word_of(n, j)
        q = word.count("1")
        lam_hi = j * rb.LN2[1] - q * rb.LN3[0]
        ends = rb.zero_run_end_values(n, j)
        self.assertLess(lam_hi, sum(Fraction(1, x) for _, x in ends))

    def test_all_paradoxical_j_le_14_bruteforce(self):
        seqs = brute_paradoxical(14)
        self.assertEqual(sorted(seqs), sorted([(7, 8), (9, 8), (18, 8), (19, 8), (25, 8)]))
        for n, j in seqs:
            self._check_sequence(n, j)

    def test_census_j_le_80(self):
        for n, j in census():
            self._check_sequence(n, j)


class ChainTests(unittest.TestCase):
    """PO-3: monotonicity and domination of the integer chain."""

    def test_phi_monotone(self):
        prev = rb.phi(1)
        for Z in range(2, 20000):
            cur = rb.phi(Z)
            self.assertGreaterEqual(cur, prev)
            self.assertGreaterEqual(cur, Z)
            prev = cur

    def test_chain_ge_relaxed_ge_exact(self):
        """chain >= relaxed_dp >= exact_runs on Z < 2^14, r <= 5 (plan rev. 3, sec. 2)."""
        Zmax = 1 << 14
        for r in range(6):
            memo = {}
            ex_ones, ex_reach = rb.exact_runs_table(Zmax - 1, r)
            for Z in range(1, Zmax):
                ones, reach = rb.chain(Z, r)
                o, rc = rb.relaxed_dp(Z, r, memo)
                self.assertGreaterEqual(ones[r], o)
                self.assertGreaterEqual(reach[r], rc)
                self.assertGreaterEqual(o, ex_ones[Z], (Z, r))
                self.assertGreaterEqual(rc, ex_reach[Z], (Z, r))

    def test_exact_runs_small_cases(self):
        # z = 2 (x = 1): run of length 1 (1 -> 2), so one 1 and reach z = 3
        self.assertEqual(rb.exact_runs(2, 1), (1, 3))
        self.assertEqual(rb.exact_runs(5, 0), (0, 5))

    def test_chain_dominates_actual_segments(self):
        # every aligned segment starting at a run start with z <= Z
        for n in range(1, 4000):
            j = 60
            xs = rb.orbit(n, j)
            w = "".join("1" if x & 1 else "0" for x in xs[:j])
            runs = rb.one_runs(w)
            for i, (t, _) in enumerate(runs):
                Z = xs[t] + 1
                for r in range(1, 5):
                    seg = runs[i:i + r]
                    if len(seg) < r or seg[-1][0] + seg[-1][1] >= j:
                        break
                    ones, reach = rb.chain(Z, r)
                    self.assertLessEqual(sum(b for _, b in seg), ones[r])
                    end = seg[-1][0] + seg[-1][1]
                    self.assertLessEqual(max(xs[t:end + 1]) + 1, reach[r])

    def test_chain_dominates_arbitrary_aligned_intervals(self):
        """Intervals may start inside zero-runs; the last run may be cut at j."""
        for n in range(1, 2500):
            j = 70
            xs = rb.orbit(n, j)
            w = "".join("1" if x & 1 else "0" for x in xs[:j])
            for t in range(j):
                if t > 0 and w[t - 1] == "1" and w[t] == "1":
                    continue  # t inside a run: not an aligned start
                ones_seen, runs_seen, zmax = 0, 0, xs[t] + 1
                ones, reach = rb.chain(xs[t] + 1, 6)
                for u in range(t, j):  # [t, u+1) aligned iff it does not cut a run, or u+1 == j
                    if w[u] == "1":
                        ones_seen += 1
                        if u == t or w[u - 1] == "0":
                            runs_seen += 1
                    zmax = max(zmax, xs[u + 1] + 1)
                    if runs_seen > 6:
                        break
                    aligned_end = (u + 1 == j) or not (w[u] == "1" and w[u + 1] == "1")
                    if aligned_end:
                        self.assertLessEqual(ones_seen, ones[runs_seen])
                        self.assertLessEqual(zmax, reach[runs_seen])

    def test_Q_monotone_in_k_with_Zstar_varying(self):
        """Lemma 5.4 with Z*(j,q,k) varying in k."""
        for j in range(2, 200):
            for q in range(1, j):
                if 3**q >= 2**j:
                    break
                vals, xs_ = [], []
                for k in range(1, 9):
                    Zs = rb.small_time_bound(j, q, k) + 1
                    vals.append(rb.chain_bound(Zs, k)[0])
                    xs_.append(Zs)
                self.assertEqual(vals, sorted(vals), (j, q))
                self.assertEqual(xs_, sorted(xs_), (j, q))


class CertifiedArithmeticTests(unittest.TestCase):
    def test_enclosures(self):
        for x, ref in [(2, math.log(2)), (3, math.log(3)), (10, math.log(10)),
                       (12345, math.log(12345)), (Fraction(7, 5), math.log(1.4))]:
            lo, hi = rb.ln_enclosure(Fraction(x))
            self.assertLessEqual(float(lo), ref + 1e-15)
            self.assertGreaterEqual(float(hi), ref - 1e-15)
            self.assertLess(hi - lo, Fraction(1, 1 << 100))

    def test_theta_integer_certificates(self):
        for c in rb.theta_integer_checks():
            self.assertTrue(c["consistent_with_enclosure"], c)
        self.assertLess(rb.THETA[0], rb.THETA[1])
        self.assertLess(rb.THETA[1] - rb.THETA[0], Fraction(1, 1 << 100))

    def test_rhin_thresholds_certified_and_bracketed(self):
        """J(k) certificate plus an independent 80-digit bracket F(J-1) < 0 < F(J)."""
        from decimal import Decimal, getcontext
        getcontext().prec = 80
        ln2, ln3 = Decimal(2).ln(), Decimal(3).ln()
        th = ln3 / ln2

        def F(j, k):
            G = sum(th**i for i in range(k))
            return ((j * ln2 - (k + 1)) / ln3
                    - G * (Decimal(k + 2).ln() / ln2 + Decimal(133) / 10 * Decimal(j).ln() / ln2))

        expected = [160, 502, 1112, 2165, 3954, 6964, 12001, 20392]
        for k, J in enumerate(expected, start=1):
            r = rb.certified_rhin_threshold(k)
            self.assertEqual(r["J"], J)
            self.assertGreater(Fraction(r["certificate_F_lower_at_J"]), 0)
            self.assertGreater(rb.F_lower(J, k), 0)
            self.assertGreaterEqual(J, Fraction(r["certificate_j_mono_upper"]))
            self.assertLess(F(J - 1, k), 0)
            self.assertGreater(F(J, k), 0)
            self.assertLessEqual(rb.F_lower(J, k), F(J, k) + Decimal("1e-60"))

    def test_F_lower_is_a_lower_bound_everywhere(self):
        for k in (1, 3, 8):
            for j in (1, 2, 5, 10, 30, 100, 1000):
                lo = rb.F_lower(j, k)
                true = ((j * math.log(2) - (k + 1)) / math.log(3)
                        - sum(math.log2(3) ** i for i in range(k))
                        * (math.log2(k + 2) + 13.3 * math.log2(j)))
                self.assertLessEqual(float(lo), true + 1e-9, (j, k))

    def test_asymptotic_constant(self):
        a = rb.asymptotic_constant()
        self.assertTrue(a["side_condition_a"] and a["side_condition_b"])
        self.assertLess(a["C_upper"], 9.5)


class ClassificationTests(unittest.TestCase):
    def test_small_K_against_census(self):
        cen = census()
        for K in (1, 2, 3, 4):
            res = rb.classify_up_to_runs(K)
            self.assertEqual(res["status"], "COMPLETE")
            self.assertTrue(all(c["completed"] for c in res["cells"]))
            got = {(r["n"], r["j"]) for r in res["sequences"]}
            want = {(n, j) for n, j in cen if odd_runs(parity_word_of(n, j)) <= K}
            self.assertEqual(got, want, K)
        self.assertEqual(len(want), 5)

    def test_cell_92_58_exhaustive(self):
        k_all = min(58, 92 - 58 + 1)
        cell = [{"j": 92, "q": 58, "X": rb.small_time_bound(92, 58, k_all), "Q": 0, "forced": True}]
        scan = rb.scan_cells(cell, k_all)
        self.assertEqual(scan["status"], "COMPLETE")
        found = [r for r in scan["found"] if r["q"] == 58]
        # R-T (arXiv v5) Appendix C lists exactly these starts for (92, 58)
        self.assertEqual(sorted(r["n"] for r in found), [3567, 4491, 4513, 4521, 4551])
        self.assertEqual(min(r["runs"] for r in found), 22)


    def test_budget_is_enforced(self):
        res = rb.classify_up_to_runs(3, budget_steps=10)
        self.assertEqual(res["status"], "OVER_BUDGET")
        self.assertFalse(any(c["completed"] for c in res["cells"]))
        res = rb.classify_up_to_runs(3, max_seconds=0.0)
        self.assertIn(res["status"], ("INCOMPLETE", "COMPLETE"))
        if res["status"] == "INCOMPLETE":
            self.assertFalse(all(c["completed"] for c in res["cells"]))


class DirectionATests(unittest.TestCase):
    def test_rotation_covariance(self):
        for j in range(2, 15):
            for bits in product("01", repeat=j):
                self.assertTrue(rb.rotation_covariance_holds("".join(bits)))

    def test_defect_decomposition(self):
        for n, j in census()[:120]:
            self.assertTrue(rb.defect_decomposition_holds(n, j))


if __name__ == "__main__":
    unittest.main()
