import random
import unittest
from itertools import product

from collatz_research import parity_words as pw
from collatz_research.paradoxical import paradoxical_prefixes_for_start


def words(j):
    for bits in product("01", repeat=j):
        yield "".join(bits)


class AffineAndResidueTests(unittest.TestCase):
    def test_published_example(self):
        rec = pw.word_record("11101001")
        self.assertEqual((rec["q"], rec["R"], rec["n0"], rec["m0"]), (5, 347, 7, 8))
        self.assertEqual(rec["admissible_starts"], [7])
        self.assertEqual(rec["endpoints"], [8])

    def test_residue_class_bijection(self):
        for j in range(0, 13):
            seen = {}
            for n in range(1, 2**j + 1):
                w = pw.parity_word_of(n, j)
                self.assertNotIn(w, seen)
                seen[w] = n
            self.assertEqual(len(seen), 2**j)
            for w, n in seen.items():
                self.assertEqual(pw.canonical_residue(w), n)

    def test_affine_identity_random(self):
        rng = random.Random(20261201)
        for _ in range(3000):
            j = rng.randrange(0, 60)
            n = rng.randrange(1, 2**70)
            w = pw.parity_word_of(n, j)
            q = w.count("1")
            self.assertEqual((1 << j) * pw.iterate_shortcut(n, j),
                             3**q * n + pw.word_remainder(w))

    def test_every_class_member_realizes_word(self):
        for j in range(1, 9):
            for w in words(j):
                n0 = pw.canonical_residue(w)
                for t in range(4):
                    self.assertEqual(pw.parity_word_of(n0 + t * 2**j, j), w)

    def test_streaming_tree_matches_modular_inverse(self):
        for j in range(0, 13):
            for w, q, R, n0, m0 in pw.iter_word_records(j):
                self.assertEqual(R, pw.word_remainder(w))
                self.assertEqual(n0, pw.canonical_residue(w))
                self.assertTrue(1 <= n0 <= 2**j)
                self.assertEqual(m0, pw.iterate_shortcut(n0, j))

    def test_concatenation_identity(self):
        rng = random.Random(7)
        for _ in range(2000):
            u = "".join(rng.choice("01") for _ in range(rng.randrange(0, 30)))
            w = "".join(rng.choice("01") for _ in range(rng.randrange(0, 30)))
            self.assertEqual(pw.word_remainder(u + w),
                             3 ** w.count("1") * pw.word_remainder(u)
                             + 2 ** len(u) * pw.word_remainder(w))

    def test_invalid_word(self):
        with self.assertRaises(ValueError):
            pw.word_remainder("0120")


class StartBoundTests(unittest.TestCase):
    def test_small_q_table(self):
        result = pw.verify_start_below_power_of_two(12)
        table = {row["q"]: row for row in result["small_q_table"]}
        self.assertEqual(table[5]["j_min"], 8)
        self.assertEqual(table[5]["Bmax"], 129)
        self.assertEqual(table[11]["two_pow_j_minus_three_pow_q"], 84997)

    def test_start_bound_holds_many_q(self):
        pw.verify_start_below_power_of_two(1200)
        pw.verify_lemma_b1(13, 1200)

    def test_bmax_below_two_pow_j_all_contracting_pairs(self):
        for j in range(1, 160):
            for q in range(1, j + 1):
                if 3**q >= 2**j:
                    break
                self.assertLess(pw.max_start_bound(j, q), 2**j)

    def test_at_most_one_start_per_word(self):
        for j in range(1, 17):
            for w in words(j):
                self.assertLessEqual(len(pw.word_record(w)["admissible_starts"]), 1)

    def test_q_zero_never_paradoxical(self):
        for j in range(1, 30):
            self.assertEqual(pw.word_record("0" * j)["admissible_starts"], [])
            self.assertEqual(pw.word_record("0" * j)["n0"], 2**j)


class ResidueCriterionTests(unittest.TestCase):
    def test_criterion_equivalence(self):
        for j in range(1, 15):
            for w in words(j):
                rec = pw.word_record(w)
                crit = pw.paradox_by_residue_criterion(w)
                if crit is None:
                    self.assertEqual(rec["admissible_starts"], [])
                else:
                    n, d = crit
                    self.assertEqual(rec["admissible_starts"], [n])
                    self.assertEqual(rec["endpoints"][0] - n, d)

    def test_odd_runs(self):
        self.assertEqual(pw.odd_runs("11101001"), 3)
        self.assertEqual(pw.odd_runs("000"), 0)
        self.assertEqual(pw.odd_runs("0110"), 1)

    def test_one_run_words_never_paradoxical_small(self):
        for j in range(1, 23):
            for a in range(j):
                for q in range(1, j - a + 1):
                    c = j - a - q
                    w = "0" * a + "1" * q + "0" * c
                    self.assertIsNone(pw.paradox_by_residue_criterion(w), w)


class EnumeratorTests(unittest.TestCase):
    def test_methods_agree(self):
        for J in range(1, 19):
            ex = pw.paradoxical_sequences_up_to_length(J, "exhaustive")
            pr = pw.paradoxical_sequences_up_to_length(J, "pruned")
            ph = pw.paradoxical_sequences_up_to_length(J, "pruned_harmonic")
            di = pw.paradoxical_sequences_up_to_length(J, "direct")
            self.assertEqual(ex, pr)
            self.assertEqual(ex, ph)
            self.assertEqual(ex, di)

    def test_published_groups_up_to_length_30(self):
        found = pw.paradoxical_sequences_up_to_length(30, "pruned")
        groups = {}
        for n, j, q, e in found:
            groups[(j, q)] = groups.get((j, q), 0) + 1
            self.assertLess(n, 2**j)
            self.assertGreaterEqual(e, n)
        self.assertEqual(groups, {(8, 5): 5, (27, 17): 50})
        self.assertEqual([x[0] for x in found if x[1] == 8], [7, 9, 18, 19, 25])

    def test_matches_existing_direct_enumerator(self):
        # Overlap: starts 3..5000 and lengths <= 30.
        want = set()
        for n in range(3, 5001):
            records, _ = paradoxical_prefixes_for_start(n, 100_000)
            for r in records:
                if r["j"] <= 30:
                    want.add((r["n"], r["j"], r["odd_count_q"], r["endpoint"]))
        got = {x for x in pw.paradoxical_sequences_up_to_length(30, "pruned") if x[0] <= 5000}
        self.assertEqual(got, want)

    def test_pruning_statistics_reported(self):
        _, stats = pw.pruned_search(24)
        self.assertEqual(stats["explored_nodes_total"], 6645)
        self.assertEqual(stats["eliminated_nodes_total"], 3323)
        _, full = pw.exhaustive_search(10)
        self.assertEqual(full["explored_nodes_total"], 2**11 - 1)


if __name__ == "__main__":
    unittest.main()
