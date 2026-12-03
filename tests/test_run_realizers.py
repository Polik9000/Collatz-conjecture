"""Tests for Phase 4 run-realizer arithmetic (docs/run-realizer-arithmetic.md).

The oracle functions below are deliberately independent of the module under
test: they iterate T directly and parse runs character by character.
"""
import csv
import random
import unittest
from fractions import Fraction
from itertools import product
from math import comb
from pathlib import Path

from collatz_research import run_realizers as rr

KNOWN = Path(__file__).resolve().parents[1] / "results" / "phase3" / "known_sequences_diagnostics.csv"


def T(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def oracle_window(n, j):
    xs = [n]
    for _ in range(j):
        xs.append(T(xs[-1]))
    word = "".join(str(x % 2) for x in xs[:j])
    return xs, word


def oracle_runs(word):
    """[(start, length)] of maximal runs of '1', parsed independently."""
    out, t = [], 0
    while t < len(word):
        if word[t] == "1":
            s = t
            while t < len(word) and word[t] == "1":
                t += 1
            out.append((s, t - s))
        else:
            t += 1
    return out


def known():
    with KNOWN.open(encoding="utf-8") as f:
        return [(int(r["n"]), int(r["j"])) for r in csv.DictReader(f)]


class ModelTests(unittest.TestCase):
    """Theorem L1 (exact run-realizer model)."""

    def test_decomposition_matches_oracle_all_small_windows(self):
        for j in range(1, 11):
            for n in range(1, 1 << j):
                xs, word = oracle_window(n, j)
                runs = oracle_runs(word)
                if not runs:
                    continue
                rd = rr.run_decomposition(n, j)
                self.assertEqual(rd.starts, tuple(s for s, _ in runs))
                self.assertEqual(rd.betas, tuple(b for _, b in runs))
                self.assertEqual(rd.alpha0 + sum(rd.betas) + sum(rd.alphas), j)
                for (s, b), y in zip(runs, rd.ys):
                    self.assertEqual((xs[s] + 1), (2**b) * y)
                ok, why = rr.check_realization(rd.alpha0, rd.betas, rd.alphas, rd.ys)
                self.assertTrue(ok, (n, j, why))
                self.assertEqual(rr.start_from_realizers(rd.alpha0, rd.betas, rd.ys), n)
                self.assertEqual(rr.endpoint_z(rd.betas, rd.alphas, rd.ys), xs[-1] + 1)

    def test_internal_realizers_are_odd_and_recurrence(self):
        for n in range(1, 3000):
            rd = rr.run_decomposition(n, 40)
            for i in range(rd.k - 1):
                a, b, b2 = rd.alphas[i], rd.betas[i], rd.betas[i + 1]
                self.assertEqual(rd.ys[i] % 2, 1)
                self.assertEqual(2 ** (a + b2) * rd.ys[i + 1], 3**b * rd.ys[i] + 2**a - 1)
                # exact valuation alpha_i = v2(3^b y - 1)
                w = 3**b * rd.ys[i] - 1
                self.assertEqual(w % 2**a, 0)
                self.assertEqual((w // 2**a) % 2, 1)
                self.assertTrue(rr.linear_form_holds(a, b, b2, rd.ys[i], rd.ys[i + 1]))

    def test_boundary_final_realizer_may_be_even(self):
        # 7 -> 11 -> 17: z_0 = 8, window j = 2 ends inside the run of three ones.
        rd = rr.run_decomposition(7, 2)
        self.assertEqual((rd.alpha0, rd.betas, rd.alphas, rd.ys), (0, (2,), (0,), (2,)))
        self.assertTrue(rr.check_realization(0, (2,), (0,), (2,))[0])
        # ... but an even final realizer is impossible once a zero follows.
        self.assertFalse(rr.check_realization(0, (2,), (1,), (2,))[0])

    def test_boundary_leading_zeros_and_single_run(self):
        rd = rr.run_decomposition(12, 3)  # 12 -> 6 -> 3: word 001
        self.assertEqual((rd.alpha0, rd.betas, rd.alphas), (2, (1,), (0,)))
        self.assertEqual(rd.ys, (2,))
        self.assertEqual(rr.start_from_realizers(2, (1,), (2,)), 12)

    def test_sufficiency_random_constructions(self):
        """Any data passing check_realization is the run data of its start."""
        rng = random.Random(4)
        built = 0
        while built < 300:
            k = rng.randint(1, 5)
            a0 = rng.randint(0, 3)
            y = 2 * rng.randint(0, 200) + 1
            betas, alphas, ys = [rng.randint(1, 6)], [], [y]
            ok = True
            for _ in range(k - 1):
                b = betas[-1]
                w = 3**b * ys[-1] - 1
                a = (w & -w).bit_length() - 1
                x = w >> a
                z = x + 1
                b2 = (z & -z).bit_length() - 1
                alphas.append(a)
                betas.append(b2)
                ys.append(z >> b2)
            w = 3 ** betas[-1] * ys[-1] - 1
            amax = (w & -w).bit_length() - 1
            alphas.append(rng.randint(0, amax))
            good, why = rr.check_realization(a0, betas, alphas, ys)
            self.assertTrue(good, why)
            n = rr.start_from_realizers(a0, betas, ys)
            j = a0 + sum(betas) + sum(alphas)
            xs, word = oracle_window(n, j)
            expect = "0" * a0 + "".join("1" * b + "0" * a for b, a in zip(betas, alphas))
            self.assertEqual(word, expect)
            self.assertEqual(rr.endpoint_z(betas, alphas, ys), xs[-1] + 1)
            built += 1

    def test_necessity_mutations_rejected(self):
        rd = rr.run_decomposition(27, 30)
        a0, b, a, y = rd.alpha0, list(rd.betas), list(rd.alphas), list(rd.ys)
        self.assertTrue(rr.check_realization(a0, b, a, y)[0])
        y2 = y[:]
        y2[1] += 2
        self.assertFalse(rr.check_realization(a0, b, a, y2)[0])
        a2 = a[:]
        a2[0] = 0
        self.assertFalse(rr.check_realization(a0, b, a2, y)[0])
        y3 = y[:]
        y3[0] += 1  # even internal realizer
        self.assertFalse(rr.check_realization(a0, b, a, y3)[0])

    def test_paradox_from_realizers_on_known(self):
        ks = known()
        self.assertEqual(len(ks), 593)
        for n, j in ks:
            rd = rr.run_decomposition(n, j)
            self.assertTrue(rr.is_paradoxical_from_realizers(rd.alpha0, rd.betas, rd.alphas, rd.ys))

    def test_paradox_from_realizers_matches_direct(self):
        for j in range(1, 13):
            for n in range(1, 1 << j):
                xs, word = oracle_window(n, j)
                if "1" not in word:
                    continue
                q = word.count("1")
                direct = n >= 3 and 3**q < 2**j and xs[-1] >= n
                rd = rr.run_decomposition(n, j)
                self.assertEqual(
                    rr.is_paradoxical_from_realizers(rd.alpha0, rd.betas, rd.alphas, rd.ys), direct)


class CongruenceTests(unittest.TestCase):
    """Theorem L2 (congruence completeness, realizer progression)."""

    def test_three_adic_class_and_backward(self):
        for j in range(1, 11):
            for n in range(1, 1 << j):
                xs, word = oracle_window(n, j)
                c, M = rr.three_adic_endpoint_class(word)
                self.assertEqual(M, 3 ** word.count("1"))
                self.assertEqual(xs[-1] % M, c)
                self.assertEqual(rr.backward_start(word, xs[-1]), n)

    def test_backward_exactly_on_class(self):
        for word in ("1", "10", "0110", "1101001", "11101001"):
            c, M = rr.three_adic_endpoint_class(word)
            for m in range(1, 4 * M + 3):
                n = rr.backward_start(word, m)
                if m % M == c:
                    self.assertIsNotNone(n)
                    self.assertEqual(oracle_window(n, len(word))[1], word)
                    self.assertEqual(oracle_window(n, len(word))[0][-1], m)
                else:
                    self.assertIsNone(n)

    def test_realizer_progression(self):
        for j in range(1, 10):
            for bits in product("01", repeat=j):
                word = "".join(bits)
                if "1" not in word:
                    continue
                y0, step = rr.realizer_progression(word)
                n0 = rr.canonical_residue(word)
                for t in range(4):
                    rd = rr.run_decomposition(n0 + t * 2**j, j)
                    self.assertEqual(rd.ys, tuple(a + t * s for a, s in zip(y0, step)))

    def test_floors_bruteforce(self):
        for a in range(1, 5):
            for b in range(1, 5):
                for b2 in range(1, 6):
                    f3 = next(y for y in range(1, 3**b + 1)
                              if (2 ** (a + b2) * y - 2**a + 1) % 3**b == 0)
                    self.assertEqual(rr.floor3(a, b, b2), f3)
                    # least odd y with exact transition (y' odd)
                    f2 = next(y for y in range(1, 2 ** (a + b2 + 2), 2)
                              if (3**b * y - 1) % 2**a == 0
                              and ((3**b * y - 1) // 2**a) % 2 == 1
                              and ((3**b * y - 1) // 2**a + 1) % 2**b2 == 0
                              and (((3**b * y - 1) // 2**a + 1) // 2**b2) % 2 == 1)
                    self.assertEqual(rr.floor2(a, b, b2), f2)

    def test_floors_on_known_transitions(self):
        for n, j in known():
            for r in rr.transition_rows(rr.run_decomposition(n, j)):
                self.assertGreaterEqual(r["y2"], r["floor3"])
                self.assertEqual((r["y2"] - r["floor3"]) % 3 ** r["beta"], 0)
                e = r["alpha"] + r["beta2"] + (0 if r["next_may_be_even"] else 1)
                self.assertGreaterEqual(r["y"], r["floor2"])
                self.assertEqual((r["y"] - r["floor2"]) % 2**e, 0)


class RunCountTests(unittest.TestCase):
    def test_runs_count_bruteforce(self):
        for j in range(1, 13):
            counts = {}
            for bits in product("01", repeat=j):
                w = "".join(bits)
                key = (w.count("1"), len(oracle_runs(w)))
                counts[key] = counts.get(key, 0) + 1
            for q in range(j + 1):
                self.assertEqual(sum(rr.runs_count(j, q, k) for k in range(q + 1)), comb(j, q))
                for k in range(q + 1):
                    self.assertEqual(rr.runs_count(j, q, k), counts.get((q, k), 0))
                if q:
                    tot = sum(k * counts.get((q, k), 0) for k in range(q + 1))
                    self.assertEqual(rr.expected_runs(j, q), Fraction(tot, comb(j, q)))

    def test_percentile_bounds(self):
        lo, hi = rr.run_percentile(46, 29, 9)
        self.assertTrue(0 <= lo <= hi <= 1)
        self.assertEqual(rr.run_percentile(46, 29, 29)[1], 1)


class RelaxedChainTests(unittest.TestCase):
    def test_storage_chain_satisfies_constraints_and_grows_like_sqrt_theta(self):
        ch = rr.storage_chain(10, 10, 30)
        self.assertTrue(rr.check_relaxed_chain(ch, 0, 1))
        # two-step growth of beta is theta up to rounding
        b = [x for x, _ in ch]
        for i in range(10, 26):
            self.assertLessEqual(b[i + 2], 1.585 * b[i] + 2)
            self.assertGreaterEqual(b[i + 2], 1.58 * b[i] - 3)

    def test_size_chain_violates_storage(self):
        ch = rr.size_chain(20, 6)
        self.assertTrue(rr.check_relaxed_chain(ch, None, None))
        self.assertFalse(rr.check_relaxed_chain(ch, 5, None))

    def test_two_step_lemma_on_known(self):
        """The two size facts used in Lemma 5.2, in exact integers:
        z_{s_{i+1}} <= 3^{b_i} y_i and 2^{b_{i+1}} z_{s_{i+2}} <= 3^{b_{i+1}} z_{s_{i+1}}."""
        for n, j in known():
            rd = rr.run_decomposition(n, j)
            z = [2**b * y for b, y in zip(rd.betas, rd.ys)]
            for i in range(rd.k - 2):
                # size: z_{i+1} <= 3^{b_i} y_i
                self.assertLessEqual(z[i + 1], 3 ** rd.betas[i] * rd.ys[i])
                # with eps_i := b_{i+1} - log2 y_i (exact form: 2^{b_{i+1}} <= y_i 2^{eps})
                # z_{i+2} <= 3^{b_{i+1}} y_{i+1} = z_{i+1} (3/2)^{b_{i+1}}
                self.assertLessEqual(2 ** rd.betas[i + 1] * z[i + 2],
                                     3 ** rd.betas[i + 1] * z[i + 1])


if __name__ == "__main__":
    unittest.main()
