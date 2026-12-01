import unittest
from fractions import Fraction
from math import comb

from collatz_research import remainder_stats as rs
from collatz_research.paradoxical_bounds import all_words, remainder_from_parity_word


class GeneratingFunctionTests(unittest.TestCase):
    def test_closed_form_vs_brute_force(self):
        for j in range(0, 13):
            brute = rs.brute_force_sums(j)
            coeffs = rs.gf_coefficients(j)
            coeffs2 = rs.second_moment_gf_coefficients(j)
            M = rs.moment_sums_R(j, 2)
            for q in range(j + 1):
                count, s1, s2 = brute[q]
                self.assertEqual(count, comb(j, q))
                self.assertEqual(rs.conditional_sum_R(j, q), s1)
                self.assertEqual(M[1][q], s1)
                self.assertEqual(M[2][q], s2)
                self.assertEqual(coeffs[q], Fraction(s1, 2**j))
                self.assertEqual(coeffs2[q], Fraction(s2, 4**j))

    def test_against_fraction_remainders(self):
        for j in range(0, 9):
            sums = {}
            for w in all_words(j):
                sums[w.count("1")] = sums.get(w.count("1"), 0) + remainder_from_parity_word(w)
            for q in range(j + 1):
                self.assertEqual(rs.conditional_sum_E(j, q), sums.get(q, 0))

    def test_total_mean_is_lemma_2_5(self):
        for j in range(1, 40):
            total = sum(rs.conditional_sum_E(j, q) for q in range(j + 1))
            self.assertEqual(total, Fraction(j * 2**j, 4))

    def test_unconditional_second_moment_cross_check(self):
        # Literature reviewer's independent formula for the mean of E_j^2 over
        # all 2^j words: [14*5^j - 4^j(3j+14)] / 4^(j+1).
        for j in range(0, 20):
            total = sum(rs.second_moment_gf_coefficients(j))
            self.assertEqual(total / 2**j,
                             Fraction(14 * 5**j - 4**j * (3 * j + 14), 4 ** (j + 1)))

    def test_top_coefficient(self):
        for j in range(0, 30):
            self.assertEqual(rs.conditional_sum_E(j, j), Fraction(3**j - 2**j, 2**j))

    def test_third_moment_recurrence(self):
        for j in range(0, 10):
            M = rs.moment_sums_R(j, 3)
            brute = {}
            for w in all_words(j):
                R = remainder_from_parity_word(w) * 2**j
                brute[w.count("1")] = brute.get(w.count("1"), 0) + R**3
            for q in range(j + 1):
                self.assertEqual(M[3][q], brute.get(q, 0))


class TailTests(unittest.TestCase):
    def test_markov_bound_dominates_exact_counts(self):
        for j in range(2, 13):
            for q in range(1, j + 1):
                x = Fraction(3, 2)
                exact = rs.exact_tail_counts(j, [x])[q][0]
                for k in (1, 2, 3):
                    self.assertLessEqual(exact, rs.markov_count_bound(j, q, x, k))

    def test_variance_nonnegative(self):
        for j in range(1, 20):
            for q in range(j + 1):
                self.assertGreaterEqual(rs.conditional_variance_E(j, q), 0)


if __name__ == "__main__":
    unittest.main()
